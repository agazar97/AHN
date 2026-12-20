; AHN-8 C relocatable module
.extern c_61686E385F746578745F7265736574
.extern c_61686E385F706164
.extern c_61686E385F6D696C6C6973
.extern c_61686E385F7363726F6C6C
.extern c_61686E385F636F6E736F6C65325F6B6579
.extern c_6172745F696E6974
.extern c_746578745F6174
.extern c_617564696F5F696E6974
.extern c_617564696F5F73687574646F776E
.extern c_736F756E64
.extern c_647261775F636F6C756D6E
.extern c_7465727261696E
.extern c_636F696E5F74696C65
.extern c_6C6576656C5F696E6974
.extern c_656E656D6965735F7469636B
.extern c_72656E646572
.extern c_7469746C655F73637265656E
.global c_736F6C6964
.global c_70687973696373
.global c_6D61696E
.global c_7078
.global c_7079
.global c_7678
.global c_7679
.global c_63616D657261
.global c_636F696E73
.global c_73636F7265
.global c_6C6576656C
.global c_67726F756E646564
.global c_66616365
.global c_7469636B
.global c_646F6E65
.global c_6C69766573
.global c_636F6C6C6563746564
.global c_62726F6B656E
.global c_656E656D795F616C697665
.global c_6578
.global c_6579
.global c_6F6C647079
.global c_706F7765726564
.global c_696E76756C6E
.global c_636865636B706F696E74
.global c_65646972
.section .bss
c_7078:
.space 2
c_7079:
.space 2
c_7678:
.space 2
c_7679:
.space 2
c_63616D657261:
.space 2
c_636F696E73:
.space 2
c_73636F7265:
.space 2
c_6C6576656C:
.space 1
c_67726F756E646564:
.space 1
c_66616365:
.space 1
c_7469636B:
.space 1
c_646F6E65:
.space 1
c_6C69766573:
.space 1
c_636F6C6C6563746564:
.space 16
c_62726F6B656E:
.space 16
c_656E656D795F616C697665:
.space 8
c_6578:
.space 16
c_6579:
.space 16
c_6F6C647079:
.space 2
c_706F7765726564:
.space 1
c_696E76756C6E:
.space 1
c_636865636B706F696E74:
.space 1
c_65646972:
.space 8
g_grace_105:
.space 1
g_queued_106:
.space 1
g_box_chime_107:
.space 1
.section .text
__module_init:
    RET

