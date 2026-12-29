#include "Vapu_compare0973.h"
#include "verilated.h"
#include <iostream>
#include <fstream>
#include <cassert>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
int main(int argc,char**argv){
 Verilated::commandArgs(argc,argv); Vapu_compare0973 d;
 uint64_t clocks=0;
 auto tick=[&](){d.clk=0;d.eval();d.clk=1;d.eval();++clocks;
 if(d.mismatch){std::cerr<<"baseline cycle mismatch "<<clocks<<"\n";std::exit(1);}};
 auto await_ready=[&](){for(int i=0;!d.ready;i++){if(i>600)abort();tick();}};
 auto reset=[&](){d.rst=1;d.sample_tick=0;d.write_commit=0;tick();d.rst=0;await_ready();};
 reset();std::ifstream f(argc>1?argv[1]:"sim/audio_golden.txt");assert(f);
 char op;int a,b,max_cycles=0,samples=0,writes=0,reads=0,ops=0;
 while(f>>op>>a>>b){
  ops++;
  if(op=='Z'){reset();continue;}
  await_ready();
  if(op=='W'){d.addr=a;d.wdata=b;d.write_commit=1;tick();d.write_commit=0;d.eval();writes++;}
  else if(op=='R'){d.addr=a;tick();tick();if(d.rdata!=b){std::cerr<<"READ "<<ops<<" addr "<<a<<" expected "<<b<<" got "<<int(d.rdata)<<"\n";return 1;}reads++;}
  else{
   if(op=='T'){
    d.addr=a;d.wdata=b;d.write_commit=1;writes++;
    char sop;f>>sop>>a>>b;assert(sop=='S');ops++;
   }
   d.sample_tick=1;tick();d.sample_tick=0;d.write_commit=0;int t=0;
   while(!d.sample_valid){tick();if(++t>552){std::cerr<<"deadline at sample "<<samples<<" op "<<ops<<"\n";return 1;}}
   max_cycles=std::max(max_cycles,t+1);
   if(int16_t(d.left)!=a||int16_t(d.right)!=b){std::cerr<<"SAMPLE "<<samples<<" op "<<ops<<" expected "<<a<<","<<b<<" got "<<int16_t(d.left)<<","<<int16_t(d.right)<<"\n";return 1;}
   samples++;
  }
 }
 std::cout<<"Baseline cycle comparisons: "<<clocks<<"\n";
 std::cout<<"Frozen-emulator exact stereo samples: "<<samples<<"; writes: "<<writes<<"; register reads: "<<reads<<"; maximum render clocks: "<<max_cycles<<"/562\n";
}
