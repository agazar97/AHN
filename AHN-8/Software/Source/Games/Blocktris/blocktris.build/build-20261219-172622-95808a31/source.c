// AHN-8 BLOCK TRIS v1.2 - original chiptune falling-block game
#include <stdint.h>
#include <ahn8.h>
#define VCTRL (*(volatile uint8_t *)0xF100)
#define VSTAT (*(volatile uint8_t *)0xF101)
#define VD (*(volatile uint8_t *)0xF106)
#define AVOICE (*(volatile uint8_t *)0xF202)
#define MAP 0xD600
uint8_t shape_x[112]={0,1,2,3,2,2,2,2,0,1,2,3,1,1,1,1,1,2,1,2,1,2,1,2,1,2,1,2,1,2,1,2,1,0,1,2,1,1,2,1,0,1,2,1,1,0,1,1,1,2,0,1,1,1,2,2,1,2,0,1,0,0,1,1,0,1,1,2,2,1,2,1,0,1,1,2,1,0,1,0,0,0,1,2,1,2,1,1,0,1,2,2,1,1,0,1,2,0,1,2,1,1,1,2,0,1,2,0,0,1,1,1};
uint8_t shape_y[112]={1,1,1,1,0,1,2,3,2,2,2,2,0,1,2,3,0,0,1,1,0,0,1,1,0,0,1,1,0,0,1,1,0,1,1,1,0,1,1,2,1,1,1,2,0,1,1,2,0,0,1,1,0,1,1,2,1,1,2,2,0,1,1,2,0,0,1,1,0,1,1,2,1,1,2,2,0,1,1,2,0,1,1,1,0,0,1,2,1,1,1,2,0,1,2,2,0,1,1,1,0,1,2,2,1,1,1,2,0,0,1,2};
uint8_t font_rows[252]={
    14,17,17,31,17,17,17,30,17,17,30,17,17,30,14,17,
    16,16,16,17,14,30,17,17,17,17,17,30,31,16,16,30,
    16,16,31,31,16,16,30,16,16,16,14,17,16,23,17,17,
    15,17,17,17,31,17,17,17,14,4,4,4,4,4,14,7,
    2,2,2,18,18,12,17,18,20,24,20,18,17,16,16,16,
    16,16,16,31,17,27,21,21,17,17,17,17,25,21,19,17,
    17,17,14,17,17,17,17,17,14,30,17,17,30,16,16,16,
    14,17,17,17,21,18,13,30,17,17,30,20,18,17,15,16,
    16,14,1,1,30,31,4,4,4,4,4,4,17,17,17,17,
    17,17,14,17,17,17,17,17,10,4,17,17,17,21,21,27,
    17,17,17,10,4,10,17,17,17,17,10,4,4,4,4,31,
    1,2,4,8,16,31,14,17,19,21,25,17,14,4,12,4,
    4,4,4,14,14,17,1,2,4,8,31,30,1,1,14,1,
    1,30,2,6,10,18,31,2,2,31,16,16,30,1,1,30,
    14,16,16,30,17,17,14,31,1,2,4,8,8,8,14,17,
    17,14,17,17,14,14,17,17,15,1,1,14
};
uint8_t theme_pitch[150]={0,0,0,77,89,0,157,94,0,61,100,0,51,106,0,131,112,0,52,119,0,75,126,0,205,133,0,194,141,0,48,150,0,30,159,0,148,168,0,154,178,0,57,189,0,122,200,0,101,212,0,7,225,0,104,238,0,149,252,0,154,11,1,132,27,1,96,44,1,60,62,1,40,81,1,53,101,1,114,122,1,243,144,1,203,168,1,13,194,1,208,220,1,42,249,1,52,23,2,8,55,2,191,88,2,120,124,2,81,162,2,106,202,2,229,244,2,231,33,3,150,81,3,26,132,3,160,185,3,85,242,3,105,46,4,15,110,4,126,177,4,240,248,4,161,68,5,211,148,5};
uint8_t lead[128]={27,0,34,30,34,0,39,34,30,34,27,0,22,27,34,0,30,28,27,0,23,27,30,0,35,30,28,27,23,0,18,0,30,0,37,34,37,0,42,37,34,37,30,0,25,30,37,0,32,30,29,0,25,29,32,0,37,32,30,29,25,0,20,0,27,0,34,30,34,0,39,34,30,34,27,0,22,27,34,0,39,37,35,0,32,35,39,0,44,39,37,35,32,0,27,0,22,0,29,26,29,0,34,29,26,29,22,0,17,22,29,0,34,32,30,0,27,30,34,0,39,34,32,30,27,0,22,0};
uint8_t bass[128]={15,0,15,0,27,0,15,0,22,0,15,0,27,0,22,0,11,0,11,0,23,0,11,0,18,0,11,0,23,0,18,0,18,0,18,0,30,0,18,0,25,0,18,0,30,0,25,0,13,0,13,0,25,0,13,0,20,0,13,0,25,0,20,0,15,0,15,0,27,0,15,0,22,0,15,0,27,0,22,0,20,0,20,0,32,0,20,0,27,0,20,0,32,0,27,0,10,0,10,0,22,0,10,0,17,0,10,0,22,0,17,0,15,0,15,0,27,0,15,0,22,0,15,0,27,0,22,0};
uint8_t arp[128]={27,30,34,39,27,30,34,39,27,30,34,39,27,30,34,39,23,27,30,35,23,27,30,35,23,27,30,35,23,27,30,35,30,34,37,42,30,34,37,42,30,34,37,42,30,34,37,42,25,29,32,37,25,29,32,37,25,29,32,37,25,29,32,37,27,30,34,39,27,30,34,39,27,30,34,39,27,30,34,39,32,35,39,44,32,35,39,44,32,35,39,44,32,35,39,44,22,26,29,34,22,26,29,34,22,26,29,34,22,26,29,34,27,30,34,39,27,30,34,39,27,30,34,39,27,30,34,39};
void address(uint16_t a) { (*(volatile uint8_t *)0xF104)=(uint8_t)a; (*(volatile uint8_t *)0xF105)=(uint8_t)(a>>8); }
void tile(uint8_t t) { VD=t; VD=0; }
uint8_t glyph(uint8_t c) { if(c>='A' && c<='Z') return (uint8_t)(32+c-'A'); if(c>='0' && c<='9') return (uint8_t)(58+c-'0'); return 0; }
void text_at(uint8_t x,uint8_t y,const char *s) { address((uint16_t)(MAP+((uint16_t)y<<7)+((uint16_t)x<<1))); while(*s) { tile(glyph((uint8_t)*s)); ++s; } }
void voice(uint8_t v,uint8_t volume,uint8_t pan,uint8_t ratio,uint8_t index) {
    AVOICE=v; (*(volatile uint8_t *)0xF214)=0; (*(volatile uint8_t *)0xF215)=volume; (*(volatile uint8_t *)0xF216)=pan;
    (*(volatile uint8_t *)0xF217)=ratio; (*(volatile uint8_t *)0xF218)=index; (*(volatile uint8_t *)0xF219)=160;
    (*(volatile uint8_t *)0xF21A)=0; (*(volatile uint8_t *)0xF21B)=12; (*(volatile uint8_t *)0xF21C)=30; (*(volatile uint8_t *)0xF21D)=4;
    (*(volatile uint8_t *)0xF21E)=255; (*(volatile uint8_t *)0xF21F)=1; (*(volatile uint8_t *)0xF220)=18; (*(volatile uint8_t *)0xF221)=120; (*(volatile uint8_t *)0xF222)=5;
}
void kill_voice(uint8_t v) { AVOICE=v; (*(volatile uint8_t *)0xF213)=8; }
void theme_note(uint8_t v,uint8_t n) { uint16_t a; if(!n) { kill_voice(v); return; } a=(uint16_t)n*3; AVOICE=v; (*(volatile uint8_t *)0xF210)=theme_pitch[a]; (*(volatile uint8_t *)0xF211)=theme_pitch[a+1]; (*(volatile uint8_t *)0xF212)=theme_pitch[a+2]; (*(volatile uint8_t *)0xF213)=3; }

