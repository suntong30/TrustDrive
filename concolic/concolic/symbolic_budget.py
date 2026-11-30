"""Cooperative limits shared by every state in one symbolic MMIO window."""
import time


class SymbolicWindowLimit(Exception):
    pass


class SymbolicWindowBudget:
    def __init__(self, max_blocks=128, max_seconds=3.0, clock=time.monotonic):
        if max_blocks < 1 or max_seconds <= 0:
            raise ValueError('Symbolic window limits must be positive')
        self.max_blocks = int(max_blocks)
        self.max_seconds = float(max_seconds)
        self.clock = clock
        self.started = clock()
        self.blocks = 0

    def check(self):
        if self.clock() - self.started >= self.max_seconds:
            raise SymbolicWindowLimit('wall_time')

    def before_block(self, state):
        self.check()
        if self.blocks >= self.max_blocks:
            raise SymbolicWindowLimit('basic_blocks')
        self.blocks += 1

    def evidence(self):
        return dict(blocks=self.blocks, elapsed_s=self.clock() - self.started,
                    max_blocks=self.max_blocks, max_seconds=self.max_seconds)
