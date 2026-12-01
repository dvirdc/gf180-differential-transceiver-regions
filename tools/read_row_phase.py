#!/usr/bin/env python3
"""Read back the completed phase-stage ODB without modifying it."""
from pathlib import Path
import json
from reader import click, click_odb
from design_contract import ROOT, load_contract, sha
import phase_regions_rows as phase_module
from phase_regions_rows import design_snapshot, row_phase_readout, require

@click.command()
@click.option("--report", required=True, type=click.Path())
@click_odb
def main(reader, input_db, report):
    odb_path = Path(input_db).resolve()
    before = sha(odb_path)
    phase = row_phase_readout(reader.block)
    require(phase is not None, "readback requires enabled phase")
    proof = json.loads((ROOT / phase["proof_path"]).read_text())
    contract = load_contract(proof["design_contract"]["path"])
    require(contract["_binding"] == proof["design_contract"], "readback contract changed")
    own = str(Path(__file__).resolve().relative_to(ROOT))
    helper_path = Path(phase_module.__file__).resolve()
    helper = str(helper_path.relative_to(ROOT))
    require(contract["other_inputs_sha256"].get(helper) == sha(helper_path),
            "loaded phase producer is not proof-contract-bound")
    # The enabled flow caller and host validator bind this reader independently.
    # This also permits source-bound readback of a previously completed smoke
    # without retroactively changing that smoke's immutable contract.
    snapshot = design_snapshot(reader.block)
    bound = proof["design_snapshots"]["after"]
    require(sha(ROOT / bound["path"]) == bound["sha256"], "raw after snapshot changed")
    require(snapshot == json.loads((ROOT / bound["path"]).read_text()),
            "serialized native ODB design snapshot differs")
    require(sha(odb_path) == before, "readback modified native output ODB")
    target = Path(report)
    require(not target.exists(), "refusing to overwrite output readback")
    result = {"schema_version": 1,
              "input_odb": {"path": str(odb_path.relative_to(ROOT)), "sha256": before},
              "helper": {"path": helper, "sha256": sha(helper_path)},
              "reader": {"path": own, "sha256": sha(__file__)},
              "row_phase": phase, "design_snapshot": snapshot}
    target.write_text(json.dumps(result, indent=2) + "\n")
    print("FUNCTIONAL_ROW_PHASE_OUTPUT_READBACK rows=" + str(len(phase["rows"])) + " unchanged=true")

if __name__ == "__main__":
    main()
