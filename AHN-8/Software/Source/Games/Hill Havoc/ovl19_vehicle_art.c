#include "game.h"
extern void car_art0(void);
extern void car_art1(void);
extern void car_art2(void);
extern void car_art3(void);
extern void car_art4(void);
void vehicle_art(void){if(vehicle==0)car_art0();else if(vehicle==1)car_art1();else if(vehicle==2)car_art2();else if(vehicle==3)car_art3();else car_art4();}
