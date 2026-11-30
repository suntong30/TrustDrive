/*
 * Copyright (c) 2021 Nordic Semiconductor ASA.
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#include <zephyr/kernel.h>
#include <tfm_ns_interface.h>
#include "dummy_partition.h"
#include "mpu6050.h"
#include "math.h"
#include "hello.h"
#include "replayer_common.h"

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
static inline double sensor_value_to_double(const struct sensor_value *val)
{
	return (double)val->val1 + (double)val->val2 / 1000000;
}
int main(void)
{
	print_common();
	uint8_t led_pin = 28;
	uint8_t status = 1;
	uint8_t return_status = 0;
	psa_status_t psa_status = tfm_mpu6050_init(&return_status, 1);
	if (psa_status != PSA_SUCCESS)
	{
		printk("[%s][%d]\n", __func__, __LINE__);
		printk("No valid pin, received expected error code: %d, %d\n", psa_status, return_status);
	}
	else
	{
		printk("[%s][%d]\n", __func__, __LINE__);
		printk("return_status: %d\n", return_status);
	}
	printk("**************************************\n");
	int num = 0;
	struct sensor_value temperature = {
		.val1 = 0,
		.val2 = 0
	};
	struct sensor_value accel[3];
	memset(accel, 0, sizeof(struct sensor_value) * 3);
	struct sensor_value gyro[3];
	memset(gyro, 0, sizeof(struct sensor_value) * 3);
	while (1)
	{
		psa_status_t psa_status = tfm_mpu6050_fetch(&return_status, 1);
		if (psa_status != PSA_SUCCESS)
		{
			printk("[%s][%d]\n", __func__, __LINE__);
			printk("No valid pin, received expected error code: %d, %d\n", psa_status, return_status);
			continue;
		}
		if (return_status != 0)
			continue;
		psa_status = tfm_mpu6050_get(SENSOR_CHAN_ACCEL_XYZ, 3, (uint8_t *)accel, sizeof(struct sensor_value) * 3, &return_status, 1);
		psa_status |= tfm_mpu6050_get(SENSOR_CHAN_DIE_TEMP, 1, (uint8_t *)&temperature, sizeof(struct sensor_value) * 1, &return_status, 1);
		psa_status |= tfm_mpu6050_get(SENSOR_CHAN_GYRO_XYZ, 3, (uint8_t *)gyro, sizeof(struct sensor_value) * 3, &return_status, 1);
		if (psa_status != PSA_SUCCESS)
		{
			printk("[%s][%d]\n", __func__, __LINE__);
			printk("No valid pin, received expected error code: %d, %d\n", psa_status, return_status);
		}
		if (return_status == 0)
			++num;		
		if (return_status == 0 && (num % 100 == 0))
		{
			printf("[%s]:%d.%d Cel\n"
		       "  accel %d.%d %d.%d %d.%d m/s/s\n"
		       "  gyro  %d.%d %d.%d %d.%d rad/s\n",
		       now_str(),
		       (temperature.val1), abs(temperature.val2 / 1000),
		       (accel[0].val1), abs(accel[0].val2 / 1000),
		       (accel[1].val1), abs(accel[1].val2 / 1000),
		       (accel[2].val1), abs(accel[2].val2 / 1000),
		       (gyro[0].val1), abs(gyro[0].val2 / 1000),
		       (gyro[1].val1), abs(gyro[1].val2 / 1000),
		       (gyro[2].val1), abs(gyro[2].val2 / 1000));
		}			
		// k_msleep(1000);
	}
}
