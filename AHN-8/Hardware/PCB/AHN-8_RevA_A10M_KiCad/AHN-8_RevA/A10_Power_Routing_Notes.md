# AHN-8 Rev A.0.10 — preliminary power distribution and fine-pitch review
Engineering draft, 2026-12-18. **NOT FOR FABRICATION OR ENERGIZATION.**

## Scope and validated results
- Same 160 x 100 mm, 1.6 mm, two-layer FR-4 carrier; nominal 1 oz copper remains provisional. 226 schematic footprints + four mounting holes; 802 unique schematic pin identities checked against newly exported XML. No architecture, component MPN, DigiKey catalogue reference, or net assignments changed.
- Native KiCad 10 board now has 2,223 track segments, 59 vias, 1,748.48 mm total segment length and no zones. These are first-pass copper paths, not finalized hand-optimized routes.
- KiCad 10.0.8 schematic ERC: 0 reported violations; PCB DRC: 0 reported copper/physical violations, 0 schematic parity issues, **406 unconnected items** (194 GND). The DRC report separates unrouted items from other violations; the design is emphatically not DRC-complete. Existing project ignored checks are listed by KiCad; no new exclusions or global clearance relaxation.
- Seventeen explicitly selected rail/switching nets have no unconnected items in KiCad's report: VIN_RAW, VIN_FUSED, +5V_SYS, +3V3_DIG, +3V3_AUDIO, TANG_5V, PICO_VSYS, NANO_3V3_REF, PICO_3V3_REF, EXP_5V, EXP_3V3, BUCK_SW, BUCK_BST and the four switched USB VBUS nets. This is connectivity, not current or functional qualification.
- C6/C63 moved and reoriented to shorten the buck input supply/return near U2; C4 moved to allow eFuse output escape. No module or connector movement. C4/C63 reference text hidden to avoid silkscreen overlap. The new placement has no courtyard/reservation collision. C6 input bypass 3.7–4 mm class; short top-layer ground link, verified in routing log.
- Part of the eFuse configuration routing was added, but U1 OVLO, PG, DVDT, ILIM and local GND connections remain open (A10_Unrouted_Attempts.csv). Ground plane, high-speed pairs, USB hub oscillator/straps/control, digital buses, all remaining signal routing, power integrity, and enclosure still pending.
- A10_Net_Routing_Status.csv and A10_DRC.json are authoritative for actual selected-net and remaining connection status; A10_Routing_Log.csv is a routing-attempt history and not a substitute for electrical connectivity checks.

## TI fine-pitch copper land review
| Device references | TI drawing | A.0.9 stock footprint | A.0.10 correction |
|---|---|---|---|
| D4–D7; D10–D20 | DRL0005A, 4220753/E, Nov 2024 | 0.675 × 0.35 mm copper, 1.425 mm row span | 0.67 × 0.30 mm, 1.48 mm row span, 0.5 mm pitch, R0.05, 0.025 mm mask expansion |
| U5, U6 | DCU0008A, 4225266/A, Sep 2014 | 1.25 × 0.35 mm copper, 2.8 mm row span | 0.85 × 0.30 mm, 3.10 mm row span, 0.5 mm pitch, R0.05, 0.025 mm mask expansion |
| U1 | RPW0010A, 4225183/A, Aug 2019 | Project-local provisional review geometry | **Unchanged**; still requires dimensional, stencil and thermal confirmation; not a certified TI footprint |

Manufacturer references:
- TI TPD2E2U06 Rev C, DRL0005A land drawing: https://www.ti.com/lit/ds/symlink/tpd2e2u06.pdf
- TI TXU0202 Rev A, DCU0008A land and stencil drawings: https://www.ti.com/lit/ds/symlink/txu0202.pdf
- TI TPS25947 Rev C, RPW0010A: https://www.ti.com/lit/ds/symlink/tps25947.pdf
- JLCPCB fabrication capabilities: https://jlcpcb.com/capabilities/Capabilities
- Elecrow fabrication capabilities: https://www.elecrow.com/pcb-manufacturing.html and https://www.elecrow.com/pcb-copper-weight

