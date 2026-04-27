import json
import logging
import numbers
import os
import time
from enum import Enum


logger = logging.getLogger(__name__)


class Role(Enum):
    CONFIG_WRITE = "config_write"
    START_WRITE = "start_write"
    IRQ_ENABLE_WRITE = "irq_enable_write"
    IRQ_CLEAR_WRITE = "irq_clear_write"
    STATUS_READ = "status_read"
    POLL_READ = "poll_read"
    DATA_READ = "data_read"
    IRQ_STATUS_READ = "irq_status_read"
    SHADOW_READ = "shadow_read"
    UNKNOWN = "unknown"


def role_value(role):
    if isinstance(role, Role):
        return role.value
    return str(role)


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


def _width_mask(size):
    bits = int(size) * 8
    return (1 << bits) - 1


def _jsonable(value):
    if isinstance(value, Role):
        return value.value
    if isinstance(value, numbers.Integral):
        return int(value)
    if isinstance(value, (list, tuple)):
        return [_jsonable(v) for v in value]
    if isinstance(value, set):
        return [_jsonable(v) for v in sorted(value)]
    if isinstance(value, dict):
        return {str(k): _jsonable(v) for k, v in value.items()}
    return value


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
        }


class PendingWriteQueue(object):
    def __init__(self, stats=None, tracer=None):
        self.items = []
        self.stats = stats
        self.tracer = tracer

    def __len__(self):
        return len(self.items)

    def append(self, addr, size, value, pc, role, source_kind="mmio_write", **extra):
        item = {
            "addr": int(addr),
            "size": int(size),
            "value": int(value),
            "pc": int(pc),
            "role": role_value(role),
            "source_kind": source_kind,
        }
        item.update(extra)
        self.items.append(item)
        if self.stats:
            self.stats.pending_writes += 1
        if self.tracer:
            self.tracer.emit("pending_write", **item)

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
                jlink_target.write_memory(
                    item["addr"], item["size"], item["value"], raw=False
                )
                if stats:
                    stats.jlink_writes += 1
                    stats.hardware_writes += 1
            if tracer:
                tracer.emit("hardware_write" if is_real else "shadow_write", **item)

        self.clear()
        if tracer:
            tracer.emit("flush_end", reason=reason, n=count, is_real=is_real)
        return count


class PlacementPolicy(object):
    def __init__(self, cfg=None):
        self.cfg = cfg or {}
        self.mode = self.cfg.get("mode", "hardware_step")

        self.commit_barrier_writes = _addr_set(
            self.cfg.get("commit_barrier_writes")
        )
        self.irq_enable_writes = _addr_set(self.cfg.get("irq_enable_writes"))
        self.irq_clear_writes = _addr_set(self.cfg.get("irq_clear_writes"))
        self.data_reads = _addr_set(self.cfg.get("data_reads"))
        self.irq_status_reads = _addr_set(self.cfg.get("irq_status_reads"))
        self.status_reads = _addr_map(self.cfg.get("status_reads"))
        self.shadow_reads = _addr_map(self.cfg.get("shadow_reads"))
        self.buffer_pointer_regs = _addr_map(self.cfg.get("buffer_pointer_regs"))
        self.buffer_size_regs = _addr_map(self.cfg.get("buffer_size_regs"))
        self.poll_compress = self.cfg.get("poll_compress", True)
        self.trace_file = self.cfg.get("trace_file")
        self.metadata = {}

    def is_hardware_step(self):
        return self.mode == "hardware_step"

    def is_symbolic_only(self):
        return self.mode == "symbolic_only"

    def is_no_batch(self):
        return self.mode == "trustdrive_no_batch"

    def classify_write(self, addr, size, value, pc):
        addr = int(addr)
        if addr in self.irq_enable_writes:
            return Role.IRQ_ENABLE_WRITE
        if addr in self.irq_clear_writes:
            return Role.IRQ_CLEAR_WRITE
        if addr in self.commit_barrier_writes:
            return Role.START_WRITE
        return Role.CONFIG_WRITE

    def classify_read(self, addr, size, pc):
        addr = int(addr)
        if addr in self.data_reads:
            return Role.DATA_READ
        if addr in self.irq_status_reads:
            return Role.IRQ_STATUS_READ
        if addr in self.status_reads:
            return Role.POLL_READ
        if addr in self.shadow_reads:
            return Role.SHADOW_READ
        return Role.UNKNOWN

    def needs_commit_after_write(self, addr, role):
        if self.is_symbolic_only():
            return False
        if self.is_hardware_step() or self.is_no_batch():
            return True
        return role in (
            Role.START_WRITE,
            Role.IRQ_ENABLE_WRITE,
            Role.IRQ_CLEAR_WRITE,
        )

    def must_use_hardware_read(self, role):
        if self.is_symbolic_only():
            return False
        return role in (Role.DATA_READ, Role.IRQ_STATUS_READ)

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
            self.metadata[str(name)] = int(value)
            return {"name": str(name), "value": int(value)}
        if addr in self.buffer_size_regs:
            spec = self.buffer_size_regs[addr]
            if isinstance(spec, dict):
                name = spec.get("name", str(addr))
            else:
                name = str(spec)
            self.metadata[str(name)] = int(value)
            return {"name": str(name), "value": int(value)}
        return None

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
        fill_value = _parse_int(spec.get("fill", 0))
        sync_size = _parse_int(spec.get("size", value))
        return {
            "addr": int(ptr),
            "size": int(sync_size),
            "value": int(fill_value),
            "pc": int(pc),
            "role": Role.CONFIG_WRITE,
            "source_kind": "buffer_sync",
            "source_addr": int(addr),
            "name": str(spec.get("name", ptr_name)),
        }

    def summary(self):
        return {
            "mode": self.mode,
            "commit_barrier_writes": sorted(self.commit_barrier_writes),
            "irq_enable_writes": sorted(self.irq_enable_writes),
            "irq_clear_writes": sorted(self.irq_clear_writes),
            "data_reads": sorted(self.data_reads),
            "irq_status_reads": sorted(self.irq_status_reads),
            "status_reads": sorted(self.status_reads.keys()),
            "shadow_reads": sorted(self.shadow_reads.keys()),
        }
