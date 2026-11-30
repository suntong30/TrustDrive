#!/usr/bin/env python3
"""Recompute native/secure timing and cumulative binary growth from raw evidence."""
import argparse
import csv
import json
from pathlib import Path
import shutil
import sys
from elftools.elf.elffile import ELFFile
from run_extension_image import decode
from run_tfm_probe import digest
from summarize_revision import describe, write_csv, write_json

NAMES = ['MPU sample (14 B)', 'MPU identity', 'MPU temperature', 'MPU acceleration',
         'MPU gyroscope', 'ADC internal VDD', 'SPI JEDEC ID']


def measurement(path):
    manifest = json.loads((path / 'manifest.json').read_text())
    build_dir = path.parent
    build = json.loads((build_dir / 'build.json').read_text())
    if digest(build_dir / 'build.json') != manifest['build_sha256'] or not manifest['restored']:
        raise ValueError('Unverified build/restoration')
    for name in ('zephyr.elf', 'zephyr.hex') + (('tfm_s.elf', 'tfm_merged.hex') if 'tfm_s.elf' in build['binaries'] else ()):
        if digest(build_dir / name) != build['binaries'][name]['sha256']:
            raise ValueError('Firmware hash mismatch')
    if (build_dir / 'sources/generated/generation.json').exists():
        generated = build_dir / 'sources/generated'
        generation = json.loads((generated / 'generation.json').read_text())
        for name, value in generation['outputs'].items():
            if digest(generated / name) != value:
                raise ValueError('Generated-source hash mismatch')
        for name, value in generation['manual_shared_runtime'].items():
            if digest(build_dir / 'sources' / name) != value['sha256']:
                raise ValueError('Runtime differs from validated generator dependency')
        if generation['operations'] != manifest['operations']:
            raise ValueError('Operation contract mismatch')
    rows = []
    if len(manifest['runs']) != manifest['repeats']:
        raise ValueError('Incomplete repeated measurements')
    for boot, run in enumerate(manifest['runs'], 1):
        directory = Path(run['directory'])
        if directory.parent != path.resolve() or digest(directory / 'measurements.bin') != run['ram_sha256']:
            raise ValueError('Measurement location/hash mismatch')
        actual = decode((directory / 'measurements.bin').read_bytes(), manifest['operations'])
        if actual != run['decoded'] or not actual['passed']:
            raise ValueError('Measurement oracle failed')
        rows.extend(dict(row, boot=boot) for row in actual['rows'])
    stats = {}
    for op in manifest['operations']:
        selected = [r for r in rows if r['operation'] == op]
        boot_means = [sum(r['elapsed_us'] for r in selected if r['boot'] == boot) / 30
                      for boot in range(1, manifest['repeats'] + 1)]
        stats[op] = dict(calls=len(selected), descriptive=describe([r['elapsed_us'] for r in selected], False),
                        boots=describe(boot_means))
    return stats


def binary_metrics(path):
    with path.open('rb') as handle:
        elf = ELFFile(handle)
        load = [s for s in elf.iter_segments() if s['p_type'] == 'PT_LOAD' and s['p_filesz'] and s['p_paddr'] < 0x100000]
        span = max(s['p_paddr'] + s['p_filesz'] for s in load) - min(s['p_paddr'] for s in load)
        symbols = list(elf.get_section_by_name('.symtab').iter_symbols())
        generated = [s for s in symbols if s['st_info']['type'] == 'STT_FUNC' and s.name.startswith('td_generated')]
        runtime_names = {'td_i2c_read_register', 'td_i2c_init_after_reset', 'td_i2c_last_evidence',
                         'wait_event', 'clear_events', 'abort_transfer'}
        runtime = [s for s in symbols if s['st_info']['type'] == 'STT_FUNC' and s.name in runtime_names]
        return dict(secure_flash_span_bytes=span,
            application_partition_text_bytes=elf.get_section_by_name('.TFM_APP_ROT_LINKER')['sh_size'],
            shared_i2c_runtime_function_bytes=sum(s['st_size'] for s in runtime),
            generated_function_bytes=sum(s['st_size'] for s in generated),
            per_operation_function_bytes=sum(s['st_size'] for s in generated if s.name.startswith('td_generated_op_')),
            secure_loaded_ram_bytes=sum(s['p_memsz'] for s in elf.iter_segments()
                                       if s['p_type'] == 'PT_LOAD' and 0x20000000 <= s['p_vaddr'] < 0x40000000),
            generated_symbols={s.name: s['st_size'] for s in generated},
            shared_runtime_symbols={s.name: s['st_size'] for s in runtime})


