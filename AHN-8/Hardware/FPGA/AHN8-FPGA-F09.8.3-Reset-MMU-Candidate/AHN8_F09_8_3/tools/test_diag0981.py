#!/usr/bin/env python3
"""Instruction-level execution of actual ROM bytes. Peripheral models are
transaction-level fixtures, not RTL, physical timing, or board validation."""
from assemble_diag0981 import ROOT,OPS,FMT
from pathlib import Path
ROM=(ROOT/'demo/diagnostic-rom.bin').read_bytes().ljust(4096,b'\0')
SYM={n:int(v,16) for n,v in (line.split(' = ') for line in (ROOT/'demo/diagnostic-rom.sym').read_text().splitlines())}
OP={v:k for k,v in OPS.items()}
class Machine:
 def __init__(self,fixtures=False,corrupt=False,timer_fail=False,sd_fail=False):
  self.fixtures=fixtures;self.corrupt=corrupt;self.timer_fail=timer_fail;self.sd_fail=sd_fail
  self.mem=bytearray(65536);self.banks=bytearray(128*4096);self.vram=bytearray(65536);self.pal=bytearray(512)
  self.r=[0]*8;self.sp=0xe000;self.pc=int.from_bytes(ROM[:2],'little');self.f=0
  self.bank=0;self.overlay=0;self.vp=0;self.pp=0;self.reg={};self.led=0;self.sd_cmd=[];self.sd_status=0;self.sd_error=0
  self.spi_status=0;self.uart_status=0;self.timer=0;self.expired=False;self.irq_n=0
  self.i2c=0;self.i2c_bits=[];self.i2c_started=False;self.i2c_addresses=[]
  self.steps=0
 def read(self,a):
  a&=65535
  if a<4096:return ROM[a]
  if a<0x8000:return (self.mem[a]^(1 if self.corrupt and a==0x1234 else 0)) if self.overlay else 0
  if a<0xe000:return self.mem[a]
  if a<0xf000:return self.banks[self.bank*4096+a-0xe000] if self.bank<128 else 255
  if a==0xf000:return self.bank
  if a==0xf001:return self.overlay
  if a==0xf002:return 128
  if a==0xf003:return 0
  if a==0xf104:return self.vp&255
  if a==0xf105:return self.vp>>8
  if a==0xf106:
   v=self.vram[self.vp];self.vp=(self.vp+1)&65535;return v
  if a==0xf386:return 1 if self.expired and self.reg.get(0xf382,0)&2 else 255
  if a==0xf501:return self.sd_status
  if a==0xf503:return self.sd_error
  if 0xf600<=a<=0xf7ff:return self.mem[a]
  if a==0xf800:return self.reg.get(0xf801,0)&self.reg.get(0xf802,0)
  if a==0xf901:return self.spi_status
  if a==0xf905:return 0xa5 if self.fixtures else 255
  if a==0xfb01:return self.uart_status
  if a==0xfb05:
   self.uart_status&=~2;return 0xa5 if self.fixtures else 0
  if a==0xfa09:
   v=(~self.i2c)&3
   if self.fixtures and len(self.i2c_bits)==9 and self.i2c_started:v&=~1
   return v
  if a==0xf401:return 0x30 if self.fixtures else 0x10
  if a==0xf203:return 1 if self.reg.get(0xf213)==3 else 0
  return self.reg.get(a,255)
 def write(self,a,v):
  a&=65535;v&=255
  if 0x1000<=a<0x8000 and self.overlay or 0x8000<=a<0xe000 or 0xf600<=a<=0xf7ff:self.mem[a]=v
  elif 0xe000<=a<0xf000 and self.bank<128:self.banks[self.bank*4096+a-0xe000]=v
  elif a==0xf000:self.bank=v
  elif a==0xf001:self.overlay=v&1
  elif a==0xf104:self.vp=(self.vp&0xff00)|v
  elif a==0xf105:self.vp=(self.vp&255)|(v<<8)
  elif a==0xf106:self.vram[self.vp]=v;self.vp=(self.vp+1)&65535
  elif a==0xf110:self.pp=(self.pp&256)|v
  elif a==0xf111:self.pp=(self.pp&255)|((v&1)<<8)
  elif a==0xf112:self.pal[self.pp]=v;self.pp=(self.pp+1)&511
  elif a==0xf300:
   if v&1:self.timer=100
   else:self.timer=0
  elif a==0xf306:
   if v&1:self.expired=False
  elif a==0xf500:
   assert v in [1,2],f'unsafe SD command {v}';self.sd_cmd.append(v)
   if v==2:assert all(self.reg.get(k)==0 for k in range(0xf504,0xf508))
   self.sd_status=6 if self.fixtures and not (v==2 and self.sd_fail) else 12
   self.sd_error=0 if self.sd_status==6 else 2
  elif a==0xf904:
   assert self.reg.get(0xf900)==1 and v==165;self.spi_status=2
  elif a==0xfb04:
   assert self.reg.get(0xfb00)==1 and v==165;self.uart_status=10 if self.fixtures else 8
  elif a==0xfa08:
   old=self.i2c;self.i2c=v&3
   if old==0 and v==1:self.i2c_started=True;self.i2c_bits=[]
   if old&2 and not v&2 and self.i2c_started:
    self.i2c_bits.append(0 if v&1 else 1)
    if len(self.i2c_bits)==8:self.i2c_addresses.append(sum(b<<(7-i) for i,b in enumerate(self.i2c_bits)))
   if old==1 and v==0:self.i2c_started=False
  elif a==0xff00:self.led=v
  self.reg[a]=v
 def pair(self,p):return self.r[p*2]|self.r[p*2+1]<<8
 def setpair(self,p,v):self.r[p*2]=v&255;self.r[p*2+1]=(v>>8)&255
 def push(self,v):self.sp=(self.sp-1)&65535;self.write(self.sp,v)
 def pop(self):v=self.read(self.sp);self.sp=(self.sp+1)&65535;return v
 def push16(self,v):self.push(v>>8);self.push(v)
 def pop16(self):return self.pop()|self.pop()<<8
 def fetch(self):assert self.pc<4096,hex(self.pc);v=ROM[self.pc];self.pc+=1;return v
 def flags(self,v,c=0,o=0,w=8):self.f=(self.f&16)|int(v==0)|(int(bool(c))<<1)|(int(bool(v&(1<<(w-1))))<<2)|(int(bool(o))<<3)
 def step(self):
  self.steps+=1
  if self.timer:
   self.timer-=1
   if not self.timer and not self.timer_fail:self.expired=True
  if self.f&16 and self.expired and self.reg.get(0xf382,0)&2:
   self.push16(self.pc);self.push(self.f);self.f&=15;self.pc=int.from_bytes(ROM[4:6],'little');self.irq_n+=1
  pc=self.pc;op=OP[self.fetch()];fmt=FMT[op];assert fmt&2048
  sel=self.fetch() if fmt&1024 else 0;assert not sel&(fmt&255)
  sz=(fmt>>8)&3;imm=sum(self.fetch()<<(8*i) for i in range(sz));off=imm-256 if imm&128 else imm
  r=sel>>5;s=(sel>>2)&7;p=sel>>6;q=(sel>>4)&3
  w=16 if op.endswith('16') else 8;mask=(1<<w)-1;sign=1<<(w-1)
  x=self.pair(p) if w==16 else self.r[r];y=self.pair(q) if w==16 else self.r[s]
  def put(v):
   if w==16:self.setpair(p,v)
   else:self.r[r]=v&255
  if op in ('LDI','LDI16'):put(imm)
  elif op in ('MOV','MOV16'):put(y)
  elif op in ('LD','ST','LDX','STX'):
   a=imm if op in ('LD','ST') else self.pair((sel>>3)&3)
   if op.startswith('LD'):put(self.read(a))
   else:self.write(a,x)
  elif op in ('ADD','ADDI','CMP','CMP16','INC','DEC','INC16','DEC16'):
   unary=op.startswith(('INC','DEC'));sub=op.startswith(('CMP','DEC'));y=1 if unary else imm if op=='ADDI' else y
   val=x-y if sub else x+y;v=val&mask
   c=(self.f&2) if unary else val<0 if sub else val>mask
   o=((x^y if sub else ~(x^y))&(x^v)&sign)
   self.flags(v,c,o,w)
   if not op.startswith('CMP'):put(v)
  elif op in ('AND','ANDI','OR','ORI','XOR','XORI','TEST','SHL'):
   if op.endswith('I'):y=imm
   v=(x&y if op in ('AND','ANDI','TEST') else x|y if op.startswith('OR') else x^y if op.startswith('XOR') else x<<1)&255
   self.flags(v,x&128 if op=='SHL' else 0)
   if op!='TEST':put(v)
  elif op=='SETSP':self.sp=imm
  elif op=='JMP':self.pc=imm
  elif op=='CALL':self.push16(self.pc);self.pc=imm
  elif op=='RET':self.pc=self.pop16()
  elif op=='RETI':self.f=self.pop();self.pc=self.pop16()
  elif op=='PUSH':self.push(x)
  elif op=='POP':put(self.pop())
  elif op=='PUSH16':self.push16(x)
  elif op=='POP16':put(self.pop16())
  elif op=='DI':self.f&=15
  elif op=='EI':self.f|=16
  elif op in ('JR','BEQ','BNE','BCC','BCS','BVC'):
   take={'JR':True,'BEQ':bool(self.f&1),'BNE':not self.f&1,'BCC':not self.f&2,'BCS':bool(self.f&2),'BVC':not self.f&8}[op]
   if take:self.pc+=off
  else:raise AssertionError((hex(pc),op))
 def screen(self,row):return ''.join(chr(self.vram[0xd600+row*128+i*2]) for i in range(40))
 def run(self,expected,label):
  while self.pc!=SYM['idle'] and self.steps<3000000:self.step()
  assert self.pc==SYM['idle'],(hex(self.pc),self.steps)
  status=list(self.mem[0x8000:0x800e]);assert status==expected,(label,status,expected)
  expected_led=0x15 if 3 in status else 0x2a if 2 in status else 0x2b
  assert self.sp==0xe000 and self.bank==0 and self.overlay==0 and not self.f&16
  assert self.led==self.mem[0x801f]==expected_led
  assert self.reg[0xf802]==self.i2c==self.reg[0xf200]==self.reg[0xf382]==0
  assert self.sd_cmd==([1,2] if self.fixtures else [1])
  assert self.i2c_addresses==[0xd0,0xa0],self.i2c_addresses
  assert self.irq_n==(0 if self.timer_fail else 1)
  for i,s in enumerate(status):
   word={1:'PASS',2:'CHECK',3:'FAIL'}[s]
   assert self.screen(i+5)[27:27+len(word)]==word,(i,self.screen(i+5))
   assert self.vram[0xd600+(i+5)*128+55]==s*2
  assert 'AHN-8 SYSTEM DIAGNOSTICS' in self.screen(1)
  print(f'PASS {label}: {self.steps} instructions, LED {self.led:02X}, {status}')
  if label=='no fixtures':
   for i in range(24):print(self.screen(i))
if __name__=='__main__':
 bare=[1,1,1,1,1,1,1,2,1,2,2,2,2,1]
 Machine().run(bare,'no fixtures')
 Machine(fixtures=True).run([1]*14,'all fixtures')
 bad=bare.copy();bad[1]=3;Machine(corrupt=True).run(bad,'local RAM corruption')
 bad=bare.copy();bad[5]=3;Machine(timer_fail=True).run(bad,'timer IRQ timeout')
 bad=[1]*14;bad[7]=3;Machine(fixtures=True,sd_fail=True).run(bad,'SD read error')
