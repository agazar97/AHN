#include "Vahn8_cpu.h"
#include <cassert>
#include <cstdint>
#include <iostream>
#include <array>
Vahn8_cpu d;
std::array<uint8_t,65536> mem{};
unsigned writes=0,cycles=0;
void tick(bool ready=true){
 d.clk=0;d.cpu_slot=1;d.rsp_ready=ready;d.eval();
 d.rsp_rdata=mem[d.req_addr];d.eval();
 if(d.commit&&d.req_write){mem[d.req_addr]=d.req_wdata;++writes;}
 d.clk=1;d.eval();++cycles;
}
template<class F> void until(F f){for(int i=0;i<1000&&!f();++i)tick();assert(f());}
void vector_at(unsigned a,unsigned v){mem[a]=v;mem[a+1]=v>>8;}
void held(unsigned n){
 auto pc=d.pc,sp=d.sp;auto reg=d.registers,ret=d.retired;auto flags=d.flags,mode=d.mode;
 for(unsigned i=0;i<n;++i){
  tick();assert(d.boundary&&!d.req_valid&&!d.commit&&!d.event_valid);
  assert(d.pc==pc&&d.sp==sp&&d.registers==reg&&d.retired==ret&&d.flags==flags&&d.mode==mode);
 }
}
int main(){
 vector_at(0,0x8000);vector_at(2,0x8100);vector_at(4,0x8200);
 // EI, LDI16 pair 0 = 0x1234, ST16 pair 0 to 9000, NOP, HALT.
 const uint8_t prog[]={0x02,0x13,0,0x34,0x12,0x25,0,0,0x90,0x00,0x01};
 for(unsigned i=0;i<sizeof(prog);++i)mem[0x8000+i]=prog[i];
 mem[0x8100]=0x05;mem[0x8200]=0x05;
 d.dbg_reg_prepare=0;d.dbg_reg_write=0;d.dbg_reg_index=0;d.dbg_reg_value=0;d.debug_hold=0;d.irq=0;d.nmi_edge=0;d.rst=1;tick();d.rst=0;
 until([]{return d.boundary&&d.retired==2;});
 d.debug_hold=1;held(10);
 // A one-edge release dispatches the word store; reassert hold immediately.
 d.debug_hold=0;tick();d.debug_hold=1;
 until([]{return d.req_valid&&d.req_write&&d.req_addr==0x9000;});
 for(int i=0;i<17;++i){tick(false);assert(d.req_valid&&d.req_write&&d.req_addr==0x9000&&d.req_wdata==0x34&&!d.boundary&&writes==0);}
 tick();assert(writes==1&&mem[0x9000]==0x34&&d.req_addr==0x9001);
 for(int i=0;i<13;++i){tick(false);assert(d.req_valid&&d.req_write&&d.req_addr==0x9001&&d.req_wdata==0x12&&!d.boundary&&writes==1);}
 until([]{return d.boundary;});assert(writes==2&&mem[0x9001]==0x12&&d.retired==3&&d.pc==0x8009);
 held(100);
 // Pending NMI and level IRQ cannot start entry while debugger-held.
 d.irq=1;d.nmi_edge=1;tick();d.nmi_edge=0;assert(d.nmi_pending);
 held(100);assert(writes==2);
 d.debug_hold=0;tick();d.debug_hold=1;
 until([]{return d.event_valid&&d.event_kind==2;});
 assert(d.pc==0x8100&&d.nmi_active&&writes==5);
 // Interrupt entry stops before ISR fetch. One pulse executes RETI only,
 // a subsequent pulse admits IRQ entry, then normal resume continues.
 held(100);assert(d.retired==3);
 d.debug_hold=0;tick();d.debug_hold=1;until([]{return d.boundary;});
 assert(d.retired==4&&d.pc==0x8009&&!d.nmi_active);
 held(100);
 d.debug_hold=0;tick();d.debug_hold=1;
 until([]{return d.event_valid&&d.event_kind==3;});
 assert(d.pc==0x8200&&writes==8&&d.retired==4);d.irq=0;held(100);d.debug_hold=0;
 until([]{return d.mode==1&&d.boundary;});
 assert(d.pc==0x800b&&d.sp==0xe000);
 auto r=d.retired;d.debug_hold=1;held(100);d.debug_hold=0;
 for(int i=0;i<20;++i)tick();assert(d.mode==1&&d.retired==r&&d.boundary);
 // Isolated register edits while in guest HALT preserve mode, event and retired state.
 d.debug_hold=1;
 auto edit=[](unsigned i,unsigned v){
  auto rf=d.registers,ret=d.retired;auto pc=d.pc,sp=d.sp;auto fl=d.flags,mode=d.mode;
  d.dbg_reg_index=i;d.dbg_reg_value=v;d.dbg_reg_prepare=1;tick();d.dbg_reg_prepare=0;
  assert(d.registers==rf&&d.pc==pc&&d.sp==sp&&d.flags==fl&&d.mode==mode&&d.retired==ret&&d.boundary&&!d.req_valid&&!d.event_valid);
  d.dbg_reg_write=1;tick();d.dbg_reg_write=0;assert(d.boundary&&!d.req_valid&&!d.event_valid&&d.retired==ret);
 };
 auto oldret=d.retired;auto oldwr=writes;
 for(unsigned i=0;i<8;i++){
  for(unsigned val=0;val<256;val++){
   auto old=d.registers;edit(i,val);
   auto mask=uint64_t(255)<<(8*i);
   assert(d.registers==((old&~mask)|(uint64_t(val)<<(8*i))));
  }
 }
 edit(8,0x9000);edit(9,0xcafe);edit(10,31);
 assert(d.pc==0x9000&&d.sp==0xcafe&&d.flags==31&&d.mode==1&&d.retired==oldret&&writes==oldwr);
 auto oldreg=d.registers;edit(0,256);edit(10,32);edit(11,0xffff);
 assert(d.registers==oldreg&&d.flags==31&&d.pc==0x9000&&d.sp==0xcafe);
 // An abandoned preparation must not leak into later operations.
 d.dbg_reg_index=8;d.dbg_reg_value=0x4567;d.dbg_reg_prepare=1;tick();d.dbg_reg_prepare=0;tick();
 d.dbg_reg_write=1;tick();d.dbg_reg_write=0;assert(d.pc==0x9000);
 d.debug_hold=0;d.dbg_reg_write=1;d.dbg_reg_index=8;d.dbg_reg_value=0x1234;tick();d.dbg_reg_write=0;assert(d.pc==0x9000);
 // Reset wins even with a write asserted; then test real execution after an edit.
 d.rst=1;d.debug_hold=1;d.dbg_reg_prepare=1;d.dbg_reg_write=1;tick();d.rst=0;d.dbg_reg_prepare=0;d.dbg_reg_write=0;
 until([]{return d.boundary;});assert(d.pc==0x8000&&d.sp==0xe000&&d.registers==0&&d.flags==0);
 // Redirect PC to ST R3, absolute 0x9123. Then PUSH R3 uses edited SP.
 mem[0x8400]=0x21;mem[0x8401]=0x60;mem[0x8402]=0x23;mem[0x8403]=0x91;
 mem[0x8404]=0x92;mem[0x8405]=0x60; // PUSH R3
 mem[0x8406]=0x72;mem[0x8407]=0x02; // BEQ +2
 edit(3,0xA7);edit(8,0x8400);edit(9,0xD000);edit(10,1);
 d.debug_hold=0;tick();d.debug_hold=1;
 // Attempt write mid-instruction while held; must be ignored.
 d.dbg_reg_write=1;d.dbg_reg_index=3;d.dbg_reg_value=0x11;tick();d.dbg_reg_write=0;
 until([]{return d.boundary;});assert(mem[0x9123]==0xA7&&d.pc==0x8404&&d.retired==1&&d.sp==0xD000&&d.flags==1);
 d.debug_hold=0;tick();d.debug_hold=1;until([]{return d.boundary;});
 assert(d.sp==0xCFFF&&mem[0xCFFF]==0xA7&&d.pc==0x8406&&d.retired==2);
 d.debug_hold=0;tick();d.debug_hold=1;until([]{return d.boundary;});
 assert(d.pc==0x840A&&d.retired==3&&d.flags==1);
 held(10);
 // Illegal mode is not cleared by changing PC, flags, SP or R0.
 mem[0x8500]=0xff;edit(8,0x8500);
 d.debug_hold=0;tick();d.debug_hold=1;until([]{return d.boundary;});assert(d.mode==2);
 auto stopped_ret=d.retired;edit(8,0x8400);edit(9,0xC000);edit(10,0);edit(0,0x5A);
 assert(d.mode==2&&d.pc==0x8400&&d.retired==stopped_ret);held(10);
 std::cout<<"PASS register edits all 2048 RF values, PC/SP/flags, invalid values, reset priority, mode preservation, denial outside boundary and execution at edited PC\n";
 std::cout<<"PASS one-edge STEP for stalled two-byte store, NMI entry, RETI and IRQ entry; no extra fetch, resume and guest HALT preservation; "<<cycles<<" cycles\n";
}
