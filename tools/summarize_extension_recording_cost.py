#!/usr/bin/env python3
"""Report repeated offline recording and recognizer/emitter costs separately."""
import argparse
import json
from pathlib import Path
import shutil
import subprocess
import sys
from generate_extension_wrappers import ROOT, validate
from run_tfm_probe import digest
from summarize_revision import describe, write_csv, write_json


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--campaigns', nargs='+', required=True, type=Path)
    parser.add_argument('--output', required=True, type=Path)
    parser.add_argument('--generation-repeats', type=int, default=30)
    args = parser.parse_args()
    if args.generation_repeats < 3:
        parser.error('At least three generation repetitions are required')
    groups, sources = [], {}
    for campaign in args.campaigns:
        campaign = campaign.resolve()
        meta = json.loads((campaign / 'manifest.json').read_text())
        if not meta['restored'] or set(meta['operations']) != set(range(7)) or len(meta['runs']) != 7 * meta['repeats']:
            raise ValueError('Incomplete seven-operation campaign')
        sources[str(campaign)] = digest(campaign / 'manifest.json')
        for repeat in range(1, meta['repeats'] + 1):
            group = {}
            for op in range(7):
                row = validate(campaign / ('repeat-%02d-op-%d' % (repeat, op)), op)
                group[op] = row['recording_seconds']
            groups.append(group)
    if len(groups) != 3:
        raise ValueError('This declared measurement requires three independently reset recordings per operation')
    output = args.output.resolve()
    output.mkdir(parents=True, exist_ok=False)
    rows = [dict(repetition=i, operation=op, seconds=g[op]) for i, g in enumerate(groups, 1) for op in range(7)]
    write_csv(output / 'recording_repetitions.csv', rows)
    stats = {str(op): describe(g[op] for g in groups) for op in range(7)}
    growth, additional, emission_samples = [], [], []
    profiles = [('mpu-%d' % count, list(range(count))) for count in range(1, 6)]
    profiles += [('adc', [5]), ('spi', [6]), ('all-seven', list(range(7)))]
    for label, operations in profiles:
        emission_times, hashes = [], set()
        for repeat in range(1, args.generation_repeats + 1):
            generated = output / ('%s-repeat-%d' % (label, repeat))
            result = subprocess.run([sys.executable, str(ROOT / 'tools/generate_extension_wrappers.py'),
                str(args.campaigns[0].resolve()), '--output', str(generated), '--operations',
                ','.join(map(str, operations))], stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                timeout=30)
            (output / ('%s-repeat-%d.log' % (label, repeat))).write_bytes(result.stdout)
            if result.returncode:
                raise RuntimeError('Repeated generation failed')
            metadata = json.loads((generated / 'generation.json').read_text())
            emission_times.append(metadata['generation_seconds'])
            emission_samples.append(dict(profile=label, repetition=repeat, seconds=metadata['generation_seconds']))
            hashes.add(digest(generated / 'generated_extensions.c'))
        if len(hashes) != 1:
            raise ValueError('Repeated emission changed generated code')
        record = describe(sum(g[op] for op in operations) for g in groups)
        emission = describe(emission_times)
        row = dict(profile=label, operations=len(operations), recording_mean_s=record['mean'], recording_sd_s=record['sample_sd'],
            recording_ci95_low_s=record['mean_ci95'][0], recording_ci95_high_s=record['mean_ci95'][1],
            emission_mean_s=emission['mean'], emission_sd_s=emission['sample_sd'],
            emission_ci95_low_s=emission['mean_ci95'][0], emission_ci95_high_s=emission['mean_ci95'][1],
            recording_repetitions=3, emission_repetitions=args.generation_repeats, identical_generated_source=True)
        (growth if label.startswith('mpu-') else additional).append(row)
    write_csv(output / 'growth_cost_repeated.csv', growth)
    write_csv(output / 'extension_cost_repeated.csv', additional)
    write_csv(output / 'emission_repetitions.csv', emission_samples)
    for source in (Path(__file__), ROOT / 'tools/generate_extension_wrappers.py',
                   ROOT / 'tools/generate_guarded_mpu.py', ROOT / 'tools/summarize_revision.py'):
        shutil.copy2(str(source), str(output / source.name))
    write_json(output / 'summary.json', dict(recordings=stats, growth=growth, additional_profiles=additional,
        source_campaigns=sources,
        analysis_sha256=digest(Path(__file__)),
        method='Three independently reset physical recordings per operation; generation repeated in %d fresh processes on the same validated inputs, with all samples retained. Recording is host wall time. Recognizer/emitter time brackets validation and source emission, excluding Python startup, compiler invocation and deployment.' % args.generation_repeats,
        limitation='Recording includes probe setup, image verification, snapshot transfer and instruction-level tracing. No symbolic exploration. Does not reproduce the historical Table 3 synthesis-time experiment.'))
    print('Repeated offline costs: ' + str(output))


if __name__ == '__main__':
    main()
