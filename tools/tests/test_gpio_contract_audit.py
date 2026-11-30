import copy
import json
from pathlib import Path
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from audit_gpio_contract import RULES, binary_checks, classify, exclusion_map
from gpio_campaign import PROJECT, SCOPE
from trustdrive_edge_coverage import Firmware, make_scope


class ContractAuditTests(unittest.TestCase):
    def setUp(self):
        self.rules = json.loads(RULES.read_text())
        firmware = Firmware(PROJECT / 'zephyr.elf')
        _, self.edges, unresolved = make_scope(firmware, json.loads(SCOPE.read_text())['transactions'][0])
        self.assertFalse(unresolved)
        self.rows = [dict(source=hex(source), destination=hex(destination), function='test',
                          recorder_observed='False', target_observed='False',
                          paired_agreement_observed='False', exclusion='none')
                     for source, destination in sorted(self.edges)]

    def test_audit_has_independent_reasons_not_an_observation_filter(self):
        excluded = exclusion_map(self.rules, self.edges)
        self.assertEqual(len(self.edges), 130)
        self.assertEqual(len(excluded), 41)
        rows = classify(self.rows, self.edges, self.rules)
        self.assertEqual(sum(row['audit_status'] == 'not_observed_not_excluded' for row in rows), 89)

    def test_observed_exclusion_is_an_error_not_silently_dropped(self):
        edge = next(iter(exclusion_map(self.rules, self.edges)))
        row = next(row for row in self.rows if (int(row['source'], 0), int(row['destination'], 0)) == edge)
        row['target_observed'] = 'True'
        with self.assertRaises(ValueError):
            classify(self.rows, self.edges, self.rules)

    def test_missing_edge_rejects_a_smaller_raw_denominator(self):
        with self.assertRaises(ValueError):
            classify(self.rows[:-1], self.edges, self.rules)

    def test_old_raw_inventory_must_not_contain_exclusions(self):
        self.rows[0]['exclusion'] = 'not_observed'
        with self.assertRaises(ValueError):
            classify(self.rows, self.edges, self.rules)

    def test_resource_retries_and_task_input_error_remain_retained(self):
        excluded = exclusion_map(self.rules, self.edges)
        for edge in [(0x2650, 0x2674), (0x266c, 0x265c), (0x1c60, 0x1c62), (0x2ac2, 0x2b0a)]:
            self.assertNotIn(edge, excluded)

    def test_rom_configuration_and_handler_count_are_checked(self):
        binary_checks(PROJECT / 'zephyr.elf', self.rules)
        bad = copy.deepcopy(self.rules)
        bad['required_words']['0x52ac'] = '0'
        with self.assertRaises(ValueError):
            binary_checks(PROJECT / 'zephyr.elf', bad)

    def test_undocumented_rule_and_missing_dependency_rejected(self):
        bad = copy.deepcopy(self.rules)
        bad['rules'][0]['depends_on'] = ['unknown']
        with self.assertRaises(ValueError):
            exclusion_map(bad, self.edges)


if __name__ == '__main__':
    unittest.main()
