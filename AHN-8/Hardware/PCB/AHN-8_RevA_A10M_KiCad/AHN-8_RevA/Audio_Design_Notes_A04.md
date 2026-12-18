> Historical checkpoint. For superseding A.0.8 values, power/debug rules, U1 candidate and review status, see **A08_Engineering_Review.md**. Current schematics and BOM prevail.

# AHN-8 Audio subsystem — A.0.4
Engineering draft, 2026-12-18. The schematic is implemented; no physical prototype, PCB layout or fabrication release.

## Digital interface
The AHN-8 FPGA remains responsible for sound generation and mixing. No RP2040 audio processing, external codec control bus or change to the guest SDK is required for this hardware interface.

| FPGA package pin | Carrier contact | Signal | Nominal |
|---|---|---|---|
| P63 | J4.1 | I2S_BCLK | 3.072 MHz |
| P76 | J4.11 | I2S_LRCLK | 48 kHz |
| P77 | J4.10 | I2S_DATA | Serial |
| — | J3.24 | NANO_3V3_REF | 3.3 V output/reference |

Philips I2S: LRCLK low=left, high=right; MSB one BCLK after LRCLK transition; two 32-bit slots per frame. Place each signed 16-bit guest sample in the upper 16 bits of its slot, zero-padding the lower 16 bits (do not duplicate or right-align the sample). Send silence (all zeros) until configured and reset released. Keep BCLK and LRCLK continuous in normal operation. BCLK = 48,000 x 64. SCK grounded selects the onboard BCK PLL. FMT, FLT and DEMP grounded select I2S, normal-latency filter and no de-emphasis respectively.

Clock generation is a hardware/RTL integration requirement, not yet tested on the FPGA. Confirm available PLLs with HDMI timing and the 27 MHz module oscillator; do not assume an integer divider can produce 3.072 MHz accurately. Check actual sample rate, BCLK/LRCLK ratio, jitter and setup/hold; consider a dedicated oscillator only if necessary after clock planning. The 4 MHz guest CPU target is independent of audio bit-clock generation.

## Domain isolation and power
U13 TXU0104PWR, four fixed A-to-B channels, VCCA from Nano 3V3 reference and VCCB from carrier +3V3_AUDIO. OE high to VCCA; 100 nF at each rail. Three I2S paths use 100k pulldowns on either domain and 33-ohm series resistors on the B outputs, close to U13. A4 high to VCCA, B4 supplies Nano-present with 100k pulldown. This senses module supply, not FPGA configuration. Power-off isolation is not galvanic isolation; ground is shared. Never parallel module and carrier regulator outputs.

U12 PCM5102APWR: user-owned bare TSSOP-20 assumed; check chip marking and package. AVDD (8), CPVDD (1), DVDD (20) supplied by existing independent low-noise TPS7A20 3.3 V audio regulator. Each rail pin has a local 100 nF plus 10 uF bypass. C48 2.2 uF nonpolar X7R connects CAPP-CAPM directly; C49 2.2 uF connects VNEG to ground; C50 100 nF connects LDOO to ground (do not load or parallel LDOO). AGND, DGND and CPGND share the continuous plane. Check ceramic effective capacitance with DC bias, total load/inrush and TPS7A20 stability; audio rail output loading and dropout remain bench checks.

## Mute
U14 TPS3808G01 adjustable supervisor, powered from audio rail, monitors +5V_SYS via 100k/10k divider. Typical threshold 0.405 V x 11 = 4.455 V (not a precision production threshold; include device/resistor tolerances); 1 nF sense capacitor, CT unconnected nominal 20 ms reset release delay. Open-drain RESET pulled up with 2.2k to audio rail. U15 SN74LVC1G08 gates the supervisor output with Nano-present. Push-pull gate drives DAC XSMT, low=mute, high=enable. MR_N tied high. TP8 allows observation. Verify XSMT edges and rail timing against datasheet; assert early during falling 5 V. Nano-present is not a guest reset/configuration-ready indication; the DAC clock-loss detector and FPGA zero streaming are additional requirements. Do not claim pop-free transitions until measured; test rapid restart and uneven rail collapse.

