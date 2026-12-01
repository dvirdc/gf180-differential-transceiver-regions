#!/usr/bin/env python3
"""Create physical fence groups and cut standard-cell rows to their islands.

Run using pinned OpenROAD -python with LibreLane's odbpy reader on PYTHONPATH.
No circuit connectivity is changed. All bounds and final row cuts are recorded.
"""
from pathlib import Path
import hashlib
import json
import math
import odb
from design_contract import load_contract, REGIONS
from reader import click, click_odb

PREFIX = "functional_"

def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()

def topology_sha(block):
    cells = sorted((i.getName(), i.getMaster().getName(), sorted((t.getMTerm().getName(), t.getNet().getName() if t.getNet() else None) for t in i.getITerms())) for i in block.getInsts())
    ports = sorted((t.getName(), t.getNet().getName() if t.getNet() else None) for t in block.getBTerms())
    return hashlib.sha256(json.dumps([cells, ports], separators=(",", ":")).encode()).hexdigest()

def load_regions(path):
    data = json.loads(Path(path).read_text())
    regions = data["regions"]
    if set(regions) != set(REGIONS):
        raise RuntimeError("Exactly the seven reviewed functional regions are required")
    for name, item in regions.items():
        box = item["bbox_um"]
        if len(box) != 4 or box[2] <= box[0] or box[3] <= box[1]:
            raise RuntimeError(f"Invalid bounds for {name}: {box}")
    names = sorted(regions)
    for i, a in enumerate(names):
        aa = regions[a]["bbox_um"]
        for b in names[i+1:]:
            bb = regions[b]["bbox_um"]
            if aa[0] < bb[2] and bb[0] < aa[2] and aa[1] < bb[3] and bb[1] < aa[3]:
                raise RuntimeError(f"Overlapping regions: {a}, {b}")
    return regions

