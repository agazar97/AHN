> Historical checkpoint. For superseding A.0.8 values, power/debug rules, U1 candidate and review status, see **A08_Engineering_Review.md**. Current schematics and BOM prevail.

# AHN-8 Rev A — KiCad checkpoint A.0.1
18 December 2026 | Engineering draft; **not a fabrication release**.

## Open the project
Extract the whole ZIP into one directory. Open `AHN-8_RevA.kicad_pro` in KiCad, then open the schematic editor and double-click the **Power architecture** sheet. The native source uses the KiCad 9 schematic file format and was parsed, exported and ERC-checked by KiCad 10.0.8. KiCad 9 GUI compatibility is not separately tested. Keep `AHN8_Power.kicad_sym` and `sym-lib-table` alongside the project. KiCad's standard footprint libraries must be installed and configured.

Included:
1. Eight native hierarchical schematic files (root and seven subsheets).
2. The electrically drawn power sheet, 38 component/test-point instances, custom project symbols, draft power BOM.
3. ERC_Report.txt (0 errors, 0 warnings) and XML netlist plus Netlist_Validation.txt: exact expected node membership checked on every named net.
4. SVG previews of root and power sheet, plus PNG power sheet preview.

**Only the power sheet is implemented.** The other six subsheets are deliberately marked interface placeholders, with no cross-sheet electrical connections yet. There is no PCB layout, Gerber, DRC, verified eFuse footprint or final BOM. ERC does not establish that the design will work electrically or physically; unpopulated sheets cannot be validated by ERC.

## Power topology
- 5 V regulated, isolated/SELV external adapter, rated 4 A. No AC mains circuitry.
- J1 is a candidate 5.08 mm screw terminal (Phoenix Contact 1715721). A panel-mounted 5.5 mm barrel jack and cable connect here; match the actual adapter plug's inner diameter, polarity and >= 5 A current rating. This is intentionally a panel-jack implementation, rather than committing to an unverified PCB footprint.
- F1 4 A time-delay fuse and bidirectional SMBJ8.0CA transient suppressor. Final exact fuse holder/fuse DC ratings, pulse response and protective coordination are pending. TVS is for transient suppression, not sustained wrong-adapter tolerance. A current-limited adapter may not blow F1 in a fault; rely on protection validation, not on fuse rating alone.
- U1 TPS259474LRPWR integrated eFuse with latch-off circuit breaker, UVLO/OVLO, reverse-current and input reverse-polarity protection; 2 x 2 mm RPW0010A QFN footprint intentionally not assigned until TI land pattern/stencil and assembly capability review. QFN assembly requires suitable reflow capability or PCB assembly service. J2 remote SPST controls the enable divider at low current: closed=on, open=off. The fused upstream input remains energized while the power switch is off.
- U2 AP63203WU-7 fixed 3.3 V, 2 A synchronous buck. 3.9 uH shielded inductor, 10 uF input, two 22 uF output, 100 nF bootstrap. L1's example mechanical footprint and exact orderable MPN are NOT final; verify 3.9 uH, peak current, saturation, DCR and thermal before selection. Place U2/C6/C7/L1/C8/C9 tightly, with a short SW area and quiet FB routing. Confirm effective capacitor values (DC bias).
- U3 TPS7A2033PDBVR 300 mA low-noise audio LDO from protected 5 V. Use 4.7 uF ceramic on input and output (effective >=1 uF). Common ground plane, separate 3.3 V audio rail; no paralleling regulators. At estimated 80 mA load and 5 V input, nominal LDO dissipation ~0.136 W; test thermal margin. PCM5102A local decoupling and charge-pump parts belong to sheet 05.
- JP1 removable Nano power link: do not connect PC's powered debug USB-C concurrently with carrier feed until the actual Nano power circuit is verified. For early bench use, open JP1 before using the PC-powered Nano. The board may power up independently; avoid signal-pin backfeeding into unpowered carrier or Nano (verify I/O sequencing and add isolation if needed). eFuse protects the adapter connection, not necessarily Nano's USB VBUS.
- D3 Vishay SS34-E3/57T SMC series Schottky to Pico VSYS (NOT VBUS or 3V3), providing one-way external supply path. Pico onboard USB host/upstream hub VBUS arrangement is deliberately pending. Do not directly connect the computer's USB power to another powered source. Hub downstream ports use individually current-limited switches on sheet 04.
- TP1/2/3/4/5/6/7: 5V_SYS, PWR_GOOD, GND, 3V3_DIG, 3V3_AUDIO, TANG_5V, PICO_VSYS.

