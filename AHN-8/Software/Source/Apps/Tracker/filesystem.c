#include "filesystem.h"
#include "fs_primitives.h"
#include "project.h"
uint8_t fs_mbr_sector[512];
uint16_t fs_disk_result;
void fs_disk_probe(void) {
    fs_disk_result=fs_mbr_probe(fs_mbr_sector);
}

uint16_t fs_read_bytes;
uint16_t fs_mount_result=FS_NOT_READY,fs_lookup_result=FS_NOT_READY;
uint16_t fs_found_cluster,fs_found_size_lo,fs_found_size_hi;
static uint16_t word(uint16_t i) { return fs_mbr_sector[i] | ((uint16_t)fs_mbr_sector[i+1]<<8); }
static uint16_t mount_profile(void) {
    uint16_t r;
    if(fs_disk_result) return fs_disk_result;
    if(word(454)!=64 || word(456)!=0 || word(458)!=1058 || word(460)!=1) return FS_BAD_PROFILE;
    r=fs_sd_read(64,0,fs_mbr_sector); if(r) return r;
    return fs_bpb_check(fs_mbr_sector);
}
static uint16_t fat_next(uint16_t cl,uint16_t *next) {
    uint16_t r,lo,hi,pos,sector;
    if(cl<2 || cl>=4096) return FS_BAD_CHAIN;
    sector=96+(cl>>7); pos=(cl&127)<<2;
    r=fs_sd_read(sector,0,fs_mbr_sector); if(r) return r;
    lo=word(pos); hi=word(pos+2)&0x0FFF;
    r=fs_sd_read(sector+513,0,fs_mbr_sector); if(r) return r;
    *next=fs_fat_decode(lo,hi,word(pos),word(pos+2)&0x0FFF,cl);
    if(!*next || *next==2) return FS_BAD_CHAIN;
    return 0;
}
static uint16_t lookup(const uint8_t *name) {
    uint16_t cl=2, i, r, pos, next;
    for(i=0;i<8;++i) {
        r=fs_sd_read(1120+cl,0,fs_mbr_sector); if(r) return r;
        pos=fs_dir_scan(fs_mbr_sector,name);
        if(pos==0xFFFF) return FS_NOT_FOUND;
        if(pos!=0xFFFE) {
            if(word(pos+20)) return FS_BAD_CHAIN;
            fs_found_cluster=word(pos+26); fs_found_size_lo=word(pos+28); fs_found_size_hi=word(pos+30);
            return 0;
        }
        r=fat_next(cl,&next); if(r) return r;
        if(next==0xFFFF) return FS_NOT_FOUND;
        cl=next;
    }
    return FS_DIRECTORY_LIMIT;
}
uint16_t fs_mount(void) {
    fs_lookup_result=FS_NOT_READY;
    fs_found_cluster=0; fs_found_size_lo=0; fs_found_size_hi=0;
    fs_read_bytes=0;
    fs_disk_probe();
    fs_mount_result=mount_profile();
    return fs_mount_result;
}
uint16_t fs_lookup(const uint8_t *name) {
    fs_found_cluster=0; fs_found_size_lo=0; fs_found_size_hi=0;
    fs_read_bytes=0;
    fs_lookup_result=FS_NOT_READY;
    if(fs_mount_result) return fs_lookup_result;
    fs_lookup_result=lookup(name);
    return fs_lookup_result;
}

/* Read and validate exact nine-sector AHM chain. */
static uint16_t feed_found(uint8_t apply) {
    uint16_t cl=fs_found_cluster,left=AHM_SIZE,n,r,next,i;
    fs_read_bytes=0;
    ahm_begin(apply);
    while(left) {
        if(cl<3 || cl>=4096) return FS_BAD_CHAIN;
        r=fat_next(cl,&next); if(r) return r;
        if(left>512) { if(next==0xFFFF) return FS_BAD_CHAIN; n=512; }
        else { if(next!=0xFFFF) return FS_BAD_CHAIN; n=left; }
        r=fs_sd_read(1120+cl,0,fs_mbr_sector); if(r) return r;
        for(i=0;i<n;++i) ahm_feed(fs_mbr_sector[i]);
        left-=n; fs_read_bytes+=n; cl=next;
    }
    return ahm_end();
}
uint16_t fs_load_ahm(const uint8_t *name) {
    uint16_t r;
    r=fs_mount(); if(r) return r;
    r=fs_lookup(name); if(r) return r;
    if(fs_found_size_hi || fs_found_size_lo!=AHM_SIZE) return FS_CAPACITY;
    r=feed_found(0); if(r) return r;
    r=feed_found(1); if(r) return 0x7801;
    return 0;
}
