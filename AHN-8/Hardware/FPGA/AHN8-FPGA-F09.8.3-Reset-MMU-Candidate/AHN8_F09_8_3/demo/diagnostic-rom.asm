; F09.8.1 diagnostic ROM, cold/warm diagnostic-only boot.
; Existing AHN-8 tile font / print routines reused from resident BIOS.
.equ VD,0xF106
.equ VCTRL,0xF100
.org 0
.word reset,unexpected_irq,timer_isr
.org 0x0010
reset:
    DI
    SETSP 0xE000
    LDI R0,0
    ST [0xF000],R0
    ST [0xF001],R0
    ST [0xF382],R0
    ST [0xF103],R0
    ST [0xF502],R0
    ST [0xF200],R0
    ST [0xF100],R0
    ST [0xF108],R0
    ST [0xF109],R0
    ST [0xF10A],R0
    ST [0xF10B],R0
    ST [0xF802],R0
    ST [0xFA08],R0
    ST [0x801E],R0
    ST [0x801F],R0
    LDI16 RP0,0x8000
    LDI R2,32
clear_status:
    STX [RP0],R0
    INC16 RP0
    DEC R2
    BNE clear_status
    LDI R0,0x1A
    ST [0xFF00],R0
    CALL video_init
    LDI16 RP0,title
    LDI16 RP1,0xD684
    LDI R4,2
    CALL print
    LDI16 RP0,subtitle
    LDI16 RP1,0xD704
    LDI R4,0
    CALL print
    LDI16 RP0,rule
    LDI16 RP1,0xD784
    LDI R4,0
    CALL print
    LDI16 RP0,name_cpu
    LDI16 RP1,0xD884
    LDI R4,0
    CALL print
    CALL test_cpu
    ST [0x8000],R4
    LDI16 RP1,0xD8B6
    CALL result_text
    LDI16 RP0,name_local
    LDI16 RP1,0xD904
    LDI R4,0
    CALL print
    CALL test_local
    ST [0x8001],R4
    LDI16 RP1,0xD936
    CALL result_text
    LDI16 RP0,name_psram
    LDI16 RP1,0xD984
    LDI R4,0
    CALL print
    CALL test_psram
    ST [0x8002],R4
    LDI16 RP1,0xD9B6
    CALL result_text
    LDI16 RP0,name_bank
    LDI16 RP1,0xDA04
    LDI R4,0
    CALL print
    CALL test_bank
    ST [0x8003],R4
    LDI16 RP1,0xDA36
    CALL result_text
    LDI16 RP0,name_vram
    LDI16 RP1,0xDA84
    LDI R4,0
    CALL print
    CALL test_vram
    ST [0x8004],R4
    LDI16 RP1,0xDAB6
    CALL result_text
    LDI16 RP0,name_timer
    LDI16 RP1,0xDB04
    LDI R4,0
    CALL print
    CALL test_timer
    ST [0x8005],R4
    LDI16 RP1,0xDB36
    CALL result_text
    LDI16 RP0,name_sd_buf
    LDI16 RP1,0xDB84
    LDI R4,0
    CALL print
    CALL test_sd_buf
    ST [0x8006],R4
    LDI16 RP1,0xDBB6
    CALL result_text
    LDI16 RP0,name_sd
    LDI16 RP1,0xDC04
    LDI R4,0
    CALL print
    CALL test_sd
    ST [0x8007],R4
    LDI16 RP1,0xDC36
    CALL result_text
    LDI16 RP0,name_gpio
    LDI16 RP1,0xDC84
    LDI R4,0
    CALL print
    CALL test_gpio
    ST [0x8008],R4
    LDI16 RP1,0xDCB6
    CALL result_text
    LDI16 RP0,name_spi
    LDI16 RP1,0xDD04
    LDI R4,0
    CALL print
    CALL test_spi
    ST [0x8009],R4
    LDI16 RP1,0xDD36
    CALL result_text
    LDI16 RP0,name_uart
    LDI16 RP1,0xDD84
    LDI R4,0
    CALL print
    CALL test_uart
    ST [0x800A],R4
    LDI16 RP1,0xDDB6
    CALL result_text
    LDI16 RP0,name_i2c
    LDI16 RP1,0xDE04
    LDI R4,0
    CALL print
    CALL test_i2c
    ST [0x800B],R4
    LDI16 RP1,0xDE36
    CALL result_text
    LDI16 RP0,name_input
    LDI16 RP1,0xDE84
    LDI R4,0
    CALL print
    CALL test_input
    ST [0x800C],R4
    LDI16 RP1,0xDEB6
    CALL result_text
    LDI16 RP0,name_apu
    LDI16 RP1,0xDF04
    LDI R4,0
    CALL print
    CALL test_apu
    ST [0x800D],R4
    LDI16 RP1,0xDF36
    CALL result_text
    LDI16 RP0,footer
    LDI16 RP1,0xE084
    LDI R4,0
    CALL print
    LDI16 RP0,footer2
    LDI16 RP1,0xE104
    LDI R4,0
    CALL print
    LDI16 RP0,footer3
    LDI16 RP1,0xE184
    LDI R4,0
    CALL print
    LDI16 RP0,0x8000
    LDI R2,14
    LDI R3,0
    LDI R4,0
