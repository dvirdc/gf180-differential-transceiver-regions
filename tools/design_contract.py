#!/usr/bin/env python3
"""Strict source-bound contract for a new physical design revision.

Historical flows without a contract retain their original fixed assertions.
A contract is reviewed evidence, never an automatic acceptance of new counts.
"""
from pathlib import Path
import hashlib
import json
import re
from decimal import Decimal, InvalidOperation

ROOT = Path(__file__).resolve().parents[1]
REGIONS = frozenset(("spi", "tx", "rx", "bist", "counters", "snapshot", "infrastructure"))

def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()

def _bound_files(mapping):
    if not isinstance(mapping, dict) or not mapping:
        raise ValueError("Contract source/evidence bindings must be a nonempty object")
    result = {}
    for name, expected in mapping.items():
        path = (ROOT / name).resolve()
        if Path(name).is_absolute() or not path.is_relative_to(ROOT) or not path.is_file():
            raise ValueError(f"Contract requires a present repository-local input: {name}")
        if not isinstance(expected, str) or not re.fullmatch(r"[0-9a-f]{64}", expected):
            raise ValueError(f"Invalid contract SHA256 for {name}")
        if sha(path) != expected:
            raise ValueError(f"Contract input changed: {name}")
        result[str(path)] = expected
    return result

def load_contract(path):
    path = Path(path).resolve()
    if not path.is_relative_to(ROOT):
        raise ValueError("Design contract must be repository-local")
    obj = json.loads(path.read_text())
    required = {"schema_version", "design_id", "top", "rtl_inputs_sha256",
                "other_inputs_sha256", "expected_mapping", "state_regions",
                "macro", "analog_input_regions", "balanced_direct_state_qnets"}
    if set(obj) != required or obj["schema_version"] != 1:
        raise ValueError("Unsupported or incomplete design-contract schema")
    if not isinstance(obj["design_id"], str) or not obj["design_id"] or not isinstance(obj["top"], str):
        raise ValueError("Design contract requires explicit design and top names")
    rtl = _bound_files(obj["rtl_inputs_sha256"])
    other = _bound_files(obj["other_inputs_sha256"])
    if set(rtl) & set(other):
        raise ValueError("Contract input appears in both RTL and other bindings")
    expected = obj["expected_mapping"]
    keys = {"flip_flops", "functional_clock_gates", "balanced_direct_flip_flops", "total_clock_gates"}
    if set(expected) != keys or any(type(expected[k]) is not int or expected[k] < 1 for k in keys):
        raise ValueError("Expected mapping must contain four positive exact counts")
    if expected["total_clock_gates"] != expected["functional_clock_gates"] + 1:
        raise ValueError("Exactly one always-enabled balancing ICG is required")
    if expected["balanced_direct_flip_flops"] > expected["flip_flops"]:
        raise ValueError("Direct FF count exceeds total FF count")
    state = obj["state_regions"]
    if not isinstance(state, dict) or len(state) != expected["flip_flops"]:
        raise ValueError("Exact state Q-net inventory must account for every expected FF")
    if any(not isinstance(q, str) or not q or region not in REGIONS for q, region in state.items()):
        raise ValueError("Invalid state net or region in design contract")
    direct_state = obj["balanced_direct_state_qnets"]
    if (not isinstance(direct_state, list) or len(direct_state) != expected["balanced_direct_flip_flops"]
            or len(direct_state) != len(set(direct_state)) or not set(direct_state) <= set(state)):
        raise ValueError("Exact direct-clock Q-net membership must match the contracted count and state inventory")
    macro = obj["macro"]
    if set(macro) != {"cell", "instance_name", "width_um", "height_um", "pins", "device_counts", "reference_spice"}:
        raise ValueError("Macro contract must bind exact identity, dimensions and pins")
    if any(type(macro[k]) not in (int, float) or macro[k] <= 0 for k in ("width_um", "height_um")):
        raise ValueError("Invalid contracted macro dimensions")
    devices = macro["device_counts"]
    if (not isinstance(devices, dict) or set(devices) != {"nfet_03v3", "pfet_03v3", "ppolyf_u_1k"}
            or any(type(v) is not int or v < 1 for v in devices.values())):
        raise ValueError("Macro contract requires exact native primitive device counts")
    reference = macro["reference_spice"]
    if not isinstance(reference, str) or reference not in obj["other_inputs_sha256"]:
        raise ValueError("Reference SPICE must have an explicit immutable input hash")
    pins = macro["pins"]
    if not isinstance(pins, dict) or not pins or any(v not in {"input", "output", "inout"} for v in pins.values()):
        raise ValueError("Invalid contracted macro pin directions")
    endpoints = obj["analog_input_regions"]
    if not isinstance(endpoints, dict) or not endpoints:
        raise ValueError("Explicit analog control-cone ownership is required")
    if any(pins.get(pin) != "input" or region not in REGIONS for pin, region in endpoints.items()):
        raise ValueError("Analog ownership endpoints must be contracted input pins")
    obj["_binding"] = {"path": str(path), "sha256": sha(path)}
    return obj

def validate_config_rtl(contract, paths):
    actual = [str(Path(p).resolve()) for p in paths]
    expected = {str((ROOT / p).resolve()) for p in contract["rtl_inputs_sha256"]}
    if len(actual) != len(set(actual)) or set(actual) != expected:
        raise ValueError("Configured RTL file set differs from the reviewed design contract")

def validate_mapped_inventory(cells, contract):
    macro = contract["macro"]
    ff = {n:c for n,c in cells.items() if "__dff" in c["type"]}
    icg = {n:c for n,c in cells.items() if "__icgtp_" in c["type"]}
    macros = {n:c for n,c in cells.items() if c["type"] == macro["cell"]}
    expected = contract["expected_mapping"]
    actual = {"flip_flops":len(ff), "clock_gates":len(icg), "analog_macros":len(macros)}
    if actual != {"flip_flops":expected["flip_flops"], "clock_gates":expected["total_clock_gates"], "analog_macros":1}:
        raise ValueError(f"Mapped inventory differs from the design contract: {actual}")
    qnets = [c["pins"]["Q"] for c in ff.values()]
    if len(qnets) != len(set(qnets)) or set(qnets) != set(contract["state_regions"]):
        missing = sorted(set(contract["state_regions"])-set(qnets))
        extra = sorted(set(qnets)-set(contract["state_regions"]))
        raise ValueError(f"Mapped state inventory changed: missing={missing}, extra={extra}")
    if set(macros) != {macro["instance_name"]}:
        raise ValueError("Mapped macro instance identity differs from the design contract")
    cell = macros[macro["instance_name"]]
    if set(cell["pins"]) != set(macro["pins"]) or cell["dirs"] != macro["pins"]:
        raise ValueError("Mapped macro interface differs from the design contract")
    return actual

