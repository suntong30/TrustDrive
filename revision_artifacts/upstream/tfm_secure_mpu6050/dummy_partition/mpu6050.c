/*
 * Copyright (c) 2016 Intel Corporation
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#define DT_DRV_COMPAT invensense_mpu6050

// #include <zephyr/drivers/i2c.h>
// #include <zephyr/init.h>
// #include <zephyr/sys/byteorder.h>
// #include <zephyr/drivers/sensor.h>
// #include <zephyr/logging/log.h>

#include <stdint.h>

#include "replayer_i2c.h"
#include "mpu6050.h"

#define EINVAL  (1)
#define EIO		(5)

#define CONFIG_MPU6050_ACCEL_FS (2)
#define CONFIG_MPU6050_GYRO_FS (250)
struct mpu6050_data driver_data;

#define DEVICE (0x68)
int i2c_reg_write_byte_dt(uint8_t reg_addr, uint8_t value)
{
	return replayer_i2c_write(DEVICE, reg_addr, &value, 1);
}

int i2c_reg_update_byte_dt(uint8_t reg_addr, uint8_t mask, uint8_t value)
{
	uint8_t old_value, new_value;
	int rc = replayer_i2c_write_read(DEVICE, reg_addr, &old_value, 1);
	if (rc != 0)
		return rc;
	new_value = (old_value & ~mask) | (value & mask);
	if (new_value == old_value)
		return 0;
	return replayer_i2c_write(DEVICE, reg_addr, &new_value, 1);
}

// LOG_MODULE_REGISTER(MPU6050, CONFIG_SENSOR_LOG_LEVEL);

/* see "Accelerometer Measurements" section from register map description */
static void mpu6050_convert_accel(struct sensor_value *val, int16_t raw_val,
				  uint16_t sensitivity_shift)
{
	int64_t conv_val;

	conv_val = ((int64_t)raw_val * SENSOR_G) >> sensitivity_shift;
	val->val1 = conv_val / 1000000;
	val->val2 = conv_val % 1000000;
}

/* see "Gyroscope Measurements" section from register map description */
static void mpu6050_convert_gyro(struct sensor_value *val, int16_t raw_val,
				 uint16_t sensitivity_x10)
{
	int64_t conv_val;

	conv_val = ((int64_t)raw_val * SENSOR_PI * 10) /
		   (sensitivity_x10 * 180U);
	val->val1 = conv_val / 1000000;
	val->val2 = conv_val % 1000000;
}

/* see "Temperature Measurement" section from register map description */
static inline void mpu6050_convert_temp(enum mpu6050_device_type device_type,
					struct sensor_value *val,
					int16_t raw_val)
{
	int64_t tmp_val = (int64_t)raw_val * 1000000;

	switch (device_type) {
	case DEVICE_TYPE_MPU6500:
		tmp_val = (tmp_val * 1000 / 333870) + 21000000;
		break;

	case DEVICE_TYPE_MPU6050:
	default:
		tmp_val = (tmp_val / 340) + 36000000;
	};

	val->val1 = tmp_val / 1000000;
	val->val2 = tmp_val % 1000000;
}

// static int mpu6050_channel_get(const struct device *dev,
int mpu6050_channel_get(
			       enum sensor_channel chan,
			       struct sensor_value *val)
{
	struct mpu6050_data *drv_data = &driver_data;

