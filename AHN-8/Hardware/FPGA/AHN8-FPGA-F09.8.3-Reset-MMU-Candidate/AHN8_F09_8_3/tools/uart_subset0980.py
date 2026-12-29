"""Execute the actual UART leaf's restricted two-state Verilog in C++.
Only unsigned fixed-width expressions, simple branches/cases, whole-register
NBAs and one positive-edge block. Reuse F0977a expression parser. No general
HDL elaboration, X/Z, simulator scheduling, timing, or vendor primitive model.
"""
from pathlib import Path
import tempfile, subprocess, re
from cpu_dsp0977a import Parser, module
ROOT=Path(__file__).resolve().parents[1]
class Seq(Parser):
 def __init__(self,s):
  super().__init__(s); self.seq=False; self.changed=set()
 def stmt(self):
  if self.accept(';'):return ';'
  if self.peek() in ('begin','if','case'):return super().stmt()
  n=self.take();assert n in self.w,n
  self.take('<=' if self.seq else '=')
  v,_=self.expr();self.take(';')
  if self.seq:self.changed.add(n)
  return f'{("next_" if self.seq else "")+n}=({v})&{(1<<self.w[n])-1}ull;'
 def parse(self,name):
  self.take('module');self.take('ahn8_uart');self.take('(')
  while self.peek()!=')':self.decl(True)
  self.take(')');self.take(';');clock_code=None
  while not self.accept('endmodule'):
   if self.peek() in ('wire','reg','localparam'):self.decl()
   elif self.accept('assign'):
    n=self.take();self.take('=');v,_=self.expr();self.take(';')
    self.code.append(f'{n}=({v})&{(1<<self.w[n])-1}ull;')
   else:
    self.take('always');self.take('@')
    if self.accept('*'): self.code.append(self.stmt())
    else:
     assert clock_code is None
     self.take('(');self.take('posedge');self.take('clk');self.take(')')
     self.seq=True;clock_code=self.stmt();self.seq=False
  assert self.i==len(self.t) and clock_code is not None
  regs=sorted(self.changed)
  return ('struct '+name+'{'+''.join(self.fields)+'void comb(){'+''.join(self.code)+'}'
    +'void step(){comb();'+''.join(f'uint64_t next_{r}={r};' for r in regs)
    +clock_code+''.join(f'{r}=next_{r};' for r in regs)+'comb();}'
    +'void eval(){if(clk&&!prev)step();else comb();prev=clk;} bool prev=false;};\n')
def main():
 s=module((ROOT/'rtl/ahn8_uart.v').read_text(),'ahn8_uart')
 s=re.sub(r'\(\* ASYNC_REG="TRUE" \*\)','',s)
 call='ahn8_timer_dsp_add54 baud_math(.a(dsp_a),.b(dsp_b),.y(dsp_y));'
 assert s.count(call)==1 and s.count('wire [53:0] dsp_y;')==1
 s=s.replace(call,'').replace('wire [53:0] dsp_y;','wire [53:0] dsp_y=dsp_a+dsp_b;')
 # Require the production wrapper to use the exact same behavior.
 wrapper=module((ROOT/'rtl/ahn8_timer_pic.v').read_text(),'ahn8_timer_dsp_add54')
 assert wrapper.count('assign y=a+b;')==2
 with tempfile.TemporaryDirectory() as d:
  Path(d,'uart_model.h').write_text('#include <cstdint>\n'+Seq(s).parse('Vahn8_uart'))
  exe=Path(d,'test')
  subprocess.run(['g++','-O3','-std=c++17','-DUART_SUBSET','-I',d,str(ROOT/'sim/uart_check.cpp'),'-o',str(exe)],check=True)
  subprocess.run([str(exe)],check=True)
if __name__=='__main__':main()
