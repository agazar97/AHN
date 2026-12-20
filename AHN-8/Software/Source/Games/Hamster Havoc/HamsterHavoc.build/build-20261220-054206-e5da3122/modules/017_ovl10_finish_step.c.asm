; AHN-8 C relocatable module
.extern c_746578745F6174
.extern c_737072697465
.extern c_736F756E64
.extern c_736176655F73636F726573
.extern c_687564
.extern c_68616D737465725F617274
.global c_66696E6973685F73746570
.extern c_726174696E6773
.extern c_68616D73746572
.extern c_7374617273
.extern c_62657374
.extern c_73636F7265
.extern c_6B696E64
.extern c_616C697665
.extern c_636F756E74
.extern c_6C6576656C
.extern c_73686F7473
.extern c_7374617465
.extern c_666C69676874
.extern c_736574746C65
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

c_66696E6973685F73746570:
; C state.h:31  void finish_step(void);
    LDI16 RP1,18
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
L_4:
; C ovl10_finish_step.c:2  void finish_step(void){uint8_t i; if(!flight&&!settle){for(i=0;i<count;i++)if(alive[i]&&kind[i]==5)break;if(i==count){st
    LD R0,[c_666C69676874]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_7
; relaxed conditional jump
    LD R0,[c_736574746C65]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_8
L_7:
    LDI16 RP0,0
L_8:
    OR R0,R1
    BNE +3
    JMP L_5
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_11:
    LDXI R0,[RP3+0]
    LDI R1,0
    LD R2,[c_636F756E74]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_13
; relaxed conditional jump
    LDI16 RP0,c_616C697665
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_16
; relaxed conditional jump
    LDI16 RP0,c_6B696E64
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_17
L_16:
    LDI16 RP0,0
L_17:
    OR R0,R1
    BEQ L_14
; relaxed conditional jump
    JR L_13
L_14:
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
    LDXI R0,[RP3+0]
    LDI R1,0
    LD R2,[c_636F756E74]
    LDI R3,0
    CMP16 RP0,RP1
    BEQ +3
    JMP L_18
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_7374617465+0],R0
    LD R0,[c_73686F7473]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLT L_21
; relaxed conditional jump
    LDI16 RP0,0x0003
    JR L_22
L_21:
    LD R0,[c_73686F7473]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BLT L_23
; relaxed conditional jump
    LDI16 RP0,0x0002
    JR L_24
L_23:
    LDI16 RP0,0x0001
L_24:
L_22:
    LDI R1,0
    ST [c_7374617273+0],R0
    LD R0,[c_7374617273]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_726174696E6773
    LD R2,[c_6C6576656C]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BGT L_27
; relaxed conditional jump
    LD16 RP0,[c_73636F7265]
    PUSH16 RP0
    LDI16 RP0,c_62657374
    LD R2,[c_6C6576656C]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHI +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_28
L_27:
    LDI16 RP0,1
L_28:
    OR R0,R1
    BNE +3
    JMP L_25
    LD R0,[c_7374617273]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_726174696E6773
    LD R2,[c_6C6576656C]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLE L_30
; relaxed conditional jump
    LDI16 RP0,c_726174696E6773
    LD R2,[c_6C6576656C]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LD R0,[c_7374617273]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_30:
    LD16 RP0,[c_73636F7265]
    PUSH16 RP0
    LDI16 RP0,c_62657374
    LD R2,[c_6C6576656C]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLS L_32
; relaxed conditional jump
    LDI16 RP0,c_62657374
    LD R2,[c_6C6576656C]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LD16 RP0,[c_73636F7265]
    POP16 RP1
    STX16 [RP1],RP0
L_32:
    CALL c_736176655F73636F726573
L_29:
L_25:
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0010
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_7374617273]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_34
; relaxed conditional jump
    LDI16 RP0,str_0
    JR L_35
L_34:
    LD R0,[c_7374617273]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_36
; relaxed conditional jump
    LDI16 RP0,str_1
    JR L_37
L_36:
    LDI16 RP0,str_2
L_37:
L_35:
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000C
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_3
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000E
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_4
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000F
    LDI R1,0
    PUSH16 RP0
    CALL c_736F756E64
    ADJSP +4
L_20:
    JMP L_19
L_18:
    LD R0,[c_73686F7473]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_38
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    ST [c_7374617465+0],R0
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000C
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_5
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000E
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_6
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_40:
    JMP L_39
L_38:
    LD R0,[c_68616D73746572]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0005
    LD R2,[c_73686F7473]
    LDI R3,0
    SUB16 RP0,RP1
    LDI16 RP1,0x0003
    CALL __sdiv
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BEQ L_42
; relaxed conditional jump
    LDI16 RP0,0x0005
    LD R2,[c_73686F7473]
    LDI R3,0
    SUB16 RP0,RP1
    LDI16 RP1,0x0003
    CALL __sdiv
    MOV16 RP0,RP2
    LDI R1,0
    ST [c_68616D73746572+0],R0
    CALL c_687564
L_44:
L_42:
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0020
    PUSH16 RP0
    LDI16 RP0,0x00B8
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_68616D737465725F617274
    ADJSP +2
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_737072697465
    ADJSP +12
L_41:
L_39:
L_19:
L_9:
L_5:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,18
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
; Unsigned restoring division, with a sign wrapper.
; RP0 = quotient, RP2 = remainder. R7 bit 0 negates the quotient.
; Bit 1 negates the remainder, which follows the dividend's sign.
__sdiv:
    PUSH16 RP3
    LDI R7,0
    TEST R1,R1
    BPL __div_rhs
    NOT R0
    NOT R1
    INC16 RP0
    LDI R7,3
__div_rhs:
    TEST R3,R3
    BPL __div_run
    NOT R2
    NOT R3
    INC16 RP1
    XORI R7,1
    JR __div_run
__udiv:
    PUSH16 RP3
    LDI R7,0
__div_run:
    MOV R6,R2
    OR R6,R3
    BEQ __div_zero
    LDI R6,16
    LDI16 RP2,0
__div_loop:
    ADD16 RP0,RP0
    ADC16 RP2,RP2
    CMP16 RP2,RP1
    BLO __div_next
    SUB16 RP2,RP1
    INC16 RP0
__div_next:
    DEC R6
    BNE __div_loop
    SHR R7
    BCC __div_sign_r
    NOT R0
    NOT R1
    INC16 RP0
__div_sign_r:
    SHR R7
    BCC __div_done
    NOT R4
    NOT R5
    INC16 RP2
__div_done:
    POP16 RP3
    RET
__div_zero:
    HALT
    JR __div_zero
str_0:
    .byte 51,32,83,84,65,82,83,0
str_1:
    .byte 50,32,83,84,65,82,83,0
str_2:
    .byte 49,32,83,84,65,82,32,0
str_3:
    .byte 82,65,84,83,32,68,69,70,69,65,84,69,68,0
str_4:
    .byte 80,82,69,83,83,32,69,78,84,69,82,0
str_5:
    .byte 79,85,84,32,79,70,32,72,65,77,83,84,69,82,83,0
str_6:
    .byte 69,78,84,69,82,32,84,79,32,82,69,84,82,89,0
