#include "write_plan.h"
#include "filesystem.h"
#include "fs_primitives.h"
#include "project.h"
extern uint8_t fs_mbr_sector[512];
uint16_t fs_plan_clusters[9],fs_plan_dir_offset,fs_plan_result=FS_PLAN_INVALID;
uint8_t fs_replace;
uint16_t fs_old_clusters[9];
static uint8_t free_map[16];
static uint16_t is_free(uint16_t p) {
    return !fs_mbr_sector[p] && !fs_mbr_sector[p+1] && !fs_mbr_sector[p+2] && !(fs_mbr_sector[p+3]&15);
}
static uint16_t plan(const uint8_t *name) {
    uint16_t i,j,p,r,n=0,base,first=0xFFFF;
    if(fs_mount_result) return FS_NOT_READY;
    for(i=0;i<11;++i) {
        j=name[i];
        if(!((j>=65 && j<=90)||(j>=48 && j<=57)||j==32||j==95)) return FS_PLAN_NAME;
    }
    if(name[0]==32 || name[8]!=65 || name[9]!=72 || name[10]!=77) return FS_PLAN_NAME;
    r=fs_lookup(name);
    if(!r && !fs_replace) return FS_PLAN_EXISTS;
    if(fs_replace) {
        if(r) return r;
        if(fs_found_size_hi || fs_found_size_lo!=AHM_SIZE) return FS_PLAN_INVALID;
    } else if(r!=FS_NOT_FOUND) return r;
    r=fs_sd_read(1122,0,fs_mbr_sector); if(r) return r;
    if(fs_replace) {
        first=fs_dir_scan(fs_mbr_sector,name);
        if(first>=512 || fs_mbr_sector[first+11]!=32) return FS_PLAN_INVALID;
        if(first && fs_mbr_sector[first-32]!=229 && fs_mbr_sector[first-21]==15) return FS_PLAN_INVALID;
    } else for(p=0;p<512;p+=32) {
        if(fs_mbr_sector[p]==229 && first==0xFFFF && (!p || fs_mbr_sector[p-32]==229 || fs_mbr_sector[p-21]!=15)) first=p;
        if(!fs_mbr_sector[p]) {
            /* Do not consume the last end marker: no directory growth. */
            if(first==0xFFFF && p<480 && !fs_mbr_sector[p+32] && (!p || fs_mbr_sector[p-32]==229 || fs_mbr_sector[p-21]!=15)) first=p;
            break;
        }
        /* Also reject collisions with directory/volume entries. */
        if(fs_mbr_sector[p]!=229 && fs_mbr_sector[p+11]!=15) {
            for(j=0;j<11;++j) if(fs_mbr_sector[p+j]!=name[j]) break;
            if(j==11) return FS_PLAN_EXISTS;
        }
    }
    if(first==0xFFFF) return FS_PLAN_FULL;
    for(base=0;base<32;++base) {
        r=fs_sd_read(96+base,0,fs_mbr_sector); if(r) return r;
        for(i=0;i<16;++i) free_map[i]=0;
        for(i=0;i<128;++i) if(is_free(i<<2)) free_map[i>>3]|=1<<(i&7);
        r=fs_sd_read(609+base,0,fs_mbr_sector); if(r) return r;
        for(i=0;i<128;++i) {
            j=(free_map[i>>3]>>(i&7))&1;
            if(j!=is_free(i<<2)) return FS_PLAN_MIRROR;
            p=(base<<7)+i;
            if(j && p>=3 && n<9) fs_plan_clusters[n++]=p;
        }
        if(n==9) { fs_plan_dir_offset=first; return 0; }
    }
    return FS_PLAN_FULL;
}
uint16_t fs_plan_new(const uint8_t *name) {
    uint16_t i;
    fs_plan_dir_offset=0xFFFF;
    for(i=0;i<9;++i) fs_plan_clusters[i]=0;
    fs_plan_result=plan(name);
    if(fs_plan_result) for(i=0;i<9;++i) fs_plan_clusters[i]=0;
    return fs_plan_result;
}
uint16_t fs_plan_data(uint16_t index) {
    uint16_t i,p;
    if(fs_plan_result || index>=9) return FS_PLAN_INVALID;
    p=index<<9;
    for(i=0;i<512;++i) {
        if(p<AHM_SIZE) fs_mbr_sector[i]=ahm_byte(p);
        else fs_mbr_sector[i]=0;
        ++p;
    }
    return 0;
}
