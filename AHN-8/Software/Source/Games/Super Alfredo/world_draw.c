#include "state.h"
extern void address(uint16_t a);
extern void landscape_tile(uint16_t x,uint8_t y);
void draw_column(uint16_t x){uint8_t y,t,g;g=ground_row(x);for(y=0;y<30;y++){t=terrain(x,y);if(t==1)t=y==g?24:25;else if(t==7)t=28;if(!t&&coin_tile(x,y))t=3;if(t)tile_at(x&63,y,t);else{address(0xD600+((uint16_t)y<<7)+((x&63)<<1));landscape_tile(x,y);}}}
