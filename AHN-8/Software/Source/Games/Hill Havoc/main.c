#include "game.h"
int x,y,vx,vy,tilt,spin;
int rear,front;
uint16_t camera,coins,fuel,best;
uint8_t dead,tick;
uint8_t upgrades[4];
uint16_t wallet,capacity;
uint8_t paid;

int main(void){uint16_t p,k,last,t;uint8_t gas,brake,start;art_init();load_garage();garage();reset();audio_init();last=ahn8_millis();gas=0;brake=0;start=0;while(1){k=ahn8_console_key();p=ahn8_pad(0);if(p==65535)p=0;if(k==27||(p&AHN8_PAD_SELECT))break;if(k=='d'||k==0x102)gas=10;if(k=='a'||k==0x101)brake=10;if(k==10||k==13||(p&AHN8_PAD_START))start=1;t=ahn8_millis();if((uint16_t)(t-last)<33)continue;last=t;tick++;if(dead){if(!paid){if(wallet<60000-coins)wallet+=coins;paid=1;save_garage();}if(start){audio_shutdown();garage();reset();audio_init();last=ahn8_millis();gas=0;brake=0;}}else{if(gas){gas--;p|=AHN8_PAD_RIGHT;}if(brake){brake--;p|=AHN8_PAD_LEFT;}{uint16_t oldcoins,oldfuel;int oldvy;oldcoins=coins;oldfuel=fuel;oldvy=vy;physics(p);if(!dead)items_step();if(dead)fx_pending=2;else if(fuel>oldfuel)fx_pending=12;else if(coins>oldcoins)fx_pending=15;else if(oldvy>35&&(rear||front))fx_pending=3;}}audio_update(p);start=0;render();}audio_shutdown();ahn8_text_reset();return 0;}
