; Generated resident boot ROM. Source body: firmware/boot-rom-body.asm.
.org 0
.word reset,ignore_interrupt,ignore_interrupt
    .word ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt
    .word ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt
    .word ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt
    .word ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt
    .word ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt
    .word ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt
    .word ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt
    .word ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt
    .word ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt
    .word ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt
    .word ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt
    .word ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt
    .word ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt
    .word ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt
    .word ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt
    .word ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt,ignore_interrupt
; AHN-8 resident boot firmware v1.0 / M8C.1.
; Fixed ROM only. Text mode and SD boot via guest MMIO.
.equ PHASE,0x8000
.equ ERROR_CLASS,0x8001
.equ DETAIL,0x8002
.equ COUNT,0x8003
.equ EXPECTED,0x8004
.equ CRC,0x8006
.equ DEST,0x8008
.equ LBA,0x800A
.equ REMAIN,0x800B
.equ VCTRL,0xF100
.equ VD,0xF106
.equ CMD,0xF500
.equ STATUS,0xF501
.equ SDERR,0xF503
.equ BUF,0xF600
.org 0x0208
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
    ST [VCTRL],R0
    ST [0xF108],R0
    ST [0xF109],R0
    ST [0xF10A],R0
    ST [0xF10B],R0
    LDI16 RP0,PHASE
    LDI R1,0x80
    LDI R2,16
    LDI R3,0
clear_info:
    STX [RP0],R3
    INC16 RP0
    DEC R2
    BNE clear_info
    CALL video_init
    LDI R0,1
    ST [PHASE],R0
    LDI16 RP0,banner
    LDI16 RP1,0xD786
    LDI R4,2
    CALL print
    LDI16 RP0,version
    LDI16 RP1,0xD886
    LDI R4,0
    CALL print
    LDI16 RP0,rule
    LDI16 RP1,0xD986
    LDI R4,2
    CALL print
    LDI16 RP0,hardware_text
    LDI16 RP1,0xDA06
    LDI R4,0
    CALL print
    LDI16 RP0,init_text
    LDI16 RP1,0xDB06
    LDI R4,0
    CALL print
    ; Check two scratch bytes without touching the application region.
    LDI16 RP0,0xAA55
    ST16 [0x800C],RP0
    LD16 RP1,[0x800C]
    CMP16 RP0,RP1
    BEQ fixed_ram_ok
    LDI R0,1
    ST [DETAIL],R0
    LDI R0,6
    JMP recovery
fixed_ram_ok:
    LDI16 RP0,0
    ST16 [0x800C],RP0
    LDI R0,1
    ST [CMD],R0
    CALL wait_sd
    TEST R0,R0
    BEQ init_ok
    ST [DETAIL],R0
    LDI R0,1
    JMP recovery
init_ok:
    LDI R0,2
    ST [PHASE],R0
    LDI16 RP0,sd_ok
    LDI16 RP1,0xDB86
    LDI R4,2
    CALL print
    LDI R0,1
    CALL read_sector
    TEST R0,R0
    BEQ header_received
    ST [DETAIL],R0
    LDI R0,2
    JMP recovery
header_received:
    ; Magic, version, count, load and entry addresses, length and flags.
    LD R0,[BUF]
    LDI R1,65
    CMP R0,R1
    BNE header_bad
    LD R0,[BUF+1]
    LDI R1,56
    CMP R0,R1
    BNE header_bad
    LD R0,[BUF+2]
    LDI R1,66
    CMP R0,R1
    BNE header_bad
    LD R0,[BUF+3]
    LDI R1,49
    CMP R0,R1
    BNE header_bad
    LD R0,[BUF+4]
    LDI R1,1
    CMP R0,R1
    BNE header_bad
    LD R0,[BUF+5]
    TEST R0,R0
    BEQ header_bad
    LDI R1,56
    CMP R0,R1
    BHI header_bad
    ST [COUNT],R0
    ST [REMAIN],R0
    SHL R0
    MOV R4,R0
    LD16 RP0,[BUF+6]
    LDI16 RP1,0x1000
    CMP16 RP0,RP1
    BNE header_bad
    LD16 RP0,[BUF+8]
    CMP16 RP0,RP1
    BNE header_bad
    LD R0,[BUF+10]
    TEST R0,R0
    BNE header_bad
    LD R0,[BUF+11]
    CMP R0,R4
    BNE header_bad
    LD16 RP0,[BUF+14]
    LDI16 RP1,0
    CMP16 RP0,RP1
    BNE header_bad
    JMP header_ok
header_bad:
    LDI R0,0
    ST [DETAIL],R0
    LDI R0,3
    JMP recovery
