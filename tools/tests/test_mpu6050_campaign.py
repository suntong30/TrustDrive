import sys
import unittest
from pathlib import Path
from unittest.mock import Mock

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from concolic import mpu_revision as mpu
from check_mpu6050_connection import PROJECT
from mpu6050_campaign import scope_spec
from analyze_mpu6050_campaign import completion_checks
from trustdrive_edge_coverage import Firmware, make_scope


class MpuCampaignTests(unittest.TestCase):
    def test_success_requires_matching_physical_payload(self):
        after = '010002000300aabb040005000600070011223344'
        payload = '0001000200030004000500060007'
        result = mpu.output_oracle('normal', '00' * 20, after, 0, [payload], [])
        self.assertTrue(result['passed'])
        self.assertFalse(mpu.output_oracle('normal', '00' * 20, after, 0, ['00' * 14], [])['passed'])

    def test_nack_requires_real_event_and_unchanged_output(self):
        event = {'address': 0x69, 'error_event': 1, 'errorsrc': 2}
        self.assertTrue(mpu.output_oracle('address_nack', '00' * 20, '00' * 20, -5, [], [event])['passed'])
        self.assertFalse(mpu.output_oracle('address_nack', '00' * 20, '00' * 20, -5, [], [])['passed'])
        self.assertFalse(mpu.output_oracle('address_nack', '00' * 20, '01' * 20, -5, [], [event])['passed'])

    def test_fault_changes_only_request_address(self):
        write = Mock()
        result = mpu.apply_request('address_nack', {'r1': 0x68, 'r2': 0x20000010, 'sp': 0x20000020}.__getitem__,
                                  write, lambda addr, count: b'\x3b', lambda addr: 14)
        write.assert_called_once_with('r1', 0x69)
        self.assertEqual(result['read_length'], 14)

    def test_fault_rejected_for_unexpected_request(self):
        write = Mock()
        with self.assertRaises(ValueError):
            mpu.apply_request('address_nack', {'r1': 0x68, 'r2': 1, 'sp': 2}.__getitem__,
                              write, lambda addr, count: b'\x75', lambda addr: 14)
        write.assert_not_called()

    def test_mclass_decoder_does_not_drop_semaphore_branches(self):
        firmware = Firmware(PROJECT / 'zephyr.elf')
        self.assertFalse(firmware.decode_gaps)
        self.assertEqual(firmware.instructions[0x45ac].mnemonic, 'msr')
        selected, edges, _ = make_scope(firmware, scope_spec()['transactions'][0])
        self.assertIn((0x45b8, 0x45f0), edges)
        self.assertIn(0x69b8, selected)
        self.assertEqual(len(edges), 344)

    def test_unknown_case_rejected(self):
        with self.assertRaises(ValueError):
            mpu.output_oracle('imaginary_fifo', '', '', 0, [], [])

    def test_scope_rejects_an_undecoded_function_tail(self):
        firmware = Firmware(PROJECT / 'zephyr.elf')
        firmware.decode_gaps.append((0x45ac, 0x460c))
        with self.assertRaises(ValueError):
            make_scope(firmware, scope_spec()['transactions'][0])

    def test_receive_nack_mutates_only_second_message(self):
        write = Mock()
        for flags in (0, 7):
            result = mpu.mutate_receive_address({'r1': flags, 'sp': 0x20000100}.__getitem__,
                                                lambda addr: 0x68, write)
            self.assertEqual(result['receive_mutated'], bool(flags))
        write.assert_called_once_with(0x20000100, 0x69)

    def test_timer_fault_refuses_busy_dppi_without_writes(self):
        write = Mock()
        with self.assertRaises(ValueError):
            mpu.prepare_fault('short_rx', lambda addr: 1 << 14 if addr == 0x50017500 else 0, write)
        write.assert_not_called()

    def test_short_rx_requires_real_short_count_and_timer_event(self):
        event = dict(address=0x68, rx_maxcnt=14, rx_amount=2, stopped=1,
                     errorsrc=0, timer2_compare_event=1)
        self.assertTrue(mpu.output_oracle('short_rx', '00'*20, '00'*20, -5, [], [event])['passed'])
        self.assertFalse(mpu.output_oracle('short_rx', '00'*20, '00'*20, -5, [],
                                         [dict(event, rx_amount=14)])['passed'])
        self.assertFalse(mpu.output_oracle('short_rx', '00'*20, '00'*20, -5, [],
                                         [dict(event, timer2_compare_event=0)])['passed'])

    def test_irq_drain_requires_an_enabled_physical_event(self):
        values = {0x50009300: 2, 0x50009104: 1, 0x50009124: 0, 0x50009148: 0}
        self.assertTrue(mpu.pending_twim_irq(values.__getitem__)['pending'])
        values[0x50009300] = 0
        self.assertFalse(mpu.pending_twim_irq(values.__getitem__)['pending'])
        values[0x50009300] = 2
        values[0x50009104] = 0
        self.assertFalse(mpu.pending_twim_irq(values.__getitem__)['pending'])

    def test_return_code_alone_cannot_validate_nack_completion(self):
        native = {'driver_result': 0x0bae0001}
        recorder = {'driver_result': 0x0bae0001}
        pending = dict(pending=True, enabled=2, events={'stopped': 1})
        manifest = {'twim_irq_drain': [pending, dict(pending, pending=False)],
                    'mpu_hardware_events': [{}, {}]}
        self.assertTrue(all(completion_checks('address_nack', native, recorder, manifest).values()))
        self.assertFalse(all(completion_checks('address_nack', native, {}, manifest).values()))
        self.assertFalse(all(completion_checks('address_nack', native, recorder, {}).values()))
        manifest['twim_irq_drain'][-1]['pending'] = True
        self.assertFalse(all(completion_checks('address_nack', native, recorder, manifest).values()))

    def test_coalesced_fault_requires_simultaneous_physical_events(self):
        event = dict(address=0x69, error_event=1, errorsrc=2, stopped=1)
        self.assertTrue(mpu.output_oracle('coalesced_nack', '00'*20, '00'*20, -5, [], [event])['passed'])
        self.assertFalse(mpu.output_oracle('coalesced_nack', '00'*20, '00'*20, -5, [],
                                         [dict(event, stopped=0)])['passed'])

    def test_held_busy_requires_verified_api_preparation(self):
        prep = dict(verified=True, driver_result_before=0x0bad0000)
        self.assertTrue(mpu.driver_completion_matches('held_busy', 0x0bad0000, 0x0bad0000, prep, prep))
        self.assertFalse(mpu.driver_completion_matches('held_busy', 0x0bad0000, 0x0bad0000, {}, prep))
        self.assertFalse(mpu.driver_completion_matches('held_busy', 0x0bae0001, 0x0bad0000, prep, prep))

    def test_timeout_requires_real_enabled_rtc_and_both_physical_irq_masks(self):
        native = {'driver_result': 0x0bad0000, 'fault_setup': {'after_nvic_enable': 1 << 21}}
        recorder = {'driver_result': 0x0bad0000}
        manifest = {'mpu_context_restore': {'verified': True}, 'twim_irq_intentionally_masked': True,
                    'mpu_fault_setup': native['fault_setup'],
                    'physical_rtc_deliveries': [{'enabled': 1 << 16, 'compare_events': [1, 0, 0, 0]}]}
        self.assertTrue(all(completion_checks('irq_timeout', native, recorder, manifest).values()))
        manifest['physical_rtc_deliveries'][0]['enabled'] = 0
        self.assertFalse(all(completion_checks('irq_timeout', native, recorder, manifest).values()))
        manifest['physical_rtc_deliveries'][0]['enabled'] = 1 << 16
        native['fault_setup']['after_nvic_enable'] |= 1 << 9
        self.assertFalse(all(completion_checks('irq_timeout', native, recorder, manifest).values()))

    def test_timeout_oracle_rejects_an_error_return_without_wait_boundary(self):
        state = dict(address=0x68, boundary_pc='0x24e6', wait_return=-11,
                     suspended=1, tx_amount=1, errorsrc=0)
        self.assertTrue(mpu.output_oracle('irq_timeout', '00'*20, '00'*20, -5, [], [state])['passed'])
        self.assertFalse(mpu.output_oracle('irq_timeout', '00'*20, '00'*20, -5, [], [])['passed'])
        self.assertFalse(mpu.output_oracle('irq_timeout', '00'*20, '00'*20, -5, [],
                                         [dict(state, wait_return=0)])['passed'])


if __name__ == '__main__':
    unittest.main()
