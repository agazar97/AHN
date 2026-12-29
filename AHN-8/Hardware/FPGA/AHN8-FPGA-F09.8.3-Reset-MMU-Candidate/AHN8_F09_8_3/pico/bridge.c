// AHN-8 RP2040 input bridge. No USB or SDK dependencies in this file.
#include "bridge.h"
#include "set2.h"
#include <string.h>

static bool keyboard, scanning=true;
static uint8_t prev[8], pending;
Pad pads[2];

static uint8_t crc8(const uint8_t *b,unsigned n){
 uint8_t c=0;
 while(n--){
  c^=*b++;
  for(int i=0;i<8;i++)c=(uint8_t)((c<<1)^((c&128)?7:0));
 }
 return c;
}
static void frame(unsigned type,const uint8_t *data,unsigned len){
 uint8_t b[36]={0xa5,len,type};
 memcpy(b+3,data,len);
 b[3+len]=crc8(b+1,len+2);
 send_bytes(b,len+4);
}
static void one(uint8_t kind,uint8_t v){frame(kind,&v,1);}
static void pad_send(unsigned i){
 Pad *p=&pads[i];
 uint8_t data[]={i,p->state,p->state>>8,p->connected};
 frame(2,data,4);
}
void announce(void){
 one(3,keyboard);
 pad_send(0);pad_send(1);
}
static void key(uint8_t usage,bool down){
 static const uint8_t print_make[]={0xe0,0x12,0xe0,0x7c};
 static const uint8_t print_break[]={0xe0,0xf0,0x7c,0xe0,0xf0,0x12};
 static const uint8_t pause_make[]={0xe1,0x14,0x77,0xe1,0xf0,0x14,0xf0,0x77};
 if(usage==0x46){frame(1,down?print_make:print_break,down?4:6);return;}
 if(usage==0x48){if(down)frame(1,pause_make,8);return;}
 uint16_t code=set2[usage];
 if(!code)return;
 uint8_t b[3];unsigned n=0;
 if(code>255)b[n++]=0xe0;
 if(!down)b[n++]=0xf0;
 b[n++]=(uint8_t)code;
 frame(1,b,n);
}
void keyboard_report(const uint8_t *b,size_t len){
 if(!keyboard||!scanning)return;
 if(len!=8){one(4,1);return;}
 for(int j=2;j<8;j++)if(b[j]&&b[j]<4){one(4,2);return;} // rollover
 for(int j=2;j<8;j++)
  if(prev[j]&&!memchr(b+2,prev[j],6)&&!memchr(prev+2,prev[j],j-2))key(prev[j],false);
 for(unsigned i=0;i<8;i++)if((prev[0]^b[0])&(1u<<i))key(0xe0+i,(b[0]>>i)&1);
 for(int j=2;j<8;j++)
  if(b[j]&&!memchr(prev+2,b[j],6)&&!memchr(b+2,b[j],j-2))key(b[j],true);
 memcpy(prev,b,8);
}
void keyboard_connected(bool present){
 if(!present)keyboard_report((uint8_t[8]){0},8);
 keyboard=present;pending=0;
 memset(prev,0,sizeof prev);
 one(3,present);
}
static void command(uint8_t cmd){
 uint8_t param=pending;
 pending=0;
 if(!keyboard)goto fail;
 if(param==0xed){
  if(cmd>7)goto fail;
  keyboard_leds(cmd);
 }else if(param==0xf0){
  if(cmd==0){frame(1,(uint8_t[]){0xfa,2},2);goto ok;}
  if(cmd!=2)goto fail;
 }else switch(cmd){
  case 0xed:case 0xf0:pending=cmd;break;
  case 0xf4:scanning=true;break;
  case 0xf5:scanning=false;memset(prev,0,sizeof prev);break;
  case 0xff:
   scanning=true;memset(prev,0,sizeof prev);keyboard_leds(0);
   frame(1,(uint8_t[]){0xfa,0xaa},2);goto ok;
  case 0xee:one(1,0xee);goto ok;
  default:goto fail;
 }
 one(1,0xfa);
ok:
 one(0x11,0);return;
fail:
 one(1,0xfe);one(0x11,1);
}
void bridge_byte(uint8_t byte,uint32_t ms){
 static uint8_t packet[5],n;
 static uint32_t last;
 if(n&&ms-last>=20){n=0;one(4,3);}
 last=ms;
 if(!n&&byte!=0xa5)return;
 packet[n++]=byte;
 if(n==5){
  n=0;
  if(packet[1]==1&&packet[2]==0x10&&crc8(packet+1,3)==packet[4])command(packet[3]);
  else one(4,4);
 }
}

