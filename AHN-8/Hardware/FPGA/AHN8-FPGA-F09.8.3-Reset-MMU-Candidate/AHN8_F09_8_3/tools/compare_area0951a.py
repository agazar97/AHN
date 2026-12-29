"""Reproduce the two local standalone flattened memory mappings.
Requires pyosys. No vendor PHY or full-chip placement included.
Usage: python tools/compare_area0951a.py /path/to/AHN8_F09_5_0a
"""
from pyosys import libyosys as ys
from pathlib import Path
import tempfile,sys,json,collections
new=Path(__file__).resolve().parents[1]
old=Path(sys.argv[1]).resolve()
with tempfile.TemporaryDirectory() as t:
    for mode in ('-nowidelut',''):
        for name,folder in [('F09.5.0a',old),('F09.5.1a',new)]:
            d=ys.Design()
            wrapper=folder/'sim'/('map_memory_direct.v' if folder==new else 'map_memory.v')
            ys.run_pass(f'read_verilog "{folder}/rtl/ahn8_psram_engine.v" "{folder}/rtl/ahn8_mem_cdc.v" "{wrapper}"',d)
            ys.run_pass('synth_gowin -top map_memory -noiopads '+mode,d)
            dest=Path(t)/'map.json'
            ys.run_pass(f'write_json "{dest}"',d)
            c=collections.Counter(o['type'] for o in json.loads(dest.read_text())['modules']['map_memory']['cells'].values())
            print(name,mode or 'wide', 'LUT',sum(v for k,v in c.items() if k.startswith('LUT')), 'ALU',c['ALU'],'FF',sum(v for k,v in c.items() if k.startswith('DFF')), 'MUX',sum(v for k,v in c.items() if k.startswith('MUX2_LUT')),flush=True)
