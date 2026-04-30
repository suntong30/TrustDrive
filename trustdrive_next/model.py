import json
from enum import Enum


class Backend(Enum):
    QEMU = "qemu"
    SYMBOLIC = "symbolic"
    HARDWARE = "hardware"
    BATCH_HARDWARE = "batch_hardware"
    SYMBOLIC_VALIDATE = "symbolic_validate"
    SHADOW = "shadow"
    HARDWARE_OBSERVE = "hardware_observe"


class AccessType(Enum):
    CPU = "cpu"
    READ = "read"
    WRITE = "write"
    READ_WRITE = "read_write"
    IRQ = "irq"


class Role(Enum):
    ORDINARY = "ordinary"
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
    IRQ_EVENT = "irq_event"
    UNKNOWN = "unknown"


class Dependency(Enum):
    NONE = "none"
    CONTROL_TAINTED = "control_tainted"
    OUTPUT_TAINTED = "output_tainted"
    SIDE_EFFECTING = "side_effecting"
    IRQ_CAUSAL = "irq_causal"


class ReplayNeed(Enum):
    FIXED_TEMPLATE = "fixed_template"
    BRANCH_TEMPLATE = "branch_template"
    RUNTIME_DATA_READ = "runtime_data_read"
    ISR_TEMPLATE = "isr_template"
    VALIDATED_STATUS = "validated_status"


def enum_value(value):
    if isinstance(value, Enum):
        return value.value
    return value


def parse_enum(enum_cls, value, default=None):
    if isinstance(value, enum_cls):
        return value
    if value is None:
        return default
    for item in enum_cls:
        if item.value == value or item.name == str(value).upper():
            return item
    if default is not None:
        return default
    raise ValueError("unknown %s value: %r" % (enum_cls.__name__, value))


class Region(object):
    def __init__(
        self,
        region_id,
        role,
        access,
        events=None,
        deps=None,
        replay_need=None,
        name=None,
        barrier=False,
        metadata=None,
    ):
        self.id = str(region_id)
        self.name = name or self.id
        self.role = parse_enum(Role, role, Role.UNKNOWN)
        self.access = parse_enum(AccessType, access, AccessType.READ_WRITE)
        self.events = list(events or [])
        self.deps = [parse_enum(Dependency, dep, Dependency.NONE) for dep in (deps or [])]
        self.replay_need = parse_enum(ReplayNeed, replay_need, None)
        self.barrier = bool(barrier)
        self.metadata = dict(metadata or {})

    def to_dict(self):
        return {
            "id": self.id,
            "name": self.name,
            "role": self.role.value,
            "access": self.access.value,
            "events": self.events,
            "deps": [dep.value for dep in self.deps],
            "replay_need": enum_value(self.replay_need),
            "barrier": self.barrier,
            "metadata": self.metadata,
        }


class Placement(object):
    def __init__(self, region, backend, reason, cost=0.0, flush_before=False):
        self.region = region
        self.backend = parse_enum(Backend, backend)
        self.reason = reason
        self.cost = float(cost)
        self.flush_before = bool(flush_before)

    def to_dict(self):
        return {
            "region": self.region.to_dict(),
            "backend": self.backend.value,
            "reason": self.reason,
            "cost": self.cost,
            "flush_before": self.flush_before,
        }


class Plan(object):
    def __init__(self, placements, stats=None):
        self.placements = list(placements)
        self.stats = dict(stats or {})

    def to_dict(self):
        return {
            "placements": [placement.to_dict() for placement in self.placements],
            "stats": self.stats,
        }

    def to_json(self):
        return json.dumps(self.to_dict(), sort_keys=True, indent=2)

