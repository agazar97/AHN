#include "state.h"
const uint8_t pits[6][6]={
 {21,22,45,46,77,78},{17,18,38,39,65,66},{25,26,52,53,88,89},
 {19,20,47,48,83,84},{24,25,55,56,90,91},{28,29,60,61,97,98}};
const uint8_t platforms[6][8]={
 {8,16,32,40,56,72,88,104},{8,24,32,48,56,80,96,104},
 {8,16,40,48,64,72,96,104},{8,16,32,48,64,80,96,104},
 {8,16,32,40,64,72,96,104},{8,16,32,40,56,72,88,104}};
const uint8_t heights[6][8]={
 {21,17,19,15,20,17,14,20},{19,15,20,17,14,19,16,21},
 {21,18,14,19,16,20,15,18},{21,18,16,20,16,17,14,20},
 {20,17,19,15,20,16,18,15},{18,14,17,21,15,18,14,20}};
uint8_t ground_row(uint16_t x){uint8_t i,r;if(x>=120)return 26;for(i=0;i<6;i++)if(x==pits[level][i])return 30;r=(level%3)*4;if(x>=28+r&&x<36+r)return 23;if(x>=36+r&&x<40+r)return 24;if(x>=50+r&&x<56+r)return 24;if(x>=84+r&&x<94+r)return 22;if(x>=94+r&&x<100+r)return 24;return 26;}
uint8_t coin_tile(uint16_t x,uint8_t y){uint8_t i;for(i=0;i<8;i++){if(x==platforms[level][i]+2&&y==heights[level][i]-1&&!collected[x/8])return 1;}return 0;}
uint8_t terrain(uint16_t x,uint8_t y){uint8_t i,a,h;if(y>=ground_row(x))return 1;for(i=0;i<8;i++){a=platforms[level][i];h=heights[level][i];if(y==h&&x>=a&&x<=a+3+(i&1))return 2;if(y==h-3&&x==a+2&&!broken[x/8])return 7;}return 0;}
