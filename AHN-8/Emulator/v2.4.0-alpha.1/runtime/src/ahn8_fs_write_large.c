/* Generated extended bank-staged writer, 16 KiB, scratch banks 8..11. */
#include <ahn8_fs.h>
void ahn8_fs_copy(const uint8_t *src,uint8_t *dst,uint16_t n);
/* Conservative FAT32 mutation profile: generated AHN-8 disk, bounded root chain,
   two mirrored FATs, allocation in first 4096 clusters; no LFN mutations.
   Directory changes are published last on create, first on deletion.
   The volume is not journaled; never silently repair an inconsistent FAT. */
static uint8_t blockbuf[512],directory[512],oldname[11],newname[11];
static uint16_t parent=2;
static uint16_t slot,free_slot,associated_lfn,dir_cluster,free_cluster,tail,dir_count;
static uint16_t newchain[32],oldchain[32],oldcount;
static uint16_t rd(uint16_t lba,uint8_t *p){return ahn8_sd_read(lba,0,p);}
static uint16_t wr(uint16_t lba,uint8_t *p){return ahn8_sd_write(lba,0,p);}
static uint16_t w(const uint8_t *p,uint16_t i){return (uint16_t)p[i]|((uint16_t)p[i+1]<<8);}
static void sw(uint8_t *p,uint16_t i,uint16_t v){p[i]=(uint8_t)v;p[i+1]=(uint8_t)(v>>8);}
static uint16_t fat_lba(uint16_t cl){return 96+(cl>>7);}
static uint16_t fat_offset(uint16_t cl){return (cl&127)<<2;}
/* 0 free, FFFF EOC, otherwise next cluster in the writable pool. */
static uint16_t fat_get(uint16_t cl,uint16_t *value)
{
    uint16_t p,l,h,r,at;
    if(cl<2||cl>=4096)return AHN8_FS_WRITE_PROFILE;
    at=fat_lba(cl);p=fat_offset(cl);
    r=rd(at,blockbuf);if(r)return r;
    l=w(blockbuf,p);h=w(blockbuf,p+2)&0x0FFF;
    r=rd(at+513,blockbuf);if(r)return r;
    if(l!=w(blockbuf,p)||h!=(w(blockbuf,p+2)&0x0FFF))return AHN8_FS_CHAIN;
    if(h==0x0FFF&&l>=0xFFF8){*value=0xFFFF;return 0;}
    if(h||(l&&(l<2||l>=4096)))return AHN8_FS_WRITE_PROFILE;
    *value=l;return 0;
}
static uint16_t fat_set(uint16_t cl,uint16_t next)
{
    uint16_t p,at,r,j;
    at=fat_lba(cl);p=fat_offset(cl);
    for(j=0;j<2;j++)
    {
        r=rd(at+j*513,blockbuf);if(r)return r;
        sw(blockbuf,p,next);
        sw(blockbuf,p+2,(w(blockbuf,p+2)&0xF000)|(next==0xFFFF?0x0FFF:0));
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
    uint16_t r;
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
    if(parent!=2)
    {
        if(parent<3||parent>=4096)return AHN8_FS_WRITE_PROFILE;
        r=rd(1120+parent,blockbuf);if(r)return r;
        if(blockbuf[0]!=46||blockbuf[1]!=32||blockbuf[11]!=16||w(blockbuf,20)||w(blockbuf,26)!=parent)return AHN8_FS_WRITE_PROFILE;
    }
    return 0;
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
/* Traverse and validate the bounded root chain, remembering the first
   reusable slot and the matching entry's location. No subdir mutations. */
static uint16_t find(const uint8_t *name)
{
    uint16_t p,i,lfn=0,cl=parent,next,r;
    slot=512;free_slot=512;associated_lfn=0;dir_count=0;tail=0;
    for(;;)
    {
        if(++dir_count>8)return AHN8_FS_LIMIT;
        r=fat_get(cl,&next);if(r)return r;
        if(!next||next==cl)return AHN8_FS_CHAIN;
        r=rd(1120+cl,directory);if(r)return r;tail=cl;
        for(p=0;p<512;p=p+32)
        {
            if(!directory[p])
            {
                if(free_slot==512&&!lfn&&(p<480||next==0xFFFF)){free_slot=p;free_cluster=cl;}
                tail=0;return 0;
            }
            if(directory[p]==0xE5){if(free_slot==512&&!lfn){free_slot=p;free_cluster=cl;}lfn=0;continue;}
            if(directory[p+11]==0x0F){lfn=1;continue;}
            for(i=0;i<11;i++)if(directory[p+i]!=name[i])break;
            if(i==11){slot=p;dir_cluster=cl;associated_lfn=lfn;return 0;}
            lfn=0;
        }
        if(next==0xFFFF){if(lfn)tail=0;return 0;}
        cl=next;
    }
}
static uint16_t writable_entry(void)
{
    if(slot==512)return AHN8_FS_NOT_FOUND;
    if(associated_lfn||(directory[slot+11]&0x1F))return AHN8_FS_WRITE_PROFILE;
    return 0;
}
/* Scan successive free entries. Each chosen entry is verified in both FATs.
   The strictly increasing lower bound prevents duplicate selections. */
static uint16_t alloc(uint16_t start,uint16_t *cl)
{
    uint16_t i,p,r,k,j;
    for(i=start>>7;i<32;i++)
    {
        r=rd(96+i,blockbuf);if(r)return r;
        p=i==(start>>7)?fat_offset(start):0;
        for(;p<512;p=p+4)
        {
            if(!w(blockbuf,p)&&!(w(blockbuf,p+2)&0x0FFF))
            {
                j=i*128+(p>>2);r=fat_get(j,&k);if(r)return r;
                if(k)return AHN8_FS_CHAIN;
                *cl=j;return 0;
            }
        }
    }
    return AHN8_FS_NO_SPACE;
}
/* Validate old chain before any metadata is modified. */
static uint16_t old_file(void)
{
    uint16_t size,cl,n,r,i,next;
    size=w(directory,slot+28);cl=w(directory,slot+26);
    if(w(directory,slot+30)||w(directory,slot+20)||size>16384||
       (!size&&cl)||(size&&(cl<3||cl>=4096)))return AHN8_FS_WRITE_PROFILE;
    n=(size+511)>>9;oldcount=n;
    for(i=0;i<n;i++)
    {
        if(cl<3||cl>=4096)return AHN8_FS_CHAIN;
        oldchain[i]=cl;r=fat_get(cl,&next);if(r)return r;
        if(i+1==n){if(next!=0xFFFF)return AHN8_FS_CHAIN;}
        else if(next<3||next>=4096)return AHN8_FS_CHAIN;
        cl=next;
    }
    return 0;
}
static uint16_t release_old(void)
{
    uint16_t i,r;for(i=0;i<oldcount;i++){r=fat_set(oldchain[i],0);if(r)return r;}return 0;
}
/* New data and FAT chain first; replace the directory entry last, then
   release the old chain. No in-place overwrite of existing data. */
static uint16_t store(const char *name,uint16_t size,uint16_t replace)
{
    uint16_t r,p,i,j,n,cl=0,was_end,start=3,grow=0,dc,previous,bank,off;
    const uint8_t *data;
    if(size>16384)return AHN8_FS_LIMIT;
    r=name83(name,newname);if(r)return r;
    r=profile();if(r)return r;r=find(newname);if(r)return r;
    oldcount=0;
    if(slot!=512)
    {
        if(!replace)return AHN8_FS_EXISTS;
        r=writable_entry();if(r)return r;r=old_file();if(r)return r;
        p=slot;dc=dir_cluster;was_end=0;
    }
    else
    {
        p=free_slot;dc=free_cluster;
        if(p==512)
        {
            if(dir_count>=8)return AHN8_FS_NO_SPACE;
            if(!tail)return AHN8_FS_WRITE_PROFILE;
            /* Only append to a completely occupied EOC tail. */
            r=fat_get(tail,&j);if(r)return r;if(j!=0xFFFF)return AHN8_FS_WRITE_PROFILE;
            r=alloc(start,&grow);if(r)return r;start=grow+1;
            p=0;dc=grow;was_end=1;
        }
        else
        {
            r=rd(1120+dc,directory);if(r)return r;was_end=!directory[p];
        }
    }
    n=(size+511)>>9;
    for(i=0;i<n;i++){r=alloc(start,&newchain[i]);if(r)return r;start=newchain[i]+1;}
    r=unknown_counts();if(r)return r;
    for(i=0;i<n;i++)
    {
        previous=ahn8_bank_current();bank=8+(i>>3);
        r=ahn8_bank_select(bank);if(r)return r;
        data=(const uint8_t*)(0xE000+((i&7)<<9));
        off=size-(i<<9);if(off>512)off=512;
        ahn8_fs_copy(data,blockbuf,off);for(j=off;j<512;j++)blockbuf[j]=0;
        r=ahn8_bank_select(previous);if(r)return r;
        r=wr(1120+newchain[i],blockbuf);if(r)return r;
    }
    for(i=0;i<n;i++)
    {
        j=i+1==n?0xFFFF:newchain[i+1];r=fat_set(newchain[i],j);if(r)return r;
    }
    if(n)cl=newchain[0];
    if(grow)
    {
        for(i=0;i<512;i++)directory[i]=0;
        r=wr(1120+grow,directory);if(r)return r;
        r=fat_set(grow,0xFFFF);if(r)return r;
        r=fat_set(tail,grow);if(r)return r;
    }
    else{r=rd(1120+dc,directory);if(r)return r;}
    for(i=0;i<32;i++)directory[p+i]=0;
    for(i=0;i<11;i++)directory[p+i]=newname[i];
    directory[p+11]=0x20;
    sw(directory,p+16,0x5D91);sw(directory,p+18,0x5D91);sw(directory,p+24,0x5D91);
    sw(directory,p+26,cl);sw(directory,p+28,size);
    if(was_end&&p<480)directory[p+32]=0;
    r=wr(1120+dc,directory);if(r)return r;
    return release_old();
}
uint16_t ahn8_fs_replace_banked_at(uint16_t dir,const char *name,uint16_t size){parent=dir;return store(name,size,1);}
uint16_t ahn8_fs_replace_banked(const char *name,uint16_t size){return ahn8_fs_replace_banked_at(2,name,size);}
uint16_t ahn8_fs_create_banked_at(uint16_t dir,const char *name,uint16_t size){parent=dir;return store(name,size,0);}
uint16_t ahn8_file_rename(const char *from,const char *to)
{
    uint16_t r,p,i,dc;
    parent=2;r=name83(from,oldname);if(r)return r;
    r=name83(to,newname);if(r)return r;
    r=profile();if(r)return r;r=find(oldname);if(r)return r;
    r=writable_entry();if(r)return r;p=slot;dc=dir_cluster;
    r=find(newname);if(r)return r;if(slot!=512)return AHN8_FS_EXISTS;
    r=rd(1120+dc,directory);if(r)return r;
    for(i=0;i<11;i++)directory[p+i]=newname[i];
    return wr(1120+dc,directory);
}
uint16_t ahn8_file_remove(const char *name)
{
    uint16_t r,p,dc;
    parent=2;r=name83(name,oldname);if(r)return r;
    r=profile();if(r)return r;r=find(oldname);if(r)return r;
    r=writable_entry();if(r)return r;p=slot;dc=dir_cluster;
    r=old_file();if(r)return r;
    r=unknown_counts();if(r)return r;
    directory[p]=0xE5;r=wr(1120+dc,directory);if(r)return r;
    return release_old();
}
