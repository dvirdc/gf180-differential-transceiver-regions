# GF26e separated 2×2 layout — selected implementation and trial history

**Selected local result: `regions_06` passes.** Full final-GDS LVS and all 12 unchanged official prechecks pass, alongside all nine extracted timing/clock corners and the RTL, mapped and routed digital regressions. The qualified GDS SHA-256 is `b7424df0f43129673d7b9ebcc0f8c98a385a4f5eae81935188ef7f78f128d64c`. See [verification and scope](../../docs/VERIFICATION.md) and [reproduction](../../tools/README.md).

This separate implementation starts from verified compact commit `76001b199c746e8c4f0f24ee2d5f42cadb3d7ae6`. The original compact checkout and `compact/gf26e-1x2` branch preserve that verified 1×2 candidate. The active root artifacts and metadata describe the new separated 2×2 layout; older verification archives remain historical.

Seven digital placement regions organize the unchanged transceiver logic in the official **711.2 × 325.36 µm** frame. The design retains **598 flip-flops**, **16 native clock gates**, the complete 32-bit public interface and the exact **125 × 65 µm** analog PHY macro. Exclusive regions and cut standard-cell rows create physical gaps; shared power, clocks and inter-block signals cross them. The digital regions are not separately hardened macros.

No shuttle submission, reservation, purchase, public publishing or GitHub Pages changes are included.

## Initial physical ownership

Every synthesized cell has an explicit owner. Named state registers provide fixed seeds; shared combinational cones use a deterministic nearest-sink rule. This is physical organization of the unchanged flat netlist, not separately synthesized RTL hierarchy. Shared logic choices are recorded in the ownership map. See [ownership method](ownership-notes.md).

| Region | Cells | Flip-flops | Synthesized standard-cell area (µm²) |
|---|---:|---:|---:|
| SPI, configuration and timing | 326 | 140 | 13735.3664 |
| TX pattern generator and UART | 179 | 38 | 5318.9696 |
| UART receiver and receive register | 125 | 40 | 4386.0096 |
| BIST sequencing and payload comparison | 533 | 49 | 12135.0656 |
| Live 32-bit counter bank | 912 | 161 | 25328.2176 |
| Snapshot bank and SPI readback | 496 | 170 | 16663.7632 |
| Shared clock, reset and constant support | 50 | 0 | 1284.1920 |

The analog macro is a separate 8,125 µm² block. Placement regions are OpenDB exclusive regions with physical groups, and standard-cell rows are cut to the region islands. This leaves real gaps after filler insertion. Power and inter-block signal wiring still crosses the gaps.

Baseline RTL and loaded extracted-PHY tests were repeated in this worktree: 44 external-pin RTL cases and 60 analog cases / 7,200 bit decisions passed. The selected run additionally passed the actual mapped 44-case regression, routed 44-case functional and 44-case limited nominal specify modes, new extracted timing/clock audits, region containment, final-GDS LVS and official prechecks. Specify mode is not SDF; analog and post-fill scope is stated in the verification document.

## Trial history

- `regions_01`: synthesis matched the baseline exactly (2,622 cells; 78,851.584 µm² digital area), then stopped before regional placement because the flow looked for mapped JSON alongside the floorplan-rewritten netlist. Later runs locate the exact original synthesis output. Original inputs and failure receipts remain under `build/regions-evidence`.
- `regions_02`: regional placement and the actual mapped 44-case regression passed. Post-placement legalization hit a pinned OpenROAD region-check indexing exception because row cutting removed the first and last original row levels. The corrected floorplan retains at least one segment at every original row height, preserving the normal placement checks.
- `regions_03`: row coverage and initial legalization passed. CTS created clock buffers outside their assigned fences, exposing a group-legalizer search failure. An isolated replay passed native detailed placement and placement checking after moving only five new-cell starting points inside their fences. The trial also exposed disconnected power components after row splitting; subsequent runs use a connected Metal3/Metal4 grid.
- `regions_04`: regional placement, CTS and shared power-grid checks passed; detailed routing converged to zero wiring violations. Native post-route antenna repair then failed to legalize one newly inserted ungrouped diode in the fenced floorplan. Subsequent investigation retained native antenna repair and the same checks, adding strict preservation of existing cells and containment checks for new diodes.

Two persistent antenna violations were counter-to-snapshot paths whose protective diodes joined the vulnerable Metal2 segments only through Metal3. An isolated replay permitting Metal1 signal routing cleared both while retaining clean routing and placement. The selected flow uses Metal1–Metal4 for signals and Metal2–Metal4 for clocks. During native detailed-route diode insertion, existing cells are fixed and checked unchanged; region links are restored and every new diode's realized containment is checked before normal placement/routing/antenna checks continue.

- `regions_05`: completed routing and antenna repair; all 9,189 instances passed region containment. Mapped and routed functional regressions each passed 44 cases. This candidate was rejected: final extraction found hold failures down to −0.180397 ns, while full-GDS checks found 1,341 Magic Metal1-spacing errors, 576 KLayout Metal1-spacing findings plus two DCF findings, and 851 LVS errors. Spatial analysis localized every Magic Metal1 finding inside optional decap fillers inserted after routing. Independent comparison of all 229 standard-cell GDS/LEF views found no missing internal Metal1 geometry. An isolated no-decap repair passed Magic and LVS, with only the two DCF findings remaining; that probe was not promoted as the selected run.
- **`regions_06` — selected PASS:** a fresh full run uses `DECAP_CELLS=[]` with ordinary native spacer fillers, the connected Metal3/Metal4 grid and a **0.5 ns GRT hold-repair target**. The SDC and signoff constraints are unchanged. Routing, antenna, power and Magic checks pass with zero violations; all nine extracted timing/clock corners pass, with worst setup **+487.691991 ns** and hold **+0.046470384 ns**. Final non-filler standard cells occupy **98,575.456 µm²**, approximately **45.73%** of the core available outside the macro. The final inventory is 4,576 non-filler standard cells, 4,580 ordinary fillers and one macro.

The raw selected route retained only two DCF.1a findings. Unchanged official COMP-only fill added **6,525 µm² in 283 regions** and left one bounded tile-interior DCF.1a marker. A separate custom closure added one **5 × 5 µm** square at **(156.8, 16)–(161.8, 21) µm** on the official staggered lattice, for **6,550 µm² in 284 regions** total. Independent stage and combined comparisons prove additions only on 22/4, with every other mask region, label and tile boundary unchanged. The qualified final GDS passes full transistor/resistor LVS and **12/12 official prechecks**, with zero failures, errors or skips. No official algorithm, DRC rule or acceptance check was relaxed.

The selected evidence is `verification/regions-2x2/`; failed trials remain historical. Full post-fill electrical extraction, whole-shuttle integration, carrier/board behavior and silicon qualification remain separate.
