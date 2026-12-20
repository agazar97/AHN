#include "game.h"
#define MUSIC_VOLUME 100
#define ENGINE_VOLUME 24
extern volatile uint8_t engine_pitch,engine_on,irq_index;
extern uint16_t handlers[8];
extern uint16_t audio_handler_address(void);
extern void voice(uint8_t v,uint8_t volume,uint8_t pan,uint8_t ratio,uint8_t index);
void audio_init(void){ahn8_irq_disable();ahn8_irq_mask(0);(*(volatile uint8_t*)0xF200)=1;voice(0,MUSIC_VOLUME,112,32,12);voice(1,ENGINE_VOLUME,128,16,24);voice(2,64,128,32,8);voice(3,78,144,16,5);voice(4,48,128,32,8);engine_pitch=58;engine_on=1;irq_index=63;handlers[AHN8_IRQ_TIMER1]=audio_handler_address();if(ahn8_irq_install(handlers)!=AHN8_OK)return;(*(volatile uint8_t*)0xF310)=0;(*(volatile uint8_t*)0xF316)=1;(*(volatile uint8_t*)0xF311)=2;(*(volatile uint8_t*)0xF312)=99;(*(volatile uint8_t*)0xF313)=0;(*(volatile uint8_t*)0xF310)=7;ahn8_irq_mask(1<<AHN8_IRQ_TIMER1);ahn8_irq_enable();}
void audio_shutdown(void){ahn8_irq_disable();ahn8_irq_mask(0);(*(volatile uint8_t*)0xF310)=0;(*(volatile uint8_t*)0xF316)=1;ahn8_irq_install((uint16_t*)0);ahn8_audio_stop();}
