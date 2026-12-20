.text
.global c_617564696F5F68616E646C65725F61646472657373
.extern c_66785F70656E64696E67
.extern c_6972715F646976
.extern c_6972715F62656174
.extern c_6972715F696E646578
.extern c_6972715F6761746530
.extern c_6972715F6761746531
.extern c_6972715F6761746532
c_617564696F5F68616E646C65725F61646472657373:
    LDI16 RP0,audio_irq
    RET
.extern c_656E67696E655F7069746368
.extern c_656E67696E655F6F6E
.extern c_656E67696E655F67617465
audio_irq:
    LDI R0,1
    ST [0xF316],R0
    LDI R0,1
    ST [0xF202],R0
    LD R0,[c_656E67696E655F6F6E]
    TEST R0,R0
    BEQ engine_stop
    LDI R0,0
    ST [0xF210],R0
    LD R0,[c_656E67696E655F7069746368]
    ST [0xF211],R0
    LDI R0,0
    ST [0xF212],R0
    LD R0,[c_656E67696E655F67617465]
    TEST R0,R0
    BNE engine_commit
    LDI R0,1
    ST [c_656E67696E655F67617465],R0
    LDI R0,3
    ST [0xF213],R0
    JMP engine_done
engine_commit:
    LDI R0,1
    ST [0xF213],R0
    JMP engine_done
engine_stop:
    LDI R0,0
    ST [c_656E67696E655F67617465],R0
    LDI R0,4
    ST [0xF213],R0
engine_done:
    LD R0,[c_6972715F6761746532]
    TEST R0,R0
    BEQ fx_check
    DEC R0
    ST [c_6972715F6761746532],R0
    BNE fx_check
    LDI R0,2
    ST [0xF202],R0
    LDI R0,4
    ST [0xF213],R0
fx_check:
    LD R2,[c_66785F70656E64696E67]
    TEST R2,R2
    BEQ music_div
    LDI R0,0
    ST [c_66785F70656E64696E67],R0
    LDI R0,2
    ST [0xF202],R0
    LDI R0,15
    ST [c_6972715F6761746532],R0
    CALL play_note
music_div:
    LD R0,[c_6972715F646976]
    INC R0
    LDI R1,3
    CMP R0,R1
    BEQ music_tick
    ST [c_6972715F646976],R0
    RET
music_tick:
    LDI R0,0
    ST [c_6972715F646976],R0
    LD R0,[c_6972715F62656174]
    TEST R0,R0
    BEQ new_beat
    DEC R0
    ST [c_6972715F62656174],R0
    RET
new_beat:
    LDI R0,6
    ST [c_6972715F62656174],R0
    LD R3,[c_6972715F696E646578]
    INC R3
    LDI R1,64
    CMP R3,R1
    BNE index_ok
    LDI R3,0
index_ok:
    ST [c_6972715F696E646578],R3
    LDI R0,0
    LDI R1,0
    MOV R0,R3
    LDI16 RP2,0
    MOV R4,R3
    ADD16 RP0,RP0
    ADD16 RP0,RP2
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    LDI16 RP1,music_table
    ADD16 RP0,RP1
    LDI R5,0
    ST [0xF202],R5
    LDX R4,[RP0]
    ST [0xF210],R4
    INC16 RP0
    LDX R4,[RP0]
    ST [0xF211],R4
    INC16 RP0
    LDX R4,[RP0]
    ST [0xF212],R4
    INC16 RP0
    LDX R4,[RP0]
    ST [0xF213],R4
    INC16 RP0
    LDI R5,3
    ST [0xF202],R5
    LDX R4,[RP0]
    ST [0xF210],R4
    INC16 RP0
    LDX R4,[RP0]
    ST [0xF211],R4
    INC16 RP0
    LDX R4,[RP0]
    ST [0xF212],R4
    INC16 RP0
    LDX R4,[RP0]
    ST [0xF213],R4
    INC16 RP0
    LDI R5,4
    ST [0xF202],R5
    LDX R4,[RP0]
    ST [0xF210],R4
    INC16 RP0
    LDX R4,[RP0]
    ST [0xF211],R4
    INC16 RP0
    LDX R4,[RP0]
    ST [0xF212],R4
    INC16 RP0
    LDX R4,[RP0]
    ST [0xF213],R4
    INC16 RP0
    RET
