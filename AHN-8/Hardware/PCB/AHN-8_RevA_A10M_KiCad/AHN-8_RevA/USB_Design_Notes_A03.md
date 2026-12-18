> Historical checkpoint. For superseding A.0.8 values, power/debug rules, U1 candidate and review status, see **A08_Engineering_Review.md**. Current schematics and BOM prevail.

# USB host design notes — A.0.3
## Architecture
AHN-8 FPGA UART (package P56 TX/P57 RX) <-> TXU0202 U5 <-> Pico GP1 RX / GP0 TX. Pico RP2040 native USB controller operates as the full-speed host and drives a configured USB2514B hub. Four USB 2.0 Type-A ports support intended HID keyboards, mice, and compatible game controllers. The hub's high-speed capability does not increase RP2040 bus speed. The AHN-8 processor, ROM, memory, graphics and sound remain FPGA responsibilities: no CPU emulation is moved to the Pico.

## Power and hardware decisions
- U4 straps CFG_SEL[1:0]=00, NON_REM[1:0]=00: self-powered, all removable, independent power control and current-sense. PRTPWR straps externally pulled down (100k) for no battery charging. Check power-up strap currents with exact device and switches; the hub handles enable timing and overcurrent responses.
- U8–U11 TPS2051CDBVR are four independent 500 mA-rated active-high switches, each with external 10k FLT pullup to 3.3 V. Nominal USB budget is 2 A total, excluding Pico, hub, FPGA, DAC and expansion. Existing eFuse nominal threshold 3.58 A is NOT a guaranteed system budget. Load-test actual 5 V supply, cable, input connector and rails. At >500mA faults the switches limit current, but exact trip/current limit tolerance is higher than 500mA; verify simultaneous fault behavior and upstream fuse/eFuse coordination.
- 120uF nominal plus 100nF per output, 100nF per switch input. Validate VBUS droop and inrush across tolerance, downstream attach transients, hot unplug, all ports loaded, and adverse input voltage. Port VBUS target minimum 4.75 V under intended load; if adapter/cable/eFuse/switch drop is excessive, reevaluate 5 V architecture rather than assuming compliance.
- Common ground plane; GCT receptacle shield short to ground, ESD suppressors next to exposed data lines. ESD approach and EMC performance require testing. No bus power from Pico VBUS.
- Reset supervisor U7 TPS3808G33 (3.07 V nominal), CT left open (20 ms nominal). Verify reset delay and rail rise including transients. Six U4 100nF local capacitors plus 1uF bulk; CRFILT/PLLFILT each 100nF and no external loads. 12k 1% RBIAS. Ensure exposed pad bonded to ground, undivided return plane.
- ECS 24 MHz crystal, 8pF load, 60 ohm maximum ESR. 12pF C0G per leg initially assumes roughly 2pF lumped equivalent stray capacitance. Check PCB parasitics, crystal pin capacitance, drive level, startup margin and frequency across conditions; may need alternate load values. Use compact, symmetric traces.
- TXU0202 translators connect each supply to local 3V3_OUT reference, never parallel regulator outputs. Their power-off isolation covers defined supply-off states; validate actual rail ramp and brownout. UART lines pulled to their local reference for idle high. RP2040 GP2 HOST_ATTACH low by default, after host ready drive high to U4 VBUS_DET (3.3 V logic, no 5 V). GP3 senses U4 reset via U6. This is a fixed embedded topology; firmware sensing/attach semantics need verification. 
- J7 internal keyed JST PH 4 contacts: D-, D+, ground, shield ground. Custom short Micro-B pigtail from Pico USB connector. Remove and insulate VBUS conductor; do not connect ID wire. Use shielded 90-ohm pair. Check continuity end-to-end before power. NOT a standard USB connector or external service port. To program Pico, switch system off, remove module or unplug J7 harness, and use Pico USB with PC; never connect external PC upstream with hub cable attached. SWD debugging accessible through Pico header when mechanically accessible; BL702 remains FPGA upload/debug.
- Pico header pins 1 and 2 are GP0/GP1, 4 GP2, 5 GP3, 39 VSYS, 36 3V3_OUT. 40 VBUS is NC. For J6, socket position 1 = Pico pin 40; position 20 = Pico pin 21.

## Firmware and hardware validation sequence
1. Develop FPGA-Pico UART transport protocol (boot handshake, input event packets, overflow handling, keyboard modifier/key-up, mouse relative motion/buttons, gamepad mapping and hotplug). UART baud chosen during firmware implementation.
2. Start Pico TinyUSB native host; configure one hub and at least four non-hub device slots, enough HID interfaces and endpoint buffers. Configure GP2 initially low, GP3 input; after host initialization and hub reset released, assert GP2 to enable hub attach. Test attach/restart/reset behavior, including a Pico reset while hub remains powered. 
3. Build bench harness and first prove enumeration of hub and one direct keyboard; repeat mouse and controller, including low-speed and composite devices. Add devices sequentially, then all four simultaneously. Verify HID report descriptors and unsupported-device handling. No USB mass-storage, networking or charging mode in Rev A.
4. Bench power checks with current-limited source and meter, unpowered continuity, digital/analog module rail isolation, startup sequencing, individual port overcurrent response, VBUS droop, inrush and multiple loads. Do not short ports with an unprotected supply.
5. During PCB layout, obtain exact chosen fab stackup and determine 90-ohm differential traces with uninterrupted return. Avoid stubs, unnecessary vias, and crossing plane interruptions. Place crystal, decouplers, exposed-pad vias, ESD and connector close. Validate port power and ground trace/polygon drop and heating. Do not blindly use project default 0.20 mm diff pair geometry; this is not an impedance solution. Consider ENIG and stencil/reflow for fine-pitch SQFN and SOT-553; confirm fab tolerances. 
6. Run complete system regression with Studio hardware upload/debug, AHN-8 BIOS, input, audio, HDMI and SD. Firmware is still to be written. The Studio and SDK software release remains frozen as agreed.

## Technical references
Microchip USB251xB/xBi datasheet:
https://ww1.microchip.com/downloads/aemDocuments/documents/UNG/ProductDocuments/DataSheets/USB251xB-xBi-Data-Sheet-DS00001692D.pdf
Microchip USB2514B checklist:
https://ww1.microchip.com/downloads/aemDocuments/documents/UNG/ProductDocuments/DesignChecklist/USB2514B-Hardware-Design-Checklist-DS00004541.pdf
Pico board: https://datasheets.raspberrypi.com/pico/pico-datasheet.pdf
TinyUSB host class guidance: https://docs.tinyusb.org/en/latest/reference/class/host.html
TI load switch: https://www.ti.com/lit/ds/symlink/tps2051c.pdf
TI translator: https://www.ti.com/lit/ds/symlink/txu0202.pdf
TI reset supervisor: https://www.ti.com/lit/ds/symlink/tps3808.pdf
TI ESD: https://www.ti.com/lit/ds/symlink/tpd2e2u06.pdf
Crystal: https://ecsxtal.com/products/crystals/surface-mount-crystals/ecs-240-8-36ckm-tr/
