#include "game.h"
uint8_t boss_hp,boss_max,boss_phase,boss_warning,boss_kind;
int16_t boss_x,boss_y;
static int16_t direction;
static uint8_t cooldown;
void boss_init(void){boss_hp=0;boss_max=0;boss_phase=0;boss_warning=0;boss_kind=0;if(level%5||level>25)return;boss_kind=level/5-1;boss_hp=48+boss_kind*12;boss_max=boss_hp;boss_x=144;boss_y=42;direction=1;cooldown=40;}
void boss_damage(uint8_t damage){
 if(!boss_hp)return;
 if(damage>=boss_hp){boss_hp=0;boss_warning=0;remaining=0;mode=6;transition=55;score_add(1000+boss_kind*250);effects_spawn(boss_x,boss_y,1);effects_spawn(boss_x+16,boss_y+16,1);music_sfx(11);}
 else {boss_hp-=damage;music_sfx(2);}
}
uint8_t boss_hit(int16_t x,int16_t y){
 if(!boss_hp)return 0;
 if(x+8<=boss_x||x>=boss_x+32||y+8<=boss_y||y>=boss_y+32)return 0;
 boss_damage(1);return 1;
}
static void egg(int16_t x){uint8_t i;for(i=0;i<DROPS;i++)if(!drops[i].active){drops[i].active=1;drops[i].type=0;drops[i].x=x;drops[i].y=boss_y+32;return;}}
void boss_step(void){
 if(!boss_hp)return;
 boss_phase=boss_hp<=boss_max/3?2:(boss_hp<=boss_max*2/3?1:0);
 if((tick&1)==0){boss_x+=direction*(1+boss_phase);if(boss_x<=8){boss_x=8;direction=1;}if(boss_x>=280){boss_x=280;direction=-1;}}
 if(cooldown)cooldown--;
 boss_warning=cooldown<=10;
 if(!cooldown){
  egg(boss_x+8);
  if(boss_phase||boss_kind>=2)egg(boss_x+24);
  if(boss_phase==2||boss_kind==1||boss_kind==3)egg(player_x);
  if(boss_kind==4)egg((player_x+boss_x)/2);
  cooldown=44-boss_phase*12-boss_kind*2;
 }
}
