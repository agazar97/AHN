#include <ahn8.h>
#include "game.h"
#include "graphics.h"
#include "music.h"
extern uint16_t key_irq_pop(void);
static uint8_t focus=7,row=0,source=255,source_row=0;
static uint16_t seed=1;
static uint8_t notice=0;
static uint8_t column=0;
static uint8_t pile_height[13];
static uint16_t last_ms, elapsed, remainder;
static char stats[39]="SCORE 00000  MOVES 00000  TIME 00000 S";
static void digits(uint8_t pos,uint16_t n) { uint8_t i; for(i=0;i<5;++i) { stats[pos+4-i]=48+n%10; n/=10; } }
static void stats_draw(void) { digits(6,score); digits(19,moves); digits(31,elapsed); gfx_text(0,1,0,stats); }
static void clock_reset(void) { last_ms=ahn8_millis(); elapsed=0; remainder=0; }
static void clock_poll(void) { uint16_t now=ahn8_millis(),delta,old=elapsed; delta=now-last_ms; if(delta<100) return; last_ms=now; if(won()) return; while(delta>=1000) { delta-=1000; if(elapsed<65535) ++elapsed; } remainder+=delta; if(remainder>=1000) { remainder-=1000; if(elapsed<65535) ++elapsed; } if(old!=elapsed) { digits(31,elapsed); gfx_text(31,1,0,stats+31); gfx_present_region(31,1,5,1); } }

