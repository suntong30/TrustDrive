import sys
import struct
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import summarize_revision as summary


class SummaryTests(unittest.TestCase):
    def test_single_measurement_has_no_invented_variance(self):
        result = summary.describe([12])
        self.assertIsNone(result['sample_sd'])
        self.assertIsNone(result['mean_ci95'])

    def test_sample_sd_and_student_t_interval(self):
        result = summary.describe([1, 2, 3])
        self.assertEqual(result['mean'], 2)
        self.assertEqual(result['sample_sd'], 1)
        self.assertAlmostEqual(result['mean_ci95'][1], 4.4841377, places=6)

    def test_truncated_uart_is_rejected(self):
        with self.assertRaises(ValueError):
            summary.parse_probe('TD_BEGIN,clock_hz=32768\nTD_CALL,,0,2\n')

    def test_missing_fault_registers_do_not_prove_isolation(self):
        result = summary.fault_evidence('TD_NS_MMIO_PROBE_BEGIN\n', 0x20001000)
        self.assertFalse(result['verified_ns_mmio_denial'])

    def test_precise_fault_does_not_require_lossless_uart_marker(self):
        run = {'fault': {'verified_ns_mmio_denial': True},
               'ns_mmio_probe_started': False, 'ns_mmio_unexpected_read': False}
        self.assertTrue(summary.confirmed_mmio_denial(run))

    def test_conflicting_or_missing_fault_evidence_is_not_credited(self):
        self.assertFalse(summary.confirmed_mmio_denial({}))
        run = {'fault': {'verified_ns_mmio_denial': True},
               'ns_mmio_unexpected_read': True}
        self.assertFalse(summary.confirmed_mmio_denial(run))

    def test_ram_snapshot_signed_errors_and_completion(self):
        words = [0] * 1565
        words[:7] = [0x54445256, 1, 1000000, 109, 8, 0, 0x434f4d50]
        words[10] = 0xfffffffb
        result = summary.parse_memory(struct.pack('<1565I', *words))
        self.assertEqual(result['calls'][0]['result'], -5)
        self.assertEqual(result['timer_quantum_us'], 1)
        words[6] = 0
        with self.assertRaises(ValueError):
            summary.parse_memory(struct.pack('<1565I', *words))

    def test_incomplete_ram_snapshot_rejected(self):
        with self.assertRaises(ValueError):
            summary.parse_memory(b'\x00' * 6259)

    def test_unrelated_fault_not_credited(self):
        words = [0] * 31
        words[0], words[1], words[11] = 5, 0xffffffbd, 0x50360
        words[22], words[24], words[25] = 0x8200, 0x40009500, 0x8000
        def text():
            lines = ['%08X = %08X' % (0x20001000 + 4 * i, word) for i, word in enumerate(words)]
            return '\n'.join(lines + ['50003108 = 00000001'])
        self.assertTrue(summary.fault_evidence(text(), 0x20001000)['verified_ns_mmio_denial'])
        words[24] = 0x40008000
        self.assertFalse(summary.fault_evidence(text(), 0x20001000)['verified_ns_mmio_denial'])


if __name__ == '__main__':
    unittest.main()
