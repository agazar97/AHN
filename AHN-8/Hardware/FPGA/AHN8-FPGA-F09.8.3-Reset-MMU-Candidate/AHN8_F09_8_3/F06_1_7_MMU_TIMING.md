# AHN-8 F06.1.7 — MMU and timer timing candidate

Open AHN8_F06_1_7.gprj and run synthesis and place & route with the F06.1.6 settings. Keep the prior routed project for comparison. Only ahn8_memory_system.v, ahn8_mmu.v and ahn8_timer_pic.v changed in the synthesis file list. The board top, memory map, CPU, APU, scheduler, IP and constraints are unchanged.

## Timing change

In F06.1.6 the APU state fed global bus readiness, then timer RAM slot selection, scale lookup and zero detection. Worst system setup slack was +0.166 ns. The existing CPU slot now goes directly to the MMU as a scheduling input. For a timer write response the MMU reserves the addressed row on a potential commit edge. Row selection no longer depends on the CPU commit or APU ready signals.

The CPU remains the only source of commit. A timer write still requires the latched timer write response, commit, initialization, no reset and no fault. The APU-specific ready condition is redundant for a timer response because the decoded regions are exclusive. An unused reservation may service an already pending timer but cannot trigger a software write. APU readiness and initialization still affect the actual handshake. Check the mapped paths after routing.

The timer predicts zero flags in parallel with count and phase updates. A nonzero phase reaches zero from one. The sanitized prescale codes range from 0 to 4, with only code zero reloading zero phase. Interrupts and reads retain their original tick and snapshot semantics.

## Interface and bounds

The MMU cpu_slot input must match the CPU scheduler. Every timer write_commit must coincide with write_window. A tick services the selected row and queues at most three others. Each clock without a reservation drains one pending row. The scheduler spaces slots by six or seven clocks, so at most one reservation can interfere in the next four clocks. Recheck this bound for any faster bus master.

## Reproduction

Run from the project directory with Verilator 5.054 and C++20.

- bash tools/run_mmu17.sh
- bash tools/run_f0614_timer.sh
- bash tools/run_tests.sh
- bash tools/run_audio_tests.sh

The MMU comparison drives the actual slot scheduler, withholds some commits, compares outputs and timer write strobes against F06.1.6, and checks for pending work beyond four clocks. It observed a maximum of three clocks. The separate standalone timer test drives write_window on every synthetic write, including consecutive clocks outside the scheduler contract. It observed up to 18 clocks and no overlap with the next 27-clock tick. The two measurements use different traffic.

Current logs are under validation/F0617. Earlier milestone logs are historical. Vendor-stub top lint retains the MMU width and timer case warnings. These tests are finite RTL simulations. No vendor build, bitstream or board qualification is included.

## Gowin review

Compare system Fmax 27.121 MHz, serial Fmax 139.309 MHz, ordinary setup +0.166 ns and hold +0.395 ns. Check all four phase_zero paths, count_zero, timer RAM address and write controls. The goal is at least 30 MHz system Fmax. Compare 7243 logic units, 3961 CLS, 3375 registers, 24 BSRAM and 1.5 DSP units. Resource and timing changes depend on mapping and routing. PSRAM reset recovery remains open at a baseline of -3.101 ns.
