from pathlib import Path
import odb,hashlib,json
r=Path('/work');out=r/'build/pregrt-antenna-replay-112-v2';a=r/'physical/runs/regions_112/42-openroad-repairdesignpostgrt/tt_um_dvirdc_gf180_diff8.odb';b=out/'step/tt_um_dvirdc_gf180_diff8.odb'
def load(p):
 db=odb.dbDatabase.create();odb.read_db(db,str(p));return db,db.getChip().getBlock()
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
report={'passed':True,'input_sha256':hashlib.sha256(a.read_bytes()).hexdigest(),'output_sha256':hashlib.sha256(b.read_bytes()).hexdigest(),'original_instances_exact':len(before),'masters_locations_orientations_statuses_groups_pin_net_names_unchanged':True,'row_geometry_and_region_links_unchanged':True,'original_rows':len(list(ab.getRows())),'regions':len(list(ab.getGroups())),'new_diodes':new}
(out/'independent-semantic-check.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