def analyze(native, secure, growth, output):
    output.mkdir(parents=True, exist_ok=False)
    native_stats, secure_stats = measurement(native), measurement(secure)
    timing = []
    for op in sorted(native_stats):
        n, s = native_stats[op], secure_stats[op]
        timing.append(dict(operation=op, name=NAMES[op], calls_per_variant=n['calls'], boots=n['boots']['n'],
            native_mean_us=n['descriptive']['mean'], native_sd_us=n['descriptive']['sample_sd'],
            native_ci95_low_us=n['boots']['mean_ci95'][0], native_ci95_high_us=n['boots']['mean_ci95'][1],
            secure_mean_us=s['descriptive']['mean'], secure_sd_us=s['descriptive']['sample_sd'],
            secure_ci95_low_us=s['boots']['mean_ci95'][0], secure_ci95_high_us=s['boots']['mean_ci95'][1],
            secure_over_native=s['descriptive']['mean'] / n['descriptive']['mean']))
    manifest = json.loads((growth / 'manifest.json').read_text())
    if not manifest['complete'] or len(manifest['profiles']) != 5:
        raise ValueError('Incomplete growth study')
    growth_rows, symbols = [], {}
    for profile in manifest['profiles']:
        stats = measurement(Path(profile['measurement_directory']))
        build = Path(profile['build_directory'])
        generation = json.loads((Path(profile['generation_directory']) / 'generation.json').read_text())
        if digest(build / 'build.json') != profile['build_sha256']:
            raise ValueError('Growth build identity mismatch')
        binary = binary_metrics(build / 'tfm_s.elf')
        count = profile['operation_count']
        symbols[str(count)] = dict(generated=binary.pop('generated_symbols'), shared_runtime=binary.pop('shared_runtime_symbols'))
        policy_path = build / 'sources/tfm_extensions/tfm_config.cmake'
        generated_path = Path(profile['generation_directory']) / 'generated_extensions.c'
        growth_rows.append(dict(binary, operations=count,
            per_operation_generated_c_lines=sum(v['c_lines'] for v in generation['per_operation'].values()),
            generated_c_lines_including_dispatch=len(generated_path.read_text().splitlines()),
            shared_i2c_source_lines=generation['manual_shared_runtime']['bounded_i2c.c']['lines'],
            platform_policy_lines=len(policy_path.read_text().splitlines()),
            recording_seconds_single_pass=profile['recording_seconds'],
            recognize_and_emit_seconds_single_pass=profile['generation_seconds'],
            deployed_calls=sum(s['calls'] for s in stats.values()), passed=True))
    write_csv(output / 'latency.csv', timing)
    write_csv(output / 'operation_growth.csv', growth_rows)
    write_json(output / 'binary_symbols.json', symbols)
    summary = dict(native_directory=str(native), secure_directory=str(secure), growth_directory=str(growth),
        native_calls=sum(v['calls'] for v in native_stats.values()), secure_calls=sum(v['calls'] for v in secure_stats.values()),
        growth_calls=sum(r['deployed_calls'] for r in growth_rows), latency=timing, growth=growth_rows,
        analysis_sha256=digest(Path(__file__)),
        sources={str(p): digest(p) for p in (native / 'manifest.json', secure / 'manifest.json', growth / 'manifest.json')},
        measurement='1 MHz hardware TIMER1; 30 calls per operation per boot, 3 independent warm resets. API elapsed time includes PSA call/copy/return in secure variant. Sensor and flash remain powered. No filtering of first calls.',
        confidence='95% Student-t interval across three boot means, df=2. Per-call SD is descriptive. Timer resolution is 1 microsecond; narrow/zero intervals do not establish clock accuracy.',
        synthesis_cost='Recording/recognition time is a single observed pass, not a confidence interval; it excludes compile time and has no symbolic-window work.',
        size='Linked application-partition bytes and generated function symbols increase. Total secure load span can stay constant because of NSC alignment padding. ELF debug-file bytes are not TCB bytes.',
        scope='Restricted polling backend with manually counted shared runtime; not an original IRQ-causal generator result. Five MPU operations are overlapping read-only register slices, not stateful driver complexity.')
    write_json(output / 'summary.json', summary)
    shutil.copy2(str(Path(__file__)), str(output / 'analyze_extension_experiments.py'))
    tex = ['% Measured revision experiments; restricted polling backend only.',
           '\\begin{tabular}{lrrr}', '\\toprule', 'Operation & Native ($\\mu$s) & Secure ($\\mu$s) & Ratio \\\\', '\\midrule']
    for r in timing:
        tex.append('%s & %.2f $\\pm$ %.2f & %.2f $\\pm$ %.2f & %.3f$\\times$ \\\\' % (
            r['name'], r['native_mean_us'], r['native_sd_us'], r['secure_mean_us'], r['secure_sd_us'], r['secure_over_native']))
    tex += ['\\bottomrule', '\\end{tabular}', '% Values are mean +/- per-call SD; n=90 per variant, three boots.', '',
            '\\begin{tabular}{rrrrrr}', '\\toprule',
            'Ops & Generated functions (B) & App partition (B) & Shared runtime (B) & Secure image (B) & Calls \\\\', '\\midrule']
    for r in growth_rows:
        tex.append('%d & %d & %d & %d & %d & %d \\\\' % (r['operations'], r['generated_function_bytes'],
            r['application_partition_text_bytes'], r['shared_i2c_runtime_function_bytes'], r['secure_flash_span_bytes'], r['deployed_calls']))
    tex += ['\\bottomrule', '\\end{tabular}', '% Shared runtime counts linked I2C runtime functions; source and policy counts are in operation_growth.csv.']
    (output / 'measured_tables.tex').write_text('\n'.join(tex) + '\n')
    return summary


