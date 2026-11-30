/*
 * Copyright (c) 2021 Nordic Semiconductor ASA
 *
 * SPDX-License-Identifier: Apache-2.0
 */

// #include <psa/crypto.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include "psa/service.h"
#include "psa_manifest/tfm_dummy_partition.h"
#include "replayer_i2c.h"
#include "replayer_gpio.h"
#include "mpu6050.h"
// #include "mbedtls/debug.h"
#include "tfm_spm_log.h"
#include "tfm_sp_log.h"
#include "replayer_common.h"

#include "tfm_hal_platform.h"
typedef psa_status_t (*dp_func_t)(psa_msg_t *);

static psa_status_t tfm_mpu6050_init(psa_msg_t *msg)
{
	// replayer_gpio_init();
	printf("[DEBUG][%s][%d]\r\n", __func__, __LINE__);
	uint8_t mpu6050_status = 0;

	if (sizeof(mpu6050_status) != msg->out_size[0])
		return PSA_ERROR_BAD_STATE;
	mpu6050_status = mpu6050_init();
	psa_write((psa_handle_t)msg->handle, 0, (uint8_t *)&mpu6050_status, msg->out_size[0]);
	return PSA_SUCCESS;
}

static psa_status_t tfm_mpu6050_fetch(psa_msg_t *msg)
{
	// printf("[DEBUG][%s][%d]\r\n", __func__, __LINE__);
	uint8_t mpu6050_status;
	if (sizeof(mpu6050_status) != msg->out_size[0])
		return PSA_ERROR_BAD_STATE;
	mpu6050_status = mpu6050_sample_fetch(SENSOR_CHAN_ALL);
	psa_write((psa_handle_t)msg->handle, 0, (uint8_t *)&mpu6050_status, msg->out_size[0]);
	return PSA_SUCCESS;
}

static psa_status_t tfm_mpu6050_get(psa_msg_t *msg)
{
	size_t num = 0;
	uint8_t mpu6050_status = 0;
	struct sensor_value sensor_values[20];
	memset(sensor_values, 0, sizeof(struct sensor_value) * 20);
	uint8_t sensor_size;
	uint8_t reg;
	num = psa_read(msg->handle, 0, (void *)&reg, msg->in_size[0]);
	if (num != msg->in_size[0]) {
		return PSA_ERROR_PROGRAMMER_ERROR;
	}
	num = psa_read(msg->handle, 1, (void *)&sensor_size, msg->in_size[1]);
	if (num != msg->in_size[1]) {
		return PSA_ERROR_INVALID_ARGUMENT;
	}
	mpu6050_status = mpu6050_channel_get(reg, &sensor_values[0]);
	if (sizeof(mpu6050_status) != msg->out_size[1])
		return PSA_ERROR_BAD_STATE;
	psa_write((psa_handle_t)msg->handle, 1, (uint8_t *)&mpu6050_status, msg->out_size[1]);
	if (sizeof(struct sensor_value) * sensor_size != msg->out_size[0])
		return PSA_ERROR_INVALID_ARGUMENT;
	psa_write((psa_handle_t)msg->handle, 0, (uint8_t *)&sensor_values[0], msg->out_size[0]);
	return PSA_SUCCESS;
}

static void dp_signal_handle(psa_signal_t signal, dp_func_t pfn)
{
	psa_status_t status;
	psa_msg_t msg;
	// SPMLOG_INFMSG("[DEBUG][dp_signal_handle]\r\n");
    // LOG_ERRFMT("[INF][%s] Provision entropy seed...\r\n", __func__);
	status = psa_get(signal, &msg);
	switch (msg.type) {
	case PSA_IPC_CONNECT:
		// printf("[DEBUG][%s][%d]\r\n", __func__, __LINE__);
		psa_reply(msg.handle, PSA_SUCCESS);
		break;
	case PSA_IPC_CALL:
		// printf("[DEBUG][%s][%d]\r\n", __func__, __LINE__);
		status = pfn(&msg);
		psa_reply(msg.handle, status);
		break;
	case PSA_IPC_DISCONNECT:
		// printf("[DEBUG][%s][%d]\r\n", __func__, __LINE__);
		psa_reply(msg.handle, PSA_SUCCESS);
		break;
	default:
		// printf("[DEBUG][%s][%d]\r\n", __func__, __LINE__);
		psa_panic();
	}
}


