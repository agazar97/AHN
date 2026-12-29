#!/usr/bin/env python3
"""Execute the production UART monitor in a restricted two-state C++ translation.
No general HDL elaboration, scheduling, X/Z or timing simulation. The existing
serial-bit test bench drives translated actual RTL and checks frame bytes/CRC.
"""
from pathlib import Path
import tempfile, subprocess, re
from cpu_dsp0977a import Parser, module
ROOT=Path(__file__).resolve().parents[1]
def mask(w):
    return f'((U(1)<<{w})-1)' if w!=128 else '(~U(0))'
class DebugParser(Parser):
    def __init__(self,s):
        super().__init__(s);self.seq=False;self.changed=set()
    def decl(self,port=False):
        if port:self.take()
        kind=self.take();assert kind in ('wire','reg','localparam')
        w=self.width()
        while True:
            n=self.take();assert re.fullmatch(r'\w+',n)
            assert n not in self.w,n
            self.w[n]=w;self.fields.append(f'{"U" if w>64 else "uint64_t"} {n}=0;')
            if self.accept('='):
                v,_=self.expr();self.code.append(f'{n}=({v})&{mask(w)};')
            if self.peek()!=',':break
            self.take(',')
            if port and self.peek() in ('input','output'):return
        if not port:self.take(';')
    def primary(self):
        a=self.take()
        if a in ('!','~','|'):
            s,w=self.primary()
            if a in ('!','|'):return (f'(!({s}))' if a=='!' else f'(({s})!=0)',1)
            return f'((~({s}))&{mask(w)})',w
        if a=='(':
            s,w=self.expr();self.take(')');return s,w
        if a=='{':
            s,w=self.expr()
            while self.accept(','):
                b,bw=self.expr();s=f'((U({s})<<{bw})|({b}))';w+=bw
            self.take('}');return s,w
        if a[0].isdigit():
            if "'" in a:
                w,lit=a.split("'");return str(int(lit[1:],{'d':10,'h':16,'b':2}[lit[0]]))+'ull',int(w)
            return a+'ull',32
        assert a in self.w,a
        s=a;w=self.w[a]
        if self.accept('['):
            if self.peek()=='{':
                offset,_=self.primary();self.take('+');self.take(':');w=int(self.take());self.take(']')
                return f'(({s}>>({offset}))&{mask(w)})',w
            hi=int(self.take());lo=int(self.take()) if self.accept(':') else hi;self.take(']')
            w=hi-lo+1;s=f'(({s}>>{lo})&{mask(w)})'
        return s,w
    def stmt(self):
        if self.accept(';'):return ';'
        if self.peek() in ('begin','if','case'):return super().stmt()
        n=self.take();assert n in self.w,n
        self.take('<=' if self.seq else '=')
        v,_=self.expr();self.take(';')
        if self.seq:self.changed.add(n)
        return f'{("next_" if self.seq else "")+n}=({v})&{mask(self.w[n])};'
    def parse(self,name):
        self.take('module');self.take('ahn8_debug_uart');self.take('(')
        while self.peek()!=')':self.decl(True)
        self.take(')');self.take(';');clock_code=[]
        while not self.accept('endmodule'):
            if self.peek() in ('wire','reg','localparam'):self.decl()
            elif self.accept('assign'):
                n=self.take();self.take('=');v,_=self.expr();self.take(';')
                self.code.append(f'{n}=({v})&{mask(self.w[n])};')
            else:
                self.take('always');self.take('@')
                if self.accept('*'):self.code.append(self.stmt())
                else:
                    self.take('(');self.take('posedge');self.take('clk');self.take(')')
                    self.seq=True;clock_code.append(self.stmt());self.seq=False
        assert self.i==len(self.t) and len(clock_code)==3
        regs=sorted(self.changed)
        # Combinational evaluation needs two passes: halt_request is
        # declared after reg_allowed, whose value depends on it. No comb
        # feedback; two passes checked by the serial and breakpoint tests.
        return ('using U=__uint128_t;\nstruct '+name+'{'+''.join(self.fields)
                +'void comb(){for(int pass=0;pass<2;++pass){'+''.join(self.code)+'}}'
                +'void clock_edge(){comb();'+''.join(f'uint64_t next_{r}={r};' for r in regs)
                +''.join(clock_code)+''.join(f'{r}=next_{r};' for r in regs)+'comb();}'
                +'void eval(){if(clk&&!prev)clock_edge();else comb();prev=clk;} bool prev=false;};\n')
def main():
    s=module((ROOT/'rtl/ahn8_debug_uart.v').read_text(),'ahn8_debug_uart')
    s=re.sub(r'\(\* ASYNC_REG="TRUE" \*\)','',s)
    # Move the forward declaration, not any executable statement.
    old=' reg [3:0] crc_bits;'
    assert s.count(old)==1
    s=s.replace(old,'').replace(' reg [15:0] crc;', ' reg [15:0] crc;\n'+old)
    with tempfile.TemporaryDirectory() as d:
        Path(d,'Vahn8_debug_uart.h').write_text('#pragma once\n#include <cstdint>\n'+DebugParser(s).parse('Vahn8_debug_uart'))
        exe=Path(d,'test')
        subprocess.run(['g++','-O3','-std=c++17','-I',d,str(ROOT/'sim/debug_uart_check.cpp'),'-o',str(exe)],check=True)
        subprocess.run([str(exe)],check=True)
if __name__=='__main__':main()
