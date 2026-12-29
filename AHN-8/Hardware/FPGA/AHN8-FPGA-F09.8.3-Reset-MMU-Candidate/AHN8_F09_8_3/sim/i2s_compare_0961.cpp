#include "Vi2s_compare_0961.h"
#include <cstdint>
#include <iostream>
int main() {
 uint64_t checks=0,requests=0,underruns=0,ones=0;
 for(unsigned phase=0;phase<28;++phase){
  Vi2s_compare_0961 d;
  d.sys_clk=d.serial_clk=d.sample_valid=0;
  d.sys_rst=d.serial_rst=1; d.left=d.right=0; d.eval();
  unsigned n=0,delay=0,prior=0;
  uint32_t word=0;
  // 756 MHz time units. Sweep system phase and arrivals near cutoff.
  for(unsigned t=1;t<=15750*100;++t){
   if(t==280)d.sys_rst=0;
   if(t==840)d.serial_rst=0;
   if(t==15750*50+391){d.serial_rst=1;delay=0;}
   if(t==15750*50+972)d.serial_rst=0;
   bool sys=(t+phase)%14==0,ser=t%3==0;
   if(!sys&&!ser)continue;
   if(sys){
    d.sys_clk=!d.sys_clk;
    if(d.sys_clk){
     d.sample_valid=0;
     if((d.expected&16)&&!d.serial_rst){
      ++requests;++n;
      delay=(n%21==0)?0:(n%21<5?2+n%4:543+n%16);
      word=(n*0x9e3779b9u)^(phase*0xc731a265u);
     }
     if(delay&&--delay==0){d.sample_valid=1;d.left=word>>16;d.right=word&65535;}
    }
   }
   if(ser)d.serial_clk=!d.serial_clk;
   d.eval();
   if(t<280)continue;
   ++checks;
   if(d.actual!=d.expected||d.timer_diff){
    std::cerr<<"phase "<<phase<<" time "<<t<<" got "<<int(d.actual)<<" expected "<<int(d.expected)<<"\n";
    return 1;
   }
   if((d.actual&1)&&!(prior&1))++underruns;
   if((d.actual&2)&&!(prior&2))++ones;
   prior=d.actual;
  }
 }
 if(underruns<56||requests<2700||ones<1000)return 2;
 std::cout<<"PASS F09.6.0 comparison over 28 clock offsets, "<<checks<<" event checks, "<<requests<<" requests, "<<underruns<<" underrun assertions and "<<ones<<" data rises\n";
}