c_736F6C6964:
; C main.c:3  uint8_t solid(int x,int y){uint8_t t;if(x<0)return 1;if(y<0||y>=240)return 0;t=terrain(x>>3,y>>3);return t==1||t==2||t==
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_2:
L_4:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_5
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    JMP L_1
L_5:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLT L_9
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x00F0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_10
L_9:
    LDI16 RP0,1
L_10:
    OR R0,R1
    BEQ L_7
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_1
L_7:
    LDXI16 RP0,[RP3+0]
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    LDI R1,0
    PUSH16 RP0
    CALL c_7465727261696E
    ADJSP +4
    LDI R1,0
    STXI [RP3+4],R0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BEQ L_13
; relaxed conditional jump
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_14
L_13:
    LDI16 RP0,1
L_14:
    OR R0,R1
    BNE L_11
; relaxed conditional jump
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_12
L_11:
    LDI16 RP0,1
L_12:
    LDI R1,0
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_70687973696373:
; C main.c:5  void physics(uint16_t p,uint8_t jump){int x,y,n;uint16_t next,old;uint8_t tx,ty,maxspeed;if(jump)queued=4;if(grounded)gr
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI [RP3+2],R0
L_16:
L_18:
L_19:
L_20:
L_21:
L_22:
L_23:
L_24:
L_25:
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    BEQ L_26
; relaxed conditional jump
    LDI16 RP0,0x0004
    LDI R1,0
    ST [g_queued_106+0],R0
L_26:
    LD R0,[c_67726F756E646564]
    LDI R1,0
    OR R0,R1
    BEQ L_28
; relaxed conditional jump
    LDI16 RP0,0x0004
    LDI R1,0
    ST [g_grace_105+0],R0
    JR L_29
L_28:
    LD R0,[g_grace_105]
    LDI R1,0
    OR R0,R1
    BEQ L_30
; relaxed conditional jump
    LD R0,[g_grace_105]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [g_grace_105+0],R0
    MOV16 RP0,RP2
L_30:
L_29:
    LD R0,[g_queued_106]
    LDI R1,0
    OR R0,R1
    BEQ L_32
; relaxed conditional jump
    LD R0,[g_queued_106]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [g_queued_106+0],R0
    MOV16 RP0,RP2
L_32:
    LDXI16 RP0,[RP3+0]
    ANDI R0,1
    LDI R1,0
    OR R0,R1
    BEQ L_34
; relaxed conditional jump
    LDI16 RP0,0x0034
    JR L_35
L_34:
    LDI16 RP0,0x0028
L_35:
    LDI R1,0
    STXI [RP3+15],R0
    LDXI16 RP0,[RP3+0]
    ANDI R0,64
    LDI R1,0
    OR R0,R1
    BEQ L_36
; relaxed conditional jump
    LD16 RP0,[c_7678]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLE L_39
; relaxed conditional jump
    LD16 RP0,[c_7678]
    LDI16 RP1,0x0007
    SUB16 RP0,RP1
    ST16 [c_7678+0],RP0
    JR L_40
L_39:
    LD16 RP0,[c_7678]
    PUSH16 RP0
    LDXI R0,[RP3+15]
    LDI R1,0
    NOT R0
    NOT R1
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLE L_41
; relaxed conditional jump
    LD16 RP0,[c_7678]
    LDI16 RP1,0x0005
    SUB16 RP0,RP1
    ST16 [c_7678+0],RP0
L_41:
L_40:
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_66616365+0],R0
L_38:
    JMP L_37
L_36:
    LDXI16 RP0,[RP3+0]
    ANDI R0,128
    LDI R1,0
    OR R0,R1
    BEQ L_43
; relaxed conditional jump
    LD16 RP0,[c_7678]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_46
; relaxed conditional jump
    LD16 RP0,[c_7678]
    LDI16 RP1,0x0007
    ADD16 RP0,RP1
    ST16 [c_7678+0],RP0
    JR L_47
L_46:
    LD16 RP0,[c_7678]
    LDXI R2,[RP3+15]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_48
; relaxed conditional jump
    LD16 RP0,[c_7678]
    LDI16 RP1,0x0005
    ADD16 RP0,RP1
    ST16 [c_7678+0],RP0
L_48:
L_47:
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_66616365+0],R0
L_45:
    JR L_44
L_43:
    LD16 RP0,[c_7678]
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BLE L_51
; relaxed conditional jump
    LD16 RP0,[c_7678]
    LDI16 RP1,0x0005
    SUB16 RP0,RP1
    ST16 [c_7678+0],RP0
    JR L_52
L_51:
    LD16 RP0,[c_7678]
    LDI16 RP1,0xFFFB
    CMP16 RP0,RP1
    BGE L_53
; relaxed conditional jump
    LD16 RP0,[c_7678]
    LDI16 RP1,0x0005
    ADD16 RP0,RP1
    ST16 [c_7678+0],RP0
    JR L_54
L_53:
    LDI16 RP0,0x0000
    ST16 [c_7678+0],RP0
L_54:
L_52:
L_50:
L_44:
L_37:
    LD16 RP0,[c_7678]
    LDXI R2,[RP3+15]
    LDI R3,0
    CMP16 RP0,RP1
    BLE L_55
; relaxed conditional jump
    LDXI R0,[RP3+15]
    LDI R1,0
    ST16 [c_7678+0],RP0
L_55:
    LD16 RP0,[c_7678]
    PUSH16 RP0
    LDXI R0,[RP3+15]
    LDI R1,0
    NOT R0
    NOT R1
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BGE L_57
; relaxed conditional jump
    LDXI R0,[RP3+15]
    LDI R1,0
    NOT R0
    NOT R1
    INC16 RP0
    ST16 [c_7678+0],RP0
L_57:
    LD R0,[g_queued_106]
    LDI R1,0
    OR R0,R1
    BEQ L_61
; relaxed conditional jump
    LD R0,[g_grace_105]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_62
L_61:
    LDI16 RP0,0
L_62:
    OR R0,R1
    BEQ L_59
; relaxed conditional jump
    LDI16 RP0,0xFF90
    ST16 [c_7679+0],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_67726F756E646564+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_grace_105+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_queued_106+0],R0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    CALL c_736F756E64
    ADJSP +4
