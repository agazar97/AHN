#include "game.h"
#define VLO (*(volatile uint8_t*)0xF104)
#define VHI (*(volatile uint8_t*)0xF105)
#define VDATA (*(volatile uint8_t*)0xF106)
#define VINC (*(volatile uint8_t*)0xF107)

























static int16_t oldx[42],oldy[42];
static uint16_t oldtile[42];
static uint8_t oldon[42];
static uint8_t lastlevel,lastlives,banner_on;
static uint16_t lastscore;
static uint8_t lastcombo,lastmeter,lastbonus,lastboss,lastwarning;
static void sprite(uint8_t i,int16_t x,int16_t y,uint16_t tile,uint8_t on){
 if(!on&&!oldon[i])return;
 if(on==oldon[i]&&x==oldx[i]&&y==oldy[i]&&tile==oldtile[i])return;
 ahn8_sprite_set(i,x,y,tile,on);
 oldx[i]=x;oldy[i]=y;oldtile[i]=tile;oldon[i]=on;
}

const uint8_t star_data[561]={195,12,160,134,14,176,37,15,11,38,15,43,119,15,160,198,15,176,139,16,16,208,16,32,51,18,160,57,18,176,157,18,14,216,18,11,217,18,187,121,19,176,247,21,160,45,22,160,62,23,11,238,23,11,38,24,10,216,24,176,110,25,160,255,26,176,107,27,32,148,28,176,172,28,11,40,30,2,132,30,176,27,31,14,44,31,2,171,32,1,176,33,176,144,34,160,39,36,10,170,36,160,178,36,160,251,38,10,24,40,11,83,40,10,184,40,187,185,40,176,204,40,176,250,40,10,88,41,11,61,42,160,184,43,11,226,43,160,82,44,11,247,44,160,51,45,10,8,47,176,23,47,176,152,47,2,167,47,11,168,47,187,185,47,160,194,47,11,72,48,176,170,48,176,113,50,10,240,50,11,4,51,160,52,51,11,79,51,10,217,51,11,220,52,14,37,54,32,181,54,160,220,55,160,224,55,224,39,57,11,245,57,11,237,59,176,5,61,11,62,61,32,11,62,224,171,62,160,14,63,10,213,64,11,201,65,176,104,66,11,105,66,235,9,67,176,12,68,11,42,68,176,62,68,160,133,69,10,124,71,176,54,72,160,26,73,11,129,76,224,174,76,11,227,76,11,72,77,160,131,77,187,132,77,176,166,77,10,238,77,16,35,78,11,148,80,11,208,80,10,52,81,187,53,81,176,212,81,11,55,83,176,64,83,160,111,83,160,181,83,160,93,84,176,226,85,1,102,86,16,9,87,10,103,90,11,163,90,16,212,91,176,7,93,160,82,95,11,242,95,190,243,95,176,31,96,11,107,96,11,146,96,11,18,98,176,124,99,1,150,101,10,81,102,11,187,103,10,131,104,10,147,104,176,38,105,32,42,105,10,240,106,160,225,108,1,201,109,160,206,109,176,106,110,1,28,111,160,220,111,160,206,112,160,21,113,160,39,115,176,198,115,11,199,115,171,103,116,176,112,116,176,216,116,1,222,116,176,243,116,11,245,116,10,251,116,2,35,117,16,26,118,176,236,120,160,102,121,11,216,121,11,64,122,176,112,122,160,147,126,14,250,126,160,177,127,10,143,129,11,150,129,16,182,130,160,14,131,32,125,133,11,188,133,11,8,135,160,74,135,16,200,135,176,52,136,10,212,136,176,214,136,160,143,137,176,40,138,176,204,138,160,109,140,10,117,141,176,231,141,176,56,142,160,16,145,176,120,145,10,135,145,16,139,145,160,242,146,11,23,147,11,62,147,2,150,147,10,175,148,11};

