# Placement reproducibility tools (optional)
The already-built KiCad PCB is the editable deliverable. These scripts document the generation/verification method. Do not run place_board.py over a board you have modified; it overwrites the board and placement exports. Only rerun using a copy of the complete project and KiCad 10.0.8 with matching stock libraries. The generator assumes Linux /usr/share/kicad/footprints, project-local AHN8_RevA.pretty and KiCad Python bindings.

- /usr/bin/python3 tools/place_board.py — rebuild the placement-only board from the archived A.0.8 XML. It places all footprints, no tracks or zones.
- kicad-cli pcb drc --schematic-parity --format json -o A09_DRC.json AHN-8_RevA.kicad_pcb — native DRC; requires all standard KiCad footprint libraries configured.
- /usr/bin/python3 tools/verify_a09.py — checks the saved board, netlist, module reservations, bounding boxes and DRC. Reports deliberately open DRC errors.
- python tools/make_preview.py — optional map of actual coordinates; requires matplotlib. Preview pad glyphs illustrative, native CAD authoritative.
