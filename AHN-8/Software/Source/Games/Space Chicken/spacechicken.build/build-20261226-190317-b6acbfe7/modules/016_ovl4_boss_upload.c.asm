; AHN-8 C relocatable module
.extern c_61686E385F7672616D5F7772697465
.global c_626F73735F75706C6F6164
.extern c_6765745F626F73735F74696C6573
.section .bss
.section .text
__module_init:
    RET

c_626F73735F75706C6F6164:
; C game.h:26  void boss_upload(void);
    LDI16 RP1,36
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
L_4:
L_5:
L_6:
; C ovl4_boss_upload.c:3  void boss_upload(void){uint8_t i,j,buf[32];const uint8_t *tiles=get_boss_tiles();for(i=0;i<16;i++){for(j=0;j<32;j++)buf[
    CALL c_6765745F626F73735F74696C6573
    STXI16 [RP3+34],RP0
L_7:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_12
L_9:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
    JR L_18
L_15:
    LDI16 RP0,2
    ADD16 RP0,RP3
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+34]
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_16:
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
L_18:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BLT L_15
; relaxed conditional jump
L_17:
L_14:
    LDI16 RP0,0xA300
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,2
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0020
    PUSH16 RP0
    CALL c_61686E385F7672616D5F7772697465
    ADJSP +6
L_13:
L_10:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
L_12:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    BGE +3
    JMP L_9
L_11:
L_8:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,36
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
