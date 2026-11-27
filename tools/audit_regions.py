#!/usr/bin/env python3
"""Read-only complete final-ODB inventory and functional-region containment audit."""
from pathlib import Path
from collections import Counter
import hashlib
import json
import re
import odb
from reader import click, click_odb
from place_regions import PREFIX, sha

def box_um(box, scale):
    return [box.xMin()/scale,box.yMin()/scale,box.xMax()/scale,box.yMax()/scale]

def contains(outer, inner, eps=1e-8):
    return inner[0]>=outer[0]-eps and inner[1]>=outer[1]-eps and inner[2]<=outer[2]+eps and inner[3]<=outer[3]+eps

def property_value(block, name):
    prop=odb.dbStringProperty.find(block,name)
    if prop is None:
        raise RuntimeError(f"Missing immutable provenance property {name}")
    return prop.getValue()

def inserted_kind(master, master_type):
    short=master.split("__")[-1]
    if re.fullmatch(r"(?:buf|clkbuf|dly[abcd]|inv|clkinv)_\d+",short):
        return "inserted_buffer"
    if re.fullmatch(r"tie[hl](?:_\d+)?",short):
        return "inserted_tie"
    if re.fullmatch(r"(?:fill|fillcap|filltie|decap|endcap|tap|antenna|antennadiode)(?:_\d+)?",short) or master_type in {"CORE_WELLTAP","CORE_SPACER","ENDCAP_PRE","ENDCAP_POST","CORE_ANTENNACELL"}:
        return "inserted_physical"
    return "unknown"

@click.command()
@click.option("--report",required=True,type=click.Path())
@click.option("--check",is_flag=True)
@click_odb
def main(reader,input_db,report,check):
    block=reader.block
    dbu=block.getDbUnitsPerMicron()
    ownership_path=property_value(block,"functional_ownership_file")
    region_path=property_value(block,"functional_regions_file")
    own_sha=sha(ownership_path); region_sha=sha(region_path)
    if own_sha != property_value(block,"functional_ownership_sha256") or region_sha != property_value(block,"functional_regions_sha256"):
        raise RuntimeError("Ownership or region specification changed since floorplanning")
    ownership=json.loads(Path(ownership_path).read_text())
    source_cells=ownership["cells"]
    spec=json.loads(Path(region_path).read_text())["regions"]
    regions={}
    violations=[]
    for group in block.getGroups():
        if not group.getName().startswith(PREFIX):
            violations.append({"kind":"unexpected_group","group":group.getName()})
            continue
        name=group.getName()[len(PREFIX):]
        region=group.getRegion()
        boundaries=list(region.getBoundaries())
        if len(boundaries)!=1:
            raise RuntimeError(f"Expected one boundary for {name}")
        rect=box_um(boundaries[0],dbu)
        regions[name]={"bbox_um":rect,"group_name":group.getName(),"region_type":region.getRegionType(),"group_type":group.getType()}
        if name not in spec or any(abs(a-b)>1/dbu for a,b in zip(rect,spec[name]["bbox_um"])):
            violations.append({"kind":"region_spec_mismatch","region":name})
    if set(regions)!=set(spec):
        violations.append({"kind":"region_set_mismatch"})
    instances=[]; analog=[]
    for inst in block.getInsts():
        name=inst.getName(); master=inst.getMaster(); master_name=master.getName(); master_type=master.getType()
        bbox=box_um(inst.getBBox(),dbu)
        group=inst.getGroup()
        group_name=group.getName() if group is not None else None
        assigned=group_name[len(PREFIX):] if group_name and group_name.startswith(PREFIX) else None
        original=source_cells.get(name)
        original_region=original["region"] if original else None
        if master.isBlock():
            classification="analog"
            assigned="analog"
            contained=bool(original and original_region=="analog")
            analog.append({"name":name,"master":master_name,"bbox_um":bbox})
        else:
            classification="original" if original else inserted_kind(master_name,master_type)
            geometrical=[key for key,item in regions.items() if contains(item["bbox_um"],bbox)]
            if assigned is None and classification=="inserted_physical" and len(geometrical)==1:
                assigned=geometrical[0]
            contained=assigned in regions and contains(regions[assigned]["bbox_um"],bbox)
            if original and original_region != assigned:
                violations.append({"kind":"changed_original_ownership","name":name,"expected":original_region,"actual":assigned})
            if classification=="unknown":
                violations.append({"kind":"unknown_inserted_cell","name":name,"master":master_name})
        if not contained:
            violations.append({"kind":"outside_assigned_region","name":name,"region":assigned,"bbox_um":bbox})
        instances.append({"name":name,"master":master_name,"master_type":master_type,"bbox_um":bbox,"region":assigned,"group_name":group_name,"classification":classification,"original_region":original_region,"contained":contained,"fixed":inst.isFixed(),"placement_status":inst.getPlacementStatus()})
    names={item["name"] for item in instances}
    removed=[{"name":name,**item} for name,item in sorted(source_cells.items()) if name not in names]
    rows=[]
    for row in block.getRows():
        bbox=box_um(row.getBBox(),dbu)
        members=[key for key,item in regions.items() if contains(item["bbox_um"],bbox)]
        rows.append({"name":row.getName(),"bbox_um":bbox,"region":members[0] if len(members)==1 else None})
        if len(members)!=1:
            violations.append({"kind":"row_outside_islands","name":row.getName(),"bbox_um":bbox})
    result={"schema_version":1,"input_odb":{"path":str(Path(input_db).resolve()),"sha256":sha(input_db)},"ownership":{"path":ownership_path,"sha256":own_sha},"region_spec":{"path":region_path,"sha256":region_sha},"script_sha256":sha(__file__),"regions":regions,"instances":instances,"instance_count":len(instances),"analog_macros":analog,"removed_original_instances":removed,"rows":rows,"classification_counts":dict(Counter(i["classification"] for i in instances)),"region_counts":dict(Counter(i["region"] for i in instances)),"violations":violations,"passed":not violations}
    Path(report).write_text(json.dumps(result,indent=2)+"\n")
    print(json.dumps({"region_audit_passed":not violations,"instance_count":len(instances),"classification_counts":result["classification_counts"],"violation_count":len(violations)}))
    if check and violations:
        raise RuntimeError(f"Functional region audit failed: {violations[:12]}")

if __name__=="__main__":
    main()