def contract_inputs(contract):
    return [ROOT / p for group in ("rtl_inputs_sha256", "other_inputs_sha256") for p in contract[group]]


def mapped_clock_inventory(cells, contract=None):
    """Derive exact scalar clock topology independently of region assignment."""
    ff = {n:c for n,c in cells.items() if "__dff" in c["type"]}
    gates = {n:c for n,c in cells.items() if "__icgtp_" in c["type"]}
    drivers = {}
    for name, cell in cells.items():
        for pin, net in cell["pins"].items():
            if cell["dirs"][pin] == "output":
                if net in drivers:
                    raise ValueError(f"Multiple drivers in clock inventory: {net}")
                drivers[net] = name
    def constant(net):
        if net in ("1'b0", "1'h0", "1'd0"):
            return 0
        if net in ("1'b1", "1'h1", "1'd1"):
            return 1
        source = cells.get(drivers.get(net), {})
        typ = source.get("type", "")
        return 1 if re.search(r"__tieh(?:_|$)", typ) else 0 if re.search(r"__tiel(?:_|$)", typ) else None
    q_to_gate = {c["pins"]["Q"]:n for n,c in gates.items()}
    if len(q_to_gate) != len(gates):
        raise ValueError("ICG output nets must be unique")
    records = {}
    assigned = set()
    for name, cell in sorted(gates.items()):
        pins = cell["pins"]
        consumers = [{"instance": n, "q_net": c["pins"]["Q"], "type": c["type"]}
                     for n,c in sorted(ff.items()) if c["pins"]["CLK"] == pins["Q"]]
        if not consumers or pins["CLK"] != "clk" or constant(pins["TE"]) != 0:
            raise ValueError(f"Unsafe or empty ICG topology at {name}")
        for consumer in consumers:
            if consumer["instance"] in assigned:
                raise ValueError("FF consumed by multiple clock gates")
            assigned.add(consumer["instance"])
        records[name] = {"type":cell["type"], "clk_net":pins["CLK"], "q_net":pins["Q"],
                         "enable_net":pins["E"], "enable_constant":constant(pins["E"]),
                         "test_enable_net":pins["TE"], "test_enable_constant":constant(pins["TE"]),
                         "fanout":len(consumers), "consumers":consumers}
    if assigned != set(ff):
        raise ValueError("Every native FF must be clocked through exactly one reviewed ICG")
    always = records.get("balanced_always_icg")
    if always is None or always["enable_constant"] != 1:
        raise ValueError("Missing exact always-enabled balancing gate")
    expected_direct = contract["expected_mapping"]["balanced_direct_flip_flops"] if contract else 317
    if always["fanout"] != expected_direct:
        raise ValueError("Always-enabled ICG consumer count differs from reviewed expectation")
    if contract and {c["q_net"] for c in always["consumers"]} != set(contract["balanced_direct_state_qnets"]):
        raise ValueError("Always-enabled ICG state membership differs from reviewed expectation")
    return {"schema_version":1, "flip_flops":len(ff), "clock_gates":len(gates),
            "always_gate":"balanced_always_icg", "always_gate_fanout":always["fanout"],
            "all_ff_clocked_by_one_icg":True, "all_test_enables_zero":True,
            "all_icg_inputs_primary_clk":True, "gates":records}


REPAIR_MODE = "placement_parasitics_during_design_repair_only"
REPAIR_UPSTREAM_SHA256 = "b045dd15f1f695efaad2081cb161a0091f86085cb33ddc64e0fdd16725829e92"
REPAIR_COMMAND_CHAIN = [
    "estimate_parasitics -placement",
    "native repair_design with unchanged margins",
    "functional_assign_new_cells",
    "source native dpl.tcl",
    "source native grt.tcl",
    "estimate_parasitics -global_routing",
    "native check_placement -verbose",
]
REPAIR_CHECK_FLAGS = (
    "passed", "signal_driver_multiplicity_preserved",
    "inserted_buffers_have_exact_containment_owner_group",
    "all_original_identity_and_groups_preserved", "fixed_original_geometry_preserved",
    "all_original_sink_and_top_port_origins_preserved",
    "pinned_library_equivalent_drive_changes_only",
    "all_seven_fences_and_rows_unchanged", "all_final_cells_inside_own_island",
    "native_placement_check_passed", "global_routing_parasitics_restored",
)

def _repair_require(condition, message):
    if not condition:
        raise ValueError(message)

def _repair_resolve(value, resolve_path=None):
    if resolve_path:
        return Path(resolve_path(str(value))).resolve()
    value = str(value)
    if value.startswith("/work/"):
        return (ROOT / value[6:]).resolve()
    if value.startswith("/pdk/") and not Path(value).exists():
        return (ROOT.parent / "toolchain/pdk" / value[5:]).resolve()
    return (Path(value) if Path(value).is_absolute() else ROOT / value).resolve()

