import json
from pathlib import Path
p=Path(__file__).parent
files=sorted([*p.glob("*.c"),*p.glob("*.h"),*p.glob("*.asm")])
(p/"spacechicken.a8proj").write_text(json.dumps({"sources":[{"name":f.name,"text":f.read_text()} for f in files],"format":"AHN8-PROJECT-1"},indent=2))
