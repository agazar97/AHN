#include "game.h"
#define AVOICE (*(volatile uint8_t*)0xF202)
extern uint16_t handlers[8];
extern uint16_t audio_handler_address(void);
void voice(uint8_t v,uint8_t volume,uint8_t pan,uint8_t ratio,uint8_t index) {
    AVOICE=v; (*(volatile uint8_t *)0xF214)=0; (*(volatile uint8_t *)0xF215)=volume; (*(volatile uint8_t *)0xF216)=pan;
    (*(volatile uint8_t *)0xF217)=ratio; (*(volatile uint8_t *)0xF218)=index; (*(volatile uint8_t *)0xF219)=160;
    (*(volatile uint8_t *)0xF21A)=0; (*(volatile uint8_t *)0xF21B)=12; (*(volatile uint8_t *)0xF21C)=30; (*(volatile uint8_t *)0xF21D)=4;
    (*(volatile uint8_t *)0xF21E)=255; (*(volatile uint8_t *)0xF21F)=1; (*(volatile uint8_t *)0xF220)=18; (*(volatile uint8_t *)0xF221)=120; (*(volatile uint8_t *)0xF222)=5;
}
void audio_init(void){ahn8_irq_disable();ahn8_irq_mask(0);(*(volatile uint8_t*)0xF200)=1;voice(0,100,128,2,80);voice(1,80,128,1,45);voice(2,120,128,3,100);handlers[AHN8_IRQ_TIMER1]=audio_handler_address();if(ahn8_irq_install(handlers)!=AHN8_OK)return;(*(volatile uint8_t*)0xF310)=0;(*(volatile uint8_t*)0xF316)=1;(*(volatile uint8_t*)0xF311)=2;(*(volatile uint8_t*)0xF312)=99;(*(volatile uint8_t*)0xF313)=0;(*(volatile uint8_t*)0xF310)=7;ahn8_irq_mask(1<<AHN8_IRQ_TIMER1);ahn8_irq_enable();}
void audio_shutdown(void){ahn8_irq_disable();ahn8_irq_mask(0);(*(volatile uint8_t*)0xF310)=0;(*(volatile uint8_t*)0xF316)=1;ahn8_irq_install((uint16_t*)0);ahn8_audio_stop();}
