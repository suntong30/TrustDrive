/* Generated only after native/hardware-buffer validation.
 * Guards and initialization are supplied by the counted shared polling runtime.
 * Physical outputs are never embedded as constants. */
#include "generated_extensions.h"
#include "bounded_i2c.h"
#include "extension_io.h"
__attribute__((noinline)) int td_generated_op_0(uint8_t *output, size_t length)
{
    if (!output || length != 14u) { return TD_I2C_INVALID; }
    return td_i2c_read_register(0x68, 0x3b, output, 14u);
}
__attribute__((noinline)) int td_generated_op_1(uint8_t *output, size_t length)
{
    if (!output || length != 1u) { return TD_I2C_INVALID; }
    return td_i2c_read_register(0x68, 0x75, output, 1u);
}
__attribute__((noinline)) int td_generated_op_2(uint8_t *output, size_t length)
{
    if (!output || length != 2u) { return TD_I2C_INVALID; }
    return td_i2c_read_register(0x68, 0x41, output, 2u);
}
__attribute__((noinline)) int td_generated_op_3(uint8_t *output, size_t length)
{
    if (!output || length != 6u) { return TD_I2C_INVALID; }
    return td_i2c_read_register(0x68, 0x3b, output, 6u);
}
__attribute__((noinline)) int td_generated_op_4(uint8_t *output, size_t length)
{
    if (!output || length != 6u) { return TD_I2C_INVALID; }
    return td_i2c_read_register(0x68, 0x43, output, 6u);
}
__attribute__((noinline)) int td_generated_op_5(uint8_t *output, size_t length)
{
    if (!output || length != 2u) { return TD_I2C_INVALID; }
    return td_adc_vdd(output, 2u);
}
__attribute__((noinline)) int td_generated_op_6(uint8_t *output, size_t length)
{
    if (!output || length != 4u) { return TD_I2C_INVALID; }
    return td_spi_jedec(output, 4u);
}
size_t td_generated_length(uint32_t operation)
{
    switch (operation) {
    case 0u: return 14u;
    case 1u: return 1u;
    case 2u: return 2u;
    case 3u: return 6u;
    case 4u: return 6u;
    case 5u: return 2u;
    case 6u: return 4u;
    default: return 0;
    }
}
int td_generated_call(uint32_t operation, uint8_t *output, size_t length)
{
    switch (operation) {
    case 0u: return td_generated_op_0(output, length);
    case 1u: return td_generated_op_1(output, length);
    case 2u: return td_generated_op_2(output, length);
    case 3u: return td_generated_op_3(output, length);
    case 4u: return td_generated_op_4(output, length);
    case 5u: return td_generated_op_5(output, length);
    case 6u: return td_generated_op_6(output, length);
    default: return TD_I2C_INVALID;
    }
}
