#include "game.h"
extern uint8_t paid;
void reset(void){uint8_t i;ahn8_video_mode(0);clear_sprites();vehicle_art();environment_setup();x=40*8;y=(ground(40)-ride_height-2)*8;vx=0;vy=0;tilt=0;spin=0;rear=0;front=0;camera=0;coins=0;items_reset();capacity=1000+upgrades[3]*200;fuel=capacity;paid=0;dead=0;tick=0;for(i=0;i<64;i++)draw_column(i);ahn8_scroll(0,0);ahn8_video_mode(5);}
