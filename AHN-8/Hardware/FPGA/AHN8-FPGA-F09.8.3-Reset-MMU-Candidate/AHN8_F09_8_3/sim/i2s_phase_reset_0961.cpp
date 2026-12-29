#include "Vi2s_compare_0961.h"
#include <cstdint>
#include <iostream>
#include <stdexcept>
// Sweep a one-serial-clock reset at all 2625 phases of the frame.
// 756 MHz time units reproduce 126 MHz serial / 27 MHz system clocks.
int main() {
 uint64_t checks=0, serial_cycles=0, requests=0;
 for(unsigned phase=0;phase<2625;++phase){
  Vi2s_compare_0961 d;
  d.sys_clk=d.serial_clk=d.sample_valid=0;
  d.sys_rst=d.serial_rst=1;d.left=d.right=0;d.eval();
  uint64_t t=0;uint32_t rand=0x9e3779b9u+phase;unsigned delay=0;
  bool compare=false;
  auto ticks=[&](unsigned cycles){
   for(unsigned u=0;u<cycles*6;++u){
    ++t;
    bool sys=t%14==0,ser=t%3==0;
    if(!sys&&!ser)continue;
    if(sys){
     d.sys_clk=!d.sys_clk;
     if(d.sys_clk){
      d.sample_valid=0;
      if(d.expected&16){++requests;delay=3+(rand&7);}
      if(delay&&--delay==0){
       rand^=rand<<13;rand^=rand>>17;rand^=rand<<5;
       d.left=rand>>16;d.right=rand;d.sample_valid=1;
      }
     }
    }
    if(ser)d.serial_clk=!d.serial_clk;
    d.eval();
    if(compare){
     ++checks;
     if(d.actual!=d.expected||d.timer_diff)
      throw std::runtime_error("phase "+std::to_string(phase)+" tick "+std::to_string(t));
    }
   }
   serial_cycles+=cycles;
  };
  try{
   ticks(32);compare=true;
   d.sys_rst=d.serial_rst=0;
   ticks(2625+phase); // warm frame and selected offset
   d.serial_rst=1;ticks(1);d.serial_rst=0;
   ticks(2*2625+16); // two complete recovered frames
  }catch(const std::exception& e){std::cerr<<"FAIL "<<e.what()<<"\n";return 1;}
 }
 std::cout<<"PASS exhaustive one-cycle serial reset at each of 2625 frame phases; "
          <<serial_cycles<<" serial clocks, "<<checks<<" event comparisons, "<<requests<<" sample requests\n";
}
