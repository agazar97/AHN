; AHN-8 C relocatable module
.extern c_61686E385F746578745F7772697465
.global c_73637265656E5F636C656172
.extern c_7669657765725F726F77
.section .bss
.section .text
__module_init:
    LDI16 RP1,6
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDI16 RP1,6
    ADD16 RP3,RP1
    RET

c_73637265656E5F636C656172:
; C commander.h:78  void screen_clear(void);
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
L_4:
; C ovl7_screen.c:3  void screen_clear(void){uint8_t y;for(y=0;y<40;++y)viewer_row[y]=32;viewer_row[40]=0;for(y=0;y<30;++y)ahn8_text_write(0,
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_6:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0028
    CMP16 RP0,RP1
    BGE L_8
; relaxed conditional jump
    LDI16 RP0,c_7669657765725F726F77
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_7:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    JR L_6
L_8:
L_5:
    LDI16 RP0,c_7669657765725F726F77
    LDI16 RP1,0x0028
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_10:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x001E
    CMP16 RP0,RP1
    BGE L_12
; relaxed conditional jump
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,c_7669657765725F726F77
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
L_11:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    JR L_10
L_12:
L_9:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
