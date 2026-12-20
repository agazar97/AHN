#include "game.h"
// Fixed global RAM mailbox: pending SFX, music enable, phase, beat, SFX ticks.
static volatile uint8_t audio_state[24];
void audio_irq_start(volatile uint8_t *state);
void audio_irq_stop(void);
static void music_start(uint8_t title){
 audio_irq_stop();ahn8_audio_stop();
 audio_state[0]=0;audio_state[1]=music_enabled;audio_state[2]=0;
 audio_state[3]=0;audio_state[4]=0;audio_state[5]=title;audio_state[6]=0;
 {uint8_t i;for(i=7;i<24;i++)audio_state[i]=0;}
 audio_irq_start(audio_state);
}
void music_init(void){music_start(0);}
void music_title(void){music_start(1);}
void music_shutdown(void){audio_irq_stop();ahn8_audio_stop();}
void music_sfx(uint8_t kind){audio_state[0]=kind;}
void music_toggle(void){music_enabled=!music_enabled;audio_state[1]=music_enabled;}

uint8_t game_clock(void){return audio_state[7];}
