import sys
import struct
from pathlib import Path
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from analyze_gpio_campaign import conformance, register_oracle, resource_conformance


class RegisterOracleTests(unittest.TestCase):
    def test_invalid_drive_encoding_has_no_pin_effect(self):
        result = register_oracle(0x60004)
        self.assertEqual(result['return_value'], -22)
        self.assertEqual(result['after']['pin_cnf'], 2)
        self.assertEqual(result['after']['dir_bit'], 0)

    def test_invalid_drive_encoding_preserves_prepared_pullup(self):
        result = register_oracle(0x60004, preparation='irq_disabled')
        self.assertEqual(result['return_value'], -22)
        self.assertEqual(result['after']['pin_cnf'], 12)

    def test_prepared_state_requires_verified_hardware_recipe(self):
        expected = register_oracle(0x60000, preparation='irq_disabled')
        before = dict(pin=28, pin_cnf=12, out_bit=0, dir_bit=0)
        native = dict(expected, before=before)
        recorder = dict(gpio_before=before, gpio_after=expected['after'], boundaries=[{'r0': 0}])
        result = conformance(native, recorder, 0x60000, preparation='irq_disabled')
        self.assertFalse(result['precondition_met'])

    def test_all_eight_drive_modes(self):
        modes = [0, 0x100, 0x200, 0x300, 2, 0x202, 6, 0x106]
        for index, mode in enumerate(modes):
            self.assertEqual(register_oracle(0x60000 | mode)['after']['pin_cnf'], 3 | index << 8)

    def test_input_pull_and_bidirectional_fields(self):
        self.assertEqual(register_oracle(0x10010)['after']['pin_cnf'], 12)
        self.assertEqual(register_oracle(0x10020)['after']['pin_cnf'], 4)
        self.assertEqual(register_oracle(0x30000)['after']['pin_cnf'], 1)

    def test_high_initial_output(self):
        self.assertEqual(register_oracle(0xa0000)['after']['out_bit'], 1)

    def test_output_history_preserves_latch_unless_explicitly_set(self):
        for flags in (0x20000, 0x10000, 0x30000, 0):
            self.assertEqual(register_oracle(flags, 'output_high')['after']['out_bit'], 1)
        self.assertEqual(register_oracle(0x60000, 'output_high')['after']['out_bit'], 0)
        self.assertEqual(register_oracle(0xa0000, 'output_high')['after']['out_bit'], 1)

    def test_invalid_input_preserves_output_history(self):
        expected = register_oracle(0x60004, 'output_high')
        self.assertEqual(expected['return_value'], -22)
        self.assertEqual(expected['after'], dict(pin=28, pin_cnf=3, out_bit=1, dir_bit=1))

    def test_input_request_on_task_output_is_a_state_error(self):
        result = register_oracle(0x10000, 'task_output')
        self.assertEqual(result['return_value'], -22)
        self.assertEqual(result['after'], dict(pin=28, pin_cnf=3, out_bit=1, dir_bit=1))

    def test_extra_resource_oracle_is_not_scored_for_reset_cases(self):
        self.assertIsNone(resource_conformance({}, {}, {}, {}, 0, 'reset', True))

    def test_extra_resource_oracle_requires_precondition(self):
        self.assertFalse(resource_conformance({}, {}, {}, {}, 0, 'task_output', False))

    def test_extra_resource_oracle_rejects_undeclared_input(self):
        with self.assertRaises(ValueError):
            resource_conformance({}, {}, {}, {}, 0x60000, 'task_output', True)

    def test_last_handler_is_freed_but_a_shared_handler_is_retained(self):
        before = bytearray(132)
        struct.pack_into('<I', before, 0, 0x1ab9)
        struct.pack_into('<H', before, 72, 0x101)
        resources = dict(gpiote_config=[0] * 8, gpiote_inten=0)
        after = bytearray(before)
        struct.pack_into('<H', after, 72, 0)
        struct.pack_into('<I', after, 0, 0)
        struct.pack_into('<I', after, 120, 1)
        self.assertTrue(resource_conformance(dict(gpiote_control_block=before.hex()),
                                            dict(gpiote_control_block=after.hex()), resources, resources,
                                            0, 'input_handler', True))
        struct.pack_into('<H', before, 74, 0x100)
        self.assertFalse(resource_conformance(dict(gpiote_control_block=before.hex()),
                                             dict(gpiote_control_block=after.hex()), resources, resources,
                                             0, 'input_handler_shared', True))
        after = bytearray(before)
        struct.pack_into('<H', after, 72, 0)
        self.assertTrue(resource_conformance(dict(gpiote_control_block=before.hex()),
                                            dict(gpiote_control_block=after.hex()), resources, resources,
                                            0, 'input_handler_shared', True))

    def test_task_disconnect_must_free_channel_and_clear_configuration(self):
        before = bytearray(132)
        struct.pack_into('<H', before, 72, 0xe023)
        struct.pack_into('<I', before, 116, 0x7f)
        resources = dict(gpiote_config=[0] * 7 + [0x131c00], gpiote_inten=0)
        after = bytearray(before)
        struct.pack_into('<H', after, 72, 0)
        struct.pack_into('<I', after, 116, 0xff)
        cleared = dict(gpiote_config=[0] * 8, gpiote_inten=0)
        self.assertTrue(resource_conformance(dict(gpiote_control_block=before.hex()),
                                            dict(gpiote_control_block=after.hex()), resources, cleared,
                                            0, 'task_output', True))
        self.assertFalse(resource_conformance(dict(gpiote_control_block=before.hex()),
                                             dict(gpiote_control_block=after.hex()), resources, resources,
                                             0, 'task_output', True))

    def test_unknown_precondition_is_rejected(self):
        with self.assertRaises(ValueError):
            register_oracle(0x60000, 'unverified')

    def test_precondition_mismatch_cannot_pass(self):
        expected = register_oracle(0x60000)
        native = dict(expected, before={})
        recorder = {'gpio_before': {}, 'gpio_after': expected['after'], 'boundaries': [{'r0': 0}]}
        result = conformance(native, recorder, 0x60000)
        self.assertFalse(result['native_matches_register_oracle'])
        self.assertFalse(result['recorder_matches_register_oracle'])

    def test_outside_oracle_domain_is_not_silently_scored(self):
        with self.assertRaises(ValueError):
            register_oracle(0xffffffff)


if __name__ == '__main__':
    unittest.main()
