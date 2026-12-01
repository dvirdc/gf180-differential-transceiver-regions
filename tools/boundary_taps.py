#!/usr/bin/env python3
"""Source-bound native filltie insertion at touching functional row seams.
An isolated proposal manifest is accepted only for explicitly unqualified smoke.
Production requires both producer and serialized reader bound in the contract.
"""
from pathlib import Path
import argparse, hashlib, json, sys
import odb
ROOT=next(p for p in Path(__file__).resolve().parents if (p/'tools/design_contract.py').is_file() and (p/'physical').is_dir())
sys.path.insert(0,str(ROOT/'tools'))
from design_contract import load_contract
MODE_ID='gf26e-native-boundary-fillties-v1'
PREFIX='BOUNDARY_TAP_'
PROPERTY_KEYS=('functional_boundary_taps','functional_boundary_taps_proof_path','functional_boundary_taps_proof_sha256')
MASTER='gf180mcu_fd_sc_mcu7t5v0__filltie'
PG={'VDD':'VDPWR','VSS':'VGND'}
REGIONS={'spi','snapshot','counters','bist','tx','rx','infrastructure'}
def require(ok,msg):
    if not ok: raise RuntimeError('Boundary taps: '+msg)
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def digest(v):return hashlib.sha256(json.dumps(v,sort_keys=True,separators=(',',':')).encode()).hexdigest()
def save(p,v):
    p=Path(p);require(not p.exists(),'refusing overwrite '+str(p));p.write_text(json.dumps(v,indent=2)+'\n')
def relative(p):return str(Path(p).resolve().relative_to(ROOT))
def bind(p):return {'path':relative(p),'sha256':sha(p)}
def rect(r):return [r.xMin(),r.yMin(),r.xMax(),r.yMax()]
def inside(a,b):return a[0]<=b[0]<b[2]<=a[2] and a[1]<=b[1]<b[3]<=a[3]
def overlap(a,b):return max(a[0],b[0])<min(a[2],b[2]) and max(a[1],b[1])<min(a[3],b[3])
def properties(block):
    result={}
    for prop in odb.dbProperty.getProperties(block):
        name=prop.getName()
        if name in PROPERTY_KEYS:continue
        matches=[]
        for kind,cls in [('string',odb.dbStringProperty),('bool',odb.dbBoolProperty),
                         ('int',odb.dbIntProperty),('double',odb.dbDoubleProperty)]:
            value=cls.find(block,name)
            if value is not None:matches.append({'type':kind,'value':value.getValue()})
        require(len(matches)==1,'unsupported or ambiguous native block property '+name)
        result[name]=matches[0]
    return dict(sorted(result.items()))
def row_record(row):
    site=row.getSite()
    return {'name':row.getName(),'origin':list(row.getOrigin()),'orientation':str(row.getOrient()),
      'direction':str(row.getDirection()),'spacing':row.getSpacing(),'sites':row.getSiteCount(),
      'site':site.getName(),'site_width':site.getWidth(),'site_height':site.getHeight(),'bbox':rect(row.getBBox())}
def inst_record(inst):
    group=inst.getGroup()
    return {'name':inst.getName(),'master':inst.getMaster().getName(),'master_type':str(inst.getMaster().getType()),
      'origin':list(inst.getOrigin()),'location':list(inst.getLocation()),'orientation':str(inst.getOrient()),
      'status':str(inst.getPlacementStatus()),'source':str(inst.getSourceType()),'fixed':bool(inst.isFixed()),
      'placed':bool(inst.isPlaced()),'physical_only':bool(inst.isPhysicalOnly()),'bbox':rect(inst.getBBox()),
      'group':group.getName() if group else None,
      'pins':sorted([t.getMTerm().getName(),t.getNet().getName() if t.getNet() else None] for t in inst.getITerms())}