	switch (chan) {
	case SENSOR_CHAN_ACCEL_XYZ:
		mpu6050_convert_accel(val, drv_data->accel_x,
				      drv_data->accel_sensitivity_shift);
		mpu6050_convert_accel(val + 1, drv_data->accel_y,
				      drv_data->accel_sensitivity_shift);
		mpu6050_convert_accel(val + 2, drv_data->accel_z,
				      drv_data->accel_sensitivity_shift);
		break;
	case SENSOR_CHAN_ACCEL_X:
		mpu6050_convert_accel(val, drv_data->accel_x,
				      drv_data->accel_sensitivity_shift);
		break;
	case SENSOR_CHAN_ACCEL_Y:
		mpu6050_convert_accel(val, drv_data->accel_y,
				      drv_data->accel_sensitivity_shift);
		break;
	case SENSOR_CHAN_ACCEL_Z:
		mpu6050_convert_accel(val, drv_data->accel_z,
				      drv_data->accel_sensitivity_shift);
		break;
	case SENSOR_CHAN_GYRO_XYZ:
		mpu6050_convert_gyro(val, drv_data->gyro_x,
				     drv_data->gyro_sensitivity_x10);
		mpu6050_convert_gyro(val + 1, drv_data->gyro_y,
				     drv_data->gyro_sensitivity_x10);
		mpu6050_convert_gyro(val + 2, drv_data->gyro_z,
				     drv_data->gyro_sensitivity_x10);
		break;
	case SENSOR_CHAN_GYRO_X:
		mpu6050_convert_gyro(val, drv_data->gyro_x,
				     drv_data->gyro_sensitivity_x10);
		break;
	case SENSOR_CHAN_GYRO_Y:
		mpu6050_convert_gyro(val, drv_data->gyro_y,
				     drv_data->gyro_sensitivity_x10);
		break;
	case SENSOR_CHAN_GYRO_Z:
		mpu6050_convert_gyro(val, drv_data->gyro_z,
				     drv_data->gyro_sensitivity_x10);
		break;
	case SENSOR_CHAN_DIE_TEMP:
		mpu6050_convert_temp(drv_data->device_type, val, drv_data->temp);
		break;
	default:
		return -1;
	}
	return 0;
}
#define sys_be16_to_cpu(val) (val)

// static int mpu6050_sample_fetch(const struct device *dev,
int mpu6050_sample_fetch(
				enum sensor_channel chan)
{
	struct mpu6050_data *drv_data = &driver_data;
	// const struct mpu6050_config *cfg = dev->config;
	int16_t buf[7];
	uint8_t status = 0;
#ifndef CONFIG_MPU6050_TRIGGER
	do {
		replayer_i2c_write_read(0x68, 0x3A, &status, 0x1);
		// i2c_reg_read_byte_dt(&cfg->i2c, 0x3A, &status);
		status = status & 0x1;
	}while (status == 0);
#endif
	int ret = 0;
	int num = 0;
	do {
		ret = replayer_i2c_write_read(0x68, MPU6050_REG_DATA_START, (uint8_t *)buf, 14);
		// ret = i2c_burst_read_dt(&cfg->i2c, MPU6050_REG_DATA_START, (uint8_t *)buf, 14);
		++num;
	}while(ret < 0);

	drv_data->accel_x = sys_be16_to_cpu(buf[0]);
	drv_data->accel_y = sys_be16_to_cpu(buf[1]);
	drv_data->accel_z = sys_be16_to_cpu(buf[2]);
	drv_data->temp = sys_be16_to_cpu(buf[3]);
	drv_data->gyro_x = sys_be16_to_cpu(buf[4]);
	drv_data->gyro_y = sys_be16_to_cpu(buf[5]);
	drv_data->gyro_z = sys_be16_to_cpu(buf[6]);
	if (ret < 0)
		return -5;
	return 0;
}

