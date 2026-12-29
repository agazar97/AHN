#include "Vmmu_compare.h"
#include <iostream>
#include <cstdlib>
#include <cstdint>
Vmmu_compare d;
unsigned age=0,max_age=0,cycles=0,writes=0,unused=0,busy=0,irqs=0,tx=0;
uint32_t seed=0x170617;
uint32_t rnd(){seed^=seed<<13;seed^=seed>>17;seed^=seed<<5;return seed;}
void fail(const char *msg){
 std::cerr<<msg<<" at "<<cycles<<" address "<<std::hex<<d.req_addr<<"\n";std::exit(1);
}
bool step(){
 ++cycles;d.audio_tick=(cycles%562==0);d.clk=0;d.eval();
 if(d.mismatch&&cycles>1)fail("before edge");
 bool done=d.commit;
 writes+=d.timer_write;unused+=d.window&&!d.timer_write;
 busy+=d.apu_busy&&d.timer_write;irqs+=d.pic_irq;
 d.clk=1;d.eval();if(d.mismatch)fail("after edge");
 age=d.pending ? age+1 : 0; if(age>max_age)max_age=age;
 if(age>4)fail("timer drain bound");
 return done;
}
void transfer(int a,int v=-1){
 d.req_addr=a;d.req_write=v>=0;d.req_wdata=v&255;d.req_valid=1;
 for(int k=0;k<2000;++k){
  d.allow=(rnd()%4)!=0;
  if(step()){d.req_valid=0;++tx;return;}
 }
 fail("transaction timeout");
}
void boot(){
 d.req_valid=0;d.ext_initialized=1;d.rst=d.cold_start=1;step();
 d.rst=d.cold_start=0;
 for(int i=0;i<100000;++i){step();if(d.initialized)return;}
 fail("init timeout");
}
int main(){
 boot();transfer(0xf382,31);
 for(int j=0;j<4;++j){
  int b=0xf300+j*16;
  transfer(b+2,j);transfer(b+3,0);transfer(b,7);
 }
 for(int i=0;i<40000;++i){
  auto x=rnd();int a=0xf300+(x&0x37);
  switch(i%16){
   case 0:a=0xf200+(x%0x38);break;
   case 1:a=0xf380+(x%7);break;
   case 2:a=0xf340+(x%4);break;
   case 3:a=0xf100+(x%6);break;
   case 4:a=0x8000+(x%0x4000);break;
  }
  transfer(a,(x&256)?int(x>>16)&255:-1);
 }
 // Lose memory readiness while a timer start command is waiting.
 d.req_addr=0xf307;d.req_wdata=1;d.req_write=d.req_valid=1;d.allow=0;
 for(int i=0;i<12;++i)step();
 d.ext_initialized=0;d.allow=1;step();if(!d.fault||d.timer_write)fail("fault masking");
 boot();transfer(0xf380);if(d.rsp_rdata)fail("reset");
 if(!irqs||!busy||!unused||writes<5000)fail("coverage");
 std::cout<<"PASS F06.1.6 MMU comparison: "<<cycles<<" clocks, "<<tx<<" transactions, "
 <<writes<<" timer/PIC writes, "<<busy<<" during APU busy, "<<unused<<" unused reservations, "
 <<irqs<<" IRQ-high clocks, max pending age "<<max_age<<", readiness loss and cold restart\n";
}
