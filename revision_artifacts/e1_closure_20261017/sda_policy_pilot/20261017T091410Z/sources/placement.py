import json
import logging
import numbers
import os
import time
from enum import Enum


logger = logging.getLogger(__name__)


class Role(Enum):
    CONFIG_WRITE = "config_write"
    CONFIG_READ = "config_read"
    START_WRITE = "start_write"
    IRQ_ENABLE_WRITE = "irq_enable_write"
    IRQ_CLEAR_WRITE = "irq_clear_write"
    STATUS_READ = "status_read"
    POLL_READ = "poll_read"
    CONTROL_READ = "control_read"
    DATA_READ = "data_read"
    IRQ_STATUS_READ = "irq_status_read"
    SHADOW_READ = "shadow_read"
    UNKNOWN = "unknown"


class Backend(Enum):
    QEMU = "qemu"
    SYMBOLIC = "symbolic"
    HARDWARE = "hardware"
    BATCH_HARDWARE = "batch_hardware"
    SYMBOLIC_VALIDATE = "symbolic_validate"
    SHADOW = "shadow"
    HARDWARE_OBSERVE = "hardware_observe"


def role_value(role):
    if isinstance(role, Role):
        return role.value
    return str(role)


def backend_value(backend):
    if isinstance(backend, Backend):
        return backend.value
    return str(backend)


def parse_backend(value, default=None):
    if isinstance(value, Backend):
        return value
    if value is None:
        return default
    for backend in Backend:
        if backend.value == value or backend.name == str(value).upper():
            return backend
    return default


def parse_enum(enum_cls, value, default=None):
    if isinstance(value, enum_cls):
        return value
    if value is None:
        return default
    for item in enum_cls:
        if item.value == value or item.name == str(value).upper():
            return item
    return default


def _parse_int(value):
    if isinstance(value, numbers.Integral):
        return int(value)
    if isinstance(value, str):
        return int(value, 0)
    return int(value)


def _addr_set(values):
    if not values:
        return set()
    if isinstance(values, dict):
        values = values.keys()
    return set(_parse_int(v) for v in values)


def _addr_map(values):
    if not values:
        return {}
    if isinstance(values, (list, tuple, set)):
        return {_parse_int(v): {} for v in values}
    return {_parse_int(k): v for k, v in values.items()}


def _name_map(values):
    if not values:
        return {}
    return {_parse_int(k): str(v) for k, v in values.items()}


def _width_mask(size):
    bits = int(size) * 8
    return (1 << bits) - 1


def _jsonable(value):
    if isinstance(value, (bytes, bytearray)):
        return bytes(value).hex()
    if hasattr(value, "item") and not isinstance(value, (str, bytes)):
        try:
            return _jsonable(value.item())
        except (TypeError, ValueError):
            pass
    if isinstance(value, Enum):
        return value.value
    if isinstance(value, bool):
        return value
    if isinstance(value, numbers.Integral):
        return int(value)
    if isinstance(value, (list, tuple)):
        return [_jsonable(v) for v in value]
    if isinstance(value, set):
        return [_jsonable(v) for v in sorted(value)]
    if isinstance(value, dict):
        return {str(k): _jsonable(v) for k, v in value.items()}
    return value


def _upper_name(value):
    if value is None:
        return ""
    return str(value).upper().replace("-", "_")


def _contains_token(name, tokens):
    upper = _upper_name(name)
    for token in tokens:
        if token in upper:
            return True
    return False


def _is_power_of_two(value):
    try:
        value = int(value)
    except (TypeError, ValueError):
        return False
    return value > 0 and (value & (value - 1)) == 0


class TraceWriter(object):
    def __init__(self, path=None):
        self.path = path
        self.file = None
        if path:
            directory = os.path.dirname(path)
            if directory and not os.path.exists(directory):
                os.makedirs(directory)
            self.file = open(path, "a")

    def emit(self, kind, **fields):
        if not self.file:
            return
        record = {"time": time.time(), "kind": kind}
        for key, value in fields.items():
            record[key] = _jsonable(value)
        self.file.write(json.dumps(record, sort_keys=True) + "\n")
        self.file.flush()

    def close(self):
        if self.file:
            self.file.close()
            self.file = None


