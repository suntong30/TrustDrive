import hashlib
import json
from pathlib import Path
import struct
import sys
import tempfile
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from analyze_pointer_probe import analyze
from pointer_probe_evidence import decode


class PointerAnalysisTests(unittest.TestCase):
    """Temporary host fixtures only; no generated fixture is physical evidence."""
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory()
        self.addCleanup(self.temporary.cleanup)
        self.directory = Path(self.temporary.name)
        image = b'host test fixture, not a deployable image'
        (self.directory / 'tfm_merged.hex').write_bytes(image)
        self.manifest = dict(pointer_ram_bytes=348, image_sha256=hashlib.sha256(image).hexdigest(),
                             restored=True, runs=[])
        for index in range(3):
            location = self.directory / ('boot-%02d' % index)
            location.mkdir()
            words = [0x54445054, 1, 8, 0, 0x434f4d50, 7, 4]
            for kind in range(8):
                words.extend([kind, (-129) & 0xffffffff, 1, 1, 33, 33, 2*kind+1, 2*kind+2, 0, 0])
            raw = struct.pack('<87I', *words)
            (location / 'pointers.bin').write_bytes(raw)
            self.manifest['runs'].append(dict(directory=str(location),
                pointers_sha256=hashlib.sha256(raw).hexdigest(), pointer_probe=decode(raw),
                request_assertions_passed=False))

    def run_analysis(self):
        (self.directory / 'manifest.json').write_text(json.dumps(self.manifest))
        return analyze(self.directory, self.directory / 'analysis')

    def test_failed_sensor_parent_does_not_replace_pointer_verdict(self):
        result = self.run_analysis()
        self.assertTrue(result['all_checks_passed'])
        self.assertEqual(result['passed_cases'], 24)

    def test_incomplete_boot_set_cannot_pass(self):
        self.manifest['runs'].pop()
        result = self.run_analysis()
        self.assertFalse(result['all_checks_passed'])
        self.assertEqual(result['observed_cases'], 16)

    def test_unverified_restore_keeps_request_and_campaign_results_separate(self):
        self.manifest['restored'] = False
        result = self.run_analysis()
        self.assertTrue(result['all_pointer_assertions_passed'])
        self.assertFalse(result['all_checks_passed'])

    def test_offline_preflight_is_rejected(self):
        self.manifest['evidence_class'] = 'offline_preflight_only_no_hardware_access'
        with self.assertRaisesRegex(ValueError, 'offline preflight'):
            self.run_analysis()

    def test_changed_pointer_ram_is_rejected(self):
        (self.directory / 'boot-00/pointers.bin').write_bytes(bytes(348))
        with self.assertRaisesRegex(ValueError, 'RAM hash mismatch'):
            self.run_analysis()

    def test_stored_verdict_is_recomputed(self):
        self.manifest['runs'][0]['pointer_probe']['assertions_passed'] = False
        with self.assertRaisesRegex(ValueError, 'differs from raw RAM'):
            self.run_analysis()


if __name__ == '__main__':
    unittest.main()
