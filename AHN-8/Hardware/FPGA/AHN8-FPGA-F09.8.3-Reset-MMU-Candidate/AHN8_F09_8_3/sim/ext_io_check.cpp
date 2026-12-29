#include "Vahn8_mmu.h"
#include <cstdint>
#include <iostream>
#include <stdexcept>
static Vahn8_mmu m;
static unsigned clocks=0, external_gpio=0xa5, slave_low=0;
static void check(bool ok,const char* why){if(!ok)throw std::runtime_error(why);}
static void eval_pins(){
 m.gpio_in=(external_gpio&~m.gpio_oe)|(m.gpio_out&m.gpio_oe);
 m.i2c_in=(~(m.i2c_low|slave_low))&3;
 m.eval();
}
static void tick(){
 m.clk=0;eval_pins();m.clk=1;eval_pins();m.clk=0;eval_pins();++clocks;
}
static void ticks(unsigned n){while(n--)tick();}
static void reset(bool cold){
 m.req_valid=m.commit=m.req_write=0;m.cpu_slot=1;m.ext_initialized=1;
 m.pico_rx=1;m.sd_miso=1;m.rst=1;m.cold_start=cold;tick();
 check(m.gpio_oe==0&&m.gpio_out==0&&m.i2c_low==0,"reset must release pins");
 m.rst=m.cold_start=0;slave_low=0;
 for(unsigned i=0;i<6000&&!m.initialized;i++)tick();
 check(m.initialized,"reset init");ticks(3);
}
static unsigned xfer(unsigned addr,int value=-1,unsigned stall=0){
 m.req_addr=addr;m.req_wdata=value&255;m.req_write=value>=0;m.req_valid=1;
 unsigned output=m.gpio_out,oe=m.gpio_oe,low=m.i2c_low;
 for(unsigned i=0;i<30&&!m.rsp_ready;i++)tick();
 check(m.rsp_ready,"MMIO response missing");
 unsigned data=m.rsp_rdata;
 while(stall--){tick();check(m.rsp_ready&&m.rsp_rdata==data,"unstable stalled response");
  check(m.gpio_out==output&&m.gpio_oe==oe&&m.i2c_low==low,"premature pin change");}
 m.commit=1;tick();m.commit=0;m.req_valid=m.req_write=0;
 return data;
}
static void drive(unsigned value){xfer(0xfa08,value,3);check(m.i2c_low==(value&3),"I2C mask");}
static unsigned sample(){return xfer(0xfa09);}
static void start(){
 drive(0);check(sample()==3,"bus idle");
 drive(1);check(sample()==2,"START");
 drive(3);check(sample()==0,"start low");
}
static unsigned write_byte(unsigned v,bool ack){
 unsigned decoded=0;
 for(int bit=7;bit>=0;--bit){
  unsigned low=(v&(1u<<bit))?0:1;
  drive(2|low);check(!(sample()&2),"clock low");
  drive(low);unsigned s=sample();check(s&2,"clock high");decoded=(decoded<<1)|(s&1);
  drive(2|low);
 }
 drive(2); // release SDA before ninth clock
 slave_low=ack?1:0;drive(0);unsigned got=sample()&1;
 check(got==unsigned(!ack),"ACK/NACK sample");drive(2);slave_low=0;
 return decoded;
}
static unsigned read_byte(unsigned v,bool ack){
 unsigned decoded=0;drive(2);
 for(int bit=7;bit>=0;--bit){
  slave_low=(v&(1u<<bit))?0:1;drive(0);
  unsigned s=sample();check(s&2,"read clock");decoded=(decoded<<1)|(s&1);drive(2);
 }
 slave_low=0;drive(ack?3:2);drive(ack?1:0);
 check((sample()&1)==unsigned(!ack),"master ACK/NACK");drive(2);return decoded;
}
static void stop(){
 drive(3);drive(1);check(sample()==2,"STOP setup");
 drive(0);check(sample()==3,"STOP release");
}
int main(){
 m.clk=0;m.eval();reset(true);
 check(xfer(0xf800)==0xa5&&xfer(0xf801)==0&&xfer(0xf802)==0,"GPIO reset");
 check(xfer(0xfa08)==0&&sample()==3,"I2C reset");
 for(unsigned i=0;i<256;++i){
  xfer(0xf801,i,4);check(m.gpio_out==i,"output latch");
  unsigned dir=(i*17)&255;xfer(0xf802,dir,6);check(m.gpio_oe==dir,"direction");
  external_gpio=255-i;ticks(3);
  check(xfer(0xf800)==((external_gpio&~dir)|(i&dir)),"pin readback");
  check(xfer(0xf801)==i&&xfer(0xf802)==dir,"latch readback");
 }
 xfer(0xf800,0);xfer(0xfa09,0);check(m.gpio_out==255&&m.gpio_oe==239&&m.i2c_low==0,"read-only ignored");
 for(unsigned page: {0xf8u,0xf9u,0xfau,0xfbu}){
  for(unsigned i=0;i<256;++i){
   if((page==0xf8&&i<3)||(page==0xfa&&(i==8||i==9)))continue;
   unsigned a=(page<<8)|i;check(xfer(a)==255,"bad reserved read");xfer(a,0);
   check(m.gpio_out==255&&m.gpio_oe==239&&m.i2c_low==0,"reserved alias write");
  }
 }
 std::cout<<"PASS 256 GPIO output/direction patterns and sampled pin readback; exact reserved decode, stalled commit, read-only registers\n";
 // Software-generated address, ACK, repeated START, read, NACK and STOP.
 start();check(write_byte(0xd0,true)==0xd0,"address byte");
 check(write_byte(0x00,true)==0,"register byte");
 drive(2);drive(0);drive(1);drive(3); // repeated START
 check(write_byte(0xd1,true)==0xd1,"read address");
 check(read_byte(0x69,false)==0x69,"read data");stop();
 start();check(write_byte(0xa0,false)==0xa0,"EEPROM NACK");stop();
 drive(2);slave_low=2;drive(0);check(sample()==1,"clock stretch must be readable");
 ticks(11);check(sample()==1,"stretch duration");slave_low=0;ticks(3);check(sample()==3,"stretch release");
 slave_low=1;ticks(3);check(sample()==2,"external SDA low despite release");slave_low=0;
 drive(3);xfer(0xf802,255);reset(false);check(sample()==3&&xfer(0xf802)==0,"warm release");
 drive(3);xfer(0xf802,255);reset(true);check(sample()==3&&xfer(0xf802)==0,"cold release");
 std::cout<<"PASS I2C line-level transaction, repeated START, ACK/NACK, read, stretch, warm/cold release; "<<clocks<<" sys clocks\n";
}
