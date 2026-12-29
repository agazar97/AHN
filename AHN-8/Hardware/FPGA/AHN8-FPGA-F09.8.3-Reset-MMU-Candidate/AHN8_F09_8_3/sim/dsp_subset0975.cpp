#include <cstdint>
#include <cassert>
#include <iostream>
#include <array>
using U=uint64_t;
struct Result {U fold,gain,additive_sum,add_result,mix_rounded;};
static Result dut(U m,U c,U gain_base,U gain_inc,U product,U mix_source,U add_a,U add_b,U add_cin) {
    U gain_hi=(product>>16)&0x1ffff;
#include "dsp_expr.h"
}
static int64_t sign(U x,int n) {
    return (x & (U(1)<<(n-1))) ? int64_t(x)-int64_t(U(1)<<n) : int64_t(x);
}
static U bits(int64_t x,int n) {return U(x)&((U(1)<<n)-1);}
static U checked=0;
static void check(U m,U c,U base,U inc,U p,U mix,U a,U b,U cin) {
    auto r=dut(m,c,base,inc,p,mix,a,b,cin);
    assert(r.fold==(((p>>16)&0xffff)+(p&0xffff)));
    assert(r.gain==bits(sign(base,17)+int64_t(inc),18));
    assert(r.additive_sum==bits(sign(m,16)+sign(c,16),17));
    assert(r.add_result==((a+b+cin)&0xffffff));
    int64_t ms=sign(mix,20);
    assert(r.mix_rounded==bits(ms+(ms<0?7:0),20));
    int64_t rounded=sign(r.mix_rounded,20);
    // Signed arithmetic shift, model floor division of rounded value.
    int64_t divided=rounded>=0?rounded/8:-((-rounded+7)/8);
    assert(divided==ms/8);
    ++checked;
}
static U rng=0x14356afe9187b432ULL;
static U next(){rng^=rng<<13;rng^=rng>>7;rng^=rng<<17;return rng;}
int main(){
    // Exercise every mixer input with max lower-lane carry and both cin.
    for(U x=0;x<0x100000;x++)for(U ci=0;ci<2;ci++)
        check(0xffff,0x8000,0x1ffff,1,0x1ffffffff,x,0xffffff,0xffffff,ci);
    std::cout<<"PASS exhaustive mix rounding / inter-lane carry: "<<checked<<" vectors\n";
    U prev=checked;
    // Every gain correction input and both increment values, max fold inputs.
    for(U x=0;x<0x20000;x++)for(U inc=0;inc<2;inc++)
        check(0x8000,0xffff,x,inc,0x1ffffffff,0x80000,0xffffff,0xffffff,1);
    std::cout<<"PASS exhaustive gain correction: "<<checked-prev<<" vectors\n";
    prev=checked;
    // Cross signed and unsigned boundaries with all possible carry controls.
    for(U m: {0u,1u,0x7fffu,0x8000u,0xffffu})
    for(U c: {0u,1u,0x7fffu,0x8000u,0xffffu})
    for(U p: {0ULL,1ULL,0xffffULL,0x7fffffffULL,0x100000000ULL,0x1ffffffffULL})
    for(U a: {0u,1u,0x7fffffu,0x800000u,0xffffffu})
    for(U b: {0u,1u,0x7fffffu,0x800000u,0xffffffu})
    for(U ci: {0u,1u})
      check(m,c,0x1ffff,ci,p,0xfffff,a,b,ci);
    std::cout<<"PASS crossed edge/carry vectors: "<<checked-prev<<" vectors\n";
    prev=checked;
    for(int i=0;i<2000000;i++) {
        U m=next()&0xffff,c=next()&0xffff,g=next()&0x1ffff,inc=next()&1;
        U p=next()&0x1ffffffffULL,mix=next()&0xfffff,a=next()&0xffffff,b=next()&0xffffff,ci=next()&1;
        check(m,c,g,inc,p,mix,a,b,ci);
    }
    std::cout<<"PASS randomized all lanes: "<<checked-prev<<" vectors\n";
    std::cout<<"PASS total "<<checked<<" packed arithmetic vectors; "<<5*checked<<" individual result comparisons\n";
}
