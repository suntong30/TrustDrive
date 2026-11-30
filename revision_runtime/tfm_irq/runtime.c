/* New revision backend. Normal tokens are emitted from the physical capture;
 * timeout, abort, error and test-injection policy below is supplied code.
 */
#include <string.h>
#include "psa/service.h"
#include "psa_manifest/tfm_irq_partition.h"
#include "generated_mpu_irq.h"
#include "bounded_i2c.h"
#include "runtime.h"

#define TWIM 0x50009000u
#define TIMER 0x5000f000u
#define DEVBIT (1u << 9)
#define TIMERBIT (1u << 15)
#define IRQ_SIGNALS (TD_TWIM_SIGNAL | TD_DEADLINE_SIGNAL)
#define DEADLINE_US 5000u
static uint8_t tx[4] __attribute__((aligned(4)));
static uint8_t rx[16] __attribute__((aligned(4)));
static struct td_irq_reply *current;
static uint32_t unsolicited;
static int quarantine = 1;

static uint32_t read32(uint32_t address)
{
    uint32_t value = *(volatile uint32_t *)(uintptr_t)address;
    __asm volatile("dmb sy" ::: "memory");
    return value;
}

static void write32(uint32_t address, uint32_t value)
{
    if (current) { ++current->mmio_writes; }
    __asm volatile("dmb sy" ::: "memory");
    *(volatile uint32_t *)(uintptr_t)address = value;
}

uint32_t td_mmio_read(uint32_t offset) { return read32(TWIM + offset); }
void td_mmio_write(uint32_t offset, uint32_t value) { write32(TWIM + offset, value); }
void td_i2c_configure_pins(void)
{
    write32(0x50842a08u, 0x60c);
    write32(0x50842a0cu, 0x60c);
}

static void clear_events(void)
{
    static const uint32_t events[] = {0x104, 0x124, 0x148, 0x15c, 0x160};
    for (unsigned i = 0; i < sizeof(events) / sizeof(events[0]); ++i) {
        write32(TWIM + events[i], 0);
    }
    write32(TWIM + 0x4c4, 7);
}

static uint32_t now(void)
{
    write32(TIMER + 0x44, 1); /* CAPTURE1 */
    return read32(TIMER + 0x544);
}

static void drain(void)
{
    psa_signal_t signals = psa_wait(IRQ_SIGNALS, PSA_POLL);
    if (signals & TD_TWIM_SIGNAL) { psa_eoi(TD_TWIM_SIGNAL); }
    if (signals & TD_DEADLINE_SIGNAL) { psa_eoi(TD_DEADLINE_SIGNAL); }
}

static void cancel_deadline(void)
{
    write32(TIMER + 0x308, 1u << 16);
    write32(TIMER + 0x140, 0);
    write32(0xe000e280u, TIMERBIT);
}

static void arm_deadline(void)
{
    cancel_deadline();
    write32(TIMER + 0x540, now() + DEADLINE_US);
    if (!TD_IRQ_POLLING) { write32(TIMER + 0x304, 1u << 16); }
}

void td_irq_idle_signals(uint32_t signals)
{
    if (signals & TD_TWIM_SIGNAL) {
        write32(TWIM + 0x308, 0xffffffffu);
        clear_events();
        ++unsolicited;
        psa_eoi(TD_TWIM_SIGNAL);
    }
    if (signals & TD_DEADLINE_SIGNAL) {
        cancel_deadline();
        ++unsolicited;
        psa_eoi(TD_DEADLINE_SIGNAL);
    }
}

int td_irq_runtime_init(void)
{
    td_i2c_init_after_reset();
    uint8_t identity = 0, power = 0;
    int rc = td_i2c_read_register(0x68, 0x75, &identity, 1);
    if (!rc) { rc = td_i2c_read_register(0x68, 0x6b, &power, 1); }
    if (rc || identity != 0x68 || (power & 0x40)) { return TD_IO; }
    write32(TIMER + 4, 1);
    write32(TIMER + 0x308, 0xffffffffu);
    write32(TIMER + 0x200, 0);
    write32(TIMER + 0x504, 0);
    write32(TIMER + 0x508, 3);
    write32(TIMER + 0x510, 4); /* 1 MHz */
    write32(TIMER + 0xc, 1);
    write32(TIMER, 1);
    clear_events();
    write32(0xe000e280u, DEVBIT | TIMERBIT);
    if (!TD_IRQ_POLLING) {
        psa_irq_enable(TD_TWIM_SIGNAL);
        psa_irq_enable(TD_DEADLINE_SIGNAL);
    }
    quarantine = 0;
    return 0;
}

static int abort_transfer(int error, uint32_t test_case)
{
    write32(TWIM + 0x308, 0xffffffffu);
    cancel_deadline();
    write32(TWIM + 0x200, 0);
    if (!current->stop_seen && !read32(TWIM + 0x104)) {
        write32(TWIM + 0x20, 1);
        if (test_case != TD_QUARANTINE) { write32(TWIM + 0x14, 1); }
        uint32_t start = now();
        while (!read32(TWIM + 0x104) && (uint32_t)(now() - start) < DEADLINE_US) {}
    }
    current->stop_seen |= !!read32(TWIM + 0x104);
    if (!current->stop_seen) {
        quarantine = 1;
        current->quarantined = 1;
        write32(TWIM + 0x500, 0);
    } else {
        clear_events();
    }
    write32(0xe000e280u, DEVBIT | TIMERBIT);
    drain();
    if (!TD_IRQ_POLLING && !quarantine) { psa_irq_enable(TD_TWIM_SIGNAL); }
    return error;
}

