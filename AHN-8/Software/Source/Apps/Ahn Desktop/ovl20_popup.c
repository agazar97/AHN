#include "gui.h"
void paint_popup(void){
 if(menu){
  if(menu==1){
   bevel(2,16,116,76,0);label(8,22,"1 GUI demo",INK,FACE);
   label(8,36,"2 Disk",INK,FACE);label(8,50,"3 About",INK,FACE);label(8,64,"4 Exit desktop",INK,FACE);
  }else if(menu==2){
   bevel(46,16,116,86,0);label(52,22,"1 Move",INK,FACE);label(52,36,"2 Resize",INK,FACE);
   label(52,50,"3 Minimize",INK,FACE);label(52,64,"4 Max / restore",INK,FACE);label(52,78,"5 Close",INK,FACE);
  }else{
   bevel(102,16,132,34,0);label(108,22,"1 About AHN Desktop",INK,FACE);label(108,36,"2 Keyboard help",INK,FACE);
  }
 }
 if(modal){
  fill(54,80,216,88,BLACK);bevel(50,76,216,88,0);fill(54,80,208,13,BLUE);
  label(60,83,modal==2?"Keyboard help":"AHN Desktop",WHITE,BLUE);
  if(modal==2){label(60,102,"Arrows move pointer",INK,FACE);label(60,113,"Enter click / Tab focus",INK,FACE);}
  else if(modal==3){label(60,102,"Session settings applied",INK,FACE);label(60,114,"Not saved to disk.",INK,FACE);}
  else{label(60,102,"Hello from AHN Desktop!",INK,FACE);label(60,114,name,INK,FACE);}
  button(130,140,56,"OK",1);
 }
}
