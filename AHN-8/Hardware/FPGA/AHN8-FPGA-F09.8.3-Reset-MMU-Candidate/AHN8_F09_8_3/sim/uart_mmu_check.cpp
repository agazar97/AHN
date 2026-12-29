#include "Vahn8_mmu.h"
#include <iostream>
#include <cstdlib>
static Vahn8_mmu m;
static unsigned long long cycles=0;
static void check(bool b,const char* s){if(!b){std::cerr<<"FAIL "<<s<<" cycle "<<cycles<<"\n";std::exit(1);}}
static void tick(){m.clk=0;m.eval();m.clk=1;m.eval();m.clk=0;m.eval();++cycles;}
static void ticks(unsigned n){while(n--)tick();}
static void reset(bool cold){
 m.req_valid=m.commit=m.req_write=0;m.cpu_slot=1;m.ext_initialized=1;
 m.pico_rx=m.sd_miso=m.spi_miso=m.uart_rx=1;m.gpio_in=0xa5;m.i2c_in=3;
 m.ext_ready=1;m.ext_rsp_valid=m.ext_error=0;m.rst=1;m.cold_start=cold;tick();
 check(m.uart_tx,"reset TX high");m.rst=m.cold_start=0;
 for(unsigned i=0;i<10000&&!m.initialized;i++)tick();
 check(m.initialized,"init timeout");
}
static unsigned begin(unsigned a,int val=-1){
 m.req_addr=a;m.req_wdata=val&255;m.req_write=val>=0;m.req_valid=1;
 for(unsigned i=0;i<100&&!m.rsp_ready;i++)tick();
 check(m.rsp_ready,"response missing");return m.rsp_rdata;
}
static void finish(){m.commit=1;tick();m.commit=m.req_valid=m.req_write=0;m.eval();}
static unsigned xfer(unsigned a,int val=-1){unsigned v=begin(a,val);finish();return v;}
static void drive(bool b,unsigned p){m.uart_rx=b;ticks(p);}
static void receive(unsigned v,unsigned p){drive(0,p);for(unsigned i=0;i<8;i++)drive((v>>i)&1,p);drive(1,p);}
int main(){
 reset(true);
 check(xfer(0xfb00)==0&&xfer(0xfb01)==0&&xfer(0xfb02)==176&&xfer(0xfb03)==0,"reset regs");
 // Exact decode: all FB08..FBFF remain unmapped.
 for(unsigned a=0xfb08;a<=0xfbff;a++){check(xfer(a)==255,"unmapped read");xfer(a,0xff);}
 check(xfer(0xfb00)==0&&xfer(0xfb07)==0,"unmapped writes no alias");
 check(xfer(0xf800)==0xa5&&xfer(0xfa09)==3&&xfer(0xf900)==0,"other peripherals");
 xfer(0xfb02,15);xfer(0xfb03,0);xfer(0xfb00,1);ticks(4);
 check(xfer(0xfb01)==8,"TX space");
 begin(0xfb04,0xa5);for(unsigned i=0;i<100;i++){tick();check(m.uart_tx&&m.rsp_ready,"TX before commit");}
 finish();check(!m.uart_tx,"TX starts at commit");
 const unsigned p=240;
 for(unsigned bit=0;bit<10;bit++)for(unsigned k=0;k<p;k++){
  check(m.uart_tx==(bit==0?0:bit==9?1:((0xa5>>(bit-1))&1)),"serial TX bit");tick();
 }
 check(xfer(0xfb01)==8,"TX complete");
 unsigned empty=begin(0xfb05);check(empty==0,"RX empty");
 receive(0xa6,p);check(m.rsp_ready&&m.rsp_rdata==empty,"stalled response stable");finish();
 check(xfer(0xfb06)==1,"empty snapshot cannot pop later RX");
 unsigned data=begin(0xfb05);check(data==0xa6,"RX value");
 receive(0x99,p);check(m.rsp_ready&&m.rsp_rdata==data,"stalled full response stable");finish();
 check(xfer(0xfb06)==0&&xfer(0xfb07)==1,"overflow and exact pop");
 xfer(0xfb01,4);check(xfer(0xfb07)==0,"W1C");
 receive(0x55,p);check(xfer(0xfb05)==0x55&&xfer(0xfb05)==0,"read pops exactly once");
 xfer(0xfb04,0);reset(false);check(xfer(0xfb00)==0&&xfer(0xfb06)==0,"warm reset");
 std::cout<<"PASS F09.8.0 UART MMU decode, commit, stall, independent SPI/GPIO/I2C, reset\n";
}
