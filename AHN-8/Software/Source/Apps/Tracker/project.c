#include "project.h"
#include "tracker.h"
#include "instrument.h"
#include "synth.h"
static uint16_t export_sum, pos, sum, expected;
static uint8_t bad, apply_mode, verified;
static uint8_t header(uint16_t p) {
    if(p==0) return 65;
    if(p==1) return 72;
    if(p==2) return 77;
    if(p==3) return 49;
    if(p==4) return 1;
    if(p==6) return 240;
    if(p==7) return 16;
    return 0;
}
static uint8_t payload(uint16_t p) {
    if(p==16) return bpm;
    if(p==17) return order_count;
    if(p<48) return 0;
    if(p<4144) return patterns[p-48];
    if(p<4208) return order[p-4144];
    return instruments[p-4208];
}
static uint8_t valid(uint16_t p,uint8_t v) {
    if(p==16) return v>=40 && v<=240;
    if(p==17) return v>=1 && v<=64;
    if(p<48) return v==0;
    if(p<4144) return v<=48 || v==255;
    if(p<4208) return v<8;
    return 1;
}
uint16_t ahm_prepare(void) {
    uint16_t p; uint8_t v;
    if(playing) return AHM_BUSY;
    export_sum=0;
    for(p=16;p<AHM_SIZE;++p) {
        v=payload(p); if(!valid(p,v)) return AHM_INVALID;
        export_sum+=v;
    }
    return AHM_OK;
}
uint8_t ahm_byte(uint16_t p) {
    if(p>=AHM_SIZE) return 0;
    if(p==8) return (uint8_t)export_sum;
    if(p==9) return (uint8_t)(export_sum>>8);
    if(p<16) return header(p);
    return payload(p);
}
void ahm_begin(uint8_t apply) {
    pos=0; sum=0; expected=0; bad=0; apply_mode=0;
    if(apply) { if(!verified || playing) bad=1; else apply_mode=1; }
    verified=0;
}
void ahm_feed(uint8_t v) {
    uint16_t p;
    if(pos>=AHM_SIZE) { bad=1; return; }
    p=pos++;
    if(p==8) expected=v;
    else if(p==9) expected|=(uint16_t)v<<8;
    else if(p<16) { if(v!=header(p)) bad=1; }
    else {
        sum+=v;
        if(!valid(p,v)) bad=1;
        if(apply_mode && !bad) {
            if(p==16) bpm=v;
            else if(p==17) order_count=v;
            else if(p>=4208) instruments[p-4208]=v;
            else if(p>=4144) order[p-4144]=v;
            else if(p>=48) patterns[p-48]=v;
        }
    }
}
uint16_t ahm_end(void) {
    uint8_t c;
    if(bad || pos!=AHM_SIZE) return AHM_INVALID;
    if(sum!=expected) return AHM_CHECKSUM;
    if(!apply_mode) verified=1;
    else {
        silence(); row=0; channel=0; order_pos=0; edit_pattern=0;
        play_pattern=0; playrow=0; song_mode=0;
        for(c=0;c<8;++c) instrument_apply(c);
    }
    return AHM_OK;
}
