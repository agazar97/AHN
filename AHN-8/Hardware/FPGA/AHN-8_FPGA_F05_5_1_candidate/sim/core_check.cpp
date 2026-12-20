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
  d.sys_clk=0;d.mem_clk=0;d.sys_rst=1;d.mem_rst=1;d.phy_lock_ok=1;d.mem_lock_ok=1;
  d.button_n=1;d.dbg_valid=0;d.vdp_valid=0;d.vdp_urgent=0;d.vdp_palette_index=0;d.sprite_overflow=0;d.pattern_addr=0;d.oam_addr=0;d.raster_event=0;d.raster_line=0;for(int i=0;i<10;i++)sys();
  d.sys_rst=0;d.mem_rst=0;
 }
 void await_pass(){run(300000,[&]{return d.result_written||d.fault||d.mode==2;});
  if(d.result!=0x2a||d.fault||d.mode==2){std::cerr<<"result "<<unsigned(d.result)<<" pc "<<std::hex<<d.pc<<" fault "<<unsigned(d.fault)<<" phase "<<unsigned(d.mem_phase)<<" code "<<unsigned(d.mem_fault_code)<<std::endl;throw std::runtime_error("diagnostic failed");}
  run(1000,[&]{return d.mode==1;});}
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
  b.p.check(v&&g,"client starvation");b.dbg_write(0x456789,0x33);
  std::cout<<"PASS coherent VDP line read after CPU VRAM write, concurrent debug ownership and second PSRAM channel"<<std::endl;
  uint64_t before=b.p.commands;b.d.button_n=0;
  b.run(3000,[&]{return b.d.guest_reset;});
  for(int i=0;i<20;i++)b.sys();
  b.p.check(!b.d.result_written&&b.p.commands==before,"warm reset launched physical command");
  b.d.button_n=1;b.run(3000,[&]{return !b.d.guest_reset;});b.await_pass();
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
