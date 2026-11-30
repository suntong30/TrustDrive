/* Generated bounded polling APIs; see generation.json for limits. */
#ifndef TD_GENERATED_EXTENSIONS_H
#define TD_GENERATED_EXTENSIONS_H
#include <stddef.h>
#include <stdint.h>
#define TD_OPERATION_COUNT 7u
#define TD_OPERATION_IDS 0u, 1u, 2u, 3u, 4u, 5u, 6u
#define TD_HAS_MPU 1
#define TD_HAS_ADC 1
#define TD_HAS_SPI 1
size_t td_generated_length(uint32_t operation);
int td_generated_call(uint32_t operation, uint8_t *output, size_t length);
#endif
