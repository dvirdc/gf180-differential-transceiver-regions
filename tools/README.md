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

The selected flow is `GF180RegionsClassic`, registered by `tools/gf180_regions_flow.py`. It preserves pinned balanced-clock synthesis, then creates functional placement regions and cut-row islands. The selected configuration is `physical/regions_06.json`; rectangles are in `physical/regions_floorplan_03.json`. `physical/integrated.json` is the promoted release copy of the selected config.

On a fresh clone:

```sh
python3 experiments/compact-phy/check_package.py
mkdir -p build/physical/phy
cp experiments/compact-phy/selected/gf180_diff_phy.gds experiments/compact-phy/selected/gf180_diff_phy.lef build/physical/phy/
python3 scripts/test_rtl.py
export GF_RUN=regions_06
python3 tools/run_regions_trial.py "$GF_RUN" --reason 'Reproduce selected separated 2x2 layout'
```

The launcher records exact prelaunch hashes and commands, snapshots inputs and refuses to overwrite a run or receipt. If `regions_06` already exists, choose an unused numeric tag and copy the selected config to that matching filename:

```sh
cp physical/regions_06.json physical/regions_07.json
export GF_RUN=regions_07
python3 tools/run_regions_trial.py "$GF_RUN" --reason 'Fresh repeat of selected separated 2x2 layout'
```

Do not overwrite existing config/run/evidence paths. Original selected receipts cannot serve as a new run's prelaunch snapshot.

Selected macro GDS SHA-256 is `8d7696a723315a539f7b4901cae311f87cca9b35516c7dda7cf917dba3faca2b`; LEF SHA-256 is `334a0c0fe722d1ff21fc40b0cbc3aa7c6436c3a4579e08634cf80b372ebfd3fb`. Stage these immutable views. `analog/layout/` and the original `scripts/route_phy.py` describe the larger historical macro. Independent regeneration is available through `experiments/compact-phy/generate.py` and `compare_regenerated.py`; the comparison verifies geometry, labels, hierarchy and LEF while tolerating GDS timestamps.

Signals route on Metal1–Metal4 and clocks on Metal2–Metal4. A connected Metal3/Metal4 PDN bridges the islands. Keep `DECAP_CELLS=[]`: post-route decap insertion would add internal Metal1 after routing. Native spacer fillers and taps remain. Keep `SYNTH_ARITH_TREE=false`, the balanced ICG driver, the unchanged SDC and all acceptance checks. The 0.5 ns GRT hold-repair margin is a repair target; signoff timing requirements are unchanged.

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

Inspect the complete raw run. Routing, antenna, placement, power, full LVS and all nine extracted timing corners must pass; only DCF.1a density findings may remain for additive COMP fill. Use fresh output paths:

```sh
GF_OFFICIAL=build/${GF_RUN}-candidate
GF_TOP=tt_um_dvirdc_gf180_diff8
python3 tools/run_librelane.py --precheck-python /work/scripts/export_candidate.py "/work/physical/runs/$GF_RUN" "/work/$GF_OFFICIAL"
mkdir "$GF_OFFICIAL/unfilled"
mv "$GF_OFFICIAL/gds/$GF_TOP.gds" "$GF_OFFICIAL/unfilled/$GF_TOP.gds"
python3 tools/run_eda.py python3 scripts/fill_wrapper_comp.py "$GF_OFFICIAL/unfilled/$GF_TOP.gds" "$GF_OFFICIAL/gds/$GF_TOP.gds"
python3 tools/run_precheck.py "$GF_OFFICIAL/gds/$GF_TOP.gds"
```

For the selected geometry, this intermediate precheck returns nonzero: 11 tests pass and the DRC test reports the single documented DCF.1a marker. Preserve that result. The official algorithm added 6,525 µm² of dummy COMP but applies a 26 µm exclusion at the project extent; the remaining window lies inside the project tile. The reusable closure helper accepts only this exact bounded marker and matching source/report hashes. Stop if the intermediate failure differs.

```sh
GF_CLOSURE=build/${GF_RUN}-tile-closure
python3 tools/run_eda.py python3 scripts/close_regions_comp.py "$GF_OFFICIAL" "$GF_CLOSURE"
GF_CANDIDATE=$GF_CLOSURE/candidate
python3 tools/run_eda.py python3 scripts/verify_regions_fill_chain.py "$GF_CLOSURE"
python3 scripts/verify_integrated.py "physical/runs/$GF_RUN" "$GF_CANDIDATE"
python3 tools/run_precheck.py "$GF_CANDIDATE/gds/$GF_TOP.gds"
```

The closure output root must not exist. The custom second stage adds one 5 × 5 µm square at (156.8, 16)–(161.8, 21) µm on the unchanged official staggered lattice, for a total of 6,550 µm² in 284 regions. It does not edit the official algorithm or DRC rules. Its before/after input manifests and summary live in `$GF_CLOSURE`; the candidate preserves the original official-filled GDS and fill receipts. The independent proof helper writes `$GF_CLOSURE/chain-proof.json` and refuses to overwrite existing proof evidence.

