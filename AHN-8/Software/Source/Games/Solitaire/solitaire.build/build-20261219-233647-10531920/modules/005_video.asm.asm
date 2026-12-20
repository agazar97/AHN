; AHN-8 C ABI: args pushed left-to-right, 16-bit each.
; gfx_flush_row(desired, shown, VRAM address, byte count, force)
; Positive even byte count. Both pointers advance in two-byte tile words.
; Foreground owns the VDP registers; timer IRQ preserves all registers.
.text
.global c_6766785F666C7573685F726F77
c_6766785F666C7573685F726F77:
    LDS16 RP0,[SP+10]
    LDS16 RP1,[SP+8]
    LDS16 RP2,[SP+4]
    ADD16 RP2,RP0
    PUSH16 RP3
    PUSH16 RP2
    LDS16 RP3,[SP+6]
    TEST R6,R6
    BEQ video_compare
    ; Forced initial frame: stream whole row without comparisons.
    LDS16 RP3,[SP+10]
    ST [0xF104],R6
    ST [0xF105],R7
    LDS16 RP2,[SP+0]
video_force:
    LDX16 RP3,[RP0]
    STX16 [RP1],RP3
    ST [0xF106],R6
    ST [0xF106],R7
    INC16 RP0
    INC16 RP0
    INC16 RP1
    INC16 RP1
    CMP16 RP0,RP2
    BNE video_force
    JR video_done
video_compare:
    LDX16 RP2,[RP0]
    LDX16 RP3,[RP1]
    CMP16 RP2,RP3
    BNE video_seek
video_skip:
    INC16 RP0
    INC16 RP0
    INC16 RP1
    INC16 RP1
    LDS16 RP2,[SP+0]
    CMP16 RP0,RP2
    BNE video_compare
    JR video_done
video_seek:
    ; Start a changed run. Address = original VRAM + current byte offset.
    MOV16 RP3,RP0
    LDS16 RP2,[SP+14]
    SUB16 RP3,RP2
    LDS16 RP2,[SP+10]
    ADD16 RP3,RP2
    ST [0xF104],R6
    ST [0xF105],R7
video_write:
    LDX16 RP3,[RP0]
    STX16 [RP1],RP3
    ST [0xF106],R6
    ST [0xF106],R7
    INC16 RP0
    INC16 RP0
    INC16 RP1
    INC16 RP1
    LDS16 RP2,[SP+0]
    CMP16 RP0,RP2
    BEQ video_done
    LDX16 RP2,[RP0]
    LDX16 RP3,[RP1]
    CMP16 RP2,RP3
    BNE video_write
    JR video_skip
video_done:
    ADJSP 2
    POP16 RP3
    RET
