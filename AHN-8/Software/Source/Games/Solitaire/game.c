#include "game.h"
uint8_t cards[364], count[7], hidden[7], stock[52], waste[52], ns,nw,foundation[4];
uint16_t moves,score,game_dirty;
static uint8_t head, depth;
static volatile uint8_t *history_slot(uint8_t slot) { return (volatile uint8_t *)(0xE000 + (uint16_t)(slot & 31)*76); }
static uint16_t history_bank(uint8_t slot) { return 24+(slot>>5); }
static void save(void) { volatile uint8_t *b; uint16_t old=ahn8_bank_current(); uint8_t i,j,k=0; if(ahn8_bank_select(history_bank(head))) { depth=0; return; } b=history_slot(head); for(i=0;i<7;++i) { b[k++]=count[i]; b[k++]=hidden[i]; } b[k++]=ns; b[k++]=nw; for(i=0;i<4;++i) b[k++]=foundation[i]; b[k++]=(uint8_t)moves; b[k++]=(uint8_t)(moves>>8); b[k++]=(uint8_t)score; b[k++]=(uint8_t)(score>>8); for(i=0;i<7;++i) for(j=0;j<count[i];++j) b[k++]=cards[(uint16_t)i*52+j]; for(i=0;i<ns;++i) b[k++]=stock[i]; for(i=0;i<nw;++i) b[k++]=waste[i]; ahn8_bank_select(old); head=(head+1)&127; if(depth<128) ++depth; }
uint8_t undo(void) { volatile uint8_t *b; uint16_t old; uint8_t i,j,k=0,slot; if(!depth) return 0; slot=(head+127)&127; old=ahn8_bank_current(); if(ahn8_bank_select(history_bank(slot))) return 0; head=slot; --depth; b=history_slot(head); for(i=0;i<7;++i) { count[i]=b[k++]; hidden[i]=b[k++]; } ns=b[k++]; nw=b[k++]; for(i=0;i<4;++i) foundation[i]=b[k++]; moves=b[k++]; moves|=(uint16_t)b[k++]<<8; score=b[k++]; score|=(uint16_t)b[k++]<<8; for(i=0;i<7;++i) for(j=0;j<count[i];++j) cards[(uint16_t)i*52+j]=b[k++]; for(i=0;i<ns;++i) stock[i]=b[k++]; for(i=0;i<nw;++i) waste[i]=b[k++]; ahn8_bank_select(old); game_dirty=8191; return 1; }
static void points(uint8_t n) { if(score<=65535-n) score+=n; }
static void penalty(uint8_t n) { if(score>=n) score-=n; else score=0; }
static uint8_t deck[52];
static uint16_t rng;
static uint16_t next(void) { rng ^= rng<<7; rng ^= rng>>9; rng ^= rng<<8; return rng; }
static uint8_t rank(uint8_t c) { return c%13; }
static uint8_t suit(uint8_t c) { return c/13; }
static uint8_t red(uint8_t c) { return suit(c)&1; }
void deal(uint16_t seed) {
 uint8_t i,j,t,k=0; rng=seed; if(!rng) rng=1;
 for(i=0;i<52;++i) deck[i]=i;
 for(i=51;i>0;--i) { j=next()%(i+1); t=deck[i]; deck[i]=deck[j]; deck[j]=t; }
 for(i=0;i<7;++i) { count[i]=i+1; hidden[i]=i; for(j=0;j<=i;++j) cards[(uint16_t)i*52+j]=deck[k++]; }
 ns=0; nw=0; while(k<52) stock[ns++]=deck[k++];
 for(i=0;i<4;++i) foundation[i]=0; moves=0; score=0; head=0; depth=0; game_dirty=8191;
}
void draw_stock(void) { if(ns) { save(); waste[nw++]=stock[--ns]; ++moves; game_dirty|=384; } else if(nw) { save(); penalty(20); while(nw) stock[ns++]=waste[--nw]; ++moves; game_dirty|=384; } }
uint8_t transfer(uint8_t src,uint8_t row,uint8_t dst) {
 uint8_t c,n=1,i,b; uint16_t a=0,d=0;
 if(src==dst || dst==7 || dst==8 || dst>12) return 0;
 if(src<7) { if(row<hidden[src] || row>=count[src]) return 0; a=(uint16_t)src*52+row; c=cards[a]; n=count[src]-row; }
 else if(src==8) { if(!nw) return 0; c=waste[nw-1]; }
 else if(src>=9 && src<=12) { if(!foundation[src-9]) return 0; c=(src-9)*13+foundation[src-9]-1; }
 else return 0;
 if(dst<7) { d=(uint16_t)dst*52+count[dst]; if(count[dst]) { b=cards[d-1]; if(rank(b)!=rank(c)+1 || red(b)==red(c)) return 0; } else if(rank(c)!=12) return 0;
 save(); if(src==8) points(5); if(src>=9) penalty(15);
 if(src<7) { for(i=0;i<n;++i) cards[d+i]=cards[a+i]; } else cards[d]=c; count[dst]+=n;
 } else { if(n!=1 || suit(c)!=dst-9 || rank(c)!=foundation[dst-9]) return 0; save(); points(10); ++foundation[dst-9]; }
 if(src<7) { count[src]=row; if(hidden[src] && hidden[src]==row) { --hidden[src]; points(5); } } else if(src==8) --nw; else --foundation[src-9];
 ++moves; game_dirty|=(uint16_t)1<<src; game_dirty|=(uint16_t)1<<dst; return 1;
}
uint8_t won(void) { return foundation[0]+foundation[1]+foundation[2]+foundation[3]==52; }

uint8_t auto_foundation(uint8_t src, uint8_t row) {
 uint8_t c;
 if(src<7) { if(!count[src] || row!=count[src]-1 || row<hidden[src]) return 0; c=cards[(uint16_t)src*52+row]; }
 else if(src==8 && nw) c=waste[nw-1]; else return 0;
 return transfer(src,row,9+suit(c));
}
uint8_t auto_safe(void) {
 uint8_t i,c,r,s,j,ok,total=0,changed=1;
 while(changed) { changed=0;
  for(i=0;i<8;++i) {
   if(i==7) { if(!nw) continue; c=waste[nw-1]; }
   else { if(!count[i]) continue; c=cards[(uint16_t)i*52+count[i]-1]; }
   r=rank(c); s=suit(c); ok=1;
   if(r>1) { for(j=0;j<4;++j) { if((j&1)!=(s&1) && foundation[j]<r) ok=0; } }
   if(ok) { if(i==7) ok=auto_foundation(8,0); else ok=auto_foundation(i,count[i]-1); if(ok) { ++total; changed=1; } }
  }
 }
 return total;
}
