/*
 * Copyright (c) 2021 Nordic Semiconductor ASA.
 *
 * SPDX-License-Identifier: Apache-2.0
 */
psa_status_t tfm_sensor_init(uint8_t *state, uint8_t size);
psa_status_t tfm_sensor_read(uint8_t *state, uint8_t size, uint8_t *data, size_t data_size);
