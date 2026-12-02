# How it works

This project implements a two-pin half-duplex differential byte link in the GF180 1x2 analog frame: 346.64 x 325.36 micrometres. BUS+ is ua[0] and BUS− is ua[1]; the remaining analog pins are unused. The local circuit uses VDPWR = 3.3 V and VGND. The default 1.6 MHz core clock produces 100 kbit/s 8N1 traffic with baud divisor 1.

The 140 x 67 micrometre PHY contains 13 NMOS, 13 PMOS and 13 high-poly resistors. Complementary transmission gates disconnect both complete active TX networks when the transmitter releases the pair. The receiver and weak idle bias remain attached. Boost selects an additional drive leg; it is not the output enable.

The UART drives idle for two full bit periods before start, sends the full 8N1 frame, then drives idle for two more bit periods before release. TX_BUSY includes these guards. The serial signal comes from a registered frame output. Normal transmit and remote BIST suppress local receive echo; local BIST deliberately receives the physical analog self-echo.

BIST offers five patterns: PRBS8 with polynomial x^8+x^6+x^5+x^4+1 and seed A5, alternating 55/AA, walking ones, walking zeros and a programmable fixed byte. TX and expected RX sequence states advance independently. Seven public 32-bit counters report checked bytes/bits, mismatched bytes/bits, framing errors, timeouts and normal-mode overruns. The target is also 32 bits. Checked payload bits are saturated eight times checked bytes; timeout is a zero-extended flag because a timeout ends the run. Snapshot captures all counter results together. Status and last-bad-byte registers remain live.

PASS requires DONE, the nonzero target count exactly reached, and no FAIL or OVERFLOW. Runs beyond 536,870,911 checked bytes overflow the payload-bit result and must be split to obtain PASS. Normal receive holds one unread byte; overwriting it sets overrun and sticky FAIL.

Seven digital placement regions retain SPI/configuration/timing, TX, RX, BIST/comparison, live counters, snapshot/readback and clock/reset support. They are one routed circuit, with shared interconnect and power. The source mapping contains 599 flip-flops and 16 native clock gates.

The selected candidate is regions_254. Digital placement utilization is 90.6089%. Its exact filled GDS passes full transistor/resistor LVS and all 12 official GF26e prechecks locally. The 100-case RTL/host suite, 85 mapped cases, and 85 cases in each routed simulation mode pass. Nine routed timing corners pass before additive dummy-COMP fill; worst hold slack is +0.033920867 ns. Full post-fill electrical qualification remains unresolved. The default submission branch, main, selects this two-pin layout; inspect the Actions results at its exact submission commit.

![Two-pin 1x2 regional layout](gds-regions-1x2-annotated.png)

# How to test

Establish the actual carrier supply and connector map, select the project, supply its core clock and reset it. SPI mode 0 uses ui[0]=CSn, ui[1]=SCK, ui[2]=MOSI and uo[0]=MISO. Send exactly 16 clocks per CS assertion, MSB first; each half-period and the CS-high interval must last at least eight core clocks. At 1.6 MHz, 50 kHz SPI is a conservative starting point. Identity is D8 at address 00; protocol version is 02 at 01.

After the final `configure()` writes, keep the bus idle for **50 ms with the actual 1.6 MHz core clock running** before START or SEND. For a two-node test, apply this wait after the final configuration on **BOTH endpoints**; start only after both waits finish. `configure()` does not wait. Baud writes do not reload the divider counter, so an old interval can persist for up to 65,536 actual core clocks (40.96 ms at 1.6 MHz). Do not substitute reset/reconfigure for this wait. At another actual clock rate, allow at least 65,536 cycles with guard time; the 50 ms example assumes actual 1.6 MHz.

The driver’s `clock_hz` describes the actual hardware clock for software timing; it does not program the carrier clock. The executable 1,024-byte local example in host/README.md uses a 5 s deadline only for that test, not remote or long tests.

For local self-echo, leave the pair free of external loopback wiring, select mode 0 at 0E, configure a nonzero target at 08–0B and pattern at 07, then write command 01 to address 03. Poll with a finite host deadline until RUNNING clears. Write command 10 hex to snapshot, then require DONE/PASS, the requested checked-byte count, eight times that count in checked bits, and zero error counters and failure flags. Wait for TX_BUSY to clear before reconfiguration. Repeat all five patterns and both boost settings.

For genuine remote echo, connect BUS+ to BUS+ and BUS− to BUS− on a second compatible powered PHY with the required common reference. Select remote mode 1 at 0E on only the initiator. Keep the peer in normal mode and actively service it promptly with the host driver's `echo_once()` in a responsive loop; do not call the peer's `start()`. The helper waits at least three bit periods after reception before SEND; construct the driver with the actual core clock. Both ends need matching line rates.

The initiator starts its remote deadline after releasing TX: 32,768 oversample ticks, or 20.48 ms at 100 kbit/s. Host service and the entire reply must fit within it. Local BIST instead has a 512-tick receive deadline. There is no hardware autoresponder, collision detector or arbitration. Local PASS alone does not establish a working external link.

The complete register map is in REGISTERS.md. host/diff8.py supports CPython and MicroPython; host/README.md explains the Pico/carrier adapter and service procedure.

# External hardware

Use a compatible Tiny Tapeout carrier/controller and, for remote tests, a second powered compatible PHY. A Pico controls the digital SPI/clock/reset interface through the carrier-approved mapping; its GPIO must not be connected directly to the analog pair. No oscilloscope is required to read functional counters. Carrier firmware, connector numbers, rails and loading still need hardware validation.

Do not short BUS+ to BUS− or add standard 100 Ω/120 Ω differential termination. The circuit is not qualified as LVDS or RS-485. Project uses_vapwr=false does not remove the shuttle access switches' separate supply requirement; simulated switch-supply values are not board wiring instructions. Analog swing, common mode, noise, package/board behavior, full post-fill electrical effects and fabricated silicon require separate characterization.
