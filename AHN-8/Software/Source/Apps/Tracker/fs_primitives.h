#ifndef FS_PRIMITIVES_H
#define FS_PRIMITIVES_H
#include <stdint.h>
void fs_copy(const uint8_t *src,uint8_t *dst,uint16_t count);
uint16_t fs_sd_read(uint16_t lo,uint16_t hi,uint8_t *dst);
uint16_t fs_mbr_probe(uint8_t *sector);
uint16_t fs_bpb_check(uint8_t *sector);
uint16_t fs_dir_scan(uint8_t *sector,const uint8_t *name);
uint16_t fs_fat_decode(uint16_t lo,uint16_t hi,uint16_t mirror_lo,uint16_t mirror_hi,uint16_t current);
uint16_t fs_sd_write(uint16_t lo,uint16_t hi,uint8_t *src);
#endif
