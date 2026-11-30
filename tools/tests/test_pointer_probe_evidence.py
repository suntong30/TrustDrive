import struct
import sys
from pathlib import Path
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from pointer_probe_evidence import decode


class PointerEvidenceTests(unittest.TestCase):
    def fixture(self, count=8, failures=0, complete=True):
        header = [0x54445054, 1, count, failures, 0x434f4d50 if complete else 0, 7, 4]
        rows = [[i, (-129) & 0xffffffff, 1, 1, 20, 20, 2 * i + 1, 2 * i + 2, 0, 0]
                for i in range(8)]
        return header, rows

    def parse(self, header, rows):
        return decode(struct.pack('<87I', *(header + [v for row in rows for v in row])))

    def test_complete_mock_evidence(self):
        result = self.parse(*self.fixture())
        self.assertTrue(result['assertions_passed'])
        self.assertEqual(len(result['rows']), 8)

    def test_claimed_pass_cannot_hide_mmio_or_service_entry(self):
        for field in (5, 7, 8, 9):
            header, rows = self.fixture()
            rows[0][field] += 1
            self.assertFalse(self.parse(header, rows)['assertions_passed'])

    def test_wrong_status_or_output_write_is_not_rejection(self):
        for field, value in ((1, 0), (2, 0), (3, 0), (0, 7)):
            header, rows = self.fixture()
            rows[0][field] = value
            self.assertFalse(self.parse(header, rows)['assertions_passed'])

    def test_incomplete_or_halted_probe_is_never_a_pass(self):
        for count in range(9):
            header, rows = self.fixture(count=count, complete=False)
            header[6] = 2
            self.assertFalse(self.parse(header, rows)['assertions_passed'])

    def test_reported_failures_are_retained(self):
        self.assertFalse(self.parse(*self.fixture(failures=1))['assertions_passed'])

    def test_uninitialized_or_truncated_evidence_rejected(self):
        for raw in (bytes(348), bytes(347), bytes(349)):
            with self.assertRaises(ValueError):
                decode(raw)


if __name__ == '__main__':
    unittest.main()
