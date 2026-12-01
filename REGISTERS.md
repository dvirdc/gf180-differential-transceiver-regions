# Diff8 register interface v2

SPI mode 0, MSB first, exactly 16 SCK pulses while CSn is low. The first byte contains the write flag in bit 7 and the address in bits 6:0. The second byte is write data or returned read data. One register per transaction; no auto-increment. Keep each half SCK period and the CS-high interval at least eight system clocks. ui[0:2] are CSn/SCK/MOSI; uo[0] is MISO. Undefined reads return zero. A transaction truncated before the sixteenth rising SCK edge has no write effect.

| Address (hex) | Access | Meaning |
|---|---|---|
| 00 | R | Identity D8 |
| 01 | R | Protocol version 02 |
| 02 | RW | Boost: 0 or 1; reset 0 |
| 03 | W | Command: one exact value, not a bitmask |
| 04 | RW | TX byte / fixed-pattern byte; reset A5 |
| 05 | R | Normal-mode RX byte; completed read clears RX_READY |
| 06 | R | Live status, defined below |
| 07 | RW | Pattern: 0 PRBS8, 1 alternating 55/AA, 2 walking ones, 3 walking zeros, 4 fixed; reset 0 |
| 08–0B | RW | Target bytes, 32-bit little endian; reset 32 |
| 0C–0D | RW | Baud divisor, 16-bit little endian; reset 1; zero rejected |
| 0E | RW | BIST receive mode: 0 local self-echo, 1 remote echo; reset 0 |
| 0F | R | Live link status: bit 0 TX_DRIVE, bit 1 RX_BUSY, bit 2 REMOTE_WAIT; bits 7:3 zero |
| 10–13 | R | Snapshot checked bytes |
| 14–17 | R | Snapshot checked payload bits |
| 18–1B | R | Snapshot mismatched bytes |
| 1C–1F | R | Snapshot mismatched payload bits |
| 20–23 | R | Snapshot framing errors |
| 24–27 | R | Snapshot receive timeouts |
| 28–2B | R | Snapshot normal-mode receive overruns |
| 2C | R | Live expected byte at last payload mismatch |
| 2D | R | Live actual byte at last payload mismatch |

All seven public counters remain 32-bit little endian. Timeout is exposed in that format but is 0 or 1 per run because the first timeout terminates the run.

Command values are 01 START BIST, 02 CLEAR results, 04 SEND TX byte, 08 ABORT BIST with failure, and 10 SNAPSHOT counters. START and SEND require no running BIST, idle TX and RX, and no pending TX start. START also rejects target zero. CLEAR requires no running BIST, idle TX and no pending TX start; RX need not be idle. All configuration writes, including mode 0E, require idle TX/RX, no pending TX start and no BIST. Boost and mode accept only 0 or 1; pattern accepts only 0–4. Invalid commands, unsupported writes and guarded writes set COMMAND_ERROR and sticky FAIL. A rejected mode write preserves the old mode.

A valid START clears prior errors, live counters, RX_READY and last-mismatch bytes, and resets both sequence states to A5. CLEAR clears live counters and flags but retains the last-mismatch bytes. Neither START nor CLEAR refreshes or invalidates an existing snapshot. ABORT stops the checker but an already launched UART frame can finish; wait for TX idle before reconfiguration. SNAPSHOT is permitted during a run.

Status 06 bits from LSB are RUNNING, DONE, PASS, FAIL, TX_BUSY, RX_READY, OVERFLOW and COMMAND_ERROR. PASS requires DONE, a nonzero target, exactly that many checked bytes, and neither FAIL nor OVERFLOW. Configuration writes and a normal SEND invalidate an old PASS. Status 06/0F and last-mismatch bytes 2C/2D are live; only counters 10–2B form the coherent snapshot bank. Those counters read zero before the first SNAPSHOT and retain the previous snapshot until another SNAPSHOT. For a final report, wait for RUNNING to clear, issue SNAPSHOT, then read the bank.

Counters saturate at FFFFFFFF; overflow is sticky and disqualifies PASS. Checked payload bits are the saturated value of eight times checked bytes; UART framing bits are excluded. Runs longer than 536,870,911 bytes overflow that payload-bit count. The RTL accepts any nonzero 32-bit target; host.configure limits it to 1FFFFFFF to avoid this overflow. Split longer tests into separate runs. Payload mismatches count errors and continue; framing errors or timeout stop BIST.

