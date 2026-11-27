# Selected 2×2 region-layout verification — regions_06

The selected local GF26e candidate is **711.2 × 325.36 µm**, with seven digital placement regions and a **125 × 65 µm** native PHY and four analog pins. Its final filled GDS SHA-256 is `b7424df0f43129673d7b9ebcc0f8c98a385a4f5eae81935188ef7f78f128d64c`. The exact source, metadata and artifact hashes are bound by release provenance. Inspect remote checks on the delivered exact commit in GitHub Actions.

## Selected local results

Local final-GDS LVS and all 12 unchanged official prechecks pass. All nine extracted timing/clock corners and the RTL, mapped and routed digital regressions pass.

| Gate | Result and scope |
|---|---|
| Public functionality | Full 32-bit counter/target interface, coherent snapshots, five patterns, normal byte TX/RX and independent receive checker retained. |
| RTL | 44 unchanged external-pin cases pass; the RTL is byte-identical to the verified compact baseline. |
| Actual synthesis netlist | 44 native-cell functional cases pass; 598 flip-flops and 16 ICGs. |
| Actual routed powered netlist | 44 functional and 44 limited nominal specify-mode cases pass. Specify mode is not SDF and retains disclosed unsupported Icarus `ifnone` diagnostics. |
| Physical regions | Every final cell and row accounted for; original ownership reconstructed; all 598 FFs and 16 ICGs retained in their regions. |
| Detailed routing, antenna and power | Zero final routing, antenna and power-grid violations. |
| Extracted digital STA | All nine TT/SS/FF × min/nom/max RC corners pass setup, hold, maximum slew and capacitance. Worst setup +487.691991 ns; worst hold +0.046470384 ns at a 625 ns period. |
| Clock-gate audit | All 598 FF clocks propagated; all 16 native ICGs have TE tied low. Fifteen dynamic enable checks, 1,196 FF pulse checks and 16 ICG pulse checks are covered at each of the nine corners. The one always-enabled gate has E tied high, so dynamic enable checks do not apply to it. |
| Analog macro | Exact selected 29-device circuit and primitive geometry; 145 extracted resistors and 252 capacitors. Fresh loaded regressions pass 60 cases / 7,200 bit decisions across explicit 3.3 V and 5.0 V switch-supply assumptions. |
| Final filled GDS | Independent reimport/full transistor-and-resistor LVS passes. The PHY is included, not blackboxed in this LVS. |
| Official shuttle prechecks | 12 tests pass; zero failures, errors or skips, with the pinned GF26e PDK and unchanged official decks. |

Digital STA blackboxes the analog macro; SPICE evidence qualifies its separately stated electrical scope. Setup/hold uncertainty remains 0.25 ns, transition 0.15 ns, and early/late derating 0.95/1.05. No physical-rule or timing waiver was introduced.

## Area and physical implementation

- Frame: 231,396.032 µm²; analog macro: 8,125 µm².
- Synthesis cell area: 78,851.584 µm², before physical buffers/taps/fill.
- Final non-filler standard-cell area: 98,575.456 µm²; digital placement utilization approximately 45.73%.
- Geometry-derived core area: 223,686.4896 µm². Combined non-filler core occupancy is approximately 47.70%.
- Available row area inside the digital islands: 178,935.1424 µm²; non-filler cells occupy approximately 55.09% of that row area.
- 4,576 non-filler standard cells, 4,580 fillers and one macro: 9,157 total instances.
- 598 flip-flops plus 16 ICGs. Clock-gate latches are separate from the flip-flop count.

Fifteen native gates implement enabled banks. A sixteenth gate, permanently enabled and with test-enable low, adds matching clock insertion delay for the remaining 317 flip-flops. This retains the verified compact clock-balancing structure. The separated layout uses a 0.5 ns global-route hold-repair target; the SDC and signoff requirements remain unchanged. The synthesis flow has immutable-driver checks and dedicated native-cell regression. `SYNTH_ARITH_TREE=false` remains mandatory for the pinned mapping flow.