def repair_catalogue(path, contract, resolve_path=None):
    """Validate reviewed portable cell-family evidence and actual pinned libraries."""
    path = _repair_resolve(path, resolve_path)
    _repair_require(path.is_relative_to(ROOT), "Repair catalogue must be repository-local")
    files = {}
    for name in ("catalogue.json", "catalogue.tcl", "build_catalogue.py", "verification.json"):
        item = path.parent / name
        relative = str(item.relative_to(ROOT))
        expected = contract["other_inputs_sha256"].get(relative)
        _repair_require(expected is not None and sha(item) == expected,
                        "Repair catalogue input is not contract-bound: " + relative)
        files[relative] = expected
    _repair_require(path.name == "catalogue.json", "Unexpected catalogue filename")
    data = json.loads(path.read_text())
    verification = json.loads((path.parent / "verification.json").read_text())
    _repair_require(data["schema_version"] == 1 and verification["all_pvt_logical_core_semantics_match"] is True,
                    "Unreviewed library semantics")
    _repair_require(data["parser_sha256"] == sha(path.parent/"build_catalogue.py")
                    == verification["parser_sha256"], "Catalogue parser binding changed")
    _repair_require(verification["catalogue_sha256"] == sha(path)
                    and verification["tcl_sha256"] == sha(path.parent/"catalogue.tcl"),
                    "Catalogue generated-output binding changed")
    expected_names = {
        "gf180mcu_fd_sc_mcu7t5v0__tt_025C_3v30.lib",
        "gf180mcu_fd_sc_mcu7t5v0__ss_125C_3v00.lib",
        "gf180mcu_fd_sc_mcu7t5v0__ff_n40C_3v60.lib",
    }
    _repair_require(len(data["libraries"]) == 3
                    and {Path(x["runtime_path"]).name for x in data["libraries"]} == expected_names,
                    "Repair families must cover the exact three pinned PVT libraries")
    libraries = {}
    for item in data["libraries"]:
        lib = _repair_resolve(item["runtime_path"], resolve_path)
        _repair_require(sha(lib) == item["sha256"], "Actual repair Liberty changed: " + str(lib))
        libraries[str(lib)] = item["sha256"]
    return data, files, libraries

def validate_repair_receipt(step_dir, config, contract, resolve_path=None):
    """Fail-closed host/runtime replay of the scoped post-GRT repair proof."""
    step = _repair_resolve(step_dir, resolve_path)
    _repair_require(step.is_relative_to(ROOT) and step.name.endswith("-openroad-repairdesignpostgrt"),
                    "Unexpected repair stage location")
    _repair_require(config.get("REGIONS_POST_GRT_REPAIR_PLACEMENT_PARASITICS") is True
                    and config.get("RUN_POST_GRT_DESIGN_REPAIR", True) is True
                    and config.get("GRT_DESIGN_REPAIR_RUN_GRT", True) is True
                    and config.get("GRT_ALLOW_CONGESTION", False) is False,
                    "Guarded repair/restoration gates are not enabled")
    for key, expected in (("GRT_DESIGN_REPAIR_MAX_CAP_PCT", 50),
                          ("GRT_DESIGN_REPAIR_MAX_SLEW_PCT", 30),
                          ("GRT_DESIGN_REPAIR_MAX_WIRE_LENGTH", 0)):
        _repair_require(float(config.get(key, 0)) == expected, "Repair margin changed: " + key)
    receipt_path = step/"functional_repair_receipt.json"
    receipt = json.loads(receipt_path.read_text())
    expected_keys = {"schema_version", "step_id", "mode", "design_contract", "input_odb",
                     "output_odb", "native_margins", "command_chain", "checks",
                     "source_files_sha256", "proof_files_sha256", "library_files_sha256"}
    _repair_require(set(receipt) == expected_keys and receipt["schema_version"] == 1
                    and receipt["step_id"] == "OpenROAD.RepairDesignPostGRT"
                    and receipt["mode"] == REPAIR_MODE, "Unreviewed repair receipt schema")
    binding = receipt["design_contract"]
    _repair_require(set(binding) == {"path", "sha256"}
                    and binding["sha256"] == contract["_binding"]["sha256"]
                    and _repair_resolve(binding["path"], resolve_path) == Path(contract["_binding"]["path"]).resolve(),
                    "Repair receipt design contract differs")
    _repair_require(receipt["native_margins"] == {"cap_percent":50, "slew_percent":30, "max_wire_length":0}
                    and receipt["command_chain"] == REPAIR_COMMAND_CHAIN,
                    "Native repair/restoration command chain differs")
    files = {}
    for group in ("source_files_sha256", "proof_files_sha256"):
        entries = receipt[group]
        _repair_require(isinstance(entries, dict) and entries, "Missing repair source/proof bindings")
        for name, expected in entries.items():
            path = _repair_resolve(name, resolve_path)
            _repair_require(not Path(name).is_absolute() and path.is_relative_to(ROOT)
                            and sha(path) == expected, "Repair evidence changed: " + name)
            _repair_require(name not in files, "Duplicate repair evidence binding")
            files[name] = expected
    for name in ("tools/design_contract.py", "tools/gf180_regions_flow.py"):
        _repair_require(files.get(name) == contract["other_inputs_sha256"].get(name) == sha(ROOT/name),
                        "Repair helper was not bound before implementation: " + name)
    proof = step/"functional_"/"repair-proof"
    required_proof_names = {"checks.json", "topology-before.tcllist", "topology-after.tcllist",
                           "layout-before.tcllist", "layout-after.tcllist", "originals-before.tcllist",
                           "multidrivers-before.tcllist", "multidrivers-after.tcllist",
                           "physical-only-exceptions.tcllist"}
    _repair_require(set(receipt["proof_files_sha256"]) ==
                    {str((proof/n).relative_to(ROOT)) for n in required_proof_names},
                    "Incomplete or unexpected repair proof files")
    checks = json.loads((proof/"checks.json").read_text())
    _repair_require(checks == receipt["checks"] and checks.get("schema_version") == 1
                    and all(checks.get(k) is True for k in REPAIR_CHECK_FLAGS),
                    "Native repair proof did not pass every guard")
    _repair_require(checks["flip_flops"] == contract["expected_mapping"]["flip_flops"]
                    and checks["clock_gates"] == contract["expected_mapping"]["total_clock_gates"]
                    and type(checks["positive_buffers_added"]) is int and checks["positive_buffers_added"] >= 0
                    and type(checks["physical_only_ungrouped_original_count"]) is int
                    and checks["physical_only_ungrouped_original_count"] >= 0,
                    "Repair state inventory or insertion record differs")
    for stem in ("topology", "layout", "multidrivers"):
        _repair_require((proof/(stem+"-before.tcllist")).read_bytes() ==
                        (proof/(stem+"-after.tcllist")).read_bytes(),
                        "Repair changed canonical " + stem + " proof")
    upstream = step/"functional_"/"upstream-repair_design_postgrt.tcl"
    _repair_require(files.get(str(upstream.relative_to(ROOT))) == REPAIR_UPSTREAM_SHA256
                    == sha(upstream), "Pinned repair upstream changed")
    for key in ("input_odb", "output_odb"):
        record = receipt[key]
        path = _repair_resolve(record["path"], resolve_path)
        _repair_require(set(record) == {"path","sha256"} and path.is_relative_to(ROOT)
                        and sha(path) == record["sha256"], "Repair database binding changed: " + key)
        files[str(path.relative_to(ROOT))] = record["sha256"]
        if key == "output_odb":
            _repair_require(path.parent == step, "Repair output database belongs to another stage")
    state_in = json.loads((step/"state_in.json").read_text())
    _repair_require(_repair_resolve(state_in["odb"], resolve_path) ==
                    _repair_resolve(receipt["input_odb"]["path"], resolve_path),
                    "Repair receipt input is detached from native stage state")
    catalogue, catalogue_files, libraries = repair_catalogue(
        config["REGIONS_REPAIR_LIBRARY_CATALOGUE"], contract, resolve_path)
    _repair_require(all(files.get(k) == v for k,v in catalogue_files.items()),
                    "Receipt omitted reviewed catalogue inputs")
    actual_library_bindings = {
        str(_repair_resolve(k, resolve_path)): v for k,v in receipt["library_files_sha256"].items()
    }
    _repair_require(actual_library_bindings == libraries, "Receipt actual Liberty binding differs")
    if local_capacity_settings(config) is not None:
        validate_local_capacity_stage(step, config, contract, resolve_path)
    files[str(receipt_path.relative_to(ROOT))] = sha(receipt_path)
    return {"passed":True, "mode":REPAIR_MODE,
            "receipt":{"path":str(receipt_path.relative_to(ROOT)), "sha256":sha(receipt_path)},
            "files_sha256":dict(sorted(files.items())), "library_files_sha256":libraries}


