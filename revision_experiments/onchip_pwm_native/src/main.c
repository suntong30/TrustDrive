/* Experiment fixture. The Zephyr PWM driver and TrustDrive recorder are unchanged.
 * PWM0 uses the DK's existing LED1/P0.28 output. Its digital input buffer observes
 * the pad, independently of the programmed compare value. No DAC/voltage-accuracy
 * claim is made. All timestamps below are hardware TIMER1 ticks (16 MHz).
 */
#include <zephyr/kernel.h>
#include <zephyr/device.h>
#include <zephyr/drivers/pwm.h>
#include <hal/nrf_gpio.h>
#include <hal/nrf_timer.h>
#include <string.h>

#define TD_CASES 7u
#define TD_ROUNDS 30u
#define TD_EDGES 24u
#define TD_PIN 28u
#define TD_PERIOD 16000u
#define TD_OBSERVE_TICKS (16u * 8000u)

static const struct device *const pwm = DEVICE_DT_GET(DT_NODELABEL(pwm0));
uint8_t td_output[4];
uint32_t td_output_length = 4;

struct td_pwm_row {
    uint32_t operation, round;
    int32_t result;
    uint32_t api_ticks, initial_level, edge_count, observed_ticks;
    uint32_t stopped_before, stopped_after, sequence_end;
    uint32_t edges[TD_EDGES];
};
volatile struct {
    uint32_t magic, version, tick_hz, planned, count, failures, completed, setup;
    struct td_pwm_row rows[TD_CASES * TD_ROUNDS];
} td_pwm_evidence;

static uint32_t timestamp(void)
{
    nrf_timer_task_trigger(NRF_TIMER1, NRF_TIMER_TASK_CAPTURE0);
    return nrf_timer_cc_get(NRF_TIMER1, 0);
}

static uint32_t level(void)
{
    return (NRF_P0->IN >> TD_PIN) & 1u;
}

__attribute__((noinline)) int td_transaction(uint32_t operation)
{
    static const uint32_t pulses[5] = {0, 4000, 8000, 12000, 16000};
    int rc;
    td_output_length = sizeof(rc);
    if (operation < 5) {
        rc = pwm_set_cycles(pwm, 0, TD_PERIOD, pulses[operation], PWM_POLARITY_NORMAL);
    } else if (operation == 5) {
        rc = pwm_set_cycles(pwm, 4, TD_PERIOD, 4000, PWM_POLARITY_NORMAL);
    } else if (operation == 6) {
        rc = pwm_set_cycles(pwm, 0, 16000000u, 8000000u, PWM_POLARITY_NORMAL);
    } else {
        rc = -EINVAL;
    }
    memcpy(td_output, &rc, sizeof(rc));
    return rc;
}

/* Reused by the ordinary native benchmark and by the post-recording oracle.
 * A debugger may call this function after a capture; it reads the actual pad
 * and timer only, and never starts or updates PWM output. */
__attribute__((noinline)) void td_measure_output(volatile struct td_pwm_row *row)
{
    uint32_t last = level();
    row->initial_level = last;
    uint32_t begin = timestamp(), elapsed;
    do {
        uint32_t current = level();
        elapsed = timestamp() - begin;
        if (current != last) {
            if (row->edge_count < TD_EDGES) {
                row->edges[row->edge_count] = elapsed;
            }
            ++row->edge_count;
            last = current;
        }
    } while (elapsed < TD_OBSERVE_TICKS);
    row->observed_ticks = elapsed;
    row->stopped_after = NRF_PWM0->EVENTS_STOPPED;
    row->sequence_end = NRF_PWM0->EVENTS_SEQEND[0];
}

int main(void)
{
    nrf_timer_task_trigger(NRF_TIMER1, NRF_TIMER_TASK_STOP);
    nrf_timer_int_disable(NRF_TIMER1, 0xffffffffu);
    nrf_timer_shorts_disable(NRF_TIMER1, 0xffffffffu);
    nrf_timer_mode_set(NRF_TIMER1, NRF_TIMER_MODE_TIMER);
    nrf_timer_bit_width_set(NRF_TIMER1, NRF_TIMER_BIT_WIDTH_32);
    nrf_timer_prescaler_set(NRF_TIMER1, 0);
    nrf_timer_task_trigger(NRF_TIMER1, NRF_TIMER_TASK_CLEAR);
    nrf_timer_task_trigger(NRF_TIMER1, NRF_TIMER_TASK_START);
    td_pwm_evidence.magic = 0x54445057;
    td_pwm_evidence.version = 1;
    td_pwm_evidence.tick_hz = NRF_TIMER_BASE_FREQUENCY_GET(NRF_TIMER1);
    td_pwm_evidence.planned = TD_CASES * TD_ROUNDS;
    if (!device_is_ready(pwm)) {
        td_pwm_evidence.setup = 1;
        td_pwm_evidence.completed = 0x434f4d50;
        return 1;
    }
    /* Retain the PWM pin assignment/output configuration, connecting only the
     * GPIO input buffer for pad observation. OUT register is not our oracle. */
    NRF_P0->PIN_CNF[TD_PIN] &= ~GPIO_PIN_CNF_INPUT_Msk;
    for (uint32_t round = 0; round < TD_ROUNDS; ++round) {
        for (uint32_t op = 0; op < TD_CASES; ++op) {
            volatile struct td_pwm_row *row = &td_pwm_evidence.rows[td_pwm_evidence.count];
            row->operation = op;
            row->round = round;
            row->stopped_before = NRF_PWM0->EVENTS_STOPPED;
            uint32_t start = timestamp();
            row->result = td_transaction(op);
            row->api_ticks = timestamp() - start;
            td_measure_output(row);
            td_pwm_evidence.failures += row->result != (op < 5 ? 0 : -EINVAL);
            ++td_pwm_evidence.count;
        }
        printk("TD_PWM_ROUND,%u,count=%u,failures=%u\n", round,
               td_pwm_evidence.count, td_pwm_evidence.failures);
    }
    /* Exit with PWM stopped and the existing LED pin low. */
    (void)pwm_set_cycles(pwm, 0, TD_PERIOD, 0, PWM_POLARITY_NORMAL);
    k_busy_wait(2000);
    td_pwm_evidence.completed = 0x434f4d50;
    printk("TD_PWM_END,count=%u,failures=%u\n", td_pwm_evidence.count,
           td_pwm_evidence.failures);
    return td_pwm_evidence.failures ? 1 : 0;
}
