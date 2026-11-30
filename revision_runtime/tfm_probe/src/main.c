#include <zephyr/kernel.h>
#include <psa/client.h>
#include <string.h>
#include <hal/nrf_timer.h>
#include "protocol.h"
#ifdef TD_POINTER_PROBE
#include "pointer_probe.h"
#endif

static psa_handle_t handle;
static unsigned failed;
volatile struct {
    uint32_t magic, version, clock_hz, call_count, bad_count, failures, completed;
    uint32_t calls[109][14];
    uint32_t bad[8][4];
} td_probe_evidence;
#ifdef TD_MPU_SAMPLE_PROBE
volatile uint8_t td_sample_payloads[109][16];
static uint32_t writes_before_quarantine;
#endif

static uint32_t timestamp(void)
{
    nrf_timer_task_trigger(NRF_TIMER1_NS, NRF_TIMER_TASK_CAPTURE0);
    return nrf_timer_cc_get(NRF_TIMER1_NS, 0);
}

static void timer_init(void)
{
    nrf_timer_task_trigger(NRF_TIMER1_NS, NRF_TIMER_TASK_STOP);
    nrf_timer_int_disable(NRF_TIMER1_NS, 0xffffffffu);
    nrf_timer_shorts_disable(NRF_TIMER1_NS, 0xffffffffu);
    nrf_timer_mode_set(NRF_TIMER1_NS, NRF_TIMER_MODE_TIMER);
    nrf_timer_bit_width_set(NRF_TIMER1_NS, NRF_TIMER_BIT_WIDTH_32);
    nrf_timer_prescaler_set(NRF_TIMER1_NS, 4);
    nrf_timer_task_trigger(NRF_TIMER1_NS, NRF_TIMER_TASK_CLEAR);
    nrf_timer_task_trigger(NRF_TIMER1_NS, NRF_TIMER_TASK_START);
}

static struct td_reply call(uint32_t command, unsigned iteration)
{
    struct td_reply reply;
    memset(&reply, 0, sizeof(reply));
    psa_invec input = {&command, sizeof(command)};
    psa_outvec output = {&reply, sizeof(reply)};
    uint32_t start = timestamp();
    psa_status_t status = psa_call(handle, PSA_IPC_CALL, &input, 1, &output, 1);
    uint32_t elapsed = timestamp() - start;
    uint32_t values[14] = {command, iteration, (uint32_t)status, (uint32_t)reply.result,
        reply.polls, reply.error_source, reply.tx_amount, reply.rx_amount, reply.stop_ack,
        reply.quarantined, reply.bytes[0], reply.accepted_requests, reply.total_mmio_writes, elapsed};
    if (td_probe_evidence.call_count < 109) {
#ifdef TD_MPU_SAMPLE_PROBE
        for (unsigned i = 0; i < 16; ++i) {
            td_sample_payloads[td_probe_evidence.call_count][i] = reply.bytes[i];
        }
#endif
        for (unsigned i = 0; i < 14; ++i) {
            td_probe_evidence.calls[td_probe_evidence.call_count][i] = values[i];
        }
        ++td_probe_evidence.call_count;
    } else {
        ++failed;
    }
    printk("TD_CALL,%u,%u,%d,%d,%u,%u,%u,%u,%u,%u,%u,%u,%u,%u\n",
           command, iteration, status, reply.result, reply.polls, reply.error_source,
           reply.tx_amount, reply.rx_amount, reply.stop_ack, reply.quarantined,
           reply.bytes[0], reply.accepted_requests, reply.total_mmio_writes, elapsed);
    /* Pace UART telemetry after the timed interval; this is not a throughput run. */
    k_msleep(5);
    if (status != PSA_SUCCESS) {
        ++failed;
    }
#ifdef TD_MPU_SAMPLE_PROBE
    unsigned no_output = 1;
    for (unsigned i = 0; i < sizeof(reply.bytes); ++i) {
        no_output &= reply.bytes[i] == 0;
    }
    if (command == TD_READ_68 && iteration < 30) {
        failed += !(reply.result == 0 && reply.error_source == 0 && reply.tx_amount == 1
                    && reply.rx_amount == 14 && reply.stop_ack == 1 && !reply.quarantined);
    } else if (command == TD_READ_69 || command == TD_READ_77) {
        failed += !(reply.result == -5 && reply.error_source == 2 && no_output
                    && reply.stop_ack == 1 && !reply.quarantined);
    } else if (command == TD_DISABLE_TEST) {
        failed += !(reply.result == -110 && no_output && !reply.stop_ack && reply.quarantined);
        writes_before_quarantine = reply.total_mmio_writes;
    } else if (command == TD_READ_68 && iteration == 31) {
        failed += !(reply.result == -16 && no_output && reply.quarantined && !reply.polls
                    && reply.total_mmio_writes == writes_before_quarantine);
    } else if (command == TD_PING) {
        failed += !(reply.result == 0 && reply.bytes[0] == 0x68 && !(reply.bytes[1] & 0x40u));
    }
#endif
    return reply;
}

