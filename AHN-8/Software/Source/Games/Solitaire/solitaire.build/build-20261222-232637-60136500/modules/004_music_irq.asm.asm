.text
.global c_6D757369635F6972715F7374617274
c_6D757369635F6972715F7374617274:
    DI
    LDI R0,0
    ST [0xF382],R0
    ST [0xF383],R0
    ST [0xF300],R0
    ST [muted],R0
    ST [key_head],R0
    ST [key_tail],R0
    ST [key_fault],R0
    CALL reset_state
    LDI16 RP0,music_callback
    ST16 [0x800E],RP0
    LDI R0,1
    ST [0xF306],R0
    LDI R0,2
    ST [0xF301],R0
    ST [0xF382],R0
    LDI R0,99
    ST [0xF302],R0
    LDI R0,0
    ST [0xF303],R0
    LDI R0,7
    ST [0xF300],R0
    EI
    RET
.global c_6D757369635F6972715F7265736574
c_6D757369635F6972715F7265736574:
    DI
    CALL reset_state
    EI
    RET
.global c_6D757369635F746F67676C65
c_6D757369635F746F67676C65:
    DI
    LD R0,[muted]
    TEST R0,R0
    BEQ mute_now
    LDI R0,0
    ST [muted],R0
    LDI R0,1
    ST [delay_ticks],R0
    EI
    RET
mute_now:
    LDI R0,1
    ST [muted],R0
    CALL silence
    EI
    RET
.global c_6D757369635F6972715F77696E
c_6D757369635F6972715F77696E:
    DI
    CALL silence
    LDI R0,1
    ST [mode],R0
    ST [delay_ticks],R0
    LDI R0,0
    ST [step],R0
    LDI16 RP0,fanfare_data
    ST16 [cursor],RP0
    EI
    RET
.global c_6D757369635F73746F70
c_6D757369635F73746F70:
    DI
    LDI R0,0
    ST [0xF382],R0
    ST [0xF383],R0
    ST [0xF300],R0
    ST [0x800E],R0
    ST [0x800F],R0
    LDI R0,1
    ST [0xF306],R0
    CALL silence
    RET
reset_state:
    CALL silence
    LDI R0,0
    ST [step],R0
    ST [mode],R0
    LDI R0,1
    ST [delay_ticks],R0
    LDI16 RP0,song_data
    ST16 [cursor],RP0
    RET
silence:
    LDI R0,0
    LDI R1,8
silence_loop:
    ST [0xF202],R0
    ST [0xF213],R1
    INC R0
    CMP R0,R1
    BLO silence_loop
    RET
music_callback:
    CALL key_capture
    LD R0,[muted]
    TEST R0,R0
    BEQ check_mode
    RET
check_mode:
    LD R0,[mode]
    LDI R1,2
    CMP R0,R1
    BNE check_delay
    RET
check_delay:
    LD R0,[delay_ticks]
    DEC R0
    ST [delay_ticks],R0
    BEQ event_due
    RET
event_due:
    LD16 RP0,[cursor]
    LDI16 RP3,pitch_table
    LDI R2,0
voice_loop:
    LDI16 RP2,0
    LDX R4,[RP0]
    INC16 RP0
    TEST R4,R4
    BEQ next_voice
    ST [0xF202],R2
    LDI R3,1
    CMP R4,R3
    BEQ off_voice
    ADD16 RP2,RP3
    LDX R3,[RP2]
    ST [0xF210],R3
    INC16 RP2
    LDX R3,[RP2]
    ST [0xF211],R3
    INC16 RP2
    LDX R3,[RP2]
    ST [0xF212],R3
    LDI R3,3
    ST [0xF213],R3
    JR next_voice
off_voice:
    LDI R3,8
    ST [0xF213],R3
next_voice:
    INC R2
    LDI R4,8
    CMP R2,R4
    BLO voice_loop
    ST16 [cursor],RP0
    LD R0,[step]
    INC R0
    ST [step],R0
    LD R1,[mode]
    TEST R1,R1
    BEQ song_next
    LDI R1,8
    CMP R0,R1
    BNE short_delay
    LDI R0,2
    ST [mode],R0
    CALL silence
    RET
song_next:
    LDI R1,192
    CMP R0,R1
    BNE swing_delay
    LDI R0,0
    ST [step],R0
    LDI16 RP1,song_data
    ST16 [cursor],RP1
swing_delay:
    ANDI R0,1
    BEQ short_delay
    LDI R0,38
    ST [delay_ticks],R0
    RET
short_delay:
    LDI R0,18
    ST [delay_ticks],R0
    RET
