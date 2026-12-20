#ifndef GAME_H
#define GAME_H
#include <stdint.h>
#include <ahn8.h>
#include <ahn8_console.h>
void art_init(void);
void tile_at(uint8_t x,uint8_t y,uint8_t t);
void sprite(uint8_t slot,int x,int y,uint8_t pat,uint8_t ctrl,uint8_t flip);
void clear_sprites(void);
void text_at(uint8_t x,uint8_t y,const char *s);
int ground(int x);
void draw_column(uint16_t x);
void reset(void);
void physics(uint16_t p);
void render(void);
extern int x,y,vx,vy,tilt,spin;
extern int rear,front;
extern uint16_t camera,coins,fuel,best;
extern uint8_t dead,tick;
void audio_init(void);
void audio_update(uint16_t pad);
void audio_shutdown(void);
extern volatile uint8_t fx_pending;
void items_reset(void);
void items_step(void);
void items_draw(void);
extern uint16_t stunt;
extern uint8_t upgrades[4];
extern uint16_t wallet,capacity;
void garage(void);
void load_garage(void);
void save_garage(void);
extern uint8_t vehicle,owned,vehicle_upgrades[20];
extern int drive_power,top_speed,grip,spring_rate,ride_height;
void vehicle_setup(void);
void vehicle_art(void);
void vehicle_menu(void);
extern uint8_t environment;
extern int gravity,terrain_grip;
void environment_menu(void);
void environment_setup(void);
#endif
