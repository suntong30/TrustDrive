/* Native Zephyr transactions for the revision corpus and operation-growth study.
 * MPU operations use the existing RTOS I2C driver. They expose fixed raw
 * register-read APIs; they do not claim to preserve sensor_channel_get's ABI.
 * SPI commands are release-from-sleep and JEDEC-ID reads only: no erase/program.
 */
#include <zephyr/kernel.h>
#include <zephyr/device.h>
#include <zephyr/drivers/adc.h>
#include <zephyr/drivers/gpio.h>
#include <zephyr/drivers/i2c.h>
#include <zephyr/drivers/sensor.h>
#include <zephyr/drivers/spi.h>
#include <hal/nrf_saadc.h>
#include <hal/nrf_timer.h>
#include <string.h>

#define TD_OPERATIONS 7u
#define TD_REPEATS 30u
static const struct device *const mpu = DEVICE_DT_GET(DT_NODELABEL(mpu6050));
static const struct device *const bus = DEVICE_DT_GET(DT_NODELABEL(i2c1));
static const struct device *const adc = DEVICE_DT_GET(DT_NODELABEL(adc));
static const struct spi_dt_spec flash = SPI_DT_SPEC_GET(DT_NODELABEL(td_flash),
    SPI_OP_MODE_MASTER | SPI_WORD_SET(8) | SPI_TRANSFER_MSB, 0);
static const struct device *const gpio = DEVICE_DT_GET(DT_NODELABEL(gpio0));

uint8_t td_output[16] __attribute__((aligned(4)));
uint32_t td_output_length;
static const uint8_t mpu_registers[5] = {0x3b, 0x75, 0x41, 0x3b, 0x43};
static const uint8_t mpu_lengths[5] = {14, 1, 2, 6, 6};
static int setup_mpu, setup_adc, setup_spi;
struct td_native_row {
    uint32_t operation;
    int32_t result;
    uint32_t elapsed_us, length;
    uint8_t output[16];
};
volatile struct {
    uint32_t magic, version, clock_hz, planned, count, failures, completed;
    struct td_native_row rows[TD_OPERATIONS * TD_REPEATS];
} td_extension_evidence;

static uint32_t timestamp(void)
{
    nrf_timer_task_trigger(NRF_TIMER1, NRF_TIMER_TASK_CAPTURE0);
    return nrf_timer_cc_get(NRF_TIMER1, 0);
}

static void timer_init(void)
{
    nrf_timer_task_trigger(NRF_TIMER1, NRF_TIMER_TASK_STOP);
    nrf_timer_int_disable(NRF_TIMER1, 0xffffffffu);
    nrf_timer_shorts_disable(NRF_TIMER1, 0xffffffffu);
    nrf_timer_mode_set(NRF_TIMER1, NRF_TIMER_MODE_TIMER);
    nrf_timer_bit_width_set(NRF_TIMER1, NRF_TIMER_BIT_WIDTH_32);
    nrf_timer_prescaler_set(NRF_TIMER1, 4);
    nrf_timer_task_trigger(NRF_TIMER1, NRF_TIMER_TASK_CLEAR);
    nrf_timer_task_trigger(NRF_TIMER1, NRF_TIMER_TASK_START);
}

__attribute__((noinline)) int td_mpu_read(uint32_t operation)
{
    if (operation >= 5) {
        return -EINVAL;
    }
    td_output_length = mpu_lengths[operation];
    return i2c_burst_read(bus, 0x68, mpu_registers[operation], td_output, td_output_length);
}

__attribute__((noinline)) int td_adc_read(void)
{
    struct adc_sequence sequence = {
        .channels = 1, .buffer = td_output, .buffer_size = 2,
        .resolution = 12, .oversampling = 0, .calibrate = false,
    };
    td_output_length = 2;
    return adc_read(adc, &sequence);
}

__attribute__((noinline)) int td_spi_read(void)
{
    uint8_t command[4] = {0x9f, 0, 0, 0};
    struct spi_buf tx = {.buf = command, .len = sizeof(command)};
    struct spi_buf rx = {.buf = td_output, .len = 4};
    struct spi_buf_set txs = {.buffers = &tx, .count = 1};
    struct spi_buf_set rxs = {.buffers = &rx, .count = 1};
    td_output_length = 4;
    return spi_transceive_dt(&flash, &txs, &rxs);
}

