#pragma once
#include <ahn8_fs.h>
#define AHN8_FILE_READ 0
#define AHN8_FILE_WRITE 1
/* One active handle (1), 0 on open failure. Root short-name writes <=16384 bytes, using expansion banks 8..11;
   reads traverse short-name directories, seek absolute 32-bit offset. */
uint16_t ahn8_file_open(const char *path,uint16_t mode);
uint16_t ahn8_file_read(uint16_t handle,uint8_t *buffer,uint16_t count,uint16_t *actual);
uint16_t ahn8_file_write(uint16_t handle,const uint8_t *buffer,uint16_t count);
uint16_t ahn8_file_seek(uint16_t handle,uint32_t position);
uint32_t ahn8_file_tell(uint16_t handle);
uint16_t ahn8_file_close(uint16_t handle);
uint16_t ahn8_file_error(void);
/* Call with no open file; root only, generated FAT32 profile. */
uint16_t ahn8_file_rename(const char *from,const char *to);
uint16_t ahn8_file_remove(const char *name);
