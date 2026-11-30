import importlib.util
import unittest
from pathlib import Path

spec = importlib.util.spec_from_file_location('coverage_tool',
    Path(__file__).resolve().parents[1] / 'trustdrive_edge_coverage.py')
coverage = importlib.util.module_from_spec(spec)
spec.loader.exec_module(coverage)


class CoverageTests(unittest.TestCase):
    def test_destination_membership_is_not_an_edge(self):
        result = coverage.observe_edges([(0, 0x80), (0, 0x200), (0, 0x300)],
                                        0x80, {0x300}, {(0x100, 0x200)})
        self.assertEqual(result[0], set())

    def test_common_destination_does_not_cover_other_source(self):
        stream = [(0, 0x100), (0, 0x200), (0, 0x300)]
        result = coverage.observe_edges(stream, 0x100, {0x300},
                                        {(0x100, 0x200), (0x110, 0x200)})
        self.assertEqual(result[0], {(0x100, 0x200)})

    def test_entry_and_exit_prevent_cross_transaction_credit(self):
        stream = [(0, 0x100), (0, 0x200), (0, 0x80), (0, 0x300), (0, 0x110), (0, 0x210)]
        result = coverage.observe_edges(stream, 0x80, {0x300},
                                        {(0x100, 0x200), (0x110, 0x210)})
        self.assertEqual(result[0], set())
        self.assertEqual(result[2], 1)

    def test_irq_barrier_receives_no_credit(self):
        result = coverage.observe_edges([(0, 0x100), (0, 0xf000), (0, 0x200)],
                                        0x100, {0x200}, {(0x100, 0x200)})
        self.assertFalse(result[0])

    def test_translation_only_logs_rejected(self):
        with self.assertRaises(ValueError):
            coverage.execution_stream(['IN:', '0x00000100: beq #0x200'])

    def test_multi_instruction_blocks_rejected(self):
        with self.assertRaises(ValueError):
            coverage.execution_stream(['IN:', '0x00000100: cmp r0, #0',
                                       '0x00000102: beq #0x200',
                                       'Trace 0: 0xabc [00000000/00000100/0x800000]'])

    def test_stopped_before_execution_invalidates_source(self):
        stream = coverage.execution_stream([
            'IN:', '0x00000100: beq #0x200',
            'Trace 0: 0xabc [00000000/00000100/0x800000]',
            'Stopped execution of TB chain before 0xabc [00000100]',
            'IN:', '0x00000200: bx lr',
            'Trace 0: 0xdef [00000000/00000200/0x800000]'])
        self.assertEqual(stream, [(0, None), (0, 0x200)])

    def test_repeated_dispatches_preserved(self):
        stream = coverage.execution_stream([
            'IN:', '0x00000100: b #0x100',
            'Trace 0: 0xabc [00000000/00000100/0x800000]',
            'Trace 0: 0xabc [00000000/00000100/0x800000]'])
        self.assertEqual(stream, [(0, 0x100), (0, 0x100)])

    def test_unknown_thumb2_halfwords_are_a_barrier_not_edges(self):
        stream = coverage.execution_stream([
            'IN:', '0x0000661a: f383 .byte 0x83, 0xf3',
            '0x0000661c: 880b ldrh r3, [r1]',
            'Trace 0: 0xabc [00000000/0000661a/0x51280001]',
            'Trace 0: 0xabc [00000000/0000661a/0x51280001]'])
        self.assertEqual(stream, [(0, None), (0, None)])

    def test_reused_pointer_without_new_translation_rejected(self):
        with self.assertRaises(ValueError):
            coverage.execution_stream([
                'IN:', '0x00000100: b #0x100',
                'Trace 0: 0xabc [00000000/00000100/0x800000]',
                'Trace 0: 0xabc [00000000/00000200/0x800000]'])

    def test_debugger_trap_cannot_be_a_source(self):
        stream = coverage.execution_stream([
            'IN:', '0x00000100: f7ff .byte 0xff, 0xf7',
            'Trace 0: 0xabc [00000000/00000100/0x800000]',
            'IN:', '0x00000200: bx lr',
            'Trace 0: 0xdef [00000000/00000200/0x800000]'])
        result = coverage.observe_edges(stream, 0x100, {0x200}, {(0x100, 0x200)})
        self.assertFalse(result[0])

    def test_shared_callee_validation_attributed_once(self):
        records = [
            {'kind': 'stats', 'reason': 'start', 'peripheral_base': 1},
            {'kind': 'validate_status', 'pc': 0x100, 'peripheral_base': 1},
            {'kind': 'stats', 'reason': 'middle', 'peripheral_base': 1},
            {'kind': 'validate_status', 'pc': 0x100, 'peripheral_base': 1},
            {'kind': 'stats', 'reason': 'end', 'peripheral_base': 1}]
        first = coverage.transaction_records(records, {0x100},
            {'start_reason': 'start', 'end_reasons': ['middle']})
        second = coverage.transaction_records(records, {0x100},
            {'start_reason': 'middle', 'end_reasons': ['end']})
        self.assertEqual(len(first), 1)
        self.assertEqual(len(second), 1)

    def test_no_inferred_symbolic_edges_or_double_counted_failures(self):
        result = coverage.validation_summary([
            {'kind': 'symbolic_input', 'pc': 0x100, 'bits': 32, 'value': 0x200},
            {'kind': 'validate_status', 'ok': False},
            {'kind': 'control_validation_fallback'},
            {'kind': 'mmio_read_result', 'backend': 'hardware', 'reason': 'control_validation_fallback'}])
        self.assertIsNone(result['symbolic_edges'])
        self.assertEqual(result['predicate_failures'], 1)
        self.assertEqual(result['fallback_reads_succeeded'], 1)

    def test_incomplete_transaction_not_success(self):
        result = coverage.observe_edges([(0, 0x100), (0, 0x102)], 0x100, {0x200}, set())
        self.assertEqual(result[2:], (0, True))


if __name__ == '__main__':
    unittest.main()