int init_fun()
{
#define BASE_ADDR_SPU 	(0x50003000)
#define FLASH_REGION 	(0x600)
#define RAM_REGION 		(0x700)
#define PERIPHID_REGION (0x800)
#define EXTDOMAIN_REGION 	(0x440)
#define DPPI_REGION 	(0x480)
#define GPIOPORT_REGION (0x4C0)
#define STEP 			(0x4)
#define NUM 			(64)
#define NETWORK			(0x50005000)
#define NETWORK_FORCEOFF	(0x614)
#define XIP_CTL			(0x5002B000)
#define XIPEN			(0x54C)
	volatile uint32_t *addr;
	printf("********SPU*******\r\n");
	addr = (uint32_t *)(BASE_ADDR_SPU + 0x100);
	printf("[EVENTS_RAMACCERR] 0x%x:0x%x\r\n", addr, *addr);
	addr = (uint32_t *)(BASE_ADDR_SPU + 0x104);
	printf("[EVENTS_FLASHACCERR] 0x%x:0x%x\r\n", addr, *addr);
	addr = (uint32_t *)(BASE_ADDR_SPU + 0x108);
	printf("[EVENTS_PERIPHACCERR] 0x%x:0x%x\r\n", addr, *addr);
	addr = (uint32_t *)(BASE_ADDR_SPU + 0x180);
	printf("[PUBLISH_RAMACCERR] 0x%x:0x%x\r\n", addr, *addr);
	addr = (uint32_t *)(BASE_ADDR_SPU + 0x184);
	printf("[PUBLISH_FLASHACCERR] 0x%x:0x%x\r\n", addr, *addr);
	addr = (uint32_t *)(BASE_ADDR_SPU + 0x188);
	printf("[PUBLISH_PERIPHACCERR] 0x%x:0x%x\r\n", addr, *addr);
	addr = (uint32_t *)(BASE_ADDR_SPU + 0x300);
	printf("[INTEN] 0x%x:0x%x\r\n", addr, *addr);
	addr = (uint32_t *)(BASE_ADDR_SPU + 0x304);
	printf("[INTENSET] 0x%x:0x%x\r\n", addr, *addr);
	addr = (uint32_t *)(BASE_ADDR_SPU + 0x308);
	printf("[INTENCLR] 0x%x:0x%x\r\n", addr, *addr);

	addr = (uint32_t *)(BASE_ADDR_SPU + 0x400);
	printf("[CAP] 0x%x:0x%x\r\n", addr, *addr);
	addr = (uint32_t *)(BASE_ADDR_SPU + 0x404);
	printf("[CPULOCK] 0x%x:0x%x\r\n", addr, *addr);
	for (int i = 0; i < 1; ++i)
	{
		addr = (uint32_t *)(BASE_ADDR_SPU + 0x440 + 0x4 * i);
		printf("[EXTDOMAIN[%d].PERM] 0x%x:0x%x\r\n", i, addr, *addr);
	}
	for (int i = 0; i < 1; ++i)
	{
		addr = (uint32_t *)(BASE_ADDR_SPU + 0x480 + 0x4 * i);
		printf("[DPPI[%d].PERM] 0x%x:0x%x\r\n", i, addr, *addr);
	}
	for (int i = 0; i < 1; ++i)
	{
		addr = (uint32_t *)(BASE_ADDR_SPU + 0x484 + 0x4 * i);
		printf("[DPPI[%d].LOCK] 0x%x:0x%x\r\n", i, addr, *addr);
	}
	for (int i = 0; i < 1; ++i)
	{
		addr = (uint32_t *)(BASE_ADDR_SPU + 0x4C0 + 0x4 * i);
		printf("[GPIOPORT[%d].PERM] 0x%x:0x%x\r\n", i, addr, *addr);
	}
	for (int i = 0; i < 1; ++i)
	{
		addr = (uint32_t *)(BASE_ADDR_SPU + 0x4C4 + 0x4 * i);
		printf("[GPIOPORT[%d].LOCK] 0x%x:0x%x\r\n", i, addr, *addr);
	}
	for (int i = 0; i < 2; ++i)
	{
		addr = (uint32_t *)(BASE_ADDR_SPU + 0x500 + 0x8 * i);
		printf("[FLASHNSC[%d].PERM] 0x%x:0x%x\r\n", i, addr, *addr);
	}
	
	for (int i = 0; i < 2; ++i)
	{
		addr = (uint32_t *)(BASE_ADDR_SPU + 0x504 + 0x8 * i);
		printf("[FLASHNSC[%d].SIZE] 0x%x:0x%x\r\n", i, addr, *addr);
	}

	for (int i = 0; i < 2; ++i)
	{
		addr = (uint32_t *)(BASE_ADDR_SPU + 0x540 + 0x8 * i);
		printf("[RAMNSC[%d].PERM] 0x%x:0x%x\r\n", i, addr, *addr);
	}
	
	for (int i = 0; i < 2; ++i)
	{
		addr = (uint32_t *)(BASE_ADDR_SPU + 0x544 + 0x8 * i);
		printf("[RAMNSC[%d].SIZE] 0x%x:0x%x\r\n", i, addr, *addr);
	}
	for (int i = 0; i < 64; ++i)
	{
		addr = (uint32_t *)(BASE_ADDR_SPU + 0x600 + 0x4 * i);
		printf("[FLASHREGION[%d].PERM] 0x%x:0x%x\r\n", i, addr, *addr);
	}
	
	for (int i = 0; i < 64; ++i)
	{
		addr = (uint32_t *)(BASE_ADDR_SPU + 0x700 + 0x4 * i);
		printf("[RAMREGION[%d].PERM] 0x%x:0x%x\r\n", i, addr, *addr);
	}
	for (int i = 0; i < 255; ++i)
	{
		addr = (uint32_t *)(BASE_ADDR_SPU + 0x800 + 0x4 * i);
		printf("[PERIPHID[%d].PERM] 0x%x:0x%x\r\n", i, addr, *addr);
		if (i > 9 && i < 13)
		{
			*addr |= 0x30;
			printf("[PERIPHID[%d].PERM] 0x%x:0x%x\r\n", i, addr, *addr);
		}

	}
	
	// printf("********PERIPHID[n].PERM*******\r\n");
	// for (int i = 0; i < 256; ++i)
	// {
	// 	addr = (uint32_t *)(BASE_ADDR_SPU + PERIPHID_REGION + i * STEP);
	// 	printf("0x%x\t", *addr);
	// 	if (((i + 1) % 8) == 0)
	// 		printf("\r\n");
	// }
	printf("********EXTDOMAIN*******\r\n");
	for (int i = 0; i < 1; ++i)
	{
		addr = (uint32_t *)(BASE_ADDR_SPU + EXTDOMAIN_REGION + i * STEP * 2);
		printf("0x%x\t", *addr);
		// *addr |= 0x10;
		printf("0x%x\r\n", *addr);
	}
	// printf("*********XIP********\n");
	// addr = (uint32_t *)(XIP_CTL + XIPEN);
	// printf("0x%x\t", *addr);
	// *addr = 0x0;
	// printf("0x%x\n", *addr);
	printf("***********************\r\n");
}

