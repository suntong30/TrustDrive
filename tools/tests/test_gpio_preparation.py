import unittest
from unittest.mock import patch

from concolic.gpio_revision import invoke, prepare_gpio


class Probe:
    def __init__(self, pc=0x724):
        self.names = ['R%d' % i for i in range(16)] + ['XPSR']
        self.values = list(range(17))
        self.values[15], self.values[16] = pc, 1 << 24
        self.writes = []

    def register_list(self):
        return range(17)

    def register_name(self, index):
        return self.names[index]

    def register_read(self, index):
        return self.values[index]

    def register_write(self, index, value):
        self.values[index] = value
        self.writes.append((index, value))

    def breakpoint_clear_all(self):
        pass

    def hardware_breakpoint_set(self, address, thumb):
        self.boundary = address

    def restart(self):
        self.values[0] = 123
        self.values[15] = self.boundary

    def halted(self):
        return True

    def halt(self):
        pass


class PreparationTests(unittest.TestCase):
    def test_unknown_recipe_does_not_touch_board(self):
        with self.assertRaises(ValueError):
            prepare_gpio(None, 'unknown')

    def test_caller_registers_are_restored_after_driver_call(self):
        probe = Probe()
        before = list(probe.values)
        result = invoke(probe, 0x1970, [0x4fa0, 28, 0x200000, 0])
        self.assertEqual(result['return_value'], 123)
        self.assertEqual(probe.values, before)

    def test_wrong_boundary_is_rejected_before_writes(self):
        probe = Probe(0x400)
        with self.assertRaises(ValueError):
            invoke(probe, 0x1970, [])
        self.assertEqual(probe.writes, [])

    def test_timeout_restores_caller_context(self):
        probe = Probe()
        before = list(probe.values)
        with patch('concolic.gpio_revision.wait_halted', side_effect=TimeoutError('injected')):
            with self.assertRaises(TimeoutError):
                invoke(probe, 0x1970, [])
        self.assertEqual(probe.values, before)


if __name__ == '__main__':
    unittest.main()
