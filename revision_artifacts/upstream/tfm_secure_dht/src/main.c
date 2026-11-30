/*
 * Copyright (c) 2021 Nordic Semiconductor ASA.
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#include <zephyr/kernel.h>
#include <tfm_ns_interface.h>
#include "dummy_partition.h"
#include "dht.h"
#include "math.h"

static const char *now_str(void)
{
	static char buf[16]; /* ...HH:MM:SS.MMM */
	uint32_t now = k_uptime_get_32();
	unsigned int ms = now % MSEC_PER_SEC;
	unsigned int s;
	unsigned int min;
	unsigned int h;

	now /= MSEC_PER_SEC;
	s = now % 60U;
	now /= 60U;
	min = now % 60U;
	now /= 60U;
	h = now;

	snprintf(buf, sizeof(buf), "%u:%02u:%02u.%03u",
		 h, min, s, ms);
	return buf;
}
#define SLEEP_TIME_MS   1000

int main(void)
{
	uint8_t led_pin = 28;
	uint8_t status = 1;
	int return_status = 0;
	psa_status_t psa_status;
	// printk("[%s][%d]\n", __func__, __LINE__);
	// psa_status_t psa_status = tfm_sensor_init(&return_status, sizeof(return_status));
	// if (psa_status != PSA_SUCCESS)
	// {
	// 	printk("[%s][%d]\n", __func__, __LINE__);
	// 	printk("No valid pin, received expected error code: %d, %d\n", psa_status, return_status);
	// 	return 0;
	// }
	// else
	// {
	// 	printk("[%s][%d]\n", __func__, __LINE__);
	// 	printk("return_status: %d\n", return_status);
	// }
	printk("**************************************\n");
	dht_data_t data;
	int8_t dtemp = 0;
	memset(&data, 0, sizeof(dht_data_t));
	while (1)
	{
		printf("[p]\r\n");
		psa_status = tfm_sensor_read(&return_status, sizeof(return_status), &data, sizeof(data));
		printf("[e]\r\n");
		if (psa_status != PSA_SUCCESS)
		{
			printk("[%s][%d]\n", __func__, __LINE__);
			printk("No valid pin, received expected error code: %d, %d\n", psa_status, return_status);
			continue;
		}
		printf("[%s]: temperature: %d, humidity: %d\r\n", now_str(), data.temperature, data.humidity);
		// k_msleep(SLEEP_TIME_MS);

	}
	return 0;
}
