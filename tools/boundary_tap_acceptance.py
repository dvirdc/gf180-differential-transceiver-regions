#!/usr/bin/env python3
"""Strict host replay of native boundary-tap preservation and final coverage."""
from pathlib import Path
import hashlib,json,shlex
ROOT=next(p for p in Path(__file__).resolve().parents if (p/"tools/design_contract.py").is_file() and (p/"physical").is_dir())
MODE="gf26e-native-boundary-fillties-v1"
PREFIX="BOUNDARY_TAP_"
MASTER="gf180mcu_fd_sc_mcu7t5v0__filltie"
PG=[["VDD","VDPWR"],["VSS","VGND"]]
OWNERS={"spi","snapshot","counters","bist","tx","rx","infrastructure"}
POLICY={'schema_version': 1, 'required': True, 'selector': 'REGIONS_BOUNDARY_FILLTIES', 'mode_id': 'gf26e-native-boundary-fillties-v1', 'coverage_scope': 'DIGITAL_MV_ALL_STANDARD_CELL_ACTIVE', 'mv_radius_nm': 15000, 'unproven_is_failure': True, 'coverage_required_for_zero_seams': True}
SOURCES=("tools/boundary_taps.py","tools/read_boundary_taps.py","tools/gf180_regions_flow.py",
 "tools/audit_regions.py","tools/boundary_tap_acceptance.py","tools/digital_tap_coverage.py",
 "tools/boundary_intervals.py","tools/verify_digital_tap_coverage.py","tools/run_librelane.py","scripts/audit_halfduplex_candidate.py")
def require(ok,msg):
    if not ok:raise RuntimeError("Boundary-tap acceptance: "+msg)
def load(p):return json.loads(Path(p).read_text())
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def digest(v):return hashlib.sha256(json.dumps(v,sort_keys=True,separators=(",",":")).encode()).hexdigest()
def keys(v,w,label):require(isinstance(v,dict) and set(v)==set(w),label+" schema differs")
def ibox(v):return isinstance(v,list) and len(v)==4 and all(type(x) is int for x in v) and v[0]<v[2] and v[1]<v[3]
def inside(a,b):return a[0]<=b[0]<b[2]<=a[2] and a[1]<=b[1]<b[3]<=a[3]
def overlap(a,b):return max(a[0],b[0])<min(a[2],b[2]) and max(a[1],b[1])<min(a[3],b[3])
def table(items,key="name"):
    require(isinstance(items,list),"inventory must be list")
    result={x[key]:x for x in items}
    require(len(result)==len(items),"duplicate inventory entry")
    return result
def expected_slots(snapshot,spec):
    require(snapshot["dbu_per_um"]==2000,"wrong DBU")
    require(set(spec["regions"])==OWNERS,"seven fences required")
    boxes={}
    for name,rec in spec["regions"].items():
        raw=rec["bbox_um"];b=[round(x*2000) for x in raw]
        require(ibox(b) and all(abs(x*2000-y)<1e-6 for x,y in zip(raw,b)),"nonintegral fence")
        boxes[name]=b
    rows=[]
    for r in snapshot["rows"]:
        b=r["bbox"];require(ibox(b),"invalid row bbox")
        require(r["site_width"]==r["spacing"]==1120 and r["site_height"]==7840
            and r["direction"]=="HORIZONTAL" and r["orientation"] in ("R0","MX")
            and type(r["sites"]) is int and r["sites"]>0,"invalid native row")
        require(r["origin"]==b[:2] and b[2]-b[0]==r["sites"]*1120 and b[3]-b[1]==7840,"row geometry differs")
        owners=[n for n,box in boxes.items() if inside(box,b)]
        require(len(owners)==1,"row owner ambiguous")
        rows.append(dict(r,owner=owners[0]))
    require(len({r["name"] for r in rows})==len(rows),"duplicate rows")
    result=[]
    for left in rows:
        for right in rows:
            a,b=left["bbox"],right["bbox"]
            if a[2]!=b[0] or a[1::2]!=b[1::2]:continue
            require(left["owner"]!=right["owner"] and left["orientation"]==right["orientation"],"invalid touching rows")
            require(boxes[left["owner"]][2]==boxes[right["owner"]][0]==a[2],"row seam not fence seam")
            box=[a[2]-2240,a[1],a[2],a[3]]
            require([n for n,b in boxes.items() if inside(b,box)]==[left["owner"]],"tap footprint owner differs")
            result.append({"left_row":left["name"],"right_row":right["name"],"left_owner":left["owner"],
             "right_owner":right["owner"],"seam_x_dbu":a[2],"row_y_dbu":a[1],
             "orientation":left["orientation"],"bbox_dbu":box})
    result.sort(key=lambda x:(x["row_y_dbu"],x["seam_x_dbu"]))
    require(len({(x["row_y_dbu"],x["seam_x_dbu"]) for x in result})==len(result),"duplicate seam")
    return result,boxes
