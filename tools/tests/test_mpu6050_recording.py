import contextlib
import io
import json
from pathlib import Path
import sys
import tempfile
import unittest
from unittest.mock import patch

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import run_mpu6050_revision as runner


class RecordingTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.directory = Path(self.temp.name)
        self.manifest = {
            'binary_sha256': runner.BIN_HASH, 'elf_sha256': runner.ELF_HASH,
            'hardware_image_verified': True, 'hardware_cpuid': 0x410fd214,
            'qemu_cpuid': 0x410fd213, 'recording_complete': True,
            'boundaries': [{'name': 'recorder_end', 'r0': 0}],
        }
        self.records = [{'kind': 'buffer_readback', 'raw_len': 14, 'raw_value': '01' * 14}]

    def result(self):
        (self.directory / 'capture_manifest.json').write_text(json.dumps(self.manifest))
        (self.directory / 'trustdrive_trace.jsonl').write_text(
            ''.join(json.dumps(row) + '\n' for row in self.records))
        return runner.check_capture(self.directory)

    def test_completed_read_is_not_claimed_as_synthesis_or_coverage(self):
        result = self.result()
        self.assertTrue(result['normal_recording_observed'])
        self.assertEqual(result['synthesis_status'], 'not_tested')
        self.assertEqual(result['control_flow_coverage'], 'not_yet_measured')

    def test_nonzero_return_is_not_normal_sampling(self):
        self.manifest['boundaries'][0]['r0'] = 0xfffffffb
        self.assertFalse(self.result()['normal_recording_observed'])

    def test_missing_payload_is_not_sampling(self):
        self.records = []
        self.assertFalse(self.result()['normal_recording_observed'])

    def test_incomplete_payload_is_rejected(self):
        self.records[0]['raw_value'] = '01' * 13
        self.assertFalse(self.result()['normal_recording_observed'])

    def test_unverified_image_or_wrong_cpu_is_rejected(self):
        self.manifest['hardware_image_verified'] = False
        self.assertFalse(self.result()['normal_recording_observed'])
        self.manifest['hardware_image_verified'] = True
        self.manifest['qemu_cpuid'] = 0x410fc241
        self.assertFalse(self.result()['normal_recording_observed'])

    def test_recording_failure_is_not_overridden_by_success_return(self):
        self.records.append({'kind': 'recording_failure'})
        self.assertFalse(self.result()['normal_recording_observed'])

    def test_incomplete_capture_is_rejected(self):
        self.manifest['recording_complete'] = False
        self.assertFalse(self.result()['normal_recording_observed'])

    def test_software_capture_cannot_be_labeled_as_normal_hardware_sampling(self):
        self.manifest['software_fault'] = {'case': 'test'}
        self.manifest['evidence_class'] = 'software_fault_injection_not_physical_fault_validation'
        result = self.result()
        self.assertFalse(result['normal_recording_observed'])
        self.assertEqual(result['evidence_class'], self.manifest['evidence_class'])

    def test_changed_image_rejected_before_board_access(self):
        with patch.object(sys, 'argv', ['run_mpu6050_revision.py']), \
                patch.object(runner, 'digest', return_value='changed'), \
                patch.object(runner, 'backup_flash') as backup, contextlib.redirect_stderr(io.StringIO()):
            with self.assertRaises(SystemExit) as error:
                runner.main()
            self.assertEqual(error.exception.code, 2)
            backup.assert_not_called()


if __name__ == '__main__':
    unittest.main()
