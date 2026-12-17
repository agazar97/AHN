#include <ahn8_fs.h>
/* Conservative FAT32 mutation profile: generated AHN-8 disk, one-sector root,
   two mirrored FATs, allocation in first 4096 clusters; no LFN mutations.
   Directory changes are published last on create, first on deletion.
   The volume is not journaled; never silently repair an inconsistent FAT. */
static uint8_t blockbuf[512],directory[512],oldname[11],newname[11];
static uint16_t slot,free_slot,associated_lfn;
static uint16_t rd(uint16_t lba,uint8_t *p){return ahn8_sd_read(lba,0,p);}
static uint16_t wr(uint16_t lba,uint8_t *p){return ahn8_sd_write(lba,0,p);}
static uint16_t w(const uint8_t *p,uint16_t i){return (uint16_t)p[i]|((uint16_t)p[i+1]<<8);}
static void sw(uint8_t *p,uint16_t i,uint16_t v){p[i]=(uint8_t)v;p[i+1]=(uint8_t)(v>>8);}
static uint16_t fat_lba(uint16_t cl){return 96+(cl>>7);}
static uint16_t fat_offset(uint16_t cl){return (cl&127)<<2;}
/* 0 free, 1 end of chain, 2 other. Read both copies and reject disagreement. */
static uint16_t fat_kind(uint16_t cl,uint16_t *kind)
{
    uint16_t p,l,h,r,at;
    at=fat_lba(cl);p=fat_offset(cl);
    r=rd(at,blockbuf);if(r)return r;
    l=w(blockbuf,p);h=w(blockbuf,p+2)&0x0FFF;
    r=rd(at+513,blockbuf);if(r)return r;
    if(l!=w(blockbuf,p)||h!=(w(blockbuf,p+2)&0x0FFF))return AHN8_FS_CHAIN;
    *kind=2;if(!l&&!h)*kind=0;
    if(h==0x0FFF&&l>=0xFFF8)*kind=1;
    return 0;
}
static uint16_t fat_set(uint16_t cl,uint16_t used)
{
    uint16_t p,at,r,j;
    at=fat_lba(cl);p=fat_offset(cl);
    for(j=0;j<2;j++)
    {
        r=rd(at+j*513,blockbuf);if(r)return r;
        sw(blockbuf,p,used?0xFFFF:0);
        sw(blockbuf,p+2,(w(blockbuf,p+2)&0xF000)|(used?0x0FFF:0));
        r=wr(at+j*513,blockbuf);if(r)return r;
    }
    return 0;
}
/* Standard FSInfo unknown free/next values; preserve all other bytes. */
static uint16_t unknown_counts(void)
{
    uint16_t at,r,i;
    for(at=65;at<=71;at=at+6)
    {
        r=rd(at,blockbuf);if(r)return r;
        if(w(blockbuf,0)!=0x5252||w(blockbuf,2)!=0x4161||
           w(blockbuf,484)!=0x7272||w(blockbuf,486)!=0x6141||
           w(blockbuf,508)!=0||w(blockbuf,510)!=0xAA55)return AHN8_FS_FORMAT;
        for(i=488;i<496;i++)blockbuf[i]=0xFF;
        r=wr(at,blockbuf);if(r)return r;
    }
    return 0;
}
static uint16_t profile(void)
{
    uint16_t r,k;
    r=ahn8_fs_mount();if(r)return r;
    ahn8_fs_close();
    r=rd(0,blockbuf);if(r)return r;
    if(w(blockbuf,454)!=64||w(blockbuf,456)!=0||
       w(blockbuf,458)!=1058||w(blockbuf,460)!=1)return AHN8_FS_WRITE_PROFILE;
    r=rd(64,blockbuf);if(r)return r;
    if(blockbuf[13]!=1||w(blockbuf,14)!=32||blockbuf[16]!=2||
       w(blockbuf,32)!=1058||w(blockbuf,34)!=1||
       w(blockbuf,36)!=513||w(blockbuf,38)!=0||
       w(blockbuf,44)!=2||w(blockbuf,46)!=0||
       w(blockbuf,48)!=1||w(blockbuf,50)!=6)return AHN8_FS_WRITE_PROFILE;
    r=fat_kind(2,&k);if(r)return r;
    if(k!=1)return AHN8_FS_WRITE_PROFILE;
    return rd(1122,directory);
}
static uint16_t name83(const char *s,uint8_t *out)
{
    uint16_t i,n=0,ext=0,dot=0;uint8_t c;
    for(i=0;i<11;i++)out[i]=32;
    while(*s)
    {
        c=(uint8_t)*s;s++;
        if(c=='.'){if(dot||!n)return AHN8_FS_FORMAT;dot=1;continue;}
        if(c>=97&&c<=122)c=c-32;
        if(!((c>=65&&c<=90)||(c>=48&&c<=57)||c==95||c==45))return AHN8_FS_FORMAT;
        if(dot){if(ext==3)return AHN8_FS_FORMAT;out[8+ext]=c;ext++;}
        else{if(n==8)return AHN8_FS_FORMAT;out[n]=c;n++;}
    }
    if(!n||(dot&&!ext))return AHN8_FS_FORMAT;
    return 0;
}
/* Scan live SFNs and remember whether any LFN immediately precedes the match. */
static void find(const uint8_t *name)
{
    uint16_t p,i,lfn=0;
    slot=512;free_slot=512;associated_lfn=0;
    for(p=0;p<512;p=p+32)
    {
        if(!directory[p]){if(free_slot==512&&!lfn)free_slot=p;break;}
        if(directory[p]==0xE5){if(free_slot==512&&!lfn)free_slot=p;lfn=0;continue;}
        if(directory[p+11]==0x0F){lfn=1;continue;}
        for(i=0;i<11;i++)if(directory[p+i]!=name[i])break;
        if(i==11){slot=p;associated_lfn=lfn;return;}
        lfn=0;
    }
}
static uint16_t writable_entry(void)
{
    if(slot==512)return AHN8_FS_NOT_FOUND;
    if(associated_lfn||(directory[slot+11]&0x1F))return AHN8_FS_WRITE_PROFILE;
    return 0;
}
static uint16_t alloc(uint16_t *cl)
{
    uint16_t i,p,r,k,j;
    /* Scan one FAT sector at a time; verify chosen cluster in both mirrors. */
    for(i=0;i<32;i++)
    {
        r=rd(96+i,blockbuf);if(r)return r;
        p=i?0:12;
        for(;p<512;p=p+4)
        {
            if(!w(blockbuf,p)&&!(w(blockbuf,p+2)&0x0FFF))
            {
                j=i*128+(p>>2);r=fat_kind(j,&k);if(r)return r;
                if(k){return AHN8_FS_CHAIN;}
                *cl=j;return 0;
            }
        }
    }
    return AHN8_FS_NO_SPACE;
}
uint16_t ahn8_fs_create(const char *name,const uint8_t *data,uint16_t size)
{
    uint16_t r,p,i,cl=0,was_end;
    if(size>512)return AHN8_FS_LIMIT;
    r=name83(name,newname);if(r)return r;
    r=profile();if(r)return r;find(newname);
    if(slot!=512)return AHN8_FS_EXISTS;
    p=free_slot;if(p==512)return AHN8_FS_NO_SPACE;
    was_end=!directory[p];
    if(size){r=alloc(&cl);if(r)return r;}
    r=unknown_counts();if(r)return r;
    if(size)
    {
        for(i=0;i<512;i++)blockbuf[i]=i<size?data[i]:0;
        r=wr(1122+cl-2,blockbuf);if(r)return r;
        r=fat_set(cl,1);if(r)return r;
    }
    for(i=0;i<32;i++)directory[p+i]=0;
    for(i=0;i<11;i++)directory[p+i]=newname[i];
    directory[p+11]=0x20;
    sw(directory,p+16,0x5D91);sw(directory,p+18,0x5D91);sw(directory,p+24,0x5D91);
    sw(directory,p+26,cl);sw(directory,p+28,size);
    if(was_end&&p<480)directory[p+32]=0;
    return wr(1122,directory);
}
uint16_t ahn8_fs_rename(const char *from,const char *to)
{
    uint16_t r,p,i;
    r=name83(from,oldname);if(r)return r;
    r=name83(to,newname);if(r)return r;
    r=profile();if(r)return r;find(oldname);
    r=writable_entry();if(r)return r;p=slot;
    find(newname);if(slot!=512)return AHN8_FS_EXISTS;
    for(i=0;i<11;i++)directory[p+i]=newname[i];
    return wr(1122,directory);
}
uint16_t ahn8_fs_remove(const char *name)
{
    uint16_t r,cl,size,p,k;
    r=name83(name,oldname);if(r)return r;
    r=profile();if(r)return r;find(oldname);
    r=writable_entry();if(r)return r;p=slot;
    size=w(directory,p+28);cl=w(directory,p+26);
    if(w(directory,p+30)||w(directory,p+20)||size>512||
       (!size&&cl)||(size&&(cl<3||cl>=4096)))return AHN8_FS_WRITE_PROFILE;
    if(cl){r=fat_kind(cl,&k);if(r)return r;if(k!=1)return AHN8_FS_CHAIN;}
    r=unknown_counts();if(r)return r;
    directory[p]=0xE5;r=wr(1122,directory);if(r)return r;
    if(cl)return fat_set(cl,0);
    return 0;
}
