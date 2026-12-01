#!/usr/bin/env python3
"""Opt-in, source-bound 82-row phase before functional region cutting.

Only the reviewed GF26e 1x2 lattice is accepted. Source and selected config
must be bound in the design contract; this proof alone is not qualification.
"""
from pathlib import Path
import hashlib
import json
import odb
import utl
from design_contract import ROOT, sha

PHASE_ID = "gf26e-1x2-origin3.36-82rows-v1"

def require(ok, message):
    if not ok:
        raise RuntimeError("Row phase: " + message)

def rect(box):
    return [box.xMin(), box.yMin(), box.xMax(), box.yMax()]

def digest(value):
    return hashlib.sha256(json.dumps(value, sort_keys=True, separators=(",", ":")).encode()).hexdigest()

def row_record(row):
    site = row.getSite()
    return {"name": row.getName(), "origin": list(row.getOrigin()),
            "orientation": str(row.getOrient()), "direction": str(row.getDirection()),
            "spacing": row.getSpacing(), "sites": row.getSiteCount(),
            "site": site.getName(), "site_width": site.getWidth(),
            "site_height": site.getHeight(), "bbox": rect(row.getBBox())}

def design_snapshot(block):
    instances = []
    for inst in block.getInsts():
        instances.append([inst.getName(), inst.getMaster().getName(),
            list(inst.getOrigin()), str(inst.getOrient()), str(inst.getPlacementStatus()),
            inst.isFixed(), rect(inst.getBBox()),
            sorted([t.getMTerm().getName(), t.getNet().getName() if t.getNet() else None] for t in inst.getITerms())])
    ports = []
    for port in block.getBTerms():
        pins = []
        for pin in port.getBPins():
            pins.append([str(pin.getPlacementStatus()), sorted([b.getTechLayer().getName(), *rect(b)] for b in pin.getBoxes())])
        ports.append([port.getName(), str(port.getIoType()), str(port.getSigType()),
                      port.getNet().getName() if port.getNet() else None, sorted(pins)])
    nets = sorted([n.getName(), str(n.getSigType()), n.isSpecial()] for n in block.getNets())
    return {"die": rect(block.getDieArea()), "instances": sorted(instances),
            "ports": sorted(ports), "nets": nets}

