#include "game.h"
uint16_t game_input(void){
 uint16_t p=ahn8_pad(0),k=ahn8_console_key(),r=0;
 if(p!=65535)r=p;
 if(k==AHN8_KEY_LEFT||k=='a'||k=='A')r|=AHN8_PAD_LEFT;
 if(k==AHN8_KEY_RIGHT||k=='d'||k=='D')r|=AHN8_PAD_RIGHT;
 if(k==' '||k==10)r|=AHN8_PAD_A;
 if(k=='m'||k=='M'){music_toggle();}
 if(k=='q'||k=='Q'||k==27)mode=3;
 return r;
}
int main(void){
 uint16_t input;
 uint8_t shown=0,dead_wait=0,jingle=0,last,now,due;
 graphics_init();music_title();last=game_clock();
 mode=0;graphics_title(tick++);
 while(mode==0){
  now=game_clock();if(now==last)continue;last=now;
  input=game_input();
  if(mode==3)break;
  if(input&AHN8_PAD_A){mode=1;break;}
  graphics_title(tick++);
 }
 if(mode!=3){music_shutdown();graphics_init();game_new();}
 last=game_clock();
 while(mode!=3){
  now=game_clock();due=(uint8_t)(now-last);if(!due)continue;
  last=now;if(due>3)due=3;
  input=game_input();if(mode==3)break;
  while(due--){
   if(mode==5){
    if(!shown){graphics_frame();graphics_status();graphics_message("YOU WIN!","PRESS FIRE TO RESTART");shown=1;}
    if(input&AHN8_PAD_A){ahn8_text_reset();graphics_init();game_new();shown=0;dead_wait=0;jingle=0;last=game_clock();break;}
   }else if(mode==6){
    effects_step();if(transition){transition--;
     if((transition%10)==0){effects_spawn(boss_x+(transition&16),boss_y+(transition&8),1);music_sfx(11);}
    }else if(level<25){mode=4;transition=30;last=game_clock();break;}
    else{mode=5;shown=0;graphics_frame();graphics_status();graphics_message("YOU WIN!","PRESS FIRE TO RESTART");shown=1;}
   }else if(mode==2){
    if(dead_wait<30){effects_step();
     if(dead_wait==8)music_sfx(8);if(dead_wait==16)music_sfx(9);if(dead_wait==24)music_sfx(10);dead_wait++;}
    else if(!shown){graphics_frame();graphics_status();graphics_message("GAME OVER","PRESS FIRE TO RESTART");shown=1;}
    if(shown&&(input&AHN8_PAD_A)){ahn8_text_reset();graphics_init();game_new();shown=0;dead_wait=0;jingle=0;last=game_clock();break;}
   }else if(mode==4){
    effects_step();if(transition)transition--;
    if(!transition){if(level<99)level++;game_level();mode=1;music_sfx(5);jingle=1;last=game_clock();break;}
   }else{
    if(jingle&&transition==65)music_sfx(6);
    if(jingle&&transition==55){music_sfx(7);jingle=0;}
    game_step(input);
   }
  }
  if(!shown){graphics_frame();graphics_status();graphics_level_banner(mode==1&&transition!=0);}
 }
 music_shutdown();ahn8_text_reset();return 0;
}
