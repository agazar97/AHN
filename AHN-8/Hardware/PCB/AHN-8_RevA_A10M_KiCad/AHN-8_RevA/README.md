# AHN-8 Rev A — preliminary power routing and mechanical supplement A.0.10M
**Engineering draft | 2026-12-18 | NOT FOR FABRICATION**

Open AHN-8_RevA.kicad_pro in KiCad 10.0.8 or suitable newer release, then PCB Editor. Native eight-sheet project and board, project-local symbol/footprint libraries. KiCad 9 GUI compatibility not separately tested.

## A.0.10M mechanical supplement (current)
- BT1 faces the left edge (270° CCW), center (19.5, 81.5) mm. Nominal slide corridor annotated on User.Drawings, physical holder and screw/case clearances pending.
- 36 independent project-local STEP models, 214 model instances on 212 fitted footprints, including Tang Nano and Pico H envelopes. These are approximate mechanical visualization solids, not certified supplier STEP. See A10M_3D_Model_Manifest.csv.
- 2,223 trace segments / 59 vias unchanged, 230 footprints, 406 unrouted items, 0 physical DRC, 0 schematic parity, 0 ERC violations. A10M_DRC.json, A10M_Validation.json and A10M_Mechanical_and_Service_Notes.md are current.
- Open the project then Alt+3 for the 3D viewer. See preview/A10M_3D_Overview.png and preview/A10M_3D_Top.png. Prior A10 previews/reports retain the previous BT1 orientation for historical comparison.
- J14 is the front-panel harness; J7 is the Pico-to-hub internal USB data-only cable; Nano native USB-C is the FPGA JTAG/planned Studio UART service connection (JP1 feed isolation as documented).
- No schematic, component catalogue or copper routing changes, no fabrication package. A.0.11 USB routing remains next.

## A.0.10 power routing checkpoint
- 160 × 100 mm, 1.6 mm, two copper layers, 230 footprints including four mounting holes. 802/802 unique schematic pin identities and nets verified.
- 2,223 routed trace segments, 59 vias, 17 core power/switching nets connected. Four USB VBUS rails, Tang/Pico supply, digital/audio rails, expansion supplies and module reference rails routed.
- KiCad ERC 0 reported violations, PCB DRC 0 reported physical violations, 0 schematic parity issues; **406 unconnected items remain, including 194 GND.** No GND zones yet.
- TI DRL0005A and DCU0008A land examples incorporated into local footprints. Scoped 0.20 mm adjacent-pad rule for 17 updated footprints and provisional U1, retaining 0.25 mm default. No component choices/MPNs altered.
- Power controller OVLO, PG, DVDT, ILIM and local GND remain open; current-density/voltage-drop, eFuse land/stencil/thermal, USB pair routing, ground plane, remaining signals and final fabrication review are not complete.
- See A10_Power_Routing_Notes.md, A10_Validation.json, A10_DRC.txt/json, A10_ERC_Report.txt, A10_Net_Routing_Status.csv, A10_Placement.csv, A10_Routing_Log.csv and A10_Unrouted_Attempts.csv for actual results; prior A09 reports are historical. See preview/A10_Power_Routing_Overview.png and A10_Copper_CAD.svg for current copper layout.

## Implemented
- 02 Power: protected 5 V input, eFuse, independent digital/audio 3.3 V regulation and separate module feeds; audio and system power exported to audio sheet.
- 03 FPGA: removable Tang Nano 9K carrier sockets, onboard HDMI/microSD, BL702 JTAG/UART. P63/P76/P77 provide audio BCLK/LRCLK/DATA. Prior socket assignments retained; P81/P82 added as 1.8 V status outputs.
- 04 USB: removable original Raspberry Pi Pico H (RP2040), USB2514B/M2 four-port self-powered hub, individual TPS2051C load switches, ESD, reset supervisor, 24 MHz crystal and straps. Separate UART and hub-control rail translators; short internal data-only harness from Pico native USB. See historical A.0.3 notes.
- 05 Audio: bare PCM5102APWR stereo DAC, independent audio supply, three-wire I2S via TXU0104, charge pump, 5 V/Nano-rail-qualified hardware mute, 470R/2.2nF output networks, bidirectional ESD protection and 3.5 mm TRS line-out. No DAC MCLK, external amplifier or audio input. See A.0.4 audio notes.
- 06 RTC/EEPROM: DS3231SN# and CR2032, 24LC256-I/P socketed DIP, WP jumper and 2.2k shared I2C pullups to Nano reference. A.0.6 adds RTC_VBAT PWR_FLAG and primary cell BOM accessory.
- 07 Expansion: keyed J13, 16 3.3V signals via two 8-bit power-off bus switches, individual series resistors/ESD, separate latch-off 5V/3.3V outputs, 3.3V monitor and switch enable, diagnostic pads.
- 08 Front panel: keyed J14 removable harness with ground-only active-low RESET/USER inputs, level-shifted SD and debug LEDs, switched-5V green power LED, individual ESD and current limits. J2 remains separate master switch. All seven planned schematic subsystems implemented. A.0.8 engineering review completed. A.0.9 adds preliminary PCB placement; A.0.10 begins power routing. No Gerbers yet.

