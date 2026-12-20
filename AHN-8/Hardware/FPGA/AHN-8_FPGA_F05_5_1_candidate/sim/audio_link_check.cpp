#include "Vahn8_audio_link_test_top.h"
#include "verilated.h"
#include <iostream>
#include <vector>
#include <map>
#include <cassert>
#include <algorithm>
int main(int argc,char**argv){
 Verilated::commandArgs(argc,argv);Vahn8_audio_link_test_top d;
 d.sys_clk=0;d.serial_clk=0;d.sys_rst=1;d.serial_rst=1;d.write_commit=0;d.eval();
 std::vector<std::pair<int,int>> writes;
 auto w=[&](int a,int v){writes.emplace_back(a,v&255);};
 w(0,1);w(1,255);
 for(int i=0;i<8;i++){
  int p=50000+i*8191;
  w(2,i);w(0x10,p);w(0x11,p>>8);w(0x12,p>>16);
  w(0x14,i%2);w(0x15,213+i*5);w(0x16,i*36);w(0x17,13+7*i);w(0x18,25+31*i);
  w(0x1a,1);w(0x1b,1);w(0x1c,100+i*15);w(0x1d,1);
  w(0x1f,1);w(0x20,1);w(0x21,100+i*15);w(0x22,1);w(0x13,3);
 }
 w(0x30,7);w(0x31,175);w(0x33,1);w(0x34,1);w(0x35,170);w(0x36,1);w(0x37,2);
 size_t wi=0;
 uint64_t sc=0,last_req_clock=0;unsigned max_latency=0;
 int requests=0,samples=0,frames=0,bit=0,nonzero=0;uint32_t word=0;bool old_bclk=1;
 std::map<int,uint32_t> pcm;bool release_queued=false;
 for(uint64_t t=1;frames<1600&&t<30000000;t++){
  bool se=(t%14==0),fe=(t%3==0),sr=se&&!d.sys_clk;
  if(t==280)d.sys_rst=0;
  if(sr){
   d.write_commit=0;
   if(!d.sys_rst&&d.ready&&wi<writes.size()){
    d.addr=writes[wi].first;d.wdata=writes[wi].second;wi++;d.write_commit=1;
   }
   if(d.serial_rst&&wi==writes.size()&&d.ready)d.serial_rst=0;
  }
  if(se)d.sys_clk=!d.sys_clk;
  if(fe)d.serial_clk=!d.serial_clk;
  d.eval();
  if(sr){
   sc++;
   if(d.sample_tick){requests++;last_req_clock=sc;}
   if(d.sample_valid){
    assert(requests>0);samples++;pcm[requests]=(uint32_t(d.left)<<16)|d.right;
    max_latency=std::max(max_latency,unsigned(sc-last_req_clock));
   }
  }
  if(!d.serial_rst&&old_bclk!=bool(d.bclk)&&d.bclk){
   assert(bool(d.lrclk)==(bit>=15&&bit<31));
   word=(word<<1)|d.data;
   if(++bit==32){
    if(frames!=0){assert(pcm.count(frames));if(word!=pcm[frames]){std::cerr<<"frame "<<frames<<" data mismatch\n";return 1;}if(word)nonzero++;}
    else assert(word==0);
    frames++;bit=0;word=0;
    if(frames==1000&&!release_queued){for(int i=0;i<8;i++){w(2,i);w(0x13,4);}w(0x37,4);release_queued=true;}
   }
  }
  old_bclk=d.bclk;
 }
 assert(frames==1600&&!d.underrun&&nonzero>1000&&max_latency<550);
 std::cout<<"End-to-end APU -> I2S: "<<frames<<" stereo frames, "<<nonzero<<" nonzero; "<<samples<<" generated samples; max "<<max_latency<<"/562 system clocks from request; no underruns\n";
}
