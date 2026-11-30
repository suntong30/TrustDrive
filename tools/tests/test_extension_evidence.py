import struct
import sys
from pathlib import Path
import unittest
sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from run_extension_image import decode


class ExtensionEvidence(unittest.TestCase):
    def frame(self):
        return bytearray(struct.pack('<7I', 0x54444558, 1, 1000000, 1, 1, 0, 0x434f4d50) +
                         struct.pack('<IiII16s', 6, 0, 100, 4, bytes.fromhex('ffc22817') + bytes(12)))

    def test_known_flash_identity(self):
        self.assertTrue(decode(self.frame(), [6], 1)['passed'])

    def test_bad_or_stale_completion(self):
        raw = self.frame()
        struct.pack_into('<I', raw, 24, 0)
        self.assertFalse(decode(raw, [6], 1)['passed'])

    def test_out_of_bounds_count(self):
        raw = self.frame()
        struct.pack_into('<I', raw, 16, 100000)
        self.assertFalse(decode(raw, [6], 1)['passed'])

    def test_forged_success_with_bad_identity(self):
        raw = self.frame()
        raw[45] = 0
        self.assertFalse(decode(raw, [6], 1)['passed'])

    def test_failed_call_not_timed_as_success(self):
        raw = self.frame()
        struct.pack_into('<i', raw, 32, -110)
        self.assertFalse(decode(raw, [6], 1)['rows'][0]['passed'])

    def test_output_outside_declared_length(self):
        raw = self.frame()
        raw[-1] = 1
        self.assertFalse(decode(raw, [6], 1)['passed'])


if __name__ == '__main__':
    unittest.main()
