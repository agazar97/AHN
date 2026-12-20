#include <ahn8.h>
/* Native C code, no emulator callbacks. These APIs own the corresponding
   MMIO selector/pointer until they return. Call only from foreground. */
#define VCTRL (*(volatile uint8_t *)0xF100)
#define VADDRL (*(volatile uint8_t *)0xF104)
#define VADDRH (*(volatile uint8_t *)0xF105)
#define VDATA (*(volatile uint8_t *)0xF106)
#define VINC (*(volatile uint8_t *)0xF107)
static void vaddr(uint16_t addr)
{
    VINC=1; VADDRL=(uint8_t)addr; VADDRH=(uint8_t)(addr>>8);
}
static void vword(uint16_t value)
{
    VDATA=(uint8_t)value; VDATA=(uint8_t)(value>>8);
}
uint16_t ahn8_video_mode(uint16_t mode)
{
    if(mode>7) return AHN8_INVALID;
    VCTRL=(uint8_t)mode; return AHN8_OK;
}
uint16_t ahn8_vram_write(uint16_t address,const uint8_t *data,uint16_t count)
{
    uint16_t i;
    if(count && (uint16_t)(count-1)>(uint16_t)(0xFFFF-address)) return AHN8_INVALID;
    vaddr(address);
    for(i=0;i<count;++i) VDATA=data[i];
    return AHN8_OK;
}
uint16_t ahn8_vram_read(uint16_t address,uint8_t *data,uint16_t count)
{
    uint16_t i;
    if(count && (uint16_t)(count-1)>(uint16_t)(0xFFFF-address)) return AHN8_INVALID;
    vaddr(address);
    for(i=0;i<count;++i) data[i]=VDATA;
    return AHN8_OK;
}
uint16_t ahn8_palette_set(uint16_t index,uint16_t rgb444)
{
    if(index>255 || rgb444>0xFFF) return AHN8_INVALID;
    index=index<<1;
    (*(volatile uint8_t *)0xF110)=(uint8_t)index;
    (*(volatile uint8_t *)0xF111)=(uint8_t)(index>>8);
    (*(volatile uint8_t *)0xF112)=(uint8_t)rgb444;
    (*(volatile uint8_t *)0xF112)=(uint8_t)(rgb444>>8);
    return AHN8_OK;
}
uint16_t ahn8_tile_set(uint16_t x,uint16_t y,uint16_t entry)
{
    if(x>=64 || y>=64) return AHN8_INVALID;
    vaddr(0xD600+(y<<7)+(x<<1));
    vword(entry);return AHN8_OK;
}
uint16_t ahn8_sprite_set(uint16_t index,int16_t x,int16_t y,uint16_t entry,uint16_t control)
{
    if(index>=64 || control>3) return AHN8_INVALID;
    vaddr(0xF600+(index<<3)); vword((uint16_t)x);vword((uint16_t)y);
    vword(entry);VDATA=(uint8_t)control;VDATA=0;
    return AHN8_OK;
}
uint16_t ahn8_scroll(uint16_t x,uint16_t y)
{
    if(x>=512 || y>=512) return AHN8_INVALID;
    (*(volatile uint8_t *)0xF108)=(uint8_t)x;
    (*(volatile uint8_t *)0xF109)=(uint8_t)(x>>8);
    (*(volatile uint8_t *)0xF10A)=(uint8_t)y;
    (*(volatile uint8_t *)0xF10B)=(uint8_t)(y>>8);
    return AHN8_OK;
}
uint16_t ahn8_delay_ms(uint16_t ms)
{
    uint16_t start;
    if(ms>32767) return AHN8_INVALID;
    start=ahn8_millis();
    while((uint16_t)(ahn8_millis()-start)<ms) {}
    return AHN8_OK;
}
uint16_t ahn8_wait_vblank(void)
{
    uint16_t start=ahn8_millis();
    while((*(volatile uint8_t *)0xF101)&1)
        if((uint16_t)(ahn8_millis()-start)>=100) return AHN8_POLL_TIMEOUT;
    while(!((*(volatile uint8_t *)0xF101)&1))
        if((uint16_t)(ahn8_millis()-start)>=100) return AHN8_POLL_TIMEOUT;
    return AHN8_OK;
}
uint16_t ahn8_tone(uint16_t voice,uint16_t pitch_low,uint16_t pitch_high,uint16_t volume)
{
    if(voice>=8 || pitch_high>0x7F || volume>255) return AHN8_INVALID;
    (*(volatile uint8_t *)0xF202)=(uint8_t)voice;
    (*(volatile uint8_t *)0xF213)=8;
    (*(volatile uint8_t *)0xF200)=1;
    (*(volatile uint8_t *)0xF201)=255;
    (*(volatile uint8_t *)0xF210)=(uint8_t)pitch_low;
    (*(volatile uint8_t *)0xF211)=(uint8_t)(pitch_low>>8);
    (*(volatile uint8_t *)0xF212)=(uint8_t)pitch_high;
    (*(volatile uint8_t *)0xF214)=0;
    (*(volatile uint8_t *)0xF215)=(uint8_t)volume;
    (*(volatile uint8_t *)0xF216)=128;
    (*(volatile uint8_t *)0xF217)=16;
    (*(volatile uint8_t *)0xF218)=0;
    (*(volatile uint8_t *)0xF219)=0;
    (*(volatile uint8_t *)0xF21A)=0;
    (*(volatile uint8_t *)0xF21B)=0;
    (*(volatile uint8_t *)0xF21C)=0;
    (*(volatile uint8_t *)0xF21D)=0;
    (*(volatile uint8_t *)0xF21E)=255;
    (*(volatile uint8_t *)0xF21F)=1;
    (*(volatile uint8_t *)0xF220)=0;
    (*(volatile uint8_t *)0xF221)=255;
    (*(volatile uint8_t *)0xF222)=2;
    (*(volatile uint8_t *)0xF213)=3;
    return AHN8_OK;
}
uint16_t ahn8_note_off(uint16_t voice)
{
    if(voice>=8) return AHN8_INVALID;
    (*(volatile uint8_t *)0xF202)=(uint8_t)voice;
    (*(volatile uint8_t *)0xF213)=4;
    return AHN8_OK;
}
void ahn8_gpio_config(uint8_t direction,uint8_t output)
{
    (*(volatile uint8_t *)0xF801)=output;
    (*(volatile uint8_t *)0xF802)=direction;
}
uint8_t ahn8_gpio_read(void){return *(volatile uint8_t *)0xF800;}
void ahn8_gpio_write(uint8_t output){(*(volatile uint8_t *)0xF801)=output;}

// BIOS 1.3 IRQ management. Caller owns the static table and masks IRQs
// before editing or installing it. A zero entry leaves that source unhandled.
uint16_t ahn8_irq_install(uint16_t *table)
{
    uint16_t address=(uint16_t)table, i, handler;
    if(ahn8_bios_version()<0x0103) return AHN8_INVALID;
    if((*(volatile uint16_t *)0xF382)!=0) return AHN8_BUSY;
    if(address!=0)
    {
        if(address<0x8010 || address>0x9FF0) return AHN8_INVALID;
        for(i=0;i<8;++i)
        {
            handler=table[i];
            if(handler!=0 && (handler<0x1000 || handler>=0x8000)) return AHN8_INVALID;
        }
    }
    (*(volatile uint16_t *)0x800E)=address;
    return AHN8_OK;
}
uint16_t ahn8_irq_mask(uint16_t mask)
{
    if(mask>255) return AHN8_INVALID;
    (*(volatile uint8_t *)0xF383)=0;
    (*(volatile uint8_t *)0xF382)=(uint8_t)mask;
    return AHN8_OK;
}
uint16_t ahn8_irq_get_mask(void)
{
    return (*(volatile uint16_t *)0xF382);
}
