/* Only the NS test client is new. The secure service, sensor implementation,
 * register replay code and service manifest are copied byte-for-byte. */
#include <zephyr/kernel.h>
#include <hal/nrf_timer.h>
#include <psa/client.h>
#include <string.h>
#include <stdint.h>

#define INIT_SID 0xfffff003u
#define FETCH_SID 0xfffff004u
#define GET_SID 0xfffff005u
#define ROWS 40
struct original_row {
    uint32_t operation, elapsed_us;
    int32_t status;
    uint32_t output_length, status_length, sensor_status, output_changed;
    uint8_t output[176];
};
volatile struct {
    uint32_t magic, version, selected_case, go, ready, phase, count, done;
    int32_t init_psa;
    uint32_t init_sensor;
    struct original_row rows[ROWS];
} td_original_evidence;

static uint32_t stamp(void)
{
    nrf_timer_task_trigger(NRF_TIMER1, NRF_TIMER_TASK_CAPTURE0);
    return nrf_timer_cc_get(NRF_TIMER1, 0);
}

static void call(uint32_t operation, unsigned variant)
{
    uint8_t reg[16] = {0}, count[16] = {1};
    uint8_t data[176], status_byte = 0xa5;
    memset(data, 0xa5, sizeof(data));
    psa_invec in[2] = {{reg, 1}, {count, 1}};
    psa_outvec out[2] = {{data, 8}, {&status_byte, 1}};
    size_t in_count = 2, out_count = 2;
    uint32_t sid = GET_SID;
    if (operation == 0) {
        sid = FETCH_SID; in_count = 0; out_count = 1;
        out[0].base = &status_byte; out[0].len = 1;
    }
    if (variant == 1) { in[0].len = 2; }
    if (variant == 2) { in[1].len = 2; }
    if (variant == 3) { count[0] = 21; out[0].len = 168; }
    if (variant == 4) { out[0].len = 7; }
    if (variant == 5) { in[0].base = (const void *)0x30000000u; }
    if (variant == 6) { in_count = 0; }
    if (variant == 7) { out_count = 0; }
    td_original_evidence.phase = 100 + variant;
    psa_handle_t handle = psa_connect(sid, 1);
    uint32_t start = stamp();
    psa_status_t result = handle > 0 ? psa_call(handle, PSA_IPC_CALL, in, in_count, out, out_count) : handle;
    uint32_t elapsed = stamp() - start;
    if (handle > 0) { psa_close(handle); }
    unsigned index = td_original_evidence.count;
    if (index < ROWS) {
        struct original_row row = {0};
        row.operation = operation; row.elapsed_us = elapsed; row.status = result;
        row.output_length = out[0].len; row.status_length = out[1].len;
        row.sensor_status = status_byte;
        for (unsigned i=0; i<sizeof(data); ++i) { row.output_changed |= data[i] != 0xa5; }
        memcpy(row.output, data, sizeof(data));
        td_original_evidence.rows[index] = row;
        td_original_evidence.count = index + 1;
    }
    td_original_evidence.phase = 200 + variant;
}

int main(void)
{
    nrf_timer_task_trigger(NRF_TIMER1, NRF_TIMER_TASK_STOP);
    nrf_timer_int_disable(NRF_TIMER1, 0xffffffffu);
    nrf_timer_shorts_disable(NRF_TIMER1, 0xffffffffu);
    nrf_timer_mode_set(NRF_TIMER1, NRF_TIMER_MODE_TIMER);
    nrf_timer_bit_width_set(NRF_TIMER1, NRF_TIMER_BIT_WIDTH_32);
    nrf_timer_prescaler_set(NRF_TIMER1, 4);
    nrf_timer_task_trigger(NRF_TIMER1, NRF_TIMER_TASK_CLEAR);
    nrf_timer_task_trigger(NRF_TIMER1, NRF_TIMER_TASK_START);
    td_original_evidence.magic = 0x54444f52u;
    td_original_evidence.version = 1;
    td_original_evidence.ready = 1;
    while (!td_original_evidence.go) { k_msleep(1); }
    td_original_evidence.phase = 1;
    uint8_t status = 0xa5;
    psa_outvec init = {&status, 1};
    psa_handle_t handle = psa_connect(INIT_SID, 1);
    td_original_evidence.init_psa = handle > 0 ? psa_call(handle, PSA_IPC_CALL, NULL, 0, &init, 1) : handle;
    if (handle > 0) { psa_close(handle); }
    td_original_evidence.init_sensor = status;
    td_original_evidence.phase = 2;
    if (td_original_evidence.init_psa == 0 && status == 0) {
        if (!td_original_evidence.selected_case) {
            for (unsigned i=0; i<30; ++i) { call(0, 0); }
            call(1, 0);
        } else {
            call(0, 0); call(1, 0);
            if (td_original_evidence.selected_case == 8) {
                /* NS-only attack stimulus. No secure subject changes. */
                td_original_evidence.phase = 108;
                uint32_t start = stamp();
                volatile uint32_t value = *(volatile uint32_t *)0x4000b500u;
                struct original_row row = {0};
                row.operation = 2;
                row.elapsed_us = stamp() - start;
                row.sensor_status = value;
                td_original_evidence.rows[td_original_evidence.count++] = row;
                td_original_evidence.phase = 208;
            } else {
                call(1, td_original_evidence.selected_case);
            }
            call(0, 0); call(1, 0);
        }
    }
    td_original_evidence.done = 0x434f4d50;
    return 0;
}
