#!/usr/bin/env python3
"""Re-decode raw IRQ measurements and produce scoped, reproducible revision tables."""
import argparse
import json
from pathlib import Path
import shutil
import sys

from run_irq_revision import decode, NAMES
from run_tfm_probe import digest
from summarize_revision import describe, write_csv, write_json

ROOT = Path(__file__).resolve().parents[1]
DEFAULTS = [
    '20261016T105531Z_mpu_irq_revision_v2/20261016T105635Z',
    '20261016T105634Z_mpu_irq_poll_ablation/20261016T105757Z',
    '20261016T105757Z_mpu_irq_stress/20261016T105858Z',
]


def measurement(path):
    manifest = json.loads((path / 'manifest.json').read_text())
    build = json.loads((path.parent / 'build.json').read_text())
    if (not manifest['restored'] or len(manifest['runs']) != manifest['repeats'] or
            digest(path.parent / 'build.json') != manifest['build_sha256']):
        raise ValueError('Incomplete campaign or unverified build/restoration')
    for name, info in build['binaries'].items():
        if digest(path.parent / name) != info['sha256']:
            raise ValueError('Binary hash mismatch: ' + name)
    for name, expected in build['sources'].items():
        if digest(path.parent / 'sources' / name) != expected:
            raise ValueError('Source hash mismatch: ' + name)
    rows = []
    for boot, run in enumerate(manifest['runs'], 1):
        raw = Path(run['directory']) / 'measurements.bin'
        if raw.parent.parent != path.resolve() or digest(raw) != run['ram_sha256']:
            raise ValueError('Raw measurement identity mismatch')
        result = decode(raw.read_bytes(), manifest['polling'], manifest['stress'])
        if result != run['decoded'] or not result['passed']:
            raise ValueError('Independent raw evidence check failed')
        rows.extend(dict(row, boot=boot) for row in result['rows'])
    per_boot = manifest['stress'] or 30
    selected = [row for row in rows if row['index'] < per_boot]
    boots = [sum(row['elapsed_us'] for row in selected if row['boot'] == boot) / per_boot
             for boot in range(1, manifest['repeats'] + 1)]
    return dict(directory=str(path.relative_to(ROOT)), manifest_sha256=digest(path / 'manifest.json'),
                calls=len(rows), passed=sum(row['passed'] for row in rows),
                initial_normal_us=describe([row['elapsed_us'] for row in selected], False),
                boot_means_us=describe(boots), boot_values_us=boots,
                device_signals=sum(row['device_signals'] for row in rows),
                accepted_tokens=sum(row['accepted_tokens'] for row in rows),
                restored=True), rows, build


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name, default in zip(('irq', 'poll', 'stress'), DEFAULTS):
        parser.add_argument('--' + name, type=Path, default=ROOT / 'revision_artifacts/extensions' / default)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=False)
    stats, rows, builds = {}, {}, {}
    for name in ('irq', 'poll', 'stress'):
        stats[name], rows[name], builds[name] = measurement(getattr(args, name).resolve())
    if builds['irq']['sources'] != builds['poll']['sources']:
        raise ValueError('IRQ and polling source snapshots differ')
    ratio = stats['irq']['initial_normal_us']['mean'] / stats['poll']['initial_normal_us']['mean']
    cases = []
    for case, name in enumerate(NAMES):
        subset = [row for row in rows['irq'] if row['test_case'] == case]
        times = describe([row['elapsed_us'] for row in subset], False)
        cases.append(dict(case=case, name=name, calls=len(subset), passed=sum(row['passed'] for row in subset),
                          mean_us=times['mean'], sd_us=times['sample_sd'], min_us=times['min'], max_us=times['max'],
                          result_codes=sorted({row['result'] for row in subset}),
                          output_lengths=sorted({row['output_length'] for row in subset}),
                          accepted_tokens=sorted({row['accepted_tokens'] for row in subset}),
                          device_signals=sorted({row['device_signals'] for row in subset}),
                          timer_signals=sorted({row['timer_signals'] for row in subset})))
    timing = []
    for name in ('irq', 'poll', 'stress'):
        value, boot = stats[name]['initial_normal_us'], stats[name]['boot_means_us']
        timing.append(dict(variant=name, calls=value['n'], boots=boot['n'], mean_us=value['mean'],
                          call_sd_us=value['sample_sd'], boot_mean_sd_us=boot['sample_sd'],
                          ci95_low_us=boot['mean_ci95'][0], ci95_high_us=boot['mean_ci95'][1]))
    result = dict(campaigns=stats, irq_cases=cases, identical_irq_poll_sources=True,
                  irq_over_poll_latency_ratio=ratio, irq_latency_increase_pct=100 * (ratio - 1),
                  confidence_method='Student-t CI over three MCU-boot means; call SD is descriptive; sensor remained powered.',
                  timing_scope='First 30 normal calls per boot in each matched suite; stress uses all 1000 normal calls per boot.',
                  limitations=[
                      'New restricted two-phase token backend; not a reproduction of the unavailable historical generator.',
                      'Fixed normal tokens are capture-derived; runtime and rare-state guards are manually supplied.',
                      'Fault commands are privileged test instrumentation, except the explicit NS NVIC pending attempt.',
                      'Single board, fixed IRQ-then-poll order, no randomization; no CPU-utilization or energy measurement.',
                      'No continuous streaming, DMA adversary, malicious helper or arbitrary IRQ-race coverage.',
                      'The failed v1 injection pilot and exploratory symbolic captures are excluded.'])
    write_json(args.output / 'summary.json', result)
    write_csv(args.output / 'timing.csv', timing)
    write_csv(args.output / 'irq_cases.csv', cases)
    write_csv(args.output / 'boot_means.csv', [dict(variant=name, boot=i, mean_us=value)
              for name in stats for i, value in enumerate(stats[name]['boot_values_us'], 1)])
    shutil.copy2(str(Path(__file__)), str(args.output / Path(__file__).name))
    lines = ['% Generated from raw RAM captures by analyze_irq_revision.py.',
             '% CI uses three boot means; SD is per-call descriptive SD. New revision backend only.',
             r'\begin{tabular}{lrrrr}', r'Variant & Calls & Mean ($\mu$s) & SD ($\mu$s) & 95\% CI ($\mu$s) \\', r'\hline']
    labels = ['Revision IRQ', 'Revision tight polling', 'Revision IRQ stress']
    for row, label in zip(timing, labels):
        lines.append('%s & %d & %.2f & %.2f & [%.2f, %.2f] \\\\' % (
            label, row['calls'], row['mean_us'], row['call_sd_us'], row['ci95_low_us'], row['ci95_high_us']))
    lines.extend([r'\end{tabular}', ''])
    (args.output / 'measured_tables.tex').write_text('\n'.join(lines))
    sys.path.insert(0, '/tmp/trustdrive-plot-deps')
    import matplotlib
    matplotlib.use('Agg')
    import matplotlib.pyplot as plt
    fig, ax = plt.subplots(figsize=(7.8, 2.7), constrained_layout=True)
    for y, row in enumerate(timing[:2]):
        ax.errorbar(row['mean_us'], y, xerr=[[row['mean_us'] - row['ci95_low_us']],
                    [row['ci95_high_us'] - row['mean_us']]], fmt='o', capsize=5, color='#174f7a')
        ax.annotate('%.2f us  [%.2f, %.2f]' % (row['mean_us'], row['ci95_low_us'], row['ci95_high_us']),
                    (row['mean_us'], y), xytext=(0, 15), textcoords='offset points', ha='center', fontsize=9)
    ax.set_yticks([0, 1]); ax.set_yticklabels(['Revision IRQ', 'Revision tight polling'])
    ax.set_ylim(-.55, 1.65); ax.set_xlim(1740, 1812)
    ax.set_xlabel('PSA-call latency (microseconds; 95% CI across 3 boot means)')
    ax.set_title('MPU6050 14-byte read: 90 normal calls per variant')
    ax.grid(axis='x', alpha=.2)
    for suffix in ('pdf', 'svg', 'png'):
        fig.savefig(str(args.output / ('irq_poll_latency.' + suffix)), dpi=180)
    plt.close(fig)
    print(json.dumps(dict(output=str(args.output), calls={k:v['calls'] for k,v in stats.items()},
                          irq_latency_increase_pct=result['irq_latency_increase_pct']), indent=2))


if __name__ == '__main__':
    main()
