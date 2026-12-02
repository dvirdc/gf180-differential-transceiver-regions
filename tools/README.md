> Current submission-branch notice: main selects the two-pin Run254 layout. Older release/rebuild descriptions below are historical; use README.md, docs/info.md and docs/VERIFICATION.md for current candidate identity and limitations.

# GF26e local EDA environment

This Mac ARM64 setup uses the exact GF26e PDK `1689ac3f2dc763876eaf967227c7dfe831b031ae` and official LibreLane 3.1.0.dev3 ARM64 image runtime. The commands below use the default `../toolchain` directory. `tools/run_librelane.py` accepts `GF_TOOLCHAIN` for its runtime mount, but the actual-mapped regression currently uses the default directory; routed tests select their model directory through `PDK_ROOT`. Keep the default layout for the complete documented sequence. No SKY130 PDK or electrical library is used by the GF design.

## Fresh local setup

Prerequisites on the host: Python 3.14 or newer (the PDK installer uses native `tarfile` Zstandard support), Git, a running Docker engine with ARM64 support, Icarus Verilog (`iverilog` and `vvp`) for digital simulation, and ngspice 46 for the native model tests. The committed LibreLane runtime is ARM64; this setup does not claim a separately tested native x86 toolchain. The container's Python versions are separate from the host interpreter.

1. Build the isolated Debian/Magic/Python base with `docker build -t gf26e-eda:local tools`.
2. Run `python3 tools/install_gf26e_pdk.py`. The installer verifies the official SHA-256 of common technology, GF primitives, 7t5v0 standard cells and GF IO support archives. IO files satisfy the PDK's configuration imports; they do not add pad cells to the project.
3. Run `python3 tools/stage_librelane.py`. This downloads immutable, checksum-verified official OCI layers to host disk and extracts the prebuilt Nix runtime. It does not consume additional Docker image space. Build-only Linux headers and interactive terminal descriptions with case-colliding names are excluded on macOS, as is the unneeded sudo overlay; all EDA executables and their runtime libraries are retained.
4. Stage the pinned official Tiny Tapeout checkout and install the isolated precheck dependencies. On a fresh clone, run:

```sh
mkdir -p build
git clone https://github.com/TinyTapeout/tt-support-tools.git build/tt-tools
git -C build/tt-tools checkout --detach 0922544e6c7f6126047c3fba720b0437fa32a1b8
python3 tools/setup_precheck_env.py
```

If `build/tt-tools` already exists, verify its HEAD rather than cloning over it. The local precheck helper requires this exact commit.

The working Mac reused an already built image by adding the local `gf26e-eda:local` tag to image `sha256:0dc868008fbb4b5b4f7f8a9bf263a3b214fddcdaf970bf8510dd6f1411f4d345`. This tag operation added no image layers. Its existing isolated Python 3.11 dependencies were copied into the new tool directory. `Dockerfile` and the setup script provide a fresh-build route; rebuilding the base is not claimed to reproduce that cached image's exact digest.

## Macro staging and region implementation

The selected flow is `GF180RegionsClassic`, registered by `tools/gf180_regions_flow.py`. It preserves pinned balanced-clock synthesis, then creates functional placement regions and cut-row islands. The selected configuration is `physical/regions_118.json`; rectangles are in `physical/regions_floorplan_116.json`. `physical/integrated.json` is the release copy of the selected configuration; a fresh implementation should use the explicit numbered config above.

On a fresh clone:

```sh
python3 experiments/compact-phy/check_package.py
mkdir -p build/physical/phy
cp experiments/compact-phy/selected/gf180_diff_phy.gds experiments/compact-phy/selected/gf180_diff_phy.lef build/physical/phy/
python3 scripts/test_rtl.py
export GF_RUN=regions_118
python3 tools/run_regions_trial.py "$GF_RUN" --reason 'Reproduce selected compact 1x2 regional layout'
```

The launcher binds the selected config's actual frame, map, macro, RTL and SDC inputs, records immutable prelaunch hashes/commands and refuses to overwrite run, receipt, snapshot, log or result paths. For a fresh repeat, choose an unused numeric tag and copy the selected config to its matching filename:

```sh
cp physical/regions_118.json physical/regions_201.json
export GF_RUN=regions_201
python3 tools/run_regions_trial.py "$GF_RUN" --reason 'Fresh repeat of selected compact 1x2 regional layout'
```

Do not overwrite existing config/run/evidence paths. Original selected receipts cannot serve as a new run's prelaunch snapshot. Continuations must use the launcher's complete recorded initial-state/phase mechanism.

