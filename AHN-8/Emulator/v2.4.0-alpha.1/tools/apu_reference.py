"""Independent integer APU reference, test fixtures and original music demo.
Direct register-driven preview, NOT execution of the C# emulator or guest CPU.
Python standard library only. Run from source root: python tools/apu_reference.py
"""
from pathlib import Path
import math, struct, wave, re

ROOT = Path(__file__).resolve().parents[1]
MASK = 0xFFFFFF
LUT = tuple(int(math.copysign(math.floor(abs(32767*math.sin(math.tau*i/1024))+.5),math.sin(math.tau*i/1024))) for i in range(1024))

def div(n,d): return n//d if n>=0 else -((-n)//d)
def gain(x,g): return div(x*g,255)
def envgain(x,e): return div(x*e,65535)
def sine(p): return LUT[(p&MASK)>>14]

class Env:
    def __init__(self): self.stop()
    def stop(self): self.e=0; self.stage='off'; self.n=self.k=self.a=self.b=0
    def enter(self,stage,a,b,n,p):
        self.stage,self.a,self.b,self.n,self.k,self.e=stage,a,b,n,0,a
        if not n: self.e=b; self.next(p)
    def next(self,p):
        if self.stage=='attack': self.enter('decay',65535,p[2]*257,p[1]*384,p)
        elif self.stage=='decay': self.stage='sustain'; self.e=p[2]*257
        elif self.stage=='release': self.stop()
    def on(self,p): self.enter('attack',0,65535,p[0]*384,p)
    def off(self,p):
        if self.stage!='off': self.enter('release',self.e,0,p[3]*384,p)
    def prepare(self,p):
        if self.stage=='sustain': self.e=p[2]*257
    def advance(self,p):
        if self.stage in ('attack','decay','release'):
            self.k+=1; self.e=self.a+div((self.b-self.a)*self.k,self.n)
            if self.k==self.n: self.next(p)

class Voice:
    def __init__(self):
        self.shadow=[0]*19
        for i,v in {6:128,7:16,9:255,12:255,14:255,17:255}.items(): self.shadow[i]=v
        self.live=self.shadow.copy();self.m=Env();self.c=Env();self.mp=self.cp=self.inc=0
    def cmd(self,cmd,pitch):
        if cmd&1: self.inc=min(pitch,0x7FFFFF)
        if cmd&8: self.m.stop(); self.c.stop()
        elif cmd&4: self.m.off(self.live[10:14]); self.c.off(self.live[15:19])
        elif cmd&2:
            self.mp=self.cp=0;self.m.on(self.live[10:14]);self.c.on(self.live[15:19])
    def sample(self):
        if self.m.stage==self.c.stage=='off': return 0
        p=self.live;mp=p[10:14];cp=p[15:19]
        self.m.prepare(mp);self.c.prepare(cp)
        m=gain(envgain(sine(self.mp),self.m.e),p[9]);c=gain(envgain(sine(self.cp+(4*p[8]*m if not p[4] else 0)),self.c.e),p[14])
        v=gain(div(c+m,2) if p[4] else c,p[5]);self.mp=(self.mp+(self.inc*p[7]>>4))&MASK;self.cp=(self.cp+self.inc)&MASK
        self.m.advance(mp);self.c.advance(cp);return v