summary_loop:
    LDX R5,[RP0]
    LDI R6,3
    CMP R5,R6
    BNE summary_not_fail
    INC R4
summary_not_fail:
    LDI R6,2
    CMP R5,R6
    BNE summary_not_check
    INC R3
summary_not_check:
    INC16 RP0
    DEC R2
    BNE summary_loop
    TEST R4,R4
    BNE summary_fail
    TEST R3,R3
    BNE summary_check
    LDI R0,0x2B
    JR summary_exit
summary_check:
    LDI R0,0x2A
    JR summary_exit
summary_fail:
    LDI R0,0x15
summary_exit:
    ST [0x801F],R0
    ST [0xFF00],R0
idle:
    JMP idle
; Each test returns R4: 1=PASS, 2=CHECK, 3=FAIL.
test_pass:
    LDI R4,1
    RET
check:
    LDI R4,2
    RET
fail:
    LDI R4,3
    RET
result_text:
    LDI R0,1
    CMP R4,R0
    BEQ rt_pass
    LDI R0,2
    CMP R4,R0
    BEQ rt_check
    LDI16 RP0,fail_text
    JR rt_done
rt_pass:
    LDI16 RP0,pass_text
    JR rt_done
rt_check:
    LDI16 RP0,check_text
rt_done:
    SHL R4
    JMP print
test_cpu:
    LDI R0,0xFF
    ADDI R0,1
    BNE cpu_bad
    BCC cpu_bad
    LDI R0,0x7F
    ADDI R0,1
    BVC cpu_bad
    LDI16 RP0,0xFFFF
    INC16 RP0
    BNE cpu_bad
    LDI16 RP0,0xA55A
    PUSH16 RP0
    LDI16 RP0,0
    POP16 RP1
    LDI16 RP0,0xA55A
    CMP16 RP0,RP1
    BNE cpu_bad
    LDI R0,0x55
    XORI R0,0xFF
    LDI R1,0xAA
    CMP R0,R1
    BNE cpu_bad
    JMP test_pass
cpu_bad:
    JMP fail
test_local:
    LDI R0,1
    ST [0xF001],R0
    LDI16 RP0,0x1000
    LDI16 RP1,4096
    LDI R4,0xA5
local_write:
    MOV R5,R0
    XOR R5,R1
    XOR R5,R4
    STX [RP0],R5
    INC16 RP0
    DEC16 RP1
    BNE local_write
    LDI16 RP0,0x1000
    LDI16 RP1,4096
local_read:
    MOV R5,R0
    XOR R5,R1
    XOR R5,R4
    LDX R6,[RP0]
    CMP R5,R6
    BNE local_bad
    INC16 RP0
    DEC16 RP1
    BNE local_read
    LDI R0,0
    ST [0xF001],R0
    JMP test_pass
