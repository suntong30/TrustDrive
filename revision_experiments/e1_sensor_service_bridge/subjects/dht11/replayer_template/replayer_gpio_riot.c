#include"replayer_gpio.h"
#include"replayer_gpio_riot.h"
#include<stdint.h>

void gpio_clear(uint8_t pin)
{
    replayer_pinout_set(pin, 0);
}
void gpio_set(uint8_t pin)
{
    replayer_pinout_set(pin, 1);
}
void gpio_init(uint8_t pin, uint8_t output)
{
    replayer_init_pin(pin, output, 0);
}
void gpio_write(uint8_t pin, uint8_t output)
{
    replayer_pinout_set(pin, output);
}