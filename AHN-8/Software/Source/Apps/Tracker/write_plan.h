#ifndef WRITE_PLAN_H
#define WRITE_PLAN_H
#include <stdint.h>
#define FS_PLAN_EXISTS 0x7401
#define FS_PLAN_FULL 0x7402
#define FS_PLAN_MIRROR 0x7403
#define FS_PLAN_NAME 0x7404
#define FS_PLAN_INVALID 0x7405
extern uint8_t fs_replace;
extern uint16_t fs_old_clusters[9];
extern uint16_t fs_plan_clusters[9],fs_plan_dir_offset,fs_plan_result;
/* Read-only plan for a new AHM in the first root sector. */
uint16_t fs_plan_new(const uint8_t *name);
/* Generate one padded data sector in the shared sector buffer. */
uint16_t fs_plan_data(uint16_t index);
#endif
