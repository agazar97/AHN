#include "Vahn8_mmu.h"
#include <iostream>
#include <cstdlib>
#include <array>
#include <cstdint>
#include "sdhc_model.hpp"
Vahn8_mmu m;
Card card;
unsigned ticks=0,checks=0,runs=0;
void expect(bool v,const char *s){
 ++checks;if(!v){std::cerr<<"FAIL "<<s<<" cycle "<<ticks<<" case "<<runs<<" fault "<<card.fault<<" selects "<<card.selects<<"\n";std::exit(1);}
}
void tick(){
 m.clk=1;m.eval();++ticks;
 m.clk=0;m.eval();
 if(m.rst||m.cold_start){
  expect(!m.sd_sclk&&m.sd_cs_n&&m.sd_mosi&&!m.sd_activity&&!m.sd_ready,"reset pins");
  card=Card();m.sd_miso=1;return;
 }
 expect(!m.ext_valid&&!m.fault,"unexpected external request or fault");
 card.tick(m);
}
void reset(bool cold){
 m.req_valid=m.commit=m.req_write=0;m.cpu_slot=1;m.ext_initialized=1;
 m.pico_rx=1;m.sd_miso=1;m.rst=1;m.cold_start=cold;tick();
 m.rst=m.cold_start=0;
 for(unsigned i=0;i<5000&&!m.initialized;i++)tick();
 expect(m.initialized,"reset did not finish");
}
unsigned xfer(unsigned addr,int value=-1,unsigned stall=0){
 m.req_addr=addr;m.req_wdata=value&255;m.req_write=value>=0;m.req_valid=1;
 for(unsigned i=0;i<10&&!m.rsp_ready;i++)tick();
 expect(m.rsp_ready,"MMIO response missing");
 unsigned data=m.rsp_rdata;
 while(stall--){tick();expect(m.rsp_ready&&m.rsp_rdata==data,"unstable stalled response");}
 m.commit=1;tick();m.commit=0;m.req_valid=m.req_write=0;
 return data;
}
uint32_t capacity(){
 uint32_t v=0;
 for(unsigned i=0;i<4;i++)v|=uint32_t(xfer(0xf508+i))<<(8*i);
 return v;
}
void begin(Card model){
 card=model;++runs;m.sd_miso=1;unsigned t=ticks;
 xfer(0xf500,1,17);
 expect(ticks-t==21&&m.sd_activity&&!m.sd_ready,"start only at commit");
 expect(xfer(0xf501)==1&&xfer(0xf503)==0&&capacity()==0,"busy, no stale error or capacity");
}
void finish(unsigned err,unsigned frames){
 unsigned t=ticks;
 while(m.sd_activity&&ticks-t<50000000)tick();
 expect(!m.sd_activity&&m.sd_cs_n&&m.sd_mosi&&!m.sd_sclk,"bounded return to idle");
 expect(card.selects==frames&&card.high==8,"command count or trailer");
 expect(xfer(0xf501)==(err?12:6)&&xfer(0xf503)==err,"terminal status / error");
 expect(bool(m.sd_ready)==!err,"diagnostic READY");
 expect(capacity()==(err?0U:(card.size+1)*1024),"wrong sector count");
 xfer(0xf501,4);expect(xfer(0xf501)==(err?8:2),"done W1C");
 xfer(0xf501,8);expect(xfer(0xf501)==(err?0:2)&&xfer(0xf503)==err,"failed W1C");
 if(card.fault==Card::Forever){
  expect(card.attempts==4096&&ticks-t>=27000000,"ACMD41 timeout too short");
  std::cout<<"PASS 4096 idle ACMD41 replies, bounded timeout after "<<ticks-t<<" test clocks\n";
 }
}
using Sector=std::array<unsigned,512>;
void set_address(uint32_t n){
 for(unsigned i=0;i<4;i++)xfer(0xf504+i,(n>>(8*i))&255);
}
void check_sector(const Sector &want){
 for(unsigned i=0;i<512;i++)expect(xfer(0xf600+i,-1,i%3)==want[i],"sector mismatch or failed transaction published");
}
void read_start(uint32_t lba,Card::ReadFault fault){
 set_address(lba);
 card.expected_lba=lba;card.read_fault=fault;
 xfer(0xf500,2,19);
 expect(m.sd_activity&&!m.sd_cs_n&&xfer(0xf501)==3&&xfer(0xf503)==0,"CMD17 start");
 expect(capacity()==(card.size+1)*1024,"lost capacity while reading");
}
void read_test(Sector &expected,uint32_t lba,Card::ReadFault fault=Card::Valid,unsigned error=0){
 unsigned prev=card.reads;
 read_start(lba,fault);
 unsigned t=ticks;
 xfer(0xf500,1);xfer(0xf500,2);xfer(0xf500,3);xfer(0xf501,12);
 for(int i=0;i<4;i++){
  xfer(0xf504+i,0xa0+i);
  expect(xfer(0xf504+i)==((lba>>(i*8))&255),"LBA changed during read");
 }
 if(fault==Card::Valid||fault==Card::BadLow||fault==Card::Corrupt){
  // Exercise every buffer address while the card is streaming bytes.
  for(unsigned i=0;i<16000;i++)tick();
  for(unsigned i=0;i<512;i++){
   xfer(0xf600+i,i^0x5a);expect(xfer(0xf600+i)==255,"busy buffer leaked");
  }
 }
 while(m.sd_activity&&ticks-t<5100000)tick();
 expect(!m.sd_activity&&m.sd_cs_n&&!m.sd_sclk&&m.sd_mosi,"unbounded CMD17");
 expect(card.reads==prev+1,"unexpected physical transfer count");
 bool ready=error!=6;
 expect(xfer(0xf501)==(error?(ready?14:12):6)&&xfer(0xf503)==error,"READ status or error");
 expect(capacity()==(ready?(card.size+1)*1024:0),"READ capacity");
 if(!error)for(unsigned i=0;i<512;i++)expected[i]=Card::sector_byte(lba,i,fault==Card::Plain);
 check_sector(expected);
 xfer(0xf501,12);
 expect(xfer(0xf501)==(ready?2:0)&&xfer(0xf503)==error,"READ sticky flags");
}
void read_suite(){
 begin(Card(Card::Good,0xffff,0,0,0));finish(0,6);
 Sector expected{};
 for(unsigned i=0;i<512;i++){expected[i]=i%251;xfer(0xf600+i,expected[i]);}
 read_test(expected,0);
 read_test(expected,1);
 read_test(expected,0x01234567);
 read_test(expected,0x03ffffff);
 unsigned n=card.reads;
 for(uint32_t bad:{0x4000000U,0x4000001U,0x8000000U,0x80000000U,0xffffffffU}){
  set_address(bad);xfer(0xf500,2);
  expect(xfer(0xf501)==14&&xfer(0xf503)==4&&card.reads==n,"range check");
 }
 xfer(0xf502,1);set_address(0);xfer(0xf500,3);
 expect(xfer(0xf501)==14&&xfer(0xf503)==5&&card.reads==n,"WRITE must stay disabled");
 check_sector(expected);
 std::cout<<"PASS CMD17 zero, adjacent, mixed-byte and final SDHC LBAs, 5 range errors, WRITE inhibited\n";
 // Preserve CPU edits to the visible bank across all failure paths.
 xfer(0xf6ff,0xd3);expected[255]=0xd3;
 read_test(expected,7,Card::Illegal,3);
 read_test(expected,7,Card::Address,7);
 read_test(expected,7,Card::ErrorToken,7);
 read_test(expected,7,Card::BadHigh,7);
 read_test(expected,7,Card::BadLow,7);
 read_test(expected,7,Card::Corrupt,7);
 read_test(expected,7);
 read_test(expected,8,Card::Silent,6);
 xfer(0xf500,2);expect(xfer(0xf501)==12&&xfer(0xf503)==2,"timeout must require INIT");
 begin(Card(Card::Good,0x356a,0,1,1));finish(0,6);
 set_address((0x356a+1)*1024);xfer(0xf500,2);
 expect(xfer(0xf503)==4&&card.reads==0,"non-power-of-two boundary");
 read_test(expected,(0x356a+1)*1024-1);
 read_test(expected,13,Card::Missing,6);
 begin(Card(Card::Good,0x3fff,0,1,0));finish(0,6);
 check_sector(expected);
 card.gap=15;card.token_gap=8191;
 read_test(expected,0x8001);
 std::cout<<"PASS 8 CMD17 failure injections, atomic buffer preservation, delayed response/token limits and recovery\n";
 // With zero gap and zero token delay, 523 bytes including the trailer.
 for(unsigned stop:{200U,3520U,4280U,155000U,292400U,293700U}){
  begin(Card(Card::Good,0x3fff,0,0,0));finish(0,6);
  read_start(4,Card::Valid);
  for(unsigned i=0;i<stop;i++)tick();
  expect(m.sd_activity,"abort outside transfer");
  reset(false);expect(!m.sd_ready&&!capacity()&&xfer(0xf501)==0,"warm abort");
  expected.fill(0);check_sector(expected);
 }
 begin(Card(Card::Good,0x3fff,0,0,0));finish(0,6);
 read_test(expected,5);read_test(expected,6);
 std::cout<<"PASS 6 READ resets spanning command through trailer, post-reset reads and all 512 bytes verified\n";
}
void write_start(uint32_t lba,Card::WriteFault fault){
 set_address(lba);card.expected_lba=lba;card.write_fault=fault;card.next=59;
 xfer(0xf502,2);xfer(0xf500,3,21);
 expect(m.sd_activity&&!m.sd_cs_n&&xfer(0xf501)==3&&xfer(0xf503)==0,"WRITE start");
 expect(capacity()==(card.size+1)*1024,"lost capacity while writing");
}
void write_test(const Sector &src,uint32_t lba,Card::WriteFault fault=Card::Ok,unsigned err=0){
 unsigned prev=card.write_count,mode=card.crc_enables,status=card.status_count;
 write_start(lba,fault);
 unsigned t=ticks;
 // The current transfer has already latched permission. Changing CONTROL
 // can disarm the next transfer but must not truncate this one.
 xfer(0xf502,0);xfer(0xf500,1);xfer(0xf500,2);xfer(0xf500,3);
 for(unsigned i=0;i<4;i++){
  xfer(0xf504+i,0xa0+i);expect(xfer(0xf504+i)==((lba>>(i*8))&255),"WRITE LBA lock");
 }
 if(fault==Card::Ok || fault==Card::CRCReject){
  for(int i=0;i<38000;i++)tick();
  for(unsigned i=0;i<512;i++){
   xfer(0xf600+i,src[i]^255);expect(xfer(0xf600+i)==255,"WRITE buffer access");
  }
 }
 while(m.sd_activity&&ticks-t<20000000)tick();
 expect(!m.sd_activity&&m.sd_cs_n&&!m.sd_sclk&&m.sd_mosi,"unbounded WRITE");
 bool ready=err!=6;
 expect(xfer(0xf501)==(err?(ready?14:12):6)&&xfer(0xf503)==err,"WRITE status/error");
 expect(capacity()==(ready?(card.size+1)*1024:0),"WRITE capacity");
 expect(card.crc_enables==mode+1&&card.write_count==prev+(fault!=Card::NoCRCMode),"WRITE count or retry");
 bool expect_status=(fault==Card::Ok||fault>=Card::StatusSilent);
 expect(card.status_count==status+expect_status,"CMD13 count");
 expect(xfer(0xf502)==0,"write permission did not clear");
 check_sector(src);
 if(fault==Card::Ok || fault>=Card::NoAck)
  for(unsigned i=0;i<512;i++)expect(card.collected[i]==src[i],"MOSI payload differs");
 xfer(0xf501,4);
 expect(xfer(0xf501)==(err?(ready?10:8):2),"WRITE done W1C");
 xfer(0xf501,8);
 expect(xfer(0xf501)==(ready?2:0)&&xfer(0xf503)==err,"WRITE failed W1C");
}
void write_suite(){
 reset(false);
 auto reject=[](uint32_t lba,unsigned ctrl,unsigned err){
  unsigned n=card.selects;
  set_address(lba);xfer(0xf502,ctrl);xfer(0xf500,3);
  expect(xfer(0xf501)==(m.sd_ready?14:12)&&xfer(0xf503)==err&&card.selects==n,"local WRITE rejection");
 };
 reject(0,2,2);
 for(unsigned mask:{0x10,0x20,0x30}){
  Card c(Card::Good,0x3fff,0,0,0);c.protected_bits=mask;begin(c);finish(0,6);
  reject(1,3,5);
  Sector tmp{};read_test(tmp,1);
 }
 begin(Card(Card::Good,0xffff,0,0,0));finish(0,6);
 reject(0,0,5);reject(7,1,5);
 reject(0x04000000,0,4);reject(0xffffffff,3,4);
 std::cout<<"PASS write enable, CSD permanent and temporary locks, range and readiness priority, reads on protected media\n";
 Sector src{},blank{};
 auto fill=[&](unsigned seed){
  for(unsigned i=0;i<512;i++){
   src[i]=seed<256?seed:((i*73+seed+(i>>8)*47)&255);
   xfer(0xf600+i,src[i],i%4);
  }
 };
 auto verify=[&](uint32_t lba,const Sector &want){
  for(unsigned i=0;i<512;i++)xfer(0xf600+i,want[i]^255);
  read_start(lba,Card::Valid);
  unsigned t=ticks;
  while(m.sd_activity&&ticks-t<1000000)tick();
  expect(xfer(0xf501)==6&&xfer(0xf503)==0,"readback failed");check_sector(want);
 };
 // Only simulated media is ever written, including LBA zero.
 fill(0);card.busy_bytes=0;write_test(src,0);verify(0,src);
 fill(255);card.busy_bytes=5;write_test(src,0x03ffffff);verify(0x03ffffff,src);
 fill(317);card.gap=15;card.ack_delay=15;card.pre_busy=4;card.busy_bytes=1024;
 write_test(src,0x01234567);verify(0x01234567,src);
 Sector prior=src;
 card.gap=0;card.ack_delay=0;card.pre_busy=0;card.busy_bytes=3;
 fill(900);write_test(src,0x01234567);verify(0x01234567,src);
 verify(0,blank);
 fill(419);write_test(src,0x01234568);verify(0x01234568,src);
 expect(card.media.size()==4&&prior!=src,"independent sector storage");
 std::cout<<"PASS CMD59/24/13 and CMD17 readback, both RAM banks, 5 writes including overwrite, 32 GiB boundary and delayed ACK/busy\n";
 struct Trial {Card::WriteFault fault;unsigned err;};
 const Trial bad[]={{Card::NoCRCMode,3},{Card::CmdError,7},{Card::CRCReject,7},
  {Card::WriteReject,7},{Card::InvalidAck,7},{Card::StatusR1,7},{Card::StatusFail,7},
  {Card::StatusWP,5},{Card::Locked,5},{Card::NoCmd,6},{Card::GapTimeout,6},
  {Card::NoAck,6},{Card::StuckBusy,6},{Card::StatusSilent,6}};
 for(auto c:bad){
  if(!m.sd_ready){begin(Card(Card::Good,0x3fff,0,0,0));finish(0,6);}
  fill(500+unsigned(c.fault));
  write_test(src,31,c.fault,c.err);
  if(c.err==6)reject(31,2,2);
  expect(bool(card.media.count(31))==(c.fault==Card::StatusSilent),"simulated commit ambiguity");
 }
 std::cout<<"PASS 14 WRITE fault cases including CRC rejection, lost response, full busy timeout and status failure without replay\n";
 // Separate aborts in CRC enable, CMD24, token, payload, CRC, programming and status.
 for(unsigned stop:{200U,5200U,9100U,146000U,297800U,300000U,303000U}){
  begin(Card(Card::Good,0x3fff,0,0,0));finish(0,6);
  write_start(21,Card::Ok);
  for(unsigned i=0;i<stop;i++)tick();
  expect(m.sd_activity,"reset outside WRITE");
  reset(false);expect(!m.sd_ready&&!capacity()&&!xfer(0xf501)&&!xfer(0xf502),"WRITE reset");
  check_sector(blank);
 }
 begin(Card(Card::Good,0x3fff,0,0,0));finish(0,6);
 reject(21,0,5);fill(771);write_test(src,21);verify(21,src);
 std::cout<<"PASS 7 warm WRITE aborts, reset clears write enable, subsequent write/read recovery\n";
}
void pic(unsigned raw,unsigned active,unsigned priority){
 expect(xfer(0xf380)==raw&&xfer(0xf381)==0,"PIC raw");
 expect(xfer(0xf384)==active&&xfer(0xf385)==0,"PIC active");
 expect(xfer(0xf386)==priority&&bool(m.pic_irq)==bool(active),"PIC priority or CPU IRQ");
}
void irq_wait(unsigned status,unsigned error){
 unsigned t=ticks;
 while(m.sd_activity&&ticks-t<1000000){
  expect(!m.pic_irq,"early IRQ during transfer");tick();
 }
 expect(!m.sd_activity&&m.pic_irq,"missing terminal IRQ");
 expect(xfer(0xf501)==status&&xfer(0xf503)==error,"IRQ status/error");
 pic(64,64,6);
}
void irq_suite(){
 reset(true);pic(0,0,255);
 // Local protection failure, local interrupt disabled, then late enables.
 xfer(0xf500,3);expect(xfer(0xf501)==12&&xfer(0xf503)==2,"not initialized");
 pic(0,0,255);
 xfer(0xf502,1);pic(64,0,255);
 xfer(0xf382,64);pic(64,64,6);
 xfer(0xf382,0);pic(64,0,255);
 xfer(0xf382,64);xfer(0xf502,2);pic(0,0,255);
 xfer(0xf502,1);pic(64,64,6);
 xfer(0xf380,64);xfer(0xf384,64);xfer(0xf386,6);pic(64,64,6);
 xfer(0xf501,4);expect(xfer(0xf501)==8,"failed must persist");pic(64,64,6);
 // A stalled W1C must not consume the event until the committing edge.
 m.req_addr=0xf501;m.req_wdata=8;m.req_write=m.req_valid=1;
 for(unsigned i=0;i<31;i++){tick();expect(m.pic_irq,"premature stalled acknowledgment");}
 expect(m.rsp_ready,"stalled ack missing response");
 m.commit=1;tick();m.commit=m.req_valid=m.req_write=0;
 pic(0,0,255);expect(xfer(0xf503)==2,"ack erased error");
 xfer(0xf500,0xff);xfer(0xf501,8);expect(xfer(0xf501)==4,"done must persist");
 pic(64,64,6);xfer(0xf501,4);pic(0,0,255);
 std::cout<<"PASS IRQ6 late local/PIC enable, mask, read-only PIC, both partial clears, stalled W1C\n";
 // A fresh completion must win over W1C on the same MMU commit edge.
 begin(Card(Card::Absent));
 unsigned t=ticks;
 while(!(card.selects==1&&card.high==8&&m.sd_sclk)&&ticks-t<30000)tick();
 expect(card.selects==1&&card.high==8&&m.sd_sclk,"trailer edge timeout");
 // 35 clocks to the final falling edge and one to publish the result.
 for(int i=0;i<32;i++)tick();
 expect(!m.pic_irq&&m.sd_activity,"IRQ before final trailer");
 xfer(0xf501,12);irq_wait(12,6);
 // New command replaces both flags. All pins must stay quiet until done.
 begin(Card(Card::Good,0x3fff,0,1,1));irq_wait(6,0);
 xfer(0xf501,8);pic(64,64,6);
 // All four timers and VDP must outrank storage. Their W1Cs do not
 // acknowledge storage, nor does the storage W1C clear a timer.
 xfer(0xf382,255);
 for(unsigned i=0;i<4;i++)xfer(0xf300+16*i,5);
 for(int i=0;i<32;i++)tick();
 xfer(0xf103,4);m.sprite_overflow=1;tick();m.sprite_overflow=0;
 pic(0x5f,0x5f,0);xfer(0xf102,4);
 for(unsigned i=0;i<4;i++){
  unsigned levels=0x40|(0x1e&(~0u<<(i+1)));
  pic(levels,levels,i+1);xfer(0xf306+16*i,1);
 }
 pic(64,64,6);
 xfer(0xf300,5);for(int i=0;i<32;i++)tick();
 xfer(0xf501,12);pic(2,2,1);xfer(0xf306,1);pic(0,0,255);
 std::cout<<"PASS completion beats simultaneous W1C, INIT timeout and recovery, simultaneous VDP + 4 timers + storage priority\n";
 read_start(7,Card::Valid);irq_wait(6,0);
 read_start(7,Card::BadHigh);irq_wait(14,7);
 xfer(0xf501,12);pic(0,0,255);
 set_address(7);xfer(0xf500,3);expect(xfer(0xf503)==5,"protection error");pic(64,64,6);
 unsigned n=card.selects;
 set_address(0xffffffff);xfer(0xf502,3);xfer(0xf500,3);
 expect(card.selects==n&&xfer(0xf503)==4,"local range event");pic(64,64,6);
 set_address(7);
 for(auto failure:{Card::Ok,Card::CRCReject,Card::StatusFail}){
  card.next=59;card.write_fault=failure;card.expected_lba=7;card.busy_bytes=53;
  xfer(0xf502,3);xfer(0xf500,3);xfer(0xf502,1);
  irq_wait(failure==Card::Ok?6:14,failure==Card::Ok?0:7);
  expect(xfer(0xf502)==1,"write gate changed IRQ enable");
 }
 std::cout<<"PASS IRQ6 read/write success and failure, local rejections, no premature IRQ before programming/status completion\n";
 for(bool cold:{false,true}){
  xfer(0xf382,64);xfer(0xf502,1);xfer(0xf500,0);pic(64,64,6);
  reset(cold);pic(0,0,255);
  expect(!xfer(0xf382)&&!xfer(0xf502)&&!xfer(0xf501),"stale mask or storage flags");
 }
 xfer(0xf382,64);xfer(0xf502,1);begin(Card());for(int i=0;i<8000;i++)tick();
 reset(false);pic(0,0,255);
 std::cout<<"PASS pending and in-flight IRQ6 reset, cold/warm mask and source clear\n";
}
int main(){
 m.clk=0;m.eval();reset(true);
 for(int i=0;i<256;i++){
  int want=(i>0&&i<12)?0:255;
  expect(xfer(0xf500+i)==unsigned(want),"register reset and unused addresses");
 }
 expect(xfer(0xf4ff)==255&&xfer(0xf800)==255,"window boundaries");
 std::array<unsigned,512> expected{};
 for(unsigned i=0;i<512;i++){
  expect(xfer(0xf600+i)==0,"cold clear");
  expected[i]=(i*73+19+(i>>8)*47)&255;
  xfer(0xf600+i,expected[i],i%4);
 }
 for(unsigned i=0;i<512;i++)
  expect(xfer(0xf600+i)==expected[i],"sector aliasing");
 for(unsigned i=0;i<4;i++){xfer(0xf504+i,0xa0+i);xfer(0xf508+i,0xff);}
 xfer(0xf502,0xff);expect(xfer(0xf502)==3,"control mask");
 xfer(0xf510,1);xfer(0xf5ff,3);
 for(int cmd:{0,2,3,255}){
  xfer(0xf500,cmd);
  expect(xfer(0xf501)==12&&xfer(0xf503)==((cmd==2||cmd==3)?2U:3U),"reject command");
 }
 begin(Card());
 for(unsigned i=0;i<4;i++){xfer(0xf504+i,0);expect(xfer(0xf504+i)==0xa0+i,"busy LBA");}
 xfer(0xf500,3);xfer(0xf500,1);xfer(0xf502,2);expect(xfer(0xf502)==2,"busy control");
 for(unsigned i=0;i<512;i++){
  expect(xfer(0xf600+i)==255,"busy buffer read");xfer(0xf600+i,0);
 }
 finish(0,10);
 for(unsigned i=0;i<512;i++)expect(xfer(0xf600+i)==expected[i],"busy write leaked");
 for(unsigned i=0;i<4;i++)xfer(0xf508+i,0);
 for(int cmd:{0,2,3,255}){
  xfer(0xf500,cmd);
  expect(xfer(0xf501)==14&&xfer(0xf503)==((cmd==2||cmd==3)?4U:3U)&&capacity()==0x1000000,"ready command rejection");
 }
 struct Case { Card::Fault fault; unsigned error,frames; };
 const Case faults[]={
  {Card::Absent,6,1},{Card::BadReset,7,1},{Card::Legacy,3,2},{Card::SilentEcho,6,2},
  {Card::Voltage,3,2},{Card::Echo,7,2},{Card::Prefix,3,3},{Card::OpError,7,4},
  {Card::Forever,6,8194},{Card::NotPowered,3,5},{Card::Standard,3,5},
  {Card::NoRail,3,5},{Card::NoOcr,3,5},{Card::NoCsd,7,6},{Card::SilentCsd,6,6},
  {Card::NoToken,6,6},{Card::DataError,7,6},{Card::Structure,3,6},{Card::Length,3,6},
  {Card::EndBit,7,6},{Card::CrcHigh,7,6},{Card::CrcLow,7,6}
 };
 for(auto c:faults){begin(Card(c.fault,0x3fff,0,0));finish(c.error,c.frames);}
 std::cout<<"PASS 22 failure cases including absent card, R1/R7/OCR faults, CMD9 token timeout and CRC corruption\n";
 for(unsigned size:{0xfff,0x1010,0x1fff,0x356a,0x7fff,0xffff,0x10000,0x3fffff}){
  begin(Card(Card::Good,size,0,15,0));finish(size<4096||size>65535?3:0,6);
 }
 begin(Card(Card::Good,0xffff,0,0,8191));finish(0,6);
 expect(capacity()==0x04000000,"32 GiB carry");
 std::cout<<"PASS capacity boundaries and byte order, last allowed R1 and data token, 32 GiB carry and oversize rejection\n";
 for(unsigned i=0;i<512;i++)expect(xfer(0xf600+i)==expected[i],"INIT altered buffer");
 for(int stop:{10,5740,9020,9700,16500,24400,33900,41700,51500,52500}){
  begin(Card(Card::Good,0x3fff,0,1));for(int i=0;i<stop;i++)tick();
  expect(m.sd_activity,"reset target not busy");
  reset(false);expect(xfer(0xf501)==0&&xfer(0xf502)==0&&xfer(0xf503)==0&&capacity()==0,"warm registers");
  for(int i=0;i<4;i++)expect(!xfer(0xf504+i),"warm LBA");
  for(int i=0;i<512;i++)expect(!xfer(0xf600+i),"warm sector clear");
 }
 begin(Card());finish(0,10);
 read_suite();
 write_suite();
 irq_suite();
 std::cout<<"PASS SD/MMU "<<checks<<" checks in "<<ticks<<" clocks, "<<runs<<" INIT starts, stalled I/O, busy masking and 10 INIT reset tests\n";
}
