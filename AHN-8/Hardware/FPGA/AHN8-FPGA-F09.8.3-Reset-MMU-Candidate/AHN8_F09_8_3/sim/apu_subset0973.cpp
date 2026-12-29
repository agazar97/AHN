#include "apu0973.h"
#include <iostream>
#include <random>
#include <cstdlib>
#include <cstdint>
Old a;New b;
uint64_t cases=0,mux_cases=0;
void check(bool ok,const char* msg){if(!ok){std::cerr<<"FAIL "<<msg<<" stage="<<a.env_stage<<" error="<<a.env_error<<" rem="<<a.env_rem<<" q="<<a.env_q<<" value="<<a.env_value<<" units="<<a.env_units<<"\n";std::exit(1);}}
void seed(unsigned stage,unsigned error,unsigned rem,unsigned q,unsigned value,unsigned units,unsigned remaining){
 a.env_stage=b.env_stage=stage;a.env_error=b.env_error=error;a.env_rem=b.env_rem=rem;
 a.env_q=b.env_q=q;a.env_value=b.env_value=value;a.env_units=b.env_units=units;
 a.env_remaining=b.env_remaining=remaining;
}
void step(){
 unsigned er=a.env_error, val=a.env_value, remaining=a.env_remaining;
 bool adv=a.env_stage!=0&&a.env_stage!=3&&remaining!=1;
 unsigned sum=(131072+er+a.env_rem)&262143,carry=(sum>>17)==0;
 unsigned expected=(sum-(carry?(a.env_units<<7):0))&131071;
 unsigned step=a.env_q+carry;
 unsigned amp=(val+(a.env_stage==1?step:0u-step))&65535;
 b.state=b.ENV_WAIT;b.env_wait_step();b.state=b.LEVEL_MUL;b.level_mul_step();
 a.state=a.ENV_ADV;b.state=b.ENV_ADV;a.env_adv_step();b.env_adv_step();
 check(a.env_error==b.env_error&&a.env_value==b.env_value&&a.env_remaining==b.env_remaining,"envelope DDA");
 check(a.env_error==(adv?expected:er)&&a.env_value==(adv?amp:val)&&a.env_remaining==(adv?((remaining-1)&131071):remaining),"independent DDA arithmetic");
 ++cases;
}
int main(){
 std::mt19937 rng(0x0973);
 // All 17-bit error states with corner remainders and several durations.
 for(unsigned e=0;e<131072;e++)for(unsigned r:{0u,1u,127u,128u,32767u,32768u,65534u,65535u})
  for(unsigned u:{0u,1u,3u,384u,765u,1023u})seed(1,e,r,e&255,e&65535,u,2),step();
 std::cout<<"PASS exhaustive error domain: "<<cases<<"\n";
 uint64_t before=cases;
 // Every amplitude and quotient, increasing and decreasing, both carry values.
 for(unsigned v=0;v<65536;v++)for(unsigned q=0;q<256;q++)for(unsigned c=0;c<2;c++)for(unsigned st:{1u,2u})
  seed(st,c?131071:0,c?1:0,q,v,3,2),step();
 std::cout<<"PASS exhaustive amplitude/quotient/carry/direction: "<<cases-before<<"\n";
 before=cases;
 for(unsigned i=0;i<2000000;i++)seed(rng()&7,rng()&131071,rng()&65535,rng()&255,rng()&65535,rng()&1023,(i%7==0)?1:rng()&131071),step();
 std::cout<<"PASS randomized envelopes (including inactive and terminal update bypass): "<<cases-before<<"\n";
 // Check that all existing shared adder users are unchanged.
 for(unsigned i=0;i<8192;i++){
  seed(rng()&7,rng()&131071,rng()&65535,rng()&255,rng()&65535,rng()&1023,rng()&131071);
  a.entry_time=b.entry_time=rng()&255;a.voice_q=b.voice_q=rng();a.product=b.product=rng();
  a.ratio_product=b.ratio_product=rng();a.increment=b.increment=rng()&0xffffff;
  a.sum_l=b.sum_l=rng()&0xfffff;a.sum_r=b.sum_r=rng()&0xfffff;a.gain=b.gain=rng()&0x3ffff;
  for(unsigned st=0;st<64;st++){
   if(st==a.ENV_WAIT||st==a.LEVEL_MUL||st==a.ENV_ADV)continue;
   a.state=b.state=st;a.eval();b.eval();check(a.add_result==b.add_result,"existing shared adder state");++mux_cases;
  }
 }
 std::cout<<"PASS unaffected shared-adder state comparisons: "<<mux_cases<<"\nTOTAL "<<cases<<" envelope DDA update comparisons\n";
}
