; AHN-8 BIOS ABI 1.0, installed after the boot font in fixed ROM.
; C ABI: arguments word-sized, left-to-right pushes; return RP0.
; RP3 preserved; RP1/RP2 and arithmetic flags volatile.
bios_version:
    LDI16 RP0,0x0103
    RET
bios_bank_count:
    LD16 RP0,[0xF002]
    RET
bios_bank_select:
    LDS16 RP0,[SP+2]
    LD16 RP1,[0xF002]
    CMP16 RP0,RP1
    BLO bios_guard_1
    JMP bios_invalid
bios_guard_1:
    ST [0xF000],R0
    JMP bios_ok
bios_bank_current:
    LD R0,[0xF000]
    LDI R1,0
    RET
bios_text_reset:
    PUSH16 RP3
    LDI R0,0
    ST [VCTRL],R0
    ST [0xF108],R0
    ST [0xF109],R0
    ST [0xF10A],R0
    ST [0xF10B],R0
    CALL video_init
    CALL extended_font
    POP16 RP3
    JMP bios_ok
; x, y, palette (0..2), source. Return count or FFFF on invalid geometry.
bios_text_write:
    LDS16 RP0,[SP+8]
    LDI16 RP1,40
    CMP16 RP0,RP1
    BLO bios_guard_2
    JMP bios_bad_word
bios_guard_2:
    LDS16 RP1,[SP+6]
    LDI16 RP2,30
    CMP16 RP1,RP2
    BLO bios_guard_3
    JMP bios_bad_word
bios_guard_3:
    ; Check full palette word via saved RP3.
    PUSH16 RP3
    LDI16 RP3,3
    LDS16 RP2,[SP+6]
    CMP16 RP2,RP3
    BLO bios_text_valid
    POP16 RP3
    JMP bios_bad_word
bios_text_valid:
    LDI R6,40
    SUB R6,R0
    LDI R7,0
    ADD16 RP0,RP0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,0xD600
    ADD16 RP0,RP1
    ST [0xF104],R0
    ST [0xF105],R1
    LDI R2,1
    ST [0xF107],R2
    SHL R4
    LDS16 RP0,[SP+4]
bios_text_next:
    LDX R2,[RP0]
    TEST R2,R2
    BEQ bios_text_done
    LD R3,[FONT_READY]
    TEST R3,R3
    BNE bios_text_native
    LDI R3,97
    CMP R2,R3
    BLO bios_text_ascii
    LDI R3,122
    CMP R2,R3
    BHI bios_text_ascii
    SUBI R2,32
bios_text_ascii:
    LDI R3,32
    CMP R2,R3
    BLO bios_text_replace
    LDI R3,90
    CMP R2,R3
    BLS bios_text_emit
    JR bios_text_replace
bios_text_native:
    LDI R3,32
    CMP R2,R3
    BHS bios_text_emit
bios_text_replace:
    LDI R2,63
bios_text_emit:
    ST [VD],R2
    ST [VD],R4
    INC16 RP0
    INC R7
    DEC R6
    BNE bios_text_next
bios_text_done:
    MOV R0,R7
    LDI R1,0
    POP16 RP3
    RET
bios_pad:
    LDS16 RP0,[SP+2]
    LDI16 RP1,0
    CMP16 RP0,RP1
    BEQ bios_pad0
    LDI16 RP1,1
    CMP16 RP0,RP1
    BEQ bios_guard_4
    JMP bios_bad_word
bios_guard_4:
    LD16 RP0,[0xF412]
    RET
bios_pad0:
    LD16 RP0,[0xF410]
    RET
bios_key:
    LD R0,[0xF401]
    ANDI R0,1
    BNE bios_guard_5
    JMP bios_bad_word
bios_guard_5:
    LD R0,[0xF400]
    LDI R1,0
    RET
bios_millis:
    LD16 RP0,[0xF340]
    LD16 RP1,[0xF342] ; release the 32-bit snapshot
    RET
bios_audio_stop:
    LDI R0,0
    ST [0xF200],R0
    LD R2,[0xF202]
    LDI R1,8
bios_audio_loop:
    ST [0xF202],R0
    ST [0xF213],R1
    INC R0
    CMP R0,R1
    BNE bios_audio_loop
    ST [0xF237],R1
    ST [0xF202],R2
    JMP bios_ok
bios_sd_init:
    LD R0,[STATUS]
    ANDI R0,1
    BEQ bios_guard_6
    JMP bios_busy
bios_guard_6:
    LDI R0,1
    ST [CMD],R0
    CALL wait_sd
    LDI R1,0
    RET
bios_sd_read:
    LDI R0,2
    JR bios_sd_transfer
bios_sd_write:
    LDI R0,3
bios_sd_transfer:
    MOV R5,R0
    ; Disk transfers may use global or frame RAM, never ROM, diagnostics,
    ; stack return addresses, banked RAM or MMIO. Caller owns 512 bytes.
    LDS16 RP1,[SP+2]
    LDI16 RP0,0x8010
    CMP16 RP1,RP0
    BHS bios_guard_7
    JMP bios_invalid