L_63:
L_59:
    LD16 RP0,[c_7679]
    LDI16 RP1,0xFFBE
    CMP16 RP0,RP1
    BGE L_66
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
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
    JR L_67
L_66:
    LDI16 RP0,0
L_67:
    OR R0,R1
    BEQ L_64
; relaxed conditional jump
    LDI16 RP0,0xFFBE
    ST16 [c_7679+0],RP0
L_64:
    LD16 RP0,[c_7679]
    LDI16 RP1,0x0005
    ADD16 RP0,RP1
    ST16 [c_7679+0],RP0
    LD16 RP0,[c_7679]
    LDI16 RP1,0x0050
    CMP16 RP0,RP1
    BLE L_68
; relaxed conditional jump
    LDI16 RP0,0x0050
    ST16 [c_7679+0],RP0
L_68:
    LD16 RP0,[c_7079]
    ST16 [c_6F6C647079+0],RP0
    LD16 RP0,[c_7078]
    LDI R2,4
L_70:
    SAR R1
    RCR R0
    DEC R2
    BNE L_70
    STXI16 [RP3+3],RP0
    LD16 RP0,[c_7079]
    LDI R2,4
L_71:
    SAR R1
    RCR R0
    DEC R2
    BNE L_71
    STXI16 [RP3+5],RP0
    LD16 RP0,[c_7078]
    LD16 RP1,[c_7678]
    ADD16 RP0,RP1
    LDI R2,4
L_72:
    SAR R1
    RCR R0
    DEC R2
    BNE L_72
    STXI16 [RP3+7],RP0
    LD16 RP0,[c_7678]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLE L_75
; relaxed conditional jump
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x000D
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+5]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    CALL c_736F6C6964
    ADJSP +4
    OR R0,R1
    BNE L_77
; relaxed conditional jump
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x000D
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+5]
    LDI16 RP1,0x000E
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_736F6C6964
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_78
L_77:
    LDI16 RP0,1
L_78:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_76
L_75:
    LDI16 RP0,0
L_76:
    OR R0,R1
    BEQ L_73
; relaxed conditional jump
    LDI16 RP0,0x0000
    ST16 [c_7678+0],RP0
L_73:
    LD16 RP0,[c_7678]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_81
; relaxed conditional jump
    LDXI16 RP0,[RP3+7]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDXI16 RP0,[RP3+5]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    CALL c_736F6C6964
    ADJSP +4
    OR R0,R1
    BNE L_83
; relaxed conditional jump
    LDXI16 RP0,[RP3+7]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDXI16 RP0,[RP3+5]
    LDI16 RP1,0x000E
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_736F6C6964
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_84
L_83:
    LDI16 RP0,1
L_84:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_82
L_81:
    LDI16 RP0,0
L_82:
    OR R0,R1
    BEQ L_79
; relaxed conditional jump
    LDI16 RP0,0x0000
    ST16 [c_7678+0],RP0
L_79:
    LD16 RP0,[c_7078]
    LD16 RP1,[c_7678]
    ADD16 RP0,RP1
    ST16 [c_7078+0],RP0
    LD16 RP0,[c_7078]
    LDI R2,4
L_85:
    SAR R1
    RCR R0
    DEC R2
    BNE L_85
    STXI16 [RP3+3],RP0
    LD16 RP0,[c_7079]
    LD16 RP1,[c_7679]
    ADD16 RP0,RP1
    LDI R2,4
L_86:
    SAR R1
    RCR R0
    DEC R2
    BNE L_86
    STXI16 [RP3+7],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_67726F756E646564+0],R0
    LD16 RP0,[c_7679]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLT L_89
; relaxed conditional jump
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x0010
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_736F6C6964
    ADJSP +4
    OR R0,R1
    BNE L_91
; relaxed conditional jump
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x0010
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_736F6C6964
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_92
L_91:
    LDI16 RP0,1
L_92:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_90
L_89:
    LDI16 RP0,0
L_90:
    OR R0,R1
    BEQ L_87
; relaxed conditional jump
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x0010
    ADD16 RP0,RP1
    ANDI R0,248
    LDI R2,4
L_94:
    SHL R0
    RCL R1
    DEC R2
    BNE L_94
    LDI16 RP1,0x0100
    SUB16 RP0,RP1
    ST16 [c_7079+0],RP0
    LDI16 RP0,0x0000
    ST16 [c_7679+0],RP0
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_67726F756E646564+0],R0
L_93:
    JMP L_88
