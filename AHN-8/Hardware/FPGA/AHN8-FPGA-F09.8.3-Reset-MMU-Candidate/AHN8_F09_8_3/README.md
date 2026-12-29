# AHN-8 FPGA F09.8.3 — Remote warm reset and MMU inspection candidate

Open **AHN8_F09_8_3.gprj** in Gowin, retaining the validated GW1NR-9C
device, SSPI-as-regular-IO setting and project configuration. Clean &
Rerun All. Last routed baseline: F09.8.2, 41 free CLS, setup +0.400 ns,
hold +0.565 ns; F09.8.3 has not yet been routed.

New USB-UART debug commands: RESET (05, mode 0) and READ_MMU (12).
The existing warm-reset controller handles drain and reset. Reset
requires a healthy confirmed debugger halt, no STEP and no active SD
transfer. It holds the CPU at the new reset-vector boundary until
explicit RESUME. Flush/unmount guest storage before requesting reset.
Use the updated Python CLI --halt, --warm-reset, --mmu, --regs, --resume.

The F09.8.1 diagnostic ROM and 14 checks are byte-identical; its HDMI
boot screen still says F09.8.1 while debugger INFO says F09.8.3.
See F09_8_3_CANDIDATE.md and F09_8_3_PROTOCOL.md. Local two-state
RTL-derived tests and CLI tests pass. No standard full HDL simulation,
Gowin route or hardware tests have been performed for this candidate.