class RecordingStats(object):
    def __init__(self):
        self.mmio_reads = 0
        self.mmio_writes = 0
        self.pending_writes = 0
        self.flushes = 0
        self.batch_flushes = 0
        self.max_batch_size = 0
        self.jlink_reads = 0
        self.jlink_writes = 0
        self.hardware_reads = 0
        self.hardware_writes = 0
        self.symbolic_reads = 0
        self.poll_compressions = 0
        self.shadow_reads = 0
        self.fixed_reads = 0
        self.validations = 0
        self.validation_failures = 0
        self.hardware_fallbacks = 0
        self.config_reads = 0
        self.control_reads = 0

    def to_dict(self):
        return {
            "mmio_reads": self.mmio_reads,
            "mmio_writes": self.mmio_writes,
            "pending_writes": self.pending_writes,
            "flushes": self.flushes,
            "batch_flushes": self.batch_flushes,
            "max_batch_size": self.max_batch_size,
            "jlink_reads": self.jlink_reads,
            "jlink_writes": self.jlink_writes,
            "jlink_round_trips": self.jlink_reads + self.jlink_writes,
            "hardware_reads": self.hardware_reads,
            "hardware_writes": self.hardware_writes,
            "symbolic_reads": self.symbolic_reads,
            "poll_compressions": self.poll_compressions,
            "shadow_reads": self.shadow_reads,
            "fixed_reads": self.fixed_reads,
            "validations": self.validations,
            "validation_failures": self.validation_failures,
            "hardware_fallbacks": self.hardware_fallbacks,
            "config_reads": self.config_reads,
            "control_reads": self.control_reads,
        }


class PendingWriteQueue(object):
    def __init__(self, stats=None, tracer=None):
        self.items = []
        self.stats = stats
        self.tracer = tracer

    def __len__(self):
        return len(self.items)

    def _trace_item(self, item):
        trace_item = dict(item)
        raw_value = trace_item.pop("value", None)
        if trace_item.get("raw"):
            if raw_value is not None:
                trace_item["raw_len"] = len(raw_value)
                trace_item["raw_preview"] = bytes(raw_value[:16]).hex()
                trace_item["raw_value"] = bytes(raw_value).hex()
        else:
            trace_item["value"] = raw_value
        return trace_item

    def append(self, addr, size, value, pc, role, source_kind="mmio_write", raw=False, **extra):
        item = {
            "addr": int(addr),
            "size": int(size),
            "pc": int(pc),
            "role": role_value(role),
            "source_kind": source_kind,
            "raw": bool(raw),
        }
        if raw:
            if isinstance(value, str):
                value = value.encode("latin-1")
            elif isinstance(value, bytearray):
                value = bytes(value)
            elif not isinstance(value, bytes):
                value = bytes(value)
            item["value"] = bytes(value)
        else:
            item["value"] = int(value)
        item.update(extra)
        self.items.append(item)
        if self.stats:
            self.stats.pending_writes += 1
        if self.tracer:
            self.tracer.emit("pending_write", **self._trace_item(item))

    def clear(self):
        count = len(self.items)
        self.items = []
        return count

    def flush(self, jlink_target, reason="manual", tracer=None, stats=None, is_real=True):
        tracer = tracer or self.tracer
        stats = stats or self.stats
        count = len(self.items)
        if count == 0:
            if tracer:
                tracer.emit("flush_skip", reason=reason)
            return 0

        if stats:
            stats.flushes += 1
            if count > 1:
                stats.batch_flushes += 1
            stats.max_batch_size = max(stats.max_batch_size, count)

        if tracer:
            tracer.emit("flush_begin", reason=reason, n=count, is_real=is_real)

        for item in self.items:
            if jlink_target is not None and is_real:
                if item.get("raw"):
                    jlink_target.write_memory(
                        item["addr"], 1, item["value"], raw=True
                    )
                else:
                    jlink_target.write_memory(
                        item["addr"], item["size"], item["value"], raw=False
                    )
                if stats:
                    stats.jlink_writes += 1
                    stats.hardware_writes += 1
            if tracer:
                trace_item = self._trace_item(item)
                tracer.emit(
                    "hardware_write" if is_real else "shadow_write",
                    **trace_item
                )
                if item.get("source_kind") == "buffer_sync":
                    tracer.emit(
                        "buffer_sync_applied",
                        reason=reason,
                        is_real=is_real,
                        **trace_item
                    )

        self.clear()
        if tracer:
            tracer.emit("flush_end", reason=reason, n=count, is_real=is_real)
        return count


