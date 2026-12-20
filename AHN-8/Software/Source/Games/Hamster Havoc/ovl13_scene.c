#include "game.h"
#define MAP 0xD600
void address(uint16_t a);
void tile(uint8_t t);
void clear_sprites(void);
void scene(void){uint8_t x,y;ahn8_video_mode(0);address(MAP);for(y=0;y<30;y++)for(x=0;x<64;x++)tile(y>=26?1:0);clear_sprites();ahn8_video_mode(5);}
