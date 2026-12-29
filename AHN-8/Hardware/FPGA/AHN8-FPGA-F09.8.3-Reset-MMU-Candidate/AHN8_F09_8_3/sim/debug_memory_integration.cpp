#include "Vdebug_memory_integration.h"
#include "psram_model.hpp"
#include <cassert>
#include <iostream>
using Bytes=std::vector<uint8_t>;
Bytes frame(uint8_t cmd,uint8_t seq,Bytes a={}){
 Bytes p{0x55,0xaa,1,cmd,seq,uint8_t(a.size()),0};
 p.insert(p.end(),a.begin(),a.end());uint16_t c=0xffff;
 for(size_t j=2;j<p.size();j++){c^=uint16_t(p[j])<<8;
  for(int i=0;i<8;i++)c=(c&0x8000)?(c<<1)^0x1021:c<<1;}
 p.push_back(c&255);p.push_back(c>>8);return p;
}
struct Bench{
 Vdebug_memory_integration d;PsramModel p;
 uint64_t ns=0,ms=1,sc=0;
 int phase=-1,sample=0;uint8_t oct=0;Bytes rx;
 void step(){
  auto t=std::min(ns,ms);bool s=ns==t,m=ms==t;
  bool sr=s&&!d.sys_clk,mr=m&&!d.mem_clk;
  if(mr)p.drive(d);
  d.eval();if(mr)p.sample(d);
  if(s){d.sys_clk=!d.sys_clk;ns+=10;if(sr)sc++;}
  if(m){d.mem_clk=!d.mem_clk;ms+=7;}
  d.eval();
  if(sr){
   if(phase<0){if(!d.tx){phase=0;sample=117;oct=0;}}
   else if(--sample==0){
    if(phase==0)assert(!d.tx);
    else if(phase<=8)oct|=uint8_t(d.tx)<<(phase-1);
    else{assert(d.tx);rx.push_back(oct);phase=-1;return;}
    ++phase;sample=234;
   }
  }
 }
 void tick(unsigned n){auto end=sc+n;while(sc<end)step();}
 void line(bool v,unsigned n){d.rx=v;tick(n);}
 void send(Bytes bytes){for(auto b:bytes){line(0,234);for(int i=0;i<8;i++)line((b>>i)&1,234);line(1,234);}}
 void expect(Bytes bytes){tick(60000);p.check(rx==bytes,"UART integration response mismatch");rx.clear();}
 void reset(){
  d.sys_clk=0;d.mem_clk=0;d.rx=1;d.sys_rst=1;d.mem_rst=1;d.phy_lock_ok=1;d.mem_lock_ok=1;d.button_n=1;tick(10);
  d.sys_rst=0;d.mem_rst=0;
 }
};
// First real CPU integration check: halt during BIST, then stop before
// the second instruction of the unchanged MMU diagnostic ROM.
void breakpoint_integration(){
 Bench b;b.reset();
 b.send(frame(2,1));b.expect(frame(0x82,1,{0}));
 for(unsigned i=0;i<3000000&&!b.d.debugger_halted&&!b.d.fault;i++)b.tick(1);
 b.p.check(b.d.initialized&&b.d.debugger_halted&&!b.d.fault,"startup breakpoint harness halt");
 auto read_pc=[&](uint8_t seq){
  b.send(frame(13,seq));b.tick(65000);
  b.p.check(b.rx.size()==24,"breakpoint register frame length");
  Bytes payload(b.rx.begin()+7,b.rx.end()-2);
  b.p.check(b.rx==frame(0x8d,seq,payload)&&payload[14]==1,"breakpoint register frame validity");
  b.rx.clear();return unsigned(payload[9])|(unsigned(payload[10])<<8);
 };
 b.p.check(read_pc(2)==0x10,"halt before first instruction");
 auto count=b.d.retired;
 b.send(frame(0x0a,3,{1,0x13,0}));b.expect(frame(0x8a,3,{0}));
 b.send(frame(0x11,4));b.expect(frame(0x91,4,{0,1,0x13,0}));
 b.send(frame(3,5));b.expect(frame(0x83,5,{0}));
 b.p.check(b.d.debugger_halted&&b.d.retired==count+1,"breakpoint must precede second instruction");
 b.p.check(read_pc(6)==0x13,"breakpoint PC exact");
 b.send(frame(0x11,7));b.expect(frame(0x91,7,{0,2,0x13,0}));
 b.send(frame(4,0));b.expect(frame(0x84,0,{0}));
 b.send(frame(12,8));b.expect(frame(0x8c,8,{0,1,2}));
 b.p.check(b.d.debugger_halted&&b.d.retired==count+2&&read_pc(9)==0x17,
           "STEP must execute exactly the instruction stopped at");
 b.send(frame(3,10));b.expect(frame(0x83,10,{0}));
 b.p.check(!b.d.debugger_halted&&b.d.retired>count+2,"resume after consumed breakpoint");
 std::cout<<"PASS real CPU boundary breakpoint before fetch, exact PC and retirement, STEP and RESUME\n";
 // Remote reset must retain external RAM and stop at the freshly loaded vector.
 b.send(frame(2,30));b.expect(frame(0x82,30,{0}));
 b.p.check(b.d.debugger_halted,"halt before remote reset");
 b.send(frame(15,31,{0x89,0x67,0x45,0xa5}));b.expect(frame(0x8f,31,{0}));
 b.send(frame(0x0a,32,{1,0xef,0xbe}));b.expect(frame(0x8a,32,{0}));
 b.send(frame(5,33,{0}));b.expect(frame(0x85,33,{0}));
 for(unsigned i=0;i<3000000&&(!b.d.initialized||!b.d.debugger_halted)&&!b.d.fault;i++)b.tick(1);
 b.send(frame(18,34));b.expect(frame(0x92,34,{0,0,6}));
 b.p.check(b.d.initialized&&b.d.debugger_halted&&!b.d.fault&&read_pc(35)==0x10,
           "remote reset must reach fresh reset-vector boundary");
 b.send(frame(0x11,36));b.expect(frame(0x91,36,{0,0,0xef,0xbe}));
 b.send(frame(14,37,{0x89,0x67,0x45}));b.expect(frame(0x8e,37,{0,0xa5}));
 b.send(frame(3,38));b.expect(frame(0x83,38,{0}));
 b.p.check(!b.d.debugger_halted,"resume after remote reset");
 std::cout<<"PASS remote reset, fresh vector, cleared breakpoint, retained physical PSRAM, resume\n";

}
int main(){
 try{
  breakpoint_integration();
  Bench b;b.reset();
  for(unsigned i=0;i<3000000&&!b.d.initialized&&!b.d.fault;i++)b.tick(1);
  b.p.check(b.d.initialized&&!b.d.fault,"startup");
  unsigned addr=0x456789;
  auto write=[&](unsigned a,uint8_t v,uint8_t seq){return frame(15,seq,{uint8_t(a),uint8_t(a>>8),uint8_t(a>>16),v});};
  auto read=[&](unsigned a,uint8_t seq){return frame(14,seq,{uint8_t(a),uint8_t(a>>8),uint8_t(a>>16)});};
  b.send(write(addr,0xa5,0));b.expect(frame(0x8f,0,{8}));b.p.check(b.p.ram[addr]==0,"unheld write changed memory");
  b.send(frame(2,1));b.expect(frame(0x82,1,{0}));b.p.check(b.d.debugger_halted,"halt missing");
  auto count=b.d.retired, writes=b.p.writes;
  auto bad=write(addr,0x55,2);bad.back()^=1;b.send(bad);b.expect({});b.p.check(b.p.writes==writes,"bad CRC wrote memory");
  b.send(write(0x800000,0x55,3));b.expect(frame(0x8f,3,{9}));b.p.check(b.p.writes==writes,"invalid address wrote memory");
  for(unsigned a:{0x456789u,0x3fffffu,0x400000u,0x7fffffu}){
   auto old=b.p.ram[a];uint8_t value=old^0xff;
   uint8_t left=b.p.ram[a-1],right=a==0x7fffff?0:b.p.ram[a+1];
   b.send(read(a,4));b.expect(frame(0x8e,4,{0,old}));
   b.send(write(a,value,5));b.expect(frame(0x8f,5,{0}));
   b.p.check(b.p.writes==++writes&&b.p.ram[a]==value,"write ACK without exactly one modeled byte write");
   b.p.check(b.p.ram[a-1]==left&&(a==0x7fffff||b.p.ram[a+1]==right),"neighbor modified");
   b.send(read(a,6));b.expect(frame(0x8e,6,{0,value}));
   b.p.check(b.d.retired==count&&b.d.debugger_halted&&!b.d.fault,"CPU hold changed during write");
  }
  auto regwrite=[&](unsigned idx,unsigned value,unsigned seq){return frame(16,seq,{uint8_t(value),uint8_t(value>>8),uint8_t(idx)});};
  auto regread=[&](unsigned seq){
   b.send(frame(13,seq));b.tick(65000);
   b.p.check(b.rx.size()==24,"register reply size");
   Bytes payload(b.rx.begin()+7,b.rx.end()-2);
   b.p.check(b.rx==frame(0x8d,seq,payload)&&payload.size()==15&&payload[0]==0&&payload[14]==1,"register reply CRC/validity");
   b.rx.clear();return payload;
  };
  auto original=regread(20), expected=original;
  auto apply=[&](unsigned idx,unsigned val){
   if(idx<8)expected[1+idx]=val;
   else if(idx<10){unsigned offset=9+2*(idx-8);expected[offset]=val;expected[offset+1]=val>>8;}
   else expected[13]=(expected[13]&0x60)|val;
   b.send(regwrite(idx,val,21));b.expect(frame(0x90,21,{0}));
   b.p.check(regread(22)==expected,"architectural write did not match or changed other registers");
   b.p.check(b.d.retired==count&&b.d.debugger_halted&&b.p.writes==writes,"register write caused execution or PSRAM write");
  };
  auto regbad=regwrite(8,0xface,23);regbad.back()^=1;b.send(regbad);b.expect({});
  b.send(regwrite(10,32,24));b.expect(frame(0x90,24,{9}));
  b.p.check(regread(25)==original,"malformed register command changed state");
  for(unsigned i=0;i<11;i++)apply(i,i<8?0x90+i:i==8?0xabcd:i==9?0xdcba:0x1f);
  for(unsigned i=0;i<11;i++)apply(i,i<8?original[i+1]:i==10?(original[13]&31):(original[9+2*(i-8)]|(original[10+2*(i-8)]<<8)));
  b.p.check(regread(26)==original,"restoration mismatch");
  b.send(frame(3,7));b.expect(frame(0x83,7,{0}));b.p.check(!b.d.debugger_halted,"resume missing");
  b.send(write(addr,0x11,8));b.expect(frame(0x8f,8,{8}));b.p.check(b.p.writes==writes,"post-resume write");
  b.send(regwrite(8,0x1234,27));b.expect(frame(0x90,27,{8}));
  std::cout<<"PASS end-to-end serial WRITE_REG / READ_REGS for all eleven selectors, CRC/range/hold rejection, exact state restoration, no extra retirement or PSRAM writes\n";
  std::cout<<"PASS end-to-end serial WRITE_MEM / READ_MEM through monitor, arbiter, CDC, PSRAM engine/model on both channels; CRC, bounds, halt and neighbor protection; "<<b.sc<<" clocks\n";
 }catch(const std::exception& e){std::cerr<<"FAIL "<<e.what()<<"\n";return 1;}
}
