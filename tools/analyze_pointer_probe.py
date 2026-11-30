#!/usr/bin/env python3
"""Independently audit pointer attacks, even if the sensor suite fails."""
import argparse
import csv
import hashlib
import json
from pathlib import Path

from pointer_probe_evidence import decode, SIZE


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def analyze(directory, output, expected_boots=3):
    manifest = json.loads((directory / 'manifest.json').read_text())
    if manifest.get('evidence_class') == 'offline_preflight_only_no_hardware_access':
        raise ValueError('An offline preflight is not a physical attack experiment')
    if manifest.get('pointer_ram_bytes') != SIZE:
        raise ValueError('The image did not declare the pointer evidence buffer')
    if digest(directory / 'tfm_merged.hex') != manifest['image_sha256']:
        raise ValueError('Image hash mismatch')
    rows, boots = [], []
    for index, run in enumerate(manifest['runs'], 1):
        location = Path(run['directory'])
        memory = location / 'pointers.bin'
        if digest(memory) != run['pointers_sha256']:
            raise ValueError('Pointer RAM hash mismatch')
        try:
            decoded = decode(memory.read_bytes())
        except ValueError as error:
            decoded = dict(suite_completed=False, assertions_passed=False, error=str(error))
        if decoded != run.get('pointer_probe'):
            raise ValueError('Recorded pointer verdict differs from raw RAM evidence')
        boots.append(dict(boot=index, directory=str(location), result=decoded))
        for row in decoded.get('rows', []):
            rows.append(dict(row, boot=index))
    complete = len(boots) == expected_boots and all(
        boot['result']['assertions_passed'] for boot in boots)
    report = dict(evidence_class='physical_PSA_invalid_pointer_tests',
                  expected_boots=expected_boots, observed_boots=len(boots),
                  expected_cases=8 * expected_boots, observed_cases=len(rows),
                  passed_cases=sum(row['passed'] for row in rows),
                  all_pointer_assertions_passed=complete,
                  flash_restoration_verified=manifest.get('restored') is True,
                  all_checks_passed=complete and manifest.get('restored') is True,
                  manifest_sha256=digest(directory / 'manifest.json'),
                  image_sha256=manifest['image_sha256'],
                  analysis_script_sha256=digest(Path(__file__)),
                  decoder_sha256=digest(Path(__file__).with_name('pointer_probe_evidence.py')),
                  boots=boots,
                  limitations=[
                      'Pointer rejection is enforced by the configured TF-M boundary; it is not new isolation invented by TrustDrive.',
                      'Before/after PSA ping success and counters do not depend on a working sensor.',
                      'A pointer-suite pass does not imply that normal sensor samples or the parent suite passed.',
                      'Three MCU boots of one board are not three independent devices.',
                      'No arbitrary fuzzing, helper-response, interrupt-race, DMA attack or general DoS-resilience result.'])
    output.mkdir(parents=True, exist_ok=True)
    if rows:
        with (output / 'pointer_cases.csv').open('w', newline='') as handle:
            writer = csv.DictWriter(handle, fieldnames=['boot'] + [key for key in rows[0] if key != 'boot'])
            writer.writeheader()
            writer.writerows(rows)
    (output / 'summary.json').write_text(json.dumps(report, indent=2, sort_keys=True) + '\n')
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('directory', type=Path)
    parser.add_argument('--expected-boots', type=int, default=3)
    args = parser.parse_args()
    if args.expected_boots < 1:
        parser.error('--expected-boots must be positive')
    result = analyze(args.directory, args.directory / 'pointer_analysis', args.expected_boots)
    print(json.dumps({key: value for key, value in result.items() if key != 'boots'}, indent=2))
    return int(not result['all_checks_passed'])


if __name__ == '__main__':
    raise SystemExit(main())
