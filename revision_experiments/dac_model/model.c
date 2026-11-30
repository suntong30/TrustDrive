/* Revision experiment: digital MCP4725 contract model, not analog hardware.
 * Microchip DS20002039E, sections 6.1.2 and 6.2, figures 6-2/6-3.
 * Only three-byte volatile writes and three-byte register reads are modeled.
 * No EEPROM writes, settling, electrical behavior, or controller IRQ model.
 */
#include <stdint.h>
#include <stddef.h>
#include <string.h>
#include "mcp47xx.h"

struct trace_entry { uint32_t read, length, data, result; };
static struct trace_entry trace[8];
static unsigned trace_count, lock_depth, errors;
static unsigned code, power_mode, busy, dc_bits, fault_at, fault_kind;
static unsigned polls, call_count, delay_polls;
static mcp47xx_t dev;
static uint16_t output;

void fixture_reset(unsigned initial, unsigned pd, unsigned dc, unsigned is_busy,
                   unsigned fail_at, unsigned kind, unsigned delay)
{
    memset(&dev, 0, sizeof(dev));
    dev.params.dev = 0; dev.params.addr = 0x60;
    dev.params.variant = MCP4725; dev.params.gain = MCP47XX_GAIN_1X;
    dev.params.vref = MCP47XX_VREF_VDD; dev.params.pd_mode = MCP47XX_PD_LARGE;
    dev.values[0] = (uint16_t)(initial << 4);
    code = initial; power_mode = pd; busy = is_busy; dc_bits = dc & 15;
    fault_at = fail_at; fault_kind = kind; delay_polls = delay;
    trace_count = lock_depth = errors = call_count = polls = 0;
    output = 0xbeef;
}

static int transfer(unsigned read, uint8_t *data, size_t len, unsigned budget)
{
    unsigned slot = trace_count++, fail, n;
    int result = 0;
    call_count++;
    if (slot >= 8 || len != 3) { errors++; return -22; }
    fail = fault_at == call_count ? fault_kind : 0;
    for (n = 0; n < budget; n++) {
        polls++;
        if (fail != 2 && n >= delay_polls) { break; }
    }
    if (n == budget) { result = -110; }
    else if (fail == 1) { result = -5; }
    else if (fail == 3) { result = -90; } /* Short transport, no complete write. */
    else if (read) {
        data[0] = (uint8_t)((busy ? 0 : 0x80) | (power_mode << 1));
        data[1] = (uint8_t)(code >> 4);
        data[2] = (uint8_t)((code << 4) | dc_bits);
    }
    else if ((data[0] & 0xe0) != 0x40) { errors++; result = -22; }
    else if (!busy) {
        code = ((unsigned)data[1] << 4) | (data[2] >> 4);
        power_mode = (data[0] >> 1) & 3;
    }
    trace[slot].read = read; trace[slot].length = len;
    trace[slot].data = read && result ? 0 : ((uint32_t)data[0] | ((uint32_t)data[1] << 8) | ((uint32_t)data[2] << 16));
    trace[slot].result = (uint32_t)result;
    return result;
}

void i2c_acquire(i2c_t d) { if (d || lock_depth++) { errors++; } }
void i2c_release(i2c_t d) { if (d || lock_depth != 1) { errors++; } lock_depth = 0; }
int i2c_read_bytes(i2c_t d, uint16_t a, void *p, size_t n, unsigned f)
{ if (d || a != 0x60 || f || lock_depth != 1) { errors++; return -22; } return transfer(1, p, n, 16); }
int i2c_write_bytes(i2c_t d, uint16_t a, const void *p, size_t n, unsigned f)
{ if (d || a != 0x60 || f || lock_depth != 1) { errors++; return -22; } return transfer(0, (uint8_t *)p, n, 16); }

int fixture_original(unsigned op, uint16_t value)
{
    switch (op) {
    case 0: { mcp47xx_params_t p = dev.params; return mcp47xx_init(&dev, &p); }
    case 1: return mcp47xx_dac_init(&dev, 0);
    case 2: mcp47xx_dac_set(&dev, 0, value); break;
    case 3: mcp47xx_dac_get(&dev, 0, &output); break;
    case 4: mcp47xx_dac_poweroff(&dev, 0); break;
    case 5: mcp47xx_dac_poweron(&dev, 0); break;
    case 6: return mcp47xx_dac_channels(&dev);
    default: return -22;
    }
    return 0; /* Void source API: this is NOT a successful-I/O status. */
}

unsigned fixture_code(void) { return code; }
unsigned fixture_power(void) { return power_mode; }
unsigned fixture_output(void) { return output; }
unsigned fixture_cached(void) { return dev.values[0]; }
unsigned fixture_errors(void) { return errors + lock_depth; }
unsigned fixture_polls(void) { return polls; }
unsigned fixture_trace_count(void) { return trace_count; }
const struct trace_entry *fixture_trace(void) { return trace; }
int dac_io(unsigned read, uint8_t *data, size_t len, unsigned budget)
{ return transfer(read, data, len, budget); }