local_bad:
    LDI R0,0
    ST [0xF001],R0
    JMP fail
test_psram:
    ; Four fixed/relocated backing-store probes, outside stack/status.
    LDI R0,1
    ST [0xF001],R0
    LDI R0,54
    ST [0x2000],R0
    LDI R0,201
    ST [0x7FFF],R0
    LDI R0,90
    ST [0x9000],R0
    LDI R0,165
    ST [0xD000],R0
    LD R0,[0x2000]
    LDI R1,54
    CMP R0,R1
    BEQ c305
    JMP local_bad
c305:
    LD R0,[0x7FFF]
    LDI R1,201
    CMP R0,R1
    BEQ c311
    JMP local_bad
c311:
    LD R0,[0x9000]
    LDI R1,90
    CMP R0,R1
    BEQ c317
    JMP local_bad
c317:
    LD R0,[0xD000]
    LDI R1,165
    CMP R0,R1
    BEQ c323
    JMP local_bad
c323:
    LDI R0,0
    ST [0xF001],R0
    JMP test_pass
test_bank:
    LD R0,[0xF002]
    LDI R1,128
    CMP R0,R1
    BEQ c333
    JMP fail
c333:
    LD R0,[0xF003]
    LDI R1,0
    CMP R0,R1
    BEQ c339
    JMP fail
c339:
    LDI R2,0
bank_write:
    ST [0xF000],R2
    ST [0xE000],R2
    MOV R0,R2
    XORI R0,0xFF
    ST [0xEFFF],R0
    INC R2
    LDI R1,128
    CMP R2,R1
    BNE bank_write
    LDI R2,0
bank_read:
    ST [0xF000],R2
    LD R0,[0xE000]
    CMP R0,R2
    BNE bank_bad
    LD R0,[0xEFFF]
    XORI R0,0xFF
    CMP R0,R2
    BNE bank_bad
    INC R2
    LDI R1,128
    CMP R2,R1
    BNE bank_read
    LDI R0,128
    ST [0xF000],R0
    LD R0,[0xE000]
    LDI R1,0xFF
    CMP R0,R1
    BNE bank_bad
    LDI R0,0
    ST [0xF000],R0
    JMP test_pass
bank_bad:
    LDI R0,0
    ST [0xF000],R0
    JMP fail
test_vram:
    LDI R0,0
    ST [0xF104],R0
    LDI R0,252
    ST [0xF105],R0
    LDI R0,165
    ST [0xF106],R0
    LDI R0,90
    ST [0xF106],R0
    LDI R0,0
    ST [0xF104],R0
    LDI R0,252
    ST [0xF105],R0
    LD R0,[0xF106]
    LDI R1,165
    CMP R0,R1
    BEQ c396
    JMP fail
c396:
    LD R0,[0xF106]
    LDI R1,90
    CMP R0,R1
    BEQ c402
    JMP fail
c402:
    LD R0,[0xF104]
    LDI R1,2
    CMP R0,R1
    BEQ c408
    JMP fail
c408:
    JMP test_pass
test_timer:
    LDI R0,0
    ST [0x801E],R0
    LDI R0,0
    ST [0xF300],R0
    LDI R0,0
    ST [0xF301],R0
    LDI R0,231
    ST [0xF302],R0
    LDI R0,3
    ST [0xF303],R0
    LDI R0,1
    ST [0xF306],R0
    LDI R0,2
    ST [0xF382],R0
    LDI R0,5
    ST [0xF300],R0
    EI
    LDI16 RP2,0xFFFF
timer_wait:
    LD R0,[0x801E]
    TEST R0,R0
    BNE timer_done
    DEC16 RP2
    BNE timer_wait
timer_done:
    DI
    LDI R0,0
    ST [0xF382],R0
    ST [0xF300],R0
    LDI R0,1
    ST [0xF306],R0
    LD R0,[0x801E]
    LDI R1,1
    CMP R0,R1
    BNE timer_bad
    JMP test_pass
