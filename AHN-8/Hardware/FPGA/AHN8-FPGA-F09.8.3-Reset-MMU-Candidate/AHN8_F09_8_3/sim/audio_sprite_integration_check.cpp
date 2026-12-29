#include "Vahn8_f042_test_top.h"
#include "psram_model.hpp"
#include "sdhc_model.hpp"
#include <iostream>
#include <fstream>
using D=Vahn8_f042_test_top;
struct Bench{
 D d;PsramModel p;
 uint64_t ns=0,nm=1,np=3,sc=0,mc=0,px=0,retired0=0,dbg_count=0,vdp_count=0,request_sc=0,max_latency=0,overflow_count=0;
 uint64_t audio_requests=0,audio_replies=0,audio_nonzero=0,audio_last_request=0,audio_max=0;
 bool audio_pending=false;
 Card card{Card::Absent};
 unsigned entries=0,returns=0,acks=0,priorities=0,resume=0;
 void check_irq(unsigned count){
  p.check(entries==count&&returns==count&&acks==count&&priorities==count,"IRQ6 count mismatch");
  p.check(!d.irq_line&&d.irq_sp==0xe000,"IRQ6 pending or bad SP after diagnostics");
 }
 unsigned sh=42,mh=28,ph=45;
 bool debug=false,dbg_inflight=false,vdp_inflight=false,pixel_edge=false;
 unsigned lastx=0,lasty=0,last_rgb=0;
 unsigned priorx=0,priory=0,prior_rgb=0;
 void tick(){
  auto t=std::min({ns,nm,np});
  bool s=ns==t,m=nm==t,pix=np==t,sr=s&&!d.sys_clk,mr=m&&!d.mem_clk,pr=pix&&!d.pixel_clk;
  if(mr)p.drive(d);
  if(sr){
   bool running=d.initialized&&!d.guest_reset&&!d.sys_rst;
   if(!running){audio_pending=false;d.audio_tick=0;}
   else{
    if(d.audio_sample_valid&&audio_pending){audio_replies++;if(d.audio_left||d.audio_right)audio_nonzero++;audio_max=std::max(audio_max,sc-audio_last_request);audio_pending=false;}
    bool fire=sc%1125==0||sc%1125==562;
    if(fire){p.check(!audio_pending,"Audio deadline missed");audio_pending=true;audio_last_request=sc;audio_requests++;}
    d.audio_tick=fire;
   }
  }
  if(sr&&debug&&!dbg_inflight&&!d.dbg_valid){
   d.dbg_valid=1;d.dbg_write=1;d.dbg_addr=0x200000+(dbg_count&255);d.dbg_wdata=dbg_count&255;
  }
  d.eval();
  if(sr){
   if(!d.sys_rst && !d.guest_reset && d.initialized){
    if(d.irq_entry){
     p.check(d.irq_line&&d.irq_sp==0xdffd&&entries==returns,"spurious or nested IRQ");
     ++entries;resume=d.irq_resume;
    }
    if(d.irq_priority_read){++priorities;p.check(d.irq_line&&priorities==entries,"priority without IRQ6");}
    if(d.irq_ack){++acks;p.check(d.irq_line&&acks==priorities,"IRQ6 source acknowledgment order");}
    if(d.irq_return){
     ++returns;
     p.check(!d.irq_line&&returns==acks&&d.pc==resume&&d.irq_sp==0xe000,"RETI restored wrong context");
    }
   }
   if(d.sprite_overflow)overflow_count++;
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
  if(sr && !d.sys_rst && !d.guest_reset)card.tick(d);
  if(sr&&dbg_inflight)d.dbg_valid=0;
  if(pr)last_rgb=d.rgb;
 }
 void step_sys(){auto x=sc;while(sc==x)tick();}
 void start(){
  d.sd_miso=1;d.pico_rx=1;d.sys_clk=0;d.mem_clk=0;d.pixel_clk=0;d.sys_rst=1;d.mem_rst=1;d.pixel_rst=1;
  d.phy_lock_ok=1;d.mem_lock_ok=1;d.button_n=1;d.dbg_valid=0;d.stall_vdp=0;d.eval();
  for(int i=0;i<32;i++)step_sys();
  d.sys_rst=0;d.mem_rst=0;d.pixel_rst=0;
 }
 void until(auto condition,uint64_t limit,const char* msg){auto start=sc;while(!condition()&&sc-start<limit){tick();if(d.fault)throw std::runtime_error("core fault");}p.check(condition(),msg);}
};
unsigned decode(unsigned symbol){
 unsigned q=symbol&255;if(symbol&512)q^=255;
 unsigned v=q&1;for(int n=1;n<8;n++){unsigned bit=((q>>n)^(q>>(n-1)))&1;if(!(symbol&256))bit^=1;v|=bit<<n;}return v;
}
void debug_write(Bench& b,unsigned addr,unsigned data){
 b.debug=false;b.until([&]{return !b.dbg_inflight&&!b.d.dbg_valid;},20000,"debug drain");
 auto n=b.dbg_count;b.d.dbg_valid=1;b.d.dbg_write=1;b.d.dbg_addr=addr;b.d.dbg_wdata=data;
 b.until([&]{return b.dbg_count>n;},20000,"debug write");
}
void frame(Bench& b,const char* file,const char* image,unsigned control){
 b.debug=true;
 b.until([&]{return b.pixel_edge&&b.lastx==0&&b.lasty==523&&b.d.control==control;},2000000,"frame prep not found");
 b.until([&]{return b.pixel_edge&&b.lastx==0&&b.lasty==0;},100000,"frame start not found");
 uint16_t dropped=b.d.lines_dropped;auto cpu=b.d.retired,dbg=b.dbg_count,ov=b.overflow_count;
 std::ifstream f(file,std::ios::binary);b.p.check(!!f,"golden missing");
 std::vector<unsigned char> data((std::istreambuf_iterator<char>(f)),{});
 b.p.check(data.size()==320*240*3,"golden length");
 std::ofstream out(image,std::ios::binary);out<<"P6\n320 240\n255\n";
 unsigned active=0,blank=0;bool irq_seen=false;
 for(unsigned i=0;i<420000;i++){
  if(i)do{b.tick();}while(!b.pixel_edge);
  unsigned x=b.lastx,y=b.lasty;
  b.p.check(x==i%800&&y==i/800,"raster discontinuity");
  unsigned want=0;
  if(x<640&&y<480){
   size_t off=((y/2)*320+x/2)*3;want=(data[off]<<16)|(data[off+1]<<8)|data[off+2];active++;
   if(!(x&1)&&!(y&1)){char p[3]={char(b.last_rgb>>16),char(b.last_rgb>>8),char(b.last_rgb)};out.write(p,3);}
  }
  if(b.last_rgb!=want){std::cerr<<"pixel "<<x<<","<<y<<" actual "<<std::hex<<b.last_rgb<<" expected "<<want<<std::dec<<" drops "<<b.d.lines_dropped<<" max "<<b.d.max_cycles<<"\n";throw std::runtime_error("sprite RGB mismatch");}
  if(b.d.vdp_irq)irq_seen=true;
  if(i>0){
   unsigned ox=b.priorx,oy=b.priory;
   if(ox<640&&oy<480)b.p.check(decode(b.d.tmds_red)==(b.prior_rgb>>16)&&decode(b.d.tmds_green)==((b.prior_rgb>>8)&255)&&decode(b.d.tmds_blue)==(b.prior_rgb&255),"TMDS data");
   else {bool hs=!(ox>=656&&ox<752),vs=!(oy>=490&&oy<492);unsigned tokens[]={0x354,0x0ab,0x154,0x2ab};b.p.check(b.d.tmds_blue==tokens[(vs?2:0)|(hs?1:0)]&&b.d.tmds_green==tokens[0]&&b.d.tmds_red==tokens[0],"TMDS sync");blank++;}
  }
 }
 unsigned expected_overflow=0;
 for(unsigned y=0;y<240;y++){
  unsigned count=0;for(unsigned i=0;i<64;i++){
   unsigned a=0x1f600+i*8,c=b.p.ram[a+6];
   int top=int16_t(b.p.ram[a+2]|(b.p.ram[a+3]<<8));
   if((c&1)&&int(y)>=top&&int(y)<top+((c&2)?16:8))count++;
  }
  if(count>16)expected_overflow++;
 }
 b.p.check(b.overflow_count-ov==expected_overflow,"overflow pulse count incorrect");
 b.p.check(b.d.lines_dropped==dropped&&b.d.retired>cpu&&b.dbg_count>dbg&&active==307200&&irq_seen,"drops, CPU/debug starvation, or missing IRQ");
 std::cout<<"PASS "<<file<<": "<<active<<" active pixels, "<<blank<<" controls, exact TMDS; max render "<<b.d.max_cycles<<"/1600, CPU retired "<<b.d.retired-cpu<<", debug "<<b.dbg_count-dbg<<"; "<<expected_overflow<<" overflow events, IRQ asserted\n";
}
int main(int argc,char** argv){
 try{
  Bench b;if(argc>=4){b.sh=std::stoul(argv[1]);b.mh=std::stoul(argv[2]);b.ph=std::stoul(argv[3]);}
  if(argc==5)b.p.extra_read_delay=std::stoul(argv[4]);
  std::cout<<"Clock half-periods "<<b.sh<<":"<<b.mh<<":"<<b.ph<<"; extra read delay "<<b.p.extra_read_delay<<" user cycles\n";
  b.start();b.until([&]{return b.d.result_written;},30000000,"sprite guest timeout");
  b.check_irq(1);
  b.p.check(b.d.result==0x2a,"sprite guest diagnostic failed");
  b.p.check(b.card.selects==1&&!b.d.sd_activity&&!b.d.sd_ready&&b.card.bits==176,"cold no-card timeout");
  std::ifstream oam("demo/sprite-oam.bin",std::ios::binary);
  for(unsigned i=0;i<512;i++){int v=oam.get();b.p.check(v>=0&&b.p.ram[0x1f600+i]==v,"guest OAM byte mismatch");}
  std::cout<<"PASS guest sprite data and overflow pending/enable/W1C diagnostic; cycles "<<b.sc<<"\n";
  frame(b,"sim/sprite_golden.rgb","validation/sprite_frame.ppm",5);
  b.until([&]{return b.pixel_edge&&b.lastx==0&&b.lasty==10;},200000,"stall start");
  b.d.stall_vdp=1;auto drop0=b.d.lines_dropped;
  b.until([&]{return b.pixel_edge&&b.lastx==0&&b.lasty==12;},20000,"missed line");
  b.p.check(b.d.lines_dropped>drop0,"missed sprite line not counted");b.d.stall_vdp=0;
  unsigned black=0;
  while(!(b.pixel_edge&&b.lastx==0&&b.lasty==14)){
   if(b.pixel_edge&&b.lastx<640&&b.lasty>=12){b.p.check(b.last_rgb==0,"missed line not black");black++;}b.tick();
  }
  std::ifstream recover("sim/sprite_golden.rgb",std::ios::binary);recover.seekg(7*320*3);
  unsigned red=recover.get(),green=recover.get(),blue=recover.get();unsigned expect=(red<<16)|(green<<8)|blue;
  b.p.check(black==1280&&b.last_rgb==expect,"sprite recovery failed");
  std::cout<<"PASS forced sprite line miss, 1280 black pixels, next line recovery\n";
  debug_write(b,0x19600,0xfe);debug_write(b,0x1f600,0x14);debug_write(b,0x1f601,0);
  debug_write(b,0x8008,0xA7);
  b.until([&]{return b.d.result==0x2b;},20000,"scroll command");
  frame(b,"sim/sprite_golden_aligned.rgb","validation/sprite_frame_aligned.ppm",5);
  debug_write(b,0x8008,0xB7);
  b.until([&]{return b.d.result==0x2c;},20000,"bitmap command");
  frame(b,"sim/sprite_golden_bitmap.rgb","validation/sprite_frame_bitmap.ppm",7);
  // Warm reset under background reservation; new demo rewrites every byte.
  b.debug=false;b.until([&]{return b.d.urgent;},100000,"reservation not observed");
  b.card=Card();b.d.sd_miso=1;
  bool plain=b.p.extra_read_delay!=0;
  if(plain)b.card.read_fault=Card::Plain;
  b.d.button_n=0;b.until([&]{return b.d.guest_reset;},10000,"warm reset");b.d.button_n=1;
  b.until([&]{return !b.d.guest_reset;},10000,"warm reset release");
  b.until([&]{return b.d.result_written;},30000000,"warm reboot");
  b.check_irq(3);
  b.p.check(b.d.result==(plain?0x3a:0x3b),"warm sector-zero result");
  b.p.check(b.card.selects==11&&b.card.reads==1&&!b.d.sd_activity&&b.d.sd_ready&&b.card.attempts==3,"warm SD probe");
  std::cout<<"PASS real CPU demo probe, absent card cold boot and 3 ACMD41 attempts then one sector-zero read on warm boot, result "<<(plain?"3A":"3B")<<"\n";
  b.card=Card();b.card.read_fault=Card::BadLow;b.d.sd_miso=1;
  b.d.button_n=0;b.until([&]{return b.d.guest_reset;},10000,"second warm reset");b.d.button_n=1;
  b.until([&]{return !b.d.guest_reset;},10000,"second reset release");
  b.until([&]{return b.d.result_written;},30000000,"second warm reboot");
  b.check_irq(5);
  std::cout<<"PASS 5 CPU IRQ6 entries, priority reads, source acknowledgments and RETI with PC/SP restored\n";
  b.p.check(b.d.result==0x1a&&b.card.reads==1&&!b.d.sd_activity,"read failure not reported");
  std::cout<<"PASS real guest rejected corrupt sector CRC, result 1A\n";
  auto serial=[&](std::initializer_list<int> body){
   auto byte=[&](unsigned v){
    for(int i=0;i<10;i++){
     b.d.pico_rx=((v*2+512)>>i)&1;
     for(int t=0;t<27;t++)b.step_sys();
    }
   };
   byte(0xa5);unsigned crc=0;
   for(int v:body){
    byte(v);crc^=v;
    for(int k=0;k<8;k++)crc=((crc<<1)^((crc&128)?7:0))&255;
   }
   byte(crc);
  };
  serial({1,3,1});serial({1,1,0x1c});
  b.until([&]{return b.d.result==0x1c;},20000,"keyboard demo");
  serial({4,2,0,0x10,0,1});
  b.until([&]{return b.d.result==0x10;},130000,"pad 0 demo");
  serial({4,2,1,0,2,1});
  b.until([&]{return b.d.result==8;},130000,"pad 1 demo");
  serial({4,2,0,0x80,0,1});
  b.until([&]{return (b.d.result&63)==2;},130000,"right button demo");
  std::cout<<"PASS serial RX through guest CPU to FF00: key, pad 0 and pad 1 high byte\n";
  std::cout<<"PASS warm reset, guest reinitialization\n";
  b.p.check(b.audio_nonzero>1000&&b.audio_replies>1000&&b.audio_max<562,"Audio output missing or deadline failure");
  std::cout<<"PASS concurrent APU samples: "<<b.audio_replies<<", nonzero "<<b.audio_nonzero<<", max latency "<<b.audio_max<<"/562 clocks\n";
  return 0;
 }catch(const std::exception& e){std::cerr<<"FAIL "<<e.what()<<"\n";return 1;}
}