The exporter binds the actual GDS/LEF and preserves geometry while converting paths to polygons and selecting official pin rectangles. Both fill stages permit only layer 22/4 additions. Independent combined comparisons prove every other mask region, label and boundary unchanged. Final extraction/LVS receipts bind all circuit, library, Tcl and technology inputs before and after execution. All 12 unchanged official prechecks must pass on the exact final GDS, LEF, netlist and metadata. A reproduced GDS can differ in timestamp bytes; its own hash and fresh checks must be recorded.

## Clock, region and release audits

Use the unique completed `*-openroad-stapostpnr` step and a fresh clock-audit directory. In this pinned flow the STA and final region-audit stages are numbered 58 and 60; verify those exact named directories exist:

```sh
GF_CLOCK=build/${GF_RUN}-clock-audit
python3 tools/run_librelane.py python3 experiments/compact-logic/balanced-clockgate/run_audit_step.py "/work/physical/runs/$GF_RUN/58-openroad-stapostpnr" "/work/$GF_CLOCK"
python3 tools/run_librelane.py python3 experiments/compact-logic/balanced-clockgate/summarize_balanced_audit.py "/work/$GF_CLOCK"
python3 scripts/audit_regions_candidate.py "physical/runs/$GF_RUN" "$GF_CANDIDATE" --prelaunch "build/regions-evidence/${GF_RUN}-inputs.json" --clock-audit "$GF_CLOCK" --region-audit "physical/runs/$GF_RUN/60-odb-auditfunctionalregions/region_audit.json" --official-fill "$GF_OFFICIAL/gds/$GF_TOP-comp-fill/summary.json" --supplemental-fill "$GF_CLOSURE/summary.json" --fill-chain-proof "$GF_CLOSURE/chain-proof.json"
python3 scripts/package_regions_candidate.py "physical/runs/$GF_RUN" "$GF_CANDIDATE" "build/${GF_RUN}-release" --actual-mapped-summary "build/regions-evidence/${GF_RUN}-mapped/summary.json"
```

If steps change, identify the unique STA/region stages by their IDs rather than reusing an unrelated numbered directory. Acceptance binds all reports to the selected run and refuses mismatches. Continuations require their recorded receipts; do not relabel prior evidence.

The region audit reconstructs original ownership and checks every final cell and row against the exact GDS-source database. During native post-route antenna repair, existing cells are fixed; the flow temporarily detaches fence links, restores them, proves existing identities/placements/connections unchanged, assigns only new native diodes by actual containment and runs normal placement checks.

Packaging writes an isolated bundle; it does not promote root artifacts automatically. Metadata changes after precheck require a fresh check. The selected archive is `verification/regions-2x2/`; its `fill-chain/` subtree retains both fill stages and the intermediate failed precheck, while `fill-reproduction/` separately retains the reusable-helper equivalence evidence. Older compact/original archives and acceptance scripts remain historical.

GitHub Actions validates and packages committed GDS/OAS/PNG/PDF artifacts and runs official prechecks. It does not perform the full local place-and-route flow.

## Tool/runtime scope

```sh
python3 tools/run_librelane.py python3 -m librelane --version
python3 tools/run_eda.py magic -dnull -noconsole -rcfile /pdk/gf180mcuD/libs.tech/magic/gf180mcuD.magicrc <script.tcl>
python3 tools/run_librelane.py --precheck-python /work/<script.py> <arguments>
```

The wrappers preserve the repository-relative working directory. They mount the repository at `/work`, the PDK at `/pdk` read-only and toolchain support at `/gf-tools` read-only. `GF_EDA_IMAGE` overrides the base image tag. `run_eda.py` selects independently built Magic 8.3.706. `--precheck-python` uses separate Python 3.11 dependencies instead of LibreLane's Python 3.13 environment.

The runtime pins LibreLane 3.1.0.dev3, OpenROAD `dcf36133a369abc8f3c5e5738cd4d82e4903c0e0`, Netgen 1.5.320, KLayout CLI 0.30.9 and Yosys 0.66. The isolated precheck environment uses gdstk 0.9.52, KLayout Python 0.30.14 and NumPy 1.26.4. `GF26E_PDK.json` and `LIBRELANE_PROVENANCE.json` record archive/image identities.

Despite `5v0` in the standard-cell library name, the project selects its actual 3.3 V Liberty files: TT 3.30 V/25°C, SS 3.00 V/125°C and FF 3.60 V/−40°C, each at min/nom/max RC. Do not substitute the library's default 5 V timing envelope. Routing is limited to Metal4; Metal5 remains reserved for shuttle integration.
