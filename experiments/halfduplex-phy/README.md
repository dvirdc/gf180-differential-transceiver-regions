# Two-pin half-duplex GF180 PHY

This is a new circuit and layout for the two-pin transceiver experiment. The four-pin `experiments/compact-phy` package remains unchanged. Do not substitute its 29-device or external four-pin loopback verification for this package.

The macro is 140 × 67 µm (9,380 µm²). It contains 13 NMOS, 13 PMOS and 13 high-poly resistors, 39 devices in total. The eight ordered ports are `din`, `boost`, `tx_en`, `busp`, `busn`, `dout`, `VDPWR`, `VGND`. Digital inputs and the core use the local 3.3 V supply. `busp` and `busn` are bidirectional analog nodes; `dout` is the continuously active receiver output.

## Circuit and ownership

The existing main and boost transmitter drive legs and their approximately 1 kΩ common-mode shunts terminate on internal `txp` and `txn`. Two complementary transmission gates connect those nodes to the shared pair only when `tx_en=1`. An inverter supplies the complementary gate control. Thus a receiving peer does not place another pair of strong shunts on the link. `boost` selects the extra drive leg and is not an output enable.

The receiver gates connect directly to the shared pair. Four additional poly resistors provide weak on-chip bias when every transmitter is disconnected. Bus+ has a 32 µm upper and 33 µm lower resistor; bus− has a 33 µm upper and 32 µm lower resistor. Width is 1 µm throughout. The mirrored dividers center the nominal common mode at half supply and give positive differential idle bias. The port remains weakly biased in receive mode; only the complete active transmitter network is disconnected. The design has no external analog bias requirement for the tested powered one- and two-endpoint arrangements. It is not an LVDS or RS-485 compliance claim.

`inputs/phy_bias32p5.spice` retains the weaker 32/32.5 µm sizing trial. Its 60-case DC sweep gives active differential 78.986–234.128 mV and idle differential 22.762–27.226 mV. The selected 32/33 µm version gives 75.668–238.205 mV active and 45.169–54.031 mV idle in the same two-powered-endpoint DC matrix. Both retain the 70–350 mV active acceptance range. The selected point exchanges about 3.3 mV of minimum active margin for approximately twice the idle bias. These are schematic PVT results with statistical mismatch disabled; they do not establish manufacturing yield or arbitrary receiver-offset tolerance.

The direction controller must hold `din=1` during a two-bit enable guard, send the complete 8N1 frame, hold idle for a two-bit post-frame guard and then release `tx_en`. Peers must schedule ownership so their drive intervals do not overlap. Receiver output is still available during transmission for local analog self-echo. Remote-response checking must discard this local echo before waiting for the peer; analog loopback by itself does not establish remote communication.

## Evidence and limits

`selected/` contains the frozen GDS, LEF and editable Magic hierarchy. `evidence/verification.json` binds independent exact-GDS Magic DRC, full-device LVS and flat RC extraction to those bytes. Native Magic DRC is zero and full LVS matches all 39 devices and 22 nets uniquely. The exact extraction contains 227 parasitic resistors and 322 capacitors. `geometry-check.json` verifies the eight declared Metal3 LEF pin windows and all Metal4 obstructions against the GDS.

The complete pinned KLayout `decks=all` standalone-macro run is preserved as `evidence/klayout-all.xml` and `.log`. It reports seven global whole-die density requirements: DCF.1b, PL.8, M1.4, M2.4, M4.4, M5.4 and MT.3. There are no non-density findings. This is not a complete-deck pass or a density waiver. Density must be assessed and completed at the appropriate integrated die/shuttle scope.

Fresh exact-PEX qualification passes 60 two-endpoint cases (7,200 bit decisions) and 60 standalone self-echo cases (1,800 decisions). Two-endpoint active differential is 75.041–235.441 mV; standalone active differential is 85.582–249.810 mV. The measured last settling violation is at most 2.106 µs; allowing the 50 ns maximum transient step gives a conservative 2.16 µs bound for these loads, inside the 20 µs guards. All sampled receiver outputs throughout enable/release guards remain above 0.9952 × VDD. These measurements retain the 70–350 mV active swing, 0.2/0.8 × VDD logic and 0.35–0.65 × VDD common-mode acceptance bounds.

