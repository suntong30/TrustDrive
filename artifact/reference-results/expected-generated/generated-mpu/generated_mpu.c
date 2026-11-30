/* Generated from validated committed I/O; sensor values are never embedded.
 * Uses the manually reviewed bounded polling runtime, not IRQ-causal replay.
 * Startup, exclusive TWIM1 ownership and pin/security setup are platform policy.
 */
#include "generated_mpu.h"
#include "bounded_i2c.h"
int td_generated_mpu_sample(uint8_t *output, size_t length)
{
    if (!output || length != TD_GENERATED_MPU_LENGTH) {
        return TD_I2C_INVALID;
    }
    return td_i2c_read_register(0x68, 0x3b, output, TD_GENERATED_MPU_LENGTH);
}