Selected macro GDS SHA-256 is `8d7696a723315a539f7b4901cae311f87cca9b35516c7dda7cf917dba3faca2b`; LEF SHA-256 is `334a0c0fe722d1ff21fc40b0cbc3aa7c6436c3a4579e08634cf80b372ebfd3fb`. Stage these immutable views. The integrated macro location is (7.36, 4.0) µm; moving the hard macro does not regenerate or resize its devices. `analog/layout/` and the original `scripts/route_phy.py` describe the larger historical macro. Independent regeneration uses `experiments/compact-phy/generate.py` and `compare_regenerated.py`; comparison verifies geometry, labels, hierarchy and LEF while tolerating GDS timestamps.

Signals route on Metal1–Metal4 and clocks on Metal2–Metal4. A connected Metal3/Metal4 PDN uses 4 µm macro halos and a 78.4 µm horizontal bridge pitch. One-site side margins recover 1,778.112 µm² versus the original six-site margins; the official template supplies unchanged pins/die bounds, while native floorplanning creates the requested core rows. Map 116 uses 1.68 µm vertical channels, a 23-row central counter band, 28-row upper SPI/snapshot regions and 150 initial row segments across all 81 row levels. Its counter band meets neighboring horizontal boundaries; do not assume an empty row gap between every region. Keep `DECAP_CELLS=[]`, ordinary spacer fillers/taps, `SYNTH_ARITH_TREE=false`, balanced ICG synthesis, the unchanged SDC and all acceptance checks.

`REGIONS_DISABLE_PIN_DENSITY_ADJUST=true` disables only optional initial GPL pin-density inflation through a guarded native flag. Routability-driven placement, legalization and signoff remain enabled. `GRT_DESIGN_REPAIR_MAX_CAP_PCT=50` triggers native capacitance repair at 50% of the unchanged library limit. The zero GRT hold-repair target removes only optional extra repair slack; post-CTS and post-global-route repair remain enabled. The 0.25 ns setup/hold uncertainty and 0.95/1.05 derates remain unchanged, and all nine corners must still meet setup/hold/slew/cap limits. M2/M3 global-route capacity adjustments are 0.1; Metal1/Metal4 remain unadjusted.

## Digital and loaded-macro regressions

Test the actual produced synthesis and final routed netlists:

```sh
python3 tools/test_regions_mapped.py "physical/runs/$GF_RUN"
python3 scripts/test_routed.py "physical/runs/$GF_RUN"
```

The mapped harness checks 598 FFs, 16 ICGs and the always-enabled gate's 317 FF consumers. Routed tests must pass both functional and limited nominal specify modes; inspect `all_modes_passed` in the summary. Specify mode is not SDF.

For a fresh loaded-macro replay, stage the verified extraction and switch topology from the immutable package, then run both switch-supply assumptions:

```sh
mkdir -p build/physical/phy/pex build/analog/access-switch
cp experiments/compact-phy/evidence/pex/phy_pex.spice build/physical/phy/pex/phy_pex.spice
cp experiments/compact-phy/evidence/tt_asw_5v0.spice build/analog/access-switch/tt_asw_5v0.spice
SWITCH_VAPWR=5.0 python3 scripts/test_phy_pex.py
SWITCH_VAPWR=3.3 python3 scripts/test_phy_pex.py
```

Macro PEX SHA-256: `ee74a90df3bf9bd87540dffaa534551a89b7cf249a9c2220b68f6590dcb29d05`; switch SPICE: `ce18f4b7949ffd6e8fd0c17a78173c2069a5fb780ce247f8088cc54abb184d2d`. Both 30-case matrices must pass. These are macro-RC/load simulations, not integrated-chip coupling or post-fill electrical qualification.

## Export, fill and check a routed candidate

The selected raw `regions_118` run passed routing, antenna, power, LVS and all nine extracted setup/hold/capacitance/slew corners. It retained one `DCF.1a` finding. Preserve that raw outcome and export to a fresh directory:

```sh
GF_OFFICIAL=build/${GF_RUN}-candidate
GF_CLOSURE=build/${GF_RUN}-comp-closure
GF_TOP=tt_um_dvirdc_gf180_diff8
python3 tools/run_librelane.py --precheck-python /work/scripts/export_candidate.py "/work/physical/runs/$GF_RUN" "/work/$GF_OFFICIAL"
mkdir "$GF_OFFICIAL/unfilled"
mv "$GF_OFFICIAL/gds/$GF_TOP.gds" "$GF_OFFICIAL/unfilled/$GF_TOP.gds"
python3 tools/run_eda.py python3 scripts/fill_wrapper_comp.py "$GF_OFFICIAL/unfilled/$GF_TOP.gds" "$GF_OFFICIAL/gds/$GF_TOP.gds"
python3 scripts/verify_integrated.py "physical/runs/$GF_RUN" "$GF_OFFICIAL"
python3 tools/run_precheck.py "$GF_OFFICIAL/gds/$GF_TOP.gds"
```

