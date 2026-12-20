#pragma once
#include <stdint.h>
/* Small target formatter: %d %u %x %X %c %s %% and optional width / zero padding.
   Up to eight 16-bit values or pointers; no floats, length modifiers or %n. */
int snprintf(char *buffer,uint16_t size,const char *format,...);
/* BIOS/SDK target only; console output. */
int printf(const char *format,...);
int puts(const char *text);
int putchar(int c);
