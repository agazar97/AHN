#ifndef AHN8_FS_H
#define AHN8_FS_H
#include <ahn8.h>
/* FAT32 foreground SDK. One directory or file cursor; constrained mutation profile. */
#define AHN8_FS_END 0x100
#define AHN8_FS_FORMAT 0x101
#define AHN8_FS_CHAIN 0x102
#define AHN8_FS_STATE 0x103
#define AHN8_FS_LIMIT 0x104
#define AHN8_FS_EXEC 0x105
#define AHN8_FS_CRC 0x106
#define AHN8_FS_DIRECTORY 0x10
#define AHN8_FS_NOT_FOUND 0x107
#define AHN8_FS_EXISTS 0x108
#define AHN8_FS_NO_SPACE 0x109
#define AHN8_FS_WRITE_PROFILE 0x10A
#define AHN8_FS_NOT_EMPTY 0x10B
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
/* Root only, 0..4096 bytes, no overwrite on create. See M8C5 spec. */
uint16_t ahn8_fs_create(const char *name,const uint8_t *data,uint16_t size);
uint16_t ahn8_fs_replace(const char *name,const uint8_t *data,uint16_t size);
uint16_t ahn8_fs_rename(const char *from,const char *to);
uint16_t ahn8_fs_remove(const char *name);
/* Generated FAT32 profile. dir=2 for root, otherwise the directory cluster.
   Only short names; rmdir refuses nonempty directories. */
uint16_t ahn8_fs_create_at(uint16_t dir,const char *name,const uint8_t *data,uint16_t size);
uint16_t ahn8_fs_replace_at(uint16_t dir,const char *name,const uint8_t *data,uint16_t size);
uint16_t ahn8_fs_rename_at(uint16_t dir,const char *from,const char *to);
uint16_t ahn8_fs_remove_at(uint16_t dir,const char *name);
uint16_t ahn8_fs_mkdir_at(uint16_t dir,const char *name);
uint16_t ahn8_fs_rmdir_at(uint16_t dir,const char *name);
uint16_t ahn8_fs_replace_banked_at(uint16_t dir,const char *name,uint16_t size);
uint16_t ahn8_fs_create_banked_at(uint16_t dir,const char *name,uint16_t size);
/* Load a validated A8X1/A8X2 file into scratch banks 0..6 and launch through ROM.
   A8X2 additionally stages bank 112..119 and requires BIOS 1.3.
   On successful transfer this never returns. On pre-copy error menu remains. */
uint16_t ahn8_exec(const Ahn8FsEntry *entry);
#endif
