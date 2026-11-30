"""Explicit test-only MMIO-result injection into the pinned, unmodified ELF.

The backing device generates ANACK. Its event/STOP machinery is retained, but
the CPU sees a declared alternative error/LASTTX view. This is software fault
injection, not evidence that the backing peripheral generated DNACK/OVERRUN.
"""
import copy

EVIDENCE_CLASS = 'software_fault_injection_not_physical_fault_validation'
EVENT_RESULT_PC = 0x6f5e
ERROR_RESULT_PC = 0x4176
ERROR_CLEAR_PC = 0x4178
HOOK_PCS = (EVENT_RESULT_PC, ERROR_RESULT_PC, ERROR_CLEAR_PC)
TWIM = 0x50009000
NRFX_TYPE = 0x20000408
SPECS = {
    'anack_control': dict(base_case='address_nack', transfer_type=0, errorsrc=2,
        lasttx=0, completion=0x0bae0001, edges=((0x417c, 0x4214), (0x23de, 0x23f2))),
    'dnack_lasttx': dict(base_case='address_nack', transfer_type=0, errorsrc=4,
        lasttx=1, completion=0x0bae0002, edges=((0x40e2, 0x40e4), (0x40ea, 0x40ec),
                                            (0x4180, 0x4218), (0x23e2, 0x23f6))),
    'overrun_rx': dict(base_case='receive_nack', transfer_type=1, errorsrc=1,
        lasttx=0, completion=0x0bad0001, edges=((0x4184, 0x421c), (0x23e4, 0x23fa))),
}


class SoftwareFault:
    def __init__(self, case):
        if case not in SPECS:
            raise ValueError('Unknown software fault case: ' + case)
        self.case = case
        self.spec = SPECS[case]
        self.armed = False
        self.lasttx_seen = False
        self.error_read = False
        self.error_cleared = False
        self.backing_errorsrc = None
        self.data = {'case': case, 'evidence_class': EVIDENCE_CLASS,
                     'physical_fault_validated': False, 'events': []}

    def arm(self, state, transfer_type):
        if self.armed:
            raise ValueError('Software fault already armed')
        if (state.get('address') != 0x69 or state.get('error_event') != 1 or
                state.get('errorsrc') != 2 or state.get('stopped') != 0 or
                transfer_type != self.spec['transfer_type']):
            raise ValueError('Expected the declared backing ANACK and transfer type')
        self.armed = True
        self.data['backing_state_at_arm'] = dict(state)
        self.data['transfer_type'] = transfer_type
        self.data['modeled_view'] = {'errorsrc': self.spec['errorsrc'],
            'lasttx_at_error': self.spec['lasttx'], 'error_event': 1, 'stopped_at_error': 0,
            'description': 'Only declared CPU MMIO read results are substituted; no bus-waveform or full peripheral-model claim.'}

    def handle(self, pc, read_register, write_register, step, read_word):
        """Execute exactly one original instruction; never write PC or flags."""
        if not self.armed or pc not in HOOK_PCS:
            raise ValueError('Software hook outside the declared instruction sites')
        event = None
        if pc == EVENT_RESULT_PC:
            address = read_register('r0') + read_register('r2')
            if address == TWIM + 0x160 and not self.lasttx_seen:
                raw = read_register('r1')
                event = dict(kind='mmio_read_result', pc=hex(pc), address=hex(address),
                             register='r1', backing_value=raw, supplied_value=self.spec['lasttx'])
                write_register('r1', self.spec['lasttx'])
                self.lasttx_seen = True
            step()
        elif pc == ERROR_RESULT_PC:
            if self.error_read or read_register('r2') != TWIM or read_register('r3') != 2:
                raise ValueError('Unexpected ERRORSRC read or duplicate injection')
            self.backing_errorsrc = read_register('r3')
            event = dict(kind='mmio_read_result', pc=hex(pc), address=hex(TWIM + 0x4c4),
                         register='r3', backing_value=self.backing_errorsrc,
                         supplied_value=self.spec['errorsrc'])
            write_register('r3', self.spec['errorsrc'])
            self.error_read = True
            step()
        else:
            if (not self.error_read or self.error_cleared or read_register('r2') != TWIM
                    or read_register('r3') != self.spec['errorsrc']):
                raise ValueError('Unexpected modeled W1C sequence')
            # Translate the model's W1C to the real backing ANACK, then restore
            # the modeled register. The LSL's flags remain unchanged throughout.
            write_register('r3', self.backing_errorsrc)
            step()
            if read_register('pc') & ~1 != 0x417c:
                raise ValueError('W1C did not execute the pinned original store')
            write_register('r3', self.spec['errorsrc'])
            actual = read_word(TWIM + 0x4c4)
            if actual != 0:
                raise ValueError('Backing ANACK was not cleared')
            self.error_cleared = True
            event = dict(kind='translated_w1c', pc=hex(pc), address=hex(TWIM + 0x4c4),
                         modeled_write=self.spec['errorsrc'], backing_write=self.backing_errorsrc,
                         backing_after=actual, modeled_after=0)
        if event:
            self.data['events'].append(event)
        return event

    def snapshot(self):
        result = copy.deepcopy(self.data)
        result.update(armed=self.armed, lasttx_seen=self.lasttx_seen,
                      error_read=self.error_read, error_cleared=self.error_cleared)
        return result


def fault_checks(case, record):
    spec = SPECS[case]
    events = record.get('events', [])
    wanted = [
        ('mmio_read_result', hex(EVENT_RESULT_PC), hex(TWIM + 0x160), spec['lasttx']),
        ('mmio_read_result', hex(ERROR_RESULT_PC), hex(TWIM + 0x4c4), spec['errorsrc']),
        ('translated_w1c', hex(ERROR_CLEAR_PC), hex(TWIM + 0x4c4), spec['errorsrc'])]
    actual = [(e.get('kind'), e.get('pc'), e.get('address'),
               e.get('supplied_value', e.get('modeled_write'))) for e in events]
    state = record.get('backing_state_at_arm', {})
    return {
        'explicit_software_evidence': record.get('evidence_class') == EVIDENCE_CLASS
            and record.get('physical_fault_validated') is False and record.get('case') == case,
        'backing_anack_at_declared_phase': state.get('address') == 0x69 and
            state.get('error_event') == 1 and state.get('errorsrc') == 2 and
            state.get('stopped') == 0 and record.get('transfer_type') == spec['transfer_type'],
        'exact_injection_sequence': actual == wanted,
        'raw_read_results_preserved': len(events) == 3 and
            events[0].get('register') == 'r1' and events[0].get('backing_value') == state.get('lasttx', 0) and
            events[1].get('register') == 'r3' and events[1].get('backing_value') == 2,
        'backing_and_model_error_cleared': bool(events) and
            events[-1].get('backing_write') == 2 and events[-1].get('backing_after') == 0 and
            events[-1].get('modeled_after') == 0 and record.get('error_cleared') is True,
        'all_declared_reads_executed': record.get('armed') is True and
            record.get('lasttx_seen') is True and record.get('error_read') is True,
    }


def output_oracle(case, before, after, result, driver_result, record, pending):
    checks = fault_checks(case, record)
    checks.update(return_matches=result == -5, output_unchanged=before == after,
                  driver_result_matches=driver_result == SPECS[case]['completion'],
                  no_enabled_backing_irq=pending.get('pending') is False)
    return dict(checks, passed=all(checks.values()))
