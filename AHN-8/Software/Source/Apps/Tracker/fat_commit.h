#ifndef FAT_COMMIT_H
#define FAT_COMMIT_H
#include <stdint.h>
extern uint16_t fs_fat_committed,fs_fat_released,fs_fat_phase;
uint16_t fs_create_ahm(const uint8_t *name);
#endif
