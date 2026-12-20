; AHN-8 C relocatable module
.global c_766964656F5F696E6974
.global c_746578745F6174
.global c_707574
.global c_6672616D655F77616974
.global c_70616E656C
.global c_636C6561725F73637265656E
.global c_61646472657373
.global c_74696C65
.global c_676C797068
.global c_626C616E6B
.global c_617274
.global c_666F6E745F726F7773
.global c_636F6C6F7273
.section .bss
c_666F6E745F726F7773:
.space 252
c_636F6C6F7273:
.space 32
.section .text
__module_init:
; C video.c:6  uint8_t font_rows[252]={
    LDI16 RP0,c_666F6E745F726F7773
    LDI16 RP1,init_0
    LDI16 RP2,252
    PUSH16 RP3
L_1:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_1
    POP16 RP3
; C video.c:28  uint8_t colors[32]={0,0,18,1,255,5,255,14,207,8,95,2,63,15,159,4,240,15,255,15,68,4,119,7,170,10,204,12,238,14,255,15};
    LDI16 RP0,c_636F6C6F7273
    LDI16 RP1,init_1
    LDI16 RP2,32
    PUSH16 RP3
L_2:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_2
    POP16 RP3
    RET

c_766964656F5F696E6974:
; C video.h:4  void video_init(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_4:
L_6:
; C video.c:33  void video_init(void) { uint16_t i; VCTRL=0; (*(volatile uint8_t *)0xF107)=1; (*(volatile uint8_t *)0xF108)=0; (*(volati
    LDI16 RP0,0xF100
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF107
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF108
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF109
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF600
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
    JR L_11
L_8:
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_9:
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
L_11:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BLO L_8
; relaxed conditional jump
L_10:
L_7:
    CALL c_617274
    LDI16 RP0,0xF110
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF111
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
    JR L_16
L_13:
    LDI16 RP0,0xF112
    PUSH16 RP0
    LDI16 RP0,c_636F6C6F7273
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_14:
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
L_16:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BLO L_13
; relaxed conditional jump
L_15:
L_12:
    CALL c_626C616E6B
    LDI16 RP0,0xF100
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_5:
    LDI16 RP0,0
L_3:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_746578745F6174:
; C video.h:5  void text_at(uint8_t x,uint8_t y,const char *s);
    LDI16 RP1,8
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
L_18:
; C video.c:27  void text_at(uint8_t x,uint8_t y,const char *s) { address((uint16_t)(MAP+((uint16_t)y<<7)+((uint16_t)x<<1))); while(*s) 
    LDI16 RP0,0xD600
    PUSH16 RP0
    LDXI R0,[RP3+1]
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
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
    JR L_24
L_21:
    LDXI16 RP0,[RP3+2]
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_676C797068
    ADJSP +2
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C65
    ADJSP +2
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    STXI16 [RP3+2],RP0
L_25:
L_22:
L_24:
    LDXI16 RP0,[RP3+2]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE L_21
; relaxed conditional jump
L_23:
L_20:
L_19:
    LDI16 RP0,0
L_17:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_707574:
; C video.h:6  void put(uint8_t x,uint8_t y,uint8_t t);
    LDI16 RP1,8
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
    STXI [RP3+2],R0
L_27:
; C video.c:29  void put(uint8_t x,uint8_t y,uint8_t t) { address((uint16_t)(MAP+((uint16_t)y<<7)+((uint16_t)x<<1))); tile(t); }
    LDI16 RP0,0xD600
    PUSH16 RP0
    LDXI R0,[RP3+1]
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
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C65
    ADJSP +2
L_28:
    LDI16 RP0,0
L_26:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6672616D655F77616974:
; C video.h:7  void frame_wait(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_30:
; C video.c:32  void frame_wait(void) { while(VSTAT&1) {} while(!(VSTAT&1)) {} }
    JR L_36
L_33:
L_37:
L_34:
L_36:
    LDI16 RP0,0xF101
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    OR R0,R1
    BNE L_33
; relaxed conditional jump
L_35:
L_32:
    JR L_42
L_39:
L_43:
L_40:
L_42:
    LDI16 RP0,0xF101
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_39
; relaxed conditional jump
L_41:
L_38:
L_31:
    LDI16 RP0,0
L_29:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_70616E656C:
; C video.h:8  void panel(uint8_t x,uint8_t y,uint8_t w,uint8_t h);
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+8]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+6]
    STXI [RP3+1],R0
    LDS16 RP0,[SP+4]
    STXI [RP3+2],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+3],R0
L_45:
L_47:
L_48:
; C video.c:35  void panel(uint8_t x,uint8_t y,uint8_t w,uint8_t h) { uint8_t i,j; for(i=0;i<h;++i) for(j=0;j<w;++j) if(i==0 || i==h-1 |
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
    JMP L_53
L_50:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+5],R0
    JMP L_58
L_55:
    LDXI R0,[RP3+4]
    LDI R1,0
    OR R0,R1
    BEQ L_65
; relaxed conditional jump
    LDXI R0,[RP3+4]
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    DEC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_66
L_65:
    LDI16 RP0,1
L_66:
    OR R0,R1
    BNE L_63
; relaxed conditional jump
    LDXI R0,[RP3+5]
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
    JR L_64
L_63:
    LDI16 RP0,1
L_64:
    OR R0,R1
    BNE L_61
; relaxed conditional jump
    LDXI R0,[RP3+5]
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    DEC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_62
L_61:
    LDI16 RP0,1
L_62:
    OR R0,R1
    BEQ L_59
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDXI R2,[RP3+5]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_707574
    ADJSP +6
L_59:
L_56:
    LDXI R0,[RP3+5]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+5],R0
L_58:
    LDXI R0,[RP3+5]
    LDI R1,0
    LDXI R2,[RP3+2]
    LDI R3,0
    CMP16 RP0,RP1
    BGE +3
    JMP L_55
L_57:
L_54:
L_51:
    LDXI R0,[RP3+4]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
L_53:
    LDXI R0,[RP3+4]
    LDI R1,0
    LDXI R2,[RP3+3]
    LDI R3,0
    CMP16 RP0,RP1
    BGE +3
    JMP L_50
L_52:
L_49:
L_46:
    LDI16 RP0,0
L_44:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_636C6561725F73637265656E:
; C video.h:9  void clear_screen(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_68:
; C video.c:36  void clear_screen(void) { blank(); VCTRL=5; }
    CALL c_626C616E6B
    LDI16 RP0,0xF100
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_69:
    LDI16 RP0,0
L_67:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_61646472657373:
; C video.c:24  void address(uint16_t a) { (*(volatile uint8_t *)0xF104)=(uint8_t)a; (*(volatile uint8_t *)0xF105)=(uint8_t)(a>>8); }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_71:
    LDI16 RP0,0xF104
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF105
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_72:
    LDI16 RP0,0
L_70:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_74696C65:
; C video.c:25  void tile(uint8_t t) { VD=t; VD=0; }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_74:
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_75:
    LDI16 RP0,0
L_73:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_676C797068:
; C video.c:26  uint8_t glyph(uint8_t c) { if(c>='A' && c<='Z') return (uint8_t)(32+c-'A'); if(c>='0' && c<='9') return (uint8_t)(58+c-'
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_77:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0041
    CMP16 RP0,RP1
    BLT L_81
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x005A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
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
    LDI16 RP0,0x0020
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x0041
    SUB16 RP0,RP1
    LDI R1,0
    LDI R1,0
    JR L_76
L_79:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0030
    CMP16 RP0,RP1
    BLT L_85
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0039
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_86
L_85:
    LDI16 RP0,0
L_86:
    OR R0,R1
    BEQ L_83
; relaxed conditional jump
    LDI16 RP0,0x003A
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x0030
    SUB16 RP0,RP1
    LDI R1,0
    LDI R1,0
    JR L_76
L_83:
    LDI16 RP0,0x0000
    LDI R1,0
    JR L_76
L_78:
    LDI16 RP0,0
L_76:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_626C616E6B:
; C video.c:30  void blank(void) { uint16_t i; VCTRL=0; address(MAP); for(i=0;i<1920;++i) tile(0); }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_88:
L_90:
    LDI16 RP0,0xF100
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xD600
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
    JR L_95
L_92:
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C65
    ADJSP +2
L_93:
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
L_95:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0780
    CMP16 RP0,RP1
    BLO L_92
; relaxed conditional jump
L_94:
L_91:
L_89:
    LDI16 RP0,0
L_87:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_617274:
; C video.c:31  void art(void) { uint8_t t,x,y,k,bits,a,b; uint16_t i; address(0x9600); for(t=0;t<10;++t) for(y=0;y<8;++y) for(x=0;x<4;+
    LDI16 RP1,9
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_97:
L_99:
L_100:
L_101:
L_102:
L_103:
L_104:
L_105:
L_106:
    LDI16 RP0,0x9600
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_111
L_108:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_116
L_113:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
    JMP L_121
L_118:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+5],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+6],R0
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_123
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+5],R0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+6],R0
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    BNE L_126
; relaxed conditional jump
    LDI16 RP0,0x000F
    LDI R1,0
    STXI [RP3+5],R0
    LDI16 RP0,0x000F
    LDI R1,0
    STXI [RP3+6],R0
L_128:
    JR L_127
L_126:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BNE L_129
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+5],R0
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+6],R0
L_131:
    JR L_130
L_129:
    LDXI R0,[RP3+1]
    LDI R1,0
    OR R0,R1
    BNE L_133
; relaxed conditional jump
    LDI16 RP0,0x000F
    LDI R1,0
    STXI [RP3+5],R0
L_133:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_135
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+6],R0
L_135:
L_132:
L_130:
L_127:
L_125:
L_123:
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI R0,[RP3+5]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LDXI R2,[RP3+6]
    LDI R3,0
    OR R0,R2
    OR R1,R3
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_122:
L_119:
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
L_121:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BGE +3
    JMP L_118
L_120:
L_117:
L_114:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_116:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE +3
    JMP L_113
L_115:
L_112:
L_109:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_111:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BGE +3
    JMP L_108
L_110:
L_107:
    LDI16 RP0,0x9A00
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
    LDI16 RP0,0x0000
    STXI16 [RP3+7],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_141
L_138:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_146
L_143:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BGE L_148
; relaxed conditional jump
    LDI16 RP0,c_666F6E745F726F7773
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+7],RP0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+4],R0
L_148:
    LDXI R0,[RP3+4]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LDI R1,0
    LDI R1,0
    STXI [RP3+4],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
    JMP L_154