A separate 300-case schematic matrix covers the same 60 PVT/boost/switch-rail combinations at each deterministic receiver offset: 0, −10, +10, −20 and +20 mV. Its final status and all exact hashes are recorded in `summary.json` and `manifest.json`. These offsets are sensitivity probes, not Monte Carlo mismatch or manufacturing-yield qualification. Each electrical result retains the executed test source, exact model/netlist hashes, deck, log, bit-center measurement table and raw-waveform SHA256. Raw waveforms remain under ignored `build/`; `check_package.py --verify-local-waves` additionally rehashes those local bytes.

One nominal open-peer negative control is separate from the 420 mandatory runs. Removing peer B's two access-switch instances leaves 60 local echo decisions passing while all 60 remote decisions fail. Its underlying `passed:false` is preserved alongside `expected_negative_control:true`; this is one waveform with 120 decisions, not 60 corner cases.

A separate 12-case diagnostic injects a 100 ns DIN-low plateau, with 10 ns edges, as TX enable rises. It demonstrates susceptibility: receiver output can remain below half supply for 133.8 ns, and up to seven of 32 asynchronous clock-phase probes can sample it. Recovery above 0.8 × VDD occurs by 211 ns. Thus guard duration alone does not qualify rejection of an input glitch; the digital source must provide stable idle before TX enable. The final transceiver's registered serial source is verified separately. This diagnostic is not included as an extra passing immunity matrix.

`evidence/reproduction.json` proves a separate regeneration has identical polygons on every layer of every cell, hierarchy, labels, routing metadata and exact LEF bytes. The regenerated GDS hash differs because timestamp records can change.

Local self-echo reaches the actual analog transmitter and receiver inside the tile, but can pass without a working shuttle switch, package pin, wire or remote endpoint. Two-peer response tests cover the modeled external path. The access switches use their exact transistor-extracted netlist; their RC extraction and independent switch LVS are not claimed. Actual carrier rails, package and board parasitics, complete digital switching noise, arbitrary node count, asymmetric peer supplies and full post-fill electrical behavior remain outside these benches. Both switch VAPWR values, 3.3 V and 5.0 V, are explicit simulation assumptions rather than wiring instructions.

## Reproduction

Use the pinned GF26e PDK and tools in the repository's `tools/` instructions. Native `ngspice` must be available. From the repository root:

```sh
python3 experiments/halfduplex-phy/generate.py --output experiments/halfduplex-phy/build/layout
python3 experiments/halfduplex-phy/verify.py --layout experiments/halfduplex-phy/build/layout
python3 tools/run_eda.py python3 experiments/halfduplex-phy/check_geometry.py
python3 experiments/halfduplex-phy/check_schematic.py
python3 experiments/halfduplex-phy/test_halfduplex.py --netlist experiments/halfduplex-phy/evidence/pex/phy_pex.spice --top phy_pex --label pex
python3 experiments/halfduplex-phy/test_halfduplex.py --offset-mv 0,-10,10,-20,20 --label schematic
python3 experiments/halfduplex-phy/test_halfduplex.py --netlist experiments/halfduplex-phy/evidence/pex/phy_pex.spice --top phy_pex --topology selfecho --label pex-selfecho
python3 experiments/halfduplex-phy/test_negative_control.py
python3 experiments/halfduplex-phy/test_enable_glitch.py
python3 experiments/halfduplex-phy/analyze_guards.py
python3 experiments/halfduplex-phy/check_package.py --verify-local-waves
```

`generate.py` uses archived primitive sources and writes only under this package's ignored `build/` directory. `generate_cells.py` records the separate pinned-PDK primitive generation procedure; running it refreshes `inputs/cells`, so use a separate checkout when checking reproduction of an immutable package. GDS regeneration can change timestamp records. Do not replace the frozen selected artifacts without rerunning all checks and updating their provenance.