music_table:
    .byte 13,194,1,3,131,112,0,3,0,0,0,4
    .byte 7,55,2,3,6,225,0,3,132,27,1,3
    .byte 80,162,2,3,148,168,0,3,0,0,0,4
    .byte 26,132,3,3,6,225,0,3,40,81,1,3
    .byte 80,162,2,3,131,112,0,3,0,0,0,4
    .byte 7,55,2,3,194,141,0,3,132,27,1,3
    .byte 42,249,1,3,148,168,0,3,0,0,0,4
    .byte 7,55,2,3,6,225,0,3,40,81,1,3
    .byte 191,88,2,3,48,150,0,3,0,0,0,4
    .byte 228,244,2,3,95,44,1,3,114,122,1,3
    .byte 26,132,3,3,6,225,0,3,0,0,0,4
    .byte 126,177,4,3,95,44,1,3,13,194,1,3
    .byte 26,132,3,3,48,150,0,3,0,0,0,4
    .byte 228,244,2,3,57,189,0,3,114,122,1,3
    .byte 80,162,2,3,6,225,0,3,0,0,0,4
    .byte 228,244,2,3,95,44,1,3,13,194,1,3
    .byte 80,162,2,3,131,112,0,3,0,0,0,4
    .byte 7,55,2,3,6,225,0,3,132,27,1,3
    .byte 13,194,1,3,148,168,0,3,0,0,0,4
    .byte 7,55,2,3,6,225,0,3,40,81,1,3
    .byte 80,162,2,3,131,112,0,3,0,0,0,4
    .byte 26,132,3,3,194,141,0,3,132,27,1,3
    .byte 84,242,3,3,148,168,0,3,0,0,0,4
    .byte 26,132,3,3,6,225,0,3,40,81,1,3
    .byte 149,81,3,3,148,168,0,3,0,0,0,4
    .byte 84,242,3,3,40,81,1,3,203,168,1,3
    .byte 161,68,5,3,149,252,0,3,0,0,0,4
    .byte 84,242,3,3,40,81,1,3,42,249,1,3
    .byte 149,81,3,3,148,168,0,3,0,0,0,4
    .byte 228,244,2,3,101,212,0,3,203,168,1,3
    .byte 80,162,2,3,149,252,0,3,0,0,0,4
    .byte 0,0,0,4,40,81,1,3,42,249,1,3
    .byte 26,132,3,3,131,112,0,3,0,0,0,4
    .byte 26,132,3,3,6,225,0,3,132,27,1,3
    .byte 80,162,2,3,148,168,0,3,0,0,0,4
    .byte 7,55,2,3,6,225,0,3,40,81,1,3
    .byte 80,162,2,3,131,112,0,3,0,0,0,4
    .byte 7,55,2,3,194,141,0,3,132,27,1,3
    .byte 13,194,1,3,148,168,0,3,0,0,0,4
    .byte 42,249,1,3,6,225,0,3,40,81,1,3
    .byte 191,88,2,3,48,150,0,3,0,0,0,4
    .byte 228,244,2,3,95,44,1,3,114,122,1,3
    .byte 26,132,3,3,6,225,0,3,0,0,0,4
    .byte 228,244,2,3,95,44,1,3,13,194,1,3
    .byte 126,177,4,3,48,150,0,3,0,0,0,4
    .byte 26,132,3,3,57,189,0,3,114,122,1,3
    .byte 228,244,2,3,6,225,0,3,0,0,0,4
    .byte 80,162,2,3,95,44,1,3,13,194,1,3
    .byte 80,162,2,3,148,168,0,3,0,0,0,4
    .byte 149,81,3,3,40,81,1,3,203,168,1,3
    .byte 84,242,3,3,149,252,0,3,0,0,0,4
    .byte 126,177,4,3,40,81,1,3,42,249,1,3
    .byte 84,242,3,3,148,168,0,3,0,0,0,4
    .byte 149,81,3,3,101,212,0,3,203,168,1,3
    .byte 228,244,2,3,149,252,0,3,0,0,0,4
    .byte 80,162,2,3,40,81,1,3,42,249,1,3
    .byte 26,132,3,3,131,112,0,3,0,0,0,4
    .byte 80,162,2,3,6,225,0,3,132,27,1,3
    .byte 7,55,2,3,148,168,0,3,0,0,0,4
    .byte 42,249,1,3,6,225,0,3,40,81,1,3
    .byte 13,194,1,3,131,112,0,3,0,0,0,4
    .byte 7,55,2,3,194,141,0,3,132,27,1,3
    .byte 13,194,1,3,148,168,0,3,0,0,0,4
    .byte 0,0,0,4,6,225,0,3,40,81,1,3
play_note:
fx0:
    LDI R1,2
    CMP R2,R1
    BNE fx1
    LDI R0,2
    ST [0xF202],R0
    LDI R0,225
    ST [0xF210],R0
    LDI R0,70
    ST [0xF211],R0
    LDI R0,0
    ST [0xF212],R0
    LDI R0,3
    ST [0xF213],R0
    RET
fx1:
    LDI R1,3
    CMP R2,R1
    BNE fx2
    LDI R0,2
    ST [0xF202],R0
    LDI R0,205
    ST [0xF210],R0
    LDI R0,133
    ST [0xF211],R0
    LDI R0,0
    ST [0xF212],R0
    LDI R0,3
    ST [0xF213],R0
    RET
fx2:
    LDI R1,12
    CMP R2,R1
    BNE fx3
    LDI R0,2
    ST [0xF202],R0
    LDI R0,26
    ST [0xF210],R0
    LDI R0,132
    ST [0xF211],R0
    LDI R0,3
    ST [0xF212],R0
    LDI R0,3
    ST [0xF213],R0
    RET
fx3:
    LDI R1,15
    CMP R2,R1
    BNE fx4
    LDI R0,2
    ST [0xF202],R0
    LDI R0,211
    ST [0xF210],R0
    LDI R0,148
    ST [0xF211],R0
    LDI R0,5
    ST [0xF212],R0
    LDI R0,3
    ST [0xF213],R0
    RET
fx4:
    RET
