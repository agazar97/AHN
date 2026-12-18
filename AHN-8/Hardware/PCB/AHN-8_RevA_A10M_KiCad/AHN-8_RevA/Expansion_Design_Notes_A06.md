> Historical checkpoint. For superseding A.0.8 values, power/debug rules, U1 candidate and review status, see **A08_Engineering_Review.md**. Current schematics and BOM prevail.

# AHN-8 Rev A.0.6 — Expansion port
2026-12-18 | engineering draft | not for fabrication

## Signal and connector contract
J13 is a polarized 2x12, 2.54 mm through-hole vertical box header (Amphenol ICC 66506-218LF). Candidate footprint Connector_IDC:IDC-Header_2x12_P2.54mm_Vertical. Confirm actual body width, height, key/notch, mounting hole requirements, pin-1 and mating plug before layout/enclosure design. Connector orientation is a PCB mating/top-view convention, not a cable-side mirror. See Expansion_pinout.csv for exact pin mapping and FPGA directions. 8 GPIO, 4 SPI, 2 I2C, 2 UART, 2 power and 6 ground pins. GPIOs bidirectional. SPI master only; MISO and RX enter FPGA, MOSI/SCK/CSn and TX exit FPGA. I2C SDA/SCL both open drain, including clock stretching. UART is 3.3V CMOS 8N1, not RS232/RS485. No signal is 5V tolerant as a system.

| Odd pin | Function | Even pin | Function |
|---|---|---|---|
|1|EXP_3V3|2|EXP_5V|
|3|GND|4|GND|
|5|GPIO0|6|GPIO1|
|7|GPIO2|8|GPIO3|
|9|GPIO4|10|GPIO5|
|11|GPIO6|12|GPIO7|
|13|GND|14|SPI SCK|
|15|SPI MOSI|16|SPI MISO|
|17|SPI CSn|18|GND|
|19|I2C SDA|20|I2C SCL|
|21|UART TX (from AHN-8)|22|UART RX (to AHN-8)|
|23|GND|24|GND|

No new FPGA pins; preserve the exact A.0.5 assignment. All signals 3.3V, header power pins output only. No hot plug, live reconnection, voltage injection, self-powered cards driving signals before valid rails, or use of 5V logic without external level conversion. Connect and disconnect power off. Peripheral logic must remain high-Z until its own logic rail is valid; the 5V rail is independent and its fault does not disable the signals. Do not short or use the I/Os as power outputs. No arbitrary cable length: initial short ribbon/wiring, approximately 10–20 cm maximum for bring-up; determine actual acceptable length with scope.

## Signal protection
U18/U19 SN74CB3Q3245PWR: two sets of eight bidirectional FET bus switches. Both VCC=NANO_3V3_REF with local 100nF bypass; no carrier/Nano regulator outputs tied. Pin 19 active-low OE. VCC=0 power-off Ioff; behavior during ramp needs bench validation. They are passive bilateral connections, not active digital buffers or level shifters. R49–R62 220R series resistors for GPIO/SPI/UART (edge damping, partial contention limiting only; worst 3.3V/220R ~15mA before switch/driver resistance; not guaranteed safe for FPGA output contention); R63–R64 100R for I2C. D10–D17 TPD2E2U06DRLR ground-referenced dual ESD protectors, one channel per connector signal; pin 3 IO1, 5 IO2, 4 ground, 1/2 NC. These clamps address transient ESD, not steady DC overvoltage or wiring faults. Confirm electrical clamping, actual PCB layout and ESD performance before finalizing protection. Verify SOT-553 DRL land pattern and orientation. Place close to J13, shortest low-inductance GND return and plane vias without stubs. Small footprints require appropriate assembly technique.

R65–R67 weak 100k pullups on FPGA-side SPI_CSn, UART TX, UART RX for inactive/idle-high states. FPGA RTL must set GPIO all input/high-Z during reset, manage direction, tri-state correctly, drive SPI clock/MOSI idle per mode and CSn inactive. Pulls weak; confirm reset state, external load and startup behavior. No unapproved bus masters or opposing drivers. Keep SPI initially <=1 MHz; test faster divider settings only after signal integrity and timing qualification. UART 115200 baud initial.

## Shared I2C
RTC/EEPROM (0x68/0x50 respectively) remain directly on the FPGA-side I2C_SDA/SCL nets and local 2.2k pullups powered by Nano reference. U19 passes the I2C wires to J13 when enabled; no separate pullups fitted on external port and no capacitance-isolating bus repeater. External bus disconnects only when switches disabled, not on a stuck-low peripheral while enabled. Avoid duplicate pullups, address conflicts, multi-master activity and push-pull highs. 100 kHz initially; 400 kHz target requires rise/fall/VOL, bus capacitance and stretching tests. Simple 0.8473*R*C estimate gives ~161pF at 300ns for 2.2k pull-up, before series/switch effects. A short external cable, low capacitive load and scope qualification are mandatory. If external slave holds bus low, use existing proposed controller recovery or power off and disconnect peripheral; no autonomous stuck-bus recovery. External slave sees additional series resistor drop; measure both segment VOL and thresholds. 

