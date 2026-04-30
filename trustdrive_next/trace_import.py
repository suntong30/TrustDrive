import json

from .model import AccessType, Dependency, Region, ReplayNeed, Role


def load_jsonl(path):
    records = []
    with open(path, "r") as stream:
        for line in stream:
            line = line.strip()
            if not line:
                continue
            records.append(json.loads(line))
    return records


def role_from_record(record):
    role = record.get("role")
    if role == "status_read":
        return Role.STATUS_READ
    if role == "poll_read":
        return Role.POLL_READ
    if role == "data_read":
        return Role.DATA_READ
    if role == "irq_status_read":
        return Role.IRQ_STATUS_READ
    if role == "shadow_read":
        return Role.SHADOW_READ
    if role == "config_read":
        return Role.CONFIG_READ
    if role in ("control_read", "branch_read"):
        return Role.CONTROL_READ
    if role == "config_write":
        return Role.CONFIG_WRITE
    if role == "start_write":
        return Role.START_WRITE
    if role == "irq_enable_write":
        return Role.IRQ_ENABLE_WRITE
    if role == "irq_clear_write":
        return Role.IRQ_CLEAR_WRITE
    return Role.UNKNOWN


def deps_for_role(role):
    if role in (Role.DATA_READ, Role.IRQ_STATUS_READ):
        return [Dependency.OUTPUT_TAINTED]
    if role in (Role.CONTROL_READ, Role.POLL_READ, Role.STATUS_READ):
        return [Dependency.CONTROL_TAINTED]
    if role in (Role.START_WRITE, Role.CONFIG_WRITE, Role.IRQ_CLEAR_WRITE, Role.IRQ_ENABLE_WRITE):
        return [Dependency.SIDE_EFFECTING]
    if role == Role.IRQ_EVENT:
        return [Dependency.IRQ_CAUSAL]
    return []


def replay_need_for_role(role):
    if role in (Role.CONTROL_READ,):
        return ReplayNeed.BRANCH_TEMPLATE
    if role in (Role.POLL_READ, Role.STATUS_READ):
        return ReplayNeed.VALIDATED_STATUS
    if role in (Role.DATA_READ, Role.IRQ_STATUS_READ):
        return ReplayNeed.RUNTIME_DATA_READ
    if role == Role.IRQ_EVENT:
        return ReplayNeed.ISR_TEMPLATE
    return ReplayNeed.FIXED_TEMPLATE


def event_summary(record, index):
    return {
        "index": index,
        "kind": record.get("kind"),
        "addr": record.get("addr"),
        "pc": record.get("pc"),
        "size": record.get("size"),
        "value": record.get("value"),
        "role": record.get("role"),
        "peripheral": record.get("peripheral"),
    }


def regionize(records):
    regions = []
    pending_config = []
    pending_ids = []

    def flush_config():
        if not pending_config:
            return
        region_id = "R%d" % len(regions)
        regions.append(
            Region(
                region_id,
                Role.CONFIG_WRITE,
                AccessType.WRITE,
                events=list(pending_config),
                deps=[Dependency.SIDE_EFFECTING],
                replay_need=ReplayNeed.FIXED_TEMPLATE,
                name="config_write_batch",
                metadata={"event_ids": list(pending_ids)},
            )
        )
        del pending_config[:]
        del pending_ids[:]

    for index, record in enumerate(records):
        kind = record.get("kind")
        if kind == "mmio_write":
            role = role_from_record(record)
            event = event_summary(record, index)
            if role == Role.CONFIG_WRITE:
                pending_config.append(event)
                pending_ids.append(index)
                continue

            flush_config()
            barrier = role in (Role.START_WRITE, Role.IRQ_ENABLE_WRITE, Role.IRQ_CLEAR_WRITE)
            regions.append(
                Region(
                    "R%d" % len(regions),
                    role,
                    AccessType.WRITE,
                    events=[event],
                    deps=deps_for_role(role),
                    replay_need=replay_need_for_role(role),
                    name=role.value,
                    barrier=barrier,
                    metadata={"event_ids": [index]},
                )
            )
        elif kind == "mmio_read":
            flush_config()
            role = role_from_record(record)
            event = event_summary(record, index)
            regions.append(
                Region(
                    "R%d" % len(regions),
                    role,
                    AccessType.READ,
                    events=[event],
                    deps=deps_for_role(role),
                    replay_need=replay_need_for_role(role),
                    name=role.value,
                    metadata={"event_ids": [index]},
                )
            )
        elif kind in ("irq_arrive", "isr_enter", "isr_exit", "wait_irq"):
            flush_config()
            event = event_summary(record, index)
            regions.append(
                Region(
                    "R%d" % len(regions),
                    Role.IRQ_EVENT,
                    AccessType.IRQ,
                    events=[event],
                    deps=[Dependency.IRQ_CAUSAL],
                    replay_need=ReplayNeed.ISR_TEMPLATE,
                    name=kind,
                    barrier=True,
                    metadata={"event_ids": [index]},
                )
            )

    flush_config()
    return regions

