#include "write_test.h"
#include "write_plan.h"
#include "filesystem.h"
#include "fs_primitives.h"
#include "project.h"
extern uint8_t fs_mbr_sector[512];
uint16_t fs_write_result=FS_NOT_READY,fs_write_verified;
static uint16_t test(const uint8_t *name) {
    uint16_t r,i,j,p,cl; uint8_t expected;
    r=ahm_prepare(); if(r) return r;
    r=fs_mount(); if(r) return r;
    r=fs_plan_new(name); if(r) return r;
    for(i=0;i<9;++i) {
        cl=fs_plan_clusters[i];
        if(cl<3 || cl>=4096) return FS_PLAN_INVALID;
        r=fs_plan_data(i); if(r) return r;
        r=fs_sd_write(1120+cl,0,fs_mbr_sector); if(r) return r;
        r=fs_sd_read(1120+cl,0,fs_mbr_sector); if(r) return r;
        p=i<<9;
        for(j=0;j<512;++j) {
            expected=0;
            if(p<AHM_SIZE) expected=ahm_byte(p);
            if(fs_mbr_sector[j]!=expected) return 0x7501;
            ++p;
        }
        ++fs_write_verified;
    }
    return 0;
}
uint16_t fs_test_data(const uint8_t *name) {
    fs_write_verified=0;
    fs_write_result=test(name);
    return fs_write_result;
}
