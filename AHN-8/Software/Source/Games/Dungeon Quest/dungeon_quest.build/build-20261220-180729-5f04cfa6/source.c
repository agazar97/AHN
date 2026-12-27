// DUNGEON QUEST v3.1 - native AHN-8 adventure, launcher application.
#include <stdint.h>
#include <ahn8.h>
#define VCTRL (*(volatile uint8_t *)0xF100)
#define VSTAT (*(volatile uint8_t *)0xF101)
#define VD (*(volatile uint8_t *)0xF106)
#define AVOICE (*(volatile uint8_t *)0xF202)
#define MAP 0xD600
#define W 35
#define H 23
#define N 805
uint8_t art[288]={17,17,17,17,17,17,17,17,17,33,17,17,17,17,17,17,17,17,17,17,17,17,18,17,17,17,17,17,17,17,17,17,68,68,68,68,69,85,69,85,69,85,69,85,68,68,68,68,85,69,85,69,85,69,85,69,68,68,68,68,51,51,51,51,51,51,51,51,54,102,102,99,54,119,119,99,54,118,118,99,54,119,119,99,54,118,118,99,54,102,102,99,51,51,51,51,17,17,17,17,17,17,17,17,17,25,17,17,17,153,145,17,17,25,17,17,17,25,17,17,17,17,17,17,17,17,17,17,17,17,17,17,17,26,161,17,17,170,170,17,17,175,170,17,17,26,161,17,17,26,161,17,17,17,17,17,17,17,17,17,17,17,17,17,17,28,193,17,17,28,193,17,28,204,204,193,28,204,204,193,17,28,193,17,17,28,193,17,17,17,17,17,17,17,17,17,17,136,136,17,24,255,255,129,24,248,143,129,24,136,136,129,17,136,136,17,17,129,24,17,17,17,17,17,17,17,17,17,17,27,177,17,17,187,187,17,27,251,251,177,27,187,187,177,17,187,187,17,27,27,177,177,17,17,17,17,17,17,17,17,17,17,17,17,17,31,241,17,17,255,255,17,17,255,255,17,17,31,241,17,17,17,17,17,17,17,17,17};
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
uint8_t notes[48]={
    0,0,0,154,178,0,122,200,0,7,225,0,154,11,1,53,
    101,1,52,23,2,81,162,2,106,202,2,231,33,3,26,132,
    3,160,185,3,105,46,4,126,177,4,161,68,5,211,148,5
};
uint8_t colors[32]={0,0,18,1,35,2,52,3,69,4,103,6,137,8,171,10,205,12,239,14,207,12,142,3,79,2,175,5,255,10,255,15};
uint8_t melody[16]={3,0,6,8,5,0,8,10,3,6,8,0,2,5,7,0};
const char floor0[806]="####################################.#....M....#..G#.........M.#.....##.#.#.#####.#.#.#.#.#.###.#.###K#.##.#G....#.#.#E#.....#.#...#.....#.##.#.###...#.#####...#.#.#.#######.##.#.#.#.#.......#H......#.#.....#.##.#.#.#.#######.#########.####..#M##.#...#...#...........H.G.#.....#.##.#######.###.#############.###.#.##.......#...#.#...#.........#...#.########.##..#.#.#.#M###.#####.###.##.....#.#...#...#.............#...##H..###...#########.#.###.#####.####.#...#.#...#.....#.#.#.#.#.....#.######.#.###.#.###.###.#.#.#.#.#M#.##.....#...#...#...#...#...#...#...##G#######.#.###M#.#.###.###.#.###.##.#...#...#...#.#...#...#...#.....##M#...#.#.###.#.#.#.#####.###.######.#.#.#...#...#.#...#...#.#...G...##.#.#.###.#####.#.#.#.#.#.#.#####.##...#...........#.....#.....#.....####################################";
const char floor1[806]="####################################...#...........#.....#.#.....#...####.#.#.###.###.#.###.#.#.....#.#.##.#.#.#.....#...#.#..H#...#.#.#.#E##.#.#.#...#.###.#.#G###.###.#.#.####...#.#...#...#.#.#.#...#...#.#K..##.###.#######.#.#.#.#####.#.#M#.#.##...#...#...#M#...#.........#.....####.##.##.#.#.#########.###.#####.##.......#.#...#.......#.......#...##.#####.#.#######.#####.#####...####.......#.#......G#......H..#...#.##.#######.#.###.###.#######.##.##.##...#.....#M....#...#.....#.#.....####.#.#.#.###.#.#.###.###.#.###.#.##.#...#.#.....#.....M...#.#.#...#.##.#####.###.#.#######.###.#.#.###.##.....#...#.#......G..#...#.#.#...##.#######.#####.#.#####.###.#.######...#...#...M..M#...#M..#..G#.....##.#.#.#.#######.#####.###.#######.##.#...#...H.........G.#...........####################################";
const char floor2[806]="####################################.#.#.............M...#.....#..G..##.#.#.#######.#####.###.#.#.#.###.##.#MH.......#.....#.#...#.#.#.....##.#####.#########.###.###.#.###.M.##.....#.#.......#.....#...#.....#.###.##.###.#####.#####.#.#####.###.##...#.....#...#.....#.G.#.......#.##.#.#.#####.#.#####.###.###.#####.##.#.......#.#.....#.......#.#.....##.###.#####.###.#####.###.#.#.######...#.......#...#....G#...#.G.#..E##.#.###.#####.#.#.#####.###.#.#.#.##.#...#...#...#...#.....#...#.....##.###.###.#.###H#.#.#####.#.#####.##.....#...#.#.#...#.......#.#...#.####.#.#.###.#.#.#.###.#####.#.#M#.##.#.#.#...#.#...#...#M........#.#.##.#.#.#.#.#.#.#####.###########..H##.#.#.#M#.#.#.#G............#...#.##.#.#...#.#.###.#.#########M#.###.##.........#..K..#.............#...####################################";
uint8_t world[N];
uint8_t level,hp,gems,key,state,px,py,beat,mi,prev,delay;
uint8_t ex[7],ey[7],eh[7];
uint8_t turns;
uint8_t bx[4],by[4],bd[4],active[4];
uint8_t facing,fire_delay,enemy_clock,bullet_clock,invul,kills;
uint8_t fx_left,theme_step,theme_clock,intro_tick,space_down,key_break,key_ext;
uint8_t btarget[4];
uint8_t shot_left, fanfare_step, fanfare_clock;
void address(uint16_t a) { (*(volatile uint8_t *)0xF104)=(uint8_t)a; (*(volatile uint8_t *)0xF105)=(uint8_t)(a>>8); }
void tile(uint8_t t) { VD=t; VD=0; }
uint8_t glyph(uint8_t c) { if(c>='A' && c<='Z') return (uint8_t)(32+c-'A'); if(c>='0' && c<='9') return (uint8_t)(58+c-'0'); return 0; }
void text_at(uint8_t x,uint8_t y,const char *s) { address((uint16_t)(MAP+((uint16_t)y<<7)+((uint16_t)x<<1))); while(*s) { tile(glyph((uint8_t)*s)); ++s; } }
void number(uint8_t x,uint8_t y,uint8_t n) { address((uint16_t)(MAP+((uint16_t)y<<7)+((uint16_t)x<<1))); tile((uint8_t)(58+n/10)); tile((uint8_t)(58+n%10)); }
void put(uint8_t x,uint8_t y,uint8_t t) { address((uint16_t)(MAP+((uint16_t)(y+4)<<7)+((uint16_t)(x+2)<<1))); tile(t); }
uint16_t pos(uint8_t x,uint8_t y) { return (uint16_t)y*35+x; }
uint8_t terrain(uint8_t x,uint8_t y) { uint8_t c=world[pos(x,y)]; if(c=='#') return 1; if(c=='E') return 2; if(c=='G') return 3; if(c=='K') return 4; if(c=='H') return 5; return 0; }
void cell(uint8_t x,uint8_t y) { uint8_t i; if(x==px && y==py) { put(x,y,6); return; } for(i=0;i<7;++i) if(eh[i] && ex[i]==x && ey[i]==y) { put(x,y,7); return; } for(i=0;i<4;++i) if(active[i] && bx[i]==x && by[i]==y) { put(x,y,8); return; } put(x,y,terrain(x,y)); }
void blank(void) { uint16_t i; VCTRL=0; address(MAP); for(i=0;i<1920;++i) tile(0); }
void load_art(void) { uint16_t i; uint8_t t,y,bits,k,packed; address(0x9600); for(i=0;i<288;++i) VD=art[i]; address(0x9A00); i=0; for(t=0;t<36;++t) { for(y=0;y<8;++y) { bits=0; if(y<7) bits=font_rows[i++]; bits=(uint8_t)(bits<<2); for(k=0;k<4;++k) { packed=0; if(bits&128) packed=0xF0; if(bits&64) packed=(uint8_t)(packed|15); VD=packed; bits=(uint8_t)(bits<<2); } } } }
void voice(uint8_t v,uint8_t volume,uint8_t pan,uint8_t ratio,uint8_t index) {
    AVOICE=v; (*(volatile uint8_t *)0xF214)=0; (*(volatile uint8_t *)0xF215)=volume; (*(volatile uint8_t *)0xF216)=pan;
    (*(volatile uint8_t *)0xF217)=ratio; (*(volatile uint8_t *)0xF218)=index; (*(volatile uint8_t *)0xF219)=160;
    (*(volatile uint8_t *)0xF21A)=0; (*(volatile uint8_t *)0xF21B)=12; (*(volatile uint8_t *)0xF21C)=30; (*(volatile uint8_t *)0xF21D)=4;
    (*(volatile uint8_t *)0xF21E)=255; (*(volatile uint8_t *)0xF21F)=1; (*(volatile uint8_t *)0xF220)=18; (*(volatile uint8_t *)0xF221)=120; (*(volatile uint8_t *)0xF222)=5;
}
void sound(uint8_t v,uint8_t note) {
    uint8_t n=(uint8_t)(note*3); AVOICE=v;
    if(!note) { (*(volatile uint8_t *)0xF213)=4; return; }
    (*(volatile uint8_t *)0xF210)=notes[n]; (*(volatile uint8_t *)0xF211)=notes[n+1]; (*(volatile uint8_t *)0xF212)=notes[n+2]; (*(volatile uint8_t *)0xF213)=3;
}

