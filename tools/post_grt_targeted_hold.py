"""Optional, source-bound native hold extension (27 states plus opt-in PHY TX and error counter).

The ordinary setup/hold commands and base hold-policy schema are unchanged.
This module only prepares/replays the enabled extension; baseline code owns
strict opt-in dispatch and rejects extension evidence on disabled profiles.
"""
from pathlib import Path, PurePosixPath
from decimal import Decimal, InvalidOperation
import csv
import hashlib
import io
import json
import math
import re
import shlex

ROOT = Path(__file__).resolve().parents[1]
KEY = "REGIONS_POST_GRT_TARGETED_HOLD_27"
PHY_TX_KEY = "REGIONS_POST_GRT_TARGETED_HOLD_PHY_TX"
PHY_TX_STATE = "core.phy_tx"
ERROR_COUNTER_KEY = "REGIONS_POST_GRT_TARGETED_HOLD_ERROR0"
ERROR_COUNTER_STATE = "core.error_bits[0]"
PHY_TX_MASTER = "gf180mcu_fd_sc_mcu7t5v0__dffsnq_1"
# Fixed extra-endpoint margin measured by the isolated native PHY-TX diagnostic.
PHY_TX_HOLD_NS = "0.85"
SOURCE_PATHS = ("tools/post_grt_targeted_hold.py", "tools/post_grt_targeted_hold.tcl")
STATES = tuple(
    [f"core.div_count[{i}]" for i in range(16)]
    + [f"core.pattern[{i}]" for i in range(3)]
    + [f"core.tx.data[{i}]" for i in range(8)]
)
MASTER = "gf180mcu_fd_sc_mcu7t5v0__dffrnq_1"
BUFFER = "gf180mcu_fd_sc_mcu7t5v0__buf_1"
TABLE_KEYS = ("index", "state", "native_cell", "master", "q_pin", "d_pin", "native_q_net",
              "native_input_d_net", "native_group")
BIND_HEADER = ("index", "state", "cell", "master", "group", "Q_net", "D_net", "D_pin")
CALL_HEADER = ("index", "state", "D_pin", "sta_pin_token", "unit_sta", "setup_sta",
               "hold_sta", "before_count", "after_count", "added_count",
               "native_hold_buffer_count", "added_names")


def require(ok, message):
    if not ok:
        raise ValueError("TARGETED_HOLD: " + message)


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def load(path):
    return json.loads(Path(path).read_text())


def resolve(value, resolver=None):
    if resolver is not None:
        path = Path(resolver(str(value)))
    else:
        value = str(value)
        path = ROOT / value[6:] if value.startswith("/work/") else Path(value)
        if not path.is_absolute():
            path = ROOT / path
    path = path.resolve()
    require(path.is_relative_to(ROOT), "path outside repository: " + str(value))
    return path


def relative(path):
    return str(resolve(path).relative_to(ROOT))


def bind(path):
    path = resolve(path)
    require(path.is_file() and not path.is_symlink(), "missing/aliased input: " + str(path))
    return {"path": relative(path), "sha256": sha(path)}


def _write_json(path, value):
    with Path(path).open("x") as stream:
        json.dump(value, stream, indent=2, sort_keys=True)
        stream.write("\n")


def _settings(config):
    require(config.get(KEY) is True, "extension is not explicitly enabled")
    phy_tx = config.get(PHY_TX_KEY, False)
    require(type(phy_tx) is bool, "PHY TX selector must be boolean")
    error_counter = config.get(ERROR_COUNTER_KEY, False)
    require(type(error_counter) is bool, "error counter selector must be boolean")
    require(not error_counter or phy_tx, "error counter repair requires the existing PHY TX extension")
    require(config.get("REGIONS_POST_GRT_BUF1_HOLD_ONLY") is True,
            "extension requires base buf1 hold policy")
    value = config.get("GRT_RESIZER_HOLD_SLACK_MARGIN")
    require(not isinstance(value, (bool, str)) and value is not None,
            "ordinary hold margin must be numeric")
    try:
        exact = Decimal(str(value))
    except InvalidOperation as exc:
        raise ValueError("TARGETED_HOLD: invalid ordinary margin") from exc
    require(exact.is_finite() and exact == Decimal("0.12"),
            "ordinary global hold margin must remain 0.12ns")
    return phy_tx, error_counter


