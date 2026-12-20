#include "gui.h"
void menu_click(void){
 uint8_t m,r;m=menu;set_menu(0);
 if(py<20){return;}r=(py-20)/14;
 if(m==1&&px<118){if(r==0)open_window(DEMO);else if(r==1)open_window(DISK);else if(r==2)open_window(ABOUT);else if(r==3)quit=1;return;}
 if(m==2&&px>=46&&px<162&&active<8){if(r==0)begin_drag(1);else if(r==1)begin_drag(2);else if(r==2)minimize_window(active);else if(r==3)maximize_window(active);else if(r==4)close_window(active);return;}
 if(m==3&&px>=102&&px<234){if(r==0)open_window(ABOUT);else {modal=2;dirty_modal();}return;}
}
