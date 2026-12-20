#include "gui.h"
void paint_region(int16_t x,int16_t y,int16_t w,int16_t h);
void repaint(int16_t x,int16_t y,int16_t w,int16_t h){
 int16_t r,b;uint8_t i,j;
 if(w<=0||h<=0)return;
 r=x+w;b=y+h;if(x<0)x=0;if(y<0)y=0;if(r>320)r=320;if(b>240)b=240;
 x=x&~1;r=(r+1)&~1;if(x>=r||y>=b)return;
 // Merge only rectangles with equal spans, or containment; avoid large empty unions.
 i=0;while(i<pending){
  if((x>=qx[i]&&r<=qr[i]&&y>=qy[i]&&b<=qb[i]))return;
  if((x<=qx[i]&&r>=qr[i]&&y<=qy[i]&&b>=qb[i])||
     (x==qx[i]&&r==qr[i]&&y<=qb[i]&&b>=qy[i])||
     (y==qy[i]&&b==qb[i]&&x<=qr[i]&&r>=qx[i])){
   if(qx[i]<x)x=qx[i];if(qy[i]<y)y=qy[i];if(qr[i]>r)r=qr[i];if(qb[i]>b)b=qb[i];
   pending--;for(j=i;j<pending;j++){qx[j]=qx[j+1];qy[j]=qy[j+1];qr[j]=qr[j+1];qb[j]=qb[j+1];}i=0;
  }else i++;
 }
 if(pending==DAMAGE_MAX){pending=0;x=0;y=0;r=320;b=240;}
 qx[pending]=x;qy[pending]=y;qr[pending]=r;qb[pending]=b;pending++;
}
void flush_damage(void){
 uint8_t i;if(!pending)return;damage_passes++;
 for(i=0;i<pending;i++){
  damage_regions++;if(qx[i]==0&&qy[i]==0&&qr[i]==320&&qb[i]==240)damage_full++;
  paint_region(qx[i],qy[i],qr[i]-qx[i],qb[i]-qy[i]);
 }
 pending=0;
}