For the selected exact 118 export, official COMP-only fill added 825 µm² in 33 squares; full LVS passed, but the first precheck returned one `DCF.1a` error. That failure is preserved in `build/regions_118-candidate` and its archived evidence. The narrowly bounded custom closure below adds one 5 × 5 µm square at (24.0, 43.2)–(29.0, 48.2) µm on layer 22/4. It uses the actual residual marker and all material/well keepouts; the official algorithm, decks and actual die-scribe rules remain unchanged. The official 26 µm chip-scribe exclusion is retained in the official stage, and whole-shuttle integration remains separate.

These helpers accept only the exact recorded 118 raw/official GDS bytes, frame and marker. A fresh place-and-route run can differ in timestamps or geometry and requires its own reviewed closure and fresh qualification. Do not rewrite expected hashes to bypass the guard. The accepted byte-bound chain and raw/intermediate sources are retained under `verification/regions-1x2/fill-chain/`; restore them to their recorded repository-relative paths when replaying that chain in a fresh checkout.

After confirming the exact source bindings, use a fresh closure root:

```sh
python3 tools/run_eda.py python3 scripts/close_compact_regions_comp.py "$GF_OFFICIAL" "$GF_CLOSURE" --check-only --guard-tests
python3 tools/run_eda.py python3 scripts/verify_compact_regions_fill_chain.py --guard-tests "$GF_OFFICIAL"
python3 tools/run_eda.py python3 scripts/close_compact_regions_comp.py "$GF_OFFICIAL" "$GF_CLOSURE"
python3 tools/run_eda.py python3 scripts/verify_compact_regions_fill_chain.py "$GF_CLOSURE"
GF_CANDIDATE=$GF_CLOSURE/candidate
python3 scripts/verify_integrated.py "physical/runs/$GF_RUN" "$GF_CANDIDATE"
python3 tools/run_precheck.py "$GF_CANDIDATE/gds/$GF_TOP.gds"
```

The independent chain proof checks official additions of 825 µm², custom additions of 25 µm² and the combined 850 µm². No dummy-COMP is removed; every other layer region, transformed label and tile boundary remains unchanged. The selected final GDS passes fresh full transistor/resistor LVS with the PHY included and all 12 unchanged official prechecks. The older `close_regions_comp.py` / `verify_regions_fill_chain.py` pair belongs to the historical 2×2 layout and is not used here.

The exporter binds actual GDS/LEF/source paths and the exact pinned frame. Final extraction/LVS receipts bind circuit, library, Tcl and technology inputs before and after execution. A replayed GDS can differ in timestamp bytes and must retain its own hash and fresh checks; it does not silently replace the qualified artifact.

## Clock, region and release audits

Use the unique completed `*-openroad-stapostpnr` and `*-odb-auditfunctionalregions` steps, not an earlier trial's reports. Identify their directories before running the commands; step numbering can change:

```sh
GF_STA_STEP=$(find "physical/runs/$GF_RUN" -maxdepth 1 -type d -name '*-openroad-stapostpnr')
GF_REGION_STEP=$(find "physical/runs/$GF_RUN" -maxdepth 1 -type d -name '*-odb-auditfunctionalregions')
test -d "$GF_STA_STEP" && test -d "$GF_REGION_STEP"
GF_CLOCK=build/${GF_RUN}-clock-audit
python3 tools/run_librelane.py python3 experiments/compact-logic/balanced-clockgate/run_audit_step.py "/work/$GF_STA_STEP" "/work/$GF_CLOCK"
python3 tools/run_librelane.py python3 experiments/compact-logic/balanced-clockgate/summarize_balanced_audit.py "/work/$GF_CLOCK"
python3 scripts/audit_regions_candidate.py "physical/runs/$GF_RUN" "$GF_CANDIDATE" --prelaunch "build/regions-evidence/${GF_RUN}-inputs.json" --clock-audit "$GF_CLOCK" --region-audit "$GF_REGION_STEP/region_audit.json" --official-fill "$GF_OFFICIAL/gds/$GF_TOP-comp-fill/summary.json" --supplemental-fill "$GF_CLOSURE/summary.json" --fill-chain-proof "$GF_CLOSURE/chain-proof.json"
python3 scripts/package_regions_candidate.py "physical/runs/$GF_RUN" "$GF_CANDIDATE" "build/${GF_RUN}-release" --actual-mapped-summary "build/regions-evidence/${GF_RUN}-mapped/summary.json"
```