static int wait_phase(const struct td_mpu_token *token)
{
    for (;;) {
        psa_signal_t signals = TD_TWIM_SIGNAL;
        if (!TD_IRQ_POLLING) {
            signals = psa_wait(IRQ_SIGNALS, PSA_BLOCK);
            if (signals & TD_TWIM_SIGNAL) { ++current->device_signals; }
            if (signals & TD_DEADLINE_SIGNAL) { ++current->timer_signals; }
        }
        if ((signals & TD_DEADLINE_SIGNAL) || (TD_IRQ_POLLING && read32(TIMER + 0x140))) {
            current->status_at_timeout = read32(TWIM + token->event_offset);
            cancel_deadline();
            if (!TD_IRQ_POLLING && (signals & TD_DEADLINE_SIGNAL)) { psa_eoi(TD_DEADLINE_SIGNAL); }
            if (!TD_IRQ_POLLING && (signals & TD_TWIM_SIGNAL)) { psa_eoi(TD_TWIM_SIGNAL); }
            return TD_TIMEOUT;
        }
        uint32_t error = read32(TWIM + 0x124);
        uint32_t expected = read32(TWIM + token->event_offset);
        uint32_t other_offset = token->event_offset == 0x148 ? 0x104 : 0x148;
        uint32_t other = read32(TWIM + other_offset);
        int result = 1;
        if (error || other) {
            if (other) { current->unexpected_event = other_offset; }
            current->error_source = read32(TWIM + 0x4c4);
            write32(TWIM + 0x124, 0);
            result = TD_IO;
        } else if (expected) {
            write32(TWIM + token->clear_offset, 0);
            ++current->ack_writes;
            uint32_t count = read32(TWIM + (token->trigger_offset == 8 ? 0x54c : 0x53c));
            if (token->trigger_offset == 8) { current->tx_amount = count; }
            else { current->rx_amount = count; current->stop_seen = 1; }
            result = count == token->expected_count ? 0 : TD_IO;
            if (!result) { ++current->accepted_tokens; }
        } else if (!TD_IRQ_POLLING) {
            ++current->ignored_signals;
            if (current->ignored_signals > 8) { result = TD_IO; }
        }
        if (!TD_IRQ_POLLING && (signals & TD_TWIM_SIGNAL)) { psa_eoi(TD_TWIM_SIGNAL); }
        if (result != 1) { return result; }
    }
}

void td_irq_run(uint32_t test_case, struct td_irq_reply *reply)
{
    memset(reply, 0, sizeof(*reply));
    reply->mode = TD_IRQ_POLLING;
    current = reply;
    reply->ignored_signals = unsolicited;
    unsolicited = 0;
    if (quarantine) {
        reply->quarantined = 1;
        reply->result = TD_RESET_REQUIRED;
        current = 0;
        return;
    }
    memset(reply->output, 0xa5, sizeof(reply->output));
    tx[0] = TD_MPU_REG;
    for (unsigned phase = 0; phase < 2; ++phase) {
        const struct td_mpu_token *token = &td_mpu_tokens[phase];
        write32(TWIM + 0x308, 0xffffffffu);
        cancel_deadline();
        clear_events();
        write32(0xe000e280u, DEVBIT | TIMERBIT);
        drain();
        write32(TWIM + 0x588, test_case == TD_NACK ? 0x69 : 0x68);
        write32(TWIM + 0x550, 0);
        write32(TWIM + 0x540, 0);
        write32(TWIM + (phase ? 0x534 : 0x544), (uint32_t)(uintptr_t)(phase ? rx : tx));
        write32(TWIM + (phase ? 0x538 : 0x548),
                phase && test_case == TD_SHORT_RX ? 3 : token->expected_count);
        write32(TWIM + 0x200, phase ? 0x1000 : 0x100);
        write32(TWIM + 0x20, 1);
        arm_deadline();
        if (!TD_IRQ_POLLING) { psa_irq_enable(TD_TWIM_SIGNAL); }
        if (test_case == TD_DROP_IRQ || test_case == TD_QUARANTINE) {
            if (!TD_IRQ_POLLING) { psa_irq_disable(TD_TWIM_SIGNAL); }
        }
        write32(TWIM + token->trigger_offset, 1);
        if (!TD_IRQ_POLLING) { write32(TWIM + 0x304, token->enable_mask); }
        /* Explicit privileged fault injection, available only in this experiment. */
        if (test_case == TD_SPURIOUS && !TD_IRQ_POLLING) { write32(0xe000e200u, DEVBIT); }
        if (test_case == TD_UNEXPECTED_STOP && !phase) { write32(TWIM + 0x14, 1); }
        int result = wait_phase(token);
        write32(TWIM + 0x308, 0xffffffffu);
        cancel_deadline();
        if (result) {
            reply->result = abort_transfer(result, test_case);
            current = 0;
            return;
        }
    }
    clear_events();
    write32(TWIM + 0x200, 0);
    drain();
    memcpy(reply->output, rx, TD_MPU_BYTES);
    reply->output[14] = reply->output[15] = 0;
    reply->output_length = TD_MPU_BYTES;
    current = 0;
}