L_87:
    LD16 RP0,[c_7679]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_97
; relaxed conditional jump
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    PUSH16 RP0
    CALL c_736F6C6964
    ADJSP +4
    OR R0,R1
    BNE L_99
; relaxed conditional jump
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    PUSH16 RP0
    CALL c_736F6C6964
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_100
L_99:
    LDI16 RP0,1
L_100:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_98
L_97:
    LDI16 RP0,0
L_98:
    OR R0,R1
    BNE +3
    JMP L_95
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    LDI R1,0
    STXI [RP3+13],R0
    LDXI16 RP0,[RP3+7]
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    LDI R1,0
    STXI [RP3+14],R0
    LDXI R0,[RP3+13]
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+14]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_7465727261696E
    ADJSP +4
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BEQ +3
    JMP L_102
    LDI16 RP0,c_62726F6B656E
    PUSH16 RP0
    LDXI R0,[RP3+13]
    LDI R1,0
    TEST R1,R1
    BPL L_105
    LDI16 RP1,7
    ADD16 RP0,RP1
L_105:
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI R0,[RP3+13]
    LDI R1,0
    PUSH16 RP0
    CALL c_647261775F636F6C756D6E
    ADJSP +2
    LD16 RP0,[c_636F696E73]
    MOV16 RP2,RP0
    INC16 RP0
    ST16 [c_636F696E73+0],RP0
    MOV16 RP0,RP2
    LD16 RP0,[c_73636F7265]
    LDI16 RP1,0x0096
    ADD16 RP0,RP1
    ST16 [c_73636F7265+0],RP0
    LDI16 RP0,0x000C
    LDI R1,0
    ST [g_box_chime_107+0],R0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0009
    LDI R1,0
    PUSH16 RP0
    CALL c_736F756E64
    ADJSP +4
L_104:
L_102:
    LDI16 RP0,0x0000
    ST16 [c_7679+0],RP0
L_101:
    JR L_96
L_95:
    LD16 RP0,[c_7079]
    LD16 RP1,[c_7679]
    ADD16 RP0,RP1
    ST16 [c_7079+0],RP0
L_96:
L_88:
    LD16 RP0,[c_7079]
    LDI16 RP1,0x0F00
    CMP16 RP0,RP1
    BLE L_106
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    ST [c_646F6E65+0],R0
    LDI16 RP0,0
    JMP L_15
L_108:
L_106:
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    LDI R1,0
    STXI [RP3+13],R0
    LD16 RP0,[c_7079]
    TEST R1,R1
    BPL L_109
    LDI16 RP1,15
    ADD16 RP0,RP1
L_109:
    LDI R2,4
L_110:
    SAR R1
    RCR R0
    DEC R2
    BNE L_110
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    LDI R1,0
    STXI [RP3+14],R0
    LDXI R0,[RP3+13]
    LDI R1,0
    LDI16 RP1,0x0078
    CMP16 RP0,RP1
    BGE L_113
; relaxed conditional jump
    LDXI R0,[RP3+13]
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+14]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_636F696E5F74696C65
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_114
L_113:
    LDI16 RP0,0
L_114:
    OR R0,R1
    BNE +3
    JMP L_111
    LDI16 RP0,c_636F6C6C6563746564
    PUSH16 RP0
    LDXI R0,[RP3+13]
    LDI R1,0
    TEST R1,R1
    BPL L_116
    LDI16 RP1,7
    ADD16 RP0,RP1
L_116:
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LD16 RP0,[c_636F696E73]
    MOV16 RP2,RP0
    INC16 RP0
    ST16 [c_636F696E73+0],RP0
    MOV16 RP0,RP2
    LD16 RP0,[c_73636F7265]
    LDI16 RP1,0x0064
    ADD16 RP0,RP1
    ST16 [c_73636F7265+0],RP0
    LD16 RP0,[c_636F696E73]
    LDI16 RP1,0x000A
    CALL __udiv
    MOV16 RP0,RP2
    OR R0,R1
    BNE L_117
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_706F7765726564+0],R0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000F
    LDI R1,0
    PUSH16 RP0
    CALL c_736F756E64
    ADJSP +4
L_119:
L_117:
    LD16 RP0,[c_636F696E73]
    LDI16 RP1,0x0014
    CALL __udiv
    MOV16 RP0,RP2
    OR R0,R1
    BNE L_122
