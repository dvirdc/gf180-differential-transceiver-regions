#!/usr/bin/env python3
"""Host-only, fail-closed acceptance of the reviewed GF26e 82-row phase.

This supplements the full physical audit; it never qualifies a candidate alone.
No OpenDB import or planned geometry substitutes for persisted native readouts.
"""
from pathlib import Path
from decimal import Decimal
import hashlib
import json
import shlex
from design_contract import ROOT, sha

PHASE_ID = "gf26e-1x2-origin3.36-82rows-v1"
DIE = [0, 0, 693280, 650720]
CORE_BEFORE = [1120, 7840, 692160, 642880]
CORE_AFTER = [1120, 6720, 692160, 649600]
REGIONS = {"spi", "snapshot", "counters", "bist", "tx", "rx", "infrastructure"}
SOURCES = ("tools/phase_regions_rows.py", "tools/read_row_phase.py",
           "tools/row_phase_acceptance.py", "tools/place_regions.py",
           "tools/gf180_regions_flow.py", "tools/audit_regions.py",
           "tools/design_contract.py")

def require(ok, message):
    if not ok:
        raise ValueError("Row phase acceptance: " + message)

def load(path):
    return json.loads(Path(path).read_text())

def digest(value):
    return hashlib.sha256(json.dumps(value, sort_keys=True, separators=(",", ":")).encode()).hexdigest()

def keys(value, expected, label):
    require(isinstance(value, dict) and set(value) == set(expected), "unexpected " + label + " schema")

def full_rows(count, start):
    result = []
    for i in range(count):
        y = start + i * 7840
        result.append({"name": "ROW_" + str(i), "origin": [1120, y],
            "orientation": "R0" if i % 2 == 0 else "MX", "direction": "HORIZONTAL",
            "spacing": 1120, "sites": 617, "site": "GF018hv5v_mcu_sc7",
            "site_width": 1120, "site_height": 7840,
            "bbox": [1120, y, 692160, y + 7840]})
    return result

def row_order(row):
    return row["origin"][1], row["origin"][0], row["name"]

def integer_box(value):
    require(isinstance(value, list) and len(value) == 4, "invalid rectangle")
    require(all(type(v) in (int, float) for v in value), "invalid rectangle number")
    scaled = [Decimal(str(v)) * 2000 for v in value]
    require(all(v.is_finite() and v == v.to_integral_value() for v in scaled), "off-DBU rectangle")
    result = list(map(int, scaled))
    require(result[0] < result[2] and result[1] < result[3], "empty rectangle")
    return result

