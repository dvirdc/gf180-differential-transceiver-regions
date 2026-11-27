#!/usr/bin/env python3
"""Bind reusable-CLI replay to already qualified geometry without rerunning flow."""
from pathlib import Path
import hashlib,json,struct
import klayout.db as k
root=Path('/work');base=root/'build/regions06-comp-closure-replay'
qualified=root/'build/regions06-comp-closure/candidate/gds/tt_um_dvirdc_gf180_diff8.gds'
replayed=base/'candidate/gds/tt_um_dvirdc_gf180_diff8.gds'
oldscript=root/'build/regions06-comp-closure/close_comp.py'
newscript=root/'scripts/close_regions_comp.py'
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
inputs=[qualified,replayed,oldscript,newscript,base/'summary.json',Path(__file__).resolve()]
before={str(p):sha(p) for p in inputs}
# Require byte-identical region derivation, candidate selection and insertion.
algorithm=lambda p:p.read_text().split('l=k.Layout();l.read(str(source));')[1].split('target.parent.mkdir')[0]
assert algorithm(oldscript)==algorithm(newscript)
a=k.Layout();a.read(str(qualified));at=a.cell('tt_um_dvirdc_gf180_diff8')
b=k.Layout();b.read(str(replayed));bt=b.cell(at.name)
assert a.dbu==b.dbu and at.dbbox()==bt.dbbox()
checks=[]
for layer,dt in sorted({(z.layer,z.datatype) for z in a.layer_infos()}|{(z.layer,z.datatype) for z in b.layer_infos()}):
 ar=k.Region(at.begin_shapes_rec(a.layer(layer,dt)));br=k.Region(bt.begin_shapes_rec(b.layer(layer,dt)))
 assert (ar^br).is_empty(),(layer,dt)
 checks.append({'layer':layer,'datatype':dt,'unchanged':True})
def labels(l,c):
 v=[]
 for z in l.layer_infos():
  it=c.begin_shapes_rec(l.layer(z))
  while not it.at_end():
   if it.shape().is_text():
    tx=it.shape().text.transformed(it.trans());v.append((z.layer,z.datatype,str(tx),tx.font,tx.halign,tx.valign,tx.size))
   it.next()
 return sorted(v)
assert labels(a,at)==labels(b,bt)
def records(p):
 data=p.read_bytes();out=[];pos=0
 while pos<len(data):
  size,kind,dtype=struct.unpack('>HBB',data[pos:pos+4]);assert size>=4
  out.append((kind,dtype,data[pos+4:pos+size]));pos+=size
 assert pos==len(data)
 return out
ra,rb=records(qualified),records(replayed);assert len(ra)==len(rb)
changed=[]
for i,(x,y) in enumerate(zip(ra,rb)):
 if x!=y:
  assert x[:2]==y[:2] and x[0] in [1,5] and x[1]==2 and len(x[2])==len(y[2])==24,(i,x[:2],y[:2])
  changed.append({'record':i,'type':'BGNLIB' if x[0]==1 else 'BGNSTR','difference':'creation/modification timestamps only'})
after={str(p):sha(p) for p in inputs};assert before==after
report={'passed':True,'scope':'Reusable tracked CLI reproduces qualified all-layer geometry and complete labels; onlyGDS timestamp records differ. No signoff rerun or exact-byte qualification claimed for replay.','qualified_gds':str(qualified.relative_to(root)),'qualified_gds_sha256':sha(qualified),'replayed_gds':str(replayed.relative_to(root)),'replayed_gds_sha256':sha(replayed),'generator':str(newscript.relative_to(root)),'generator_sha256':sha(newscript),'original_generator_sha256':sha(oldscript),'geometry_algorithm_identical':True,'geometry_algorithm_sha256':hashlib.sha256(algorithm(oldscript).encode()).hexdigest(),'script':str(Path(__file__).resolve().relative_to(root)),'script_sha256':sha(Path(__file__)),'xor_layers':checks,'labels_unchanged':True,'bbox_unchanged':True,'changed_gds_records':changed,'non_timestamp_gds_records_identical':True,'inputs_before':before,'inputs_after':after,'inputs_unchanged':True}
(base/'equivalence.json').write_text(json.dumps(report,indent=2)+'\n')
print(json.dumps({k:report[k] for k in ['passed','qualified_gds_sha256','replayed_gds_sha256','generator_sha256','geometry_algorithm_identical','non_timestamp_gds_records_identical']},indent=2))
