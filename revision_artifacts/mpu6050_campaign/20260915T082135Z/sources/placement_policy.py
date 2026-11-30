GPIO_P0 = 0x50842500
GPIO_P1 = 0x50842800

GPIO_OUT = 0x504
GPIO_OUTSET = 0x508
GPIO_OUTCLR = 0x50C
GPIO_IN = 0x510
GPIO_PIN_CNF = 0x200

TWIM1_BASE = 0x50009000

TWIM1_TASKS_STARTTX = TWIM1_BASE + 0x008
TWIM1_TASKS_STARTRX = TWIM1_BASE + 0x000
TWIM1_TASKS_STOP = TWIM1_BASE + 0x014
TWIM1_TASKS_SUSPEND = TWIM1_BASE + 0x01C
TWIM1_TASKS_RESUME = TWIM1_BASE + 0x020

TWIM1_EVENTS_STOPPED = TWIM1_BASE + 0x104
TWIM1_EVENTS_ERROR = TWIM1_BASE + 0x124
TWIM1_EVENTS_SUSPENDED = TWIM1_BASE + 0x148
TWIM1_EVENTS_RXSTARTED = TWIM1_BASE + 0x14C
TWIM1_EVENTS_TXSTARTED = TWIM1_BASE + 0x150
TWIM1_EVENTS_LASTRX = TWIM1_BASE + 0x15C
TWIM1_EVENTS_LASTTX = TWIM1_BASE + 0x160

TWIM1_SHORTS = TWIM1_BASE + 0x200
TWIM1_INTEN = TWIM1_BASE + 0x300
TWIM1_INTENSET = TWIM1_BASE + 0x304
TWIM1_INTENCLR = TWIM1_BASE + 0x308
TWIM1_ENABLE = TWIM1_BASE + 0x500
TWIM1_PSEL_SCL = TWIM1_BASE + 0x508
TWIM1_PSEL_SDA = TWIM1_BASE + 0x50C
TWIM1_FREQUENCY = TWIM1_BASE + 0x524
TWIM1_RXD_PTR = TWIM1_BASE + 0x534
TWIM1_RXD_MAXCNT = TWIM1_BASE + 0x538
TWIM1_RXD_AMOUNT = TWIM1_BASE + 0x53C
TWIM1_RXD_LIST = TWIM1_BASE + 0x540
TWIM1_TXD_PTR = TWIM1_BASE + 0x544
TWIM1_TXD_MAXCNT = TWIM1_BASE + 0x548
TWIM1_TXD_AMOUNT = TWIM1_BASE + 0x54C
TWIM1_TXD_LIST = TWIM1_BASE + 0x550
TWIM1_ADDRESS = TWIM1_BASE + 0x588


def _gpio_addr(offset):
    return [GPIO_P0 + offset, GPIO_P1 + offset]


def _gpio_pin_cnf_addr():
    addrs = []
    for base in (GPIO_P0, GPIO_P1):
        for pin in range(32):
            addrs.append(base + GPIO_PIN_CNF + 4 * pin)
    return addrs


TWIM1_REGISTER_NAMES = {
    TWIM1_TASKS_STARTRX: "TASKS_STARTRX",
    TWIM1_TASKS_STARTTX: "TASKS_STARTTX",
    TWIM1_TASKS_STOP: "TASKS_STOP",
    TWIM1_TASKS_SUSPEND: "TASKS_SUSPEND",
    TWIM1_TASKS_RESUME: "TASKS_RESUME",
    TWIM1_EVENTS_STOPPED: "EVENTS_STOPPED",
    TWIM1_EVENTS_ERROR: "EVENTS_ERROR",
    TWIM1_EVENTS_SUSPENDED: "EVENTS_SUSPENDED",
    TWIM1_EVENTS_RXSTARTED: "EVENTS_RXSTARTED",
    TWIM1_EVENTS_TXSTARTED: "EVENTS_TXSTARTED",
    TWIM1_EVENTS_LASTRX: "EVENTS_LASTRX",
    TWIM1_EVENTS_LASTTX: "EVENTS_LASTTX",
    TWIM1_SHORTS: "SHORTS",
    TWIM1_INTEN: "INTEN",
    TWIM1_INTENSET: "INTENSET",
    TWIM1_INTENCLR: "INTENCLR",
    TWIM1_ENABLE: "ENABLE",
    TWIM1_PSEL_SCL: "PSEL.SCL",
    TWIM1_PSEL_SDA: "PSEL.SDA",
    TWIM1_FREQUENCY: "FREQUENCY",
    TWIM1_RXD_PTR: "RXD.PTR",
    TWIM1_RXD_MAXCNT: "RXD.MAXCNT",
    TWIM1_RXD_AMOUNT: "RXD.AMOUNT",
    TWIM1_RXD_LIST: "RXD.LIST",
    TWIM1_TXD_PTR: "TXD.PTR",
    TWIM1_TXD_MAXCNT: "TXD.MAXCNT",
    TWIM1_TXD_AMOUNT: "TXD.AMOUNT",
    TWIM1_TXD_LIST: "TXD.LIST",
    TWIM1_ADDRESS: "ADDRESS",
}

