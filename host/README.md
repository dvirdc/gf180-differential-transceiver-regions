# Testing two-pin Diff8 after fabrication

This protocol-02 driver needs a board-specific Tiny Tapeout SPI adapter. The two-pin hardware has not been fabricated or tested. Establish the actual carrier supply, selector, reset, clock and connector map before wiring; no Pico GPIO numbers are prescribed.

## Power, clock and SPI

Power/select/reset the project using a compatible carrier, then provide an actual running **1.6 MHz** core clock for the example. Set unused ui inputs to zero. The clock is a hardware/controller responsibility: `Diff8(transfer, clock_hz=1600000)` does **not** program the carrier clock. Its `clock_hz` argument informs software turnaround timing and must match the actual core clock.

SPI mode 0 is MSB first: ui[0]=CSn, ui[1]=SCK, ui[2]=MOSI and uo[0]=MISO. Implement `transfer(command, value)` with CS low across exactly two bytes and return the **second received SPI byte**. The adapter must have a finite communication timeout and propagate failures; the polling deadline cannot interrupt a blocked SPI call. Keep SCK low/CS high when idle. Each SCK half-period and CS-high interval must last at least eight core clocks: at 1.6 MHz, CS high is at least 5 µs and 50 kHz SPI is a conservative starting point. Put `host/diff8.py` on the Pico; construction checks identity D8/version 02.

The shared analog pair is ua[0]=BUS+ and ua[1]=BUS−; leave ua[2:7] unconnected. Ordinary GPIO must not drive the analog pair. Do not add 100 Ω or 120 Ω differential termination.

## Configuration settling

After the final `configure()` writes, keep the bus idle for **50 ms with the actual 1.6 MHz core clock running** before START or SEND. For a two-node test, apply this wait after the final configuration on **BOTH endpoints**; start only after both waits finish. `configure()` does not wait. Baud writes do not reload the divider counter, so an old interval can persist for up to 65,536 actual core clocks (40.96 ms at 1.6 MHz). Do not substitute reset/reconfigure for this wait. At another actual clock rate, allow at least 65,536 cycles with guard time; the 50 ms example assumes actual 1.6 MHz.

Configure only while BIST, TX and RX are idle. The helper detects rejected writes through `command_error`; it does not settle the divider. Every later reconfiguration restarts the settling requirement. Initial reset is part of bring-up, not an alternative to waiting after final configuration.

## Strict 1,024-byte local self-echo test

This executable MicroPython function assumes a working board-specific `transfer` adapter and actual 1.6 MHz clock. It uses divisor 1 and PRBS8. Its **5 s host deadline is only for this 1,024-byte local test**, not a general remote-test or long-run timeout.

```python
from time import ticks_ms, ticks_diff, sleep_ms
from diff8 import Diff8

def local_bist_1024(transfer):
    # The carrier must already supply an actual running 1,600,000 Hz clock.
    # clock_hz informs software timing; it does not program that clock.
    phy = Diff8(transfer, clock_hz=1600000)
    phy.configure(count=1024, pattern=0, boost=False,
                  divisor=1, remote_echo=False)
    sleep_ms(50)  # after FINAL configure writes, clock running and bus idle
    phy.start()
    started = ticks_ms()
    while True:
        status = phy.status()
        if any(status[k] for k in ("failed", "overflow", "command_error")):
            raise RuntimeError("Local BIST reported a failure")
        if ticks_diff(ticks_ms(), started) >= 5000:
            phy.abort()
            raise RuntimeError("5 s deadline: abort requested; wait for TX idle before reconfiguration")
        if not status["running"] and not status["tx_busy"]:
            break
        sleep_ms(1)

    result = phy.snapshot()
    status = result["status"]
    if (status["running"] or status["tx_busy"]
            or not status["done"] or not status["passed"]
            or any(status[k] for k in ("failed", "overflow", "command_error"))):
        raise RuntimeError("Local BIST did not finish with clean DONE/PASS")
    if result["checked_bytes"] != 1024 or result["checked_bits"] != 8192:
        raise RuntimeError("Local BIST checked-count mismatch")
    for key in ("error_bytes", "error_bits", "framing_errors", "timeouts", "overruns"):
        if result[key] != 0:
            raise RuntimeError("Local BIST counter is nonzero: " + key)
    return result

# After implementing the board-specific transfer(command, value) adapter:
# result = local_bist_1024(transfer)
# print(result)
```

