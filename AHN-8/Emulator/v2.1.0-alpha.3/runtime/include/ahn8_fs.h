#ifndef AHN8_FS_H
#define AHN8_FS_H
#include <ahn8.h>
/* FAT32 read-only foreground SDK. One directory or file cursor. */
#define AHN8_FS_END 0x100
#define AHN8_FS_FORMAT 0x101
#define AHN8_FS_CHAIN 0x102
#define AHN8_FS_STATE 0x103
#define AHN8_FS_LIMIT 0x104
#define AHN8_FS_EXEC 0x105
#define AHN8_FS_CRC 0x106
#define AHN8_FS_DIRECTORY 0x10
typedef struct Ahn8FsEntry {
    char name[13];       /* uppercase short name including optional dot */
    uint8_t attributes;
    uint16_t cluster_low;
    uint16_t cluster_high;
    uint16_t size_low;
    uint16_t size_high;
} Ahn8FsEntry;
uint16_t ahn8_fs_mount(void);
uint16_t ahn8_fs_root(void);
uint16_t ahn8_fs_enter(const Ahn8FsEntry *entry);
uint16_t ahn8_fs_next(Ahn8FsEntry *entry);
uint16_t ahn8_fs_open(const Ahn8FsEntry *entry);
uint16_t ahn8_fs_read(uint8_t *buffer,uint16_t count,uint16_t *actual);
void ahn8_fs_close(void);
/* Load a validated A8X1 file into scratch banks 0..6 and launch through ROM.
   On successful transfer this never returns. On pre-copy error menu remains. */
uint16_t ahn8_exec(const Ahn8FsEntry *entry);
#endif
