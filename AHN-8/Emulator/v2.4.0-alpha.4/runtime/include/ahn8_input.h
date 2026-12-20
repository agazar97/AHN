#pragma once
#include <ahn8.h>
#define AHN8_INPUT_EXTENDED 0x100
#define AHN8_INPUT_SHIFT 1
#define AHN8_INPUT_CONTROL 2
#define AHN8_INPUT_ALT 4
typedef struct Ahn8KeyEvent {uint16_t scan;uint8_t pressed;uint8_t modifiers;} Ahn8KeyEvent;
/* PS/2 set-2 events, 1=event, 0=empty. Do not mix with console_key. */
uint16_t ahn8_input_poll(Ahn8KeyEvent *event);
uint16_t ahn8_input_gamepad(uint16_t index);
