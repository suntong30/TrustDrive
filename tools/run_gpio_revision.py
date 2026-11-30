#!/usr/bin/env python3
"""Run GPIO recorder cases sequentially; board must already contain the GPIO ELF."""
import argparse
import fcntl
import json
import os
from pathlib import Path
import signal
import subprocess
import sys
import time

ROOT = Path(__file__).resolve().parents[1]
PROJECT = ROOT / 'proj/nrf5340dk/gpio_led_blinky_trustdrive'


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--repeat', type=int, default=3)
    parser.add_argument('--cases', nargs='+', choices=['normal', 'unsupported_flags'],
                        default=['normal', 'unsupported_flags'])
    args = parser.parse_args()
    if args.repeat < 1:
        parser.error('--repeat must be positive')
    session = time.strftime('%Y%m%dT%H%M%SZ', time.gmtime())
    out = ROOT / 'revision_artifacts/runs' / session
    out.mkdir(parents=True, exist_ok=False)
    results = []
    with open('/tmp/trustdrive-revision-board.lock', 'w') as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        for case in args.cases:
            for repeat in range(args.repeat):
                directory = out / ('%s-%02d' % (case, repeat + 1))
                directory.mkdir()
                env = dict(os.environ, TRUSTDRIVE_EDGE_TRACE='1',
                           TRUSTDRIVE_OUT_DIR=str(directory),
                           TRUSTDRIVE_QEMU_WAIT_S='60', LAELAPS_PLACEMENT_MODE='trustdrive',
                           TRUSTDRIVE_POLICY_PY=str(PROJECT / 'placement_policy.py'))
                env.pop('TRUSTDRIVE_GPIO_CONFIG_FLAGS', None)
                if case == 'unsupported_flags':
                    env['TRUSTDRIVE_GPIO_CONFIG_FLAGS'] = '0x60004'
                begin = time.monotonic()
                with (directory / 'console.log').open('w') as console:
                    child = subprocess.Popen([sys.executable, './driver.py'], cwd=str(PROJECT),
                                             env=env, stdout=console, stderr=subprocess.STDOUT,
                                             start_new_session=True)
                    try:
                        code = child.wait(timeout=150)
                    except (subprocess.TimeoutExpired, KeyboardInterrupt):
                        os.killpg(child.pid, signal.SIGTERM)
                        try:
                            child.wait(timeout=5)
                        except subprocess.TimeoutExpired:
                            os.killpg(child.pid, signal.SIGKILL)
                            child.wait()
                        raise
                record = {'case': case, 'repeat': repeat + 1, 'exit_code': code,
                          'host_elapsed_s': time.monotonic() - begin, 'directory': str(directory)}
                results.append(record)
                (out / 'results.json').write_text(json.dumps(results, indent=2) + '\n')
                print(json.dumps(record), flush=True)
                if code:
                    return code
    return 0


if __name__ == '__main__':
    sys.exit(main())
