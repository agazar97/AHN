#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <random>
#include <cassert>
#include "timer_dsp0977.h"
Countdown d;
Timebase t;
uint64_t count_vectors=0,time_vectors=0;
void countdown(unsigned phase,unsigned count,unsigned visible,unsigned dc,unsigned dv) {
 d.phase=phase;d.count=count;d.visible=visible;d.decrement_count=dc;d.decrement_visible=dv;
 d.eval();
 assert(d.phase_next==((phase-1u)&0x3fff));
 assert(d.count_next==((count-dc)&0xffff));
 assert(d.visible_next==((visible-dv)&0xffff));
 ++count_vectors;
}
void timebase(unsigned us,unsigned ms,uint32_t millis) {
 t.us_div=us;t.ms_phase=ms;t.millis=millis;t.eval();
 assert(t.us_next==((us+1u)&31));
 assert(t.ms_next==((ms+1u)&1023));
 assert(t.millis_next==uint32_t(millis+1u));
 // Original gated transition at 26 and 999, including 32-bit rollover.
 unsigned old_us=us==26?0:(us+1)&31;
 unsigned old_ms=us==26?(ms==999?0:(ms+1)&1023):ms;
 uint32_t old_millis=us==26&&ms==999?millis+1u:millis;
 assert((us==26?0:t.us_next)==old_us);
 assert((us==26?(ms==999?0:t.ms_next):ms)==old_ms);
 assert((us==26&&ms==999?t.millis_next:millis)==old_millis);
 ++time_vectors;
}
int main(){
 std::mt19937 rng(0x0977);
 for(unsigned p=0;p<16384;p++)for(unsigned dc=0;dc<2;dc++)for(unsigned dv=0;dv<2;dv++)
  countdown(p,65535,65535,dc,dv);
 std::cout<<"PASS exhaustive phase domain with both decrements: "<<count_vectors<<" vectors\n";
 uint64_t before=count_vectors;
 for(unsigned n=0;n<65536;n++)for(unsigned dc=0;dc<2;dc++)for(unsigned dv=0;dv<2;dv++){
  countdown(16383,n,65535,dc,dv);
  countdown(16383,65535,n,dc,dv);
 }
 std::cout<<"PASS full 16-bit count and visible domains, including zero/borrow: "<<count_vectors-before<<" vectors\n";
 before=count_vectors;
 for(unsigned i=0;i<2000000;i++)countdown(rng()&16383,rng()&65535,rng()&65535,rng()&1,rng()&1);
 std::cout<<"PASS randomized countdown lanes: "<<count_vectors-before<<" vectors\n";
 for(unsigned us=0;us<32;us++)for(unsigned ms=0;ms<1024;ms++)
  for(uint32_t n:{0u,1u,0xffu,0xffffu,0x7fffffffu,0xfffffffeu,0xffffffffu})
   timebase(us,ms,n);
 for(unsigned n=0;n<65536;n++)for(uint32_t hi:{0u,0x10000u,0x7fff0000u,0xffff0000u})
  timebase(26,999,hi|n);
 std::cout<<"PASS exhaustive divider/phase and millis rollover/carry cases: "<<time_vectors<<" vectors\n";
 before=time_vectors;
 for(unsigned i=0;i<2000000;i++)timebase(rng()&31,rng()&1023,rng());
 std::cout<<"PASS randomized timebase lanes: "<<time_vectors-before<<" vectors\n";
 std::cout<<"TOTAL "<<count_vectors<<" countdown vectors; "<<time_vectors<<" timebase vectors; "
          <<3*count_vectors+6*time_vectors<<" model result comparisons\n";
}
