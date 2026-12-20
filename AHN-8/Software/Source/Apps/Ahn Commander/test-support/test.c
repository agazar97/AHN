#include "commander.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <assert.h>
static uint8_t *disk;
static uint8_t banks[4][4096];
static uint8_t cancel,ro;
static int fail_after=-1;
static uint32_t writes;
uint16_t counts[2],cursor[2],top[2],dir_result[2],marked[2];
uint8_t limited[2],active,depth[2],sort_mode[2],entry[32],selected[32];
uint32_t paths[32],marked_bytes[2];
uint16_t ahn8_sd_init(void){return 0;}
uint16_t ahn8_sd_capacity(uint16_t half){return half?1:1122;}
uint16_t ahn8_sd_read(uint16_t lo,uint16_t hi,uint8_t *p){uint32_t lba=lo|((uint32_t)hi<<16);if(lba>=66658)return 4;memcpy(p,disk+lba*512,512);return 0;}
uint16_t ahn8_sd_write(uint16_t lo,uint16_t hi,const uint8_t *p){uint32_t lba=lo|((uint32_t)hi<<16);if(lba>=66658)return 4;if(ro)return 5;if(fail_after==0)return 7;if(fail_after>0)--fail_after;++writes;memcpy(disk+lba*512,p,512);return 0;}
void ahn8_fs_copy(const uint8_t *s,uint8_t *d,uint16_t n){memcpy(d,s,n);}
uint16_t ahn8_bank_read(uint16_t b,uint16_t o,uint8_t *p,uint16_t n){assert(b>=16&&b<20&&o+n<=4096);memcpy(p,banks[b-16]+o,n);return 0;}
uint16_t ahn8_bank_write(uint16_t b,uint16_t o,const uint8_t *p,uint16_t n){assert(b>=16&&b<20&&o+n<=4096);memcpy(banks[b-16]+o,p,n);return 0;}
uint16_t key_poll(void){return cancel?118:65535;}
void progress(uint32_t done,uint32_t total){assert(done<=total);}
static uint8_t *at(uint32_t c){return disk+(1120+c)*512;}
static void fat(uint32_t c,uint32_t v){put32(disk+96*512+c*4,v);put32(disk+609*512+c*4,v);}
static void mirror(void){assert(!memcmp(disk+96*512,disk+609*512,513*512));}
static void ent(uint8_t *p,const char *name,uint8_t attr,uint32_t cl,uint32_t size){memset(p,0,32);memcpy(p,name,11);p[11]=attr;set_cluster(p,cl);put32(p+28,size);}
static uint32_t lookup(uint32_t parent,const char *name,uint8_t *e){uint32_t c;uint16_t pos;uint8_t lfn;assert(!find_entry(parent,(const uint8_t *)name,&c,&pos,&lfn));assert(!read_cluster(c));memcpy(e,sector+pos,32);return entry_cluster(e);}
static void check_data(uint32_t c,uint32_t size){uint32_t i=0,n,j;while(size){assert(c>=3&&legal(c));for(j=0;j<512&&size;++j,--size,++i)assert(at(c)[j]==(uint8_t)(i*17+2));assert(!fat_get(c,&n));c=n;}assert(c==EOC);}
int main(int argc,char **argv){
 FILE *f=fopen(argv[1],"rb");assert(f);disk=malloc(66658*512UL);assert(fread(disk,512,66658,f)==66658);fclose(f);
 assert(!disk_mount());assert(last_cluster==65537);uint32_t fb,expected_free=0;for(uint32_t fc=3;fc<=last_cluster;++fc)if(!get32(disk+96*512+fc*4))expected_free+=512;assert(!free_bytes(&fb)&&fb==expected_free);puts("PASS exact free-space count");assert(!dir_read(0,2));assert(counts[0]==3);assert(!cache_read(0,0,entry));assert(!memcmp(entry,"DATA    TXT",11));mark_all(0);assert(marked[0]==3);mark_all(0);assert(!marked[0]);
 assert(!dir_create(2,(const uint8_t *)"DEST       "));uint8_t old[32],out[32];uint32_t dst=lookup(2,"DEST       ",out);assert(dst>=3);
 assert(lookup(2,"DATA    TXT",old)==65537);assert(!copy_file(2,dst,old,0));uint32_t dest=lookup(dst,"DATA    TXT",out);check_data(dest,17000);mirror();puts("PASS high-LBA fragmented 17,000-byte copy");
 assert(copy_file(2,dst,old,0)==ERR_EXISTS);assert(!copy_file(2,dst,old,1));check_data(lookup(dst,"DATA    TXT",out),17000);mirror();puts("PASS overwrite retains valid replacement");
 assert(!rename_entry(dst,out,(const uint8_t *)"NEW     TXT"));lookup(dst,"NEW     TXT",out);assert(!delete_entry(dst,out));mirror();puts("PASS rename/delete");
 lookup(2,"ZERO    TXT",old);assert(!copy_file(2,dst,old,0));assert(!lookup(dst,"ZERO    TXT",out));assert(!get32(out+28));assert(!delete_entry(dst,out));puts("PASS zero-length file");
 lookup(2,"DATA    TXT",old);cancel=1;assert(copy_file(2,dst,old,0)==ERR_CANCEL);cancel=0;uint32_t cl;uint16_t pos;uint8_t lfn;assert(find_entry(dst,old,&cl,&pos,&lfn)==ERR_MISSING);mirror();puts("PASS cancellation");
 // Expansion and >64 listings. Generate 70 names using directory creation, which exercises slot expansion.
 char name[12]="D000       ";for(int i=0;i<70;++i){name[1]='0'+i/100;name[2]='0'+i/10%10;name[3]='0'+i%10;assert(!dir_create(dst,(const uint8_t *)name));}
 assert(!dir_read(1,dst));assert(counts[1]==70);mirror();puts("PASS directory expansion and banked 70-entry listing");
 // Construct >512 KiB file at unused clusters.
 uint32_t size=600000,start=10000,need=(size+511)/512;for(uint32_t i=0;i<need;++i){fat(start+i,i+1==need?EOC:start+i+1);for(uint32_t j=0;j<512;++j)at(start+i)[j]=(uint8_t)((i*512+j)*17+2);}
 assert(!disk_mount());assert(!invalidate_info());assert(!make_slot(2,&cl,&pos));ent(old,"BIG     BIN",32,start,size);assert(!publish(cl,pos,old));assert(!copy_file(2,dst,old,0));check_data(lookup(dst,"BIG     BIN",out),size);mirror();puts("PASS 600,000-byte streaming copy");
 // Inject a failed physical sector write during a copy; source must remain unchanged.
 lookup(2,"DATA    TXT",old);fail_after=8;assert(copy_file(2,dst,old,0)==7);assert(write_locked);fail_after=-1;
 assert(lookup(2,"DATA    TXT",old)==65537);check_data(65537,17000);puts("PASS failed write locks further mutations and preserves source");
 // The failure could have interrupted a FAT mirror. Restore the disposable fixture's
 // second FAT from the first only for the following independent test.
 memcpy(disk+609*512,disk+96*512,513*512);assert(!disk_mount());
 // Fill all remaining FAT slots, then check no-space rejection and preserve source.
 for(uint32_t i=3;i<=last_cluster;++i)if(!get32(disk+96*512+i*4))fat(i,EOC);
 assert(!disk_mount());lookup(2,"DATA    TXT",old);assert(copy_file(2,dst,old,0)==ERR_SPACE);assert(lookup(2,"DATA    TXT",old)==65537);mirror();puts("PASS disk full and source preserved");
 // LFN entry + read-only source are protected against deletion/rename.
 assert(!find_entry(2,old,&cl,&pos,&lfn));at(cl)[pos+11]|=1;assert(!disk_mount());lookup(2,"DATA    TXT",old);assert(delete_entry(2,old)==ERR_PROTECT);assert(rename_entry(2,old,(const uint8_t *)"NO      TXT")==ERR_PROTECT);
 ro=1;lookup(dst,"BIG     BIN",out);assert(delete_entry(dst,out)==5);assert(write_locked);assert(lookup(dst,"BIG     BIN",out));puts("PASS read-only media and attributes");
 puts("ALL NATIVE LOGIC TESTS PASSED");free(disk);return 0;
}