The raw routed layout's two DCF.1a dummy-COMP findings are retained in the archive. The unchanged official COMP-only fill algorithm added **6,525 µm² in 283 regions**. Its 26 µm exclusion at the project extent left one DCF.1a window near the bottom of this tile. The official-filled intermediate and its 11/12 precheck result are preserved.

A separate, bounded tile-interior closure added one **5 × 5 µm** dummy-COMP square at **(156.8, 16)–(161.8, 21) µm**, using the official staggered lattice's lower-left indices **(20, −2)** and material/well keepouts. This custom supplemental stage does not modify the official algorithm or any DRC rule. Total additions are **6,550 µm² in 284 regions**, only on layer **22/4**. Independent comparisons of each stage and the combined result prove no dummy-COMP removals and no change to any other mask region, label or tile boundary. The final result passed independent full LVS and all 12 unchanged official prechecks. Whole-shuttle scribe spacing remains an integration check.

The exact qualified artifact was produced by the archived `build/regions06-comp-closure/close_comp.py`. The reusable `scripts/close_regions_comp.py` reproduced identical flattened geometry, labels and bounds; GDS timestamps make its byte hash different. Only the qualified final hash above identifies the released GDS.

The seven digital groups are constrained to exclusive rectangles, and standard-cell rows are cut into islands. Power uses vertical Metal4 stripes and horizontal Metal3 bridges. Signals use Metal1–Metal4 and clocks use Metal2–Metal4. During native post-route antenna repair, existing cells are fixed; the flow proves their exact identity, location, orientation, status, group and connections unchanged, restores fence links and checks every new diode's realized containment before normal placement/routing/antenna checks continue.

`DECAP_CELLS=[]` prevents optional post-route decap geometry from colliding with Metal1 signal routes. Ordinary native spacer fillers, endcaps, well taps and rails remain. No dynamic supply-noise qualification is implied.

## Evidence locations

The selected release archive is `verification/regions-2x2/`:

- `summary.json` and `physical-audit/`: candidate identity, input receipts, constraints, timing corners and analog/power checks.
- `regions/`: exact ownership map, complete final instance/row report and compressed final database.
- `implementation/`, `sta/`, `spef/`, `clock-audit/`: exact implementation views and routed timing/clock coverage.
- `routed-tests/`, `digital/`: actual mapped/routed harnesses, logs and summaries.
- `verification/`, `precheck/`, `comp-fill/`, `export.json`: final-GDS LVS, all 12 official checks and official-stage fill receipts.
- `fill-chain/`: raw export, official intermediate, custom supplemental generator, immutable execution inputs, independent all-layer/label proofs and the intermediate 11/12 precheck result.
- `fill-reproduction/`: reusable closure CLI and its replay/equivalence proof. The timestamp-different replay is retained separately from the qualified final GDS.

`experiments/compact-phy/` contains the immutable selected macro and its generator/primitive/electrical evidence. `experiments/compact-logic/balanced-clockgate/` contains the selected driver, actual synthesis results and reusable clock-audit scripts. The verified 1×2 implementation at commit `76001b199c746e8c4f0f24ee2d5f42cadb3d7ae6` remains intact in its original checkout and branch. Its `verification/compact-1x2/` archive and the earlier `verification/integrated/` archive are historical; neither qualifies this new physical layout.

## Remaining scope

GitHub Actions records RTL, GDS/precheck and Docs results for each tested commit. No GitHub Pages, public publication, slot reservation, purchase or shuttle submission is performed by this work.

The analog matrix is a bounded loaded macro-RC simulation, not a full Cartesian PVT sweep, full-chip transient, mismatch/noise study or package model. Digital extraction precedes additive dummy-COMP fill; post-fill coupling/RC and final shuttle integration are not qualified here. Carrier switch-supply voltage, connector mapping, controller firmware, package/board loading and fabricated silicon require separate validation. Digital loopback readout does not measure analog swing, common-mode tolerance, noise immunity or an eye diagram.
