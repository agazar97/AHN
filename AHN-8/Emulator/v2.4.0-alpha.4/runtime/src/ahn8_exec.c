#include <ahn8_fs.h>
static uint8_t chunk[512];
static uint16_t hword(uint16_t p){return (uint16_t)chunk[p]|((uint16_t)chunk[p+1]<<8);}
uint16_t ahn8_stage_crc(const uint8_t *src,volatile uint8_t *dst,uint16_t n,uint16_t crc);
static uint16_t exact(uint16_t n)
{
    uint16_t actual,r=ahn8_fs_read(chunk,n,&actual);
    if(r)return r;
    if(actual!=n)return AHN8_FS_CHAIN;
    return 0;
}
/* Shared staging path, each bank begins at E000, no copy crosses a bank. */
static uint16_t stage(uint16_t size,uint16_t bank,uint16_t expected)
{
    uint16_t done=0,crc=0xFFFF,r,n;
    while(done<size)
    {
        n=size-done;if(n>512)n=512;
        r=exact(n);if(r)return r;
        if(!(done&0xFFF)){r=ahn8_bank_select(bank+(done>>12));if(r)return r;}
        crc=ahn8_stage_crc(chunk,(volatile uint8_t *)(0xE000+(done&0xFFF)),n,crc);
        done=done+n;
    }
    if(crc!=expected)return AHN8_FS_CRC;
    return 0;
}
static uint16_t load(const Ahn8FsEntry *entry,uint16_t *size,uint16_t *expected)
{
    uint16_t r,count=0,index;
    uint32_t total;
    r=exact(16);if(r)return r;
    if(chunk[0]!=65||chunk[1]!=56||chunk[2]!=88||chunk[5]!=1||hword(10)!=0x1000||hword(14))
        return AHN8_FS_EXEC;
    if(chunk[3]==49&&chunk[4]==1&&chunk[6]<=1&&!chunk[7])count=0;
    else if(chunk[3]==50&&chunk[4]==2&&chunk[6]==3&&chunk[7]>=1&&chunk[7]<=32&&ahn8_bios_version()>=0x103)
    {
        count=chunk[7];
        if(ahn8_bank_count()<112+count)return AHN8_FS_EXEC;
    }
    else return AHN8_FS_EXEC;
    *size=hword(8);*expected=hword(12);
    total=(uint32_t)*size+16+(uint32_t)count*4098;
    if(!*size||*size>0x7000||entry->size_low!=(uint16_t)total||entry->size_high!=(uint16_t)(total>>16))return AHN8_FS_EXEC;
    r=stage(*size,0,*expected);if(r)return r;
    for(index=0;index<count;index++)
    {
        r=exact(2);if(r)return r;
        r=stage(4096,112+index,hword(0));if(r)return r;
    }
    return 0;
}
uint16_t ahn8_exec(const Ahn8FsEntry *entry)
{
    uint16_t size,expected,r,previous;
    if(ahn8_bios_version()<0x101)return AHN8_FS_EXEC;
    if(entry->size_high>2||(!entry->size_high&&entry->size_low<17))return AHN8_FS_EXEC;
    r=ahn8_fs_open(entry);if(r)return r;
    previous=ahn8_bank_current();r=load(entry,&size,&expected);
    ahn8_bank_select(previous);ahn8_fs_close();
    if(r)return r;
    return ahn8_launch_staged(size,expected);
}
