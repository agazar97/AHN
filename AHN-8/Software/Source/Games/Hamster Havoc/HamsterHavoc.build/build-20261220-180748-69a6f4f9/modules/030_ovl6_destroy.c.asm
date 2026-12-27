; AHN-8 C relocatable module
.extern c_74696C655F6174
.extern c_736F756E64
.extern c_6275727374
.extern c_6E756D626572
.global c_64657374726F79
.extern c_70656E64696E67
.extern c_73636F7265
.extern c_6278
.extern c_6279
.extern c_6B696E64
.extern c_616C697665
.extern c_636F756E74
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

c_64657374726F79:
; C state.h:27  void destroy(uint8_t i);
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_2:
L_4:
L_5:
L_6:
L_7:
L_8:
L_9:
; C ovl6_destroy.c:2  void destroy(uint8_t i){uint8_t j,k,head,tail;int dx,dy;if(!alive[i])return;head=0;tail=1;pending[0]=i;alive[i]=0;while(
    LDI16 RP0,c_616C697665
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_10
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_10:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+4],R0
    LDI16 RP0,c_70656E64696E67
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_616C697665
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_13:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDXI R2,[RP3+4]
    LDI R3,0
    CMP16 RP0,RP1
    BLT +3
    JMP L_15
    LDI16 RP0,c_70656E64696E67
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+3],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
    LDI16 RP0,c_6278
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_6279
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C655F6174
    ADJSP +6
    LDI16 RP0,c_6278
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    PUSH16 RP0
    LDI16 RP0,c_6279
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    PUSH16 RP0
    LDI16 RP0,c_6B696E64
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6275727374
    ADJSP +6
    LD16 RP0,[c_73636F7265]
    PUSH16 RP0
    LDI16 RP0,c_6B696E64
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BNE L_17
; relaxed conditional jump
    LDI16 RP0,0x0064
    JR L_18
L_17:
    LDI16 RP0,0x000A
L_18:
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    ST16 [c_73636F7265+0],RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_6B696E64
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0019
    CMP16 RP0,RP1
    BNE L_19
; relaxed conditional jump
    LDI16 RP0,0x000F
    JR L_20
L_19:
    LDI16 RP0,c_6B696E64
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BNE L_21
; relaxed conditional jump
    LDI16 RP0,0x000E
    JR L_22
L_21:
    LDI16 RP0,c_6B696E64
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0018
    CMP16 RP0,RP1
    BNE L_23
; relaxed conditional jump
    LDI16 RP0,0x000B
    JR L_24
L_23:
    LDI16 RP0,c_6B696E64
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_25
; relaxed conditional jump
    LDI16 RP0,0x0002
    JR L_26
L_25:
    LDI16 RP0,0x0003
L_26:
L_24:
L_22:
L_20:
    LDI R1,0
    PUSH16 RP0
    CALL c_736F756E64
    ADJSP +4
    LDI16 RP0,c_6B696E64
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0019
    CMP16 RP0,RP1
    BEQ +3
    JMP L_27
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
L_31:
    LDXI R0,[RP3+1]
    LDI R1,0
    LD R2,[c_636F756E74]
    LDI R3,0
    CMP16 RP0,RP1
    BLT +3
    JMP L_33
    LDI16 RP0,c_616C697665
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_34
    LDI16 RP0,c_6278
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_6278
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    STXI16 [RP3+5],RP0
    LDI16 RP0,c_6279
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_6279
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    STXI16 [RP3+7],RP0
    LDXI16 RP0,[RP3+5]
    LDI16 RP1,0xFFFE
    CMP16 RP0,RP1
    BLT L_43
; relaxed conditional jump
    LDXI16 RP0,[RP3+5]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_44
L_43:
    LDI16 RP0,0
L_44:
    OR R0,R1
    BEQ L_41
; relaxed conditional jump
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0xFFFE
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_42
L_41:
    LDI16 RP0,0
L_42:
    OR R0,R1
    BEQ L_39
; relaxed conditional jump
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_40
L_39:
    LDI16 RP0,0
L_40:
    OR R0,R1
    BEQ L_37
; relaxed conditional jump
    LDI16 RP0,c_616C697665
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_70656E64696E67
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_45:
L_37:
L_36:
L_34:
L_32:
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
    JMP L_31
L_33:
L_30:
L_29:
L_27:
L_16:
L_14:
    JMP L_13
L_15:
L_12:
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[c_73636F7265]
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    CALL c_6E756D626572
    ADJSP +8
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
