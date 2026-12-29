"""Cross-check FPGA blocks with identical GW1N mapping settings."""
from pathlib import Path
import tempfile, subprocess, json, collections, os, sys
root=Path(__file__).resolve().parents[1]
os.chdir(root)
print(subprocess.check_output(['yosys','-V'],text=True).strip())
cases={'memory':['psram_engine','mem_cdc'],'video':['f04_video_core','tmds_encoder'],'audio':['apu_f050']}
def audio(text):
 # Match the two dedicated multipliers without synthesizing either in
 # general logic. Keep the product registers and all operand logic.
 pairs=[('increment*ratio','ratio_dsp','increment,ratio',24,8,32),
        ('mul_a*$signed({1\'b0,mul_b})','gain_dsp','mul_a,mul_b',18,16,33)]
 for expr,name,args,a,b,c in pairs:
  assert text.count(expr)==1
  text=text.replace(expr,name+'_q')
  text=text.replace(' reg [31:0] ratio_product;',f''' reg [31:0] ratio_product;
 wire [{c-1}:0] {name}_q;
 {name} mul_{name}({args},{name}_q);''')
  text+=f'\n(* blackbox *) module {name}(input [{a-1}:0] a,input [{b-1}:0] b,output [{c-1}:0] q); endmodule\n'
 return text
for opts in ['-nowidelut','']:
 print('synth_gowin -family gw1n -noiopads',opts)
 print('Module         version    LUT1-4   ALU     FF   RAM16   BSRAM   MUX5-8   DSP stubs')
 with tempfile.TemporaryDirectory() as d:
  for case,modules in cases.items():
   if len(sys.argv)>1 and case not in sys.argv[1:]: continue
   for ver,src in (('F08.0.0','sim/f0800'),('F08.1.0','rtl')):
    wrapper=Path(f'sim/map_{case}.v').read_text() if case!='audio' else ''
    if src!='rtl': wrapper=wrapper.replace('#(.RAW_LINE(1))','').replace(',.RGB444(1)','')
    body='\n'.join(Path(f'{src}/ahn8_{name}.v').read_text() for name in modules)
    if case=='audio':body=audio(body)+Path('rtl/ahn8_sine_rom.v').read_text()
    w=Path(d)/'map.v'
    w.write_text(body+'\n'+wrapper)
    top='map_'+case if case!='audio' else 'ahn8_apu_f050'
    target=Path(d)/'design.json'
    cmd=f'read_verilog "{w}"; synth_gowin -family gw1n -top {top} -noiopads {opts}; check -assert; write_json "{target}"'
    subprocess.run(['yosys','-q','-p',cmd],check=True)
    cells=collections.Counter(o['type'] for o in json.loads(target.read_text())['modules'][top]['cells'].values())
    def count(*names):return sum(n for k,n in cells.items() if k.startswith(names))
    print(f"{case:14} {ver:9} {count('LUT'):6} {cells['ALU']:5} {count('DFF'):6} {count('RAM16'):7} {count('SP','DP','SDP','pROM'):7} {count('MUX2_LUT'):8} {count('ratio_dsp','gain_dsp'):11}",flush=True)
    if os.getenv('VERBOSE'):print(cells)
