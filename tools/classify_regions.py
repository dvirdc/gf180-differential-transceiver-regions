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

def classify(cells, areas):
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
    if len(ff) != 598 or len(icg) != 16 or len(macro) != 1:
        raise ValueError(f"Unexpected baseline inventory: FF={len(ff)}, ICG={len(icg)}, PHY={len(macro)}")
    hard = {}
    for name, cell in ff.items():
        q = cell["pins"]["Q"]
        region = seed_region(q)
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
    for net, region in output_regions.items():
        add_endpoint(net, region)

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
            entry["macro_area_um2"] = 8125
        summary[region] = entry
    return assigned, summary, dict(endpoint_counts)

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--netlist", type=Path, required=True)
    parser.add_argument("--json", dest="json_path", type=Path, required=True)
    parser.add_argument("--liberty", type=Path)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    top, cells = parse_netlist(args.netlist, args.json_path)
    assigned, summary, endpoints = classify(cells, liberty_areas(args.liberty))
    paths = {"netlist": args.netlist, "mapped_json": args.json_path,
             "classifier": Path(__file__).resolve()}
    if args.liberty:
        paths["liberty"] = args.liberty
    result = {
        "schema_version": 1, "top": top,
        "method": "Named FF Q seeds, shortest reverse combinational path to a data/enable endpoint; deterministic shared-cone tie order",
        "method_limits": "Physical ownership of shared flattened logic is a documented partitioning choice, not preserved RTL module hierarchy.",
        "tie_order": list(TIE_ORDER),
        "provenance": {k: {"path": str(p), "sha256": digest(p)} for k, p in paths.items()},
        "summary": summary, "seed_endpoints": endpoints,
        "totals": {"cells": len(cells), "assigned": len(assigned), "unassigned": 0,
                   "flip_flops": 598, "clock_gates": 16, "analog_macros": 1},
        "cells": dict(sorted(assigned.items())),
    }
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, indent=2, sort_keys=True) + "\n")
    print(json.dumps({"output": str(args.output), "totals": result["totals"], "summary": summary}, sort_keys=True))

if __name__ == "__main__":
    main()