L_151:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+5],R0
    LDXI R0,[RP3+4]
    LDI R1,0
    ANDI R0,128
    LDI R1,0
    OR R0,R1
    BEQ L_156
; relaxed conditional jump
    LDI16 RP0,0x00F0
    LDI R1,0
    STXI [RP3+5],R0
L_156:
    LDXI R0,[RP3+4]
    LDI R1,0
    ANDI R0,64
    LDI R1,0
    OR R0,R1
    BEQ L_158
; relaxed conditional jump
    LDXI R0,[RP3+5]
    LDI R1,0
    ORI R0,15
    LDI R1,0
    STXI [RP3+5],R0
L_158:
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI R0,[RP3+4]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LDI R1,0
    LDI R1,0
    STXI [RP3+4],R0
L_155:
L_152:
    LDXI R0,[RP3+3]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+3],R0
L_154:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BGE +3
    JMP L_151
L_153:
L_150:
L_147:
L_144:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_146:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE +3
    JMP L_143
L_145:
L_142:
L_139:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_141:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0024
    CMP16 RP0,RP1
    BGE +3
    JMP L_138
L_140:
L_137:
L_98:
    LDI16 RP0,0
L_96:
    LDI16 RP1,9
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
init_0:
    .byte 14,17,17,31,17,17,17,30,17,17,30,17,17,30,14,17
    .byte 16,16,16,17,14,30,17,17,17,17,17,30,31,16,16,30
    .byte 16,16,31,31,16,16,30,16,16,16,14,17,16,23,17,17
    .byte 15,17,17,17,31,17,17,17,14,4,4,4,4,4,14,7
    .byte 2,2,2,18,18,12,17,18,20,24,20,18,17,16,16,16
    .byte 16,16,16,31,17,27,21,21,17,17,17,17,25,21,19,17
    .byte 17,17,14,17,17,17,17,17,14,30,17,17,30,16,16,16
    .byte 14,17,17,17,21,18,13,30,17,17,30,20,18,17,15,16
    .byte 16,14,1,1,30,31,4,4,4,4,4,4,17,17,17,17
    .byte 17,17,14,17,17,17,17,17,10,4,17,17,17,21,21,27
    .byte 17,17,17,10,4,10,17,17,17,17,10,4,4,4,4,31
    .byte 1,2,4,8,16,31,14,17,19,21,25,17,14,4,12,4
    .byte 4,4,4,14,14,17,1,2,4,8,31,30,1,1,14,1
    .byte 1,30,2,6,10,18,31,2,2,31,16,16,30,1,1,30
    .byte 14,16,16,30,17,17,14,31,1,2,4,8,8,8,14,17
    .byte 17,14,17,17,14,14,17,17,15,1,1,14
init_1:
    .byte 0,0,18,1,255,5,255,14,207,8,95,2,63,15,159,4
    .byte 240,15,255,15,68,4,119,7,170,10,204,12,238,14,255,15