def _locations(step, resolver=None):
    step = resolve(step, resolver)
    require(step.name.endswith("-openroad-resizertimingpostgrt"),
            "wrong native stage")
    run = step.parent
    require(re.fullmatch(r"regions_[0-9]+", run.name) is not None
            and run.parent == ROOT / "physical/runs", "wrong native run")
    return step, run, step / "functional_/hold-policy", step / "functional_/hold-policy/targeted-hold"


def _one(run, pattern):
    choices = sorted(run.glob(pattern))
    require(len(choices) == 1 and choices[0].is_dir(), "ambiguous native stage: " + pattern)
    return choices[0]


def _recorded_contract_metadata_matches(recorded_path, contract_path):
    """Compare portable prelaunch metadata only; never access the recorded path."""
    require(isinstance(recorded_path, str) and recorded_path
            and not any(ord(char) < 32 or ord(char) == 127 or char == chr(92) for char in recorded_path),
            "invalid recorded contract metadata path")
    metadata = PurePosixPath(recorded_path)
    require(str(metadata) == recorded_path
            and ".." not in metadata.parts and "." not in metadata.parts
            and not recorded_path.startswith("//"),
            "noncanonical recorded contract metadata path")
    expected = PurePosixPath(relative(contract_path))
    if metadata.is_absolute():
        return (len(metadata.parts) > len(expected.parts)
                and metadata.parts[-len(expected.parts):] == expected.parts)
    return metadata == expected


def _configuration_sources(step, config, contract, resolver=None):
    step, run, proof, folder = _locations(step, resolver)
    _settings(config)
    stage_path = step / "config.json"
    resolved_path = run / "resolved.json"
    pre_path = ROOT / "build/regions-evidence" / (run.name + "-inputs.json")
    stage = load(stage_path)
    resolved_config = load(resolved_path)
    pre = load(pre_path)
    require(pre.get("run") == run.name and pre.get("recorded_before_flow") is True,
            "prelaunch identity differs")
    selected = resolve(pre.get("selected_config", ""), resolver)
    require(selected.parent == ROOT / "physical" and selected.name == run.name + ".json",
            "selected profile is not this run's physical config")
    hashes = pre.get("inputs_sha256", {})
    require(isinstance(hashes, dict) and hashes.get(relative(selected)) == sha(selected),
            "selected config is not prelaunch-bound")
    contract_path = resolve(contract["_binding"]["path"], resolver)
    contract_sha = contract["_binding"]["sha256"]
    require(sha(contract_path) == contract_sha
            and hashes.get(relative(contract_path)) == contract_sha,
            "contract is not prelaunch-bound")
    recorded = pre.get("design_contract", {})
    require(recorded.get("sha256") == contract_sha
            and _recorded_contract_metadata_matches(recorded.get("path"), contract_path),
            "prelaunch design-contract binding differs")
    for candidate in (load(selected), resolved_config, stage, config):
        require(_settings(candidate) == _settings(config),
                "selected/resolved/native PHY TX selection differs")
        value = candidate.get("DESIGN_CONTRACT", "")
        candidate_contract = (selected.parent / value[5:]).resolve() if isinstance(value, str) and value.startswith("dir::") else resolve(value, resolver)
        require(candidate_contract == contract_path, "selected/resolved/native contract differs")
    sources = [contract_path, pre_path, selected, resolved_path, stage_path]
    for name in SOURCE_PATHS:
        path = ROOT / name
        digest = sha(path)
        require(contract["other_inputs_sha256"].get(name) == hashes.get(name) == digest,
                "extension source is not contract/prelaunch-bound: " + name)
        sources.append(path)
    return sources


def _native_spelling(raw, semantic):
    """Accept literal names or one reversible bracket-escape layer only."""
    choices = (semantic, semantic.replace("[", chr(92) + "[").replace("]", chr(92) + "]"))
    require(raw in choices, "noncanonical native bracket spelling")
    return choices.index(raw)


