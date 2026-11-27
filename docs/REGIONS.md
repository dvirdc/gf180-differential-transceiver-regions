# Functional regions in the 2×2 layout

This variant gives the byte transceiver a visible physical organization in the official 711.2 × 325.36 µm GF26e frame. It uses the same RTL, balanced-clock synthesis and immutable 125 × 65 µm analog PHY as the verified 1×2 implementation.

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

The original placed logic stays in its assigned group. Newly inserted clock and repair buffers receive a physical region before legalization. Power uses vertical Metal4 stripes and horizontal Metal3 bridges; routing remains capped at Metal4.

The final region audit must bind the exact layout database and check every instance, every row segment, all 598 flip-flops and all 16 clock gates. A colored outline or an initial floorplan does not establish that the final cells satisfy these constraints.

## Electrical interface

The analog interface remains ua[0] TX+, ua[1] TX−, ua[2] RX+ and ua[3] RX−. External same-project loopback connects TX+ to RX+ and TX− to RX−. The 1.6 MHz clock, default 100 kbit/s 8N1 link, SPI register protocol, five test patterns and full 32-bit public counter/target interface are unchanged.

This physical reorganization does not establish extra noise immunity, independent power domains or additional silicon performance. New routing, timing, full-device LVS and official prechecks are required for the new layout. Current selected-candidate results belong in [VERIFICATION.md](VERIFICATION.md).
