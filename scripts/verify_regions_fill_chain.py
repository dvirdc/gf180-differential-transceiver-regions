#!/usr/bin/env python3
"""Independent flattened geometry/label proof for both COMP-only stages."""
from pathlib import Path
import argparse,hashlib,json
import klayout.db as k
parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('closure_root',type=Path)
args=parser.parse_args()
root=Path(__file__).resolve().parents[1];base=args.closure_root.resolve()
assert base.is_relative_to(root) and base.is_dir()
assert not (base/'chain-proof.json').exists(), 'Refusing to overwrite chain evidence'
generator_report=base/'summary.json';declaration=json.loads(generator_report.read_text())
official=root/declaration['source'];final=root/declaration['output']
raw=official.parent.parent/'unfilled/tt_um_dvirdc_gf180_diff8.gds'
generator=root/declaration['generator']
assert all(p.resolve().is_relative_to(root) for p in [raw,official,final,generator])
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
inputs=[raw,official,final,generator,generator_report,Path(__file__).resolve()]
before={str(p):sha(p) for p in inputs}
def read(p):
 l=k.Layout();l.read(str(p));return l,l.cell('tt_um_dvirdc_gf180_diff8')
def labels(l,c):
 v=[]
 for z in l.layer_infos():
  it=c.begin_shapes_rec(l.layer(z))
  while not it.at_end():
   s=it.shape()
   if s.is_text():
    tx=s.text.transformed(it.trans())
    v.append((z.layer,z.datatype,str(tx),tx.font,tx.halign,tx.valign,tx.size))
   it.next()
 return sorted(v)
def compare(p,q):
 a,at=read(p);b,bt=read(q)
 assert a.dbu==b.dbu and at.dbbox()==bt.dbbox()
 assert labels(a,at)==labels(b,bt)
 layers={(z.layer,z.datatype) for z in a.layer_infos()}|{(z.layer,z.datatype) for z in b.layer_infos()}
 checks=[];addition=None
 for lay,dt in sorted(layers):
  ar=k.Region(at.begin_shapes_rec(a.layer(lay,dt)));br=k.Region(bt.begin_shapes_rec(b.layer(lay,dt)))
  xor=ar^br
  if (lay,dt)==(22,4):
   assert (ar-br).is_empty();addition=br-ar
  else:assert xor.is_empty(),(lay,dt)
  checks.append({'layer':lay,'datatype':dt,'unchanged':xor.is_empty(),'xor_area_um2':xor.area()*a.dbu*a.dbu})
 return {'source':str(p.relative_to(root)),'output':str(q.relative_to(root)),'source_gds_sha256':sha(p),'gds_sha256':sha(q),'xor_layers':checks,'no_dummy_comp_removals':True,'labels_unchanged':True,'bbox_unchanged':True,'bbox_um':[at.dbbox().left,at.dbbox().bottom,at.dbbox().right,at.dbbox().top],'dummy_comp_added_area_um2':addition.area()*a.dbu*a.dbu,'dummy_comp_added_regions':addition.count()}
first=compare(raw,official);second=compare(official,final);combined=compare(raw,final)
assert [x['dummy_comp_added_area_um2'] for x in [first,second,combined]]==[6525.0,25.0,6550.0]
summary=json.loads(generator_report.read_text())
assert summary['generator_sha256']==sha(generator)
assert summary['source_gds_sha256']==sha(official) and summary['gds_sha256']==sha(final)
assert summary['added_squares']==[{'lattice_indices':[20,-2],'bbox_um':[156.8,16.0,161.8,21.0]}]
# Independently check the location and shape, not only the added area.
ol,ot=read(official);fl,ft=read(final)
observed=k.Region(ft.begin_shapes_rec(fl.layer(22,4)))-k.Region(ot.begin_shapes_rec(ol.layer(22,4)))
expected=k.Region()
for square in summary['added_squares']:
 expected.insert(k.Box(*(round(v/ol.dbu) for v in square['bbox_um'])))
assert (observed^expected).is_empty(), 'Supplemental22/4 geometry differs from the declared squares'
after={str(p):sha(p) for p in inputs};assert before==after
report={'passed':True,'scope':'Independent two-stage and combined additive22/4 proof, including transformed label text/orientation/font/alignment/size and all flattened layer regions.','raw_export':str(raw.relative_to(root)),'raw_export_sha256':sha(raw),'official':str(official.relative_to(root)),'official_sha256':sha(official),'final':str(final.relative_to(root)),'final_sha256':sha(final),'script':str(Path(__file__).resolve().relative_to(root)),'script_sha256':sha(Path(__file__)),'generator':str(generator.relative_to(root)),'generator_sha256':sha(generator),'generator_report_sha256':sha(generator_report),'supplemental_geometry_equals_declared_squares':True,'inputs_before':before,'inputs_after':after,'inputs_unchanged':True,'official_stage':first,'supplemental_stage':second,'combined':combined,'added_boxes_um':[[156.8,16.0,161.8,21.0]],'added_lattice_indices':[[20,-2]],'lattice_origin_um':[0,0],'row_step_um':[8,1.6],'column_step_um':[1.6,8],'lattice_anchor':'box_lower_left','allowed_changes':'Additions only on22/4 (Dummy COMP), with no removals. All other layer regions, labels and tile extent exactly unchanged.'}
(base/'chain-proof.json').write_text(json.dumps(report,indent=2)+'\n')
print(json.dumps({'passed':True,'final_sha256':sha(final),'areas_um2':[6525,25,6550],'all_electrical_geometry_unchanged':True},indent=2))
