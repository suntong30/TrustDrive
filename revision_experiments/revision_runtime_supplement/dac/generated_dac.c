/* Generated from captured RIOT MCP4725 I2C transactions. */
#include <stdint.h>
#include <stddef.h>
extern int dac_io(unsigned, uint8_t *, size_t, unsigned);
static uint16_t cached;
void dac_reset(uint16_t v) { cached = v; }
int dac_call(unsigned op, uint16_t value, uint16_t *out)
{
    if (op < 2 || op > 5 || (op == 3 && !out)) return -22;
    if (out) *out = 0;
    if (op >= 4) value = cached;
    uint8_t b[3] = {64,0,0};
    if (value & 1u) b[2] ^= 1u;
    if (value & 2u) b[2] ^= 2u;
    if (value & 4u) b[2] ^= 4u;
    if (value & 8u) b[2] ^= 8u;
    if (value & 16u) b[2] ^= 16u;
    if (value & 32u) b[2] ^= 32u;
    if (value & 64u) b[2] ^= 64u;
    if (value & 128u) b[2] ^= 128u;
    if (value & 256u) b[1] ^= 1u;
    if (value & 512u) b[1] ^= 2u;
    if (value & 1024u) b[1] ^= 4u;
    if (value & 2048u) b[1] ^= 8u;
    if (value & 4096u) b[1] ^= 16u;
    if (value & 8192u) b[1] ^= 32u;
    if (value & 16384u) b[1] ^= 64u;
    if (value & 32768u) b[1] ^= 128u;
    if (op == 4) b[0] = 70u;
    if (op == 5) b[0] = 64u;
    int r = dac_io(op == 3, b, 3, 16);
    if (r) return r == -110 ? -110 : -5;
    if (op == 3) { *out = ((uint16_t)b[1] << 8) | (b[2] & 0xf0); cached = *out; }
    if (op == 2) cached = value;
    return 0;
}
