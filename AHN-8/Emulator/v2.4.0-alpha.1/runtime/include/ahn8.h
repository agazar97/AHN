#ifndef AHN8_H
#define AHN8_H
#include <stdint.h>
/* BIOS 1.0: use ahn8 build --boot, then ahn8 pack-boot. Not for flat images. */
#define AHN8_BIOS_VERSION 0x0103
#define AHN8_OK 0
#define AHN8_SD_NO_MEDIA 1
#define AHN8_SD_NOT_INITIALIZED 2
#define AHN8_SD_UNSUPPORTED 3
#define AHN8_SD_RANGE 4
#define AHN8_SD_WRITE_PROTECTED 5
#define AHN8_SD_TIMEOUT 6
#define AHN8_SD_IO 7
#define AHN8_POLL_TIMEOUT 0x80
#define AHN8_UNEXPECTED 0x81
#define AHN8_INVALID 0x82
#define AHN8_BUSY 0x83
#define AHN8_EMPTY 0xFFFF
#define AHN8_PAD_B 1
#define AHN8_PAD_Y 2
#define AHN8_PAD_SELECT 4
#define AHN8_PAD_START 8
#define AHN8_PAD_UP 0x10
#define AHN8_PAD_DOWN 0x20
#define AHN8_PAD_LEFT 0x40
#define AHN8_PAD_RIGHT 0x80
#define AHN8_PAD_A 0x100
#define AHN8_PAD_X 0x200
#define AHN8_PAD_L 0x400
#define AHN8_PAD_R 0x800
#define AHN8_TEXT_NORMAL 0
#define AHN8_TEXT_ACCENT 1
#define AHN8_TEXT_ALERT 2
#define AHN8_VIDEO_TILE 1
#define AHN8_VIDEO_BITMAP 3
#define AHN8_VIDEO_TILE_SPRITES 5
#define AHN8_VIDEO_BITMAP_SPRITES 7
/* BIOS 1.3 IRQ table indices / PIC mask bits. Combined device sub-sources
   are acknowledged by the handler. See IRQ-SDK-v1.3.md. */
#define AHN8_IRQ_VIDEO 0
#define AHN8_IRQ_TIMER0 1
#define AHN8_IRQ_TIMER1 2
#define AHN8_IRQ_TIMER2 3
#define AHN8_IRQ_TIMER3 4
#define AHN8_IRQ_INPUT 5
#define AHN8_IRQ_STORAGE 6
#define AHN8_IRQ_GPIO 7
#define AHN8_IRQ_ALL 255
/* CPU-only enable/disable, deliberately no implicit state restoration. */
void ahn8_irq_disable(void);
void ahn8_irq_enable(void);
/* Install/remove caller-owned eight-word handler table in global RAM.
   CPU IRQs must be disabled and PIC mask must be zero. Null uninstalls.
   Handler addresses are resident ASM RET callbacks, not C function pointers. */
uint16_t ahn8_irq_install(uint16_t *table);
uint16_t ahn8_irq_mask(uint16_t mask);
uint16_t ahn8_irq_get_mask(void);
/* Fixed ROM entry points. Words are used for all ABI arguments. */
uint16_t ahn8_bios_version(void);
uint16_t ahn8_bank_count(void);
uint16_t ahn8_bank_select(uint16_t bank);
uint16_t ahn8_text_reset(void);
uint16_t ahn8_text_write(uint16_t x,uint16_t y,uint16_t palette,const char *text);
uint16_t ahn8_pad(uint16_t index);
uint16_t ahn8_key(void);
uint16_t ahn8_millis(void);
uint16_t ahn8_audio_stop(void);
uint16_t ahn8_sd_init(void);
uint16_t ahn8_sd_read(uint16_t lba_low,uint16_t lba_high,uint8_t *buffer);
uint16_t ahn8_sd_write(uint16_t lba_low,uint16_t lba_high,const uint8_t *buffer);
uint16_t ahn8_sd_capacity(uint16_t half);
void ahn8_reboot(void);
uint16_t ahn8_bank_current(void);
/* Loader-only ABI 1.1: banks 0..6, nonreturning after valid length. */
uint16_t ahn8_launch_staged(uint16_t length,uint16_t crc);
/* Linked C HAL: documented VDP/SD/APU/GPIO/timer interfaces. */
uint16_t ahn8_video_mode(uint16_t mode);
uint16_t ahn8_vram_write(uint16_t address,const uint8_t *data,uint16_t count);
uint16_t ahn8_vram_read(uint16_t address,uint8_t *data,uint16_t count);
uint16_t ahn8_palette_set(uint16_t index,uint16_t rgb444);
uint16_t ahn8_tile_set(uint16_t x,uint16_t y,uint16_t entry);
uint16_t ahn8_sprite_set(uint16_t index,int16_t x,int16_t y,uint16_t entry,uint16_t control);
uint16_t ahn8_scroll(uint16_t x,uint16_t y);
uint16_t ahn8_delay_ms(uint16_t ms);
uint16_t ahn8_wait_vblank(void);
uint16_t ahn8_tone(uint16_t voice,uint16_t pitch_low,uint16_t pitch_high,uint16_t volume);
uint16_t ahn8_note_off(uint16_t voice);
void ahn8_gpio_config(uint8_t direction,uint8_t output);
uint8_t ahn8_gpio_read(void);
void ahn8_gpio_write(uint8_t output);
#endif
