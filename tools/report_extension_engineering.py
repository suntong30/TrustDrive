#!/usr/bin/env python3
"""Inventory supplied source separately from emitted wrappers; never infer person-hours."""
import argparse
import json
from pathlib import Path
import shutil
from run_tfm_probe import ROOT, digest
from summarize_revision import write_csv, write_json


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('secure_build', type=Path)
    parser.add_argument('recording_campaign', type=Path)
    parser.add_argument('--output', required=True, type=Path)
    args = parser.parse_args()
    build = args.secure_build.resolve()
    archive = build / 'sources'
    groups = {
        'supplied_shared_runtime': ['bounded_i2c.c', 'bounded_i2c.h', 'extension_io.c', 'extension_io.h'],
        'supplied_secure_service': ['tfm_extensions/partition/partition.c', 'tfm_extensions/protocol.h'],
        'supplied_platform_and_build': ['tfm_extensions/app.overlay', 'tfm_extensions/tfm_config.cmake',
            'tfm_extensions/prj.conf', 'tfm_extensions/CMakeLists.txt',
            'tfm_extensions/partition/CMakeLists.txt', 'tfm_extensions/partition/tfm_extension_partition.yaml',
            'tfm_extensions/partition/tfm_manifest_list.yaml.in'],
        'supplied_recorder_policy': ['native_extensions/placement_policy.py'],
        'supplied_native_benchmark_and_setup': ['native_extensions/src/main.c', 'native_extensions/app.overlay',
            'native_extensions/prj.conf', 'native_extensions/CMakeLists.txt'],
        'supplied_nonsecure_benchmark': ['tfm_extensions/src/main.c'],
        'generated_wrappers': ['generated/generated_extensions.c', 'generated/generated_extensions.h'],
    }
    rows = []
    for group, files in groups.items():
        for name in files:
            path = archive / name
            content = path.read_text()
            rows.append(dict(category=group, path=str(path), sha256=digest(path), bytes=path.stat().st_size,
                             physical_lines=len(content.splitlines()), nonblank_lines=sum(bool(s.strip()) for s in content.splitlines())))
    recording = args.recording_campaign.resolve()
    record_manifest = json.loads((recording / 'manifest.json').read_text())
    inherited_name = 'proj__nrf5340dk__mpu6050_trustdrive__placement_policy.py'
    inherited = recording / 'sources' / inherited_name
    if digest(inherited) != record_manifest['sources'][inherited_name]:
        raise ValueError('Inherited recording-policy snapshot mismatch')
    lines = inherited.read_text().splitlines()
    rows.append(dict(category='supplied_inherited_recorder_policy', path=str(inherited), sha256=digest(inherited),
                     bytes=inherited.stat().st_size, physical_lines=len(lines), nonblank_lines=sum(bool(s.strip()) for s in lines)))
    # These host files are framework/tooling support, not per-driver policy input.
    # Their full-file inventories do not measure the number of lines added this turn.
    for name in ('tools/generate_extension_wrappers.py', 'tools/generate_guarded_mpu.py',
                 'tools/record_extension_transactions.py', 'tools/build_revision_image.py',
                 'tools/run_extension_image.py', 'tools/run_operation_growth.py',
                 'proj/nrf5340dk/mpu6050_trustdrive/driver.py', 'concolic/concolic/placement.py'):
        path = ROOT / name
        lines = path.read_text().splitlines()
        rows.append(dict(category='current_host_framework_full_file_not_delta', path=str(path), sha256=digest(path),
                         bytes=path.stat().st_size, physical_lines=len(lines), nonblank_lines=sum(bool(s.strip()) for s in lines)))
    generated = json.loads((archive / 'generated/generation.json').read_text())
    for name, value in generated['manual_shared_runtime'].items():
        if digest(archive / name) != value['sha256']:
            raise ValueError('Archived runtime mismatch')
    for name, value in generated['outputs'].items():
        if digest(archive / 'generated' / name) != value:
            raise ValueError('Archived generated code mismatch')
    totals = {group: dict(files=sum(r['category'] == group for r in rows),
                         physical_lines=sum(r['physical_lines'] for r in rows if r['category'] == group),
                         nonblank_lines=sum(r['nonblank_lines'] for r in rows if r['category'] == group))
              for group in sorted(set(r['category'] for r in rows))}
    output = args.output.resolve()
    output.mkdir(parents=True, exist_ok=True)
    write_csv(output / 'source_inventory.csv', rows)
    write_json(output / 'summary.json', dict(totals=totals, build=str(build), build_sha256=digest(build / 'build.json'),
        recording_campaign=str(args.recording_campaign.resolve()),
        recording_manifest_sha256=digest(args.recording_campaign / 'manifest.json'),
        rule='Physical source lines include blank lines and comments; nonblank lines reported separately. Count files by declared role, not inferred authorship or person-hours.',
        boundary_input='Explicit td_transaction ELF entry, common return address, operation identifier 0..6, application-output symbols and per-controller ISR bridge policy; no automatic transaction-inference result.',
        limitations=['Full host-framework files include pre-existing code; their line totals are not incremental engineering effort.',
                     'Manual/supplied runtime, service, setup and policy are not generated transaction code.',
                     'Shared code is counted once for the full experiment, not once per operation.',
                     'Third-party RTOS/TF-M/HAL code and pre-existing platform patches are excluded from this source inventory and identified in build provenance.',
                     'Does not measure human development time or support a <=30-lines-per-driver claim for the new extension.']))
    shutil.copy2(str(Path(__file__)), str(output / Path(__file__).name))
    print(json.dumps(totals, indent=2))


if __name__ == '__main__':
    main()