# Fixed, reviewed congestion experiment. Registration is once per OpenROAD
# process because native GlobalRouter retains its regional adjustment vector.
LOCAL_CAPACITY_KEY = "REGIONS_LOCAL_METAL2_ADJUSTMENT"
ROUTING_METAL3_KEY = "REGIONS_ROUTING_METAL3_ADJUSTMENT"
COUNTER_M2_KEY = "REGIONS_COUNTER_M2_RESERVE"
COUNTER_M2_PROFILE = "counter_metal2_reserve_10pct"
LOCAL_CAPACITY_STEP_HASHES = {
    "OpenROAD.GlobalRouting": ("grt.tcl", "9cceedd2c477f85b25362d5e3833fe0e9c0d85f14248060fc38e3fdec0c6187c"),
    "OpenROAD.RepairDesignPostGRT": ("repair_design_postgrt.tcl", REPAIR_UPSTREAM_SHA256),
    "OpenROAD.DiodeInsertion": ("antenna_repair.tcl", "ac89a9dafd46e5f8803d2ca9937a85f2ec8d19e6aa3617261413ae52f46663b1"),
    "OpenROAD.ResizerTimingPostGRT": ("rsz_timing_postgrt.tcl", "17a7b1f4a7bce58cd2e33f6b7fc4a9a822a3332cee8901216184897e437ddec3"),
    "OpenROAD.DetailedRouting": ("drt.tcl", "e7e4e4984dff976e96fdf42561b185000bc2a9a3a21553b9bc781cfaef94447f"),
}
LOCAL_CAPACITY_COMMON_HASHES = {
    "grt": "55b64e4725fb0e58e8ca56945f2858e6f0c88c0a183252c682b63f6675e22681",
    "set_routing_layers": "7c242c22370546c1c93c542f93ceed6b898f8fe825dbb28b3822b748d5c7d233",
    "set_layer_adjustments": "c6a0080d7b136b5fc9b0698a5dfe9e1b64678b61194a2952b077c90210a5d716",
}
LOCAL_CAPACITY_SEMANTICS = "additional local reduction after global layer reductions"

def counter_m2_enabled(config):
    enabled = config.get(COUNTER_M2_KEY, False)
    _repair_require(type(enabled) is bool, "Counter Metal2 selector must be boolean")
    return enabled

def local_capacity_settings(config):
    counter = counter_m2_enabled(config)
    if counter:
        _repair_require(config.get(LOCAL_CAPACITY_KEY) is None
                        and config.get(ROUTING_METAL3_KEY) is None,
                        "Counter Metal2 cannot combine legacy routing profiles")
        values = config.get("GRT_LAYER_ADJUSTMENTS")
        adjustment = config.get("GRT_ADJUSTMENT")
        _repair_require(isinstance(values, (list, tuple)) and len(values) == 5
                        and all(not isinstance(x, (bool, str)) and x == 0 for x in values)
                        and not isinstance(adjustment, (bool, str)) and adjustment is not None
                        and adjustment == 0 and config.get("GRT_ALLOW_CONGESTION") is False,
                        "Counter Metal2 requires zero global reductions and zero overflow")
        return {"profile":COUNTER_M2_PROFILE, "layer":"Metal2",
                "bbox_um":[243.6,126,260.4,142.8], "adjustment":0.10,
                "global_layer_adjustments":[0,0,0,0,0]}
    value = config.get(LOCAL_CAPACITY_KEY)
    routing_m3 = config.get(ROUTING_METAL3_KEY)
    if value is None:
        _repair_require(routing_m3 is None, "Routing Metal3 override requires the reviewed local Metal2 hook")
        return None
    _repair_require(isinstance(value, (list, tuple)) and
                    len(value) == 5 and [float(x) for x in value[:4]] == [100,215.6,185.36,262.64]
                    and float(value[4]) in {0.05,0.10,0.15},
                    "Unreviewed local routing rectangle or adjustment")
    global_values = [float(x) for x in config["GRT_LAYER_ADJUSTMENTS"]]
    _repair_require(global_values == [0,0.10,0.07,0,0]
                    and float(config["GRT_ADJUSTMENT"]) == 0
                    and config.get("GRT_ALLOW_CONGESTION", False) is False,
                    "Local routing requires reviewed global settings and zero overflow")
    settings = {"layer":"Metal2", "bbox_um":[100,215.6,185.36,262.64],
                "adjustment":float(value[4]), "global_layer_adjustments":global_values}
    if routing_m3 is not None:
        _repair_require(not isinstance(routing_m3, (bool, str))
                        and routing_m3 == 0 and float(value[4]) == 0.10,
                        "Only routing Metal3 zero with unchanged local Metal2 0.10 is reviewed")
        settings.update(routing_metal3_adjustment=0.0,
                        routing_layer_adjustments=[0,0.10,0,0,0])
    return settings

