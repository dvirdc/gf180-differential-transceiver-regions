# Two-pin routed clock qualification

These new helpers qualify the two-pin GF180 implementation. Historical four-pin and compact clock helpers are unchanged. No result is qualified until both commands below pass on a completed final routed candidate.

Run inside the pinned local toolchain:

```sh
python3 tools/run_librelane.py python3 experiments/two-pin-clock/run_audit.py \
  --stage physical/runs/TAG/NN-openroad-stapostpnr \
  --design-contract physical/design_2pin.json \
  --cell-catalogue physical/design-evidence-2pin/repair-family-proof/catalogue.json \
  --ownership physical/runs/TAG/NN-odb-functionalregions/ownership.json \
  --out build/two-pin-clock/TAG
python3 tools/run_librelane.py python3 experiments/two-pin-clock/summarize_audit.py \
  --audit build/two-pin-clock/TAG
```

The first command requires a fresh output directory and a completed STAPostPNR step with all nine PVT/RC corners and three real extracted SPEFs. It verifies the source-bound design contract and immutable mapped ownership, then independently traces the exact final native netlist. Every expected state FF must belong to its originally reviewed ICG; every TE must connect directly to a native tie-low; constant enables must be actual native tie-high connections. The balancing gate must retain its exact contracted state Q-net membership. Only native buffers/inverters with preserved polarity may intervene in clock branches. Counts come from the reviewed contract, never from historical 598/16/317 constants.

The replay uses the pinned LibreLane final STA step, its exact netlist/ODB/SDC/SPEFs/Liberties, and unchanged constraints. Each corner must expose the exact FF clock-pin set, two pulse checks per FF, both clock edges at every ICG CLK/Q pin, positive pulse margins, and setup/hold enable paths for every dynamic gate. A physically constant enable has no timed data path; the audit verifies its native constant source and requires the reports to agree. All bound source, contract, tool, mapped and routed input hashes must match before and after execution. The summary also binds all raw reports and logs through `report-hashes.json`.

`summary.json` schema version 2 is the package API: `qualified`, `design_contract`, `expected_mapping`, `source_stage`, `source_state`, `corner_count`, and per-corner coverage/margins. This is extracted static timing qualification. It does not establish SDF simulation, analog behavior, final filled-GDS DRC/LVS, electrical carrier behavior, or shuttle submission.

The unchanged SDC intentionally does not time asynchronous input arrivals or analog pads. Coverage reports remain mandatory: untimed endpoints are accepted only for the eight analog pad ports, raw RX monitor output, and the four explicitly identified first-stage synchronizer D pins (RX meta, MOSI, SCK and CS). Missing input-delay reports must be limited to the existing asynchronous input ports. Unexpected internal endpoints, absent FF clocks, multiple clocks and loops fail qualification. No timing exception is added by this audit.

For a host-side package audit, import `summarize_audit.summarize(out, write=False, path_resolver=actual_path)`. The resolver maps recorded `/work`, `/pdk` and `/nix` paths to existing local files. This mode performs the same raw-report, source and topology checks, verifies the existing report hash map and summary, returns the deterministic summary, and writes nothing. CLI `--check-only` selects read-only verification when already inside the pinned container.

The final audit also proves the registered serial source: contracted `core.phy_tx` is one native FF Q, and both PHY `din` and `uo_out[6]` reach that exact Q through only aliases and positive buffers certified by the pinned three-PVT Liberty catalogue. Inversion, tristate, busy/index decode, or a different state source fails. The catalogue and each actual Liberty are bound to the source contract/audit inputs.

Every native FF asynchronous-control pin with Liberty recovery/removal arcs receives explicit reports. All RX decoder state (`core.rx.*`) must have real clocked recovery and removal paths in every corner because TX busy/mode controls the decoder reset. Margins must be nonnegative. Static external reset arrivals retain the existing source-bound SDC treatment, with their no-path reports retained; no reset timing exception is added.
