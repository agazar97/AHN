#include <ahn8_fs.h>
/* No 32-bit language type: use explicit little-endian pairs for FAT32 math. */
typedef struct U32 {uint16_t lo;uint16_t hi;} U32;
static uint8_t sector[512];
void ahn8_fs_copy(const uint8_t *src,uint8_t *dst,uint16_t n);
static U32 partition,volume_end,fat_start,fat_size,data_start,last_cluster,root,cache_lba;
static U32 current,remaining;
static uint16_t spc,mode,within,offset,chain_left;
static uint8_t mounted,cache_valid;
static uint16_t word_at(uint16_t pos){return (uint16_t)sector[pos]|((uint16_t)sector[pos+1]<<8);}
static void read32(U32 *a,uint16_t pos){a->lo=word_at(pos);a->hi=word_at(pos+2);}
static void set32(U32 *a,uint16_t low,uint16_t high){a->lo=low;a->hi=high;}
static void copy32(U32 *a,const U32 *b){a->lo=b->lo;a->hi=b->hi;}
static uint16_t eq32(const U32 *a,const U32 *b){return a->lo==b->lo&&a->hi==b->hi;}
static uint16_t lt32(const U32 *a,const U32 *b)
{
    if(a->hi!=b->hi)return a->hi<b->hi;
    return a->lo<b->lo;
}
/* Aliasing out==a or out==b is supported. Return overflow. */
static uint16_t add32(U32 *out,const U32 *a,const U32 *b)
{
    uint16_t lo,hi,carry,overflow;
    lo=a->lo+b->lo;carry=lo<a->lo;hi=a->hi+b->hi;overflow=hi<a->hi;
    if(carry&&hi==0xFFFF)overflow=1;
    out->lo=lo;out->hi=hi+carry;return overflow;
}
static uint16_t add16(U32 *a,uint16_t b)
{
    uint16_t lo=a->lo+b;
    if(lo<a->lo){if(a->hi==0xFFFF)return 1;a->hi=a->hi+1;}
    a->lo=lo;return 0;
}
static void sub32(U32 *out,const U32 *a,const U32 *b)
{
    uint16_t lo=a->lo-b->lo,borrow=a->lo<b->lo,hi=a->hi-b->hi-borrow;
    out->lo=lo;out->hi=hi;
}
static void shr32(U32 *a){a->lo=(a->lo>>1)|(a->hi<<15);a->hi=a->hi>>1;}
static uint16_t shl32(U32 *a)
{
    if(a->hi&0x8000)return 1;
    a->hi=(a->hi<<1)|(a->lo>>15);a->lo=a->lo<<1;return 0;
}
static uint16_t block(const U32 *lba)
{
    uint16_t result;
    if(cache_valid&&eq32(lba,&cache_lba))return 0;
    cache_valid=0;
    result=ahn8_sd_read(lba->lo,lba->hi,sector);
    if(result)return result;
    copy32(&cache_lba,lba);cache_valid=1;return 0;
}
static uint16_t legal_cluster(const U32 *a)
{
    if(a->hi==0&&a->lo<2)return 0;
    if(a->hi>=0x0FF0)return 0;
    return !lt32(&last_cluster,a);
}
uint16_t ahn8_fs_mount(void)
{
    U32 lba,capacity,part_size,part_end,total,data_count,overhead,need;
    uint16_t r,reserved,nfat,k,flags;
    mounted=0;mode=0;cache_valid=0;
    r=ahn8_sd_init();if(r)return r;
    set32(&capacity,ahn8_sd_capacity(0),ahn8_sd_capacity(1));
    set32(&lba,0,0);r=block(&lba);if(r)return r;
    if(word_at(510)!=0xAA55)return AHN8_FS_FORMAT;
    if(sector[450]!=0x0B&&sector[450]!=0x0C)return AHN8_FS_FORMAT;
    read32(&partition,454);read32(&part_size,458);
    if(partition.hi==0&&partition.lo<64)return AHN8_FS_FORMAT;
    if(add32(&part_end,&partition,&part_size)||lt32(&capacity,&part_end))return AHN8_FS_FORMAT;
    r=block(&partition);if(r)return r;
    if(word_at(510)!=0xAA55||word_at(11)!=512||word_at(17)!=0||word_at(19)!=0||word_at(22)!=0||word_at(42)!=0)return AHN8_FS_FORMAT;
    spc=sector[13];if(spc==0||spc>128||(spc&(spc-1)))return AHN8_FS_FORMAT;
    reserved=word_at(14);nfat=sector[16];flags=word_at(40);
    if(reserved<1||(nfat!=1&&nfat!=2)||(flags&0x80))return AHN8_FS_FORMAT;
    read32(&total,32);read32(&fat_size,36);read32(&root,44);
    if((fat_size.lo==0&&fat_size.hi==0)||lt32(&part_size,&total))return AHN8_FS_FORMAT;
    if(add32(&volume_end,&partition,&total))return AHN8_FS_FORMAT;
    copy32(&fat_start,&partition);if(add16(&fat_start,reserved))return AHN8_FS_FORMAT;
    set32(&overhead,reserved,0);
    for(k=0;k<nfat;k++)if(add32(&overhead,&overhead,&fat_size))return AHN8_FS_FORMAT;
    if(!lt32(&overhead,&total)||add32(&data_start,&partition,&overhead))return AHN8_FS_FORMAT;
    sub32(&data_count,&total,&overhead);
    for(k=spc;k>1;k=k>>1)shr32(&data_count);
    set32(&need,65525,0);
    if(lt32(&data_count,&need)||data_count.hi>=0x0FF0)return AHN8_FS_FORMAT;
    copy32(&last_cluster,&data_count);if(add16(&last_cluster,1)||!legal_cluster(&root))return AHN8_FS_FORMAT;
    /* FAT must have at least last_cluster+1 entries. Each 512-byte sector holds 128. */
    copy32(&need,&last_cluster);if(add16(&need,128))return AHN8_FS_FORMAT;
    for(k=0;k<7;k++)shr32(&need);
    if(lt32(&fat_size,&need))return AHN8_FS_FORMAT;
    mounted=1;return 0;
}
static uint16_t first_sector(U32 *lba)
{
    U32 c,two;uint16_t k;
    if(!legal_cluster(&current))return AHN8_FS_CHAIN;
    set32(&two,2,0);sub32(&c,&current,&two);
    for(k=spc;k>1;k=k>>1)if(shl32(&c))return AHN8_FS_CHAIN;
    if(add32(lba,&data_start,&c)||add16(lba,within)||!lt32(lba,&volume_end))return AHN8_FS_CHAIN;
    return 0;
}
static uint16_t next_cluster(void)
{
    U32 lba,entry;uint16_t index,r;
    if(!legal_cluster(&current))return AHN8_FS_CHAIN;
    index=(current.lo&127)<<2;
    lba.lo=(current.lo>>7)|(current.hi<<9);lba.hi=current.hi>>7;
    if(!lt32(&lba,&fat_size)||add32(&lba,&fat_start,&lba))return AHN8_FS_CHAIN;
    r=block(&lba);if(r)return r;
    read32(&entry,index);entry.hi=entry.hi&0x0FFF;
    if(entry.hi==0x0FFF&&entry.lo>=0xFFF8)return AHN8_FS_END;
    if(!legal_cluster(&entry)||eq32(&entry,&current))return AHN8_FS_CHAIN;
    if(chain_left==0)return AHN8_FS_LIMIT;
    chain_left=chain_left-1;
    copy32(&current,&entry);within=0;offset=0;return 0;
}
static uint16_t cursor_block(void)
{
    U32 lba;uint16_t r;
    if(offset==512)
    {
        offset=0;within=within+1;
        if(within>=spc){r=next_cluster();if(r)return r;}
    }
    r=first_sector(&lba);if(r)return r;
    return block(&lba);
}
static uint16_t make_cursor(uint16_t lo,uint16_t hi,uint16_t kind)
{
    if(!mounted)return AHN8_FS_STATE;
    set32(&current,lo,hi);
    if(!legal_cluster(&current)){mode=0;return AHN8_FS_CHAIN;}
    mode=kind;within=0;offset=0;chain_left=4095;return 0;
}
uint16_t ahn8_fs_root(void){return make_cursor(root.lo,root.hi,1);}
uint16_t ahn8_fs_enter(const Ahn8FsEntry *entry)
{
    if(!(entry->attributes&0x10))return AHN8_FS_FORMAT;
    return make_cursor(entry->cluster_low,entry->cluster_high,1);
}
uint16_t ahn8_fs_next(Ahn8FsEntry *entry)
{
    uint16_t r,p,n,i;uint8_t c,a;
    if(mode!=1)return AHN8_FS_STATE;
    for(;;)
    {
        r=cursor_block();if(r){mode=0;return r;}
        p=offset;offset=offset+32;c=sector[p];a=sector[p+11];
        if(c==0){mode=0;return AHN8_FS_END;}
        if(c==0xE5||c==0x2E||(a&8)||a==0x0F)continue;
        /* Short entry (LFN entries skipped). Replace non-ASCII bytes. */
        n=0;
        for(i=0;i<8;i++){c=sector[p+i];if(c==32)break;entry->name[n++]=(char)(c>=32&&c<=126?c:63);}
        if(sector[p+8]!=32)
        {
            entry->name[n++]='.';
            for(i=8;i<11;i++){c=sector[p+i];if(c==32)break;entry->name[n++]=(char)(c>=32&&c<=126?c:63);}
        }
        entry->name[n]=0;entry->attributes=a;
        entry->cluster_low=word_at(p+26);entry->cluster_high=word_at(p+20)&0x0FFF;
        entry->size_low=word_at(p+28);entry->size_high=word_at(p+30);
        return 0;
    }
}
uint16_t ahn8_fs_open(const Ahn8FsEntry *entry)
{
    if(!mounted)return AHN8_FS_STATE;
    if(entry->attributes&0x18)return AHN8_FS_FORMAT;
    set32(&remaining,entry->size_low,entry->size_high);
    if(!remaining.lo&&!remaining.hi){mode=2;return 0;}
    return make_cursor(entry->cluster_low,entry->cluster_high,2);
}
uint16_t ahn8_fs_read(uint8_t *buffer,uint16_t count,uint16_t *actual)
{
    uint16_t r,n;U32 chunk;
    *actual=0;
    if(mode!=2)return AHN8_FS_STATE;
    if(!remaining.lo&&!remaining.hi)return AHN8_FS_END;
    while(count&&(remaining.lo||remaining.hi))
    {
        r=cursor_block();if(r){mode=0;return r==AHN8_FS_END?AHN8_FS_CHAIN:r;}
        n=512-offset;if(n>count)n=count;
        if(!remaining.hi&&n>remaining.lo)n=remaining.lo;
        ahn8_fs_copy(sector+offset,buffer,n);
        buffer=buffer+n;offset=offset+n;count=count-n;*actual=*actual+n;
        set32(&chunk,n,0);sub32(&remaining,&remaining,&chunk);
    }
    /* Reject overlong / cyclic chains when logical file end is reached. */
    if(!remaining.lo&&!remaining.hi)
    {
        r=next_cluster();
        if(r!=AHN8_FS_END){mode=0;return r==0?AHN8_FS_CHAIN:r;}
    }
    return 0;
}
void ahn8_fs_close(void){mode=0;cache_valid=0;}