; relaxed conditional jump
    LD R0,[c_6C69766573]
    LDI R1,0
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_123
L_122:
    LDI16 RP0,0
L_123:
    OR R0,R1
    BEQ L_120
; relaxed conditional jump
    LD R0,[c_6C69766573]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_6C69766573+0],R0
    MOV16 RP0,RP2
L_120:
    LDXI R0,[RP3+13]
    LDI R1,0
    PUSH16 RP0
    CALL c_647261775F636F6C756D6E
    ADJSP +2
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000E
    LDI R1,0
    PUSH16 RP0
    CALL c_736F756E64
    ADJSP +4
L_115:
L_111:
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x01E0
    CMP16 RP0,RP1
    BLT L_128
; relaxed conditional jump
    LD R0,[c_67726F756E646564]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_129
L_128:
    LDI16 RP0,0
L_129:
    OR R0,R1
    BEQ L_126
; relaxed conditional jump
    LD R0,[c_636865636B706F696E74]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_127
L_126:
    LDI16 RP0,0
L_127:
    OR R0,R1
    BEQ L_124
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_636865636B706F696E74+0],R0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000F
    LDI R1,0
    PUSH16 RP0
    CALL c_736F756E64
    ADJSP +4
L_130:
L_124:
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x03B0
    CMP16 RP0,RP1
    BLT L_131
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_646F6E65+0],R0
    LDI16 RP0,0
    JMP L_15
L_133:
L_131:
    LDI16 RP0,0x0000
    STXI16 [RP3+9],RP0
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x0078
    CMP16 RP0,RP1
    BLE L_134
; relaxed conditional jump
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x0078
    SUB16 RP0,RP1
    STXI16 [RP3+9],RP0
L_134:
    LDXI16 RP0,[RP3+9]
    LDI16 RP1,0x0280
    CMP16 RP0,RP1
    BLS L_136
; relaxed conditional jump
    LDI16 RP0,0x0280
    STXI16 [RP3+9],RP0
L_136:
    LD16 RP0,[c_63616D657261]
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    STXI16 [RP3+11],RP0
    LDXI16 RP0,[RP3+9]
    ST16 [c_63616D657261+0],RP0
    LD16 RP0,[c_63616D657261]
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    LDXI16 RP1,[RP3+11]
    CMP16 RP0,RP1
    BLS L_138
; relaxed conditional jump
    LD16 RP0,[c_63616D657261]
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    LDI16 RP1,0x0028
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_647261775F636F6C756D6E
    ADJSP +2
L_138:
    LD16 RP0,[c_63616D657261]
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    LDXI16 RP1,[RP3+11]
    CMP16 RP0,RP1
    BHS L_140
; relaxed conditional jump
    LD16 RP0,[c_63616D657261]
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    PUSH16 RP0
    CALL c_647261775F636F6C756D6E
    ADJSP +2
L_140:
    LD16 RP0,[c_63616D657261]
    ANDI R1,1
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_61686E385F7363726F6C6C
    ADJSP +4
L_17:
    LDI16 RP0,0
L_15:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

c_6D61696E:
; C main.c:6  int main(void){uint16_t p,k,last,t,prev;uint8_t hold,dir,j,paused,run;art_init();audio_init();lives=3;score=0;level=0;ti
    LDI16 RP1,15
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_143:
L_145:
L_146:
L_147:
L_148:
L_149:
L_150:
L_151:
L_152:
L_153:
L_154:
    CALL c_6172745F696E6974
    CALL c_617564696F5F696E6974
    LDI16 RP0,0x0003
    LDI R1,0
    ST [c_6C69766573+0],R0
    LDI16 RP0,0x0000
    ST16 [c_73636F7265+0],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6C6576656C+0],R0
    CALL c_7469746C655F73637265656E
    CALL c_6C6576656C5F696E6974
    CALL c_61686E385F6D696C6C6973
    STXI16 [RP3+4],RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_61686E385F706164
    ADJSP +2
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_155
; relaxed conditional jump
    LDI16 RP0,0x0000
    STXI16 [RP3+8],RP0