// int mpu6050_init(const struct device *dev)
int mpu6050_init()
{
	struct mpu6050_data *drv_data = &driver_data;
	// const struct mpu6050_config *cfg = dev->config;

	uint8_t id, i;

	// if (!device_is_ready(cfg->i2c.bus)) {
	// 	LOG_ERR("Bus device is not ready");
	// 	return -ENODEV;
	// }

	/* check chip ID */
	if (replayer_i2c_write_read(0x68, MPU6050_REG_CHIP_ID, &id, 0x1) < 0)
	{
		return -EIO;
	}

	if (id == MPU6050_CHIP_ID || id == MPU9250_CHIP_ID || id == MPU6880_CHIP_ID) {
		// LOG_DBG("MPU6050/MPU9250/MPU6880 detected");
		drv_data->device_type = DEVICE_TYPE_MPU6050;
	} else if (id == MPU6500_CHIP_ID) {
		// LOG_DBG("MPU6500 detected");
		drv_data->device_type = DEVICE_TYPE_MPU6500;
	} else {
		// LOG_ERR("Invalid chip ID.");
		return -EINVAL;
	}

	/* wake up chip */
	// if (i2c_reg_update_byte_dt(&cfg->i2c, MPU6050_REG_PWR_MGMT1,
	if (i2c_reg_update_byte_dt(MPU6050_REG_PWR_MGMT1,
				   MPU6050_SLEEP_EN, 0) < 0) {
		// LOG_ERR("Failed to wake up chip.");
		return -EIO;
	}

	/* set accelerometer full-scale range */
	for (i = 0U; i < 4; i++) {
		if (BIT(i+1) == CONFIG_MPU6050_ACCEL_FS) {
			break;
		}
	}

	if (i == 4U) {
		// LOG_ERR("Invalid value for accel full-scale range.");
		return -EINVAL;
	}

	// if (i2c_reg_write_byte_dt(&cfg->i2c, MPU6050_REG_ACCEL_CFG, i << MPU6050_ACCEL_FS_SHIFT) < 0) {
	if (i2c_reg_write_byte_dt(MPU6050_REG_ACCEL_CFG, i << MPU6050_ACCEL_FS_SHIFT) < 0) {
		// LOG_ERR("Failed to write accel full-scale range.");
		return -EIO;
	}


	drv_data->accel_sensitivity_shift = 14 - i;

	/* set gyroscope full-scale range */
	for (i = 0U; i < 4; i++) {
		if (BIT(i) * 250 == CONFIG_MPU6050_GYRO_FS) {
			break;
		}
	}

	if (i == 4U) {
		// LOG_ERR("Invalid value for gyro full-scale range.");
		return -EINVAL;
	}

	// if (i2c_reg_write_byte_dt(&cfg->i2c, MPU6050_REG_GYRO_CFG, i << MPU6050_GYRO_FS_SHIFT) < 0) {
	if (i2c_reg_write_byte_dt(MPU6050_REG_GYRO_CFG, i << MPU6050_GYRO_FS_SHIFT) < 0) {
		// LOG_ERR("Failed to write gyro full-scale range.");
		return -EIO;
	}

	drv_data->gyro_sensitivity_x10 = mpu6050_gyro_sensitivity_x10[i];
	// if (i2c_reg_write_byte_dt(&cfg->i2c, MPU6050_DLPF, 1) < 0) {
	if (i2c_reg_write_byte_dt(MPU6050_DLPF, 1) < 0) {
	// if (i2c_reg_write_byte_dt(MPU6050_DLPF, 0) < 0) {
		// LOG_ERR("Failed to write sample reate full-scale range.");
		return -EIO;
	}

	if (i2c_reg_write_byte_dt(MPU6050_SMPRT_DIV, 0x7) < 0) {
	// if (i2c_reg_write_byte_dt(MPU6050_SMPRT_DIV, 0x1) < 0) {
	// if (i2c_reg_write_byte_dt(MPU6050_SMPRT_DIV, 0x0) < 0) {
		// LOG_ERR("Failed to write sample reate full-scale range.");
		return -EIO;
	}


#ifdef CONFIG_MPU6050_TRIGGER
	if (cfg->int_gpio.port) {
		if (mpu6050_init_interrupt(dev) < 0) {
			LOG_DBG("Failed to initialize interrupts.");
			return -EIO;
		}
		// else{
			// printf("Success initialize interrupts.\n");
		// }
	}
#endif

	return 0;
}
