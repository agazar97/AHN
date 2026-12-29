#include "Vgain_test.h"
#include <cstdint>
#include <cstdlib>
#include <iostream>
int main() {
 Vgain_test d;
 unsigned count=0;
 auto check=[&](int64_t p, int64_t ref) {
  d.product=uint64_t(p)&0x1ffffffffULL;
  d.clk=0; d.eval(); d.clk=1; d.eval();
  int got=int(d.result ^ 0x20000)-0x20000;
  if(got!=ref) {std::cerr<<"P="<<p<<" got "<<got<<" expected "<<ref<<"\n"; std::exit(1);}
  ++count;
 };
 // Include both mix extremes and every possible byte gain.
 for(int x=-36864;x<=36864;++x)
  for(int g=0;g<=255;++g) check(int64_t(x)*g*257,x*g/255);
 std::cout<<"PASS byte gain cases "<<count<<"\n";
 count=0;
 // Every reachable quotient transition, on both sides of zero.
 for(int64_t q=-36864;q<=36864;++q)
  for(int i=-2;i<=2;++i) {
   int64_t p=q*65535+i;
   check(p,p/65535);
  }
 // Sweep every possible envelope amplitude at signed input extremes.
 for(int x:{-32768,-32767,-1,0,1,32767})
  for(int g=0;g<=65535;++g) check(int64_t(x)*g,int64_t(x)*g/65535);
 std::cout<<"PASS word gain and threshold cases "<<count<<"\n";
}
