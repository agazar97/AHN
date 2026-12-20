#ifndef FILESYSTEM_H
#define FILESYSTEM_H
#include <stdint.h>
#define FS_OK 0
#define FS_BAD_BPB 0x7201
#define FS_BAD_PROFILE 0x7202
#define FS_NOT_FOUND 0x7203
#define FS_BAD_CHAIN 0x7204
#define FS_DIRECTORY_LIMIT 0x7205
#define FS_NOT_READY 0x72FF
#define FS_CAPACITY 0x7301
extern uint16_t fs_disk_result,fs_mount_result,fs_lookup_result;
extern uint16_t fs_found_cluster,fs_found_size_lo,fs_found_size_hi,fs_read_bytes;
uint16_t fs_mount(void);
/* name points to exactly 11 readable, uppercase, space-padded FAT name bytes. */
uint16_t fs_lookup(const uint8_t *name);
/* Exclusive, immutable disk required during both passes. 7801 means apply failed. */
uint16_t fs_load_ahm(const uint8_t *name);
#endif