def design_snapshot(block):
    ports=[]
    for p in block.getBTerms():
        pins=sorted([str(pin.getPlacementStatus()),sorted([x.getTechLayer().getName(),*rect(x)] for x in pin.getBoxes())] for pin in p.getBPins())
        ports.append([p.getName(),str(p.getIoType()),str(p.getSigType()),p.getNet().getName() if p.getNet() else None,pins])
    groups=[]
    for g in block.getGroups():
        region=g.getRegion()
        groups.append([g.getName(),region.getName() if region else None,str(g.getType()),sorted(i.getName() for i in g.getInsts())])
    regions=sorted([r.getName(),str(r.getRegionType()),sorted(rect(x) for x in r.getBoundaries())] for r in block.getRegions())
    return {'dbu_per_um':block.getDbUnitsPerMicron(),'die':rect(block.getDieArea()),'core':rect(block.getCoreArea()),
      'rows':sorted((row_record(r) for r in block.getRows()),key=lambda r:r['name']),
      'instances':sorted((inst_record(i) for i in block.getInsts()),key=lambda r:r['name']),
      'ports':sorted(ports),'nets':sorted([n.getName(),str(n.getSigType()),bool(n.isSpecial()),
          sorted([t.getInst().getName(),t.getMTerm().getName()] for t in n.getITerms()),
          sorted(p.getName() for p in n.getBTerms())] for n in block.getNets()),
      'groups':sorted(groups),'regions':regions,'block_properties':properties(block)}

def design_metrics(snapshot):
    units=snapshot['dbu_per_um']
    area=lambda b:(b[2]-b[0])*(b[3]-b[1])/units**2
    instances=snapshot['instances']
    macro=[i for i in instances if i['master_type'].startswith('BLOCK')]
    std=[i for i in instances if i not in macro]
    require(len(macro)==1 and all(i['master_type'].startswith(('CORE','ENDCAP')) for i in std),'unsupported metrics instance class')
    taps=[i for i in std if i['master_type']=='CORE_WELLTAP']
    core_area=area(snapshot['core']);macro_area=sum(area(i['bbox']) for i in macro)
    std_area=sum((i['bbox'][2]-i['bbox'][0])*(i['bbox'][3]-i['bbox'][1]) for i in std)/units**2
    tap_area=sum((i['bbox'][2]-i['bbox'][0])*(i['bbox'][3]-i['bbox'][1]) for i in taps)/units**2
    require(core_area>macro_area>0,'invalid physical utilization denominator')
    return {'design__instance__count':len(instances),'design__instance__area':std_area+macro_area,
      'design__instance__count__stdcell':len(std),'design__instance__area__stdcell':std_area,
      'design__instance__count__class:tap_cell':len(taps),'design__instance__area__class:tap_cell':tap_area,
      'design__instance__utilization':(std_area+macro_area)/core_area,
      'design__instance__utilization__stdcell':std_area/(core_area-macro_area)}

def without_additions(snapshot,names):
    result=json.loads(json.dumps(snapshot))
    result['instances']=[i for i in result['instances'] if i['name'] not in names]
    for n in result['nets']:n[3]=[x for x in n[3] if x[0] not in names]
    for g in result['groups']:g[3]=[x for x in g[3] if x not in names]
    return result
def bound_sources(contract,proposal_manifest=None):
    sources=[Path(__file__).resolve(),Path(__file__).with_name('read_boundary_taps.py').resolve()]
    required={relative(p):sha(p) for p in sources}
    if proposal_manifest:
        manifest=json.loads(Path(proposal_manifest).read_text())
        require(manifest['kind']=='ISOLATED_BOUNDARY_TAP_PROPOSAL' and manifest['qualified'] is False,'invalid smoke manifest')
        require(manifest['design_contract']==contract['_binding'],'smoke source contract differs')
        for name,h in manifest['sources_sha256'].items():require(sha(ROOT/name)==h,'proposal source changed '+name)
        require(all(manifest['sources_sha256'].get(k)==v for k,v in required.items()),'unbound proposal helpers')
        return {'kind':'isolated_manifest','manifest':bind(proposal_manifest),'required_sources_sha256':required}
    require(all(contract['other_inputs_sha256'].get(k)==v for k,v in required.items()),'helpers must be source-contract-bound')
    return {'kind':'contract','required_sources_sha256':required}
