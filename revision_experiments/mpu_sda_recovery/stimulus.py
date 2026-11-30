"""Physical on-chip GPIO fault stimulus; no substituted MMIO return values."""
GPIO=0x50842800
SDA=2
SCL=3
LOOP_READ=0x42b2
FINAL_READ=0x4310
CASES=('control','release_after_nine','held_through_final_read')


class Stimulus:
    def __init__(self,case):
        if case not in CASES:raise ValueError('Unknown SDA scenario')
        self.case=case;self.events=[];self.current=None

    def before(self,pc,read,write):
        if pc not in (LOOP_READ,FINAL_READ):raise ValueError('Wrong pinned GPIO load')
        config=read(GPIO+0x200+4*SDA)
        # Original bus-recovery code supplies connected input and S0D1 output.
        if config&0x70f!=0x60d:raise ValueError('Unexpected open-drain recovery pin configuration: %#x'%config)
        before=read(GPIO+0x10)
        low=self.case!='control' and (pc==LOOP_READ or self.case=='held_through_final_read')
        address=None
        if self.case!='control':
            address=GPIO+(0xc if low else 8);write(address,1<<SDA)
        after=read(GPIO+0x10)
        if ((after>>SDA)&1)!=int(not low):raise ValueError('Actual SDA pad did not reach required level')
        self.current=dict(pc=hex(pc),pin_configuration=config,pad_before=before,pad_after_setup=after,
                          stimulus_address=hex(address) if address is not None else None,
                          stimulus_value=(1<<SDA) if address is not None else None,expected_sda=int(not low))

    def after(self,value):
        if self.current is None:raise ValueError('Missing physical setup')
        row=dict(self.current,actual_gpio_load=value)
        if (value>>SDA)&1!=row['expected_sda']:raise ValueError('Original load disagrees with observed pad')
        self.events.append(row);self.current=None
        return row

    def snapshot(self):
        loops=[x for x in self.events if int(x['pc'],0)==LOOP_READ]
        final=[x for x in self.events if int(x['pc'],0)==FINAL_READ]
        return dict(case=self.case,evidence_class='physical_onchip_gpio_fault_stimulus',events=self.events,
                    loop_reads=len(loops),final_reads=len(final),
                    complete=len(loops)==(1 if self.case=='control' else 9) and len(final)==1,
                    scope='Test fixture drives the real SDA pad through its already configured open-drain GPIO output. It does not emulate a faulty external sensor or write CPU MMIO results.')
