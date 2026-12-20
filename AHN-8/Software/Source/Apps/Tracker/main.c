#include <ahn8.h>
#include "tracker.h"
#include "video.h"
#include "synth.h"
#include "instrument.h"
#include "project.h"
#include "write_plan.h"
#include "filesystem.h"
#include "write_test.h"
#include "fat_commit.h"
static uint8_t plan_name[11]={84,69,83,84,32,32,32,32,65,72,77};
uint16_t fs_load_result;
uint16_t tracker_bank_original, tracker_bank_result;
static uint8_t slot,pending;
static void save_project(void) {
    silence(); fs_write_result=fs_create_ahm(plan_name); fs_replace=0;
    if(fs_write_result==FS_PLAN_EXISTS) { pending=1; text_at(1,28,"OVERWRITE? Y/N         "); }
    else text_at(1,28,fs_write_result==0x7704?"SAVED - CLEANUP ERROR  ":fs_write_result?"SAVE FAILED            ":"SAVE OK                ");
}
static void slot_draw(void) { text_at(1,1,"FILE "); if(!slot) text_at(6,1,"TEST.AHM "); else { text_at(6,1,"SONG0.AHM"); put(10,1,48+slot); } }
static void slot_next(void) { slot=(slot+1)%10; if(slot) { plan_name[0]=83; plan_name[1]=79; plan_name[2]=78; plan_name[3]=71; plan_name[4]=48+slot; } else { plan_name[0]=84; plan_name[1]=69; plan_name[2]=83; plan_name[3]=84; plan_name[4]=32; } slot_draw(); }
static void load_project(void) {
    silence(); fs_load_result=fs_load_ahm(plan_name);
    if(fs_load_result==0x7801) { song_init(); instrument_init(); bpm=120; order_count=1; row=0; channel=0; order_pos=0; edit_pattern=0; play_pattern=0; playrow=0; song_mode=0; }
    ui_draw(); slot_draw();
    text_at(1,28,fs_load_result==0x7801?"LOAD ERROR - SONG RESET":fs_load_result?"LOAD FAILED            ":"LOAD OK                ");
}

int main(void) { uint16_t k; uint8_t i,br=0,ext=0; tracker_bank_original=ahn8_bank_current(); tracker_bank_result=ahn8_bank_select(24); if(tracker_bank_result) { ahn8_text_reset(); ahn8_text_write(1,2,2,"BANK SELECT FAILED"); return 1; } fs_mount(); tracker_init(); video_init(); synth_init(); instrument_init(); ui_draw(); slot_draw(); ui_update(); while(1) { frame_wait(); sequencer_tick(); for(i=0;i<8;++i) { k=ahn8_key(); if(k==65535) break; if(k==224) ext=1; else if(k==240) br=1; else { if(!br) { if(pending) { if(!ext && k==53) { pending=0; fs_replace=1; save_project(); } else if(!ext && (k==49 || k==118)) { pending=0; text_at(1,28,"SAVE CANCELLED         "); } } else { if(k==118 && !ext) { silence(); (*(volatile uint8_t *)0xF200)=0; ahn8_bank_select(tracker_bank_original); return 0; } if(!ext && k==9 && !instrument_mode && !song_view && !playing) { save_project(); } else if(!ext && k==120 && !instrument_mode && !song_view && !playing) { load_project(); } else if(!ext && k==7 && !instrument_mode && !song_view && !playing) { slot_next(); } else if(!ext && (k==3 || k==11)) { if(playing) sequencer_toggle(); silence(); if(k==3) { instrument_mode=!instrument_mode; song_view=0; } else { song_view=!song_view; instrument_mode=0; } clear_screen(); if(instrument_mode) instrument_draw(); else if(song_view) song_draw(); else { ui_draw(); slot_draw(); } } else if(!ext && k==10) { if(playing) sequencer_toggle(); } else if(instrument_mode) { instrument_key((uint8_t)k,ext); instrument_draw(); } else if(song_view) { if(!ext && k==41 && playing) sequencer_toggle(); else song_key((uint8_t)k,ext); song_draw(); } else tracker_key((uint8_t)k,ext); } } br=0; ext=0; } } if(!instrument_mode && !song_view) ui_update(); } return 0; }
