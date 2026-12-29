# F09.6.5 — MMU area candidate

## Baseline and rationale
Use the physically routed F09.6.3, not the F09.6.4 shared CPU arithmetic
candidate. F09.6.3: logic 8303/8640, CLS 4275/4320, registers 3424/6771,
BSRAM 25/26, setup +0.748 ns, hold +0.563 ns, recovery +0.524 ns,
removal +1.651 ns, zero violated endpoints. F09.6.4 remained timing-clean
but used 8322 logic and 4291 CLS, leaving only 29 CLS rather than 45.

## Changes (only rtl/ahn8_mmu.v)
1. Select the local response byte using mutually exclusive region masks,
   OR the inverted source bytes, then invert once. Unmapped/invalid regions
   still return FF, zero overlay ROM returns 00, and MMU bank/overlay/count
   registers are read with a two-bit selector. Existing binary region
   encoding, state machine, timing, commit intent and side effects unchanged.
2. With PROGRAM_PAGES=1, use the captured 12-bit offset directly. The PRG
   region already identifies the sole resident 4 KiB page at 1000..1FFF.
   During cold clear the separate clear address still controls RAM. A RAM
   output outside PRG may differ, but that output cannot be selected as a
   guest response or written outside PRG/clear. For 2..7 pages retain the
   original subtract/page-selection logic. No memory capacity change.

No changes to CPU, other peripheral RTL, register map, debugger, APU,
PSRAM, SD, I2C, GPIO, clocks, timing exceptions, pinout or vendor IP.
SPI is not added yet. I2C remains software-driven.

## Local validation
The archive includes the old MMU and reproducible SAT proof for the
actual read mux (all binary region codes, source bytes and MMU register
inputs), plus all seven address configurations in their valid PRG range.
This is not whole-SoC sequential formal equivalence. A separate side-by-side
simulation compares the complete F09.6.3 and F09.6.5 MMUs, including outputs
and side effects, across the logical address space with overlay off/on,
valid/invalid banks, exact 4 KiB RAM pattern readback, expansion register
traffic, UART FIFO, interrupt/timer writes, APU stalls, fault/cold reset.

Controlled mapping: Yosys synth_gowin with identical staged filenames,
peripheral instances abstracted as black boxes, program RAM included.
MMU FSM extraction disabled on both proxy designs because unmodified
Yosys FSM extraction hits an internal consteval assertion with black boxes.
This attribute is NOT added to production RTL. Both wide and narrow
mapping modes are recorded. Estimates are not whole-chip utilization:
they are not a guarantee of placement savings or a timing improvement.
Other tested approaches (page case decoder, one-hot region, physical
address mux, leaf peripheral readback) showed mixed/worse mapping
and were not selected.

## Gowin release gate
- Open F09.6.5 project and retain device and settings, including SSPI IO.
- Clean & Rerun All. Check bitstream, resource usage and all clock/reset
  placements and expansion pins. Require all 40 SDC constraints active,
  no violated endpoints, no timing regression that threatens closure.
- Compare with F09.6.3: 8303 logic, 4275 CLS (45 free), 3424 FF, 25 BSRAM.
  Aim for more free CLS; do not assume predicted LUT saving converts 1:1.
- If the physical result does not improve headroom, retain F09.6.3.
- Use tools/check_route.py on the PnR report directory/ZIP.
No F09.6.5 Gowin bitstream or board test claimed.
