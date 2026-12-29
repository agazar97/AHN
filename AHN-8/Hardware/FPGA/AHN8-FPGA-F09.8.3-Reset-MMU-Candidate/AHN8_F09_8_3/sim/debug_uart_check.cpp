#include "Vahn8_debug_uart.h"
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using Bytes=std::vector<uint8_t>;
uint16_t crc(const Bytes &v,size_t start){
 uint16_t c=0xffff;
 for(size_t j=start;j<v.size();++j){c^=uint16_t(v[j])<<8;
  for(int i=0;i<8;i++)c=(c&0x8000)?(c<<1)^0x1021:c<<1;}
 return c;
}
Bytes frame(uint8_t cmd,uint8_t seq,Bytes payload={}){
 Bytes p{0x55,0xaa,1,cmd,seq,uint8_t(payload.size()),0};
 p.insert(p.end(),payload.begin(),payload.end());
 auto c=crc(p,2);p.push_back(c&255);p.push_back(c>>8);return p;
}
Vahn8_debug_uart d;
Bytes rx;
int sample=0,phase=-1;unsigned oct=0;
long long clocks=0;unsigned steps=0,grants=0,writes=0,regwrites=0,regprepares=0,resets=0;uint32_t lastreg=0;
void tick(int n){
 while(n--){d.ms_tick=(clocks%27000==26999);d.clk=0;d.eval();if(!d.rst&&d.mem_valid&&d.mem_ready){++grants;if(d.mem_write)++writes;}if(!d.rst&&d.reg_prepare){++regprepares;assert(!d.reg_write&&!d.mem_valid);}if(!d.rst&&d.reg_write){++regwrites;lastreg=d.mem_addr;assert(!d.mem_valid);}d.clk=1;d.eval();++clocks;if(d.step_start)++steps;if(d.reset_start)++resets;
  if(phase<0){if(!d.tx){phase=0;sample=117;oct=0;}}
  else if(--sample==0){
   if(phase==0)assert(!d.tx);
   else if(phase<=8)oct|=unsigned(d.tx)<<(phase-1);
   else {assert(d.tx);rx.push_back(oct);phase=-1;continue;}
   ++phase;sample=234;
  }
 }
}
void line(int v,int n){d.rx=v;tick(n);}
void send_byte(uint8_t b,int t=234,bool valid_stop=true){
 line(0,t);for(int i=0;i<8;i++)line((b>>i)&1,t);line(valid_stop,t);
}
void send(const Bytes &p,int t=234){for(auto b:p)send_byte(b,t);}
void reset(){d.rst=1;d.rx=1;phase=-1;tick(8);d.rst=0;tick(500);rx.clear();}
void expect(const Bytes &p){tick(60000);assert(rx==p);rx.clear();}
void silence(){tick(60000);assert(rx.empty());}
int main(){
 d.sd_active=0;d.mmu_bank=0;d.mmu_overlay=0;d.break_boundary=0;d.mem_allowed=0;d.mem_ready=0;d.mem_rsp_valid=0;d.mem_error=0;d.mem_rdata=0;d.step_ready=0;d.step_result=0;reset();d.live_status=0;
 Bytes info{0,'A','H','N','8',9,8,3,255,128};
 for(int t:{230,234,239})for(int seq:{0,85,170,255}){
  send(frame(1,seq),t);expect(frame(0x81,seq,info));
 }
 for(int s=0;s<64;s++){
  d.live_status=s;send(frame(0x0b,s));d.live_status=s^63;
  expect(frame(0x8b,s,{0,uint8_t(s)}));
 }
 for(int c=0;c<128;c++)if(c!=1&&c!=2&&c!=3&&c!=4&&c!=11&&c!=12&&c!=13&&c!=14&&c!=15&&c!=16&&c!=17&&c!=10&&c!=5&&c!=18){
  send(frame(c,c^0x55));expect(frame(c|128,c^0x55,{6}));
 }
 // HOLD/RESUME are level setters. STATUS distinguishes request and completion.
 assert(!d.halt_request);
 for(int t:{230,234,239}){
  send(frame(2,70),t);expect(frame(0x82,70,{0}));assert(d.halt_request);
  d.live_status=1;send(frame(11,71));expect(frame(0x8b,71,{0,0x41}));
  d.live_status=65;send(frame(11,72));expect(frame(0x8b,72,{0,0xc1}));
  send(frame(2,70));expect(frame(0x82,70,{0}));assert(d.halt_request);
  auto badctl=frame(3,73);badctl.back()^=1;send(badctl);silence();assert(d.halt_request);
  send(frame(0x83,73));silence();assert(d.halt_request);
  send(frame(3,74),t);expect(frame(0x83,74,{0}));assert(!d.halt_request);
  d.live_status=1;send(frame(11,75));expect(frame(0x8b,75,{0,1}));
  send(frame(3,74));expect(frame(0x83,74,{0}));assert(!d.halt_request);
 }
 // Invalid/out-of-order STEP never dispatches, including token 255 at POR.
 send(frame(4,255));expect(frame(0x84,255,{7}));assert(steps==0);
 send(frame(4,0));expect(frame(0x84,0,{8}));assert(steps==0);
 send(frame(2,1));expect(frame(0x82,1,{0}));assert(d.halt_request);
 d.step_ready=1;d.step_result=0;
 send(frame(12,2));expect(frame(0x8c,2,{0,0,0}));
 auto corrupt=frame(4,0);corrupt.back()^=1;send(corrupt);silence();assert(steps==0);
 send(frame(4,0));expect(frame(0x84,0,{0}));assert(steps==1);
 d.step_ready=0;d.step_result=1;
 send(frame(4,0));expect(frame(0x84,0,{0}));assert(steps==1);
 send(frame(4,1));expect(frame(0x84,1,{8}));assert(steps==1);
 send(frame(3,3));expect(frame(0x83,3,{8}));assert(d.halt_request);
 send(frame(12,4));expect(frame(0x8c,4,{0,1,1}));
 d.step_result=2;d.step_ready=1;
 send(frame(4,0));expect(frame(0x84,0,{0}));assert(steps==1);
 send(frame(12,5));expect(frame(0x8c,5,{0,1,2}));
 // All tokens, including wrap; immediately repeated frame never increments.
 for(unsigned t=1;t<=256;++t){
  uint8_t tok=t;send(frame(4,tok));expect(frame(0x84,tok,{0}));assert(steps==t+1);
  send(frame(4,tok));expect(frame(0x84,tok,{0}));assert(steps==t+1);
  if(t>1){uint8_t stale=t-1;send(frame(4,stale));expect(frame(0x84,stale,{7}));assert(steps==t+1);}
 }
 send(frame(12,6));expect(frame(0x8c,6,{0,1,2}));
 d.step_result=3;send(frame(12,7));expect(frame(0x8c,7,{0,1,3}));
 send(frame(3,8));expect(frame(0x83,8,{0}));assert(!d.halt_request);
 d.step_ready=0;d.step_result=0; // Read-only full register packet, little-endian PC/SP, flag/mode byte.
 d.registers=0xfe12805aa53011f0ULL;d.pc=0x9abc;d.sp=0xe137;d.flags=0x15;
 Bytes readout{0,0xf0,0x11,0x30,0xa5,0x5a,0x80,0x12,0xfe,0xbc,0x9a,0x37,0xe1,0x15,1};
 // Not held: error without architectural data.
 d.live_status=1;send(frame(13,90));expect(frame(0x8d,90,{8}));
 send(frame(2,91));expect(frame(0x82,91,{0}));
 send(frame(13,92));expect(frame(0x8d,92,{8}));
 d.live_status=65;d.step_result=1;
 send(frame(13,93));expect(frame(0x8d,93,{8}));
 d.step_result=2;
 for(int t:{230,234,239})for(int mode=0;mode<3;mode++){
  d.live_status=65|(mode<<4);readout[13]=0x15|(mode<<5);
  send(frame(13,94),t);expect(frame(0x8d,94,readout));assert(d.halt_request);
 }
 // Lose confirmation mid-packet, then restore it: validity must stay low.
 d.live_status=65;readout[13]=0x15;
 send(frame(13,95));tick(24500);d.live_status=5;tick(1);d.live_status=65;
 readout[14]=0;expect(frame(0x8d,95,readout));
 // A new read after recovery may succeed; invalid CRC cannot trigger reply.
 readout[14]=1;send(frame(13,96));expect(frame(0x8d,96,readout));
 auto badreg=frame(13,97);badreg.back()^=1;send(badreg);silence();assert(d.halt_request);
 send(frame(3,98));expect(frame(0x83,98,{0}));assert(!d.halt_request);
 d.live_status=1;d.step_result=0;
 // Physical READ_MEM: 23-bit LE address, only while confirmed held.
 auto memframe=[](unsigned a,uint8_t seq){return frame(14,seq,{uint8_t(a),uint8_t(a>>8),uint8_t(a>>16)});};
 send(memframe(0x456789,100));expect(frame(0x8e,100,{8}));assert(!d.mem_valid);
 send(memframe(0x800000,101));expect(frame(0x8e,101,{9}));assert(!d.mem_valid);
 send(frame(2,102));expect(frame(0x82,102,{0}));d.live_status=65;d.mem_allowed=1;
 auto corruptmem=memframe(0x456789,103);corruptmem.back()^=1;send(corruptmem);silence();assert(!d.mem_valid);
 auto grant=[&](unsigned addr,uint8_t seq){
  send(memframe(addr,seq));assert(d.mem_valid&&!d.mem_write&&d.mem_addr==addr);
  tick(1000);assert(d.mem_valid&&!d.mem_write&&d.mem_addr==addr&&rx.empty());
  d.mem_ready=1;tick(1);d.mem_ready=0;assert(!d.mem_valid);
 };
 auto complete=[&](uint8_t value,bool err){
  d.mem_rdata=value;d.mem_error=err;d.mem_rsp_valid=1;tick(1);d.mem_rsp_valid=0;d.mem_error=0;
 };
 for(unsigned a=0x456780;a<0x456790;a++){
  grant(a,104);complete(a&255,false);expect(frame(0x8e,104,{0,uint8_t(a)}));
 }
 // All possible returned data bytes: serialization and CRC rotate must
 // restore every byte exactly, including zero and all-ones.
 for(unsigned value=0;value<256;value++){
  grant(0x456700|value, uint8_t(value));
  complete(uint8_t(value),false);expect(frame(0x8e,uint8_t(value),{0,uint8_t(value)}));
 }
 for(unsigned a:{0u,0x3fffffu,0x400000u,0x7fffffu}){
  grant(a,105);complete(0x19,false);expect(frame(0x8e,105,{0,0x19}));
 }
 send(memframe(0x123456,106));assert(d.mem_valid);d.mem_allowed=0;tick(1);
 expect(frame(0x8e,106,{8}));assert(!d.mem_valid);d.mem_allowed=1;
 grant(0x654321,107);d.mem_allowed=0;tick(1);d.mem_allowed=1;
 complete(0x44,false);expect(frame(0x8e,107,{8}));
 grant(0x654321,108);complete(0x44,true);expect(frame(0x8e,108,{9}));
 send(memframe(0x654321,109));tick(2800000);expect(frame(0x8e,109,{9}));assert(!d.mem_valid);
 grant(0x123456,110);tick(2800000);assert(rx.empty());complete(0x63,false);
 expect(frame(0x8e,110,{0,0x63}));
 send(frame(14,111,{0x12,0x34}));silence();assert(!d.mem_valid);line(1,2970000);
 send(frame(3,112));expect(frame(0x83,112,{0}));d.mem_allowed=0;d.live_status=1;
 // WRITE_MEM shares the same grant/response path. No transaction before
 // a complete CRC-valid frame, no write without both halt qualifications.
 auto wrframe=[](unsigned a,uint8_t v,uint8_t seq){return frame(15,seq,{uint8_t(a),uint8_t(a>>8),uint8_t(a>>16),v});};
 auto writegrant=[&](unsigned addr,uint8_t value,uint8_t seq,int t=234){
  const auto before=writes;
  send(wrframe(addr,value,seq),t);
  assert(d.mem_valid&&d.mem_write&&d.mem_addr==addr&&d.mem_wdata==value);
  tick(1000);assert(d.mem_valid&&d.mem_write&&d.mem_addr==addr&&d.mem_wdata==value&&rx.empty());
  d.mem_ready=1;tick(1);d.mem_ready=0;assert(!d.mem_valid&&writes==before+1);
 };
 // Backend eligibility alone cannot authorize a write without halt_request.
 d.mem_allowed=1;d.mem_ready=1;
 send(wrframe(0x456789,0x55,113));expect(frame(0x8f,113,{8}));assert(writes==0&&!d.mem_valid);
 send(frame(2,114));expect(frame(0x82,114,{0}));
 d.mem_allowed=0;
 send(wrframe(0x456789,0x55,115));expect(frame(0x8f,115,{8}));assert(writes==0&&!d.mem_valid);
 d.mem_allowed=1;d.live_status=65;
 send(wrframe(0x800000,0x55,116));expect(frame(0x8f,116,{9}));assert(writes==0&&!d.mem_valid);
 auto badwrite=wrframe(0x456789,0x55,117);badwrite.back()^=1;send(badwrite);silence();assert(writes==0&&!d.mem_valid);
 badwrite=wrframe(0x456789,0x55,118);badwrite[10]^=1;send(badwrite);silence();assert(writes==0&&!d.mem_valid);
 send(frame(15,119,{1,2,3}));silence();assert(writes==0&&!d.mem_valid);line(1,2970000);
 send(frame(15,119,{1,2,3,4,5}));silence();assert(writes==0&&!d.mem_valid);line(1,2970000);
 auto partialwrite=wrframe(0x456789,0x55,120);
 for(size_t i=0;i<partialwrite.size()-1;i++)send_byte(partialwrite[i]);
 silence();assert(writes==0&&!d.mem_valid);line(1,2970000);
 // Test all write values and three baud rates. No response before backend
 // completion. The next READ_MEM still uses the read opcode.
 d.mem_ready=0;
 for(unsigned value=0;value<256;value++){
  writegrant(0x456700|value,uint8_t(value),uint8_t(value),value%3==0?230:value%3==1?234:239);
  assert(rx.empty());tick(500);complete(0,false);expect(frame(0x8f,uint8_t(value),{0}));
 }
 for(unsigned a:{0u,0x3fffffu,0x400000u,0x7fffffu}){
  writegrant(a,0x5a,121);complete(0,false);expect(frame(0x8f,121,{0}));
 }
 grant(0x456789,122);complete(0x5a,false);expect(frame(0x8e,122,{0,0x5a}));
 // Before grant, loss of qualification or grant timeout cannot write.
 auto before=writes;
 send(wrframe(0x123456,0x34,123));assert(d.mem_valid);d.mem_allowed=0;tick(1);
 expect(frame(0x8f,123,{8}));assert(writes==before&&!d.mem_valid);d.mem_allowed=1;
 send(wrframe(0x123456,0x34,124));tick(2800000);expect(frame(0x8f,124,{9}));assert(writes==before&&!d.mem_valid);
 // After grant, loss of halt is sticky; backend owns completion. Neither
 // a failed response nor the lost halt implies that the write was undone.
 writegrant(0x123456,0x34,125);d.mem_allowed=0;tick(1);d.mem_allowed=1;
 complete(0,false);expect(frame(0x8f,125,{8}));
 writegrant(0x123456,0x34,126);complete(0,true);expect(frame(0x8f,126,{9}));
 writegrant(0x123456,0x34,127);tick(2800000);assert(rx.empty());complete(0,false);expect(frame(0x8f,127,{0}));
 // Cold reset during pending, ungranted WRITE discards it.
 before=writes;send(wrframe(0x123456,0x34,128));assert(d.mem_valid);reset();
 d.mem_ready=1;tick(1000);assert(writes==before&&!d.mem_valid&&!d.halt_request);
 d.mem_allowed=0;d.mem_ready=0;d.live_status=1;
 send(frame(1,129));expect(frame(0x81,129,info));
 // WRITE_REG: value low/high and index, no memory request.
 auto regframe=[](unsigned idx,unsigned value,unsigned seq){return frame(16,seq,{uint8_t(value),uint8_t(value>>8),uint8_t(idx)});};
 d.mem_allowed=1;d.live_status=65;
 send(regframe(0,0x55,130));expect(frame(0x90,130,{8}));assert(regwrites==0);
 send(frame(2,131));expect(frame(0x82,131,{0}));
 d.step_result=1;send(regframe(0,0x55,132));expect(frame(0x90,132,{8}));assert(regwrites==0);
 d.step_result=0;d.mem_allowed=0;send(regframe(0,0x55,133));expect(frame(0x90,133,{8}));assert(regwrites==0);
 d.mem_allowed=1;d.live_status=1;send(regframe(0,0x55,134));expect(frame(0x90,134,{8}));assert(regwrites==0);
 d.live_status=65;
 for(unsigned idx:{11u,16u,128u,255u}){send(regframe(idx,0,135));expect(frame(0x90,135,{9}));}
 for(unsigned idx=0;idx<8;idx++){send(regframe(idx,0x100,136));expect(frame(0x90,136,{9}));}
 send(regframe(10,32,137));expect(frame(0x90,137,{9}));assert(regwrites==0);
 auto regbad=regframe(8,0x9876,138);regbad.back()^=1;send(regbad);silence();assert(regwrites==0);
 send(frame(16,139,{1,2}));silence();line(1,2970000);assert(regwrites==0);
 send(frame(16,139,{1,2,3,4}));silence();line(1,2970000);assert(regwrites==0);
 auto reggood=regframe(8,0xfedc,140);for(size_t i=0;i+1<reggood.size();i++)send_byte(reggood[i]);assert(regwrites==0);send_byte(reggood.back());expect(frame(0x90,140,{0}));assert(regwrites==1&&lastreg==0x08fedc);
 unsigned nreg=regwrites;
 for(unsigned idx=0;idx<11;idx++){
  unsigned value=idx<8?(0xf0+idx):idx==10?31:0xffff;
  send(regframe(idx,value,idx),idx%2?230:239);expect(frame(0x90,idx,{0}));
  assert(regwrites==++nreg&&lastreg==((idx<<16)|value));
 }
 // Stop just after CRC acceptance but before the register commit edge.
 auto armreg=[&](unsigned seq){
  auto pkt=regframe(9,0x7654,seq);
  for(size_t i=0;i+1<pkt.size();i++)send_byte(pkt[i]);
  auto v=pkt.back();line(0,234);for(int i=0;i<8;i++)line((v>>i)&1,234);
  d.rx=1;for(int i=0;i<234&&!d.reg_write;i++)tick(1);
  assert(d.reg_write&&regwrites==nreg&&rx.empty()&&regprepares>=regwrites+1);
 };
 armreg(142);d.mem_allowed=0;tick(1);expect(frame(0x90,142,{8}));assert(regwrites==nreg);
 d.mem_allowed=1;armreg(143);reset();assert(regwrites==nreg&&!d.reg_write&&!d.halt_request&&rx.empty());
 d.mem_allowed=0;d.live_status=1;

 // Malformed HALT length and final framing bit cannot latch the request.
 send(frame(2,76,{1}));silence();assert(!d.halt_request);line(1,2970000);
 auto partial=frame(2,77);for(size_t i=0;i+1<partial.size();++i)send_byte(partial[i]);
 assert(!d.halt_request);send_byte(partial.back(),234,false);silence();assert(!d.halt_request);
 line(1,1000);
 // CRC corruption, wrong direction, noise and repeated sync.
 auto bad=frame(1,9);bad.back()^=0x40;send(bad);silence();
 bad=frame(1,10);bad[7]^=1;send(bad);silence();
 send(frame(0x81,11));silence();
 send({0x11,0x33,0x55,0x55});send(frame(1,12));expect(frame(0x81,12,info));
 // Malformed length/version: wait for full interbyte timeout, then recover.
 send(frame(2,13,{0x55,0xaa,1}));send(frame(1,14));silence();
 line(1,2970000);send(frame(1,15));expect(frame(0x81,15,info));
 bad=frame(1,16);bad[2]=2;send(bad);silence();line(1,2970000);
 // Partial frame timeout and break recovery.
 send({0x55,0xaa,1});line(1,2970000);
 send_byte(0x55,234,false);line(0,3000);line(1,1000);
 send(frame(1,17));expect(frame(0x81,17,info));
 // A repeated sequence is an idempotent read, status refreshed each time.
 d.live_status=4;send(frame(11,42));expect(frame(0x8b,42,{0,4}));
 d.live_status=9;send(frame(11,42));expect(frame(0x8b,42,{0,9}));
 // Cold reset discards partial RX frame.
 send(frame(2,99));expect(frame(0x82,99,{0}));assert(d.halt_request);
 send({0x55,0xaa,1,1});reset();assert(!d.halt_request);send(frame(12,20));expect(frame(0x8c,20,{0,0,0}));send(frame(1,18));expect(frame(0x81,18,info));
 // Breakpoint extension: validate actual serial commands and pre-edge hold.
 d.live_status=1;d.mem_allowed=0;d.break_boundary=0;reset();
 auto cfg=[&](uint16_t pc,uint8_t mode,uint8_t seq,uint8_t result){
  send(frame(0x0a,seq,{mode,uint8_t(pc),uint8_t(pc>>8)}));
  expect(frame(0x8a,seq,{result}));
 };
 auto bp=[&](uint16_t pc,uint8_t state,uint8_t seq){
  send(frame(0x11,seq));expect(frame(0x91,seq,{0,state,uint8_t(pc),uint8_t(pc>>8)}));
 };
 auto hold=[&](){send(frame(2,201));expect(frame(0x82,201,{0}));d.live_status=65;d.mem_allowed=1;d.step_ready=1;};
 auto resume=[&](){send(frame(3,202));expect(frame(0x83,202,{0}));d.live_status=1;d.mem_allowed=0;};
 const auto old_grants=grants,old_writes=writes,old_regwrites=regwrites,old_steps=steps;
 bp(0,0,1);cfg(0x1234,1,2,8);bp(0,0,3);
 hold();cfg(0x1234,2,4,9);bp(0,0,5);
 auto badbp=frame(0x0a,6,{1,0x34,0x12});badbp.back()^=1;
 send(badbp);silence();bp(0,0,7);
 send(frame(0x0a,8,{1,0x34}));silence();line(1,2970000);bp(0,0,9);
 d.step_result=1;cfg(0x1234,1,10,8);d.step_result=0;
 cfg(0x1234,1,11,0);bp(0x1234,1,12);
 // Equal PC while explicitly halted is not a hit; step remains usable.
 d.pc=0x1234;d.break_boundary=1;tick(4);bp(0x1234,1,13);
 send(frame(4,0));expect(frame(0x84,0,{0}));assert(steps==old_steps+1);
 // Resume with nonmatch PC. Every other logical address must run.
 d.pc=0x1235;resume();assert(!d.halt_request);
 for(unsigned address=0;address<65536;address++)if(address!=0x1234){
  d.pc=address;tick(1);assert(!d.halt_request);
 }
 d.break_boundary=0;d.pc=0x1234;tick(5);assert(!d.halt_request);
 // At BOUND, assertion is combinational BEFORE any clock edge.
 d.break_boundary=1;d.clk=0;d.eval();assert(d.halt_request);
 tick(1);d.break_boundary=0;d.live_status=65;d.mem_allowed=1;
 tick(1);assert(d.halt_request);bp(0x1234,2,14);
 // One-shot: continuation from the same address never re-triggers.
 d.break_boundary=1;resume();assert(!d.halt_request);bp(0x1234,2,15);
 tick(10);assert(!d.halt_request);
 // Endpoint addresses, re-arm, disable, and immediate match after resume.
 for(auto address:{0x0000,0xffff,0x8000,0x0055,0xaa00}){
  hold();d.pc=address;cfg(address,1,16,0);bp(address,1,17);
  resume();assert(d.halt_request);d.live_status=65;d.mem_allowed=1;bp(address,2,18);
  cfg(0,0,19,0);bp(0,0,20);resume();assert(!d.halt_request);
 }
 // Warm reset clears armed/hit; address preserved; manual hold stays set.
 hold();cfg(0xbeef,1,21,0);d.live_status=5;d.break_boundary=0;tick(2);
 assert(d.halt_request);bp(0xbeef,0,22);d.live_status=65;
 cfg(0xbeef,1,23,0);d.break_boundary=0;reset();bp(0,0,24);
 assert(!d.halt_request);
 assert(grants==old_grants&&writes==old_writes&&regwrites==old_regwrites);
 std::cout<<"PASS breakpoint CRC/length/range/hold/step gating, all 65535 nonmatching addresses, pre-edge match, one-shot, endpoint addresses, rearm/clear/reset, no bus or register write side effects\n";
 // New MMU snapshot and safe warm reset.
 d.live_status=1;d.mem_allowed=0;d.step_result=0;reset();
 auto mmu=[&](unsigned bank,unsigned flags,unsigned seq){
  send(frame(18,seq));expect(frame(0x92,seq,{0,uint8_t(bank),uint8_t(flags)}));
 };
 for(unsigned bank=0;bank<256;bank++)for(unsigned overlay=0;overlay<2;overlay++){
  d.mmu_bank=bank;d.mmu_overlay=overlay;send(frame(18,bank));
  d.mmu_bank=bank^255;d.mmu_overlay=overlay^1;
  expect(frame(0x92,bank,{0,uint8_t(bank),uint8_t(overlay)}));
 }
 d.mmu_bank=17;d.mmu_overlay=1;
 auto rr=[&](unsigned mode,unsigned seq,unsigned status){
  send(frame(5,seq,{uint8_t(mode)}));expect(frame(0x85,seq,{uint8_t(status)}));
 };
 unsigned nr=resets;
 rr(0,1,8);hold();rr(1,2,9);
 d.sd_active=1;rr(0,3,8);d.sd_active=0;d.step_result=1;rr(0,4,8);d.step_result=0;
 auto badreset=frame(5,5,{0});badreset.back()^=1;send(badreset);silence();
 send(frame(5,6));silence();line(1,2970000);assert(resets==nr);
 cfg(0xbeef,1,6,0);rr(0,7,0);assert(resets==nr+1&&d.halt_request);
 mmu(17,3,8);rr(0,9,8);
 send(frame(3,10));expect(frame(0x83,10,{8}));
 send(frame(4,0));expect(frame(0x84,0,{8}));
 send(frame(13,11));expect(frame(0x8d,11,{8}));
 send(frame(14,12,{0,0,0}));expect(frame(0x8e,12,{8}));
 d.live_status=5;d.mem_allowed=0;d.break_boundary=0;tick(2);
 d.mmu_bank=0;d.mmu_overlay=0;mmu(0,4,13);bp(0xbeef,0,14);
 // Old BOUND on reset-release edge must not imply completion.
 d.live_status=65;tick(1);d.live_status=1;tick(5);mmu(0,4,15);
 d.live_status=65;d.mem_allowed=1;tick(1);mmu(0,6,16);
 assert(d.halt_request&&resets==nr+1);resume();assert(!d.halt_request);
 hold();rr(0,17,0);assert(resets==nr+2);d.live_status=2;d.mem_allowed=0;tick(2);mmu(0,0,18);
 reset();mmu(0,0,19);assert(!d.halt_request&&resets==nr+2);
 std::cout<<"PASS all 512 MMU bank/overlay snapshots, reset mode/CRC/length/SD/STEP/hold gating, one-pulse dispatch, drain/observed reset/fresh boundary, stale boundary guard, fault abort and explicit resume\n";
 std::cout<<"PASS 12 INFO baud/sequence cases, 64 STATUS snapshots, 114 unsupported commands, 257 STEP tokens with wrap and duplicate rejection, HALT/RESUME/retry/invalid-control cases, READ_REGS byte order, held modes, reset invalidation and denial, READ_MEM all 256 data bytes, address bounds, grant, fault, lost halt and timeouts, WRITE_MEM all 256 values, bounds, grant gating, no early dispatch, error, qualification loss and reset; WRITE_REG all 11 selectors, invalid values and lengths, hold and STEP gating, CRC and memory isolation; CRC, direction, resync, timeout, break and reset; "<<clocks<<" clocks\n";
}
