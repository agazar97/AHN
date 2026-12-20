#include "game.h"
#define AVOICE (*(volatile uint8_t*)0xF202)
void voice(uint8_t v,uint8_t volume,uint8_t pan,uint8_t ratio,uint8_t index) {
    AVOICE=v; (*(volatile uint8_t *)0xF214)=0; (*(volatile uint8_t *)0xF215)=volume; (*(volatile uint8_t *)0xF216)=pan;
    (*(volatile uint8_t *)0xF217)=ratio; (*(volatile uint8_t *)0xF218)=index; (*(volatile uint8_t *)0xF219)=160;
    (*(volatile uint8_t *)0xF21A)=0; (*(volatile uint8_t *)0xF21B)=12; (*(volatile uint8_t *)0xF21C)=30; (*(volatile uint8_t *)0xF21D)=4;
    (*(volatile uint8_t *)0xF21E)=255; (*(volatile uint8_t *)0xF21F)=1; (*(volatile uint8_t *)0xF220)=18; (*(volatile uint8_t *)0xF221)=120; (*(volatile uint8_t *)0xF222)=5;
}

volatile uint8_t fx_pending,irq_div,irq_beat,irq_index,irq_gate0,irq_gate1,irq_gate2;
uint16_t handlers[8];
extern uint16_t audio_handler_address(void);
void sound(uint8_t v,uint8_t note){if(v==2)fx_pending=note;}
void audio_init(void){ahn8_irq_disable();ahn8_irq_mask(0);(*(volatile uint8_t*)0xF200)=1;voice(0,105,128,2,42);voice(1,78,128,1,20);voice(2,90,128,3,70);irq_index=59;handlers[AHN8_IRQ_TIMER1]=audio_handler_address();if(ahn8_irq_install(handlers)!=AHN8_OK)return;(*(volatile uint8_t*)0xF310)=0;(*(volatile uint8_t*)0xF316)=1;(*(volatile uint8_t*)0xF311)=2;(*(volatile uint8_t*)0xF312)=249;(*(volatile uint8_t*)0xF313)=0;(*(volatile uint8_t*)0xF310)=7;ahn8_irq_mask(1<<AHN8_IRQ_TIMER1);ahn8_irq_enable();}
void audio_shutdown(void){ahn8_irq_disable();ahn8_irq_mask(0);(*(volatile uint8_t*)0xF310)=0;(*(volatile uint8_t*)0xF316)=1;ahn8_irq_install((uint16_t*)0);ahn8_audio_stop();}
