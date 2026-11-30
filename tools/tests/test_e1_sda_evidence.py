"""Reject evidence edits that would falsely turn an SDA capture into coverage."""
import json
from pathlib import Path
import sys
import unittest

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / 'tools'))
from analyze_e1_sda_policy import check_trace

PILOT = ROOT / ('revision_artifacts/e1_closure_20261017/sda_policy_pilot/'
                '20261017T091410Z/release_after_nine-r01/recorder')


class PairedSDAEvidenceTest(unittest.TestCase):
    def setUp(self):
        self.records = [json.loads(s) for s in (PILOT / 'trustdrive_trace.jsonl').open()]
        self.stimulus = json.loads((PILOT / 'sda-stimulus.json').read_text())

    def test_physical_pilot(self):
        self.assertEqual(check_trace(self.records, self.stimulus)['physical_gpio_reads'], 10)

    def test_missing_disable(self):
        self.records = [r for r in self.records if not (r.get('kind') == 'hardware_write'
                       and r.get('addr') == 0x50009500 and r.get('value') == 0)]
        with self.assertRaises(ValueError):
            check_trace(self.records, self.stimulus)

    def test_changed_load(self):
        self.stimulus['events'][0]['actual_gpio_load'] ^= 4
        with self.assertRaises(ValueError):
            check_trace(self.records, self.stimulus)

    def test_fallback_zero(self):
        self.records.append(dict(kind='read_default_zero'))
        with self.assertRaises(ValueError):
            check_trace(self.records, self.stimulus)

    def test_wrong_placement(self):
        for record in self.records:
            if record.get('kind') == 'placement_decision' and record.get('pc') == 0x3d3e:
                record['backend'] = 'batch_hardware'
        with self.assertRaises(ValueError):
            check_trace(self.records, self.stimulus)

    def test_missing_physical_read(self):
        index = next(i for i, r in enumerate(self.records) if r.get('kind') == 'hardware_read'
                     and r.get('addr') == 0x50842810 and r.get('pc') == 0x42b2)
        self.records.pop(index)
        with self.assertRaises(ValueError):
            check_trace(self.records, self.stimulus)

    def test_reenable_before_observation(self):
        index = next(i for i, r in enumerate(self.records) if r.get('kind') == 'hardware_read'
                     and r.get('addr') == 0x50842810 and r.get('pc') == 0x42b2)
        self.records.insert(index, dict(kind='hardware_write', addr=0x50009500, value=6))
        with self.assertRaises(ValueError):
            check_trace(self.records, self.stimulus)


if __name__ == '__main__':
    unittest.main()
