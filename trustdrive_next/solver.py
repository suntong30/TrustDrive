from __future__ import division

from .model import (
    AccessType,
    Backend,
    Dependency,
    Placement,
    Plan,
    ReplayNeed,
    Role,
)


class CostProfile(object):
    """Small calibrated cost model for placement comparisons.

    The default units are abstract. Users can replace them with measured
    microbenchmark costs for QEMU, SWD/JLink reads, writes, validation, and
    bounded symbolic windows.
    """

    DEFAULTS = {
        "qemu": 1.0,
        "shadow": 1.0,
        "hardware_read": 35.0,
        "hardware_write": 35.0,
        "hardware_observe": 45.0,
        "symbolic_window": 80.0,
        "symbolic_validate": 95.0,
        "batch_setup": 42.0,
        "batch_item": 4.0,
        "flush": 42.0,
        "switch": 15.0,
        "expected_poll_iterations": 8.0,
    }

    def __init__(self, overrides=None):
        self.values = dict(self.DEFAULTS)
        self.values.update(overrides or {})

    def __getitem__(self, key):
        return float(self.values[key])

    def backend_cost(self, region, backend):
        event_count = max(1, len(region.events))
        if backend == Backend.QEMU:
            return self["qemu"] * event_count
        if backend == Backend.SHADOW:
            return self["shadow"] * event_count
        if backend == Backend.HARDWARE:
            if region.role in (Role.POLL_READ, Role.STATUS_READ):
                return self["hardware_read"] * self["expected_poll_iterations"]
            if region.access == AccessType.WRITE:
                return self["hardware_write"] * event_count
            if region.access == AccessType.READ:
                return self["hardware_read"] * event_count
            return (self["hardware_read"] + self["hardware_write"]) * event_count
        if backend == Backend.BATCH_HARDWARE:
            return self["batch_setup"] + self["batch_item"] * event_count
        if backend == Backend.SYMBOLIC:
            return self["symbolic_window"] * event_count
        if backend == Backend.SYMBOLIC_VALIDATE:
            return self["symbolic_validate"] * event_count
        if backend == Backend.HARDWARE_OBSERVE:
            return self["hardware_observe"] * event_count
        raise ValueError("missing cost for backend %r" % backend)

    def switch_cost(self, previous, current):
        if previous is None or previous == current:
            return 0.0
        return self["switch"]

    def flush_cost(self, pending_count):
        if pending_count <= 0:
            return 0.0
        return self["batch_setup"] + self["batch_item"] * pending_count