def derive_targets(contract, synthesis, native_nl, ownership, native_def, phy_tx=False, error_counter=False):
    """Resolve semantic state Q bits to original native capture D pins."""
    require(type(phy_tx) is bool, "PHY TX derivation selector must be boolean")
    require(type(error_counter) is bool, "error counter derivation selector must be boolean")
    require(not error_counter or phy_tx, "error counter derivation requires PHY TX")
    states = STATES + ((PHY_TX_STATE,) if phy_tx else ()) + ((ERROR_COUNTER_STATE,) if error_counter else ())
    module = synthesis["modules"][contract["top"]]
    cells = {}
    pattern = r"(?m)^\s*(gf180mcu_fd_sc_mcu7t5v0__\w+)\s+(\S+)\s*\((.*?)\);"
    for master, name, body in re.findall(pattern, native_nl, re.S):
        require(name not in cells, "duplicate native cell")
        pairs = re.findall(r"\.(\w+)\s*\(([^()]*)\)", body)
        require(len({pin for pin, net in pairs}) == len(pairs), "duplicate native terminal")
        cells[name] = {"master": master,
                       "pins": {pin: net.strip().lstrip("\\") for pin, net in pairs}}
    net_section = re.search(r"(?ms)^NETS \d+ ;\n(.*?)^END NETS", native_def)
    require(net_section is not None, "native input DEF NETS section absent")
    def_terms = {}
    net_names = set()
    for net, body in re.findall(r"(?ms)^\s*-\s+(\S+)\s+(.*?);", net_section[1]):
        require(net not in net_names, "duplicate native DEF net")
        net_names.add(net)
        # Connection lists precede + USE / + ROUTED and contain only cell/pin pairs.
        for cell, pin in re.findall(r"\( (\S+) (\S+) \)", body.split("+", 1)[0]):
            key = (cell, pin)
            require(key not in def_terms, "duplicate native DEF terminal")
            def_terms[key] = net
    targets = []
    for state in states:
        extra = state == PHY_TX_STATE
        master = PHY_TX_MASTER if extra else MASTER
        reset_pin = "SETN" if extra else "RN"
        region = ("counters" if state == ERROR_COUNTER_STATE else
                  "tx" if extra or state.startswith("core.tx.data[") else "spi")
        require(contract["state_regions"].get(state) == region, "state region differs: " + state)
        bits = module["netnames"][state]["bits"]
        require(len(bits) == 1 and type(bits[0]) is int, "state Q bit is not unique")
        bit = bits[0]
        mapped = [(name, cell) for name, cell in module["cells"].items()
                  if cell.get("connections", {}).get("Q") == [bit]
                  and cell.get("port_directions", {}).get("Q") == "output"]
        require(len(mapped) == 1, "synthesis state driver is not unique: " + state)
        synth_name, synth_cell = mapped[0]
        require(synth_cell["type"] == master
                and synth_cell["port_directions"].get("D") == "input"
                and len(synth_cell["connections"]["D"]) == 1
                and type(synth_cell["connections"]["D"][0]) is int,
                "unexpected mapped capture flip-flop: " + state)
        if extra:
            require(synth_cell["port_directions"] == {"D": "input", "Q": "output",
                    "CLK": "input", "SETN": "input"}
                    and set(synth_cell["connections"]) == {"D", "Q", "CLK", "SETN"}
                    and all(len(synth_cell["connections"][pin]) == 1
                            and type(synth_cell["connections"][pin][0]) is int
                            for pin in ("CLK", "SETN")), "PHY TX mapped SETN/clock pins differ")
        native = [(name, cell) for name, cell in cells.items()
                  if cell["pins"].get("Q") == state]
        require(len(native) == 1, "native state driver is not unique: " + state)
        native_name, cell = native[0]
        require(cell["master"] == master and {"D", "Q", "CLK", reset_pin} <= set(cell["pins"]),
                "unexpected native capture flip-flop: " + state)
        owned = ownership["cells"][native_name]
        require(owned.get("method") == "named_state_register"
                and owned.get("seed_net") == state and owned.get("region") == region
                and owned.get("type") == master, "native state ownership differs")
        native_q = def_terms.get((native_name, "Q"))
        native_d = def_terms.get((native_name, "D"))
        require(isinstance(native_q, str) and isinstance(native_d, str), "target DEF terminal absent")
        q_escape = _native_spelling(native_q, state)
        d_escape = _native_spelling(native_d, cell["pins"]["D"])
        targets.append({
            "index": len(targets) + 1, "state": state, "synthesis_q_bit": bit,
            "synthesis_d_bit": synth_cell["connections"]["D"][0],
            "synthesis_cell": synth_name, "native_cell": native_name, "master": master,
            "q_pin": native_name + "/Q", "d_pin": native_name + "/D",
            "native_input_d_net": native_d, "native_q_net": native_q,
            "native_verilog_input_d_net": cell["pins"]["D"],
            "native_q_bracket_escape_layer": q_escape, "native_d_bracket_escape_layer": d_escape,
            "region": region, "native_group": "functional_" + region,
        })
    require(len(targets) == len({t["native_cell"] for t in targets})
            == len({t["synthesis_q_bit"] for t in targets}) == len(states), "target identity collision")
    return targets


