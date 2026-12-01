#!/usr/bin/env python3
"""Native readback for scoped hold-policy input/checkpoint/output.

Uses the exact copied boundary_taps.design_snapshot, adds its three deliberately
omitted boundary properties, stable named records, placement blockages and master shape
data. Never writes a source ODB. Comparison failures still leave all raw snapshots.
"""
from pathlib import Path
import argparse, hashlib, importlib.util, json, re, sys, traceback

BOUNDARY = ("functional_boundary_taps", "functional_boundary_taps_proof_path",
            "functional_boundary_taps_proof_sha256")

def require(ok, message):
    if not ok: raise RuntimeError("HOLD_POLICY_READBACK: " + message)

def sha(p): return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def save(p, value):
    with Path(p).open("x") as stream:
        json.dump(value, stream, indent=2, sort_keys=True)
        stream.write("\n")

def special_nets(path):
    """Token-exact geometry/attributes; only explicit added-cell connections may differ."""
    text = Path(path).read_text()
    match = re.search(r"(?ms)^SPECIALNETS\s+(\d+)\s*;(.*?)^END SPECIALNETS\s*$", text)
    require(match is not None, "DEF lacks unique SPECIALNETS " + str(path))
    require(len(re.findall(r"(?m)^SPECIALNETS\b", text)) == 1, "ambiguous SPECIALNETS")
    tokens = re.findall(r'"(?:\\.|[^"])*"|\\[^\s]+|[();+]|[^\s();+]+', match[2])
    records = {}; pos = 0
    while pos < len(tokens):
        require(tokens[pos] == "-" and pos + 2 < len(tokens), "malformed special-net record")
        name = tokens[pos + 1]; pos += 2; connections = []
        while tokens[pos] == "(":
            end = tokens.index(")", pos + 1)
            term = tokens[pos + 1:end]
            require(len(term) == 2, "unsupported special-net connection")
            connections.append(term); pos = end + 1
        require(tokens[pos] in {"+", ";"}, "unsupported SPECIALNETS syntax")
        end = tokens.index(";", pos)
        require(name not in records, "duplicate special net")
        records[name] = {"connections": sorted(connections), "clauses": tokens[pos:end]}
        pos = end + 1
    require(len(records) == int(match[1]), "special-net count mismatch")
    return records

def via_definitions(path):
    text = Path(path).read_text()
    matches = re.findall(r"(?ms)^VIAS\s+\d+\s*;(.*?)^END VIAS\s*$", text)
    require(len(matches) <= 1, "ambiguous VIAS section")
    return re.findall(r'"(?:\\.|[^"])*"|\\[^\s]+|[();+]|[^\s();+]+',
                      matches[0]) if matches else []

def properties(odb, block):
    result = {}
    for name in BOUNDARY:
        matches = []
        for kind, cls in (("string", odb.dbStringProperty), ("bool", odb.dbBoolProperty),
                          ("int", odb.dbIntProperty), ("double", odb.dbDoubleProperty)):
            prop = cls.find(block, name)
            if prop is not None: matches.append({"type": kind, "value": prop.getValue()})
        require(len(matches) == 1, "missing/ambiguous boundary property " + name)
        result[name] = matches[0]
    return result