class APU:
    def __init__(self):
        self.v=[Voice() for _ in range(8)];self.q=[];self.sel=self.ctrl=0;self.master=255
        self.n=[0,0,128,0,0,255,0];self.ne=Env();self.lfsr=0x7fff;self.nd=0
    def w(self,r,b):
        if r==2: self.sel=b&7;return
        if 0x10<=r<=0x22:
            v=self.v[self.sel];i=r-0x10
            if i==3: self.q.append((self.sel,r,b,sum(v.shadow[j]<<(8*j) for j in range(3))))
            else:
                v.shadow[i]=b&1 if i==4 else b
                if i>=4:self.q.append((self.sel,r,v.shadow[i],0))
        elif r in (0,1) or 0x30<=r<=0x37:self.q.append((-1,r,b,0))
    def sample(self):
        for sel,r,b,p in self.q:
            if sel>=0:
                v=self.v[sel]
                if r==0x13:v.cmd(b,p)
                else:v.live[r-0x10]=b
            elif r==0:self.ctrl=b&1
            elif r==1:self.master=b
            elif r==0x37:
                if b&8:self.ne.stop()
                elif b&4:self.ne.off(self.n[3:7])
                elif b&2:self.lfsr=0x7fff;self.nd=0;self.ne.on(self.n[3:7])
            else:
                if r==0x30 and b!=self.n[0]:self.nd=0
                self.n[r-0x30]=b
        self.q.clear();self.ne.prepare(self.n[3:7]);nv=gain(envgain(32767 if self.lfsr&1 else -32767,self.ne.e),self.n[1]);self.nd+=1
        if self.nd==self.n[0]+1:self.nd=0;self.lfsr=(self.lfsr>>1)|(((self.lfsr^(self.lfsr>>1))&1)<<14)
        self.ne.advance(self.n[3:7]);mix=[(v.sample(),v.live[6]) for v in self.v]+[(nv,self.n[2])]
        if not self.ctrl:return 0,0
        return tuple(max(-32768,min(32767,gain(div(sum(div(s*(p if right else 255-p),255) for s,p in mix),8),self.master))) for right in (False,True))

def test():
    source=(ROOT/'src/Ahn8.Core/AudioDevice.cs').read_text()
    rom=source.split('short[] sine =',1)[1].split('];',1)[0]
    assert tuple(map(int,re.findall(r'-?\d+',rom)))==LUT
    def pitch(a,p):
        for i in range(3):a.w(0x10+i,(p>>(8*i))&255)
    def tone(a):
        a.w(0,1);a.w(0x15,255);a.w(0x16,0);pitch(a,0x400000);a.w(0x13,3)
    a=APU();tone(a);assert [a.sample() for _ in range(4)]==[(0,0),(4095,0),(0,0),(-4095,0)]
    pitch(a,153791);a.sample();assert a.v[0].inc==0x400000
    a.w(0x13,1);pitch(a,0xffffff);a.w(2,1);pitch(a,123456);a.w(0x13,1);a.sample();assert [v.inc for v in a.v[:2]]==[153791,123456]
    a.w(2,0);a.w(0,0);old=a.v[0].cp;assert a.sample()==(0,0) and a.v[0].cp==(old+153791)&MASK
    a.w(0,1);a.w(0x13,0x0f);a.sample();assert a.v[0].c.stage=='off' and a.v[0].inc==0x7fffff
    e=Env();p=[1,1,128,1];e.on(p);e.advance(p);assert e.e==170
    for _ in range(383):e.advance(p)
    assert e.e==65535 and e.stage=='decay'
    for _ in range(384):e.advance(p)
    assert e.e==32896 and e.stage=='sustain'
    p[2]=255;e.prepare(p);e.off(p)
    for _ in range(192):e.advance(p)
    assert e.e==32768
    p[3]=0
    for _ in range(192):e.advance(p)
    assert e.stage=='off'
    a=APU();a.w(0,1);a.w(0x30,1);a.w(0x31,255);a.w(0x32,0);a.w(0x37,2)
    assert a.sample()==(4095,0) and a.lfsr==0x7fff
    a.sample();assert a.lfsr==0x3fff
    for _ in range(28):a.sample()
    assert a.lfsr==0x4000 and a.sample()==(-4095,0)
    a=APU();tone(a);a.w(0x14,1);a.w(0x17,32);a.w(0x16,255);a.sample();assert a.sample()==(0,2047)
    a=APU();tone(a);a.w(0x18,128);a.sample();assert a.sample()==(4095,0)
    print('PASS independent Python reference: LUT, APU-01/02/03, ADSR, noise, additive and FM. C# has not been executed.')