def _derive_record(step, contract, resolver=None, phy_tx=False, error_counter=False):
    step, run, proof, folder = _locations(step, resolver)
    top = contract["top"]
    synthesis_stage = _one(run, "*-yosys-synthesis")
    repair_stage = _one(run, "*-openroad-repairdesignpostgrt")
    ownership_stage = _one(run, "*-odb-functionalregions")
    state_path = step / "state_in.json"
    state = load(state_path)
    native_path = resolve(state["nl"], resolver)
    require(native_path == repair_stage / (top + ".nl.v"),
            "stage45 native netlist is not same-run design-repair output")
    repair_state_path = repair_stage / "state_out.json"
    require(resolve(load(repair_state_path)["nl"], resolver) == native_path,
            "native netlist is not completed design-repair output")
    paths = {
        "contract": resolve(contract["_binding"]["path"], resolver),
        "synthesis": synthesis_stage / (top + ".nl.v.json"),
        "native_nl": native_path,
        "ownership": ownership_stage / "ownership.json",
        "native_stage45_input": state_path,
        "native_repair_output": repair_state_path,
    }
    for kind in ("odb", "def"):
        path = resolve(state[kind], resolver)
        require(path.is_relative_to(run) and path.is_file(), "stage45 input escapes same run")
        paths["native_stage45_input_" + kind] = path
    targets = derive_targets(contract, load(paths["synthesis"]), paths["native_nl"].read_text(),
                             load(paths["ownership"]), paths["native_stage45_input_def"].read_text(), phy_tx, error_counter)
    return {
        "schema_version": 1,
        "scope": f"Exactly {len(targets)} semantic capture-state D pins; source-bound same-run native targets",
        "run": run.name,
        "targets": targets,
        "sources": {key: bind(path) for key, path in paths.items()},
    }


def _tcl_braced(value):
    value = str(value)
    require(value and not any(char in value for char in "{}\n\r\t"),
            "unsupported target-table Tcl value")
    return "{" + value + "}"


def _target_table(targets):
    rows = ["set ::targeted_targets {"]
    for target in targets:
        rows.append("    {" + " ".join(key + " " + _tcl_braced(target[key])
                                       for key in TABLE_KEYS) + "}")
    return "\n".join([*rows, "}", ""])


def prepare_extension(step, config, contract):
    """Create only fresh optional proof inputs and return all metadata sources."""
    sources = _configuration_sources(step, config, contract)
    step, run, proof, folder = _locations(step)
    require(not folder.exists(), "targeted proof directory already exists")
    record = _derive_record(step, contract, phy_tx=_settings(config)[0], error_counter=_settings(config)[1])
    folder.mkdir()
    targets_path = folder / "targets.json"
    table_path = folder / "target-table.tcl"
    _write_json(targets_path, record)
    with table_path.open("x") as stream:
        stream.write(_target_table(record["targets"]))
    sources.extend(resolve(item["path"]) for item in record["sources"].values())
    sources.extend([targets_path, table_path])
    return list(dict.fromkeys(sources))


def injection(step):
    """Canonical optional fragments; the caller preserves off-path bytes."""
    step, run, proof, folder = _locations(step)
    initial = (
        "set ::targeted_dir " + _tcl_braced(folder) + "\n"
        "source " + _tcl_braced(folder / "target-table.tcl") + "\n"
        "source " + _tcl_braced(ROOT / SOURCE_PATHS[1]) + "\n"
        "targeted_validate_targets 1"
    )
    return {"initial": initial, "repair": "targeted_repair_capture_states"}


