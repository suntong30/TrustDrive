import copy
import json
from pathlib import Path
import sys
import tempfile
import unittest
sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from generate_extension_wrappers import generate, normalized_shape, expected_adc, expected_spi, validate

ROOT = Path(__file__).resolve().parents[2]
CAMPAIGN = ROOT / 'revision_artifacts/extensions/20261016T060245Z_native_extensions/recording_20261016T061617Z'


def events(op):
    path = CAMPAIGN / ('repeat-01-op-%d/recorder/trustdrive_trace.jsonl' % op)
    return [json.loads(line) for line in path.read_text().splitlines()]


class ExtensionGeneration(unittest.TestCase):
    def test_all_seven_live_recordings_validate(self):
        for op in range(7):
            with self.subTest(operation=op):
                self.assertTrue(validate(CAMPAIGN / ('repeat-01-op-%d' % op), op)['inputs'])

    def test_spi_cannot_emit_write_or_erase_command(self):
        rows = events(6)
        row = next(r for r in rows if r.get('kind') == 'buffer_sync_applied')
        row['raw_value'] = '02000000'
        with self.assertRaises(ValueError):
            normalized_shape(rows, 6)

    def test_dma_pointer_cannot_be_outside_sram(self):
        rows = events(5)
        next(r for r in rows if r.get('kind') == 'hardware_write' and r.get('addr') == 0x5000e62c)['value'] = 0
        with self.assertRaises(ValueError):
            normalized_shape(rows, 5)

    def test_adc_half_sample_is_rejected(self):
        rows = events(5)
        next(r for r in rows if r.get('kind') == 'buffer_readback')['size'] = 1
        with self.assertRaises(ValueError):
            normalized_shape(rows, 5)

    def test_output_before_end_is_rejected(self):
        rows = events(6)
        next(r for r in rows if r.get('kind') == 'buffer_readback')['trigger_value'] = 0
        with self.assertRaises(ValueError):
            normalized_shape(rows, 6)

    def test_extra_peripheral_write_rejected(self):
        rows = events(6)
        rows.append(dict(kind='hardware_write', addr=0x50010000, size=4, value=1))
        with self.assertRaises(ValueError):
            normalized_shape(rows, 6)

    def test_unknown_adc_state_does_not_match_shape(self):
        rows = events(5)
        next(r for r in rows if r.get('kind') == 'hardware_read' and r.get('addr') == 0x5000e518)['value'] = 0
        self.assertNotEqual(normalized_shape(rows, 5), expected_adc())

    def test_no_device_output_embedded_in_generated_sources(self):
        with tempfile.TemporaryDirectory() as temporary:
            output = Path(temporary) / 'generated'
            record = generate(CAMPAIGN, output, list(range(7)))
            source = (output / 'generated_extensions.c').read_text()
            self.assertIn('td_adc_vdd', source)
            self.assertIn('td_spi_jedec', source)
            self.assertIn('bounded_polling', record['backend'])
            for op in range(7):
                result = json.loads((CAMPAIGN / ('repeat-01-op-%d/result.json' % op)).read_text())
                if op != 1:
                    self.assertNotIn(result['payloads'][0], source)


if __name__ == '__main__':
    unittest.main()
