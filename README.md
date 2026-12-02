# GF26e two-pin differential transceiver

The default submission branch, `main`, selects the exact Run254 **1x2, two-analog-pin** layout. This release promotes the tested two-pin candidate `f8d8bb7e4f74cfc300e826377d1e4b01cac60b3a`; its circuit files and submission metadata are unchanged. The previous four-pin release remains in Git history at `ea80171721fee65be51519bd60f6f5bb45b41446`. Full post-fill electrical qualification remains unresolved.

BUS+ is `ua[0]`; BUS− is `ua[1]`. TX and RX share this pair in half-duplex operation. The 39-device analog PHY, seven separate digital placement regions, 599 flip-flops, 16 clock gates and full 32-bit public counters remain. The frame is 346.64 × 325.36 micrometres. Default operation is 100 kbit/s with a 1.6 MHz clock.

![Exact two-pin filled GDS](docs/gds-regions-1x2-annotated-screen.png)

Local self-echo uses the real on-tile transmitter and receiver without external loopback wires. A remote-link test needs a second compatible powered PHY, shared-pair wiring and scheduled request/reply ownership. Local self-echo cannot prove package-pin or external-wire continuity.

- [Datasheet and testing](docs/info.md)
- [Version 2 register map](REGISTERS.md)
- [Host driver and carrier procedure](host/README.md)
- [Analog PHY](experiments/halfduplex-phy/README.md)
- [Verification and limitations](docs/VERIFICATION.md)
- [Physical regions](docs/REGIONS.md)

## GitHub Actions scope

The GDS and Docs workflows use the official Tiny Tapeout GF analog template actions, pinned to immutable commits. The GDS workflow runs unmodified official prechecks with the GF26e PDK revision; the template's generic GF26c precheck pin is not substituted for the shuttle PDK. There is no Pages deployment. The RTL workflow runs the current 100-case digital/host regression.

Actions package the committed custom GDS and validate it; they do not rerun place-and-route or full analog extraction. `PROVENANCE.json` binds the exact candidate, copied source and archived reports. Workflow success must be checked at the exact `main` submission commit. Pushes to `main` run GDS/precheck, Docs and RTL automatically.

## Reproduction and evidence

The complete source changes for Run254 are included. `physical/regions_254.json` is the selected implementation configuration; `physical/design_2pin.json` binds its inputs. Original prelaunch hashes and local summaries are archived under `verification/two-pin-ci-254/`. Full raw local evidence also remains in the separate immutable local bundle; this repository snapshot does not claim all local build directories are portable or archived here.

The prior four-pin release and its older verification directories are historical. Use the current datasheet, source and two-pin verification directory for this candidate. Post-fill electrical extraction, shuttle integration and hardware characterization remain outstanding. No shuttle reservation, purchase or submission is performed by this branch.
