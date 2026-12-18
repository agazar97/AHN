# AHN-8 Rev A.0.9 — preliminary motherboard placement

**2026-12-18 | engineering checkpoint | NOT FOR FABRICATION**

This is the first actual native PCB Editor board of AHN-8. It inherits the A.0.8 schematic and DigiKey BOM without electrical changes. The board is a placement checkpoint, not a finished electrical layout. Open AHN-8_RevA.kicad_pro and launch PCB Editor. The board was generated and tested with KiCad 10.0.8; compatibility with older PCB Editor versions has not been tested.

## 1. Board target

| Item | A.0.9 decision |
|---|---|
| Outline | 160 × 100 mm rectangle, exact Edge.Cuts centerline |
| Board thickness | 1.6 mm recorded in board |
| Copper layers | 2 (F.Cu / B.Cu); no tracks, vias or copper zones yet |
| Fabrication | FR-4, provisional 1 oz copper, Elecrow or JLCPCB; not ordered |
| Assembly | All schematic components currently top side; through-hole removable module sockets, fuse, battery holder, DIP socket and connectors as specified. Inspect tall part clearances and solder/reflow process. |
| Mounting | Four board-only M3 nonplated 3.2 mm holes, 4.5 mm from each adjacent edge; no electrical connections |
| Coordinate system | Placement CSV and geometry files use X from board left, Y from board top; native board origin is (35,35) mm. Rotation in KiCad degrees CCW. |

The pad and courtyard geometry is based on the exact candidate footprints from Rev A.0.8. Physical fit, selected assembler and PCB process are still open. No Gerber, drill release, stencil, or enclosure manufacturing output is supplied.

## 2. Layout decisions and mechanical envelope

- **Power**: J1 near upper-left corner, F1 horizontal nearby; U1 protection stage and U2 buck below/right of fuse. C7, C6 and L1/C8/C9 are grouped for a short switching loop, not yet routed. U3 analog LDO near the DAC, D3 near the Pico. JP1 accessible next to the Nano USB-C end; open JP1 before connecting a PC to the Nano USB-C. J1 takes a harness from the panel barrel jack, not a barrel directly mounted on the PCB.
- **Tang Nano 9K**: center-left, longitudinal axis top-to-bottom. J3 pin 1 at (51, 13.55) mm, J4 pin 1 at (73.8169, 13.55) mm. 24 contacts per row, 2.54 mm pitch, 22.8169 mm modeled row spacing, 58.42 mm first-to-last pad distance. The Sipeed V1.0 drawing gives a 70 × 26 mm body and approximately 22.8169 mm inter-row spacing. The same-end row pin-1 orientation and module orientation are a **working assumption**, checked against available pin maps and third-party carrier documentation, not physically verified. J5/J6 module labels correspond to carrier J3/J4, not Pico J5/J6. USB-C access above and HDMI access below reserved (recessed relative to PCB edges); openings/extension cables and module height to be decided in the enclosure. The microSD location and insertion direction must be checked physically, especially the underside. Do not mount or power the module until actual row placement and polarity are confirmed.
- **Pico H**: center-right, USB Micro-B at the upper end for the internal hub harness. J5 pin 1 at (91,5.8), J6 pin 1 at (108.78,5.8), 20 contacts per row, 17.78 mm row separation, 48.26 mm first-to-last. Official Pico body is 51 × 21 mm; actual Pico H header style, SWD access, micro-USB plug dimensions and harness bend radius must be checked.
- **USB**: four separate Type-A J8–J11 mouths along the right edge, center lines Y=17,39,61,83 mm (22 mm pitch). Connector board-edge drawing aligned at X=160 mm, with intended nose/body overhang. Powered switch, bypass, bulk capacitor and ESD device allocated to each port. U4 hub and Y1 crystal are grouped between the Pico and connector bank. J7 is at the Pico USB end. USB pair escapes and 90-ohm stackup-specific routing still to be designed; physical routing may require moving some parts.
- **Audio**: lower-right-center region; U13 I2S level shift, U12 DAC, U3 analog LDO and output/mute networks grouped, away from buck and USB connector bank. J12 horizontal stereo line-out along bottom edge at X=96 mm, footprint PCB-edge marking aligned with board edge Y=100. Audio jack nose and USB receptacle mouths intentionally project outside the outline, as modeled by these candidate footprints.
- **RTC/EEPROM**: lower-left, accessible CR2032 holder; U16 DS3231 and U17 DIP-8 socketed 24LC256 nearby. Battery extraction clearance and actual DIP socket body/height require review.
- **Expansion**: J13 left edge region (vertical/top entry), near U18/U19 and ESD/series devices. Do not treat this connector as a right-angle direct external port; ribbon cable/clearance required. J14 top-entry front-panel harness located between modules. Ribbons and external connector positions will be finalized in the enclosure phase.
- All courtyard pairs have disjoint bounding boxes with approximately 0.17 mm minimum conservative bbox separation. Module body/access regions are explicitly drawn on User.Drawings, tracked in the geometry JSON, and checked by script; they are not enforced KiCad footprint rule areas, so re-check after moving parts. All numbered copper pad bounding boxes clear the board edge by at least 0.5 mm. Check actual component bodies, especially height/harness access and socket mounting, before final placement.

