#!/usr/bin/env python3
"""Bounded tile-internal supplementary COMP fill, not the official fill algorithm.

Pinned official fill remains an immutable first stage. This stage adds only
full 5x5 squares on its observed lower-left lattice inside one existing DCF.1a
marker. The macro boundary is not a chip scribe line; the official 26um scribe
assumption is deliberately not applied to this strictly local tile closure.
No DRC rule, layer exclusion marker, functional geometry or pin is changed.
"""
import argparse, hashlib, json, shutil, xml.etree.ElementTree as ET
from pathlib import Path
import klayout.db as k

# Execute in the pinned EDA environment, after official COMP-only fill and its
# unchanged precheck have identified the exact single bounded DCF.1a marker:
# python3 tools/run_eda.py python3 scripts/close_regions_comp.py \
#   build/regions_06-candidate build/regions_06-tile-closure
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('input_candidate',type=Path)
parser.add_argument('fresh_output_root',type=Path)
args=parser.parse_args()
root=Path(__file__).resolve().parents[1]
original=args.input_candidate.resolve()
base=args.fresh_output_root.resolve()
assert original.is_relative_to(root) and base.is_relative_to(root)
assert original.is_dir() and not base.exists(), 'Input candidate must exist; output root must be fresh'
out=base/'candidate'
source=original/'gds/tt_um_dvirdc_gf180_diff8.gds'
target=out/'gds/tt_um_dvirdc_gf180_diff8.gds'
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
assert source.is_file()
# Bind the actual run bytes, including timestamp differences on a fresh replay.
precheck=json.loads((original/'precheck/summary.json').read_text())
assert precheck['gds_sha256']==sha(source), 'Residual report does not bind this GDS'
official_summary=original/'gds/tt_um_dvirdc_gf180_diff8-comp-fill/summary.json'
assert json.loads(official_summary.read_text())['gds_sha256']==sha(source)
base.mkdir(parents=True)
pdk=Path('/pdk/gf180mcuD/libs.tech/klayout/tech')
inputs=[source,original/'precheck/drc_gf180mcuD.xml',pdk/'scripts/fill_comp.rb',pdk/'scripts/fill_all.rb',pdk/'drc/rule_decks/dummy_comp.rb',pdk/'drc/gf180mcu.drc',Path(__file__).resolve(),root/'build/tt-tools/tech/gf180mcuD/def/analog/tt_analog_2x2.def']
inputs += [original/rel for rel in ['info.yaml','src/project.v','lef/tt_um_dvirdc_gf180_diff8.lef','gds/tt_um_dvirdc_gf180_diff8.v','export.json','precheck/summary.json','unfilled/tt_um_dvirdc_gf180_diff8.gds']]
inputs += [official_summary,official_summary.parent/'fill_comp_only.rb']
before={str(p):sha(p) for p in inputs}
(base/'inputs-before.json').write_text(json.dumps(before,indent=2)+'\n')
xml=ET.parse(inputs[1]).getroot()
items=xml.findall('./items/item')
assert len(items)==1 and items[0].findtext('category').strip("'")=='DCF.1a'
marker_text=items[0].findtext('values/value')
assert marker_text=='polygon: (149,10;149,30.4;157,30.4;157,32;178.89,32;178.89,10)',repr(marker_text)
l=k.Layout();l.read(str(source));t=l.cell('tt_um_dvirdc_gf180_diff8');dbu=l.dbu
assert dbu==0.001 and t.dbbox()==k.DBox(0,0,711.2,325.36)
u=lambda v:round(v/dbu)
r=lambda layer,dt=0:k.Region(t.begin_shapes_rec(l.layer(layer,dt))).merged()
comp=r(22);dummy=r(22,4);poly=r(30);nwell=r(21);dnwell=r(12);lvpwell=r(204);dualgate=r(55);ndmy=r(111,5);res=r(110,5);pad=r(37);ind=r(151,5)
ring=lambda x,d:x.sized(u(d))-x.sized(-u(d))
# Same derivation as unchanged pinned DCF.1a, used only to choose additions.
keepout_drc=ndmy+res+pad+ind+ring(nwell,1)+ring(dnwell,2)+ring(lvpwell,1)+ring(dualgate,1)
frame=k.Region(t.bbox()).sized(-u(10))
def dcf(d):return (frame-(comp+d)-keepout_drc).sized(-u(10)).sized(u(10)).merged()
initial=dcf(dummy)
marker=k.Region(k.Polygon([k.Point(u(x),u(y)) for x,y in [(149,10),(149,30.4),(157,30.4),(157,32),(178.89,32),(178.89,10)]]))
assert (initial^marker).is_empty(),(str(initial),str(marker))
# Exact pinned official material/well keepouts, including drawing guidance.
legal=marker & frame
for exclusion in [comp.sized(u(3.5)),dummy.sized(u(3)),poly.sized(u(1.5)),ring(nwell,1.3),ring(dnwell,4),ring(lvpwell,1.3),ring(dualgate,1.3),res.sized(u(3.5)),pad.sized(u(7)),ind.sized(u(3)),ndmy.sized(u(3.5))]: legal-=exclusion
candidates=[]
for i in range(-50,100):
 for j in range(-50,100):
  x=u(8*i+1.6*j);y=u(1.6*i+8*j)
  if x<marker.bbox().left or y<marker.bbox().bottom or x+u(5)>marker.bbox().right or y+u(5)>marker.bbox().top:continue
  box=k.Box(x,y,x+u(5),y+u(5));reg=k.Region(box)
  if (reg-legal).is_empty():candidates.append((i,j,box,reg))
