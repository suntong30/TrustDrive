"""Check the physical not-ready oracle against misleading evidence mutations."""
import json
from pathlib import Path
import sys
import unittest

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / 'tools'))
from analyze_original_mpu_not_ready import validate_run

CAMPAIGN = ROOT / 'revision_artifacts/e1_closure_20261017/not_ready/20261017T093409Z'


class NotReadyEvidenceTest(unittest.TestCase):
    def fixture(self, case='not_ready_8s'):
        p = CAMPAIGN / (case + '-r01')
        return [json.loads((p / 'result.json').read_text()),
                (p / 'before.bin').read_bytes(),
                (p / 'not_ready.bin').read_bytes() if (p / 'not_ready.bin').exists() else None,
                (p / 'after.bin').read_bytes()]

    def test_all_real_cases(self):
        for case in ('awake_control', 'delayed_ready_250ms', 'not_ready_8s'):
            self.assertTrue(validate_run(*self.fixture(case)))

    def test_short_observation_is_not_eight_seconds(self):
        values = self.fixture(); values[0]['uninterrupted_observation_seconds'] = .25
        with self.assertRaises(ValueError): validate_run(*values)

    def test_changed_cpu_flags(self):
        values = self.fixture(); values[0]['readiness_witnesses'][0]['xpsr'] ^= 1 << 30
        with self.assertRaises(ValueError): validate_run(*values)

    def test_no_matching_physical_status(self):
        values = self.fixture(); values[0]['readiness_witnesses'][0]['physical_dma_status'] = 1
        with self.assertRaises(ValueError): validate_run(*values)

    def test_unverified_output(self):
        values = self.fixture(); values[0]['sample_dma_hex'] = 'ff' * 14
        with self.assertRaises(ValueError): validate_run(*values)

    def test_missing_physical_sleep_write(self):
        values = self.fixture()
        values[0]['fixture_transfers'] = [r for r in values[0]['fixture_transfers']
            if not (r['operation'] == 'write' and r['register'] == 0x6b and r['value_written'] & 0x40)]
        with self.assertRaises(ValueError): validate_run(*values)

    def test_client_return_during_not_ready(self):
        values = self.fixture(); values[2] = values[3]
        with self.assertRaises(ValueError): validate_run(*values)

    def test_sensor_configuration_not_restored(self):
        values = self.fixture(); values[0]['sensor_power_restored'] = False
        with self.assertRaises(ValueError): validate_run(*values)

    def test_client_output_missing_after_wake(self):
        values = self.fixture(); values[3] = values[1]
        with self.assertRaises(ValueError): validate_run(*values)


if __name__ == '__main__':
    unittest.main()
