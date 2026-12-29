"""Isolated SPI mapping estimate (not a whole-chip resource result)."""
from pathlib import Path
import tempfile,json,collections,os
from pyosys import libyosys as ys
root=Path(__file__).resolve().parents[1]
for mode in ('-nowidelut',''):
 with tempfile.TemporaryDirectory() as t:
  d=ys.Design();ys.run_pass(f'read_verilog -noautowire "{root}/rtl/ahn8_spi.v"',d)
  ys.run_pass('synth_gowin -top ahn8_spi -noiopads '+mode,d)
  p=Path(t)/'map.json';ys.run_pass(f'write_json "{p}"',d)
  c=collections.Counter(o['type'] for o in json.loads(p.read_text())['modules']['ahn8_spi']['cells'].values())
  print('RESULT',mode or 'wide','LUT',sum(v for k,v in c.items() if k.startswith('LUT')),'ALU',c['ALU'],'FF',sum(v for k,v in c.items() if k.startswith('DFF')),'wide mux',sum(v for k,v in c.items() if k.startswith('MUX2_LUT')),flush=True)
