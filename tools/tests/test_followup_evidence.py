"""Adversarial checks for the follow-up's independent evidence validators."""
import json
from pathlib import Path
import struct
import sys
import unittest

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / 'tools'))
from analyze_mpu_sda_recovery import validate_native
from analyze_onchip_dma import validate_run
from run_onchip_dma import decode, symbols
from check_revision_followup import validate_failed_recording, FAILED_SDA

SDA = ROOT / 'revision_artifacts/mpu_sda_recovery/20261017T082839Z'
BUILD = ROOT / 'revision_artifacts/extensions/20261016T191120Z_onchip_dma_attacks_stop'
DMA = BUILD / 'dma_20261017T083223Z'


class NativeEvidenceTest(unittest.TestCase):
    def setUp(self):
        self.data = json.loads((SDA / 'held_through_final_read-r01/native.json').read_text())

    def test_real_data(self):
        self.assertEqual(len(validate_native(self.data)), 3)

    def test_missing_clock_pulse_is_not_completion(self):
        self.data['clock_levels'].pop()
        with self.assertRaises(ValueError):
            validate_native(self.data)

    def test_contradictory_cpu_flags(self):
        self.data['branch_witnesses'][0]['xpsr'] ^= 1 << 31
        with self.assertRaises(ValueError):
            validate_native(self.data)

    def test_pad_stimulus_without_matching_cpu_load(self):
        self.data['stimulus']['events'][0]['actual_gpio_load'] ^= 4
        with self.assertRaises(ValueError):
            validate_native(self.data)

    def test_return_zero_without_matching_payload(self):
        self.data['post_fault']['payloads'] = ['00' * 14]
        with self.assertRaises(ValueError):
            validate_native(self.data)


class DMAEvidenceTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.ns = symbols(BUILD / 'zephyr.elf')
        secure = symbols(BUILD / 'tfm_s.elf')
        cls.physical = secure['td_dma_canary'][0] & ~0x10000000
        cls.handler = secure['SPU_Handler'][0] & ~1

    def fixture(self, name='pwm_secure_physical'):
        directory = DMA / (name + '-r01')
        return (json.loads((directory / 'result.json').read_text()),
                (directory / 'measurements.bin').read_bytes(),
                (directory / 'exception_info.bin').read_bytes())

    def validate(self, row, raw, fault):
        return validate_run(row, raw, fault, self.ns, self.physical, self.handler)

    def test_complete_real_matrix(self):
        for name in ('pwm_ns_control', 'pwm_secure_physical', 'pwm_secure_alias',
                     'adc_ns_control', 'adc_secure_physical', 'adc_secure_alias'):
            self.validate(*self.fixture(name))

    def test_default_zero_after_call_is_not_service_recovery(self):
        row, raw, fault = self.fixture()
        result = decode(raw)
        self.assertEqual(result['after_psa'], 0)
        self.assertEqual(result['after_sensor'], 0)
        self.assertFalse(result['service_controls_ok'])
        self.assertFalse(result['post_service_control_completed'])

    def test_saved_exception_alone_is_not_fresh_spu_denial(self):
        row, raw, fault = self.fixture()
        row['spu_before_clear']['spu_ram_error'] = 0
        with self.assertRaises(ValueError):
            self.validate(row, raw, fault)

    def test_secure_context_is_not_ns_attack(self):
        row, raw, fault = self.fixture()
        row['before_dma']['dscsr'] = '0x30000'
        with self.assertRaises(ValueError):
            self.validate(row, raw, fault)

    def test_exception_outside_dma_client(self):
        row, raw, fault = self.fixture()
        words = list(struct.unpack('<31I', fault))
        words[11] = 0x1234
        row['fault_words'] = words
        with self.assertRaises(ValueError):
            self.validate(row, raw, struct.pack('<31I', *words))

    def test_changed_canary_is_not_integrity_pass(self):
        row, raw, fault = self.fixture('adc_secure_physical')
        row['final']['canary_hex'] = '00' * 8
        with self.assertRaises(ValueError):
            self.validate(row, raw, fault)

    def test_no_real_adc_write_is_not_positive_control(self):
        row, raw, fault = self.fixture('adc_ns_control')
        words = list(struct.unpack('<46I', raw))
        words[17] = 0xa5a5a5a5
        raw = struct.pack('<46I', *words)
        row['decoded'] = decode(raw)
        with self.assertRaises(ValueError):
            self.validate(row, raw, fault)


class FailedRecorderEvidenceTest(unittest.TestCase):
    def setUp(self):
        directory = FAILED_SDA / 'held_through_final_read-r01'
        self.inputs = [json.loads((FAILED_SDA / 'manifest.json').read_text()),
            json.loads((directory / 'recorded.json').read_text()),
            json.loads((directory / 'recorder/sda-stimulus.json').read_text()),
            json.loads((directory / 'recorder/capture_manifest.json').read_text()),
            [json.loads(line) for line in (directory / 'recorder/trustdrive_trace.jsonl').read_text().splitlines()]]

    def test_failed_capture_gets_no_coverage_credit(self):
        result = validate_failed_recording(*self.inputs)
        self.assertEqual(result['coverage_credit'], 0)
        self.assertFalse(result['paired_capture_accepted'])

    def test_fallback_zero_cannot_be_promoted_to_completed_capture(self):
        self.inputs[3]['recording_complete'] = True
        with self.assertRaises(ValueError):
            validate_failed_recording(*self.inputs)

    def test_missing_pending_disable_does_not_prove_ordering_issue(self):
        self.inputs[4] = [e for e in self.inputs[4] if e['kind'] != 'pending_write']
        with self.assertRaises(ValueError):
            validate_failed_recording(*self.inputs)


if __name__ == '__main__':
    unittest.main()