psa_status_t tfm_dp_req_mngr_init(void)
{
	init_fun();
	psa_signal_t signals = 0;
	replayer_gpio_init();
	// SPMLOG_INFMSGVAL("[INF][tfm_dp_req_mngr_init] LINE =", __LINE__);
	printf("[DEBUG][%s][%d]\r\n", __func__, __LINE__);
	replayer_gpio_init();
	printf("[DEBUG][%s][%d]\r\n", __func__, __LINE__);
	replayer_i2c_init();
	// SPMLOG_INFMSG("[INF][tfm_dp_req_mngr_init] [137]\r\n");
	printf("[DEBUG][%s][%d]\r\n", __func__, __LINE__);
	// mpu6050_init();
	printf("[%s][%d]\r\n", __func__, __LINE__);
    LOG_ERRFMT("[INF][%s] Provision entropy seed...\r\n", __func__);
	printf("[%s][%d]tfm_hal_get_ns_entry_point: 0x%x\r\n", __func__, __LINE__, tfm_hal_get_ns_entry_point());
	print_common();
	while (1) {
		signals = psa_wait(PSA_WAIT_ANY, PSA_BLOCK);
		if (signals & TFM_DP_MPU6050_INIT_SIGNAL) {
			dp_signal_handle(TFM_DP_MPU6050_INIT_SIGNAL, tfm_mpu6050_init);
		} 
		else if (signals & TFM_DP_MPU6050_FETCH_SIGNAL)
		{
			dp_signal_handle(TFM_DP_MPU6050_FETCH_SIGNAL, tfm_mpu6050_fetch);
		}
		else if (signals & TFM_DP_MPU6050_GET_SIGNAL)
		{
			dp_signal_handle(TFM_DP_MPU6050_GET_SIGNAL, tfm_mpu6050_get);
		}
		else 
		{
			psa_panic();
		}
	}

	return PSA_ERROR_SERVICE_FAILURE;
}