def validate_native(record,slot,physical_value,new=False):
    expected_keys=("name","master","master_type","origin","location","orientation","status","source","fixed","placed","physical_only","bbox","group","pins")
    keys(record,expected_keys,"native instance")
    b=slot["bbox_dbu"]
    require(record["master"]==MASTER and record["master_type"]=="CORE_WELLTAP" and record["bbox"]==b,"tap master/footprint differs")
    require(record["orientation"]==slot["orientation"] and record["status"]=="LOCKED" and record["source"]=="DIST"
       and record["fixed"] is True and record["placed"] is True and record["physical_only"] is physical_value,"native semantics differ")
    require(record["location"]==b[:2] and record["origin"]==[b[0],b[1] if slot["orientation"]=="R0" else b[3]],"native transform differs")
    require(record["pins"]==PG,"tap PG differs")
    if new:require(record["group"] is None,"added physical tap must remain ungrouped")
def validate_geometry(proof,before,after,spec):
    """Independent preservation replay; permits smoke metadata, never release eligibility."""
    require(proof["schema_version"]==1 and proof["mode_id"]==MODE,"proof mode differs")
    require(proof["design_before_sha256"]==digest(before) and proof["design_after_sha256"]==digest(after),"snapshot digest differs")
    required=("dbu_per_um","die","core","rows","instances","ports","nets","groups","regions","block_properties")
    keys(before,required,"before snapshot");keys(after,required,"after snapshot")
    require(before["dbu_per_um"]==after["dbu_per_um"]==2000,"snapshot DBU differs")
    expected,boxes=expected_slots(before,spec)
    old=table(before["instances"]);new=table(after["instances"])
    require(old and not any(n.startswith(PREFIX) for n in old),"invalid original inventory")
    require(all(i["fixed"] or not i["placed"] for i in old.values()),"insertion follows movable placement")
    native=[i for i in old.values() if i["master"]==MASTER]
    require(native,"native reference taps absent")
    values={i["physical_only"] for i in native};require(len(values)==1 and all(type(x) is bool for x in values),"native physical-only differs")
    physical_value=next(iter(values))
    require(proof["native_master"]=={"name":MASTER,"width_dbu":2240,"height_dbu":7840,"site_count":2,
      "creation_physical_only_argument":True,"observed_isPhysicalOnly":physical_value,"pg":dict(PG)},"native master proof differs")
    for i in native:
        require(i["status"]=="LOCKED" and i["source"]=="DIST" and i["orientation"] in ("R0","MX")
          and i["fixed"] is True and i["pins"]==PG,"native reference PG/status differs")
    require(len(proof["slots"])==len(expected),"slot count differs")
    added=[];reused=[];cost={n:0 for n in OWNERS}
    for index,(slot,expect) in enumerate(zip(proof["slots"],expected)):
        keys(slot,(*expect,"index","action","instance","before","after"),"slot")
        require(all(slot[k]==v for k,v in expect.items()) and slot["index"]==index,"slot geometry/order differs")
        hits=[i for i in old.values() if i["fixed"] and overlap(i["bbox"],slot["bbox_dbu"])]
        if hits:
            require(len(hits)==1 and slot["action"]=="reused" and slot["before"]==hits[0],"invalid slot reuse")
            name=hits[0]["name"];require(slot["instance"]==name and slot["after"]==hits[0],"reused tap changed")
            validate_native(hits[0],slot,physical_value);reused.append(name)
        else:
            name=PREFIX+str(index).zfill(3)+"_"+slot["left_owner"]+"_"+slot["right_owner"]
            require(slot["action"]=="added" and slot["instance"]==name and slot["before"] is None and name not in old,"invalid addition")
            validate_native(slot["after"],slot,physical_value,True);added.append(name);cost[slot["left_owner"]]+=1
        require(name in new and new[name]==slot["after"],"after snapshot omits or changes slot")
    require(len(set(added+reused))==len(expected) and proof["added_instances"]==added,"duplicate/incorrect tap inventory")
    require(set(new)==set(old)|set(added),"extra/deleted instance")
    require(all(new[n]==r for n,r in old.items()),"original instance changed")
    reduced=json.loads(json.dumps(after));reduced["instances"]=[i for i in reduced["instances"] if i["name"] not in added]
    for n in reduced["nets"]:n[3]=[v for v in n[3] if v[0] not in added]
    for g in reduced["groups"]:g[3]=[n for n in g[3] if n not in added]
    require(reduced==before,"original topology/ports/regions/rows/core/properties changed")
    require(proof["counts"]=={"seam_slots":len(expected),"added":len(added),"reused":len(reused),
       "added_sites":2*len(added),"added_area_um2":len(added)*2240*7840/2000**2,
       "added_by_owner":dict(sorted(cost.items()))},"count/capacity receipt differs")
    require(proof["input_odb_unchanged"] is True and proof["preserved"]=={
      "original_objects_exact":True,"rows_core_die_exact":True,"ports_nets_except_new_pg_iterms_exact":True,
      "original_group_membership_exact":True,"row_phase_properties_exact":True,"fixed_macro_exact":True},"preservation receipt differs")
    require(proof["post_insertion_metrics"]==snapshot_metrics(after),"post-insertion physical metrics differ")
    return expected
