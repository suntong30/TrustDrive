#ifndef TRUSTDRIVE_BOUNDED_I2C_H
#define TRUSTDRIVE_BOUNDED_I2C_H
#include <stddef.h>
#include <stdint.h>

#define TD_I2C_OK 0
#define TD_I2C_IO (-5)
#define TD_I2C_INVALID (-22)
#define TD_I2C_TIMEOUT (-110)
#define TD_I2C_NEEDS_RESET (-16)
#define TD_I2C_CAPACITY 100u
#ifndef TD_I2C_MAX_POLLS
#define TD_I2C_MAX_POLLS 100000u
#endif

struct td_i2c_evidence {
    uint32_t polls;
    uint32_t error_source;
    uint32_t tx_amount;
    uint32_t rx_amount;
    uint32_t stop_acknowledged;
    uint32_t quarantined;
};

/* Call only after platform reset, with exclusive ownership of TWIM1 and pins. */
void td_i2c_init_after_reset(void);
int td_i2c_read_register(uint8_t slave, uint8_t reg, uint8_t *output, size_t length);
struct td_i2c_evidence td_i2c_last_evidence(void);

/* Platform/test bindings; the runtime never accepts MMIO addresses from NS. */
uint32_t td_mmio_read(uint32_t offset);
void td_mmio_write(uint32_t offset, uint32_t value);
void td_i2c_configure_pins(void);
#endif
