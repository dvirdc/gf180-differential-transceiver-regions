# Functional regions in the 1×2 layout

This variant gives the byte transceiver a visible physical organization in the official 346.64 × 325.36 µm GF26e frame. It uses the same RTL, balanced-clock synthesis and immutable 125 × 65 µm analog PHY as the verified flat 1×2 and separated 2×2 implementations.

The digital regions are placement groups in a single routed design. They are not separately hardened digital macros. The existing analog PHY remains a hard macro. Shared power, clock and data wires cross the gaps between regions.

| Region | Function | Flip-flops | Synthesized cell area (µm²) |
|---|---|---:|---:|
| SPI/configuration/timing | SPI input synchronization, command handling, configuration, baud divider and heartbeat | 140 | 13,735.3664 |
| TX | Pattern state, byte selection and UART transmitter | 38 | 5,318.9696 |
| RX | UART sampling, framing and normal receive register | 40 | 4,386.0096 |
| BIST/checker | Test sequencing, expected sequence, comparisons and sticky status | 49 | 12,135.0656 |
| Live counters | Checked bytes, byte/bit errors, framing errors, overruns and timeout state | 161 | 25,328.2176 |
| Snapshot/readback | Coherent counter snapshots and SPI reply logic | 170 | 16,663.7632 |
| Clock/reset support | Sixteen native clock gates, reset and constant support | 0 | 1,284.1920 |

These are synthesis areas before physical-only taps, endcaps, fill, clock buffers, protection diodes and timing repair. Digital synthesis totals 598 flip-flops and 78,851.584 µm². The analog macro adds 8,125 µm² and retains all 20 MOSFETs and nine resistors.

Named flip-flop output nets provide exact register ownership. Combinational cells are assigned by the nearest downstream data or clock-enable consumer, stopping at state-element boundaries. Shared cones use a recorded deterministic tie rule; this organizational choice does not imply exclusive logical ownership. `tools/classify_regions.py` refuses unrecognized live logic and reports every assignment.

## Real physical separation

Each digital group has an exclusive rectangular placement region. Standard-cell rows exist only within the islands, so filler insertion cannot erase the channels. At least one row segment remains at every original row height to preserve the pinned legalizer's coordinate model.

The final map is `physical/regions_floorplan_116.json`, verified against the final `regions_118` database. TX is above the lower-left PHY; RX and clock/reset support are immediately to its right, with BIST farther right. A full-width counter band spans the middle. Snapshot/readback and SPI/configuration occupy the upper left and upper right.

| Region | Lower-left (µm) | Upper-right (µm) | Row levels |
|---|---|---|---:|
| SPI/configuration | (184.80, 211.68) | (346.08, 321.44) | 28 |
| Snapshot/readback | (0.56, 211.68) | (183.12, 321.44) | 28 |
| Live counters | (0.56, 121.52) | (346.08, 211.68) | 23 |
| BIST/checker | (217.28, 3.92) | (346.08, 121.52) | 30 |
| TX | (0.56, 74.48) | (137.20, 121.52) | 12 |
| RX | (138.88, 3.92) | (215.60, 78.40) | 19 |
| Clock/reset support | (138.88, 82.32) | (215.60, 121.52) | 10 |

The final database retains all 81 original row levels in 150 row segments. Side margins are 0.56 µm and vertical channels are 1.68 µm. RX and clock/reset support have a 3.92 µm horizontal gap. The counter band meets adjacent region boundaries at y = 121.52 and 211.68 µm; there is no empty horizontal channel around every block. The final realized-cell audit verifies these bounds and every instance and row segment.

The unchanged analog macro is placed at **(7.36, 4.0) µm**, 3.92 µm below its previous position. Its internal device geometry is unchanged. Placement and power-grid halos are 4 µm; horizontal Metal3 power bridges use a 78.4 µm pitch. The exact realized layout, rather than the nominal map alone, must establish all clearances and connectivity.

Original placed logic must remain in its assigned group. The flow assigns new clock/repair cells at supported outer Tcl legalization points; internal native legalization can occur earlier. New cells must satisfy the final region audit. Native antenna-diode insertion uses separately scoped guards before and after detailed routing. Power uses vertical Metal4 stripes and horizontal Metal3 bridges; routing remains capped at Metal4.

The final region audit passes for all 5,219 instances and 150 row segments, retaining all 598 flip-flops and 16 native ICGs. The audit binds the exact layout database and checks every instance, every row segment, all 598 flip-flops and all 16 clock gates. A colored outline or an initial floorplan does not establish that the final cells satisfy these constraints.

## Electrical interface

The analog interface remains ua[0] TX+, ua[1] TX−, ua[2] RX+ and ua[3] RX−. External same-project loopback connects TX+ to RX+ and TX− to RX−. The 1.6 MHz clock, default 100 kbit/s 8N1 link, SPI register protocol, five test patterns and full 32-bit public counter/target interface are unchanged.

This physical reorganization does not establish extra noise immunity, independent power domains or additional silicon performance. The layout requires its own routing, timing, full-device LVS and official precheck evidence; the preserved 2×2 and flat 1×2 checks cannot qualify it. Current selected-candidate results belong in [VERIFICATION.md](VERIFICATION.md).
