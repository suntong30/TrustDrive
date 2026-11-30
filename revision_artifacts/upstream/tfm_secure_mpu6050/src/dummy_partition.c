/*
 * Copyright (c) 2021 Nordic Semiconductor ASA.
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#include <tfm_ns_interface.h>
#include <stdio.h>
#include "dummy_partition.h"

#if defined(CONFIG_TFM_IPC)
#include "psa/client.h"
#include "psa_manifest/sid.h"
psa_status_t tfm_mpu6050_init(uint8_t *mpu6050_state, uint8_t size)
{
	psa_status_t status;
	psa_handle_t handle;
	psa_invec in_vec[] = {};
	psa_outvec out_vec[] = {
		{.base = mpu6050_state, .len = size},
	};
	printk("[%s][%d] out_vec[0].base=0x%x, out_vec[0].len=%d\n", __func__, __LINE__, out_vec[0].base, out_vec[0].len);
	handle = psa_connect(TFM_DP_MPU6050_INIT_SID, TFM_DP_MPU6050_INIT_VERSION);
	if (!PSA_HANDLE_IS_VALID(handle)){
		return PSA_ERROR_GENERIC_ERROR;
	}
	status = psa_call(handle, PSA_IPC_CALL, in_vec, IOVEC_LEN(in_vec), out_vec, IOVEC_LEN(out_vec));
	psa_close(handle);
	printk("[%s][%d]\n", __func__, __LINE__);
	return status;
}

psa_status_t tfm_mpu6050_fetch(uint8_t *mpu6050_state, uint8_t size){
	psa_status_t status;
	psa_handle_t handle;
	psa_invec in_vec[] = {};
	psa_outvec out_vec[] = {
		{.base = mpu6050_state, .len = size},
	};
	// printk("[%s][%d] out_vec[0].base=0x%x, out_vec[0].len=%d\n", __func__, __LINE__, out_vec[0].base, out_vec[0].len);
	handle = psa_connect(TFM_DP_MPU6050_FETCH_SID, TFM_DP_MPU6050_FETCH_VERSION);
	if (!PSA_HANDLE_IS_VALID(handle)){
		return PSA_ERROR_GENERIC_ERROR;
	}
	status = psa_call(handle, PSA_IPC_CALL, in_vec, IOVEC_LEN(in_vec), out_vec, IOVEC_LEN(out_vec));
	psa_close(handle);
	// printk("[%s][%d]\n", __func__, __LINE__);
	return status;
}

psa_status_t tfm_mpu6050_get(uint8_t reg, uint8_t sensor_size, uint8_t *data, uint8_t data_size, uint8_t *mpu6050_state, uint8_t size){
	psa_status_t status;
	psa_handle_t handle;
	psa_invec in_vec[] = {
		{.base = &reg, .len = sizeof(reg)},
		{.base = &sensor_size, .len = sizeof(sensor_size)},
	};
	psa_outvec out_vec[] = {
		{.base = data, .len = data_size},
		{.base = mpu6050_state, .len = size},
	};
	// printk("[%s][%d] in_vec[0].base=0x%x, in_vec[0].len=%d\n", __func__, __LINE__, in_vec[0].base, in_vec[0].len);
	// printk("[%s][%d] in_vec[1].base=0x%x, in_vec[1].len=%d\n", __func__, __LINE__, in_vec[1].base, in_vec[1].len);
	// printk("[%s][%d] out_vec[0].base=0x%x, out_vec[0].len=%d\n", __func__, __LINE__, out_vec[0].base, out_vec[0].len);
	// printk("[%s][%d] out_vec[1].base=0x%x, out_vec[1].len=%d\n", __func__, __LINE__, out_vec[1].base, out_vec[1].len);
	handle = psa_connect(TFM_DP_MPU6050_GET_SID, TFM_DP_MPU6050_GET_VERSION);
	if (!PSA_HANDLE_IS_VALID(handle)){
		return PSA_ERROR_GENERIC_ERROR;
	}
	status = psa_call(handle, PSA_IPC_CALL, in_vec, IOVEC_LEN(in_vec), out_vec, IOVEC_LEN(out_vec));
	psa_close(handle);
	// printk("[%s][%d]\n", __func__, __LINE__);
	return status;
}
#else /* defined(CONFIG_TFM_IPC) */
psa_status_t tfm_mpu6050_init(uint8_t *mpu6050_state, uint8_t size)
{
	psa_status_t status;
	psa_handle_t handle;
	psa_invec in_vec[] = {};
	psa_outvec out_vec[] = {
		{.base = mpu6050_state, .len = size},
	};
	printk("[%s][%d] out_vec[0].base=0x%x, out_vec[0].len=%d\n", __func__, __LINE__, out_vec[0].base, out_vec[0].len);
	status = tfm_ns_interface_dispatch(
				(veneer_fn)tfm_dp_secret_digest_req_veneer,
				(uint32_t)in_vec,  IOVEC_LEN(in_vec),
				(uint32_t)out_vec, IOVEC_LEN(out_vec));
	printk("[%s][%d]\n", __func__, __LINE__);
	return status;
}

psa_status_t tfm_mpu6050_fetch(uint8_t *mpu6050_state, uint8_t size){
	psa_status_t status;
	psa_handle_t handle;
	psa_invec in_vec[] = {};
	psa_outvec out_vec[] = {
		{.base = mpu6050_state, .len = size},
	};
	printk("[%s][%d] out_vec[0].base=0x%x, out_vec[0].len=%d\n", __func__, __LINE__, out_vec[0].base, out_vec[0].len);
	status = tfm_ns_interface_dispatch(
				(veneer_fn)tfm_dp_secret_digest_req_veneer,
				(uint32_t)in_vec,  IOVEC_LEN(in_vec),
				(uint32_t)out_vec, IOVEC_LEN(out_vec));
	printk("[%s][%d]\n", __func__, __LINE__);
	return status;
}

psa_status_t tfm_mpu6050_get(uint8_t reg, uint8_t sensor_size, uint8_t *data, uint8_t data_size, uint8_t *mpu6050_state, uint8_t size){
	psa_status_t status;
	psa_handle_t handle;
	psa_invec in_vec[] = {
		{.base = &reg, .len = sizeof(reg)},
		{.base = &sensor_size, .len = sizeof(sensor_size)},
	};
	psa_outvec out_vec[] = {
		{.base = data, .len = data_size},
		{.base = mpu6050_state, .len = size},
	};
	printk("[%s][%d] in_vec[0].base=0x%x, in_vec[0].len=%d\n", __func__, __LINE__, in_vec[0].base, in_vec[0].len);
	printk("[%s][%d] in_vec[1].base=0x%x, in_vec[1].len=%d\n", __func__, __LINE__, in_vec[1].base, in_vec[1].len);
	printk("[%s][%d] out_vec[0].base=0x%x, out_vec[0].len=%d\n", __func__, __LINE__, out_vec[0].base, out_vec[0].len);
	printk("[%s][%d] out_vec[1].base=0x%x, out_vec[1].len=%d\n", __func__, __LINE__, out_vec[1].base, out_vec[1].len);
	status = tfm_ns_interface_dispatch(
				(veneer_fn)tfm_dp_secret_digest_req_veneer,
				(uint32_t)in_vec,  IOVEC_LEN(in_vec),
				(uint32_t)out_vec, IOVEC_LEN(out_vec));
	printk("[%s][%d]\n", __func__, __LINE__);
	return status;
}
#endif /* defined(CONFIG_TFM_IPC) */
