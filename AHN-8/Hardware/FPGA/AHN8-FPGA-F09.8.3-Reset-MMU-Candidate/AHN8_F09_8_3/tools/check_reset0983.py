#!/usr/bin/env python3
"""Exhaustive restricted two-state execution of the actual warm-reset RTL."""
from pathlib import Path
import tempfile, subprocess, re
from uart_subset0980 import Seq
ROOT=Path(__file__).resolve().parents[1]
src=(ROOT/'rtl/ahn8_warm_reset.v').read_text()
src=re.sub(r'\(\*.*?\*\)','',src).replace('module ahn8_warm_reset(', 'module ahn8_uart(')
# C++ case labels must be compile-time literals; substitute the values
# extracted from the source localparam declaration, rather than inventing them.
decl=re.search(r'localparam \[1:0\] (.*?);',src)
assert decl
src=src[:decl.start()]+src[decl.end():]
for item in decl[1].split(','):
    name,value=item.split('=')
    src=re.sub(r'\b'+name.strip()+r'\b',value.strip(),src)
with tempfile.TemporaryDirectory() as d:
    Path(d,'reset.h').write_text('#include <cstdint>\n'+Seq(src).parse('Reset'))
    Path(d,'test.cpp').write_text(r'''
#include "reset.h"
#include <cassert>
#include <iostream>
int main(){
 unsigned checked=0;
 for(unsigned state=0;state<4;state++)for(unsigned sync=0;sync<4;sync++)for(unsigned b=0;b<128;b++){
  Reset r;r.state=state;r.button_sync=sync;
  r.rst=b&1;r.button_n=(b>>1)&1;r.initialized=(b>>2)&1;
  r.fault=(b>>3)&1;r.boundary=(b>>4)&1;r.busy=(b>>5)&1;r.remote_request=(b>>6)&1;
  r.clk=0;r.eval();
  assert(r.debug_hold==(state!=0)&&r.quiesce==r.debug_hold&&r.guest_reset==(state==2));
  unsigned expected=state;
  if(r.rst)expected=0;
  else if(state==0){if((sync<2||r.remote_request)&&r.initialized&&!r.fault)expected=1;}
  else if(state==1){if(r.boundary&&!r.busy&&!r.fault)expected=2;}
  else if(state==2){if(sync>=2)expected=0;}
  else expected=0;
  r.clk=1;r.eval();
  assert(r.state==expected&&r.button_sync==(r.rst?3:((sync&1)*2+r.button_n)));
  assert(r.guest_reset==(expected==2)&&r.quiesce==(expected!=0)&&r.debug_hold==r.quiesce);
  ++checked;
 }
 std::cout<<"PASS "<<checked<<" exhaustive warm reset state/synchronizer/input combinations\n";
}
''')
    exe=Path(d,'test')
    subprocess.run(['g++','-O2','-std=c++17','-I',d,str(Path(d,'test.cpp')),'-o',str(exe)],check=True)
    subprocess.run([str(exe)],check=True)
core=(ROOT/'rtl/ahn8_f03_core.v').read_text()
top=(ROOT/'rtl/ahn8_tang9k_f04_top.v').read_text()
mem=(ROOT/'rtl/ahn8_memory_system.v').read_text()
mmu=(ROOT/'rtl/ahn8_mmu.v').read_text()
for token in ('.remote_request(debugger_reset_start)', '.busy(arb_busy||cdc_busy)', '.rst(sys_rst||guest_reset)', '.debug_bank(debugger_bank)', '.debug_overlay(debugger_overlay)'):
    assert token in core,token
for token in ('.reset_start(debugger_reset_start)', '.sd_active(sd_activity)', '.mmu_bank(debugger_bank)', '.mmu_overlay(debugger_overlay)', '.debugger_reset_start(debugger_reset_start)'):
    assert token in top,token
for token in ('.bank(debug_bank)', '.overlay(debug_overlay)', 'cpu_rst<=rst||!initialized||fault'):
    assert token in mem,token
assert 'bank<=0;overlay<=0;' in mmu
print('PASS reset and MMU signal connectivity, unchanged CPU reset distribution, reset default bank/overlay')
