import copy
import hashlib
import json
from pathlib import Path
import sys
import tempfile
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from generate_guarded_mpu import generate, validate_case, validate_trace

ROOT = Path(__file__).resolve().parents[2]
CASE = ROOT / 'revision_artifacts/mpu6050_campaign/20260915T082135Z/normal-r01'


class GuardedGenerationTests(unittest.TestCase):
    def setUp(self):
        self.events = [json.loads(line) for line in
                       (CASE / 'recorder/trustdrive_trace.jsonl').read_text().splitlines()]

    def test_real_capture_is_accepted_without_embedding_samples(self):
        with tempfile.TemporaryDirectory() as temporary:
            output = Path(temporary) / 'generated'
            report = generate(CASE, output)
            self.assertEqual(report['deployment_status'], 'not_tested')
            self.assertEqual(report['contract']['completion'], 'bounded_polling')
            self.assertEqual(report['contract']['output_bytes'], 14)
            code = (output / 'generated_mpu.c').read_text()
            for event in self.events:
                if event['kind'] == 'buffer_readback':
                    self.assertNotIn(event['raw_value'], code)
            self.assertIn('td_i2c_read_register(0x68, 0x3b', code)

    def test_all_three_physical_normal_repetitions_match(self):
        for index in range(1, 4):
            with self.subTest(repetition=index):
                validate_case(CASE.parent / ('normal-r%02d' % index))

    def test_nack_capture_is_not_a_normal_template(self):
        with self.assertRaisesRegex(ValueError, 'normal paired'):
            validate_case(CASE.parent / 'address_nack-r01')

    def test_last_rx_is_not_dma_completion(self):
        events = copy.deepcopy(self.events)
        next(event for event in events if event['kind'] == 'buffer_readback')['trigger_addr'] = 0x5000915c
        with self.assertRaisesRegex(ValueError, 'STOPPED'):
            validate_trace(events)

    def test_short_payload_is_rejected(self):
        events = copy.deepcopy(self.events)
        next(event for event in events if event['kind'] == 'buffer_readback')['raw_value'] = '00'
        with self.assertRaisesRegex(ValueError, 'Truncated'):
            validate_trace(events)

    def test_extra_side_effect_is_not_silently_dropped(self):
        events = copy.deepcopy(self.events)
        events.append(dict(kind='hardware_write', addr=0x50009500, size=4, value=0))
        with self.assertRaisesRegex(ValueError, 'Committed I/O'):
            validate_trace(events)

    def test_other_controller_is_rejected(self):
        events = copy.deepcopy(self.events)
        events.append(dict(kind='hardware_write', addr=0x5000a000, size=4, value=1))
        with self.assertRaisesRegex(ValueError, 'peripheral access'):
            validate_trace(events)

    def test_uncommitted_register_byte_is_rejected(self):
        events = copy.deepcopy(self.events)
        next(event for event in events if event['kind'] == 'buffer_sync_applied')['is_real'] = False
        with self.assertRaisesRegex(ValueError, 'not committed'):
            validate_trace(events)

    def test_buffer_pointer_mismatch_is_rejected(self):
        events = copy.deepcopy(self.events)
        next(event for event in events if event['kind'] == 'buffer_readback')['addr'] += 4
        with self.assertRaisesRegex(ValueError, 'buffer identity'):
            validate_trace(events)

    def test_reordered_hardware_operations_are_rejected(self):
        events = copy.deepcopy(self.events)
        indices = [i for i, event in enumerate(events) if event['kind'] == 'hardware_write'
                   and event['addr'] in (0x50009008, 0x50009000)]
        events[indices[0]], events[indices[1]] = events[indices[1]], events[indices[0]]
        with self.assertRaisesRegex(ValueError, 'Committed I/O'):
            validate_trace(events)

    def test_injected_status_cannot_become_a_template(self):
        for kind in ('software_fault_injection', 'symbolic_read', 'recording_failure'):
            with self.subTest(kind=kind), self.assertRaisesRegex(ValueError, 'outside this backend'):
                validate_trace(self.events + [dict(kind=kind)])

    def test_changed_trace_and_unvalidated_oracle_rejected(self):
        with tempfile.TemporaryDirectory() as temporary:
            case = Path(temporary)
            (case / 'recorder').mkdir()
            for name in ('result.json', 'recorder/capture_manifest.json', 'recorder/trustdrive_trace.jsonl'):
                (case / name).write_bytes((CASE / name).read_bytes())
            trace = case / 'recorder/trustdrive_trace.jsonl'
            trace.write_bytes(trace.read_bytes() + b'\n')
            with self.assertRaisesRegex(ValueError, 'hash mismatch'):
                validate_case(case)
            result = json.loads((case / 'result.json').read_text())
            result['recorder']['trace_sha256'] = hashlib.sha256(trace.read_bytes()).hexdigest()
            result['recorder_oracle']['oracle']['passed'] = False
            (case / 'result.json').write_text(json.dumps(result))
            with self.assertRaisesRegex(ValueError, 'oracle'):
                validate_case(case)


if __name__ == '__main__':
    unittest.main()
