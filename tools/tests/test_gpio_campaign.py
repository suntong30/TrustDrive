import json
import contextlib
import io
from pathlib import Path
import sys
import unittest
from unittest.mock import patch

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import gpio_campaign as campaign


class CampaignTests(unittest.TestCase):
    def test_changed_binary_is_rejected_before_hardware_access(self):
        def digest(path):
            return campaign.ELF_HASH if path.name == 'zephyr.elf' else 'wrong'
        with patch.object(sys, 'argv', ['gpio_campaign.py']), patch.object(campaign, 'sha256', side_effect=digest), \
                patch.object(campaign, 'debugger') as debugger, contextlib.redirect_stderr(io.StringIO()):
            with self.assertRaises(SystemExit) as error:
                campaign.main()
            self.assertEqual(error.exception.code, 2)
            debugger.assert_not_called()

    def test_changed_elf_is_rejected_before_hardware_access(self):
        with patch.object(sys, 'argv', ['gpio_campaign.py']), patch.object(campaign, 'sha256', return_value='wrong'), \
                patch.object(campaign, 'debugger') as debugger, contextlib.redirect_stderr(io.StringIO()):
            with self.assertRaises(SystemExit) as error:
                campaign.main()
            self.assertEqual(error.exception.code, 2)
            debugger.assert_not_called()

    def test_drive_domain_is_exhaustive_not_selected_by_outcome(self):
        rows = campaign.cases()
        drive = [row for row in rows if row['group'] == 'backend_drive_encoding']
        self.assertEqual(len(drive), 16)
        self.assertEqual({row['flags'] & 0x306 for row in drive},
                         {(a << 1) | (b << 2) | (c << 8) | (d << 9)
                          for a in range(2) for b in range(2)
                          for c in range(2) for d in range(2)})
        self.assertEqual(len({row['name'] for row in rows}), len(rows))

    def test_interrupt_step_is_not_credited_as_a_direct_edge(self):
        rows = [{'source': 0x100, 'destination': 0x200, 'exception_before': 0,
                 'exception_after': 5}]
        self.assertEqual(campaign.native_sequence(rows, {(0x100, 0x200)}), [])

    def test_branch_order_and_repetitions_are_preserved(self):
        rows = [{'source': 0x100, 'destination': 0x100, 'exception_before': 0,
                 'exception_after': 0}] * 2
        self.assertEqual(campaign.native_sequence(rows, {(0x100, 0x100)}),
                         [(0x100, 0x100), (0x100, 0x100)])

    def test_qemu_barriers_and_terminal_edge(self):
        sequence = campaign.qemu_sequence([(0, 0x100), (0, None), (0, 0x102)],
                                          0x100, {0x200}, {(0x100, 0x102), (0x102, 0x200)}, 0x200)
        self.assertEqual(sequence, [(0x102, 0x200)])

    def test_failure_status_is_signed(self):
        self.assertEqual(campaign.signed(0xffffffea), -22)
        self.assertEqual(campaign.signed(0), 0)


if __name__ == '__main__':
    unittest.main()
