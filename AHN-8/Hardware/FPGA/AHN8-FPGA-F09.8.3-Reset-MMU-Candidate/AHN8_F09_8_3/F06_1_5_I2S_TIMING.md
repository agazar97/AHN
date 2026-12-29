# AHN-8 F06.1.5 — I²S output timing candidate

Open AHN8_F06_1_5.gprj in Gowin. Rebuild synthesis and place & route with the F06.1.4 settings. Keep F06.1.4 as the comparison build. The only active project files changed are rtl/ahn8_i2s_link.v and constraints/tang9k_f05.sdc.

## Why this path

The previous worst setup path ran from audio_link/accept_pcm_s0 to audio_link/data_s0. The source drove 32 loads and routing took 6.007 ns out of 7.497 ns. The output register had only 0.039 ns of slack. This change targets that path without changing clock rates or relaxing serial timing.

## Serial sequence

- At LFSR state 32 with BCLK high, register prepare_shift. The next LFSR state is 1.
- At state 1, stage the entire stereo payload and its eligibility at a frame boundary, or shift by one within a frame. The due flag is set for the following clock.
- At the falling BCLK edge, the output register samples the staged MSB AND the held eligibility bit. Frame requests, LRCLK changes and sticky underrun indication remain on their previous edges. Reset clears the staged word and eligibility, including the initial falling edge.

The producer holds the 32-bit sample and tag across the boundary until the next response. The acceptance decision uses the same synchronized response and same tag sampling edge as before. The raw payload is now captured one serial clock earlier. An ineligible word is muted for its entire frame. The payload-to-shift and tag-to-eligibility constraints remain. The old payload-to-data exception and max delay were removed because the pin register now receives only serial-domain signals. No new exceptions were introduced.

## Validation

Run bash tools/run_i2s15.sh from this directory with Verilator 5.054 and C++20. It compares all five outputs against the F06.1.4 RTL across 28 clock offsets, including reset, omitted samples and near-deadline arrivals. It also checks decoded frames and the real APU feeding I²S. Run bash tools/run_audio_tests.sh for the broader audio and graphics suite. Current logs are in validation/F0615. Previous milestone logs are historical. Vendor-stub lint retains the existing MMU width and timer case warnings. Digital simulation cannot validate metastability or physical timing.

## Compare after routing

Check the 126 MHz serial clock (previous Fmax 126.624 MHz), ordinary setup +0.039 ns and hold +0.560 ns. Inspect the paths to data, shift enables, LRCLK and BCLK. Verify that payload-to-shift includes bit 31 and that the tag path resolves. The baseline uses 7378 logic units, 4014 CLS, 3398 registers, 24 BSRAM and 1.5 DSP units. PSRAM reset recovery was -2.985 ns and remains a separate issue. The CPU and timer have not changed. No bitstream or board qualification is included.
