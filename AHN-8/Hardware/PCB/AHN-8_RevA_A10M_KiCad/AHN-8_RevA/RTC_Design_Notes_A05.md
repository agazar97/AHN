> A.0.6 follow-up: KiCad ERC now run; RTC power flag corrected, component connectivity verified, CR2032 accessory added to BOM. See Expansion_Design_Notes_A06.md for current status. Historical notes below.

# A.0.5 engineering draft
Native schematic updated; no KiCad CLI installed in this runtime. ERC, netlist export and footprint checks pending. Prior A.0.4 generated reports removed to prevent confusion.

- DS3231 datasheet: https://www.analog.com/media/en/technical-documentation/data-sheets/ds3231.pdf ; pins 5–12 grounded, 1/3/4 unused, VBAT direct to primary CR2032. No charging path.
- EEPROM: https://www.microchip.com/en-us/product/24LC256 ; 64-byte pages, 5 ms max write, ACK polling, no page crossing. WP default low, JP2 fitted high.
- Local bus powered by NANO_3V3_REF, not +3V3_DIG, to avoid driving unpowered FPGA. Verify Nano regulator margin and power sequencing; expansion must not backfeed this rail or bus. 2.2k pullups: 300 ns rise time corresponds to about 161 pF (0.8473 RC). Start at 100 kHz, validate 400 kHz on hardware.
- Firmware: check RTC OSF, initialize time if invalid, disable unused 32kHz output, poll alarms if needed; no interrupt line allocated. Use CRC and redundant records for EEPROM configuration, no automatic writes on every boot. Frozen software unchanged.
- Battery cell itself not included in procurement list; source primary CR2032 locally or verify DigiKey listing before order. Socket and shunt are accessories, not extra PCB footprints.
- Two-layer Elecrow/JLCPCB constraints unchanged. Verify all footprints, including holder polarity, before PCB layout.
