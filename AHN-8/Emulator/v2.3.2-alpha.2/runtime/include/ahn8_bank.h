#ifndef AHN8_BANK_H
#define AHN8_BANK_H
#include <ahn8.h>
/* Safe data bank transfers, foreground only. Banks 16..111 and 120+;
   no access to BIOS, filesystem scratch or overlay banks. Transfers
   never cross a 4 KiB bank, and restore the bank selector on return. */
uint16_t ahn8_bank_read(uint16_t bank,uint16_t offset,uint8_t *dst,uint16_t count);
uint16_t ahn8_bank_write(uint16_t bank,uint16_t offset,const uint8_t *src,uint16_t count);
uint16_t ahn8_bank_fill(uint16_t bank,uint16_t offset,uint8_t value,uint16_t count);
#endif
