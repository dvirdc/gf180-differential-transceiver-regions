# Selected 1×2 region-layout verification — regions_118

The locally qualified GF26e implementation is `regions_118`, using `physical/regions_floorplan_116.json`. It is **346.64 × 325.36 µm**, with seven digital placement regions, a **125 × 65 µm** native PHY and four analog pins. Final filled GDS SHA-256: `bbf415f3f7f7db7fdf6bee639bf1843229017318ab1a09a1a96f0bf41fc29c2a`. The strict local audit binds the final source, metadata and artifact hashes. `PROVENANCE.json` records the release source, artifact and evidence hashes. Remote workflow results apply only to their recorded commit; see the results below.

## Verified local results

Local checks pass for this exact filled GDS: full transistor/resistor LVS, all 12 official prechecks, 44 cases in each routed test mode, and nine-corner timing and clock audits. Extracted timing precedes additive dummy-COMP fill.

| Gate | Result and scope |
|---|---|
| Public functionality | Full 32-bit counter/target interface, coherent snapshots, five patterns, normal byte TX/RX and independent receive checker retained. |
| RTL | 44 unchanged external-pin cases pass; the RTL is byte-identical to the verified compact baseline. |
| Actual synthesis netlist | 44 actual mapped-netlist cases pass, retaining 598 flip-flops and 16 ICGs. |
| Actual routed powered netlist | 44 functional and 44 limited nominal-delay cases pass on the actual routed powered netlist. Specify mode is not SDF and retains disclosed unsupported Icarus `ifnone` diagnostics. |
| Physical regions | Original ownership and containment pass for all 5,219 instances and 150 row segments, including all 598 flip-flops and 16 native ICGs. |
| Detailed routing, antenna and power | Zero native detailed-routing, antenna, Magic DRC and power/connectivity errors; final filled GDS passes official DRC and antenna prechecks. |
| Extracted digital STA | All nine extracted TT/SS/FF × min/nom/max RC corners pass setup, hold, capacitance and slew checks before additive fill. Worst setup 488.450567 ns; worst hold 0.027307 ns at a 625 ns period. |
| Clock-gate audit | All nine corners pass the native clock audit. Coverage includes all 598 FF clocks, 16 native ICGs with TE tied low, 15 dynamic enable checks, 1,196 FF pulse checks and 16 ICG pulse checks at each of nine corners. The one always-enabled gate has E tied high, so dynamic enable checks do not apply to it. |
| Analog macro | Exact selected 29-device circuit and primitive geometry; 145 extracted resistors and 252 capacitors. Fresh loaded regressions pass 60 cases / 7,200 bit decisions across explicit 3.3 V and 5.0 V switch-supply assumptions. |
| Final filled GDS | Fresh exact-GDS full transistor/resistor LVS passes, including the 29-device PHY without a PHY blackbox. |
| Official shuttle prechecks | All 12 tests pass with zero failures, errors or skips, using the pinned GF26e PDK and unchanged official decks. |

Digital STA blackboxes the analog macro; SPICE evidence qualifies its separately stated electrical scope. Setup/hold uncertainty remains 0.25 ns, transition 0.15 ns, and early/late derating 0.95/1.05. The SDC and all nine TT/SS/FF × min/nom/max RC acceptance requirements remain unchanged.

## Area and physical implementation

- Frame: 112,782.7904 µm²; analog macro: 8,125 µm².
- Synthesis cell area: 78,851.584 µm², before physical buffers/taps/fill.
- Final non-filler standard-cell area: 90,663.9552 µm²; digital placement utilization 89.2498%.
- Geometry-derived core area: 109,709.5104 µm². Combined non-filler core occupancy: 90.0459%.
- Digital-island row area: 99,187.9168 µm²; non-filler row occupancy: 91.40625%.
- 3,875 non-filler standard cells, 1,343 fillers and one macro: 5,219 total instances.
- 598 flip-flops plus 16 ICGs. Clock-gate latches are separate from the flip-flop count.

The detailed areas above are derived from final instance and row bounding boxes; the native metrics round their displayed areas. Digital placement utilization divides non-filler standard-cell area by the core area excluding the 8,125 µm² PHY. Combined occupancy includes the PHY; row occupancy divides by the actual digital-island row area.

Fifteen native gates implement enabled banks. A sixteenth gate, permanently enabled and with test-enable low, adds matching clock insertion delay for the remaining 317 flip-flops. This retains the verified compact clock-balancing structure. Native global-route capacitance repair uses a 50% optimization margin. The implementation uses a 0 ns global-route hold-repair target; this target controls buffer insertion and does not change the SDC or signoff limits. `SYNTH_ARITH_TREE=false` remains mandatory for the pinned mapping flow.

The seven digital groups are exclusive rectangles with standard-cell rows cut into islands. One-site side margins are 0.56 µm. The intact PHY is at (7.36, 4.0) µm, with TX above and RX to its right. The 23-row counter band spans y = 121.52–211.68 µm; snapshot and SPI each use 28 rows above it. The final region audit contains 150 row segments across all 81 row levels. Vertical channels are 1.68 µm; the counter band meets the neighboring horizontal boundaries. Four-micrometre placement/PDN halos and a 78.4 µm horizontal Metal3 bridge pitch connect the tightly packed islands. Power also uses vertical Metal4 stripes. Signals use Metal1–Metal4 and clocks use Metal2–Metal4.

`REGIONS_DISABLE_PIN_DENSITY_ADJUST=true` skips only OpenROAD's optional initial pin-density area inflation. The guarded option leaves routability-driven placement, detailed legalization, routing and all acceptance checks enabled. A scoped guard handles antenna repair using global routes before detailed routing. It explicitly freezes original instances, temporarily detaches only group-to-fence links, runs the unchanged native command and restores links and original placement statuses even on failure. It verifies object identity, placements, pin/net connections, groups, fences and row geometry; after successful native repair, each new native diode must lie in exactly one region and pass normal placement checks.

