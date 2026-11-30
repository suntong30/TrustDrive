#!/usr/bin/env python3
"""Run the standard-library test profile, including real captured inputs."""
from pathlib import Path
import sys
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.path[:0] = [str(ROOT), str(ROOT / 'concolic'), str(ROOT / 'tools'),
                str(ROOT / 'tools/tests'), str(ROOT / 'artifact/tests')]

MODULES = [
    'test_guarded_mpu_generation', 'test_extension_generation',
    'test_irq_token_generation', 'test_pointer_probe_evidence',
    'test_pointer_analysis', 'test_dma_element_lengths',
    'test_artifact_placement', 'test_artifact_portability',
]

if __name__ == '__main__':
    suite = unittest.defaultTestLoader.loadTestsFromNames(MODULES)
    result = unittest.TextTestRunner(verbosity=2).run(suite)
    if result.skipped:
        print('The portable profile must not skip tests.', file=sys.stderr)
    sys.exit(0 if result.wasSuccessful() and not result.skipped else 1)
