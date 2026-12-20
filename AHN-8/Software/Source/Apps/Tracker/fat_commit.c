#include "fat_commit.h"
#include "write_test.h"
#include "write_plan.h"
#include "fs_primitives.h"
#include "filesystem.h"
#include "project.h"
extern uint8_t fs_mbr_sector[512];
uint16_t fs_fat_committed,fs_fat_released,fs_fat_phase;
static uint16_t word(uint16_t p) { return fs_mbr_sector[p]|((uint16_t)fs_mbr_sector[p+1]<<8); }
static void put(uint16_t p,uint16_t v) { fs_mbr_sector[p]=(uint8_t)v; fs_mbr_sector[p+1]=(uint8_t)(v>>8); }
static uint16_t info(uint16_t at,uint16_t change) {
    uint16_t r,i;
    r=fs_sd_read(at,0,fs_mbr_sector); if(r) return r;
    if(word(0)!=0x5252 || word(2)!=0x4161 || word(484)!=0x7272 || word(486)!=0x6141 || word(508)!=0 || word(510)!=0xAA55) return 0x7601;
    if(!change) return 0;
    for(i=488;i<496;++i) fs_mbr_sector[i]=255;
    r=fs_sd_write(at,0,fs_mbr_sector); if(r) return r;
    r=fs_sd_read(at,0,fs_mbr_sector); if(r) return r;
    for(i=488;i<496;++i) if(fs_mbr_sector[i]!=255) return 0x7602;
    return 0;
}
static uint16_t entry(uint16_t cl,uint16_t old,uint16_t next,uint16_t change) {
    uint16_t at,p,r,j,h,oh,nh;
    if(cl<3 || cl>=4096) return 0x7603;
    at=96+(cl>>7); p=(cl&127)<<2;
    oh=old==65535?4095:0; nh=next==65535?4095:0;
    for(j=0;j<2;++j) {
        r=fs_sd_read(at+j*513,0,fs_mbr_sector); if(r) return r;
        h=word(p+2);
        if(word(p)!=old || (h&4095)!=oh) return 0x7603;
        if(change) {
            put(p,next); put(p+2,(h&0xF000)|nh);
            r=fs_sd_write(at+j*513,0,fs_mbr_sector); if(r) return r;
            r=fs_sd_read(at+j*513,0,fs_mbr_sector); if(r) return r;
            if(word(p)!=next || word(p+2)!=((h&0xF000)|nh)) return 0x7604;
        }
    }
    return 0;
}
static uint16_t old_chain(void) {
    uint16_t i,j,r,cl,n,p;
    cl=fs_found_cluster;
    for(i=0;i<9;++i) {
        if(cl<3 || cl>=4096) return FS_BAD_CHAIN;
        for(j=0;j<i;++j) if(fs_old_clusters[j]==cl) return FS_BAD_CHAIN;
        fs_old_clusters[i]=cl;
        r=fs_sd_read(96+(cl>>7),0,fs_mbr_sector); if(r) return r;
        p=(cl&127)<<2; n=word(p);
        if(i==8) { if(n!=65535) return FS_BAD_CHAIN; }
        else if(n<3 || n>=4096) return FS_BAD_CHAIN;
        r=entry(cl,n,n,0); if(r) return r;
        cl=n;
    }
    return 0;
}
uint16_t fs_create_ahm(const uint8_t *name) {
    uint16_t r,i,n;
    fs_fat_committed=0; fs_fat_released=0; fs_fat_phase=1;
    if(fs_replace) {
        r=fs_mount(); if(r) return r;
        r=fs_lookup(name); if(r) return r;
        if(fs_found_size_hi || fs_found_size_lo!=AHM_SIZE) return FS_PLAN_INVALID;
        r=old_chain(); if(r) return r;
    }
    r=fs_test_data(name); if(r) return r;
    /* Confirm exact FSInfo layout before changing metadata. */
    r=fs_sd_read(64,0,fs_mbr_sector); if(r) return r;
    if(word(48)!=1 || word(50)!=6 || (word(40)&128)) return 0x7601;
    r=info(65,0); if(r) return r; r=info(71,0); if(r) return r;
    for(i=0;i<9;++i) { r=entry(fs_plan_clusters[i],0,0,0); if(r) return r; }
    fs_fat_phase=2;
    r=info(65,1); if(r) return r; r=info(71,1); if(r) return r;
    fs_fat_phase=3;
    for(i=0;i<9;++i) {
        n=65535; if(i<8) n=fs_plan_clusters[i+1];
        r=entry(fs_plan_clusters[i],0,n,1); if(r) return r;
        ++fs_fat_committed;
    }
    fs_fat_phase=4;
    for(i=0;i<9;++i) {
        n=65535; if(i<8) n=fs_plan_clusters[i+1];
        r=entry(fs_plan_clusters[i],n,n,0); if(r) return r;
    }
    fs_fat_phase=5;
    /* Publish only after data and both FAT copies are verified. */
    r=fs_lookup(name);
    if(fs_replace) {
        if(r || fs_found_cluster!=fs_old_clusters[0] || fs_found_size_lo!=AHM_SIZE || fs_found_size_hi) return 0x7701;
    } else if(r!=FS_NOT_FOUND) return 0x7701;
    r=fs_sd_read(1122,0,fs_mbr_sector); if(r) return r;
    n=fs_plan_dir_offset;
    if(n>=512 || (n&31)) return 0x7702;
    if(fs_replace) {
        if(fs_dir_scan(fs_mbr_sector,name)!=n || fs_mbr_sector[n+11]!=32 || word(n+26)!=fs_old_clusters[0] || word(n+20) || word(n+28)!=AHM_SIZE || word(n+30)) return 0x7702;
    } else {
    if(fs_mbr_sector[n]!=0 && fs_mbr_sector[n]!=229) return 0x7702;
    if(!fs_mbr_sector[n] && (n>=480 || fs_mbr_sector[n+32])) return 0x7702;
    if(n && fs_mbr_sector[n-32]!=229 && fs_mbr_sector[n-21]==15) return 0x7702;
    for(i=0;i<32;++i) fs_mbr_sector[n+i]=0;
    for(i=0;i<11;++i) fs_mbr_sector[n+i]=name[i];
    fs_mbr_sector[n+11]=32;
    put(n+16,0x5D91); put(n+18,0x5D91); put(n+24,0x5D91);
    }
    put(n+26,fs_plan_clusters[0]); put(n+28,AHM_SIZE);
    r=fs_sd_write(1122,0,fs_mbr_sector); if(r) return r;
    fs_fat_phase=6;
    r=fs_lookup(name); if(r) return r;
    if(fs_found_cluster!=fs_plan_clusters[0] || fs_found_size_lo!=AHM_SIZE || fs_found_size_hi) return 0x7703;
    fs_fat_phase=7;
    if(fs_replace) {
        for(i=0;i<9;++i) {
            n=65535; if(i<8) n=fs_old_clusters[i+1];
            r=entry(fs_old_clusters[i],n,0,1); if(r) return 0x7704;
            ++fs_fat_released;
        }
    }
    fs_fat_phase=8;
    return 0;
}
