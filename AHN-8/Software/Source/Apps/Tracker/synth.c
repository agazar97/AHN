#include "synth.h"
#define AVOICE (*(volatile uint8_t *)0xF202)
uint8_t theme_pitch[150]={0,0,0,77,89,0,157,94,0,61,100,0,51,106,0,131,112,0,52,119,0,75,126,0,205,133,0,194,141,0,48,150,0,30,159,0,148,168,0,154,178,0,57,189,0,122,200,0,101,212,0,7,225,0,104,238,0,149,252,0,154,11,1,132,27,1,96,44,1,60,62,1,40,81,1,53,101,1,114,122,1,243,144,1,203,168,1,13,194,1,208,220,1,42,249,1,52,23,2,8,55,2,191,88,2,120,124,2,81,162,2,106,202,2,229,244,2,231,33,3,150,81,3,26,132,3,160,185,3,85,242,3,105,46,4,15,110,4,126,177,4,240,248,4,161,68,5,211,148,5};
void voice(uint8_t v,uint8_t volume,uint8_t pan,uint8_t ratio,uint8_t index) {
    AVOICE=v; (*(volatile uint8_t *)0xF214)=0; (*(volatile uint8_t *)0xF215)=volume; (*(volatile uint8_t *)0xF216)=pan;
    (*(volatile uint8_t *)0xF217)=ratio; (*(volatile uint8_t *)0xF218)=index; (*(volatile uint8_t *)0xF219)=160;
    (*(volatile uint8_t *)0xF21A)=0; (*(volatile uint8_t *)0xF21B)=12; (*(volatile uint8_t *)0xF21C)=30; (*(volatile uint8_t *)0xF21D)=4;
    (*(volatile uint8_t *)0xF21E)=255; (*(volatile uint8_t *)0xF21F)=1; (*(volatile uint8_t *)0xF220)=18; (*(volatile uint8_t *)0xF221)=120; (*(volatile uint8_t *)0xF222)=5;
}
void kill_voice(uint8_t v) { AVOICE=v; (*(volatile uint8_t *)0xF213)=8; }
void theme_note(uint8_t v,uint8_t n) { uint16_t a; if(!n) { kill_voice(v); return; } a=(uint16_t)n*3; AVOICE=v; (*(volatile uint8_t *)0xF210)=theme_pitch[a]; (*(volatile uint8_t *)0xF211)=theme_pitch[a+1]; (*(volatile uint8_t *)0xF212)=theme_pitch[a+2]; (*(volatile uint8_t *)0xF213)=3; }

void silence(void) { uint8_t i; for(i=0;i<8;++i) kill_voice(i); }
void synth_init(void) { uint8_t i; (*(volatile uint8_t *)0xF200)=1; (*(volatile uint8_t *)0xF201)=180; for(i=0;i<8;++i) voice(i,75,(uint8_t)(40+i*25),16,(uint8_t)(60+i*10)); silence(); }
