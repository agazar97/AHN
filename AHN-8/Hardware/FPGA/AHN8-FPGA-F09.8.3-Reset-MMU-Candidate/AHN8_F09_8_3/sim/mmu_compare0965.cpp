#include "Vmmu_compare0965.h"
#include <iostream>
#include <cstdlib>
#include <cstdint>
Vmmu_compare0965 d;
bool pop_on_crc=false;
unsigned coincidences=0;
unsigned age=0,max_age=0,cycles=0,writes=0,unused=0,busy=0,irqs=0,tx=0;
uint32_t seed=0x170617;
uint32_t rnd(){seed^=seed<<13;seed^=seed>>17;seed^=seed<<5;return seed;}
void fail(const char *msg){
 std::cerr<<msg<<" at "<<cycles<<" address "<<std::hex<<d.req_addr<<"\n";std::exit(1);
}
bool step(){
 ++cycles;d.gpio_in=cycles*37;d.i2c_in=cycles>>2;d.audio_tick=(cycles%562==0);d.clk=0;d.eval();
 if(pop_on_crc && d.check_now){d.allow=1;d.eval();}
 if(d.mismatch&&cycles>1)fail("before edge");
 if(d.simultaneous_pop)++coincidences;
 bool done=d.commit;
 writes+=d.timer_write;unused+=d.window&&!d.timer_write;
 busy+=d.apu_busy&&d.timer_write;irqs+=d.pic_irq;
 d.clk=1;d.eval();if(d.mismatch)fail("after edge");
 if(pop_on_crc&&done){d.req_valid=0;d.allow=0;pop_on_crc=false;d.eval();}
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
 d.req_valid=0;d.pico_rx=1;d.force_slot=0;d.ext_initialized=1;d.rst=d.cold_start=1;step();
 d.rst=d.cold_start=0;
 for(int i=0;i<100000;++i){step();if(d.initialized)return;}
 fail("init timeout");
}
void uart(unsigned v){
 for(int i=0;i<10;++i){d.pico_rx=((v<<1|512)>>i)&1;for(int j=0;j<27;++j)step();}
}
unsigned crc(unsigned c,unsigned b){c^=b;for(int i=0;i<8;i++)c=((c<<1)^((c&128)?7:0))&255;return c;}
void packet(unsigned n){
 uart(0xa5);uart(n);uart(1);unsigned c=crc(crc(0,n),1);
 for(unsigned i=0;i<n;++i){unsigned b=(i*17+9)&255;uart(b);c=crc(c,b);}
 uart(c);d.pico_rx=1;for(int i=0;i<32;++i)step();
}
void boundary_case(unsigned occupancy,unsigned incoming){
 boot();transfer(0xf403,7);packet(occupancy);
 transfer(0xf402);if(d.rsp_rdata!=occupancy)fail("fill");
 d.req_addr=0xf400;d.req_write=0;d.req_valid=1;d.allow=0;d.force_slot=1;
 for(int i=0;i<12;++i)step();
 pop_on_crc=true;packet(incoming);if(pop_on_crc)fail("no coincident commit");
 d.force_slot=0;
 unsigned expected=occupancy+incoming-1;if(expected>32)expected=32;
 transfer(0xf402);if(d.rsp_rdata!=expected)fail("count at coincident pop");
 transfer(0xf401);if(bool(d.rsp_rdata&4)!=(occupancy+incoming-1>32))fail("overflow at coincident pop");
 for(unsigned i=0;i<expected;++i)transfer(0xf400);
 transfer(0xf402);if(d.rsp_rdata!=0)fail("drain");
}
int main(){
 boot();
 // Fill all 4 KiB resident program RAM and check exact readback.
 transfer(0xf001,1);
 for(unsigned off=0;off<4096;++off)transfer(0x1000+off,(off^(off>>4)^(off>>8)^0xa5)&255);
 for(unsigned off=0;off<4096;++off){
  transfer(0x1000+off);
  if(d.rsp_rdata!=((off^(off>>4)^(off>>8)^0xa5)&255))fail("resident RAM readback");
 }
 // Overlay-disabled writes must not modify the resident page.
 transfer(0xf001,0);transfer(0x1fff,0x55);transfer(0x1fff);
 if(d.rsp_rdata!=0)fail("overlay zero read");
 transfer(0xf001,1);transfer(0x1fff);
 if(d.rsp_rdata!=0xaa)fail("overlay write changed resident RAM");
 // Exhaust the logical map with overlay disabled/enabled, and valid/invalid bank.
 for(int pass=0;pass<2;++pass){
  transfer(0xf001,pass);transfer(0xf000,pass?255:127);
  for(unsigned a=0;a<65536;++a)transfer(a);
 }
 transfer(0xf000,0);transfer(0xf001,1);
 for(unsigned v=0;v<256;++v){
  transfer(0xf801,v);transfer(0xf802,255-v);transfer(0xfa08,v&3);
  transfer(0xf800);transfer(0xf801);transfer(0xf802);transfer(0xfa08);transfer(0xfa09);
 }
 transfer(0xf382,31);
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
   case 5:a=0xf400+(x%0x16);break;
   case 6:a=0xf500+(x%0x10);break;
   case 7:a=0xf000+(x%4);break;
   case 8:a=0x1000+(x%0x1000);break;
  }
  transfer(a,(x&256)?int(x>>16)&255:-1);
 }
 // Lose memory readiness while a timer start command is waiting.
 d.req_addr=0xf307;d.req_wdata=1;d.req_write=d.req_valid=1;d.allow=0;
 for(int i=0;i<12;++i)step();
 d.ext_initialized=0;d.allow=1;step();if(!d.fault||d.timer_write)fail("fault masking");
 boot();transfer(0xf380);if(d.rsp_rdata)fail("reset");
 if(!irqs||!busy||!unused||writes<3000)fail("coverage");
 // Full, exactly one-slot deficient, and two-or-more deficient cases.
 for(unsigned count: {1u,16u,31u,32u}) {
   for(unsigned len: {1u,2u,16u,32u}) boundary_case(count,len);
 }
 if(coincidences!=16)fail("same-edge coverage");
 std::cout<<"PASS F09.6.3 MMU/commit/bridge/expansion comparison: "<<cycles<<" clocks, "<<tx<<" transactions, "
 <<writes<<" timer/PIC writes, "<<busy<<" during APU busy, "<<unused<<" unused reservations, "
 <<irqs<<" IRQ-high clocks, max pending age "<<max_age<<", readiness loss and cold restart, "<<coincidences<<" CRC + CPU pop coincidences\n";
}