def local_capacity_hook_tcl(step_id, adjustment, routing_metal3_adjustment=None, *, profile=None):
    if profile is not None:
        _repair_require(profile == COUNTER_M2_PROFILE and routing_metal3_adjustment is None
                        and not isinstance(adjustment, (bool, str)) and Decimal(str(adjustment)) == Decimal("0.10"),
                        "Unreviewed counter Metal2 hook")
        return counter_m2_hook_tcl(step_id)
    _repair_require(step_id in LOCAL_CAPACITY_STEP_HASHES, "Local capacity hook in ineligible process")
    _repair_require(float(adjustment) in {0.05,0.10,0.15}, "Unreviewed local capacity value")
    hook = r"""
# Native regional entries persist across routing rebuilds. Never append twice.
if {[info exists ::functional_local_capacity_count]} {error "Duplicate local-capacity hook source"}
set ::functional_local_capacity_count 0
set ::functional_local_capacity_visits 0
proc functional_local_capacity_ensure {} {
    incr ::functional_local_capacity_visits
    if {$::functional_local_capacity_count == 1} {
        puts "FUNCTIONAL_LOCAL_CAPACITY_REUSE"
        return
    }
    if {$::functional_local_capacity_count != 0} {error "Invalid local capacity registration count"}
    if {$::env(GRT_ADJUSTMENT) != 0 || [llength $::env(GRT_LAYER_ADJUSTMENTS)] != 5} {error "Global capacity settings changed"}
    foreach actual $::env(GRT_LAYER_ADJUSTMENTS) expected {0 0.10 0.07 0 0} {
        if {$actual != $expected} {error "Global layer adjustment changed"}
    }
    if {[llength $::env(REGIONS_LOCAL_METAL2_ADJUSTMENT)] != 5} {error "Configured local capacity specification changed"}
    foreach actual $::env(REGIONS_LOCAL_METAL2_ADJUSTMENT) expected {100 215.6 185.36 262.64 @ADJUSTMENT@} {
        if {$actual != $expected} {error "Configured local capacity value differs from generated hook"}
    }
    set block [ord::get_db_block]
    set die [$block getDieArea]
    set dbu [$block getDbUnitsPerMicron]
    if {$dbu != 2000 || [$die xMin] > 200000 || [$die yMin] > 431200 || [$die xMax] < 370720 || [$die yMax] < 525280} {
        error "Reviewed regional capacity box is outside the expected database"
    }
    if {![info exists ::grt_preamble]} {
        set ::grt_preamble 1
        source $::env(SCRIPTS_DIR)/openroad/common/set_routing_layers.tcl
        source $::env(SCRIPTS_DIR)/openroad/common/set_layer_adjustments.tcl
        set_macro_extension $::env(GRT_MACRO_EXTENSION)
    }
    log_cmd set_global_routing_region_adjustment {100 215.6 185.36 262.64} -layer Metal2 -adjustment @ADJUSTMENT@
    set ::functional_local_capacity_count 1
    puts "FUNCTIONAL_LOCAL_CAPACITY_APPLY stage=@STEP@ layer=Metal2 bbox=100,215.6,185.36,262.64 additional=@ADJUSTMENT@"
}
proc functional_local_capacity_finish {} {
    if {$::functional_local_capacity_count != 1 || $::functional_local_capacity_visits < 1} {error "Missing single local capacity registration"}
    set f [open [file join $::env(STEP_DIR) functional_ local-capacity execution.json] w]
    puts $f [format {{"schema_version":1,"step_id":"@STEP@","apply_count":%d,"ensure_calls":%d,"global_layer_adjustments":[0,0.10,0.07,0,0],"layer":"Metal2","bbox_um":[100,215.6,185.36,262.64],"adjustment":@ADJUSTMENT@,"semantics":"additional local reduction after global layer reductions"}} $::functional_local_capacity_count $::functional_local_capacity_visits]
    close $f
    puts "FUNCTIONAL_LOCAL_CAPACITY_FINISH stage=@STEP@ count=1"
}
""".replace("@STEP@", step_id).replace("@ADJUSTMENT@", format(float(adjustment), ".2f"))
    if routing_metal3_adjustment is None:
        return hook
    _repair_require(not isinstance(routing_metal3_adjustment, (bool, str))
                    and routing_metal3_adjustment == 0 and float(adjustment) == 0.10,
                    "Unreviewed routing Metal3 override")
    prefix = r"""
if {[info exists ::functional_routing_metal3_count]} {error "Duplicate routing-Metal3 hook source"}
set ::functional_routing_metal3_count 0
proc functional_routing_metal3_check {} {
    if {![info exists ::env(REGIONS_ROUTING_METAL3_ADJUSTMENT)] || $::env(REGIONS_ROUTING_METAL3_ADJUSTMENT) != 0} {
        error "Routing Metal3 selector differs from generated hook"
    }
    if {$::env(GRT_ADJUSTMENT) != 0 || $::env(GRT_ALLOW_CONGESTION) != 0 || [llength $::env(GRT_LAYER_ADJUSTMENTS)] != 5} {
        error "Routing Metal3 baseline or zero-overflow gate changed"
    }
    foreach actual $::env(GRT_LAYER_ADJUSTMENTS) expected {0 0.10 0.07 0 0} {
        if {$actual != $expected} {error "Routing Metal3 baseline changed"}
    }
    if {[llength $::env(REGIONS_LOCAL_METAL2_ADJUSTMENT)] != 5} {error "Routing Metal3 local specification changed"}
    foreach actual $::env(REGIONS_LOCAL_METAL2_ADJUSTMENT) expected {100 215.6 185.36 262.64 0.10} {
        if {$actual != $expected} {error "Routing Metal3 local Metal2 changed"}
    }
    if {$::functional_local_capacity_count == 0} {
        if {[info exists ::grt_preamble] || $::functional_routing_metal3_count != 0} {
            error "Routing Metal3 requires fresh native routing setup"
        }
    } elseif {$::functional_local_capacity_count != 1 || $::functional_routing_metal3_count != 1
              || ![info exists ::grt_preamble] || $::grt_preamble != 1} {
        error "Routing Metal3 setup state changed after application"
    }
}
"""
    hook = hook.replace("    incr ::functional_local_capacity_visits",
                        "    functional_routing_metal3_check\n    incr ::functional_local_capacity_visits", 1)
    apply = r"""    log_cmd set_global_routing_layer_adjustment Metal3 0.00
    set ::functional_routing_metal3_count 1
    puts "FUNCTIONAL_ROUTING_METAL3_APPLY stage=@STEP@ adjustment=0.00 count=1"
"""
    hook = hook.replace("    log_cmd set_global_routing_region_adjustment",
                        apply.replace("@STEP@", step_id)+"    log_cmd set_global_routing_region_adjustment", 1)
    hook = hook.replace("proc functional_local_capacity_finish {} {\n",
                        "proc functional_local_capacity_finish {} {\n    functional_routing_metal3_check\n"
                        "    if {$::functional_routing_metal3_count != 1} {error \"Missing single routing Metal3 application\"}\n"
                        "    puts \"FUNCTIONAL_ROUTING_METAL3_FINISH stage="+step_id+" count=1\"\n", 1)
    hook = hook.replace(',"semantics":"additional local reduction',
                        ',"routing_metal3_adjustment":0.00,"routing_layer_adjustments":[0,0.10,0,0,0],'
                        '"routing_metal3_apply_count":%d,"semantics":"additional local reduction', 1)
    hook = hook.replace("$::functional_local_capacity_count $::functional_local_capacity_visits]",
                        "$::functional_local_capacity_count $::functional_local_capacity_visits $::functional_routing_metal3_count]", 1)
    return prefix+hook

