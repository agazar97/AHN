#include "game.h"
uint8_t taken[40];
uint16_t stunt;
int rotation,previous_tilt;
uint8_t air;
void items_reset(void){uint8_t i;for(i=0;i<40;i++)taken[i]=0;stunt=0;rotation=0;previous_tilt=0;air=0;}
