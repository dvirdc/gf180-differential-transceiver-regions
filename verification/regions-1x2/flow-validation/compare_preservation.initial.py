"""Replay the selected 118 before/after ODB semantic comparison using pinned OpenROAD -python."""
from pathlib import Path
import odb,hashlib,json,gzip,tempfile
bundle=Path(__file__).resolve().parent;out=bundle/'selected-118';a=out/'before.odb.gz';b=out/'after.odb.gz'
def raw(p):return gzip.decompress(p.read_bytes())
def load(p):
 db=odb.dbDatabase.create()
 with tempfile.TemporaryDirectory(prefix='.odb-proof-',dir=out) as temp:
  unpacked=Path(temp)/p.stem;unpacked.write_bytes(raw(p));odb.read_db(db,str(unpacked))
 return db,db.getChip().getBlock()
def rect(x):return [x.xMin(),x.yMin(),x.xMax(),x.yMax()]
def inst(i):
 g=i.getGroup();m=i.getMaster()
 return {'master':m.getName(),'location':i.getLocation(),'orientation':str(i.getOrient()),'status':str(i.getPlacementStatus()),'group':None if g is None else g.getName(),'pins':sorted([t.getMTerm().getName(),None if t.getNet() is None else t.getNet().getName()] for t in i.getITerms())}
def layout(x):
 return {'rows':sorted([v.getName(),rect(v.getBBox()),v.getOrigin(),str(v.getOrient()),str(v.getDirection()),v.getSpacing(),v.getSiteCount(),[v.getSite().getName(),v.getSite().getWidth(),v.getSite().getHeight()]] for v in x.getRows()),'groups':sorted([g.getName(),str(g.getType()),g.getRegion().getName(),str(g.getRegion().getRegionType()),sorted(rect(q) for q in g.getRegion().getBoundaries())] for g in x.getGroups())}
ad,ab=load(a);bd,bb=load(b);before={i.getName():inst(i) for i in ab.getInsts()};after={i.getName():inst(i) for i in bb.getInsts()};assert set(before)<=set(after)
assert all(after[n]==v for n,v in before.items());assert layout(ab)==layout(bb)
new=[]
for n in sorted(set(after)-set(before)):
 i=bb.findInst(n);assert i.getMaster().getName()=='gf180mcu_fd_sc_mcu7t5v0__antenna';g=i.getGroup();assert g is not None
 bounds=rect(i.getBBox());owners=[]
 for group in bb.getGroups():
  for box in group.getRegion().getBoundaries():
   x=rect(box)
   if bounds[0]>=x[0] and bounds[1]>=x[1] and bounds[2]<=x[2] and bounds[3]<=x[3]:owners.append(group.getName())
 assert owners==[g.getName()];new.append({'name':n,'master':i.getMaster().getName(),'bbox_dbu':bounds,'region':g.getName()})
assert len(before)==3872 and len(new)==4 and len(list(ab.getRows()))==151 and len(list(ab.getGroups()))==7
report={'passed':True,'proof_kind':'Cross-ODB semantic equality; runtime same-live-object identity is separately recorded in the selected stage log and Tcl.','input_sha256':hashlib.sha256(raw(a)).hexdigest(),'output_sha256':hashlib.sha256(raw(b)).hexdigest(),'original_instances_exact':len(before),'masters_locations_orientations_statuses_groups_pin_net_names_unchanged':True,'row_geometry_and_region_links_unchanged':True,'original_rows':len(list(ab.getRows())),'regions':len(list(ab.getGroups())),'new_diodes':new}
(out/'independent-semantic-check.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
