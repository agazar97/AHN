#include "game.h"
Chicken chickens[CHICKENS];
Object shots[SHOTS],drops[DROPS];
int16_t player_x=150;
uint8_t level=1,lives=3,remaining=0,mode=0,invuln=0,fire_cd=0;
volatile uint8_t music_enabled=1;
uint16_t score=0,tick=0;
uint8_t transition=0;
uint8_t weapon=0,rapid=0,shield=0;
uint8_t formation;
uint8_t combo=0,combo_time=0,perfect_wave=1,bonus_time=0;
void score_add(uint16_t points){if(points>65535-score)score=65535;else score+=points;}
static uint16_t rng=0x5A91;
uint16_t rand16(void){rng^=rng<<7;rng^=rng>>9;rng^=rng<<8;return rng;}
static uint8_t hit(int16_t ax,int16_t ay,int16_t bx,int16_t by,int16_t w,int16_t h){
 return ax<bx+w&&ax+8>bx&&ay<by+h&&ay+8>by;
}
static void shoot(void){
 uint8_t i,n=0,wanted;int16_t offset;
 if(fire_cd)return;
 wanted=weapon+1;
 for(i=0;i<SHOTS;i++)if(!shots[i].active)n++;
 if(n<wanted)return;
 n=0;
 for(i=0;i<SHOTS&&n<wanted;i++)if(!shots[i].active){
  offset=5;
  if(weapon==1)offset=n?10:0;
  if(weapon==2)offset=(int16_t)n*6-1;
  shots[i].active=1;shots[i].x=player_x+offset;shots[i].y=201;n++;
 }
 fire_cd=rapid?5:10;music_sfx(1);
}
static void power_drop(int16_t x,int16_t y){
 uint8_t i,k;
 if((rand16()&7)!=0)return;
 k=2+(rand16()%5);
 for(i=0;i<DROPS;i++)if(!drops[i].active){
  drops[i].active=1;drops[i].x=x;drops[i].y=y;drops[i].type=k;return;
 }
}
static void kill_chicken(uint8_t j,uint8_t laser){
 uint16_t points;uint8_t mult=1;
 if(laser){if(combo<15)combo++;combo_time=100;mult=1+(combo-1)/3;}
 points=10+level*2;
 if(chickens[j].kind==4)points+=100;
 if(chickens[j].kind==3)points+=20;
 score_add(points*mult);
 effects_spawn(chickens[j].x,chickens[j].y,0);
 if(laser&&(combo==4||combo==7||combo==10||combo==13))effects_spawn(chickens[j].x,chickens[j].y,1);
 chickens[j].alive=0;remaining--;
}
static void pickup(uint8_t kind){
 uint8_t j;
 if(kind==1){if(lives<3)lives++;}
 else if(kind==2){if(weapon<1)weapon=1;}
 else if(kind==3)weapon=2;
 else if(kind==4)rapid=1;
 else if(kind==5)shield=1;
 else if(kind==6){if(boss_hp)boss_damage(8);for(j=0;j<CHICKENS;j++)if(chickens[j].alive)kill_chicken(j,0);}
 music_sfx(kind==6?11:12);
}
static void spawn_drop(int16_t x,int16_t y){
 uint8_t i;
 for(i=0;i<DROPS;i++)if(!drops[i].active){
  drops[i].active=1;drops[i].x=x;drops[i].y=y;
  drops[i].type=(rand16()&3)==0?1:0;break;
 }
}
void game_step(uint16_t input){
 uint8_t i,j;int16_t dx,lowest=0;
 uint8_t difficulty,threshold,phase;
 if(mode!=1)return;
 effects_step();
 if(transition){transition--;return;}
 difficulty=level>15?15:level;
 threshold=(3*(2+difficulty)+1)/2;
 tick++;if(combo_time){combo_time--;if(!combo_time)combo=0;}if(bonus_time)bonus_time--;if(invuln)invuln--;if(fire_cd)fire_cd--;
 if(input&AHN8_PAD_LEFT)player_x-=2;
 if(input&AHN8_PAD_RIGHT)player_x+=2;
 if(player_x<3)player_x=3;if(player_x>302)player_x=302;
 if(input&AHN8_PAD_A)shoot();
 for(j=0;j<CHICKENS;j++)if(chickens[j].alive&&chickens[j].y+16>lowest)lowest=chickens[j].y+16;
 for(i=0;i<SHOTS;i++)if(shots[i].active){
  shots[i].y-=5;if(shots[i].y<18){shots[i].active=0;continue;}
  if(boss_hit(shots[i].x,shots[i].y)){shots[i].active=0;continue;}
  if(shots[i].y>=lowest)continue;
  for(j=0;j<CHICKENS;j++)if(chickens[j].alive&&hit(shots[i].x,shots[i].y,chickens[j].x,chickens[j].y,16,16)){
   shots[i].active=0;
   chickens[j].hp--;
   if(!chickens[j].hp){power_drop(chickens[j].x,chickens[j].y);kill_chicken(j,1);music_sfx(2);}
   else music_sfx(1);
   break;
  }
 }
 if(mode!=1)return;
 boss_step();
 for(i=0;i<CHICKENS;i++)if(chickens[i].alive){
  if((tick&3)==0){
   phase=(tick>>2)&63;
   if(formation==0)phase=(phase+chickens[i].phase)&63;
   dx=phase<32?1:-1;
   if(formation==2&&(i>=6))dx=-dx;
   chickens[i].x+=dx*(1+(difficulty>>2)+(chickens[i].kind==2));
   if(formation){
    phase=((tick>>2)+chickens[i].phase)&63;
    if(phase>=32)phase=63-phase;
    chickens[i].y=30+(i>=6?32:0)+(phase>>1);
   }
   if(level>=3&&i==((tick>>9)&7)){
    phase=(tick>>2)&127;
    if(phase>=64)phase=127-phase;
    chickens[i].y=30+(i>=6?32:0)+phase*2;
   }else if(!formation)chickens[i].y=30+(i>=6?32:0);
   if(chickens[i].x<2)chickens[i].x=2;
   if(chickens[i].x>302)chickens[i].x=302;
  }
  if((tick&7)==0 && (rand16()&511)<(chickens[i].kind==1?threshold*2:threshold))spawn_drop(chickens[i].x,chickens[i].y+16);
 }
 for(i=0;i<DROPS;i++)if(drops[i].active){
  if((tick&1)==0)drops[i].y+=2+(difficulty>>2);
  if(drops[i].y>221){drops[i].active=0;continue;}
  if((drops[i].type||!invuln)&&drops[i].x+3<player_x+14&&drops[i].x+13>player_x+2&&drops[i].y+2<222&&drops[i].y+14>208){
   drops[i].active=0;
   if(drops[i].type){pickup(drops[i].type);}
   else if(shield){shield=0;invuln=35;music_sfx(12);}
   else {lives--;perfect_wave=0;combo=0;combo_time=0;weapon=0;rapid=0;invuln=75;music_sfx(3);
    if(!lives){effects_spawn(player_x,206,1);mode=2;music_sfx(4);break;}
   }
  }
 }
 if(mode==1&&!remaining){if(perfect_wave){score_add(100+level*10);bonus_time=30;}transition=30;mode=4;}

}