timer_bad:
    JMP fail
timer_isr:
    PUSH R0
    PUSH R1
    LD R0,[0xF386]
    LDI R1,1
    CMP R0,R1
    BNE irq_bad
    ST [0xF306],R1
    ST [0x801E],R1
    JR irq_exit
irq_bad:
    LDI R0,0xFF
    ST [0x801E],R0
    LDI R0,0
    ST [0xF382],R0
irq_exit:
    POP R1
    POP R0
    RETI
unexpected_irq:
    PUSH R0
    LDI R0,0
    ST [0xF382],R0
    POP R0
    RETI
test_sd_buf:
    LDI R0,85
    ST [0xF600],R0
    LDI R0,170
    ST [0xF6FF],R0
    LDI R0,165
    ST [0xF700],R0
    LDI R0,90
    ST [0xF7FF],R0
    LD R0,[0xF600]
    LDI R1,85
    CMP R0,R1
    BEQ c488
    JMP fail
c488:
    LD R0,[0xF6FF]
    LDI R1,170
    CMP R0,R1
    BEQ c494
    JMP fail
c494:
    LD R0,[0xF700]
    LDI R1,165
    CMP R0,R1
    BEQ c500
    JMP fail
c500:
    LD R0,[0xF7FF]
    LDI R1,90
    CMP R0,R1
    BEQ c506
    JMP fail
c506:
    JMP test_pass
test_sd:
    LDI R0,0
    ST [0xF502],R0
    LDI R0,1
    ST [0xF500],R0
    CALL sd_wait
    LDI R1,6
    CMP R0,R1
    BNE sd_init_check
    LDI R0,0
    ST [0xF504],R0
    ST [0xF505],R0
    ST [0xF506],R0
    ST [0xF507],R0
    LDI R0,2
    ST [0xF500],R0
    CALL sd_wait
    LDI R1,6
    CMP R0,R1
    BNE sd_read_fail
    JMP test_pass
sd_init_check:
    JMP check
sd_read_fail:
    JMP fail
sd_wait:
    ; Bounded software polling even if peripheral never clears BUSY.
    LDI R3,16
sd_wait_outer:
    LDI16 RP2,0xFFFF
sd_wait_inner:
    LD R0,[0xF501]
    ANDI R0,1
    BEQ sd_done
    DEC16 RP2
    BNE sd_wait_inner
    DEC R3
    BNE sd_wait_outer
    LDI R0,0x80
    ST [0x8010],R0
    RET
sd_done:
    LD R0,[0xF503]
    ST [0x8010],R0
    LD R0,[0xF501]
    RET
test_gpio:
    ; Use only on disconnected expansion or documented LED fixture.
    LDI R0,0
    ST [0xF801],R0
    LDI R0,1
    ST [0xF802],R0
    LD R0,[0xF800]
    ANDI R0,1
    BNE gpio_bad
    LDI R0,1
    ST [0xF801],R0
    LD R0,[0xF800]
    ANDI R0,1
    BEQ gpio_bad
    LDI16 RP2,4096
gpio_delay:
    DEC16 RP2
    BNE gpio_delay
    LDI R0,0
    ST [0xF801],R0
    ST [0xF802],R0
    JMP test_pass
gpio_bad:
    LDI R0,0
    ST [0xF802],R0
    ST [0xF801],R0
    JMP fail
test_spi:
    LDI R0,1
    ST [0xF900],R0
    LDI R0,135
    ST [0xF902],R0
    LDI R0,0
    ST [0xF903],R0
    LDI R0,6
    ST [0xF901],R0
    LDI R0,165
    ST [0xF904],R0
    LDI16 RP2,0xFFFF
spi_wait:
    LD R0,[0xF901]
    ANDI R0,1
    BEQ spi_done
    DEC16 RP2
    BNE spi_wait
    JMP fail
