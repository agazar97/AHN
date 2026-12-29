#include "Vahn8_vdp_local.h"
#include <iostream>
#include <stdexcept>
using D=Vahn8_vdp_local;
void check(bool v,const char* s){if(!v)throw std::runtime_error(s);}
void tick(D& d){d.clk=0;d.eval();d.clk=1;d.eval();d.clk=0;d.eval();}
unsigned byte_at(unsigned n){return (n*73+(n>>8)*19+0x5a)&255;}
int main(){try{
 D d;d.rst=1;d.wr=0;d.addr=0;d.data=0;d.pattern_addr=0;d.oam_addr=0;tick(d);d.rst=0;
 for(unsigned i=0;i<4096;i++)tick(d);
 check(d.initialized,"cold clear incomplete");
 for(unsigned i=0;i<4096;i++){d.pattern_addr=i;d.oam_addr=i&511;tick(d);check(!d.pattern_data&&!d.oam_data,"cold clear not zero");}
 for(unsigned i=0;i<16384;i++){
  d.wr=1;d.addr=0x19600+i;d.data=byte_at(i);d.pattern_addr=i/4;tick(d);
  check(((d.pattern_data>>((i&3)*8))&255)==byte_at(i),"pattern collision forwarding");
 }
 for(unsigned i=0;i<512;i++){d.wr=1;d.addr=0x1f600+i;d.data=byte_at(i+16384);d.oam_addr=i;tick(d);check(d.oam_data==byte_at(i+16384),"OAM collision forwarding");}
 for(unsigned i: {0x195ff,0x1d600,0x1f5ff,0x1f800,0x29600}){d.wr=1;d.addr=i;d.data=0xff;tick(d);}
 d.wr=0;
 for(unsigned i=0;i<4096;i++){
  d.pattern_addr=i;d.oam_addr=i&511;tick(d);unsigned w=0;
  for(unsigned j=0;j<4;j++)w|=byte_at(i*4+j)<<(j*8);
  check(d.pattern_data==w,"pattern mirror alias/lane error");check(d.oam_data==byte_at(16384+(i&511)),"OAM alias error");
 }
 d.rst=1;tick(d);d.rst=0;for(unsigned i=0;i<4096;i++)tick(d);
 for(unsigned i=0;i<4096;i++){d.pattern_addr=i;d.oam_addr=i&511;tick(d);check(!d.pattern_data&&!d.oam_data,"second cold clear not zero");}
 std::cout<<"PASS 16384 pattern + 512 OAM byte writes including simultaneous row reads, every address, boundary non-alias, repeat cold clear\n";
 return 0;
}catch(const std::exception& e){std::cerr<<"FAIL "<<e.what()<<"\n";return 1;}}
