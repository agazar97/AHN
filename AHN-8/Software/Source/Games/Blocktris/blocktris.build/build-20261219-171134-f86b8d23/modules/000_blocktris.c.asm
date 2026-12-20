; AHN-8 C relocatable module
.extern c_61686E385F6B6579
.global c_61646472657373
.global c_74696C65
.global c_676C797068
.global c_746578745F6174
.global c_766F696365
.global c_6B696C6C5F766F696365
.global c_7468656D655F6E6F7465
.global c_707574
.global c_626C616E6B
.global c_617274
.global c_6E756D626572
.global c_73696C656E6365
.global c_656666656374
.global c_6D75736963
.global c_72616E646F6D5F62797465
.global c_74616B65
.global c_6269745F6174
.global c_66697473
.global c_687564
.global c_70726576696577
.global c_72656E646572
.global c_737061776E
.global c_6164645F73636F7265
.global c_6C6F636B
.global c_646F776E
.global c_726F74617465
.global c_73746172745F67616D65
.global c_7469746C65
.global c_73706163655F6576656E74
.global c_6D61696E
.global c_736861706573
.global c_666F6E745F726F7773
.global c_7468656D655F7069746368
.global c_6C656164
.global c_62617373
.global c_617270
.global c_626F617264
.global c_73686F776E
.global c_626167
.global c_6B696E64
.global c_726F74
.global c_6E6578745F7069656365
.global c_6261675F706F73
.global c_7374617465
.global c_6C6576656C
.global c_636C6F636B
.global c_726570656174
.global c_70726576696F7573
.global c_6678
.global c_66785F6B696E64
.global c_73746570
.global c_6D636C6F636B
.global c_73656564
.global c_73636F7265
.global c_6C696E6573
.global c_62657374
.global c_7078
.global c_7079
.global c_636F6C6F7273
.global c_6272
.global c_657874
.global c_68656C64
.section .bss
c_736861706573:
.space 56
c_666F6E745F726F7773:
.space 252
c_7468656D655F7069746368:
.space 150
c_6C656164:
.space 128
c_62617373:
.space 128
c_617270:
.space 128
c_626F617264:
.space 200
c_73686F776E:
.space 200
c_626167:
.space 7
c_6B696E64:
.space 1
c_726F74:
.space 1
c_6E6578745F7069656365:
.space 1
c_6261675F706F73:
.space 1
c_7374617465:
.space 1
c_6C6576656C:
.space 1
c_636C6F636B:
.space 1
c_726570656174:
.space 1
c_70726576696F7573:
.space 1
c_6678:
.space 1
c_66785F6B696E64:
.space 1
c_73746570:
.space 1
c_6D636C6F636B:
.space 1
c_73656564:
.space 1
c_73636F7265:
.space 2
c_6C696E6573:
.space 2
c_62657374:
.space 2
c_7078:
.space 2
c_7079:
.space 2
c_636F6C6F7273:
.space 32
c_6272:
.space 1
c_657874:
.space 1
c_68656C64:
.space 1
.section .text
__module_init:
; C blocktris.c:9  uint16_t shapes[28]={240,17476,3840,8738,102,102,102,102,114,610,624,562,54,1122,864,561,99,612,1584,306,113,550,1136,80
    LDI16 RP0,c_736861706573
    LDI16 RP1,init_0
    LDI16 RP2,56
    PUSH16 RP3
L_1:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_1
    POP16 RP3
; C blocktris.c:10  uint8_t font_rows[252]={
    LDI16 RP0,c_666F6E745F726F7773
    LDI16 RP1,init_1
    LDI16 RP2,252
    PUSH16 RP3
L_2:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_2
    POP16 RP3
; C blocktris.c:28  uint8_t theme_pitch[150]={0,0,0,77,89,0,157,94,0,61,100,0,51,106,0,131,112,0,52,119,0,75,126,0,205,133,0,194,141,0,48,15
    LDI16 RP0,c_7468656D655F7069746368
    LDI16 RP1,init_2
    LDI16 RP2,150
    PUSH16 RP3
L_3:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_3
    POP16 RP3
; C blocktris.c:29  uint8_t lead[128]={27,0,34,30,34,0,39,34,30,34,27,0,22,27,34,0,30,28,27,0,23,27,30,0,35,30,28,27,23,0,18,0,30,0,37,34,37
    LDI16 RP0,c_6C656164
    LDI16 RP1,init_3
    LDI16 RP2,128
    PUSH16 RP3
L_4:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_4
    POP16 RP3
; C blocktris.c:30  uint8_t bass[128]={15,0,15,0,27,0,15,0,22,0,15,0,27,0,22,0,11,0,11,0,23,0,11,0,18,0,11,0,23,0,18,0,18,0,18,0,30,0,18,0,2
    LDI16 RP0,c_62617373
    LDI16 RP1,init_4
    LDI16 RP2,128
    PUSH16 RP3
L_5:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_5
    POP16 RP3
; C blocktris.c:31  uint8_t arp[128]={27,30,34,39,27,30,34,39,27,30,34,39,27,30,34,39,23,27,30,35,23,27,30,35,23,27,30,35,23,27,30,35,30,34,
    LDI16 RP0,c_617270
    LDI16 RP1,init_5
    LDI16 RP2,128
    PUSH16 RP3
L_6:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_6
    POP16 RP3
; C blocktris.c:46  uint8_t kind,rot,next_piece,bag_pos,state,level,clock,repeat,previous,fx,fx_kind,step,mclock,seed=91;
    LDI16 RP0,0x005B
    LDI R1,0
    ST [c_73656564+0],R0
; C blocktris.c:49  uint8_t colors[32]={0,0,18,1,255,5,255,14,207,8,95,2,63,15,159,4,240,15,255,15,68,4,119,7,170,10,204,12,238,14,255,15};
    LDI16 RP0,c_636F6C6F7273
    LDI16 RP1,init_6
    LDI16 RP2,32
    PUSH16 RP3
L_7:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_7
    POP16 RP3
    RET

c_61646472657373:
; C blocktris.c:32  void address(uint16_t a) { (*(volatile uint8_t *)0xF104)=(uint8_t)a; (*(volatile uint8_t *)0xF105)=(uint8_t)(a>>8); }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_9:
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
    LDI16 RP1,0x0008
    ANDI R2,15
    BEQ L_12
L_11:
    SHR R1
    RCR R0
    DEC R2
    BNE L_11
L_12:
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_10:
    LDI16 RP0,0
L_8:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_74696C65:
; C blocktris.c:33  void tile(uint8_t t) { VD=t; VD=0; }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_14:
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
L_15:
    LDI16 RP0,0
L_13:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_676C797068:
; C blocktris.c:34  uint8_t glyph(uint8_t c) { if(c>='A' && c<='Z') return (uint8_t)(32+c-'A'); if(c>='0' && c<='9') return (uint8_t)(58+c-'
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_17:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0041
    CMP16 RP0,RP1
    BGE +3
    JMP L_21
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
    JMP L_22
L_21:
    LDI16 RP0,0
L_22:
    OR R0,R1
    BNE +3
    JMP L_19
    LDI16 RP0,0x0020
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x0041
    SUB16 RP0,RP1
    LDI R1,0
    LDI R1,0
    JMP L_16
L_19:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0030
    CMP16 RP0,RP1
    BGE +3
    JMP L_25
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
    JMP L_26
L_25:
    LDI16 RP0,0
L_26:
    OR R0,R1
    BNE +3
    JMP L_23
    LDI16 RP0,0x003A
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x0030
    SUB16 RP0,RP1
    LDI R1,0
    LDI R1,0
    JMP L_16
L_23:
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_16
L_18:
    LDI16 RP0,0
L_16:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_746578745F6174:
; C blocktris.c:35  void text_at(uint8_t x,uint8_t y,const char *s) { address((uint16_t)(MAP+((uint16_t)y<<7)+((uint16_t)x<<1))); while(*s) 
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
L_28:
    LDI16 RP0,0xD600
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0007
    ANDI R2,15
    BEQ L_31
L_30:
    SHL R0
    RCL R1
    DEC R2
    BNE L_30
L_31:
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
L_33:
    LDXI16 RP0,[RP3+2]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_35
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
L_36:
L_34:
    JMP L_33
L_35:
L_32:
L_29:
    LDI16 RP0,0
L_27:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_766F696365:
; C blocktris.c:36  void voice(uint8_t v,uint8_t volume,uint8_t pan,uint8_t ratio,uint8_t index) {
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+10]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+8]
    STXI [RP3+1],R0
    LDS16 RP0,[SP+6]
    STXI [RP3+2],R0
    LDS16 RP0,[SP+4]
    STXI [RP3+3],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+4],R0
L_38:
; C blocktris.c:37  AVOICE=v; (*(volatile uint8_t *)0xF214)=0; (*(volatile uint8_t *)0xF215)=volume; (*(volatile uint8_t *)0xF216)=pan;
    LDI16 RP0,0xF202
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF214
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF215
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF216
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C blocktris.c:38  (*(volatile uint8_t *)0xF217)=ratio; (*(volatile uint8_t *)0xF218)=index; (*(volatile uint8_t *)0xF219)=160;
    LDI16 RP0,0xF217
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF218
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF219
    PUSH16 RP0
    LDI16 RP0,0x00A0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C blocktris.c:39  (*(volatile uint8_t *)0xF21A)=0; (*(volatile uint8_t *)0xF21B)=12; (*(volatile uint8_t *)0xF21C)=30; (*(volatile uint8_t
    LDI16 RP0,0xF21A
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF21B
    PUSH16 RP0
    LDI16 RP0,0x000C
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF21C
    PUSH16 RP0
    LDI16 RP0,0x001E
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF21D
    PUSH16 RP0
    LDI16 RP0,0x0004
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C blocktris.c:40  (*(volatile uint8_t *)0xF21E)=255; (*(volatile uint8_t *)0xF21F)=1; (*(volatile uint8_t *)0xF220)=18; (*(volatile uint8_
    LDI16 RP0,0xF21E
    PUSH16 RP0
    LDI16 RP0,0x00FF
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF21F
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF220
    PUSH16 RP0
    LDI16 RP0,0x0012
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF221
    PUSH16 RP0
    LDI16 RP0,0x0078
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF222
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_39:
    LDI16 RP0,0
L_37:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6B696C6C5F766F696365:
; C blocktris.c:42  void kill_voice(uint8_t v) { AVOICE=v; (*(volatile uint8_t *)0xF213)=8; }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_41:
    LDI16 RP0,0xF202
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF213
    PUSH16 RP0
    LDI16 RP0,0x0008
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_42:
    LDI16 RP0,0
L_40:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_7468656D655F6E6F7465:
; C blocktris.c:43  void theme_note(uint8_t v,uint8_t n) { uint16_t a; if(!n) { kill_voice(v); return; } a=(uint16_t)n*3; AVOICE=v; (*(volat
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+1],R0
L_44:
L_46:
    LDXI R0,[RP3+1]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_47
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6B696C6C5F766F696365
    ADJSP +2
    LDI16 RP0,0
    JMP L_43
L_49:
L_47:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0003
    CALL __mul
    STXI16 [RP3+2],RP0
    LDI16 RP0,0xF202
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF210
    PUSH16 RP0
    LDI16 RP0,c_7468656D655F7069746368
    LDXI16 RP1,[RP3+2]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF211
    PUSH16 RP0
    LDI16 RP0,c_7468656D655F7069746368
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF212
    PUSH16 RP0
    LDI16 RP0,c_7468656D655F7069746368
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF213
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_45:
    LDI16 RP0,0
L_43:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_707574:
; C blocktris.c:50  void put(uint8_t x,uint8_t y,uint8_t t) { address((uint16_t)(MAP+((uint16_t)y<<7)+((uint16_t)x<<1))); tile(t); }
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
L_51:
    LDI16 RP0,0xD600
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0007
    ANDI R2,15
    BEQ L_54
L_53:
    SHL R0
    RCL R1
    DEC R2
    BNE L_53
L_54:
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
L_52:
    LDI16 RP0,0
L_50:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_626C616E6B:
; C blocktris.c:51  void blank(void) { uint16_t i; VCTRL=0; address(MAP); for(i=0;i<1920;++i) tile(0); }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_56:
L_58:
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
L_60:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0780
    CMP16 RP0,RP1
    BLO +3
    JMP L_62
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C65
    ADJSP +2
L_61:
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
    JMP L_60
L_62:
L_59:
L_57:
    LDI16 RP0,0
L_55:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_617274:
; C blocktris.c:52  void art(void) { uint8_t t,x,y,k,bits,a,b; uint16_t i; address(0x9600); for(t=0;t<10;++t) for(y=0;y<8;++y) for(x=0;x<4;+
    LDI16 RP1,9
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_64:
L_66:
L_67:
L_68:
L_69:
L_70:
L_71:
L_72:
L_73:
    LDI16 RP0,0x9600
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_75:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BLT +3
    JMP L_77
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
L_79:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT +3
    JMP L_81
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
L_83:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLT +3
    JMP L_85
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
    JMP L_87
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
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BEQ +3
    JMP L_90
    LDI16 RP0,0x000F
    LDI R1,0
    STXI [RP3+5],R0
    LDI16 RP0,0x000F
    LDI R1,0
    STXI [RP3+6],R0
L_92:
    JMP L_91
L_90:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BEQ +3
    JMP L_93
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+5],R0
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+6],R0
L_95:
    JMP L_94
L_93:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BEQ +3
    JMP L_97
    LDI16 RP0,0x000F
    LDI R1,0
    STXI [RP3+5],R0
L_97:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BEQ +3
    JMP L_99
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+6],R0
L_99:
L_96:
L_94:
L_91:
L_89:
L_87:
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x0004
    ANDI R2,15
    BEQ L_102
L_101:
    SHL R0
    RCL R1
    DEC R2
    BNE L_101
L_102:
    LDXI R2,[RP3+6]
    LDI R3,0
    OR R0,R2
    OR R1,R3
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_86:
L_84:
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    JMP L_83
L_85:
L_82:
L_80:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_79
L_81:
L_78:
L_76:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_75
L_77:
L_74:
    LDI16 RP0,0x9A00
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
    LDI16 RP0,0x0000
    STXI16 [RP3+7],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_104:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0024
    CMP16 RP0,RP1
    BLT +3
    JMP L_106
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
L_108:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT +3
    JMP L_110
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BLT +3
    JMP L_112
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
L_112:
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
L_115:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLT +3
    JMP L_117
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+5],R0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0080
    AND R0,R2
    AND R1,R3
    OR R0,R1
    BNE +3
    JMP L_119
    LDI16 RP0,0x00F0
    LDI R1,0
    STXI [RP3+5],R0
L_119:
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0040
    AND R0,R2
    AND R1,R3
    OR R0,R1
    BNE +3
    JMP L_121
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x000F
    OR R0,R2
    OR R1,R3
    LDI R1,0
    STXI [RP3+5],R0
L_121:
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
L_118:
L_116:
    LDXI R0,[RP3+3]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+3],R0
    JMP L_115
L_117:
L_114:
L_111:
L_109:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_108
L_110:
L_107:
L_105:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_104
L_106:
L_103:
L_65:
    LDI16 RP0,0
L_63:
    LDI16 RP1,9
    ADD16 RP3,RP1
    RET

c_6E756D626572:
; C blocktris.c:53  void number(uint8_t x,uint8_t y,uint16_t n) { uint8_t i; for(i=0;i<5;++i) { put((uint8_t)(x+4-i),y,(uint8_t)(58+n%10)); 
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
L_124:
L_126:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
L_128:
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BLT +3
    JMP L_130
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    LDXI R2,[RP3+4]
    LDI R3,0
    SUB16 RP0,RP1
    LDI R1,0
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
    LDI R1,0
    PUSH16 RP0
    CALL c_707574
    ADJSP +6
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x000A
    CALL __udiv
    STXI16 [RP3+2],RP0
L_131:
L_129:
    LDXI R0,[RP3+4]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
    JMP L_128
L_130:
L_127:
L_125:
    LDI16 RP0,0
L_123:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_73696C656E6365:
; C blocktris.c:54  void silence(void) { uint8_t i; for(i=0;i<8;++i) kill_voice(i); fx=0; }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_133:
L_135:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_137:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT +3
    JMP L_139
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6B696C6C5F766F696365
    ADJSP +2
L_138:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_137
L_139:
L_136:
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6678+0],R0
L_134:
    LDI16 RP0,0
L_132:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_656666656374:
; C blocktris.c:55  void effect(uint8_t k) { fx_kind=k; fx=5; kill_voice(3); theme_note(3,(uint8_t)(k==3?43:k==2?25:k==1?35:18)); }
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_141:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [c_66785F6B696E64+0],R0
    LDI16 RP0,0x0005
    LDI R1,0
    ST [c_6678+0],R0
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    CALL c_6B696C6C5F766F696365
    ADJSP +2
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BEQ +3
    JMP L_143
    LDI16 RP0,0x002B
    JMP L_144
L_143:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BEQ +3
    JMP L_145
    LDI16 RP0,0x0019
    JMP L_146
L_145:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BEQ +3
    JMP L_147
    LDI16 RP0,0x0023
    JMP L_148
L_147:
    LDI16 RP0,0x0012
L_148:
L_146:
L_144:
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_7468656D655F6E6F7465
    ADJSP +4
L_142:
    LDI16 RP0,0
L_140:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_6D75736963:
; C blocktris.c:56  void music(void) { if(fx) { --fx; if(!fx) kill_voice(3); else if(fx_kind==3) theme_note(3,(uint8_t)(43-fx)); } if(state=
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_150:
    LD R0,[c_6678]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_152
    LD R0,[c_6678]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [c_6678+0],R0
    LD R0,[c_6678]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_155
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    CALL c_6B696C6C5F766F696365
    ADJSP +2
    JMP L_156
L_155:
    LD R0,[c_66785F6B696E64]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BEQ +3
    JMP L_157
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x002B
    LD R2,[c_6678]
    LDI R3,0
    SUB16 RP0,RP1
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_7468656D655F6E6F7465
    ADJSP +4
L_157:
L_156:
L_154:
L_152:
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE +3
    JMP L_161
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_162
L_161:
    LDI16 RP0,1
L_162:
    OR R0,R1
    BNE +3
    JMP L_159
    LDI16 RP0,0
    JMP L_149
L_159:
    LD R0,[c_6D636C6F636B]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_163
    LD R0,[c_6D636C6F636B]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [c_6D636C6F636B+0],R0
    LDI16 RP0,0
    JMP L_149
L_165:
L_163:
    LDI16 RP0,0x0006
    LDI R1,0
    ST [c_6D636C6F636B+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_6C656164
    LD R2,[c_73746570]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_7468656D655F6E6F7465
    ADJSP +4
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_62617373
    LD R2,[c_73746570]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_7468656D655F6E6F7465
    ADJSP +4
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_617270
    LD R2,[c_73746570]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_7468656D655F6E6F7465
    ADJSP +4
    LD R0,[c_73746570]
    LDI R1,0
    INC16 RP0
    LDI16 RP1,0x007F
    AND R0,R2
    AND R1,R3
    LDI R1,0
    LDI R1,0
    ST [c_73746570+0],R0
L_151:
    LDI16 RP0,0
L_149:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_72616E646F6D5F62797465:
; C blocktris.c:57  uint8_t random_byte(void) { seed=(uint8_t)((seed>>1)^((seed&1)?184:0)); return seed; }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_167:
    LD R0,[c_73656564]
    LDI R1,0
    SAR R1
    RCR R0
    PUSH16 RP0
    LD R0,[c_73656564]
    LDI R1,0
    LDI16 RP1,0x0001
    AND R0,R2
    AND R1,R3
    OR R0,R1
    BNE +3
    JMP L_169
    LDI16 RP0,0x00B8
    JMP L_170
L_169:
    LDI16 RP0,0x0000
L_170:
    MOV16 RP1,RP0
    POP16 RP0
    XOR R0,R2
    XOR R1,R3
    LDI R1,0
    LDI R1,0
    ST [c_73656564+0],R0
    LD R0,[c_73656564]
    LDI R1,0
    LDI R1,0
    JMP L_166
L_168:
    LDI16 RP0,0
L_166:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_74616B65:
; C blocktris.c:58  uint8_t take(void) { uint8_t i,j,t; if(bag_pos>=7) { for(i=0;i<7;++i) bag[i]=i; for(i=6;i>0;--i) { j=(uint8_t)(random_by
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_172:
L_174:
L_175:
L_176:
    LD R0,[c_6261675F706F73]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BGE +3
    JMP L_177
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_181:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BLT +3
    JMP L_183
    LDI16 RP0,c_626167
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_182:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_181
L_183:
L_180:
    LDI16 RP0,0x0006
    LDI R1,0
    STXI [RP3+0],R0
L_185:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGT +3
    JMP L_187
    CALL c_72616E646F6D5F62797465
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    CALL __sdiv
    MOV16 RP0,RP2
    LDI R1,0
    LDI R1,0
    STXI [RP3+1],R0
    LDI16 RP0,c_626167
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
    LDI16 RP0,c_626167
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_626167
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_626167
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_188:
L_186:
    LDXI R0,[RP3+0]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_185
L_187:
L_184:
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6261675F706F73+0],R0
L_179:
L_177:
    LDI16 RP0,c_626167
    PUSH16 RP0
    LD R0,[c_6261675F706F73]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_6261675F706F73+0],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    JMP L_171
L_173:
    LDI16 RP0,0
L_171:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6269745F6174:
; C blocktris.c:59  uint8_t bit_at(uint8_t k,uint8_t r,uint8_t x,uint8_t y) { return (uint8_t)((shapes[k*4+r]>>(y*4+x))&1); }
    LDI16 RP1,8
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
L_190:
    LDI16 RP0,c_736861706573
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ANDI R2,15
    BEQ L_193
L_192:
    SHR R1
    RCR R0
    DEC R2
    BNE L_192
L_193:
    LDI16 RP1,0x0001
    AND R0,R2
    AND R1,R3
    LDI R1,0
    LDI R1,0
    JMP L_189
L_191:
    LDI16 RP0,0
L_189:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_66697473:
; C blocktris.c:60  uint8_t fits(int x,int y,uint8_t r) { uint8_t a,b; int xx,yy; for(b=0;b<4;++b) for(a=0;a<4;++a) if(bit_at(kind,r,a,b)) {
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+6]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+4]
    STXI16 [RP3+2],RP0
    LDS16 RP0,[SP+2]
    STXI [RP3+4],R0
L_195:
L_197:
L_198:
L_199:
L_200:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+6],R0
L_202:
    LDXI R0,[RP3+6]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLT +3
    JMP L_204
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+5],R0
L_206:
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLT +3
    JMP L_208
    LD R0,[c_6B696E64]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+6]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6269745F6174
    ADJSP +8
    OR R0,R1
    BNE +3
    JMP L_209
    LDXI16 RP0,[RP3+0]
    LDXI R2,[RP3+5]
    LDI R3,0
    ADD16 RP0,RP1
    STXI16 [RP3+7],RP0
    LDXI16 RP0,[RP3+2]
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    STXI16 [RP3+9],RP0
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE +3
    JMP L_216
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_217
L_216:
    LDI16 RP0,1
L_217:
    OR R0,R1
    BEQ +3
    JMP L_214
    LDXI16 RP0,[RP3+9]
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_215
L_214:
    LDI16 RP0,1
L_215:
    OR R0,R1
    BNE +3
    JMP L_212
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_194
L_212:
    LDXI16 RP0,[RP3+9]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE +3
    JMP L_220
    LDI16 RP0,c_626F617264
    PUSH16 RP0
    LDXI16 RP0,[RP3+9]
    LDI16 RP1,0x000A
    CALL __mul
    LDXI16 RP1,[RP3+7]
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_221
L_220:
    LDI16 RP0,0
L_221:
    OR R0,R1
    BNE +3
    JMP L_218
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_194
L_218:
L_211:
L_209:
L_207:
    LDXI R0,[RP3+5]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+5],R0
    JMP L_206
L_208:
L_205:
L_203:
    LDXI R0,[RP3+6]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+6],R0
    JMP L_202
L_204:
L_201:
    LDI16 RP0,0x0001
    LDI R1,0
    JMP L_194
L_196:
    LDI16 RP0,0
L_194:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

c_687564:
; C blocktris.c:61  void hud(void) { number(23,5,score); number(23,9,lines); number(23,13,level); number(23,17,best); }
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_223:
    LDI16 RP0,0x0017
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[c_73636F7265]
    PUSH16 RP0
    CALL c_6E756D626572
    ADJSP +6
    LDI16 RP0,0x0017
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0009
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[c_6C696E6573]
    PUSH16 RP0
    CALL c_6E756D626572
    ADJSP +6
    LDI16 RP0,0x0017
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000D
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_6C6576656C]
    LDI R1,0
    PUSH16 RP0
    CALL c_6E756D626572
    ADJSP +6
    LDI16 RP0,0x0017
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0011
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[c_62657374]
    PUSH16 RP0
    CALL c_6E756D626572
    ADJSP +6
L_224:
    LDI16 RP0,0
L_222:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_70726576696577:
; C blocktris.c:62  void preview(void) { uint8_t a,b; for(b=0;b<4;++b) for(a=0;a<4;++a) put((uint8_t)(25+a),(uint8_t)(22+b),bit_at(next_piec
    LDI16 RP1,18
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_226:
L_228:
L_229:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
L_231:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLT +3
    JMP L_233
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_235:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLT +3
    JMP L_237
    LDI16 RP0,0x0019
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0016
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_6E6578745F7069656365]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6269745F6174
    ADJSP +8
    OR R0,R1
    BNE +3
    JMP L_238
    LD R0,[c_6E6578745F7069656365]
    LDI R1,0
    INC16 RP0
    INC16 RP0
    LDI R1,0
    JMP L_239
L_238:
    LDI16 RP0,0x0000
L_239:
    LDI R1,0
    PUSH16 RP0
    CALL c_707574
    ADJSP +6
L_236:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_235
L_237:
L_234:
L_232:
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    JMP L_231
L_233:
L_230:
L_227:
    LDI16 RP0,0
L_225:
    LDI16 RP1,18
    ADD16 RP3,RP1
    RET

c_72656E646572:
; C blocktris.c:63  void render(void) { uint8_t x,y,t; int a,b; uint16_t i; i=0; for(y=0;y<20;++y) for(x=0;x<10;++x) { t=board[i]; a=(int)x-
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_241:
L_243:
L_244:
L_245:
L_246:
L_247:
L_248:
    LDI16 RP0,0x0000
    STXI16 [RP3+7],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
L_250:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BLT +3
    JMP L_252
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_254:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BLT +3
    JMP L_256
    LDI16 RP0,c_626F617264
    LDXI16 RP1,[RP3+7]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
    LDXI R0,[RP3+0]
    LDI R1,0
    LD16 RP1,[c_7078]
    SUB16 RP0,RP1
    STXI16 [RP3+3],RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LD16 RP1,[c_7079]
    SUB16 RP0,RP1
    STXI16 [RP3+5],RP0
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE +3
    JMP L_266
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_267
L_266:
    LDI16 RP0,0
L_267:
    OR R0,R1
    BNE +3
    JMP L_264
    LDXI16 RP0,[RP3+5]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_265
L_264:
    LDI16 RP0,0
L_265:
    OR R0,R1
    BNE +3
    JMP L_262
    LDXI16 RP0,[RP3+5]
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_263
L_262:
    LDI16 RP0,0
L_263:
    OR R0,R1
    BNE +3
    JMP L_260
    LD R0,[c_6B696E64]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_726F74]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+5]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6269745F6174
    ADJSP +8
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_261
L_260:
    LDI16 RP0,0
L_261:
    OR R0,R1
    BNE +3
    JMP L_258
    LD R0,[c_6B696E64]
    LDI R1,0
    INC16 RP0
    INC16 RP0
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
L_258:
    LDXI R0,[RP3+2]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_73686F776E
    LDXI16 RP1,[RP3+7]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BNE +3
    JMP L_268
    LDI16 RP0,0x000A
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_707574
    ADJSP +6
    LDI16 RP0,c_73686F776E
    LDXI16 RP1,[RP3+7]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_270:
L_268:
    LDXI16 RP0,[RP3+7]
    INC16 RP0
    STXI16 [RP3+7],RP0
L_257:
L_255:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_254
L_256:
L_253:
L_251:
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    JMP L_250
L_252:
L_249:
L_242:
    LDI16 RP0,0
L_240:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

c_737061776E:
; C blocktris.c:64  void spawn(void) { kind=next_piece; next_piece=take(); rot=0; px=3; py=0; clock=0; preview(); if(!fits(px,py,rot)) { sta
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_272:
    LD R0,[c_6E6578745F7069656365]
    LDI R1,0
    LDI R1,0
    ST [c_6B696E64+0],R0
    CALL c_74616B65
    LDI R1,0
    ST [c_6E6578745F7069656365+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_726F74+0],R0
    LDI16 RP0,0x0003
    ST16 [c_7078+0],RP0
    LDI16 RP0,0x0000
    ST16 [c_7079+0],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_636C6F636B+0],R0
    CALL c_70726576696577
    LD16 RP0,[c_7078]
    PUSH16 RP0
    LD16 RP0,[c_7079]
    PUSH16 RP0
    LD R0,[c_726F74]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66697473
    ADJSP +6
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_274
    LDI16 RP0,0x0002
    LDI R1,0
    ST [c_7374617465+0],R0
    CALL c_73696C656E6365
    LDI16 RP0,0x0017
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_0
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001C
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_1
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_276:
L_274:
L_273:
    LDI16 RP0,0
L_271:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_6164645F73636F7265:
; C blocktris.c:65  void add_score(uint16_t n) { if(score>65535-n) score=65535; else score+=n; if(score>best) best=score; }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_278:
    LD16 RP0,[c_73636F7265]
    PUSH16 RP0
    LDI16 RP0,0xFFFF
    LDXI16 RP1,[RP3+0]
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BHI +3
    JMP L_280
    LDI16 RP0,0xFFFF
    ST16 [c_73636F7265+0],RP0
    JMP L_281
L_280:
    LD16 RP0,[c_73636F7265]
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    ST16 [c_73636F7265+0],RP0
L_281:
    LD16 RP0,[c_73636F7265]
    LD16 RP1,[c_62657374]
    CMP16 RP0,RP1
    BHI +3
    JMP L_282
    LD16 RP0,[c_73636F7265]
    ST16 [c_62657374+0],RP0
L_282:
L_279:
    LDI16 RP0,0
L_277:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6C6F636B:
; C blocktris.c:66  void lock(void) { uint8_t a,b,x,full,n; int y,yy,xx; for(b=0;b<4;++b) for(a=0;a<4;++a) if(bit_at(kind,rot,a,b)) { yy=py+
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_285:
L_287:
L_288:
L_289:
L_290:
L_291:
L_292:
L_293:
L_294:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
L_296:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLT +3
    JMP L_298
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_300:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLT +3
    JMP L_302
    LD R0,[c_6B696E64]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_726F74]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6269745F6174
    ADJSP +8
    OR R0,R1
    BNE +3
    JMP L_303
    LD16 RP0,[c_7079]
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    STXI16 [RP3+7],RP0
    LD16 RP0,[c_7078]
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    STXI16 [RP3+9],RP0
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLT +3
    JMP L_306
    LDI16 RP0,0x0002
    LDI R1,0
    ST [c_7374617465+0],R0
    CALL c_73696C656E6365
    LDI16 RP0,0x0017
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_2
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0
    JMP L_284
L_308:
L_306:
    LDI16 RP0,c_626F617264
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x000A
    CALL __mul
    LDXI16 RP1,[RP3+9]
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LD R0,[c_6B696E64]
    LDI R1,0
    INC16 RP0
    INC16 RP0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_305:
L_303:
L_301:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_300
L_302:
L_299:
L_297:
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    JMP L_296
L_298:
L_295:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
    LDI16 RP0,0x0013
    STXI16 [RP3+5],RP0
L_310:
    LDXI16 RP0,[RP3+5]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE +3
    JMP L_312
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+3],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
L_315:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BLT +3
    JMP L_317
    LDI16 RP0,c_626F617264
    PUSH16 RP0
    LDXI16 RP0,[RP3+5]
    LDI16 RP1,0x000A
    CALL __mul
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_318
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
L_318:
L_316:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_315
L_317:
L_314:
    LDXI R0,[RP3+3]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_320
    LDXI R0,[RP3+4]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
    LDXI16 RP0,[RP3+5]
    STXI16 [RP3+7],RP0
L_324:
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGT +3
    JMP L_326
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
L_328:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BLT +3
    JMP L_330
    LDI16 RP0,c_626F617264
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x000A
    CALL __mul
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_626F617264
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    DEC16 RP0
    LDI16 RP1,0x000A
    CALL __mul
    LDXI R2,[RP3+2]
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
L_329:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_328
L_330:
L_327:
L_325:
    LDXI16 RP0,[RP3+7]
    DEC16 RP0
    STXI16 [RP3+7],RP0
    JMP L_324
L_326:
L_323:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
L_332:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BLT +3
    JMP L_334
    LDI16 RP0,c_626F617264
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_333:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_332
L_334:
L_331:
L_322:
    JMP L_321
L_320:
    LDXI16 RP0,[RP3+5]
    DEC16 RP0
    STXI16 [RP3+5],RP0
L_321:
L_313:
L_311:
    JMP L_310
L_312:
L_309:
    LDXI R0,[RP3+4]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_335
    LD16 RP0,[c_6C696E6573]
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    ST16 [c_6C696E6573+0],RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BEQ +3
    JMP L_338
    LDI16 RP0,0x0028
    LD R2,[c_6C6576656C]
    LDI R3,0
    CALL __mul
    PUSH16 RP0
    CALL c_6164645F73636F7265
    ADJSP +2
    JMP L_339
L_338:
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BEQ +3
    JMP L_340
    LDI16 RP0,0x0064
    LD R2,[c_6C6576656C]
    LDI R3,0
    CALL __mul
    PUSH16 RP0
    CALL c_6164645F73636F7265
    ADJSP +2
    JMP L_341
L_340:
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BEQ +3
    JMP L_342
    LDI16 RP0,0x012C
    LD R2,[c_6C6576656C]
    LDI R3,0
    CALL __mul
    PUSH16 RP0
    CALL c_6164645F73636F7265
    ADJSP +2
    JMP L_343
L_342:
    LDI16 RP0,0x04B0
    LD R2,[c_6C6576656C]
    LDI R3,0
    CALL __mul
    PUSH16 RP0
    CALL c_6164645F73636F7265
    ADJSP +2
L_343:
L_341:
L_339:
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BLT +3
    JMP L_344
    LD16 RP0,[c_6C696E6573]
    LDI16 RP1,0x000A
    CALL __udiv
    INC16 RP0
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BHI +3
    JMP L_347
    LDI16 RP0,0x0014
    LDI R1,0
    ST [c_6C6576656C+0],R0
    JMP L_348
L_347:
    LD16 RP0,[c_6C696E6573]
    LDI16 RP1,0x000A
    CALL __udiv
    INC16 RP0
    LDI R1,0
    LDI R1,0
    ST [c_6C6576656C+0],R0
L_348:
L_346:
L_344:
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    CALL c_656666656374
    ADJSP +2
L_337:
    JMP L_336
L_335:
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_656666656374
    ADJSP +2
L_336:
    CALL c_687564
    CALL c_737061776E
L_286:
    LDI16 RP0,0
L_284:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

c_646F776E:
; C blocktris.c:67  void down(void) { if(fits(px,py+1,rot)) ++py; else lock(); }
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_350:
    LD16 RP0,[c_7078]
    PUSH16 RP0
    LD16 RP0,[c_7079]
    INC16 RP0
    PUSH16 RP0
    LD R0,[c_726F74]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66697473
    ADJSP +6
    OR R0,R1
    BNE +3
    JMP L_352
    LD16 RP0,[c_7079]
    INC16 RP0
    ST16 [c_7079+0],RP0
    JMP L_353
L_352:
    CALL c_6C6F636B
L_353:
L_351:
    LDI16 RP0,0
L_349:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_726F74617465:
; C blocktris.c:68  void rotate(void) { uint8_t r; r=(uint8_t)((rot+1)&3); if(fits(px,py,r)) rot=r; else if(fits(px-1,py,r)) { --px; rot=r; 
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_355:
L_357:
    LD R0,[c_726F74]
    LDI R1,0
    INC16 RP0
    LDI16 RP1,0x0003
    AND R0,R2
    AND R1,R3
    LDI R1,0
    LDI R1,0
    STXI [RP3+0],R0
    LD16 RP0,[c_7078]
    PUSH16 RP0
    LD16 RP0,[c_7079]
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66697473
    ADJSP +6
    OR R0,R1
    BNE +3
    JMP L_358
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [c_726F74+0],R0
    JMP L_359
L_358:
    LD16 RP0,[c_7078]
    DEC16 RP0
    PUSH16 RP0
    LD16 RP0,[c_7079]
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66697473
    ADJSP +6
    OR R0,R1
    BNE +3
    JMP L_360
    LD16 RP0,[c_7078]
    DEC16 RP0
    ST16 [c_7078+0],RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [c_726F74+0],R0
L_362:
    JMP L_361
L_360:
    LD16 RP0,[c_7078]
    INC16 RP0
    PUSH16 RP0
    LD16 RP0,[c_7079]
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66697473
    ADJSP +6
    OR R0,R1
    BNE +3
    JMP L_363
    LD16 RP0,[c_7078]
    INC16 RP0
    ST16 [c_7078+0],RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [c_726F74+0],R0
L_365:
    JMP L_364
L_363:
    LD16 RP0,[c_7078]
    DEC16 RP0
    DEC16 RP0
    PUSH16 RP0
    LD16 RP0,[c_7079]
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66697473
    ADJSP +6
    OR R0,R1
    BNE +3
    JMP L_366
    LD16 RP0,[c_7078]
    DEC16 RP0
    DEC16 RP0
    ST16 [c_7078+0],RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [c_726F74+0],R0
L_368:
    JMP L_367
L_366:
    LD16 RP0,[c_7078]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LD16 RP0,[c_7079]
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66697473
    ADJSP +6
    OR R0,R1
    BNE +3
    JMP L_369
    LD16 RP0,[c_7078]
    INC16 RP0
    INC16 RP0
    ST16 [c_7078+0],RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [c_726F74+0],R0
L_371:
    JMP L_370
L_369:
    LDI16 RP0,0
    JMP L_354
L_370:
L_367:
L_364:
L_361:
L_359:
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_656666656374
    ADJSP +2
L_356:
    LDI16 RP0,0
L_354:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_73746172745F67616D65:
; C blocktris.c:69  void start_game(void) { uint16_t i; uint8_t y; silence(); blank(); for(i=0;i<200;++i) { board[i]=0; shown[i]=255; } scor
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_373:
L_375:
L_376:
    CALL c_73696C656E6365
    CALL c_626C616E6B
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
L_378:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x00C8
    CMP16 RP0,RP1
    BLO +3
    JMP L_380
    LDI16 RP0,c_626F617264
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_73686F776E
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00FF
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_381:
L_379:
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
    JMP L_378
L_380:
L_377:
    LDI16 RP0,0x0000
    ST16 [c_73636F7265+0],RP0
    LDI16 RP0,0x0000
    ST16 [c_6C696E6573+0],RP0
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6C6576656C+0],R0
    LDI16 RP0,0x0007
    LDI R1,0
    ST [c_6261675F706F73+0],R0
    CALL c_74616B65
    LDI R1,0
    ST [c_6E6578745F7069656365+0],R0
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_7374617465+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_73746570+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6D636C6F636B+0],R0
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_3
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0017
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_4
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0017
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0008
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_5
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0017
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000C
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_6
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0017
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0010
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_7
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0017
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0015
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_8
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_9
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001C
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_10
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0004
    LDI R1,0
    STXI [RP3+2],R0
L_383:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x001A
    CMP16 RP0,RP1
    BLT +3
    JMP L_385
    LDI16 RP0,0x0009
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0009
    LDI R1,0
    PUSH16 RP0
    CALL c_707574
    ADJSP +6
    LDI16 RP0,0x0014
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0009
    LDI R1,0
    PUSH16 RP0
    CALL c_707574
    ADJSP +6
L_386:
L_384:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_383
L_385:
L_382:
    LDI16 RP0,0x000A
    LDI R1,0
    STXI [RP3+2],R0
L_388:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BLT +3
    JMP L_390
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0019
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0009
    LDI R1,0
    PUSH16 RP0
    CALL c_707574
    ADJSP +6
L_389:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_388
L_390:
L_387:
    CALL c_687564
    CALL c_737061776E
    CALL c_72656E646572
    LDI16 RP0,0xF100
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_374:
    LDI16 RP0,0
L_372:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_7469746C65:
; C blocktris.c:70  void title(void) { blank(); text_at(14,5,"BLOCK TRIS"); text_at(9,9,"AHN 8 CHIPTUNE EDITION"); text_at(8,21,"PRESS ENTER
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_392:
    CALL c_626C616E6B
    LDI16 RP0,0x000E
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_11
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0009
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0009
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_12
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0008
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0015
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_13
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0018
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_14
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_7374617465+0],R0
    LDI16 RP0,0xF100
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_393:
    LDI16 RP0,0
L_391:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_73706163655F6576656E74:
; C blocktris.c:72  uint8_t space_event(void) { uint16_t k; uint8_t i,event;  event=0; for(i=0;i<8;++i) { k=ahn8_key(); if(k==65535) break; 
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_395:
L_397:
L_398:
L_399:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
L_401:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT +3
    JMP L_403
    CALL c_61686E385F6B6579
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BEQ +3
    JMP L_405
    JMP L_403
L_405:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x00F0
    CMP16 RP0,RP1
    BEQ +3
    JMP L_407
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6272+0],R0
    JMP L_408
L_407:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x00E0
    CMP16 RP0,RP1
    BEQ +3
    JMP L_409
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_657874+0],R0
    JMP L_410
L_409:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0029
    CMP16 RP0,RP1
    BEQ +3
    JMP L_414
    LD R0,[c_657874]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_415
L_414:
    LDI16 RP0,0
L_415:
    OR R0,R1
    BNE +3
    JMP L_412
    LD R0,[c_6272]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_417
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_68656C64+0],R0
    JMP L_418
L_417:
    LD R0,[c_68656C64]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_419
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_68656C64+0],R0
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+3],R0
L_421:
L_419:
L_418:
L_416:
L_412:
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6272+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_657874+0],R0
L_411:
L_410:
L_408:
L_404:
L_402:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_401
L_403:
L_400:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    JMP L_394
L_396:
    LDI16 RP0,0
L_394:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6D61696E:
; C blocktris.c:73  int main(void) { uint16_t i; uint8_t pad,edge,space,interval,anim; VCTRL=0; (*(volatile uint8_t *)0xF107)=1; (*(volatile
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_423:
L_425:
L_426:
L_427:
L_428:
L_429:
L_430:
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
L_432:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BLO +3
    JMP L_434
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_433:
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
    JMP L_432
L_434:
L_431:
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
L_436:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BLO +3
    JMP L_438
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
L_437:
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
    JMP L_436
L_438:
L_435:
    LDI16 RP0,0xF200
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF201
    PUSH16 RP0
    LDI16 RP0,0x00B4
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x006E
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0064
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0010
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0055
    LDI R1,0
    PUSH16 RP0
    CALL c_766F696365
    ADJSP +10
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0064
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x00A0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0073
    LDI R1,0
    PUSH16 RP0
    CALL c_766F696365
    ADJSP +10
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x003C
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x00CD
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0030
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0046
    LDI R1,0
    PUSH16 RP0
    CALL c_766F696365
    ADJSP +10
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0096
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0080
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0040
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0091
    LDI R1,0
    PUSH16 RP0
    CALL c_766F696365
    ADJSP +10
    CALL c_7469746C65
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+6],R0
L_440:
    LDI16 RP0,0x0001
    OR R0,R1
    BNE +3
    JMP L_442
L_445:
    LDI16 RP0,0xF101
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0001
    AND R0,R2
    AND R1,R3
    OR R0,R1
    BNE +3
    JMP L_447
L_448:
L_446:
    JMP L_445
L_447:
L_444:
L_450:
    LDI16 RP0,0xF101
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0001
    AND R0,R2
    AND R1,R3
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_452
L_453:
L_451:
    JMP L_450
L_452:
L_449:
    CALL c_6D75736963
    CALL c_73706163655F6576656E74
    LDI R1,0
    STXI [RP3+4],R0
    LDI16 RP0,0xF410
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
    LDXI R0,[RP3+2]
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_70726576696F7573]
    LDI R1,0
    NOT R0
    NOT R1
    MOV16 RP1,RP0
    POP16 RP0
    AND R0,R2
    AND R1,R3
    LDI R1,0
    LDI R1,0
    STXI [RP3+3],R0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    ST [c_70726576696F7573+0],R0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0004
    AND R0,R2
    AND R1,R3
    OR R0,R1
    BNE +3
    JMP L_454
    CALL c_73696C656E6365
    LDI16 RP0,0xF200
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0000
    JMP L_422
L_456:
L_454:
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BEQ +3
    JMP L_457
    LDXI R0,[RP3+6]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+6],R0
    CALL c_72616E646F6D5F62797465
    LDXI R0,[RP3+6]
    LDI R1,0
    LDI16 RP1,0x0007
    AND R0,R2
    AND R1,R3
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_460
    LDI16 RP0,0x000A
    PUSH16 RP0
    LDXI R0,[RP3+6]
    LDI R1,0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    LDI16 RP1,0x000F
    AND R0,R2
    AND R1,R3
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000F
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDXI R0,[RP3+6]
    LDI R1,0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    LDI16 RP1,0x0007
    CALL __sdiv
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_707574
    ADJSP +6
    LDI16 RP0,0x000A
    PUSH16 RP0
    LDXI R0,[RP3+6]
    LDI R1,0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    LDI16 RP1,0x000F
    ADD16 RP0,RP1
    LDI16 RP1,0x000F
    AND R0,R2
    AND R1,R3
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000F
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_707574
    ADJSP +6
L_462:
L_460:
L_459:
L_457:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0008
    AND R0,R2
    AND R1,R3
    OR R0,R1
    BNE +3
    JMP L_463
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BEQ +3
    JMP L_466
    LDI16 RP0,0x0003
    LDI R1,0
    ST [c_7374617465+0],R0
    CALL c_73696C656E6365
    LDI16 RP0,0x0017
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_15
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_468:
    JMP L_467
L_466:
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BEQ +3
    JMP L_469
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_7374617465+0],R0
    LDI16 RP0,0x0017
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_16
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_471:
    JMP L_470
L_469:
    CALL c_73746172745F67616D65
L_470:
L_467:
    JMP L_441
L_465:
L_463:
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE +3
    JMP L_472
    JMP L_441
L_472:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0011
    AND R0,R2
    AND R1,R3
    OR R0,R1
    BNE +3
    JMP L_474
    CALL c_726F74617465
L_474:
    LD R0,[c_726570656174]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_476
    LD R0,[c_726570656174]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [c_726570656174+0],R0
L_476:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x00C0
    AND R0,R2
    AND R1,R3
    OR R0,R1
    BNE +3
    JMP L_480
    LD R0,[c_726570656174]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ +3
    JMP L_482
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x00C0
    AND R0,R2
    AND R1,R3
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_483
L_482:
    LDI16 RP0,1
L_483:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_481
L_480:
    LDI16 RP0,0
L_481:
    OR R0,R1
    BNE +3
    JMP L_478
    LDI16 RP0,0x0005
    LDI R1,0
    ST [c_726570656174+0],R0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0040
    AND R0,R2
    AND R1,R3
    OR R0,R1
    BNE +3
    JMP L_487
    LD16 RP0,[c_7078]
    DEC16 RP0
    PUSH16 RP0
    LD16 RP0,[c_7079]
    PUSH16 RP0
    LD R0,[c_726F74]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66697473
    ADJSP +6
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_488
L_487:
    LDI16 RP0,0
L_488:
    OR R0,R1
    BNE +3
    JMP L_485
    LD16 RP0,[c_7078]
    DEC16 RP0
    ST16 [c_7078+0],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_656666656374
    ADJSP +2
L_489:
    JMP L_486
L_485:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0080
    AND R0,R2
    AND R1,R3
    OR R0,R1
    BNE +3
    JMP L_492
    LD16 RP0,[c_7078]
    INC16 RP0
    PUSH16 RP0
    LD16 RP0,[c_7079]
    PUSH16 RP0
    LD R0,[c_726F74]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66697473
    ADJSP +6
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_493
L_492:
    LDI16 RP0,0
L_493:
    OR R0,R1
    BNE +3
    JMP L_490
    LD16 RP0,[c_7078]
    INC16 RP0
    ST16 [c_7078+0],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_656666656374
    ADJSP +2
L_494:
L_490:
L_486:
L_484:
L_478:
    LDXI R0,[RP3+4]
    LDI R1,0
    OR R0,R1
    BEQ +3
    JMP L_497
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0002
    AND R0,R2
    AND R1,R3
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_498
L_497:
    LDI16 RP0,1
L_498:
    OR R0,R1
    BNE +3
    JMP L_495
L_501:
    LD16 RP0,[c_7078]
    PUSH16 RP0
    LD16 RP0,[c_7079]
    INC16 RP0
    PUSH16 RP0
    LD R0,[c_726F74]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66697473
    ADJSP +6
    OR R0,R1
    BNE +3
    JMP L_503
    LD16 RP0,[c_7079]
    INC16 RP0
    ST16 [c_7079+0],RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    CALL c_6164645F73636F7265
    ADJSP +2
L_504:
L_502:
    JMP L_501
L_503:
L_500:
    CALL c_6C6F636B
L_499:
    JMP L_496
L_495:
    LDI16 RP0,0x0030
    PUSH16 RP0
    LD R0,[c_6C6576656C]
    LDI R1,0
    DEC16 RP0
    ADD16 RP0,RP0
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    LDI R1,0
    LDI R1,0
    STXI [RP3+5],R0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0020
    AND R0,R2
    AND R1,R3
    OR R0,R1
    BNE +3
    JMP L_506
    LDI16 RP0,0x0003
    LDI R1,0
    STXI [RP3+5],R0
L_506:
    LD R0,[c_636C6F636B]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    ST [c_636C6F636B+0],R0
    LDXI R2,[RP3+5]
    LDI R3,0
    CMP16 RP0,RP1
    BGE +3
    JMP L_508
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_636C6F636B+0],R0
    CALL c_646F776E
L_510:
L_508:
L_505:
L_496:
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BEQ +3
    JMP L_511
    CALL c_72656E646572
L_511:
L_443:
L_441:
    JMP L_440
L_442:
L_439:
    LDI16 RP0,0x0000
    JMP L_422
L_424:
    LDI16 RP0,0
L_422:
    LDI16 RP1,16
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
    .byte 71,65,77,69,32,79,86,69,82,0
str_1:
    .byte 69,78,84,69,82,32,84,79,32,82,69,84,82,89,0
str_2:
    .byte 71,65,77,69,32,79,86,69,82,0
str_3:
    .byte 66,76,79,67,75,32,84,82,73,83,0
str_4:
    .byte 83,67,79,82,69,0
str_5:
    .byte 76,73,78,69,83,0
str_6:
    .byte 76,69,86,69,76,0
str_7:
    .byte 66,69,83,84,0
str_8:
    .byte 78,69,88,84,0
str_9:
    .byte 65,82,82,79,87,83,32,77,79,86,69,32,32,85,80,32
    .byte 82,79,84,65,84,69,0
str_10:
    .byte 83,80,65,67,69,32,68,82,79,80,32,32,83,84,65,82
    .byte 84,32,80,65,85,83,69,0
str_11:
    .byte 66,76,79,67,75,32,84,82,73,83,0
str_12:
    .byte 65,72,78,32,56,32,67,72,73,80,84,85,78,69,32,69
    .byte 68,73,84,73,79,78,0
str_13:
    .byte 80,82,69,83,83,32,69,78,84,69,82,32,84,79,32,83
    .byte 84,65,82,84,0
str_14:
    .byte 84,65,66,32,84,79,32,69,88,73,84,0
str_15:
    .byte 80,65,85,83,69,68,0
str_16:
    .byte 32,32,32,32,32,32,0
init_0:
    .byte 240,0,68,68,0,15,34,34,102,0,102,0,102,0,102,0
    .byte 114,0,98,2,112,2,50,2,54,0,98,4,96,3,49,2
    .byte 99,0,100,2,48,6,50,1,113,0,38,2,112,4,34,3
    .byte 116,0,34,6,112,1,35,2
init_1:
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
init_2:
    .byte 0,0,0,77,89,0,157,94,0,61,100,0,51,106,0,131
    .byte 112,0,52,119,0,75,126,0,205,133,0,194,141,0,48,150
    .byte 0,30,159,0,148,168,0,154,178,0,57,189,0,122,200,0
    .byte 101,212,0,7,225,0,104,238,0,149,252,0,154,11,1,132
    .byte 27,1,96,44,1,60,62,1,40,81,1,53,101,1,114,122
    .byte 1,243,144,1,203,168,1,13,194,1,208,220,1,42,249,1
    .byte 52,23,2,8,55,2,191,88,2,120,124,2,81,162,2,106
    .byte 202,2,229,244,2,231,33,3,150,81,3,26,132,3,160,185
    .byte 3,85,242,3,105,46,4,15,110,4,126,177,4,240,248,4
    .byte 161,68,5,211,148,5
init_3:
    .byte 27,0,34,30,34,0,39,34,30,34,27,0,22,27,34,0
    .byte 30,28,27,0,23,27,30,0,35,30,28,27,23,0,18,0
    .byte 30,0,37,34,37,0,42,37,34,37,30,0,25,30,37,0
    .byte 32,30,29,0,25,29,32,0,37,32,30,29,25,0,20,0
    .byte 27,0,34,30,34,0,39,34,30,34,27,0,22,27,34,0
    .byte 39,37,35,0,32,35,39,0,44,39,37,35,32,0,27,0
    .byte 22,0,29,26,29,0,34,29,26,29,22,0,17,22,29,0
    .byte 34,32,30,0,27,30,34,0,39,34,32,30,27,0,22,0
init_4:
    .byte 15,0,15,0,27,0,15,0,22,0,15,0,27,0,22,0
    .byte 11,0,11,0,23,0,11,0,18,0,11,0,23,0,18,0
    .byte 18,0,18,0,30,0,18,0,25,0,18,0,30,0,25,0
    .byte 13,0,13,0,25,0,13,0,20,0,13,0,25,0,20,0
    .byte 15,0,15,0,27,0,15,0,22,0,15,0,27,0,22,0
    .byte 20,0,20,0,32,0,20,0,27,0,20,0,32,0,27,0
    .byte 10,0,10,0,22,0,10,0,17,0,10,0,22,0,17,0
    .byte 15,0,15,0,27,0,15,0,22,0,15,0,27,0,22,0
init_5:
    .byte 27,30,34,39,27,30,34,39,27,30,34,39,27,30,34,39
    .byte 23,27,30,35,23,27,30,35,23,27,30,35,23,27,30,35
    .byte 30,34,37,42,30,34,37,42,30,34,37,42,30,34,37,42
    .byte 25,29,32,37,25,29,32,37,25,29,32,37,25,29,32,37
    .byte 27,30,34,39,27,30,34,39,27,30,34,39,27,30,34,39
    .byte 32,35,39,44,32,35,39,44,32,35,39,44,32,35,39,44
    .byte 22,26,29,34,22,26,29,34,22,26,29,34,22,26,29,34
    .byte 27,30,34,39,27,30,34,39,27,30,34,39,27,30,34,39
init_6:
    .byte 0,0,18,1,255,5,255,14,207,8,95,2,63,15,159,4
    .byte 240,15,255,15,68,4,119,7,170,10,204,12,238,14,255,15
