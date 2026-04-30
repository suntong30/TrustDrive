GPIO_P0 = 0x50842500
GPIO_P1 = 0x50842800

GPIO_OUT = 0x504
GPIO_OUTSET = 0x508
GPIO_OUTCLR = 0x50C
GPIO_IN = 0x510
GPIO_PIN_CNF = 0x200


def _gpio_addr(offset):
    return [GPIO_P0 + offset, GPIO_P1 + offset]


def _gpio_pin_cnf_addr():
    addrs = []
    for base in (GPIO_P0, GPIO_P1):
        for pin in range(32):
            addrs.append(base + GPIO_PIN_CNF + 4 * pin)
    return addrs


PLACEMENT_POLICY = {
    "mode": "trustdrive",
    "poll_compress": True,
    "unknown_read_strategy": "hardware",
    "unknown_write_strategy": "hardware",
    "validate_control_reads": True,
    "validation_retries": 3,
    "validation_delay_s": 0.001,

    # GPIO output writes visibly affect the device, so treat them as barriers.
    "commit_barrier_writes": (
        _gpio_addr(GPIO_OUT)
        + _gpio_addr(GPIO_OUTSET)
        + _gpio_addr(GPIO_OUTCLR)
    ),

    # gpio_pin_get_dt() reads the physical button state. This value is returned
    # to driver control flow and must not be fabricated by symbolic execution.
    "data_reads": _gpio_addr(GPIO_IN),

    # GPIO pin configuration uses read-modify-write. The read itself is not a
    # template branch, so seed it from hardware/shadow instead of invoking angr.
    "config_reads": _gpio_pin_cnf_addr(),
    "config_writes": _gpio_pin_cnf_addr(),

    # gpio_pin_toggle_dt() reads GPIO OUT to choose SET/CLR. This affects the
    # replay template branch but is not returned as sensor/client data.
    "control_reads": _gpio_addr(GPIO_OUT),

    # Preserve the existing nRF EasyDMA buffer synchronization hook as metadata
    # instead of hard-coding it in the generic MMIO write handler.
    "buffer_pointer_regs": {
        0x50009544: "i2c_tx_ptr",
    },
    "buffer_size_regs": {
        0x50009548: {
            "name": "i2c_tx_size",
            "ptr": "i2c_tx_ptr",
            "fill": 0x3B,
        },
    },
}