def geometry(block,spec):
    require(set(spec['regions'])==REGIONS,'expected seven functional regions')
    dbu=block.getDbUnitsPerMicron()
    boxes={n:[int(round(v*dbu)) for v in r['bbox_um']] for n,r in spec['regions'].items()}
    groups={g.getName().removeprefix('functional_'):g for g in block.getGroups() if g.getName().startswith('functional_')}
    require(set(groups)==REGIONS,'functional groups differ')
    for n,g in groups.items():
        b=list(g.getRegion().getBoundaries())
        require(len(b)==1 and rect(b[0])==boxes[n],'actual fence differs '+n)
    rows=sorted((row_record(r) for r in block.getRows()),key=lambda r:(r['bbox'][1],r['bbox'][0],r['name']))
    for row in rows:
        owners=[n for n,b in boxes.items() if inside(b,row['bbox'])]
        require(len(owners)==1,'row lacks unique fence '+row['name'])
        row['owner']=owners[0]
        require(row['orientation'] in ('R0','MX') and row['direction']=='HORIZONTAL'
          and row['site_width']==1120 and row['site_height']==7840 and row['spacing']==1120,'unsupported native row')
    seams=[]
    for l in rows:
        for r in rows:
            if l['bbox'][2]!=r['bbox'][0] or l['bbox'][1::2]!=r['bbox'][1::2]:continue
            require(l['owner']!=r['owner'] and l['orientation']==r['orientation'],'invalid seam')
            require(boxes[l['owner']][2]==boxes[r['owner']][0]==l['bbox'][2],'row seam not fence seam')
            seams.append({'left_row':l['name'],'right_row':r['name'],'left_owner':l['owner'],'right_owner':r['owner'],
              'seam_x_dbu':l['bbox'][2],'row_y_dbu':l['bbox'][1],'orientation':l['orientation'],
              'bbox_dbu':[l['bbox'][2]-2240,l['bbox'][1],l['bbox'][2],l['bbox'][3]]})
    for s in seams:
        owners=[n for n,b in boxes.items() if inside(b,s['bbox_dbu'])]
        require(owners==[s['left_owner']] or set(owners)=={s['left_owner']},'tap not uniquely inside left fence')
    return sorted(seams,key=lambda s:(s['row_y_dbu'],s['seam_x_dbu'])),groups,boxes
def validate_native(inst,slot,physical_value,group_required=False):
    r=inst_record(inst)
    require(r['master']==MASTER and r['master_type']=='CORE_WELLTAP' and r['bbox']==slot['bbox_dbu'],'wrong native tap/slot')
    require(r['orientation']==slot['orientation'] and r['status']=='LOCKED' and r['source']=='DIST'
      and r['fixed'] and r['physical_only']==physical_value,'native orientation/status semantics differ')
    require(dict(r['pins'])==PG,'tap PG connections differ')
    if group_required:require(r['group'] is None,'new tap must retain native ungrouped fixed-cell behavior')
    return r