spi_done:
    LD R0,[0xF901]
    LDI R1,2
    CMP R0,R1
    BNE spi_bad
    LD R0,[0xF905]
    ST [0x8011],R0
    LDI R1,0xA5
    CMP R0,R1
    BNE spi_check
    LDI R4,1
    JR spi_exit
spi_check:
    LDI R4,2
    JR spi_exit
spi_bad:
    LDI R4,3
spi_exit:
    LDI R0,0
    ST [0xF900],R0
    RET
test_uart:
    LDI R0,176
    ST [0xFB02],R0
    LDI R0,0
    ST [0xFB03],R0
    LDI R0,1
    ST [0xFB00],R0
    LDI R0,4
    ST [0xFB01],R0
    LDI R0,165
    ST [0xFB04],R0
    LDI16 RP2,0xFFFF
uart_wait:
    LD R0,[0xFB01]
    ANDI R0,1
    BEQ uart_done
    DEC16 RP2
    BNE uart_wait
    JMP fail
uart_done:
    LD R0,[0xFB01]
    ANDI R0,6
    LDI R1,2
    CMP R0,R1
    BNE uart_check
    LD R0,[0xFB05]
    ST [0x8012],R0
    LDI R1,0xA5
    CMP R0,R1
    BNE uart_check
    LDI R4,1
    JR uart_exit
uart_check:
    LDI R4,2
uart_exit:
    LDI R0,0
    ST [0xFB00],R0
    RET
test_i2c:
    ; Address-only write-direction probe, no data/EEPROM writes.
    LDI R2,0xD0
    CALL i2c_probe
    ST [0x8013],R0
    LDI R2,0xA0
    CALL i2c_probe
    ST [0x8014],R0
    LD R1,[0x8013]
    OR R0,R1
    TEST R0,R0
    BNE i2c_check
    JMP test_pass
i2c_check:
    JMP check
i2c_probe:
    LDI R0,0
    ST [0xFA08],R0
    CALL i2c_delay
    LD R0,[0xFA09]
    ANDI R0,3
    LDI R1,3
    CMP R0,R1
    BEQ i2c_start
    JMP i2c_abort
i2c_start:
    LDI R0,1
    ST [0xFA08],R0
    CALL i2c_delay
    LDI R3,8
i2c_bit:
    ORI R0,2
    ST [0xFA08],R0
    CALL i2c_delay
    LDI R0,3
    SHL R2
    BCC i2c_low
    LDI R0,2
i2c_low:
    ST [0xFA08],R0
    CALL i2c_delay
    ANDI R0,1
    ST [0xFA08],R0
    CALL i2c_delay
    LD R1,[0xFA09]
    ANDI R1,2
    BEQ i2c_abort
    DEC R3
    BNE i2c_bit
    ORI R0,2
    ST [0xFA08],R0
    CALL i2c_delay
    LDI R0,2
    ST [0xFA08],R0
    CALL i2c_delay
    LDI R0,0
    ST [0xFA08],R0
    CALL i2c_delay
    LD R1,[0xFA09]
    MOV R2,R1
    ANDI R1,2
    BEQ i2c_abort
    ; STOP: pull SCL/SDA low, release SCL, release SDA.
    LDI R0,2
    ST [0xFA08],R0
    LDI R0,3
    ST [0xFA08],R0
    CALL i2c_delay
    LDI R0,1
    ST [0xFA08],R0
    CALL i2c_delay
    LDI R0,0
    ST [0xFA08],R0
    CALL i2c_delay
    MOV R0,R2
    ANDI R0,1
    RET
i2c_abort:
    LDI R0,0
    ST [0xFA08],R0
    LDI R0,2
    RET
i2c_delay:
    LDI R7,24
i2c_delay_loop:
    DEC R7
    BNE i2c_delay_loop
    RET
test_input:
    LD R0,[0xF401]
    ANDI R0,0x2C
    LDI R1,0x20
    CMP R0,R1
    BNE input_check
    JMP test_pass
input_check:
    JMP check