static const char glyph_chars[]="0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ ";
static const uint8_t glyph_data[296]={28,34,38,42,50,34,28,0,8,24,8,8,8,8,28,0,28,34,2,4,8,16,62,0,60,2,2,28,2,2,60,0,4,12,20,36,62,4,4,0,62,32,32,60,2,2,60,0,28,32,32,60,34,34,28,0,62,2,4,8,16,16,16,0,28,34,34,28,34,34,28,0,28,34,34,30,2,2,28,0,28,34,34,62,34,34,34,0,60,34,34,60,34,34,60,0,28,34,32,32,32,34,28,0,60,34,34,34,34,34,60,0,62,32,32,60,32,32,62,0,62,32,32,60,32,32,32,0,28,34,32,46,34,34,30,0,34,34,34,62,34,34,34,0,28,8,8,8,8,8,28,0,14,4,4,4,36,36,24,0,34,36,40,48,40,36,34,0,32,32,32,32,32,32,62,0,34,54,42,42,34,34,34,0,34,50,42,38,34,34,34,0,28,34,34,34,34,34,28,0,60,34,34,60,32,32,32,0,28,34,34,34,42,36,26,0,60,34,34,60,40,36,34,0,30,32,32,28,2,2,60,0,62,8,8,8,8,8,8,0,34,34,34,34,34,34,28,0,34,34,34,34,34,20,8,0,34,34,34,42,42,54,34,0,34,34,20,8,20,34,34,0,34,34,20,8,8,8,8,0,62,2,4,8,16,32,62,0,0,0,0,0,0,0,0,0};
static const uint8_t pixel_pair[4]={0,1,16,17};
void bitmap_text(uint16_t x,uint16_t y,const char *t){
 uint16_t pos,off;uint8_t g,row,b;
 while(*t){
  g=0;while(glyph_chars[g]&&glyph_chars[g]!=*t)g++;
  if(!glyph_chars[g])g=36;
  off=(uint16_t)g*8;
  for(row=0;row<8;row++){
   pos=(y+row)*160+x/2;VLO=(uint8_t)pos;VHI=(uint8_t)(pos>>8);VINC=1;
   b=glyph_data[off++];VDATA=pixel_pair[b>>4];VDATA=pixel_pair[(b>>2)&3];VDATA=pixel_pair[b&3];
  }
  x+=6;t++;
 }
}














const uint8_t tile_map[76]={8,0,9,1,10,2,11,3,12,4,13,5,14,6,15,7,4,8,16,0,17,1,18,9,19,3,20,4,21,5,22,10,23,11,24,12,28,13,25,14,29,15,26,16,30,17,27,18,31,19,32,20,33,21,34,22,35,23,36,24,37,25,38,26,39,27,40,28,41,29,42,30,43,31,44,32};

const uint16_t palette[16]={0x000,0xFFF,0xFDE,0xF90,0x0BF,0x08A,0xFFE,0xA63,0xE94,0xF33,0x667,0x334,0xF45,0x657,0x9FF,0x123};