def read_phase(odb, helper, odb_path, def_path):
    before = sha(odb_path); def_before = sha(def_path)
    db = odb.dbDatabase.create()
    odb.read_db(db, str(odb_path))
    block = db.getChip().getBlock()
    snapshot = helper.design_snapshot(block)
    snapshot["boundary_properties"] = properties(odb, block)
    snapshot["object_names"] = {
        "instances": sorted(i.getName() for i in block.getInsts()),
        "rows": sorted(r.getName() for r in block.getRows()),
        "ports": sorted(p.getName() for p in block.getBTerms()),
        "groups": sorted(g.getName() for g in block.getGroups()),
        "regions": sorted(r.getName() for r in block.getRegions())}
    for kind, names in snapshot["object_names"].items():
        require(len(names) == len(set(names)), "ambiguous stable names: " + kind)
    snapshot["identity_evidence"] = {
        "serialized": "unique stable names plus complete physical/connectivity records",
        "unnamed_blockages": "complete geometry/attribute multiset",
        "persistent_numeric_id": "not exposed by the pinned Python bindings",
        "same_process": "unchanged Tcl cget-this preservation guard; pointers are not compared across reopens"}
    snapshot["pin_types"] = {i.getName(): {
        t.getMTerm().getName(): [str(t.getMTerm().getIoType()), str(t.getSigType())]
        for t in i.getITerms()} for i in block.getInsts()}
    snapshot["blockages"] = sorted(
        ["unnamed_blockage", helper.rect(b.getBBox()), bool(b.isSoft()),
         b.getInstance().getName() if b.getInstance() else None,
         b.getMaxDensity(), bool(b.isPushedDown()), bool(b.isSystemReserved())] for b in block.getBlockages())
    masters = {}
    for inst in block.getInsts():
        master = inst.getMaster()
        if master.getName() in masters: continue
        require(not list(master.getPolygonObstructions()),
                "unsupported polygon master obstruction " + master.getName())
        obstructions = []
        for box in master.getObstructions():
            layer = box.getTechLayer()
            require(layer is not None and str(layer.getType()) != "OVERLAP",
                    "unsupported placement OVERLAP obstruction " + master.getName())
            rectangle = helper.rect(box)
            require(0 <= rectangle[0] < rectangle[2] <= master.getWidth()
                    and 0 <= rectangle[1] < rectangle[3] <= master.getHeight(),
                    "out-of-bound master obstruction " + master.getName())
            obstructions.append([layer.getName(), str(layer.getType()), *rectangle])
        site = master.getSite()
        masters[master.getName()] = {"width": master.getWidth(), "height": master.getHeight(),
            "site": site.getName() if site else None,
            "symmetry": [bool(master.getSymmetryX()), bool(master.getSymmetryY()),
                         bool(master.getSymmetryR90())], "obstructions": sorted(obstructions)}
    snapshot["masters"] = masters
    snapshot["specialnets_def"] = special_nets(def_path)
    snapshot["via_definitions"] = via_definitions(def_path)
    require(sha(odb_path) == before and sha(def_path) == def_before, "readback modified input")
    return {"odb": {"path": str(odb_path), "sha256": before},
            "def": {"path": str(def_path), "sha256": def_before}, "snapshot": snapshot}


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    for phase in ("input","assigned","output"):
        parser.add_argument("--"+phase+"-odb",type=Path,required=True)
        parser.add_argument("--"+phase+"-def",type=Path,required=True)
    parser.add_argument("--report-dir",type=Path,required=True)
    parser.add_argument("--contract",type=Path,required=True)
    args=parser.parse_args()
    import odb
    import boundary_taps as helper
    from design_contract import load_contract
    from post_grt_hold_policy import SOURCE_PATHS
    contract=load_contract(args.contract)
    root=Path(__file__).resolve().parents[1]
    for name in SOURCE_PATHS:
        require(contract["other_inputs_sha256"].get(name)==sha(root/name),"reader dependency not contract-bound: "+name)
    args.report_dir.mkdir()
    files={}
    for phase in ("input","assigned","output"):
        raw=read_phase(odb,helper,getattr(args,phase+"_odb"),getattr(args,phase+"_def"))
        path=args.report_dir/(phase+".json");save(path,raw)
        files[phase]={"path":str(path),"sha256":sha(path)}
    save(args.report_dir/"result.json",{"schema_version":1,"design_contract":contract["_binding"],
         "reader_sha256":sha(__file__),"identity_basis":"complete_stable_named_records",
         "snapshots":files})
if __name__=="__main__":
    main()
