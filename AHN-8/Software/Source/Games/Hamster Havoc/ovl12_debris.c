#include "game.h"
#define D 16
extern int16_t ex[D],ey[D],evx[D],evy[D];
extern uint8_t life[D],material[D],cursor;
void debris_reset(void){uint8_t i;cursor=0;for(i=0;i<D;i++)life[i]=0;}
void burst(int x,int y,uint8_t k){uint8_t j,i;for(j=0;j<4;j++){i=cursor;cursor=(cursor+1)&15;ex[i]=x*16;ey[i]=y*16;evx[i]=(int16_t)j*18-27;evy[i]=-24-(int16_t)(j&1)*15;life[i]=18+j*2;material[i]=k;}}
void debris_tick(void){uint8_t i,pat;int16_t x,y;for(i=0;i<D;i++)if(life[i]){ex[i]+=evx[i];ey[i]+=evy[i];evy[i]+=4;x=ex[i]>>4;y=ey[i]>>4;life[i]--;if(x<0||x>311||y>207)life[i]=0;if(!life[i]||y<0)sprite(34+i,0,0,18,0,0);else{pat=18+((life[i]>>2)&1);if(material[i]==3)pat+=2;if(material[i]==5)pat+=4;sprite(34+i,x,y,pat,1,0);}}}