## Nominal settings (not guaranteed trip points)
The equations in TI TPS25947 datasheet section 7.3/8.2 give:
- R1 27.4 kΩ + R2 10 kΩ: UVLO rising = 1.20 × (1+2.74) = 4.488 V nominal, falling ~4.08 V.
- R3 34.0 kΩ + R4 10 kΩ: OVLO rising = 1.20 × 4.40 = 5.280 V nominal, falling ~4.80 V. With 0.1% divider resistors and datasheet comparator min/max, rough rising range 5.20–5.39 V before leakage effects. A rail at 5.25 V may be near the trip range. Qualify actual adapter regulation; nominally 5.0–5.1 V at J1. After overvoltage, cycle input power if needed because of hysteresis.
- R5 27.4 kΩ / R6 10 kΩ: PWR_GOOD rising threshold ~4.49 V. This is a monitor, not a guarantee of compliant USB VBUS. R7 pull-up to 5V_SYS; do not directly route to 3.3 V GPIO.
- R8 931 Ω: ILIM = 3334/931 = 3.58 A nominal trip threshold, approximate ±10% device tolerance plus resistor tolerance; NOT an isolated 4 A current source or 4 A guaranteed continuous loading.
- C4 4.7 nF: dV/dt ≈ 2000/4700 = 0.426 V/ms, ~12 ms for 5 V ramp.
- C5 2.2 nF: t_blank ≈ 1.51 × 2.2 / 1.8 = 1.85 ms typical. Startup and fault tests required.
- U1 typical conduction loss at 3 A = (3 A)^2 × 28.3 mΩ = 0.255 W; at max quoted 45 mΩ, 0.405 W. Layout copper, thermal profile and junction temperature need validation.

## Preliminary power budget
Planning allowances, not measured hardware currents:
| Load | Equivalent main-rail current |
|---|---:|
| Four USB ports, 500 mA each | 2.00 A |
| FPGA module including SD/video | 0.45 A |
| Pico | 0.15 A |
| Buck 3.3 V load 350 mA, 85% efficiency | 0.27 A |
| Audio LDO load | 0.08 A |
| 5 V expansion allowance | 0.05 A |
| **Initial budget** | **3.00 A** |

Individual USB-switch overload thresholds exceed the normal rated 500 mA load and may trip main protection on simultaneous faults. Budget target is approximately <=3 A in normal use. Full simultaneous USB loads, maximum FPGA operation and actual expansion current must be measured. A 5 V source at the low end of its tolerance may fall below required USB VBUS after cable/fuse/eFuse/switch losses. Test voltage at each port at worst normal load; qualify adapter and wiring or revise the rail if needed. No increase to supply voltage without reviewing all connected maximum ratings.

## Candidate component selection for later sheets
| Part | Function | Status |
|---|---|---|
| Tang Nano 9K | FPGA | User-approved module; physical header pinout/revision to verify |
| Raspberry Pi Pico (RP2040 original) | USB host bridge | User-approved removable module |
| USB2514B/M2 | Four-port USB 2.0 hub, SQFN-36 | Candidate; verify hub/full-speed upstream behavior, ports and power strapping |
| TPS2051CDBVR x4 | 500 mA rated USB load switches | Candidate; active-high enable, fault output, reverse blocking |
| USBLC6-2SC6 or equivalent | USB data ESD | Candidate; evaluate capacitance/layout |
| PCM5102APWR | DAC, existing user chip | Verify actual package |
| DS3231SN# | RTC bare SOIC-16 | Candidate |
| CR2032 holder | Replaceable primary cell | No charge circuit |
| 24LC256-I/P | DIP-8 EEPROM | Socketed |
| 2x12 2.54 mm header | Expansion | Mechanical orientation/keying pending |

Candidate hub part selection is not a promise of TinyUSB compatibility. Test direct HID, powered hub, then low-speed HID through hub and two pads. Per-port load switching and hub control circuitry to be designed separately.

## Before order / solder / fabrication
- [ ] Verify actual Nano 9K revision and power/USB input isolation, Pico VSYS/host VBUS, adapter connector.
- [ ] Add/verify exact RPW0010A footprint, copper pads/mask/stencil, and thermal land pattern; board fab and assembly capability. Review L1, all connector and fuse footprints against exact ordered parts.
- [ ] Implement the remaining six schematics and connect all power ports hierarchically; run full ERC and netlist audit again.
- [ ] Verify normal and fault voltage/current/temperature and boot sequencing on low-voltage bench supply or dedicated test assembly first; validate input transient response and USB power compliance.
- [ ] Complete two-layer routing/ground plan, separate audio decoupling layout, per-port VBUS limiting, KiCad DRC, physical board fit and enclosure.
- [ ] Confirm FPGA resource usage, PSRAM/HDMI clocks, pin allocation and RP2040 hub compatibility before manufacturing final carrier.

## References
- TI TPS25947 SLVSFC9C, pin table, current-limit and power-good equations, PCB layout: https://www.ti.com/lit/ds/symlink/tps25947.pdf
- Diodes AP63203 DS41326, Table 2, Fig. 21, TSOT26 pin functions: https://www.diodes.com/datasheet/download/AP63200-AP63201-AP63203-AP63205.pdf
- TI TPS7A20 SBVS338H and exact TPS7A2033PDBVR: https://www.ti.com/lit/ds/symlink/tps7a20.pdf
- TI TPS2051C product information: https://www.ti.com/product/TPS2051C
- Microchip USB2514B product and DS00001692C: https://www.microchip.com/en-us/product/usb2514b
- Phoenix Contact 1715721 terminal block: https://www.phoenixcontact.com/es-es/productos/terminal-de-tarjetas-de-circuitos-impresos-mkds-15-2-508-1715721
- Sipeed module official pinmap: https://wiki.sipeed.com/hardware/en/tang/Tang-Nano-9K/Nano-9K

No Studio, BIOS, emulator, SDK or RTL files were modified.
