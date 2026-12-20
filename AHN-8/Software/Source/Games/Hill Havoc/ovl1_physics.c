#include "game.h"
int spring(int compression,int speed){int f;if(compression<0)return 0;f=compression/spring_rate+speed/(8-upgrades[1]);if(f<0)f=0;if(f>16)f=16;return f;}
int wave(int t){if(t>63)t-=128;if(t<-64)t+=128;if(t>32)t=64-t;if(t<-32)t=-64-t;return t;}
void physics(uint16_t p){
 int a,b,fr,rr,old,n,d,target,c,dx,off,roof,force,power;uint16_t next;uint8_t contact;
 old=x>>3;d=wave(tilt);c=wave(tilt+32);dx=c/4;off=ride_height*c/32;
 a=ground(old-dx);b=ground(old+dx);
 rear=(y>>3)+off-d/4-a;front=(y>>3)+off+d/4-b;
 rr=spring(rear,vy-spin);fr=spring(front,vy+spin);if(c<8){rr=0;fr=0;}contact=c>=8&&(rear>=0||front>=0);
 if(contact){
 if(fuel&&(p&(AHN8_PAD_RIGHT|AHN8_PAD_A))){power=drive_power+upgrades[0]+2;if(b<a)power+=(grip+upgrades[2]*2+terrain_grip)/5;if(vx<0)power+=2;vx+=power;fuel--;}
 else if(p&(AHN8_PAD_LEFT|AHN8_PAD_B)){if(vx>0){vx-=4;if(vx<0)vx=0;}else vx--;}
 else { }
 force=(b-a)*gravity/24;if(force>3)force=3;if(force<-3)force=-3;vx+=force;target=(b-a);if(target>24)target=24;if(target<-24)target=-24;spin+=(target-tilt)/6;spin+=(rr-fr)/12;spin=spin/2;if(spin==0){if(target-tilt>3)spin=1;if(target-tilt<-3)spin=-1;}if(spin>3)spin=3;if(spin<-3)spin=-3;
 }else{if(p&AHN8_PAD_UP){if(spin>-4)spin--;}else if(p&AHN8_PAD_DOWN){if(spin<4)spin++;}else{if(spin>0)spin--;if(spin<0)spin++;}}
 if(!(fuel&&(p&(AHN8_PAD_RIGHT|AHN8_PAD_A)))&&!(p&(AHN8_PAD_LEFT|AHN8_PAD_B))){force=1;if(contact)force=2;if(vx>0){force+=vx/24;if(vx<=force)vx=0;else vx-=force;}else if(vx<0){force+=(-vx)/24;if(-vx<=force)vx=0;else vx+=force;}}
 if(vx>top_speed+upgrades[0]*4)vx=top_speed+upgrades[0]*4;if(vx<-20)vx=-20;if(spin>4)spin=4;if(spin<-4)spin=-4;
 tilt+=spin;if(tilt>63)tilt-=128;if(tilt<-64)tilt+=128;
 x+=vx;if(x<160){x=160;vx=0;}if(x>30000){dead=2;return;}
 vy+=gravity;vy-=rr+fr;if(vy>80)vy=80;if(vy<-64)vy=-64;y+=vy;
 n=x>>3;d=wave(tilt);c=wave(tilt+32);dx=c/4;off=ride_height*c/32; a=ground(n-dx);b=ground(n+dx);
 rear=(y>>3)+off-d/4-a;front=(y>>3)+off+d/4-b;
 if(c<8){rear=0;front=0;}
 roof=(y>>3)-c/4-ground(n+d/4);
 if(c<0&&roof>=0){y-=roof*8;vx=0;vy=0;spin=0;dead=1;}
 target=rear;if(front>target)target=front;if(target>8){y-=(target-8)*8;if(vy>0)vy=0;}
 if(rear<0)rear=0;if(front<0)front=0;if(rear>8)rear=8;if(front>8)front=8;
 if(n>best)best=n;
 next=0;if(n>112)next=n-112;old=camera>>3;camera=next;
 while(old<(camera>>3)){old++;draw_column(old+40);}while(old>(camera>>3)){old--;draw_column(old);}ahn8_scroll(camera&511,0);
}