; Raw scan-code queue, single ISR producer and interrupt-masked consumer.
.global c_6B65795F6972715F706F70
c_6B65795F6972715F706F70:
    DI
    LD R0,[key_fault]
    TEST R0,R0
    BEQ key_pop_normal
    LDI R0,0
    ST [key_fault],R0
    LDI16 RP0,65534
    EI
    RET
key_pop_normal:
    LD R0,[key_tail]
    LD R1,[key_head]
    CMP R0,R1
    BNE key_pop_data
    LDI16 RP0,65535
    EI
    RET
key_pop_data:
    LDI16 RP1,0
    MOV R2,R0
    ANDI R2,31
    LDI16 RP2,key_queue
    ADD16 RP1,RP2
    INC R0
    ANDI R0,63
    ST [key_tail],R0
    LDX R0,[RP1]
    LDI R1,0
    EI
    RET
key_capture:
    LD R0,[0xF401]
    ANDI R0,12
    BEQ key_capture_ready
    ST [0xF401],R0
    LDI R0,0
    ST [key_head],R0
    ST [key_tail],R0
    LDI R0,1
    ST [key_fault],R0
    LDI R3,32
key_flush:
    LD R0,[0xF401]
    ANDI R0,1
    BEQ key_capture_done
    LD R0,[0xF400]
    DEC R3
    BNE key_flush
    RET
key_capture_ready:
    LD R0,[key_fault]
    TEST R0,R0
    BNE key_capture_done
    LDI R3,32
key_capture_loop:
    LD R0,[0xF401]
    ANDI R0,1
    BEQ key_capture_done
    LD R0,[key_head]
    LD R1,[key_tail]
    MOV R2,R0
    SUB R2,R1
    ANDI R2,63
    LDI R1,32
    CMP R2,R1
    BEQ key_capture_done
    LDI16 RP2,0
    MOV R4,R0
    ANDI R4,31
    LDI16 RP3,key_queue
    ADD16 RP2,RP3
    LD R1,[0xF400]
    STX [RP2],R1
    INC R0
    ANDI R0,63
    ST [key_head],R0
    DEC R3
    BNE key_capture_loop
key_capture_done:
    RET
