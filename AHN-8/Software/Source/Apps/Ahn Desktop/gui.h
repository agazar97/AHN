#ifndef GUI_H
#define GUI_H
#include <stdint.h>
#include <ahn8.h>
#include <ahn8_console.h>
#define MAX_WINDOWS 8
#define WELCOME 1
#define DEMO 2
#define DISK 3
#define ABOUT 4
#define BLACK 0
#define WHITE 1
#define FACE 2
#define SHADE 3
#define LIGHT 4
#define TEAL 5
#define BLUE 6
#define NAVY 7
#define YELLOW 8
#define GREEN 9
#define INK 10
#define RED 11
typedef struct {int16_t x,y,w,h,rx,ry,rw,rh;uint8_t kind,hidden,max;} Window;
extern Window win[8];
extern uint8_t order[8],count,active,menu,modal,focus,dark,sound,volume,scroll,editing,drag,quit;
extern int16_t px,py,dx,dy,dw,dh;
extern char name[16];
extern uint8_t ready;
extern int16_t cx0,cy0,cx1,cy1;
void clip(int16_t x,int16_t y,int16_t w,int16_t h);
void fill(int16_t x,int16_t y,int16_t w,int16_t h,uint8_t c);
void frame(int16_t x,int16_t y,int16_t w,int16_t h,uint8_t c);
void bevel(int16_t x,int16_t y,int16_t w,int16_t h,uint8_t down);
void label(int16_t x,int16_t y,const char *s,uint8_t fg,uint8_t bg);
void button(int16_t x,int16_t y,int16_t w,const char *s,uint8_t selected);
void check(int16_t x,int16_t y,const char *s,uint8_t on,uint8_t selected,uint8_t radio);
void slider(int16_t x,int16_t y,int16_t w,uint8_t val,uint8_t selected);
void paint_content(uint8_t kind,int16_t x,int16_t y,int16_t w,int16_t h);
void paint_desktop(void);
void paint_popup(void);
void repaint(int16_t x,int16_t y,int16_t w,int16_t h);
void redraw(void);
void invalidate_window(uint8_t id);
void invalidate_control(uint8_t f);
void set_menu(uint8_t m);
void open_window(uint8_t kind);
void raise_window(uint8_t id);
void close_window(uint8_t id);
void minimize_window(uint8_t id);
void maximize_window(uint8_t id);
void click(void);
void key_event(uint16_t k);
void move_pointer(int16_t x,int16_t y);
void init_video(void);
void set_theme(void);
void beep(void);
void begin_drag(uint8_t mode);
void adjust(int16_t x,int16_t y);
void action(uint8_t f);
void menu_click(void);
#endif
