"""Generate a launcher-specific version without modifying the standalone game."""
from pathlib import Path
root=Path(__file__).resolve().parents[1]
src=(root/'examples/aster-trail.c').read_text()
needle='jump=(uint8_t)((pad&17)||(high&1)); start=(uint8_t)(pad&8);'
assert src.count(needle)==1
# Tab is pad Select. Returning main takes the --app startup's resident reboot route.
out=src.replace(needle,'if(pad&4)return 0; /* Launcher: Select/Tab exits. */\n        '+needle)
# Player selecting game via Start/A may have held button from launcher; existing title logic handles it.
(root/'examples/aster-trail-app.c').write_text('// Generated from aster-trail.c; launcher exit on Select/Tab.\n'+out)
