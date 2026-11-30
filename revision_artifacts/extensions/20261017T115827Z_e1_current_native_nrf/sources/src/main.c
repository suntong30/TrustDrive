/* Measurement entry points around existing Zephyr drivers.
 * No camera sensor, frame data, completion event, or motor is simulated here.
 */
#include <zephyr/kernel.h>
#include <zephyr/device.h>
#include <zephyr/drivers/gpio.h>
#include <zephyr/drivers/video.h>
#include <stdint.h>

static const struct gpio_dt_spec output = GPIO_DT_SPEC_GET(DT_ALIAS(led0), gpios);
static const struct device *const camera = DEVICE_DT_GET(DT_NODELABEL(e1_camera));
volatile struct {
    uint32_t magic, version, ready, go, operation, width, height;
    uint32_t entered, returned, done, camera_ready;
    int32_t status, pin_before, pin_after;
    uint32_t gpio_port, gpio_pin, gpio_flags, camera_device;
} td_current_native_evidence;

__attribute__((noinline)) int e1_gpio_configure(void)
{
    return gpio_pin_configure_dt(&output, GPIO_OUTPUT_INACTIVE);
}

__attribute__((noinline)) int e1_gpio_toggle(void)
{
    return gpio_pin_toggle_dt(&output);
}

__attribute__((noinline)) int e1_camera_configure(uint32_t width, uint32_t height)
{
    struct video_format fmt = {
        .pixelformat = VIDEO_PIX_FMT_RGB565,
        .width = width, .height = height, .pitch = width * 2,
    };
    return video_set_format(camera, VIDEO_EP_OUT, &fmt);
}

__attribute__((noinline)) int e1_camera_enqueue_probe(void)
{
    static uint8_t pixels[64 * 64 * 2];
    struct video_buffer buffer = {.buffer = pixels, .size = sizeof(pixels)};
    return video_enqueue(camera, VIDEO_EP_OUT, &buffer);
}

int main(void)
{
    td_current_native_evidence.magic = 0x45314e41u;
    td_current_native_evidence.version = 1;
    td_current_native_evidence.camera_ready = device_is_ready(camera);
    td_current_native_evidence.gpio_port = (uint32_t)output.port;
    td_current_native_evidence.gpio_pin = output.pin;
    td_current_native_evidence.gpio_flags = output.dt_flags;
    td_current_native_evidence.camera_device = (uint32_t)camera;
    td_current_native_evidence.ready = 1;
    while (!td_current_native_evidence.go) { k_msleep(1); }
    if (td_current_native_evidence.operation == 1) {
        e1_gpio_configure();
    }
    td_current_native_evidence.pin_before = gpio_pin_get_raw(output.port, output.pin);
    td_current_native_evidence.entered = 1;
    int rc;
    switch (td_current_native_evidence.operation) {
    case 0: rc = e1_gpio_configure(); break;
    case 1: rc = e1_gpio_toggle(); break;
    case 2:
        rc = e1_camera_configure(td_current_native_evidence.width,
                                 td_current_native_evidence.height);
        break;
    case 3: rc = e1_camera_enqueue_probe(); break;
    default: rc = -EINVAL; break;
    }
    td_current_native_evidence.status = rc;
    td_current_native_evidence.returned = 1;
    td_current_native_evidence.pin_after = gpio_pin_get_raw(output.port, output.pin);
    td_current_native_evidence.done = 0x434f4d50u;
    return 0;
}