static uint8_t marked(uint8_t p,uint8_t r) { return (focus==p && row==r)||(source==p && source_row==r); }
static uint8_t pile(uint8_t i) { uint8_t j,y,c,x;
 if(i<7) { x=1+i*5; y=9; if(!count[i]) gfx_card(x,9,255,marked(i,0),1); for(j=0;j<count[i];++j) { y=9+j; if(count[i]>17) { if(j<hidden[i]) y=9+j/2; else y=9+(hidden[i]+1)/2+j-hidden[i]; } if(y>25) y=25; c=254; if(j>=hidden[i]) c=cards[(uint16_t)i*52+j]; gfx_card(x,y,c,marked(i,j),j==count[i]-1 && y<25); } return y<25?y-6:y-8; }
 else if(i==7) gfx_card(1,3,ns?254:255,marked(7,0),1);
 else if(i==8) gfx_card(7,3,nw?waste[nw-1]:255,marked(8,0),1);
 else { c=255; if(foundation[i-9]) c=(i-9)*13+foundation[i-9]-1; gfx_card(17+(i-9)*5,3,c,marked(i,0),1); }
 return 3;
}
static void status(void) { if(won()) gfx_text(0,27,0,"YOU WIN! F2 NEW GAME"); else if(notice==1) gfx_text(0,27,0,"NO LEGAL FOUNDATION MOVE"); else if(notice==2) gfx_text(0,27,0,"FOUNDATION MOVE COMPLETE"); else if(notice==4) gfx_text(0,27,0,"MOVE UNDONE"); else if(notice==5) gfx_text(0,27,0,"NO MOVES TO UNDO"); else if(notice==3) gfx_text(0,27,0,"INVALID MOVE - TRY ANOTHER PILE"); else if(source!=255) gfx_text(0,27,0,"SELECT DESTINATION - ENTER TO MOVE"); else gfx_text(0,27,0,"ARROWS SELECT / ENTER PICK OR DRAW"); }
static void render(void) { uint8_t i; gfx_begin(); gfx_text(0,0,0," AHN SOLITAIRE 0.5.7 / KLONDIKE"); stats_draw(); for(i=0;i<13;++i) pile_height[i]=pile(i); gfx_text(1,6,0,"STK   WST"); for(i=0;i<4;++i) gfx_suit(18+i*5,6,i); status(); gfx_text(0,28,0,"TAB NEXT SPACE DRAW F6 MUSIC ESC CANCEL"); gfx_text(0,29,0,"F2 NEW F3 AUTO F4 SAFE F5 UNDO F10 EXIT"); gfx_present(); game_dirty=0; }
// Clear only the old footprint, then publish the union of old and new.
static void refresh_pile(uint8_t i) {
 uint8_t x,y,h,old=pile_height[i];
 if(i<7) { x=1+i*5; y=9; }
 else { y=3; if(i==7) x=1; else if(i==8) x=7; else x=17+(i-9)*5; }
 gfx_clear_region(x,y,4,old);
 h=pile(i); pile_height[i]=h;
 if(h<old) h=old;
 gfx_present_region(x,y,4,h);
}
static void refresh(uint8_t of,uint8_t orow,uint8_t os,uint8_t osrow,uint8_t on) {
 uint8_t i; uint16_t bit=1,changed=game_dirty,dirty=changed;
 game_dirty=0;
 // Selection changes invalidate both old and new owners, including overlap.
 if(of!=focus || orow!=row) { dirty|=(uint16_t)1<<of; dirty|=(uint16_t)1<<focus; }
 if(os!=source || osrow!=source_row) {
  if(os<13) dirty|=(uint16_t)1<<os;
  if(source<13) dirty|=(uint16_t)1<<source;
 }
 for(i=0;i<13;++i) { if(dirty&bit) refresh_pile(i); bit<<=1; }
 if(changed) {
  // Only game actions alter these values; changed cells alone reach VRAM.
  digits(6,score); digits(19,moves); gfx_text(6,1,0,stats+6);
  gfx_present_region(6,1,18,1);
 }
 if(on!=notice || os!=source || changed) {
  gfx_clear_region(0,27,40,1); status(); gfx_present_region(0,27,40,1);
 }
}
static void setrow(void) { row=0; if(focus<7) { column=focus; if(count[focus]) row=count[focus]-1; } }
static void horizontal(uint8_t right) {
 if(focus<7) { if(right) { if(focus<6) ++focus; } else if(focus) --focus; }
 else { if(right) { if(focus<12) ++focus; } else if(focus>7) --focus; }
 setrow();
}
static void vertical(uint8_t down) {
 if(focus<7) {
  if(down) { if(row+1<count[focus]) ++row; }
  else if(source==255 && row>hidden[focus]) --row;
  else { column=focus; if(focus==0) focus=7; else if(focus==1) focus=8; else if(focus<4) focus=9; else focus=focus+6; setrow(); }
 } else if(down) { if(focus==7) focus=0; else if(focus==8) focus=1; else if(focus==9) { focus=3; if(column==2) focus=2; } else focus=focus-6; setrow(); }
}
int main(void) { uint16_t k; uint8_t ext=0,br=0,of,orow,os,osrow,on,full; ahn8_text_reset(); gfx_init(); deal(seed); clock_reset(); render(); music_init(); while(1) { k=key_irq_pop(); clock_poll(); if(k==65534) { ext=0; br=0; continue; } if(k==65535) { ++seed; continue; } if(k==224) { ext=1; continue; } if(k==240) { br=1; continue; } if(!br) { of=focus; orow=row; os=source; osrow=source_row; on=notice; full=0; notice=0; if(!ext && k==9) break; if(!ext && k==6) { full=1; deal(seed); clock_reset(); music_reset(); source=255; focus=7; row=0; } else if(!ext && k==11) music_toggle(); else if(!ext && k==3) { if(undo()) { source=255; setrow(); notice=4; } else notice=5; } else if(!ext && k==118) source=255; else if(!ext && k==41) { draw_stock(); source=255; setrow(); } else if(!ext && k==4) { source=255; if(auto_foundation(focus,row)) notice=2; else notice=1; setrow(); } else if(!ext && k==12) { source=255; if(auto_safe()) notice=2; else notice=1; setrow(); } else if(!ext && k==13) { ++focus; if(focus==13) focus=0; setrow(); } else if(ext && k==107) horizontal(0); else if(ext && k==116) horizontal(1); else if(ext && k==117) vertical(0); else if(ext && k==114) vertical(1); else if(!ext && k==90) { if(focus==7) { draw_stock(); source=255; } else if(source==255) { if((focus<7 && count[focus]) || (focus==8 && nw) || (focus>=9 && foundation[focus-9])) { source=focus; source_row=row; } } else { if(transfer(source,source_row,focus)) { source=255; setrow(); } else if(source==focus) source=255; else notice=3; } } music_victory(won()); if(full) render(); else refresh(of,orow,os,osrow,on); } ext=0; br=0; } music_stop(); ahn8_text_reset(); return 0; }
