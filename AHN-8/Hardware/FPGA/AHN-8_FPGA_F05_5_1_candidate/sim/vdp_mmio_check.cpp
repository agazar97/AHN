#include "Vahn8_vdp_mmio.h"
#include <iostream>
#include <fstream>
#include <stdexcept>
using D=Vahn8_vdp_mmio;
void check(bool b,const char* s){if(!b)throw std::runtime_error(s);}
struct Bench{
 D d;
 void tick(){d.clk=0;d.eval();d.clk=1;d.eval();d.clk=0;d.eval();}
 void reset(bool cold){
  d.commit=0;d.raster_event=0;d.sprite_overflow=0;d.rst=1;d.cold_start=cold;tick();
  d.cold_start=0;tick();d.rst=0;
  if(cold){check(!d.initialized,"palette clear gate missing");for(int i=0;i<512;i++)tick();}
  check(d.initialized,"palette initialization incomplete");tick();
 }
 unsigned peek(unsigned a){d.addr=a;d.commit=0;tick();return d.rdata;}
 void wr(unsigned a,unsigned v){d.addr=a;d.wdata=v;d.write=1;d.commit=1;tick();d.commit=0;tick();}
 void rd(unsigned a){d.addr=a;d.write=0;d.commit=1;tick();d.commit=0;tick();}
 void line(unsigned n){d.raster_line=n;d.raster_event=1;tick();d.raster_event=0;tick();}
};
int main(){
 try{
  Bench b;auto& d=b.d;
  b.reset(true);
  std::ifstream f("sim/vdp_golden.txt");check(!!f,"golden file missing");
  char op;unsigned a,v,g,vl,vh,pl,ph;unsigned n=0,reads=0,vr=0;
  while(f>>op>>a>>v>>g>>vl>>vh>>pl>>ph){
   ++n;
   if(op=='C'||op=='W')b.reset(op=='C');
   else if(op=='w')b.wr(a,v);
   else {
    unsigned actual=b.peek(a);
    if(a!=6){if(actual!=g){std::cerr<<"row "<<n<<" addr "<<a<<" expected "<<g<<" got "<<actual<<"\n";throw std::runtime_error("emulator register mismatch");}reads++;}
    else vr++;
    b.rd(a);
   }
   check(d.vram_pointer==(vl|(vh<<8)),"VRAM pointer differs from emulator");
   check(b.peek(16)==pl&&b.peek(17)==ph,"palette pointer differs from emulator");
  }
  check(f.eof()&&n>24000,"incomplete golden vectors");
  std::cout<<"PASS "<<n<<" frozen emulator operations; "<<reads<<" actual register/palette reads; "<<vr<<" VRAM DATA read pointer side effects (VRAM data tested in CPU integration)\n";
  // Exercise renderer port while writing both palette halves. Set pointer
  // before each pair, then perform low/high back-to-back to verify the
  // exact one-clock forwarding and read latency.
  b.reset(true);
  for(unsigned i=0;i<256;i++){
   d.renderer_palette_index=i;
   b.wr(16,(i*2)&255);b.wr(17,(i*2)>>8);
   unsigned lo=(i*73+19)&255,hi=(i*5+3)&15;
   d.addr=18;d.write=1;d.commit=1;d.wdata=lo;b.tick();
   check(d.renderer_palette_rgb==lo,"low-byte write collision forwarding");
   d.wdata=hi|0xf0;b.tick();
   check(d.renderer_palette_rgb==(lo|(hi<<8)),"high-byte write collision forwarding or mask");
   d.commit=0;b.tick();
   check(d.renderer_palette_rgb==(lo|(hi<<8)),"read after collision");
   b.wr(16,(i*2)&255);b.wr(17,(i*2)>>8);
   check(b.peek(18)==lo,"CPU low read after write");b.rd(18);
   check(b.peek(18)==hi,"CPU high read after write");
  }
  // Opposite port reads a different address during a CPU write.
  d.renderer_palette_index=255;b.wr(16,0);b.wr(17,0);
  unsigned color255=((255*73+19)&255)|(((255*5+3)&15)<<8);
  d.addr=18;d.write=1;d.commit=1;d.wdata=0x5a;b.tick();
  check(d.renderer_palette_rgb==color255,"noncolliding palette read during write");
  d.commit=0;d.renderer_palette_index=0;b.tick();
  check(d.renderer_palette_rgb==0x35a,"new address after noncolliding write");
  b.reset(false);check(d.renderer_palette_rgb==0x35a,"warm reset palette retention");
  b.reset(true);check(d.renderer_palette_rgb==0,"cold clear palette");
  std::cout<<"PASS 256-entry concurrent renderer/CPU palette writes, forwarding, masking, readback and reset\n";
  b.reset(true);b.wr(0,7);b.wr(8,0x33);b.wr(9,1);b.wr(10,0x44);b.wr(11,1);b.wr(12,9);
  check(d.active_control==0,"shadow register leaked before frame");
  b.line(0);check(d.active_control==7&&d.active_scroll_x==0x133&&d.active_scroll_y==0x144&&d.active_bitmap_palette==9,"frame start latch");
  b.wr(0,1);b.line(2);check(d.active_control==7,"active control changed midframe");
  b.wr(14,2);b.wr(3,3);b.line(3);check(!d.irq,"odd physical line generated compare");
  b.line(4);check(d.irq&&b.peek(2)==2&&b.peek(13)==2,"raster compare");
  b.wr(2,2);check(!d.irq,"W1C didn't clear compare");
  b.line(5);check(!d.irq,"compare repeated on second physical row");
  b.line(480);check(d.irq&&b.peek(1)==1&&b.peek(2)==1&&b.peek(13)==255,"vblank event or status");
  b.wr(2,1);check(!d.irq,"W1C didn't clear vblank");
  b.wr(14,0);b.line(0);check(b.peek(1)==0&&d.active_control==1&&b.peek(2)==2,"frame wrap");
  // Event and W1C on same clock: new event wins; reserved overflow stays 0.
  d.addr=2;d.wdata=7;d.write=1;d.commit=1;d.raster_line=480;d.raster_event=1;b.tick();
  d.commit=0;d.raster_event=0;b.tick();check(b.peek(2)==1,"simultaneous event lost");
  b.wr(2,7);b.wr(3,4);d.sprite_overflow=1;b.tick();d.sprite_overflow=0;
  check(d.irq&&b.peek(2)==4,"sprite overflow IRQ");
  d.sprite_overflow=1;d.commit=1;d.write=1;d.addr=2;d.wdata=4;b.tick();
  d.sprite_overflow=0;d.commit=0;b.tick();check(b.peek(2)==4&&d.irq,"overflow W1C collision");
  b.wr(2,4);check(!d.irq&&b.peek(2)==0,"overflow W1C clear");
  std::cout<<"PASS sprite overflow enable, pending, W1C collision and clear\n";
  b.reset(false);check(b.peek(2)==0&&!d.irq&&b.peek(7)==1,"warm register reset");
  std::cout<<"PASS shadow/frame latch, raster compare, VBlank, IRQ output, W1C race and warm reset\n";
  return 0;
 }catch(const std::exception& e){std::cerr<<"FAIL "<<e.what()<<"\n";return 1;}
}
