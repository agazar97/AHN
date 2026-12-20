#include <ahn8_console_legacy.h>
static char lines[29][41];
static uint16_t x,y,shift,release,extended,caps,pause_bytes;
static const uint8_t normal[128]={
0,0,0,0,0,0,0,0,0,0,0,0,0,0,96,0,
0,0,0,0,0,113,49,0,0,0,122,115,97,119,50,0,
0,99,120,100,101,52,51,0,0,32,118,102,116,114,53,0,
0,110,98,104,103,121,54,0,0,0,109,106,117,55,56,0,
0,44,107,105,111,48,57,0,0,46,47,108,59,112,45,0,
0,0,39,0,91,61,0,0,0,0,0,93,0,92,0,0,
0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
};
static const uint8_t upper[128]={
0,0,0,0,0,0,0,0,0,0,0,0,0,0,126,0,
0,0,0,0,0,81,33,0,0,0,90,83,65,87,64,0,
0,67,88,68,69,36,35,0,0,32,86,70,84,82,37,0,
0,78,66,72,71,89,94,0,0,0,77,74,85,38,42,0,
0,60,75,73,79,41,40,0,0,62,63,76,58,80,95,0,
0,0,34,0,123,43,0,0,0,0,0,125,0,124,0,0,
0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
};
static void blank(uint16_t row)
{
    uint16_t i;for(i=0;i<40;i++)lines[row][i]=32;lines[row][40]=0;
}
void ahn8_console_clear(void)
{
    uint16_t i;ahn8_text_reset();
    ahn8_text_write(0,0,1," AHN-8  /  NATIVE SYSTEM SHELL 1.0    ");
    for(i=0;i<29;i++)blank(i);
    x=0;y=0;
}
static void newline(void)
{
    uint16_t i,j;x=0;
    if(y<28){y++;return;}
    for(i=0;i<28;i++)for(j=0;j<40;j++)lines[i][j]=lines[i+1][j];
    blank(28);
    for(i=0;i<29;i++)ahn8_text_write(0,i+1,0,lines[i]);
}
void ahn8_console_put(uint8_t c)
{
    char one[2];
    if(c==10){newline();return;}
    if(c==13)return;
    if(c<32||c>126)c=63;
    lines[y][x]=(char)c;one[0]=(char)c;one[1]=0;
    ahn8_text_write(x,y+1,0,one);
    x++;if(x==40)newline();
}
void ahn8_console_print(const char *text){while(*text){ahn8_console_put((uint8_t)*text);text++;}}
void ahn8_console_hex(uint16_t v)
{
    uint16_t i,d;for(i=0;i<4;i++){d=(v>>12)&15;ahn8_console_put((uint8_t)(d<10?48+d:55+d));v=v<<4;}
}
void ahn8_console_backspace(void)
{
    if(!x){if(!y)return;y--;x=40;}
    x--;lines[y][x]=32;ahn8_text_write(x,y+1,0," ");
}
uint16_t ahn8_console_key(void)
{
    uint16_t c,v;
    for(;;)
    {
        c=ahn8_key();if(c==AHN8_EMPTY)return 0;
        if(pause_bytes){pause_bytes--;continue;}
        if(c==0xE1){pause_bytes=7;release=0;extended=0;continue;}
        if(c==0xE0){extended=1;continue;}
        if(c==0xF0){release=1;continue;}
        if(extended)
        {
            extended=0;if(release){release=0;continue;}
            if(c==0x6B)return AHN8_KEY_LEFT;if(c==0x74)return AHN8_KEY_RIGHT;
            if(c==0x75)return AHN8_KEY_UP;if(c==0x72)return AHN8_KEY_DOWN;
            if(c==0x6C)return AHN8_KEY_HOME;if(c==0x69)return AHN8_KEY_END;
            if(c==0x71)return AHN8_KEY_DELETE;if(c==0x5A)return 10;
            continue;
        }
        if(c==0x12||c==0x59)
        {
            v=c==0x12?1:2;if(release)shift=shift&~v;else shift=shift|v;
            release=0;continue;
        }
        if(release){release=0;continue;}
        if(c==0x58){caps=!caps;continue;}
        if(c==0x06)return AHN8_KEY_F2;
        if(c==0x5A)return 10;
        if(c==0x66)return 8;
        if(c==0x76)return 27;
        if(c>=128)continue;
        v=normal[c];
        if(v>=97&&v<=122){if((shift!=0)!=caps)v=upper[c];}
        else if(shift)v=upper[c];
        if(v)return v;
    }
}