def _environment(text, config):
    from post_grt_hold_policy import _native_reserve_env_records
    _settings(config)
    records = _native_reserve_env_records(text)
    if _settings(config)[0]:
        require(records.get(PHY_TX_KEY) == "1", "native PHY TX opt-in differs")
    else:
        require(records.get(PHY_TX_KEY, "0") == "0", "native disabled PHY TX selector differs")
    if _settings(config)[1]:
        require(records.get(ERROR_COUNTER_KEY) == "1", "native error counter opt-in differs")
    else:
        require(records.get(ERROR_COUNTER_KEY, "0") == "0", "native disabled error counter selector differs")
    require(records.get(KEY) == "1"
            and records.get("REGIONS_POST_GRT_BUF1_HOLD_ONLY") == "1",
            "native opt-in/base-policy environment differs")
    exact = {
        "GRT_RESIZER_HOLD_SLACK_MARGIN": Decimal("0.12"),
        "GRT_RESIZER_SETUP_SLACK_MARGIN": Decimal("0.025"),
        "GRT_RESIZER_HOLD_MAX_BUFFER_PCT": Decimal("50"),
    }
    for key, value in exact.items():
        try:
            actual = Decimal(records.get(key, "NaN"))
        except InvalidOperation as exc:
            raise ValueError("TARGETED_HOLD: invalid native environment number") from exc
        allowed = ({value, Decimal.from_float(0.025)}
                   if key == "GRT_RESIZER_SETUP_SLACK_MARGIN" else {value})
        require(actual.is_finite() and actual in allowed, "native environment differs: " + key)
    for key, value in {"GRT_RESIZER_FIX_HOLD_FIRST": "0",
                       "GRT_RESIZER_ALLOW_SETUP_VIOS": "0",
                       "GRT_RESIZER_RUN_GRT": "1"}.items():
        require(records.get(key) == value, "native control differs: " + key)
    return records


def preserve_native_env(step, config, meta):
    """Capture the actual native file before the readback subprocess replaces it."""
    step, run, proof, folder = _locations(step)
    text = (step / "_env.tcl").read_text()
    _environment(text, config)
    path = folder / "native-env.tcl"
    with path.open("x") as stream:
        stream.write(text)
    meta["sources"].append(path)
    meta["source_hashes"][str(path)] = sha(path)


def _bound(path, files):
    path = resolve(path)
    require(files.get(relative(path)) == sha(path), "unbound optional evidence: " + relative(path))


def _tsv(path, header):
    text = Path(path).read_text()
    require(text.endswith("\n") and "\r" not in text, "noncanonical TSV")
    rows = list(csv.reader(io.StringIO(text), delimiter="\t"))
    require(rows and tuple(rows[0]) == header
            and all(len(row) == len(header) for row in rows[1:]), "TSV schema differs")
    return [dict(zip(header, row)) for row in rows[1:]]


def _inventory(record, phase):
    require(set(record) == {"schema_version", "phase", "instances"}
            and record["schema_version"] == 1 and record["phase"] == phase,
            "inventory schema differs")
    rows = record["instances"]
    require(isinstance(rows, list) and all(isinstance(row, list) and len(row) == 2
            and all(isinstance(value, str) for value in row) for row in rows),
            "inventory rows differ")
    require(rows == sorted(rows) and len({row[0] for row in rows}) == len(rows),
            "inventory ordering/identity differs")
    return dict(rows)


def _integer(value):
    require(re.fullmatch(r"0|[1-9][0-9]*", value) is not None, "noncanonical integer")
    return int(value)


def _one_line(lines, text):
    positions = [index for index, line in enumerate(lines) if line == text]
    require(len(positions) == 1, "missing/duplicate native marker: " + text)
    return positions[0]