TWIM1_CONFIG_REGS = [
    TWIM1_SHORTS,
    TWIM1_INTEN,
    TWIM1_INTENCLR,
    TWIM1_ENABLE,
    TWIM1_PSEL_SCL,
    TWIM1_PSEL_SDA,
    TWIM1_FREQUENCY,
    TWIM1_RXD_PTR,
    TWIM1_RXD_MAXCNT,
    TWIM1_RXD_LIST,
    TWIM1_TXD_PTR,
    TWIM1_TXD_MAXCNT,
    TWIM1_TXD_LIST,
    TWIM1_ADDRESS,
]

TWIM1_EVENT_REGS = [
    TWIM1_EVENTS_STOPPED,
    TWIM1_EVENTS_ERROR,
    TWIM1_EVENTS_SUSPENDED,
    TWIM1_EVENTS_RXSTARTED,
    TWIM1_EVENTS_TXSTARTED,
    TWIM1_EVENTS_LASTRX,
    TWIM1_EVENTS_LASTTX,
]

TWIM1_BARRIER_WRITES = [
    TWIM1_TASKS_STARTRX,
    TWIM1_TASKS_STARTTX,
    TWIM1_TASKS_STOP,
    TWIM1_TASKS_SUSPEND,
    TWIM1_TASKS_RESUME,
]


PLACEMENT_POLICY = {
    "mode": "trustdrive",
    "auto_classify": True,
    "auto_regionize": True,
    "poll_compress": True,
    "unknown_read_strategy": "hardware",
    "unknown_write_strategy": "hardware",
    "validate_control_reads": True,
    "validation_retries": 3,
    "validation_delay_s": 0.001,
    "register_names": TWIM1_REGISTER_NAMES,
    "commit_barrier_writes": (
        _gpio_addr(GPIO_OUT)
        + _gpio_addr(GPIO_OUTSET)
        + _gpio_addr(GPIO_OUTCLR)
        + TWIM1_BARRIER_WRITES
    ),
    "data_reads": _gpio_addr(GPIO_IN) + [TWIM1_RXD_AMOUNT, TWIM1_TXD_AMOUNT],
    "irq_enable_writes": [TWIM1_INTENSET],
    "irq_status_reads": TWIM1_EVENT_REGS,
    "irq_clear_writes": TWIM1_EVENT_REGS,
    "config_reads": _gpio_pin_cnf_addr() + TWIM1_CONFIG_REGS,
    "config_writes": _gpio_pin_cnf_addr() + TWIM1_CONFIG_REGS,
    "control_reads": _gpio_addr(GPIO_OUT),
    "buffer_pointer_regs": {
        TWIM1_RXD_PTR: "twim1_rx_ptr",
        TWIM1_TXD_PTR: "twim1_tx_ptr",
    },
    "buffer_size_regs": {
        TWIM1_RXD_MAXCNT: {
            "name": "twim1_rx_size",
            "ptr": "twim1_rx_ptr",
            "sync": "none",
        },
        TWIM1_TXD_MAXCNT: {
            "name": "twim1_tx_size",
            "ptr": "twim1_tx_ptr",
            "sync": "qemu_to_hardware",
        },
    },
    "buffer_readback_triggers": {
        TWIM1_EVENTS_LASTRX: {
            "name": "twim1_rx_buffer",
            "ptr": "twim1_rx_ptr",
            "size_name": "twim1_rx_size",
            "require_nonzero": True,
        },
        TWIM1_EVENTS_STOPPED: {
            "name": "twim1_rx_buffer",
            "ptr": "twim1_rx_ptr",
            "size_name": "twim1_rx_size",
            "require_nonzero": True,
        },
    },
}
