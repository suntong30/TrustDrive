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
#include "replayer_gpio.h"
#include "replayer_i2c.h"
#include "tfm_plat_test.h"
#include "tfm_plat_defs.h"
#include "tfm_sp_log.h"

#include "mpl3115a2.h"
#include "mpl3115a2_params.h"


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
		if (i > 10 && i < 12)
		{
			*addr |= 0x30;
			printf("[PERIPHID[%d].PERM] 0x%x:0x%x\r\n", i, addr, *addr);
		}

	}
	printf("********EXTDOMAIN*******\r\n");
	for (int i = 0; i < 1; ++i)
	{
		addr = (uint32_t *)(BASE_ADDR_SPU + EXTDOMAIN_REGION + i * STEP * 2);
		printf("0x%x\t", *addr);
		printf("0x%x\r\n", *addr);
	}
	printf("***********************\r\n");
}

typedef psa_status_t (*dp_func_t)(psa_msg_t *);


mpl3115a2_t dev;
mpl3115a2_params_t params;
static psa_status_t tfm_sensor_init(psa_msg_t *msg)
{
	int sensor_status = 0;
	if (sizeof(sensor_status) != msg->out_size[0])
		return PSA_ERROR_BAD_STATE;
	sensor_status = mpl3115a2_init(&dev, &params);
	psa_write((psa_handle_t)msg->handle, 0, (uint8_t *)&sensor_status, msg->out_size[0]);
	return PSA_SUCCESS;
}

static psa_status_t tfm_sensor_read(psa_msg_t *msg)
{
	int sensor_status = 0;
	mpl3115a2_data_t data;
	if (sizeof(sensor_status) != msg->out_size[0])
		return PSA_ERROR_BAD_STATE;
	while(mpl3115a2_is_ready(&dev) == 0) {}
	mpl3115a2_read_pressure(&dev, &data.pres, &data.status);
	mpl3115a2_read_temp(&dev, &data.temp);
	psa_write((psa_handle_t)msg->handle, 0, (uint8_t *)&sensor_status, msg->out_size[0]);
	if (sizeof(data) != msg->out_size[1])
		return PSA_ERROR_INVALID_ARGUMENT;
	psa_write((psa_handle_t)msg->handle, 1, (uint8_t *)&data, msg->out_size[1]);
	return PSA_SUCCESS;
}

static void dp_signal_handle(psa_signal_t signal, dp_func_t pfn)
{
	psa_status_t status;
	psa_msg_t msg;
	status = psa_get(signal, &msg);
	switch (msg.type) {
	case PSA_IPC_CONNECT:
		psa_reply(msg.handle, PSA_SUCCESS);
		break;
	case PSA_IPC_CALL:
		status = pfn(&msg);
		psa_reply(msg.handle, status);
		break;
	case PSA_IPC_DISCONNECT:
		psa_reply(msg.handle, PSA_SUCCESS);
		break;
	default:
		psa_panic();
	}
}

void test(){
	int print_num = 50;
	int num = 0;
	int idx = 0;
	mpl3115a2_data_t data;
	while(1)
	{
		while(mpl3115a2_is_ready(&dev) == 0) {}
		mpl3115a2_read_pressure(&dev, &data.pres, &data.status);
		mpl3115a2_read_temp(&dev, &data.temp);
		++num;
		if (num == print_num)
		{
			printf("[%d][%d]\r\n", print_num, idx);
			num = 0;
			++idx;
			if (idx % 5 == 0)
				print_num *= 2;
		}
	}
}
psa_status_t tfm_dp_req_mngr_init(void)
{
	init_fun();
	psa_signal_t signals = 0;
	replayer_gpio_init();
	printf("[DEBUG][%s][%d]\r\n", __func__, __LINE__);
	replayer_gpio_init();
	printf("[DEBUG][%s][%d]\r\n", __func__, __LINE__);
	replayer_i2c_init();
	printf("[DEBUG][%s][%d]\r\n", __func__, __LINE__);
	params = mpl3115a2_params[0];
	mpl3115a2_init(&dev, &params);
	printf("[%s][%d]\r\n", __func__, __LINE__);
	// test();
	while (1) {
		signals = psa_wait(PSA_WAIT_ANY, PSA_BLOCK);
		if (signals & TFM_DP_SENSOR_INIT_SIGNAL) {
			dp_signal_handle(TFM_DP_SENSOR_INIT_SIGNAL, tfm_sensor_init);
		} 
		else if (signals & TFM_DP_SENSOR_READ_SIGNAL)
		{
			dp_signal_handle(TFM_DP_SENSOR_READ_SIGNAL, tfm_sensor_read);
		}
		else 
		{
			psa_panic();
		}
	}

	return PSA_ERROR_SERVICE_FAILURE;
}