song_data:
    .byte 53,35,1,1,1,1,35,1
    .byte 71,0,29,2,20,1,1,107
    .byte 80,65,0,0,0,1,77,1
    .byte 41,0,1,1,1,8,1,107
    .byte 50,98,1,1,1,1,35,1
    .byte 0,0,29,2,20,1,1,107
    .byte 71,17,0,0,0,1,77,1
    .byte 1,0,1,1,1,56,1,107
    .byte 80,23,1,1,1,1,35,1
    .byte 5,0,44,92,101,1,1,107
    .byte 62,17,0,0,0,1,77,1
    .byte 0,0,1,1,1,71,1,107
    .byte 80,77,1,1,1,1,35,1
    .byte 71,0,44,92,101,1,1,107
    .byte 53,59,0,0,0,1,77,1
    .byte 1,0,1,1,1,89,1,107
    .byte 1,35,1,1,1,1,35,1
    .byte 53,0,29,2,20,1,1,107
    .byte 71,65,0,0,0,1,77,1
    .byte 80,0,1,1,1,8,1,107
    .byte 41,98,1,1,1,1,35,1
    .byte 50,0,29,2,20,1,1,107
    .byte 0,17,0,0,0,1,77,1
    .byte 1,0,1,1,1,56,1,107
    .byte 113,35,1,1,1,1,35,1
    .byte 50,0,29,2,20,1,1,107
    .byte 71,65,0,0,0,1,77,1
    .byte 53,0,1,1,1,8,1,107
    .byte 1,98,1,1,1,1,35,1
    .byte 71,0,29,2,20,1,1,107
    .byte 53,17,0,0,0,1,77,1
    .byte 1,0,1,1,1,56,1,107
    .byte 80,23,1,1,1,1,35,1
    .byte 5,0,44,92,101,1,1,107
    .byte 62,17,0,0,0,1,77,1
    .byte 107,0,1,1,1,71,1,107
    .byte 62,77,1,1,1,1,35,1
    .byte 0,0,44,92,101,1,1,107
    .byte 80,59,0,0,0,1,77,1
    .byte 1,0,1,1,1,89,1,107
    .byte 1,23,1,1,1,1,35,1
    .byte 80,0,44,92,101,1,1,107
    .byte 71,17,0,0,0,1,77,1
    .byte 53,0,1,1,1,71,1,107
    .byte 71,77,1,1,1,1,35,1
    .byte 80,0,44,92,101,1,1,107
    .byte 0,59,0,0,0,1,77,1
    .byte 1,0,1,1,1,89,1,107
    .byte 53,35,1,1,1,1,35,1
    .byte 71,0,29,2,20,1,1,107
    .byte 41,65,0,0,0,1,77,1
    .byte 50,0,1,1,1,8,1,107
    .byte 113,98,1,1,1,1,35,1
    .byte 50,0,29,2,20,1,1,107
    .byte 71,17,0,0,0,1,77,1
    .byte 1,0,1,1,1,56,1,107
    .byte 50,35,1,1,1,1,35,1
    .byte 80,0,29,2,20,1,1,107
    .byte 71,65,0,0,0,1,77,1
    .byte 53,0,1,1,1,8,1,107
    .byte 0,98,1,1,1,1,35,1
    .byte 1,0,29,2,20,1,1,107
    .byte 20,17,0,0,0,1,77,1
    .byte 1,0,1,1,1,56,1,107
    .byte 50,98,1,1,1,1,35,1
    .byte 113,0,11,101,89,1,1,107
    .byte 83,68,0,0,0,1,77,1
    .byte 95,0,1,1,1,80,1,107
    .byte 107,59,1,1,1,1,35,1
    .byte 113,0,11,101,89,1,1,107
    .byte 50,47,0,0,0,1,77,1
    .byte 1,0,1,1,1,38,1,107
    .byte 80,23,1,1,1,1,35,1
    .byte 5,0,44,92,101,1,1,107
    .byte 62,17,0,0,0,1,77,1
    .byte 107,0,1,1,1,71,1,107
    .byte 62,77,1,1,1,1,35,1
    .byte 80,0,44,92,101,1,1,107
    .byte 71,59,0,0,0,1,77,1
    .byte 1,0,1,1,1,89,1,107
    .byte 53,35,1,1,1,1,35,1
    .byte 71,0,29,2,20,1,1,107
    .byte 80,65,0,0,0,1,77,1
    .byte 41,0,1,1,1,8,1,107
    .byte 50,98,1,1,1,1,35,1
    .byte 71,0,29,2,20,1,1,107
    .byte 53,17,0,0,0,1,77,1
    .byte 1,0,1,1,1,56,1,107
    .byte 20,98,1,1,1,1,35,1
    .byte 56,0,11,101,89,1,1,107
    .byte 38,68,0,0,0,1,77,1
    .byte 110,0,1,1,1,80,1,107
    .byte 80,59,1,1,1,1,35,1
    .byte 71,0,11,101,89,1,1,107
    .byte 38,47,0,0,0,1,77,1
    .byte 1,0,1,1,1,38,1,107
    .byte 107,35,1,1,1,1,35,1
    .byte 14,0,29,2,20,1,1,107
    .byte 32,65,0,0,0,1,77,1
    .byte 41,0,1,1,1,8,1,107
    .byte 50,98,1,1,1,1,35,1
    .byte 0,0,29,2,20,1,1,107
    .byte 14,17,0,0,0,1,77,1
    .byte 1,0,1,1,1,56,1,107
    .byte 80,23,1,1,1,1,35,1
    .byte 5,0,44,92,101,1,1,107
    .byte 62,17,0,0,0,1,77,1
    .byte 0,0,1,1,1,71,1,107
    .byte 80,77,1,1,1,1,35,1
    .byte 71,0,44,92,101,1,1,107
    .byte 53,59,0,0,0,1,77,1
    .byte 1,0,1,1,1,89,1,107
    .byte 1,35,1,1,1,1,35,1
    .byte 53,0,29,2,20,1,1,107
    .byte 71,65,0,0,0,1,77,1
    .byte 80,0,1,1,1,8,1,107
    .byte 41,98,1,1,1,1,35,1
    .byte 50,0,29,2,20,1,1,107
    .byte 0,17,0,0,0,1,77,1
    .byte 1,0,1,1,1,56,1,107
    .byte 113,35,1,1,1,1,35,1
    .byte 50,0,29,2,20,1,1,107
    .byte 14,65,0,0,0,1,77,1
    .byte 107,0,1,1,1,8,1,107
    .byte 1,98,1,1,1,1,35,1
    .byte 14,0,29,2,20,1,1,107
    .byte 107,17,0,0,0,1,77,1
    .byte 1,0,1,1,1,56,1,107
    .byte 80,23,1,1,1,1,35,1
    .byte 5,0,44,92,101,1,1,107
    .byte 62,17,0,0,0,1,77,1
    .byte 107,0,1,1,1,71,1,107
    .byte 62,77,1,1,1,1,35,1
    .byte 0,0,44,92,101,1,1,107
    .byte 80,59,0,0,0,1,77,1
    .byte 1,0,1,1,1,89,1,107
    .byte 1,23,1,1,1,1,35,1
    .byte 80,0,44,92,101,1,1,107
    .byte 71,17,0,0,0,1,77,1
    .byte 53,0,1,1,1,71,1,107
    .byte 71,77,1,1,1,1,35,1
    .byte 80,0,44,92,101,1,1,107
    .byte 0,59,0,0,0,1,77,1
    .byte 1,0,1,1,1,89,1,107
    .byte 107,35,1,1,1,1,35,1
    .byte 14,0,29,2,20,1,1,107
    .byte 41,65,0,0,0,1,77,1
    .byte 50,0,1,1,1,8,1,107
    .byte 113,98,1,1,1,1,35,1
    .byte 50,0,29,2,20,1,1,107
    .byte 14,17,0,0,0,1,77,1
    .byte 1,0,1,1,1,56,1,107
    .byte 50,35,1,1,1,1,35,1
    .byte 80,0,29,2,20,1,1,107
    .byte 71,65,0,0,0,1,77,1
    .byte 53,0,1,1,1,8,1,107
    .byte 0,98,1,1,1,1,35,1
    .byte 1,0,29,2,20,1,1,107
    .byte 20,17,0,0,0,1,77,1
    .byte 1,0,1,1,1,56,1,107
    .byte 50,98,1,1,1,1,35,1
    .byte 113,0,11,101,89,1,1,107
    .byte 83,68,0,0,0,1,77,1
    .byte 95,0,1,1,1,80,1,107
    .byte 107,59,1,1,1,1,35,1
    .byte 113,0,11,101,89,1,1,107
    .byte 50,47,0,0,0,1,77,1
    .byte 1,0,1,1,1,38,1,107
    .byte 32,23,1,1,1,1,35,1
    .byte 5,0,44,92,101,1,1,107
    .byte 62,17,0,0,0,1,77,1
    .byte 107,0,1,1,1,71,1,107
    .byte 62,77,1,1,1,1,35,1
    .byte 32,0,44,92,101,1,1,107
    .byte 14,59,0,0,0,1,77,1
    .byte 1,0,1,1,1,89,1,107
    .byte 53,35,1,1,1,1,35,1
    .byte 71,0,29,2,20,1,1,107
    .byte 80,65,0,0,0,1,77,1
    .byte 41,0,1,1,1,8,1,107
    .byte 50,98,1,1,1,1,35,1
    .byte 71,0,29,2,20,1,1,107
    .byte 53,17,0,0,0,1,77,1
    .byte 1,0,1,1,1,56,1,107
    .byte 20,98,1,1,1,1,35,1
    .byte 56,0,11,101,89,1,1,107
    .byte 38,68,0,0,0,1,77,1
    .byte 110,0,1,1,1,80,1,107
    .byte 80,59,1,1,1,1,35,1
    .byte 71,0,11,101,89,1,1,107
    .byte 38,47,0,0,0,1,77,1
    .byte 1,0,1,1,1,38,1,107
