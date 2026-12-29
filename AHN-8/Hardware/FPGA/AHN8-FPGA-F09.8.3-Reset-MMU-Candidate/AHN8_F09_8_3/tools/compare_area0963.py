"""Map the extracted expansion register block and address decoder only."""
from pathlib import Path
import tempfile,json,collections,re
from pyosys import libyosys as ys
root=Path(__file__).resolve().parents[1]
src=(root/'rtl/ahn8_mmu.v').read_text()
body=src.split('generate if(ENABLE_EXT_IO)begin: expansion_io\n',1)[1].split(' end else begin: no_expansion_io',1)[0]
cond=re.search(r'else if\(ENABLE_EXT_IO&&(.+?)\)begin region<=EXT_IO;',src)[1]
with tempfile.TemporaryDirectory() as t:
 path=Path(t)/'ext_io_probe.v'
 path.write_text('''module ext_io_probe(
 input clk,rst,cold_start,local_commit,write_latched,
 input [3:0] region,input [15:0] addr,req_addr,input [7:0] wdata,gpio_in,
 input [1:0] i2c_in, output [7:0] gpio_out,gpio_oe,ext_io_rdata,
 output [1:0] i2c_low,output selected);
 localparam [3:0] EXT_IO=12;
 assign selected='''+cond+';\n'+body+'\nendmodule\n')
 d=ys.Design();ys.run_pass(f'read_verilog -noautowire "{path}"',d)
 ys.run_pass('synth_gowin -top ext_io_probe -noiopads -nowidelut',d)
 out=Path(t)/'out.json';ys.run_pass(f'write_json "{out}"',d)
 c=collections.Counter(o['type'] for o in json.loads(out.read_text())['modules']['ext_io_probe']['cells'].values())
 print('ISOLATED BLOCK ESTIMATE',dict(c),flush=True)
 print('LUT',sum(v for k,v in c.items() if k.startswith('LUT')),'FF',sum(v for k,v in c.items() if k.startswith('DFF')),flush=True)
