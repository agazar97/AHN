#include "Vi2s_compare_0961.h"
#include <cstdint>
#include <iostream>
int main() {
 Vi2s_compare_0961 d;
 d.sys_clk=d.serial_clk=d.sample_valid=0;
 d.sys_rst=d.serial_rst=1;d.left=d.right=0;d.eval();
 uint32_t rng=0x951c1234; unsigned reset_count=0; uint64_t checks=0;
 auto next=[&](){rng^=rng<<13;rng^=rng>>17;rng^=rng<<5;return rng;};
 for(unsigned t=1;t<=3000000;++t){
  if(t==120){d.sys_rst=0;d.serial_rst=0;}
  if(t>120&&t%7919==0){d.serial_rst=1;++reset_count;}
  if(t>120&&t%7919==223)d.serial_rst=0;
  if(t>120&&t%19997==0)d.sys_rst=1;
  if(t>120&&t%19997==317)d.sys_rst=0;
  // Pause either clock for long enough to interrupt a frame.
  if(t%3==0&&(t%24001<20000))d.serial_clk=!d.serial_clk;
  if(t%14==0&&(t%35023<30000)){
   d.sys_clk=!d.sys_clk;
   if(d.sys_clk){auto n=next();d.sample_valid=(n&31)==0;d.left=n>>16;d.right=n&65535;}
  }
  d.eval();
  if(t>120){++checks;if(d.actual!=d.expected||d.timer_diff){std::cerr<<"Mismatch at "<<t<<" got "<<int(d.actual)<<" expected "<<int(d.expected)<<"\n";return 1;}}
 }
 std::cout<<"PASS "<<checks<<" stress ticks, "<<reset_count<<" serial reset pulses, independently stopped system and serial clocks, arbitrary samples\n";
}
