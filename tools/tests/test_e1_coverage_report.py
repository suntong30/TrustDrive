import csv
import json
from pathlib import Path
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from complete_e1_coverage import evaluate_branch
from trustdrive_edge_coverage import Firmware

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / 'revision_artifacts/e1_coverage_complete_20261017'


class CoverageEvidenceTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.table = json.loads((OUT / 'coverage.json').read_text())
        cls.scopes = json.loads((OUT / 'scopes.json').read_text())
        with (OUT / 'branch_outcomes.csv').open() as stream:
            cls.edges = list(csv.DictReader(stream))

    def test_scope_denominators_are_not_numerators_or_cross_elf_unions(self):
        self.assertEqual(len(self.table), 28)
        self.assertEqual(sum(r['group'] != 'initialization_appendix' for r in self.table), 18)
        for scope in self.scopes:
            rows = [r for r in self.edges if r['scope'] == scope['id']]
            self.assertEqual(len(rows), scope['raw_outcomes'])
            self.assertEqual({r['elf_sha256'] for r in rows}, {scope['elf_sha256']})
            self.assertEqual({(int(r['source'], 0), int(r['destination'], 0)) for r in rows},
                             {tuple(e) for e in scope['edges']})

    def test_hardware_missing_list_is_exact_complement(self):
        with (OUT / 'hardware_unvalidated_outcomes.csv').open() as stream:
            missing = list(csv.DictReader(stream))
        key = lambda r: (r['scope'], r['source'], r['destination'])
        expected = []
        for r in self.edges:
            physical = any(r[k] == 'True' for k in ['recorded_hardware_grounded', 'native_physical', 'symbolic_physically_validated'])
            if r['hardware_dependent'] == 'True' and not physical:
                expected.append(r)
        self.assertEqual({key(r) for r in missing}, {key(r) for r in expected})
        self.assertTrue(all(r['unvalidated_reason'] for r in missing))

    def test_model_and_native_model_never_receive_peripheral_validation(self):
        for r in self.table:
            if r['group'] in ('new_service', 'new_capture'):
                self.assertEqual(r['physical_grounded_hardware_union'], 0)
                self.assertEqual(r['symbolic_validated_hardware'], 0)
                self.assertEqual(r['hardware_unvalidated_raw'], r['hardware_outcomes'])
        sensors = [r for r in self.table if r['group'] == 'new_service']
        self.assertEqual(sum(r['native_model_raw'] for r in sensors), 76)
        self.assertTrue(all(r['model_raw'] == r['native_model_raw'] for r in sensors))

    def test_symbolic_counts_are_distinct_edges(self):
        r = next(r for r in self.table if r['scope'] == 'mpu6050.native.default')
        self.assertEqual((r['symbolic_selected_hardware'], r['symbolic_validated_hardware']), (2, 1))
        self.assertEqual((r['recorded_raw'], r['raw_outcomes']), (135, 344))
        self.assertEqual((r['recorded_hardware'], r['hardware_outcomes']), (29, 54))
        self.assertEqual(r['hardware_contract_excluded'], 20)

    def test_zero_denominator_and_unobserved_camera_remain_explicit(self):
        gpio = next(r for r in self.table if r['scope'] == 'gpio.native.configure')
        self.assertEqual(gpio['hardware_outcomes'], 0)
        self.assertIsNone(gpio['physical_hardware_percent'])
        for r in self.table:
            if r['group'] == 'new_capture':
                self.assertEqual((r['model_raw'], r['raw_outcomes']), (78, 80))
                self.assertEqual((r['model_hardware'], r['hardware_outcomes']), (40, 42))
                self.assertEqual(r['hardware_contract_excluded'], 0)

    def test_native_successor_oracle_detects_changed_condition(self):
        manifest = json.loads((OUT / 'sensor_native_v1/manifest.json').read_text())
        witness = next(r for r in manifest['rows'] if r['subject'] == 'mpu9250' and r['source'] == 0x3e4)
        fw = Firmware(ROOT / witness['elf'])
        hit = witness['observations'][0]
        registers = list(hit['registers_r0_to_xpsr'])
        self.assertEqual(evaluate_branch(fw, hit['source'], registers), hit['destination'])
        registers[16] ^= 1 << 30  # Invert Z for this BNE, leaving PC and all data registers unchanged.
        self.assertNotEqual(evaluate_branch(fw, hit['source'], registers), hit['destination'])


if __name__ == '__main__':
    unittest.main()