class RegionTracker(object):
    def __init__(self, tracer=None, peripheral=None, peripheral_base=None):
        self.tracer = tracer
        self.peripheral = peripheral
        self.peripheral_base = peripheral_base
        self.epoch = 0
        self.next_region = 0
        self.current = None

    def _emit(self, kind, **fields):
        if not self.tracer:
            return
        fields.setdefault("peripheral", self.peripheral)
        fields.setdefault("peripheral_base", self.peripheral_base)
        self.tracer.emit(kind, **fields)

    def _new_region_id(self):
        region_id = "T%d_R%d" % (self.epoch, self.next_region)
        self.next_region += 1
        return region_id

    def _close_current(self, reason):
        if self.current is None:
            return
        summary = {
            "region": self.current["region"],
            "epoch": self.epoch,
            "role": self.current["role"],
            "access": self.current["access"],
            "barrier": self.current["barrier"],
            "events": list(self.current["events"]),
            "event_count": len(self.current["events"]),
            "reason": reason,
        }
        self._emit("region_close", **summary)
        self.current = None

    def observe(self, role, access, addr, size, pc, barrier=False, **extra):
        role = role_value(role)
        access = str(access)
        event = {
            "addr": int(addr),
            "size": int(size),
            "pc": int(pc),
        }
        for key, value in extra.items():
            if value is not None:
                event[key] = value

        if self.current is not None:
            if self.current["role"] != role or self.current["access"] != access or self.current["barrier"]:
                self._close_current(reason="role_change")

        if self.current is None:
            self.current = {
                "region": self._new_region_id(),
                "role": role,
                "access": access,
                "barrier": False,
                "events": [],
            }
            self._emit(
                "region_open",
                region=self.current["region"],
                epoch=self.epoch,
                role=role,
                access=access,
                barrier=bool(barrier),
                addr=int(addr),
                pc=int(pc),
            )

        self.current["events"].append(event)
        self._emit(
            "region_event",
            region=self.current["region"],
            epoch=self.epoch,
            role=role,
            access=access,
            barrier=bool(barrier),
            **event
        )

        if barrier:
            self.current["barrier"] = True
            self._close_current(reason="barrier")

    def boundary(self, reason):
        self._close_current(reason=reason)
        self.epoch += 1
        self.next_region = 0


