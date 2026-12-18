# AHN-8 — Manufacturing and sourcing envelope (A.0.3)
## Working fabrication target
| Property | Intended setting |
|---|---|
| PCB source | Elecrow OR JLCPCB, no vendor lock-in |
| Board technology | 2-layer FR-4, double-sided PTH |
| Thickness | 1.6 mm nominal |
| Copper | 1 oz nominal outer layers (final current/thermal review) |
| Surface finish | Lead-free HASL baseline; consider ENIG for fine-pitch eFuse / USB hub |
| Soldermask | Green baseline for common process availability; user can choose color before ordering |
| Default signal trace / spacing | 0.25 mm / 0.25 mm |
| Project minimum trace / copper clearance | 0.16 mm / 0.16 mm ONLY after checking fabricator exact pad/trace rules; prefer >=0.25 mm |
| Standard signal vias | 0.65 mm diameter, 0.30 mm drill, nominal 0.175 mm annular ring |
| Copper to board edge | >=0.50 mm |
| Mechanical | 160 × 100 mm original target, final size TBD from delivered modules and enclosure |
| Ground | Bottom plane largely continuous; no arbitrary analog ground split |
| USB differential routing | Target 90 ohms differential using actual stackup, not default trace/gap. Obtain stackup, calculate and verify with fabricator; use short routes over uninterrupted ground and avoid stubs. |
| Power | Wide polygon/trace sizing from current, allowable drop and temperature; 1 oz is provisional. No generic signal width for 4 A paths. |
| Assembly | User has not specified assembly service; bare board and independent DigiKey procurement baseline. Small QFN/SQFN require suitable reflow or assembly service. |

Both fabricators publish standard 2-layer services. Elecrow quotes nominal minimum track/space of 6 mil and recommends >8 mil; also lists separate minimum pad spacing. JLCPCB publishes different drill/copper capabilities by layer/process/finish. Do not interpret the common defaults as vendor approval or guaranteed manufacturing: check the exact selected process, copper thickness, solder mask bridge, pad spacing, annular ring, plated-hole tolerance, edge clearances and any QFN exceptions before final DRC and order.

## Outputs when ready
- Native KiCad schematic and board, project-local custom footprints/symbols and versioned BOM.
- Gerbers: F.Cu, B.Cu, F.Mask, B.Mask, F.SilkS, B.SilkS, Edge.Cuts; Excellon plated and nonplated drills. Paste layers when stencil/assembly required.
- Fab drawing and drill map, front/back assembly views; pick-and-place and separate assembly BOM if assembly is ordered.
- DigiKey BOM with refdes, quantity, manufacturer, exact MPN, DigiKey SKU, URL, footprint, procurement status, alternatives after checking interchangeability. Owned PCM5102A and separate module exceptions flagged, not counted as items to order twice. JLCPCB assembly may need LCSC references or consigned parts; do not replace MPNs silently. Elecrow assembly also requires sourcing coordination.
- Gerber viewer inspection, final footprint and polarity checks, full ERC/DRC; no fabrication on A.0.3.
- Validate mechanical envelope/ports, modules' pin rows, PCB current paths, power isolation, test points, and enclosure. Reflow/assembly method must be selected before locking any hard-to-solder part.

## Vendor references
https://www.elecrow.com/pcb-manufacturing.html
https://jlcpcb.com/capabilities/pcb-capabilities
https://jlcpcb.com/capabilities/pcb-ca-
DigiKey references are item-specific in the BOM. No supplier pricing or guaranteed inventory is asserted.
