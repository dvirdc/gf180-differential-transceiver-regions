#!/usr/bin/env python3
"""Assign the unchanged, flat GF180 transceiver netlist to physical regions.

The emitted Verilog is authoritative for physical instance names. Yosys JSON
uses different names for hidden cells; it supplies pin directions and validates
the flat structural Verilog parser. Ownership is physical organization, not
new RTL hierarchy or a claim that shared combinational logic has one semantic
owner. No input file is modified.
"""
from __future__ import annotations
import argparse
from collections import Counter, defaultdict, deque
import hashlib
import json
from pathlib import Path
import re
from design_contract import load_contract, validate_mapped_inventory, mapped_clock_inventory

DIGITAL_REGIONS = ("spi", "tx", "rx", "bist", "counters", "snapshot", "infrastructure")
TIE_ORDER = ("bist", "spi", "snapshot", "counters", "rx", "tx", "infrastructure")
LABELS = {
    "spi": "SPI, configuration and timing",
    "tx": "TX pattern generator and UART",
    "rx": "UART receiver and receive register",
    "bist": "BIST sequencing and payload comparison",
    "counters": "Live 32-bit counter bank",
    "snapshot": "Snapshot bank and SPI readback",
    "infrastructure": "Shared clock, reset and constant support",
    "analog": "Differential analog PHY",
}

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def ident(s):
    s = s.strip()
    return s[1:] if s.startswith("\\") else s

def seed_region(name):
    name = name.removeprefix("core.")
    if name.startswith(("snap_", "snapshot_valid", "spi_reply")):
        return "snapshot"
    if name.startswith(("checked_bytes", "error_bytes", "error_bits",
                        "framing_errors", "overruns", "timeout_seen")):
        return "counters"
    if name.startswith(("tx.", "tx_sequence", "sent_bytes", "tx_start", "tx_data")):
        return "tx"
    if name.startswith(("rx.", "rx_register", "rx_ready", "phy_rx")):
        return "rx"
    if name.startswith(("bad_expected", "bad_actual", "bist_state",
                        "wait_ticks", "gap_ticks", "rx_sequence", "running",
                        "done", "fail", "command_error", "overflow", "passed")):
        return "bist"
    if name.startswith(("baud_div", "div_count", "heartbeat", "boost", "pattern",
                        "tx_register", "target_count", "cs_pipe", "sck_pipe",
                        "mosi_pipe", "sck_old", "spi_count", "spi_shift",
                        "spi_address", "spi_write", "bus_wr", "bus_rd",
                        "bus_address", "bus_data", "incoming_address")):
        return "spi"
    if name == "phy_tx":
        return "tx"
    return None

def parse_netlist(netlist_path, json_path):
    obj = json.loads(json_path.read_text())
    modules = obj["modules"]
    roots = [(n, m) for n, m in modules.items() if m.get("cells")]
    if len(roots) != 1:
        raise ValueError("Expected one flat populated module in mapped JSON")
    top, module = roots[0]
    specs = {}
    json_signatures = Counter()
    for cell in module["cells"].values():
        cell_type = cell["type"]
        dirs = cell["port_directions"]
        if cell_type in specs and specs[cell_type] != dirs:
            raise ValueError(f"Inconsistent pin directions for {cell_type}")
        specs[cell_type] = dirs
        if any(len(v) != 1 for v in cell["connections"].values()):
            raise ValueError("Expected scalar mapped-cell connections")
        json_signatures[(cell_type, tuple(sorted(cell["connections"])))] += 1

    text = re.sub(r"/\*.*?\*/|//[^\n]*", "", netlist_path.read_text(), flags=re.S)
    pattern = re.compile(r"^\s{2}(\S+)\s+(\\\S+|[\w$]+)\s*\(\s*\n(.*?)^\s{2}\);", re.M | re.S)
    cells = {}
    signatures = Counter()
    for match in pattern.finditer(text):
        cell_type, name, body = match.groups()
        name = ident(name)
        if cell_type not in specs or name in cells:
            raise ValueError(f"Unexpected or repeated cell {cell_type} {name}")
        pins = {}
        for pin, expression in re.findall(r"\.(\w+)\s*\(([^()]*)\)", body):
            value = ident(expression)
            if not value or any(c in value for c in "{},"):
                raise ValueError(f"Unsupported connection at {name}.{pin}: {expression}")
            pins[pin] = value
        residue = re.sub(r"\.\w+\s*\([^()]*\)", "", body).replace(",", "").strip()
        if residue or set(pins) != set(specs[cell_type]):
            raise ValueError(f"Malformed or unsupported instance {name}")
        cells[name] = {"type": cell_type, "pins": pins, "dirs": specs[cell_type]}
        signatures[(cell_type, tuple(sorted(pins)))] += 1
    if signatures != json_signatures:
        raise ValueError("Verilog instances do not match mapped JSON cell/pin inventory")
    if re.search(r"^\s*assign\s", text, re.M):
        raise ValueError("Alias assignments are unsupported; use the selected flat netlist")
    declared = re.findall(r"^module\s+(\S+)\(", text, re.M)
    if declared != [top]:
        raise ValueError("Verilog/JSON top mismatch or multiple modules")
    return top, cells

