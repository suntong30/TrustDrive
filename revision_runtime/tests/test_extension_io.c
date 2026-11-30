#include <assert.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include "extension_io.h"
#include "bounded_i2c.h"
#define SPI 0x5000a000u
#define ADC 0x5000e000u
static uint32_t spi[0x700 / 4], adc[0x700 / 4], writes;
static int no_end, no_stop, short_dma;
static uint32_t *cell(uint32_t address)
{
    if (address >= SPI && address < SPI + 0x700) { return spi + (address - SPI) / 4; }
    if (address >= ADC && address < ADC + 0x700) { return adc + (address - ADC) / 4; }
    return NULL;
}
uint32_t td_ext_read(uint32_t address)
{
    uint32_t *p = cell(address);
    assert(p);
    return *p;
}
void td_ext_write(uint32_t address, uint32_t value)
{
    ++writes;
    uint32_t *p = cell(address);
    if (!p) { assert(address >= 0x50842500u && address < 0x50842800u); return; }
    *p = value;
    if (address == SPI + 0x10 && value) {
        uint8_t *tx = (uint8_t *)(uintptr_t)spi[0x544 / 4];
        uint8_t *rx = (uint8_t *)(uintptr_t)spi[0x534 / 4];
        assert(tx[0] == 0x9f || tx[0] == 0xab);
        if (spi[0x538 / 4]) { const uint8_t id[] = {0xff, 0xc2, 0x28, 0x17}; memcpy(rx, id, 4); }
        spi[0x54c / 4] = spi[0x548 / 4];
        spi[0x53c / 4] = short_dma ? 0 : spi[0x538 / 4];
        spi[0x118 / 4] = !no_end;
    }
    if (address == SPI + 0x14 && value) { spi[0x104 / 4] = !no_stop; }
    if (address == ADC + 0xc && value) { adc[0x110 / 4] = !no_end; }
    if (address == ADC + 8 && value) { adc[0x114 / 4] = !no_stop; }
    if (address == ADC + 4 && value) {
        *(int16_t *)(uintptr_t)adc[0x62c / 4] = 3382;
        adc[0x634 / 4] = short_dma ? 0 : 1;
        adc[0x104 / 4] = !no_end;
    }
}

int main(void)
{
    uint8_t output[4];
    assert(td_spi_init_after_reset() == 0);
    assert(td_adc_init_after_reset() == 0);
    unsigned before = writes;
    assert(td_spi_jedec(output, 3) == TD_I2C_INVALID);
    assert(td_adc_vdd(NULL, 2) == TD_I2C_INVALID);
    assert(writes == before);
    assert(td_spi_jedec(output, 4) == 0 && output[1] == 0xc2 && output[3] == 0x17);
    assert(td_adc_vdd(output, 2) == 0 && output[0] == 0x36 && output[1] == 0x0d);
    short_dma = 1;
    memset(output, 0xaa, sizeof(output));
    assert(td_spi_jedec(output, 4) == TD_I2C_IO && output[0] == 0xaa);
    assert(td_adc_vdd(output, 2) == TD_I2C_IO && output[0] == 0xaa);
    short_dma = 0;
    no_end = no_stop = 1;
    assert(td_spi_jedec(output, 4) == TD_I2C_TIMEOUT && output[0] == 0xaa);
    assert(td_adc_vdd(output, 2) == TD_I2C_TIMEOUT && output[0] == 0xaa);
    before = writes;
    assert(td_spi_jedec(output, 4) == TD_I2C_NEEDS_RESET);
    assert(td_adc_vdd(output, 2) == TD_I2C_NEEDS_RESET);
    assert(writes == before);
    no_end = 0;
    assert(td_adc_init_after_reset() == TD_I2C_TIMEOUT);
    before = writes;
    assert(td_adc_vdd(output, 2) == TD_I2C_NEEDS_RESET && writes == before);
    puts("Extension runtime: invalid requests, live outputs, partial DMA, timeout, failed-stop quarantine and failed reinitialization passed (host model).");
    return 0;
}