The guard was validated by replaying the preserved trial 112 failure and exercising failure/movement/scope guards. That replay preserved 3,866 originals, 151 rows and seven regions, adding only three contained native diodes. Those are replay-112 counts; trial 118 has its own passing antenna and region checks. The replay, guards, source snapshots and preservation checks are archived in `verification/regions-1x2/flow-validation/`. The acceptance-policy checks and independent release review are archived in `verification/regions-1x2/acceptance-checks/`.

The existing post-detailed-route guard is unchanged. In that phase native repair supplies the original-cell freeze; the wrapper restores fence links, verifies semantic snapshots after successful native return, assigns new native diodes by containment and checks placement. It does not claim the new guard's failure-path restoration or expanded identity/row snapshots.

`DECAP_CELLS=[]` prevents optional post-route decap geometry from colliding with Metal1 signal routes. Ordinary native spacer fillers, endcaps, well taps and rails remain. No dynamic supply-noise qualification is implied.

## Final fill provenance

The raw run retained one `DCF.1a` finding and exit 2. Unchanged official COMP-only fill added 33 squares totaling **825 µm²**, but its separately preserved precheck still had one density finding. A reviewed custom tile-local closure, `scripts/close_compact_regions_comp.py`, then added exactly one **25 µm²** square at **(24.0, 43.2)–(29.0, 48.2) µm**, lattice index `[2, 5]`. Total addition is **850 µm² in 34 squares**, entirely on layer **22/4**.

The official fill retains its 26 µm chip-scribe exclusion. The separate closure uses the project tile's actual residual marker and all material/well keepouts; it changes no official fill algorithm, DRC deck or actual die-scribe rule. Whole-shuttle integration remains separate. `scripts/verify_compact_regions_fill_chain.py` independently proves both stages and their combined effect: no dummy-COMP removals, no other mask changes, and unchanged labels and tile extent.

The final GDS hash is `bbf415f3f7f7db7fdf6bee639bf1843229017318ab1a09a1a96f0bf41fc29c2a`. Fresh full transistor/resistor LVS including the PHY and all 12 unchanged official prechecks pass on those exact bytes. The failed official-only candidate remains under `build/regions_118-candidate`; accepted closure receipts are under `build/regions_118-comp-closure`. Their raw/intermediate/final hashes, geometry proofs and prior failed reports are retained in the release evidence. No post-fill RC or noise qualification is inferred.

Only additive dummy-COMP geometry may be introduced by the reviewed fill stage, with every other layer, label and tile boundary independently checked unchanged. The final exact GDS passed fresh full LVS and all 12 official prechecks. The fixed supplemental patch from the old 2×2 `regions_06` result is not applicable to this 1×2 geometry. No official rule or acceptance check is waived.

## Evidence locations

The release archive is `verification/regions-1x2/`:

- `summary.json` and `physical-audit/`: candidate identity, input receipts, constraints, timing corners and analog/power checks.
- `regions/`: ownership map, complete final instance/row report and compressed final database.
- `implementation/`, `sta/`, `spef/`, `clock-audit/`: exact implementation views and routed timing/clock coverage.
- `routed-tests/`, `digital/`: actual mapped/routed harnesses, logs and summaries.
- `flow-validation/`, `acceptance-checks/`: guarded antenna-integration replay, source/preservation evidence, acceptance-policy regressions and independent release review.
- `verification/`, `precheck/`, `comp-fill/`, `fill-chain/`, `export.json`: final-GDS LVS, official checks, fill receipts and exact raw/final geometry binding.

`experiments/compact-phy/` contains the immutable selected macro and its generator/primitive/electrical evidence. `experiments/compact-logic/balanced-clockgate/` contains the driver, synthesis results and clock-audit scripts. The verified 2×2 regional release at `b4f509e01dfdaf51cde4035a5c5deff18dfeacff` is preserved on `regions-2x2`. The original flat 1×2 at `76001b199c746e8c4f0f24ee2d5f42cadb3d7ae6` also remains intact. Their archives are historical and do not qualify this physical layout.

## Remote workflow results and remaining scope

The default `main` branch is the 1×2 submission version. The existing RTL, GDS/precheck and Docs workflows run on pushes to `main` and support manual dispatch. Check each run's exact commit before using its artifacts.

The previous candidate remains on `compact-1x2` at `d3aa282d9278e6c56692ee1fb2c0e2a95e5bc1a7`. Its [RTL run](https://github.com/dvirdc/gf180-differential-transceiver-regions/actions/runs/46054811897) passed all 44 tests, its [GDS/precheck run](https://github.com/dvirdc/gf180-differential-transceiver-regions/actions/runs/46054815074) passed all 12 official prechecks with artifact hashes matching the release, and its [Docs run](https://github.com/dvirdc/gf180-differential-transceiver-regions/actions/runs/46054818432) produced a verified five-page PDF. These results qualify that candidate commit; later `main` commits require their own workflow results.

There is no GitHub Pages deployment, slot reservation, purchase or shuttle submission.

The analog matrix is a bounded loaded macro-RC simulation, not a full Cartesian PVT sweep, full-chip transient, mismatch/noise study or package model. Digital extraction precedes additive dummy-COMP fill; post-fill coupling/RC and final shuttle integration are not qualified here. Carrier switch-supply voltage, connector mapping, controller firmware, package/board loading and fabricated silicon require separate validation. Digital loopback readout does not measure analog swing, common-mode tolerance, noise immunity or an eye diagram.