## A.0.8 corrections and audit
- U4 TEST grounded per permitted vendor option; C20 now 10uF local hub bulk.
- R15/R40/R72 now 12k (TPS3808 RESET minimum 10k).
- All 226 instances have candidate footprints, including U1 RPW0010A local review footprint.
- JP1 isolation instructions and combined provisional 3 A normal-use budget clarified.
- A08_Engineering_Review.md, Footprint_Review_Notes.md, A08_Power_Budget.csv, A08_Footprint_Audit.csv and A08_Sourcing_Review.csv are the current review documents.

## Deliverables
- AHN-8_RevA.kicad_pro, eight schematic sheets, local symbol library and symbol table.
- AHN-8_RevA_Schematics.pdf, individual SVG previews and front-panel, FPGA, root, expansion and RTC PNGs.
- AHN-8_RevA_DigiKey_BOM.csv: exact candidate catalogue identifiers, per-reference fitted quantities and footprints, procurement status, plus separately supplied modules and harness accessories. U12 is user-owned (verify package before buying); test pads have no purchased component. Check stock, prices, lead times and lifecycle before purchase. No order implied.
- FPGA_socket_pinmap.csv, Pico_socket_pinmap.csv, Expansion_pinout.csv, FrontPanel_pinout.csv: physical row/contact assignments; confirm actual modules.
- ERC_Report.txt, AHN-8_RevA_netlist.xml, Netlist_Validation.txt: actual CAD validation.
- FrontPanel_Design_Notes_A07.md: wiring, voltage domains, firmware semantics, sourcing and bring-up. Expansion_Design_Notes_A06.md: port specification, electrical constraints, sourcing and bring-up. RTC_Design_Notes_A05.md and Audio_Design_Notes_A04.md: prior subsystem notes; current schematics prevail.
- USB_Design_Notes_A03.md and Power_Design_Notes_A01.md: earlier design decisions; current schematics prevail. Manufacturing_Constraints.md: common Elecrow/JLCPCB fabrication envelope.

## Release blockers
1. Inspect actual Tang Nano 9K and original Pico H. Check socket positions, power/ground pins, 17.78 mm Pico row spacing, pin orientation, module height and enclosure ports. Avoid hot-plugging modules.
2. Official Nano 3672/3674 drawings show VBUS directly linked to +5V. Open JP1 before any conventional PC USB-C connection, even with carrier switch off. See A08 safe development configuration and verify actual module, JP1 rating, power sequence and PC current capability. I2C/GPIO isolated by switched path when disabled; qualify all power sequences, including front panel.
3. U1 eFuse has a project-local RPW0010A review candidate, not an approved land pattern; confirm exact manufacturer geometry, mask/paste and thermal layout. U4 hub and Y1 crystal use dimension-matched stock footprint candidates; approve mask/paste, EP grounding and reflow before layout. U4 /M2 is 6x6 mm, pitch 0.5 mm, EP 3.7x3.7; stock pads differ from Microchip recommended 0.28x0.90 mm lands. Refer to manufacturer drawing 36SQFN-3706-6x6B. Y1 is 2.5x2.0 mm, pins 1/3 crystal and 2/4 ground. Confirm all connector, protection, translator and other footprints with manufacturer's drawings; U3 stock and accessory selections remain open.
4. USB functional validation, host firmware, AHN-8 input event protocol, full-load VBUS, inrush, USB signal integrity and EMC tests are not performed. Pico native USB host is full speed, not 480 Mb/s high speed. Hub and HID support require tests.
5. Audio: inspect owned PCM5102A package, validate FPGA clock synthesis/accuracy/jitter, test DAC start/reset/undervoltage/power-off muting and output noise, ensure audio LDO startup and dynamic load margin, verify jack plated slot and enclosure mechanics. No guarantee of pop-free behavior until measured.
6. Expansion: qualify the 3.3V monitor and OE ramp sequencing, I2C pullup/rise time and low levels, GPIO/SPI/UART contention/noise and fault/inrush/thermal budget. Header is 3.3V logic only, power outputs only, no hot plug. Provisional load limits 250mA at 5V and 150mA at 3.3V, not additive to 4 x 500mA USB rating; combined system planning target <=3A.
7. Front panel: verify 1.8V pullups and contact reliability, ESD, buffer thresholds, Nano rail load, startup and off sequencing, visible LED brightness and enclosure harness dimensions. Implement RTL button synchronization/debounce, warm reset, NMI and status behavior; validate Pico resync and SD handling. Complete power/thermal/clock review before routing. Actual ERC: 0 errors, 0 warnings; no added suppressions. Connectivity and pin/pad assertions pass for 226 components and 35 footprint definitions; U4.11 is the only intentional topology change from A.0.7. Existing ignored checks are listed in ERC_Report.txt. ERC and connectivity checks do not establish fabrication readiness.

## Sources
- Sipeed pinout: https://wiki.sipeed.com/hardware/en/tang/Tang-Nano-9K/Nano-9K.html
- Nano schematic: https://dl.sipeed.com/TANG/Nano%209K/2_Schematic/Tang_Nano_9k_3672_Schematic.pdf
- Pico board datasheet: https://datasheets.raspberrypi.com/pico/pico-datasheet.pdf
- USB and audio reference documentation is listed in the design notes and candidate component datasheets.
