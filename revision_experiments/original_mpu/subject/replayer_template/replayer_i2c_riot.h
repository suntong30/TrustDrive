#ifndef REPLAYER_I2C_RIOT_H
#define REPLAYER_I2C_RIOT_H
#include <stdint.h>
#include <stdlib.h>
#define I2C_DEV(x) (x)
#define LOG_ERROR           printf

typedef uint8_t i2c_t;
int i2c_read_regs(uint8_t dev_i2c, uint8_t dev_address, uint8_t reg_addr, uint8_t *value, size_t length, uint8_t flag);
int i2c_read_reg(uint8_t dev_i2c, uint8_t dev_address, uint8_t reg_addr, uint8_t *value, uint8_t flag);
int i2c_write_regs(uint8_t dev_i2c, uint8_t dev_address, uint8_t reg_addr, uint8_t *value, size_t length, uint8_t flag);
int i2c_write_reg(uint8_t dev_i2c, uint8_t dev_address, uint8_t reg_addr, uint8_t value, uint8_t flag);
void i2c_acquire(uint8_t dev_i2c);
int i2c_write_byte(uint8_t dev_i2c, uint8_t dev_address, uint8_t value, uint8_t flag);
int i2c_write_bytes(uint8_t dev_i2c, uint8_t dev_address, uint8_t* value, size_t len, uint8_t flag);
int i2c_read_bytes(uint8_t dev_i2c, uint8_t dev_address, uint8_t* value, size_t len, uint8_t flag);
int i2c_read_byte(uint8_t dev_i2c, uint8_t dev_address, uint8_t* value, uint8_t flag);
void i2c_release(uint8_t dev_i2c);
#endif