import unittest
import capstone
from types import SimpleNamespace
from unittest.mock import Mock
from concolic.mpu_timeout_revision import CONTEXT_STUB, CORE_FIELDS, RTC, rtc_pending, scs


class MpuTimeoutTests(unittest.TestCase):
    def test_scs_bridge_requires_explicit_secure_readback(self):
        command = Mock(return_value={'value': 0x202120, 'secure': True})
        qemu = SimpleNamespace(protocols=SimpleNamespace(monitor=SimpleNamespace(execute_command=command)))
        self.assertEqual(scs(qemu, 0xe000e100, 0x202120), 0x202120)
        command.assert_called_once_with('m-profile-scs', {'offset': 0x100, 'value': 0x202120})
        for failure in ({'class': 'CommandNotFound'}, {'value': 1, 'secure': False}, {}):
            command.return_value = failure
            with self.assertRaises(RuntimeError):
                scs(qemu, 0xe000e100)

    def test_restore_stub_contains_only_restore_readback_and_breakpoint(self):
        cs = capstone.Cs(capstone.CS_ARCH_ARM, capstone.CS_MODE_THUMB | capstone.CS_MODE_MCLASS)
        instructions = list(cs.disasm(CONTEXT_STUB, 0))
        self.assertEqual(sum(i.size for i in instructions), len(CONTEXT_STUB))
        self.assertEqual([i.mnemonic for i in instructions], ['msr']*6 + ['isb'] + ['mrs']*6 + ['bkpt'])
        self.assertEqual([i.op_str.split(',')[0].lower() for i in instructions[:6]],
                         [field.lower() for field in CORE_FIELDS])

    def test_only_enabled_actual_rtc_events_trigger_delivery(self):
        values = {RTC+0x300: 1 << 16, RTC+0x140: 1}
        read = lambda addr: values.get(addr, 0)
        self.assertTrue(rtc_pending(read)['pending'])
        values[RTC+0x300] = 0
        self.assertFalse(rtc_pending(read)['pending'])
        values[RTC+0x300] = 1 << 17
        self.assertFalse(rtc_pending(read)['pending'])


if __name__ == '__main__':
    unittest.main()