L_155:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+10],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+11],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+12],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+13],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+14],R0
L_158:
    LDI16 RP0,0x0001
    OR R0,R1
    BNE +3
    JMP L_160
    CALL c_61686E385F636F6E736F6C65325F6B6579
    STXI16 [RP3+2],RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_61686E385F706164
    ADJSP +2
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_162
; relaxed conditional jump
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
L_162:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x001B
    CMP16 RP0,RP1
    BEQ L_166
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    ANDI R0,4
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_167
L_166:
    LDI16 RP0,1
L_167:
    OR R0,R1
    BEQ L_164
; relaxed conditional jump
    JMP L_160
L_164:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0101
    CMP16 RP0,RP1
    BEQ L_170
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0061
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_171
L_170:
    LDI16 RP0,1
L_171:
    OR R0,R1
    BEQ L_168
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+11],R0
    LDI16 RP0,0x0005
    LDI R1,0
    STXI [RP3+10],R0
L_172:
L_168:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0102
    CMP16 RP0,RP1
    BEQ L_175
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0064
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_176
L_175:
    LDI16 RP0,1
L_176:
    OR R0,R1
    BEQ L_173
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    STXI [RP3+11],R0
    LDI16 RP0,0x0005
    LDI R1,0
    STXI [RP3+10],R0
L_177:
L_173:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BEQ L_182
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0103
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_183
L_182:
    LDI16 RP0,1
L_183:
    OR R0,R1
    BNE L_180
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0077
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_181
L_180:
    LDI16 RP0,1
L_181:
    OR R0,R1
    BEQ L_178
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+12],R0
L_178:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0078
    CMP16 RP0,RP1
    BNE L_184
; relaxed conditional jump
    LDI16 RP0,0x0005
    LDI R1,0
    STXI [RP3+14],R0
L_184:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0070
    CMP16 RP0,RP1
    BEQ L_188
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    ANDI R0,8
    LDI R1,0
    OR R0,R1
    BEQ L_192
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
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
    JR L_193
L_192:
    LDI16 RP0,0
L_193:
    OR R0,R1
    BEQ L_190
; relaxed conditional jump
    LD R0,[c_646F6E65]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_191
L_190:
    LDI16 RP0,0
L_191:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_189
L_188:
    LDI16 RP0,1
L_189:
    OR R0,R1
    BEQ L_186
; relaxed conditional jump
    LDXI R0,[RP3+13]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    LDI R1,0
    STXI [RP3+13],R0
L_186:
    CALL c_61686E385F6D696C6C6973
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    LDXI16 RP1,[RP3+4]
    SUB16 RP0,RP1
    LDI16 RP1,0x0021
    CMP16 RP0,RP1
    BHS L_194
; relaxed conditional jump
    JMP L_159
L_194:
    LDXI16 RP0,[RP3+6]
    STXI16 [RP3+4],RP0
    LD R0,[c_7469636B]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_7469636B+0],R0
    MOV16 RP0,RP2
    LD R0,[g_box_chime_107]
    LDI R1,0
    OR R0,R1
    BEQ L_200
; relaxed conditional jump
    LDXI R0,[RP3+13]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_201
L_200:
    LDI16 RP0,0
L_201:
    OR R0,R1
    BEQ L_198
; relaxed conditional jump
    LD R0,[c_646F6E65]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_199
L_198:
    LDI16 RP0,0
L_199:
    OR R0,R1
    BEQ L_196
; relaxed conditional jump
    LD R0,[g_box_chime_107]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [g_box_chime_107+0],R0
    MOV16 RP0,RP2
    LD R0,[g_box_chime_107]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BNE L_203
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000C
    LDI R1,0
    PUSH16 RP0
    CALL c_736F756E64
    ADJSP +4
L_203:
    LD R0,[g_box_chime_107]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BNE L_205
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000F
    LDI R1,0
    PUSH16 RP0
    CALL c_736F756E64
    ADJSP +4
L_205:
L_202:
L_196:
    LDXI R0,[RP3+13]
    LDI R1,0
    OR R0,R1
    BEQ L_207
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    STXI16 [RP3+8],RP0
    JMP L_159
L_209:
L_207:
    LD R0,[c_646F6E65]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_210
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BEQ L_215
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    ANDI R0,8
    LDI R1,0
    OR R0,R1
    BEQ L_217
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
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
    JR L_218
L_217:
    LDI16 RP0,0
L_218:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_216
L_215:
    LDI16 RP0,1
L_216:
    OR R0,R1
    BNE +3
    JMP L_213
    LD R0,[c_646F6E65]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_220