def liberty_areas(path):
    if path is None:
        return {}
    text = path.read_text()
    return {n: float(a) for n, a in re.findall(
        r"cell\s*\(\s*([^\s)]+)\s*\)\s*\{.*?\barea\s*:\s*([0-9.]+)",
        text, re.S)}


COUNTER_VALUE_POLICY = "gf26e-counter-value-support-v1"
COUNTER_VALUE_DESIGN = "gf26e-diff8-halfduplex-2pin-v1"
COUNTER_VALUE_CATALOGUE = "physical/design-evidence-2pin/repair-family-proof/catalogue.json"

def counter_value_assignment(cells, assigned, contract, catalogue, catalogue_binding):
    """Return a new assignment using complete structural sequential support.

    This changes physical ownership only. It never changes cells, pins, nets,
    hard assignments or the legacy baseline. Unrecognized leaves exclude a
    candidate; inconsistent graph structure or a traversed cycle is an error.
    """
    import copy
    if not contract or contract.get("design_id") != COUNTER_VALUE_DESIGN:
        raise ValueError("Counter-value ownership requires the contracted two-pin design")
    if set(cells) != set(assigned):
        raise ValueError("Counter-value ownership requires a complete baseline assignment")
    state_regions = contract.get("state_regions")
    if not isinstance(state_regions, dict) or not state_regions:
        raise ValueError("Counter-value ownership requires exact contracted state owners")
    for bit in range(32):
        if (state_regions.get(f"core.checked_bytes[{bit}]") != "counters"
                or state_regions.get(f"core.target_count[{bit}]") != "spi"):
            raise ValueError("Counter-value policy requires the exact32-bit counter/target owners")
    masters = catalogue.get("masters")
    if not isinstance(masters, dict) or not masters:
        raise ValueError("Counter-value ownership requires a source-bound master catalogue")
    drivers = {}
    for name, cell in cells.items():
        if set(cell["pins"]) != set(cell["dirs"]):
            raise ValueError(f"Counter-value cell pin/direction mismatch: {name}")
        for pin, net in cell["pins"].items():
            direction = cell["dirs"][pin]
            if direction not in ("input", "output", "inout") or not isinstance(net, str) or not net:
                raise ValueError(f"Counter-value unsupported connection: {name}.{pin}")
            if direction == "output":
                if net in drivers:
                    raise ValueError(f"Counter-value multiple drivers: {net}")
                drivers[net] = (name, pin)
    memo = {}
    visiting = set()

    # Leaf tuple: kind, net, instance, pin, region, master.
    def support(net):
        if net in memo:
            return memo[net]
        if net in visiting:
            raise ValueError(f"Counter-value combinational cycle: {net}")
        visiting.add(net)
        source = drivers.get(net)
        if source is None:
            value = frozenset((("external_or_unknown", net, "", "", "", ""),))
        else:
            name, pin = source
            cell = cells[name]
            typ = cell["type"]
            spec = masters.get(typ)
            if "__dff" in typ:
                q = cell["pins"].get("Q")
                region = state_regions.get(q)
                if (pin != "Q" or q != net or region is None
                        or assigned[name].get("method") != "named_state_register"
                        or assigned[name].get("region") != region
                        or not spec or not spec["semantics"].get("sequential")):
                    value = frozenset((("unsupported_state", net, name, pin, "", typ),))
                else:
                    value = frozenset((("state", net, name, pin, region, typ),))
            elif "__icgtp_" in typ:
                value = frozenset((("clock_gate", net, name, pin, "", typ),))
            elif typ == contract.get("macro", {}).get("cell"):
                value = frozenset((("macro", net, name, pin, "", typ),))
            elif not spec or spec["semantics"].get("sequential"):
                value = frozenset((("unsupported_master", net, name, pin, "", typ),))
            else:
                expected_dirs = {p:v["attributes"].get("direction")
                                 for p,v in spec["semantics"]["pins"].items()
                                 if v["attributes"].get("direction") in ("input", "output", "inout")}
                if expected_dirs != cell["dirs"] or any(d == "inout" for d in expected_dirs.values()):
                    value = frozenset((("unsupported_pin_signature", net, name, pin, "", typ),))
                elif spec.get("constant") in (0, 1) and not any(d == "input" for d in expected_dirs.values()):
                    value = frozenset((("constant", net, name, pin, "", typ),))
                else:
                    inputs = [before for p, before in cell["pins"].items() if cell["dirs"][p] == "input"]
                    if not inputs:
                        value = frozenset((("unsupported_source", net, name, pin, "", typ),))
                    else:
                        value = frozenset().union(*(support(before) for before in inputs))
        visiting.remove(net)
        memo[net] = value
        return value

    result = copy.deepcopy(assigned)
    for name in sorted(cells):
        baseline = assigned[name]
        cell = cells[name]
        if (baseline.get("region") != "bist"
                or baseline.get("method") != "nearest_data_or_enable_sink"
                or "__dff" in cell["type"] or "__icgtp_" in cell["type"]
                or cell["type"] == contract.get("macro", {}).get("cell")):
            continue
        outputs = [net for pin, net in cell["pins"].items() if cell["dirs"][pin] == "output"]
        if not outputs:
            continue
        leaves = frozenset().union(*(support(net) for net in outputs))
        nonconstant = {leaf for leaf in leaves if leaf[0] != "constant"}
        if not nonconstant or any(leaf[0] != "state" for leaf in nonconstant):
            continue
        regions = {leaf[4] for leaf in nonconstant}
        families = {leaf[1].split("[", 1)[0] for leaf in nonconstant}
        if regions == {"counters"}:
            rule = "nonempty_counter_only"
        elif families == {"core.checked_bytes", "core.target_count"} and all(
                re.fullmatch(r"core\.(checked_bytes|target_count)\[(?:[0-9]|[12][0-9]|3[01])\]", leaf[1])
                and leaf[4] == ("counters" if leaf[1].startswith("core.checked_bytes[") else "spi")
                for leaf in nonconstant):
            rule = "checked_bytes_and_target_count_only"
        else:
            continue
        updated = {
            "region": "counters",
            "method": "counter_value_sequential_support",
            "ownership_policy": COUNTER_VALUE_POLICY,
            "baseline_assignment": copy.deepcopy(baseline),
            "sequential_support": {
                "rule": rule,
                "catalogue_binding": copy.deepcopy(catalogue_binding),
                "leaves": [dict(zip(("kind", "net", "instance", "pin", "region", "master"), leaf))
                           for leaf in sorted(leaves)],
            },
        }
        for key in ("type", "area_um2"):
            if key in baseline:
                updated[key] = baseline[key]
        result[name] = updated
    return result

