#!/usr/bin/env python3
"""Build each current-source E1 sensor subject in an isolated remote directory."""
import datetime
import hashlib
import json
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / 'revision_experiments/e1_current_corpus'
OUT = ROOT / 'revision_artifacts/e1_current_20261017'


def save(path, value):
    path.write_text(json.dumps(value, indent=2) + '\n')


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    index = OUT / 'build_index.json'
    if index.exists():
        raise ValueError('Do not overwrite earlier builds')
    basis = dict(user_instruction='你忽略投稿版本，请把缺失材料补上',
                 submission_version_identity_required=False,
                 original_technique_and_frozen_implementation_preserved=True,
                 real_physical_validation_still_required=True,
                 camera_device_substitution_authorized=False,
                 interpretation='Use current-source builds and newly collected evidence. Do not fabricate physical results or equate OV7670 with OV2640.',
                 started_utc=datetime.datetime.utcnow().strftime('%Y-%m-%dT%H:%M:%SZ'))
    save(OUT / 'working_basis.json', basis)
    subjects = json.loads((SOURCE / 'subjects.json').read_text())
    records = []
    for subject in subjects:
        name = subject['subject']
        command = ['python3', 'tools/build_revision_image.py', '--name', 'e1_current_' + name,
                   '--source-root', subject['source_root'], '--application', 'app',
                   '--board', subject['board']]
        row = dict(subject=name, command=command, status='running')
        records.append(row); save(index, records)
        print('Building ' + name, flush=True)
        log = OUT / ('build_' + name + '.log')
        with log.open('wb') as stream:
            result = subprocess.run(command, cwd=str(ROOT), stdout=stream,
                                    stderr=subprocess.STDOUT, timeout=1200)
        row['exit_code'] = result.returncode
        row['status'] = 'passed' if result.returncode == 0 else 'failed'
        row['log'] = str(log.relative_to(ROOT))
        row['log_sha256'] = hashlib.sha256(log.read_bytes()).hexdigest()
        candidates = sorted((ROOT / 'revision_artifacts/extensions').glob('*_e1_current_' + name))
        if candidates:
            row['build_directory'] = str(candidates[-1].relative_to(ROOT))
        save(index, records)
        print(name + ': ' + row['status'], flush=True)
        if result.returncode:
            print(log.read_text(errors='replace')[-1800:], flush=True)
    if any(row['exit_code'] for row in records):
        raise SystemExit(1)


if __name__ == '__main__':
    main()