def counter_m2_hook_tcl(step_id):
    _repair_require(step_id in LOCAL_CAPACITY_STEP_HASHES, "Counter Metal2 hook in ineligible process")
    return r"""
# Exact counter-region reserve; native regional entries persist across rebuilds.
if {[info exists ::functional_local_capacity_count]} {error "Duplicate local-capacity hook source"}
set ::functional_local_capacity_count 0
set ::functional_local_capacity_visits 0
proc functional_counter_m2_check {} {
    if {![info exists ::env(REGIONS_COUNTER_M2_RESERVE)] || $::env(REGIONS_COUNTER_M2_RESERVE) ne "1"} {
        error "Counter Metal2 selector changed"
    }
    foreach key {REGIONS_LOCAL_METAL2_ADJUSTMENT REGIONS_ROUTING_METAL3_ADJUSTMENT} {
        if {[info exists ::env($key)]} {error "Counter Metal2 mixed with a legacy routing profile"}
    }
    if {$::env(GRT_ADJUSTMENT) != 0 || $::env(GRT_ALLOW_CONGESTION) != 0
        || [llength $::env(GRT_LAYER_ADJUSTMENTS)] != 5} {error "Counter Metal2 global settings changed"}
    foreach actual $::env(GRT_LAYER_ADJUSTMENTS) {
        if {$actual != 0} {error "Counter Metal2 global reduction changed"}
    }
    if {$::functional_local_capacity_count == 0} {
        if {[info exists ::grt_preamble]} {error "Counter Metal2 requires fresh native routing setup"}
    } elseif {$::functional_local_capacity_count != 1
              || ![info exists ::grt_preamble] || $::grt_preamble != 1} {
        error "Counter Metal2 setup state changed"
    }
}
proc functional_local_capacity_ensure {} {
    functional_counter_m2_check
    incr ::functional_local_capacity_visits
    if {$::functional_local_capacity_count == 1} {
        puts "FUNCTIONAL_LOCAL_CAPACITY_REUSE"
        return
    }
    set block [ord::get_db_block]
    set die [$block getDieArea]
    if {[$block getDbUnitsPerMicron] != 2000 || [$die xMin] > 487200 || [$die yMin] > 252000
        || [$die xMax] < 520800 || [$die yMax] < 285600} {
        error "Counter Metal2 rectangle is outside the expected database"
    }
    set ::grt_preamble 1
    source $::env(SCRIPTS_DIR)/openroad/common/set_routing_layers.tcl
    source $::env(SCRIPTS_DIR)/openroad/common/set_layer_adjustments.tcl
    set_macro_extension $::env(GRT_MACRO_EXTENSION)
    log_cmd set_global_routing_region_adjustment {243.6 126 260.4 142.8} -layer Metal2 -adjustment 0.10
    set ::functional_local_capacity_count 1
    puts "FUNCTIONAL_LOCAL_CAPACITY_APPLY stage=@STEP@ layer=Metal2 bbox=243.6,126,260.4,142.8 additional=0.10"
}
proc functional_local_capacity_finish {} {
    functional_counter_m2_check
    if {$::functional_local_capacity_count != 1 || $::functional_local_capacity_visits < 1} {
        error "Missing single counter Metal2 registration"
    }
    set f [open [file join $::env(STEP_DIR) functional_ local-capacity execution.json] w]
    puts $f [format {{"schema_version":1,"step_id":"@STEP@","profile":"counter_metal2_reserve_10pct","apply_count":%d,"ensure_calls":%d,"global_layer_adjustments":[0,0,0,0,0],"layer":"Metal2","bbox_um":[243.6,126,260.4,142.8],"adjustment":0.10,"semantics":"additional local reduction after global layer reductions"}} $::functional_local_capacity_count $::functional_local_capacity_visits]
    close $f
    puts "FUNCTIONAL_LOCAL_CAPACITY_FINISH stage=@STEP@ count=1"
}
""".replace("@STEP@", step_id)

def validate_counter_m2_env(text, config):
    _repair_require(counter_m2_enabled(config) and local_capacity_settings(config)["profile"] == COUNTER_M2_PROFILE,
                    "Counter Metal2 environment without exact profile")
    _repair_require(re.findall(r"^set ::env\(REGIONS_COUNTER_M2_RESERVE\) (.+)$", text, flags=re.M) == ["1"],
                    "Native counter Metal2 selector differs or is duplicated")
    for key, expected in {"GRT_ADJUSTMENT":[0], "GRT_ALLOW_CONGESTION":[0],
                          "GRT_LAYER_ADJUSTMENTS":[0,0,0,0,0]}.items():
        rows = re.findall(r"^set ::env\("+re.escape(key)+r"\) (.+)$", text, flags=re.M)
        _repair_require(len(rows) == 1, "Missing or duplicate counter native environment: "+key)
        try:
            actual = [Decimal(value) for value in rows[0].strip().strip('"{}').split()]
            same = actual == expected
        except (InvalidOperation, ValueError):
            same = False
        _repair_require(same, "Native counter Metal2 environment differs: "+key)
    for key in (LOCAL_CAPACITY_KEY, ROUTING_METAL3_KEY):
        _repair_require(not re.search(r"^set ::env\("+re.escape(key)+r"\)", text, flags=re.M),
                        "Native counter Metal2 contains legacy selector: "+key)