def apply_row_phase(block, input_db, proof_path, contract):
    require(contract is not None, "explicit design contract required")
    own = str(Path(__file__).resolve().relative_to(ROOT))
    require(contract["other_inputs_sha256"].get(own) == sha(__file__),
            "executed helper is not contract-bound")
    require(block.getDbUnitsPerMicron() == 2000, "unexpected database units")
    require(not block.getGroups() and not block.getRegions(), "must precede region creation")
    before = design_snapshot(block)
    require(before["die"] == [0, 0, 693280, 650720], "official die differs")
    core_before = rect(block.getCoreArea())
    require(core_before == [1120, 7840, 692160, 642880], "native core differs")
    rows = sorted(block.getRows(), key=lambda r: r.getOrigin()[1])
    require(len(rows) == 81, "requires the original 81 full native rows")
    old = [row_record(r) for r in rows]
    for i, record in enumerate(old):
        expected = {"name": "ROW_" + str(i), "origin": [1120, 7840 * (i + 1)],
                    "orientation": "R0" if i % 2 == 0 else "MX",
                    "direction": "HORIZONTAL", "spacing": 1120, "sites": 617,
                    "site": "GF018hv5v_mcu_sc7", "site_width": 1120, "site_height": 7840,
                    "bbox": [1120, 7840 * (i + 1), 692160, 7840 * (i + 2)]}
        require(record == expected, "native row differs: " + record["name"])
    macro = [i for i in block.getInsts() if i.getMaster().isBlock()]
    require(len(macro) == 1 and macro[0].getName() == "phy" and macro[0].isFixed()
            and macro[0].getMaster().getName() == "gf180_diff_phy"
            and str(macro[0].getOrient()) == "R0"
            and rect(macro[0].getBBox()) == [1120, 4000, 281120, 138000],
            "fixed PHY differs")
    require(all(not i.isPlaced() for i in block.getInsts() if not i.getMaster().isBlock()),
            "phase must precede standard-cell placement")
    input_before = sha(input_db)
    site = rows[0].getSite()
    for row in rows:
        odb.dbRow.destroy(row)
    for i in range(82):
        row = odb.dbRow.create(block, "ROW_" + str(i), site, 1120, 6720 + i * 7840,
                              "R0" if i % 2 == 0 else "MX", "HORIZONTAL", 617, 1120)
        require(row is not None, "native row creation failed")
    expected_core = [1120, 6720, 692160, 649600]
    block.setCoreArea(odb.Rect(*expected_core))
    require(rect(block.getCoreArea()) == expected_core, "stored core update failed")
    after_rows = sorted((row_record(r) for r in block.getRows()), key=lambda r: r["origin"][1])
    require(len(after_rows) == 82, "wrong final row count")
    for i, record in enumerate(after_rows):
        expected = dict(old[min(i, 80)])
        expected.update(name="ROW_" + str(i), origin=[1120, 6720 + i * 7840],
                        orientation="R0" if i % 2 == 0 else "MX",
                        bbox=[1120, 6720 + i * 7840, 692160, 6720 + (i + 1) * 7840])
        require(record == expected, "translated/appended row differs")
    after = design_snapshot(block)
    require(before == after, "topology, instances, ports or die changed")
    require(sha(input_db) == input_before, "input database was modified")
    proof_path = Path(proof_path)
    snapshots = {}
    for label, value in (("before", before), ("after", after)):
        target = proof_path.with_name("row-phase-design-" + label + ".json")
        require(not target.exists(), "refusing to overwrite raw design snapshot")
        target.write_text(json.dumps(value, indent=2) + "\n")
        snapshots[label] = {"path": str(target.resolve().relative_to(ROOT)), "sha256": sha(target)}
    proof = {"schema_version": 2, "phase_id": PHASE_ID, "passed": True,
             "qualified_physical_candidate": False, "design_contract": contract["_binding"],
             "helper": {"path": own, "sha256": sha(__file__)},
             "input_odb": {"path": str(input_db), "sha256": input_before},
             "design_snapshots": snapshots, "dbu_per_um": 2000, "shift_dbu": -1120,
             "core_before": core_before, "core_after": expected_core,
             "rows_before": old, "rows_after": after_rows,
             "design_before_sha256": digest(before), "design_after_sha256": digest(after),
             "instances": len(before["instances"]), "ports": len(before["ports"]),
             "nets": len(before["nets"]), "topology_instances_ports_die_unchanged": True,
             "fixed_macro_unchanged": True, "input_odb_unchanged": True,
             "original_rows_exactly_translated": True, "one_alternating_top_row_added": True,
             "stored_core_matches_row_envelope": True}
    proof_path = Path(proof_path)
    require(not proof_path.exists(), "refusing to overwrite a phase proof")
    proof_path.write_text(json.dumps(proof, indent=2) + "\n")
    odb.dbStringProperty.create(block, "functional_row_phase", PHASE_ID)
    odb.dbStringProperty.create(block, "functional_row_phase_proof_sha256", sha(proof_path))
    odb.dbStringProperty.create(block, "functional_row_phase_proof_path", str(proof_path.resolve().relative_to(ROOT)))
    utl.metric("design__core__bbox", "0.56 3.36 346.08 324.80")
    utl.metric_float("design__core__area", (346.08 - 0.56) * (324.80 - 3.36))
    utl.metric_integer("design__rows", 82)
    utl.metric_integer("design__rows:GF018hv5v_mcu_sc7", 82)
    utl.metric_integer("design__sites", 82 * 617)
    utl.metric_integer("design__sites:GF018hv5v_mcu_sc7", 82 * 617)
    print("FUNCTIONAL_ROW_PHASE " + PHASE_ID + " rows=82 origin_um=3.36 top_um=324.80")
    return proof


def row_phase_readout(block):
    """Read persisted phase evidence from the actual database; disabled returns None."""
    phase = odb.dbStringProperty.find(block, "functional_row_phase")
    if phase is None:
        require(odb.dbStringProperty.find(block, "functional_row_phase_proof_path") is None
                and odb.dbStringProperty.find(block, "functional_row_phase_proof_sha256") is None,
                "incomplete phase provenance")
        return None
    require(phase.getValue() == PHASE_ID, "unreviewed persisted phase")
    values = {}
    for key in ("proof_path", "proof_sha256"):
        prop = odb.dbStringProperty.find(block, "functional_row_phase_" + key)
        require(prop is not None, "missing persisted " + key)
        values[key] = prop.getValue()
    proof = Path(values["proof_path"])
    require(not proof.is_absolute() and ".." not in proof.parts, "proof path is not repository-local")
    require(sha(ROOT / proof) == values["proof_sha256"], "persisted phase proof changed")
    return {"schema_version": 1, "phase_id": phase.getValue(), **values,
            "dbu_per_um": block.getDbUnitsPerMicron(), "die_dbu": rect(block.getDieArea()),
            "core_dbu": rect(block.getCoreArea()),
            "rows": sorted((row_record(r) for r in block.getRows()), key=lambda r: (r["origin"][1], r["origin"][0], r["name"]))}