bios_guard_7:
    LDI16 RP0,0xBE00
    CMP16 RP1,RP0
    BLS bios_guard_8
    JMP bios_invalid
bios_guard_8:
    LD R0,[STATUS]
    ANDI R0,1
    BEQ bios_guard_9
    JMP bios_busy
bios_guard_9:
    LDS16 RP0,[SP+6]
    ST16 [0xF504],RP0
    LDS16 RP0,[SP+4]
    ST16 [0xF506],RP0
    LDI R0,3
    CMP R5,R0
    BEQ bios_sd_write_copy
    LDI R0,2
    ST [CMD],R0
    CALL wait_sd
    TEST R0,R0
    BNE bios_sd_return
    LDS16 RP1,[SP+2]
    LDI16 RP0,BUF
bios_sd_read_copy:
    LDX R4,[RP0]
    STX [RP1],R4
    INC16 RP0
    INC16 RP1
    LDI R4,0xF8
    CMP R1,R4
    BNE bios_sd_read_copy
    JMP bios_ok
bios_sd_write_copy:
    LDS16 RP1,[SP+2]
    LDI16 RP0,BUF
bios_sd_write_loop:
    LDX R4,[RP1]
    STX [RP0],R4
    INC16 RP0
    INC16 RP1
    LDI R4,0xF8
    CMP R1,R4
    BNE bios_sd_write_loop
    ; Explicit write call enables guest write permission temporarily.
    ; Host read-only protection remains enforced by the controller.
    LD R0,[0xF502]
    LDI R1,0
    PUSH16 RP0
    ORI R0,2
    ST [0xF502],R0
    LDI R0,3
    ST [CMD],R0
    CALL wait_sd
    POP16 RP1
    ST [0xF502],R2
bios_sd_return:
    LDI R1,0
    RET
bios_sd_capacity:
    LDS16 RP0,[SP+2]
    LDI16 RP1,0
    CMP16 RP0,RP1
    BEQ bios_capacity_low
    LDI16 RP1,1
    CMP16 RP0,RP1
    BEQ bios_guard_10
    JMP bios_bad_word
bios_guard_10:
    LD16 RP0,[0xF50A]
    RET
bios_capacity_low:
    LD16 RP0,[0xF508]
    RET
bios_reboot:
    JMP reset
bios_invalid:
    LDI16 RP0,0x0082
    RET
bios_busy:
    LDI16 RP0,0x0083
    RET
bios_bad_word:
    LDI16 RP0,0xFFFF
    RET
bios_ok:
    LDI16 RP0,0
    RET
; ABI 1.1: launch a verified staged A8X payload from expansion banks 0..6.
; length at SP+4, CRC at SP+2. Invalid args return 82. Once copying begins,
; this function never returns to overwritten program code. CRC RAM readback.
bios_launch_staged:
    LDS16 RP0,[SP+4]
    LDI16 RP1,0
    CMP16 RP0,RP1
    BNE bios_launch_nonzero
    JMP bios_invalid
bios_launch_nonzero:
    LDI16 RP1,0x7000
    CMP16 RP0,RP1
    BLS bios_launch_length_ok
    JMP bios_invalid
bios_launch_length_ok:
    DI
    LDI16 RP1,0x1000
    ADD16 RP0,RP1
    ST16 [DEST],RP0
    LDS16 RP0,[SP+2]
    ST16 [EXPECTED],RP0
    CALL irq_quiesce
    CALL bios_audio_stop
    LDI R0,0
    ST [0xF000],R0
    ST [LBA],R0
    LDI R0,1
    ST [0xF001],R0
    LDI R0,7
    ST [PHASE],R0
    LDI16 RP0,0xE000
    LDI16 RP1,0x1000
    LDI16 RP3,0xFFFF
bios_launch_byte:
    LDX R4,[RP0]
    STX [RP1],R4
    LDX R4,[RP1]
    XOR R7,R4
    LDI R5,8
bios_launch_bit:
    SHL R6
    RCL R7
    BCC bios_launch_no_xor
    XORI R6,0x21
    XORI R7,0x10
bios_launch_no_xor:
    DEC R5
    BNE bios_launch_bit
    INC16 RP0
    INC16 RP1
    LD16 RP2,[DEST]
    CMP16 RP1,RP2
    BEQ bios_launch_check
    LDI R4,0xF0
    CMP R1,R4
    BNE bios_launch_byte
    LD R4,[LBA]
    INC R4
    ST [LBA],R4
    ST [0xF000],R4
    LDI16 RP0,0xE000
    JR bios_launch_byte
bios_launch_check:
    ST16 [CRC],RP3
    LDI R0,0
    ST [0xF000],R0
    LD16 RP0,[EXPECTED]
    CMP16 RP0,RP3
    BEQ bios_launch_success
    LDI R0,0
    ST [DETAIL],R0
    LDI R0,5
    JMP recovery
bios_launch_success:
    LDI R0,8
    ST [PHASE],R0
    LDI R0,0
    ST [ERROR_CLASS],R0
    ST [DETAIL],R0
    DI
    SETSP 0xE000
    JMP 0x1000
