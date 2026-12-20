; AHN-8 C relocatable module
.extern c_61686E385F706164
.extern c_61686E385F766964656F5F6D6F6465
.extern c_61686E385F7363726F6C6C
.extern c_61686E385F636F6E736F6C65325F6B6579
.extern c_74696C655F6174
.extern c_636C6561725F73707269746573
.extern c_746578745F6174
.global c_676172616765
.extern c_736176655F676172616765
.extern c_76656869636C655F6D656E75
.extern c_656E7669726F6E6D656E745F6D656E75
.global c_6761726167655F6E756D
.global c_6761726167655F64726177
.extern c_776F726C6430
.extern c_7570677261646573
.extern c_77616C6C6574
.extern c_76656869636C65
.extern c_76656869636C655F7570677261646573
.section .bss
.section .text
__module_init:
    RET

c_676172616765:
; C game.h:30  void garage(void);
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
L_8:
L_9:
; C ovl6_garage.c:5  void garage(void){uint8_t sel,change;uint16_t k,p,last,cost;sel=0;last=0;world0();clear_sprites();ahn8_scroll(0,0);garag
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    LDI16 RP0,0x0000
    STXI16 [RP3+6],RP0
    CALL c_776F726C6430
    CALL c_636C6561725F73707269746573
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_61686E385F7363726F6C6C
    ADJSP +4
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6761726167655F64726177
    ADJSP +2
    LDI16 RP0,0x0005
    PUSH16 RP0
    CALL c_61686E385F766964656F5F6D6F6465
    ADJSP +2
    CALL c_76656869636C655F6D656E75
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6761726167655F64726177
    ADJSP +2
L_11:
    LDI16 RP0,0x0001
    OR R0,R1
    BNE +3
    JMP L_13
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
    BNE L_15
; relaxed conditional jump
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
L_15:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    BEQ L_21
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
    JR L_22
L_21:
    LDI16 RP0,1
L_22:
    OR R0,R1
    BNE L_19
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    ANDI R0,8
    LDI R1,0
    OR R0,R1
    BEQ L_23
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
    JR L_24
L_23:
    LDI16 RP0,0
L_24:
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
    CALL c_656E7669726F6E6D656E745F6D656E75
    LDI16 RP0,0
    JMP L_1
L_25:
L_17:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0077
    CMP16 RP0,RP1
    BEQ L_28
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    BEQ L_30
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
    JR L_31
L_30:
    LDI16 RP0,0
L_31:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_29
L_28:
    LDI16 RP0,1
L_29:
    OR R0,R1
    BEQ L_26
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    ANDI R0,3
    LDI R1,0
    LDI R1,0
    STXI [RP3+0],R0
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+1],R0
L_32:
L_26:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0073
    CMP16 RP0,RP1
    BEQ L_35
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    ANDI R0,32
    LDI R1,0
    OR R0,R1
    BEQ L_37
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
    INC16 RP0
    ANDI R0,3
    LDI R1,0
    LDI R1,0
    STXI [RP3+0],R0
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+1],R0
L_39:
L_33:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0062
    CMP16 RP0,RP1
    BEQ L_42
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI R0,0
    ANDI R1,1
    OR R0,R1
    BEQ L_44
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDI R0,0
    ANDI R1,1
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
    BNE +3
    JMP L_40
    LDI16 RP0,0x0005
    PUSH16 RP0
    LDI16 RP0,c_7570677261646573
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x000A
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+8],RP0
    LDI16 RP0,c_7570677261646573
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BGE L_49
; relaxed conditional jump
    LD16 RP0,[c_77616C6C6574]
    LDXI16 RP1,[RP3+8]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_50
L_49:
    LDI16 RP0,0
L_50:
    OR R0,R1
    BEQ L_47