## Power protection and enable
U20 (5V) and U21 (3.3V) TPS2553DBVR-1 adjustable latch-off switches. Inputs +5V_SYS and +3V3_DIG, respectively; EN tied to corresponding source. 1uF ceramic at each IN, 10uF ceramic at each OUT. R68 = 68k, R69=100k => approximately 0.35A and 0.24A nominal current-limit targets (datasheet curves/equations, not measured nor production bounds). Initial allowed continuous loads 250mA on 5V, 150mA on 3.3V; budget provisional and must reduce if total supply/modular regulator or temperature margin insufficient. Limit threshold tolerance, source droop, inrush, external capacitance and fault timing must be measured; power cycle system after a latched event. FAULT_N pulled to respective source (R70/71 10k); TP11/TP12 scope access; no spare FPGA interrupt pins allocated. Reverse voltage response is not a guarantee of cold backfeed isolation; no externally powered power pins allowed. Ensure regulator never sinks harmful reverse current. Do not claim electronic fuse protects against miswiring between 5V and logic.

U22 TPS3808G33DBVR senses EXP_3V3 nominal 3.07V; powered by Nano reference, MR_N high, CT NC (~20ms release), R72 10k pulls POWER GOOD to Nano reference. U23 SN74LVC1G04 inverter drives EXP_OE_N, with R73 10k default-high pullup. Once EXP_3V3 is qualified, OE_N low enables U18/U19. If it falls below threshold, U22 pulls PG low, inverter raises OE_N. U18/U19 VCC=0 isolation specified by component; actual ramp behavior, supervisor headroom, input sense current when Nano off, short-circuit delay and output leakage must be tested. TP13/14 PG/OE access. Supervisor is not a guest reset/configuration-ready indication and does not monitor EXP_5V. No extra MCU or FPGA pins consumed.

## A.0.5 follow-up
Actual KiCad ERC found missing power source classification on RTC_VBAT: added PWR_FLAG (#FLG06), no electrical hardware added or altered. Corrected JP2 displayed value/BOM description to EEPROM WP; improved passive annotations. Added primary CR2032 Panasonic Energy orderable accessory (11-CR2032-ND, confirm shipping/current stock). Existing RTC and EEPROM nets preserved by full netlist group comparison; battery positive only to RTC VBAT, negative common ground. This is not a hardware validation of battery retention, timeout or firmware.

## Layout and bring-up
- Maintain 2-layer Elecrow/JLCPCB baseline, continuous bottom ground plane, short routes and adequate power copper widths. Confirm chosen fab rules and connector enclosure mechanical fit.
- Place power switches by header, input/output capacitors close. Ensure heat dissipation and check power paths during worst simultaneous USB loads, Nano/Pico, video/audio, expansion. Do not route digital signals near analog DAC outputs.
- ESD ground via paths close to connector; series resistors between switches and port; test points accessible. Validate all exact package/footprint drawings including U18/U19 and J13.
- Test continuity/polarity with all power removed. Current-limited bench power first; validate external rail voltages, inrush, actual trip thresholds, latch-off and reset, output shorts using safe test loads, and off-rail leakage. Scope PG/OE under startup/shutdown/fault and with Nano absent.
- Use passive breakout/logic analyzer for GPIO walk-one/walk-zero and high-Z tests, SPI loopback or memory peripheral, UART loopback, and I2C scan plus RTC/EEPROM read/write and WP behavior. No duplicate 0x50 or 0x68 slave. Test with short cable and max intended loading. 
- Confirm no interference with HDMI/USB/audio under simultaneous activity. Only then qualify larger cable/load/rate. Firmware/RTL validation will implement proposed MMIO F900/FA00/FB00 without changing frozen Studio/software chain. No production software claims.
- The front-panel schematic and final power/clock/thermal/mechanical review, all footprint final approval (especially outstanding U1 eFuse), PCB placement/routing and DRC are still pending.

## Sources
- TI SN74CB3Q3245 datasheet https://www.ti.com/lit/ds/symlink/sn74cb3q3245.pdf
- TI TPS2553/-1 datasheet https://www.ti.com/lit/ds/symlink/tps2553.pdf
- TI TPS3808 datasheet https://www.ti.com/lit/ds/symlink/tps3808.pdf
- TI SN74LVC1G04 https://www.ti.com/lit/ds/symlink/sn74lvc1g04.pdf
- TI TPD2E2U06 https://www.ti.com/lit/ds/symlink/tpd2e2u06.pdf
- Amphenol J13 listing https://www.digikey.com/en/products/detail/amphenol-icc-fci/66506-218LF/4272804
- Individual DigiKey part numbers and catalogue URLs: project BOM. All procurement candidates, no stock/price guarantee or order.
