#include "Vscanout_compare.h"
#include <iostream>
#include <cstdlib>
#include <cstdint>
Vscanout_compare d;
uint32_t seed=0x180618,clk=0,job=0,requests=0,pixels=0,delay=0;
uint32_t rnd(){seed^=seed<<13;seed^=seed>>17;seed^=seed<<5;return seed;}
uint8_t oam[512];
void fail(const char* msg){std::cerr<<msg<<" job "<<job<<" clock "<<clk<<"\n";std::exit(1);}
void step(){
 ++clk;d.sys_clk=0;d.req_ready=(rnd()&3)!=0;
 d.rsp_valid=delay&&--delay==0;
 d.rsp_error=d.rsp_valid&&job==2049;
 for(int i=0;i<4;i++)d.rsp_data[i]=rnd();
 d.eval();if(!d.sys_rst&&d.mismatch)fail("before edge");
 if(d.req_valid&&d.req_ready){
  if(delay)fail("overlapping transactions");
  ++requests;delay=(job==2050)?1700:1+rnd()%15;
 }
 pixels+=d.emit_pixel;
 unsigned pat=d.pattern_addr,pal=d.palette_index,oa=d.oam_addr;
 d.sys_clk=1;d.eval();
 d.pattern_data=pat*0x9e3779b9u+job;
 d.oam_data=oam[oa];d.palette_rgb=(pal*13)&4095;
 d.eval();if(d.mismatch)fail("after edge");
}
int main(){
 d.sys_rst=1;d.enabled=0;d.raster_event=0;step();d.sys_rst=0;
 for(job=1;job<=2052;job++){
  d.enabled=1;d.raster_event=0;for(int k=0;k<325;++k)step();
  unsigned line=((job-1)/4)%240;
  d.control=job<=2048 ? 1+2*((job-1)%4) : 1;
  d.scroll_x=((job-1)/4+127*((job-1)%4))&511;
  d.scroll_y=rnd()&511;d.palette_bank=rnd()&15;
  for(unsigned i=0;i<64;i++){
   unsigned a=8*i;
   int x=i==0?-15:i==1?319:i==2?-1:i==3?320:int(rnd()%360)-20;
   int y=int(line)-int(rnd()%8);
   oam[a]=x;oam[a+1]=x>>8;oam[a+2]=y;oam[a+3]=y>>8;
   oam[a+4]=rnd();oam[a+5]=rnd();oam[a+6]=i<job%19?1+(rnd()&2):0;
  }
  d.raster_line=line?2*(line-1):523;d.raster_event=1;step();d.raster_event=0;
  for(int n=0;d.busy;++n){
   if(n>2000)fail("stuck");
   if(job==2051&&delay)d.enabled=0;
   step();
  }
  if(delay)fail("undrained response");
 }
 if(d.lines_completed!=2049||d.lines_dropped!=3)fail("line totals");
 std::cout<<"PASS F06.1.7 scanout comparison: "<<clk<<" clocks, "<<requests<<" bursts, "
 <<pixels<<" pixel writes, "<<d.lines_completed<<" completed lines, error/timeout/disable and recovery, peak "<<d.max_cycles<<"/1600\n";
}
