"""Reproduce the two standalone I2S mappings; requires pyosys."""
from pathlib import Path
from pyosys import libyosys as ys
import collections,json,tempfile
root=Path(__file__).resolve().parents[1]
with tempfile.TemporaryDirectory() as t:
    base=Path(t)/'base.v'
    base.write_text((root/'sim/i2s_reference_f0951b.v').read_text().replace('module i2s_reference_f0951b(','module ahn8_i2s_link('))
    for mode in ('-nowidelut',''):
        for label,source in (('F09.5.1b',base),('F09.5.1c',root/'rtl/ahn8_i2s_link.v')):
            d=ys.Design()
            ys.run_pass(f'read_verilog "{source}"',d)
            ys.run_pass('synth_gowin -top ahn8_i2s_link -noiopads '+mode,d)
            dest=Path(t)/'out.json'
            ys.run_pass(f'write_json "{dest}"',d)
            module=json.loads(dest.read_text())['modules']['ahn8_i2s_link']
            c=collections.Counter(o['type'] for o in module['cells'].values())
            print(label,mode or 'default','LUT',sum(v for k,v in c.items() if k.startswith('LUT')),
                  'FF',sum(v for k,v in c.items() if k.startswith('DFF')),
                  'MUX',sum(v for k,v in c.items() if k.startswith('MUX2_LUT')),flush=True)
