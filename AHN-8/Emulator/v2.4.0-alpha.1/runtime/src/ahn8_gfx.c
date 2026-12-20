#include <ahn8_gfx.h>
void ahn8_font_load(void);
#define LO (*(volatile uint8_t*)0xF104)
#define HI (*(volatile uint8_t*)0xF105)
#define DATA (*(volatile uint8_t*)0xF106)
#define INC (*(volatile uint8_t*)0xF107)
static void address(uint16_t p){INC=0;LO=(uint8_t)p;HI=(uint8_t)(p>>8);}
static void pixel(uint16_t x,uint16_t y,uint8_t c){uint8_t b;address(y*160+(x>>1));b=DATA;if(x&1)b=(b&0xF0)|c;else b=(b&15)|(c<<4);DATA=b;}
uint16_t ahn8_gfx_pixel(uint16_t x,uint16_t y,uint8_t color){if(x>=320||y>=240||color>15)return AHN8_INVALID;pixel(x,y,color);return 0;}
uint16_t ahn8_gfx_line(uint16_t x0,uint16_t y0,uint16_t x1,uint16_t y1,uint8_t color)
{
    int16_t x,y,dx,dy,sx,sy,err,e;
    if(x0>=320||x1>=320||y0>=240||y1>=240||color>15)return AHN8_INVALID;
    x=x0;y=y0;dx=x0<x1?x1-x0:x0-x1;dy=y0<y1?y0-y1:y1-y0;sx=x0<x1?1:-1;sy=y0<y1?1:-1;err=dx+dy;
    for(;;){pixel(x,y,color);if(x==x1&&y==y1)break;e=err*2;if(e>=dy){err+=dy;x+=sx;}if(e<=dx){err+=dx;y+=sy;}}
    return 0;
}
static uint16_t valid(uint16_t x,uint16_t y,uint16_t w,uint16_t h){return x<320&&y<240&&w&&h&&w<=320-x&&h<=240-y;}
uint16_t ahn8_gfx_rect(uint16_t x,uint16_t y,uint16_t w,uint16_t h,uint8_t c)
{
    if(!valid(x,y,w,h)||c>15)return AHN8_INVALID;
    ahn8_gfx_line(x,y,x+w-1,y,c);ahn8_gfx_line(x,y+h-1,x+w-1,y+h-1,c);
    ahn8_gfx_line(x,y,x,y+h-1,c);ahn8_gfx_line(x+w-1,y,x+w-1,y+h-1,c);return 0;
}
uint16_t ahn8_gfx_fill_rect(uint16_t x,uint16_t y,uint16_t w,uint16_t h,uint8_t c)
{
    uint16_t i,j;if(!valid(x,y,w,h)||c>15)return AHN8_INVALID;
    for(j=0;j<h;j++)for(i=0;i<w;i++)pixel(x+i,y+j,c);return 0;
}
uint16_t ahn8_gfx_circle(uint16_t x,uint16_t y,uint16_t r,uint8_t c)
{
    int16_t a,b,d;
    if(x>=320||y>=240||r>x||r>y||r>=320-x||r>=240-y||c>15)return AHN8_INVALID;
    a=r;b=0;d=1-a;
    while(a>=b)
    {
        pixel(x+a,y+b,c);pixel(x+b,y+a,c);pixel(x-b,y+a,c);pixel(x-a,y+b,c);
        pixel(x-a,y-b,c);pixel(x-b,y-a,c);pixel(x+b,y-a,c);pixel(x+a,y-b,c);
        b++;if(d<0)d+=2*b+1;else{a--;d+=2*(b-a)+1;}
    }
    return 0;
}
uint16_t ahn8_gfx_blit(uint16_t x,uint16_t y,uint16_t w,uint16_t h,const uint8_t *p)
{
    uint16_t i,j;if(!valid(x,y,w,h)||h>8192/w)return AHN8_INVALID;
    for(j=0;j<h;j++)for(i=0;i<w;i++)pixel(x+i,y+j,*p++&15);return 0;
}
void ahn8_gfx_load_font(void){ahn8_font_load();}
uint16_t ahn8_gfx_text(uint16_t x,uint16_t y,const char *text,uint8_t color)
{
    uint16_t row,col,k,base;uint8_t b,character;
    if(y>232||x>312||color>15)return AHN8_INVALID;
    while(*text&&x<=312)
    {
        character=(uint8_t)*text++;base=0x9600+((uint16_t)character<<5);
        for(row=0;row<8;row++)for(k=0;k<4;k++)
        {
            address(base+row*4+k);b=DATA;col=k*2;
            if(b&0xF0)pixel(x+col,y+row,color);if(b&15)pixel(x+col+1,y+row,color);
        }
        x+=8;
    }
    return 0;
}
