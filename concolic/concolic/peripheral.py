from capstone import *
from capstone.arm  import *
from avatar2 import *
from avatar2.peripherals import *

import angr as a
import claripy
import archinfo

import traceback
import time
import uuid
import json
import os

import concolic.utils as utils
import concolic.algs as algs
import concolic.placement as placement
from concolic.symbolic_budget import SymbolicWindowBudget, SymbolicWindowLimit

logger = logging.getLogger(__name__)

class IgnorePeripheral(AvatarPeripheral):


    def debug_funcRead(self, state):
        """
        Handle memory read operation:
        1. Put a symbol for the value from a peripheral.
        2. Back to Qemu for private peripheral
        3. Read RAM
        """
        addr = state.solver.eval(state.inspect.mem_read_address)

        # if already meet core peripheral, we do not need to solve it and replay.
        if utils.inMemoryRange(addr) and not utils.GV.pri_periph:
            if not utils.GV.explore and len(utils.GV.global_v) != 0:
                # Bound the symbolic window at the next MMIO observation point.
                logger.debug("[+] transfering to qemu due to secondary peripheral read")
                size = state.inspect.mem_read_length
                try:
                    size = int(size)
                except (TypeError, ValueError):
                    size = None
                self._emit_trace(
                    "symbolic_stop",
                    addr=addr,
                    pc=state.scratch.ins_addr,
                    reason="secondary_mmio_read",
                    size=size,
                )
                utils.GV.pri_periph = True
                return
            ##### todo: need to extract real width
            sym_input = claripy.BVS('input'+uuid.uuid4().hex.upper(), state.inspect.mem_read_length * 8)
            self._injecting_symbolic_read = True
            try:
                if state.inspect.mem_read_length == 4:
                    state.mem[addr].uint32_t = sym_input
                elif state.inspect.mem_read_length == 2:
                    state.mem[addr].uint16_t = sym_input
                elif state.inspect.mem_read_length == 1:
                    state.mem[addr].uint8_t = sym_input
                else:
                    logger.debug("cannot handle length")
                    assert False
            finally:
                self._injecting_symbolic_read = False

            if not utils.GV.explore:
                tup = [addr, state.scratch.ins_addr, sym_input]
                utils.GV.global_v.append(tup)
                # only print out sym insertion for real path
                logger.debug("[+] Insert one sym at pc " + format(state.scratch.ins_addr, "#05x") +
                             " for addr " + format(addr, "#05x"))
                logger.debug("[+] There are " + format(len(utils.GV.global_v)) + " symbols now.")
                self._emit_trace(
                    "symbolic_input",
                    addr=addr,
                    pc=state.scratch.ins_addr,
                    size=state.inspect.mem_read_length,
                    bits=state.inspect.mem_read_length * 8,
                    symbol=str(sym_input),
                )
            return

        if not utils.GV.explore and 0xe0000000 <= addr <= 0xefffffff:
            logger.debug("[+] Unknown system control register in Angr")
            # should transter to QEMU
            utils.GV.pri_periph = True

    def debug_funcWrite(self, state):
        if getattr(self, "_injecting_symbolic_read", False):
            return

        addr = state.solver.eval(state.inspect.mem_write_address)
        if not utils.GV.explore and utils.inMemoryRange(addr):
            # The next MMIO write is a hardware barrier for the current
            # symbolic window. Hand it back to QEMU/TrustDrive placement.
            logger.debug("[+] transfering to qemu due to peripheral write barrier")
            size = state.inspect.mem_write_length
            try:
                size = int(size)
            except (TypeError, ValueError):
                size = None
            self._emit_trace(
                "symbolic_stop",
                addr=addr,
                pc=state.scratch.ins_addr,
                reason="mmio_write_barrier",
                size=size,
            )
            utils.GV.pri_periph = True


    def explore_path(self, depth, simgr, regs_dic, angrPath):
        """
        Explore paths in angr
        """
        angrPath.append("----------------")
        angrPath.append("Start: " + self.name)
        while depth != 0:
            simgr.stopToQemu = False
            logger.debug("[+] Depth =================> " + format(depth))
            logger.debug("[+] len(simgr.active) =================> " + format(len(simgr.active)))
            while len(simgr.active) == 1 and not simgr.stopToQemu:
                # step until the first symbolic branch
                # Not likely to transfer to Qemu for the first state.
                state = simgr.active[0]

                utils.record_hisPath(state.addr)
                angrPath.append(format(state.addr, "#04x"))

                simgr.step(step_func = utils.stepfunc_normal, opt_level=0)

            assert(not utils.GV.pri_periph)
            if simgr.stopToQemu:
                break
            assert(len(simgr.active) != 1)

            if len(simgr.active) >= 2:
                logger.debug("[+] " + format(len(simgr.active)) + " branches in depth: " + format(depth))
                branch_addrs = []
                for s_debug in simgr.active:
                    logger.debug("[+] branch addr: " + format(s_debug.addr, "#04x"))
                    branch_addrs.append(s_debug.addr)
                self._emit_trace(
                    "symbolic_branch",
                    depth=depth,
                    branch_addrs=branch_addrs,
                    n=len(branch_addrs),
                )

                alg = algs.algorithm(state.copy(), simgr, self.alg, self.angr.angr, regs_dic['cpsr'])
                keep_addr = alg.process()
                logger.debug("[+] take addr: " + format(keep_addr, "#04x"))
                self._emit_trace("symbolic_take", depth=depth, addr=keep_addr)
                simgr.move(from_stash='active', to_stash='deadended', filter_func = lambda state: state.addr != keep_addr)
                assert(len(simgr.active) == 1)
            depth -= 1

        # last choosen path is not recorded
        if len(simgr.active) > 0:
            utils.record_hisPath(simgr.active[0].addr)
            angrPath.append(format(simgr.active[0].addr, "#04x"))


    def solve_path(self, simgr, pc, angrPath):
        """
        Generete the peripheral values according to paths
        """
        logger.debug("[+] Active state count #: " + format(len(simgr.active)))
        logger.debug("[+] Symbol count #: " + format(len(utils.GV.global_v)))
        logger.debug("[+] Solving ...")
        
        if len(simgr.active)> 0:
            assert(len(simgr.active) == 1)
            state = simgr.active[0]
            logger.debug("[+] solving for state: " + str(state))
            # global_v: [[addr, ins_addr, sym_input], ...]
            for list_entry in utils.GV.global_v:
                # If we want to feed a fixed value, here is also a place.
                sym = list_entry[2]

                r = state.solver.eval_upto(sym, 3)
                assert len(r) != 0

                import numpy as np
                r = np.array(r, dtype=np.int)
                r = r[np.nonzero(r)]
                if len(r) == 0:
                    solved_v = 0
                else:
                    solved_v = int(np.min(r))

                list_entry.append(solved_v)
                logger.debug("[+] Solved, peripheral addr: " + format(list_entry[0],'#04x') +
                            ", value: " + format(solved_v, '#04x') +
                            ", size: " + format(sym.length//8) +
                            ", pc: " + format(list_entry[1], '#04x'))
                self._emit_trace(
                    "symbolic_solve",
                    addr=list_entry[0],
                    pc=list_entry[1],
                    value=solved_v,
                    size=sym.length // 8,
                )
            assert(len(simgr.active) == 1)
            ret = utils.GV.global_v[0][3]
            fetch_v = utils.GV.global_v.pop(0)
            logger.debug("[+] Feed value: " + format(ret, '#04x') + 
                        " for peripheral addr: " + format(fetch_v[0], '#04x'))
            logger.debug("[+] Remaining #" + format(len(utils.GV.global_v)) + " symbols.")
            logger.debug("[+] Done...")
            assert (fetch_v[1] & ~1 == pc  & ~1), "fetch_v[1]: " + format(fetch_v[1], "#04x") + ", pc: " + format(pc, "#04x")

            angrPath.append("\n")
            utils.log_realPath(angrPath)
            self._emit_trace("symbolic_path", path=angrPath)
            
            return ret
        
        utils.GV.global_v = []
        return None

    def _emit_trace(self, kind, **fields):
        if hasattr(self, "tracer") and self.tracer:
            fields.setdefault("peripheral", self.name)
            fields.setdefault("peripheral_base", self.address)
            fields.setdefault("mode", self.policy.mode)
            self.tracer.emit(kind, **fields)

    def _emit_placement_decision(self, op, addr, size, pc, role, backend, reason, **extra):
        fields = {
            "op": op,
            "addr": addr,
            "size": size,
            "pc": pc,
            "role": role,
            "backend": backend,
            "reason": reason,
            "pending_writes": len(self.pending_writes) if hasattr(self, "pending_writes") else 0,
        }
        fields.update(extra)
        self._emit_trace("placement_decision", **fields)

    def _in_irq(self, regs_dic):
        return (regs_dic.get('cpsr', 0) & 0x01FF) >= 16

    def _hardware_read(self, addr, size, pc, role, reason="manual"):
        if self.jlink_target is None or not self.is_use_real or self.policy.is_symbolic_only():
            self._emit_trace(
                "hardware_read_unavailable",
                reason=reason,
                addr=addr,
                size=size,
                pc=pc,
                role=role,
            )
            return 0

        value = self.jlink_target.read_memory(addr, size, raw=False)
        self.stats.jlink_reads += 1
        self.stats.hardware_reads += 1
        logger.debug(f"[-] Read from jlink, ADDR:" + format(addr, "#04x")
            + ", VALUE:" + format(value, "#04x"))
        self._emit_trace(
            "hardware_read",
            reason=reason,
            addr=addr,
            size=size,
            pc=pc,
            value=value,
            role=role,
        )
        readback = self.policy.buffer_readback_for_read(addr, size, value, pc)
        if readback is not None:
            self._apply_buffer_readback(readback, reason=reason)
        return value

    def _trace_buffer_fields(self, item):
        fields = {}
        for key, value in item.items():
            if key == "value":
                continue
            if key == "token":
                continue
            fields[key] = value
        if item.get("raw"):
            raw_value = item.get("value", b"")
            fields["raw_len"] = len(raw_value)
            fields["raw_preview"] = bytes(raw_value[:16]).hex()
            fields["raw_value"] = bytes(raw_value).hex()
        elif "value" in item:
            fields["value"] = item.get("value")
        return fields

    def _finish_read(self, addr, size, pc, role, value, backend=None, reason=None):
        self._emit_trace(
            "mmio_read_result",
            addr=addr,
            size=size,
            pc=pc,
            value=value,
            role=role,
            backend=backend,
            reason=reason,
        )
        return value

    def _mark_recording_failure(self, reason):
        if not getattr(self, "recording_failure", None):
            self.recording_failure = str(reason)
            self._emit_trace("recording_failure", error=str(reason))

    def _read_emulated_bytes(self, addr, size):
        errors = []
        if self.qemu is not None:
            try:
                data = self.qemu.read_memory(addr, 1, size, raw=True)
                return bytes(data)
            except Exception as exc:
                errors.append("qemu=%s" % exc)
        if self.angr is not None:
            try:
                data = self.angr.read_memory(addr, 1, size, raw=True)
                return bytes(data)
            except Exception as exc:
                errors.append("angr=%s" % exc)
        raise RuntimeError(
            "failed to read emulated buffer at %#x (%s)" % (addr, "; ".join(errors))
        )

    def _write_emulated_bytes(self, addr, data):
        payload = bytes(data)
        qemu_write_error = None
        wrote_shared_ram = self._write_shared_ram_bytes(addr, payload)

        if self.qemu is not None and not wrote_shared_ram:
            try:
                ok = self.qemu.write_memory(addr, 1, payload, raw=True)
                if ok is False:
                    raise RuntimeError("qemu write_memory failed at %#x" % addr)
            except Exception as exc:
                qemu_write_error = exc

        if self.angr is not None:
            ok = self.angr.write_memory(addr, 1, payload, raw=True)
            if ok is False:
                raise RuntimeError("angr write_memory failed at %#x" % addr)
        if qemu_write_error is not None:
            raise qemu_write_error

    def _write_shared_ram_bytes(self, addr, data):
        ram_file = getattr(self.angr, "ram_file", None)
        if not isinstance(ram_file, dict):
            return False

        start = ram_file.get("start")
        size = ram_file.get("size")
        path = ram_file.get("file")
        if start is None or size is None or not path:
            return False

        payload = bytes(data)
        end = start + size
        if addr < start or addr + len(payload) > end:
            return False
        if not os.path.exists(path):
            return False

        with open(path, "r+b") as shm:
            shm.seek(addr - start)
            shm.write(payload)
            shm.flush()
        return True

    def _apply_buffer_readback(self, readback, reason="manual"):
        try:
            data = self.jlink_target.read_memory(
                readback["addr"], 1, readback["size"], raw=True
            )
            self.stats.jlink_reads += 1
            self.stats.hardware_reads += 1
            self._write_emulated_bytes(readback["addr"], data)
            self.policy.mark_buffer_readback(readback.get("token"))
            self._emit_trace(
                "buffer_readback",
                reason=reason,
                **self._trace_buffer_fields(dict(readback, value=data))
            )
            return data
        except Exception as exc:
            self._emit_trace(
                "buffer_readback_failed",
                reason=reason,
                error=str(exc),
                **self._trace_buffer_fields(readback)
            )
            raise

    def _fallback_read(self, addr, size, pc, role, reason="fallback"):
        if self.jlink_target is not None and self.is_use_real and not self.policy.is_symbolic_only():
            self.stats.hardware_fallbacks += 1
            try:
                self.flush_pending(reason=reason)
                self.validate_pending(reason=reason)
                return self._hardware_read(addr, size, pc, role, reason=reason)
            except Exception as exc:
                self.pending_validations = []
                self._emit_trace(
                    "hardware_fallback_failed",
                    reason=reason,
                    addr=addr,
                    size=size,
                    pc=pc,
                    role=role,
                    error=str(exc),
                )
        self._emit_trace(
            "read_default_zero",
            reason=reason,
            addr=addr,
            size=size,
            pc=pc,
            role=role,
        )
        if self.is_use_real and not self.policy.is_symbolic_only():
            # Unblock the MMIO transport, but prohibit further writes and reject
            # the entire capture. Zero is not certified hardware evidence.
            self._mark_recording_failure("hardware read unavailable at %#x" % addr)
        return 0

    def _symbolic_fallback(self, addr, size, pc, role, reason):
        # A physical fallback must not be reported as a validated solver value.
        self._last_symbolic_fallback = reason
        utils.GV.global_v = []
        return self._fallback_read(addr, size, pc, role, reason=reason)

    def _symbolic_read(self, addr, size, pc, regs_dic, role):
        self._last_symbolic_fallback = None
        # addr, pc, sym, branch1 input, branch2 input, etc...
        while len(utils.GV.global_v) != 0:
            logger.debug("[+] reuse previous solver result")
            logger.debug("[+] current solver result count: #" + format(len(utils.GV.global_v)))
            # In some cases, angr generate a value for a peripheral, but Qemu does not walk that path.
            # e.g., itt eq
            #       ldreq r1, [r0, #80]
            # Anyway, regenerate a value for the peripheral does not matter and affects consumed time only.
            fetch_v = utils.GV.global_v.pop(0)
            if len(fetch_v) < 4:
                logger.debug("[+] solver result has no concrete value; falling back to hardware")
                utils.GV.global_v = []
                return self._symbolic_fallback(addr, size, pc, role, reason="symbolic_reuse_empty")
            if fetch_v[1] & ~1 == pc & ~1:
                peri_v = fetch_v[3]

                logger.debug("[+] consume one sym at addr: " + format(fetch_v[0], '#04x') +
                             ", stored pc: " + format(fetch_v[1], '#04x') +
                             ", with value: " + format(peri_v, '#04x'))
                self.stats.symbolic_reads += 1
                self._emit_trace(
                    "symbolic_read",
                    backend="reuse",
                    addr=addr,
                    size=size,
                    pc=pc,
                    value=peri_v,
                    role=role,
                )
                return peri_v
            else:
                logger.debug("[+] PC NOT MATCH! Wrong path? stored pc: " + format(fetch_v[1], "#04x") +
                             ", present pc: " + format(pc, "#04x"))
                if (len(utils.GV.global_v) == 0):
                    if len(fetch_v) < 4:
                        logger.debug("[+] solver result has no concrete value; falling back to hardware")
                        return self._symbolic_fallback(addr, size, pc, role, reason="symbolic_pc_mismatch_empty")
                    peri_v = fetch_v[3]
                    logger.debug("[+] consume one sym at addr: " + format(fetch_v[0], '#04x') +
                        ", stored pc: " + format(fetch_v[1], '#04x') +
                        ", with value: " + format(peri_v, '#04x'))
                    self.stats.symbolic_reads += 1
                    self._emit_trace(
                        "symbolic_read",
                        backend="reuse_pc_mismatch",
                        addr=addr,
                        size=size,
                        pc=pc,
                        value=peri_v,
                        role=role,
                    )
                    return peri_v

        logger.debug("[+] Switching the execution to angr")

        state = self.angr.angr.factory.avatar_state(self.angr, load_register_from=regs_dic,
                                                    ram_file = self.angr.ram_file)

        cfg = getattr(self.policy, 'cfg', {})
        budget = SymbolicWindowBudget(cfg.get('symbolic_max_blocks', 128),
                                      cfg.get('symbolic_max_seconds', 3.0))
        # The inspector survives state copies, including heuristic lookahead.
        # Wall-time checks are cooperative; individual solver calls are also
        # bounded. This is not a hard real-time deadline for the host process.
        solver_timeout = int(cfg.get('symbolic_solver_timeout_ms', 1000))
        if solver_timeout < 1:
            raise ValueError('Symbolic solver timeout must be positive')
        state.solver._solver.timeout = solver_timeout
        state.inspect.b('irsb', when=a.BP_BEFORE, action=budget.before_block)

        # only hook skipable_ins for the init state. Others will be hooked by step_function
        utils.hook_skip(state)

        # hooks
        state.inspect.b('mem_read', when=a.BP_BEFORE, action=self.debug_funcRead)
        state.inspect.b('mem_write', when=a.BP_BEFORE, action=self.debug_funcWrite)

        logger.debug("[+] ANGR stepping")

        # note synchronous exceptions are NOT handled yet. RTOS may be stuck ...
        # need to transfer to QEMU if a synchronous exception is taken
        # send PV is writing 0x10000000 to 0xE0000ED04
        simgr = self.angr.angr.factory.simgr(state)

        # possibly use unicore to skip unsupported instructions?
        # how Oppologist works under the hook is unknown. avoid using it.
        # simgr.use_technique(angr.exploration_techniques.Oppologist())

        self.angr.angr.engines.vex.default_strict_block_end = True

        # angrPath log the path walked in angr.
        angrPath = []

        previous_explore = utils.GV.explore
        previous_forward_depth = utils.Settings.forward_depth
        branch_depth = int(cfg.get('symbolic_branch_depth', utils.Settings.depth))
        forward_depth = int(cfg.get('symbolic_forward_depth', previous_forward_depth))
        if branch_depth < 1 or forward_depth < 1:
            raise ValueError('Symbolic branch and lookahead bounds must be positive')
        utils.Settings.forward_depth = forward_depth
        try:
            self.explore_path(branch_depth, simgr, regs_dic, angrPath)
            budget.check()
            ret = self.solve_path(simgr, pc, angrPath)
            budget.check()
        except SymbolicWindowLimit as exc:
            self._emit_trace('symbolic_window_limit', addr=addr, size=size,
                             pc=pc, reason=str(exc), **budget.evidence())
            return self._symbolic_fallback(addr, size, pc, role,
                                           reason='symbolic_window_limit')
        finally:
            # Heuristic exploration can abort before restoring these globals.
            utils.GV.explore = previous_explore
            utils.GV.pri_periph = False
            utils.Settings.forward_depth = previous_forward_depth
        if ret is None:
            logger.debug("[+] angr did not produce a concrete value; falling back to hardware")
            return self._symbolic_fallback(addr, size, pc, role, reason="symbolic_no_value")

        self.stats.symbolic_reads += 1
        self._emit_trace(
            "symbolic_read",
            backend="angr",
            addr=addr,
            size=size,
            pc=pc,
            value=ret,
            role=role,
        )
        return ret

    def _append_policy_buffer_sync(self, addr, size, value, pc, immediate=False):
        sync = self.policy.buffer_sync_for_write(addr, size, value, pc)
        if sync is None:
            return
        sync = dict(sync)
        if sync.get("sync") == "qemu_to_hardware":
            sync["value"] = self._read_emulated_bytes(sync["addr"], sync["size"])
            sync["raw"] = True
        else:
            sync["raw"] = bool(sync.get("raw", False))

        self._emit_trace("buffer_sync_queued", **self._trace_buffer_fields(sync))
        if immediate and self.jlink_target is not None and self.is_use_real:
            if sync.get("raw"):
                self.jlink_target.write_memory(sync["addr"], 1, sync["value"], raw=True)
            else:
                self.jlink_target.write_memory(sync["addr"], sync["size"], sync["value"], raw=False)
            self.stats.jlink_writes += 1
            self.stats.hardware_writes += 1
            self._emit_trace("hardware_write", **self._trace_buffer_fields(sync))
            self._emit_trace(
                "buffer_sync_applied",
                reason="immediate",
                is_real=True,
                **self._trace_buffer_fields(sync)
            )
            return

        self.pending_writes.append(
            sync["addr"],
            sync["size"],
            sync["value"],
            sync["pc"],
            sync["role"],
            source_kind=sync["source_kind"],
            raw=sync.get("raw", False),
            source_addr=sync["source_addr"],
            name=sync["name"],
            sync=sync.get("sync"),
        )

    def flush_pending(self, reason="manual"):
        is_real = (
            self.jlink_target is not None
            and self.is_use_real
            and not self.policy.is_symbolic_only()
        )
        return self.pending_writes.flush(
            self.jlink_target,
            reason=reason,
            tracer=self.tracer,
            stats=self.stats,
            is_real=is_real,
        )

    def validate_pending(self, reason="manual"):
        if len(self.pending_validations) == 0:
            return 0

        if self.jlink_target is None or not self.is_use_real or self.policy.is_symbolic_only():
            count = len(self.pending_validations)
            self._emit_trace("validate_skip", reason=reason, n=count)
            self.pending_validations = []
            return count

        count = 0
        for validation in list(self.pending_validations):
            addr = validation["addr"]
            size = validation["size"]
            expected = validation["expected"]
            mask = validation["mask"]
            pc = validation["pc"]
            hardware = None
            ok = False
            max_attempts = self.policy.validation_retries + 1
            observations = []
            read_error = None
            for attempt in range(max_attempts):
                self.stats.jlink_reads += 1
                try:
                    hardware = int(self.jlink_target.read_memory(addr, size, raw=False))
                except Exception as exc:
                    read_error = str(exc)
                    observations.append({"attempt": attempt + 1, "error": read_error})
                    ok = None
                    break
                observations.append({"attempt": attempt + 1, "hardware": hardware})
                ok = bool((hardware & mask) == (expected & mask))
                if ok or attempt == max_attempts - 1:
                    break
                if self.policy.validation_delay_s > 0:
                    time.sleep(self.policy.validation_delay_s)
            self.stats.validations += 1
            self._emit_trace(
                "validate_status",
                reason=reason,
                addr=addr,
                size=size,
                pc=pc,
                expected=expected,
                mask=mask,
                hardware=hardware,
                ok=ok,
                attempts=len(observations),
                max_attempts=max_attempts,
                observations=observations,
                error=read_error,
                oracle="masked_register_equality",
            )
            if not ok:
                self.stats.validation_failures += 1
                raise RuntimeError(
                    "hardware validation failed at %#x: hw=%s expected=%#x mask=%#x error=%s"
                    % (addr, hardware, expected, mask, read_error)
                )
            count += 1

        self.pending_validations = []
        return count

    def end_transaction(self, reason="transaction_end"):
        if getattr(self, "recording_failure", None):
            raise RuntimeError("capture rejected: " + self.recording_failure)
        self.flush_pending(reason=reason)
        self.validate_pending(reason=reason)
        if hasattr(self, "region_tracker") and self.region_tracker:
            self.region_tracker.boundary(reason)
        if hasattr(self, "policy") and self.policy:
            self.policy.boundary(reason)
        self._emit_trace("stats", reason=reason, **self.stats.to_dict())

    def shutdown(self):
        try:
            self.end_transaction(reason="shutdown")
        finally:
            if hasattr(self, "tracer") and self.tracer:
                self.tracer.close()

    def hw_read(self, offset, size, pc, regs):
        if getattr(self, "recording_failure", None):
            return 0
        try:
            self.busy = True
            addr = self.address + offset
            regs_dic = utils.arrary_to_dict(regs, pc)
            role, role_meta = self.policy.classify_read(addr, size, pc, explain=True)
            in_irq = self._in_irq(regs_dic)
            self.stats.mmio_reads += 1
            backend, backend_reason = self.policy.read_backend(role, addr, size, pc=pc)
            self._emit_trace(
                "mmio_read",
                addr=addr,
                size=size,
                pc=pc,
                role=role,
                in_irq=in_irq,
            )
            self._emit_trace(
                "semantic_classification",
                op="read",
                addr=addr,
                size=size,
                pc=pc,
                role=role,
                source=role_meta.get("source"),
                register_name=role_meta.get("register_name"),
                in_irq=in_irq,
            )
            self._emit_placement_decision(
                "read", addr, size, pc, role, backend, backend_reason, in_irq=in_irq
            )
            if hasattr(self, "region_tracker") and self.region_tracker:
                self.region_tracker.observe(
                    role,
                    "read",
                    addr,
                    size,
                    pc,
                    barrier=self.policy.region_barrier("read", role),
                    source=role_meta.get("source"),
                    register_name=role_meta.get("register_name"),
                )

            fixed = utils.has_fixedPV(addr, pc)
            if fixed is not None:
                self.stats.fixed_reads += 1
                self._emit_trace(
                    "fixed_read",
                    addr=addr,
                    size=size,
                    pc=pc,
                    value=fixed,
                    role=role,
                )
                return self._finish_read(
                    addr, size, pc, role, fixed, backend="fixed", reason="fixed_read"
                )

            logger.debug("+++++++++++++++++++++++++++++++++")
            logger.debug("[+] QEMU reached peripheral: read")
            logger.debug("[+] Read: " + self.name + ", at: " + format(addr, '#04x') +
                         "(" + format(offset, '#04x') + "), size: " + format(size, '#04x') + 
                         ", pc: " + format(pc, '#04x'))

            if self.policy.is_hardware_step() and self.jlink_target is not None and self.is_use_real:
                return self._finish_read(
                    addr,
                    size,
                    pc,
                    role,
                    self._hardware_read(addr, size, pc, role, reason="hardware_step"),
                    backend="hardware",
                    reason="hardware_step",
                )

            if backend == placement.Backend.HARDWARE:
                self.flush_pending(reason="before_" + placement.role_value(role))
                self.validate_pending(reason="before_" + placement.role_value(role))
                return self._finish_read(
                    addr,
                    size,
                    pc,
                    role,
                    self._hardware_read(addr, size, pc, role, reason=backend_reason),
                    backend=backend,
                    reason=backend_reason,
                )

            if role == placement.Role.SHADOW_READ:
                value = self.policy.shadow_value(addr, size)
                if value is None:
                    value = self.shadow.get(addr, 0)
                self.stats.shadow_reads += 1
                self._emit_trace(
                    "serve_shadow_read",
                    addr=addr,
                    size=size,
                    pc=pc,
                    value=value,
                    role=role,
                )
                return self._finish_read(
                    addr, size, pc, role, value, backend="shadow", reason="shadow_read"
                )

            if role == placement.Role.CONFIG_READ:
                if addr in self.shadow:
                    value = self.shadow.get(addr, 0)
                    source = "shadow"
                elif self.jlink_target is not None and self.is_use_real and not self.policy.is_symbolic_only():
                    value = self._hardware_read(addr, size, pc, role, reason="config_read_seed")
                    self.shadow[addr] = int(value)
                    source = "hardware_seed"
                else:
                    value = 0
                    source = "default_zero"
                self.stats.config_reads += 1
                self._emit_trace(
                    "config_read",
                    addr=addr,
                    size=size,
                    pc=pc,
                    value=value,
                    source=source,
                    role=role,
                )
                return self._finish_read(
                    addr, size, pc, role, value, backend="shadow", reason="config_read"
                )

            if role == placement.Role.POLL_READ and self.policy.poll_compression_enabled():
                self.flush_pending(reason="before_" + placement.role_value(role))
                self.validate_pending(reason="before_" + placement.role_value(role))
                value = self.policy.ready_value(addr, size)
                if value is not None:
                    mask = self.policy.validation_mask(addr, size)
                    self.pending_validations.append({
                        "addr": addr,
                        "size": size,
                        "expected": value,
                        "mask": mask,
                        "pc": pc,
                    })
                    self.stats.poll_compressions += 1
                    self.stats.symbolic_reads += 1
                    self._emit_trace(
                        "poll_compress",
                        addr=addr,
                        size=size,
                        pc=pc,
                        value=value,
                        mask=mask,
                        role=role,
                    )
                    return self._finish_read(
                        addr,
                        size,
                        pc,
                        role,
                        value,
                        backend="symbolic_validate",
                        reason="poll_compress",
                    )

            if self.policy.must_use_hardware_read(role):
                self.flush_pending(reason="before_" + placement.role_value(role))
                self.validate_pending(reason="before_" + placement.role_value(role))
                reason = placement.role_value(role)
                return self._finish_read(
                    addr,
                    size,
                    pc,
                    role,
                    self._hardware_read(addr, size, pc, role, reason=reason),
                    backend="hardware",
                    reason=reason,
                )

            if backend == placement.Backend.SYMBOLIC_VALIDATE or self.policy.should_symbolically_read(role):
                if role == placement.Role.CONTROL_READ:
                    self.stats.control_reads += 1
                    self.flush_pending(reason="before_" + placement.role_value(role))
                    self.validate_pending(reason="before_" + placement.role_value(role))
                    self._last_symbolic_fallback = None
                    value = self._symbolic_read(addr, size, pc, regs_dic, role)
                    if self._last_symbolic_fallback:
                        return self._finish_read(
                            addr, size, pc, role, value, backend="hardware",
                            reason=self._last_symbolic_fallback)
                    if self.policy.validate_control_reads:
                        mask = self.policy.control_validation_mask(addr, size)
                        self.pending_validations.append({
                            "addr": addr,
                            "size": size,
                            "expected": value,
                            "mask": mask,
                            "pc": pc,
                        })
                        try:
                            self.validate_pending(reason="after_" + placement.role_value(role))
                        except Exception as exc:
                            self.pending_validations = []
                            self._emit_trace(
                                "control_validation_fallback",
                                addr=addr,
                                size=size,
                                pc=pc,
                                symbolic_value=value,
                                mask=mask,
                                role=role,
                                error=str(exc),
                            )
                            try:
                                hardware_value = self._hardware_read(
                                    addr,
                                    size,
                                    pc,
                                    role,
                                    reason="control_validation_fallback",
                                )
                                return self._finish_read(
                                    addr,
                                    size,
                                    pc,
                                    role,
                                    hardware_value,
                                    backend="hardware",
                                    reason="control_validation_fallback",
                                )
                            except Exception as hardware_exc:
                                self._emit_trace(
                                    "control_validation_hardware_fallback_failed",
                                    addr=addr,
                                    size=size,
                                    pc=pc,
                                    symbolic_value=value,
                                    mask=mask,
                                    role=role,
                                    error=str(hardware_exc),
                                )
                                self._mark_recording_failure(hardware_exc)
                                return 0
                    return self._finish_read(
                        addr,
                        size,
                        pc,
                        role,
                        value,
                        backend="symbolic_validate",
                        reason="control_read",
                    )
                self._last_symbolic_fallback = None
                value = self._symbolic_read(addr, size, pc, regs_dic, role)
                return self._finish_read(
                    addr,
                    size,
                    pc,
                    role,
                    value,
                    backend="hardware" if self._last_symbolic_fallback else "symbolic_validate",
                    reason=self._last_symbolic_fallback or "symbolic_read",
                )

            return self._finish_read(
                addr,
                size,
                pc,
                role,
                self._fallback_read(addr, size, pc, role, reason="unknown_or_non_symbolic_read"),
                backend="hardware",
                reason="unknown_or_non_symbolic_read",
            )
        except Exception as exc:
            traceback.print_exc()
            self.pending_validations = []
            addr = self.address + offset
            self._emit_trace(
                "read_exception",
                addr=addr,
                size=size,
                pc=pc,
                role=placement.Role.UNKNOWN,
                error=str(exc),
            )
            return self._finish_read(
                addr,
                size,
                pc,
                placement.Role.UNKNOWN,
                self._fallback_read(addr, size, pc, placement.Role.UNKNOWN, reason="read_exception"),
                backend="hardware",
                reason="read_exception",
            )
        finally:
            logger.debug("---------------------------------")
            self.busy = False

    def nop_write(self, offset, size, value, pc, regs):
        if getattr(self, "recording_failure", None):
            return False
        self.busy = True
        try:
            addr = self.address + offset
            regs_dic = utils.arrary_to_dict(regs, pc)
            role, role_meta = self.policy.classify_write(addr, size, value, pc, explain=True)
            in_irq = self._in_irq(regs_dic)
            self.stats.mmio_writes += 1
            self.shadow[addr] = int(value)
            backend, backend_reason = self.policy.write_backend(role, addr=addr, pc=pc)

            logger.debug("+++++++++++++++++++++++++++++++++")
            logger.debug("[+] QEMU reached peripheral: write")
            logger.debug("[+] Write: " + self.name + " at: " + format(addr, '#04x') +
                         "(" + format(offset, '#04x') + "), size: " + format(size, '#04x') +
                         ", value: " + format(value, '#04x') + ", pc: " + format(pc, '#04x'))

            self._emit_trace(
                "mmio_write",
                addr=addr,
                size=size,
                value=value,
                pc=pc,
                role=role,
                in_irq=in_irq,
            )
            self._emit_trace(
                "semantic_classification",
                op="write",
                addr=addr,
                size=size,
                value=value,
                pc=pc,
                role=role,
                source=role_meta.get("source"),
                register_name=role_meta.get("register_name"),
                in_irq=in_irq,
            )
            self._emit_placement_decision(
                "write",
                addr,
                size,
                pc,
                role,
                backend,
                backend_reason,
                value=value,
                in_irq=in_irq,
            )
            if hasattr(self, "region_tracker") and self.region_tracker:
                self.region_tracker.observe(
                    role,
                    "write",
                    addr,
                    size,
                    pc,
                    barrier=self.policy.region_barrier("write", role),
                    value=value,
                    source=role_meta.get("source"),
                    register_name=role_meta.get("register_name"),
                )
            metadata = self.policy.note_register_value(addr, value)
            if metadata:
                self._emit_trace("buffer_meta", addr=addr, pc=pc, **metadata)

            if utils.Settings.debug_port and addr <= utils.Settings.debug_port < addr + size:
                logger.debug("[+] writing to debug port")
                utils.Settings.firmware_debug.write(str(chr(value)))
                utils.Settings.firmware_debug.flush()
            elif not utils.Settings.debug_port and (0x20 <= value <= 0x7f or value == 0xa or value == 0xd):
                # determine which address is debug_port.
                utils.Settings.firmware_debug.write(format(addr, "#04x") + "\t" + format(value, "#04x") + "\t" + str(chr(value)))
                utils.Settings.firmware_debug.write("\n")
                utils.Settings.firmware_debug.flush()

            if self.jlink_target is not None and self.is_use_real and self.policy.is_hardware_step():
                self.jlink_target.write_memory(addr, size, value, raw=False)
                self.stats.jlink_writes += 1
                self.stats.hardware_writes += 1
                logger.debug("[-] writing to jlink!")
                self._emit_trace(
                    "hardware_write",
                    addr=addr,
                    size=size,
                    value=value,
                    pc=pc,
                    role=role,
                    source_kind="mmio_write",
                )
                self._append_policy_buffer_sync(addr, size, value, pc, immediate=True)
                return True

            if backend == placement.Backend.HARDWARE and self.jlink_target is not None and self.is_use_real:
                self.flush_pending(reason="before_" + placement.role_value(role))
                self.jlink_target.write_memory(addr, size, value, raw=False)
                self.stats.jlink_writes += 1
                self.stats.hardware_writes += 1
                self._emit_trace(
                    "hardware_write",
                    addr=addr,
                    size=size,
                    value=value,
                    pc=pc,
                    role=role,
                    source_kind="mmio_write",
                    reason=backend_reason,
                )
                self._append_policy_buffer_sync(addr, size, value, pc, immediate=True)
                return True

            if self.policy.is_symbolic_only() or self.jlink_target is None or not self.is_use_real:
                self._emit_trace(
                    "shadow_write",
                    addr=addr,
                    size=size,
                    value=value,
                    pc=pc,
                    role=role,
                    source_kind="mmio_write",
                )
                return True

            self.pending_writes.append(addr, size, value, pc, role)
            self._append_policy_buffer_sync(addr, size, value, pc)

            if self.policy.needs_commit_after_write(addr, role):
                self.flush_pending(reason=placement.role_value(role))

            return True
        finally:
            logger.debug("---------------------------------")
            self.busy = False

    def get_global_v(self):
        return utils.GV.global_v
    # @Lin: add JLinkTarget, and is_use_real(judge whether use jlinktarget)
    def __init__(self, name, address, size, rom, rom_offset, angr_target, qemu_target,
                 alg = algs.AlgEnum.AlgorithmSet1, depth=1, forward_depth = 5, his = 20,
                 debug_port=None,
                 jlink_target=None,
                 is_use_real=False,
                 **kwargs):
        AvatarPeripheral.__init__(self, name, address, size)
        self.read_handler[0:size] = self.hw_read
        self.write_handler[0:size] = self.nop_write

        assert his >= 20

        self.angr = angr_target
        self.qemu = qemu_target
        self.alg = alg
        self.jlink_target = jlink_target
        self.is_use_real = is_use_real
        policy_cfg = kwargs.get('placementPolicy', kwargs.get('placement_policy', None))
        placement_mode = kwargs.get('placementMode', kwargs.get('placement_mode', None))
        if placement_mode is not None:
            policy_cfg = dict(policy_cfg or {})
            policy_cfg['mode'] = placement_mode
        self.policy = placement.PlacementPolicy(policy_cfg)
        self.policy.bind_peripheral(name, address, size)
        trace_file = kwargs.get('trace_file', None) or self.policy.trace_file
        self.stats = placement.RecordingStats()
        self.tracer = placement.TraceWriter(trace_file)
        self.region_tracker = placement.RegionTracker(self.tracer, name, address)
        self.pending_writes = placement.PendingWriteQueue(stats=self.stats, tracer=self.tracer)
        self.pending_validations = []
        self.shadow = {}
        self.recording_failure = None
        self._emit_trace("placement_init", policy=self.policy.summary())
        utils.Firmware_Info.code = rom
        utils.Firmware_Info.rom_offset = rom_offset


        utils.Settings.depth = depth
        utils.Settings.forward_depth = forward_depth
        utils.Settings.his = his
        utils.Settings.debug_port = debug_port
        
        
        utils.GV.pmr.append([address, address + size])

        # optimization from analyst
        oldVersion = False
        for key, value in kwargs.items():
            if key in ['asserts', 'stopHooks', 'fixedPeriV', 'manual_path', 'manual_selection']:
                oldVersion = True

        if oldVersion:
            # Compatible with old version
            utils.Settings.stopSign = kwargs.get('asserts', {})
            utils.Settings.stopToTurn = kwargs.get('stopHooks', {})
            utils.Settings.fixedPV = kwargs.get('fixedPeriV', {})
            utils.Settings.pauseForManualInput = kwargs.get('manual_path', {})
            utils.Settings.manualPathSelection = kwargs.get('manual_selection', {})
        else:
            utils.Settings.stopSign = kwargs.get('stopSign', {})
            utils.Settings.stopToTurn = kwargs.get('stopToTurn', {})
            utils.Settings.fixedPV = kwargs.get('fixedPV', {})
            utils.Settings.pauseForManualInput = kwargs.get('pauseForManualInput', {})
            utils.Settings.manualPathSelection = kwargs.get('manualPathSelection', {})


        self.busy = False
