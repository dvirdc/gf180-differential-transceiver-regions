# GF26e differential transceiver — separated 2×2 layout

A complete GF180 differential byte transceiver and autonomous loopback tester, organized into visible functional regions in the **711.2 × 325.36 µm 2×2 analog frame**. Seven digital placement regions sit alongside the unchanged **125 × 65 µm analog PHY**. Power, clocks and signal wires cross the gaps; the digital blocks remain part of one routed design.

The selected implementation is `regions_06`. Local final-GDS LVS and all 12 unchanged official prechecks pass. All nine extracted timing/clock corners and the RTL, mapped and routed digital regressions pass. Its non-filler standard-cell area is **98,575.456 µm²**, or **45.73%** of the core area available outside the macro. See [physical regions](docs/REGIONS.md), [verification and scope](docs/VERIFICATION.md), and [target constraints](docs/TARGET.md).

![Separated 2×2 GDS with functional regions identified](docs/gds-regions-2x2-annotated.png)

[Raw GDS preview without annotations](docs/gds-regions-2x2.png)

## Architecture and testing

The RTL and public interface are unchanged from the verified 1×2 candidate: normal byte TX/RX, 8N1 framing, SPI registers, five self-test patterns, the full 32-bit counter/target interface, coherent snapshots and independent receive checking. Default line rate is 100 kbit/s from a 1.6 MHz clock. The digital circuit retains **598 flip-flops and 16 native clock gates**; the PHY retains its exact 20 MOSFETs, nine resistors and primitive dimensions.

The PHY sits at the lower left, with TX, RX and clock/reset support above it. SPI and BIST occupy the middle column; live counters and snapshots occupy the right. Named state registers anchor ownership; shared combinational logic uses a recorded deterministic nearest-consumer rule. Rows are cut into islands so ordinary filler cells cannot occupy the channels. The final database audit checks every cell and row against these regions.

Software can send ordinary bytes or run PRBS8, alternating 55/AA, walking ones, walking zeros and fixed-byte tests. Seven public 32-bit values report checked bytes/bits, mismatched bytes/bits, framing errors, timeouts and normal receive overruns. Overflow disqualifies PASS. Normal receive has one holding register and no FIFO or flow control, so software must pace transfers.

For physical loopback, connect **ua[0] TX+ → ua[2] RX+** and **ua[1] TX− → ua[3] RX−** through the final carrier's mapped connectors. A compatible controller can supply the clock and read pass/fail counters without an oscilloscope. Carrier connector mapping, supplies and controller firmware still need validation.

- [Register protocol](REGISTERS.md)
- [Host driver and test setup](host/README.md)
- [Datasheet source](docs/info.md)
- [Local EDA and rebuild instructions](tools/README.md)

## Reproduce the layout

After the pinned local EDA setup, a fresh clone can reproduce the selected configuration with:

```sh
python3 experiments/compact-phy/check_package.py
mkdir -p build/physical/phy
cp experiments/compact-phy/selected/gf180_diff_phy.gds experiments/compact-phy/selected/gf180_diff_phy.lef build/physical/phy/
python3 scripts/test_rtl.py
python3 tools/run_regions_trial.py regions_06 --reason 'Reproduce selected separated 2x2 layout'
```

The launcher refuses to overwrite an existing run or prelaunch receipt. For another local run, copy `physical/regions_06.json` to an unused numbered name such as `physical/regions_07.json`, then use `regions_07` as the tag. Run all candidate checks described in [tools/README.md](tools/README.md); a completed placement or routing stage alone does not qualify a release.

The flow keeps balanced synthesis and the unchanged SDC, places functional regions, and verifies that native antenna repair leaves existing cells unchanged. Signal routing uses Metal1–Metal4 and clocks use Metal2–Metal4. A connected Metal3/Metal4 power grid bridges the islands. Post-route decap insertion is disabled; native spacer fillers, well taps and power rails remain. `SYNTH_ARITH_TREE=false` remains required.

## GitHub Actions

| Workflow | Scope |
|---|---|
| `rtl` | External-pin digital regression with a behavioral PHY boundary. |
| `gds` | Verifies committed hashes, packages GDS/OAS/PNG artifacts, and runs unchanged official GF26e prechecks. |
| `docs` | Validates metadata and produces the PDF datasheet artifact. |

The workflows use `contents: read` and have no Pages deployment. Full place-and-route, extracted timing and analog simulations run in the pinned local toolchain. Actions package the committed custom GDS; they do not rerun physical implementation. Check the results for the exact delivered commit before using remote artifacts.

## Evidence history and electrical scope

The selected archive is `verification/regions-2x2/`. The verified **1×2 candidate at `76001b199c746e8c4f0f24ee2d5f42cadb3d7ae6`** remains intact in its original checkout and branch. `verification/compact-1x2/` and the earlier `verification/integrated/` archive are historical evidence for those layouts. They do not qualify this new physical implementation.

The project uses VDPWR = 3.3 V and VGND, with `uses_vapwr: false`. Shared shuttle switches independently use global VAPWR; its carrier voltage remains unconfirmed. Loaded simulations cover explicit 3.3 V and 5.0 V switch-supply assumptions. Full post-fill electrical extraction, shuttle integration, coupling/noise, package/board effects and silicon testing remain separate. This PHY is not qualified as LVDS or RS-485; do not assume standard differential termination.

No slot reservation, purchase or shuttle submission is performed by this work.
