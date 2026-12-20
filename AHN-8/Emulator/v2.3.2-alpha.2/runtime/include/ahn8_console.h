#ifndef AHN8_CONSOLE_H
#define AHN8_CONSOLE_H
#include <ahn8.h>
#define AHN8_KEY_LEFT 0x101
#define AHN8_KEY_RIGHT 0x102
#define AHN8_KEY_UP 0x103
#define AHN8_KEY_DOWN 0x104
#define AHN8_KEY_HOME 0x105
#define AHN8_KEY_END 0x106
#define AHN8_KEY_DELETE 0x107
#define AHN8_KEY_F2 0x108
#define AHN8_KEY_F1 0x109
#define AHN8_KEY_F3 0x10A
#define AHN8_KEY_INSERT 0x10B
#define AHN8_KEY_PAGEUP 0x10C
#define AHN8_KEY_PAGEDOWN 0x10D
#define AHN8_KEYBOARD_US 0
#define AHN8_KEYBOARD_ES 1
#define AHN8_KEYBOARD_HU 2
/* Application console: 40x30, lazy native font initialization. */
#define ahn8_console_clear ahn8_console2_clear
#define ahn8_console_put ahn8_console2_put
#define ahn8_console_print ahn8_console2_print
#define ahn8_console_hex ahn8_console2_hex
#define ahn8_console_backspace ahn8_console2_backspace
#define ahn8_console_key ahn8_console2_key
void ahn8_console_clear(void);
void ahn8_console_put(uint8_t c);
void ahn8_console_print(const char *text);
void ahn8_console_hex(uint16_t value);
void ahn8_console_backspace(void);
uint16_t ahn8_console_key(void);
void ahn8_console_println(const char *text);
void ahn8_console_print_int(int16_t value);
void ahn8_console_print_uint(uint16_t value);
uint16_t ahn8_console_set_cursor(uint16_t x,uint16_t y);
void ahn8_console_get_cursor(uint16_t *x,uint16_t *y);
uint16_t ahn8_console_set_color(uint16_t palette);
uint16_t ahn8_console_readline(char *buffer,uint16_t capacity);
uint16_t ahn8_console_set_layout(uint16_t layout);
uint16_t ahn8_console_modifiers(void);
int ahn8_console_printf(const char *format,...);
#endif
