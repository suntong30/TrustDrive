#include <zephyr/kernel.h>
#include <hal/nrf_timer.h>
#include <psa/client.h>
#include <string.h>
#include "protocol.h"
#include "generated_extensions.h"

#define TD_REPEATS 30u
static const uint32_t operations[] = {TD_OPERATION_IDS};
struct td_row { uint32_t operation; int32_t result; uint32_t elapsed_us, length; uint8_t output[16]; };
volatile struct {
    uint32_t magic, version, clock_hz, planned, count, failures, completed;
    struct td_row rows[TD_OPERATION_COUNT * TD_REPEATS];
} td_extension_evidence;

static uint32_t timestamp(void)
{
    nrf_timer_task_trigger(NRF_TIMER1, NRF_TIMER_TASK_CAPTURE0);
    return nrf_timer_cc_get(NRF_TIMER1, 0);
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
    psa_handle_t handle = psa_connect(TD_EXTENSION_SID, 1);
    printk("TD_EXT_CONNECT,%d\n", handle);
    if (handle <= 0) { return 1; }
    td_extension_evidence.magic = 0x54444558;
    td_extension_evidence.version = 1;
    td_extension_evidence.clock_hz = NRF_TIMER_BASE_FREQUENCY_GET(NRF_TIMER1) / 16;
    td_extension_evidence.planned = TD_OPERATION_COUNT * TD_REPEATS;
    for (unsigned round = 0; round < TD_REPEATS; ++round) {
        for (unsigned j = 0; j < TD_OPERATION_COUNT; ++j) {
            uint32_t op = operations[j];
            struct td_extension_reply reply = {0};
            psa_invec input = {.base = &op, .len = sizeof(op)};
            psa_outvec output = {.base = &reply, .len = sizeof(reply)};
            uint32_t start = timestamp();
            psa_status_t status = psa_call(handle, PSA_IPC_CALL, &input, 1, &output, 1);
            uint32_t elapsed = timestamp() - start;
            unsigned i = td_extension_evidence.count;
            int rc = status ? status : reply.result;
            td_extension_evidence.rows[i].operation = op;
            td_extension_evidence.rows[i].result = rc;
            td_extension_evidence.rows[i].elapsed_us = elapsed;
            td_extension_evidence.rows[i].length = reply.length;
            for (unsigned k = 0; k < 16; ++k) {
                td_extension_evidence.rows[i].output[k] = reply.output[k];
            }
            ++td_extension_evidence.count;
            int bad = rc != 0 || output.len != sizeof(reply);
            if (op == 1) { bad |= reply.output[0] != 0x68; }
            if (op == 5) {
                int16_t raw;
                memcpy(&raw, reply.output, 2);
                bad |= raw < 0 || raw > 4095;
            }
            if (op == 6) {
                bad |= reply.output[1] != 0xc2 || reply.output[2] != 0x28 || reply.output[3] != 0x17;
            }
            td_extension_evidence.failures += bad;
            printk("TD_EXT_CALL,%u,%u,%d,%u,%u,%02x%02x%02x%02x\n", round, op, rc,
                elapsed, reply.length, reply.output[0], reply.output[1], reply.output[2], reply.output[3]);
            k_msleep(5);
        }
    }
    td_extension_evidence.completed = 0x434f4d50;
    printk("TD_EXT_END,count=%u,failures=%u\n", td_extension_evidence.count,
        td_extension_evidence.failures);
    psa_close(handle);
    return td_extension_evidence.failures ? 1 : 0;
}
