# AHN-8 Rev A.0.8 — pre-layout engineering review
18 December 2026 | Engineering draft | **NOT FOR FABRICATION**

## Executive decision
Keep the approved architecture and Studio/SDK/BIOS freeze. All seven subsystem schematics and the hierarchy are present. This checkpoint makes reviewed schematic corrections, completes candidate footprint assignment, audits connectivity and reviews the power envelope. It is suitable for **provisional floorplanning**, not yet PCB manufacturing. No actual PCB is placed or routed in this revision.

## Changes applied
| Reference | A.0.7 | A.0.8 | Reason |
|---|---|---|---|
| U4 pin 11 | No connection | GND | Older USB2514B schematic checklist calls for grounding; current DS00001692D also permits unconnected, so this is a conservative choice rather than a proven prior failure. Do not route a test signal. |
| C20 | 1 uF | 10 uF / 16 V X7R 1206 | Increase local hub rail bulk within the older checklist's 4.7–22 uF plane bulk guidance; effective capacitance and startup still need measurement. Six existing 100 nF bypass capacitors are preserved. |
| R40 | 2.2 kΩ | 12 kΩ ±1% | TI TPS3808 SBVS050N section 7.3.4 requires at least 10 kΩ on RESET. |
| R15, R72 | 10 kΩ | 12 kΩ ±1% | Provide margin above the same 10 kΩ minimum after resistor tolerance. Reuse R14's existing 12k procurement line. Validate the rise time, threshold and output deassertion sequence. |
| U1 | Footprint unassigned | Local RPW0010A review candidate | Unusual corner lands and two central power terminals; 14 copper lands for 10 pins, not generic QFN-10. Candidate has drawing/assembly gates; see Footprint_Review_Notes.md. |
| Power / FPGA / expansion notes | Earlier provisional guidance | Explicit USB-C isolation procedure and aggregate 3 A planning limit | Avoid two-source contention; full USB and expansion nameplate loads are not independently guaranteed. |

The full pin-group comparison shows U4.11 is the only connectivity change. No CPU/FPGA pin allocations, clock plans, firmware, SDK, BIOS, expansion interface mapping or user features changed.

## Power and debug isolation — manufacturing blocker
Both published Tang Nano 9K 3672 and 3674 drawings connect the USB-C VBUS to module +5V by a 0-ohm link. This is not an isolated programming supply. JP1 separates only the carrier feed; the system switch alone does not prevent USB-powered carrier backfeed if JP1 is closed.
- Normal operation: with all power removed fit JP1, then power carrier from the external 5 V adapter. Keep the Nano's PC USB-C disconnected.
- Initial standalone programming: carrier unpowered, remove module when all power is off. Program Nano using its BL702 USB-C and verify its current draw and actual revision.
- Development in carrier: with everything disconnected, open JP1 first. PC USB is then the Nano supply and carrier can use its own isolated adapter with common ground. Before use, verify module current against PC output capability, ground continuity and power-sequence leakage, plus translator/rail status. Do not depend on default USB current being sufficient. Never close JP1 while PC USB and/or carrier supply is connected. No hot plug.
- Permanent in-system debug option for later approval: use a verified data-capable VBUS-isolated USB connection or engineer a mechanically interlocked isolation arrangement; verify CC/data/GND behavior and enumeration. Do not assume a generic USB cable provides isolation. No module modification prescribed here. Explicit PCB/harness labeling and accessible isolation link needed.

BL702 JTAG loads the FPGA bitstream; BL702 serial path needs a real guest debug/upload RTL protocol, independent of Studio's IDE functions. Pico SWD uses its exposed debug connector; its native USB Micro-B is dedicated to the hub in operation. Any PC USB connection to the Pico requires disconnecting the internal host data harness before repurposing the port; confirm VSYS and VBUS directions. Implement and test halt, run, register/memory access, single step, breakpoints, upload and integrity checks at the firmware/RTL stage. No software changes today.

