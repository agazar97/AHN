; AHN-8 C relocatable module
.extern c_61686E385F706164
.extern c_61686E385F7363726F6C6C
.extern c_61686E385F636F6E736F6C65325F6B6579
.extern c_74696C655F6174
.extern c_636C6561725F73707269746573
.extern c_746578745F6174
.global c_656E7669726F6E6D656E745F6D656E75
.extern c_656E7669726F6E6D656E74
.section .bss
.section .text
__module_init:
    RET

c_656E7669726F6E6D656E745F6D656E75:
; C game.h:40  void environment_menu(void);
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
L_4:
L_5:
L_6:
L_7:
L_8:
; C ovl20_world_menu.c:2  void environment_menu(void){uint8_t v,i;uint16_t k,p,last;v=environment;last=AHN8_PAD_START;clear_sprites();ahn8_scroll(
    LD R0,[c_656E7669726F6E6D656E74]
    LDI R1,0
    LDI R1,0
    STXI [RP3+0],R0
    LDI16 RP0,0x0008
    STXI16 [RP3+6],RP0
    CALL c_636C6561725F73707269746573
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_61686E385F7363726F6C6C
    ADJSP +4
L_10:
    LDI16 RP0,0x0001
    OR R0,R1
    BNE +3
    JMP L_12
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
L_15:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x001E
    CMP16 RP0,RP1
    BGE L_17
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_0
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_16:
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
    JR L_15
L_17:
L_14:
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_1
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0008
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0007
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_2
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0008
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_3
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0008
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000D
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_4
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0008
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0010
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_5
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0007
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0003
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x002B
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C655F6174
    ADJSP +6
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    BNE L_18
; relaxed conditional jump
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0015
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_6
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_18:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_20
; relaxed conditional jump
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0015
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_7
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_20:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_22
; relaxed conditional jump
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0015
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_8
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_22:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_24
; relaxed conditional jump
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0015
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_9
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_24:
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0019
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_10
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_27:
    LDI16 RP0,0x0001
    OR R0,R1
    BNE +3
    JMP L_29
    CALL c_61686E385F636F6E736F6C65325F6B6579
    STXI16 [RP3+2],RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_61686E385F706164
    ADJSP +2
    STXI16 [RP3+4],RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_31
; relaxed conditional jump
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
L_31:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0077
    CMP16 RP0,RP1
    BEQ L_35
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    BEQ L_37
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_38
L_37:
    LDI16 RP0,0
L_38:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_36
L_35:
    LDI16 RP0,1
L_36:
    OR R0,R1
    BEQ L_33
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    ANDI R0,3
    LDI R1,0
    LDI R1,0
    STXI [RP3+0],R0
    LDXI16 RP0,[RP3+4]
    STXI16 [RP3+6],RP0
    JMP L_29
L_39:
L_33:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0073
    CMP16 RP0,RP1
    BEQ L_42
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    ANDI R0,32
    LDI R1,0
    OR R0,R1
    BEQ L_44
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    ANDI R0,32
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_45
L_44:
    LDI16 RP0,0
L_45:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_43
L_42:
    LDI16 RP0,1
L_43:
    OR R0,R1
    BEQ L_40
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    ANDI R0,3
    LDI R1,0
    LDI R1,0
    STXI [RP3+0],R0
    LDXI16 RP0,[RP3+4]
    STXI16 [RP3+6],RP0
    JMP L_29
L_46:
L_40:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    BEQ L_51
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_52
L_51:
    LDI16 RP0,1
L_52:
    OR R0,R1
    BNE L_49
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    ANDI R0,8
    LDI R1,0
    OR R0,R1
    BEQ L_53
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    ANDI R0,8
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_54
L_53:
    LDI16 RP0,0
L_54:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_50
L_49:
    LDI16 RP0,1
L_50:
    OR R0,R1
    BEQ L_47
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [c_656E7669726F6E6D656E74+0],R0
    LDI16 RP0,0
    JR L_1
L_55:
L_47:
    LDXI16 RP0,[RP3+4]
    STXI16 [RP3+6],RP0
L_30:
L_28:
    JMP L_27
L_29:
L_26:
L_13:
L_11:
    JMP L_10
L_12:
L_9:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
; 16-bit shift and add. Return low product in RP0.
__mul:
    LDI16 RP2,0
__mul_loop:
    SHR R3
    RCR R2
    BCC __mul_next
    ADD16 RP2,RP0
__mul_next:
    ADD16 RP0,RP0
    TEST R3,R3
    BNE __mul_loop
    TEST R2,R2
    BNE __mul_loop
    MOV16 RP0,RP2
    RET
str_0:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,0
str_1:
    .byte 67,72,79,79,83,69,32,89,79,85,82,32,82,79,65,68
    .byte 0
str_2:
    .byte 67,79,85,78,84,82,89,83,73,68,69,0
str_3:
    .byte 68,69,83,69,82,84,32,68,85,78,69,83,0
str_4:
    .byte 83,78,79,87,89,32,77,79,85,78,84,65,73,78,83,0
str_5:
    .byte 84,72,69,32,77,79,79,78,0
str_6:
    .byte 82,79,76,76,73,78,71,32,71,82,69,69,78,32,72,73
    .byte 76,76,83,0
str_7:
    .byte 76,79,79,83,69,32,83,65,78,68,32,65,78,68,32,68
    .byte 85,78,69,83,0
str_8:
    .byte 83,84,69,69,80,32,83,76,73,80,80,69,82,89,32,83
    .byte 76,79,80,69,83,0
str_9:
    .byte 76,79,87,32,71,82,65,86,73,84,89,32,66,73,71,32
    .byte 74,85,77,80,83,0
str_10:
    .byte 87,32,83,32,83,69,76,69,67,84,32,69,78,84,69,82
    .byte 32,68,82,73,86,69,0