def expected_cut_rows(spec):
    require(set(spec.get("regions", {})) == REGIONS, "not exactly seven regions")
    boxes = {name: integer_box(item["bbox_um"]) for name, item in spec["regions"].items()}
    def overlaps(a, b):
        return a[0] < b[2] and b[0] < a[2] and a[1] < b[3] and b[1] < a[3]
    halo = [-6880, -4000, 289120, 146000]
    for name, b in boxes.items():
        require(CORE_AFTER[0] <= b[0] < b[2] <= CORE_AFTER[2]
                and CORE_AFTER[1] <= b[1] < b[3] <= CORE_AFTER[3], "region outside phased core: " + name)
        require(all((x-1120) % 1120 == 0 for x in (b[0],b[2]))
                and all((y-6720) % 7840 == 0 for y in (b[1],b[3])), "region off selected lattice: " + name)
        require(not overlaps(b, halo), "region intersects fixed PHY halo: " + name)
    names = sorted(boxes)
    require(not any(overlaps(boxes[a],boxes[b]) for i,a in enumerate(names) for b in names[i+1:]),
            "regions overlap")
    result = []
    for row in full_rows(82,6720):
        y = row["origin"][1]
        for name, b in boxes.items():
            if b[1] <= y and y + 7840 <= b[3]:
                item = dict(row)
                item.update(name=row["name"]+"_"+name, origin=[b[0],y],
                            sites=(b[2]-b[0])//1120, bbox=[b[0],y,b[2],y+7840])
                result.append(item)
    require({r["origin"][1] for r in result} == {6720+i*7840 for i in range(82)},
            "selected geometry loses a phased row level")
    return sorted(result,key=row_order)

def validate_design_snapshot(snapshot, contract):
    keys(snapshot, ("die","instances","ports","nets"), "design snapshot")
    require(snapshot["die"] == DIE, "snapshot die differs")
    for key in ("instances","ports","nets"):
        values = snapshot[key]
        require(isinstance(values,list) and values == sorted(values)
                and len({x[0] for x in values}) == len(values), "unordered or duplicate " + key)
    instances = snapshot["instances"]
    require(all(isinstance(i,list) and len(i)==8 for i in instances), "instance record differs")
    macro = [i for i in instances if i[1] == contract["macro"]["cell"]]
    require(len(macro)==1 and macro[0][:7] ==
            ["phy","gf180_diff_phy",[1120,4000],"R0","FIRM",True,[1120,4000,281120,138000]],
            "fixed PHY identity, origin, status or geometry differs")
    for i in instances:
        require(i[7] == sorted(i[7]) and len({x[0] for x in i[7]}) == len(i[7]),
                "duplicate or unordered instance terminals")
        if i[0] != "phy":
            require(i[4] in ("NONE", "UNPLACED") and i[5] is False, "phase did not precede placement")
    expected = contract["expected_mapping"]
    require(sum("__dff" in i[1] for i in instances) == expected["flip_flops"]
            and sum("__icgtp_" in i[1] for i in instances) == expected["total_clock_gates"],
            "state or clock gate count differs")

def validate_geometry(proof, before, after, spec, contract):
    keys(proof, ("schema_version","phase_id","passed","qualified_physical_candidate",
        "design_contract","helper","input_odb","design_snapshots","dbu_per_um","shift_dbu",
        "core_before","core_after","rows_before","rows_after","design_before_sha256",
        "design_after_sha256","instances","ports","nets","topology_instances_ports_die_unchanged",
        "fixed_macro_unchanged","input_odb_unchanged","original_rows_exactly_translated",
        "one_alternating_top_row_added","stored_core_matches_row_envelope"), "proof")
    require(proof["schema_version"] == 2 and proof["phase_id"] == PHASE_ID
            and proof["passed"] is True and proof["qualified_physical_candidate"] is False, "wrong proof identity")
    require(proof["dbu_per_um"] == 2000 and proof["shift_dbu"] == -1120
            and proof["core_before"] == CORE_BEFORE and proof["core_after"] == CORE_AFTER,
            "wrong core translation")
    require(proof["rows_before"] == full_rows(81,7840)
            and proof["rows_after"] == full_rows(82,6720), "not exact 81-to-82 row translation")
    validate_design_snapshot(before,contract)
    validate_design_snapshot(after,contract)
    require(before == after, "topology, instance, port, net or die changed")
    require(proof["design_before_sha256"] == digest(before)
            and proof["design_after_sha256"] == digest(after), "raw snapshot digests differ")
    require(all(type(proof[k]) is int and proof[k] == len(before[k]) for k in ("instances","ports","nets")),
            "raw snapshot counts differ")
    for key in ("topology_instances_ports_die_unchanged","fixed_macro_unchanged",
                "input_odb_unchanged","original_rows_exactly_translated",
                "one_alternating_top_row_added","stored_core_matches_row_envelope"):
        require(proof[key] is True, "producer proof rejected " + key)
    return expected_cut_rows(spec)

def validate_readout(readout, expected_rows, proof_name, proof_sha):
    keys(readout, ("schema_version","phase_id","proof_path","proof_sha256",
                  "dbu_per_um","die_dbu","core_dbu","rows"), "native readout")
    require(readout["schema_version"] == 1 and readout["phase_id"] == PHASE_ID
            and readout["proof_path"] == proof_name and readout["proof_sha256"] == proof_sha,
            "persisted phase properties differ")
    require(readout["dbu_per_um"] == 2000 and readout["die_dbu"] == DIE
            and readout["core_dbu"] == CORE_AFTER, "persisted DBU/die/core differs")
    require(readout["rows"] == expected_rows, "persisted row origins, geometry, site or orientations differ")

def validate_row_phase(run, config, contract, current_inputs, report_path, prelaunch_path, *, resolve_path):
    """Return an archivable receipt, with unchanged disabled behavior and no writes."""
    run, report_path, prelaunch_path = map(lambda p: Path(p).resolve(), (run,report_path,prelaunch_path))
    enabled = config.get("REGIONS_ROW_PHASE_82",False)
    require(type(enabled) is bool, "selector must be a boolean")
    report = load(report_path)
    stages = sorted(run.glob("*-odb-functionalregions"))
    require(len(stages)==1, "missing/ambiguous functional region stage")
    stage = stages[0]
    stage_config = load(stage/"config.json")
    stage_report = load(stage/"region_floorplan.json")
    commands = [shlex.split(line) for line in (stage/"COMMANDS").read_text().splitlines() if line.strip()]
    require(stage_config.get("REGIONS_ROW_PHASE_82",False) is enabled, "stage selector differs")
    if not enabled:
        require("row_phase" not in report and "row_phase" not in stage_report, "disabled phase has native properties")
        require(not any("--row-phase-82" in c or any("read_row_phase.py" in a for a in c) for c in commands),
                "disabled phase executed phase/readback command")
        require(not list(run.rglob("row-phase-*")), "disabled phase has proof/readback evidence")
        return {"passed":True,"enabled":False,"phase_id":None,"files_sha256":{}}

    require(len(commands)==2, "enabled stage must execute exactly producer and output readback")
    files = {}
    def path(value):
        p = Path(resolve_path(value)).resolve()
        require(p.is_relative_to(ROOT) and p.is_file(), "evidence must be a repository-local regular file: " + str(value))
        files[str(p.relative_to(ROOT))] = sha(p)
        return p
    def bound(entry):
        keys(entry, ("path","sha256"), "file binding")
        p = path(entry["path"])
        require(entry["sha256"] == sha(p), "bound bytes changed: " + str(p))
        return p
    def contract_binding(entry):
        p = bound(entry)
        require(p == path(contract["_binding"]["path"])
                and entry["sha256"] == contract["_binding"]["sha256"], "design contract differs")
    def source(name):
        p = path(ROOT/name)
        require(current_inputs.get(name) == sha(p) == contract["other_inputs_sha256"].get(name),
                "source absent from contract/prelaunch: " + name)
        return p
    source_paths = {name:source(name) for name in SOURCES}
    require(Path(__file__).resolve() == source_paths["tools/row_phase_acceptance.py"],
            "validator executed from an unbound location")
    for p in (run/"resolved.json",prelaunch_path,report_path,stage/"config.json",
              stage/"state_in.json",stage/"state_out.json",stage/"COMMANDS",
              stage/"odb-functionalregions.log",stage/"region_floorplan.json"):
        path(p)
    require(load(run/"resolved.json") == config, "resolved configuration differs")
    pre = load(prelaunch_path)
    contract_binding(pre["design_contract"])
    require(pre.get("run") == run.name and pre.get("recorded_before_flow") is True,
            "prelaunch does not identify this run")
    require(pre.get("inputs_sha256") == current_inputs, "prelaunch input map differs")
    launch = pre.get("command",[])
    require("--from" not in launch and "--to" not in launch and "--with-initial-state" not in launch
            and "tools/gf180_regions_flow.py" in launch, "phase requires a full fresh native flow")
    require(launch.count("--run-tag")==1 and launch[launch.index("--run-tag")+1] == run.name,
            "launch run tag differs")
    selected = path(ROOT/pre["selected_config"])
    require(current_inputs.get(str(selected.relative_to(ROOT))) == sha(selected), "selected config not prelaunch bound")
    launch_configs = [v for v in launch if isinstance(v,str) and v.endswith(".json")
                      and Path(v).parts[:1] == ("physical",)]
    require(len(launch_configs)==1 and path(ROOT/launch_configs[0])==selected,
            "selected config differs from executed launch")
    raw = load(selected)
    require(raw.get("REGIONS_ROW_PHASE_82") is True, "selected raw config not enabled")
    require(raw["REGIONS_FILE"].startswith("dir::"), "selected regions must be explicit repository input")
    regions = path(selected.parent/raw["REGIONS_FILE"][5:])
    require(regions == path(config["REGIONS_FILE"]) == path(stage_config["REGIONS_FILE"])
            and current_inputs.get(str(regions.relative_to(ROOT))) == sha(regions), "selected regions differ")
    for cfg in (config,stage_config):
        require(path(cfg["DESIGN_CONTRACT"]) == path(contract["_binding"]["path"]), "native stage contract differs")

    state_in, state_out = load(stage/"state_in.json"),load(stage/"state_out.json")
    input_odb, output_odb, output_def = path(state_in["odb"]),path(state_out["odb"]),path(state_out["def"])
    predecessors = list(run.glob("*-odb-manualmacroplacement/state_out.json"))
    require(len(predecessors)==1, "missing/ambiguous native preceding macro placement")
    predecessor = path(predecessors[0])
    require(int(predecessor.parent.name.split("-",1)[0])+1 == int(stage.name.split("-",1)[0])
            and path(load(predecessor)["odb"])==input_odb
            and input_odb.parent==predecessor.parent, "phase input is not this run's preceding native output")
    require(input_odb != output_odb and output_odb.parent == stage and output_def.parent == stage,
            "native stage views not freshly produced")
    main = [c for c in commands if "-python" in c and
            path(c[c.index("-python")+1]) == source_paths["tools/place_regions.py"]]
    require(len(main)==1 and main[0].count("--row-phase-82")==1, "missing/duplicate enabled native command")
    argv = main[0]
    require(Path(argv[0]).name == "openroad" and "-exit" in argv and "-no_splash" in argv,
            "unexpected native executor")
    def arg(flag):
        require(argv.count(flag)==1 and argv.index(flag)+1<len(argv), "missing/duplicate " + flag)
        return path(argv[argv.index(flag)+1])
    require(arg("--regions")==regions and arg("--report")==stage/"region_floorplan.json"
            and arg("--output-odb")==output_odb and arg("--output-def")==output_def
            and path(argv[-1])==input_odb, "native command views/regions differ")
    ownership = arg("--ownership")
    require(path(stage_report["ownership_file"])==ownership and stage_report["ownership_sha256"]==sha(ownership)
            and path(stage_report["regions_file"])==regions and stage_report["regions_sha256"]==sha(regions)
            and stage_report["input_odb_sha256"]==sha(input_odb), "native floorplan bindings differ")
    contract_binding(stage_report["design_contract"])

    proof_path = path(stage/"row-phase-proof.json")
    proof = load(proof_path)
    contract_binding(proof["design_contract"])
    require(bound(proof["helper"])==source_paths["tools/phase_regions_rows.py"]
            and bound(proof["input_odb"])==input_odb, "phase helper/input binding differs")
    keys(proof["design_snapshots"],("before","after"),"raw snapshot bindings")
    snapshots = {}
    for label in ("before","after"):
        p = bound(proof["design_snapshots"][label])
        require(p == stage/("row-phase-design-"+label+".json"), "misplaced raw design snapshot")
        snapshots[label] = load(p)
    expected_rows = validate_geometry(proof,snapshots["before"],snapshots["after"],load(regions),contract)
    proof_name, proof_sha = str(proof_path.relative_to(ROOT)),sha(proof_path)
    validate_readout(stage_report.get("row_phase"),expected_rows,proof_name,proof_sha)
    require(stage_report.get("original_row_count")==82 and stage_report.get("original_row_level_count")==82
            and stage_report.get("retained_row_level_count")==82 and stage_report.get("new_row_count")==len(expected_rows),
            "native row cutting counts differ")

    readback_path = path(stage/"row-phase-output-readback.json")
    readback = load(readback_path)
    keys(readback,("schema_version","input_odb","helper","reader","row_phase","design_snapshot"),"reopened readback")
    require(readback["schema_version"]==1 and bound(readback["input_odb"])==output_odb
            and bound(readback["helper"])==source_paths["tools/phase_regions_rows.py"]
            and bound(readback["reader"])==source_paths["tools/read_row_phase.py"], "reopened readback bindings differ")
    validate_readout(readback["row_phase"],expected_rows,proof_name,proof_sha)
    require(readback["design_snapshot"]==snapshots["after"], "serialized output changes design snapshot")
    record_path = path(stage/"row-phase-output-readback-command.json")
    record = load(record_path)
    keys(record,("schema_version","argv","input_odb","reader"),"readback command")
    require(record["schema_version"]==1 and bound(record["input_odb"])==output_odb
            and bound(record["reader"])==source_paths["tools/read_row_phase.py"], "readback command binding differs")
    expected_command = ["openroad","-exit","-no_splash","-python"]
    read_argv=record["argv"]
    require(isinstance(read_argv,list) and len(read_argv)==8
            and Path(read_argv[0]).name=="openroad" and read_argv[1:4]==expected_command[1:]
            and path(read_argv[4])==source_paths["tools/read_row_phase.py"]
            and path(read_argv[5])==output_odb and read_argv[6]=="--report"
            and path(read_argv[7])==readback_path and commands.count(read_argv)==1,
            "recorded readback differs from executed command")
    read_log = path(stage/"row-phase-output-readback.log")
    require("FUNCTIONAL_ROW_PHASE_OUTPUT_READBACK rows="+str(len(expected_rows))+" unchanged=true"
            in read_log.read_text(), "native readback completion marker absent")
    require("FUNCTIONAL_ROW_PHASE "+PHASE_ID+" rows=82 origin_um=3.36 top_um=324.80"
            in (stage/"odb-functionalregions.log").read_text(), "native phase execution marker absent")

    require(report.get("script_sha256")==sha(source_paths["tools/audit_regions.py"]),
            "final readout source differs")
    contract_binding(report["design_contract"])
    final_odb = bound(report["input_odb"])
    streams = list(run.glob("*-klayout-streamout/state_in.json"))
    require(len(streams)==1, "missing/ambiguous final streamout")
    path(streams[0])
    require(path(load(streams[0])["odb"])==final_odb, "final actual audited database differs")
    validate_readout(report.get("row_phase"),expected_rows,proof_name,proof_sha)
    old_rows = sorted(report["rows"],key=lambda r:r["name"])
    derived = [{"name":r["name"],"bbox_um":[v/2000 for v in r["bbox"]],
                "region":r["name"].split("_",2)[2]} for r in expected_rows]
    require(old_rows==sorted(derived,key=lambda r:r["name"]), "final region row membership differs")
    pdns = list(run.glob("*-openroad-generatepdn/state_out.json"))
    require(len(pdns)==1, "missing/ambiguous native PDN state")
    pdn_state = load(path(pdns[0]))
    pdn = pdn_state["metrics"]
    pdn_dir = pdns[0].parent
    previous_odb = output_odb
    first, last = int(stage.name.split("-",1)[0]), int(pdn_dir.name.split("-",1)[0])
    require(last>first, "PDN must follow the phase stage")
    for index in range(first+1,last+1):
        steps = [p for p in run.glob(str(index)+"-*") if p.is_dir()]
        require(len(steps)==1, "missing/ambiguous native step before PDN")
        native_step = steps[0]
        native_input = load(path(native_step/"state_in.json"))
        native_output = load(path(native_step/"state_out.json"))
        require(path(native_input["odb"])==previous_odb, "native ODB chain breaks before PDN")
        next_odb = path(native_output["odb"])
        require(next_odb==previous_odb or next_odb.parent==native_step,
                "foreign native ODB in phase-to-PDN chain")
        previous_odb=next_odb
    require(previous_odb==path(pdn_state["odb"]) and previous_odb.parent==pdn_dir,
            "PDN output is not a fresh native database")
    for name in ("state_in.json","config.json","COMMANDS","openroad-generatepdn.log"):
        path(pdn_dir/name)
    for net in ("VGND","VDPWR"):
        key = "design__power_grid_violation__count__net:"+net
        require(type(pdn.get(key)) in (int,float) and pdn[key]==0, "fresh PDN metric missing/nonzero: "+net)
        require(not path(pdn_dir/(net+"-grid-errors.rpt")).read_text().strip(), "PDN grid errors: "+net)
        require("All shapes on net "+net+" are connected." in (pdn_dir/"openroad-generatepdn.log").read_text(),
                "PDN connectivity completion absent: "+net)
    require(type(pdn.get("design__power_grid_violation__count")) in (int,float)
            and pdn["design__power_grid_violation__count"]==0, "fresh total PDN metric missing/nonzero")
    return {"passed":True,"enabled":True,"phase_id":PHASE_ID,
            "proof":{"path":proof_name,"sha256":proof_sha},
            "original_full_rows":81,"phased_full_rows":82,"final_row_segments":len(expected_rows),
            "core_dbu":CORE_AFTER,"files_sha256":dict(sorted(files.items()))}
