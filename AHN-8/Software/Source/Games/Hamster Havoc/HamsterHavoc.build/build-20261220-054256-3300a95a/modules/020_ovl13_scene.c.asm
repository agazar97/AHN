; AHN-8 C relocatable module
.extern c_61686E385F766964656F5F6D6F6465
.global c_7363656E65
.extern c_61646472657373
.extern c_74696C65
.extern c_636C6561725F73707269746573
.section .bss
.section .text
__module_init:
    RET

c_7363656E65:
; C game.h:7  void scene(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
L_4:
L_5:
; C ovl13_scene.c:6  void scene(void){uint8_t x,y;ahn8_video_mode(0);address(MAP);for(y=0;y<30;y++)for(x=0;x<64;x++)tile(y>=26?1:0);clear_spr
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_61686E385F766964656F5F6D6F6465
    ADJSP +2
    LDI16 RP0,0xD600
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
L_7:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x001E
    CMP16 RP0,RP1
    BGE L_9
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_11:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0040
    CMP16 RP0,RP1
    BGE L_13
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x001A
    CMP16 RP0,RP1
    BLT L_14
; relaxed conditional jump
    LDI16 RP0,0x0001
    JR L_15
L_14:
    LDI16 RP0,0x0000
L_15:
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C65
    ADJSP +2
L_12:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
    JR L_11
L_13:
L_10:
L_8:
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
    JR L_7
L_9:
L_6:
    CALL c_636C6561725F73707269746573
    LDI16 RP0,0x0005
    PUSH16 RP0
    CALL c_61686E385F766964656F5F6D6F6465
    ADJSP +2
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
