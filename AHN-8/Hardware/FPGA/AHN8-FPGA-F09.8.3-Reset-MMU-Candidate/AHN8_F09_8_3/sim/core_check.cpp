#include "Vahn8_f03_core.h"
#include "psram_model.hpp"
#include <iostream>
using D=Vahn8_f03_core;
struct Bench{
 D d;PsramModel p;
 uint64_t ns=0,ms=1,sc=0,mc=0;
 unsigned s_half=10,m_half=7;
 bool dbg_accept=false,vdp_accept=false;
 // Independent clock edge schedules, including coincident edges.
 void step(){
  auto t=std::min(ns,ms);bool s=ns==t,m=ms==t;
  bool sr=s&&!d.sys_clk,mr=m&&!d.mem_clk;
  if(mr)p.drive(d);
  d.eval();
  dbg_accept=sr&&d.dbg_ready&&d.dbg_valid;vdp_accept=sr&&d.vdp_ready&&d.vdp_valid;
  if(mr)p.sample(d);
  if(s){d.sys_clk=!d.sys_clk;ns+=s_half;if(sr)sc++;}
  if(m){d.mem_clk=!d.mem_clk;ms+=m_half;if(mr)mc++;}
  d.eval();
  if(dbg_accept)d.dbg_valid=0;
  if(vdp_accept)d.vdp_valid=0;
 }
 void sys(){auto x=sc;while(sc==x)step();}
 void run(unsigned limit,auto predicate){for(unsigned i=0;i<limit&&!predicate();i++)sys();p.check(predicate(),"predicate timeout");}
 void reset(){
  d.pico_rx=1;d.sys_clk=0;d.mem_clk=0;d.sys_rst=1;d.mem_rst=1;d.phy_lock_ok=1;d.mem_lock_ok=1;
  d.button_n=1;d.debugger_reset_start=0;d.debugger_hold=0;d.debugger_step_start=0;d.dbg_valid=0;d.dbg_reg_prepare=0;d.dbg_reg_write=0;d.vdp_valid=0;d.vdp_urgent=0;d.vdp_palette_index=0;d.sprite_overflow=0;d.pattern_addr=0;d.oam_addr=0;d.raster_event=0;d.raster_line=0;for(int i=0;i<10;i++)sys();
  d.sys_rst=0;d.mem_rst=0;
 }
 void await_pass(){run(300000,[&]{return d.result_written||d.fault||d.mode==2;});
  if(d.result!=0x2a||d.fault||d.mode==2){std::cerr<<"result "<<unsigned(d.result)<<" pc "<<std::hex<<d.pc<<" fault "<<unsigned(d.fault)<<" phase "<<unsigned(d.mem_phase)<<" code "<<unsigned(d.mem_fault_code)<<std::endl;throw std::runtime_error("diagnostic failed");}
  run(1000,[&]{return d.mode==1;});}
 unsigned dbg_read(unsigned addr){
  d.dbg_addr=addr;d.dbg_write=0;d.dbg_valid=1;
  run(1000,[&]{return !d.dbg_valid;});
  run(1000,[&]{return d.dbg_rsp_valid;});p.check(!d.client_rsp_error,"debug read error");
  unsigned result=d.dbg_rdata;sys();return result;
 }
 void dbg_write(unsigned addr,unsigned value){
  d.dbg_addr=addr;d.dbg_wdata=value;d.dbg_write=1;d.dbg_valid=1;
  run(1000,[&]{return !d.dbg_valid;});
  run(1000,[&]{return d.dbg_rsp_valid;});p.check(!d.client_rsp_error,"debug write error");sys();
 }
};
int main(int argc,char** argv){
 try{
  Bench b;
  if(argc==4){b.s_half=std::stoul(argv[1]);b.m_half=std::stoul(argv[2]);b.ms=std::stoul(argv[3]);}
  std::cout<<"Clock half-periods "<<b.s_half<<":"<<b.m_half<<", phase "<<b.ms<<std::endl;
  std::fill(b.p.ram.begin()+0x010000,b.p.ram.begin()+0x020000,0xA5);
  b.reset();b.run(3000000,[&]{return b.d.initialized||b.d.fault;});
  b.p.check(b.d.initialized&&!b.d.fault,"init gate failure");
  b.p.check(std::all_of(b.p.ram.begin()+0x010000,b.p.ram.begin()+0x020000,[](uint8_t v){return v==0;}),"VRAM not cold cleared");
  // Halt before the diagnostic completes, then verify CPU state remains
  // stable while the independent peripheral tick and physical clients run.
  b.run(30000,[&]{return b.d.retired>=3;});
  b.d.debugger_hold=1;
  b.run(30000,[&]{return b.d.debugger_halted;});
  auto held_pc=b.d.pc;auto held_sp=b.d.sp;auto held_retired=b.d.retired;auto held_regs=b.d.debugger_registers;auto held_flags=b.d.debugger_flags;
  b.p.check(b.d.debugger_mem_allowed,"held memory access qualification");
  for(unsigned a=0x456780;a<0x456790;a++)b.dbg_write(a,(a*13)&255);
  for(unsigned a:{0x3fffffu,0x400000u,0x7fffffu})b.dbg_write(a,0x6d);
  for(unsigned a=0x456780;a<0x456790;a++)b.p.check(b.dbg_read(a)==((a*13)&255),"debug byte lane incorrect");
  for(unsigned a:{0u,0x3fffffu,0x400000u,0x7fffffu})b.p.check(b.dbg_read(a)==b.p.ram[a],"physical boundary byte");
  // Prime the read cache, then overwrite each lane and verify all other
  // bytes remain unchanged on both physical channels.
  for(unsigned base:{0x234560u,0x4567a0u}){
   uint8_t expected[16];
   for(unsigned lane=0;lane<16;lane++){expected[lane]=uint8_t(0x20+lane);b.dbg_write(base+lane,expected[lane]);}
   for(unsigned lane=0;lane<16;lane++){
    b.p.check(b.dbg_read(base+lane)==expected[lane],"read-before-write cache data");
    expected[lane]=uint8_t(0xa0+lane);
    b.dbg_write(base+lane,expected[lane]);
    for(unsigned n=0;n<16;n++)b.p.check(b.dbg_read(base+n)==expected[n]&&b.p.ram[base+n]==expected[n],"write mask/cache coherency");
   }
  }
  // Existing write-through VDP mirrors must reflect debugger writes too.
  b.d.pattern_addr=4;b.d.oam_addr=8;
  for(unsigned lane=0;lane<4;lane++)b.dbg_write(0x019610+lane,0xa0+lane);
  b.dbg_write(0x01f608,0x5a);b.sys();
  b.p.check(b.d.pattern_data==0xa3a2a1a0u&&b.d.oam_data==0x5a,"debug VRAM mirror coherency");
  std::cout<<"PASS debugger masked writes, cached read-back, adjacent byte preservation on both channels and VRAM mirrors"<<std::endl;
  std::cout<<"PASS 16 byte lanes and PSRAM boundary addresses, physical client data"<<std::endl;
  unsigned ticks=0;
  b.dbg_write(0x456789,0x33);
  for(unsigned i=0;i<60000;i++){
   b.sys();ticks+=b.d.debug_ms_tick!=0;
   b.p.check(b.d.debugger_halted&&b.d.pc==held_pc&&b.d.sp==held_sp&&b.d.retired==held_retired&&b.d.debugger_registers==held_regs&&b.d.debugger_flags==held_flags,"halt changed CPU state");
  }
  b.p.check(ticks>=2,"peripheral timebase stopped");
  // The actual core wrapper releases BOUND for exactly one edge per pulse.
  for(int n=0;n<12;n++){
   b.p.check(b.d.debugger_step_ready,"step not ready");
   auto retired=b.d.retired;
   b.d.debugger_step_start=1;b.sys();b.d.debugger_step_start=0;
   b.p.check(b.d.debugger_step_result==1,"step not launched");
   b.run(30000,[&]{return b.d.debugger_step_result==2;});
   b.p.check(b.d.debugger_halted&&b.d.retired==retired+1,"step did not retire exactly one");
   auto pc=b.d.pc;auto sp=b.d.sp;auto regs=b.d.debugger_registers;auto flags=b.d.debugger_flags;
   for(int i=0;i<64;i++){b.sys();b.p.check(b.d.retired==retired+1&&b.d.pc==pc&&b.d.sp==sp&&b.d.debugger_registers==regs&&b.d.debugger_flags==flags,"extra instruction after step");}
  }
  std::cout<<"PASS 12 single-instruction steps, stable boundary after each"<<std::endl;
  held_retired=b.d.retired;
  b.d.debugger_hold=0;b.run(30000,[&]{return b.d.retired>held_retired;});
  b.p.check(!b.d.debugger_mem_allowed,"running memory access qualification");
  b.p.check(!b.d.debugger_halted,"resume did not release hold");
  std::cout<<"PASS boundary HALT, stable CPU, live peripheral tick and physical client, RESUME"<<std::endl;
  b.await_pass();
  b.p.check(b.p.ram[0x010000]==0x3d&&b.p.ram[0x01ffff]==0xa6&&b.p.ram[0x01fffe]==0x59,"VDP physical mapping");
  b.p.check(b.p.ram[0x8000]==0x12,"fixed RAM corrupted by VDP");
  std::cout<<"PASS 64 KiB VRAM cold clear, CPU VDP MMIO diagnostic, PSRAM mapping, increment and palette wrap"<<std::endl;
  std::cout<<"PASS asynchronous CPU/MMU/PSRAM diagnostic, "<<b.d.retired<<" retired, "<<b.sc<<" sys cycles"<<std::endl;
  // Concurrent physical clients; response route must match the request owner.
  b.d.dbg_addr=0x456783;b.d.dbg_write=1;b.d.dbg_wdata=0x71;b.d.dbg_valid=1;
  b.d.vdp_addr=0x010000;b.d.vdp_valid=1;
  bool v=false,g=false;
  for(unsigned i=0;i<3000&&!(v&&g);i++){
   b.sys();
   if(b.d.vdp_rsp_valid){b.p.check(!v&&!b.d.client_rsp_error&&(b.d.client_rsp_data[0]&255)==0x3d,"wrong VDP response");v=true;}
   if(b.d.dbg_rsp_valid){b.p.check(!g&&!b.d.client_rsp_error&&b.p.ram[0x456783]==0x71,"wrong debug response");g=true;}
  }
  b.p.check(v&&g,"client starvation");
  b.d.dbg_addr=0x456783;b.d.dbg_write=0;b.d.dbg_valid=1;
  b.d.vdp_addr=0x010000;b.d.vdp_valid=1;v=g=false;
  for(unsigned i=0;i<3000&&!(v&&g);i++){
   b.sys();
   if(b.d.vdp_rsp_valid){b.p.check(!v&&!b.d.client_rsp_error&&(b.d.client_rsp_data[0]&255)==0x3d,"wrong concurrent VDP data");v=true;}
   if(b.d.dbg_rsp_valid){b.p.check(!g&&!b.d.client_rsp_error&&b.d.dbg_rdata==0x71,"wrong concurrent debug byte");g=true;}
  }
  b.p.check(v&&g,"read client starvation");b.dbg_write(0x456789,0x33);
  std::cout<<"PASS coherent VDP line read after CPU VRAM write, concurrent debug ownership and second PSRAM channel"<<std::endl;
  // A debugger halt is independent of architectural guest HALT. It survives
  // a button warm reset and stops again after the reset vector, before fetch.
  b.d.debugger_hold=1;b.run(1000,[&]{return b.d.debugger_halted;});
  b.p.check(b.d.mode==1&&!b.d.debugger_step_ready,"guest HALT should reject step");
  b.d.debugger_step_start=1;b.sys();b.d.debugger_step_start=0;
  b.p.check(b.d.debugger_step_result==3&&b.d.mode==1&&b.d.debugger_halted,"invalid step should abort");
  b.d.debugger_hold=0;b.sys();b.p.check(b.d.mode==1&&!b.d.debugger_halted,"resume woke guest HALT");
  b.d.debugger_hold=1;b.run(1000,[&]{return b.d.debugger_halted;});
  uint64_t before=b.p.commands;b.d.button_n=0;
  b.run(3000,[&]{return b.d.guest_reset;});
  for(int i=0;i<20;i++)b.sys();
  b.p.check(!b.d.debugger_mem_allowed,"reset memory access qualification");
  b.p.check(!b.d.result_written&&b.p.commands==before,"warm reset launched physical command");
  b.d.button_n=1;b.run(3000,[&]{return !b.d.guest_reset;});
  b.run(30000,[&]{return b.d.debugger_halted;});
  b.p.check(b.d.retired==0&&!b.d.result_written,"warm reset did not stay debugger-held");
  b.d.debugger_hold=0;b.await_pass();
  b.p.check(b.p.ram[0x456783]==0x71&&b.p.ram[0x456789]==0x33,"warm reset lost external data");
  std::cout<<"PASS warm reset: reset MMU, retained local/physical RAM, second diagnostic pass"<<std::endl;
  b.d.phy_lock_ok=0;b.d.mem_lock_ok=0;
  b.run(100,[&]{return b.d.fault;});before=b.p.commands;
  for(int i=0;i<100;i++)b.sys();
  b.p.check(!b.d.initialized&&b.p.commands==before,"memory fault did not stop guest");
  std::cout<<"PASS clock-lock loss halts guest; no further commands"<<std::endl;
  return 0;
 }catch(const std::exception& e){std::cerr<<"FAIL "<<e.what()<<std::endl;return 1;}
}
