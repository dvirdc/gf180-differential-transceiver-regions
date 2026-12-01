"""Host protocol checks; no hardware or analog claims. Run python3 host/test_diff8.py."""
import unittest
from diff8 import Diff8


class Adapter:
    def __init__(self, divisor=1, ready=True):
        self.registers = {0: 0xd8, 1: 2, 6: 32 if ready else 0, 15: 0,
                          5: 0xa7, 12: divisor & 255, 13: divisor >> 8}
        self.events = []

    def transfer(self, command, data):
        address = command & 127
        if command & 128:
            self.events.append(('write', address, data))
            self.registers[address] = data
            return 0
        self.events.append(('read', address))
        result = self.registers.get(address, 0)
        if address == 5:
            self.registers[6] &= ~32
        return result

    def wait_us(self, delay):
        self.events.append(('wait_us', delay))


class DriverTest(unittest.TestCase):
    def make(self, divisor=1, ready=True, clock=1600000):
        adapter = Adapter(divisor, ready)
        driver = Diff8(adapter.transfer, clock_hz=clock, wait_us=adapter.wait_us)
        adapter.events.clear()
        return adapter, driver

    def test_default_echo_waits_before_send(self):
        adapter, driver = self.make()
        self.assertTrue(driver.echo_once())
        wait = adapter.events.index(('wait_us', 30))
        send = adapter.events.index(('write', 3, 4))
        self.assertLess(wait, send)
        self.assertIn(('write', 4, 0xa7), adapter.events)

    def test_large_divisor_uses_current_registers(self):
        adapter, driver = self.make(4096)
        self.assertTrue(driver.echo_once())
        self.assertIn(('wait_us', 122880), adapter.events)
        adapter.registers.update({6: 32, 12: 37, 13: 0})
        self.assertTrue(driver.echo_once())
        self.assertIn(('wait_us', 1110), adapter.events)

    def test_guard_rounds_up_at_actual_clock(self):
        adapter, driver = self.make(37, clock=1333333)
        self.assertTrue(driver.echo_once())
        delay = next(event[1] for event in adapter.events if event[0] == 'wait_us')
        self.assertEqual(delay, 1333)
        self.assertGreaterEqual(delay * 1333333, 48 * 37 * 1000000)

    def test_no_byte_returns_without_delay_or_send(self):
        adapter, driver = self.make(ready=False)
        self.assertFalse(driver.echo_once())
        self.assertFalse(any(event[0] in ('write', 'wait_us') for event in adapter.events))

    def test_invalid_divisor_does_not_transmit(self):
        adapter, driver = self.make(0)
        with self.assertRaises(RuntimeError):
            driver.echo_once()
        self.assertFalse(any(event[0] == 'write' for event in adapter.events))

    def test_send_rejects_active_receiver(self):
        adapter, driver = self.make()
        adapter.registers[15] = 2
        with self.assertRaises(RuntimeError):
            driver.send(0x5a)
        self.assertFalse(any(event[0] == 'write' for event in adapter.events))

    def test_configuration_writes_mode_and_little_endian_target(self):
        adapter, driver = self.make(ready=False)
        driver.configure(count=0x123456, pattern=4, remote_echo=True)
        self.assertEqual(adapter.registers[14], 1)
        self.assertEqual([adapter.registers[i] for i in range(8, 12)], [0x56, 0x34, 0x12, 0])

    def test_actual_clock_must_be_valid(self):
        adapter = Adapter()
        for clock in (0, -1, 1.6):
            with self.assertRaises(ValueError):
                Diff8(adapter.transfer, clock_hz=clock, wait_us=adapter.wait_us)


if __name__ == '__main__':
    unittest.main()
