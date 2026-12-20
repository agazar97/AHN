#include "game.h"
const uint8_t *get_boss_tiles(void);
void boss_upload(void){uint8_t i,j,buf[32];const uint8_t *tiles=get_boss_tiles();for(i=0;i<16;i++){for(j=0;j<32;j++)buf[j]=tiles[(uint16_t)i*32+j];ahn8_vram_write(0xA300+(uint16_t)i*32,buf,32);}}
