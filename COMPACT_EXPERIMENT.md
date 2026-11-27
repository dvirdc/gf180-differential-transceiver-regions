# Preserved GF180 1×2 compaction baseline

The verified `compact_23b` implementation is preserved at commit `76001b199c746e8c4f0f24ee2d5f42cadb3d7ae6` in the original compact checkout and `compact/gf26e-1x2` branch. Its `verification/compact-1x2/` archive records local routing, all nine extracted timing corners, native clock-gate coverage, full final-GDS transistor/resistor LVS, 44 RTL / 44 actual mapped / 44 routed functional / 44 limited nominal-delay cases, 60 loaded analog cases and all 12 official prechecks.

This separate repository selects **`regions_06`, a physically separated 2×2 implementation**. See [current verification](docs/VERIFICATION.md), [physical regions](docs/REGIONS.md) and [region trial history](experiments/regions-2x2/README.md). The compact results qualify the preserved 1×2 baseline; the new layout has its own routed, extracted and final-GDS evidence in `verification/regions-2x2/`.

The selected 2×2 run disables optional post-route decap insertion with `DECAP_CELLS=[]`, retains ordinary spacer fillers and uses a 0.5 ns GRT hold-repair target with the unchanged SDC. All nine timing/clock corners, full final-GDS LVS and all 12 official prechecks pass. Unchanged official COMP-only fill added 6,525 µm²; one separately verified, bounded 25 µm² tile-interior addition closed the final DCF.1a window without changing other mask geometry or official rules.

Earlier unsuccessful compaction experiments remain under `experiments/compact-transceiver/`. The earlier original 2×2 release at `dc81136485ec0d8a0e100307a48a231a246e4c7f` and its `verification/integrated/` archive are also historical. The full public 32-bit interface, normal 8-bit transceiver and native 125 × 65 µm PHY with all 29 devices and exact primitive dimensions are retained in the selected separated layout.

Remote workflow results belong to the tested exact commit. Shuttle integration, post-fill electrical extraction, carrier and silicon qualification remain separate. No public publication, reservation, purchase or submission is performed.