; relaxed conditional jump
    LD16 RP0,[c_77616C6C6574]
    LDXI16 RP1,[RP3+8]
    SUB16 RP0,RP1
    ST16 [c_77616C6C6574+0],RP0
    LDI16 RP0,c_7570677261646573
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP2
    LDI16 RP0,c_76656869636C655F7570677261646573
    PUSH16 RP0
    LD R0,[c_76656869636C65]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_7570677261646573
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    CALL c_736176655F676172616765
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+1],R0
L_51:
L_47:
L_46:
L_40:
    LDXI16 RP0,[RP3+4]
    STXI16 [RP3+6],RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    OR R0,R1
    BEQ L_52
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6761726167655F64726177
    ADJSP +2
L_52:
L_14:
L_12:
    JMP L_11
L_13:
L_10:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_6761726167655F6E756D:
; C ovl6_garage.c:2  void garage_num(uint8_t a,uint8_t b,uint16_t v){uint8_t i;for(i=0;i<5;i++){tile_at(a+4-i,b,58+v%10);v/=10;}}
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+6]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+4]
    STXI [RP3+1],R0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_55:
L_57:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
L_59:
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BGE L_61
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    LDXI R2,[RP3+4]
    LDI R3,0
    SUB16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x003A
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x000A
    CALL __udiv
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C655F6174
    ADJSP +6
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x000A
    CALL __udiv
    STXI16 [RP3+2],RP0
L_62:
L_60:
    LDXI R0,[RP3+4]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
    MOV16 RP0,RP2
    JR L_59
L_61:
L_58:
L_56:
    LDI16 RP0,0
L_54:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_6761726167655F64726177:
; C ovl6_garage.c:3  void garage_draw(uint8_t sel){uint8_t i,j;for(i=0;i<30;i++)for(j=0;j<40;j++)tile_at(j,i,0);text_at(10,3,"HILL HAVOC GARA
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_64:
L_66:
L_67:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
L_69:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x001E
    CMP16 RP0,RP1
    BGE L_71
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
L_73:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0028
    CMP16 RP0,RP1
    BGE L_75
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C655F6174
    ADJSP +6
L_74:
    LDXI R0,[RP3+2]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    MOV16 RP0,RP2
    JR L_73
L_75:
L_72:
L_70:
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
    JR L_69
L_71:
L_68:
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_0
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0006
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_1
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x000F
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0006
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[c_77616C6C6574]
    PUSH16 RP0
    CALL c_6761726167655F6E756D
    ADJSP +6
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_2
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000D
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_3
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0010
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_4
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0013
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_5
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
L_77:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLT +3
    JMP L_79
    LDI16 RP0,0x0013
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000A
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0003
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_7570677261646573
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    CALL c_6761726167655F6E756D
    ADJSP +6
    LDI16 RP0,c_7570677261646573
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BGE L_81
; relaxed conditional jump
    LDI16 RP0,0x001B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000A
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0003
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0005
    PUSH16 RP0
    LDI16 RP0,c_7570677261646573
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x000A
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6761726167655F6E756D
    ADJSP +6
    JR L_82
L_81:
    LDI16 RP0,0x001B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000A
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0003
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_6
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_82:
L_80:
L_78:
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
    JMP L_77
L_79:
L_76:
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000A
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
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0018
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_7
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_8
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_65:
    LDI16 RP0,0
L_63:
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
    .byte 72,73,76,76,32,72,65,86,79,67,32,71,65,82,65,71
    .byte 69,0
str_1:
    .byte 67,79,73,78,83,0
str_2:
    .byte 69,78,71,73,78,69,0
str_3:
    .byte 83,85,83,80,69,78,83,73,79,78,0
str_4:
    .byte 84,89,82,69,83,0
str_5:
    .byte 70,85,69,76,32,84,65,78,75,0
str_6:
    .byte 77,65,88,0
str_7:
    .byte 87,32,83,32,83,69,76,69,67,84,32,32,66,32,66,85
    .byte 89,0
str_8:
    .byte 69,78,84,69,82,32,68,82,73,86,69,0
