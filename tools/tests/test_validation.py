import types
import unittest
from concolic.peripheral import IgnorePeripheral
from concolic.placement import RecordingStats


class Hardware:
    def __init__(self, values):
        self.values = iter(values)

    def read_memory(self, *args, **kwargs):
        value = next(self.values)
        if isinstance(value, Exception):
            raise value
        return value


class OracleTests(unittest.TestCase):
    def peripheral(self, values):
        peripheral = IgnorePeripheral.__new__(IgnorePeripheral)
        peripheral.policy = types.SimpleNamespace(validation_retries=2, validation_delay_s=0,
                                                  is_symbolic_only=lambda: False)
        peripheral.jlink_target = Hardware(values)
        peripheral.is_use_real = True
        peripheral.stats = RecordingStats()
        peripheral.events = []
        peripheral._emit_trace = lambda kind, **kwargs: peripheral.events.append(dict(kind=kind, **kwargs))
        peripheral.pending_validations = [{'addr': 0x100, 'size': 4, 'pc': 0x200,
                                          'mask': 1, 'expected': 1}]
        return peripheral

    def test_actual_attempt_count_not_retry_limit(self):
        peripheral = self.peripheral([3])
        self.assertEqual(peripheral.validate_pending(), 1)
        event = peripheral.events[-1]
        self.assertEqual(event['attempts'], 1)
        self.assertEqual(event['max_attempts'], 3)
        self.assertTrue(event['ok'])

    def test_not_ready_then_ready_observations_preserved(self):
        peripheral = self.peripheral([0, 0, 1])
        peripheral.validate_pending()
        self.assertEqual([r['hardware'] for r in peripheral.events[-1]['observations']], [0, 0, 1])

    def test_infeasible_predicate_fails(self):
        peripheral = self.peripheral([0, 0, 0])
        with self.assertRaises(RuntimeError):
            peripheral.validate_pending()
        self.assertFalse(peripheral.events[-1]['ok'])
        self.assertEqual(peripheral.stats.validation_failures, 1)

    def test_io_error_is_not_mismatch_or_success(self):
        peripheral = self.peripheral([IOError('probe unavailable')])
        with self.assertRaises(RuntimeError):
            peripheral.validate_pending()
        self.assertIsNone(peripheral.events[-1]['ok'])
        self.assertEqual(peripheral.events[-1]['attempts'], 1)

    def test_recording_failure_disables_writes_and_completion(self):
        peripheral = self.peripheral([])
        peripheral._mark_recording_failure('hardware unavailable')
        self.assertFalse(peripheral.nop_write(0, 4, 1, 0x200, []))
        with self.assertRaises(RuntimeError):
            peripheral.end_transaction()


if __name__ == '__main__':
    unittest.main()