def load_counter_value_catalogue(contract):
    from design_contract import ROOT as contract_root
    path = contract_root / COUNTER_VALUE_CATALOGUE
    expected = contract.get("other_inputs_sha256", {}).get(COUNTER_VALUE_CATALOGUE)
    if not expected or digest(path) != expected:
        raise ValueError("Counter-value master catalogue lacks an exact contract binding")
    return json.loads(path.read_text()), {"path": COUNTER_VALUE_CATALOGUE, "sha256": expected}


def _classify_with_policy(cells, areas, contract=None, ownership_policy=None):
    if ownership_policy not in (None, COUNTER_VALUE_POLICY):
        raise ValueError("Unsupported combinational ownership policy")
    if ownership_policy and (not contract or contract.get("design_id") != COUNTER_VALUE_DESIGN):
        raise ValueError("Counter-value ownership requires the contracted two-pin design")
    drivers = {}
    sinks = defaultdict(list)
    ff = {}
    icg = {}
    macro = {}
    for name, cell in cells.items():
        typ = cell["type"]
        if "__dff" in typ:
            ff[name] = cell
        elif "__icgtp_" in typ:
            icg[name] = cell
        elif typ == "gf180_diff_phy":
            macro[name] = cell
        for pin, net in cell["pins"].items():
            direction = cell["dirs"][pin]
            if direction == "output":
                if net in drivers:
                    raise ValueError(f"Multiple mapped drivers on {net}")
                drivers[net] = name
            elif direction == "input":
                sinks[net].append((name, pin))
    if contract:
        validate_mapped_inventory(cells, contract)
    elif len(ff) != 598 or len(icg) != 16 or len(macro) != 1:
        raise ValueError(f"Unexpected baseline inventory: FF={len(ff)}, ICG={len(icg)}, PHY={len(macro)}")
    hard = {}
    for name, cell in ff.items():
        q = cell["pins"]["Q"]
        region = contract["state_regions"].get(q) if contract else seed_region(q)
        if region is None:
            raise ValueError(f"Unrecognized state register {name}: {q}")
        hard[name] = {"region": region, "method": "named_state_register", "seed_net": q}
    for name in macro:
        hard[name] = {"region": "analog", "method": "existing_hard_macro"}
    for name, cell in icg.items():
        consumers = Counter(hard[s]["region"] for s, pin in sinks[cell["pins"]["Q"]]
                            if s in ff and pin == "CLK")
        if not consumers:
            raise ValueError(f"ICG {name} has no direct FF consumers")
        hard[name] = {"region": "infrastructure", "method": "shared_clock_support",
                      "clock_consumers": dict(sorted(consumers.items()))}

    # Combinational graph is cut at every state element, ICG and macro.
    def cone(net):
        queue = deque([(net, 0)])
        seen = set()
        while queue:
            n, distance = queue.popleft()
            if n in seen:
                continue
            seen.add(n)
            name = drivers.get(n)
            if name is None or name in ff or name in icg or name in macro:
                continue
            yield name, distance
            for pin, before in cells[name]["pins"].items():
                if cells[name]["dirs"][pin] == "input":
                    queue.append((before, distance + 1))

    # Preserve clock/reset infrastructure as its own visible physical group.
    infra_inputs = []
    for cell in ff.values():
        infra_inputs.extend(net for pin, net in cell["pins"].items()
                            if pin in ("CLK", "RN", "RESETN", "SETN"))
    for cell in icg.values():
        infra_inputs.extend(cell["pins"][pin] for pin in ("CLK", "TE"))
        for pin in ("E",):
            source = drivers.get(cell["pins"][pin])
            if source and "__tie" in cells[source]["type"]:
                infra_inputs.append(cell["pins"][pin])
    for net in infra_inputs:
        for name, _ in cone(net):
            hard[name] = {"region": "infrastructure", "method": "clock_reset_constant_cone"}

    distances = defaultdict(dict)
    endpoint_counts = Counter()
    def add_endpoint(net, region):
        endpoint_counts[region] += 1
        for name, distance in cone(net):
            if name not in hard:
                distances[name][region] = min(distances[name].get(region, 10**9), distance)
    for name, cell in ff.items():
        add_endpoint(cell["pins"]["D"], hard[name]["region"])
    # Functional clock enables stay with their consumers; common CLK/TE stays
    # in infrastructure. A gate may serve FFs from several logical regions.
    for name, cell in icg.items():
        for region in hard[name]["clock_consumers"]:
            add_endpoint(cell["pins"]["E"], region)
    # Output-only cones also need ownership. These are the actual top-level
    # monitor assignments; following their inputs does not cross FF boundaries.
    output_regions = {"uo_out[0]": "snapshot", "uo_out[1]": "rx",
                      "uo_out[2]": "bist", "uo_out[3]": "bist",
                      "uo_out[4]": "bist", "uo_out[5]": "spi",
                      "uo_out[6]": "tx", "uo_out[7]": "rx",
                      "uio_out[0]": "spi"}
    if contract:
        # The reviewed two-pin wrapper exports its actual TX-enable control
        # on uio_out[1]. Its separate output buffer has no state sink.
        output_regions["uio_out[1]"] = "tx"
    for net, region in output_regions.items():
        add_endpoint(net, region)
    if contract:
        for cell in macro.values():
            for pin, region in contract["analog_input_regions"].items():
                add_endpoint(cell["pins"][pin], region)

    assigned = dict(hard)
    for name, options in distances.items():
        nearest = min(options.values())
        tied = [r for r in TIE_ORDER if options.get(r) == nearest]
        assigned[name] = {"region": tied[0], "method": "nearest_data_or_enable_sink",
                          "distance": nearest}
        if len(tied) > 1:
            assigned[name]["shared_nearest_regions"] = tied
    # Only constant tie cells are allowed to remain after exhaustive cones.
    # Unrecognized live logic is an error, not silently dumped into a region.
    for name, cell in cells.items():
        if name not in assigned:
            if "__tie" in cell["type"]:
                assigned[name] = {"region": "infrastructure", "method": "constant_output_support"}
            else:
                raise ValueError(f"Unassigned nonconstant cell: {name} ({cell['type']})")
        assigned[name]["type"] = cell["type"]
        if cell["type"] in areas:
            assigned[name]["area_um2"] = areas[cell["type"]]
        elif cell["type"] != "gf180_diff_phy" and areas:
            raise ValueError(f"No Liberty area for {cell['type']}")
    if ownership_policy:
        catalogue, binding = load_counter_value_catalogue(contract)
        assigned = counter_value_assignment(cells, assigned, contract, catalogue, binding)
    summary = {}
    for region in (*DIGITAL_REGIONS, "analog"):
        names = [n for n, value in assigned.items() if value["region"] == region]
        entry = {"label": LABELS[region], "cell_count": len(names),
                 "ff_count": sum(n in ff for n in names),
                 "icg_count": sum(n in icg for n in names),
                 "methods": dict(sorted(Counter(assigned[n]["method"] for n in names).items()))}
        if areas:
            entry["standard_cell_area_um2"] = round(sum(assigned[n].get("area_um2", 0) for n in names), 6)
        if region == "analog":
            entry["macro_area_um2"] = (contract["macro"]["width_um"] * contract["macro"]["height_um"]) if contract else 8125
        summary[region] = entry
    return assigned, summary, dict(endpoint_counts)

