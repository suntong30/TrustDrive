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
psa_status_t tfm_sensor_init(uint8_t *state, uint8_t size)
{
	psa_status_t status;
	psa_handle_t handle;
	psa_invec in_vec[] = {};
	psa_outvec out_vec[] = {
		{.base = state, .len = size},
	};
	printk("[%s][%d] out_vec[0].base=0x%x, out_vec[0].len=%d\n", __func__, __LINE__, out_vec[0].base, out_vec[0].len);
	handle = psa_connect(TFM_DP_SENSOR_INIT_SID, TFM_DP_SENSOR_INIT_VERSION);
	if (!PSA_HANDLE_IS_VALID(handle)){
		return PSA_ERROR_GENERIC_ERROR;
	}
	status = psa_call(handle, PSA_IPC_CALL, in_vec, IOVEC_LEN(in_vec), out_vec, IOVEC_LEN(out_vec));
	psa_close(handle);
	printk("[%s][%d]\n", __func__, __LINE__);
	return status;
}

psa_status_t tfm_sensor_read(uint8_t *state, uint8_t size, uint8_t *data, size_t data_size){
	psa_status_t status;
	psa_handle_t handle;
	psa_invec in_vec[] = {};
	psa_outvec out_vec[] = {
		{.base = state, .len = size},
		{.base = data, .len = data_size},
	};
	// printk("[%s][%d] out_vec[0].base=0x%x, out_vec[0].len=%d\n", __func__, __LINE__, out_vec[0].base, out_vec[0].len);
	handle = psa_connect(TFM_DP_SENSOR_READ_SID, TFM_DP_SENSOR_READ_VERSION);
	if (!PSA_HANDLE_IS_VALID(handle)){
		return PSA_ERROR_GENERIC_ERROR;
	}
	status = psa_call(handle, PSA_IPC_CALL, in_vec, IOVEC_LEN(in_vec), out_vec, IOVEC_LEN(out_vec));
	psa_close(handle);
	// printk("[%s][%d]\n", __func__, __LINE__);
	return status;
}
#else /* defined(CONFIG_TFM_IPC) */

#endif /* defined(CONFIG_TFM_IPC) */
