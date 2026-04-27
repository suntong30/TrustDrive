GPIO_P0 = 0x50842500
GPIO_P1 = 0x50842800

GPIO_OUT = 0x504
GPIO_OUTSET = 0x508
GPIO_OUTCLR = 0x50C
GPIO_IN = 0x510


def _gpio_addr(offset):
    return [GPIO_P0 + offset, GPIO_P1 + offset]


PLACEMENT_POLICY = {
    "mode": "trustdrive",
    "poll_compress": True,

    # GPIO output writes visibly affect the device, so treat them as barriers.
    "commit_barrier_writes": (
        _gpio_addr(GPIO_OUT)
        + _gpio_addr(GPIO_OUTSET)
        + _gpio_addr(GPIO_OUTCLR)
    ),

    # gpio_pin_get_dt() reads the physical button state. This value is returned
    # to driver control flow and must not be fabricated by symbolic execution.
    "data_reads": _gpio_addr(GPIO_IN),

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