; relaxed conditional jump
    LD R0,[c_6C6576656C]
    LDI R1,0
    INC16 RP0
    LDI16 RP1,0x0006
    CALL __sdiv
    MOV16 RP0,RP2
    LDI R1,0
    ST [c_6C6576656C+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_636865636B706F696E74+0],R0
L_222:
    JR L_221
L_220:
    LD R0,[c_6C69766573]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BLE L_223
; relaxed conditional jump
    LD R0,[c_6C69766573]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [c_6C69766573+0],R0
    MOV16 RP0,RP2
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_706F7765726564+0],R0
L_225:
    JR L_224
L_223:
    LDI16 RP0,0x0003
    LDI R1,0
    ST [c_6C69766573+0],R0
    LDI16 RP0,0x0000
    ST16 [c_636F696E73+0],RP0
    LDI16 RP0,0x0000
    ST16 [c_73636F7265+0],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6C6576656C+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_706F7765726564+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_636865636B706F696E74+0],R0
L_226:
L_224:
L_221:
    CALL c_6C6576656C5F696E6974
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_grace_105+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_queued_106+0],R0
L_219:
    JMP L_214
L_213:
    LD16 RP0,[c_63616D657261]
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    ANDI R0,63
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000C
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_646F6E65]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_228
; relaxed conditional jump
    LDI16 RP0,str_0
    JR L_229
L_228:
    LDI16 RP0,str_1
L_229:
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LD16 RP0,[c_63616D657261]
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    ANDI R0,63
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000E
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_2
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_227:
L_214:
    LDXI16 RP0,[RP3+0]
    STXI16 [RP3+8],RP0
    JMP L_159
L_212:
L_210:
    LDXI R0,[RP3+10]
    LDI R1,0
    OR R0,R1
    BEQ L_230
; relaxed conditional jump
    LDXI R0,[RP3+10]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    STXI [RP3+10],R0
    MOV16 RP0,RP2
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI R0,[RP3+11]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_233
; relaxed conditional jump
    LDI16 RP0,0x0040
    JR L_234
L_233:
    LDI16 RP0,0x0080
L_234:
    MOV16 RP1,RP0
    POP16 RP0
    OR R0,R2
    OR R1,R3
    STXI16 [RP3+0],RP0
L_232:
L_230:
    LDXI R0,[RP3+12]
    LDI R1,0
    OR R0,R1
    BEQ L_235
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    ORI R1,1
    STXI16 [RP3+0],RP0
L_235:
    LDXI R0,[RP3+14]
    LDI R1,0
    OR R0,R1
    BEQ L_237
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    ORI R0,1
    STXI16 [RP3+0],RP0
    LDXI R0,[RP3+14]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    STXI [RP3+14],R0
    MOV16 RP0,RP2
L_239:
L_237:
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI R0,[RP3+12]
    LDI R1,0
    OR R0,R1
    BNE L_240
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI R0,0
    ANDI R1,1
    OR R0,R1
    BEQ L_242
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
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
    JR L_243
L_242:
    LDI16 RP0,0
L_243:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_241
L_240:
    LDI16 RP0,1
L_241:
    LDI R1,0
    PUSH16 RP0
    CALL c_70687973696373
    ADJSP +4
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+12],R0
    LDXI16 RP0,[RP3+0]
    STXI16 [RP3+8],RP0
    LD R0,[c_696E76756C6E]
    LDI R1,0
    OR R0,R1
    BEQ L_244
; relaxed conditional jump
    LD R0,[c_696E76756C6E]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [c_696E76756C6E+0],R0
    MOV16 RP0,RP2
L_244:
    LD R0,[c_646F6E65]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_246
; relaxed conditional jump
    CALL c_656E656D6965735F7469636B
L_246:
    CALL c_72656E646572
L_161:
L_159:
    JMP L_158
L_160:
L_157:
    CALL c_617564696F5F73687574646F776E
    CALL c_61686E385F746578745F7265736574
    LDI16 RP0,0x0000
    JR L_142
L_144:
    LDI16 RP0,0
L_142:
    LDI16 RP1,15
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
    .byte 80,65,83,84,65,32,82,69,83,67,85,69,68,0
str_1:
    .byte 77,65,77,77,65,32,77,73,65,0
str_2:
    .byte 80,82,69,83,83,32,69,78,84,69,82,0