assert candidates,'No legal official-lattice square'
# Smallest one-square solution if available; otherwise monotone greedy closure.
chosen=[];now=dummy;remaining=initial
while not remaining.is_empty():
 options=[]
 for i,j,box,reg in candidates:
  if not (reg & now.sized(u(3))).is_empty():continue
  new=dcf(now+reg)
  if new.area()<remaining.area():options.append((new.area(),i,j,box,reg,new))
 assert options,'Cannot close residual without leaving the bounded official-lattice/keepout policy'
 _,i,j,box,reg,new=min(options,key=lambda x:(x[0],x[1],x[2]))
 chosen.append((i,j,box));now+=reg;remaining=new
 assert len(chosen)<=8,'Unexpectedly many additions'
cell=l.create_cell('COMP_TILE_CLOSURE')
assert cell.is_empty()
for i,j,box in chosen:cell.shapes(l.layer(22,4)).insert(box)
t.insert(k.CellInstArray(cell.cell_index(),k.Trans()))
target.parent.mkdir(parents=True,exist_ok=True)
l.write(str(target))
# Fresh disk reread independent of in-memory fill state.
a=k.Layout();a.read(str(source));at=a.cell(t.name)
b=k.Layout();b.read(str(target));bt=b.cell(t.name)
assert a.dbu==b.dbu and at.dbbox()==bt.dbbox()
checks=[];added=None
for layer,dt in sorted({(z.layer,z.datatype) for z in a.layer_infos()}|{(z.layer,z.datatype) for z in b.layer_infos()}):
 ar=k.Region(at.begin_shapes_rec(a.layer(layer,dt)));br=k.Region(bt.begin_shapes_rec(b.layer(layer,dt)))
 change=ar^br
 if (layer,dt)==(22,4):
  assert (ar-br).is_empty();added=br-ar
 else:assert change.is_empty(),(layer,dt)
 checks.append({'layer':layer,'datatype':dt,'unchanged':change.is_empty(),'xor_area_um2':change.area()*dbu*dbu})
def labels(layout,top):
 result=[]
 for z in layout.layer_infos():
  it=top.begin_shapes_rec(layout.layer(z))
  while not it.at_end():
   s=it.shape()
   if s.is_text():
    x=s.text.transformed(it.trans());result.append((z.layer,z.datatype,str(x),x.font,x.halign,x.valign,x.size))
   it.next()
 return sorted(result)
