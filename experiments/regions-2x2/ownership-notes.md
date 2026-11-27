# Functional ownership for the visually partitioned 2×2 layout

The source RTL and selected balanced-clock synthesis driver are unchanged.
The regions are a physical partition of the flattened mapped netlist, not
separately synthesized RTL modules.

`tools/classify_regions.py` reads the emitted mapped Verilog and its companion
Yosys JSON. This distinction matters: hidden instance identifiers in Yosys JSON
are not the `_NNNN_` identifiers emitted into Verilog and imported into OpenDB.
The manifest keys use the emitted Verilog names. JSON supplies port directions
and an independent cell/type/pin inventory check.

The supported input is the selected flat scalar-port structural netlist. The
classifier fails on aliases, unknown live cells, unrecognized register names,
different FF/ICG/macro counts, or inconsistent JSON/Verilog inventories. It
does not silently infer a new design's ownership.

## Ownership rules

1. All 598 flip-flops are fixed seeds, identified by their preserved output-net
   names. SPI/configuration/timing owns 140; TX 38; RX 40; BIST 49;
   live counters 161; snapshots/readback 170. The eight SPI reply registers
   belong to readback so their read mux is physically grouped with snapshots.
2. All 16 native clock gates and their common clock/reset/constant support
   belong to a separate infrastructure region.
3. Combinational paths are traversed backward from FF D inputs, functional
   ICG enable inputs, and the nine meaningful top-level digital outputs.
   Traversal stops at FFs, clock gates and the analog macro.
4. Each combinational cell is assigned to the closest downstream endpoint by
   gate distance. A shared cell with equally close owners uses this fixed
   order: BIST, SPI, snapshot, counters, RX, TX, infrastructure. Such ties are
   explicitly recorded as `shared_nearest_regions`.
5. Unused-output constant tie cells belong to infrastructure. Any remaining
   nonconstant cell is an error. No logic is copied, deleted or rewired.

Shared synthesized logic can serve several functions. Its single physical
region is a deterministic placement choice, not proof of exclusive semantic
ownership. Inter-region connections, power and clocks remain present.

The original compact netlist produced 2,622 assignments: 2,621 standard cells
and one unchanged 8,125 µm² analog macro. The digital Liberty areas sum to
78,851.584 µm², matching the selected synthesis report. Region area is only an
initial floorplan estimate; placement, CTS, repair, taps, filler and routing
increase physical occupancy.

A fresh manifest is generated from each candidate's actual synthesis outputs.
Its source hashes bind both inputs, the classifier, and (when requested) the
Liberty area source. Later placement and final audits must verify that the
mapped cell identities and declared fence membership match the physical
database. Newly inserted physical-support cells require explicit assignment
and reporting by that audit.

Example:

```sh
python3 tools/classify_regions.py \
  --netlist physical/runs/RUN/06-yosys-synthesis/tt_um_dvirdc_gf180_diff8.nl.v \
  --json physical/runs/RUN/06-yosys-synthesis/tt_um_dvirdc_gf180_diff8.nl.v.json \
  --liberty /pdk/gf180mcuD/libs.ref/gf180mcu_fd_sc_mcu7t5v0/lib/gf180mcu_fd_sc_mcu7t5v0__tt_025C_3v30.lib \
  --output build/regions/ownership.json
```
