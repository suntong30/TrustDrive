"""A copied checkout must use local, validated captures and explicit tools."""
import json
import os
from pathlib import Path
import shutil
import tempfile
import unittest
from unittest.mock import patch

from concolic.paths import executable
from generate_extension_wrappers import generate

ROOT = Path(__file__).resolve().parents[2]
CAMPAIGN = ROOT / ('revision_artifacts/extensions/20261016T060245Z_native_extensions/'
                   'recording_20261016T061617Z')


class PortableArtifactTests(unittest.TestCase):
    def test_explicit_tool_override_wins(self):
        with patch.dict(os.environ, {'TRUSTDRIVE_TEST_TOOL': '/custom/tool'}):
            self.assertEqual(executable('TRUSTDRIVE_TEST_TOOL', 'missing', 'missing'), '/custom/tool')

    def test_generation_uses_copied_capture_and_preserves_input_metadata(self):
        with tempfile.TemporaryDirectory() as temp:
            campaign = Path(temp) / CAMPAIGN.name
            campaign.mkdir()
            manifest = json.loads((CAMPAIGN / 'manifest.json').read_text())
            manifest['runs'] = [r for r in manifest['runs'] if r['operation'] == 0]
            for row in manifest['runs']:
                name = Path(row['directory']).name
                shutil.copytree(str(CAMPAIGN / name), str(campaign / name))
                row['directory'] = '/nonexistent/original-checkout/' + campaign.name + '/' + name
            raw = json.dumps(manifest)
            (campaign / 'manifest.json').write_text(raw)
            record = generate(campaign, Path(temp) / 'generated', [0])
            self.assertEqual(record['operations'], [0])
            self.assertEqual((campaign / 'manifest.json').read_text(), raw)

    def test_foreign_campaign_and_path_traversal_are_rejected(self):
        with tempfile.TemporaryDirectory() as temp:
            campaign = Path(temp) / CAMPAIGN.name
            campaign.mkdir()
            for directory in ['/foreign/campaign/case', '../outside']:
                manifest = {'restored': True, 'runs': [
                    {'passed': True, 'operation': 0, 'directory': directory}]}
                (campaign / 'manifest.json').write_text(json.dumps(manifest))
                with self.assertRaisesRegex(ValueError, 'outside campaign'):
                    generate(campaign, Path(temp) / 'generated', [0])


if __name__ == '__main__':
    unittest.main()
