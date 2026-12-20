#ifndef COMMANDER_H
#define COMMANDER_H
#include <ahn8.h>
#include <ahn8_bank.h>
#define MAX_ENTRIES 256
#define ENTRY_BYTES 32
#define EOC 0x0FFFFFFFUL
#define ERR_FORMAT 0x7201
#define ERR_CHAIN 0x7202
#define ERR_MISSING 0x7203
#define ERR_EXISTS 0x7204
#define ERR_SPACE 0x7205
#define ERR_PROTECT 0x7206
#define ERR_CANCEL 0x7207
#define ERR_VERIFY 0x7208
#define ERR_LIMIT 0x7209
#define ERR_NOTEMPTY 0x720A
extern uint8_t sector[512],transfer[512],write_locked;
extern uint32_t last_cluster,data_start,fat_start,fat_size,alloc_hint;
extern uint16_t counts[2],cursor[2],top[2],dir_result[2],marked[2];
extern uint8_t limited[2],active,depth[2],sort_mode[2],entry[32],selected[32];
extern uint32_t paths[32],marked_bytes[2];
extern char path_names[416];
extern uint16_t commander_mount_result,commander_operation_result,viewer_result;
uint16_t disk_mount(void);
uint32_t get32(const uint8_t *p);
uint32_t entry_cluster(const uint8_t *e);
void set_cluster(uint8_t *e,uint32_t c);
uint16_t get16(const uint8_t *p);
void put32(uint8_t *p,uint32_t n);
void put16(uint8_t *p,uint16_t n);
void bytes_copy(const uint8_t *src,uint8_t *dst,uint16_t n);
void bytes_zero(uint8_t *p,uint16_t n);
uint8_t equal(const uint8_t *a,const uint8_t *b,uint16_t n);
uint8_t legal(uint32_t c);
uint16_t read_sector(uint32_t lba,uint8_t *p);
uint16_t write_sector(uint32_t lba);
uint16_t read_cluster(uint32_t c);
uint16_t fat_get(uint32_t c,uint32_t *next);
uint16_t fat_set(uint32_t c,uint32_t expected,uint32_t value);
uint16_t allocate(uint32_t *c);
uint16_t check_space(uint32_t need);
uint16_t release_chain(uint32_t c);
uint16_t invalidate_info(void);
uint16_t validate_file(const uint8_t *e,uint32_t *tail);
uint16_t find_entry(uint32_t dir,const uint8_t *name,uint32_t *cl,uint16_t *pos,uint8_t *lfn);
uint16_t make_slot(uint32_t dir,uint32_t *cl,uint16_t *pos);
uint16_t publish(uint32_t cl,uint16_t pos,const uint8_t *e);
uint16_t dir_create(uint32_t dir,const uint8_t *name);
uint16_t rename_entry(uint32_t dir,const uint8_t *old,const uint8_t *name);
uint16_t delete_entry(uint32_t dir,const uint8_t *old);
uint16_t copy_file(uint32_t src,uint32_t dst,const uint8_t *old,uint8_t overwrite);
uint16_t dir_read(uint8_t p,uint32_t dir);
uint16_t cache_read(uint8_t p,uint16_t i,uint8_t *e);
uint16_t cache_write(uint8_t p,uint16_t i,const uint8_t *e);
uint16_t sort_panel(uint8_t p);
void mark_toggle(uint8_t p,uint16_t i);
void mark_all(uint8_t p);
uint32_t current(uint8_t p);
void refresh(uint8_t p);
void display_name(const uint8_t *e,char *name);
void decimal(uint32_t n,char *out);
uint16_t key_poll(void);
uint16_t key_wait(void);
void progress(uint32_t done,uint32_t total);
void operation(uint8_t op);
void viewer_open(uint8_t *e);
void draw_panel(uint8_t p);
void draw_status(void);
void set_status(const char *s,uint16_t r);
void chrome(void);
uint8_t key_char(uint16_t k);
uint8_t askname(uint8_t rename,uint8_t *raw);
uint8_t confirm(const char *title,const uint8_t *e);
uint16_t store_file(uint32_t dst,uint8_t *e,uint32_t source,uint32_t tail,uint8_t overwrite);
uint16_t index_file(uint32_t cl,uint16_t need);
uint16_t indexed_read(uint32_t offset,uint8_t *p,uint16_t n);
void screen_clear(void);
void editor_open(uint8_t create);
void tools_menu(uint16_t k);
void load_settings(void);
void launch_app(uint8_t *e);
uint16_t free_bytes(uint32_t *out);
uint16_t launch_file(const uint8_t *e);
uint16_t launch_named(const uint8_t *name);
uint16_t mailbox_write(uint8_t mode);
uint8_t mailbox_read(void);
void mailbox_clear(void);
extern uint8_t mailbox_mode;
uint8_t query(char *out,uint8_t max,const char *label);
void open_tool(uint8_t mode);
#endif
