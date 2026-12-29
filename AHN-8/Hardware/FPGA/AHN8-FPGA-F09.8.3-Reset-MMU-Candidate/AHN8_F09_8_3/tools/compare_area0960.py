"""Reproduce standalone APU mapping. Yosys/pyosys; not Gowin P&R."""
from pathlib import Path
from pyosys import libyosys as ys
import collections,json,tempfile
root=Path(__file__).resolve().parents[1]
with tempfile.TemporaryDirectory() as t:
    for mode in ('-nowidelut',''):
        for label,source in (('F09.5.1c',root/'sim/f0951c/ahn8_apu_f050.v'),('F09.6.0',root/'rtl/ahn8_apu_f050.v')):
            d=ys.Design()
            ys.run_pass(f'read_verilog "{source}" "{root/"rtl/ahn8_sine_rom.v"}"',d)
            ys.run_pass('synth_gowin -top ahn8_apu_f050 -noiopads '+mode,d)
            dest=Path(t)/'out.json'
            ys.run_pass(f'write_json "{dest}"',d)
            module=json.loads(dest.read_text())['modules']['ahn8_apu_f050']
            c=collections.Counter(o['type'] for o in module['cells'].values())
            print('RESULT',label,mode or 'default','LUT',sum(v for k,v in c.items() if k.startswith('LUT')),
                  'ALU',c['ALU'],'FF',sum(v for k,v in c.items() if k.startswith('DFF')),
                  'MUX',sum(v for k,v in c.items() if k.startswith('MUX2_LUT')),
                  'BSRAM',c['SPX9'],'MULT18X18',c['MULT18X18'],'MULT9X9',c['MULT9X9'],flush=True)
