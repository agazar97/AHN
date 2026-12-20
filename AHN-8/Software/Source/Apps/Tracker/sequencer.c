#include "tracker.h"
#include "synth.h"
uint16_t phase;
uint8_t audition,play_order;
void sequencer_toggle(void) { silence(); playing=!playing; playrow=0; phase=900; audition=0; play_order=0; play_pattern=song_mode?order[0]:edit_pattern; }
void sequencer_tick(void) { uint8_t c,n; uint16_t i; if(!playing) { if(++audition>=12) { audition=0; silence(); } return; } phase+=bpm; if(phase<900) return; phase-=900; i=((uint16_t)play_pattern<<9)+((uint16_t)playrow<<3); for(c=0;c<8;++c) { n=patterns[i++]; if(n==255) kill_voice(c); else if(n) theme_note(c,n); } playrow=(playrow+1)&63; if(!playrow && song_mode) { ++play_order; if(play_order>=order_count) play_order=0; play_pattern=order[play_order]; } }