## 3. Actual verification

| Test | Result |
|---|---|
| Schematic components imported | 226 / 226 |
| Mechanical board-only mounting footprints | 4 |
| Total board footprints | 230 |
| Schematic reference numbers, values, library footprint IDs and sheet paths | all preserved |
| Unique numbered (ref,pad) identities and net assignments | 802 / 802 exact, including singleton NC nets |
| Nets in XML | 238 including singleton NC nets |
| Physical pad elements (numbered, duplicate, NPTH, paste) | 838 |
| Schematic-parity DRC | **0 issues** |
| Courtyard conflicts | 0 |
| Inter-footprint copper-spacing errors | 0 |
| Module/body reservation collisions | 0 in candidate geometry |
| Unconnected items (KiCad) | **499 expected at placement stage** |
| Copper clearance violations | **61 genuine DRC errors** |
| Other reported DRC violations | 0 |
| Routed tracks/zones | 0 / 0 |

All 61 clearance errors are **within individual candidate packages**, not between different placed footprints. No DRC exclusions were created, and nominal project rules have not been relaxed. Existing KiCad default ignored checks appear in the raw report. The initial 0.25 mm default netclass and 0.16 mm project minimum remain inherited.

| Candidate footprint | Count | Actual copper gap | Action |
|---|---:|---:|---|
| SOT-553 (15 ESD parts) | 30 | 0.15 mm | Differs from common provisional 0.16 mm project minimum. Verify TI DRL recommended lands and exact fab soldermask capability; use corrected manufacturer-based land pattern or approved scoped rule/process only. |
| VSSOP-8 0.5 mm pitch (U5/U6) | 12 | 0.15 mm | Verify TI DCU land patterns and solder-mask spacing; same process decision. |
| Local RPW0010A U1 candidate | 19 | 0.20 mm | Lower than nominal default 0.25 mm; verify TI actual land/paste/mask/thermal and resolve scoped approval. |

Published manufacturer capabilities do not equal an approved panel process. JLCPCB's capability table advertises fine-pitch options, while its ordering guidance explicitly highlights 2-layer soldermask bridge requirements. Elecrow also distinguishes different process-rule limits. Confirm the selected exact copper thickness, mask color/registration, copper spacing, stencil and assembly requirements, and hardware-fit approval. Never suppress these current errors simply to get a clean report. U4 hub physical land/paste fit also remains a gate even though it did not trigger a clearance violation in this DRC.

See A09_DRC.txt (native KiCad full report), A09_DRC.json, A09_Clearance_Findings.csv, A09_Validation.json, A09_Placement.csv and A09_Placement_Geometry.json. Placement check is independent of a hardware fit or electrical proof. No claims of functional operation.

## 4. Next step: A.0.10 routing preparation and critical traces

1. Confirm Nano/Pico mechanical orientation and actual sockets/modules; check assembled height, connectors, trace/thermal margin, mounting and unplug access. Obtain fabricator technical process approval for DRC exceptions or adjust the footprints, rather than silently selecting tighter global rules.
2. Select actual fabricator stackup (dielectric thickness, copper, mask) and calculate controlled differential USB geometry. Keep bottom GND plane continuous and do not route USB through gaps in return paths. Plan escape vias in hub region, no through-board paste-pad vias without assembly approval.
3. Validate eFuse RPW0010A and hub EP/land/stencil; design 5V power path copper for voltage drop/heat, independent analog LDO path. Route buck hot loops, switching node and Kelvin feedback, eFuse VIN/OUT current and grounding before long signal routes. Do not assign arbitrary 4A trace width.
4. Route USB upstream/downstream differential pairs with ground continuity, ESD near connector, switches and VBUS bulk. Verify full-speed enumeration and actual VBUS margin under load. Keep ground near USB return and shield paths.
5. Route I2S and audio (short charge-pump connections, analog returns, avoid switching node); clock and local decouplers, expansion/RTC/EEPROM, Pico links and front-panel interfaces. Fill ground, iterate clearance and connectivity, then complete DRC, no unresolved violations or connections.
6. Final mechanical review + enclosure, purchase BOM/assembly method approval, then fabrication export only after signoff.

## Sources
- Sipeed Tang Nano 9K official mechanical drawing V1.0: https://dl.sipeed.com/TANG/Nano%209K/1_Specification/Sipeed_Tang_nano_9K_Datasheet_ENV1.0.pdf
- Sipeed official pinmap: https://wiki.sipeed.com/hardware/en/tang/Tang-Nano-9K/Nano-9K.html
- Independent carrier reference (same-end row orientation; not a substitute for delivered-module check): https://pcbkit.io/boards/lrrosa/tia-fpga
- Raspberry Pi Pico mechanical: https://datasheets.raspberrypi.com/pico/pico-datasheet.pdf
- JLCPCB: https://jlcpcb.com/capabilities/pcb-capabilities and https://jlcpcb.com/help/article/instructions-for-ordering
- Elecrow: https://www.elecrow.com/download/quote/PCB_Specification_FAQ.pdf
- Device land patterns and electrical sources retained in A08_Engineering_Review.md and Footprint_Review_Notes.md.
