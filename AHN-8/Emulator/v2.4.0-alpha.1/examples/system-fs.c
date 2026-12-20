/* Compact reader for native system utilities, generated FAT32 profile only.
   Public SDK retains its general 32-bit FAT32 reader. */
#include <ahn8_fs.h>
static uint8_t b[512];
static uint16_t cluster,offset,remaining,mode,limit,cached;
static uint16_t word(uint16_t p){return (uint16_t)b[p]|((uint16_t)b[p+1]<<8);}
static uint16_t block(uint16_t lba)
{
    uint16_t r;if(cached==lba)return 0;
    cached=0xFFFF;r=ahn8_sd_read(lba,0,b);if(!r)cached=lba;return r;
}
uint16_t ahn8_fs_mount(void)
{
    uint16_t r;mode=0;cached=0xFFFF;
    r=ahn8_sd_init();if(r)return r;
    r=block(0);if(r)return r;
    if(word(510)!=0xAA55||b[450]!=12||word(454)!=64||word(456)||word(458)!=1058||word(460)!=1)return AHN8_FS_FORMAT;
    r=block(64);if(r)return r;
    if(word(510)!=0xAA55||word(11)!=512||b[13]!=1||word(14)!=32||b[16]!=2||word(32)!=1058||word(34)!=1||word(36)!=513||word(38)||word(40)&128||word(44)!=2||word(46))return AHN8_FS_FORMAT;
    return 0;
}
static uint16_t cursor(uint16_t c,uint16_t m)
{
    if(c<2||c>=4096)return AHN8_FS_WRITE_PROFILE;
    cluster=c;offset=0;mode=m;limit=4095;return 0;
}
uint16_t ahn8_fs_root(void){return cursor(2,1);}
uint16_t ahn8_fs_enter(const Ahn8FsEntry *e)
{
    if(!(e->attributes&16)||e->cluster_high)return AHN8_FS_FORMAT;
    return cursor(e->cluster_low,1);
}
static uint16_t sector(void)
{
    uint16_t r,p,n,h;
    if(offset==512)
    {
        if(!limit)return AHN8_FS_LIMIT;limit--;
        r=block(96+(cluster>>7));if(r)return r;
        p=(cluster&127)<<2;n=word(p);h=word(p+2)&4095;
        if(h==4095&&n>=65528)return AHN8_FS_END;
        if(h||n<2||n>=4096||n==cluster)return AHN8_FS_CHAIN;
        cluster=n;offset=0;
    }
    return block(1120+cluster);
}
uint16_t ahn8_fs_next(Ahn8FsEntry *e)
{
    uint16_t r,p,i,n,a,c;
    if(mode!=1)return AHN8_FS_STATE;
    for(;;)
    {
        r=sector();if(r)return r;p=offset;offset+=32;
        c=b[p];a=b[p+11];if(!c)return AHN8_FS_END;
        if(c==229||c==46||(a&8))continue;
        n=0;for(i=0;i<8&&b[p+i]!=32;i++)e->name[n++]=(char)b[p+i];
        if(b[p+8]!=32){e->name[n++]='.';for(i=8;i<11&&b[p+i]!=32;i++)e->name[n++]=(char)b[p+i];}
        e->name[n]=0;e->attributes=(uint8_t)a;
        e->cluster_low=word(p+26);e->cluster_high=word(p+20)&4095;
        e->size_low=word(p+28);e->size_high=word(p+30);return 0;
    }
}
uint16_t ahn8_fs_open(const Ahn8FsEntry *e)
{
    if(e->attributes&24||e->size_high||e->cluster_high)return AHN8_FS_LIMIT;
    remaining=e->size_low;if(!remaining){mode=2;return 0;}
    return cursor(e->cluster_low,2);
}
uint16_t ahn8_fs_read(uint8_t *dst,uint16_t count,uint16_t *actual)
{
    uint16_t r,n,i;
    *actual=0;if(mode!=2)return AHN8_FS_STATE;
    if(count>remaining)count=remaining;
    if(!count)return AHN8_FS_END;
    while(count)
    {
        r=sector();if(r)return r==AHN8_FS_END?AHN8_FS_CHAIN:r;
        n=512-offset;if(n>count)n=count;
        for(i=0;i<n;i++)dst[i]=b[offset+i];
        dst+=n;offset+=n;*actual+=n;remaining-=n;count-=n;
    }
    return 0;
}
void ahn8_fs_close(void){mode=0;cached=0xFFFF;}
