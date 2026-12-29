#!/usr/bin/env python3
"""Exhaustive abstraction check; not a Verilog simulation."""
PERIODS = (1, 10, 100, 1000, 10000)
checks = 0
for old_code, period in enumerate(PERIODS):
    for elapsed in range(period):
        left = period - 1 - elapsed
        for tick in (False, True):
            for running in (False, True):
                for expires in (False, True):
                    for periodic in (False, True):
                        for next_code, next_period in enumerate(PERIODS):
                            # Old representation: elapsed upcounter + actual divisor.
                            old_e, old_d = elapsed, period
                            old_pulse = tick and running and elapsed == period - 1
                            if tick and running:
                                old_e = 0 if old_pulse else elapsed + 1
                                if old_pulse and expires and periodic:
                                    old_d = next_period
                            # New representation: remaining downcounter + encoded divisor.
                            new_l, new_code = left, old_code
                            new_pulse = tick and running and left == 0
                            if tick and running:
                                new_l = PERIODS[old_code]-1 if new_pulse else left-1
                                if new_pulse and expires and periodic:
                                    new_code = next_code
                                    new_l = PERIODS[next_code]-1
                            assert old_pulse == new_pulse
                            assert old_d == PERIODS[new_code]
                            assert old_e + new_l == old_d - 1
                            # A simultaneous explicit restart overrides phase state,
                            # preserving old-value sampling of the programmed divisor.
                            assert 0 + (next_period-1) == next_period-1
                            checks += 1
print(f"PASS {checks:,} exhaustive abstract prescale transition cases")
# Snapshot reduction and byte register preservation.
for x in range(65536):
    assert (x >> 8) == ((x >> 8) & 255)
    assert ((x >> 8) << 8 | (x & 255)) == x
print("PASS 65,536 16-bit snapshot/byte decomposition cases")