class PlacementPolicy(object):
    def __init__(self, cfg=None):
        self.cfg = cfg or {}
        self.mode = self.cfg.get("mode", "hardware_step")

        self.commit_barrier_writes = _addr_set(
            self.cfg.get("commit_barrier_writes")
        )
        self.config_writes = _addr_set(self.cfg.get("config_writes"))
        self.irq_enable_writes = _addr_set(self.cfg.get("irq_enable_writes"))
        self.irq_clear_writes = _addr_set(self.cfg.get("irq_clear_writes"))
        self.data_reads = _addr_set(self.cfg.get("data_reads"))
        self.irq_status_reads = _addr_set(self.cfg.get("irq_status_reads"))
        self.status_reads = _addr_map(self.cfg.get("status_reads"))
        self.shadow_reads = _addr_map(self.cfg.get("shadow_reads"))
        self.config_reads = _addr_map(self.cfg.get("config_reads"))
        self.control_reads = _addr_map(self.cfg.get("control_reads"))
        self.register_names = _name_map(self.cfg.get("register_names"))
        self.offset_register_names = _name_map(self.cfg.get("offset_register_names"))
        self.buffer_pointer_regs = _addr_map(self.cfg.get("buffer_pointer_regs"))
        self.buffer_size_regs = _addr_map(self.cfg.get("buffer_size_regs"))
        self.buffer_readback_triggers = _addr_map(self.cfg.get("buffer_readback_triggers"))
        self.poll_compress = self.cfg.get("poll_compress", True)
        self.trace_file = self.cfg.get("trace_file")
        self.unknown_read_strategy = self.cfg.get("unknown_read_strategy", "hardware")
        self.unknown_write_strategy = self.cfg.get("unknown_write_strategy", "hardware")
        self.validate_control_reads = self.cfg.get("validate_control_reads", True)
        self.validation_retries = int(self.cfg.get("validation_retries", 0))
        self.validation_delay_s = float(self.cfg.get("validation_delay_s", 0.0))
        self.auto_classify = bool(self.cfg.get("auto_classify", self.mode == "trustdrive"))
        self.auto_regionize = bool(self.cfg.get("auto_regionize", self.mode == "trustdrive"))
        self.semantic_family = self.cfg.get("semantic_family")
        self.placement_overrides = {}
        for item in self.cfg.get("placement_overrides", []) or []:
            kind = item.get("kind")
            addr = item.get("addr")
            pc = item.get("pc")
            backend = parse_backend(item.get("backend"))
            if kind is None or addr is None or backend is None:
                continue
            self.placement_overrides[(str(kind), int(addr), None if pc is None else int(pc))] = backend
        self.metadata = {}
        self.bound_peripheral = None
        self.bound_base = None
        self.bound_size = None
        self._buffer_generation = 0
        self._gpio_active_masks = {}
        self._reset_epoch_state()

    def _reset_epoch_state(self):
        self._recent_reads = {}
        self._recent_writes = {}
        self._last_access = None
        self._epoch_events = 0
        self._epoch_buffer_readbacks = set()

    def bind_peripheral(self, name, base=None, size=None):
        self.bound_peripheral = name
        self.bound_base = base
        self.bound_size = size

    def boundary(self, reason=None):
        self._reset_epoch_state()

    def _scope_is_gpio(self):
        family = _upper_name(self.semantic_family)
        if family in ("GPIO", "NRF_GPIO"):
            return True
        return "GPIO" in _upper_name(self.bound_peripheral)

    def _register_name(self, addr):
        addr = int(addr)
        name = self.register_names.get(addr)
        if name:
            return str(name)
        offset = addr & 0xFFF
        name = self.offset_register_names.get(offset)
        if name:
            return str(name)
        info = self._infer_gpio_register(addr)
        if info is not None:
            return info.get("name")
        return None

    def _infer_gpio_register(self, addr):
        if not self._scope_is_gpio():
            return None
        addr = int(addr)
        bank_offset = addr % 0x300
        bank_base = addr - bank_offset
        if bank_offset in (0x004, 0x008, 0x00C, 0x010):
            names = {
                0x004: "OUT",
                0x008: "OUTSET",
                0x00C: "OUTCLR",
                0x010: "IN",
            }
            return {
                "family": "nrf_gpio",
                "kind": "register",
                "name": names[bank_offset],
                "bank_base": bank_base,
                "offset": bank_offset,
            }
        if 0x200 <= bank_offset < 0x280 and bank_offset % 4 == 0:
            pin = (bank_offset - 0x200) // 4
            return {
                "family": "nrf_gpio",
                "kind": "pin_cnf",
                "name": "PIN_CNF[%d]" % pin,
                "bank_base": bank_base,
                "offset": bank_offset,
                "pin": pin,
                "mask": 1 << pin,
            }
        return None

    def _remember_gpio_state(self, addr, role, value=None):
        info = self._infer_gpio_register(addr)
        if info is None:
            return
        bank_base = info.get("bank_base")
        current = self._gpio_active_masks.get(bank_base, 0)
        if info.get("kind") == "pin_cnf":
            current |= int(info.get("mask", 0))
        elif role in (Role.START_WRITE, Role.DATA_READ, Role.CONTROL_READ):
            if value is not None:
                try:
                    current |= int(value) & 0xFFFFFFFF
                except (TypeError, ValueError):
                    pass
        if current:
            self._gpio_active_masks[bank_base] = current

    def _record_access(self, op, addr, role, value=None):
        addr = int(addr)
        self._epoch_events += 1
        if op == "read":
            self._recent_reads[addr] = self._recent_reads.get(addr, 0) + 1
        elif op == "write":
            self._recent_writes[addr] = self._recent_writes.get(addr, 0) + 1
        self._remember_gpio_state(addr, role, value=value)
        self._last_access = {
            "op": op,
            "addr": addr,
            "role": role_value(role),
            "value": None if value is None else int(value),
        }

    def _explicit_write_role(self, addr):
        addr = int(addr)
        if addr in self.irq_enable_writes:
            return Role.IRQ_ENABLE_WRITE, {"source": "explicit", "register_name": self._register_name(addr)}
        if addr in self.irq_clear_writes:
            return Role.IRQ_CLEAR_WRITE, {"source": "explicit", "register_name": self._register_name(addr)}
        if addr in self.commit_barrier_writes:
            return Role.START_WRITE, {"source": "explicit", "register_name": self._register_name(addr)}
        if addr in self.config_writes or self.unknown_write_strategy == "config":
            return Role.CONFIG_WRITE, {"source": "explicit", "register_name": self._register_name(addr)}
        return None, None

    def _explicit_read_role(self, addr):
        addr = int(addr)
        if addr in self.data_reads:
            return Role.DATA_READ, {"source": "explicit", "register_name": self._register_name(addr)}
        if addr in self.irq_status_reads:
            return Role.IRQ_STATUS_READ, {"source": "explicit", "register_name": self._register_name(addr)}
        if addr in self.status_reads:
            return Role.POLL_READ, {"source": "explicit", "register_name": self._register_name(addr)}
        if addr in self.shadow_reads:
            return Role.SHADOW_READ, {"source": "explicit", "register_name": self._register_name(addr)}
        if addr in self.config_reads:
            return Role.CONFIG_READ, {"source": "explicit", "register_name": self._register_name(addr)}
        if addr in self.control_reads:
            return Role.CONTROL_READ, {"source": "explicit", "register_name": self._register_name(addr)}
        return None, None

    def _heuristic_write_role(self, addr, size, value, pc):
        register_name = self._register_name(addr)
        gpio = self._infer_gpio_register(addr)
        if gpio is not None:
            name = gpio.get("name")
            if name and name.startswith("PIN_CNF"):
                return Role.CONFIG_WRITE, {"source": "heuristic_gpio", "register_name": name}
            if name in ("OUT", "OUTSET", "OUTCLR"):
                return Role.START_WRITE, {"source": "heuristic_gpio", "register_name": name}

        if _contains_token(register_name, ("INTENSET", "IRQ_ENABLE", "IRQEN", "ENABLEIRQ")):
            return Role.IRQ_ENABLE_WRITE, {"source": "heuristic_name", "register_name": register_name}
        if _contains_token(register_name, ("INTENCLR", "IRQ_CLEAR", "EOI", "ACK")):
            return Role.IRQ_CLEAR_WRITE, {"source": "heuristic_name", "register_name": register_name}
        if _contains_token(register_name, ("TASKS_", "START", "ENABLE", "TRIGGER", "KICK", "OUTSET", "OUTCLR", "CMD")):
            return Role.START_WRITE, {"source": "heuristic_name", "register_name": register_name}
        if _contains_token(register_name, ("PSEL", "PIN_CNF", "FREQUENCY", "ADDRESS", "CONFIG", "CFG", "MODE", "ROUTE", "PRESCALER", "BAUD", "PTR", "MAXCNT")):
            return Role.CONFIG_WRITE, {"source": "heuristic_name", "register_name": register_name}

        if self._epoch_events == 0 or (
            self._epoch_events <= 2
            and not self._recent_reads
            and not _is_power_of_two(value)
            and value not in (0, 1)
        ):
            return Role.CONFIG_WRITE, {"source": "heuristic_epoch", "register_name": register_name}

        return Role.UNKNOWN, {"source": "fallback_unknown", "register_name": register_name}

    def _heuristic_read_role(self, addr, size, pc):
        register_name = self._register_name(addr)
        gpio = self._infer_gpio_register(addr)
        if gpio is not None:
            name = gpio.get("name")
            if name and name.startswith("PIN_CNF"):
                return Role.CONFIG_READ, {"source": "heuristic_gpio", "register_name": name}
            if name == "IN":
                return Role.DATA_READ, {"source": "heuristic_gpio", "register_name": name}
            if name == "OUT":
                return Role.CONTROL_READ, {"source": "heuristic_gpio", "register_name": name}

        if _contains_token(register_name, ("PIN_CNF", "PSEL", "FREQUENCY", "ADDRESS", "CONFIG", "CFG", "MODE")):
            return Role.CONFIG_READ, {"source": "heuristic_name", "register_name": register_name}
        if _contains_token(register_name, ("RXD", "DATA", "RESULT", "SAMPLE", "VALUE", "IN")):
            return Role.DATA_READ, {"source": "heuristic_name", "register_name": register_name}
        if _contains_token(register_name, ("STATUS", "READY", "DONE", "BUSY", "EVENTS_", "STATE")):
            return Role.POLL_READ, {"source": "heuristic_name", "register_name": register_name}

        if self._recent_reads.get(int(addr), 0) > 0:
            return Role.POLL_READ, {"source": "heuristic_repeat_read", "register_name": register_name}
        if self._last_access is not None and self._last_access.get("op") == "write":
            last_role = self._last_access.get("role")
            if last_role in (
                Role.START_WRITE.value,
                Role.IRQ_ENABLE_WRITE.value,
                Role.IRQ_CLEAR_WRITE.value,
            ):
                return Role.POLL_READ, {"source": "heuristic_post_write_poll", "register_name": register_name}

        return Role.UNKNOWN, {"source": "fallback_unknown", "register_name": register_name}

    def is_hardware_step(self):
        return self.mode == "hardware_step"

    def is_symbolic_only(self):
        return self.mode == "symbolic_only"

    def is_no_batch(self):
        return self.mode == "trustdrive_no_batch"

    def classify_write(self, addr, size, value, pc, explain=False):
        role, meta = self._explicit_write_role(addr)
        if role is None and self.auto_classify:
            role, meta = self._heuristic_write_role(addr, size, value, pc)
        if role is None:
            role = Role.UNKNOWN
            meta = {"source": "fallback_unknown", "register_name": self._register_name(addr)}
        self._record_access("write", addr, role, value=value)
        if explain:
            return role, meta
        return role

    def classify_read(self, addr, size, pc, explain=False):
        role, meta = self._explicit_read_role(addr)
        if role is None and self.auto_classify:
            role, meta = self._heuristic_read_role(addr, size, pc)
        if role is None:
            role = Role.UNKNOWN
            meta = {"source": "fallback_unknown", "register_name": self._register_name(addr)}
        self._record_access("read", addr, role)
        if explain:
            return role, meta
        return role

    def region_barrier(self, op, role):
        if not self.auto_regionize:
            return False
        role = role if isinstance(role, Role) else parse_enum(Role, role, Role.UNKNOWN)
        if str(op) == "read":
            return True
        return role != Role.CONFIG_WRITE

    def needs_commit_after_write(self, addr, role):
        if self.is_symbolic_only():
            return False
        if self.is_hardware_step() or self.is_no_batch():
            return True
        return role in (
            Role.START_WRITE,
            Role.IRQ_ENABLE_WRITE,
            Role.IRQ_CLEAR_WRITE,
            Role.UNKNOWN,
        )

    def must_use_hardware_read(self, role):
        if self.is_symbolic_only():
            return False
        return role in (Role.DATA_READ, Role.IRQ_STATUS_READ)

    def should_symbolically_read(self, role):
        if self.is_symbolic_only():
            return role not in (Role.CONFIG_READ, Role.SHADOW_READ)
        if role == Role.CONTROL_READ:
            return True
        if role == Role.UNKNOWN:
            return self.unknown_read_strategy == "symbolic"
        return False

    def override_backend(self, kind, addr, pc=None):
        if addr is None:
            return None
        exact = self.placement_overrides.get((str(kind), int(addr), None if pc is None else int(pc)))
        if exact is not None:
            return exact
        return self.placement_overrides.get((str(kind), int(addr), None))

    def read_backend(self, role, addr=None, size=4, pc=None):
        override = self.override_backend("mmio_read", addr, pc)
        if override is not None:
            return override, "offline placement override"
        if self.is_hardware_step():
            return Backend.HARDWARE, "hardware-step mode forwards reads immediately"
        if role in (Role.DATA_READ, Role.IRQ_STATUS_READ):
            return Backend.HARDWARE, "output/IRQ data must be hardware-backed"
        if role == Role.SHADOW_READ:
            return Backend.SHADOW, "read from policy shadow"
        if role == Role.CONFIG_READ:
            return Backend.SHADOW, "read from hardware-seeded config shadow"
        if role == Role.POLL_READ and self.poll_compression_enabled() and self.ready_value(addr, size) is not None:
            return Backend.SYMBOLIC_VALIDATE, "compress polling state and validate on hardware"
        if role == Role.CONTROL_READ:
            return Backend.SYMBOLIC_VALIDATE, "recover control branch and validate on hardware"
        if role == Role.UNKNOWN and self.unknown_read_strategy == "symbolic":
            return Backend.SYMBOLIC_VALIDATE, "unknown read selected for symbolic exploration by policy"
        return Backend.HARDWARE, "unknown or non-symbolic read falls back to hardware"

    def write_backend(self, role, addr=None, pc=None):
        override = self.override_backend("mmio_write", addr, pc)
        if override is not None:
            return override, "offline placement override"
        if self.is_hardware_step() or self.is_no_batch():
            return Backend.HARDWARE, "hardware-step/no-batch mode commits writes immediately"
        if self.is_symbolic_only():
            return Backend.SHADOW, "symbolic-only mode records writes in shadow state"
        if role == Role.CONFIG_WRITE:
            return Backend.BATCH_HARDWARE, "batchable config write before next barrier"
        if role in (Role.START_WRITE, Role.IRQ_ENABLE_WRITE, Role.IRQ_CLEAR_WRITE):
            return Backend.HARDWARE, "side-effecting write is a commit barrier"
        return Backend.HARDWARE, "unknown write falls back to hardware"

    def poll_compression_enabled(self):
        return (
            self.poll_compress
            and not self.is_hardware_step()
            and not self.is_symbolic_only()
        )

    def ready_value(self, addr, size):
        spec = self.status_reads.get(int(addr))
        if spec is None:
            return None
        if isinstance(spec, numbers.Integral):
            return int(spec) & _width_mask(size)
        if not isinstance(spec, dict):
            return None
        if "value" in spec:
            return _parse_int(spec["value"]) & _width_mask(size)
        base = _parse_int(spec.get("base", 0))
        ready = _parse_int(spec.get("ready", spec.get("mask", 0)))
        return (base | ready) & _width_mask(size)

    def validation_mask(self, addr, size):
        spec = self.status_reads.get(int(addr))
        if isinstance(spec, dict):
            return _parse_int(spec.get("mask", spec.get("ready", _width_mask(size))))
        return _width_mask(size)

    def control_validation_mask(self, addr, size):
        spec = self.control_reads.get(int(addr))
        if isinstance(spec, dict):
            return _parse_int(spec.get("mask", _width_mask(size)))
        info = self._infer_gpio_register(addr)
        if info is not None:
            mask = self._gpio_active_masks.get(info.get("bank_base"), 0)
            if mask:
                return int(mask) & _width_mask(size)
        return _width_mask(size)

    def shadow_value(self, addr, size):
        spec = self.shadow_reads.get(int(addr))
        if spec is None:
            return None
        if isinstance(spec, numbers.Integral):
            return int(spec) & _width_mask(size)
        if isinstance(spec, dict) and "value" in spec:
            return _parse_int(spec["value"]) & _width_mask(size)
        return None

    def note_register_value(self, addr, value):
        addr = int(addr)
        if addr in self.buffer_pointer_regs:
            name = self.buffer_pointer_regs[addr]
            self._buffer_generation += 1
            self.metadata[str(name)] = int(value)
            self.metadata["__buffer_generation__"] = self._buffer_generation
            return {"name": str(name), "value": int(value)}
        if addr in self.buffer_size_regs:
            spec = self.buffer_size_regs[addr]
            if isinstance(spec, dict):
                name = spec.get("name", str(addr))
            else:
                name = str(spec)
            self._buffer_generation += 1
            self.metadata[str(name)] = int(value)
            self.metadata["__buffer_generation__"] = self._buffer_generation
            return {"name": str(name), "value": int(value)}
        return None

    def _metadata_value(self, key, default=None):
        if key is None:
            return default
        value = self.metadata.get(str(key))
        if value is None:
            return default
        return _parse_int(value)

    def _buffer_length(self, spec, default=None):
        value = None
        if isinstance(spec, dict):
            if "size_name" in spec:
                value = self._metadata_value(spec.get("size_name"))
            if value is None and "size" in spec:
                value = _parse_int(spec.get("size"))
        if value is None:
            value = default
        if value is None:
            return None
        element_bytes = _parse_int(spec.get("element_bytes", 1)) if isinstance(spec, dict) else 1
        if element_bytes not in (1, 2, 4):
            raise ValueError("DMA element_bytes must be 1, 2, or 4")
        return _parse_int(value) * element_bytes

    def buffer_sync_for_write(self, addr, size, value, pc):
        spec = self.buffer_size_regs.get(int(addr))
        if not spec or not isinstance(spec, dict):
            return None
        ptr_name = spec.get("ptr", spec.get("pointer", spec.get("ptr_name")))
        if ptr_name is None:
            return None
        ptr = self.metadata.get(str(ptr_name))
        if ptr is None:
            return None
        sync_size = self._buffer_length(spec, default=value)
        if sync_size is None or int(sync_size) <= 0:
            return None
        sync_mode = str(spec.get("sync", "fill"))
        if sync_mode.lower() in ("none", "disabled", "metadata_only", "readback_only"):
            return None
        data = {
            "addr": int(ptr),
            "size": int(sync_size),
            "pc": int(pc),
            "role": Role.CONFIG_WRITE,
            "source_kind": "buffer_sync",
            "source_addr": int(addr),
            "name": str(spec.get("name", ptr_name)),
            "sync": sync_mode,
        }
        if sync_mode == "qemu_to_hardware":
            data["raw"] = True
            return data

        fill_value = _parse_int(spec.get("fill", 0))
        data["value"] = int(fill_value)
        data["raw"] = False
        return data

    def buffer_readback_for_read(self, addr, size, value, pc):
        spec = self.buffer_readback_triggers.get(int(addr))
        if not spec or not isinstance(spec, dict):
            return None
        if spec.get("require_nonzero", True) and int(value) == 0:
            return None

        ptr_name = spec.get("ptr", spec.get("pointer", spec.get("ptr_name")))
        ptr = self._metadata_value(ptr_name)
        read_size = self._buffer_length(spec)
        if ptr is None or read_size is None or int(read_size) <= 0:
            return None

        generation = self._metadata_value("__buffer_generation__", 0)
        key = (int(ptr), int(read_size), int(generation))
        if key in self._epoch_buffer_readbacks:
            return None

        return {
            "addr": int(ptr),
            "size": int(read_size),
            "pc": int(pc),
            "role": Role.DATA_READ,
            "name": str(spec.get("name", ptr_name or addr)),
            "trigger_addr": int(addr),
            "trigger_value": int(value),
            "source_kind": "buffer_readback",
            "raw": True,
            "token": key,
        }

    def mark_buffer_readback(self, token):
        if token is None:
            return
        self._epoch_buffer_readbacks.add(tuple(token))

    def summary(self):
        return {
            "mode": self.mode,
            "auto_classify": self.auto_classify,
            "auto_regionize": self.auto_regionize,
            "semantic_family": self.semantic_family,
            "commit_barrier_writes": sorted(self.commit_barrier_writes),
            "config_writes": sorted(self.config_writes),
            "irq_enable_writes": sorted(self.irq_enable_writes),
            "irq_clear_writes": sorted(self.irq_clear_writes),
            "data_reads": sorted(self.data_reads),
            "irq_status_reads": sorted(self.irq_status_reads),
            "status_reads": sorted(self.status_reads.keys()),
            "shadow_reads": sorted(self.shadow_reads.keys()),
            "config_reads": sorted(self.config_reads.keys()),
            "control_reads": sorted(self.control_reads.keys()),
            "buffer_pointer_regs": sorted(self.buffer_pointer_regs.keys()),
            "buffer_size_regs": sorted(self.buffer_size_regs.keys()),
            "buffer_readback_triggers": sorted(self.buffer_readback_triggers.keys()),
            "unknown_read_strategy": self.unknown_read_strategy,
            "unknown_write_strategy": self.unknown_write_strategy,
            "validate_control_reads": self.validate_control_reads,
        }