class PlacementSolver(object):
    """Constraint-first, cost-guided execution placement.

    This is intentionally not a global optimizer. It first fixes placements
    required by correctness, then applies local cost choices inside
    barrier-delimited epochs.
    """

    def __init__(self, cost_profile=None, symbolic_threshold=None):
        self.cost = cost_profile or CostProfile()
        self.symbolic_threshold = symbolic_threshold

    def mandatory_backend(self, region):
        role = region.role
        deps = set(region.deps)

        if role == Role.ORDINARY or region.access == AccessType.CPU:
            return Backend.QEMU, "ordinary CPU logic has no hardware dependency"
        if role in (Role.DATA_READ, Role.IRQ_STATUS_READ) or Dependency.OUTPUT_TAINTED in deps:
            return Backend.HARDWARE, "output/IRQ data must be hardware-backed"
        if role == Role.IRQ_EVENT or Dependency.IRQ_CAUSAL in deps:
            return Backend.HARDWARE_OBSERVE, "IRQ causality must be physically observed"
        if role == Role.UNKNOWN:
            return Backend.HARDWARE, "unknown MMIO falls back to hardware"
        if role == Role.CONTROL_READ or Dependency.CONTROL_TAINTED in deps:
            return Backend.SYMBOLIC_VALIDATE, "control-flow MMIO read needs a branch template"
        if role == Role.START_WRITE:
            return Backend.HARDWARE, "start/enable/trigger write is a commit barrier"
        if role in (Role.IRQ_ENABLE_WRITE, Role.IRQ_CLEAR_WRITE):
            return Backend.HARDWARE, "interrupt enable/clear is side-effecting"
        return None, None

    def candidates(self, region):
        mandatory, _ = self.mandatory_backend(region)
        if mandatory is not None:
            return [mandatory]

        role = region.role
        if role == Role.CONFIG_WRITE:
            return [Backend.BATCH_HARDWARE, Backend.HARDWARE]
        if role in (Role.CONFIG_READ, Role.SHADOW_READ):
            return [Backend.SHADOW, Backend.HARDWARE]
        if role in (Role.POLL_READ, Role.STATUS_READ):
            return [Backend.SYMBOLIC_VALIDATE, Backend.HARDWARE]
        if role == Role.CONTROL_READ or Dependency.CONTROL_TAINTED in region.deps:
            return [Backend.SYMBOLIC_VALIDATE]
        return [Backend.HARDWARE]

    def choose_optional_backend(self, region, previous_backend):
        choices = self.candidates(region)
        best = None
        for backend in choices:
            base = self.cost.backend_cost(region, backend)
            total = base + self.cost.switch_cost(previous_backend, backend)
            if self.symbolic_threshold is not None and backend in (
                Backend.SYMBOLIC,
                Backend.SYMBOLIC_VALIDATE,
            ):
                hw_cost = self.cost.backend_cost(region, Backend.HARDWARE)
                if total > hw_cost * self.symbolic_threshold:
                    continue
            if best is None or total < best[1]:
                best = (backend, total)
        if best is None:
            backend = Backend.HARDWARE
            return backend, self.cost.backend_cost(region, backend), "symbolic estimate exceeded threshold"
        backend, total = best
        if backend == Backend.BATCH_HARDWARE:
            reason = "batchable config writes before next barrier"
        elif backend == Backend.SYMBOLIC_VALIDATE:
            reason = "recover control structure, then validate on hardware"
        elif backend == Backend.SHADOW:
            reason = "read from hardware-seeded shadow state"
        else:
            reason = "lowest-cost feasible backend"
        return backend, total, reason

    def solve(self, regions):
        placements = []
        previous_backend = None
        pending_batch = 0
        flushes = 0
        batch_items = 0
        symbolic_windows = 0
        hardware_observations = 0
        total_cost = 0.0

        for region in regions:
            mandatory, mandatory_reason = self.mandatory_backend(region)
            flush_before = False

            if region.barrier or mandatory in (Backend.HARDWARE, Backend.HARDWARE_OBSERVE):
                if pending_batch:
                    total_cost += self.cost.flush_cost(pending_batch)
                    flushes += 1
                    flush_before = True
                    pending_batch = 0

            if mandatory is not None:
                backend = mandatory
                cost = self.cost.backend_cost(region, backend)
                cost += self.cost.switch_cost(previous_backend, backend)
                reason = mandatory_reason
            else:
                backend, cost, reason = self.choose_optional_backend(region, previous_backend)

            if backend == Backend.BATCH_HARDWARE:
                pending_batch += max(1, len(region.events))
                batch_items += max(1, len(region.events))
            if backend in (Backend.SYMBOLIC, Backend.SYMBOLIC_VALIDATE):
                symbolic_windows += 1
            if backend in (Backend.HARDWARE, Backend.HARDWARE_OBSERVE):
                hardware_observations += 1

            total_cost += cost
            placements.append(Placement(region, backend, reason, cost, flush_before))
            previous_backend = backend

        if pending_batch:
            total_cost += self.cost.flush_cost(pending_batch)
            flushes += 1

        stats = {
            "regions": len(regions),
            "estimated_cost": total_cost,
            "flushes": flushes,
            "batched_mmio_writes": batch_items,
            "symbolic_windows": symbolic_windows,
            "hardware_observations": hardware_observations,
        }
        return Plan(placements, stats)
