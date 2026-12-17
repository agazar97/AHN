#include <ahn8.h>
/* An actual bootable C application using BIOS 1.0 and native C HAL.
   Compile with: ahn8 build --boot examples/bios-dashboard.c -o stage.bin
   Then: ahn8 pack-boot stage.bin -o demo.img */
static uint8_t sector[512];
static const uint8_t ship[32]={
    0,0x01,0x10,0,0,0x12,0x21,0,0x01,0x22,0x22,0x10,0x12,0x21,0x12,0x21,
    0x11,0x11,0x11,0x11,0x10,0x01,0x10,0x01,0,0x10,0x01,0,0,0x20,0x02,0
};
static void hex_at(uint16_t x,uint16_t y,uint16_t value)
{
    char output[5];uint16_t i,digit;
    for(i=0;i<4;i++){digit=(value>>12)&15;output[i]=(char)(digit<10?48+digit:55+digit);value=value<<4;}
    output[4]=0;ahn8_text_write(x,y,1,output);
}
int main(void)
{
    uint16_t banks,old,st,pad,previous=0,key,frame=0,x=156,y=172,gpio=0;
    uint8_t saved;
    (*(volatile uint8_t *)0x8000)=5;
    ahn8_text_reset();
    ahn8_text_write(3,2,1,"A H N - 8   /   B I O S");
    ahn8_text_write(3,4,0,"NATIVE C SDK 1.0  /  M8C.2");
    ahn8_text_write(3,5,1,"----------------------------------");
    ahn8_text_write(3,7,0,"BIOS ABI     HEX");
    hex_at(22,7,ahn8_bios_version());
    banks=ahn8_bank_count();
    ahn8_text_write(3,8,0,"EXPANSION");
    if(banks==128) ahn8_text_write(22,8,1,"512 KIB");
    else ahn8_text_write(22,8,1,"1 MIB");
    old=ahn8_bank_current();st=ahn8_bank_select(banks-1);
    saved=*(volatile uint8_t *)0xE000;
    *(volatile uint8_t *)0xE000=0x5A;
    if(st==0 && *(volatile uint8_t *)0xE000==0x5A) ahn8_text_write(3,9,1,"BANK SELECT / READBACK OK");
    else ahn8_text_write(3,9,2,"BANK TEST FAILED");
    *(volatile uint8_t *)0xE000=saved;ahn8_bank_select(old);
    st=ahn8_sd_read(1,0,sector);
    if(st==0 && sector[0]==65 && sector[1]==56 && sector[2]==66 && sector[3]==49)
        ahn8_text_write(3,11,1,"SD READ / HEADER OK");
    else ahn8_text_write(3,11,2,"SD READ FAILED");
    ahn8_text_write(3,12,0,"SECTOR COUNT HEX");
    hex_at(22,12,ahn8_sd_capacity(0));
    ahn8_text_write(3,14,0,"UPTIME HEX");
    ahn8_text_write(3,15,0,"PAD STATE HEX");
    ahn8_text_write(3,16,0,"KEY SCAN HEX");
    ahn8_text_write(3,17,0,"GPIO OUT HEX");
    ahn8_text_write(3,24,1,"ARROWS MOVE  /  Z TONE + GPIO");
    ahn8_text_write(3,25,0,"ENTER OR START TO REBOOT");
    ahn8_text_write(3,27,1,"C APPLICATION ONLINE");
    ahn8_gpio_config(15,0);
    hex_at(22,14,ahn8_millis());hex_at(22,15,ahn8_pad(0));
    ahn8_text_write(22,16,1,"----");hex_at(22,17,0);
    ahn8_palette_set(3*16+1,0x5FD);
    ahn8_palette_set(3*16+2,0xF85);
    ahn8_vram_write(0x9600+128*32,ship,32);
    ahn8_sprite_set(0,x,y,128+3*512,1);
    ahn8_video_mode(AHN8_VIDEO_TILE_SPRITES);
    ahn8_tone(0,0x58BF,2,64);ahn8_delay_ms(90);
    ahn8_tone(0,0xD4FF,2,64);ahn8_delay_ms(90);
    ahn8_tone(0,0x83C0,3,64);ahn8_delay_ms(140);ahn8_audio_stop();
    (*(volatile uint8_t *)0x8000)=6;
    while(ahn8_pad(0)&AHN8_PAD_START) {}
    for(;;)
    {
        ahn8_wait_vblank();
        pad=ahn8_pad(0);
        if(pad&AHN8_PAD_START)ahn8_reboot();
        if((pad&AHN8_PAD_LEFT)&&x>24)x=x-2;
        if((pad&AHN8_PAD_RIGHT)&&x<288)x=x+2;
        if((pad&AHN8_PAD_UP)&&y>152)y=y-2;
        if((pad&AHN8_PAD_DOWN)&&y<181)y=y+2;
        ahn8_sprite_set(0,x,y,128+3*512,1);
        if((pad&AHN8_PAD_A)&&!(previous&AHN8_PAD_A))
        {
            gpio=(gpio+1)&15;ahn8_gpio_write((uint8_t)gpio);
            ahn8_tone(0,0x58BF,2,80);
        }
        if(!(pad&AHN8_PAD_A)&&(previous&AHN8_PAD_A))ahn8_note_off(0);
        previous=pad;
        key=ahn8_key();
        if(key!=AHN8_EMPTY)hex_at(22,16,key);
        frame=frame+1;
        if((frame&3)==0)
        {
            hex_at(22,14,ahn8_millis());
            hex_at(22,15,pad);
            hex_at(22,17,gpio);
        }
    }
}
