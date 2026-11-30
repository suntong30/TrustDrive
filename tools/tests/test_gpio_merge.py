from pathlib import Path
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from merge_gpio_campaigns import cpu_identity, merge_inventories


def edge(destination='0x104', observed='False', exclusion='none'):
    return dict(source='0x100', destination=destination, function='configure', instruction='bne #0x110',
                recorder_observed=observed, target_observed=observed,
                paired_agreement_observed=observed, exclusion=exclusion)


class MergeTests(unittest.TestCase):
    def test_m33_revision_difference_is_not_a_cpu_family_mismatch(self):
        result = cpu_identity(dict(qemu_cpuid=0x410fd213, hardware_cpuid=0x410fd214, qemu_sha256='a' * 64))
        self.assertEqual(result[:2], (0x410fd213, 0x410fd214))

    def test_json_cpu_label_cannot_substitute_for_actual_cpuid(self):
        with self.assertRaises(ValueError):
            cpu_identity(dict(cpu_model='cortex-m33', qemu_sha256='a' * 64))

    def test_m4_observations_cannot_enter_post_fix_m33_union(self):
        with self.assertRaises(ValueError):
            cpu_identity(dict(qemu_cpuid=0x410fc241, hardware_cpuid=0x410fd214, qemu_sha256='a' * 64))

    def test_union_counts_edges_once(self):
        rows = merge_inventories([[edge(observed='True'), edge('0x110')],
                                 [edge(observed='True'), edge('0x110', 'True')]])
        self.assertEqual(len(rows), 2)
        self.assertTrue(all(row['paired_agreement_observed'] for row in rows))

    def test_smaller_denominator_is_rejected(self):
        with self.assertRaises(ValueError):
            merge_inventories([[edge(), edge('0x110')], [edge()]])

    def test_excluding_unobserved_edge_is_rejected(self):
        with self.assertRaises(ValueError):
            merge_inventories([[edge(exclusion='not_seen')]])

    def test_duplicate_edge_is_rejected(self):
        with self.assertRaises(ValueError):
            merge_inventories([[edge(), edge()]])

    def test_missing_observation_is_not_silently_false(self):
        with self.assertRaises(ValueError):
            merge_inventories([[edge(observed='')]])


if __name__ == '__main__':
    unittest.main()
