# AHN-8 F06.1.3 — shared APU gain divider

Open AHN8_F06_1_3.gprj and run synthesis and place & route using the F06.1.2 settings. Keep F06.1.2 for comparison. Only rtl/ahn8_apu_f050.v changed in the synthesis file list. The board top, audio/sprite demo, memory and timing constraints are unchanged.

## Implementation

Every byte gain g becomes {g,g} = 257*g. Since 65535 = 255*257 the existing multiplier can perform both gain scales followed by a single divide by 65535. Envelope amplitudes use all 16 bits directly. The raw FM depth and envelope reciprocal operations still consume the unscaled product. The ratio multiplier is unchanged.

For signed product P, take signed high word H = floor(P/65536) and unsigned low word L. Then P = 65535*H + (H+L). The gain operands have absolute value at most 36864 including nine channels mixed and divided by eight. The 33-bit product and signed 18-bit fold are wide enough. For nonnegative P the fold lies between 0 and 131069, so add one to H at 65535. For negative P the fold is strictly between -65535 and 65535, so add one to H only for a strictly positive fold. This gives truncation toward zero. The registered base and correction preserve the original pipeline latency and leave final saturation unchanged.

## Reproduction

Run in this directory with Verilator 5.054 and C++20.

- bash tools/run_gain.sh
- bash tools/run_audio_tests.sh
- build_apu/Vahn8_apu_f050 sim/audio_golden_zero_ramp.txt

The first script extracts the actual divider RTL into a temporary test module. It checks all byte gains over the bounded mix range, all word gains at six input values, and five products around each quotient boundary. The audio suite checks the integrated multiplier, MMIO, stereo streams, I2S and concurrent graphics with normal and delayed memory. See validation/F0613 for current results. Other validation files are historical. Top lint uses vendor stubs and retains MMU width and timer case warnings.

## Gowin comparison

F06.1.2 used 1428 APU LUTs, 575 APU registers and 2 APU BSRAM blocks. The full design used 7797 logic units, 4128 CLS, 3523 registers, 24 BSRAM and 1.5 DSP units. Compare mapped multiplier usage, LUTs, CLS and the product-to-fold and gain-to-multiplier paths. Prior ordinary setup slack was +0.111 ns, hold +0.490 ns and worst recovery -1.554 ns. Reset recovery is still open. No vendor build, bitstream or board qualification is included.
