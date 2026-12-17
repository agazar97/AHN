#include <ahn8_fs.h>
static uint8_t chunk[512];
static uint16_t hword(uint16_t p){return (uint16_t)chunk[p]|((uint16_t)chunk[p+1]<<8);}
/* Private assembly helper: copy into selected bank and CRC the RAM readback. */
uint16_t ahn8_stage_crc(const uint8_t *src,volatile uint8_t *dst,uint16_t n,uint16_t crc);
uint16_t ahn8_exec(const Ahn8FsEntry *entry)
{
    uint16_t size,crc,expected,actual,r,n,done=0,previous,bank;
    if(ahn8_bios_version()<0x101)return AHN8_FS_EXEC;
    if(entry->size_high||entry->size_low<17||entry->size_low>0x7010)return AHN8_FS_EXEC;
    r=ahn8_fs_open(entry);if(r)return r;
    r=ahn8_fs_read(chunk,16,&actual);
    if(r||actual!=16){ahn8_fs_close();return r?r:AHN8_FS_EXEC;}
    if(chunk[0]!=65||chunk[1]!=56||chunk[2]!=88||chunk[3]!=49||chunk[4]!=1||chunk[5]!=1||chunk[6]>1||chunk[7]||hword(10)!=0x1000||hword(14))
    {ahn8_fs_close();return AHN8_FS_EXEC;}
    size=hword(8);expected=hword(12);
    if(!size||size>0x7000||entry->size_low!=size+16){ahn8_fs_close();return AHN8_FS_EXEC;}
    previous=ahn8_bank_current();crc=0xFFFF;
    while(done<size)
    {
        n=size-done;if(n>512)n=512;
        r=ahn8_fs_read(chunk,n,&actual);
        if(r||actual!=n){ahn8_bank_select(previous);ahn8_fs_close();return r?r:AHN8_FS_CHAIN;}
        bank=done>>12;
        r=ahn8_bank_select(bank);if(r){ahn8_bank_select(previous);ahn8_fs_close();return r;}
        crc=ahn8_stage_crc(chunk,(volatile uint8_t *)(0xE000+(done&0xFFF)),n,crc);
        done=done+n;
    }
    ahn8_bank_select(previous);ahn8_fs_close();
    if(crc!=expected)return AHN8_FS_CRC;
    return ahn8_launch_staged(size,expected);
}
