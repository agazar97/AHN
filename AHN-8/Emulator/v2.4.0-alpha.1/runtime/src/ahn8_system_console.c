#include <ahn8_system_console.h>

#define VRAML (*(volatile uint8_t*)0xF104)
#define VRAMH (*(volatile uint8_t*)0xF105)
#define VRAMD (*(volatile uint8_t*)0xF106)
#define VRAMI (*(volatile uint8_t*)0xF107)
static uint16_t x,y,color;
static uint8_t ready;
static void address(uint16_t a){VRAMI=1;VRAML=(uint8_t)a;VRAMH=(uint8_t)(a>>8);}
void ahn8_sys_clear(void)
{
    ahn8_text_reset();
    x=0;y=0;color=0;ready=1;
}
static void init(void){if(!ready)ahn8_sys_clear();}
static void cell(uint16_t cx,uint16_t cy,uint8_t c)
{
    address(0xD600+(cy<<7)+(cx<<1));VRAMD=c;VRAMD=(uint8_t)(color<<1);
}
static void newline(void)
{
    uint16_t row,i;
    uint8_t line[80];
    x=0;
    if(y<29){y++;return;}
    /* Copy cells including attributes, no persistent shadow RAM. */
    for(row=0;row<29;row++)
    {
        address(0xD600+((row+1)<<7));for(i=0;i<80;i++)line[i]=VRAMD;
        address(0xD600+(row<<7));for(i=0;i<80;i++)VRAMD=line[i];
    }
    address(0xD600+(29<<7));for(i=0;i<40;i++){VRAMD=32;VRAMD=(uint8_t)(color<<1);}
}
void ahn8_sys_put(uint8_t c)
{
    init();
    if(c==10){newline();return;}
    if(c==13){x=0;return;}
    if(c==8){ahn8_sys_backspace();return;}
    if(c==9){do{ahn8_sys_put(32);}while(x&3);return;}
    if(c<32||c==127)c=63;
    cell(x,y,c);x++;if(x==40)newline();
}
void ahn8_sys_print(const char *text){while(*text){ahn8_sys_put((uint8_t)*text);text++;}}
void ahn8_sys_println(const char *text){ahn8_sys_print(text);ahn8_sys_put(10);}
void ahn8_sys_hex(uint16_t v)
{
    uint16_t i,d;for(i=0;i<4;i++){d=(v>>12)&15;ahn8_sys_put((uint8_t)(d<10?48+d:55+d));v=v<<4;}
}
void ahn8_sys_print_uint(uint16_t v)
{
    char digits[5];uint16_t i=0;
    do{digits[i++]=(char)(48+v%10);v=v/10;}while(v);
    while(i)ahn8_sys_put((uint8_t)digits[--i]);
}
void ahn8_sys_print_int(int16_t v)
{
    if(v<0){ahn8_sys_put('-');ahn8_sys_print_uint((uint16_t)(0-(uint16_t)v));}
    else ahn8_sys_print_uint((uint16_t)v);
}
void ahn8_sys_backspace(void)
{
    init();if(!x){if(!y)return;y--;x=40;}x--;cell(x,y,32);
}
uint16_t ahn8_sys_set_cursor(uint16_t col,uint16_t row)
{init();if(col>=40||row>=30)return AHN8_INVALID;x=col;y=row;return 0;}
void ahn8_sys_get_cursor(uint16_t *col,uint16_t *row){init();*col=x;*row=y;}
uint16_t ahn8_sys_set_color(uint16_t palette){init();if(palette>2)return AHN8_INVALID;color=palette;return 0;}
