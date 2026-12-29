#include <cstdint>
#include <cassert>
#include <iostream>
int main(){
 uint64_t cases=0;
 for(unsigned t=1;t<=255;t++){
  unsigned n=t*384,recip=(1u<<24)/n;
  for(unsigned delta=0;delta<=65535;delta++){
   unsigned q=(delta*recip)>>24,rem=delta-q*n;
   if(rem>=n){rem-=n;q++;}
   assert(q==delta/n&&rem==delta%n);
   cases++;
  }
 }
 std::cout<<"Exact reciprocal correction: "<<cases<<" numerator-duration combinations (all 16-bit deltas and 255 nonzero times)\n";
}
