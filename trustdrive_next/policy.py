import importlib.util
import pprint


def parse_int(value):
    if value is None:
        return None
    if isinstance(value, int):
        return int(value)
    return int(value, 0)


def addr_set(values):
    if not values:
        return set()
    if isinstance(values, dict):
        values = values.keys()
    return set(parse_int(value) for value in values)


def addr_map(values):
    if not values:
        return {}
    if isinstance(values, dict):
        return {parse_int(key): value for key, value in values.items()}
    return {parse_int(value): {} for value in values}


def load_policy_py(path, variable="PLACEMENT_POLICY"):
    spec = importlib.util.spec_from_file_location("trustdrive_policy_manifest", path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return getattr(module, variable)


class EventClassifier(object):
    def __init__(self, manifest):
        self.manifest = manifest or {}
        self.commit_barrier_writes = addr_set(self.manifest.get("commit_barrier_writes"))
        self.config_writes = addr_set(self.manifest.get("config_writes"))
        self.irq_enable_writes = addr_set(self.manifest.get("irq_enable_writes"))
        self.irq_clear_writes = addr_set(self.manifest.get("irq_clear_writes"))
        self.data_reads = addr_set(self.manifest.get("data_reads"))
        self.irq_status_reads = addr_set(self.manifest.get("irq_status_reads"))
        self.status_reads = addr_map(self.manifest.get("status_reads"))
        self.shadow_reads = addr_map(self.manifest.get("shadow_reads"))
        self.config_reads = addr_map(self.manifest.get("config_reads"))
        self.control_reads = addr_map(self.manifest.get("control_reads"))
        self.unknown_write_strategy = self.manifest.get("unknown_write_strategy", "hardware")

    def classify_read(self, addr):
        addr = int(addr)
        if addr in self.data_reads:
            return "data_read"
        if addr in self.irq_status_reads:
            return "irq_status_read"
        if addr in self.status_reads:
            return "poll_read"
        if addr in self.shadow_reads:
            return "shadow_read"
        if addr in self.config_reads:
            return "config_read"
        if addr in self.control_reads:
            return "control_read"
        return "unknown"

    def classify_write(self, addr):
        addr = int(addr)
        if addr in self.irq_enable_writes:
            return "irq_enable_write"
        if addr in self.irq_clear_writes:
            return "irq_clear_write"
        if addr in self.commit_barrier_writes:
            return "start_write"
        if addr in self.config_writes or self.unknown_write_strategy == "config":
            return "config_write"
        return "unknown"

    def classify_record(self, record):
        kind = record.get("kind")
        if kind == "mmio_read" and record.get("addr") is not None:
            return self.classify_read(record["addr"])
        if kind == "mmio_write" and record.get("addr") is not None:
            return self.classify_write(record["addr"])
        return record.get("role")


def apply_policy(records, classifier, override=True):
    output = []
    for record in records:
        copy = dict(record)
        role = classifier.classify_record(copy)
        if role and (override or not copy.get("role") or copy.get("role") == "unknown"):
            copy["role"] = role
        output.append(copy)
    return output


def merge_addr_set(policy, key, values):
    current = addr_set(policy.get(key))
    current.update(int(value) for value in values if value is not None)
    policy[key] = sorted(current)


def merge_addr_map(policy, key, values):
    current = addr_map(policy.get(key))
    for addr, spec in values.items():
        if addr is None:
            continue
        current[int(addr)] = spec
    policy[key] = {str(key): current[key] for key in sorted(current)}


def build_runtime_policy(records, base_manifest=None):
    """Build a conservative online-recorder policy from a classified trace.

    This is meant for two-pass use: collect a broad hardware-backed trace,
    classify/solve it offline, then feed the emitted policy into the next
    recorder run so online placement decisions follow the same semantics.
    """
    policy = dict(base_manifest or {})
    policy.setdefault("mode", "trustdrive")
    policy.setdefault("unknown_read_strategy", "hardware")
    policy.setdefault("unknown_write_strategy", "hardware")
    policy.setdefault("validate_control_reads", True)

    config_writes = []
    start_writes = []
    irq_enable_writes = []
    irq_clear_writes = []
    data_reads = []
    irq_status_reads = []
    shadow_reads = {}
    config_reads = {}
    control_reads = {}
    status_reads = {}

    for record in records:
        if record.get("kind") not in ("mmio_read", "mmio_write", "irq_arrive", "isr_enter", "isr_exit", "wait_irq"):
            continue
        addr = record.get("addr")
        if addr is None:
            continue
        role = record.get("role") or "unknown"
        value = record.get("value")
        if role == "config_write":
            config_writes.append(addr)
        elif role == "start_write":
            start_writes.append(addr)
        elif role == "irq_enable_write":
            irq_enable_writes.append(addr)
        elif role == "irq_clear_write":
            irq_clear_writes.append(addr)
        elif role == "data_read":
            data_reads.append(addr)
        elif role == "irq_status_read":
            irq_status_reads.append(addr)
        elif role == "shadow_read":
            shadow_reads[int(addr)] = {"value": int(value)} if value is not None else {}
        elif role == "config_read":
            config_reads[int(addr)] = {"value": int(value)} if value is not None else {}
        elif role in ("control_read", "branch_read"):
            control_reads[int(addr)] = {}
        elif role in ("status_read", "poll_read"):
            status_reads[int(addr)] = {"value": int(value)} if value is not None else {}

    merge_addr_set(policy, "config_writes", config_writes)
    merge_addr_set(policy, "commit_barrier_writes", start_writes)
    merge_addr_set(policy, "irq_enable_writes", irq_enable_writes)
    merge_addr_set(policy, "irq_clear_writes", irq_clear_writes)
    merge_addr_set(policy, "data_reads", data_reads)
    merge_addr_set(policy, "irq_status_reads", irq_status_reads)
    merge_addr_map(policy, "shadow_reads", shadow_reads)
    merge_addr_map(policy, "config_reads", config_reads)
    merge_addr_map(policy, "control_reads", control_reads)
    merge_addr_map(policy, "status_reads", status_reads)
    return policy


def attach_placement_overrides(policy, plan):
    overrides = []
    for placement in plan.placements:
        for event in placement.region.events:
            kind = event.get("kind")
            addr = event.get("addr")
            if kind not in ("mmio_read", "mmio_write") or addr is None:
                continue
            overrides.append({
                "kind": kind,
                "addr": int(addr),
                "pc": None if event.get("pc") is None else int(event.get("pc")),
                "backend": placement.backend.value,
                "region": placement.region.id,
                "role": placement.region.role.value,
            })
    policy["placement_overrides"] = overrides
    return policy


def write_policy_py(path, policy, variable="PLACEMENT_POLICY"):
    with open(path, "w") as stream:
        stream.write("# Generated by trustdrive_next from a classified trace.\n")
        stream.write("# Feed this manifest to the online recorder for a two-pass run.\n")
        stream.write("%s = " % variable)
        stream.write(pprint.pformat(policy, width=100))
        stream.write("\n")
