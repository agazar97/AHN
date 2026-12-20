#pragma once
#include <ahn8_console.h>
void ahn8_sys_clear(void);
void ahn8_sys_put(uint8_t c);
void ahn8_sys_print(const char *text);
void ahn8_sys_hex(uint16_t value);
void ahn8_sys_backspace(void);
void ahn8_sys_print_uint(uint16_t v);
uint16_t ahn8_sys_set_color(uint16_t palette);
