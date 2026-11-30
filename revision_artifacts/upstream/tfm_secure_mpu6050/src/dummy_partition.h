/*
 * Copyright (c) 2021 Nordic Semiconductor ASA.
 *
 * SPDX-License-Identifier: Apache-2.0
 */
psa_status_t tfm_mpu6050_init(uint8_t *mpu6050_state, uint8_t size);
psa_status_t tfm_mpu6050_fetch(uint8_t *mpu6050_state, uint8_t size);
psa_status_t tfm_mpu6050_get(uint8_t reg, uint8_t sensor_size, uint8_t *data, uint8_t data_size, uint8_t *mpu6050_state, uint8_t size);