header_ok:
    LD16 RP0,[BUF+12]
    ST16 [EXPECTED],RP0
    LDI16 RP0,0xFFFF
    ST16 [CRC],RP0
    LDI16 RP0,0x1000
    ST16 [DEST],RP0
    LDI R0,2
    ST [LBA],R0
    LDI R0,3
    ST [PHASE],R0
    LDI16 RP0,header_text
    LDI16 RP1,0xDC86
    LDI R4,2
    CALL print
    LDI16 RP0,load_text
    LDI16 RP1,0xDD06
    LDI R4,0
    CALL print
    ; Fixed ROM stays mapped; 1000-7FFF now points to writable RAM.
    LDI R0,1
    ST [0xF001],R0
    ; Probe only the initial bytes of the impending payload.
    LDI16 RP0,0x55AA
    ST16 [0x1000],RP0
    LD16 RP1,[0x1000]
    CMP16 RP0,RP1
    BEQ load_sector
    LDI R0,2
    ST [DETAIL],R0
    LDI R0,6
    JMP recovery
load_sector:
    LD R0,[LBA]
    CALL read_sector
    TEST R0,R0
    BEQ copy_sector
    ST [DETAIL],R0
    LDI R0,4
    JMP recovery
copy_sector:
    LDI16 RP0,BUF
    LD16 RP1,[DEST]
    LD16 RP3,[CRC]
copy_byte:
    LDX R4,[RP0]
    STX [RP1],R4
    LDX R4,[RP1] ; CRC the actual RAM readback, not just sector bytes
    XOR R7,R4
    LDI R5,8
crc_bit:
    SHL R6
    RCL R7
    BCC crc_no_xor
    XORI R6,0x21
    XORI R7,0x10
crc_no_xor:
    DEC R5
    BNE crc_bit
    INC16 RP0
    INC16 RP1
    LDI R4,0xF8
    CMP R1,R4
    BNE copy_byte
    ST16 [CRC],RP3
    ST16 [DEST],RP1
    LD R0,[LBA]
    INC R0
    ST [LBA],R0
    LD R0,[REMAIN]
    DEC R0
    ST [REMAIN],R0
    BNE load_sector
    LD16 RP0,[CRC]
    LD16 RP1,[EXPECTED]
    CMP16 RP0,RP1
    BEQ verified
    LDI R0,0
    ST [DETAIL],R0
    LDI R0,5
    JMP recovery
verified:
    LDI R0,4
    ST [PHASE],R0
    LDI16 RP0,crc_text
    LDI16 RP1,0xDD86
    LDI R4,2
    CALL print
    ; A real control transfer into RAM, never host-injected code.
    DI
    SETSP 0xE000
    JMP 0x1000

; R0 = LBA low byte. Higher bytes zero. R0 return 0 success or SD error.
read_sector:
    ST [0xF504],R0
    LDI R0,0
    ST [0xF505],R0
    ST [0xF506],R0
    ST [0xF507],R0
    LDI R0,2
    ST [CMD],R0
    CALL wait_sd
    RET
wait_sd:
    LDI16 RP2,0xFFFF
wait_busy:
    LD R0,[STATUS]
    ANDI R0,1
    BEQ sd_complete
    DEC16 RP2
    BNE wait_busy
    LDI R0,0x80
    RET
sd_complete:
    LD R0,[STATUS]
    ANDI R0,8
    BEQ check_done
    LD R0,[SDERR]
    RET
check_done:
    LD R0,[STATUS]
    ANDI R0,6
    LDI R1,6
    CMP R0,R1
    BNE sd_unexpected
    LDI R0,0
    RET
sd_unexpected:
    LDI R0,0x81
    RET

; Recovery never runs unchecked RAM. A real pad START edge retries.
; In alpha.1, a busy controller with a software polling timeout requires
; completion, ejection, or the hardware Reset button before retrying.
recovery:
    ST [ERROR_CLASS],R0
    LDI R1,0xE0
    ST [PHASE],R1
    LDI R1,0
    ST [0xF001],R1
    LDI16 RP0,recovery_text
    LDI16 RP1,0xDF06
    LDI R4,4
    CALL print
    LDI16 RP0,err_text
    LDI16 RP1,0xDF86
    LDI R4,4
    CALL print
    LDI R0,0x92
    ST [0xF104],R0
    LDI R0,0xDF
    ST [0xF105],R0
    LD R0,[ERROR_CLASS]
    CALL hex_byte
    LDI R0,0xB4
    ST [0xF104],R0
    LDI R0,0xDF
    ST [0xF105],R0
    LD R0,[DETAIL]
    CALL hex_byte
    ; Human-readable cause plus machine-readable class/detail.
    LD R0,[ERROR_CLASS]
    LDI R1,1
    CMP R0,R1
    BNE recovery_2
    LDI16 RP0,cause_init
    JR cause_ready
recovery_2:
    LDI R1,2
    CMP R0,R1
    BNE recovery_3
    LDI16 RP0,cause_header_read
    JR cause_ready
recovery_3:
    LDI R1,3
    CMP R0,R1
    BNE recovery_4
    LDI16 RP0,cause_invalid
    JR cause_ready
recovery_4:
    LDI R1,4
    CMP R0,R1
    BNE recovery_5
    LDI16 RP0,cause_payload
    JR cause_ready
