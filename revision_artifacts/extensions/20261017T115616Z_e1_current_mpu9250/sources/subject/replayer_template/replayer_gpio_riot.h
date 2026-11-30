#ifndef REPLAYER_GPIO_RIOT_H
#define REPLAYER_GPIO_RIOT_H
#include<stdint.h>
typedef uint8_t gpio_t;
#define GPIO_UNDEF 255
#define GPIO_PIN(x, y) (y)
#define GPIO_OUT    (1)
#define GPIO_IN     (0)

void gpio_clear(uint8_t pin);
void gpio_set(uint8_t pin);
void gpio_init(uint8_t pin, uint8_t output);
void gpio_write(uint8_t pin, uint8_t output);
#endif