test_apu:
    LDI R0,0
    ST [0xF200],R0
    LDI R0,48
    ST [0xF201],R0
    LDI R0,0
    ST [0xF202],R0
    LDI R0,96
    ST [0xF210],R0
    LDI R0,44
    ST [0xF211],R0
    LDI R0,1
    ST [0xF212],R0
    LDI R0,0
    ST [0xF214],R0
    LDI R0,64
    ST [0xF215],R0
    LDI R0,128
    ST [0xF216],R0
    LDI R0,32
    ST [0xF217],R0
    LDI R0,0
    ST [0xF218],R0
    LDI R0,0
    ST [0xF21A],R0
    LDI R0,0
    ST [0xF21B],R0
    LDI R0,64
    ST [0xF21C],R0
    LDI R0,0
    ST [0xF21D],R0
    LDI R0,3
    ST [0xF213],R0
    LDI R0,1
    ST [0xF200],R0
    LDI16 RP2,0xFFFF
apu_wait:
    LD R0,[0xF203]
    ANDI R0,1
    BNE apu_ok
    DEC16 RP2
    BNE apu_wait
    LDI R4,3
    JR apu_exit
apu_ok:
    LDI16 RP2,0xFFFF
apu_delay:
    DEC16 RP2
    BNE apu_delay
    LDI R4,1
apu_exit:
    LDI R0,8
    ST [0xF213],R0
    LDI R0,0
    ST [0xF200],R0
    RET
print:
    ST [0xF104],R2
    ST [0xF105],R3
print_next:
    LDX R6,[RP0]
    TEST R6,R6
    BEQ print_done
    ST [VD],R6
    ST [VD],R4
    INC16 RP0
    JR print_next
print_done:
    RET
video_init:
    ; Four 16-colour palettes, only colour zero/one used.
    LDI R0,0
    ST [0xF110],R0
    ST [0xF111],R0
    LDI16 RP0,palette_data
    LDI16 RP1,128
palette_loop:
    LDX R4,[RP0]
    ST [0xF112],R4
    INC16 RP0
    DEC16 RP1
    BNE palette_loop
    LDI R0,1
    ST [0xF107],R0
    ; Tile IDs are ASCII 32-90. Expand one 8-bit row to four 4bpp bytes.
    LDI R0,0
    ST [0xF104],R0
    LDI R0,0x9A
    ST [0xF105],R0
    LDI16 RP0,font_rows
    LDI16 RP1,font_end-font_rows
    CALL expand_font
    JR clear_text_map
expand_font:
font_row:
    LDX R4,[RP0]
    LDI R5,4
font_pair:
    LDI R6,0
    SHL R4
    BCC font_first_off
    LDI R6,0x10
font_first_off:
    SHL R4
    BCC font_second_off
    ORI R6,1
font_second_off:
    ST [VD],R6
    DEC R5
    BNE font_pair
    INC16 RP0
    DEC16 RP1
    BNE font_row
    RET
clear_text_map:
    ; Clear all 30 visible tile rows, including off-screen map columns,
    ; using the explicit space tile (pattern 32).
    LDI R0,0
    ST [0xF104],R0
    LDI R0,0xD6
    ST [0xF105],R0
    LDI16 RP0,1920
    LDI R4,32
    LDI R5,0
clear_map:
    ST [VD],R4
    ST [VD],R5
    DEC16 RP0
    BNE clear_map
    LDI R0,1
    ST [VCTRL],R0
    RET
palette_data:
    .byte 35,1,239,13,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .byte 35,1,247,5,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .byte 35,1,196,15,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .byte 35,1,85,15,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
