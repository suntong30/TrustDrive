/* New NS observation client; secure implementation is unchanged. */
#include <zephyr/kernel.h>
#include <psa/client.h>
#include <stdint.h>
#include <string.h>
#include "mpu9x50.h"
#define INIT_SID 0x31100013u
#define READ_SID 0x31100014u
#define DATA_SIZE (2 * sizeof(mpu9x50_data_t))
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