## Stereo line output
PCM5102A nominal 2.1 Vrms full scale, ground-centered output. Each channel has 470 ohm series resistor and 2.2 nF C0G shunt capacitor, unloaded fc approximately 154 kHz; the actual response depends on load/cable. Each jack signal has a bidirectional PESD5V0S1BA,115 clamp to ground to avoid clipping normal negative waveform (not a unidirectional diode). J12 Same Sky SJ1-3513N: 3.5 mm TRS tip=left, ring=right, sleeve=common ground. No coupling capacitors needed for intended ground-centered line output. Use >=10k ohm load per channel, approximately 2.0 Vrms full scale into 10k. Intended for powered speakers/amplifiers, not passive headphones or speakers. TP9/TP10 enable oscilloscope access. No mic/line input, no headphone amplifier, no HDMI audio implementation.

## 2-layer carrier layout
- Keep the DAC, output filtering and jack in a compact quiet region, away from eFuse, high-current USB VBUS, HDMI and clock nets.
- LDO audio feed separate from digital power; continuous common bottom ground plane, no ground split across return paths. Individual bypass pads and vias close to each supply pin.
- Very short CAPP-CAPM charge-pump loop and VNEG return; route away from analog outputs.
- Keep BCLK and other digital traces short and away from OUTL/OUTR; source resistors near U13. Avoid routing signals beneath the analog filter region.
- Place ESD parts at jack entry with short ground return; check return current paths and the 3.5 mm jack mechanical alignment. Candidate stock footprint has 1 mm wide plated slots; confirm exact dimensions with datasheet and selected Elecrow/JLCPCB fabrication process.
- Confirm TSSOP/SOT23 dimensions, pad pitch, solder paste and assembly method; use shared ground, not isolated analog/digital fills.
- Enclosure: rear-panel line-out beside other external connectors, exact mechanical fit deferred.

## Bench acceptance before release
1. With rails off, check power/ground continuity and module seating; prove no regulator outputs are shorted or back-powered.
2. Power/current-limited first test: verify +5V_SYS, +3V3_AUDIO, module reference, VNEG and LDOO with scope and meter; measure LDO inrush, settling, ripple and dynamic current.
3. Scope BCLK, LRCLK, DATA and XSMT: 48 kHz frame rate, 64 clocks/frame, Philips one-bit delay, logic levels and timing; verify mute behavior with disconnected Nano and missing clocks.
4. Play 1 kHz digital sine at low level followed by full scale into >=10k load. Verify correct channels, unclipped waveform, nominal amplitude and DC offset. Check silence residual noise, THD+N if test gear permits, and USB/HDMI activity coupling.
5. Repeat startup, power-off and rapid restart and guest reset; capture output transient and XSMT vs rail collapse. Test real line-input cable and enclosure. Revise mute and layout if needed.
6. Audio conformance against emulator and RTL test vectors. No change to frozen software ABI unless an actual bug requires it.

## References
- TI PCM5102A datasheet: https://www.ti.com/lit/ds/symlink/pcm5102a.pdf
- TI TXU0104 datasheet: https://www.ti.com/lit/ds/symlink/txu0104.pdf
- TI TPS3808 datasheet: https://www.ti.com/lit/ds/symlink/tps3808.pdf
- TI SN74LVC1G08 datasheet: https://www.ti.com/lit/ds/symlink/sn74lvc1g08.pdf
- TI TPS7A20 datasheet: https://www.ti.com/lit/ds/symlink/tps7a20.pdf
- Same Sky SJ1-3513N: https://www.digikey.com/en/products/detail/cui-devices/SJ1-3513N/738686
- Per-reference manufacturer and DigiKey links in AHN-8_RevA_DigiKey_BOM.csv. All orderable components are candidates pending procurement and footprint checks.