def apply(block,db,args):
    require(block.getDbUnitsPerMicron()==2000,'unexpected DBU')
    require(all(odb.dbStringProperty.find(block,k) is None for k in PROPERTY_KEYS),'boundary proof already present')
    require(not any(i.getName().startswith(PREFIX) for i in block.getInsts()),'boundary prefix already present')
    cfg=json.loads(args.config.read_text());spec=json.loads(args.regions.read_text());contract=load_contract(args.contract)
    require(cfg.get('REGIONS_BOUNDARY_FILLTIES') is True,'enabled selector missing')
    require(Path(cfg['REGIONS_FILE']).resolve()==args.regions.resolve(),'configuration map differs')
    require(Path(cfg['DESIGN_CONTRACT']).resolve()==args.contract.resolve(),'configuration contract differs')
    source_binding=bound_sources(contract,args.proposal_manifest)
    props=properties(block)
    require(props['functional_regions_file']['value']==str(args.regions.resolve()) and props['functional_regions_sha256']['value']==sha(args.regions),'input region binding differs')
    require(props['functional_design_contract_file']['value']==contract['_binding']['path'] and props['functional_design_contract_sha256']['value']==contract['_binding']['sha256'],'input contract differs')
    before=design_snapshot(block);input_sha=sha(args.input_odb)
    master=db.findMaster(MASTER);require(master is not None,'native filltie missing')
    require(str(master.getType())=='CORE_WELLTAP' and master.getWidth()==2240 and master.getHeight()==7840,'native master size/type differs')
    require(sorted([t.getName(),str(t.getIoType()),str(t.getSigType())] for t in master.getMTerms())
      ==[['VDD','INOUT','POWER'],['VSS','INOUT','GROUND']],'unexpected filltie pins')
    native=[i for i in block.getInsts() if i.getMaster().getName()==MASTER]
    require(native,'no native taps to match')
    physical_values={i.isPhysicalOnly() for i in native};require(len(physical_values)==1,'ambiguous native physical-only semantics')
    physical_value=next(iter(physical_values))
    for i in native:
        rec=inst_record(i)
        require(rec['status']=='LOCKED' and rec['source']=='DIST' and rec['orientation'] in ('R0','MX')
          and dict(rec['pins'])==PG,'native tap phase differs')
    nets={pin:block.findNet(name) for pin,name in PG.items()}
    require(all(n is not None for n in nets.values()),'native PG nets absent')
    require(str(nets['VDD'].getSigType())=='POWER' and str(nets['VSS'].getSigType())=='GROUND','PG net types differ')
    seams,groups,boxes=geometry(block,spec);added=[];slots=[];cost={n:0 for n in REGIONS}
    fixed=[i for i in block.getInsts() if i.isFixed()]
    require(all(i.isFixed() or not i.isPlaced() for i in block.getInsts()),'insertion must precede movable-cell placement')
    for index,slot in enumerate(seams):
        hits=[i for i in fixed if overlap(rect(i.getBBox()),slot['bbox_dbu'])]
        if hits:
            require(len(hits)==1,'multiple fixed overlaps at seam')
            inst=hits[0];old=validate_native(inst,slot,physical_value)
            require(inst.getName() not in {s['instance'] for s in slots},'one tap reused for multiple slots')
            action='reused'
        else:
            name=PREFIX+str(index).zfill(3)+'_'+slot['left_owner']+'_'+slot['right_owner']
            require(block.findInst(name) is None,'duplicate insertion name')
            inst=odb.dbInst.create(block,master,name,True)
            require(inst is not None,'native instance creation failed')
            inst.setOrient(slot['orientation']);inst.setLocation(slot['bbox_dbu'][0],slot['bbox_dbu'][1])
            inst.setPlacementStatus('LOCKED');inst.setSourceType('DIST')
            for pin,net in nets.items():
                term=inst.findITerm(pin);require(term is not None,'missing new native PG terminal');term.connect(net)
            added.append(name);fixed.append(inst);cost[slot['left_owner']]+=1;old=None;action='added'
        new=validate_native(inst,slot,physical_value,action=='added')
        slots.append(dict(slot,index=index,action=action,instance=inst.getName(),before=old,after=new))
    after=design_snapshot(block)
    require(without_additions(after,set(added))==before,'original objects/topology/ports/rows/core/phase properties changed')
    require(sha(args.input_odb)==input_sha,'native source ODB changed')
    proof_dir=args.proof.parent;proof_dir.mkdir(parents=True,exist_ok=True)
    snapshots={}
    for name,snap in [('before',before),('after',after)]:
        path=proof_dir/('boundary-tap-design-'+name+'.json');save(path,snap);snapshots[name]=bind(path)
    proof={'schema_version':1,'mode_id':MODE_ID,'qualified_physical_candidate':False,
      'execution_mode':'isolated_native_smoke' if args.proposal_manifest else 'production',
      'design_contract':contract['_binding'],'source_binding':source_binding,
      'config':bind(args.config),'region_spec':bind(args.regions),'input_odb':bind(args.input_odb),
      'native_master':{'name':MASTER,'width_dbu':2240,'height_dbu':7840,'site_count':2,
        'creation_physical_only_argument':True,'observed_isPhysicalOnly':physical_value,'pg':PG},
      'design_snapshots':snapshots,'design_before_sha256':digest(before),'design_after_sha256':digest(after),
      'post_insertion_metrics':design_metrics(after),
      'slots':slots,'added_instances':added,
      'counts':{'seam_slots':len(slots),'added':len(added),'reused':len(slots)-len(added),'added_sites':2*len(added),
        'added_area_um2':len(added)*2240*7840/2000**2,'added_by_owner':dict(sorted(cost.items()))},
      'preserved':{'original_objects_exact':True,'rows_core_die_exact':True,'ports_nets_except_new_pg_iterms_exact':True,
        'original_group_membership_exact':True,'row_phase_properties_exact':True,'fixed_macro_exact':True},
      'input_odb_unchanged':True}
    save(args.proof,proof)
    for key,value in zip(PROPERTY_KEYS,(MODE_ID,relative(args.proof),sha(args.proof))):odb.dbStringProperty.create(block,key,value)
    odb.write_db(db,str(args.output_odb));odb.write_def(block,str(args.output_def))
    require(sha(args.input_odb)==input_sha,'input changed during serialization')
    print('FUNCTIONAL_BOUNDARY_TAPS slots='+str(len(slots))+' added='+str(len(added))+' reused='+str(len(slots)-len(added)))
    return proof
