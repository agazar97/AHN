"""Translate only the combinational Verilog subset used by the F0977 tests.
Two-state, fixed-width, unsigned; does not implement full Verilog."""
import re
from pathlib import Path
import tempfile, subprocess
ROOT=Path(__file__).resolve().parents[1]
def clean(s):return re.sub(r'//[^\n]*','',s)
class Parser:
 def __init__(self,src):
  self.t=re.findall(r"\d+'[bhd][0-9a-fA-F]+|\d+|[A-Za-z_]\w*|<=|>=|==|!=|&&|\|\||[^\s]",clean(src))
  self.i=0;self.w={};self.fields=[];self.code=[]
 def peek(self):return self.t[self.i]
 def take(self,x=None):
  a=self.peek();self.i+=1
  if x is not None:assert a==x,(a,x,self.i,self.t[self.i-5:self.i+5])
  return a
 def accept(self,x):
  if self.peek()==x:self.take();return True
  return False
 def width(self):
  if not self.accept('['):return 1
  hi=int(self.take());self.take(':');lo=int(self.take());self.take(']');assert lo==0
  return hi+1
 def decl(self,port=False):
  if port:self.take()
  kind=self.take();assert kind in ('wire','reg','localparam')
  w=self.width()
  while True:
   n=self.take();assert re.fullmatch(r'\w+',n)
   assert n not in self.w;self.w[n]=w;self.fields.append(f'uint64_t {n}=0;')
   if self.accept('='):
    v,vw=self.expr();assert n not in ("dsp_a","dsp_b") or w==vw==54,(n,w,vw);self.code.append(f'{n}=({v})&{(1<<w)-1}ull;')
   if self.peek()!=',':break
   self.take(',')
   if port and self.peek() in ('input','output'):return
  if not port:self.take(';')
 def primary(self):
  a=self.take()
  if a in ('!','~'):
   s,w=self.primary()
   return (f'(!({s}))',1) if a=='!' else (f'((~({s}))&{(1<<w)-1}ull)',w)
  if a=='(':
   s,w=self.expr();self.take(')');return s,w
  if a=='{':
   s,w=self.expr()
   if self.accept('{'):
    # Replication count is a numeric literal.
    n=int(s.removesuffix('ull'));v,vw=self.expr();self.take('}');self.take('}')
    return '('+'|'.join(f'(({v})<<{i*vw})' for i in range(n))+')',n*vw
   while self.accept(','):
    b,bw=self.expr();s=f'((({s})<<{bw})|({b}))';w+=bw
   self.take('}');return s,w
  if a[0].isdigit():
   if "'" in a:
    w,lit=a.split("'");return str(int(lit[1:],{'d':10,'h':16,'b':2}[lit[0]]))+'ull',int(w)
   return a+'ull',32
  assert a in self.w,a
  s=a;w=self.w[a]
  if self.accept('['):
   hi=int(self.take());lo=int(self.take()) if self.accept(':') else hi;self.take(']')
   w=hi-lo+1;s=f'(({s}>>{lo})&{(1<<w)-1}ull)'
  return s,w
 def expr(self,low=0):
  s,w=self.primary()
  prec={'||':1,'&&':2,'|':3,'^':4,'&':5,'==':6,'!=':6,'>=':7,'<=':7,'>':7,'<':7,'+':8,'-':8}
  while self.peek() in prec and prec[self.peek()]>=low:
   op=self.take();b,bw=self.expr(prec[op]+1);s=f'(({s}){op}({b}))';w=1 if op in ('||','&&','==','!=','>=','<=','>','<') else max(w,bw)
  if low==0 and self.accept('?'):
   yes,yw=self.expr();self.take(':');no,nw=self.expr();s=f'(({s})?({yes}):({no}))';w=max(yw,nw)
  return s,w
 def stmt(self):
  if self.accept('begin'):
   out=[]
   while not self.accept('end'):out.append(self.stmt())
   return '{'+''.join(out)+'}'
  if self.accept('if'):
   self.take('(');c,_=self.expr();self.take(')');s=f'if({c})'+'{'+self.stmt()+'}'
   if self.accept('else'):s+='else {'+self.stmt()+'}'
   return s
  if self.accept('case'):
   self.take('(');c,_=self.expr();self.take(')');s=f'switch({c}){{'
   while not self.accept('endcase'):
    if self.accept('default'):s+='default:'
    else:
     s+='case '+self.expr()[0]+':'
     while self.accept(','):s+='case '+self.expr()[0]+':'
    self.take(':');s+='{'+self.stmt()+'}break;'
   return s+'}'
  n=self.take();assert n in self.w,n
  self.take('=');v,_=self.expr();self.take(';')
  return f'{n}=({v})&{(1<<self.w[n])-1}ull;'
 def parse(self,name):
  self.take('module');self.take();self.take('(')
  while self.peek()!=')':self.decl(True)
  self.take(')');self.take(';')
  while not self.accept('endmodule'):
   if self.peek() in ('wire','reg','localparam'):self.decl()
   elif self.accept('assign'):
    n=self.take();self.take('=');v,_=self.expr();self.take(';');self.code.append(f'{n}=({v})&{(1<<self.w[n])-1}ull;')
   else:
    self.take('always');self.take('@');self.take('*');self.code.append(self.stmt())
  assert self.i==len(self.t)
  return 'struct '+name+'{'+''.join(self.fields)+'void eval(){'+''.join(self.code)+'}};\n'