def classify(cells, areas, contract=None):
    """Production entry: the explicit two-pin contract selects its bound policy."""
    policy = COUNTER_VALUE_POLICY if contract is not None else None
    return _classify_with_policy(cells, areas, contract, policy)

def classify_baseline_for_review(cells, areas, contract=None):
    """Isolated comparison only; deliberately unavailable through the CLI."""
    return _classify_with_policy(cells, areas, contract, None)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--netlist", type=Path, required=True)
    parser.add_argument("--json", dest="json_path", type=Path, required=True)
    parser.add_argument("--liberty", type=Path)
    parser.add_argument("--design-contract", type=Path)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    top, cells = parse_netlist(args.netlist, args.json_path)
    contract = load_contract(args.design_contract) if args.design_contract else None
    if contract and contract["top"] != top:
        raise ValueError("Mapped top differs from reviewed design contract")
    assigned, summary, endpoints = classify(cells, liberty_areas(args.liberty), contract)
    clocks = mapped_clock_inventory(cells, contract)
    paths = {"netlist": args.netlist, "mapped_json": args.json_path,
             "classifier": Path(__file__).resolve()}
    if args.liberty:
        paths["liberty"] = args.liberty
    if args.design_contract:
        paths["design_contract"] = args.design_contract.resolve()
    result = {
        "schema_version": 2 if contract else 1, "top": top,
        "design_contract": contract["_binding"] if contract else None,
        "clock_inventory": clocks,
        "method": "Named FF Q seeds, shortest reverse combinational path to a data/enable endpoint; deterministic shared-cone tie order",
        "method_limits": "Physical ownership of shared flattened logic is a documented partitioning choice, not preserved RTL module hierarchy.",
        "tie_order": list(TIE_ORDER),
        "provenance": {k: {"path": str(p), "sha256": digest(p)} for k, p in paths.items()},
        "summary": summary, "seed_endpoints": endpoints,
        "totals": {"cells": len(cells), "assigned": len(assigned), "unassigned": 0,
                   "flip_flops": clocks["flip_flops"], "clock_gates": clocks["clock_gates"],
                   "analog_macros": summary["analog"]["cell_count"]},
        "cells": dict(sorted(assigned.items())),
    }
    if contract is not None:
        result["method"] += "; " + COUNTER_VALUE_POLICY + " overrides after hard assignments"
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, indent=2, sort_keys=True) + "\n")
    print(json.dumps({"output": str(args.output), "totals": result["totals"], "summary": summary}, sort_keys=True))

if __name__ == "__main__":
    main()