def snapshot_metrics(snapshot):
    units=snapshot["dbu_per_um"]
    area=lambda b:(b[2]-b[0])*(b[3]-b[1])/units**2
    instances=snapshot["instances"];macro=[i for i in instances if i["master_type"].startswith("BLOCK")]
    std=[i for i in instances if not i["master_type"].startswith("BLOCK")]
    require(len(macro)==1 and all(i["master_type"].startswith(("CORE","ENDCAP")) for i in std),"unknown metrics class")
    core_area=area(snapshot["core"]);macro_area=sum(area(i["bbox"]) for i in macro)
    std_area=sum((i["bbox"][2]-i["bbox"][0])*(i["bbox"][3]-i["bbox"][1]) for i in std)/units**2
    taps=[i for i in std if i["master_type"]=="CORE_WELLTAP"]
    tap_area=sum((i["bbox"][2]-i["bbox"][0])*(i["bbox"][3]-i["bbox"][1]) for i in taps)/units**2
    require(core_area>macro_area>0,"invalid physical area denominator")
    return {"design__instance__count":len(instances),"design__instance__area":std_area+macro_area,
      "design__instance__count__stdcell":len(std),"design__instance__area__stdcell":std_area,
      "design__instance__count__class:tap_cell":len(taps),"design__instance__area__class:tap_cell":tap_area,
      "design__instance__utilization":(std_area+macro_area)/core_area,"design__instance__utilization__stdcell":std_area/(core_area-macro_area)}
def validate_readout(value,proof,proof_name,proof_sha,before):
    keys(value,("schema_version","mode_id","proof_path","proof_sha256","dbu_per_um","die_dbu","core_dbu","counts","taps"),"native readout")
    require(value["schema_version"]==1 and value["mode_id"]==MODE and value["proof_path"]==proof_name
      and value["proof_sha256"]==proof_sha,"persisted proof differs")
    require(value["dbu_per_um"]==2000 and value["die_dbu"]==before["die"] and value["core_dbu"]==before["core"],"persisted geometry differs")
    require(value["counts"]==proof["counts"] and value["taps"]==[s["after"] for s in proof["slots"]],"persisted taps differ")
def validate_geometry_inventory(geometry,snapshot,region_report,contract):
    """Anchor complete geometry inventory to the independent final ODB snapshot."""
    require(snapshot.get("dbu_per_um")==2000,"final inventory DBU differs")
    native=table(snapshot["instances"]);require(native,"empty final native inventory")
    region=table(region_report["instances"]);require(set(region)==set(native),"final region/native instance names differ")
    orientations={"R0":[1,0,0,1],"R90":[0,-1,1,0],"R180":[-1,0,0,-1],"R270":[0,1,-1,0],
      "MX":[1,0,0,-1],"MY":[-1,0,0,1],"MXR90":[0,1,1,0],"MYR90":[0,-1,-1,0]}
    def nm(value):
        require(type(value) is int and value%2==0,"noninteger-nm native geometry")
        return value//2
    def transform(row):
        require(row["orientation"] in orientations,"unknown native orientation")
        return orientations[row["orientation"]]+[nm(v) for v in row["origin"]]
    macro=contract["macro"];analog_name=macro["instance_name"]
    require(analog_name in native and native[analog_name]["master"]==macro["cell"] and native[analog_name]["fixed"] is True,"contracted analog inventory differs")
    digital={n:r for n,r in native.items() if n!=analog_name}
    actual=table(geometry["inventory"]["instances"])
    require(set(actual)==set(digital) and actual,"geometry silently omits/adds digital instance")
    pg_names={"VDD","VSS","VNW","VPW"}
    for name,row in native.items():
        audited=region[name]
        require(audited["master"]==row["master"] and audited["master_type"]==row["master_type"]
          and audited["bbox_um"]==[v/2000 for v in row["bbox"]] and audited["fixed"] is row["fixed"],"final native/region identity differs")
    for name,row in digital.items():
        item=actual[name]
        require(item["native_record"]==row,"geometry native record differs")
        require(item["master"]==row["master"] and item["master_type"]==row["master_type"]
          and item["physical_only"] is row["physical_only"] and item["transform"]==transform(row)
          and item["bbox_nm"]==[nm(v) for v in row["bbox"]]
          and item["pg_pins"]==[v for v in row["pins"] if v[0] in pg_names],"geometry/native leaf mapping differs")
    excluded=geometry["inventory"]["excluded_analog"]
    require(len(excluded)==1 and excluded[0]["name"]==analog_name and excluded[0]["master"]==macro["cell"]
      and excluded[0]["transform"]==transform(native[analog_name]) and excluded[0]["native_record"]==native[analog_name],"analog exclusion differs")
    return {"digital_instances":len(digital),"analog_instances":1,"native_total":len(native)}

