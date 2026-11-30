/* Generated bounded polling wrapper. See generation.json for scope. */
#ifndef TD_GENERATED_MPU_H
#define TD_GENERATED_MPU_H
#include <stddef.h>
#include <stdint.h>
#define TD_GENERATED_MPU_LENGTH 14u
/* Secure caller only; PSA pointer validation belongs to the TF-M boundary. */
int td_generated_mpu_sample(uint8_t *output, size_t length);
#endif
