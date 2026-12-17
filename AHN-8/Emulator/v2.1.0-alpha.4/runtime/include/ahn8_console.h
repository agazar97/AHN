#ifndef AHN8_CONSOLE_H
#define AHN8_CONSOLE_H
#include <ahn8.h>
/* Native text console, 40 columns, 29 scrolling rows plus title, one instance. */
void ahn8_console_clear(void);
void ahn8_console_put(uint8_t c);
void ahn8_console_print(const char *text);
void ahn8_console_hex(uint16_t value);
void ahn8_console_backspace(void);
/* Nonblocking US physical-layout PS/2 set-2 decoder. 0 = no character.
   Make events only, shift and caps lock; Enter=10, Backspace=8, Escape=27. */
uint16_t ahn8_console_key(void);
#endif
