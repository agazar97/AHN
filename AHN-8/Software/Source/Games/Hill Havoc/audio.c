#include "game.h"
#define MUSIC_VOLUME 100
#define ENGINE_VOLUME 24
#define AVOICE (*(volatile uint8_t*)0xF202)
void voice(uint8_t v,uint8_t volume,uint8_t pan,uint8_t ratio,uint8_t index) {
    AVOICE=v; (*(volatile uint8_t *)0xF214)=0; (*(volatile uint8_t *)0xF215)=volume; (*(volatile uint8_t *)0xF216)=pan;
    (*(volatile uint8_t *)0xF217)=ratio; (*(volatile uint8_t *)0xF218)=index; (*(volatile uint8_t *)0xF219)=160;
    (*(volatile uint8_t *)0xF21A)=0; (*(volatile uint8_t *)0xF21B)=18; (*(volatile uint8_t *)0xF21C)=100; (*(volatile uint8_t *)0xF21D)=4;
    (*(volatile uint8_t *)0xF21E)=255; (*(volatile uint8_t *)0xF21F)=2; (*(volatile uint8_t *)0xF220)=16; (*(volatile uint8_t *)0xF221)=120; (*(volatile uint8_t *)0xF222)=12;
}

volatile uint8_t fx_pending,irq_div,irq_beat,irq_index,irq_gate0,irq_gate1,irq_gate2;
volatile uint8_t engine_pitch,engine_on,engine_gate;
uint16_t handlers[8];
extern uint16_t audio_handler_address(void);
void audio_update(uint16_t pad){int speed,target;speed=vx;if(speed<0)speed=-speed;target=58+speed/2;if(pad&(AHN8_PAD_RIGHT|AHN8_PAD_A))target+=12;if(!rear&&!front)target+=10;if(engine_pitch<target)engine_pitch++;if(engine_pitch>target)engine_pitch--;engine_on=!dead;}


