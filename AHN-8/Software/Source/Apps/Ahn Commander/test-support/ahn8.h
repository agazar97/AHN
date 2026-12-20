#include <stdint.h>
uint16_t ahn8_sd_init(void);
uint16_t ahn8_sd_capacity(uint16_t half);
uint16_t ahn8_sd_read(uint16_t lo,uint16_t hi,uint8_t *p);
uint16_t ahn8_sd_write(uint16_t lo,uint16_t hi,const uint8_t *p);