Acceptance supports only the two pinned official 1×2/2×2 frames and requires their exact hashes, dimensions, metadata and realized bounds. It binds all reports to the selected run and refuses mismatches. If the run used recorded continuations, pass each required `--resume-receipt` to the auditor; do not relabel old evidence.

The region audit reconstructs original ownership and checks every final cell/row against the exact GDS-source database. General group reconciliation runs before supported outer Tcl legalization calls. It does not intercept every internal C++ legalization and is not a fresh logical ownership classification of repair cells.

The new antenna guard runs on global routes before detailed routing, despite its internal `PRE_GRT` name. It verifies the pinned upstream script hash, makes original PLACED instances FIRM, temporarily detaches only group-to-fence links and runs the unchanged native `repair_antennas` command and arguments. Instance group membership and cut-row islands remain intact. In `finally`, it restores links and original statuses, then verifies original object identities, geometry, connections, groups, fences and rows even when native repair fails. Native errors are propagated. On success it accepts only newly inserted native antenna diodes wholly contained in exactly one region, assigns them and runs `check_placement`.

The guard's replay and failure/movement/scope validation are archived in `verification/regions-1x2/flow-validation/`; acceptance-policy checks and independent release review are in `verification/regions-1x2/acceptance-checks/`. These integration checks accompany the separate passing final-layout checks. The existing post-detailed-route wrapper remains unchanged: native detailed-route repair freezes original cells; that wrapper restores fence links, checks original semantic snapshots after successful repair, assigns contained native diodes and checks placement. Its failure-path and snapshot coverage are narrower than the new guard's.

Packaging writes an isolated bundle and does not promote root artifacts automatically. Metadata changes after precheck require a fresh check. The selected archive is `verification/regions-1x2/`; the 2×2 regional, flat compact and original archives remain historical.

## Render and verify remote artifacts

Use the exact final GDS and its passing realized region audit:

```sh
python3 tools/render_regions.py "$GF_CANDIDATE/gds/$GF_TOP.gds" --regions physical/regions_floorplan_116.json --regions-audit "$GF_REGION_STEP/region_audit.json" --output-prefix build/previews/gf180-regions-1x2
```

The renderer detects the actual supported frame, binds the map to the passing audit and checks the actual PHY bounds. It produces raw and separately annotated PNGs with an exact-source hash; a planned map alone cannot create an audited overlay.

The default `main` branch is the 1×2 submission version. Its existing `rtl`, `gds` and `docs` workflows run on pushes to `main` and support manual dispatch; `regions-2x2` preserves the verified 2×2 regional release. Verify all three results at the exact submission commit. Download GDS/LEF/netlist/metadata, compare their hashes to `PROVENANCE.json`, verify all 12 prechecks and 44 RTL tests, and confirm PNG/OAS/PDF artifacts. Actions package committed custom GDS; they do not rerun the full local place-and-route flow. No Pages job is used.

## Tool/runtime scope

```sh
python3 tools/run_librelane.py python3 -m librelane --version
python3 tools/run_eda.py magic -dnull -noconsole -rcfile /pdk/gf180mcuD/libs.tech/magic/gf180mcuD.magicrc <script.tcl>
python3 tools/run_librelane.py --precheck-python /work/<script.py> <arguments>
```

The wrappers preserve the repository-relative working directory. They mount the repository at `/work`, the PDK at `/pdk` read-only and toolchain support at `/gf-tools` read-only. `GF_EDA_IMAGE` overrides the base image tag. `run_eda.py` selects independently built Magic 8.3.706. `--precheck-python` uses separate Python 3.11 dependencies instead of LibreLane's Python 3.13 environment.

The runtime pins LibreLane 3.1.0.dev3, OpenROAD `dcf36133a369abc8f3c5e5738cd4d82e4903c0e0`, Netgen 1.5.320, KLayout CLI 0.30.9 and Yosys 0.66. The isolated precheck environment uses gdstk 0.9.52, KLayout Python 0.30.14 and NumPy 1.26.4. `GF26E_PDK.json` and `LIBRELANE_PROVENANCE.json` record archive/image identities.

Despite `5v0` in the standard-cell library name, the project selects its actual 3.3 V Liberty files: TT 3.30 V/25°C, SS 3.00 V/125°C and FF 3.60 V/−40°C, each at min/nom/max RC. Do not substitute the library's default 5 V timing envelope. Routing is limited to Metal4; Metal5 remains reserved for shuttle integration.
