#include "extension_io.h"
#include "bounded_i2c.h"
#include <string.h>

#define SPI 0x5000a000u
#define ADC 0x5000e000u
#define GPIO 0x50842500u
#define CS (1u << 18)
#ifndef TD_EXTENSION_MAX_POLLS
#define TD_EXTENSION_MAX_POLLS 100000u
#endif
static uint8_t spi_tx[4] __attribute__((aligned(4)));
static uint8_t spi_rx[4] __attribute__((aligned(4)));
static int16_t adc_rx __attribute__((aligned(4)));
static int spi_quarantined = 1, adc_quarantined = 1;

static int wait_event(uint32_t address)
{
    for (uint32_t i = 0; i < TD_EXTENSION_MAX_POLLS; ++i) {
        if (td_ext_read(address)) {
            return 0;
        }
    }
    return TD_I2C_TIMEOUT;
}

static void cs_high(void) { td_ext_write(GPIO + 8, CS); }

static int spi_abort(int error)
{
    td_ext_write(SPI + 0x14, 1); /* STOP */
    if (wait_event(SPI + 0x104)) {
        spi_quarantined = 1;
    }
    cs_high();
    td_ext_write(SPI + 0x500, 0);
    return error;
}

static int spi_transfer(size_t tx_count, size_t rx_count)
{
    td_ext_write(SPI + 0x308, 0xffffffffu);
    td_ext_write(SPI + 0x104, 0);
    td_ext_write(SPI + 0x118, 0);
    td_ext_write(SPI + 0x200, 0);
    td_ext_write(SPI + 0x500, 7);
    td_ext_write(SPI + 0x544, (uint32_t)(uintptr_t)spi_tx);
    td_ext_write(SPI + 0x548, tx_count);
    td_ext_write(SPI + 0x534, (uint32_t)(uintptr_t)spi_rx);
    td_ext_write(SPI + 0x538, rx_count);
    td_ext_write(GPIO + 0xc, CS);
    td_ext_write(SPI + 0x10, 1); /* START */
    int rc = wait_event(SPI + 0x118); /* END means both transfers ended. */
    if (rc) {
        return spi_abort(rc);
    }
    if (td_ext_read(SPI + 0x54c) != tx_count || td_ext_read(SPI + 0x53c) != rx_count) {
        return spi_abort(TD_I2C_IO);
    }
    td_ext_write(SPI + 0x14, 1);
    if (wait_event(SPI + 0x104)) {
        spi_quarantined = 1;
        return spi_abort(TD_I2C_TIMEOUT);
    }
    td_ext_write(SPI + 0x104, 0);
    cs_high();
    td_ext_write(SPI + 0x118, 0);
    td_ext_write(SPI + 0x500, 0);
    return 0;
}

int td_spi_init_after_reset(void)
{
    spi_quarantined = 1;
    td_ext_write(SPI + 0x500, 0);
    td_ext_write(SPI + 0x308, 0xffffffffu);
    cs_high();
    td_ext_write(GPIO + 8, (1u << 15) | (1u << 16));
    td_ext_write(GPIO + 0x200 + 4 * 18, 3); /* output, input disconnected */
    td_ext_write(GPIO + 0x200 + 4 * 15, 3);
    td_ext_write(GPIO + 0x200 + 4 * 16, 3);
    td_ext_write(GPIO + 0x200 + 4 * 17, 3);
    td_ext_write(GPIO + 0x200 + 4 * 13, 3);
    td_ext_write(GPIO + 0x200 + 4 * 14, 0); /* input */
    td_ext_write(SPI + 0x508, 17);
    td_ext_write(SPI + 0x50c, 13);
    td_ext_write(SPI + 0x510, 14);
    td_ext_write(SPI + 0x524, 0x10000000); /* 1 MHz */
    td_ext_write(SPI + 0x554, 0); /* mode 0, MSB first */
    td_ext_write(SPI + 0x5c0, 0xff);
    td_ext_write(SPI + 0x550, 0);
    td_ext_write(SPI + 0x540, 0);
    spi_tx[0] = 0xab; /* Release from deep power-down; never erase/program. */
    int rc = spi_transfer(1, 0);
    /* Startup only: more than the flash's 50 us wake interval at 128 MHz. */
    for (volatile unsigned i = 0; i < 32000; ++i) { __asm volatile("nop"); }
    if (!rc) {
        spi_quarantined = 0;
    }
    return rc;
}

int td_spi_jedec(uint8_t *output, size_t length)
{
    if (!output || length != 4) {
        return TD_I2C_INVALID;
    }
    if (spi_quarantined) {
        return TD_I2C_NEEDS_RESET;
    }
    memset(spi_tx, 0, sizeof(spi_tx));
    spi_tx[0] = 0x9f;
    int rc = spi_transfer(4, 4);
    if (!rc) {
        memcpy(output, spi_rx, 4);
    }
    return rc;
}

static int adc_abort(int error)
{
    td_ext_write(ADC + 0x114, 0);
    td_ext_write(ADC + 8, 1);
    if (wait_event(ADC + 0x114)) {
        adc_quarantined = 1;
        error = error ? error : TD_I2C_TIMEOUT;
    }
    td_ext_write(ADC + 0x500, 0);
    return error;
}

int td_adc_init_after_reset(void)
{
    adc_quarantined = 1;
    td_ext_write(ADC + 0x500, 0);
    td_ext_write(ADC + 0x308, 0xffffffffu);
    for (unsigned channel = 0; channel < 8; ++channel) {
        td_ext_write(ADC + 0x510 + 16 * channel, channel ? 0 : 9);
        td_ext_write(ADC + 0x514 + 16 * channel, 0);
        td_ext_write(ADC + 0x518 + 16 * channel, 0x20000);
    }
    td_ext_write(ADC + 0x5f0, 2); /* 12 bit */
    td_ext_write(ADC + 0x5f4, 0); /* no oversampling */
    td_ext_write(ADC + 0x5f8, 0); /* task-triggered sampling */
    td_ext_write(ADC + 0x110, 0);
    td_ext_write(ADC + 0x500, 1);
    td_ext_write(ADC + 0xc, 1); /* CALIBRATEOFFSET */
    int rc = wait_event(ADC + 0x110);
    if (rc) {
        return adc_abort(rc);
    }
    td_ext_write(ADC + 0x110, 0);
    rc = adc_abort(0);
    if (!rc) {
        adc_quarantined = 0;
    }
    return rc;
}

int td_adc_vdd(uint8_t *output, size_t length)
{
    if (!output || length != 2) {
        return TD_I2C_INVALID;
    }
    if (adc_quarantined) {
        return TD_I2C_NEEDS_RESET;
    }
    td_ext_write(ADC + 0x104, 0);
    td_ext_write(ADC + 0x114, 0);
    td_ext_write(ADC + 0x62c, (uint32_t)(uintptr_t)&adc_rx);
    td_ext_write(ADC + 0x630, 1); /* one int16 sample, not one byte */
    td_ext_write(ADC + 0x500, 1);
    td_ext_write(ADC, 1); /* START */
    td_ext_write(ADC + 4, 1); /* SAMPLE */
    int rc = wait_event(ADC + 0x104);
    if (rc) {
        return adc_abort(rc);
    }
    if (td_ext_read(ADC + 0x634) != 1) {
        return adc_abort(TD_I2C_IO);
    }
    int16_t sample = adc_rx < 0 ? 0 : adc_rx;
    rc = adc_abort(0);
    if (!rc && !adc_quarantined) {
        memcpy(output, &sample, sizeof(sample));
    }
    return adc_quarantined ? TD_I2C_NEEDS_RESET : rc;
}
