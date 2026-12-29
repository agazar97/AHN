#include "Vahn8_f04_video_core.h"
#include <cstdint>
#include <cstdio>
#include <cstdlib>
static int pop(unsigned x){return __builtin_popcount(x);}
static void require(bool b,const char* what,int x,int y){if(!b){std::fprintf(stderr,"FAIL %s at (%d,%d)\n",what,x,y);std::exit(1);}}
static uint32_t expected_rgb(int x,int y){
 if(x>=640||y>=480)return 0;
 int a=x/2,b=y/2;
 if(a==0||a==319||b==0||b==239)return 0xffffff;
 if(b<120){const uint32_t colors[]={0xffffff,0xffff00,0x00ffff,0x00ff00,0xff00ff,0xff0000,0x0000ff,0};return colors[a/40];}
 if(b<200)return ((a&255)<<16)|(b<<8)|((a&255)^b);
 return (((a>>3)^(b>>3))&1)?0xffffff:0;
}
static unsigned ref_encode(unsigned data,int& rd){
 bool xn=pop(data)>4||(pop(data)==4&&!(data&1));
 unsigned q=data&1;
 for(unsigned i=1;i<8;i++)q|=(((q>>(i-1))^(data>>i)^xn)&1)<<i;
 int bal=2*pop(q)-8;
 bool mode=!xn,inv;
 if(!rd||!bal) inv=!mode;
 else inv=(rd>0)==(bal>0);
 unsigned w=(inv?512:0)|(mode?256:0)|(inv?(q^255):q);
 rd+=2*pop(w)-10;return w;
}
static unsigned decoded(unsigned w){
 unsigned qm=(w&255)^((w&512)?255:0),out=qm&1;
 bool xn=!(w&256);
 for(unsigned i=1;i<8;i++) out|=(((qm>>i)^(qm>>(i-1))^xn)&1)<<i;
 return out;
}
static void step(Vahn8_f04_video_core& m){m.pixel_clk=0;m.eval();m.pixel_clk=1;m.eval();m.pixel_clk=0;m.eval();}
int main(){
 Vahn8_f04_video_core m;m.rst=1;step(m);require(m.x==0&&m.y==0&&m.tmds_blue==0x354,"reset",0,0);
 m.rst=0;m.eval();int rd[3]={};unsigned data_check=0,controls=0;
 uint64_t hash=14695981039346656037ull;
 unsigned coverage[3][256]={};
 for(int frame=0;frame<2;frame++){
  unsigned active=0,hs=0,vs=0;
  for(int y=0;y<525;y++)for(int x=0;x<800;x++){
   bool de=x<640&&y<480,h=!(x>=656&&x<752),v=!(y>=490&&y<492);
   uint32_t rgb=expected_rgb(x,y);
   require(m.x==x&&m.y==y,"raster counters",x,y);
   require(m.de==de&&m.hsync==h&&m.vsync==v,"video timing",x,y);
   require(m.rgb==rgb,"RGB sample",x,y);
   active+=de;hs+=!h;vs+=!v;
   step(m);unsigned word[]={m.tmds_blue,m.tmds_green,m.tmds_red};
   for(int i=0;i<3;i++){
    unsigned data=(rgb>>(8*i))&255,ref;
    if(de){
     ref=ref_encode(data,rd[i]);coverage[i][data]++;
     require(decoded(word[i])==data,"TMDS round-trip",x,y);
     require(abs(rd[i])<=8,"running disparity",x,y);data_check++;
    }else{
     const unsigned control[]={0x354,0x0ab,0x154,0x2ab};
     ref=control[i==0?(v*2+h):0];rd[i]=0;controls++;
    }
    require(word[i]==ref,"TMDS exact symbol",x,y);
   }
   if(de){hash^=rgb;hash*=1099511628211ull;}
  }
  require(active==307200&&hs==50400&&vs==1600,"frame totals",0,0);
  require(m.x==0&&m.y==0,"frame wrap",0,0);
  printf("PASS frame %d: 420000 ticks, %u active, %u HSYNC-low, %u VSYNC-low\n",frame+1,active,hs,vs);
 }
 for(int lane=0;lane<3;lane++){unsigned distinct=0;for(int j=0;j<256;j++)distinct+=coverage[lane][j]>0;printf("Lane %d: %u distinct active byte values\n",lane,distinct);}
 printf("PASS %u data symbols, %u control symbols; display hash %016llx\n",data_check,controls,(unsigned long long)hash);
 m.rst=1;step(m);require(m.x==0&&m.y==0&&m.tmds_blue==0x354,"reset after frames",0,0);
}