void gameplay_music(void) { if(beat) { --beat; return; } beat=13; sound(0,melody[mi]); if(!(mi&3)) sound(1,(uint8_t)(1+(mi>>2))); mi=(uint8_t)((mi+1)&15); }
// Dedicated effect voice: hard kill guarantees no lingering envelope.
void kill_voice(uint8_t v) { AVOICE=v; (*(volatile uint8_t *)0xF213)=8; }
void effect(uint8_t n) { kill_voice(2); sound(2,n); fx_left=6; }
// Dedicated projectile voice: descending FM chirp, separate from hit effects.
uint8_t shot_pitch[18]={0,0,9,0,0,6,0,0,4,0,128,2,0,128,1,0,192,0};
void shot_update(void) {
    uint8_t a;
    if(!shot_left) return;
    a=(uint8_t)((6-shot_left)*3);
    AVOICE=6;
    (*(volatile uint8_t *)0xF210)=shot_pitch[a];
    (*(volatile uint8_t *)0xF211)=shot_pitch[a+1];
    (*(volatile uint8_t *)0xF212)=shot_pitch[a+2];
    (*(volatile uint8_t *)0xF215)=(uint8_t)(shot_left*25);
    (*(volatile uint8_t *)0xF218)=(uint8_t)(shot_left*24);
    if(shot_left==6) (*(volatile uint8_t *)0xF213)=3;
    --shot_left;
}
void shot(void) { kill_voice(6); shot_left=6; shot_update(); }

