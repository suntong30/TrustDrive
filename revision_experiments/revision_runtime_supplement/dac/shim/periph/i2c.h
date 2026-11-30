#include <stddef.h>
#include <stdint.h>
typedef unsigned i2c_t;
void i2c_acquire(i2c_t dev);
void i2c_release(i2c_t dev);
int i2c_read_bytes(i2c_t dev, uint16_t addr, void *data, size_t len, unsigned flags);
int i2c_write_bytes(i2c_t dev, uint16_t addr, const void *data, size_t len, unsigned flags);
