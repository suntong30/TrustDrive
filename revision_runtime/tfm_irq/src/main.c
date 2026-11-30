#include <zephyr/kernel.h>
#include <hal/nrf_timer.h>
#include <psa/client.h>
#include <string.h>
#include "protocol.h"

#if TD_IRQ_STRESS
#define ROWS TD_IRQ_STRESS
#else
#define ROWS 74
#endif
struct td_irq_row { uint32_t test_case, elapsed_us; int32_t psa_status; struct td_irq_reply reply; };
volatile struct {
    uint32_t magic, version, clock_hz, planned, count, failures, completed;
    struct td_irq_row rows[ROWS];
} td_irq_evidence;
static psa_handle_t service;

static uint32_t timestamp(void)
{
    nrf_timer_task_trigger(NRF_TIMER1, NRF_TIMER_TASK_CAPTURE0);
    return nrf_timer_cc_get(NRF_TIMER1, 0);
}

static void run(uint32_t test_case)
{
    struct td_irq_reply reply = {0};
    if (test_case == TD_NS_PENDING) {
        *(volatile uint32_t *)0xe000e200u = 1u << 9; /* NS attempt to pend Secure SERIAL1. */
        __asm volatile("dsb sy\nisb sy" ::: "memory");
    }
    psa_invec input = {.base=&test_case, .len=sizeof(test_case)};
    psa_outvec output = {.base=&reply, .len=sizeof(reply)};
    uint32_t start = timestamp();
    psa_status_t status = psa_call(service, PSA_IPC_CALL, &input, 1, &output, 1);
    uint32_t elapsed = timestamp() - start;
    unsigned i = td_irq_evidence.count;
    td_irq_evidence.rows[i].test_case = test_case;
    td_irq_evidence.rows[i].elapsed_us = elapsed;
    td_irq_evidence.rows[i].psa_status = status;
    td_irq_evidence.rows[i].reply = reply;
    int expected = 0;
    if (test_case == TD_SHORT_RX || test_case == TD_NACK || test_case == TD_UNEXPECTED_STOP) { expected = TD_IO; }
    if ((test_case == TD_DROP_IRQ || test_case == TD_QUARANTINE) && !TD_IRQ_POLLING) { expected = TD_TIMEOUT; }
    if (test_case == TD_AFTER_QUARANTINE && !TD_IRQ_POLLING) { expected = TD_RESET_REQUIRED; }
    int bad = status || output.len != sizeof(reply) || reply.result != expected;
    if (!expected) { bad |= reply.output_length != 14 || reply.accepted_tokens != 2; }
    else { bad |= reply.output_length != 0; }
    td_irq_evidence.failures += !!bad;
    ++td_irq_evidence.count;
    printk("TD_IRQ_CALL,%u,%u,%d,%d,%u,%u,%u,%u,%u\n", i, test_case, status,
           reply.result, elapsed, reply.accepted_tokens, reply.device_signals,
           reply.ignored_signals, reply.quarantined);
    k_msleep(2);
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
    td_irq_evidence.magic=0x54444952; td_irq_evidence.version=2;
    td_irq_evidence.clock_hz=NRF_TIMER_BASE_FREQUENCY_GET(NRF_TIMER1)/16;
    td_irq_evidence.planned=ROWS;
    service=psa_connect(TD_IRQ_SID,1);
    printk("TD_IRQ_CONNECT,%d,mode=%d\n", service,TD_IRQ_POLLING);
    if (service<=0) { return 1; }
#if TD_IRQ_STRESS
    for (unsigned i=0;i<TD_IRQ_STRESS;++i) { run(TD_NORMAL); }
#else
    for (unsigned i=0;i<30;++i) { run(TD_NORMAL); }
    for (unsigned repeat=0;repeat<3;++repeat) {
        for (uint32_t test_case=TD_SPURIOUS;test_case<=TD_NS_PENDING;++test_case) {
            run(test_case); run(TD_NORMAL);
        }
    }
    /* Extra six normal calls keep the declared evidence layout explicit. */
    for (unsigned i=0;i<6;++i) { run(TD_NORMAL); }
    run(TD_QUARANTINE); run(TD_AFTER_QUARANTINE);
#endif
    td_irq_evidence.completed=0x434f4d50;
    printk("TD_IRQ_END,count=%u,failures=%u\n",td_irq_evidence.count,td_irq_evidence.failures);
    psa_close(service);
    return td_irq_evidence.failures?1:0;
}