void silence(void) { uint8_t v; for(v=0;v<8;++v) kill_voice(v); fx_left=0; shot_left=0; fanfare_step=0; fanfare_clock=0; beat=0; mi=0; theme_step=0; theme_clock=0; }
uint8_t theme_pitch[150]={0,0,0,77,89,0,157,94,0,61,100,0,51,106,0,131,112,0,52,119,0,75,126,0,205,133,0,194,141,0,48,150,0,30,159,0,148,168,0,154,178,0,57,189,0,122,200,0,101,212,0,7,225,0,104,238,0,149,252,0,154,11,1,132,27,1,96,44,1,60,62,1,40,81,1,53,101,1,114,122,1,243,144,1,203,168,1,13,194,1,208,220,1,42,249,1,52,23,2,8,55,2,191,88,2,120,124,2,81,162,2,106,202,2,229,244,2,231,33,3,150,81,3,26,132,3,160,185,3,85,242,3,105,46,4,15,110,4,126,177,4,240,248,4,161,68,5,211,148,5};
uint8_t theme_score[320]={34,0,37,39,41,39,37,34,30,0,34,35,37,35,34,30,34,37,42,0,41,37,34,0,32,34,37,41,39,37,32,0,39,41,42,46,44,42,41,39,35,39,44,0,42,39,35,0,34,38,41,46,44,41,38,34,39,0,34,30,27,0,0,0,3,0,15,0,3,0,15,0,0,0,11,0,0,0,11,0,6,0,18,0,6,0,18,0,1,0,13,0,1,0,13,0,3,0,15,0,3,0,15,0,8,0,20,0,8,0,20,0,0,0,10,0,0,0,10,0,3,0,15,0,3,0,15,0,15,18,22,18,15,18,22,18,11,15,18,15,11,15,18,15,18,22,25,22,18,22,25,22,13,17,20,17,13,17,20,17,15,18,22,18,15,18,22,18,20,23,27,23,20,23,27,23,10,14,17,14,10,14,17,14,15,18,22,18,15,18,22,18,18,0,0,0,22,0,0,0,15,0,0,0,18,0,0,0,22,0,0,0,25,0,0,0,17,0,0,0,20,0,0,0,18,0,0,0,22,0,0,0,23,0,0,0,27,0,0,0,14,0,0,0,17,0,0,0,18,0,0,0,22,0,0,0,22,0,0,0,27,0,0,0,18,0,0,0,23,0,0,0,25,0,0,0,30,0,0,0,20,0,0,0,25,0,0,0,22,0,0,0,27,0,0,0,27,0,0,0,32,0,0,0,17,0,0,0,22,0,0,0,22,0,0,0,27,0,0,0};
void theme_note(uint8_t v,uint8_t n) { uint16_t a; if(!n) { kill_voice(v); return; } a=(uint16_t)n*3; AVOICE=v; (*(volatile uint8_t *)0xF210)=theme_pitch[a]; (*(volatile uint8_t *)0xF211)=theme_pitch[a+1]; (*(volatile uint8_t *)0xF212)=theme_pitch[a+2]; (*(volatile uint8_t *)0xF213)=3; }
void theme_music(void) { if(theme_clock) { --theme_clock; return; } theme_clock=14; theme_note(0,theme_score[theme_step]); theme_note(1,theme_score[64+theme_step]); theme_note(3,theme_score[128+theme_step]); if(!(theme_step&3)) { theme_note(4,theme_score[192+theme_step]); theme_note(5,theme_score[256+theme_step]); } theme_step=(uint8_t)((theme_step+1)&63); }
// D-major victory fanfare: four parts, 12 steps, one-shot.
uint8_t fanfare[48]={34,38,41,46,41,46,48,46,46,0,0,0,22,22,29,34,29,34,36,34,34,0,0,0,15,0,22,0,17,0,22,0,15,0,0,0,26,29,34,38,34,38,41,38,38,0,0,0};
void setup(void);
void fanfare_music(void) {
    if(fanfare_clock) { --fanfare_clock; return; }
    if(fanfare_step==12) { silence(); setup(); state=1; return; }
    theme_note(0,fanfare[fanfare_step]);
    theme_note(1,fanfare[12+fanfare_step]);
    theme_note(3,fanfare[24+fanfare_step]);
    theme_note(4,fanfare[36+fanfare_step]);
    ++fanfare_step; fanfare_clock=8;
}
void music(void) { if(shot_left) shot_update(); else kill_voice(6); if(fx_left) { --fx_left; if(!fx_left) kill_voice(2); } if(state==0) theme_music(); else if(state==1) gameplay_music(); else if(state==4) fanfare_music(); }
// Scan set 2: space make 29, break F0 29. Also keep controller fire.
void keyboard(void) { uint16_t k; uint8_t i; for(i=0;i<8;++i) { k=ahn8_key(); if(k==65535) return; if(k==240) key_break=1; else if(k==224) key_ext=1; else { if(k==41 && !key_ext) space_down=(uint8_t)!key_break; key_break=0; key_ext=0; } } }
void intro_animation(void) { uint8_t x; ++intro_tick; if(intro_tick&7) return; x=(uint8_t)((intro_tick>>3)&15); address((uint16_t)(MAP+128*3+2*(12+x))); tile(3); address((uint16_t)(MAP+128*3+2*(12+((x+15)&15)))); tile(0); address((uint16_t)(MAP+128*22+2*(27-x))); tile(7); address((uint16_t)(MAP+128*22+2*(27-((x+15)&15)))); tile(0); }
void hud(void) { text_at(2,1,"DEPTH"); number(8,1,(uint8_t)(level+1)); text_at(12,1,"HP"); number(15,1,hp); text_at(20,1,"GEMS"); number(25,1,gems); text_at(30,1,"KEY"); number(34,1,key); }
void setup(void) { const char *s; uint16_t i; uint8_t x,y,n; s=floor0; if(level==1) s=floor1; if(level==2) s=floor2; n=0; for(i=0;i<N;++i) { world[i]=(uint8_t)s[i]; if(world[i]=='M') { ex[n]=(uint8_t)(i%35); ey[n]=(uint8_t)(i/35); eh[n]=2; ++n; world[i]='.'; } } px=1; py=1; key=0; turns=0; facing=128; fire_delay=0; enemy_clock=0; bullet_clock=0; invul=0; delay=0; for(n=0;n<4;++n) active[n]=0; blank(); for(y=0;y<H;++y) for(x=0;x<W;++x) cell(x,y); hud(); text_at(2,28,"ARROWS MOVE  SPACE FIRE"); VCTRL=5; }
void screen(uint8_t mode) { state=mode; silence(); intro_tick=0; blank(); if(mode==0) { text_at(13,5,"DUNGEON QUEST"); text_at(7,9,"THE THREE VAULTS OF ASH"); text_at(5,12,"FIND THE KEY ON EACH FLOOR"); text_at(5,14,"SPACE TO AUTO AIM AND FIRE"); text_at(5,16,"GEMS SCORE  POTIONS HEAL"); text_at(9,20,"PRESS ENTER TO START"); } else { if(mode==2) text_at(9,8,"THE VAULTS ARE CONQUERED"); else text_at(12,8,"LOST IN THE DARK"); text_at(12,12,"GEMS FOUND"); number(24,12,gems); text_at(9,18,"PRESS ENTER TO RETRY"); } VCTRL=5; }
uint8_t enemy_at(uint8_t x,uint8_t y) { uint8_t i; for(i=0;i<7;++i) if(eh[i] && ex[i]==x && ey[i]==y) return i; return 255; }
// Enemies advance on their own clock, even when the player is idle.
void hurt(void) { if(invul) return; invul=45; if(hp) --hp; effect(1); if(!hp) screen(3); else hud(); }
uint8_t enemy_step(uint8_t i,uint8_t d) {
    uint8_t x,y,ox,oy; ox=ex[i]; oy=ey[i]; x=ox; y=oy;
    if(d==16) --y; else if(d==32) ++y; else if(d==64) --x; else ++x;
    if(x==px && y==py) { hurt(); return 1; }
    if(world[pos(x,y)]!='.' || enemy_at(x,y)!=255) return 0;
    ex[i]=x; ey[i]=y; cell(ox,oy); cell(x,y); return 1;
}
void enemies(void) {
    uint8_t i,d,e; int dx,dy,ax,ay;
    ++turns;
    for(i=0;i<7;++i) {
        if(!eh[i]) continue;
        dx=(int)px-ex[i]; dy=(int)py-ey[i]; ax=dx; ay=dy;
        if(ax<0) ax=-ax; if(ay<0) ay=-ay;
        d=128; if(dx<0) d=64; e=32; if(dy<0) e=16;
        if(ax+ay<=9) {
            if(ax>=ay) { if(ax && enemy_step(i,d)) { if(state!=1) return; continue; } if(ay && enemy_step(i,e)) { if(state!=1) return; continue; } }
            else { if(ay && enemy_step(i,e)) { if(state!=1) return; continue; } if(ax && enemy_step(i,d)) { if(state!=1) return; continue; } }
        }
        d=(uint8_t)((turns+i)&3); if(d==0) e=16; else if(d==1) e=32; else if(d==2) e=64; else e=128;
        enemy_step(i,e); if(state!=1) return;
    }
}
// Prefer an unobstructed cardinal or diagonal shot; otherwise nearest enemy.
uint8_t aim(void) { uint8_t i,best,visible,x,y; int dx,dy,ax,ay,sx,sy,d,score,bestscore; best=255; bestscore=32767; for(i=0;i<7;++i) { if(!eh[i]) continue; dx=(int)ex[i]-px; dy=(int)ey[i]-py; ax=dx; ay=dy; if(ax<0) ax=-ax; if(ay<0) ay=-ay; d=ax+ay; visible=0; if(!ax || !ay || ax==ay) { sx=0; sy=0; if(dx>0) sx=1; if(dx<0) sx=-1; if(dy>0) sy=1; if(dy<0) sy=-1; x=px; y=py; visible=1; while(x!=ex[i] || y!=ey[i]) { x=(uint8_t)(x+sx); y=(uint8_t)(y+sy); if(world[pos(x,y)]=='#' || world[pos(x,y)]=='E') { visible=0; break; } } } score=d; if(!visible) score+=100; if(score<bestscore) { bestscore=score; best=i; } } return best; }
void shoot(void) { uint8_t i; if(fire_delay) return; for(i=0;i<4;++i) if(!active[i]) { bx[i]=px; by[i]=py; bd[i]=facing; btarget[i]=aim(); active[i]=1; fire_delay=10; shot(); return; } }
void bullets(void) {
    uint8_t i,x,y,ox,oy,j,t;
    for(i=0;i<4;++i) {
        if(!active[i]) continue;
        ox=bx[i]; oy=by[i]; x=ox; y=oy; j=enemy_at(x,y); if(j!=255) { active[i]=0; --eh[j]; if(!eh[j]) ++kills; effect(6); cell(x,y); continue; }
        t=btarget[i]; if(t!=255 && eh[t]) { if(ex[t]>x) ++x; else if(ex[t]<x) --x; if(ey[t]>y) ++y; else if(ey[t]<y) --y; } else { if(bd[i]==16) --y; else if(bd[i]==32) ++y; else if(bd[i]==64) --x; else ++x; }
        if(x>=W || y>=H) { active[i]=0; cell(ox,oy); continue; }
        if(x!=ox && y!=oy && (world[pos(x,oy)]=='#' || world[pos(ox,y)]=='#')) { active[i]=0; cell(ox,oy); continue; }
        active[i]=0; cell(ox,oy);
        if(world[pos(x,y)]=='#' || world[pos(x,y)]=='E') continue;
        j=enemy_at(x,y); if(j!=255) { --eh[j]; if(!eh[j]) ++kills; effect(6); cell(x,y); continue; }
        bx[i]=x; by[i]=y; active[i]=1; cell(x,y);
    }
}
void move(uint8_t dir) {
    uint8_t x,y,c,ox,oy; uint16_t a; x=px; y=py;
    if(dir&16) { --y; facing=16; } else if(dir&32) { ++y; facing=32; } else if(dir&64) { --x; facing=64; } else if(dir&128) { ++x; facing=128; } else return;
    a=pos(x,y); c=world[a]; if(c=='#') return;
    if(enemy_at(x,y)!=255) { hurt(); return; }
    if(c=='E') { if(!key) return; if(level==2) { screen(2); return; } ++level; silence(); state=4; blank(); text_at(12,9,"VAULT CLEARED"); text_at(11,14,"ENTERING DEPTH"); number(27,14,(uint8_t)(level+1)); VCTRL=5; return; }
    ox=px; oy=py; px=x; py=y;
    if(c=='K') { key=1; effect(15); } if(c=='G') { ++gems; effect(12); } if(c=='H') { hp+=3; if(hp>12) hp=12; effect(10); }
    world[a]='.'; cell(ox,oy); cell(x,y); if(c!='.') hud();
}
int main(void) { uint8_t pad,high,start,dir; uint16_t i; VCTRL=0; (*(volatile uint8_t *)0xF107)=1; (*(volatile uint8_t *)0xF108)=0; (*(volatile uint8_t *)0xF109)=0; address(0xF600); for(i=0;i<512;++i) VD=0; load_art(); (*(volatile uint8_t *)0xF110)=0; (*(volatile uint8_t *)0xF111)=0; for(i=0;i<32;++i) (*(volatile uint8_t *)0xF112)=colors[i]; (*(volatile uint8_t *)0xF200)=1; (*(volatile uint8_t *)0xF201)=180; voice(0,100,92,16,30); voice(1,90,172,32,45); voice(2,155,128,48,65); voice(3,65,55,32,28); voice(4,55,185,16,12); voice(5,48,220,16,18); voice(6,150,128,48,144); screen(0); while(1) { while(VSTAT&1) {} while(!(VSTAT&1)) {} music(); keyboard(); if(state==0) intro_animation(); pad=(*(volatile uint8_t *)0xF410); high=(*(volatile uint8_t *)0xF411); if(pad&4) { silence(); (*(volatile uint8_t *)0xF200)=0; return 0; } start=(uint8_t)(pad&8); dir=(uint8_t)(pad&240); if(state!=1) { if(state!=4 && start && !(prev&8)) { silence(); level=0; hp=12; gems=0; kills=0; state=1; setup(); } } else { if(delay) --delay; if(dir && (!delay || dir!=(prev&240))) { delay=6; move(dir); } if(state==1) { if(invul) --invul; if(fire_delay) --fire_delay; if(space_down||(pad&1)||(high&1)) shoot(); if(++bullet_clock>=2) { bullet_clock=0; bullets(); } if(++enemy_clock>=18-level*3) { enemy_clock=0; enemies(); } } } prev=pad; } return 0; }
