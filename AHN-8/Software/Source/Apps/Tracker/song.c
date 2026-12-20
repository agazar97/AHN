#include "song.h"
#include "tracker.h"
#include "video.h"
#include "synth.h"
uint8_t order[64],order_count=1,order_pos,edit_pattern,play_pattern,song_mode,song_view;
void song_init(void) { uint16_t i; for(i=0;i<PATTERN_BYTES;++i) patterns[i]=0; for(i=0;i<64;++i) order[i]=0; }
void song_select(uint8_t n) { edit_pattern=n&PATTERN_MASK; }
void song_key(uint8_t k,uint8_t ext) { if(playing) return; if(ext) { if(k==117 && order_pos) --order_pos; if(k==114 && order_pos+1<order_count) ++order_pos; if(k==107) order[order_pos]=(order[order_pos]+PATTERN_MASK)&PATTERN_MASK; if(k==116) order[order_pos]=(order[order_pos]+1)&PATTERN_MASK; } else if(k==13) { if(order_count<64) { order[order_count]=order[order_pos]; order_pos=order_count++; } } else if(k==102) { if(order_count>1) { --order_count; if(order_pos>=order_count) order_pos=order_count-1; } } else if(k==90) song_select(order[order_pos]); else if(k==41) { song_mode=1; sequencer_toggle(); } }
void song_draw(void) { uint8_t i,b=order_pos&15; b=order_pos-b; text_at(1,0,"AHN TRACKER V031 SONG ARRANGER"); text_at(1,2,"ORDER   PATTERN       LENGTH"); digits(30,2,order_count); panel(0,3,40,20); for(i=0;i<16;++i) { text_at(2,5+i,"             "); put(1,5+i,b+i==order_pos?9:0); if(b+i<order_count) { digits(2,5+i,b+i); digits(10,5+i,order[b+i]); } } text_at(1,24,"UP DOWN ORDER  LEFT RIGHT PATTERN"); text_at(1,25,"TAB APPEND  BACKSPACE TRIM LAST"); text_at(1,26,"ENTER SELECT PATTERN  SPACE PLAY"); text_at(1,27,"F6 PATTERN  F8 STOP"); }