## Aggregate current and USB voltage
Planning—not measurements. See A08_Power_Budget.csv for scenarios:
- Nano 450 mA; Pico 150 mA; 3.3V digital base 350 mA through 85% efficient buck (272 mA input); audio 80 mA; other 5 mA. Sum approximately 0.957 A estimated base.
- Four USB ports at 500 mA each give 2.957 A total without expansion; adding 250 mA at 5 V and 150 mA at 3.3 V through the buck raises estimated total to 3.323 A.
- Existing R8 931 Ω nominal yields 3.58 A breaker threshold. Approximate ±10% device plus ±1% resistor gives ~3.19–3.98 A; not a guaranteed production envelope (verify datasheet test conditions and real behavior). The 3.323 A case exceeds even that approximate lower trip limit. Keep **normal total <=3.0 A**, equivalent shared USB+expansion planning envelope about 2.0 A until measurements. Not an automatically enforced USB load policy. Neither expansion port limit is a promised simultaneous allocation.
- 4 A is the external adapter rating, not a carrier continuous current rating. Still verify F1, clips, J1, panel jack, wiring, JP1, copper heating, eFuse latch-off and protector coordination. 5V adapter remains as agreed; no voltage or current protection setpoint change made. Thermal budget and inrush remain open.
- As an example, at 3 A and 5.0 V source, an assumed 60 mΩ combined cable/fuse/connector/board resistance drops 0.18 V; eFuse worst-case 45 mΩ drops 0.135 V; a typical downstream switch 97 mΩ at 0.5 A drops ~0.049 V, leaving ~4.64 V. This is illustrative, not measured nor a worst-case certification. Test each receptacle (target 4.75 V minimum for a high-power USB host port), across source tolerance, load and cable length. If the voltage target is not met, revisit regulated distribution and protection rather than merely increasing adapter voltage.
- At 3 A and 45 mΩ, eFuse dissipates ~0.405 W; check two-layer copper and temperature under prolonged load. Datasheet thermal metrics measured under different board conditions cannot certify our 2-layer carrier.

## Subsystem review and remaining qualifications
| Sheet | Review objective | Remaining gate |
|---|---|---|
| Power | U1 pin functions and package family; AP63203 application network, L1 candidate, regulator supply architecture, C2/fuse catalogue candidates | Actual supply and panel jack mating, protection and reverse/backfeed/thermal testing, RPW land and stencil geometry, LDO purchase/availability |
| Tang Nano | Retain approved socket pinout and allocated FPGA pins; check vendor USB VBUS circuit on two published revisions | Exact shipping revision, dimensions, physical socket orientation, connector clearance, regulator load and measured current; FPGA resources/clocks/constraints |
| USB | USB2514B pin assignments/datasheet straps, 12k RBIAS, filter caps, bulk and reset; RP2040 full-speed native host, power switches, ESD | TinyUSB hub and HID compatibility, four simultaneous loads, VBUS/reset timing, 24MHz crystal load & startup, differential routing and selected stackup; pad dimensional approval |
| Audio | PCM5102A pin functions and supplies/caps, translator pinout, supervisor minimum pull-up and hardware mute | Verify owned DAC TSSOP package, actual I2S clocks and FPGA timing/jitter, analog supply noise, load/THD, pop/mute timing, stereo jack slots/mechanics |
| RTC/EEPROM | DS3231 ground/backup connections, shared I2C bus, 24LC256 DIP socket/WP, CR2032 isolated from charging | Confirm battery holder polarity, RTC startup, backup leakage/time retention; EEPROM write/protection, bus rise/low levels with actual Nano and expansion loading |
| Expansion | 3.3V bus switch pinout, separate current limits, supervisor pull-up | GPIO voltage/sequence, inhibit under power-off, I2C pull-up/rise/fault and SPI loading, external connector fit; no injection or hot plug |
| Front panel | Retain dry contacts, translation and resistor-limited LED lines; same 1.8V FPGA assignment | Dry contact thresholds, debounce, status definition, ESD/brightness, accessible reset and switches, actual harness fit |

Pin/pad consistency is verified for all parts. Datasheet review focused on the listed devices and changed circuits; it is not an independent exhaustive sign-off of every component or guaranteed thermal/timing behavior.

## Footprint and procurement
- A08_Footprint_Audit.csv: every distinct assigned footprint is parseable in KiCad and matches all symbol pin IDs. All 226 components including 14 copper test points. Dimensional review required for all candidates. For U4, stock footprint remains provisional: verify Microchip drawing 36SQFN-3706-6x6B side land width/length, exposed-pad paste coverage, via treatment, pin 1 and mask. Crystal Y1, socket rails, USB, polarized ribbon headers, TRS slots, fuse clips and selected electrolytics all require drawings and/or actual components.
- DigiKey BOM remains per reference with exact candidate identifiers, including quantities and assembly/accessory notes. A08_Sourcing_Review.csv separates the independently rechecked catalogue subset from prior catalogue references. No live stock, purchase prices or lead times guaranteed. 14 copper-only test points not bought; separately sourced module, switch, adapter jack and internal USB pigtail still open. Original Pico H (SC0917) and Tang Nano 9K are the immediate development hardware. Do not order the bare PCB today.
- No active cooling assumed; passive thermal design must be verified. ENIG is a reasonable working candidate for fine pitch; finish and assembly method not locked.