def _validate_targets_in_snapshots(targets, raw):
    for phase in ("input", "assigned", "output"):
        snapshot = raw[phase]["snapshot"]
        instances = {cell["name"]: cell for cell in snapshot["instances"]}
        require(len(instances) == len(snapshot["instances"]), "duplicate snapshot instance")
        for target in targets:
            cell = instances[target["native_cell"]]
            require(cell["master"] == target["master"] and cell["group"] == target["native_group"],
                    "snapshot target master/ownership differs")
            pins = dict(cell["pins"])
            require(pins["Q"] == target["native_q_net"], "snapshot target state differs")
            if phase == "input":
                require(pins["D"] == target["native_input_d_net"], "input D binding differs")
            types = snapshot["pin_types"][target["native_cell"]]
            require(types["Q"][0] == "OUTPUT" and types["D"][0] == "INPUT",
                    "snapshot target pin directions differ")


def validate_extension(step, config, contract, files, raw, before, after, log, resolve_path=None):
    """Replay enabled proof; return no changes to the base six-key public schema."""
    sources = _configuration_sources(step, config, contract, resolve_path)
    step, run, proof, folder = _locations(step, resolve_path)
    record = _derive_record(step, contract, resolve_path, phy_tx=_settings(config)[0], error_counter=_settings(config)[1])
    count = len(record["targets"])
    targets_path = folder / "targets.json"
    table_path = folder / "target-table.tcl"
    require(load(targets_path) == record, "semantic/native target table differs")
    require(table_path.read_text() == _target_table(record["targets"]), "generated Tcl targets differ")
    expected_files = {"targets.json", "target-table.tcl", "native-env.tcl",
                      "target-native-bindings.tsv", "target-calls.tsv"}
    require(folder.is_dir() and {path.name for path in folder.iterdir()} == expected_files
            and all(path.is_file() and not path.is_symlink() for path in folder.iterdir()),
            "optional proof inventory differs")
    sources.extend(resolve(item["path"], resolve_path) for item in record["sources"].values())
    sources.extend(folder / name for name in expected_files)
    sources.append(proof / "target-begin.json")
    for path in sources:
        _bound(path, files)
    _environment((folder / "native-env.tcl").read_text(), config)
    for kind in ("odb", "def"):
        expected = record["sources"]["native_stage45_input_" + kind]
        actual = raw["input"][kind]
        require(resolve(actual["path"], resolve_path) == resolve(expected["path"], resolve_path)
                and actual["sha256"] == expected["sha256"], "input readback native view binding differs")
    _validate_targets_in_snapshots(record["targets"], raw)
    binding_rows = _tsv(folder / "target-native-bindings.tsv", BIND_HEADER)
    call_rows = _tsv(folder / "target-calls.tsv", CALL_HEADER)
    require(len(binding_rows) == len(call_rows) == count, "target call/binding count differs")
    for target, row in zip(record["targets"], binding_rows):
        expected = dict(zip(BIND_HEADER, map(str, (
            target["index"], target["state"], target["native_cell"], target["master"],
            target["native_group"], target["native_q_net"], target["native_input_d_net"],
            target["d_pin"],
        ))))
        require(row == expected, "native initial target binding differs")

    before_map = _inventory(before, "before-hold")
    begin_map = _inventory(load(proof / "target-begin.json"), "target-begin")
    final_map = _inventory(after, "after-hold")
    require(set(before_map) <= set(begin_map) <= set(final_map), "hold inventory lost cells")
    global_names = set(begin_map) - set(before_map)
    require(all(begin_map[name] == BUFFER for name in global_names), "global additions not buf1")
    require(all(final_map[name] == master for name, master in begin_map.items()),
            "targeted calls changed an existing master")
    targeted_names = set(final_map) - set(begin_map)
    require(all(final_map[name] == BUFFER for name in targeted_names), "target additions not buf1")

    lines = log.splitlines()
    global_calls = [(i, shlex.split(line[2:])) for i, line in enumerate(lines)
                    if line.startswith("+ repair_timing ")]
    require(len(global_calls) == 2
            and "-setup" in global_calls[0][1] and "-hold" in global_calls[1][1],
            "ordinary global call count/order differs")
    native_calls = [(i, shlex.split(line[2:])) for i, line in enumerate(lines)
                    if line.startswith("+ rsz::repair_hold_pin ")]
    require(len(native_calls) == count, "native targeted call count differs")
    for prefix in ("TARGETED_HOLD_CALL ", "TARGETED_HOLD_BIND ", "TARGETED_HOLD_RESULT "):
        require(sum(line.startswith(prefix) for line in lines) == count, "target marker count differs")
    require(sum(line.startswith("TARGETED_HOLD_COMPLETE ") for line in lines) == 1,
            "target completion marker count differs")
    seen = set(begin_map)
    new_names = set()
    pointers = set()
    previous = global_calls[1][0]
    conversion_strings = {}
    common_unit_setup = None
    for target, row, (native_index, argv) in zip(record["targets"], call_rows, native_calls):
        index = target["index"]
        require(row["index"] == str(index) and row["state"] == target["state"]
                and row["D_pin"] == target["d_pin"], "call ledger target/order differs")
        pointer = row["sta_pin_token"]
        require(re.fullmatch(r"\S+", pointer) is not None and pointer not in pointers,
                "invalid/reused target Pin token")
        pointers.add(pointer)
        numeric = [float(row[key]) for key in ("unit_sta", "setup_sta", "hold_sta")]
        unit, setup, hold = numeric
        # The pinned native conversion uses a floating unit scale. Preserve
        # its exact strings and binary products; introduce no slack tolerance.
        current_conversion = tuple(row[key] for key in ("unit_sta", "setup_sta", "hold_sta"))
        margin = PHY_TX_HOLD_NS if target["state"] == PHY_TX_STATE else "0.65"
        if common_unit_setup is None:
            common_unit_setup = current_conversion[:2]
        conversion_strings.setdefault(margin, current_conversion)
        require(current_conversion[:2] == common_unit_setup
                and current_conversion == conversion_strings[margin]
                and all(math.isfinite(value) and value > 0 for value in numeric)
                and setup == unit * 0.025 and hold == unit * float(margin),
                "native STA-unit conversion differs")
        require(argv == ["rsz::repair_hold_pin", pointer, row["setup_sta"], row["hold_sta"],
                         "false", ".5", "10000"], "actual internal command differs")
        old_count, next_count, added_count, native_count = [
            _integer(row[key]) for key in
            ("before_count", "after_count", "added_count", "native_hold_buffer_count")]
        added = row["added_names"].split(",") if row["added_names"] else []
        require(added == sorted(added) and len(added) == len(set(added)) == added_count,
                "call added-name inventory differs")
        require(not (set(added) & seen) and set(added) <= targeted_names,
                "call adds duplicate/unrecorded cell")
        require(old_count == len(seen) and next_count == old_count + added_count,
                "per-call inventory count chain differs")
        seen.update(added)
        new_names.update(added)
        call_text = (f"TARGETED_HOLD_CALL index={index} state={target['state']} "
                     f"pin={target['d_pin']} setup_margin_ns=0.025 hold_margin_ns={margin} "
                     "allow_setup_violations=false max_buffer_percent=0.5 max_passes=10000")
        bind_text = (f"TARGETED_HOLD_BIND index={index} pin={target['d_pin']} "
                     f"sta_pin={pointer} unit_sta={row['unit_sta']} "
                     f"setup_sta={row['setup_sta']} hold_sta={row['hold_sta']}")
        result_text = (f"TARGETED_HOLD_RESULT index={index} added={added_count} "
                       f"native_counter={native_count} inventory_before={old_count} "
                       f"inventory_after={next_count}")
        ci, bi, ri = [_one_line(lines, text) for text in (call_text, bind_text, result_text)]
        require(previous < ci < bi < native_index < ri, "per-call native execution order differs")
        previous = ri
    require(seen == set(final_map) and new_names == targeted_names,
            "call ledger does not reconstruct final inventory")
    complete = (f"TARGETED_HOLD_COMPLETE calls={count} targeted_added={len(targeted_names)} "
                f"global_added={len(global_names)} "
                f"total_added={len(final_map) - len(before_map)}")
    complete_index = _one_line(lines, complete)
    final_marker = _one_line(lines, "POST_GRT_HOLD_POLICY_PRE_FINAL_GRT")
    require(previous < complete_index < final_marker, "target completion/native placement order differs")
    # No native counters are replaced or summed; aggregate additions come from inventories.
    return {"calls": count, "global_added_names": sorted(global_names),
            "targeted_added_names": sorted(targeted_names),
            "aggregate_hold_added_names": sorted(set(final_map) - set(before_map)),
            "native_per_call_counters_unchanged": True}
