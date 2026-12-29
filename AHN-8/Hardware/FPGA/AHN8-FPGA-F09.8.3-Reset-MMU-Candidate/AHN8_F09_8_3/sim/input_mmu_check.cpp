// Connect the portable Pico firmware to the real FPGA pins in simulation.
#include "Vahn8_mmu.h"
#include <vector>
#include <cstdlib>
#include <iostream>
extern "C" {
#include "../pico/bridge.h"
}
using Bytes=std::vector<uint8_t>;
Vahn8_mmu m;
unsigned ticks,checks,led;
void check(bool ok,const char *label){
 ++checks;
 if(!ok){std::cerr<<"FAIL "<<label<<" tick "<<ticks<<" check "<<checks<<"\n";std::exit(1);}
}
void run(unsigned n=1){
 while(n--){m.clk=1;m.eval();m.clk=0;m.eval();ticks++;}
}
void reset(bool cold){
 m.req_valid=m.commit=m.req_write=0;m.cpu_slot=1;m.ext_initialized=1;
 m.pico_rx=m.sd_miso=m.rst=1;m.cold_start=cold;run(3);
 m.rst=m.cold_start=0;run(5000);
 check(m.initialized&&m.pico_tx&&!m.pic_irq,"reset");
}
unsigned start(unsigned a,int v=-1){
 m.req_addr=a;m.req_wdata=v&255;m.req_valid=1;m.req_write=v>=0;
 for(unsigned i=0;i<10&&!m.rsp_ready;i++)run();
 check(m.rsp_ready&&!m.fault&&!m.ext_valid,"MMIO response");return m.rsp_rdata;
}
void finish(){m.commit=1;run();m.commit=m.req_valid=m.req_write=0;}
unsigned io(unsigned a,int v=-1,unsigned delay=0){
 unsigned d=start(a,v);run(delay);
 check(m.rsp_ready&&d==m.rsp_rdata,"stall");finish();return d;
}
void send(uint8_t v,unsigned period=27,bool badstop=false){
 for(int i=0;i<10;i++){m.pico_rx=(((v<<1)|(badstop?0:512))>>i)&1;run(period);}
}
uint8_t crc(const Bytes &b){
 unsigned c=0;
 for(auto d:b){c^=d;for(int j=0;j<8;j++)c=((c<<1)^((c&128)?7:0))&255;}
 return c;
}
void packet(uint8_t type,Bytes v,bool bad=false,unsigned period=27){
 Bytes body={(uint8_t)v.size(),type};
 body.insert(body.end(),v.begin(),v.end());
 send(0xa5,period);for(auto d:body)send(d,period);send(crc(body)^bad,period);
 m.pico_rx=1;run(32);
}
extern "C" void send_bytes(const uint8_t *b,size_t n){while(n--)send(*b++);}
extern "C" void keyboard_leds(uint8_t v){led=v;}
void drain(Bytes bytes){
 check(io(0xf402)==bytes.size(),"count");
 for(auto v:bytes)check(io(0xf400,-1,19)==v,"FIFO data");
 check(io(0xf402)==0&&io(0xf400)==0,"FIFO drained");
}
void command(uint8_t cmd,Bytes reply,bool fail=false){
 io(0xf404,cmd,21);
 check(m.pico_tx,"idle before command");run(14);
 Bytes b;
 for(int k=0;k<5;k++){
  check(!m.pico_tx,"start");uint8_t v=0;
  for(int j=0;j<8;j++){run(27);v|=m.pico_tx<<j;}
  run(27);check(m.pico_tx,"stop");run(27);b.push_back(v);
 }
 check(b==Bytes{0xa5,1,16,cmd,crc({1,16,cmd})},"command wire data");
 check(!(io(0xf401)&16),"command busy");
 for(auto byte:b)bridge_byte(byte,ticks/27000);
 check((io(0xf401)&24)==(fail?24:16),"reply status");drain(reply);
 if(fail)io(0xf401,8);
}
int main(){
 reset(true);
 check(io(0xf401)==16&&io(0xf403)==4&&io(0xf404)==255&&io(0xf4ff)==255,"defaults");
 io(0xf403,7);io(0xf382,0x60);
 packet(1,{0x1c,0xa5},true);
 check(m.pic_irq&&io(0xf402)==0&&io(0xf386)==5,"CRC rejection IRQ5");
 io(0xf401,8);check(!m.pic_irq,"error W1C");
 for(auto bad:Bytes{0,2,3,4,0x11,0xfe}){
  packet(bad,{2});check(io(0xf401)==24,"invalid type/length/value");io(0xf401,8);
 }
 packet(2,{2,0,0,1});check(m.pic_irq,"invalid pad");io(0xf401,8);
 send(0xa5);send(33);check(m.pic_irq,"oversized");io(0xf401,8);
 send(0xa5);run(21*27000);check(m.pic_irq,"gap");io(0xf401,8);
 send(0,27,true);m.pico_rx=1;run(50);check(m.pic_irq,"bad stop");io(0xf401,8);
 io(0xf403,3);packet(1,{4,5});drain({});io(0xf403,7);
 check(start(0xf400)==0,"captured empty");packet(1,{0xa5},false,26);
 check(m.rsp_rdata==0,"empty read stall");finish();drain({0xa5});
 packet(1,{0x77},false,28);drain({0x77});
 Bytes a(32);
 for(int i=0;i<32;i++)a[i]=i;
 for(int n=0;n<6;n++){
  packet(1,{42,43});packet(1,a);packet(1,a,true);packet(1,{44});
  check(io(0xf401)==31,"full and overflow");
  io(0xf401,12);check(io(0xf401)==19,"selective W1C");
  Bytes expected={42,43};expected.insert(expected.end(),a.begin(),a.end()-2);
  drain(expected);
 }
 packet(1,a);drain(a);
 check(!m.pic_irq,"IRQ cleared");
 std::cout<<"PASS sync, CRC, invalid reports, UART framing, timeout, RX enable, 26/27/28 clocks per bit, 32-byte wrap, overflow and stalled reads\n";
 packet(1,{0x16});io(0xf502,1);io(0xf500,2);run(100);
 check((io(0xf380)&96)==96&&io(0xf386)==5,"IRQ5 before 6");drain({0x16});
 check(io(0xf386)==6,"IRQ6 retained");io(0xf501,12);check(!m.pic_irq,"ack");
 io(0xf415,3);packet(2,{0,0x23,0xf1,1});packet(2,{1,0x45,6,1});run(108000);
 check(io(0xf414)==51&&io(0xf386)==5,"gamepad irq");
 io(0xf414,1);check(io(0xf414)==50,"pad W1C");io(0xf414,2);
 check(!m.pic_irq&&io(0xf412)==0x45&&start(0xf410)==0x23,"snapshot");
 packet(2,{0,0xbb,0x0c,1});packet(2,{1,0x10,0x0d,1});run(108000);
 check(m.rsp_rdata==0x23,"snapshot held");finish();
 check(io(0xf411)==1&&io(0xf413)==6&&io(0xf411)==12&&io(0xf413)==13,"independent high bytes");
 packet(2,{0,0xff,0xff,0});run(108000);check(!io(0xf410)&&io(0xf414)==35,"disconnect");
 std::cout<<"PASS IRQ5 priority over storage IRQ6, independent snapshots across 4 ms samples, gamepad W1C and disconnect\n";
 reset(false);keyboard_connected(true);
 check(io(0xf401)==48,"keyboard plugged");
 uint8_t keys[]={2,0,4,0x52,0,0,0,0},empty[8]={};
 keyboard_report(keys,8);keyboard_report(keys,8);keyboard_report(empty,8);
 drain({0x12,0x1c,0xe0,0x75,0xf0,0x1c,0xe0,0xf0,0x75,0xf0,0x12});
 uint8_t special[]={0,0,0x46,0x48,0,0,0,0};
 keyboard_report(special,8);keyboard_report(empty,8);
 drain({0xe0,0x12,0xe0,0x7c,0xe1,0x14,0x77,0xe1,0xf0,0x14,0xf0,0x77,0xe0,0xf0,0x7c,0xe0,0xf0,0x12});
 command(0xee,{0xee});command(0xed,{0xfa});command(5,{0xfa});check(led==5,"LED");
 command(0xf0,{0xfa});command(0,{0xfa,2});command(0xf5,{0xfa});keyboard_report(keys,8);drain({});
 command(0xf4,{0xfa});command(0xff,{0xfa,0xaa});command(0xf1,{0xfe},true);
 keyboard_connected(false);check(io(0xf401)==24,"unplug");io(0xf401,8);command(0xee,{0xfe},true);
 io(0xf404,0xff);io(0xf404,0xee);check(io(0xf401)==8,"busy reject");io(0xf401,8);
 run(98*27000);check(io(0xf401)==0,"timeout early");run(2*27000);check(io(0xf401)==24,"timeout");
 std::cout<<"PASS Pico C to FPGA UART, key make/break, modifiers, Print Screen, Pause, duplex commands, busy and 100 ms timeout\n";
 reset(false);
 uint8_t desc[]={5,1,9,5,0xa1,1,0x85,7,9,0x30,9,0x31,0x15,0x81,0x25,127,0x75,8,0x95,2,0x81,2,
  9,0x39,0x15,0,0x25,7,0x75,4,0x95,1,0x81,0x42,5,9,0x19,1,0x29,12,0x25,1,0x75,1,0x95,12,0x81,2,0xc0};
 check(!pad_mount(0,desc,sizeof desc-1)&&pad_mount(0,desc,sizeof desc)&&pad_mount(1,desc,sizeof desc),"HID descriptor");
 uint8_t padA[]={7,0,0,0x21,0x10},padB[]={7,129,127,0x18,2};
 pad_report(0,padA,5);pad_report(1,padB,5);run(108000);
 check(io(0xf410)==0x94&&io(0xf411)==1&&io(0xf412)==0x61&&io(0xf413)==8,"Pico pads");
 reset(false);announce();run(108000);check(io(0xf414)==51,"reattach heartbeat");
 pad_remove(0);pad_remove(1);run(108000);check(io(0xf414)==3&&!io(0xf412),"unmount");
 std::cout<<"PASS HID descriptors, report ID, signed X/Y, hat, nonaligned buttons and reannouncement after warm reset. "<<checks<<" checks in "<<ticks<<" clocks\n";
}
