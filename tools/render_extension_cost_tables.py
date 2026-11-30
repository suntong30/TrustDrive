#!/usr/bin/env python3
"""Render the archived repeated-cost statistics without rerunning measurements."""
import argparse
import json
from pathlib import Path
import shutil
import sys
from run_tfm_probe import digest


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('directory', type=Path)
    args = parser.parse_args()
    directory = args.directory.resolve()
    data = json.loads((directory / 'summary.json').read_text())
    rows = data['growth'] + data['additional_profiles']
    labels = {r['profile']: ('MPU %d ops' % r['operations']) for r in data['growth']}
    labels.update(adc='ADC VDD', spi='SPI ID', **{'all-seven': 'All seven'})
    tex = ['% Repeated costs for the restricted polling-wrapper backend.',
           '% Recording includes recorder startup/snapshot/tracing, not the separate native oracle run.',
           '% Emission includes validation and source output, not Python startup, compilation or deployment.']
    for kind, scale, unit in (('recording', 1, 's'), ('emission', 1000, 'ms')):
        tex += ['\\begin{tabular}{lrrr}', '\\toprule',
                'Profile & Mean (%s) & SD (%s) & 95\\%% CI (%s) \\\\' % (unit, unit, unit), '\\midrule']
        for row in rows:
            tex.append('%s & %.3f & %.3f & [%.3f, %.3f] \\\\' % (
                labels[row['profile']], scale * row[kind + '_mean_s'], scale * row[kind + '_sd_s'],
                scale * row[kind + '_ci95_low_s'], scale * row[kind + '_ci95_high_s']))
        tex += ['\\bottomrule', '\\end{tabular}', '%% %s repetitions: %d.' % (kind, rows[0][kind + '_repetitions']), '']
    (directory / 'repeated_cost_tables.tex').write_text('\n'.join(tex) + '\n')
    sys.path.insert(0, '/tmp/trustdrive-plot-deps')
    import matplotlib
    matplotlib.use('Agg')
    import matplotlib.pyplot as plt
    plt.rcParams.update({'font.size': 10, 'pdf.fonttype': 42, 'ps.fonttype': 42})
    fig, axes = plt.subplots(1, 2, figsize=(7, 2.7))
    rows = data['growth']
    for ax, kind, scale, label in zip(axes, ('recording', 'emission'), (1, 1000),
                                    ('Recording time (s)', 'Wrapper emission (ms)')):
        means = [scale * row[kind + '_mean_s'] for row in rows]
        lower = [scale * (row[kind + '_mean_s'] - row[kind + '_ci95_low_s']) for row in rows]
        upper = [scale * (row[kind + '_ci95_high_s'] - row[kind + '_mean_s']) for row in rows]
        ax.errorbar([row['operations'] for row in rows], means, yerr=[lower, upper], fmt='o-', capsize=4)
        ax.set_xlabel('Protected MPU read operations')
        ax.set_ylabel(label)
        ax.set_xticks([row['operations'] for row in rows])
        ax.set_ylim(0, max(scale * row[kind + '_ci95_high_s'] for row in rows) * 1.12)
        ax.spines['top'].set_visible(False)
        ax.spines['right'].set_visible(False)
    fig.tight_layout()
    for suffix in ('pdf', 'svg', 'png'):
        fig.savefig(str(directory / ('offline_cost_growth.' + suffix)), dpi=200)
    plt.close(fig)
    shutil.copy2(str(Path(__file__)), str(directory / Path(__file__).name))
    (directory / 'rendering.json').write_text(json.dumps(dict(
        input_sha256=digest(directory / 'summary.json'), script_sha256=digest(Path(__file__)),
        error_bars='95% Student-t CI: three independent reset recordings or 30 fresh-process emissions; no samples filtered.'), indent=2) + '\n')
    print('Rendered repeated-cost tables and plots: ' + str(directory))


if __name__ == '__main__':
    main()
