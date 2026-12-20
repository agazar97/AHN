#ifndef SPACE_CHICKEN_H
#define SPACE_CHICKEN_H
#include <stdint.h>
#include <ahn8.h>
#include <ahn8_console.h>
#define CHICKENS 12
#define SHOTS 12
#define POWER_FIRST 2
#define POWER_LAST 6
extern uint8_t weapon,rapid,shield;
#define DROPS 8
typedef struct {int16_t x,y;uint8_t alive,phase,kind,hp;} Chicken;
typedef struct {int16_t x,y;uint8_t active,type;} Object;
extern Chicken chickens[CHICKENS];
extern Object shots[SHOTS],drops[DROPS];
extern int16_t player_x;
extern uint8_t level,lives,remaining,mode,invuln,fire_cd;
extern uint16_t score,tick;
extern uint8_t combo,combo_time,perfect_wave,bonus_time;
extern uint8_t boss_hp,boss_max,boss_phase,boss_warning,boss_kind;
extern int16_t boss_x,boss_y;
void boss_init(void);
void boss_step(void);
uint8_t boss_hit(int16_t x,int16_t y);
void boss_damage(uint8_t damage);
void boss_upload(void);
void score_add(uint16_t points);
extern volatile uint8_t music_enabled;
void graphics_init(void);
void effects_reset(void);
void effects_spawn(int16_t x,int16_t y,uint8_t kind);
void effects_step(void);
void effects_draw(void);
void graphics_effect(uint8_t i,int16_t x,int16_t y,uint16_t tile,uint8_t on);
void graphics_level_banner(uint8_t show);
extern uint8_t transition;
void graphics_frame(void);
void graphics_status(void);
void graphics_message(const char *a,const char *b);
uint8_t game_clock(void);
void music_init(void);
void music_title(void);
void graphics_title(uint16_t frame);
void music_shutdown(void);
void music_toggle(void);
void music_sfx(uint8_t kind);
void game_new(void);
void game_level(void);
void game_step(uint16_t input);
uint16_t game_input(void);
#endif
