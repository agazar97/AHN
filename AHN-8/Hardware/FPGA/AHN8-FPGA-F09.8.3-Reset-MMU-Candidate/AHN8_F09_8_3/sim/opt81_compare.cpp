#include "Vopt81_compare.h"
#include "psram_model.hpp"
#include <iostream>
#include <map>
#include <random>
#include <vector>
#include <stdexcept>
using Dut=Vopt81_compare;
void check(bool v,const char* why){if(!v)throw std::runtime_error(why);}
void video(Dut& d){
 auto edge=[&](int n,int ctrl=-1,bool reset=false){
  d.rst_pix=reset;d.de=ctrl<0;d.c0=ctrl&1;d.c1=(ctrl>>1)&1;d.color=n;
  d.pix=0;d.eval();d.pix=1;d.eval();
  check(!d.video_diff,"TMDS symbol or running disparity");
  return int(d.disparity ^ 32)-32;
 };
 std::map<int,std::vector<int>> path;
 path[0]={};
 std::vector<int> states{0};
 unsigned transitions=0;
 for(unsigned i=0;i<states.size();++i){
  auto prefix=path[states[i]];
  for(int n=0;n<21;n++){
   int rd=edge(0,0,true);
   for(int c:prefix)rd=edge(c);
   check(rd==states[i],"disparity setup");
   int next=n<16?edge(n):edge(0,n-16,n==20);
   if(!path.count(next)){
    auto v=prefix;v.push_back(n);path[next]=v;states.push_back(next);
   }
   ++transitions;
  }
 }
 check(states.size()==9,"TMDS coverage");
 std::cout<<"PASS TMDS "<<states.size()<<" reachable disparities, "<<transitions<<" transitions including control and reset\n";
}
void audio(Dut& d){
 unsigned cycles=0,reads=0,samples=0;
 auto step=[&](){
  d.clk=0;d.eval();d.clk=1;d.eval();++cycles;
  check(!d.audio_diff,"audio timing or stereo sample");
  samples+=d.sample_valid;
 };
 auto idle=[&](){unsigned i=0;while(!d.ready){check(++i<600,"audio stalled");step();}};
 auto rd=[&](unsigned a){
  idle();d.addr=a;step();step();
  check(d.rdata==d.gold_data,"audio MMIO read");reads++;
 };
 auto wr=[&](unsigned a,unsigned v,bool tick=false){
  idle();d.addr=a;d.wdata=v;d.write_commit=1;d.sample_tick=tick;step();
  d.write_commit=0;d.sample_tick=0;
 };
 auto reset=[&](){d.rst=1;step();d.rst=0;idle();};
 auto render=[&](){idle();d.sample_tick=1;step();d.sample_tick=0;idle();};
 std::mt19937 rng(810);
 for(int trial=0;trial<8;trial++){
  reset();
  for(unsigned a=0;a<256;a++)rd(a);
  wr(0,1);
  for(unsigned i=0;i<8;i++){
   wr(2,i);
   for(int a=16;a<=34;a++)if(a!=19)wr(a,rng());
   wr(19,3);
  }
  for(unsigned i=0;i<256;i++){
   wr(2,i&7);
   for(unsigned a=0x30;a<=0x36;a++)wr(a,i+a*17);
   for(unsigned a=0x30;a<=0x36;a++)rd(a);
   for(unsigned a=16;a<=34;a++)rd(a);
   wr(0x37,(i%7==0)?4:2,true);render();
   wr(0x13,rng()&15,true);
   wr(0x31,rng(),true);
   render();
  }
 }
 check(samples>=10000,"audio coverage");
 std::cout<<"PASS audio "<<cycles<<" clocks, "<<reads<<" reads, "<<samples<<" samples, all selectors and all byte values on noise registers\n";
}
struct Mem{
 Dut& d;PsramModel p;
 unsigned sys,mem,t=0,transactions=0;
 void tick(bool timeout=false){
  do{
   t++;
   bool rise=t%mem==0 && !d.m_clk;
   if(rise&&timeout&&p.reading&&p.beat>=2)p.drop_read=true;
   if(rise)p.drive(d);
   d.eval();
   if(rise)p.sample(d);
   if(t%mem==0)d.m_clk^=1;
   if(t%sys==0)d.s_clk^=1;
   d.eval();
   check(!d.mem_diff,"PSRAM commands, response or handshake");
  }while(t%sys || !d.s_clk);
 }
 void init(){
  d.s_clk=d.m_clk=0;d.s_rst=d.m_rst=1;d.s_valid=0;d.phy_lock_ok=d.lock_ok=1;
  for(int j=0;j<20;j++)tick();
  d.s_rst=d.m_rst=0;
  for(int j=0;j<30000&&!d.s_ready;j++)tick();
  check(d.s_ready,"BIST");
 }
 void op(unsigned a,bool wr,bool line,unsigned value,bool error=false,bool timeout=false){
  check(d.s_ready,"memory busy");d.s_addr=a;d.s_line=line;d.s_write=wr;d.s_wdata=value;
  d.s_valid=1;tick();d.s_valid=0;
  for(int j=0;!d.s_rsp_valid&&j<10000;j++){
   tick(timeout);
  }
  if(!d.s_rsp_valid||bool(d.s_rsp_error)!=error)throw std::runtime_error("completion at transaction "+std::to_string(transactions));
  for(int j=0;j<16;j++){
   unsigned byte=(d.s_rsp_data[j/4]>>(8*(j%4)))&255;
   check(byte==((wr||error)?0:p.ram[(a&~15u)+j]),"non-read leak or incorrect data");
  }
  ++transactions;tick();check(!d.s_rsp_valid,"duplicate completion");
 }
 void test(){
  init();std::mt19937 rng(0x810);
  for(unsigned i=0;i<200;i++){
   unsigned a=rng()&0x7ffff0;
   op(a+(i&15),true,false,rng()|1);
   op(a,false,true,0);op(a+15,false,false,0);
   op(a^0x400000,true,false,42);
   op(a+1,false,true,0,true);op(a,true,true,0,true);op(a,false,true,0);
  }
  op(0x654320,false,true,0,true,true);
  check(p.drop_read&&d.s_fault,"partial read timeout");
  std::cout<<"PASS paired PSRAM "<<sys<<":"<<mem<<" half periods, "<<transactions<<" transactions, writes, reads, cache hits, malformed commands, partial timeout\n";
 }
};
int main(){
 try{
  Dut d;video(d);audio(d);
  for(auto [s,m]:{std::pair{3,2},std::pair{5,7},std::pair{7,3}}){
   Dut pair;Mem b{pair,{},unsigned(s),unsigned(m)};b.test();
  }
  return 0;
 }catch(const std::exception& e){std::cerr<<"FAIL "<<e.what()<<"\n";return 1;}
}
