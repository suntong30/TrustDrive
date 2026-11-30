#ifndef TD_EXTENSION_IO_H
#define TD_EXTENSION_IO_H
#include <stdint.h>
#include <stddef.h>
/* These are manually implemented platform bindings and bounded polling guards.
 * Generated wrappers expose only the concrete read contracts from recordings. */
int td_spi_init_after_reset(void);
int td_adc_init_after_reset(void);
int td_spi_jedec(uint8_t *output, size_t length);
int td_adc_vdd(uint8_t *output, size_t length);
uint32_t td_ext_read(uint32_t address);
void td_ext_write(uint32_t address, uint32_t value);
#endif
