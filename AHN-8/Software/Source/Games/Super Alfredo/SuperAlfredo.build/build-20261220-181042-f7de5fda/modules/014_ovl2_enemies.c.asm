; AHN-8 C relocatable module
.extern c_736F756E64
.extern c_67726F756E645F726F77
.global c_656E656D6965735F7469636B
.extern c_7078
.extern c_7079
.extern c_7678
.extern c_7679
.extern c_63616D657261
.extern c_73636F7265
.extern c_6C6576656C
.extern c_67726F756E646564
.extern c_66616365
.extern c_7469636B
.extern c_646F6E65
.extern c_656E656D795F616C697665
.extern c_6578
.extern c_6579
.extern c_706F7765726564
.extern c_696E76756C6E
.extern c_6F6C647079
.extern c_65646972
.section .bss
.section .text
__module_init:
    RET

c_656E656D6965735F7469636B:
; C game.h:21  void enemies_tick(void);
    LDI16 RP1,10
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
; C ovl2_enemies.c:2  void enemies_tick(void){uint8_t i;int x,y,n; x=px>>4;y=py>>4;for(i=0;i<8;i++){if(!enemy_alive[i])continue;if(ex[i]<(int)
    LD16 RP0,[c_7078]
    LDI R2,4
L_8:
    SAR R1
    RCR R0
    DEC R2
    BNE L_8
    STXI16 [RP3+1],RP0
    LD16 RP0,[c_7079]
    LDI R2,4
L_9:
    SAR R1
    RCR R0
    DEC R2
    BNE L_9
    STXI16 [RP3+3],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_11:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT +3
    JMP L_13
    LDI16 RP0,c_656E656D795F616C697665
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
    BEQ L_15
; relaxed conditional jump
    JMP L_12
L_15:
    LDI16 RP0,c_6578
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LD16 RP0,[c_63616D657261]
    LDI16 RP1,0x0018
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLT L_19
; relaxed conditional jump
    LDI16 RP0,c_6578
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LD16 RP0,[c_63616D657261]
    LDI16 RP1,0x0158
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_20
L_19:
    LDI16 RP0,1
L_20:
    OR R0,R1
    BEQ L_17
; relaxed conditional jump
    JMP L_12
L_17:
    LD R0,[c_6C6576656C]
    LDI R1,0
    OR R0,R1
    BNE L_23
; relaxed conditional jump
    LD R0,[c_7469636B]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_24
L_23:
    LDI16 RP0,1
L_24:
    OR R0,R1
    BNE +3
    JMP L_21
    LDI16 RP0,c_6578
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,c_65646972
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    TEST R0,R0
    BPL +3
    LDI R1,255
    PUSH16 RP0
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLT L_26
; relaxed conditional jump
    LDI16 RP0,0x0002
    JR L_27
L_26:
    LDI16 RP0,0x0001
L_27:
    MOV16 RP1,RP0
    POP16 RP0
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+5],RP0
    LDXI16 RP0,[RP3+5]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT L_32
; relaxed conditional jump
    LDXI16 RP0,[RP3+5]
    LDI16 RP1,0x03A8
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_33
L_32:
    LDI16 RP0,1
L_33:
    OR R0,R1
    BEQ +3
    JMP L_30
    LDXI16 RP0,[RP3+5]
    PUSH16 RP0
    LDI16 RP0,c_65646972
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    TEST R0,R0
    BPL +3
    LDI R1,255
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLE L_34
; relaxed conditional jump
    LDI16 RP0,0x0007
    JR L_35
L_34:
    LDI16 RP0,0x0000
L_35:
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    PUSH16 RP0
    CALL c_67726F756E645F726F77
    ADJSP +2
    PUSH16 RP0
    LDI16 RP0,c_6578
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    PUSH16 RP0
    CALL c_67726F756E645F726F77
    ADJSP +2
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_31
L_30:
    LDI16 RP0,1
L_31:
    OR R0,R1
    BEQ L_28
; relaxed conditional jump
    LDI16 RP0,c_65646972
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_65646972
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    TEST R0,R0
    BPL +3
    LDI R1,255
    NOT R0
    NOT R1
    INC16 RP0
    LDI R1,0
    TEST R0,R0
    BPL +3
    LDI R1,255
    POP16 RP1
    STX [RP1],R0
    JR L_29
L_28:
    LDI16 RP0,c_6578
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+5]
    POP16 RP1
    STX16 [RP1],RP0
L_29:
L_25:
L_21:
    LDXI16 RP0,[RP3+1]
    LDI16 RP1,0x000D
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_6578
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLE L_42
; relaxed conditional jump
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    LDI16 RP0,c_6578
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_43
L_42:
    LDI16 RP0,0
L_43:
    OR R0,R1
    BEQ L_40
; relaxed conditional jump
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x0010
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_6579
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_41
L_40:
    LDI16 RP0,0
L_41:
    OR R0,R1
    BEQ L_38
; relaxed conditional jump
    LDXI16 RP0,[RP3+3]
    PUSH16 RP0
    LDI16 RP0,c_6579
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_39
L_38:
    LDI16 RP0,0
L_39:
    OR R0,R1
    BNE +3
    JMP L_36
    LD16 RP0,[c_7679]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLT L_47
; relaxed conditional jump
    LD16 RP0,[c_6F6C647079]
    LDI R2,4
L_49:
    SAR R1
    RCR R0
    DEC R2
    BNE L_49
    LDI16 RP1,0x0010
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_6579
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    INC16 RP0
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_48
L_47:
    LDI16 RP0,0
L_48:
    OR R0,R1
    BEQ L_45
; relaxed conditional jump
    LDI16 RP0,c_656E656D795F616C697665
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LD16 RP0,[c_73636F7265]
    LDI16 RP1,0x00FA
    ADD16 RP0,RP1
    ST16 [c_73636F7265+0],RP0
    LDI16 RP0,0xFFA8
    ST16 [c_7679+0],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_67726F756E646564+0],R0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000C
    LDI R1,0
    PUSH16 RP0
    CALL c_736F756E64
    ADJSP +4
L_50:
    JMP L_46
L_45:
    LD R0,[c_696E76756C6E]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_51
; relaxed conditional jump
    LD R0,[c_706F7765726564]
    LDI R1,0
    OR R0,R1
    BEQ L_54
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_706F7765726564+0],R0
    LDI16 RP0,0x003C
    LDI R1,0
    ST [c_696E76756C6E+0],R0
    LD R0,[c_66616365]
    LDI R1,0
    OR R0,R1
    BEQ L_57
; relaxed conditional jump
    LDI16 RP0,0x0020
    JR L_58
L_57:
    LDI16 RP0,0xFFE0
L_58:
    ST16 [c_7678+0],RP0
    LDI16 RP0,0xFFD0
    ST16 [c_7679+0],RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    CALL c_736F756E64
    ADJSP +4
L_56:
    JR L_55
L_54:
    LDI16 RP0,0x0002
    LDI R1,0
    ST [c_646F6E65+0],R0
L_55:
L_53:
L_51:
L_46:
L_44:
L_36:
L_14:
L_12:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
    JMP L_11
L_13:
L_10:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,10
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
