#include "Vahn8_psram_engine.h"
#include "psram_model.hpp"
#include <random>
#include <iostream>
using D=Vahn8_psram_engine;
struct Bench{
 D d;PsramModel p;
 void tick(){d.clk=0;p.drive(d);d.eval();p.sample(d);d.clk=1;d.eval();}
 void init(){d.rst=1;d.lock_ok=1;d.req_valid=0;tick();d.rst=0;}
 void bist(){for(unsigned i=0;i<70000000&&!d.initialized&&!d.fault;i++)tick();
 p.check(d.initialized&&!d.fault,"BIST failed");}
 void request(unsigned addr,bool wr,unsigned data=0,bool line=false,bool expected_error=false){
  d.req_addr=addr;d.req_write=wr;d.req_line=line;d.req_wdata=data;d.req_valid=1;
  for(unsigned i=0;!d.req_ready&&i<3000;i++)tick();
  p.check(d.req_ready,"request never accepted");tick();d.req_valid=0;
  for(unsigned i=0;!d.rsp_valid&&i<3000;i++)tick();
  p.check(d.rsp_valid&&d.rsp_error==expected_error,"response missing/misclassified");
  if(wr||expected_error)for(int i=0;i<4;i++)p.check(d.rsp_data[i]==0,"non-read payload leaked");
  if(!wr&&!expected_error){unsigned base=addr&~15u;for(int i=0;i<4;i++){
    uint32_t expected=0;for(int j=0;j<4;j++)expected|=uint32_t(p.ram[base+4*i+j])<<(8*j);
    p.check(d.rsp_data[i]==expected,"read mismatch");}}
  tick();p.check(!d.rsp_valid,"duplicate response");
 }
};
int main(){
 try{
  Bench b;std::fill(b.p.ram.begin(),b.p.ram.end(),0xA5);b.init();b.bist();
  b.p.check(b.p.commands==2097152,"BIST command count");
  b.p.check(b.p.channel_commands[0]==1048576&&b.p.channel_commands[1]==1048576,"BIST channel coverage");
  b.p.check(std::all_of(b.p.ram.begin(),b.p.ram.end(),[](auto v){return v==0;}),"BIST clear coverage");
  std::cout<<"PASS full 8 MiB: "<<b.p.commands<<" bursts; "<<b.p.cycle<<" user cycles"<<std::endl;
  std::mt19937 rng(0xA803);std::vector<unsigned> addresses={0,15,16,0x3fffff,0x400000,0x7fffff};
  for(unsigned i=0;i<512;i++)addresses.push_back(rng()&0x7fffff);
  for(unsigned addr:addresses){
   unsigned base=addr&~15u;uint8_t old[16];for(unsigned j=0;j<16;j++)old[j]=b.p.ram[base+j];
   b.request(base,false,0,true);uint64_t before=b.p.commands;
   b.request(addr,false);b.p.check(before==b.p.commands,"cache missed same line");
   uint8_t value=rng();b.request(addr,true,value);
   for(unsigned j=0;j<16;j++)b.p.check(b.p.ram[base+j]==(j==(addr&15)?value:old[j]),"byte mask corrupted neighbor");
   b.request(addr,false);b.request(base,false,0,true);
  }
  // Populate a distinctive line, write a different channel, then reject malformed requests.
  b.request(0x20,true,0x6A); b.request(0x2F,true,0xD5); b.request(0x20,false,0,true);
  b.request(0x400020,true,0x7B);
  auto before=b.p.commands;b.request(1,false,0,true,true);b.request(16,true,0,true,true);
  b.p.check(before==b.p.commands,"malformed command reached PHY");
  b.request(0x2F,false);
  b.p.check(before==b.p.commands,"unrelated write or malformed command evicted cached line");
  b.request(0x20,true,0x55); before=b.p.commands; b.request(0x20,false);
  b.p.check(b.p.commands==before+1,"same-line write failed to invalidate");
  std::cout<<"PASS cross-channel retention, invalidation and zero response payloads"<<std::endl;
  std::cout<<"PASS "<<addresses.size()<<" masked writes, cached reads, line reads; invalid requests"<<std::endl;
  // Interrupt a refill after two beats. Neither the old nor partial line may escape.
  b.d.req_addr=0x456780;b.d.req_write=0;b.d.req_line=0;b.d.req_valid=1;
  b.p.check(b.d.req_ready,"not ready for interrupted refill");b.tick();b.d.req_valid=0;
  for(unsigned i=0;i<100 && !(b.p.reading && b.p.beat==2);++i)b.tick();
  b.p.check(b.p.reading && b.p.beat==2,"no partial read");
  b.p.drop_read=true;
  for(unsigned i=0;i<3000&&!b.d.rsp_valid;i++)b.tick();
  b.p.check(b.d.rsp_valid&&b.d.rsp_error,"missing interrupted read error");
  for(int i=0;i<4;i++)b.p.check(!b.d.rsp_data[i],"partial data published on timeout");
  b.tick();b.p.check(!b.d.rsp_valid,"duplicate timeout");
  std::cout<<"PASS interrupted refill after two beats, zero payload"<<std::endl;
  b.p.check(b.d.fault&&!b.d.initialized&&b.d.fault_code==4,"read timeout not sticky");
  before=b.p.commands;for(unsigned i=0;i<3000;i++)b.tick();
  b.p.check(b.p.commands==before&&!b.d.req_ready,"fault replayed command");
  std::cout<<"PASS missing-read timeout and no retry"<<std::endl;
  Bench c;c.init();c.p.corrupt=true;
  for(unsigned i=0;i<16000000&&!c.d.fault;i++)c.tick();
  c.p.check(c.d.fault&&c.d.fault_code==5,"bad BIST data not detected");
  std::cout<<"PASS injected BIST corruption"<<std::endl;
  return 0;
 }catch(const std::exception& e){std::cerr<<"FAIL: "<<e.what()<<std::endl;return 1;}
}
