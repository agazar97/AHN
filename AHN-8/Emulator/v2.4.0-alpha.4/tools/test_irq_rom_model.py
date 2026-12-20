"""Instruction-level checks of the assembled BIOS IRQ code, without .NET.
A functional PIC/peripheral stub, not cycle-accurate or an emulator substitute.
"""
from pathlib import Path
from verify_irq_rom import assemble,OPS,ROOT
import random
ROM=(ROOT/'examples/boot-rom.bin').read_bytes()
assert ROM==assemble((ROOT/'examples/boot-rom.asm').read_text())[0]
symbols=assemble((ROOT/'examples/boot-rom.asm').read_text())[1]
BYCODE={v['opcode']:(k,v) for k,v in OPS.items()}
class Machine:
    def __init__(self):
        self.mem=bytearray(65536);self.mem[:4096]=ROM
        self.banks=[bytearray(4096) for _ in range(128)]
        self.bank=19;self.mask=0;self.pending=0;self.enabled=0;self.r=[0]*8
        self.sp=0xe000;self.pc=0x1000;self.flags=31
        self.timerctrl=[0]*4;self.inputctrl=4;self.padctrl=0
        self.mem[0xf001]=1
    @property
    def raw(self):return self.pending&self.enabled
    def read(self,a):
        a&=65535
        if a==0xf000:return self.bank
        if a==0xf382:return self.mask
        if a==0xf383:return 0
        if a==0xf384:return self.raw&self.mask
        if a==0xf386:
            active=self.raw&self.mask
            return (active&-active).bit_length()-1 if active else 255
        if 0xe000<=a<0xf000:return self.banks[self.bank][a-0xe000]
        if a==0xf400:self.pending&=~32;return 0x42
        if 0xf300<=a<=0xf336 and a&15==6:return (self.pending>>(1+(a-0xf300)//16))&1
        return self.mem[a]
    def enable(self,i,on):
        if on:self.enabled|=1<<i
        else:self.enabled&=~(1<<i)
    def write(self,a,v):
        a&=65535;v&=255
        if a<4096:return
        if a==0xf000:self.bank=v;return
        if a==0xf382:self.mask=v;return
        if 0xe000<=a<0xf000:self.banks[self.bank][a-0xe000]=v;return
        if a==0xf103:self.enable(0,v)
        if a==0xf102 and v:self.pending&=~1
        if 0xf300<=a<0xf340:
            i=(a-0xf300)//16
            if a&15==0:self.timerctrl[i]=v;self.enable(i+1,v&4)
            if a&15==6 and v&1:self.pending&=~(2<<i)
        if a==0xf403:self.inputctrl=v;self.enable(5,(v&3) or self.padctrl)
        if a==0xf415:self.padctrl=v;self.enable(5,(self.inputctrl&3) or v)
        if a==0xf401 and v:self.pending&=~32
        if a==0xf502:self.enable(6,v&1)
        if a==0xf501 and v&12:self.pending&=~64
        if a==0xf806:self.enable(7,v)
        if a==0xf805 and v:self.pending&=~128
        self.mem[a]=v
    def word(self,a):return self.read(a)|(self.read(a+1)<<8)
    def ww(self,a,v):self.write(a,v);self.write(a+1,v>>8)
    def pair(self,i):return self.r[2*i]|self.r[2*i+1]<<8
    def pp(self,i,v):self.r[2*i]=v&255;self.r[2*i+1]=(v>>8)&255
    def push(self,v):self.sp-=1;self.write(self.sp,v)
    def pop(self):v=self.read(self.sp);self.sp+=1;return v
    def pushw(self,v):self.push(v>>8);self.push(v)
    def popw(self):return self.pop()|(self.pop()<<8)
    def irq(self):self.pushw(self.pc);self.push(self.flags);self.flags&=~16;self.pc=self.word(4)
    def cond(self,v,mask,carry=None):
        self.flags=(self.flags&16)|int((v&mask)==0)|(4 if (v&((mask+1)>>1)) else 0)|(2 if carry else 0)
    def step(self):
        pc=self.pc;opcode=self.read(pc);op,d=BYCODE[opcode];n=d['size'];b=[self.read(pc+i) for i in range(n)];self.pc+=n
        sel=b[1] if n>1 else 0;r=sel>>5;s=(sel>>2)&7;p=sel>>6;q=(sel>>4)&3;last=b[-1];delta=last if last<128 else last-256;w=b[-2]+256*b[-1] if n>1 else 0
        if op=='NOP':return
        if op=='DI':self.flags&=~16;return
        if op=='EI':self.flags|=16;return
        if op=='SETSP':self.sp=w;return
        if op=='RET':self.pc=self.popw();return
        if op=='RETI':self.flags=self.pop();self.pc=self.popw();return
        if op=='CALL':self.pushw(self.pc);self.pc=w;return
        if op=='JMP':self.pc=w;return
        if op=='PUSH16':self.pushw(self.pair(p));return
        if op=='POP16':self.pp(p,self.popw());return
        if op=='PUSH':self.push(self.r[r]);return
        if op=='POP':self.r[r]=self.pop();return
        if op=='ADJSP':self.sp+=delta;return
        if op=='LDI':self.r[r]=last;return
        if op=='LDI16':self.pp(p,w);return
        if op=='MOV':self.r[r]=self.r[s];return
        if op=='MOV16':self.pp(p,self.pair(q));return
        if op in ['LD','ST','LD16','ST16','LDX','STX','LDX16','STX16','STXI','LDS16']:
            bit16=op.endswith('16')
            if op=='LDS16':a=self.sp+delta
            elif 'X' in op:a=self.pair(q if bit16 else (sel>>3)&3)+(delta if op=='STXI' else 0)
            else:a=w
            if op.startswith('LD'):
                if bit16:self.pp(p,self.word(a))
                else:self.r[r]=self.read(a)
            else:
                if bit16:self.ww(a,self.pair(p))
                else:self.write(a,self.r[r])
            return
        if op in ['CMP','CMP16','ADD16','SUB16','ADD','SUB','ADDI','SUBI','INC','DEC','INC16','DEC16']:
            word=op.endswith('16');mask=65535 if word else 255;x=self.pair(p) if word else self.r[r]
            y=1 if op.startswith(('INC','DEC')) else last if op in ('ADDI','SUBI') else self.pair(q) if word else self.r[s]
            sub=op.startswith(('CMP','SUB','DEC'));v=x-y if sub else x+y
            carry=bool(self.flags&2) if op.startswith(('INC','DEC')) else (v<0 if sub else v>mask)
            self.cond(v,mask,carry)
            if not op.startswith('CMP'):
                if word:self.pp(p,v)
                else:self.r[r]=v&255
            return
        if op in ['TEST','AND','ANDI','OR','ORI','XOR','XORI','NOT','SHL','SHR','RCL']:
            x=self.r[r];y=last if op.endswith('I') else self.r[s];carry=0
            if op in ['TEST','AND','ANDI']:v=x&y
            elif op in ['OR','ORI']:v=x|y
            elif op in ['XOR','XORI']:v=x^y
            elif op=='NOT':v=~x
            elif op=='SHR':v=x>>1;carry=x&1
            else:v=(x<<1)|(1 if op=='RCL' and self.flags&2 else 0);carry=x&128
            self.cond(v,255,carry)
            if op!='TEST':self.r[r]=v&255
            return
        if op in ['BEQ','BNE','BHS','BCC','BLO','BCS','BHI','BLS','JR']:
            z=bool(self.flags&1);c=bool(self.flags&2)
            if {'BEQ':z,'BNE':not z,'BHS':not c,'BCC':not c,'BLO':c,'BCS':c,'BHI':not c and not z,'BLS':c or z,'JR':True}[op]:self.pc+=delta
            return
        raise AssertionError((hex(pc),op))
    def until(self,fn,limit=3000):
        for _ in range(limit):
            if fn():return
            self.step()
        raise AssertionError(('timeout',hex(self.pc)))
    def service(self):
        reg=self.r[:];bank=self.bank;flags=self.flags;sp=self.sp;pc=self.pc
        self.irq();self.until(lambda:self.pc==pc)
        assert self.r==reg and self.bank==bank and self.flags==flags and self.sp==sp
    def raise_all(self):
        self.pending=self.enabled=self.mask=255;self.timerctrl=[7]*4;self.inputctrl=7;self.padctrl=3
def fixture():
    m=Machine();text='.org 0x1000\nNOP\n'
    ack=[0xf102,0xf306,0xf316,0xf326,0xf336,0xf400,0xf501,0xf805]
    for i,a in enumerate(ack):
        text+=f'handler{i}:\nLDI R0,{i+1}\nST [0x{0x8020+i:X}],R0\n'
        text+=f'LD R0,[0x{a:X}]\n' if i==5 else f'LDI R0,{[7,1,1,1,1,0,12,255][i]}\nST [0x{a:X}],R0\n'
        text+='LDI R0,66\nST [0xF000],R0\nLDI16 RP0,0x1234\nLDI16 RP1,0x5678\nLDI16 RP2,0xABCD\nLDI16 RP3,0xFEDC\nRET\n'
    text+='legacy:\nLD R0,[0xF306]\nST [0x8029],R0\nLDI R0,0xA5\nST [0x8028],R0\nRET\n'
    app,syms=assemble(text);m.mem[0x1000:len(app)]=app[0x1000:]
    for i in range(8):m.ww(0x8010+2*i,syms['handler'+str(i)])
    m.ww(0x800e,0x8010);m.r=[random.randrange(256) for _ in range(8)]
    return m,syms
# Exhaustive pending masks, with an arbitrary mix of valid/missing handlers.
for pending in range(256):
    m,_=fixture();m.pending=m.enabled=pending;m.mask=255
    invalid=0x55
    for i in range(8):
        if invalid>>i&1:m.ww(0x8010+2*i,0 if i%4==0 else 0xe000)
    for i in range(8):
        if pending>>i&1:
            assert m.read(0xf386)==i;m.service()
            if invalid>>i&1:
                assert not(m.mask>>i&1) and m.pending>>i&1 and not m.mem[0x8020+i]
            else:assert m.mem[0x8020+i]==i+1 and not(m.pending>>i&1)
    assert m.raw&m.mask==0 and m.mask==255&~(pending&invalid)
    before=m.mask;m.service();assert m.mask==before # spurious external IRQ
for ptr in [0x0,0x0fff,0x8000,0x800f,0x9ff1,0xffff]:
    m,_=fixture();m.ww(0x800e,ptr);m.mask=m.enabled=m.pending=4;m.service();assert m.mask==0
m,syms=fixture();m.ww(0x800e,syms['legacy']);m.mask=m.enabled=m.pending=2;m.service()
assert m.mem[0x8028]==0xa5 and m.mem[0x8029]==0 and m.mask==2 and m.pending==0
m,_=fixture();m.raise_all();m.pc=symbols['reset'];m.until(lambda:m.sp==0xe000 and m.mask==0 and m.word(0x800e)==0 and m.raw==0)
assert m.timerctrl==[0]*4 and m.inputctrl==4
m,_=fixture();m.raise_all();m.bank=0;m.write(0xe000,1)
crc=0xffff^(1<<8)
for _ in range(8):crc=((crc<<1)^(0x1021 if crc&0x8000 else 0))&65535
m.sp=0xdffa;m.ww(0xdffa,0x1000);m.ww(0xdffc,crc);m.ww(0xdffe,1);m.flags=0;m.pc=0xfb5
m.until(lambda:m.pc==0x1000)
assert m.read(0x1000)==1 and m.sp==0xe000 and m.mask==0 and m.word(0x800e)==0 and m.raw==0
print('PASS: 256 pending-mask combinations, missing/invalid entries, priority, spurious IRQ, register/flags/SP/bank preservation, legacy pre-ack, software reset and staged launch.')
# Execute the actual prebuilt diagnostic payload through its two checkpoints.
m=Machine()
diag=(ROOT/'examples/irq-dispatch-diagnostic.bin').read_bytes()
assert diag==assemble((ROOT/'examples/irq-dispatch-diagnostic.asm').read_text())[0]
m.mem[0x1000:len(diag)]=diag[0x1000:];m.flags=0
m.until(lambda:bool(m.flags&16))
assert m.mask==255 and m.word(0x800e)==0x8010
m.pending=0x5f
while m.raw&m.mask:m.service()
m.until(lambda:m.mem[0x8030]==0xa5)
assert m.mem[0x8031]==0x5f
m.pending|=0xa0
while m.raw&m.mask:m.service()
m.until(lambda:m.mem[0x8030]==0x5a)
assert m.mem[0x8031]==255 and m.mask==0 and m.word(0x800e)==0
print('PASS: diagnostic candidate binary reaches automatic A5 and all-sources 5A checkpoints.')
