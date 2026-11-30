# The legacy platform gates SERIAL1 security on this flag; UART logging is off.
set(SECURE_UART1 ON CACHE BOOL "Reserve SERIAL1 for the secure I2C test" FORCE)
set(CONFIG_TFM_HALT_ON_CORE_PANIC ON CACHE BOOL "Retain fault evidence in the test image" FORCE)
add_compile_definitions(TFM_PERIPHERAL_TWIM1_SECURE=1
  TFM_PERIPHERAL_GPIO1_PIN_MASK_SECURE=12
  TFM_PERIPHERAL_GPIOTE0_SECURE=0 TFM_PERIPHERAL_TIMER0_SECURE=0)
# GPIO is shared; platform SPU pin attribution owns P1.2/P1.3, not the whole block.