def plot(summary, output):
    sys.path.insert(0, '/tmp/trustdrive-plot-deps')
    import matplotlib
    matplotlib.use('Agg')
    import matplotlib.pyplot as plt
    plt.rcParams.update({'font.size': 10, 'pdf.fonttype': 42, 'ps.fonttype': 42})
    fig, axes = plt.subplots(1, 2, figsize=(7, 2.7))
    for ax, op in zip(axes, (5, 6)):
        row = summary['latency'][op]
        means = [row['native_mean_us'], row['secure_mean_us']]
        error = [[row['native_mean_us'] - row['native_ci95_low_us'], row['secure_mean_us'] - row['secure_ci95_low_us']],
                 [row['native_ci95_high_us'] - row['native_mean_us'], row['secure_ci95_high_us'] - row['secure_mean_us']]]
        ax.bar([0, 1], means, yerr=error, capsize=5, color=['#507ca6', '#ce7843'], width=.55)
        ax.set_xticks([0, 1]); ax.set_xticklabels(['Native RTOS', 'Secure polling'])
        ax.set_ylabel('API latency (µs)'); ax.set_ylim(0, 155)
        ax.set_title(row['name'])
        for x, v in enumerate(means): ax.text(x, v + 4, '%.2f' % v, ha='center', fontsize=9)
        ax.spines['top'].set_visible(False); ax.spines['right'].set_visible(False)
    fig.tight_layout()
    for extension in ('pdf', 'svg', 'png'): fig.savefig(str(output / ('spi_adc_latency.' + extension)), dpi=200)
    plt.close(fig)
    rows = summary['growth']
    fig, axes = plt.subplots(1, 2, figsize=(7, 2.7))
    xs = [r['operations'] for r in rows]
    axes[0].plot(xs, [r['generated_function_bytes'] for r in rows], 'o-', label='Generated functions')
    axes[0].plot(xs, [r['shared_i2c_runtime_function_bytes'] for r in rows], 's--', label='Shared I2C runtime')
    axes[0].set_ylabel('Function code (bytes)'); axes[0].legend(frameon=False, fontsize=8)
    axes[1].plot(xs, [r['application_partition_text_bytes'] for r in rows], 'o-', color='#ce7843')
    axes[1].set_ylabel('Partition code (bytes)')
    for ax in axes:
        ax.set_xlabel('Protected MPU read operations'); ax.set_xticks(xs); ax.set_ylim(bottom=0)
        ax.spines['top'].set_visible(False); ax.spines['right'].set_visible(False)
    axes[0].set_ylim(0, max(r['shared_i2c_runtime_function_bytes'] for r in rows) * 1.12)
    axes[1].set_ylim(0, max(r['application_partition_text_bytes'] for r in rows) * 1.12)
    fig.tight_layout()
    for extension in ('pdf', 'svg', 'png'): fig.savefig(str(output / ('operation_growth.' + extension)), dpi=200)
    plt.close(fig)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--native', required=True, type=Path)
    parser.add_argument('--secure', required=True, type=Path)
    parser.add_argument('--growth', required=True, type=Path)
    parser.add_argument('--output', required=True, type=Path)
    args = parser.parse_args()
    summary = analyze(args.native.resolve(), args.secure.resolve(), args.growth.resolve(), args.output.resolve())
    plot(summary, args.output.resolve())
    print(json.dumps({k: summary[k] for k in ('native_calls', 'secure_calls', 'growth_calls')}, indent=2))
    print('Analysis: ' + str(args.output))


if __name__ == '__main__':
    main()
