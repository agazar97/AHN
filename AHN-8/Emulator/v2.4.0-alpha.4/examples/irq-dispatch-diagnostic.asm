; Boot payload for BIOS 1.3. Status at 8030: A5 automatic pass; 5A all 8.
; Source bitmap at 8031. Press any key and drive GPIO0 high for final pass.
.org 0x1000
    DI
    SETSP 0xE000
    LDI16 RP0,0
    ST16 [0xF382],RP0
    ST16 [0x8030],RP0
    ; BIOS version guard, descriptor version bytes.
    LD R0,[0x0F85]
    LDI R1,3
    CMP R0,R1
    BHS diag_setup
    LDI R0,0xEE
    ST [0x8030],R0
    HALT
diag_setup:
    LDI16 RP0,diag_table
    LDI16 RP1,0x8010
    LDI R4,16
diag_copy:
    LDX R5,[RP0]
    STX [RP1],R5
    INC16 RP0
    INC16 RP1
    DEC R4
    BNE diag_copy
    LDI16 RP0,0x8010
    ST16 [0x800E],RP0
    LDI R0,7
    ST [0xF102],R0
    LDI R0,1
    ST [0xF103],R0
    ; Four one-shot counter IRQs.
    LDI16 RP1,0xF300
    LDI R0,0
    LDI R4,4
    LDI R5,255
    LDI R6,1
    LDI R7,5
diag_timers:
    STX [RP1],R0
    STXI [RP1+1],R0
    STXI [RP1+2],R5
    STXI [RP1+3],R0
    STXI [RP1+6],R6
    STX [RP1],R7
    ADDI R2,16
    DEC R4
    BNE diag_timers
    ; Keyboard RX interrupt and GPIO0 rising-edge interrupt.
    LDI R0,5
    ST [0xF403],R0
    LDI R0,0
    ST [0xF802],R0
    LDI R0,255
    ST [0xF805],R0
    LDI R0,1
    ST [0xF803],R0
    ST [0xF806],R0
    ; Invalid SD command generates a completion/error IRQ, never a write.
    ST [0xF502],R0
    LDI R0,255
    ST [0xF500],R0
    ST [0xF382],R0
    EI
diag_wait:
    LD R0,[0x8031]
    LDI R1,255
    CMP R0,R1
    BEQ diag_all
    ANDI R0,0x5F
    LDI R1,0x5F
    CMP R0,R1
    BNE diag_wait
    LDI R0,0xA5
    ST [0x8030],R0
    JR diag_wait
diag_all:
    DI
    LDI16 RP0,0
    ST16 [0xF382],RP0
    ST16 [0x800E],RP0
    LDI R0,0x5A
    ST [0x8030],R0
    HALT
diag_video:
    LDI R0,0
    ST [0xF103],R0
    LDI R0,7
    ST [0xF102],R0
    LDI R0,1
    JR diag_mark
diag_timer0:
    LDI R0,1
    ST [0xF306],R0
    LDI R0,2
    JR diag_mark
diag_timer1:
    LDI R0,1
    ST [0xF316],R0
    LDI R0,4
    JR diag_mark
diag_timer2:
    LDI R0,1
    ST [0xF326],R0
    LDI R0,8
    JR diag_mark
diag_timer3:
    LDI R0,1
    ST [0xF336],R0
    LDI R0,16
    JR diag_mark
diag_input:
    LD R0,[0xF400]
    LDI R0,4
    ST [0xF403],R0
    LDI R0,12
    ST [0xF401],R0
    LDI R0,32
    JR diag_mark
diag_sd:
    LDI R0,12
    ST [0xF501],R0
    LDI R0,0
    ST [0xF502],R0
    LDI R0,64
    JR diag_mark
diag_gpio:
    LDI R0,0
    ST [0xF806],R0
    LDI R0,255
    ST [0xF805],R0
    LDI R0,128
diag_mark:
    LD R1,[0x8031]
    OR R0,R1
    ST [0x8031],R0
    RET
diag_table:
    .word diag_video,diag_timer0,diag_timer1,diag_timer2,diag_timer3,diag_input,diag_sd,diag_gpio