Local footprints retain KiCad stock outline/courtyard and model associations but replace copper land dimensions according to TI drawings. Original KiCad library attribution: KiCad Libraries, https://gitlab.com/kicad/libraries/kicad-footprints, CC BY-SA 4.0 with KiCad library exception. A.0.10 local footprint modifications under the same license. Review courtyard, mask opening, paste aperture, stencil, rotation, solderability and selected process at release. The U1 review candidate attribution/license remains in Footprint_Review_Notes.md.

**Design rule rationale:** the manufacturer-recommended 0.5 mm pitch / 0.30 mm land yields 0.20 mm nominal gap; U1 candidate also has 0.20 mm gap. JLCPCB's nominal 1-oz two-layer minimum 0.10 mm track/space and Elecrow's 6-mil baseline give a provisional margin; actual pad/mask constraints still require selected process confirmation. The custom rule applies 0.20 mm only between pads of the same specifically enumerated component D4–D7, D10–D20, U5/U6/U1. Default signal/track/other copper spacing remains 0.25 mm, project absolute minimum 0.16 mm unchanged. No general fine-pitch trace exception. All A09 61 placement clearance errors were resolved by corrected lands and this scoped rule, not by ignoring errors.

## Power topology and open electrical/thermal checks
- DC input and fuse clips: 2.5 mm copper; fused feed to eFuse has 1.5 mm bottom route, two nearby through-vias and narrow central-pad escapes. Output branches: nominal 1.5 mm from eFuse output bypass to bulk, 2.0 mm eastward 5 V spine, 1.5 mm USB shared spine. Per-port switched VBUS routes usually 0.65–0.80 mm. Tang module branch nominal 1.2 mm, Pico branch 1 mm. Verify exact series bottlenecks from routing log, not nominal widths alone.
- Buck SW and bootstrap now connected, input bypass moved closer. Hub rail decouplers connected with short separate leads rather than chaining the entire rail through thin QFN leads. The digital/audio supplies and module-reference rails are separate.
- Approximate ideal 20 C copper-only resistance (35 um, resistivity 1.72e-8 ohm*m) of a 100 mm × 2 mm trace is 24.6 mΩ; at 3 A that is about 74 mV drop and 0.22 W loss. This does not account for eFuse on-resistance, fuses, vias, switches, neck-downs, temperature or return copper. It is not a current-rating claim. The 1.5 mm USB spine steps down in load along its length, but VBUS drop from PSU through the complete path needs calculation and prototype measurement.
- U1 0.18 mm escape and narrower-than-trunk fanout, provisional candidate land and paste geometry, C3-to-C2 via path and copper heat spreading are **release blockers**. Add/review power copper area and via arrays with the selected PCB stack-up, verify worst-case temperature rise/voltage drop and eFuse thermal derating, and adapt routing/placement as necessary. C1 input bypass position and buck feedback routing deserve another close placement review. Some power routes currently use bottom-layer crossings; reroute conflicts to preserve USB ground return and the future continuous bottom plane.
- Prior 3 A estimated normal-use limit applies; 4 A adapter capacity is not simultaneous 4 A guaranteed board load. Final bring-up must be current-limited and validated with a meter/oscilloscope; do not connect energized hardware using this incomplete PCB.
- U4 SQFN land/stencil and EP grounding still need exact Microchip drawing review. No USB impedance or differential length matching has been performed. No final supplier stock check, fabrication outputs, or Gerbers.

## Reproducibility
Open the native project. For read-only validation run /usr/bin/python3 tools/verify_a10.py (KiCad pcbnew API), and rerun KiCad CLI ERC/DRC with schematic parity. The A09 files are historical reports, not the current board. The routing script is a recorded development method: only run on a clean A09-derived board with corrected footprint definitions and no tracks, after compiling tools/grid_route.cpp with g++ -O3 -shared -fPIC -o /tmp/ahn8grid.so. Do not execute it against this already-routed board. Routing uses geometric grid search with subsequent native KiCad DRC, not a substitute for design review or production router.
