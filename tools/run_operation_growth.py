#!/usr/bin/env python3
"""Build and measure cumulative MPU read APIs using one shared polling runtime."""
import argparse
import json
from pathlib import Path
import subprocess
import sys
import time
from generate_extension_wrappers import generate, ROOT
from run_tfm_probe import digest


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('campaign', type=Path)
    args = parser.parse_args()
    out = ROOT / 'revision_artifacts/extensions' / ('growth_' + time.strftime('%Y%m%dT%H%M%SZ', time.gmtime()))
    out.mkdir()
    metadata = dict(campaign=str(args.campaign.resolve()), profiles=[], complete=False,
        method='Cumulative five fixed register-read APIs, same shared bounded polling runtime; no IRQ or full-driver reuse superiority claim.')

    def save():
        (out / 'manifest.json').write_text(json.dumps(metadata, indent=2, sort_keys=True) + '\n')

    save()
    for count in range(1, 6):
        directory = out / ('mpu_%d' % count)
        directory.mkdir()
        generated = directory / 'generated'
        generation = generate(args.campaign.resolve(), generated, list(range(count)))
        command = [sys.executable, str(ROOT / 'tools/build_revision_image.py'), '--name', 'growth_mpu_%d' % count,
            '--source-root', str(ROOT / 'revision_runtime'), '--application', 'tfm_extensions',
            '--generated', str(generated), '--board', 'nrf5340dk/nrf5340/cpuapp/ns',
            '--cmake=-DTD_GENERATED_DIR={source}/generated']
        start = time.monotonic()
        result = subprocess.run(command, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=900)
        (directory / 'build-console.log').write_bytes(result.stdout)
        text = result.stdout.decode('utf-8', errors='replace')
        print(text, flush=True)
        paths = [line.split('Artifacts: ', 1)[1] for line in text.splitlines() if line.startswith('Artifacts: ')]
        if result.returncode or len(paths) != 1:
            raise RuntimeError('Growth build failed: ' + str(directory))
        artifacts = Path(paths[0])
        profile = dict(operation_count=count, build_directory=str(artifacts),
            generation_directory=str(generated), generation_seconds=generation['generation_seconds'],
            recording_seconds=sum(v['recording_seconds'] for v in generation['provenance'].values()),
            build_wall_seconds=time.monotonic() - start, build_sha256=digest(artifacts / 'build.json'))
        metadata['profiles'].append(profile)
        save()
        before = set(artifacts.glob('*/summary.json'))
        result = subprocess.run([sys.executable, str(ROOT / 'tools/run_extension_image.py'), str(artifacts),
            '--image', 'tfm_merged.hex', '--repeat', '3', '--operations', ','.join(map(str, range(count)))],
            stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=300)
        (directory / 'run-console.log').write_bytes(result.stdout)
        print(result.stdout.decode('utf-8', errors='replace'), flush=True)
        summaries = set(artifacts.glob('*/summary.json')) - before
        if result.returncode or len(summaries) != 1:
            raise RuntimeError('Growth hardware validation failed: ' + str(directory))
        summary = next(iter(summaries))
        profile['measurement_directory'] = str(summary.parent)
        profile['all_passed'] = json.loads(summary.read_text())['all_passed']
        profile['measurement_summary_sha256'] = digest(summary)
        save()
    metadata['complete'] = all(p['all_passed'] for p in metadata['profiles'])
    save()
    print('Growth experiment: ' + str(out), flush=True)


if __name__ == '__main__':
    main()
