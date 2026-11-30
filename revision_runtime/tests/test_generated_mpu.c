/* Host-only MMIO simulation. A successful run is not hardware validation. */
#include "bounded_i2c.h"
#include "generated_mpu.h"
#include <assert.h>
#include <stdio.h>
#include <string.h>

enum { NORMAL, NACK, STUCK, SHORT_TX, SHORT_RX, ERROR_WITH_STOP, BAD_RX_COUNT };
static uint32_t registers[0x600 / 4];
static unsigned scenario, writes, seed;

uint32_t td_mmio_read(uint32_t offset)
{
    assert(offset < sizeof(registers) && !(offset & 3));
    return registers[offset / 4];
}

void td_mmio_write(uint32_t offset, uint32_t value)
{
    assert(offset < sizeof(registers) && !(offset & 3));
    ++writes;
    registers[offset / 4] = offset == 0x4c4 ? registers[offset / 4] & ~value : value;
    if (offset == 0x008) {
        assert(registers[0x588 / 4] == 0x68 && registers[0x548 / 4] == 1);
        assert(*(uint8_t *)(uintptr_t)registers[0x544 / 4] == 0x3b);
        if (scenario == NACK) {
            registers[0x124 / 4] = 1;
            registers[0x4c4 / 4] = 2;
        } else if (scenario != STUCK) {
            registers[0x148 / 4] = 1;
            registers[0x54c / 4] = scenario == SHORT_TX ? 0 : 1;
        }
    }
    if (offset == 0x000 && scenario != STUCK) {
        assert(registers[0x538 / 4] == TD_GENERATED_MPU_LENGTH);
        uint8_t *dma = (uint8_t *)(uintptr_t)registers[0x534 / 4];
        for (unsigned i = 0; i < TD_GENERATED_MPU_LENGTH; ++i) {
            dma[i] = (uint8_t)(seed + i);
        }
        registers[0x104 / 4] = 1;
        registers[0x53c / 4] = scenario == SHORT_RX ? 13 : scenario == BAD_RX_COUNT ? 0xffffffffu : 14;
        if (scenario == ERROR_WITH_STOP) {
            registers[0x124 / 4] = 1;
            registers[0x4c4 / 4] = 4;
        }
    }
    if (offset == 0x014 && scenario != STUCK) {
        registers[0x104 / 4] = 1;
    }
}

void td_i2c_configure_pins(void) {}

static void reset(unsigned test)
{
    memset(registers, 0, sizeof(registers));
    scenario = test;
    td_i2c_init_after_reset();
    writes = 0;
}

static void sample(uint8_t *output)
{
    assert(td_generated_mpu_sample(output, 14) == TD_I2C_OK);
    for (unsigned i = 0; i < 14; ++i) {
        assert(output[i] == (uint8_t)(seed + i));
    }
}

int main(void)
{
    uint8_t output[16];
    unsigned tests = 0;
    reset(NORMAL);
    assert(td_generated_mpu_sample(NULL, 14) == TD_I2C_INVALID && writes == 0);
    for (unsigned length = 0; length < 17; ++length) {
        if (length != 14) {
            assert(td_generated_mpu_sample(output, length) == TD_I2C_INVALID && writes == 0);
        }
    }
    ++tests;
    memset(output, 0xa5, sizeof(output));
    seed = 17;
    sample(output);
    seed = 83;
    sample(output);
    assert(output[14] == 0xa5 && output[15] == 0xa5);
    tests += 2;
    unsigned cases[] = {NACK, SHORT_TX, SHORT_RX, ERROR_WITH_STOP, BAD_RX_COUNT};
    for (unsigned i = 0; i < sizeof(cases) / sizeof(cases[0]); ++i) {
        reset(cases[i]);
        memset(output, 0xa5, sizeof(output));
        assert(td_generated_mpu_sample(output, 14) == TD_I2C_IO);
        for (unsigned j = 0; j < sizeof(output); ++j) {
            assert(output[j] == 0xa5);
        }
        assert(td_i2c_last_evidence().stop_acknowledged);
        scenario = NORMAL;
        sample(output);
        tests += 2;
    }
    reset(STUCK);
    memset(output, 0xa5, sizeof(output));
    assert(td_generated_mpu_sample(output, 14) == TD_I2C_TIMEOUT);
    assert(td_i2c_last_evidence().polls == 2 * TD_I2C_MAX_POLLS);
    assert(td_i2c_last_evidence().quarantined);
    unsigned old_writes = writes;
    scenario = NORMAL;
    assert(td_generated_mpu_sample(output, 14) == TD_I2C_NEEDS_RESET && writes == old_writes);
    for (unsigned j = 0; j < sizeof(output); ++j) {
        assert(output[j] == 0xa5);
    }
    tests += 2;
    printf("GENERATED_MPU_HOST_TESTS passed=%u; simulated MMIO, not hardware validation\n", tests);
    return 0;
}