__attribute__((noinline)) int td_transaction(uint32_t operation)
{
    memset(td_output, 0, sizeof(td_output));
    td_output_length = 0;
    if (operation < 5) {
        return setup_mpu ? setup_mpu : td_mpu_read(operation);
    }
    if (operation == 5) {
        return setup_adc ? setup_adc : td_adc_read();
    }
    if (operation == 6) {
        return setup_spi ? setup_spi : td_spi_read();
    }
    return -EINVAL;
}

static int prepare_adc(void)
{
    if (!device_is_ready(adc)) {
        return -ENODEV;
    }
    struct adc_channel_cfg channel = {
        .gain = ADC_GAIN_1_6, .reference = ADC_REF_INTERNAL,
        .acquisition_time = ADC_ACQ_TIME(ADC_ACQ_TIME_MICROSECONDS, 10),
        .channel_id = 0, .differential = 0, .input_positive = NRF_SAADC_INPUT_VDD,
    };
    int rc = adc_channel_setup(adc, &channel);
    if (rc) {
        return rc;
    }
    int16_t warmup;
    struct adc_sequence sequence = {
        .channels = 1, .buffer = &warmup, .buffer_size = sizeof(warmup),
        .resolution = 12, .calibrate = true,
    };
    return adc_read(adc, &sequence);
}

static int prepare_spi(void)
{
    if (!spi_is_ready_dt(&flash) || !device_is_ready(gpio)) {
        return -ENODEV;
    }
    /* Board flash IO2/IO3 are WP/HOLD in ordinary single-lane SPI. */
    int rc = gpio_pin_configure(gpio, 15, GPIO_OUTPUT_HIGH);
    if (!rc) {
        rc = gpio_pin_configure(gpio, 16, GPIO_OUTPUT_HIGH);
    }
    if (rc) {
        return rc;
    }
    uint8_t release = 0xab;
    struct spi_buf tx = {.buf = &release, .len = 1};
    struct spi_buf_set txs = {.buffers = &tx, .count = 1};
    rc = spi_write_dt(&flash, &txs);
    k_busy_wait(50);
    return rc;
}

int main(void)
{
    timer_init();
    setup_mpu = device_is_ready(mpu) && device_is_ready(bus) ? 0 : -ENODEV;
    setup_adc = prepare_adc();
    setup_spi = prepare_spi();
    printk("TD_EXT_SETUP,mpu=%d,adc=%d,spi=%d\n", setup_mpu, setup_adc, setup_spi);
    td_extension_evidence.magic = 0x54444558;
    td_extension_evidence.version = 1;
    td_extension_evidence.clock_hz = NRF_TIMER_BASE_FREQUENCY_GET(NRF_TIMER1) / 16;
    td_extension_evidence.planned = TD_OPERATIONS * TD_REPEATS;
    for (uint32_t round = 0; round < TD_REPEATS; ++round) {
        for (uint32_t op = 0; op < TD_OPERATIONS; ++op) {
            uint32_t start = timestamp();
            int rc = td_transaction(op);
            uint32_t elapsed = timestamp() - start;
            uint32_t i = td_extension_evidence.count;
            td_extension_evidence.rows[i].operation = op;
            td_extension_evidence.rows[i].result = rc;
            td_extension_evidence.rows[i].elapsed_us = elapsed;
            td_extension_evidence.rows[i].length = td_output_length;
            for (unsigned j = 0; j < sizeof(td_output); ++j) {
                td_extension_evidence.rows[i].output[j] = td_output[j];
            }
            ++td_extension_evidence.count;
            int bad = rc != 0;
            if (op == 1 && td_output[0] != 0x68) {
                bad = 1;
            }
            if (op == 5) {
                int16_t raw;
                memcpy(&raw, td_output, sizeof(raw));
                bad |= raw < 0 || raw > 4095;
            }
            if (op == 6) {
                bad |= td_output[1] != 0xc2 || td_output[2] != 0x28 || td_output[3] != 0x17;
            }
            td_extension_evidence.failures += bad;
            printk("TD_EXT_CALL,%u,%u,%d,%u,%u,%02x%02x%02x%02x\n",
                round, op, rc, elapsed, td_output_length,
                td_output[0], td_output[1], td_output[2], td_output[3]);
            k_msleep(5);
        }
    }
    td_extension_evidence.completed = 0x434f4d50;
    printk("TD_EXT_END,count=%u,failures=%u\n", td_extension_evidence.count,
           td_extension_evidence.failures);
    return td_extension_evidence.failures ? 1 : 0;
}