def boundary_tap_readout(block):
    values={k:odb.dbStringProperty.find(block,k) for k in PROPERTY_KEYS}
    if all(v is None for v in values.values()):
        require(not any(i.getName().startswith(PREFIX) for i in block.getInsts()),'orphan boundary cells')
        return None
    require(all(v is not None for v in values.values()),'partial boundary provenance')
    values={k:v.getValue() for k,v in values.items()};require(values[PROPERTY_KEYS[0]]==MODE_ID,'wrong mode')
    proof_path=ROOT/values[PROPERTY_KEYS[1]]
    require(Path(values[PROPERTY_KEYS[1]]).is_absolute() is False and '..' not in Path(values[PROPERTY_KEYS[1]]).parts,'unsafe proof path')
    require(sha(proof_path)==values[PROPERTY_KEYS[2]],'persisted proof changed')
    proof=json.loads(proof_path.read_text());spec_path=ROOT/proof['region_spec']['path']
    require(sha(spec_path)==proof['region_spec']['sha256'],'selected map changed')
    seams,groups,boxes=geometry(block,json.loads(spec_path.read_text()))
    require(len(seams)==len(proof['slots']),'final seam count differs')
    require({i.getName() for i in block.getInsts() if i.getName().startswith(PREFIX)}==set(proof['added_instances']),'final added tap inventory differs')
    taps=[]
    for expected,slot in zip(seams,proof['slots']):
        require(all(slot[k]==v for k,v in expected.items()),'final row seam differs')
        inst=block.findInst(slot['instance']);require(inst is not None,'boundary tap missing')
        current=validate_native(inst,slot,proof['native_master']['observed_isPhysicalOnly'],slot['action']=='added')
        require(current==slot['after'],'persisted tap changed')
        taps.append(current)
    return {'schema_version':1,'mode_id':MODE_ID,'proof_path':relative(proof_path),'proof_sha256':sha(proof_path),
      'dbu_per_um':block.getDbUnitsPerMicron(),'die_dbu':rect(block.getDieArea()),'core_dbu':rect(block.getCoreArea()),
      'counts':proof['counts'],'taps':taps}
def main():
    p=argparse.ArgumentParser(description=__doc__)
    for name in ('input-odb','output-odb','output-def','proof','config','regions','contract'):p.add_argument('--'+name,required=True,type=Path)
    p.add_argument('--proposal-manifest',type=Path)
    args=p.parse_args()
    for key,value in vars(args).items():
        if isinstance(value,Path):setattr(args,key,value.resolve());require(value.resolve().is_relative_to(ROOT),'all paths must be in repository')
    require(args.input_odb.is_file(),'input ODB missing')
    require(all(not p.exists() for p in [args.output_odb,args.output_def,args.proof]),'outputs must be fresh')
    db=odb.dbDatabase.create();odb.read_db(db,str(args.input_odb));apply(db.getChip().getBlock(),db,args)
if __name__=='__main__':main()
