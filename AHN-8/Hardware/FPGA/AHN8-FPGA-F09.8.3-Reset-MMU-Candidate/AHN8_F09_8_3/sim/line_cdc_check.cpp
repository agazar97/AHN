#include "Vahn8_video_line_cdc.h"
#include <iostream>
#include <stdexcept>
#include <algorithm>
#include <cstdlib>
using D=Vahn8_video_line_cdc;
void check(bool b,const char* s){if(!b)throw std::runtime_error(s);}
int main(int argc,char** argv){
 try{
  D d; unsigned ph=argc>1?std::atoi(argv[1]):10,sh=argc>2?std::atoi(argv[2]):9;
  uint64_t np=1,ns=0,pixel=0,events=0;unsigned expect=1;
  d.pixel_clk=0;d.sys_clk=0;d.pixel_rst=1;d.sys_rst=1;d.x=0;d.y=0;d.eval();
  while(pixel<2*800*525+400){
   auto t=std::min(np,ns);bool p=np==t,s=ns==t,pr=p&&!d.pixel_clk,sr=s&&!d.sys_clk;
   if(pr){
    if(pixel==32){d.pixel_rst=0;d.sys_rst=0;}
    if(pixel>=32){auto i=pixel-32;d.x=i%800;d.y=(i/800)%525;}
   }
   d.eval();
   if(p){d.pixel_clk=!d.pixel_clk;np+=ph;if(pr)pixel++;}
   if(s){d.sys_clk=!d.sys_clk;ns+=sh;}
   d.eval();
   if(sr&&!d.sys_rst&&d.line_event){
    check(d.sys_line==expect,"wrong, duplicated or lost raster line");
    expect=(expect+1)%525;events++;
   }
  }
  check(events==1050,"incomplete two-frame line transfer");
  // Destination reset and source clock reset, then restart a new frame.
  d.pixel_rst=1;d.sys_rst=1;
  for(unsigned i=0;i<64;i++){d.pixel_clk=0;d.sys_clk=0;d.eval();d.pixel_clk=1;d.sys_clk=1;d.eval();}
  d.pixel_clk=0;d.sys_clk=0;d.x=0;d.y=0;d.pixel_rst=0;d.sys_rst=0;d.eval();
  pixel=0;events=0;expect=1;np=1;ns=0;
  while(pixel<3*800+100){
   auto t=std::min(np,ns);bool p=np==t,s=ns==t,pr=p&&!d.pixel_clk,sr=s&&!d.sys_clk;
   if(pr){d.x=pixel%800;d.y=pixel/800;}
   d.eval();
   if(p){d.pixel_clk=!d.pixel_clk;np+=ph;if(pr)pixel++;}
   if(s){d.sys_clk=!d.sys_clk;ns+=sh;}
   d.eval();
   if(sr&&d.line_event){check(d.sys_line==expect,"line restart failure");expect++;events++;}
  }
  check(events==3,"restart event count");
  std::cout<<"PASS "<<ph<<":"<<sh<<" half-periods, 1050 ordered raster events across two frames, reset/restart\n";
  return 0;
 }catch(const std::exception& e){std::cerr<<"FAIL "<<e.what()<<"\n";return 1;}
}
