import contextlib
import io
from pathlib import Path
import sys
import tempfile
import unittest
from unittest.mock import patch

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import check_mpu6050_connection as check
import run_tfm_probe as probe


class ConnectionTests(unittest.TestCase):
    boot = b'*** Booting Zephyr OS build v4.0.0-rc1 ***\r\n'
    sample = b'[0:00:01]:20 Cel\naccel 0 0 9\ngyro 0 0 0\nFINISH polling sample: 0\r\n'

    def test_not_ready_is_not_sampling(self):
        self.assertEqual(check.classify_uart([b'Device mpu6050@68 is not ready', b'']),
                         'device_not_ready')

    def test_silent_boot_is_inconclusive(self):
        self.assertEqual(check.classify_uart([b'boot', b'']), 'no_conclusive_uart_evidence')

    def test_sampling_requires_sensor_output(self):
        self.assertEqual(check.classify_uart([b'Configured for sampling.', b'']),
                         'no_conclusive_uart_evidence')
        self.assertEqual(check.classify_uart([self.sample, b'']),
                         'sampling_output_observed')

    def test_old_failed_boot_does_not_override_completed_final_boot(self):
        capture = (self.boot + b'Device mpu6050@68 is not ready\r\n'
                   + self.boot + self.sample)
        self.assertEqual(check.classify_uart([b'', capture]), 'sampling_output_observed')

    def test_later_failed_or_incomplete_boot_does_not_inherit_success(self):
        prefix = self.boot + self.sample + self.boot
        self.assertEqual(check.classify_uart([prefix + b'Device mpu6050@68 is not ready', b'']),
                         'device_not_ready')
        self.assertEqual(check.classify_uart([prefix + b'Configured for one-shot polling sample.', b'']),
                         'no_conclusive_uart_evidence')

    def test_partial_or_failed_sample_is_not_success(self):
        partial = b'[0:00:01]:20 Cel\naccel 0 0 9\ngyro 0 0 0\n'
        self.assertEqual(check.classify_uart([partial, b'']), 'no_conclusive_uart_evidence')
        self.assertEqual(check.classify_uart([partial + b'FINISH polling sample: -5\n', b'']),
                         'no_conclusive_uart_evidence')

    def test_fields_cannot_be_assembled_across_boots_or_ports(self):
        first = b'[0:00:01]:20 Cel\naccel 0 0 9\n'
        second = b'gyro 0 0 0\nFINISH polling sample: 0\n'
        self.assertEqual(check.classify_uart([first, second]), 'no_conclusive_uart_evidence')
        self.assertEqual(check.classify_uart([first + self.boot + second, b'']),
                         'no_conclusive_uart_evidence')

    def test_changed_image_rejected_before_debug_access(self):
        with patch.object(sys, 'argv', ['check_mpu6050_connection.py']), \
                patch.object(check, 'digest', return_value='changed'), \
                patch.object(check, 'backup_flash') as backup, contextlib.redirect_stderr(io.StringIO()):
            with self.assertRaises(SystemExit) as error:
                check.main()
            self.assertEqual(error.exception.code, 2)
            backup.assert_not_called()

    def test_backup_requires_full_size_and_verification(self):
        with tempfile.TemporaryDirectory() as tmp:
            directory = Path(tmp)
            with patch.object(probe, 'jlink', return_value='Verify successful.'):
                with self.assertRaises(RuntimeError):
                    probe.backup_flash(directory)
            (directory / 'original_flash.bin').write_bytes(b'\xff' * 0x100000)
            with patch.object(probe, 'jlink', return_value='Not verified'):
                with self.assertRaises(RuntimeError):
                    probe.backup_flash(directory)
            with patch.object(probe, 'jlink', return_value='Verify successful.') as debugger:
                self.assertEqual(probe.backup_flash(directory), directory / 'original_flash.bin')
                self.assertIn('savebin', debugger.call_args[0][0][1])
                self.assertIn(str(directory), debugger.call_args[0][0][1])


if __name__ == '__main__':
    unittest.main()