def validate_pg_seeds(geometry,snapshot,lef_text):
    """Bind raw PG seeds to actual top BTerms and complete exported LEF pins."""
    import re
    from fractions import Fraction
    from collections import Counter
    ports={row[0]:row for row in snapshot["ports"]}
    require(len(ports)==len(snapshot["ports"]),"duplicate native top port")
    metals={"Metal1":34,"Metal2":36,"Metal3":42,"Metal4":46}
    def rect(b):return {"hull_nm":[[b[0],b[1]],[b[0],b[3]],[b[2],b[3]],[b[2],b[1]]],"holes_nm":[]}
    def canon(poly):
        require(isinstance(poly,dict) and set(poly)=={"hull_nm","holes_nm"} and not poly["holes_nm"],"PG pin must be simple rectangle")
        points=[tuple(x) for x in poly["hull_nm"]]
        require(len(points)==4 and all(len(x)==2 and all(type(v) is int for v in x) for x in points),"invalid PG pin")
        return min(tuple(v[i:]+v[:i]) for v in (points,list(reversed(points))) for i in range(4))
    expected=[];native_boxes={}
    for rail,sig in (("VDPWR","POWER"),("VGND","GROUND")):
        require(rail in ports and ports[rail][2]==sig and ports[rail][3]==rail,"native PG seed net differs")
        boxes=[]
        for status,items in ports[rail][4]:
            require(status in ("PLACED","FIRM","LOCKED","COVER"),"native PG pin unplaced")
            for layer,*box in items:
                require(layer in metals and len(box)==4 and all(type(v) is int and v%2==0 for v in box),"native PG box invalid")
                boxes.append((metals[layer],[v//2 for v in box]))
        require(boxes,"native PG pin shapes absent");native_boxes[rail]=boxes
        match=re.search(r"\bPIN\s+"+rail+r"\s(.*?)\bEND\s+"+rail+r"\b",lef_text,re.S)
        require(match and re.search(r"\bUSE\s+"+sig+r"\s*;",match[1]),"exported PG pin absent/wrong type")
        layer=None;found=0
        for token,values in re.findall(r"\b(LAYER|RECT|POLYGON|PATH|VIA)\s+([^;]+);",match[1]):
            if token=="LAYER":
                layer=values.strip();require(layer in metals,"unsupported LEF PG layer")
            else:
                require(token=="RECT" and layer is not None,"unsupported exported PG geometry")
                numbers=[Fraction(v)*1000 for v in values.split()]
                require(len(numbers)==4 and all(v.denominator==1 for v in numbers),"noninteger-nm exported PG box")
                box=[int(v) for v in numbers];require(ibox(box),"invalid exported PG box")
                require(any(k==metals[layer] and inside(b,box) for k,b in boxes),"LEF PG rectangle not in native BTerm")
                expected.append((rail,metals[layer],canon(rect(box))));found+=1
        require(found>0,"exported PG rectangles absent")
    seeds=geometry["electrical"]["seeds"];actual=[]
    for seed in seeds:
        keys(seed,("rail","layer","polygon","native_pin_polygon"),"PG seed")
        rail=seed["rail"];layer=seed["layer"]
        require(rail in native_boxes and any(k==layer and canon(rect(b))==canon(seed["native_pin_polygon"]) for k,b in native_boxes[rail]),"fabricated native PG pin seed")
        actual.append((rail,layer,canon(seed["polygon"])))
    require(Counter(actual)==Counter(expected),"PG seed inventory differs from actual exported pin geometry")
    return len(seeds)

def validate_final_coverage(manifest_path,*,run,config,final_gds,final_odb,contract,current_inputs,resolve_path,region_audit,prelaunch,sources):
    import digital_tap_coverage as coverage
    require(Path(coverage.__file__).resolve()==sources["tools/digital_tap_coverage.py"],"coverage replay module unbound")
    files={};external={}
    def path(value):
        p=Path(resolve_path(value)).resolve()
        require(p.is_relative_to(ROOT) and p.is_file(),"coverage evidence not repository-local: "+str(value))
        files[str(p.relative_to(ROOT))]=sha(p);return p
    def bound(entry):
        keys(entry,("path","sha256"),"coverage binding");p=path(entry["path"])
        require(sha(p)==entry["sha256"],"coverage bytes changed: "+str(p));return p
    mp=path(manifest_path);out=mp.parent;m=load(mp)
    keys(m,("schema_version","mode_id","purpose","run","design_contract","prelaunch","runner","request","final_readback",
      "readback_command","readback_log","native_command","native_log","geometry","coverage","inputs_before","inputs_after",
      "source_unchanged","native_exit_code","readback_exit_code","qualified"),"coverage manifest")
    require(m["schema_version"]==1 and m["mode_id"]=="digital-mv-continuous-body-tap-coverage-v1"
      and m["purpose"]=="final_candidate" and m["run"]==str(run.relative_to(ROOT)) and m["qualified"] is False,"diagnostic evidence cannot qualify")
    require(m["source_unchanged"] is True and type(m["native_exit_code"]) is int and m["native_exit_code"]==0
      and type(m["readback_exit_code"]) is int and m["readback_exit_code"]==0,"coverage execution incomplete")
    require(bound(m["design_contract"])==path(contract["_binding"]["path"]) and m["design_contract"]["sha256"]==contract["_binding"]["sha256"]
      and bound(m["prelaunch"])==path(prelaunch) and bound(m["runner"])==sources["tools/verify_digital_tap_coverage.py"],"coverage execution binding differs")
    named={}
    expected_names={"request":"request.json","final_readback":"final-odb-readback.json","readback_command":"readback-command.json",
      "readback_log":"readback.log","native_command":"native-command.json","native_log":"native.log","geometry":"geometry.json",
      "coverage":"coverage.json","inputs_before":"inputs-before.json","inputs_after":"inputs-after.json"}
    for key,name in expected_names.items():
        pp=bound(m[key]);require(pp==out/name,"coverage artifact location differs");named[key]=pp
    request=load(named["request"])
    keys(request,("schema_version","purpose","top","bindings","helper_sha256","interval_sha256"),"coverage request")
    require(request["schema_version"]==1 and request["purpose"]=="final_candidate" and request["top"]==contract["top"]
      and request["helper_sha256"]==sha(sources["tools/digital_tap_coverage.py"])
      and request["interval_sha256"]==sha(sources["tools/boundary_intervals.py"]),"coverage request source/mode differs")
    required={"final_gds","source_native_gds","final_odb","final_def","final_readback","region_audit","exported_lef",
      "design_contract","prelaunch","export_report","fill_report","final_lvs","final_precheck"}|set(coverage.PINNED_PDK_SHA)
    keys(request["bindings"],required,"coverage request bindings")
    b={}
    for key,entry in request["bindings"].items():
        if key in coverage.PINNED_PDK_SHA:
            keys(entry,("path","sha256"),"pinned library binding")
            pp=Path(resolve_path(entry["path"])).resolve();require(pp.is_file() and sha(pp)==entry["sha256"]==coverage.PINNED_PDK_SHA[key],"pinned PDK artifact changed")
            external[entry["path"]]=entry["sha256"];b[key]=pp
        else:b[key]=bound(entry)
    require(b["final_gds"]==path(final_gds) and b["final_odb"]==path(final_odb) and b["region_audit"]==path(region_audit)
      and b["final_readback"]==named["final_readback"] and b["design_contract"]==path(contract["_binding"]["path"])
      and b["prelaunch"]==path(prelaunch),"coverage request uses foreign final views")
    candidate=path(final_gds).parent.parent
    top=contract["top"]
    require(out==candidate/"tap-coverage" and b["exported_lef"]==candidate/"lef"/(top+".lef")
      and b["export_report"]==candidate/"export.json" and b["fill_report"]==candidate/"gds"/(top+"-comp-fill")/"summary.json"
      and b["final_lvs"]==candidate/"verification/summary.json" and b["final_precheck"]==candidate/"precheck/summary.json","coverage final chain locations differ")
    streams=list(run.glob("*-klayout-streamout/state_in.json"));require(len(streams)==1,"ambiguous final streamout")
    st=load(path(streams[0]));native_gds=list(streams[0].parent.glob("*.klayout.gds"));require(len(native_gds)==1,"native GDS ambiguous")
    require(b["source_native_gds"]==path(native_gds[0]) and b["final_def"]==path(st["def"]) and b["final_odb"]==path(st["odb"]),"native source views differ")
    for key in ("final_lvs","final_precheck"):
        evidence=load(b[key]);require(evidence.get("passed") is True and evidence.get("gds_sha256")==sha(final_gds),"final GDS checks stale")
    export=load(b["export_report"])
    require(export.get("source_gds_sha256")==sha(b["source_native_gds"]) and export.get("design_contract_sha256")==contract["_binding"]["sha256"]
      and export.get("conductive_geometry_unchanged") is True and export.get("labels_unchanged") is True,"export source chain differs")
    expected_libs={"library_gds":("CELL_GDS","d4313d7cc42fe21e8c6ef7dc11fe8c5b17ef2c6e9e1968ccfa397c8aa7ca0335"),
      "library_lef":("CELL_LEFS","47dadf84c21b20f558d043c36271632f07b1c2c2a595b118e2e1050ebb74349b")}
    require(b["technology_lef"]==Path(resolve_path(config["TECH_LEFS"]["nom_*"])).resolve(),"routing tech LEF differs")
    for key,(cfgkey,h) in expected_libs.items():
        require(len(config[cfgkey])==1 and b[key]==Path(resolve_path(config[cfgkey][0])).resolve() and sha(b[key])==h,"unexpected native cell library")
    rb=load(named["final_readback"])
    require(rb.get("schema_version")==1 and rb.get("readout_mode")=="persistence"
      and bound(rb["input_odb"])==path(final_odb) and bound(rb["helper"])==sources["tools/boundary_taps.py"]
      and bound(rb["reader"])==sources["tools/read_boundary_taps.py"],"final persisted ODB readback differs")
    final_region=load(region_audit)
    require(rb["boundary_taps"]==final_region.get("boundary_taps"),"native final readbacks disagree")
    for key in ("readback","native"):
        cmd=load(named[key+"_command"])
        require(cmd.get("schema_version")==1 and isinstance(cmd.get("argv"),list) and isinstance(cmd.get("native_argv"),list),"coverage command schema differs")
        argv=cmd["argv"];native=cmd["native_argv"]
        require(len(argv)==len(native)+3 and Path(argv[0]).name.startswith("python") and argv[1]=="-B"
          and path(argv[2])==sources["tools/run_librelane.py"] and argv[3:]==native,"wrapper execution differs")
        if key=="readback":
            require(len(native)==9 and native[:4]==["openroad","-exit","-no_splash","-python"]
              and path(native[4])==sources["tools/read_boundary_taps.py"] and path(native[5])==path(final_odb)
              and native[6]=="--report" and path(native[7])==named["final_readback"] and native[8]=="--persistence-readout"
              and bound(cmd["input_odb"])==path(final_odb) and bound(cmd["reader"])==sources["tools/read_boundary_taps.py"],"final readback command differs")
        else:
            require(len(native)==7 and native[:2]==["--precheck-python","-B"]
              and path(native[2])==sources["tools/digital_tap_coverage.py"] and native[3]=="--request"
              and path(native[4])==named["request"] and native[5]=="--out-dir"
              and Path(resolve_path(native[6])).resolve()==out and bound(cmd["request"])==named["request"]
              and bound(cmd["helper"])==sources["tools/digital_tap_coverage.py"] and bound(cmd["interval"])==sources["tools/boundary_intervals.py"],"coverage native command differs")
    before=load(named["inputs_before"]);after=load(named["inputs_after"])
    keys(before,("repository","external"),"coverage before bindings")
    require(before==after and before["external"]==external,"coverage inputs changed")
    for name,h in before["repository"].items():
        require(not Path(name).is_absolute() and ".." not in Path(name).parts and sha(path(ROOT/name))==h,"coverage source drift")
    required_paths=set(sources.values())|{ROOT/"physical/boundary_tap_policy.json",path(contract["_binding"]["path"]),path(prelaunch),path(region_audit),
      path(run/"resolved.json"),path(streams[0])}|{v for k,v in b.items() if k not in coverage.PINNED_PDK_SHA and k!="final_readback"}
    require(all(before["repository"].get(str(pp.relative_to(ROOT)))==sha(pp) for pp in required_paths),"coverage omitted required source input")
    geometry=load(named["geometry"]);recorded=load(named["coverage"])
    require(geometry.get("schema_version")==1 and geometry.get("scope")=="DIGITAL_MV_ALL_STANDARD_CELL_ACTIVE"
      and geometry.get("purpose")=="final_candidate" and geometry.get("top")==contract["top"]
      and geometry.get("sources")==request["bindings"],"geometry inventory provenance/scope differs")
    require(geometry.get("source_eligibility",{}).get("helper_sha256")==request["helper_sha256"]
      and geometry.get("source_eligibility",{}).get("interval_sha256")==request["interval_sha256"],"geometry helper source differs")
    validate_geometry_inventory(geometry,rb["design_snapshot"],final_region,contract)
    validate_pg_seeds(geometry,rb["design_snapshot"],b["exported_lef"].read_text())
    replay=coverage.replay_geometry(geometry)
    require(replay==recorded,"host geometric replay disagrees")
    require(recorded.get("production_eligible") is True and recorded.get("geometric_pass") is True
      and recorded.get("violations")==[],"complete positive final digital-MV coverage missing")
    return {"passed":True,"scope":"DIGITAL_MV_ALL_STANDARD_CELL_ACTIVE","final_gds_sha256":sha(final_gds),
      "final_odb_sha256":sha(final_odb),"manifest":{"path":str(mp.relative_to(ROOT)),"sha256":sha(mp)},
      "inventory_counts":recorded["inventory_counts"],"tap_counts":recorded["tap_counts"],
      "pg_summary":recorded["pg_summary"],"edge_counts":recorded["edge_counts"],
      "external_bindings_sha256":external,"files_sha256":dict(sorted(files.items()))}

def validate_boundary_taps(run,config,contract,current_inputs,region_audit,prelaunch,*,resolve_path,final_gds,coverage_manifest):
    """Production gate; actual final coverage is never bypassed by disabled insertion."""
    require(config.get("REGIONS_BOUNDARY_FILLTIES") is True,"production half-duplex requires boundary fillties enabled")
    
    run=Path(run).resolve();region_audit=Path(region_audit).resolve();prelaunch=Path(prelaunch).resolve()
    files={}
    def path(value):
        p=Path(resolve_path(value)).resolve()
        require(p.is_relative_to(ROOT) and p.is_file(),"non-repository/non-regular evidence: "+str(value))
        files[str(p.relative_to(ROOT))]=sha(p);return p
    def bound(entry):
        keys(entry,("path","sha256"),"binding");p=path(entry["path"])
        require(entry["sha256"]==sha(p),"changed binding: "+str(p));return p
    def contract_binding(entry):
        require(bound(entry)==path(contract["_binding"]["path"]) and entry["sha256"]==contract["_binding"]["sha256"],"contract binding differs")
    sources={}
    for name in SOURCES:
        p=path(ROOT/name);require(current_inputs.get(name)==sha(p)==contract["other_inputs_sha256"].get(name),"source unbound: "+name);sources[name]=p
    require(Path(__file__).resolve()==sources["tools/boundary_tap_acceptance.py"],"unbound validator location")
    policy=path(ROOT/"physical/boundary_tap_policy.json")
    require(current_inputs.get("physical/boundary_tap_policy.json")==sha(policy)==contract["other_inputs_sha256"].get("physical/boundary_tap_policy.json"),"production policy not contract/prelaunch bound")
    require(load(policy)==POLICY,"production coverage policy differs")
    require(load(path(run/"resolved.json"))==config,"resolved config differs")
    pre=load(path(prelaunch));contract_binding(pre["design_contract"])
    require(pre.get("run")==run.name and pre.get("recorded_before_flow") is True and pre.get("inputs_sha256")==current_inputs,"prelaunch differs")
    capsule=prelaunch.with_name(run.name+"-source")
    for name,h in current_inputs.items():
        require(not Path(name).is_absolute() and ".." not in Path(name).parts and sha(path(capsule/name))==h,"prelaunch capsule differs")
    launch=pre.get("command",[])
    require(not any(x in launch for x in ("--from","--to","--with-initial-state")) and "tools/gf180_regions_flow.py" in launch,"fresh full flow required")
    require(launch.count("--run-tag")==1 and launch[launch.index("--run-tag")+1]==run.name,"run tag differs")
    selected=path(ROOT/pre["selected_config"]);raw=load(selected)
    require(current_inputs.get(str(selected.relative_to(ROOT)))==sha(selected) and raw.get("REGIONS_BOUNDARY_FILLTIES") is True,"selected mode unbound")
    require(raw["REGIONS_FILE"].startswith("dir::"),"explicit selected map required")
    region_path=path(selected.parent/raw["REGIONS_FILE"][5:]);spec=load(region_path)
    require(region_path==path(config["REGIONS_FILE"]) and current_inputs.get(str(region_path.relative_to(ROOT)))==sha(region_path),"map unbound")
    stages=list(run.glob("*-openroad-tapendcapinsertion"));require(len(stages)==1,"tap stage ambiguous")
    stage=stages[0];cfg=load(path(stage/"config.json"));sin=load(path(stage/"state_in.json"));sout=load(path(stage/"state_out.json"))
    require(cfg.get("REGIONS_BOUNDARY_FILLTIES") is True and path(cfg["REGIONS_FILE"])==region_path
      and path(cfg["DESIGN_CONTRACT"])==path(contract["_binding"]["path"]),"native stage config differs")
    commands=[shlex.split(v) for v in path(stage/"COMMANDS").read_text().splitlines() if v.strip()]
    native=load(path(stage/"boundary-tap-native-output.json"))
    keys(native,("schema_version","native_output_sha256","native_odb","native_def","final_odb","final_def"),"native output receipt")
    require(native["schema_version"]==1,"native output schema")
    for n,h in native["native_output_sha256"].items():require(sha(path(n))==h,"native pre-insertion bytes changed")
    input_odb=path(native["native_odb"]);output_odb=path(native["final_odb"]);output_def=path(native["final_def"])
    require(input_odb.parent==stage/"native-tapendcap" and path(native["native_def"]).parent==input_odb.parent
      and output_odb==path(sout["odb"]) and output_def==path(sout["def"]) and output_odb.parent==output_def.parent==stage,"native output views differ")
    require(set(map(path,native["native_output_sha256"]))=={input_odb,path(native["native_def"]),path(stage/"config.json"),path(stage/"state_in.json")},"native input set differs")
    proof_path=path(stage/"boundary-tap-proof.json");proof=load(proof_path);contract_binding(proof["design_contract"])
    require(proof.get("execution_mode")=="production" and proof.get("qualified_physical_candidate") is False,"smoke proof cannot qualify")
    expected_sources={str(sources[n].relative_to(ROOT)):sha(sources[n]) for n in ("tools/boundary_taps.py","tools/read_boundary_taps.py")}
    require(proof["source_binding"]=={"kind":"contract","required_sources_sha256":expected_sources},"producer source binding differs")
    require(bound(proof["config"])==stage/"config.json" and bound(proof["region_spec"])==region_path
      and bound(proof["input_odb"])==input_odb,"proof inputs differ")
    snaps={}
    for label in ("before","after"):
        pp=bound(proof["design_snapshots"][label]);require(pp==stage/("boundary-tap-design-"+label+".json"),"snapshot path differs");snaps[label]=load(pp)
    validate_geometry(proof,snaps["before"],snaps["after"],spec)
    postmetrics=load(path(stage/"boundary-tap-post-metrics.json"))
    keys(postmetrics,("schema_version","input_odb","metrics"),"post metrics")
    require(postmetrics["schema_version"]==1 and bound(postmetrics["input_odb"])==output_odb
      and postmetrics["metrics"]==proof["post_insertion_metrics"]
      and all(sout["metrics"].get(k)==v for k,v in postmetrics["metrics"].items()),"native state metrics stale")
    proof_name=str(proof_path.relative_to(ROOT));proof_sha=sha(proof_path)
    producer=load(path(stage/"boundary-tap-producer-command.json"))
    keys(producer,("schema_version","argv","helper","input_odb"),"producer command")
    require(producer["schema_version"]==1 and bound(producer["helper"])==sources["tools/boundary_taps.py"] and bound(producer["input_odb"])==input_odb,"producer command bindings differ")
    argv=producer["argv"]
    require(len(argv)==19 and Path(argv[0]).name=="openroad" and argv[1:4]==["-exit","-no_splash","-python"]
      and path(argv[4])==sources["tools/boundary_taps.py"],"producer argv differs")
    expected={"--input-odb":input_odb,"--output-odb":output_odb,"--output-def":output_def,"--proof":proof_path,
      "--config":stage/"config.json","--regions":region_path,"--contract":path(contract["_binding"]["path"])}
    require(set(argv[5::2])==set(expected) and len(argv[5::2])==len(expected)
      and all(path(argv[argv.index(k)+1])==v for k,v in expected.items()) and commands.count(argv)==1,"producer flags/execution differ")
    require("FUNCTIONAL_BOUNDARY_TAPS slots="+str(proof["counts"]["seam_slots"])+" added="+str(proof["counts"]["added"])+" reused="+str(proof["counts"]["reused"])
      in path(stage/"boundary-tap-producer.log").read_text(),"producer completion missing")
    rbpath=path(stage/"boundary-tap-output-readback.json");rb=load(rbpath)
    keys(rb,("schema_version","readout_mode","input_odb","helper","reader","boundary_taps","design_snapshot"),"readback")
    require(rb["schema_version"]==1 and rb["readout_mode"]=="immediate" and bound(rb["input_odb"])==output_odb and bound(rb["helper"])==sources["tools/boundary_taps.py"]
      and bound(rb["reader"])==sources["tools/read_boundary_taps.py"] and rb["design_snapshot"]==snaps["after"],"serialized snapshot/input differs")
    validate_readout(rb["boundary_taps"],proof,proof_name,proof_sha,snaps["before"])
    rc=load(path(stage/"boundary-tap-output-readback-command.json"))
    keys(rc,("schema_version","argv","input_odb","reader"),"readback command")
    require(rc["schema_version"]==1 and bound(rc["input_odb"])==output_odb and bound(rc["reader"])==sources["tools/read_boundary_taps.py"],"readback command binding differs")
    ra=rc["argv"]
    require(len(ra)==8 and Path(ra[0]).name=="openroad" and ra[1:4]==["-exit","-no_splash","-python"]
      and path(ra[4])==sources["tools/read_boundary_taps.py"] and path(ra[5])==output_odb
      and ra[6]=="--report" and path(ra[7])==rbpath and commands.count(ra)==1,"readback execution differs")
    require("FUNCTIONAL_BOUNDARY_TAPS_OUTPUT_READBACK taps="+str(proof["counts"]["seam_slots"])+" unchanged=true"
      in path(stage/"boundary-tap-output-readback.log").read_text(),"readback completion missing")
    # The native tap TCL must precede both added commands; no unrelated extra commands allowed.
    require(len(commands)==3 and commands[1:]==[argv,ra] and Path(commands[0][0]).name=="openroad"
      and any(v.endswith("/tapcell.tcl") for v in commands[0]),"unexpected native tap-stage command sequence")
    path(stage/"openroad-tapendcapinsertion.log")
    final=load(path(region_audit));contract_binding(final["design_contract"])
    require(final["script_sha256"]==sha(sources["tools/audit_regions.py"]),"final readout source differs")
    final_odb=bound(final["input_odb"])
    streams=list(run.glob("*-klayout-streamout/state_in.json"));require(len(streams)==1,"final streamout missing")
    require(path(load(path(streams[0]))["odb"])==final_odb,"final audited ODB differs")
    validate_readout(final.get("boundary_taps"),proof,proof_name,proof_sha,snaps["before"])
    # Geometry helper implements independent complete evidence replay. Import is source-bound above.
    geometry=validate_final_coverage(coverage_manifest,run=run,config=config,final_gds=path(final_gds),final_odb=final_odb,
       contract=contract,current_inputs=current_inputs,resolve_path=resolve_path,region_audit=region_audit,
       prelaunch=prelaunch,sources=sources)
    require(geometry.get("passed") is True and geometry.get("scope")=="DIGITAL_MV_ALL_STANDARD_CELL_ACTIVE","complete positive final coverage missing")
    for name,h in geometry["files_sha256"].items():
        pp=path(ROOT/name);require(sha(pp)==h,"coverage artifact changed")
    return {"passed":True,"enabled":True,"mode_id":MODE,"proof":{"path":proof_name,"sha256":proof_sha},
      "counts":proof["counts"],"digital_mv_coverage":geometry,"files_sha256":dict(sorted(files.items()))}
