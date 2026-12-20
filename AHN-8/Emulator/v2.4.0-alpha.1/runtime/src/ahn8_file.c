#include <ahn8_file.h>
#include <string.h>
#include <ctype.h>
void ahn8_fs_copy(const uint8_t *src,uint8_t *dst,uint16_t n);
static Ahn8FsEntry entry;
static uint16_t mode,last,len;
static uint32_t pos;
static char filename[13];
uint16_t ahn8_fs_replace_banked(const char *name,uint16_t size);
#define WRITE_LIMIT 16384U
static uint16_t find(const char *path)
{
    char part[13];uint16_t n,r;
    if(*path=='/')path++;
    r=ahn8_fs_root();if(r)return r;
    for(;;)
    {
        n=0;while(*path&&*path!='/'){if(n>=12)return AHN8_INVALID;part[n++]=(char)toupper(*path++);}
        if(!n)return AHN8_INVALID;part[n]=0;
        do{r=ahn8_fs_next(&entry);if(r)return r==AHN8_FS_END?AHN8_FS_NOT_FOUND:r;}while(strcmp(part,entry.name));
        if(!*path)return 0;
        path++;r=ahn8_fs_enter(&entry);if(r)return r;
    }
}
uint16_t ahn8_file_open(const char *path,uint16_t kind)
{
    uint16_t n;
    if(mode){last=AHN8_BUSY;return 0;}
    last=AHN8_INVALID;if(kind>1||!*path)return 0;
    last=ahn8_fs_mount();if(last)return 0;
    pos=0;len=0;
    if(kind==0)
    {
        last=find(path);if(last)return 0;
        last=ahn8_fs_open(&entry);if(last)return 0;mode=1;
    }
    else
    {
        n=0;while(*path){if(n==12||*path=='/'){last=AHN8_INVALID;return 0;}filename[n++]=(char)toupper(*path++);}filename[n]=0;
        mode=2;
    }
    return 1;
}
uint16_t ahn8_file_read(uint16_t h,uint8_t *buffer,uint16_t count,uint16_t *actual)
{
    *actual=0;if(h!=1||mode!=1)return last=AHN8_FS_STATE;
    last=ahn8_fs_read(buffer,count,actual);pos=pos+*actual;return last;
}
uint16_t ahn8_file_write(uint16_t h,const uint8_t *buffer,uint16_t count)
{
    uint16_t end,previous,at,part,bank,within,r;
    uint8_t scratch[128];volatile uint8_t *dest;
    if(h!=1||mode!=2)return last=AHN8_FS_STATE;
    if(pos>WRITE_LIMIT||count>WRITE_LIMIT-(uint16_t)pos)return last=AHN8_FS_LIMIT;
    end=(uint16_t)pos+count;at=(uint16_t)pos;previous=ahn8_bank_current();
    while(count)
    {
        bank=8+(at>>12);within=at&4095;
        part=4096-within;if(part>128)part=128;if(part>count)part=count;
        ahn8_fs_copy(buffer,scratch,part);
        r=ahn8_bank_select(bank);if(r)return last=r;
        dest=(volatile uint8_t*)(0xE000+within);ahn8_fs_copy(scratch,(uint8_t*)dest,part);
        r=ahn8_bank_select(previous);if(r)return last=r;
        buffer+=part;at+=part;count-=part;
    }
    pos=end;if(end>len)len=end;return last=0;
}
uint16_t ahn8_file_seek(uint16_t h,uint32_t at)
{
    uint8_t scratch[128];uint16_t n,actual,r;
    uint32_t size;
    if(h!=1||!mode)return last=AHN8_FS_STATE;
    if(mode==2){if(at>len)return last=AHN8_INVALID;pos=at;return last=0;}
    size=((uint32_t)entry.size_high<<16)|entry.size_low;
    if(at>size)return last=AHN8_INVALID;
    ahn8_fs_close();r=ahn8_fs_open(&entry);if(r)return last=r;pos=0;
    while(pos<at){n=at-pos>128?128:(uint16_t)(at-pos);r=ahn8_fs_read(scratch,n,&actual);pos=pos+actual;if(r||actual!=n)return last=r?r:AHN8_FS_CHAIN;}
    return last=0;
}
uint32_t ahn8_file_tell(uint16_t h){return h==1&&mode?pos:0;}
uint16_t ahn8_file_close(uint16_t h)
{
    if(h!=1||!mode)return last=AHN8_FS_STATE;
    if(mode==2){last=ahn8_fs_replace_banked(filename,len);}
    else{ahn8_fs_close();last=0;}
    mode=0;return last;
}
uint16_t ahn8_file_error(void){return last;}
