import json
from pathlib import Path
p=Path(__file__).parent
files=sorted([*p.glob('*.c'),*p.glob('*.h'),*p.glob('*.asm')])
(p/'commander.a8proj').write_text(json.dumps({'sources':[{'name':f.name,'text':f.read_text()} for f in files],'format':'AHN8-PROJECT-1','buildTarget':2,'optimization':4},indent=2))
