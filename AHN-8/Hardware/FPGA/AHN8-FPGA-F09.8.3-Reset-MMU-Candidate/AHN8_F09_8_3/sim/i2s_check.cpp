#include "Vahn8_i2s_link.h"
#include "verilated.h"
#include <iostream>
#include <cstdint>
#include <cassert>
#include <map>
int main(int argc,char**argv){
 Verilated::commandArgs(argc,argv); Vahn8_i2s_link d;
 d.sys_clk=0;d.serial_clk=0;d.sys_rst=1;d.serial_rst=1;d.sample_valid=0;d.eval();
 auto pcm=[](int i)->uint32_t {return (uint32_t(uint16_t(0x9acf+i*97))<<16)|uint16_t(0x6bb2-i*113);};
 int requests=0,delay=0,frames=0,bit=0,half_count=0;uint32_t word=0;
 uint64_t last_edge=0,first_rise=0;bool old_bclk=1;int expected_request=0;
 // 1/(756 MHz) simulation units: serial period=6, system period=28.
 for(uint64_t t=1;frames<160;t++){
  bool se=(t%14==0),fe=(t%3==0);
  if(se){d.sys_clk=!d.sys_clk;if(d.sys_clk){
   d.sample_valid=0;
   if(d.sample_tick){requests++;if(requests!=41){delay=530;expected_request=requests;}}
   if(delay&&--delay==0){uint32_t w=pcm(expected_request);d.left=w>>16;d.right=w;d.sample_valid=1;}
  }}
  // Release system reset first; link synchronizes serial reset in system domain.
  if(t==280)d.sys_rst=0;
  if(t==840)d.serial_rst=0;
  if(fe)d.serial_clk=!d.serial_clk;
  d.eval();
  if(d.serial_rst){old_bclk=d.bclk;continue;}
  if(old_bclk!=bool(d.bclk)){
   if(last_edge){auto dt=t-last_edge;assert(dt==246||dt==252);half_count++;}
   last_edge=t;
   if(d.bclk){
    assert(bool(d.lrclk)==(bit>=15&&bit<31));
    if(bit==0){if(first_rise)assert(t-first_rise==15750);first_rise=t;}
    word=(word<<1)|d.data;
    if(++bit==32){
     // Frame 0 is intentionally silent. Request 41 is deliberately omitted.
     uint32_t expected=(frames==0||frames==41)?0:pcm(frames);
     if(word!=expected){std::cerr<<"frame "<<frames<<" expected "<<std::hex<<expected<<" got "<<word<<" requests "<<std::dec<<requests<<"\n";return 1;}
     frames++;bit=0;word=0;
    }
   }
   old_bclk=d.bclk;
  }
 }
 assert(d.underrun);
 std::cout<<"I2S: "<<frames<<" exact stereo frames, "<<half_count<<" checked BCLK half periods; 2625 serial clocks/frame; LRCK one-bit lead; injected dropout silence and recovery\n";
}
