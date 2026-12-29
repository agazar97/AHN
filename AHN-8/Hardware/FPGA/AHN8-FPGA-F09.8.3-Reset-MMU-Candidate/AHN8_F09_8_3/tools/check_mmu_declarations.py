"""Guard against the Gowin implicit-net failure in F09.6.2."""
from pathlib import Path
import re
root = Path(__file__).resolve().parents[1]
src = (root / 'rtl/ahn8_mmu.v').read_text()
src = re.sub(r'//[^\n]*|/\*.*?\*/', '', src, flags=re.S)
for name in ('response_available', 'local_commit'):
    first = re.search(r'\b' + name + r'\b', src)
    decl = re.search(r'\bwire\s+[^;]*\b' + name + r'\b[^;]*;', src)
    assert first and decl and decl.start() <= first.start() < decl.end(), name
    assert len(re.findall(r'\bassign\s+' + name + r'\s*=', src)) == 1, name
print('PASS explicit response_available and local_commit declarations precede all uses; one driver each')
