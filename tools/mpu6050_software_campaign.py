#!/usr/bin/env python3
"""Paired software-injection tests; never merge these as physical fault validation."""
import argparse
import fcntl
import json
from pathlib import Path
import shutil
import time

from concolic.mpu_software_fault import EVIDENCE_CLASS, SPECS
from analyze_mpu6050_software import inspect_pair
from check_mpu6050_connection import PROJECT, BIN_HASH, ELF_HASH
from mpu6050_campaign import native_capture, scope_spec
from run_mpu6050_revision import run_capture, save
from run_tfm_probe import ROOT, backup_flash, digest, jlink
from trustdrive_edge_coverage import Firmware, make_scope


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--cases', nargs='+', choices=sorted(SPECS), default=list(sorted(SPECS)))
    parser.add_argument('--repeat', type=int, default=3)
    args = parser.parse_args()
    if not 1 <= args.repeat <= 5 or len(set(args.cases)) != len(args.cases):
        parser.error('Use 1..5 repetitions and unique cases')
    if digest(PROJECT / 'zephyr.bin') != BIN_HASH or digest(PROJECT / 'zephyr.elf') != ELF_HASH:
        parser.error('Pinned image changed; refusing hardware access')
    out = ROOT / 'revision_artifacts/mpu6050_software_campaign' / time.strftime('%Y%m%dT%H%M%SZ', time.gmtime())
    out.mkdir(parents=True)
    plan = dict(evidence_class=EVIDENCE_CLASS, cases=args.cases, repeat=args.repeat,
        created_utc=time.strftime('%Y-%m-%dT%H:%M:%SZ', time.gmtime()),
        physical_fault_validated=False, original_flash_restored=False,
        physical_baseline=str(ROOT / 'revision_artifacts/mpu6050_campaign/20260915T082135Z'),
        fault_models={case: SPECS[case] for case in args.cases}, scope=scope_spec())
    save(out / 'scope.json', plan['scope'])
    plan['scope_sha256'] = digest(out / 'scope.json')
    _, allowed, _ = make_scope(Firmware(PROJECT / 'zephyr.elf'), plan['scope']['transactions'][0])
    if len(allowed) != 344:
        raise ValueError('Raw denominator changed before testing')
    source_paths = [Path(__file__), PROJECT / 'driver.py', PROJECT / 'placement_policy.py']
    source_paths += [ROOT / 'tools' / name for name in (
        'analyze_mpu6050_software.py', 'analyze_mpu6050_campaign.py', 'mpu6050_campaign.py',
        'run_mpu6050_revision.py', 'run_tfm_probe.py', 'check_mpu6050_connection.py',
        'trustdrive_edge_coverage.py', 'audit_mpu6050_contract.py', 'audit_gpio_contract.py')]
    source_paths += [ROOT / 'concolic/concolic' / name for name in (
        'mpu_software_fault.py', 'mpu_revision.py', 'capture_evidence.py', 'peripheral.py', 'placement.py')]
    source_paths += [ROOT / 'revision_artifacts/mpu6050_contract_audit_rules.json']
    (out / 'sources').mkdir()
    for source in source_paths:
        shutil.copy2(source, out / 'sources' / source.name)
    plan['source_sha256'] = {p.name: digest(p) for p in (out / 'sources').iterdir()}
    plan['qemu_binary_sha256'] = digest(ROOT / 'build/arm-softmmu/qemu-system-arm')
    save(out / 'plan.json', plan)
    rows = []
    with open('/tmp/trustdrive-revision-board.lock', 'w') as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        try:
            backup = backup_flash(out)
        except Exception:
            jlink(['r', 'g'], out / 'backup_failure_resume.log')
            raise
        plan['original_flash_sha256'] = digest(backup)
        try:
            flash = jlink(['h', 'loadbin %s 0x0' % (PROJECT / 'zephyr.bin'),
                           'verifybin %s 0x0' % (PROJECT / 'zephyr.bin')], out / 'flash.log')
            if 'Verify successful.' not in flash:
                raise RuntimeError('Flash identity not verified')
            for repeat in range(1, args.repeat + 1):
                for case in args.cases:
                    location = out / ('%s-r%02d' % (case, repeat))
                    location.mkdir()
                    row = dict(case=case, repeat=repeat, passed=False, evidence_class=EVIDENCE_CLASS)
                    try:
                        row['native'] = native_capture(location, SPECS[case]['base_case'], software_case=case)
                        if not row['native']['complete']:
                            raise RuntimeError('Native software injection failed: ' + row['native'].get('error', 'unknown'))
                        (location / 'recorder').mkdir()
                        row['recorder'] = run_capture(location / 'recorder', {
                            'TRUSTDRIVE_POLLING_SYMBOL': 'mpu6050_sample_fetch',
                            'TRUSTDRIVE_POLLING_EXIT_ADDRS': '0x6a18',
                            'TRUSTDRIVE_MPU_REVISION_CASE': SPECS[case]['base_case'],
                            'TRUSTDRIVE_MPU_SOFTWARE_CASE': case})
                        if row['recorder']['exit_code'] != 0:
                            raise RuntimeError('Recorder software injection did not complete')
                        row['checks'], coverage = inspect_pair(location, case, out / 'scope.json')
                        save(location / 'coverage.json', coverage)
                        row['passed'] = row['checks']['passed']
                    except Exception as error:
                        row['error'] = str(error)
                    rows.append(row)
                    save(location / 'result.json', row)
                    save(out / 'results.json', rows)
                    print(json.dumps(dict(case=case, repeat=repeat, passed=row['passed'],
                        error=row.get('error'), directory=str(location))), flush=True)
                    if not row['passed']:
                        raise RuntimeError('Failed software-injection pair; evidence retained')
        except Exception as error:
            plan['error'] = str(error)
        finally:
            try:
                restored = jlink(['h', 'loadbin %s 0x0' % backup,
                                  'verifybin %s 0x0' % backup, 'r', 'g'], out / 'restore.log')
                plan['original_flash_restored'] = 'Verify successful.' in restored
            finally:
                save(out / 'plan.json', plan)
    print('Software-only evidence: ' + str(out), flush=True)
    return int(not plan['original_flash_restored'] or len(rows) != len(args.cases)*args.repeat
               or not all(r['passed'] for r in rows))


if __name__ == '__main__':
    raise SystemExit(main())