recovery_5:
    LDI R1,5
    CMP R0,R1
    BNE recovery_6
    LDI16 RP0,cause_crc
    JR cause_ready
recovery_6:
    LDI16 RP0,cause_ram
cause_ready:
    LDI16 RP1,0xE006
    LDI R4,4
    CALL print
    LDI16 RP0,retry_text
    LDI16 RP1,0xE106
    LDI R4,0
    CALL print
    LDI16 RP0,retry_text2
    LDI16 RP1,0xE186
    LDI R4,0
    CALL print
release_start:
    LD R0,[0xF410]
    ANDI R0,8
    BNE release_start
wait_start:
    LD R0,[0xF410]
    ANDI R0,8
    BEQ wait_start
    JMP reset

; Reserved vectors: DI and no enabled sources throughout boot and demo.
ignore_interrupt:
    RETI
; Print zero-terminated ASCII string from RP0 at VRAM address RP1.
; R4 = palette high byte; modifies RP0, R2/R3 only via address stores.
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
hex_byte:
    MOV R5,R0
    SHR R0
    SHR R0
    SHR R0
    SHR R0
    CALL hex_digit
    MOV R0,R5
    ANDI R0,15
    CALL hex_digit
    RET
hex_digit:
    LDI R1,10
    CMP R0,R1
    BLO hex_numeric
    ADDI R0,55
    JR hex_show
hex_numeric:
    ADDI R0,48
hex_show:
    ST [VD],R0
    LDI R1,4
    ST [VD],R1
    RET

video_init:
    ; Three 16-colour palettes, only colour zero/one used.
    LDI R0,0
    ST [0xF110],R0
    ST [0xF111],R0
    LDI16 RP0,palette_data
    LDI16 RP1,96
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
; Generated palette, strings and font follow.

palette_data:
    .byte 35,1,239,13,0,0,0,0,0,0,0,0,0,0,0,0
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .byte 35,1,253,5,0,0,0,0,0,0,0,0,0,0,0,0
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .byte 35,1,133,15,0,0,0,0,0,0,0,0,0,0,0,0
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
banner:
    .byte 65,32,72,32,78,32,45,32,56,32,32,32,47,32,32,32
    .byte 66,32,79,32,79,32,84,0
version:
    .byte 82,69,83,73,68,69,78,84,32,70,73,82,77,87,65,82
    .byte 69,32,49,46,48,0
rule:
    .byte 45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45
    .byte 45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45
    .byte 45,45,0
hardware_text:
    .byte 52,32,75,73,66,32,82,79,77,32,47,32,50,56,32,75
    .byte 73,66,32,80,82,79,71,82,65,77,32,82,65,77,0
init_text:
    .byte 73,78,73,84,73,65,76,73,90,73,78,71,32,83,68,32
    .byte 67,79,78,84,82,79,76,76,69,82,0
sd_ok:
    .byte 83,68,32,67,79,78,84,82,79,76,76,69,82,32,82,69
    .byte 65,68,89,0
header_text:
    .byte 66,79,79,84,32,72,69,65,68,69,82,32,86,65,76,73
    .byte 68,0
load_text:
    .byte 76,79,65,68,73,78,71,32,80,82,79,71,82,65,77,32
    .byte 82,65,77,0
crc_text:
    .byte 67,82,67,32,86,69,82,73,70,73,69,68,0
recovery_text:
    .byte 82,69,67,79,86,69,82,89,32,77,79,68,69,0
err_text:
    .byte 69,82,82,79,82,32,32,32,32,32,32,32,32,32,32,32
    .byte 68,69,84,65,73,76,0
cause_init:
    .byte 83,68,32,73,78,73,84,73,65,76,73,90,65,84,73,79
    .byte 78,32,70,65,73,76,69,68,0
cause_header_read:
    .byte 66,79,79,84,32,72,69,65,68,69,82,32,82,69,65,68
    .byte 32,70,65,73,76,69,68,0
cause_invalid:
    .byte 73,78,86,65,76,73,68,32,66,79,79,84,32,72,69,65
    .byte 68,69,82,0
cause_payload:
    .byte 80,65,89,76,79,65,68,32,82,69,65,68,32,70,65,73
    .byte 76,69,68,0
cause_crc:
    .byte 80,65,89,76,79,65,68,32,67,82,67,32,77,73,83,77
    .byte 65,84,67,72,0
cause_ram:
    .byte 82,65,77,32,80,82,79,66,69,32,70,65,73,76,69,68
    .byte 0
retry_text:
    .byte 77,79,85,78,84,32,66,79,79,84,32,73,77,65,71,69
    .byte 32,73,78,32,83,84,79,82,65,71,69,0
retry_text2:
    .byte 80,82,69,83,83,32,69,78,84,69,82,32,79,82,32,83
    .byte 84,65,82,84,32,84,79,32,82,69,84,82,89,0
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
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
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
.org 0x0FFF
.byte 0
