#pragma once
#include <stdint.h>
#include <stdbool.h>
#include <stddef.h>
// Supplied by hardware or the native test.
void send_bytes(const uint8_t *bytes,size_t n);
void keyboard_leds(uint8_t set2);
void bridge_byte(uint8_t byte,uint32_t ms);
void keyboard_connected(bool present);
void keyboard_report(const uint8_t *data,size_t len);
void announce(void);
typedef struct {
 uint16_t bit;
 uint8_t width,usage;
 int32_t min,max;
} Field;
typedef struct {
 Field fields[15];
 uint8_t id,n;
 uint16_t state;
 bool connected;
} Pad;
extern Pad pads[2];
bool pad_mount(unsigned p,const uint8_t *desc,size_t size);
void pad_remove(unsigned p);
void pad_report(unsigned p,const uint8_t *data,size_t size);
