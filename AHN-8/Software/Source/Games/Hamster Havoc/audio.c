#include "game.h"
#define AVOICE (*(volatile uint8_t*)0xF202)


volatile uint8_t fx_pending,irq_div,irq_beat,irq_index,irq_gate0,irq_gate1,irq_gate2;
uint16_t handlers[8];
extern uint16_t audio_handler_address(void);
void sound(uint8_t v,uint8_t note){if(v==2)fx_pending=note;}


