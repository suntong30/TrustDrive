#!/usr/bin/env python3
"""Run the predeclared extra NRFX histories serially, with per-campaign restore."""
import json
from pathlib import Path
import subprocess
import sys
import time

from gpio_campaign import ROOT, save_json
from trustdrive_edge_coverage import sha256


def main():
    output = ROOT / 'revision_artifacts/gpio_history_suite' / time.strftime('%Y%m%dT%H%M%SZ', time.gmtime())
    output.mkdir(parents=True, exist_ok=False)
    recipes = ('task_output', 'input_handler', 'input_handler_shared')
    commands = [[sys.executable, 'tools/gpio_campaign.py', '--preparation', recipe,
                 '--repeat', '3', '--cases', 'drive_004', 'input', 'disconnected'] for recipe in recipes]
    save_json(output / 'plan.json', {
        'commands': commands, 'paired_attempts_per_recipe': 9, 'total_planned_pairs': 27,
        'selection': 'Invalid drive encoding, direction change, and disconnect under each prior NRFX state.',
        'runtime_not_tested': True,
        'audit_rules_sha256_before_suite': sha256(ROOT / 'revision_artifacts/gpio_contract_audit_rules.json'),
        'runner_sha256': sha256(Path(__file__))})
    results = []
    for recipe, command in zip(recipes, commands):
        print('Starting ' + recipe, flush=True)
        with (output / (recipe + '.log')).open('w') as log:
            result = subprocess.run(command, cwd=str(ROOT), stdout=log, stderr=subprocess.STDOUT)
        results.append({'preparation': recipe, 'exit_code': result.returncode})
        save_json(output / 'results.json', {'campaigns': results})
        print(json.dumps(results[-1]), flush=True)
        if result.returncode:
            print('Stopped after incomplete/failed campaign; inspect its retained evidence.', flush=True)
            return 1
    print('Suite evidence: ' + str(output), flush=True)
    return 0


if __name__ == '__main__':
    raise SystemExit(main())
