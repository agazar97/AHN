#include "state.h"
uint8_t ratings[30],pending[48];
uint8_t menu=1,selected;
uint16_t best[30];
uint8_t savebuf[90];
uint8_t hamster,used,stars;
uint16_t score;
uint8_t bx[N],by[N],kind[N],alive[N],count,level,shots,state,angle,power,dirty,flight,settle,quit;
int16_t px,py,vx,vy;
uint16_t lastpad,drift;
uint8_t anim,preview_dirty;
uint8_t fall_age[N];
const int16_t slopes[9]={2,3,4,5,6,7,8,9,10};



uint8_t hit(int16_t x,int16_t y,uint8_t i){return alive[i]&&x+7>=bx[i]*8&&x<bx[i]*8+8&&y+7>=by[i]*8&&y<by[i]*8+8;}

uint8_t occupied(uint8_t x,uint8_t y){uint8_t i;for(i=0;i<count;i++)if(alive[i]&&bx[i]==x&&by[i]==y)return 1;return 0;}
int main(void){uint16_t k,p,edge,t,last;art_init();read_scores();audio_init();menu_draw();last=ahn8_millis();while(!quit){k=ahn8_console_key();p=ahn8_pad(0);if(p==65535)p=0;edge=p&~lastpad;lastpad=p;if(k==27||(edge&AHN8_PAD_SELECT))quit=1;if(menu){if((k==0x101||(edge&AHN8_PAD_LEFT))&&selected>0){selected--;menu_draw();}if((k==0x102||(edge&AHN8_PAD_RIGHT))&&selected<LEVELS-1){selected++;menu_draw();}if(k==10||(edge&AHN8_PAD_START)){menu=0;level=selected;load();}continue;}if(k=='m'||k=='M'){menu=1;selected=level;menu_draw();continue;}if(flight&&!used&&(k==' '||(edge&AHN8_PAD_A))){used=1;if(hamster==1){vx+=32;sound(2,14);}if(hamster==2){vy+=32;sound(2,12);}}if(state){if(k==10||(edge&AHN8_PAD_START)){if(state==1&&level==LEVELS-1){menu=1;selected=level;menu_draw();}else{if(state==1)level++;load();}}}else if(!flight&&!settle){if((k==0x103||(edge&AHN8_PAD_UP))&&angle<8){angle++;hud();preview_dirty=1;}if((k==0x104||(edge&AHN8_PAD_DOWN))&&angle>0){angle--;hud();preview_dirty=1;}if((k==0x102||(edge&AHN8_PAD_RIGHT))&&power<8){power++;hud();preview_dirty=1;}if((k==0x101||(edge&AHN8_PAD_LEFT))&&power>0){power--;hud();preview_dirty=1;}if(k==' '||(edge&AHN8_PAD_A))launch();}t=ahn8_millis();if((uint16_t)(t-last)>=33){last=t;if(!state)physics();debris_tick();animate();if(preview_dirty&&!flight&&!settle&&!state){preview();preview_dirty=0;}}}audio_shutdown();ahn8_text_reset();return 0;}
