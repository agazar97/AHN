"""Reproduce the isolated Yosys mapping comparison. Requires pyosys.
Usage: python tools/compare_area0950a.py /path/to/AHN8_F09_5_0
Runs standalone synth_gowin -nowidelut; not a Gowin PnR count.
"""
from pathlib import Path
import tempfile, sys, json, collections, subprocess
from pyosys import libyosys as ys
def measure(folder, unit, dest):
    d=ys.Design()
    files=[folder/'rtl'/f'ahn8_{unit}.v']
    if unit=='cpu': files.append(folder/'rtl'/'ahn8_alu.v')
    ys.run_pass('read_verilog '+' '.join(str(f) for f in files),d)
    ys.run_pass(f'synth_gowin -top ahn8_{unit} -nowidelut',d)
    ys.run_pass(f'write_json {dest}',d)
    c=collections.Counter(cell['type'] for cell in json.loads(dest.read_text())['modules'][f'ahn8_{unit}']['cells'].values())
    return sum(v for k,v in c.items() if k.startswith('LUT')),c['ALU'],sum(v for k,v in c.items() if k.startswith('DFF'))
if __name__=='__main__':
    old=Path(sys.argv[1]).resolve();new=Path(__file__).resolve().parents[1]
    result=[]
    with tempfile.TemporaryDirectory() as tmp:
        for folder,label in [(old,'F09.5.0'),(new,'F09.5.0a')]:
            for unit in ('cpu','debug_uart'):
                result.append((label,unit,*measure(folder,unit,Path(tmp)/'map.json')))
    print('Version, module, LUT, ALU, DFF')
    for row in result: print(*row,sep=', ')