def _local_capacity_env_numbers(text, key):
    values = re.findall(r"^set ::env\("+re.escape(key)+r"\) (.+)$", text, flags=re.M)
    _repair_require(len(values) == 1, "Missing or duplicate native environment key: "+key)
    return [float(x) for x in values[0].strip().strip('"{}').split()]


def inject_local_capacity_script(core, hook_path):
    _repair_require(len(re.findall(r"^read_current_odb\s*$", core, flags=re.M)) == 1
                    and "functional_local_capacity_" not in core,
                    "Native routing read/setup call structure changed")
    grt = "source $::env(SCRIPTS_DIR)/openroad/common/grt.tcl"
    injected = core.replace(grt, "functional_local_capacity_ensure\n"+grt)
    injected = re.sub(r"^read_current_odb\s*$", "read_current_odb\nfunctional_local_capacity_ensure",
                      injected, count=1, flags=re.M)
    return "source {"+str(hook_path)+"}\n"+injected+"\nfunctional_local_capacity_finish\n"

def validate_local_capacity_stage(step_dir, config, contract, resolve_path=None, require_state_out=False):
    """Replay one successful native process, without importing LibreLane."""
    settings = local_capacity_settings(config)
    _repair_require(settings is not None, "Local capacity stage without opt-in")
    step = _repair_resolve(step_dir, resolve_path)
    receipt_path = step/"functional_local_capacity_receipt.json"
    data = json.loads(receipt_path.read_text())
    _repair_require(set(data) == {"schema_version","step_id","settings","semantics","design_contract",
                    "input_odb","output_odb","files_sha256"} and data["schema_version"] == 1,
                    "Unreviewed local routing receipt schema")
    step_id = data["step_id"]
    _repair_require(step_id in LOCAL_CAPACITY_STEP_HASHES and data["settings"] == settings
                    and data["semantics"] == LOCAL_CAPACITY_SEMANTICS,
                    "Local routing stage or semantics changed")
    binding = data["design_contract"]
    _repair_require(binding == {"path":binding.get("path"),"sha256":contract["_binding"]["sha256"]}
                    and _repair_resolve(binding["path"], resolve_path) == Path(contract["_binding"]["path"]).resolve(),
                    "Local routing contract differs")
    folder = step/"functional_"/"local-capacity"
    native_name, native_sha = LOCAL_CAPACITY_STEP_HASHES[step_id]
    generated = step/"functional_"/native_name
    log = step/(step_id.lower().replace(".","-")+".log")
    expected_files = [ROOT/"tools/design_contract.py", ROOT/"tools/gf180_regions_flow.py",
        Path(contract["_binding"]["path"]), step/"config.json", step/"state_in.json",
        step/"_env.tcl", step/"COMMANDS", log, generated, folder/"hook.tcl",
        folder/"core.tcl", folder/"execution.json", folder/("upstream-"+native_name),
        *[folder/("upstream-common-"+name+".tcl") for name in LOCAL_CAPACITY_COMMON_HASHES]]
    counter = settings.get("profile") == COUNTER_M2_PROFILE
    if counter:
        expected_files.append(folder/"native-env.tcl")
    files = data["files_sha256"]
    _repair_require(set(files) == {str(p.relative_to(ROOT)) for p in expected_files},
                    "Local routing evidence file set changed")
    for name, expected in files.items():
        path = _repair_resolve(name, resolve_path)
        _repair_require(not Path(name).is_absolute() and path.is_relative_to(ROOT) and sha(path) == expected,
                        "Local routing evidence changed: "+name)
    for name in ("tools/design_contract.py", "tools/gf180_regions_flow.py"):
        _repair_require(files[name] == contract["other_inputs_sha256"][name],
                        "Local routing helper is not prelaunch-bound")
    _repair_require(sha(folder/("upstream-"+native_name)) == native_sha, "Native routing upstream changed")
    for name, expected in LOCAL_CAPACITY_COMMON_HASHES.items():
        _repair_require(sha(folder/("upstream-common-"+name+".tcl")) == expected,
                        "Native routing setup changed")
    _repair_require((folder/"hook.tcl").read_text() == local_capacity_hook_tcl(step_id, settings["adjustment"], settings.get("routing_metal3_adjustment"), profile=settings.get("profile")),
                    "Local routing setup differs from reviewed generator")
    core = (folder/"core.tcl").read_text()
    expected = inject_local_capacity_script(core, "/work/"+str((folder/"hook.tcl").relative_to(ROOT)))
    _repair_require(generated.read_text() == expected, "Local routing injection differs")
    execution = json.loads((folder/"execution.json").read_text())
    execution_keys = {"schema_version","step_id","apply_count","ensure_calls",
                      "global_layer_adjustments","layer","bbox_um","adjustment","semantics"}
    if counter:
        execution_keys.add("profile")
    routing_m3 = settings.get("routing_metal3_adjustment")
    if routing_m3 is not None:
        execution_keys.update({"routing_metal3_adjustment","routing_layer_adjustments","routing_metal3_apply_count"})
    _repair_require(set(execution) == execution_keys
                    and execution["schema_version"] == 1 and execution["step_id"] == step_id
                    and execution["apply_count"] == 1 and type(execution["ensure_calls"]) is int
                    and execution["ensure_calls"] >= 1
                    and execution["semantics"] == LOCAL_CAPACITY_SEMANTICS
                    and {key:execution[key] for key in settings} == settings,
                    "Native local routing execution proof differs")
    text = log.read_text()
    if counter:
        validate_counter_m2_env((folder/"native-env.tcl").read_text(), config)
        command = "+ set_global_routing_region_adjustment 243.6 126 260.4 142.8 -layer Metal2 -adjustment 0.10"
        _repair_require(re.findall(r"^\+ set_global_routing_region_adjustment .+$", text, flags=re.M) == [command]
                        and "FUNCTIONAL_ROUTING_METAL3_" not in text,
                        "Counter Metal2 native command differs or is duplicated")
        _repair_require("set_global_routing_layer_adjustment" not in core
                        and "set_layer_adjustments.tcl" not in core
                        and "grt_preamble" not in core,
                        "Counter routing core contains an unreviewed layer reset")
    if routing_m3 is not None:
        _repair_require(execution["routing_metal3_apply_count"] == 1
                        and type(execution["routing_metal3_apply_count"]) is int,
                        "Native routing Metal3 application count differs")
        _repair_require(text.count("FUNCTIONAL_ROUTING_METAL3_APPLY stage="+step_id+" adjustment=0.00 count=1") == 1
                        and text.count("FUNCTIONAL_ROUTING_METAL3_FINISH stage="+step_id+" count=1") == 1
                        and text.count("set_global_routing_layer_adjustment Metal3 0.00") == 1,
                        "Routing Metal3 command/log execution proof differs")
        _repair_require("set_global_routing_layer_adjustment" not in core
                        and "set_layer_adjustments.tcl" not in core
                        and "grt_preamble" not in core,
                        "Routing core contains an unreviewed native layer reset")
        native_env = (step/"_env.tcl").read_text()
        for key, expected in {
            ROUTING_METAL3_KEY:[0], "GRT_ADJUSTMENT":[0], "GRT_ALLOW_CONGESTION":[0],
            "GRT_LAYER_ADJUSTMENTS":[0,0.10,0.07,0,0],
            LOCAL_CAPACITY_KEY:[100,215.6,185.36,262.64,0.10],
        }.items():
            _repair_require(_local_capacity_env_numbers(native_env, key) == expected,
                            "Native routing environment differs: "+key)
    _repair_require(text.count("FUNCTIONAL_LOCAL_CAPACITY_APPLY stage="+step_id+" ") == 1
                    and text.count("FUNCTIONAL_LOCAL_CAPACITY_FINISH stage="+step_id+" count=1") == 1
                    and text.count("FUNCTIONAL_LOCAL_CAPACITY_REUSE") == execution["ensure_calls"]-1
                    and "/work/"+str(generated.relative_to(ROOT)) in (step/"COMMANDS").read_text(),
                    "Local routing command/log execution proof differs")
    actual_config = json.loads((step/"config.json").read_text())
    _repair_require(local_capacity_settings(actual_config) == settings, "Native step routing config differs")
    result_files = dict(files)
    for direction in ("input","output"):
        record = data[direction+"_odb"]
        path = _repair_resolve(record["path"], resolve_path)
        _repair_require(set(record) == {"path","sha256"} and path.is_relative_to(ROOT)
                        and sha(path) == record["sha256"], "Local routing ODB binding differs")
        if direction == "output":
            _repair_require(path.parent == step, "Local routing output belongs to another step")
        state_path = step/("state_"+("in" if direction == "input" else "out")+".json")
        if direction == "input" or require_state_out:
            _repair_require(_repair_resolve(json.loads(state_path.read_text())["odb"], resolve_path) == path,
                            "Local routing native state binding differs")
            result_files[str(state_path.relative_to(ROOT))] = sha(state_path)
        result_files[str(path.relative_to(ROOT))] = record["sha256"]
    result_files[str(receipt_path.relative_to(ROOT))] = sha(receipt_path)
    return {"step_id":step_id, "receipt":{"path":str(receipt_path.relative_to(ROOT)), "sha256":sha(receipt_path)}}, result_files