static void draw_hearts(void){
 uint8_t i,r,j,c;uint16_t pos;
 static const uint8_t shape[8]={0,102,255,255,126,60,24,0};
 for(i=0;i<3;i++){c=i<lives?9:11;for(r=0;r<8;r++){pos=(4+r)*160+132+i*6;VLO=(uint8_t)pos;VHI=(uint8_t)(pos>>8);VINC=1;for(j=0;j<8;j+=2)VDATA=((shape[r]&(128>>j))?c*16:0)|((shape[r]&(64>>j))?c:0);}}
}
void decimal(char *out,uint16_t value,uint8_t count){
 while(count){count--;out[count]='0'+value%10;value/=10;}
}
static void combo_hud(void){
 char b[16];uint8_t meter,i,r;uint16_t pos;
 if(boss_hp){
  if(lastboss!=boss_hp){lastboss=boss_hp;bitmap_text(90,4,boss_kind==0?"MOTHERCLUCKER  ":boss_kind==1?"MAD HEN        ":boss_kind==2?"QUEEN CLUCK    ":boss_kind==3?"EMPRESS HEN    ":"OMEGA CLUCK     ");for(r=12;r<14;r++){pos=(uint16_t)r*160+45;VLO=(uint8_t)pos;VHI=(uint8_t)(pos>>8);VINC=1;for(i=0;i<30;i++)VDATA=(uint16_t)i*48<(uint16_t)boss_hp*30?((boss_kind&1)?0x44:0x99):0;}}
  return;
 }
 if(lastboss){lastboss=0;lastcombo=255;lastmeter=255;lastbonus=255;}
 meter=(combo_time+9)/10;
 if(lastcombo!=combo||lastbonus!=bonus_time){
  if(bonus_time)bitmap_text(90,4,"PERFECT WAVE   ");
  else if(combo){b[0]='C';b[1]='O';b[2]='M';b[3]='B';b[4]='O';b[5]=' ';decimal(b+6,combo,2);b[8]=' ';b[9]='X';b[10]='0'+1+(combo-1)/3;b[11]=' ';b[12]=' ';b[13]=' ';b[14]=' ';b[15]=0;bitmap_text(90,4,b);}
  else bitmap_text(90,4,"               ");
  lastcombo=combo;lastbonus=bonus_time;
 }
 if(lastmeter!=meter){lastmeter=meter;for(r=12;r<14;r++){pos=(uint16_t)r*160+45;VLO=(uint8_t)pos;VHI=(uint8_t)(pos>>8);VINC=1;for(i=0;i<30;i++)VDATA=i<meter*3?0xEE:0;}}
}
void graphics_status(void){
 char b[24];
 if(lastwarning!=boss_warning){lastwarning=boss_warning;bitmap_text(96,22,boss_warning?"EGG STORM INCOMING":"                  ");}
 combo_hud();
 if(lastlevel==level&&lastlives==lives&&lastscore==score)return;
 lastlevel=level;lastlives=lives;lastscore=score;
 
 b[0]='L';b[1]='V';b[2]='L';b[3]=' ';decimal(b+4,level,2);
 b[6]=0;
 bitmap_text(210,4,b);
 draw_hearts();

 b[0]='S';b[1]='C';b[2]='O';b[3]='R';b[4]='E';b[5]=' ';
 decimal(b+6,score,5);b[11]=0;
 bitmap_text(8,4,b);
}
void graphics_message(const char *a,const char *b){
 bitmap_text(132,104,a);bitmap_text(100,120,b);
}
void graphics_frame(void){
 uint8_t i;uint16_t tile;
 for(i=0;i<CHICKENS;i++){
  if(boss_hp&&i<4){sprite(i,boss_x+(i&1)*16,boss_y+(i>>1)*16,0x8068+(uint16_t)i*4,3);continue;}
  if(chickens[i].kind)tile=0x8048+(uint16_t)(chickens[i].kind-1)*8+((tick&8)?4:0);
  else tile=(tick&8)?0x8010:0x8008;
  sprite(i,chickens[i].x,chickens[i].y,tile,chickens[i].alive?3:0);
 }
 sprite(12,player_x,206,(tick&4)?0x8014:0x800C,((mode==1||mode==4)&&(!invuln||(tick&2)||transition))?3:0);
 for(i=0;i<SHOTS;i++)sprite(13+i,shots[i].x,shots[i].y,0x8004,shots[i].active?1:0);
 for(i=0;i<DROPS;i++)sprite(25+i,drops[i].x,drops[i].y,drops[i].type>=2?0x8030+(drops[i].type-2)*4:(drops[i].type?0x801C:0x8018),drops[i].active?3:0);
 sprite(41,player_x,206,0x8044,(shield&&mode==1)?3:0);
 effects_draw();
}

const char title_chars[]="SPACEHIKN";
const uint8_t title_rows[63]={31,16,16,31,1,1,31,30,17,17,30,16,16,16,14,17,17,31,17,17,17,15,16,16,16,16,16,15,31,16,16,30,16,16,31,17,17,17,31,17,17,17,31,4,4,4,4,4,31,17,18,20,24,20,18,17,17,25,21,19,17,17,17};

void graphics_title_words(void);
void graphics_title(uint16_t frame){
 if(!frame){graphics_title_words();bitmap_text(102,160,"PRESS FIRE TO START");bitmap_text(100,180,"COPYRIGHT AHMED GAZAR");}
 sprite(0,92,126,(frame&8)?0x8010:0x8008,3);
 sprite(1,152,126,(frame&8)?0x8008:0x8010,3);
 sprite(2,212,126,(frame&8)?0x8010:0x8008,3);
 sprite(12,152,204,(frame&4)?0x8014:0x800C,3);
}

void graphics_effect(uint8_t i,int16_t x,int16_t y,uint16_t tile,uint8_t on){sprite(33+i,x,y,tile,on);}
void banner_render(uint8_t show);
void graphics_level_banner(uint8_t show){if(show==banner_on)return;banner_on=show;banner_render(show);}

const uint8_t chicken_source[8]={0,1,2,3,0,1,9,3};

const uint8_t chicken_colors[4]={9,4,10,3};

void graphics_upload(void);
void graphics_init(void){uint8_t i;banner_on=0;lastlevel=255;lastlives=255;lastscore=65535;lastcombo=255;lastmeter=255;lastbonus=255;lastboss=0;lastwarning=0;
 for(i=0;i<42;i++)oldon[i]=0;
 graphics_upload();boss_upload();
}
