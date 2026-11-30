#include "bounded_i2c.h"
#include <assert.h>
#include <stdio.h>
#include <string.h>

enum { NORMAL, NACK, STUCK, SHORT_TX, SHORT_RX, DELAYED, ERROR_WITH_STOP };
static uint32_t registers[0x600 / 4];
static unsigned scenario, writes, delayed_polls;

uint32_t td_mmio_read(uint32_t offset)
{
    if (offset == 0x148 && scenario == DELAYED && delayed_polls++ < 3) {
        return 0;
    }
    return registers[offset / 4];
}

void td_mmio_write(uint32_t offset, uint32_t value)
{
    ++writes;
    registers[offset / 4] = offset == 0x4c4 ? registers[offset / 4] & ~value : value;
    if (offset == 0x008) {
        if (scenario == NACK) {
            registers[0x124 / 4] = 1;
            registers[0x4c4 / 4] = 2;
        } else if (scenario != STUCK) {
            registers[0x148 / 4] = 1;
            registers[0x54c / 4] = scenario == SHORT_TX ? 0 : 1;
        }
    }
    if (offset == 0x000 && scenario != STUCK) {
        registers[0x104 / 4] = 1;
        registers[0x53c / 4] = scenario == SHORT_RX ? 0 : registers[0x538 / 4];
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
    delayed_polls = 0;
    td_i2c_init_after_reset();
    writes = 0;
}

int main(void)
{
    uint8_t output[101];
    unsigned tests = 0;
    reset(NORMAL);
    assert(td_i2c_read_register(0x68, 0x75, output, 1) == 0);
    ++tests;
    reset(NORMAL);
    assert(td_i2c_read_register(0x68, 0x75, output, 101) == TD_I2C_INVALID && writes == 0);
    assert(td_i2c_read_register(0x68, 0x75, NULL, 1) == TD_I2C_INVALID && writes == 0);
    assert(td_i2c_read_register(0x68, 0x75, output, 0) == TD_I2C_INVALID && writes == 0);
    assert(td_i2c_read_register(0xff, 0x75, output, 1) == TD_I2C_INVALID && writes == 0);
    tests += 4;
    unsigned cases[] = {NACK, SHORT_TX, SHORT_RX, ERROR_WITH_STOP};
    for (unsigned i = 0; i < sizeof(cases) / sizeof(cases[0]); ++i) {
        reset(cases[i]);
        memset(output, 0xa5, sizeof(output));
        assert(td_i2c_read_register(0x68, 0x75, output, 1) == TD_I2C_IO);
        assert(output[0] == 0xa5);
        assert(td_i2c_last_evidence().stop_acknowledged);
        scenario = NORMAL;
        assert(td_i2c_read_register(0x68, 0x75, output, 1) == 0);
        tests += 2;
    }
    reset(DELAYED);
    assert(td_i2c_read_register(0x68, 0x75, output, 1) == 0);
    assert(td_i2c_last_evidence().polls == 5);
    ++tests;
    reset(STUCK);
    memset(output, 0xa5, sizeof(output));
    assert(td_i2c_read_register(0x68, 0x75, output, 1) == TD_I2C_TIMEOUT);
    assert(td_i2c_last_evidence().polls == 2 * TD_I2C_MAX_POLLS);
    assert(td_i2c_last_evidence().quarantined && output[0] == 0xa5);
    unsigned old_writes = writes;
    scenario = NORMAL;
    assert(td_i2c_read_register(0x68, 0x75, output, 1) == TD_I2C_NEEDS_RESET);
    assert(writes == old_writes);
    tests += 2;
    printf("HOST_INJECTED_FAULT_TESTS passed=%u; not hardware branch validation\n", tests);
    return 0;
}
