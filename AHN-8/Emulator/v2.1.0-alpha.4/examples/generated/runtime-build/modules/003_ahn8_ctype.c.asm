; AHN-8 C relocatable module
.global c_6973616C6E756D
.global c_6973616C706861
.global c_6973626C616E6B
.global c_6973636E74726C
.global c_69736469676974
.global c_69736772617068
.global c_69736C6F776572
.global c_69737072696E74
.global c_697370756E6374
.global c_69737370616365
.global c_69737570706572
.global c_6973786469676974
.global c_746F6C6F776572
.global c_746F7570706572
.section .bss
.section .text
__module_init:
    RET

c_6973616C6E756D:
; C ctype.h:2  int isalnum(int);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_2:
; C ahn8_ctype.c:6  int isalnum(int c){return isalpha(c)||isdigit(c);}
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_6973616C706861
    ADJSP +2
    OR R0,R1
    BEQ +3
    JMP L_4
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_69736469676974
    ADJSP +2
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_5
L_4:
    LDI16 RP0,1
L_5:
    JMP L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6973616C706861:
; C ctype.h:3  int isalpha(int);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_7:
; C ahn8_ctype.c:4  int isalpha(int c){return islower(c)||isupper(c);}
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_69736C6F776572
    ADJSP +2
    OR R0,R1
    BEQ +3
    JMP L_9
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_69737570706572
    ADJSP +2
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_10
L_9:
    LDI16 RP0,1
L_10:
    JMP L_6
L_8:
    LDI16 RP0,0
L_6:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6973626C616E6B:
; C ctype.h:4  int isblank(int);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_12:
; C ahn8_ctype.c:7  int isblank(int c){return c==' '||c=='\t';}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BNE +3
    JMP L_14
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_15
L_14:
    LDI16 RP0,1
L_15:
    JMP L_11
L_13:
    LDI16 RP0,0
L_11:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6973636E74726C:
; C ctype.h:5  int iscntrl(int);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_17:
; C ahn8_ctype.c:9  int iscntrl(int c){return (c>=0&&c<32)||c==127;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE +3
    JMP L_21
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_22
L_21:
    LDI16 RP0,0
L_22:
    OR R0,R1
    BEQ +3
    JMP L_19
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x007F
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_20
L_19:
    LDI16 RP0,1
L_20:
    JMP L_16
L_18:
    LDI16 RP0,0
L_16:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_69736469676974:
; C ctype.h:6  int isdigit(int);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_24:
; C ahn8_ctype.c:5  int isdigit(int c){return c>='0'&&c<='9';}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0030
    CMP16 RP0,RP1
    BGE +3
    JMP L_26
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0039
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_27
L_26:
    LDI16 RP0,0
L_27:
    JMP L_23
L_25:
    LDI16 RP0,0
L_23:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_69736772617068:
; C ctype.h:7  int isgraph(int);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_29:
; C ahn8_ctype.c:11  int isgraph(int c){return c>=33&&c<=126;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0021
    CMP16 RP0,RP1
    BGE +3
    JMP L_31
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x007E
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_32
L_31:
    LDI16 RP0,0
L_32:
    JMP L_28
L_30:
    LDI16 RP0,0
L_28:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_69736C6F776572:
; C ctype.h:8  int islower(int);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_34:
; C ahn8_ctype.c:2  int islower(int c){return c>='a'&&c<='z';}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0061
    CMP16 RP0,RP1
    BGE +3
    JMP L_36
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x007A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_37
L_36:
    LDI16 RP0,0
L_37:
    JMP L_33
L_35:
    LDI16 RP0,0
L_33:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_69737072696E74:
; C ctype.h:9  int isprint(int);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_39:
; C ahn8_ctype.c:10  int isprint(int c){return c>=32&&c<=126;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BGE +3
    JMP L_41
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x007E
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_42
L_41:
    LDI16 RP0,0
L_42:
    JMP L_38
L_40:
    LDI16 RP0,0
L_38:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_697370756E6374:
; C ctype.h:10  int ispunct(int);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_44:
; C ahn8_ctype.c:12  int ispunct(int c){return isgraph(c)&&!isalnum(c);}
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_69736772617068
    ADJSP +2
    OR R0,R1
    BNE +3
    JMP L_46
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_6973616C6E756D
    ADJSP +2
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_47
L_46:
    LDI16 RP0,0
L_47:
    JMP L_43
L_45:
    LDI16 RP0,0
L_43:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_69737370616365:
; C ctype.h:11  int isspace(int);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_49:
; C ahn8_ctype.c:8  int isspace(int c){return c==' '||(c>=9&&c<=13);}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BNE +3
    JMP L_51
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BGE +3
    JMP L_53
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_54
L_53:
    LDI16 RP0,0
L_54:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_52
L_51:
    LDI16 RP0,1
L_52:
    JMP L_48
L_50:
    LDI16 RP0,0
L_48:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_69737570706572:
; C ctype.h:12  int isupper(int);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_56:
; C ahn8_ctype.c:3  int isupper(int c){return c>='A'&&c<='Z';}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0041
    CMP16 RP0,RP1
    BGE +3
    JMP L_58
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_59
L_58:
    LDI16 RP0,0
L_59:
    JMP L_55
L_57:
    LDI16 RP0,0
L_55:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6973786469676974:
; C ctype.h:13  int isxdigit(int);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_61:
; C ahn8_ctype.c:13  int isxdigit(int c){return isdigit(c)||(c>='a'&&c<='f')||(c>='A'&&c<='F');}
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_69736469676974
    ADJSP +2
    OR R0,R1
    BEQ +3
    JMP L_65
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0061
    CMP16 RP0,RP1
    BGE +3
    JMP L_67
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0066
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_68
L_67:
    LDI16 RP0,0
L_68:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_66
L_65:
    LDI16 RP0,1
L_66:
    OR R0,R1
    BEQ +3
    JMP L_63
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0041
    CMP16 RP0,RP1
    BGE +3
    JMP L_69
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0046
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_70
L_69:
    LDI16 RP0,0
L_70:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_64
L_63:
    LDI16 RP0,1
L_64:
    JMP L_60
L_62:
    LDI16 RP0,0
L_60:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_746F6C6F776572:
; C ctype.h:14  int tolower(int);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_72:
; C ahn8_ctype.c:14  int tolower(int c){return isupper(c)?c+32:c;}
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_69737570706572
    ADJSP +2
    OR R0,R1
    BNE +3
    JMP L_74
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0020
    ADD16 RP0,RP1
    JMP L_75
L_74:
    LDXI16 RP0,[RP3+0]
L_75:
    JMP L_71
L_73:
    LDI16 RP0,0
L_71:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_746F7570706572:
; C ctype.h:15  int toupper(int);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_77:
; C ahn8_ctype.c:15  int toupper(int c){return islower(c)?c-32:c;}
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_69736C6F776572
    ADJSP +2
    OR R0,R1
    BNE +3
    JMP L_79
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0020
    SUB16 RP0,RP1
    JMP L_80
L_79:
    LDXI16 RP0,[RP3+0]
L_80:
    JMP L_76
L_78:
    LDI16 RP0,0
L_76:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
