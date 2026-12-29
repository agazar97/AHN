#include "Vahn8_mmu.h"
#include <cstdint>
#include <iostream>
#include <stdexcept>
static Vahn8_mmu m;
static uint64_t clocks=0, last_edge=0, start_clock=0, transfers=0, edge_total=0;
static unsigned edges=0, bits=0, mode=0, order=0, divisor=0, tx=0, rx=0, last_rx=0;
static bool watch=false,started=false;
static void check(bool ok,const char* why){if(!ok){std::cerr<<why<<" clock "<<clocks<<" mode "<<mode<<" order "<<order<<" div "<<divisor<<" edges "<<edges<<" bits "<<bits<<" tx "<<tx<<" rx "<<rx<<"\n";throw std::runtime_error(why);}}
static unsigned bit(unsigned v,unsigned i){return (v>>(order?i:7-i))&1;}
static void tick(){
 m.clk=0;m.eval();
 bool before=m.spi_sck,mosi_before=m.spi_mosi;
 m.clk=1;m.eval();++clocks;
 bool after=m.spi_sck;
 if(watch&&started&&before!=after){
  ++edges;++edge_total;
  check(edges<=16,"extra SCK edge");
  check(clocks-(edges==1?start_clock:last_edge)==divisor,"half period not exact");
  last_edge=clocks;
  bool leading=(after!=((mode>>1)&1));
  check(leading==(edges%2==1),"edge order");
  check(!m.spi_cs_n,"CS deasserted mid-byte");
  if(leading==!(mode&1)){
   check(bits<8,"more than 8 samples");
   check(mosi_before==bit(tx,bits),"MOSI sampled bit wrong");
   ++bits;
  } else if(bits<8) m.spi_miso=bit(rx,bits);
  if(edges==16){check(bits==8,"wrong sample count");watch=false;}
 }
 m.clk=0;m.eval();
}
static void ticks(unsigned n){while(n--)tick();}
static void reset(bool cold){
 watch=started=false;m.req_valid=m.commit=m.req_write=0;m.cpu_slot=1;m.ext_initialized=1;
 m.pico_rx=1;m.sd_miso=1;m.spi_miso=1;m.gpio_in=0xa5;m.i2c_in=3;m.ext_ready=1;m.ext_rsp_valid=0;
 m.rst=1;m.cold_start=cold;tick();
 check(m.spi_cs_n&&m.spi_sck==0&&m.spi_mosi==1,"safe SPI reset");
 m.rst=m.cold_start=0;for(unsigned i=0;i<6000&&!m.initialized;i++)tick();
 check(m.initialized,"init timeout");last_rx=0;
}
static unsigned xfer(unsigned addr,int value=-1,unsigned stall=0){
 m.req_addr=addr;m.req_wdata=value&255;m.req_write=value>=0;m.req_valid=1;
 for(unsigned i=0;i<50&&!m.rsp_ready;i++)tick();check(m.rsp_ready,"MMIO response missing");
 unsigned data=m.rsp_rdata;
 while(stall--){tick();check(m.rsp_ready&&m.rsp_rdata==data,"unstable stalled readback");}
 if(watch&&!started&&addr==0xf904&&value>=0){
  check(edges==0,"premature SCK");started=true;start_clock=clocks+1;
 }
 m.commit=1;tick();m.commit=0;m.req_valid=m.req_write=0;return data;
}
static void config(unsigned md,unsigned lsb,unsigned div){
 mode=md;order=lsb;divisor=div<2?2:div;
 xfer(0xf900,1|(((mode>>1)<<1)|((mode&1)<<2))|(order<<3)); // CS inactive while configuring
 check(m.spi_cs_n&&m.spi_sck==((mode>>1)&1),"mode idle level");
 xfer(0xf902,div&255);xfer(0xf903,div>>8);
 xfer(0xf900,17|(((mode>>1)<<1)|((mode&1)<<2))|(order<<3));check(!m.spi_cs_n,"manual CS assert");
}
static void begin(unsigned data,unsigned expected,unsigned stall=0){
 watch=true;started=false;edges=bits=0;tx=data;rx=expected;
 m.spi_miso=bit(rx,0);
 xfer(0xf904,tx,stall);
 check(edges==0,"SCK before start plus divider");
}
static void finish(){
 uint64_t limit=clocks+uint64_t(16)*divisor+100;
 while(watch&&clocks<limit)tick();
 check(!watch&&edges==16&&bits==8,"transfer timeout");
 check(m.spi_sck==((mode>>1)&1)&&!m.spi_cs_n,"idle polarity and manual CS hold");
 check(xfer(0xf901)==2,"DONE not set or BUSY not clear");
 check(xfer(0xf905)==rx,"RX full duplex byte");last_rx=rx;
 ticks(2*divisor+3);check(m.spi_sck==((mode>>1)&1),"idle extra edges");
 ++transfers;
}
int main(){
 m.clk=0;m.eval();reset(true);
 check(xfer(0xf900)==0&&xfer(0xf901)==0&&xfer(0xf902)==135&&xfer(0xf903)==0&&xfer(0xf905)==0&&xfer(0xf906)==0,"reset regs");
 xfer(0xf904,0x55);check(xfer(0xf901)==4&&xfer(0xf906)==1,"disabled TX error");
 xfer(0xf901,4);check(xfer(0xf906)==0&&xfer(0xf901)==0,"W1C error");
 for(unsigned md=0;md<4;++md)for(unsigned lsb=0;lsb<2;++lsb){
  config(md,lsb,2);
  for(unsigned v=0;v<256;++v){begin(v,(v*73+19)&255,3);finish();}
  xfer(0xf900,1|(((md>>1)<<1)|((md&1)<<2))|(lsb<<3));check(m.spi_cs_n,"CS deassert");
 }
 for(unsigned div:{0u,1u,3u,7u,135u,257u,65535u}){
  for(unsigned md=0;md<4;++md){
   config(md,md&1,div);begin(0x96,0x3a);finish();
  }
 }
 // Test staged low-byte commit, old RX until successful completion, and W1C.
 config(0,0,135);xfer(0xf902,7); // high-byte not committed yet
 begin(0x5a,0xc3,17);
 check(xfer(0xf905)==last_rx,"RX changed before complete");
 check(xfer(0xf901)==1,"BUSY");
 xfer(0xf900,0);xfer(0xf902,1);xfer(0xf903,0);xfer(0xf904,0x11);
 check(!m.spi_cs_n&&xfer(0xf900)==17&&xfer(0xf906)==2,"busy writes ignored/error");
 check(xfer(0xf901)==5,"BUSY+ERROR");xfer(0xf901,4);check(xfer(0xf901)==1,"W1C while busy");
 finish();xfer(0xf901,2);check(xfer(0xf901)==0,"W1C done");
 xfer(0xf903,0);divisor=7;begin(0x81,0xa9);finish();
 // Read-only, TX read and all unused F9 offsets never alias.
 check(xfer(0xf904)==255,"TX read reserved");xfer(0xf905,0);xfer(0xf906,0);
 check(xfer(0xf905)==last_rx&&xfer(0xf906)==0,"RO write");
 xfer(0xf801,0xa6);xfer(0xf802,0x5a);xfer(0xfa08,1);
 for(unsigned a=0xf907;a<=0xf9ff;++a){check(xfer(a)==255,"reserved SPI address read");xfer(a,255);}
 check(!m.spi_cs_n&&xfer(0xf900)==17&&xfer(0xf902)==7&&xfer(0xf905)==last_rx,"reserved write alias");
 check(m.gpio_out==0xa6&&m.gpio_oe==0x5a&&m.i2c_low==1,"GPIO/I2C independent");
 // Start SD initialization concurrently (no card responds); SPI must remain exact.
 config(3,1,135);begin(0x23,0xac);
 xfer(0xf500,1);check(m.sd_activity,"SD active in parallel");finish();check(m.sd_activity,"SD not affected by SPI");
 // Warm/cold mid-byte abort releases CS, resets idle state; no ghost edges.
 for(bool cold:{false,true}){
  config(3,1,7);begin(0x8e,0x71);ticks(23);reset(cold);ticks(100);
  check(m.spi_cs_n&&!m.spi_sck&&m.spi_mosi&&xfer(0xf901)==0,"reset abort safe");
  config(0,0,3);begin(0xf0,0x0f);finish();
 }
 std::cout<<"PASS SPI/MMU: "<<transfers<<" completed bytes, "<<edge_total<<" checked SCK edges (including reset-aborted bytes), "<<clocks<<" clocks; four modes, both bit orders, divisor 0/1 clamp through 65535, data, exact half-periods, stall/commit, busy/W1C/error, RX hold, staged divisor, reserved offsets, SD/GPIO/I2C independence and reset abort/recovery\n";
}