assert labels(a,at)==labels(b,bt)
assert added.area()*dbu*dbu==25*len(chosen)
assert not any(not c['unchanged'] for c in checks if (c['layer'],c['datatype'])!=(22,4))
for rel in ['info.yaml','src/project.v','lef/tt_um_dvirdc_gf180_diff8.lef','gds/tt_um_dvirdc_gf180_diff8.v']:
 dest=out/rel;dest.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(original/rel,dest)
# Preserve complete original official-stage evidence for a chain audit.
for folder in ['unfilled','gds/tt_um_dvirdc_gf180_diff8-comp-fill']:
 shutil.copytree(original/folder,out/folder)
(out/'official').mkdir();shutil.copy2(source,out/'official'/source.name)
shutil.copy2(original/'export.json',out/'export.json')
after={str(p):sha(p) for p in inputs};assert before==after
(base/'inputs-after.json').write_text(json.dumps(after,indent=2)+'\n')
report={'passed':True,'scope':'Custom additive tile-internal DCF.1a closure after immutable official COMP-only fill; not an official algorithm modification and not standalone signoff.','source':str(source.relative_to(root)),'output':str(target.relative_to(root)),'source_gds_sha256':sha(source),'gds_sha256':sha(target),'generator':str(Path(__file__).resolve().relative_to(root)),'generator_sha256':sha(Path(__file__)),'official_comp_algorithm_sha256':sha(pdk/'scripts/fill_comp.rb'),'official_drc_dummy_comp_sha256':sha(pdk/'drc/rule_decks/dummy_comp.rb'),'official_drc_deck_sha256':sha(pdk/'drc/gf180mcu.drc'),'input_sha256':before,'inputs_unchanged':True,'marker':marker_text,'lattice':{'basis_um':[[8,1.6],[1.6,8]],'origin_um':[0,0],'origin_semantics':'square bbox lower-left, verified against official output boxes (152,30.4)-(157,35.4) at (19,0) and (160,32)-(165,37) at (20,0)','square_um':[5,5]},'added_squares':[{'lattice_indices':[i,j],'bbox_um':[box.left*dbu,box.bottom*dbu,box.right*dbu,box.top*dbu]} for i,j,box in chosen],'added_area_um2':added.area()*dbu*dbu,'added_regions':added.count(),'dummy_comp_removals':False,'all_other_layers_unchanged':True,'labels_unchanged':True,'bbox_unchanged':True,'bbox_um':[0,0,711.2,325.36],'xor_layers':checks,'local_dcf_derivation_remaining':remaining.count(),'rule_interpretation':'DCF.1a tests spaces >=20um inside a10um extent inset. DCF.7a refers to actual die scribe, while this extent is the pinned TT2x2 project macro. Supplemental squares stay inside the reported local violation and all official material/well keepouts. No scribe rule is removed or altered; eventual whole-shuttle scribe spacing remains integration scope.','references':['https://gf180mcu-pdk.readthedocs.io/en/latest/physical_verification/design_manual/drm_13_1.html','https://github.com/TinyTapeout/tt-support-tools/blob/0922544e6c7f6126047c3fba720b0437fa32a1b8/tech/gf180mcuD/def/analog/tt_analog_2x2.def'],'limitations':['Fresh unchanged official12prechecks and full native finalLVS required separately.','No change to prior whole-shuttle integration scope or post-fill parasitic/noise qualification.']}
(base/'summary.json').write_text(json.dumps(report,indent=2)+'\n')
logs=target.parent/(target.stem+'-comp-closure');logs.mkdir();(logs/'summary.json').write_text(json.dumps(report,indent=2)+'\n');shutil.copy2(Path(__file__),logs/'close_regions_comp.py')
print(json.dumps({x:report[x] for x in ['passed','source_gds_sha256','gds_sha256','added_squares','added_area_um2','local_dcf_derivation_remaining']},indent=2))
