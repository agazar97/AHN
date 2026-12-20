#include "game.h"
extern uint8_t formation;
uint16_t rand16(void);
void game_level(void){
 uint8_t i;
 remaining=CHICKENS;
 combo=0;combo_time=0;perfect_wave=1;bonus_time=0;
 formation=(level-1)%3;
 effects_reset();transition=75;
 for(i=0;i<CHICKENS;i++){
  chickens[i].x=16+(i%6)*48;
  chickens[i].y=30+(i/6)*32;
  chickens[i].alive=1;chickens[i].phase=(i*17)&63;
  chickens[i].kind=0;
  if(level>=2&&((i+level)&3)==0)chickens[i].kind=1;
  if(level>=3&&((i+level)&3)==1)chickens[i].kind=2;
  if(level>=4&&((i+level)&3)==2)chickens[i].kind=3;
  if(level>=2&&i==5&&(rand16()&3)==0)chickens[i].kind=4;
  chickens[i].hp=chickens[i].kind==3?2:1;
 }
 boss_init();
 if(boss_hp){remaining=1;for(i=0;i<CHICKENS;i++)chickens[i].alive=0;}
 for(i=0;i<SHOTS;i++)shots[i].active=0;
 for(i=0;i<DROPS;i++)drops[i].active=0;
 player_x=150;fire_cd=0;invuln=35;
}
void game_new(void){level=1;lives=3;weapon=0;rapid=0;shield=0;score=0;tick=0;mode=1;game_level();music_init();}
