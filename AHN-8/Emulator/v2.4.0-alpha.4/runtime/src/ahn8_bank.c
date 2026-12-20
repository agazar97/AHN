#include <ahn8_bank.h>
void ahn8_fs_copy(const uint8_t *src,uint8_t *dst,uint16_t n);
static uint16_t allowed(uint16_t bank,uint16_t offset,uint16_t count)
{
    if(bank<16||(bank>=112&&bank<144)||bank>=ahn8_bank_count())return 0;
    return offset<=4096&&count<=4096-offset;
}
uint16_t ahn8_bank_read(uint16_t bank,uint16_t offset,uint8_t *dst,uint16_t count)
{
    uint16_t previous,r,p=(uint16_t)dst;
    if(!allowed(bank,offset,count)||p<0x8010||p>=0xE000||count>0xE000-p)return AHN8_INVALID;
    if(!count)return 0;
    previous=ahn8_bank_current();r=ahn8_bank_select(bank);if(r)return r;
    ahn8_fs_copy((const uint8_t *)(0xE000+offset),dst,count);
    return ahn8_bank_select(previous);
}
uint16_t ahn8_bank_write(uint16_t bank,uint16_t offset,const uint8_t *src,uint16_t count)
{
    uint16_t previous,r,p=(uint16_t)src;
    if(!allowed(bank,offset,count)||p<0x1000||p>=0xE000||count>0xE000-p)return AHN8_INVALID;
    if(!count)return 0;
    previous=ahn8_bank_current();r=ahn8_bank_select(bank);if(r)return r;
    ahn8_fs_copy(src,(uint8_t *)(0xE000+offset),count);
    return ahn8_bank_select(previous);
}
uint16_t ahn8_bank_fill(uint16_t bank,uint16_t offset,uint8_t value,uint16_t count)
{
    uint16_t previous,r,i;volatile uint8_t *dst;
    if(!allowed(bank,offset,count))return AHN8_INVALID;
    if(!count)return 0;
    previous=ahn8_bank_current();r=ahn8_bank_select(bank);if(r)return r;
    dst=(volatile uint8_t *)(0xE000+offset);
    for(i=0;i<count;i++)dst[i]=value;
    return ahn8_bank_select(previous);
}
