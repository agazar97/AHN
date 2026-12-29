#!/usr/bin/env python3
"""Check exact core/UART wiring and execute extracted combinational equations
against an independent boundary/step oracle. No full SoC timing simulation."""
from pathlib import Path
import tempfile,subprocess,re
from cpu_dsp0977a import Parser
ROOT=Path(__file__).resolve().parents[1]
def read(n):return (ROOT/n).read_text()
c=read('rtl/ahn8_f03_core.v');u=read('rtl/ahn8_debug_uart.v');t=read('rtl/ahn8_tang9k_f04_top.v')
cpu=read('rtl/ahn8_cpu.v');mem=read('rtl/ahn8_memory_system.v')
assert 'assign boundary=(state==BOUND);' in cpu and 'BOUND:if(!debug_hold)begin' in cpu
assert cpu.index('BOUND:if(!debug_hold)begin')<cpu.index('else if(irq && intr)begin')<cpu.index('state<=FETCH_OP;',cpu.index('BOUND:if(!debug_hold)begin'))
assert '.debug_hold(debug_hold)' in mem and '.boundary(boundary)' in mem
assert '.break_boundary(debugger_break_boundary)' in t and '.debugger_break_boundary(debugger_break_boundary)' in t
assert '.halt_request(debugger_hold)' in t and '.debugger_hold(debugger_hold)' in t
def extract(src,name):
    x=re.search(r'(?:wire|assign) '+name+r'=([^;]+);',src)
    assert x,name
    return 'wire '+name+'='+x[1]+';\n'
parts=[extract(c,'debugger_break_boundary'),'wire break_boundary=debugger_break_boundary;\n',
       extract(u,'break_match'),extract(u,'halt_request'),'wire debugger_hold=halt_request;\n']
for n in ('halt_boundary','debugger_step_ready','step_release','debugger_halted','debugger_mem_allowed'):
    parts.append(extract(c,n))
m=re.findall(r'\.debug_hold\((.*?)\),\.initialized',c)
assert len(m)==1,m
parts.append('wire cpu_hold='+m[0]+';')
s='module boundary_check(input wire cpu_boundary,initialized,fault,guest_reset,sys_rst,debug_hold,quiesce,debugger_step_start,break_armed,hold_latched,input wire [1:0] mode,debugger_step_result,input wire [15:0] pc,break_address);\n'+''.join(parts)+'endmodule'
with tempfile.TemporaryDirectory() as d:
    Path(d,'boundary.h').write_text('#include <cstdint>\n'+Parser(s).parse('Logic'))
    Path(d,'test.cpp').write_text('''#include "boundary.h"
#include <cassert>
#include <iostream>
int main(){
 Logic l;unsigned cases=0;
 for(unsigned b=0;b<2048;b++)for(unsigned mode=0;mode<4;mode++)for(unsigned step=0;step<4;step++){
  l.cpu_boundary=b&1;l.initialized=(b>>1)&1;l.fault=(b>>2)&1;l.guest_reset=(b>>3)&1;
  l.sys_rst=(b>>4)&1;l.debug_hold=(b>>5)&1;l.quiesce=(b>>6)&1;l.debugger_step_start=(b>>7)&1;
  l.break_armed=(b>>8)&1;l.hold_latched=(b>>9)&1;l.mode=mode;l.debugger_step_result=step;
  l.pc=0x5a5a;l.break_address=(b&1024)?0x5a5a:0x5a5b;l.eval();
  bool ready=l.cpu_boundary&&l.initialized&&!l.fault&&!l.guest_reset&&!l.sys_rst;
  bool match=ready&&!l.debug_hold&&mode==0&&l.break_armed&&!l.hold_latched&&(l.pc==l.break_address);
  bool hold=match||l.hold_latched;
  bool can_step=ready&&hold&&!l.debug_hold&&mode==0&&step!=1;
  bool release=can_step&&l.debugger_step_start;
  assert(l.break_match==match&&l.halt_request==hold);
  assert(l.debugger_step_ready==can_step&&l.step_release==release);
  assert(l.debugger_halted==(ready&&hold&&!release));
  assert(l.debugger_mem_allowed==(ready&&hold&&!release&&!l.quiesce&&step!=1));
  assert(l.cpu_hold==(l.debug_hold||(hold&&!release)));
  // A real monitor cannot issue step_start while running: STEP only
  // accepted with persistent hold. On an automatic hit no dispatch.
  if(match&&!l.debugger_step_start)assert(l.cpu_hold&&l.debugger_halted);
  ++cases;
 }
 std::cout<<"PASS "<<cases<<" core/UART boundary, health, mode, PC-match, step and quiesce combinations\\n";
}
''')
    exe=Path(d,'test')
    subprocess.run(['g++','-O2','-std=c++17','-I',d,str(Path(d,'test.cpp')),'-o',str(exe)],check=True)
    subprocess.run([str(exe)],check=True)
print('PASS source wiring: comparator -> existing hold -> CPU BOUND before IRQ/NMI/fetch')