font_rows:
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .byte 0,0,0,0,0,0,0,0,0,0,0,124,0,0,0,0
    .byte 0,0,0,0,0,16,16,0,4,8,8,16,32,32,64,0
    .byte 56,68,76,84,100,68,56,0,16,48,16,16,16,16,56,0
    .byte 56,68,4,8,16,32,124,0,120,4,4,56,4,4,120,0
    .byte 8,24,40,72,124,8,8,0,124,64,64,120,4,4,120,0
    .byte 56,64,64,120,68,68,56,0,124,4,8,16,32,32,32,0
    .byte 56,68,68,56,68,68,56,0,56,68,68,60,4,4,56,0
    .byte 0,16,16,0,16,16,0,0,0,0,0,0,0,0,0,0
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .byte 0,0,0,0,0,0,0,0,56,68,4,8,16,0,16,0
    .byte 0,0,0,0,0,0,0,0,56,68,68,124,68,68,68,0
    .byte 120,68,68,120,68,68,120,0,56,68,64,64,64,68,56,0
    .byte 120,68,68,68,68,68,120,0,124,64,64,120,64,64,124,0
    .byte 124,64,64,120,64,64,64,0,56,68,64,92,68,68,60,0
    .byte 68,68,68,124,68,68,68,0,56,16,16,16,16,16,56,0
    .byte 28,8,8,8,72,72,48,0,68,72,80,96,80,72,68,0
    .byte 64,64,64,64,64,64,124,0,68,108,84,84,68,68,68,0
    .byte 68,100,84,76,68,68,68,0,56,68,68,68,68,68,56,0
    .byte 120,68,68,120,64,64,64,0,56,68,68,68,84,72,52,0
    .byte 120,68,68,120,80,72,68,0,60,64,64,56,4,4,120,0
    .byte 124,16,16,16,16,16,16,0,68,68,68,68,68,68,56,0
    .byte 68,68,68,68,68,40,16,0,68,68,68,84,84,108,68,0
    .byte 68,68,40,16,40,68,68,0,68,68,40,16,16,16,16,0
    .byte 124,4,8,16,32,64,124,0
font_end:
title:
    .byte 65,72,78,45,56,32,83,89,83,84,69,77,32,68,73,65,71,78,79,83,84,73,67,83,0
subtitle:
    .byte 70,48,57,46,56,46,49,32,45,32,82,69,65,68,32,79,78,76,89,32,83,68,32,84,69,83,84,0
rule:
    .byte 45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,0
pass_text:
    .byte 80,65,83,83,0
check_text:
    .byte 67,72,69,67,75,0
fail_text:
    .byte 70,65,73,76,0
footer:
    .byte 67,72,69,67,75,32,45,32,70,73,88,84,85,82,69,32,79,82,32,68,69,86,73,67,69,32,82,69,81,85,73,82,69,68,0
footer2:
    .byte 82,69,83,69,84,32,84,79,32,82,69,80,69,65,84,32,84,69,83,84,83,0
footer3:
    .byte 86,69,82,73,70,89,32,86,73,68,69,79,32,65,78,68,32,83,79,85,78,68,32,77,65,78,85,65,76,76,89,0
name_cpu:
    .byte 67,80,85,32,65,78,68,32,83,84,65,67,75,0
name_local:
    .byte 80,82,79,71,82,65,77,32,82,65,77,32,52,75,0
name_psram:
    .byte 70,73,88,69,68,32,80,83,82,65,77,0
name_bank:
    .byte 49,50,56,32,66,65,78,75,83,0
name_vram:
    .byte 86,73,68,69,79,32,82,65,77,0
name_timer:
    .byte 84,73,77,69,82,32,73,82,81,0
name_sd_buf:
    .byte 83,68,32,66,85,70,70,69,82,0
name_sd:
    .byte 83,68,32,82,69,65,68,32,76,66,65,32,48,0
name_gpio:
    .byte 71,80,73,79,48,32,80,73,78,0
name_spi:
    .byte 83,80,73,32,76,79,79,80,66,65,67,75,0
name_uart:
    .byte 85,65,82,84,32,76,79,79,80,66,65,67,75,0
name_i2c:
    .byte 82,84,67,32,47,32,69,69,80,82,79,77,32,65,67,75,0
name_input:
    .byte 85,83,66,32,73,78,80,85,84,32,82,69,80,79,82,84,0
name_apu:
    .byte 65,80,85,32,71,65,84,69,0
