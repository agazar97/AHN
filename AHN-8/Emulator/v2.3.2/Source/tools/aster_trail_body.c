
// All gameplay, graphics and sound execute as compiled AHN-8 guest code.
#define VCTRL (*(volatile uint8_t *)0xF100)
#define VSTAT (*(volatile uint8_t *)0xF101)
#define VD (*(volatile uint8_t *)0xF106)
#define AVOICE (*(volatile uint8_t *)0xF202)
#define MAP 0xD600
#define SPR 0xF600
#define FLOOR 208
uint8_t state,level,lives,crystals,collected,grounded,invulnerable,walk,face;
uint8_t tick,previous_jump,previous_start,beat,music_index;
int px,py,vy,camera,enemy1,enemy2,dir1,dir2;
uint8_t pit1[3]={18,15,20};
uint8_t pit2[3]={40,35,39};
uint8_t platform1[3]={10,9,10};
uint8_t platform2[3]={29,25,29};
uint8_t gem_column[5]={8,12,27,31,51};
uint8_t gem_y[5]={194,164,194,164,194};

void address(uint16_t a) { (*(volatile uint8_t *)0xF104)=(uint8_t)a; (*(volatile uint8_t *)0xF105)=(uint8_t)(a>>8); }
void tile(uint8_t t) { VD=t; VD=0; }
uint8_t glyph(uint8_t c) {
    if(c>='A' && c<='Z') return (uint8_t)(32+c-'A');
    if(c>='0' && c<='9') return (uint8_t)(58+c-'0');
    return 0;
}
void text_at(uint8_t x,uint8_t y,const char *s) {
    address((uint16_t)(MAP+((uint16_t)y<<7)+((uint16_t)x<<1)));
    while(*s) { tile(glyph((uint8_t)*s)); ++s; }
}
void sprite(uint8_t slot,int x,int y,uint8_t pat,uint8_t ctrl,uint8_t flip) {
    address((uint16_t)(SPR+((uint16_t)slot<<3)));
    VD=(uint8_t)x; VD=(uint8_t)((uint16_t)x>>8);
    VD=(uint8_t)y; VD=(uint8_t)((uint16_t)y>>8);
    VD=pat; VD=flip; VD=ctrl; VD=0;
}
void clear_sprites(void) {
    uint16_t i; address(SPR);
    for(i=0;i<512;++i) VD=0;
}
void load_art(void) {
    uint16_t i; uint8_t t,y,bits,k,packed;
    address(0x9600);
    for(i=0;i<640;++i) VD=art[i];
    address(0x9A00);
    i=0;
    for(t=0;t<36;++t) {
        for(y=0;y<8;++y) {
            bits=0; if(y<7) bits=font_rows[i++];
            bits=(uint8_t)(bits<<2);
            for(k=0;k<4;++k) {
                packed=0;
                if(bits&128) packed=0xF0;
                if(bits&64) packed=(uint8_t)(packed|15);
                VD=packed; bits=(uint8_t)(bits<<2);
            }
        }
    }
}
void load_palette(void) {
    uint8_t i,j; (*(volatile uint8_t *)0xF110)=0; (*(volatile uint8_t *)0xF111)=0;
    j=(uint8_t)(level<<5);
    for(i=0;i<32;++i) (*(volatile uint8_t *)0xF112)=palettes[j+i];
}
uint8_t hole(uint8_t x) {
    if(x>=pit1[level] && x<pit1[level]+4) return 1;
    if(x>=pit2[level] && x<pit2[level]+4) return 1;
    return 0;
}
uint8_t ledge(uint8_t x) {
    if(x>=platform1[level] && x<platform1[level]+7) return 1;
    if(x>=platform2[level] && x<platform2[level]+7) return 1;
    return 0;
}
void draw_world(void) {
    uint8_t y,x,t;
    VCTRL=0; (*(volatile uint8_t *)0xF108)=0; (*(volatile uint8_t *)0xF109)=0;
    load_palette();
    address(MAP);
    for(y=0;y<30;++y) {
        for(x=0;x<64;++x) {
            t=0;
            if(y<13 && ((x+y*5)&15)==3) t=1;
            if(y<12 && ((x+y*3)&31)==19) t=7;
            if(y==14 && (x&7)==3) t=2;
            if(y==15 && (x&7)>=2 && (x&7)<=4) t=6;
            if(y>=16 && y<26) t=6;
            if(y==22 && ledge(x)) t=5;
            if(y>=26 && !hole(x)) {
                t=4; if(y==26) t=3;
            }
            tile(t);
        }
    }
    VCTRL=5;
}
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
void music(void) {
    if(beat) { --beat; return; }
    beat=9;
    sound(0,melody[music_index]);
    if(!(music_index&1)) sound(1,bass[music_index>>1]);
    music_index=(uint8_t)((music_index+1)&31);
}
void respawn(void) {
    px=24; py=192; vy=0; camera=0; grounded=1; invulnerable=60;
}
void setup_level(void) {
    collected=0; crystals=0; respawn();
    enemy1=232; enemy2=416; dir1=1; dir2=-1;
    draw_world(); clear_sprites();
}
void title(void) {
    state=0; level=0; draw_world(); clear_sprites();
    text_at(14,7,"ASTER TRAIL");
    text_at(12,10,"ENERGY CRYSTALS");
    text_at(9,12,"ARROWS MOVE  Z JUMP");
    text_at(8,14,"COLLECT THREE PER STAGE");
    text_at(12,17,"PRESS ENTER");
    sprite(0,152,144,8,3,0);
}
void start_game(void) {
    level=0; lives=3; state=1; setup_level();
}
void end_game(uint8_t won) {
    state=won?2:3; (*(volatile uint8_t *)0xF108)=0; (*(volatile uint8_t *)0xF109)=0;
    clear_sprites(); draw_world();
    if(won) text_at(10,9,"SIGNAL RESTORED");
    else text_at(15,9,"SUIT LOST");
    text_at(10,13,"PRESS ENTER TO RETRY");
}
void hurt(void) {
    if(!lives) return;
    --lives; sound(2,HIT_NOTE);
    if(!lives) { end_game(0); return; }
    respawn();
}
int distance(int a,int b) { if(a>b) return a-b; return b-a; }
void update(uint8_t pad,uint8_t jump) {
    int oldbottom,newbottom,center;
    uint8_t col,i,mask; int gx,gy;
    if(invulnerable) --invulnerable;
    if(pad&64) { if(px>2) px-=3; else px=0; face=32; ++walk; }
    if(pad&128) { if(px<493) px+=3; face=0; ++walk; }
    if(jump && !previous_jump && grounded) { vy=-10; grounded=0; sound(2,JUMP_NOTE); }
    previous_jump=jump;
    oldbottom=py+16; py+=vy; newbottom=py+16;
    center=px+8; col=(uint8_t)(center>>3);
    grounded=0;
    if(vy>=0) {
        if(oldbottom<=176 && newbottom>=176 && ledge(col)) {
            py=160; vy=0; grounded=1;
        } else if(oldbottom<=FLOOR && newbottom>=FLOOR && !hole(col)) {
            py=192; vy=0; grounded=1;
        }
    }
    if(!grounded && vy<9) ++vy;
    if(py>239) { hurt(); return; }
    enemy1+=dir1; enemy2+=dir2;
    if(enemy1>=253) dir1=-1;
    if(enemy1<=226) dir1=1;
    if(enemy2>=434) dir2=-1;
    if(enemy2<=410) dir2=1;
    if(!invulnerable && py>181 && (distance(px+5,enemy1)<10 || distance(px+5,enemy2)<10)) { hurt(); return; }
    mask=1;
    for(i=0;i<5;++i) {
        gx=(int)gem_column[i]<<3; gy=gem_y[i];
        if(!(mask&collected) && distance(px+4,gx)<12 && distance(py+4,gy)<12) {
            collected|=mask; ++crystals; sound(2,GEM_NOTE);
        }
        mask=(uint8_t)(mask<<1);
    }
    if(px>=480 && crystals>=3) {
        if(level==2) { end_game(1); return; }
        ++level; setup_level(); return;
    }
    camera=px-144; if(camera<0) camera=0; if(camera>192) camera=192;
}
void render(void) {
    uint8_t i,mask,pat,show;
    int gx;
    (*(volatile uint8_t *)0xF108)=(uint8_t)camera; (*(volatile uint8_t *)0xF109)=(uint8_t)((uint16_t)camera>>8);
    pat=8; if(walk&8) pat=12;
    show=3; if(invulnerable && (tick&4)) show=0;
    sprite(0,px-camera,py,pat,show,face);
    sprite(1,enemy1-camera,200,16,1,0);
    sprite(2,enemy2-camera,200,16,1,0);
    mask=1;
    for(i=0;i<5;++i) {
        gx=(int)gem_column[i]<<3;
        show=1; if(mask&collected) show=0;
        sprite((uint8_t)(3+i),gx-camera,gem_y[i],17,show,0);
        mask=(uint8_t)(mask<<1);
    }
    show=1; if(crystals<3 && (tick&8)) show=0;
    sprite(8,496-camera,194,18,show,0);
    sprite(9,8,8,glyph('L'),1,0);
    sprite(10,16,8,(uint8_t)(59+level),1,0);
    sprite(11,52,8,17,1,0);
    sprite(12,62,8,(uint8_t)(58+crystals),1,0);
    sprite(13,100,8,19,1,0);
    sprite(14,110,8,(uint8_t)(58+lives),1,0);
}
int main(void) {
    uint8_t pad,high,jump,start;
    (*(volatile uint8_t *)0xF100)=0; (*(volatile uint8_t *)0xF107)=1; load_art();
    (*(volatile uint8_t *)0xF200)=1; (*(volatile uint8_t *)0xF201)=230;
    voice(0,190,92,16,35); voice(1,128,172,32,55); voice(2,185,128,48,65);
    title();
    while(1) {
        while(VSTAT&1) {}
        while(!(VSTAT&1)) {}
        ++tick; music();
        pad=(*(volatile uint8_t *)0xF410); high=(*(volatile uint8_t *)0xF411);
        jump=(uint8_t)((pad&17)||(high&1)); start=(uint8_t)(pad&8);
        if(state==1) {
            update(pad,jump);
            if(state==1) render();
        } else if(start && !previous_start) start_game();
        previous_start=start;
    }
    return 0;
}