@click.command()
@click.option("--regions", required=True, type=click.Path(exists=True))
@click.option("--ownership", required=True, type=click.Path(exists=True))
@click.option("--report", required=True, type=click.Path())
@click.option("--row-phase-82", is_flag=True, default=False)
@click_odb
def main(reader, input_db, regions, ownership, report, row_phase_82):
    block = reader.block
    dbu = block.getDbUnitsPerMicron()
    topology_before = topology_sha(block)
    spec = load_regions(regions)
    ownership_data = json.loads(Path(ownership).read_text())
    cells = ownership_data["cells"]
    contract_binding = ownership_data.get("design_contract")
    contract = load_contract(contract_binding["path"]) if contract_binding else None
    if contract and contract["_binding"] != contract_binding:
        raise RuntimeError("Design contract changed since ownership classification")
    macro_snapshot = []
    if contract:
        expected = contract["macro"]
        macros = [i for i in block.getInsts() if i.getMaster().isBlock()]
        if len(macros) != 1:
            raise RuntimeError("Expected exactly one contracted analog macro")
        inst = macros[0]; master = inst.getMaster(); bbox = inst.getBBox()
        if (inst.getName() != expected["instance_name"] or master.getName() != expected["cell"]
                or abs(master.getWidth()/dbu-expected["width_um"]) > 1/dbu
                or abs(master.getHeight()/dbu-expected["height_um"]) > 1/dbu):
            raise RuntimeError("Physical macro identity or dimensions differ from the design contract")
        directions = {p.getName():str(p.getIoType()).lower() for p in master.getMTerms()}
        if directions != expected["pins"]:
            raise RuntimeError("Physical macro pin interface differs from the design contract")
        macro_snapshot = [{"name":inst.getName(), "master":master.getName(),
                           "bbox_um":[bbox.xMin()/dbu,bbox.yMin()/dbu,bbox.xMax()/dbu,bbox.yMax()/dbu],
                           "orientation":str(inst.getOrient()), "fixed":inst.isFixed()}]
        die = block.getDieArea()
        if (not inst.isFixed() or bbox.xMin()<die.xMin() or bbox.yMin()<die.yMin()
                or bbox.xMax()>die.xMax() or bbox.yMax()>die.yMax()):
            raise RuntimeError("Contracted analog macro must be fixed and inside the official die")
    if row_phase_82:
        from phase_regions_rows import apply_row_phase
        apply_row_phase(block, input_db, Path(report).with_name("row-phase-proof.json"), contract)
    if block.getGroups() or block.getRegions():
        raise RuntimeError("Refusing to overwrite existing groups or regions")
    rows = list(block.getRows())
    if not rows:
        raise RuntimeError("No original rows to partition")
    groups = {}
    boxes = {}
    for name, item in spec.items():
        # Clip only full sites/rows below; region bounds remain declared physical bounds.
        box = [round(x * dbu) for x in item["bbox_um"]]
        boxes[name] = box
        region = odb.dbRegion.create(block, PREFIX + name)
        region.setRegionType("EXCLUSIVE")
        odb.dbBox.create(region, *box)
        group = odb.dbGroup.create(region, PREFIX + name)
        group.setType("PHYSICAL_CLUSTER")
        groups[name] = group
    counts = {name: 0 for name in groups}
    unknown = []
    for inst in block.getInsts():
        name = inst.getName()
        item = cells.get(name)
        if item is None:
            unknown.append(name)
            continue
        target = item["region"]
        if target == "analog":
            if not inst.getMaster().isBlock():
                raise RuntimeError(f"Analog ownership assigned to nonmacro {name}")
            continue
        if target not in groups:
            raise RuntimeError(f"No floorplan rectangle for {target}")
        groups[target].addInst(inst)
        counts[target] += 1
    if unknown:
        raise RuntimeError(f"Unclassified pre-floorplan instances: {unknown[:30]}")
    missing = sorted(set(cells) - {i.getName() for i in block.getInsts()})
    if missing:
        raise RuntimeError(f"Mapped instances missing before placement: {missing[:30]}")
    original_row_levels = {row.getOrigin()[1] for row in rows}
    records = []
    retained_row_levels = set()
    areas = {name: 0 for name in groups}
    for row in rows:
        site = row.getSite()
        box = row.getBBox()
        ox, oy = row.getOrigin()
        step = row.getSpacing()
        if row.getDirection() != "HORIZONTAL" or step <= 0:
            raise RuntimeError(f"Unsupported row: {row.getName()}, {row.getDirection()}")
        for name, bounds in boxes.items():
            if oy < bounds[1] or oy + site.getHeight() > bounds[3]:
                continue
            first = max(0, math.ceil((bounds[0] - ox) / step))
            last = min(row.getSiteCount(), math.floor((bounds[2] - ox - site.getWidth()) / step) + 1)
            if last <= first:
                continue
            x = ox + first * step
            new_name = f"{row.getName()}_{name}"
            odb.dbRow.create(block, new_name, site, x, oy, row.getOrient(), row.getDirection(), last - first, step)
            rect = [x, oy, x + (last-first-1)*step + site.getWidth(), oy + site.getHeight()]
            retained_row_levels.add(oy)
            records.append({"name":new_name,"region":name,"bbox_um":[v/dbu for v in rect],"site_count":last-first})
            areas[name] += (rect[2]-rect[0])*(rect[3]-rect[1])/(dbu*dbu)
        odb.dbRow.destroy(row)
    if retained_row_levels != original_row_levels:
        missing_levels = sorted(original_row_levels - retained_row_levels)
        raise RuntimeError(f"Pinned OpenROAD region checks require a row segment at every original row Y; missing levels um: {[y/dbu for y in missing_levels]}")
    for name in groups:
        if not counts[name] or not areas[name]:
            raise RuntimeError(f"Empty region {name}: {counts[name]} instances, {areas[name]} row area")
    topology_after = topology_sha(block)
    if topology_before != topology_after:
        raise RuntimeError("Region floorplanning changed circuit topology")
    record = {"schema_version":2 if contract else 1,"design_contract":contract_binding,"macro_snapshot":macro_snapshot,"topology_before_sha256":topology_before,"topology_after_sha256":topology_after,"input_odb_sha256":sha(input_db),"ownership_file":str(Path(ownership).resolve()),"ownership_sha256":sha(ownership),"regions_file":str(Path(regions).resolve()),"regions_sha256":sha(regions),"dbu_per_um":dbu,"regions":{name:{"bbox_um":spec[name]["bbox_um"],"original_cell_count":counts[name],"row_area_um2":areas[name]} for name in spec},"rows":records,"original_row_count":len(rows),"new_row_count":len(records),"original_row_level_count":len(original_row_levels),"retained_row_level_count":len(retained_row_levels)}
    if row_phase_82:
        from phase_regions_rows import row_phase_readout
        record["row_phase"] = row_phase_readout(block)
    Path(report).write_text(json.dumps(record,indent=2)+"\n")
    # Bind exact manifests to every subsequent ODB; final auditing can discover them.
    odb.dbStringProperty.create(block,"functional_ownership_file",str(Path(ownership).resolve()))
    odb.dbStringProperty.create(block,"functional_ownership_sha256",sha(ownership))
    odb.dbStringProperty.create(block,"functional_regions_file",str(Path(regions).resolve()))
    odb.dbStringProperty.create(block,"functional_regions_sha256",sha(regions))
    if contract:
        odb.dbStringProperty.create(block,"functional_design_contract_file",contract_binding["path"])
        odb.dbStringProperty.create(block,"functional_design_contract_sha256",contract_binding["sha256"])
        odb.dbStringProperty.create(block,"functional_macro_snapshot",json.dumps(macro_snapshot,sort_keys=True))
    print(json.dumps({"functional_region_cell_counts":counts,"row_area_um2":areas,"cut_rows":len(records)}))

if __name__ == "__main__":
    main()
