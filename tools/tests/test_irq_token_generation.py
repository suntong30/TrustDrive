import copy
import json
from pathlib import Path
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from generate_mpu_irq_tokens import ROOT, extract


class IRQTokenGenerationTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        source = ROOT / 'revision_artifacts/mpu6050_campaign/20261016T063229Z/normal-r01/recorder'
        cls.events = [json.loads(line) for line in (source / 'trustdrive_trace.jsonl').read_text().splitlines()]
        cls.manifest = json.loads((source / 'capture_manifest.json').read_text())

    def test_observed_causal_frames(self):
        tokens = extract(self.events, self.manifest)
        self.assertEqual([t['event_offset'] for t in tokens], [0x148, 0x104])
        for token in tokens:
            order = [token['trace_indices'][key] for key in ('trigger', 'enable', 'entry', 'observed', 'clear', 'exit')]
            self.assertEqual(order, sorted(set(order)))

    def reject_changed_event(self, key, value):
        events = copy.deepcopy(self.events)
        index = extract(events, self.manifest)[0]['trace_indices'][key]
        events[index]['value'] = value
        with self.assertRaises(ValueError): extract(events, self.manifest)

    def test_missing_trigger_rejected(self): self.reject_changed_event('trigger', 0)
    def test_mask_without_completion_bit_rejected(self): self.reject_changed_event('enable', 0x202)
    def test_absent_pending_event_rejected(self): self.reject_changed_event('observed', 0)
    def test_missing_ack_rejected(self): self.reject_changed_event('clear', 1)

    def test_cache_freshness_required(self):
        manifest = copy.deepcopy(self.manifest)
        manifest['hardware_read_cache_disabled'] = False
        with self.assertRaises(ValueError): extract(self.events, manifest)

    def test_mismatched_physical_count_rejected(self):
        manifest = copy.deepcopy(self.manifest)
        manifest['mpu_hardware_events'][1]['rx_amount'] = 3
        with self.assertRaises(ValueError): extract(self.events, manifest)

    def test_error_not_accepted_as_normal_token(self):
        manifest = copy.deepcopy(self.manifest)
        manifest['mpu_hardware_events'][0]['error_event'] = 1
        with self.assertRaises(ValueError): extract(self.events, manifest)

    def test_missing_handler_boundary_rejected(self):
        events = [e for e in self.events if not e.get('reason', '').startswith('transaction_irq_2_exit_')]
        with self.assertRaises(ValueError): extract(events, self.manifest)


if __name__ == '__main__':
    unittest.main()
