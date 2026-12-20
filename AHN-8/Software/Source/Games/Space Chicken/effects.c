#include "game.h"
#define FX_COUNT 8
static Object fx[FX_COUNT];
static uint8_t age[FX_COUNT];
void effects_reset(void){uint8_t i;for(i=0;i<FX_COUNT;i++)fx[i].active=0;}
static void add(int16_t x,int16_t y,uint8_t type){uint8_t i;for(i=0;i<FX_COUNT;i++)if(!fx[i].active){fx[i].x=x;fx[i].y=y;fx[i].type=type;fx[i].active=1;age[i]=0;return;}}
void effects_spawn(int16_t x,int16_t y,uint8_t kind){add(x,y,0);if(kind){add(x-8,y-6,0);add(x+8,y-6,0);}else{add(x,y,1);add(x+8,y,2);}}
void effects_step(void){uint8_t i;for(i=0;i<FX_COUNT;i++)if(fx[i].active){age[i]++;if(age[i]>=24)fx[i].active=0;else if(fx[i].type){if(age[i]&1){if(fx[i].type==1)fx[i].x--;else fx[i].x++;}fx[i].y++;}}}
void effects_draw(void){uint8_t i;uint16_t tile;for(i=0;i<FX_COUNT;i++){tile=fx[i].type?0x802C:0x8020+(age[i]>>3)*4;graphics_effect(i,fx[i].x,fx[i].y,tile,fx[i].active?(fx[i].type?1:3):0);}}