def validate_local_capacity_receipts(run_dir, config, contract, resolve_path=None):
    """Require exactly the five native post-CTS processes; reject upstream hooks."""
    run = _repair_resolve(run_dir, resolve_path)
    settings = local_capacity_settings(config)
    receipts = sorted(run.rglob("functional_local_capacity_receipt.json"))
    hooks = sorted(run.rglob("local-capacity/hook.tcl"))
    if settings is None:
        _repair_require(not receipts and not hooks, "Disabled flow contains a local routing hook")
        return {"passed":True,"enabled":False,"settings":None,"stages":[],"files_sha256":{}}
    _repair_require(len(receipts) == len(hooks) == 5, "Missing or duplicate local routing processes")
    stages, files = [], {}
    for path in receipts:
        stage, stage_files = validate_local_capacity_stage(path.parent, config, contract, resolve_path, True)
        stages.append(stage)
        for name, value in stage_files.items():
            _repair_require(name not in files or files[name] == value, "Conflicting local routing evidence")
            files[name] = value
    _repair_require({x["step_id"] for x in stages} == set(LOCAL_CAPACITY_STEP_HASHES),
                    "Local routing process coverage differs")
    eligible = {p.parent for p in receipts}
    for path in run.rglob("*.log"):
        if path.parent not in eligible:
            text = path.read_text(errors="replace")
            _repair_require("FUNCTIONAL_LOCAL_CAPACITY_APPLY" not in text
                            and "FUNCTIONAL_ROUTING_METAL3_" not in text,
                            "Routing hook activated before/outside eligible native stages")
    if settings.get("profile") == COUNTER_M2_PROFILE:
        for path in run.rglob("_env*.tcl"):
            if path.parent not in eligible:
                _repair_require(COUNTER_M2_KEY not in path.read_text(),
                                "Counter Metal2 selector exposed outside eligible native stages")
        for step in run.glob("*-openroad-globalplacement*"):
            env_path = step/"_env.tcl"
            _repair_require(_local_capacity_env_numbers(env_path.read_text(), "GRT_LAYER_ADJUSTMENTS")
                            == [0,0,0,0,0], "Counter Metal2 changed the GPL routing baseline")
            files[str(env_path.relative_to(ROOT))] = sha(env_path)
    if settings.get("routing_metal3_adjustment") is not None:
        for path in run.rglob("_env*.tcl"):
            if path.parent not in eligible:
                _repair_require(ROUTING_METAL3_KEY not in path.read_text(),
                                "Routing Metal3 selector exposed outside eligible native stages")
        for step in run.glob("*-openroad-globalplacement*"):
            env_path = step/"_env.tcl"
            _repair_require(_local_capacity_env_numbers(env_path.read_text(), "GRT_LAYER_ADJUSTMENTS")
                            == [0,0.10,0.07,0,0], "GPL routing baseline changed")
            files[str(env_path.relative_to(ROOT))] = sha(env_path)
    return {"passed":True,"enabled":True,"settings":settings,
            "stages":sorted(stages,key=lambda x:x["step_id"]),"files_sha256":dict(sorted(files.items()))}