uint8_t board[200], bag[7], row_count[20], row_base[20], old_x[4], old_y[4], old_valid, dirty_board, changed;
uint8_t kind,rot,next_piece,bag_pos,state,level,clock,repeat,previous,fx,fx_kind,step,mclock,seed=91;
uint16_t score,lines,best;
int px,py;
uint8_t colors[32]={0,0,18,1,255,5,255,14,207,8,95,2,63,15,159,4,240,15,255,15,68,4,119,7,170,10,204,12,238,14,255,15};
void put(uint8_t x,uint8_t y,uint8_t t) { address((uint16_t)(MAP+((uint16_t)y<<7)+((uint16_t)x<<1))); tile(t); }
void blank(void) { uint16_t i; VCTRL=0; address(MAP); for(i=0;i<1920;++i) tile(0); }
void art(void) { uint8_t t,x,y,k,bits,a,b; uint16_t i; address(0x9600); for(t=0;t<10;++t) for(y=0;y<8;++y) for(x=0;x<4;++x) { a=0; b=0; if(t) { a=t; b=t; if(y==0) { a=15; b=15; } else if(y==7) { a=1; b=1; } else { if(x==0) a=15; if(x==3) b=1; } } VD=(uint8_t)((a<<4)|b); } address(0x9A00); i=0; for(t=0;t<36;++t) for(y=0;y<8;++y) { bits=0; if(y<7) bits=font_rows[i++]; bits=(uint8_t)(bits<<2); for(k=0;k<4;++k) { a=0; if(bits&128) a=240; if(bits&64) a|=15; VD=a; bits=(uint8_t)(bits<<2); } } }
void number(uint8_t x,uint8_t y,uint16_t n) { uint8_t i; for(i=0;i<5;++i) { put((uint8_t)(x+4-i),y,(uint8_t)(58+n%10)); n/=10; } }
void silence(void) { uint8_t i; for(i=0;i<8;++i) kill_voice(i); fx=0; }
void effect(uint8_t k) { fx_kind=k; fx=5; kill_voice(3); theme_note(3,(uint8_t)(k==3?43:k==2?25:k==1?35:18)); }
uint8_t end_step,end_clock;
uint8_t end_lead[24]={39,0,37,0,35,0,34,0,30,0,27,0,29,30,29,26,22,0,27,27,27,0,0,0};
uint8_t end_bass[24]={15,0,15,0,11,0,11,0,13,0,13,0,10,0,10,0,10,0,15,15,15,0,0,0};
uint8_t end_arp[24]={27,30,34,39,23,27,30,35,25,29,32,37,22,26,29,34,22,26,27,30,34,0,0,0};
void game_over(void) { state=2; silence(); end_step=0; end_clock=0; text_at(23,27,"GAME OVER"); text_at(5,28,"ENTER TO RETRY"); }
void end_music(void) { if(end_step>=24) return; if(end_clock) { --end_clock; return; } end_clock=8; theme_note(0,end_lead[end_step]); theme_note(1,end_bass[end_step]); theme_note(2,end_arp[end_step]); ++end_step; if(end_step==24) silence(); }
void music(void) { if(fx) { --fx; if(!fx) kill_voice(3); else if(fx_kind==3) theme_note(3,(uint8_t)(43-fx)); } if(state==2) { end_music(); return; } if(state==3) return; if(mclock) { --mclock; return; } mclock=6; theme_note(0,lead[step]); theme_note(1,bass[step]); theme_note(2,arp[step]); step=(uint8_t)((step+1)&127); }
uint8_t random_byte(void) { seed=(uint8_t)((seed>>1)^((seed&1)?184:0)); return seed; }
uint8_t take(void) { uint8_t i,j,t; if(bag_pos>=7) { for(i=0;i<7;++i) bag[i]=i; for(i=6;i>0;--i) { j=(uint8_t)(random_byte()%(i+1)); t=bag[i]; bag[i]=bag[j]; bag[j]=t; } bag_pos=0; } return bag[bag_pos++]; }
uint8_t shape_base(uint8_t k,uint8_t r) { return (uint8_t)((k<<4)+(r<<2)); }
uint8_t fits(int x,int y,uint8_t r) { uint8_t i,j; int xx,yy; j=shape_base(kind,r); for(i=0;i<4;++i) { xx=x+shape_x[j]; yy=y+shape_y[j]; ++j; if(xx<0 || xx>=10 || yy>=20) return 0; if(yy>=0 && board[row_base[yy]+xx]) return 0; } return 1; }
void hud(void) { number(23,5,score); number(23,9,lines); number(23,13,level); number(23,17,best); }
void preview(void) { uint8_t a,b,j; for(b=0;b<4;++b) { address((uint16_t)(MAP+((uint16_t)(22+b)<<7)+50)); for(a=0;a<4;++a) tile(0); } j=shape_base(next_piece,0); for(a=0;a<4;++a) { put((uint8_t)(25+shape_x[j]),(uint8_t)(22+shape_y[j]),(uint8_t)(next_piece+2)); ++j; } }
void render(void) { uint8_t i,j,x,y; int xx,yy; if(dirty_board) { for(y=0;y<20;++y) { address((uint16_t)(MAP+((uint16_t)(5+y)<<7)+20)); j=row_base[y]; for(x=0;x<10;++x) tile(board[j++]); } dirty_board=0; old_valid=0; } if(old_valid) { for(i=0;i<4;++i) { x=old_x[i]; y=old_y[i]; if(y<20) put((uint8_t)(10+x),(uint8_t)(5+y),board[row_base[y]+x]); } } j=shape_base(kind,rot); for(i=0;i<4;++i) { xx=px+shape_x[j]; yy=py+shape_y[j]; ++j; old_x[i]=(uint8_t)xx; old_y[i]=255; if(yy>=0 && yy<20) { old_y[i]=(uint8_t)yy; put((uint8_t)(10+xx),(uint8_t)(5+yy),(uint8_t)(kind+2)); } } old_valid=1; }
void spawn(void) { changed=1; kind=next_piece; next_piece=take(); rot=0; px=3; py=0; clock=0; preview(); if(!fits(px,py,rot)) { game_over(); } }
void add_score(uint16_t n) { if(score>65535-n) score=65535; else score+=n; if(score>best) best=score; }
void lock(void) { uint8_t i,j,x,n; int y,yy,xx; if(old_valid) { for(i=0;i<4;++i) { x=old_x[i]; j=old_y[i]; if(j<20) put((uint8_t)(10+x),(uint8_t)(5+j),board[row_base[j]+x]); } old_valid=0; } j=shape_base(kind,rot); for(i=0;i<4;++i) { if(py+shape_y[j+i]<0) { game_over(); return; } } for(i=0;i<4;++i) { yy=py+shape_y[j]; xx=px+shape_x[j]; ++j; board[row_base[yy]+xx]=(uint8_t)(kind+2); ++row_count[yy]; put((uint8_t)(10+xx),(uint8_t)(5+yy),(uint8_t)(kind+2)); } n=0; y=19; while(y>=0) { if(row_count[y]==10) { ++n; for(yy=y;yy>0;--yy) { row_count[yy]=row_count[yy-1]; for(x=0;x<10;++x) board[row_base[yy]+x]=board[row_base[yy-1]+x]; } row_count[0]=0; for(x=0;x<10;++x) board[x]=0; } else --y; } if(n) { dirty_board=1; lines+=n; if(n==1) add_score((uint16_t)(40*level)); else if(n==2) add_score((uint16_t)(100*level)); else if(n==3) add_score((uint16_t)(300*level)); else add_score((uint16_t)(1200*level)); if(level<20) { if(lines/10+1>20) level=20; else level=(uint8_t)(lines/10+1); } effect(3); } else effect(2); hud(); spawn(); }
void down(void) { if(fits(px,py+1,rot)) { ++py; changed=1; } else lock(); }
void rotate(void) { uint8_t r; r=(uint8_t)((rot+1)&3); if(fits(px,py,r)) rot=r; else if(fits(px-1,py,r)) { --px; rot=r; } else if(fits(px+1,py,r)) { ++px; rot=r; } else if(fits(px-2,py,r)) { px-=2; rot=r; } else if(fits(px+2,py,r)) { px+=2; rot=r; } else return; changed=1; effect(1); }
void start_game(void) { uint16_t i; uint8_t y; silence(); blank(); for(i=0;i<200;++i) { board[i]=0; } for(y=0;y<20;++y) { row_base[y]=(uint8_t)(y*10); row_count[y]=0; } old_valid=0; dirty_board=0; score=0; lines=0; level=1; bag_pos=7; next_piece=take(); state=1; step=0; mclock=0; text_at(10,2,"BLOCK TRIS"); text_at(23,4,"SCORE"); text_at(23,8,"LINES"); text_at(23,12,"LEVEL"); text_at(23,16,"BEST"); text_at(23,21,"NEXT"); text_at(3,27,"ARROWS MOVE  UP ROTATE"); text_at(3,28,"SPACE DROP  START PAUSE"); for(y=4;y<26;++y) { put(9,y,9); put(20,y,9); } for(y=10;y<20;++y) put(y,25,9); hud(); spawn(); render(); VCTRL=5; }
void title(void) { blank(); text_at(14,5,"BLOCK TRIS"); text_at(9,9,"AHN 8 CHIPTUNE EDITION"); text_at(8,21,"PRESS ENTER TO START"); text_at(10,24,"TAB TO EXIT"); state=0; VCTRL=5; }
uint8_t br,ext,held;
uint8_t space_event(void) { uint16_t k; uint8_t i,event;  event=0; for(i=0;i<8;++i) { k=ahn8_key(); if(k==65535) break; if(k==240) br=1; else if(k==224) ext=1; else { if(k==41 && !ext) { if(br) held=0; else if(!held) { held=1; event=1; } } br=0; ext=0; } } return event; }
int main(void) { uint16_t i; uint8_t pad,edge,space,interval,anim; VCTRL=0; (*(volatile uint8_t *)0xF107)=1; (*(volatile uint8_t *)0xF108)=0; (*(volatile uint8_t *)0xF109)=0; address(0xF600); for(i=0;i<512;++i) VD=0; art(); (*(volatile uint8_t *)0xF110)=0; (*(volatile uint8_t *)0xF111)=0; for(i=0;i<32;++i) (*(volatile uint8_t *)0xF112)=colors[i]; (*(volatile uint8_t *)0xF200)=1; (*(volatile uint8_t *)0xF201)=180; voice(0,110,100,16,85); voice(1,100,160,32,115); voice(2,60,205,48,70); voice(3,150,128,64,145); title(); anim=0; while(1) { while(VSTAT&1) {} while(!(VSTAT&1)) {} music(); space=space_event(); pad=(*(volatile uint8_t *)0xF410); edge=(uint8_t)(pad&~previous); previous=pad; if(pad&4) { silence(); (*(volatile uint8_t *)0xF200)=0; return 0; } if(state==0) { ++anim; random_byte(); if(!(anim&7)) { put((uint8_t)(10+((anim>>3)&15)),15,(uint8_t)(2+((anim>>3)%7))); put((uint8_t)(10+(((anim>>3)+15)&15)),15,0); } } if(edge&8) { if(state==1) { state=3; silence(); text_at(23,27,"PAUSED"); } else if(state==3) { state=1; text_at(23,27,"      "); } else start_game(); continue; } if(state!=1) continue; changed=0; // Space can also appear as a virtual pad button. Never rotate on B.
 if(space || (edge&3)) { while(fits(px,py+1,rot)) { ++py; add_score(2); } lock(); if(state==1 && changed) render(); continue; } if(edge&16) rotate(); if(repeat) --repeat; if((pad&192) && (!repeat || (edge&192))) { repeat=5; if((pad&64) && fits(px-1,py,rot)) { --px; changed=1; effect(0); } else if((pad&128) && fits(px+1,py,rot)) { ++px; changed=1; effect(0); } } { interval=(uint8_t)(48-(level-1)*2); if(pad&32) interval=3; if(++clock>=interval) { clock=0; down(); } } if(state==1 && changed) render(); } return 0; }
