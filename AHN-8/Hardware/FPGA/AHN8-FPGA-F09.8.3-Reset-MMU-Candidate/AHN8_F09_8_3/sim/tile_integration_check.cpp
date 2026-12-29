#include "Vahn8_f042_test_top.h"
#include "psram_model.hpp"
#include <iostream>
#include <fstream>
using D=Vahn8_f042_test_top;
struct Bench{
 D d;PsramModel p;
 uint64_t ns=0,nm=1,np=3,sc=0,mc=0,px=0,retired0=0,dbg_count=0,vdp_count=0,request_sc=0,max_latency=0;
 unsigned sh=42,mh=28,ph=45;
 bool debug=false,dbg_inflight=false,vdp_inflight=false,pixel_edge=false;
 unsigned lastx=0,lasty=0,last_rgb=0;
 unsigned priorx=0,priory=0,prior_rgb=0;
 void tick(){
  auto t=std::min({ns,nm,np});
  bool s=ns==t,m=nm==t,pix=np==t,sr=s&&!d.sys_clk,mr=m&&!d.mem_clk,pr=pix&&!d.pixel_clk;
  if(mr)p.drive(d);
  if(sr&&debug&&!dbg_inflight&&!d.dbg_valid){
   d.dbg_valid=1;d.dbg_write=1;d.dbg_addr=0x200000+(dbg_count&255);d.dbg_wdata=dbg_count&255;
  }
  d.eval();
  if(sr){
   if(d.dbg_valid&&d.dbg_ready)dbg_inflight=true;
   if(d.dbg_rsp_valid){p.check(dbg_inflight&&!d.client_rsp_error,"debug lost or error");dbg_inflight=false;dbg_count++;}
   if(d.vdp_req&&d.vdp_ready){p.check(!vdp_inflight,"VDP duplicate accept");vdp_inflight=true;request_sc=sc;vdp_count++;}
   if(d.vdp_rsp){p.check(vdp_inflight&&!d.client_rsp_error,"VDP response invalid");vdp_inflight=false;max_latency=std::max(max_latency,sc-request_sc);}
  }
  if(mr)p.sample(d);
  pixel_edge=pr;
  if(pr){priorx=lastx;priory=lasty;prior_rgb=last_rgb;lastx=d.x;lasty=d.y;}
  if(s){d.sys_clk=!d.sys_clk;ns+=sh;if(sr)sc++;}
  if(m){d.mem_clk=!d.mem_clk;nm+=mh;if(mr)mc++;}
  if(pix){d.pixel_clk=!d.pixel_clk;np+=ph;if(pr)px++;}
  d.eval();
  if(sr&&dbg_inflight)d.dbg_valid=0;
  if(pr)last_rgb=d.rgb;
 }
 void step_sys(){auto x=sc;while(sc==x)tick();}
 void start(){
  d.pico_rx=1;d.sys_clk=0;d.mem_clk=0;d.pixel_clk=0;d.sys_rst=1;d.mem_rst=1;d.pixel_rst=1;
  d.phy_lock_ok=1;d.mem_lock_ok=1;d.button_n=1;d.dbg_valid=0;d.stall_vdp=0;d.eval();
  for(int i=0;i<32;i++)step_sys();
  d.sys_rst=0;d.mem_rst=0;d.pixel_rst=0;
 }
 void until(auto condition,uint64_t limit,const char* msg){auto start=sc;while(!condition()&&sc-start<limit){tick();if(d.fault)throw std::runtime_error("core fault");}p.check(condition(),msg);}
};
unsigned expand(unsigned n){return (n<<4)|n;}
unsigned expected(unsigned x,unsigned y,unsigned scrollx=509,unsigned scrolly=507){
 if(x>=640||y>=480)return 0;
 unsigned sx=((x>>1)+scrollx)&511,sy=((y>>1)+scrolly)&511;
 unsigned map=(sy>>3)*64+(sx>>3);
 unsigned entry=(map&255)|(((map*0x23)&255)<<8);
 unsigned tile=entry&511,row=(sy&7)^((entry&0x4000)?7:0),col=(sx&7)^((entry&0x2000)?7:0);
 unsigned byte=((tile&255)+(tile>>8)*0x55+row*4+(col>>1))&255;
 unsigned nib=(col&1)?byte&15:byte>>4,pal=((entry>>9)&15)*16+nib;
 unsigned w=pal|((pal&15)<<8);
 if(pal==0)w=0x0C7;
 if(pal==255)w=0xBFF;
 return (expand(w>>8)<<16)|(expand((w>>4)&15)<<8)|expand(w&15);
}
// Independent TMDS decoder: valid data round-trip, not merely RGB bus.
unsigned decode(unsigned symbol){
 unsigned q=symbol&255;if(symbol&512)q^=255;
 unsigned v=q&1;for(int n=1;n<8;n++){unsigned bit=((q>>n)^(q>>(n-1)))&1;if(!(symbol&256))bit^=1;v|=bit<<n;}return v;
}
int main(int argc,char** argv){
 try{
  Bench b;if(argc>=4){b.sh=std::stoul(argv[1]);b.mh=std::stoul(argv[2]);b.ph=std::stoul(argv[3]);}
  if(argc==5)b.p.extra_read_delay=std::stoul(argv[4]);
  std::cout<<"Clock half-periods "<<b.sh<<":"<<b.mh<<":"<<b.ph<<"; extra read delay "<<b.p.extra_read_delay<<" user cycles\n";
  b.start();
  b.until([&]{return b.d.result_written;},20000000,"guest tile demo did not complete");
  b.p.check(b.d.result==0x2a,"guest diagnostic failed");
  std::cout<<"PASS guest ROM diagnostic and tile VRAM generation; sys cycles "<<b.sc<<", retired "<<b.d.retired<<"\n";
  for(unsigned t=0;t<512;t++)for(unsigned i=0;i<32;i++)
   b.p.check(b.p.ram[0x19600+t*32+i]==(((t&255)+(t>>8)*0x55+i)&255),"guest tile pattern byte mismatch");
  for(unsigned i=0;i<4096;i++){
   b.p.check(b.p.ram[0x1d600+i*2]==(i&255),"tile map low mismatch");
   b.p.check(b.p.ram[0x1d601+i*2]==((i*0x23)&255),"tile map high mismatch");
  }
  std::cout<<"PASS 16384 pattern bytes and 8192 tile map bytes via guest MMIO\n";
  b.debug=true;
  // Wait for next complete frame AFTER a shadow-control preparation interval.
  b.until([&]{return b.pixel_edge&&b.lastx==0&&b.lasty==523&&b.d.control==1;},2000000,"frame prep not found");
  b.until([&]{return b.pixel_edge&&b.lastx==0&&b.lasty==0;},100000,"frame start not found");
  uint16_t dropped0=b.d.lines_dropped;uint16_t complete0=b.d.lines_completed;
  uint64_t cpu0=b.d.retired,dbg0=b.dbg_count;
  std::ifstream gold("sim/tile_golden.rgb",std::ios::binary);
  b.p.check(!!gold,"frozen emulator golden missing");
  unsigned active=0,control_checks=0;bool first=true;
  std::ofstream out("validation/tile_frame.ppm",std::ios::binary);
  out<<"P6\n320 240\n255\n";
  for(unsigned i=0;i<420000;i++){
   if(!first){do{b.tick();}while(!b.pixel_edge);}first=false;
   unsigned x=b.lastx,y=b.lasty;
   b.p.check(x==i%800&&y==i/800,"raster discontinuity");
   unsigned want=expected(x,y);
   if(b.last_rgb!=want){std::cerr<<"pixel "<<x<<","<<y<<" actual "<<std::hex<<b.last_rgb<<" expected "<<want<<std::dec<<" drops "<<b.d.lines_dropped<<" max "<<b.d.max_cycles<<"\n";throw std::runtime_error("scanout mismatch");}
   if(x<640&&y<480){
    active++;
    if(!(x&1)&&!(y&1)){
     char p[3]={char(b.last_rgb>>16),char(b.last_rgb>>8),char(b.last_rgb)},g[3];
     gold.read(g,3);b.p.check(!!gold&&std::equal(p,p+3,g),"frozen Studio RGB mismatch");
     out.write(p,3);
    }
   }
   if(i>0){
    unsigned ox=b.priorx,oy=b.priory;
    if(ox<640&&oy<480){
     b.p.check(decode(b.d.tmds_red)==(b.prior_rgb>>16)&&decode(b.d.tmds_green)==((b.prior_rgb>>8)&255)&&decode(b.d.tmds_blue)==(b.prior_rgb&255),"TMDS external renderer pipeline alignment");
    }else{
     bool hs=!(ox>=656&&ox<752),vs=!(oy>=490&&oy<492);
     unsigned tokens[]={0x354,0x0ab,0x154,0x2ab};
     b.p.check(b.d.tmds_blue==tokens[(vs?2:0)|(hs?1:0)]&&b.d.tmds_green==tokens[0]&&b.d.tmds_red==tokens[0],"TMDS sync alignment");
     control_checks++;
    }
   }
  }
  out.close();b.p.check(gold.peek()==EOF,"golden length mismatch");
  b.p.check(b.d.lines_dropped==dropped0,"renderer dropped line under contention");
  b.p.check(active==307200&&b.d.retired>cpu0&&b.dbg_count>dbg0,"missing pixels or client starvation");
  std::cout<<"PASS one full tile frame, "<<active<<" active physical pixels, "<<control_checks<<" control periods, exact TMDS decode; CPU retired "<<b.d.retired-cpu0<<", debug completions "<<b.dbg_count-dbg0<<"\n";
  std::cout<<"PASS no dropped lines, max render "<<b.d.max_cycles<<" sys cycles / 1600; max accepted burst response "<<b.max_latency<<" sys cycles, "<<b.vdp_count<<" VDP bursts\n";
  // Force a missing line: block VDP requests starting at physical line 10,
  // so logical row 6 (physical y12/13) must be wholly black.
  b.until([&]{return b.pixel_edge&&b.lastx==0&&b.lasty==10;},200000,"stall start not found");
  b.d.stall_vdp=1;
  auto drop_before=b.d.lines_dropped;
  while(!(b.pixel_edge&&b.lastx==0&&b.lasty==12)){b.tick();}
  b.p.check(b.d.lines_dropped>drop_before,"forced deadline not counted");
  b.d.stall_vdp=0;
  unsigned checked=0;
  while(!(b.pixel_edge&&b.lastx==0&&b.lasty==14)){
   if(b.pixel_edge&&b.lastx<640&&b.lasty>=12){b.p.check(b.last_rgb==0,"missed line not fully black");checked++;}
   b.tick();
  }
  b.p.check(checked==1280,"black fallback coverage");
  b.p.check(b.last_rgb==expected(0,14),"renderer failed to recover next logical row");
  std::cout<<"PASS forced deadline miss, 1280 black physical pixels and recovery on next row\n";
  // A debug write sets the guest's command flag; it is the real CPU that
  // writes the scroll registers. No test-only override of the VDP ports.
  b.debug=false;
  b.until([&]{return !b.dbg_inflight&&!b.d.dbg_valid;},20000,"debug drain");
  b.d.dbg_valid=1;b.d.dbg_write=1;b.d.dbg_addr=0x8008;b.d.dbg_wdata=0xA7;
  b.until([&]{return b.d.result==0x2b;},20000,"guest scroll command");
  // Shadow updates must not affect the current frame at the next row.
  b.until([&]{return b.pixel_edge&&b.lastx==80&&b.lasty==20;},100000,"current frame sample");
  b.p.check(b.last_rgb==expected(80,20),"shadow scroll leaked mid-frame");
  // Resume contention, verify the next full frame at aligned scroll.
  b.debug=true;
  b.until([&]{return b.pixel_edge&&b.lastx==0&&b.lasty==523;},1000000,"next frame prep");
  b.until([&]{return b.pixel_edge&&b.lastx==0&&b.lasty==0;},100000,"aligned start");
  std::ifstream aligned("sim/tile_golden_aligned.rgb",std::ios::binary);
  std::ofstream aligned_out("validation/tile_frame_aligned.ppm",std::ios::binary);
  aligned_out<<"P6\n320 240\n255\n";
  auto dropped1=b.d.lines_dropped;auto cpu1=b.d.retired,dbg1=b.dbg_count;
  for(unsigned i=0;i<420000;i++){
   if(i){do{b.tick();}while(!b.pixel_edge);}
   unsigned x=b.lastx,y=b.lasty;
   b.p.check(x==i%800&&y==i/800,"aligned raster discontinuity");
   b.p.check(b.last_rgb==expected(x,y,0,0),"aligned tile pixel mismatch");
   if(x<640&&y<480&&!(x&1)&&!(y&1)){
    char p[3]={char(b.last_rgb>>16),char(b.last_rgb>>8),char(b.last_rgb)},g[3];
    aligned.read(g,3);b.p.check(!!aligned&&std::equal(p,p+3,g),"aligned Studio RGB mismatch");aligned_out.write(p,3);
   }
  }
  aligned_out.close();b.p.check(aligned.peek()==EOF,"aligned golden length mismatch");
  b.p.check(b.d.lines_dropped==dropped1&&b.d.retired>cpu1&&b.dbg_count>dbg1,"aligned frame drops/starvation");
  std::cout<<"PASS guest scroll change latched next frame; full aligned frame matches frozen Studio; CPU retired "<<b.d.retired-cpu1<<", debug completions "<<b.dbg_count-dbg1<<"; max render "<<b.d.max_cycles<<" sys cycles\n";
  // Exercise warm-reset drain while tile reservation is active.
  b.debug=false;
  b.until([&]{return b.d.urgent;},100000,"tile reservation not observed");
  b.d.button_n=0;
  b.until([&]{return b.d.guest_reset;},10000,"warm reset blocked by tile reservation");
  b.d.button_n=1;
  b.until([&]{return !b.d.guest_reset;},10000,"warm reset release");
  b.until([&]{return b.d.result_written;},20000000,"warm reboot tile demo");
  b.p.check(b.d.result==0x2a,"warm reboot tile diagnostic");
  std::cout<<"PASS warm reset drains tile reservation; guest diagnostic and tile reinitialization pass\n";
  return 0;
 }catch(const std::exception& e){std::cerr<<"FAIL "<<e.what()<<"\n";return 1;}
}
