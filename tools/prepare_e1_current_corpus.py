#!/usr/bin/env python3
"""Rebuild available E1 subjects without requiring submission-version identity.

Copies archived implementation bytes unchanged; only build integration and the
nonsecure measurement client are new. Building is not physical validation.
"""
import hashlib
import json
from pathlib import Path
import re
import shutil

ROOT = Path(__file__).resolve().parents[1]
ARCHIVE = ROOT / 'revision_artifacts/original_source_audit_20261016/snapshot'
DEST = ROOT / 'revision_experiments/e1_current_corpus'
SUBJECTS = {
    'mpu9250': ('tfm_secure_mpu9250', 'mpu9x50', '2 * sizeof(mpu9x50_data_t)'),
    'mma845x': ('tfm_secure_mma545x', 'mma8x5x', 'sizeof(mma8x5x_data_t)'),
    'mpl3115a2': ('tfm_secure_mpl3115a2', 'mpl3115a2', 'sizeof(mpl3115a2_data_t)'),
    'mag3110': ('tfm_secure_mag3110', 'mag3110', 'sizeof(mag3110_data_t)'),
    'dht11': ('tfm_secure_dht', 'dht', 'sizeof(dht_data_t)'),
}

CLIENT = r'''/* New NS observation client; secure implementation is unchanged. */
#include <zephyr/kernel.h>
#include <psa/client.h>
#include <stdint.h>
#include <string.h>
#include "@DRIVER@.h"
#define INIT_SID @INIT@u
#define READ_SID @READ@u
#define DATA_SIZE (@DATA@)
volatile struct {
    uint32_t magic, version, ready, go, phase, done, data_size;
    int32_t init_psa, init_sensor, read_psa, read_sensor;
    uint32_t output_changed;
    uint8_t output[32];
} td_corpus_evidence;

int main(void)
{
    td_corpus_evidence.magic = 0x45314350u;
    td_corpus_evidence.version = 1;
    td_corpus_evidence.data_size = DATA_SIZE;
    td_corpus_evidence.ready = 1;
    while (!td_corpus_evidence.go) { k_msleep(1); }
    td_corpus_evidence.phase = 1;
    int32_t status = 0x5a5a5a5a;
    psa_outvec init = {&status, sizeof(status)};
    psa_handle_t h = psa_connect(INIT_SID, 1);
    td_corpus_evidence.init_psa = h > 0 ?
        psa_call(h, PSA_IPC_CALL, NULL, 0, &init, 1) : h;
    if (h > 0) { psa_close(h); }
    td_corpus_evidence.init_sensor = status;
    td_corpus_evidence.phase = 2;
    if (td_corpus_evidence.init_psa == 0 && status == 0) {
        uint8_t data[32];
        memset(data, 0xa5, sizeof(data));
        status = 0x5a5a5a5a;
        psa_outvec out[2] = {{&status, sizeof(status)}, {data, DATA_SIZE}};
        h = psa_connect(READ_SID, 1);
        td_corpus_evidence.phase = 3;
        td_corpus_evidence.read_psa = h > 0 ?
            psa_call(h, PSA_IPC_CALL, NULL, 0, out, 2) : h;
        if (h > 0) { psa_close(h); }
        td_corpus_evidence.read_sensor = status;
        for (unsigned i = 0; i < sizeof(data); ++i) {
            td_corpus_evidence.output_changed |= data[i] != 0xa5;
            td_corpus_evidence.output[i] = data[i];
        }
        td_corpus_evidence.phase = 4;
    }
    td_corpus_evidence.done = 0x434f4d50u;
    return 0;
}
'''


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    records = []
    for name, (project, driver, data_size) in SUBJECTS.items():
        out = DEST / name
        if out.exists():
            raise ValueError('Preserve previous preparation; already exists: ' + str(out))
        subject = out / 'subject'
        subject.mkdir(parents=True)
        original = ARCHIVE / 'tests/tfm_integration' / project / 'dummy_partition'
        copied = []

        def copy(source, dest):
            dest.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(str(source), str(dest))
            if digest(source) != digest(dest):
                raise ValueError('Source copy changed')
            copied.append(dict(original=str(source.relative_to(ROOT)),
                               copy=str(dest.relative_to(out)), sha256=digest(source)))

        for source in sorted(original.iterdir()):
            if source.suffix in ('.c', '.h') or source.name == 'tfm_dummy_partition.yaml':
                copy(source, subject / source.name)
        for source in sorted((ARCHIVE / 'replayer_template').iterdir()):
            if source.is_file() and source.suffix in ('.c', '.h'):
                copy(source, subject / 'replayer_template' / source.name)
        for source in sorted((ARCHIVE / 'include').iterdir()):
            if source.is_file():
                copy(source, subject / 'support' / source.name)
        app = out / 'app'
        shutil.copytree(str(ROOT / 'revision_experiments/original_mpu/app'), str(app))
        cmake = app / 'partition/CMakeLists.txt'
        text = cmake.read_text().replace('${SUBJECT}/mpu6050.c', '${SUBJECT}/' + driver + '.c')
        text = text.replace('${SUBJECT}/replayer_template)',
                            '${SUBJECT}/replayer_template ${SUBJECT}/support)')
        cmake.write_text(text)
        app_cmake = app / 'CMakeLists.txt'
        app_cmake.write_text(app_cmake.read_text().replace('unchanged_mpu_subject_probe',
            'e1_current_' + name) + '\ntarget_include_directories(app PRIVATE ../subject ../subject/replayer_template ../subject/support)\n')
        sids = re.findall(r'"sid":\s*"([^"]+)"', (subject / 'tfm_dummy_partition.yaml').read_text())
        if len(sids) != 2:
            raise ValueError('Unexpected service manifest')
        client = CLIENT.replace('@DRIVER@', driver).replace('@INIT@', sids[0])
        client = client.replace('@READ@', sids[1]).replace('@DATA@', data_size)
        (app / 'src/main.c').write_text(client)
        template = app / 'partition/tfm_manifest_list.yaml.in'
        template.write_text(template.read_text().replace('Unchanged existing MPU implementation',
            'Unchanged existing ' + name + ' implementation').replace('Original existing MPU service',
            'Existing ' + name + ' service'))
        record = dict(subject=name, archived_project=project,
                      evaluation_basis='User authorized current-source reconstruction; no submission-version identity prerequisite.',
                      implementation_files_copied_unchanged=copied,
                      new_files_role='Build integration and NS measurement client only.',
                      board='nrf5340dk/nrf5340/cpuapp/ns',
                      physical_validation='not yet collected for this newly built subject',
                      source_root=str(out.relative_to(ROOT)))
        (out / 'subject_identity.json').write_text(json.dumps(record, indent=2) + '\n')
        records.append(record)
        print(name, len(copied), 'unchanged implementation files', flush=True)
    (DEST / 'subjects.json').write_text(json.dumps(records, indent=2) + '\n')


if __name__ == '__main__':
    main()