## A.0.9 preliminary layout plan
Working board envelope: 160 x 100 mm, 1.6 mm 2-layer FR-4, 1 oz copper, subject to physical modules.
1. Establish mounting holes, module sockets and connector edge/height constraints; keep removable modules accessible, align HDMI/microSD/debug USB-C, four USB-A and line-out with enclosure. Reserve panel jack, switches, status harness, battery access and expansion connector clearance. Do not freeze size until actual modules are measured.
2. Place U1/fuse/terminal and power conversion at input; keep switch loop very short, regulator inductor away from DAC and crystal. Locate bank of USB-A ports adjacent to hub and switches, ESD near connectors. Place audio near line-out, away from clocks, switcher and USB. Preserve contiguous bottom GND and sensible module under-clearance.
3. Approve local eFuse and hub land patterns and all critical connector footprints before final placement; choose actual Elecrow/JLCPCB stackup, soldermask, min pad spacing and finish. Obtain actual differential impedance rules; do not guess generic USB pair widths. Favor top copper for short paired signals, ground continuity beneath; plan wide power pours and thermal copper area. No external HDMI routing on carrier; Nano onboard HDMI retained.
4. Mechanical checkpoint: measure module/cable clearances, hole patterns, SD card insertion reach, connector protrusion, panel spacing, standoffs and removable socket heights. Use 3D enclosure only after physical geometry is checked.
5. Route power, USB, clock/data, then ordinary I/O. Review every return, decoupling connection, ESD and test point. Complete copper fill, ERC/DRC, inspect fabrication outputs and assembly drawings. Only after these and BOM/package validation create manufacturing ZIP.
6. Bench bring-up: current-limited low-voltage source, power stage first and verify voltages/thermal/faults; insert modules one at a time (power off); 4 MHz guest clock and basic ISA/self-test; port-specific tests; simultaneous workload; Studio upload/debug; compare emulator and hardware. Increase clock only after timing closure and tests.

## Primary references
- TI TPS3808 SBVS050N, section 7.3.4: https://www.ti.com/lit/ds/symlink/tps3808.pdf
- TI TPS25947 SLVSFC9C and RPW0010A drawing 4225183/A: https://www.ti.com/lit/ds/symlink/tps25947.pdf
- Microchip USB251xB/xBi DS00001692D: https://ww1.microchip.com/downloads/aemDocuments/documents/UNG/ProductDocuments/DataSheets/USB251xB-xBi-Data-Sheet-DS00001692D.pdf
- Microchip USB2514B schematic checklist Rev A: https://ww1.microchip.com/downloads/en/DeviceDoc/Schematic%20Checklist%20USB2514B%20QFN%20Rev%20A.pdf
- Tang Nano schematic 3672: https://dl.sipeed.com/TANG/Nano%209K/2_Schematic/Tang_Nano_9k_3672_Schematic.pdf
- Tang Nano schematic 3674: https://dl.sipeed.com/TANG/Nano%209K/2_Schematic/Tang_nano_9K_3674_schematics.pdf
- TI PCM5102A: https://www.ti.com/lit/ds/symlink/pcm5102a.pdf
- TI TXU0202/TXU0104: https://www.ti.com/lit/ds/symlink/txu0202.pdf and https://www.ti.com/lit/ds/symlink/txu0104.pdf
- TI SN74CB3Q3245: https://www.ti.com/lit/ds/symlink/sn74cb3q3245.pdf
- ADI DS3231: https://www.analog.com/media/en/technical-documentation/data-sheets/DS3231.pdf
- Pico board: https://datasheets.raspberrypi.com/pico/pico-datasheet.pdf
- Elecrow: https://www.elecrow.com/pcb-manufacturing.html ; JLCPCB: https://jlcpcb.com/capabilities/pcb-capabilities
- Exact candidate DigiKey links in the BOM and sourcing review.

## Validation result
See ERC_Report.txt and Netlist_Validation.txt for reproducible checks. These are CAD checks, not full electrical design verification, test results, approval to manufacture, nor a PCB DRC.