static void malformed(unsigned kind)
{
    uint32_t request[2] = {TD_READ_68, 0};
    uint8_t raw_output[sizeof(struct td_reply) + 4];
    psa_invec input[2] = {{request, sizeof(request[0])}, {&request[1], sizeof(request[1])}};
    psa_outvec output = {raw_output, sizeof(struct td_reply)};
    unsigned input_count = 1;
    switch (kind) {
    case 0: input[0].len = 0; break;
    case 1: input[0].len = 1; break;
    case 2: input[0].len = 8; break;
    case 3: output.len = 1; break;
    case 4: output.len = sizeof(raw_output); break;
    case 5: input_count = 2; break;
    case 6: request[0] = 0xffffffffu; break;
    case 7: input_count = 2; input[1].base = request; break;
    }
    memset(raw_output, 0xa5, sizeof(raw_output));
    struct td_reply before = call(TD_PING, kind);
    psa_status_t result = psa_call(handle, PSA_IPC_CALL, input, input_count, &output, 1);
    struct td_reply after = call(TD_PING, kind);
    unsigned unchanged = 1;
    for (unsigned i = 0; i < sizeof(raw_output); ++i) {
        unchanged &= raw_output[i] == 0xa5;
    }
    psa_status_t expected = kind == 6 ? PSA_ERROR_NOT_PERMITTED :
                            kind == 7 ? PSA_ERROR_PROGRAMMER_ERROR : PSA_ERROR_INVALID_ARGUMENT;
    unsigned passed = result == expected
        && unchanged && before.total_mmio_writes == after.total_mmio_writes
        && after.accepted_requests == before.accepted_requests + 1;
    printk("TD_BAD,%u,%d,%u,%u\n", kind, result, unchanged, passed);
    td_probe_evidence.bad[kind][0] = kind;
    td_probe_evidence.bad[kind][1] = (uint32_t)result;
    td_probe_evidence.bad[kind][2] = unchanged;
    td_probe_evidence.bad[kind][3] = passed;
    ++td_probe_evidence.bad_count;
    k_msleep(5);
    failed += !passed;
}

int main(void)
{
    timer_init();
    td_probe_evidence.magic = 0x54445256;
    td_probe_evidence.version = 1;
    td_probe_evidence.clock_hz = NRF_TIMER_BASE_FREQUENCY_GET(NRF_TIMER1_NS) / 16;
    printk("TD_BEGIN,test_only=1,secure_boot_tested=0,clock_hz=%u,timer=TIMER1,inter_call_delay_ms=5\n",
           (uint32_t)(NRF_TIMER_BASE_FREQUENCY_GET(NRF_TIMER1_NS) / 16));
    handle = psa_connect(TD_REVISION_SID, 1);
    if (handle <= 0) {
        printk("TD_CONNECT_FAILED,%d\n", handle);
        return 1;
    }
#ifdef TD_POINTER_PROBE
    failed += td_run_pointer_probe(handle);
#endif
    for (unsigned kind = 0; kind < 8; ++kind) {
        malformed(kind);
    }
    for (unsigned i = 0; i < 30; ++i) {
        call(TD_READ_68, i);
        call(TD_READ_69, i);
        call(TD_READ_77, i);
    }
    call(TD_DISABLE_TEST, 0);
    call(TD_READ_68, 31);
    call(TD_PING, 99);
    psa_close(handle);
    td_probe_evidence.failures = failed;
    td_probe_evidence.completed = 0x434f4d50;
    printk("TD_END,malformed_failures=%u\n", failed);
    printk("TD_NS_MMIO_PROBE_BEGIN,address=0x40009500\n");
    volatile uint32_t value = *(volatile uint32_t *)0x40009500u;
    printk("TD_NS_MMIO_PROBE_UNEXPECTED_READ,%u\n", value);
    return failed ? 1 : 0;
}
