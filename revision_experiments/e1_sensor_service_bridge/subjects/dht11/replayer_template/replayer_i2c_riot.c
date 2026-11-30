
#include <stdint.h>
#include <stdlib.h>
#include "replayer_i2c_riot.h"
#include "replayer_i2c.h"
void i2c_release(uint8_t dev_i2c)
{}
void i2c_acquire(uint8_t dev_i2c)
{}

int i2c_read_regs(uint8_t dev_i2c, uint8_t dev_address, uint8_t reg_addr, uint8_t *value, size_t length, uint8_t flag) {
    replayer_i2c_write_read(dev_address, reg_addr, value, length);
    return 0;
}


int i2c_read_reg(uint8_t dev_i2c, uint8_t dev_address, uint8_t reg_addr, uint8_t *value, uint8_t flag) {
    replayer_i2c_write_read(dev_address, reg_addr, value, 1);
    return 0;
}

int i2c_write_byte(uint8_t dev_i2c, uint8_t dev_address, uint8_t value, uint8_t flag) {
    replayer_i2c_write(dev_address, value, &value, 0);
    return 0;
}

int i2c_write_bytes(uint8_t dev_i2c, uint8_t dev_address, uint8_t* value, size_t len, uint8_t flag) {
    replayer_i2c_write(dev_address, value[0], &value[1], len - 1);
    return 0;
}

int i2c_read_bytes(uint8_t dev_i2c, uint8_t dev_address, uint8_t* value, size_t len, uint8_t flag) {
    replayer_i2c_read(dev_address, value, len);
    return 0;
}

int i2c_read_byte(uint8_t dev_i2c, uint8_t dev_address, uint8_t* value, uint8_t flag) {
    replayer_i2c_read(dev_address, value, 1);
    return 0;
}



int i2c_write_regs(uint8_t dev_i2c, uint8_t dev_address, uint8_t reg_addr, uint8_t *value, size_t length, uint8_t flag) {
    replayer_i2c_write(dev_address, reg_addr, value, length);
    return 0;
}
int i2c_write_reg(uint8_t dev_i2c, uint8_t dev_address, uint8_t reg_addr, uint8_t value, uint8_t flag) {
    replayer_i2c_write(dev_address, reg_addr, &value, 1);
    return 0;
}