def module(s,name):
 m=re.search(r'\bmodule '+name+r'\(.*?\bendmodule',s,re.S)
 assert m,name
 return m.group()
def packed_model(s,inst):
 # Replace only the explicitly wired ALU54D add wrapper with its documented
 # combinational arithmetic model; all concat, slices, flags, muxes translated.
 old='wire [53:0] dsp_y;'
 call=f'ahn8_timer_dsp_add54 {inst}(.a(dsp_a),.b(dsp_b),.y(dsp_y));'
 assert s.count(old)==s.count(call)==1
 return s.replace(old,'wire [53:0] dsp_y=dsp_a+dsp_b;').replace(call,'')

def main():
 t=(ROOT/'rtl/ahn8_timer_pic.v').read_text()
 ref=(ROOT/'sim/timer_pic_reference_f0976.v').read_text()
 cpu=(ROOT/'rtl/ahn8_alu.v').read_text()
 assert module(t,'ahn8_timer_dsp_add54')==module(cpu,'ahn8_cpu_dsp_add54').replace('ahn8_cpu_dsp_add54','ahn8_timer_dsp_add54',1)
 # Verify exact original parent module after reverting the six arithmetic
 # consumers and removing their new wires/instances. No state logic changed.
 old=module(ref,'timer_pic_reference_f0976').replace('module timer_pic_reference_f0976(', 'module ahn8_timer_pic(',1)
 rev=module(t,'ahn8_timer_pic')
 rev=re.sub(r' // F09.7.7: independent, free-running.*?\.millis_next\(millis_incremented\)\);\n','',rev,flags=re.S)
 rev=re.sub(r' // F09.7.7: independent countdown.*?\.visible_next\(visible_decremented\)\);\n','',rev,flags=re.S)
 rev=rev.replace('period_minus_one(next_scale) : phase_decremented;', "period_minus_one(next_scale) : live_phase[slot]-14'd1;")
 rev=rev.replace('wire [15:0] next_count=load_word ? reload[slot] : count_decremented;', "wire [15:0] next_count=load_word ? reload[slot] :\n             live_count[slot] - {15'b0,phase_zero[slot] && !count_zero[slot]};")
 rev=rev.replace('visible_decremented;', "live_count[selected]-{15'b0,pending[selected] && phase_zero[selected] && !count_zero[selected]};")
 for n in ('millis','ms','us'):
  lhs={'millis':'millis','ms':'ms_phase','us':'us_div'}[n]
  rev=rev.replace(lhs+'<='+n+'_incremented',lhs+'<='+lhs+"+1'b1")
 assert rev==old,'Parent state logic differs after reverting arithmetic'
 for fragment in ['.phase(live_phase[slot]),.count(live_count[slot]),.visible(live_count[selected])',
 '.decrement_count(phase_zero[slot] && !count_zero[slot])',
 '.decrement_visible(pending[selected] && phase_zero[selected] && !count_zero[selected])',
 '.phase_next(phase_decremented),.count_next(count_decremented),.visible_next(visible_decremented)',
 '.us_div(us_div),.ms_phase(ms_phase),.millis(millis)',
 '.us_next(us_incremented),.ms_next(ms_incremented),.millis_next(millis_incremented)']:
  assert fragment in t,fragment
 # Use the hardware branch, not the optional four-state simulation model.
 c=module(t,'ahn8_timer_countdown_dsp')
 c=re.sub(r'`ifdef AHN8_TIMER_LANE_SIM.*?`else\n','',c,flags=re.S).replace('`endif','')
 parts=[Parser(packed_model(c,'countdown_dsp')).parse('Countdown'),
        Parser(packed_model(module(t,'ahn8_timer_timebase_dsp'),'timebase_dsp')).parse('Timebase')]
 print('PASS exact CPU DSP configuration and timer parent control/wiring check',flush=True)
 with tempfile.TemporaryDirectory() as tmp:
  h=Path(tmp)/'timer_dsp0977.h';h.write_text(''.join(parts))
  exe=Path(tmp)/'test'
  subprocess.run(['g++','-O3','-std=c++17','-I',tmp,str(ROOT/'sim/timer_dsp0977.cpp'),'-o',str(exe)],check=True)
  subprocess.run([str(exe)],check=True)
if __name__=='__main__':main()