On deadline the example requests abort before raising. Abort stops the checker; an already launched guarded frame can finish, so it is not immediate TX release. It never silently reconfigures.

A timeout, SPI exception, missing DONE/PASS, busy state, count mismatch or any nonzero error counter fails the example. Merely stopping is not PASS. Wait for TX idle before another configuration, including after failure; an already launched guarded frame can finish after an abort. Repeat independent runs for other patterns/boost settings with a new settling wait after final configure.

Local BIST receives the actual analog transmitter through its always-connected receiver on the **same chip and pair**, without external loopback wires. It can pass with an open cable or absent peer; it does not establish a working carrier switch, cable or second endpoint. Snapshot counters are coherent; `status`, `bad_expected` and `bad_actual` are separate live reads.

## Two powered endpoints with an actively serviced peer

Connect BUS+ to BUS+ and BUS− to BUS− on a second compatible, powered PHY using carrier-approved connectors, the required common reference and short paired wires. Each endpoint needs its own SPI adapter and actual running core clock. Use matching line rates; equal divisors match only when actual clocks match.

Configure the peer with `remote_echo=False` and the initiator with `remote_echo=True`. Do **not** call the peer's `start()`; it stays in normal byte mode. Finish configuration on BOTH endpoints, then wait 50 ms at actual 1.6 MHz on each endpoint while both clocks run and the bus remains idle. Coordinate the controllers so both waits finish before starting the initiator.

The peer controller must actively and promptly call `peer.echo_once()` repeatedly. Have its service loop ready before `initiator.start()`. A connected but unserviced peer is not an echo partner and should time out. `echo_once()` handles at most one byte and returns false when no byte is ready. There is no hardware autoresponder, arbitration or collision detector.

RX completion can precede physical release. The helper reads the divisor and waits at least `ceil(48 * divisor * 1000000 / clock_hz)` microseconds (three bit periods) before SEND. An optional `wait_us` callback must wait at least the requested integer duration; otherwise Python/MicroPython sleep is used. Do not rely on incidental SPI/USB latency.

The initiator suppresses its local echo, releases TX, then waits for the peer. Its deadline is 32,768 oversample ticks after release: 2,048 bit periods, or **20.48 ms at 100 kbit/s**. Peer service plus the entire reply must fit. Use a responsive microcontroller loop; USB/OS latency may require a slower agreed baud rate followed by full configuration settling. Choose a separate finite host deadline appropriate to remote count, baud and service budget. The 5 s local example is not a remote deadline. Only one BIST initiator may run on a pair.

## Interface and interpretation

Each guarded 8N1 transmission drives idle for two full bit periods before start and two after the complete stop bit. `tx_busy` includes the guards; `link_status()["tx_drive"]` reports actual drive. Reset or ena=0 releases TX immediately. Normal mode uses `send(byte)` and `receive()`; receive returns a byte or `None`. Only one unread byte is held, with no FIFO; another byte can cause `overruns` and sticky failure.

`status()` keys: `running`, `done`, `passed`, `failed`, `tx_busy`, `rx_ready`, `overflow`, `command_error`. `link_status()` keys: `tx_drive`, `rx_busy`, `remote_wait`. `snapshot()` keys: `checked_bytes`, `checked_bits`, `error_bytes`, `error_bits`, `framing_errors`, `timeouts`, `overruns`, `status`, `bad_expected`, `bad_actual`. The [register map](../REGISTERS.md) defines addresses, flags and command values.

Local receive timeout is 512 oversample ticks (32 bit periods), including own transmission. A 1,250,000-byte local run covers 10,000,000 payload bits and takes approximately 200 seconds at default rate plus overhead; it cannot use the example's 5 s limit. The host caps an unsaturated run at 536,870,911 bytes; hardware target/counters remain 32 bits.

Record actual clocks, divisors, pattern, fixed byte, boost, count, wiring/load, complete counters/status and controller errors. A digital PASS covers only those bits and conditions. Analog swing, common mode, noise margin, loading, eye timing, full post-fill effects and board/silicon characterization need separate measurements.