// Short-item HID parser for one gamepad/joystick application and one input
// report ID per interface. Reject unsupported layouts rather than guessing.
static int32_t signed_value(uint32_t x,unsigned bits){
 if(!bits)return 0;
 uint32_t sign=1u<<(bits-1);
 return (int32_t)((x^sign)-sign);
}
bool pad_mount(unsigned p,const uint8_t *desc,size_t size){
 if(p>=2||!desc||pads[p].connected)return false;
 Pad tmp={0};
 unsigned page=0,usage[32],nu=0,first=0,last=0,width=0,count=0,offset=0;
 int32_t lo=0,hi=0;
 bool app=false;
 unsigned depth=0;
 for(size_t i=0;i<size;){
  unsigned tag=desc[i++],len=tag&3;
  if(len==3)len=4;
  if(tag==0xfe||size-i<len)return false;
  uint32_t v=0;
  for(unsigned j=0;j<len;j++)v|=(uint32_t)desc[i++]<<(8*j);
  switch(tag&0xfc){
   case 0x04:page=v;break;
   case 0x08:if(nu==32)return false;usage[nu++]=v;break;
   case 0x18:first=v;break;
   case 0x28:last=v;break;
   case 0x14:lo=signed_value(v,len*8);break;
   case 0x24:hi=lo<0?signed_value(v,len*8):(int32_t)v;break;
   case 0x74:width=v;break;
   case 0x94:count=v;break;
   case 0x84:
    if(!v||v>255||(tmp.id!=v&&(offset||tmp.id)))return false;
    tmp.id=v;break;
   case 0xa4:case 0xb4:return false; // global push/pop
   case 0xa0:
    if(!depth){
     if(app||v!=1||page!=1||!nu||(usage[0]!=4&&usage[0]!=5))return false;
     app=true;
    }
    ++depth;break;
   case 0xc0:if(!depth)return false;--depth;break;
   case 0x80:
    if(!depth||!width||width>32||!count||count>512||offset+width*count>512u-(tmp.id?8u:0u))return false;
    for(unsigned k=0;k<count;k++,offset+=width){
     if((v&7)!=2||width>16)continue; // absolute variable data only
     unsigned u=k<nu?usage[k]:(first&&first<=last&&k<=last-first?first+k:0);
     if(page==9&&u>=1&&u<=12){} // button
     else if(page==1&&(u==0x30||u==0x31||u==0x39)){
      if(lo< -32768||hi>65535||hi<=lo)continue;
     }else continue;
     if(tmp.n==15)return false;
     tmp.fields[tmp.n++]=(Field){offset,width,u,lo,hi};
    }
    break;
  }
  if(!(tag&12)){nu=0;first=last=0;}
 }
 if(depth||!tmp.n)return false;
 tmp.connected=true;pads[p]=tmp;pad_send(p);return true;
}
void pad_remove(unsigned p){
 if(p<2){pads[p]=(Pad){0};pad_send(p);}
}
void pad_report(unsigned p,const uint8_t *data,size_t size){
 if(p>=2||!pads[p].connected||size>64)return;
 Pad *d=&pads[p];
 if(d->id){
  if(!size||*data++!=d->id)return;
  --size;
 }
 static const uint16_t buttons[]={0,1,0x100,2,0x200,0x400,0x800,0,0,4,8,0,0};
 static const uint8_t hats[]={16,144,128,160,32,96,64,80};
 uint16_t state=0;
 for(int i=0;i<d->n;i++){
  Field *f=&d->fields[i];
  if(f->bit+f->width>(int)(8*size)){one(4,5);return;}
  uint32_t x=0;
  for(int j=0;j<f->width;j++){
   int bit=f->bit+j;
   x|=((data[bit/8]>>(bit%8))&1u)<<j;
  }
  int32_t val=f->min<0?signed_value(x,f->width):(int32_t)x;
  if(f->usage<13){if(x)state|=buttons[f->usage];continue;}
  if(val<f->min||val>f->max)continue;
  int delta=val-f->min,span=f->max-f->min;
  if(f->usage==0x39){
   if(span==3)delta*=2;
   if(delta<8)state|=hats[delta];
  }else if(delta*4<span)state|=f->usage==0x30?64:16;
  else if(delta*4>span*3)state|=f->usage==0x30?128:32;
 }
 if(d->state!=state){d->state=state;pad_send(p);}
}
