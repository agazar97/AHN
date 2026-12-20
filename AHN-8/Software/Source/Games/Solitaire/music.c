#include "music.h"
#define R(a) (*(volatile uint8_t *)(a))
extern void music_irq_start(void);
extern void music_irq_reset(void);
extern void music_irq_win(void);
static const uint8_t patch[] = {
0,65,128,24,55,150,1,18,85,12,255,0,16,45,8,
0,85,128,16,65,160,0,14,100,5,255,0,12,50,4,
0,42,45,32,55,140,0,25,55,15,255,0,16,30,10,
0,42,210,32,55,140,0,25,55,15,255,0,16,30,10,
0,32,150,48,40,130,0,22,50,12,255,0,14,25,8,
0,28,205,56,85,170,0,12,0,8,255,0,8,0,5,
0,75,128,16,180,220,0,5,0,3,255,0,3,0,2,
0,24,55,112,220,220,0,4,0,2,255,0,3,0,2
};
static uint8_t was_won;
void music_init(void) { uint8_t v,j; volatile uint8_t *r=(volatile uint8_t *)0xF214; R(0xF200)=1; R(0xF201)=230; for(v=0;v<8;++v) { R(0xF202)=v; R(0xF213)=8; for(j=0;j<15;++j) r[j]=patch[(uint16_t)v*15+j]; } was_won=0; music_irq_start(); }
void music_reset(void) { was_won=0; music_irq_reset(); }
void music_victory(uint8_t victory) { if(victory && !was_won) music_irq_win(); was_won=victory; }
