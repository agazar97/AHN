"""Translate only the combinational Verilog subset used by the F0973 tests.
Two-state, fixed-width, unsigned; does not implement full Verilog."""
import re
from pathlib import Path
import tempfile, subprocess
ROOT=Path(__file__).resolve().parents[1]
def clean(s):return re.sub(r'//[^\n]*','',s)
class Parser:
 def __init__(self,src):
  self.t=re.findall(r"\d+'[bhd][0-9a-fA-F]+|\d+|[A-Za-z_]\w*|<<|>>|<=|>=|==|!=|&&|\|\||[^\s]",clean(src))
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
   assert n not in self.w;self.w[n]=w;self.fields.append(f'unsigned {n}=0;')
   if self.accept('='):
    v,vw=self.expr()
    if kind=='localparam': self.fields[-1]=f'static constexpr unsigned {n}=({v})&{(1<<w)-1}u;'
    else: self.code.append(f'{n}=({v})&{(1<<w)-1}u;')
   if self.peek()!=',':break
   self.take(',')
   if port and self.peek() in ('input','output'):return
  if not port:self.take(';')
 def primary(self):
  a=self.take()
  if a in ('!','~'):
   s,w=self.primary()
   return (f'(!({s}))',1) if a=='!' else (f'((~({s}))&{(1<<w)-1}u)',w)
  if a=='(':
   s,w=self.expr();self.take(')');return s,w
  if a=='{':
   s,w=self.expr()
   if self.accept('{'):
    # Replication count is a numeric literal.
    n=int(s.removesuffix('u'));v,vw=self.expr();self.take('}');self.take('}')
    return '('+'|'.join(f'(({v})<<{i*vw})' for i in range(n))+')',n*vw
   while self.accept(','):
    b,bw=self.expr();s=f'((({s})<<{bw})|({b}))';w+=bw
   self.take('}');return s,w
  if a[0].isdigit():
   if "'" in a:
    w,lit=a.split("'");return str(int(lit[1:],{'d':10,'h':16,'b':2}[lit[0]]))+'u',int(w)
   return a+'u',32
  assert a in self.w,a
  s=a;w=self.w[a]
  if self.accept('['):
   hi=int(self.take());lo=int(self.take()) if self.accept(':') else hi;self.take(']')
   w=hi-lo+1;s=f'(({s}>>{lo})&{(1<<w)-1}u)'
  return s,w
 def expr(self,low=0):
  s,w=self.primary()
  prec={'||':1,'&&':2,'|':3,'^':4,'&':5,'==':6,'!=':6,'>=':7,'<=':7,'>':7,'<':7,'<<':8,'>>':8,'+':9,'-':9}
  while self.peek() in prec and prec[self.peek()]>=low:
   op=self.take();b,bw=self.expr(prec[op]+1);s=f'(({s}){op}({b}))';w=1 if op in ('||','&&','==','!=','>=','<=','>','<') else w if op in ('<<','>>') else max(w,bw)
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
  return f'{n}=({v})&{(1<<self.w[n])-1}u;'
 def parse(self,name):
  self.take('module');self.take();self.take('(')
  while self.peek()!=')':self.decl(True)
  self.take(')');self.take(';')
  while not self.accept('endmodule'):
   if self.peek() in ('wire','reg','localparam'):self.decl()
   elif self.accept('assign'):
    n=self.take();self.take('=');v,_=self.expr();self.take(';');self.code.append(f'{n}=({v})&{(1<<self.w[n])-1}u;')
   else:
    self.take('always');self.take('@');self.take('*');self.code.append(self.stmt())
  assert self.i==len(self.t)
  return 'struct '+name+'{'+''.join(self.fields)+'void eval(){'+''.join(self.code)+'}};\n'
def apu_slice(text):
 s=clean(text)
 constants=re.findall(r'localparam \[\d+:0\][^;]+;',s)
 names=['env_duration','error_sum','error_carry','error_next','env_advance','amp_step']
 decls=[]
 for name in names:
  m=re.search(r'wire(?: \[\d+:0\])? '+name+r'\s*=[^;]+;',s)
  if m:decls.append(m.group())
 add=re.search(r'wire \[23:0\] add_result=[^;]+;',s).group()
 mux=re.search(r'always @\* begin\s*add_a=0;add_b=0;.*?endcase\s*end',s,re.S).group()
 # Put the combinational assignment after the mux for evaluation order.
 return ('module slice(input wire [5:0] state,input wire [2:0] env_stage,'
 'input wire [16:0] env_error,env_remaining,input wire [15:0] env_rem,env_value,'
 'input wire [9:0] env_units,input wire [7:0] env_q,entry_time,'
 'input wire env_step_carry,input wire [31:0] voice_q,product,ratio_product,'
 'input wire [23:0] increment,input wire [19:0] sum_l,sum_r,input wire [17:0] gain);'
 +''.join(constants+decls)+'reg [23:0] add_a,add_b;'+mux+' '+add+' endmodule')
def step_method(parser,src,state,old=False):
 # Translate the actual nonblocking assignments in the selected DDA blocks.
 # Reads are from the current state; writes are to next, as in RTL.
 s=clean(src)
 if state=='ENV_ADV':
  m=re.search(r'env_remaining<=env_remaining-1\x27b1;(.*?)end\s*end\s*end',s,re.S)
  assert m
  block='env_remaining<=env_remaining-1\x27b1;'+m.group(1)
  block='if(env_stage!=OFF && env_stage!=SUSTAIN && env_remaining!=1)begin '+block+' end'
 else:
  m=re.search(r'\n\s{4}'+state+r':begin\s*(.*?)state<=',s,re.S)
  assert m
  block=m.group(1)
 p=Parser(block+' endmodule');p.w=parser.w
 # convert NB statements into temporary blocking assignments to next values.
 # The statement parser emits exactly one assignment per target, or guards.
 import types
 orig=p.stmt
 def stmt(self):
  if self.peek() in ('begin','if','case'):return orig()
  n=self.take();assert n in self.w
  self.take('<=');v,_=self.expr();self.take(';')
  return f'next.{n}=({v})&{(1<<self.w[n])-1}u;'
 p.stmt=types.MethodType(stmt,p)
 out=[]
 while p.peek()!='endmodule':out.append(p.stmt())
 return 'void '+state.lower()+'_step(){eval();auto next=*this;'+''.join(out)+'*this=next;}'
def main():
 parts=[]
 for name,path in [('Old','sim/apu_reference_f0970.v'),('New','sim/apu_reference_f0973.v')]:
  s=(ROOT/path).read_text();p=Parser(apu_slice(s));generated=p.parse(name)
  assert generated.endswith('};\n')
  methods=step_method(p,s,'ENV_ADV')
  if name=='New':methods+=step_method(p,s,'ENV_WAIT')+step_method(p,s,'LEVEL_MUL')
  parts.append(generated[:-3]+methods+'};\n')
 with tempfile.TemporaryDirectory() as tmp:
  h=Path(tmp)/'apu0973.h';h.write_text(''.join(parts))
  exe=Path(tmp)/'test'
  subprocess.run(['g++','-O3','-std=c++17','-I',tmp,str(ROOT/'sim/apu_subset0973.cpp'),'-o',str(exe)],check=True)
  subprocess.run([str(exe)],check=True)
if __name__=='__main__':main()