fanfare_data:
    .byte 53,77,2,20,38,107,35,107
    .byte 8,0,0,0,0,26,1,1
    .byte 50,74,101,89,110,104,35,107
    .byte 107,0,0,0,0,86,1,1
    .byte 26,77,2,20,53,86,35,107
    .byte 0,0,0,0,0,0,1,1
    .byte 0,0,0,0,0,0,0,0
    .byte 1,1,1,1,1,1,1,1
pitch_table:
    .byte 0,0,13,194,1,15,110,4,26,132,3,40,81,1,43,163,6,48,150,0,52,23,2,52
    .byte 119,0,53,8,7,60,62,1,64,115,7,77,89,0,81,162,2,85,242,3,96,44,1,104
    .byte 238,0,105,46,4,106,202,2,120,124,2,122,200,0,126,177,4,131,112,0,148,168,0,150
    .byte 81,3,154,11,1,154,178,0,160,185,3,161,68,5,166,41,11,191,88,2,203,168,1,205
    .byte 67,6,205,133,0,208,220,1,209,92,8,211,148,5,231,33,3,240,248,4

.bss
muted: .space 1
mode: .space 1
step: .space 1
delay_ticks: .space 1
cursor: .space 2

key_head: .space 1
key_tail: .space 1
key_fault: .space 1
key_queue: .space 32
