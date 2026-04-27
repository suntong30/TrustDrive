/*
 * Copyright (c) 2016 Intel Corporation
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#include <stdio.h>
#include <zephyr/kernel.h>
#include <zephyr/drivers/gpio.h>

/* 1000 msec = 1 sec */
#define SLEEP_TIME_MS   1000

/* The devicetree node identifier for the "led0" alias. */
#define LED0_NODE DT_ALIAS(led0)
#define SW0_NODE	DT_ALIAS(sw0)

/*
 * A build error on this line means your board is unsupported.
 * See the sample documentation for information on how to fix this.
 */
static const struct gpio_dt_spec led = GPIO_DT_SPEC_GET(LED0_NODE, gpios);
static struct gpio_callback button_cb_data;
static const struct gpio_dt_spec button = GPIO_DT_SPEC_GET_OR(SW0_NODE, gpios,
							      {0});
static int num = 10;
void button_pressed(const struct device *dev, struct gpio_callback *cb,
		    uint32_t pins)
{
	static uint32_t v = 0;
	++v;
	--num;
	gpio_pin_toggle_dt(&led);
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
		*addr = 0x11;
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
	k_msleep(SLEEP_TIME_MS * 10);
	
}

volatile void auxiliary_function()
{
	static uint64_t a = 0;
	++a;
}

int main(void)
{
	int ret;
	bool led_state = true;
	if (!gpio_is_ready_dt(&button)) {
		return 0;
	}

	if (!gpio_is_ready_dt(&led)) {
		return 0;
	}
	init_fun();
	auxiliary_function();

	ret = gpio_pin_configure_dt(&button, GPIO_INPUT);
	if (ret < 0) {
		return 0;
	}
	auxiliary_function();
	ret = gpio_pin_interrupt_configure_dt(&button,
					      GPIO_INT_EDGE_TO_ACTIVE);
	auxiliary_function();
	gpio_init_callback(&button_cb_data, button_pressed, BIT(button.pin));
	auxiliary_function();
	gpio_add_callback(button.port, &button_cb_data);
	auxiliary_function();

	ret = gpio_pin_configure_dt(&led, GPIO_OUTPUT);
	if (ret < 0) {
		return 0;
	}

	auxiliary_function();
	while(num > 0) {};
	auxiliary_function();
	return 0;
}