def song():
    # Original 4-bar pattern at ~120 BPM; direct guest register programming.
    events=[]
    def add(writes,frames=0):events.append((writes,frames))
    def patch(i,vol,pan,ratio,depth,mod,car,alg=0):
        return [(2,i),(0x14,alg),(0x15,vol),(0x16,pan),(0x17,ratio),(0x18,depth),(0x19,255)]+[(0x1a+j,b) for j,b in enumerate(mod)]+[(0x1e,255)]+[(0x1f+j,b) for j,b in enumerate(car)]
    def note(i,midi):
        inc=round(440*2**((midi-69)/12)*2**24/48000)
        return [(2,i)]+[(0x10+j,(inc>>(8*j))&255) for j in range(3)]+[(0x13,3)]
    def off(i):return [(2,i),(0x13,4)]
    add([(0,1),(1,255)]+patch(0,255,128,16,75,[0,8,35,3],[0,13,80,5])+patch(1,205,64,32,55,[0,11,45,5],[1,14,95,9])+patch(2,165,190,48,36,[2,22,55,12],[3,22,155,15])+patch(3,240,128,16,105,[0,5,0,0],[0,11,0,0])+[(0x30,1),(0x31,110),(0x32,175),(0x33,0),(0x34,4),(0x35,0),(0x36,0)])
    bass=[36,36,43,36,39,39,46,39,32,32,39,32,34,34,41,34]
    melody=[60,67,63,70,67,63,65,58,60,67,72,70,65,63,58,62]
    chords=[(48,55),(51,58),(44,51),(46,53)]
    for k in range(32):
        w=note(0,bass[k%16])+note(1,melody[(k+(0 if k<16 else 4))%16])
        if k%4==0:w+=note(2,chords[(k//8)%4][(k//4)%2])
        if k%2==0:w+=note(3,29)
        w += [(0x37,2)]
        add(w,10);add(off(0)+off(1),5)
    add(off(2)+off(3)+[(0x37,4)],15)
    add(sum(([(2,i),(0x13,8)] for i in range(4)),[])+[(0x37,8)],1)
    return events

def export(events):
    code=['; NIGHT SIGNAL — original AHN-8 FM music demo.','; Computer profile; enable audio or record a WAV; full speed.','.org 0','.word start','.org 0x1000','start:']
    for writes,frames in events:
        for r,v in writes:code.extend([f'    LDI R6,{v}',f'    ST [0x{0xf200+r:04X}],R6'])
        if frames:code.extend([f'    LDI R7,{frames}','    CALL wait_frames'])
    code.extend(['    LDI16 RP0,0','    HALT','wait_frames:','wait_clear:','    LD R6,[0xF101]','    ANDI R6,1','    BNE wait_clear','wait_set:','    LD R6,[0xF101]','    ANDI R6,1','    BEQ wait_set','    DEC R7','    BNE wait_frames','    RET'])
    (ROOT/'examples/fm-music.asm').write_text('\n'.join(code)+'\n')
    # Exact rational frame duration; reference starts at a frame boundary.
    # Guest execution has extra bus/initial VBlank timing not modeled here.
    apu=APU();pcm=bytearray();elapsed=0;emitted=0
    for writes,frames in events:
        for r,v in writes:apu.w(r,v)
        elapsed+=frames*800*525*48000;target=elapsed//25175000
        for _ in range(target-emitted):pcm.extend(struct.pack('<hh',*apu.sample()))
        emitted=target
    path=ROOT/'examples/night-signal-reference.wav'
    with wave.open(str(path),'wb') as out:out.setnchannels(2);out.setsampwidth(2);out.setframerate(48000);out.writeframes(pcm)
    assert len(pcm)==emitted*4 and any(pcm)
    peak=max(abs(s[0]) for s in struct.iter_unpack('<h',pcm));assert 0<peak<32767
    print(f'Generated {path.name}: {emitted} frames, {emitted/48000:.3f}s, peak {peak}; preview is independent register-driven model.')

if __name__=='__main__':test();export(song())
