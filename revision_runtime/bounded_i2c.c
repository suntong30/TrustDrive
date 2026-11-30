#include "bounded_i2c.h"
#include <string.h>

enum {
    START_RX = 0x000, START_TX = 0x008, STOP = 0x014, RESUME = 0x020,
    STOPPED = 0x104, ERROR = 0x124, SUSPENDED = 0x148,
    LAST_RX = 0x15c, LAST_TX = 0x160, SHORTS = 0x200,
    INTENCLR = 0x308, ERRORSRC = 0x4c4, ENABLE = 0x500,
    SCL = 0x508, SDA = 0x50c, FREQUENCY = 0x524,
    RX_PTR = 0x534, RX_MAX = 0x538, RX_AMOUNT = 0x53c, RX_LIST = 0x540,
    TX_PTR = 0x544, TX_MAX = 0x548, TX_AMOUNT = 0x54c, TX_LIST = 0x550,
    ADDRESS = 0x588
};

/* Dedicated secure storage is retained if a failed transfer cannot be stopped. */
static uint8_t tx_buffer[4] __attribute__((aligned(4)));
static uint8_t rx_buffer[TD_I2C_CAPACITY] __attribute__((aligned(4)));
static struct td_i2c_evidence evidence;
static int quarantined = 1;

static void clear_events(void)
{
    td_mmio_write(STOPPED, 0);
    td_mmio_write(ERROR, 0);
    td_mmio_write(SUSPENDED, 0);
    td_mmio_write(LAST_RX, 0);
    td_mmio_write(LAST_TX, 0);
    td_mmio_write(ERRORSRC, 7);
}

void td_i2c_init_after_reset(void)
{
    td_mmio_write(ENABLE, 0);
    td_mmio_write(INTENCLR, 0xffffffffu);
    td_mmio_write(SHORTS, 0);
    td_i2c_configure_pins();
    td_mmio_write(SDA, 0x22);
    td_mmio_write(SCL, 0x23);
    td_mmio_write(FREQUENCY, 0x01980000);
    td_mmio_write(TX_LIST, 0);
    td_mmio_write(RX_LIST, 0);
    clear_events();
    td_mmio_write(ENABLE, 6);
    quarantined = 0;
}

static int wait_event(uint32_t event)
{
    for (uint32_t i = 0; i < TD_I2C_MAX_POLLS; ++i) {
        ++evidence.polls;
        if (td_mmio_read(ERROR)) {
            evidence.error_source = td_mmio_read(ERRORSRC);
            return TD_I2C_IO;
        }
        if (td_mmio_read(event)) {
            return TD_I2C_OK;
        }
    }
    return TD_I2C_TIMEOUT;
}

static int abort_transfer(int error)
{
    td_mmio_write(INTENCLR, 0xffffffffu);
    td_mmio_write(SHORTS, 0);
    td_mmio_write(RESUME, 1);
    td_mmio_write(STOP, 1);
    for (uint32_t i = 0; i < TD_I2C_MAX_POLLS; ++i) {
        ++evidence.polls;
        if (td_mmio_read(STOPPED)) {
            evidence.stop_acknowledged = 1;
            clear_events();
            return error;
        }
    }
    /* Do not recycle DMA buffers or pretend recovery if STOP was not observed. */
    quarantined = 1;
    evidence.quarantined = 1;
    td_mmio_write(ENABLE, 0);
    return error;
}

int td_i2c_read_register(uint8_t slave, uint8_t reg, uint8_t *output, size_t length)
{
    memset(&evidence, 0, sizeof(evidence));
    if (!output || !length || length > sizeof(rx_buffer) || slave < 8 || slave >= 0x78) {
        return TD_I2C_INVALID;
    }
    if (quarantined) {
        evidence.quarantined = 1;
        return TD_I2C_NEEDS_RESET;
    }
    tx_buffer[0] = reg;
    clear_events();
    td_mmio_write(INTENCLR, 0xffffffffu);
    td_mmio_write(ADDRESS, slave);
    td_mmio_write(TX_PTR, (uint32_t)(uintptr_t)tx_buffer);
    td_mmio_write(TX_MAX, 1);
    td_mmio_write(SHORTS, 0x100);
    td_mmio_write(RESUME, 1);
    td_mmio_write(START_TX, 1);
    int result = wait_event(SUSPENDED);
    if (result) {
        return abort_transfer(result);
    }
    evidence.tx_amount = td_mmio_read(TX_AMOUNT);
    if (evidence.tx_amount != 1) {
        return abort_transfer(TD_I2C_IO);
    }
    td_mmio_write(SUSPENDED, 0);
    td_mmio_write(SHORTS, 0);
    td_mmio_write(RX_PTR, (uint32_t)(uintptr_t)rx_buffer);
    td_mmio_write(RX_MAX, (uint32_t)length);
    td_mmio_write(SHORTS, 0x1000);
    td_mmio_write(RESUME, 1);
    td_mmio_write(START_RX, 1);
    result = wait_event(STOPPED);
    if (result) {
        return abort_transfer(result);
    }
    evidence.stop_acknowledged = 1;
    evidence.rx_amount = td_mmio_read(RX_AMOUNT);
    evidence.error_source = td_mmio_read(ERRORSRC);
    if (evidence.rx_amount != length || evidence.error_source) {
        return abort_transfer(TD_I2C_IO);
    }
    td_mmio_write(SHORTS, 0);
    clear_events();
    memcpy(output, rx_buffer, length);
    return TD_I2C_OK;
}

struct td_i2c_evidence td_i2c_last_evidence(void)
{
    return evidence;
}
