import json
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from audit_gpio_contract import binary_checks, exclusion_map
from audit_mpu6050_contract import RULES, classify, expanded_rules
from check_mpu6050_connection import PROJECT
from mpu6050_campaign import scope_spec
from trustdrive_edge_coverage import Firmware, make_scope


class MpuContractTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.firmware = Firmware(PROJECT / 'zephyr.elf')
        cls.selected, cls.allowed, _ = make_scope(cls.firmware, scope_spec()['transactions'][0])
        cls.rules = json.loads(RULES.read_text())
        cls.expanded = expanded_rules(cls.rules, cls.firmware, cls.allowed, cls.selected)
        cls.excluded = exclusion_map(cls.expanded, cls.allowed)

    def test_binary_configuration_is_checked(self):
        checked = binary_checks(PROJECT / 'zephyr.elf', self.rules)
        self.assertEqual(checked['words']['0x7c84'], '0xffff')
        changed = json.loads(json.dumps(self.rules))
        changed['required_words']['0x7c84'] = '0xe'
        with self.assertRaises(ValueError):
            binary_checks(PROJECT / 'zephyr.elf', changed)

    def test_observed_edge_cannot_be_excluded(self):
        with self.assertRaises(ValueError):
            classify(self.allowed, {next(iter(self.excluded))}, self.excluded, self.firmware)

    def test_hardware_faults_busy_timeout_and_scheduler_retained(self):
        for source in (0x24d8, 0x24e6, 0x3db0, 0x40c6, 0x417c, 0x4180, 0x4184, 0x6ec6, 0x45b8):
            local = {edge for edge in self.allowed if edge[0] == source}
            self.assertEqual(len(local), 2)
            self.assertFalse(local & set(self.excluded))
        rows = classify(self.allowed, set(), self.excluded, self.firmware)
        self.assertEqual(len(rows), 344)

    def test_duplicate_exclusion_is_rejected(self):
        changed = json.loads(json.dumps(self.expanded))
        changed['rules'][0]['edges'].append(changed['rules'][0]['edges'][0])
        with self.assertRaises(ValueError):
            exclusion_map(changed, self.allowed)

    def test_extended_faults_do_not_change_original_exclusion_edges(self):
        previous_path = RULES.parent / 'mpu6050_contract_audit/20260915T064739Z/rules.json'
        previous = exclusion_map(json.loads(previous_path.read_text()), self.allowed)
        self.assertEqual(set(previous), set(self.excluded))
        self.assertEqual(len(self.excluded), 77)


if __name__ == '__main__':
    unittest.main()