Pattern 1 starts at 55, then AA. Walking ones starts at 01 and rotates through 80; walking zeros is its bitwise inverse. Fixed mode repeats register 04. PRBS uses polynomial x^8+x^6+x^5+x^4+1, seed A5, left shift, with feedback XOR of old bits 7, 5, 4 and 3. TX and expected RX sequence states advance independently.

One oversample tick is one baud-divisor interval; there are 16 ticks per bit. Rate = core clock / (16 × divisor). At a 1.6 MHz core clock, reset divisor 1 gives 100 kbit/s. Each 8N1 transmission drives two complete idle bit periods before the start bit and two more after the complete stop bit, then releases the differential pair. TX_BUSY and TX_DRIVE include these guards.

In local mode, BIST listens to its own transmission through the attached analog receiver. Its timeout is 512 oversample ticks (32 bit periods) during receive-wait, including its own transmission. In remote mode, self-echo is suppressed digitally while transmitting, and the timeout is 32,768 ticks (2,048 bit periods) counted after its own TX releases. REMOTE_WAIT indicates that specific remote-BIST receive-wait state after release; it is not a general receive-ready flag. Normal SEND also suppresses self-echo.

After an accepted BIST byte, the next-frame gap is 32 oversample ticks locally or 48 remotely, counted only while TX is idle. Thus local gap counting waits for TX release; the remote gap follows the accepted reply with own TX already idle. These gaps are separate from the transmitter's driven-idle guards.

A remote peer must wait at least three bit periods after receiving a request before starting its reply. RX completion occurs around the middle of the stop bit, before the sender has finished its stop bit and two-bit trailing drive guard; RX idle alone does not prove bus release. Both endpoints need matching baud settings and exclusive request/reply ownership. There is no hardware auto-responder. host.echo_once implements a bounded software echo and waits ceil(48 × divisor × 1,000,000 / actual core clock in Hz) microseconds before SEND. Do not rely on SPI/software latency for turnaround.

Baud writes update the divisor but do not reload the running divider counter. Program a nonzero intermediate value for each byte write; `configure()` writes low byte 01, then the new high byte, then the final low byte. After the final `configure()` writes, keep the bus idle for **50 ms with the actual 1.6 MHz core clock running** before START or SEND. For a two-node test, apply this wait after the final configuration on **BOTH endpoints**; start only after both waits finish. `configure()` does not wait. Baud writes do not reload the divider counter, so an old interval can persist for up to 65,536 actual core clocks (40.96 ms at 1.6 MHz). Do not substitute reset/reconfigure for this wait. At another actual clock rate, allow at least 65,536 cycles with guard time; the 50 ms example assumes actual 1.6 MHz.

Output pins: uo[0] MISO, uo[1] raw RX, uo[2] RUNNING, uo[3] PASS, uo[4] FAIL, uo[5] heartbeat, uo[6] raw TX serial, uo[7] one-clock RX-valid pulse. uio[0] is the boost monitor and uio[1] is TX_ENABLE, an output monitor of the PHY drive enable, not a host direction-control input. uio_oe is 03; uio[7:2] outputs and enables are zero. ui[7:3] and uio inputs are unused. Heartbeat toggles every 2^19 core clocks, giving a full-cycle frequency of about 1.53 Hz at 1.6 MHz.

Normal reception holds one byte. A new frame overwriting an unread byte increments overrun and sets FAIL; a simultaneous completed read and new reception retains the new ready byte without overrun. Software must pace transfers; there is no FIFO or hardware flow control. RX has an independent synchronizer/start detector and three center samples rather than a TX-valid strobe. The tested behavioral ±2% clock tolerance is not an analog interoperability guarantee. Reset or ena=0 clears digital state; physical power isolation and reset-release timing still require integration verification.

## Python driver result names

`status()` returns `running`, `done`, `passed`, `failed`, `tx_busy`, `rx_ready`, `overflow` and `command_error`. `link_status()` returns `tx_drive`, `rx_busy` and `remote_wait`. `snapshot()` returns `checked_bytes`, `checked_bits`, `error_bytes`, `error_bits`, `framing_errors`, `timeouts`, `overruns`, `status`, `bad_expected` and `bad_actual`. Use these exact keys; uppercase names above describe register bits. `clock_hz` only informs software turnaround timing and does not program the carrier clock.
