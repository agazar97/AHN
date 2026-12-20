#pragma once
#include <vector>
#include <cstdint>
#include <stdexcept>
#include <algorithm>
#include <cstdio>
// Cycle-level user-port model, not an electrical model or vendor IP simulation.
struct PsramModel {
 std::vector<uint8_t> ram=std::vector<uint8_t>(1<<23,0);
 uint64_t cycle=0,last=0,commands=0,reads=0,writes=0,channel_commands[2]={};
 unsigned base=0,channel=0,beat=0,delay=0,extra_read_delay=0;
 bool writing=false,reading=false,drop_read=false,corrupt=false,lock=true,ready=true;
 void check(bool b,const char* s){if(!b)throw std::runtime_error(s);}
 template<class D> void drive(D& d){
  d.ip_calib=lock&&cycle>=12?3:0;
  d.ip_ready=ready&&cycle%19!=4?3:0;
  d.ip_rd_valid=0;d.ip_rd0=0;d.ip_rd1=0;
  if(reading&&delay==0&&!drop_read&&cycle%11!=3){
   uint32_t v=0;for(unsigned i=0;i<4;i++)v|=uint32_t(ram[base+beat*4+i])<<(i*8);
   if(corrupt)v^=1;
   d.ip_rd_valid=1<<channel;if(channel)d.ip_rd1=v;else d.ip_rd0=v;
  }
 }
 template<class D> void sample(D& d){
  bool newcmd=d.ip_cmd_en!=0;
  if(newcmd){
   check(d.ip_cmd_en==1||d.ip_cmd_en==2,"both channels issued");
   check(!writing&&!reading,"physical request overlap");
   check(!commands||cycle-last>=14,"command gap violated");
   channel=d.ip_cmd_en==2;check(d.ip_ready&(1<<channel),"command when not ready");
   check(d.ip_calib==3,"command before calibration");
   check((d.ip_addr&7)==0,"unaligned physical burst");
   base=(channel<<22)|(d.ip_addr<<1);check(base+15<ram.size(),"out of range");
   beat=0;last=cycle;commands++;channel_commands[channel]++;
   if(d.ip_write){writing=true;writes++;}
   else{reading=true;delay=5+cycle%4+extra_read_delay;reads++;}
  }
  if(writing){
   for(unsigned i=0;i<4;i++)if(!(d.ip_mask&(1<<i)))ram[base+beat*4+i]=uint8_t(d.ip_wdata>>(8*i));
   if(++beat==4)writing=false;
  }
  if(reading&&!newcmd){
   if(delay)delay--;
   else if(d.ip_rd_valid){if(++beat==4)reading=false;}
  }
  cycle++;
 }
};
