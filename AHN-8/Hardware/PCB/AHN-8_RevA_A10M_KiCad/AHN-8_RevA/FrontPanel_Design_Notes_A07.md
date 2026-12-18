# AHN-8 Rev A.0.7 — front panel design notes
**Engineering draft • 2026-12-18 • Not for fabrication**

This is the last of the seven planned electrical schematic subsystems, not a released PCB. Prior circuit nodes are unchanged; A.0.7 connects the formerly unused 1.8 V status pins P81 and P82 and completes the reset/user nets. Studio 2.3.1, the ISA, BIOS, emulator and SDK remain frozen.

## Carrier and enclosure interfaces
- J2: existing separate two-wire latching master ON/OFF switch, controls eFuse enable (not the 4 A load path). D2 remains an on-carrier power indicator.
- J14: 3M N2510-6002-RB polarized 2×5 2.54 mm vertical box header; keyed mating 89110-0101 IDC receptacle, internal 26–28 AWG ribbon cable. Verify key, pin-1 mark, shroud and housing geometry before layout. Wire pairs as listed in FrontPanel_pinout.csv. The front panel assembly contains normally-open momentary dry-contact RESET and USER switches and three low-current bare LEDs. No daughterboard is included; the enclosure determines mounting method and wire lengths.
- J14 pairs: 1/2 RESET switch; 3/4 USER switch; 5/6 green power LED; 7/8 yellow SD/activity LED; 9/10 red debug LED. Even pins are GND; odd pins are switch signals or LED anodes. The resistor is already on the carrier for every LED. No LED module containing a built-in resistor or supply. Never inject power, connect an external controller, or use a hot-pluggable cable.
- Accessory catalogue entries are candidates, not an order-ready enclosure BOM. Select/review the final switch caps, strain relief, panel hole sizes, ribbon cable length and low-current switch contact behavior after module/enclosure dimensions are known. NKK EB2011G uses COM and NO only; insulate the unused NC terminal.

## Reset and user inputs
| Function | Nano package label | J4 socket position | Nominal | Direction |
|---|---:|---:|---|---|
| RESETn | 79 | 9 | 1.8 V | input |
| USERn | 80 | 8 | 1.8 V | input |
| SD_ACTIVITY | 81 | 7 | 1.8 V | output |
| DEBUG_ACTIVE | 82 | 6 | 1.8 V | output |

Use LVCMOS18 for these four pins (verify the exact Gowin device and constraint syntax against installed tools). P79/P80 internal pull-up only, R74/R75 220 ohms in series. Switches close to ground; there is no external 3.3 V pull-up, no externally derived 1.8 V supply and no 1.8 V regulator paralleling. Low-leakage ESD protection is at J14. It is not DC overvoltage protection; this is a short internal dry-contact interface. Confirm switch minimum wetting load and noise immunity with the actual weak pull-ups during bench testing, and fit suitable gold-contact switches. If the idle level or contact reliability is not satisfactory, revisit the pull-up/interface circuit before manufacture. P83–P86 stay high-Z and unconnected, no LCD installed. S1 pin 3 remains an onboard bench input; S2 is not a user key.
- FPGA: synchronize async switch inputs using at least two flip-flops; require 20 ms stable state before a pressed/released event. Initialize and arm only after qualified release, ignore bounce, do not repeat while held.
- RESETn press: request warm guest reset at safe commit boundary with bounded handling of an in-progress transaction. Preserve RAM/VRAM, clear CPU/MMU/pending interrupts/device state consistently, protect SD write as specified in architecture. No FPGA reconfiguration, USB hub power cycle or Pico reset. Send bridge resync request after reset. Do not promise atomic SD write/filesystem behavior.
- USERn press: one service NMI edge event; latch pending NMI across CPU instruction boundary; require release for rearm. Existing NMI vector ABI unchanged.

## LEDs and power
- Power green: R78 = 2.2k from protected, switched +5V_SYS; at nominal 5 V and typical 1.9 V forward drop the current is about 1.4 mA.
- SD yellow: FPGA P81 active high, indicate real physical SD operation, stretch visible output at least 50 ms; red debugger P82 active high, indicate debugger halt/stop rather than guest HALT. Buffer U24/U25 = TI SN74LV1T34DBVR with 100 nF local bypass, 100k input pulldown and 1k LED series resistance. The logic input works at 1.8 V with VCC nominal 3.3 V (TI VIH min 1.39 V across temperature at 3.0–3.3 V and VIL max 0.65 V). Confirm actual FPGA VOH/VOL across operating corner and Nano regulator tolerance. Ideal typical LED currents about 1.45 mA yellow and 1.6 mA red; actual current depends on VOH and forward drop. Confirm brightness behind enclosure.
- U24/U25 powered by NANO_3V3_REF, not by carrier +3V3_DIG. Nominal additional Nano load a few mA, shorted LED outputs resistor-limited to about 3.3 mA each, check regulator budget and startup/shutdown. No external drive into off rails. During FPGA configuration actual pin bias is device-dependent; indicator may briefly light, so an extinguished/red LED must not be used as safety or power-good indication.
- D18–D20: TPD2E2U06DRLR ground-clamp ESD channels, all five signal nets protected, spare sixth channel NC. Use very short ground paths, no stub-rich wiring.

## Verification to perform on delivered boards
1. Inspect actual Nano revision and all socket positions (especially J4.6–9, package labels 82–79); check board-level USB/5 V isolation.
2. With device programmed, measure idle and pressed P79/P80 voltages, pull-up current, contact stability; check button hold, release, simultaneous presses and bounce. Verify no 3.3 V on these nets and scope the cable.
3. Exercise reset during CPU operation and SD activity, NMI while running/halted, debugger stop and resume, Pico resync. Measure status LED current and visibility and power-sequence behavior. No Studio software changes required for this hardware checkpoint; RTL/bridge implementation and tests still pending.
4. Before PCB routing: complete schematic electrical review, physical footprint/land-pattern approval (U1 eFuse is still unassigned), module measurements, enclosure connector access and USB/power/thermal margins; use the two-layer manufacturing constraints. Hardware is not yet validated.

## Sources
- Sipeed pinout (Bank 3 1.8 V): https://wiki.sipeed.com/hardware/en/tang/Tang-Nano-9K/Nano-9K.html
- Nano module drawing: https://dl.sipeed.com/TANG/Nano%209K/2_Schematic/Tang_Nano_9k_3672_Schematic.pdf
- TI SN74LV1T34 datasheet, Rev E: https://www.ti.com/lit/ds/symlink/sn74lv1t34.pdf
- TI TPD2E2U06: https://www.ti.com/lit/ds/symlink/tpd2e2u06.pdf
- DigiKey candidate parts: catalogue URLs in AHN-8_RevA_DigiKey_BOM.csv.
