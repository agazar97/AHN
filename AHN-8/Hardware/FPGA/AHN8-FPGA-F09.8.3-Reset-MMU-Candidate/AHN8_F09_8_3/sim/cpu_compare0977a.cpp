#include "Vcpu_compare0977a.h"
#include <cstdint>
#include <cstdlib>
#include <iostream>
Vcpu_compare0977a d;
uint8_t mem[65536];
unsigned cycles=0,stalls=0,writes=0,legal=0,badop=0,badsel=0;
uint32_t seed=0x5eed0616;
uint32_t rnd(){seed^=seed<<13;seed^=seed>>17;seed^=seed<<5;return seed;}
void fail(const char* msg){
 std::cerr<<msg<<" cycle "<<cycles<<" pc "<<std::hex<<d.pc<<" bus "<<d.req_addr
          <<" op "<<unsigned(mem[0x8010])<<" second "<<unsigned(mem[0x8011])<<"\n";
 std::exit(1);
}
void tick(bool reset=false){
 ++cycles; unsigned x=rnd();
 d.clk=0;d.rst=reset;d.cpu_slot=(x&3)!=0;d.rsp_ready=(x&12)!=0;
 d.debug_hold=(x&0x70)==0;d.eval();d.rsp_rdata=mem[d.req_addr];d.eval();
 if(d.mismatch)fail("before edge");
 if(d.req_valid&&!d.commit)++stalls;
 if(d.commit&&d.req_write){mem[d.req_addr]=d.req_wdata;++writes;}
 d.clk=1;d.eval();if(d.mismatch)fail("after edge");
}
void next_event(){
 for(int i=0;i<200;++i){tick();if(d.event_valid)return;}
 fail("timeout");
}
void vector_at(unsigned a,unsigned v){mem[a]=v;mem[a+1]=v>>8;}
int main(){
 for(auto &b:mem)b=rnd();
 d.nmi_edge=d.irq=0;
 d.dbg_reg_prepare=d.dbg_reg_write=d.dbg_reg_index=d.dbg_reg_value=0;
 for(unsigned op=0;op<256;op++)for(unsigned sel=0;sel<256;sel++){
  vector_at(0,0x8000);
  for(unsigned j=0;j<4;j++){
   unsigned a=0x8000+4*j;mem[a]=0x13;mem[a+1]=j<<6;
   vector_at(a+2,(sel%11==0)?0xffff:rnd());
  }
  mem[0x8010]=op;mem[0x8011]=sel;mem[0x8012]=rnd();mem[0x8013]=rnd();
  tick(true);
  for(int j=0;j<6;j++)next_event();
  if(d.event_start!=0x8010)fail("missing test opcode");
  if(d.event_error==1)++badop;else if(d.event_error==2)++badsel;
  else if(d.event_kind==0)++legal;else fail("unexpected event");
 }
 // Reset, enable IRQ, enter NMI, nest IRQ and software INT, unwind.
 vector_at(0,0x8000);vector_at(2,0x8100);vector_at(4,0x8200);vector_at(516,0x8300);
 mem[0x8000]=2;mem[0x8001]=1;mem[0x8100]=2;mem[0x8101]=5;
 mem[0x8200]=6;mem[0x8201]=255;mem[0x8202]=5;mem[0x8300]=5;
 tick(true);next_event();next_event();
 d.nmi_edge=1;tick();d.nmi_edge=0;next_event();
 if(d.event_kind!=2||d.pc!=0x8100)fail("NMI");
 next_event();d.irq=1;next_event();d.irq=0;
 if(d.event_kind!=3||d.nested_depth!=1)fail("IRQ");
 next_event();if(d.nested_depth!=2||d.pc!=0x8300)fail("INT");
 next_event();next_event();next_event();
 if(d.nmi_active||d.nested_depth||d.sp!=0xe000||d.pc!=0x8001)fail("RETI");
 next_event();next_event();if(d.event_kind!=4)fail("halt wait");
 // Restore all flag patterns via RETI. Execute branches near the
 // address-space boundary, testing both positive and negative offsets.
 for(unsigned flags=0;flags<32;++flags)for(unsigned op=0x71;op<=0x81;++op)
 for(unsigned offset: {0u,1u,127u,128u,255u}){
  vector_at(0,0x8000);mem[0x8000]=5;mem[0xe000]=flags;
  vector_at(0xe001,0xfffc);mem[0xfffc]=op;mem[0xfffd]=offset;
  tick(true);next_event();next_event();next_event();
  if(d.event_start!=0xfffc||d.event_error)fail("branch flags");
 }
 // Push and pop a pair across address zero, then call and return there.
 vector_at(0,0x8000);
 const uint8_t prog[]={0xa0,1,0,0x13,0,0x55,0xaa,0x94,0,0x95,0xc0,0x91,0x80};
 for(unsigned i=0;i<sizeof(prog);++i)mem[0x8000+i]=prog[i];
 mem[0x7f8d]=4;
 tick(true);for(int i=0;i<7;++i)next_event();
 if(d.pc!=0x800d||d.sp!=1)fail("stack wrap");
 // Test debug prepare/write at a held BOUND edge, all selectors and
 // representative valid/invalid values. Both versions share inputs.
 d.nmi_edge=d.irq=0;
 vector_at(0,0x8000);mem[0x8000]=0;
 tick(true);next_event();
 for(unsigned index=0;index<16;++index)for(unsigned value: {0u,1u,31u,255u,256u,65535u}){
  // use a deterministic held edge rather than the random tick helper
  for(unsigned phase=0;phase<3;++phase){
   d.clk=0;d.rst=0;d.cpu_slot=1;d.rsp_ready=1;d.debug_hold=1;
   d.dbg_reg_index=index;d.dbg_reg_value=value;
   d.dbg_reg_prepare=phase==0;d.dbg_reg_write=phase==1;d.eval();
   d.rsp_rdata=mem[d.req_addr];d.eval();if(d.mismatch)fail("debug before edge");
   d.clk=1;d.eval();if(d.mismatch)fail("debug after edge");++cycles;
  }
 }
 d.dbg_reg_prepare=d.dbg_reg_write=0;
 // Random instruction streams with intervening resets. Keep the memory
 // image stable while a request is stalled.

 for(int i=0;i<250000;++i){
  d.nmi_edge=(rnd()%331==0);d.irq=(rnd()%31==0);
  if(i%161==0){
   vector_at(0,0x8000);
   for(int j=0;j<64;++j)mem[0x8000+j]=uint8_t(rnd());
  }
  tick(i%161==0);
 }
 std::cout<<"PASS 65536 opcode/second-byte combinations: "<<legal<<" legal, "
 <<badop<<" reserved, "<<badsel<<" selector faults. Nested NMI/IRQ/INT/RETI and HALT, 2720 branch cases and stack wrap passed. "
 <<cycles<<" cycles, "<<stalls<<" stalled request cycles, "<<writes<<" bus writes.\n";
}
