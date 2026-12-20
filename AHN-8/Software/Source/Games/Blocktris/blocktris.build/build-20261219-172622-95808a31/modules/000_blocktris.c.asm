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
.global c_67616D655F6F766572
.global c_656E645F6D75736963
.global c_6D75736963
.global c_72616E646F6D5F62797465
.global c_74616B65
.global c_73686170655F62617365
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
.global c_73686170655F78
.global c_73686170655F79
.global c_666F6E745F726F7773
.global c_7468656D655F7069746368
.global c_6C656164
.global c_62617373
.global c_617270
.global c_626F617264
.global c_626167
.global c_726F775F636F756E74
.global c_726F775F62617365
.global c_6F6C645F78
.global c_6F6C645F79
.global c_6F6C645F76616C6964
.global c_64697274795F626F617264
.global c_6368616E676564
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
.global c_656E645F73746570
.global c_656E645F636C6F636B
.global c_656E645F6C656164
.global c_656E645F62617373
.global c_656E645F617270
.global c_6272
.global c_657874
.global c_68656C64
.section .bss
c_73686170655F78:
.space 112
c_73686170655F79:
.space 112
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
c_626167:
.space 7
c_726F775F636F756E74:
.space 20
c_726F775F62617365:
.space 20
c_6F6C645F78:
.space 4
c_6F6C645F79:
.space 4
c_6F6C645F76616C6964:
.space 1
c_64697274795F626F617264:
.space 1
c_6368616E676564:
.space 1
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
c_656E645F73746570:
.space 1
c_656E645F636C6F636B:
.space 1
c_656E645F6C656164:
.space 24
c_656E645F62617373:
.space 24
c_656E645F617270:
.space 24
c_6272:
.space 1
c_657874:
.space 1
c_68656C64:
.space 1
.section .text
__module_init:
; C blocktris.c:9  uint8_t shape_x[112]={0,1,2,3,2,2,2,2,0,1,2,3,1,1,1,1,1,2,1,2,1,2,1,2,1,2,1,2,1,2,1,2,1,0,1,2,1,1,2,1,0,1,2,1,1,0,1,1,1,
    LDI16 RP0,c_73686170655F78
    LDI16 RP1,init_0
    LDI16 RP2,112
    PUSH16 RP3
L_1:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_1
    POP16 RP3
; C blocktris.c:10  uint8_t shape_y[112]={1,1,1,1,0,1,2,3,2,2,2,2,0,1,2,3,0,0,1,1,0,0,1,1,0,0,1,1,0,0,1,1,0,1,1,1,0,1,1,2,1,1,1,2,0,1,1,2,0,
    LDI16 RP0,c_73686170655F79
    LDI16 RP1,init_1
    LDI16 RP2,112
    PUSH16 RP3
L_2:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_2
    POP16 RP3
; C blocktris.c:11  uint8_t font_rows[252]={
    LDI16 RP0,c_666F6E745F726F7773
    LDI16 RP1,init_2
    LDI16 RP2,252
    PUSH16 RP3
L_3:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_3
    POP16 RP3
; C blocktris.c:29  uint8_t theme_pitch[150]={0,0,0,77,89,0,157,94,0,61,100,0,51,106,0,131,112,0,52,119,0,75,126,0,205,133,0,194,141,0,48,15
    LDI16 RP0,c_7468656D655F7069746368
    LDI16 RP1,init_3
    LDI16 RP2,150
    PUSH16 RP3
L_4:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_4
    POP16 RP3
; C blocktris.c:30  uint8_t lead[128]={27,0,34,30,34,0,39,34,30,34,27,0,22,27,34,0,30,28,27,0,23,27,30,0,35,30,28,27,23,0,18,0,30,0,37,34,37
    LDI16 RP0,c_6C656164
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
; C blocktris.c:31  uint8_t bass[128]={15,0,15,0,27,0,15,0,22,0,15,0,27,0,22,0,11,0,11,0,23,0,11,0,18,0,11,0,23,0,18,0,18,0,18,0,30,0,18,0,2
    LDI16 RP0,c_62617373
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
; C blocktris.c:32  uint8_t arp[128]={27,30,34,39,27,30,34,39,27,30,34,39,27,30,34,39,23,27,30,35,23,27,30,35,23,27,30,35,23,27,30,35,30,34,
    LDI16 RP0,c_617270
    LDI16 RP1,init_6
    LDI16 RP2,128
    PUSH16 RP3
L_7:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_7
    POP16 RP3
; C blocktris.c:47  uint8_t kind,rot,next_piece,bag_pos,state,level,clock,repeat,previous,fx,fx_kind,step,mclock,seed=91;
    LDI16 RP0,0x005B
    LDI R1,0
    ST [c_73656564+0],R0
; C blocktris.c:50  uint8_t colors[32]={0,0,18,1,255,5,255,14,207,8,95,2,63,15,159,4,240,15,255,15,68,4,119,7,170,10,204,12,238,14,255,15};
    LDI16 RP0,c_636F6C6F7273
    LDI16 RP1,init_7
    LDI16 RP2,32
    PUSH16 RP3
L_8:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_8
    POP16 RP3
; C blocktris.c:58  uint8_t end_lead[24]={39,0,37,0,35,0,34,0,30,0,27,0,29,30,29,26,22,0,27,27,27,0,0,0};
    LDI16 RP0,c_656E645F6C656164
    LDI16 RP1,init_8
    LDI16 RP2,24
    PUSH16 RP3
L_9:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_9
    POP16 RP3
; C blocktris.c:59  uint8_t end_bass[24]={15,0,15,0,11,0,11,0,13,0,13,0,10,0,10,0,10,0,15,15,15,0,0,0};
    LDI16 RP0,c_656E645F62617373
    LDI16 RP1,init_9
    LDI16 RP2,24
    PUSH16 RP3
L_10:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_10
    POP16 RP3
; C blocktris.c:60  uint8_t end_arp[24]={27,30,34,39,23,27,30,35,25,29,32,37,22,26,29,34,22,26,27,30,34,0,0,0};
    LDI16 RP0,c_656E645F617270
    LDI16 RP1,init_10
    LDI16 RP2,24
    PUSH16 RP3
L_11:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_11
    POP16 RP3
    RET

c_61646472657373:
; C blocktris.c:33  void address(uint16_t a) { (*(volatile uint8_t *)0xF104)=(uint8_t)a; (*(volatile uint8_t *)0xF105)=(uint8_t)(a>>8); }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_13:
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
L_14:
    LDI16 RP0,0
L_12:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_74696C65:
; C blocktris.c:34  void tile(uint8_t t) { VD=t; VD=0; }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_16:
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
L_17:
    LDI16 RP0,0
L_15:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_676C797068:
; C blocktris.c:35  uint8_t glyph(uint8_t c) { if(c>='A' && c<='Z') return (uint8_t)(32+c-'A'); if(c>='0' && c<='9') return (uint8_t)(58+c-'
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_19:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0041
    CMP16 RP0,RP1
    BLT L_23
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
    JR L_24
L_23:
    LDI16 RP0,0
L_24:
    OR R0,R1
    BEQ L_21
; relaxed conditional jump
    LDI16 RP0,0x0020
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x0041
    SUB16 RP0,RP1
    LDI R1,0
    LDI R1,0
    JR L_18
L_21:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0030
    CMP16 RP0,RP1
    BLT L_27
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
    JR L_28
L_27:
    LDI16 RP0,0
L_28:
    OR R0,R1
    BEQ L_25
; relaxed conditional jump
    LDI16 RP0,0x003A
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x0030
    SUB16 RP0,RP1
    LDI R1,0
    LDI R1,0
    JR L_18
L_25:
    LDI16 RP0,0x0000
    LDI R1,0
    JR L_18
L_20:
    LDI16 RP0,0
L_18:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_746578745F6174:
; C blocktris.c:36  void text_at(uint8_t x,uint8_t y,const char *s) { address((uint16_t)(MAP+((uint16_t)y<<7)+((uint16_t)x<<1))); while(*s) 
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
L_30:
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
    JR L_36
L_33:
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
L_37:
L_34:
L_36:
    LDXI16 RP0,[RP3+2]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE L_33
; relaxed conditional jump
L_35:
L_32:
L_31:
    LDI16 RP0,0
L_29:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_766F696365:
; C blocktris.c:37  void voice(uint8_t v,uint8_t volume,uint8_t pan,uint8_t ratio,uint8_t index) {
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
L_39:
; C blocktris.c:38  AVOICE=v; (*(volatile uint8_t *)0xF214)=0; (*(volatile uint8_t *)0xF215)=volume; (*(volatile uint8_t *)0xF216)=pan;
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
; C blocktris.c:39  (*(volatile uint8_t *)0xF217)=ratio; (*(volatile uint8_t *)0xF218)=index; (*(volatile uint8_t *)0xF219)=160;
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
; C blocktris.c:40  (*(volatile uint8_t *)0xF21A)=0; (*(volatile uint8_t *)0xF21B)=12; (*(volatile uint8_t *)0xF21C)=30; (*(volatile uint8_t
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
; C blocktris.c:41  (*(volatile uint8_t *)0xF21E)=255; (*(volatile uint8_t *)0xF21F)=1; (*(volatile uint8_t *)0xF220)=18; (*(volatile uint8_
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
L_40:
    LDI16 RP0,0
L_38:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6B696C6C5F766F696365:
; C blocktris.c:43  void kill_voice(uint8_t v) { AVOICE=v; (*(volatile uint8_t *)0xF213)=8; }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_42:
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
L_43:
    LDI16 RP0,0
L_41:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_7468656D655F6E6F7465:
; C blocktris.c:44  void theme_note(uint8_t v,uint8_t n) { uint16_t a; if(!n) { kill_voice(v); return; } a=(uint16_t)n*3; AVOICE=v; (*(volat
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
L_45:
L_47:
    LDXI R0,[RP3+1]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_48
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6B696C6C5F766F696365
    ADJSP +2
    LDI16 RP0,0
    JMP L_44
L_50:
L_48:
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP1,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP1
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
L_46:
    LDI16 RP0,0
L_44:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_707574:
; C blocktris.c:51  void put(uint8_t x,uint8_t y,uint8_t t) { address((uint16_t)(MAP+((uint16_t)y<<7)+((uint16_t)x<<1))); tile(t); }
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
L_52:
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
L_53:
    LDI16 RP0,0
L_51:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_626C616E6B:
; C blocktris.c:52  void blank(void) { uint16_t i; VCTRL=0; address(MAP); for(i=0;i<1920;++i) tile(0); }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_55:
L_57:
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
    JR L_62
L_59:
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C65
    ADJSP +2
L_60:
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
L_62:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0780
    CMP16 RP0,RP1
    BLO L_59
; relaxed conditional jump
L_61:
L_58:
L_56:
    LDI16 RP0,0
L_54:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_617274:
; C blocktris.c:53  void art(void) { uint8_t t,x,y,k,bits,a,b; uint16_t i; address(0x9600); for(t=0;t<10;++t) for(y=0;y<8;++y) for(x=0;x<4;+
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
    JMP L_78
L_75:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_83
L_80:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
    JMP L_88
L_85:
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
    JMP L_90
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
    BNE L_93
; relaxed conditional jump
    LDI16 RP0,0x000F
    LDI R1,0
    STXI [RP3+5],R0
    LDI16 RP0,0x000F
    LDI R1,0
    STXI [RP3+6],R0
L_95:
    JR L_94
L_93:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BNE L_96
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+5],R0
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+6],R0
L_98:
    JR L_97
L_96:
    LDXI R0,[RP3+1]
    LDI R1,0
    OR R0,R1
    BNE L_100
; relaxed conditional jump
    LDI16 RP0,0x000F
    LDI R1,0
    STXI [RP3+5],R0
L_100:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_102
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+6],R0
L_102:
L_99:
L_97:
L_94:
L_92:
L_90:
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
L_89:
L_86:
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
L_88:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BGE +3
    JMP L_85
L_87:
L_84:
L_81:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_83:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE +3
    JMP L_80
L_82:
L_79:
L_76:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_78:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BGE +3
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
    JMP L_108
L_105:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_113
L_110:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BGE L_115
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
L_115:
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
    JMP L_121
L_118:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+5],R0
    LDXI R0,[RP3+4]
    LDI R1,0
    ANDI R0,128
    LDI R1,0
    OR R0,R1
    BEQ L_123
; relaxed conditional jump
    LDI16 RP0,0x00F0
    LDI R1,0
    STXI [RP3+5],R0
L_123:
    LDXI R0,[RP3+4]
    LDI R1,0
    ANDI R0,64
    LDI R1,0
    OR R0,R1
    BEQ L_125
; relaxed conditional jump
    LDXI R0,[RP3+5]
    LDI R1,0
    ORI R0,15
    LDI R1,0
    STXI [RP3+5],R0
L_125:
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
L_122:
L_119:
    LDXI R0,[RP3+3]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+3],R0
L_121:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BGE +3
    JMP L_118
L_120:
L_117:
L_114:
L_111:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_113:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE +3
    JMP L_110
L_112:
L_109:
L_106:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_108:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0024
    CMP16 RP0,RP1
    BGE +3
    JMP L_105
L_107:
L_104:
L_65:
    LDI16 RP0,0
L_63:
    LDI16 RP1,9
    ADD16 RP3,RP1
    RET

c_6E756D626572:
; C blocktris.c:54  void number(uint8_t x,uint8_t y,uint16_t n) { uint8_t i; for(i=0;i<5;++i) { put((uint8_t)(x+4-i),y,(uint8_t)(58+n%10)); 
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
L_128:
L_130:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
    JR L_135
L_132:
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
L_136:
L_133:
    LDXI R0,[RP3+4]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
L_135:
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BLT L_132
; relaxed conditional jump
L_134:
L_131:
L_129:
    LDI16 RP0,0
L_127:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_73696C656E6365:
; C blocktris.c:55  void silence(void) { uint8_t i; for(i=0;i<8;++i) kill_voice(i); fx=0; }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_138:
L_140:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JR L_145
L_142:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6B696C6C5F766F696365
    ADJSP +2
L_143:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_145:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT L_142
; relaxed conditional jump
L_144:
L_141:
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6678+0],R0
L_139:
    LDI16 RP0,0
L_137:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_656666656374:
; C blocktris.c:56  void effect(uint8_t k) { fx_kind=k; fx=5; kill_voice(3); theme_note(3,(uint8_t)(k==3?43:k==2?25:k==1?35:18)); }
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_147:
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
    BNE L_149
; relaxed conditional jump
    LDI16 RP0,0x002B
    JR L_150
L_149:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_151
; relaxed conditional jump
    LDI16 RP0,0x0019
    JR L_152
L_151:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_153
; relaxed conditional jump
    LDI16 RP0,0x0023
    JR L_154
L_153:
    LDI16 RP0,0x0012
L_154:
L_152:
L_150:
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_7468656D655F6E6F7465
    ADJSP +4
L_148:
    LDI16 RP0,0
L_146:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_67616D655F6F766572:
; C blocktris.c:61  void game_over(void) { state=2; silence(); end_step=0; end_clock=0; text_at(23,27,"GAME OVER"); text_at(5,28,"ENTER TO R
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_156:
    LDI16 RP0,0x0002
    LDI R1,0
    ST [c_7374617465+0],R0
    CALL c_73696C656E6365
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_656E645F73746570+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_656E645F636C6F636B+0],R0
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
L_157:
    LDI16 RP0,0
L_155:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_656E645F6D75736963:
; C blocktris.c:62  void end_music(void) { if(end_step>=24) return; if(end_clock) { --end_clock; return; } end_clock=8; theme_note(0,end_lea
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_159:
    LD R0,[c_656E645F73746570]
    LDI R1,0
    LDI16 RP1,0x0018
    CMP16 RP0,RP1
    BLT L_161
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_158
L_161:
    LD R0,[c_656E645F636C6F636B]
    LDI R1,0
    OR R0,R1
    BEQ L_163
; relaxed conditional jump
    LD R0,[c_656E645F636C6F636B]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [c_656E645F636C6F636B+0],R0
    LDI16 RP0,0
    JMP L_158
L_165:
L_163:
    LDI16 RP0,0x0008
    LDI R1,0
    ST [c_656E645F636C6F636B+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_656E645F6C656164
    LD R2,[c_656E645F73746570]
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
    LDI16 RP0,c_656E645F62617373
    LD R2,[c_656E645F73746570]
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
    LDI16 RP0,c_656E645F617270
    LD R2,[c_656E645F73746570]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_7468656D655F6E6F7465
    ADJSP +4
    LD R0,[c_656E645F73746570]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    ST [c_656E645F73746570+0],R0
    LD R0,[c_656E645F73746570]
    LDI R1,0
    LDI16 RP1,0x0018
    CMP16 RP0,RP1
    BNE L_166
; relaxed conditional jump
    CALL c_73696C656E6365
L_166:
L_160:
    LDI16 RP0,0
L_158:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_6D75736963:
; C blocktris.c:63  void music(void) { if(fx) { --fx; if(!fx) kill_voice(3); else if(fx_kind==3) theme_note(3,(uint8_t)(43-fx)); } if(state=
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_169:
    LD R0,[c_6678]
    LDI R1,0
    OR R0,R1
    BEQ L_171
; relaxed conditional jump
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
    BEQ L_174
; relaxed conditional jump
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    CALL c_6B696C6C5F766F696365
    ADJSP +2
    JR L_175
L_174:
    LD R0,[c_66785F6B696E64]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_176
; relaxed conditional jump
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
L_176:
L_175:
L_173:
L_171:
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_178
; relaxed conditional jump
    CALL c_656E645F6D75736963
    LDI16 RP0,0
    JMP L_168
L_180:
L_178:
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_181
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_168
L_181:
    LD R0,[c_6D636C6F636B]
    LDI R1,0
    OR R0,R1
    BEQ L_183
; relaxed conditional jump
    LD R0,[c_6D636C6F636B]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [c_6D636C6F636B+0],R0
    LDI16 RP0,0
    JMP L_168
L_185:
L_183:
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
    ANDI R0,127
    LDI R1,0
    LDI R1,0
    LDI R1,0
    ST [c_73746570+0],R0
L_170:
    LDI16 RP0,0
L_168:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_72616E646F6D5F62797465:
; C blocktris.c:64  uint8_t random_byte(void) { seed=(uint8_t)((seed>>1)^((seed&1)?184:0)); return seed; }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_187:
    LD R0,[c_73656564]
    LDI R1,0
    SAR R1
    RCR R0
    PUSH16 RP0
    LD R0,[c_73656564]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    OR R0,R1
    BEQ L_189
; relaxed conditional jump
    LDI16 RP0,0x00B8
    JR L_190
L_189:
    LDI16 RP0,0x0000
L_190:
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
    JR L_186
L_188:
    LDI16 RP0,0
L_186:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_74616B65:
; C blocktris.c:65  uint8_t take(void) { uint8_t i,j,t; if(bag_pos>=7) { for(i=0;i<7;++i) bag[i]=i; for(i=6;i>0;--i) { j=(uint8_t)(random_by
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_192:
L_194:
L_195:
L_196:
    LD R0,[c_6261675F706F73]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BGE +3
    JMP L_197
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JR L_204
L_201:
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
L_202:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_204:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BLT L_201
; relaxed conditional jump
L_203:
L_200:
    LDI16 RP0,0x0006
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_209
L_206:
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
L_210:
L_207:
    LDXI R0,[RP3+0]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_209:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLE +3
    JMP L_206
L_208:
L_205:
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6261675F706F73+0],R0
L_199:
L_197:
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
    JR L_191
L_193:
    LDI16 RP0,0
L_191:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_73686170655F62617365:
; C blocktris.c:66  uint8_t shape_base(uint8_t k,uint8_t r) { return (uint8_t)((k<<4)+(r<<2)); }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+1],R0
L_212:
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
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    LDI R1,0
    JR L_211
L_213:
    LDI16 RP0,0
L_211:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_66697473:
; C blocktris.c:67  uint8_t fits(int x,int y,uint8_t r) { uint8_t i,j; int xx,yy; j=shape_base(kind,r); for(i=0;i<4;++i) { xx=x+shape_x[j]; 
    LDI16 RP1,11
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
L_215:
L_217:
L_218:
L_219:
L_220:
    LD R0,[c_6B696E64]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_73686170655F62617365
    ADJSP +4
    LDI R1,0
    STXI [RP3+6],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+5],R0
    JMP L_225
L_222:
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,c_73686170655F78
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+7],RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,c_73686170655F79
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+9],RP0
    LDXI R0,[RP3+6]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+6],R0
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLT L_231
; relaxed conditional jump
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
    JR L_232
L_231:
    LDI16 RP0,1
L_232:
    OR R0,R1
    BNE L_229
; relaxed conditional jump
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
    JR L_230
L_229:
    LDI16 RP0,1
L_230:
    OR R0,R1
    BEQ L_227
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_214
L_227:
    LDXI16 RP0,[RP3+9]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLT L_235
; relaxed conditional jump
    LDI16 RP0,c_626F617264
    PUSH16 RP0
    LDI16 RP0,c_726F775F62617365
    LDXI16 RP1,[RP3+9]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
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
    JR L_236
L_235:
    LDI16 RP0,0
L_236:
    OR R0,R1
    BEQ L_233
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JR L_214
L_233:
L_226:
L_223:
    LDXI R0,[RP3+5]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+5],R0
L_225:
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BGE +3
    JMP L_222
L_224:
L_221:
    LDI16 RP0,0x0001
    LDI R1,0
    JR L_214
L_216:
    LDI16 RP0,0
L_214:
    LDI16 RP1,11
    ADD16 RP3,RP1
    RET

c_687564:
; C blocktris.c:68  void hud(void) { number(23,5,score); number(23,9,lines); number(23,13,level); number(23,17,best); }
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_238:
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
L_239:
    LDI16 RP0,0
L_237:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_70726576696577:
; C blocktris.c:69  void preview(void) { uint8_t a,b,j; for(b=0;b<4;++b) { address((uint16_t)(MAP+((uint16_t)(22+b)<<7)+50)); for(a=0;a<4;++
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_241:
L_243:
L_244:
L_245:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
    JMP L_250
L_247:
    LDI16 RP0,0xD600
    PUSH16 RP0
    LDI16 RP0,0x0016
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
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
    LDI16 RP1,0x0032
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JR L_256
L_253:
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C65
    ADJSP +2
L_254:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_256:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLT L_253
; relaxed conditional jump
L_255:
L_252:
L_251:
L_248:
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
L_250:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BGE +3
    JMP L_247
L_249:
L_246:
    LD R0,[c_6E6578745F7069656365]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_73686170655F62617365
    ADJSP +4
    LDI R1,0
    STXI [RP3+2],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JR L_261
L_258:
    LDI16 RP0,0x0019
    PUSH16 RP0
    LDI16 RP0,c_73686170655F78
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0016
    PUSH16 RP0
    LDI16 RP0,c_73686170655F79
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_6E6578745F7069656365]
    LDI R1,0
    INC16 RP0
    INC16 RP0
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_707574
    ADJSP +6
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_262:
L_259:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_261:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BGE +3
    JMP L_258
L_260:
L_257:
L_242:
    LDI16 RP0,0
L_240:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_72656E646572:
; C blocktris.c:70  void render(void) { uint8_t i,j,x,y; int xx,yy; if(dirty_board) { for(y=0;y<20;++y) { address((uint16_t)(MAP+((uint16_t)
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_264:
L_266:
L_267:
L_268:
L_269:
L_270:
L_271:
    LD R0,[c_64697274795F626F617264]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_272
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
    JMP L_279
L_276:
    LDI16 RP0,0xD600
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP0,RP1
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
    LDI16 RP1,0x0014
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
    LDI16 RP0,c_726F775F62617365
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+1],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JR L_285
L_282:
    LDI16 RP0,c_626F617264
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C65
    ADJSP +2
L_283:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_285:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BLT L_282
; relaxed conditional jump
L_284:
L_281:
L_280:
L_277:
    LDXI R0,[RP3+3]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+3],R0
L_279:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BGE +3
    JMP L_276
L_278:
L_275:
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_64697274795F626F617264+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6F6C645F76616C6964+0],R0
L_274:
L_272:
    LD R0,[c_6F6C645F76616C6964]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_286
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_293
L_290:
    LDI16 RP0,c_6F6C645F78
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
    LDI16 RP0,c_6F6C645F79
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+3],R0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BGE L_295
; relaxed conditional jump
    LDI16 RP0,0x000A
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_626F617264
    PUSH16 RP0
    LDI16 RP0,c_726F775F62617365
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_707574
    ADJSP +6
L_295:
L_294:
L_291:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_293:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BGE +3
    JMP L_290
L_292:
L_289:
L_288:
L_286:
    LD R0,[c_6B696E64]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_726F74]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_73686170655F62617365
    ADJSP +4
    LDI R1,0
    STXI [RP3+1],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_301
L_298:
    LD16 RP0,[c_7078]
    PUSH16 RP0
    LDI16 RP0,c_73686170655F78
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+4],RP0
    LD16 RP0,[c_7079]
    PUSH16 RP0
    LDI16 RP0,c_73686170655F79
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+6],RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    LDI16 RP0,c_6F6C645F78
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6F6C645F79
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00FF
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLT L_305
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_306
L_305:
    LDI16 RP0,0
L_306:
    OR R0,R1
    BEQ L_303
; relaxed conditional jump
    LDI16 RP0,c_6F6C645F79
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x000A
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_6B696E64]
    LDI R1,0
    INC16 RP0
    INC16 RP0
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_707574
    ADJSP +6
L_307:
L_303:
L_302:
L_299:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_301:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BGE +3
    JMP L_298
L_300:
L_297:
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6F6C645F76616C6964+0],R0
L_265:
    LDI16 RP0,0
L_263:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_737061776E:
; C blocktris.c:71  void spawn(void) { changed=1; kind=next_piece; next_piece=take(); rot=0; px=3; py=0; clock=0; preview(); if(!fits(px,py,
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_309:
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6368616E676564+0],R0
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
    BEQ L_311
; relaxed conditional jump
    CALL c_67616D655F6F766572
L_313:
L_311:
L_310:
    LDI16 RP0,0
L_308:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_6164645F73636F7265:
; C blocktris.c:72  void add_score(uint16_t n) { if(score>65535-n) score=65535; else score+=n; if(score>best) best=score; }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_315:
    LD16 RP0,[c_73636F7265]
    PUSH16 RP0
    LDI16 RP0,0xFFFF
    LDXI16 RP1,[RP3+0]
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLS L_317
; relaxed conditional jump
    LDI16 RP0,0xFFFF
    ST16 [c_73636F7265+0],RP0
    JR L_318
L_317:
    LD16 RP0,[c_73636F7265]
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    ST16 [c_73636F7265+0],RP0
L_318:
    LD16 RP0,[c_73636F7265]
    LD16 RP1,[c_62657374]
    CMP16 RP0,RP1
    BLS L_319
; relaxed conditional jump
    LD16 RP0,[c_73636F7265]
    ST16 [c_62657374+0],RP0
L_319:
L_316:
    LDI16 RP0,0
L_314:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6C6F636B:
; C blocktris.c:73  void lock(void) { uint8_t i,j,x,n; int y,yy,xx; if(old_valid) { for(i=0;i<4;++i) { x=old_x[i]; j=old_y[i]; if(j<20) put(
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_322:
L_324:
L_325:
L_326:
L_327:
L_328:
L_329:
L_330:
    LD R0,[c_6F6C645F76616C6964]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_331
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_338
L_335:
    LDI16 RP0,c_6F6C645F78
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
    LDI16 RP0,c_6F6C645F79
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+1],R0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BGE L_340
; relaxed conditional jump
    LDI16 RP0,0x000A
    LDXI R2,[RP3+2]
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
    LDI16 RP0,c_626F617264
    PUSH16 RP0
    LDI16 RP0,c_726F775F62617365
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_707574
    ADJSP +6
L_340:
L_339:
L_336:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_338:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BGE +3
    JMP L_335
L_337:
L_334:
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6F6C645F76616C6964+0],R0
L_333:
L_331:
    LD R0,[c_6B696E64]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_726F74]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_73686170655F62617365
    ADJSP +4
    LDI R1,0
    STXI [RP3+1],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JR L_346
L_343:
    LD16 RP0,[c_7079]
    PUSH16 RP0
    LDI16 RP0,c_73686170655F79
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_348
; relaxed conditional jump
    CALL c_67616D655F6F766572
    LDI16 RP0,0
    JMP L_321
L_350:
L_348:
L_347:
L_344:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_346:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLT L_343
; relaxed conditional jump
L_345:
L_342:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_355
L_352:
    LD16 RP0,[c_7079]
    PUSH16 RP0
    LDI16 RP0,c_73686170655F79
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+6],RP0
    LD16 RP0,[c_7078]
    PUSH16 RP0
    LDI16 RP0,c_73686170655F78
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+8],RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    LDI16 RP0,c_626F617264
    PUSH16 RP0
    LDI16 RP0,c_726F775F62617365
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDXI16 RP1,[RP3+8]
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
    LDI16 RP0,c_726F775F636F756E74
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX R0,[RP0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x000A
    LDXI16 RP1,[RP3+8]
    ADD16 RP0,RP1
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_6B696E64]
    LDI R1,0
    INC16 RP0
    INC16 RP0
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_707574
    ADJSP +6
L_356:
L_353:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_355:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BGE +3
    JMP L_352
L_354:
L_351:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
    LDI16 RP0,0x0013
    STXI16 [RP3+4],RP0
    JMP L_361
L_358:
    LDI16 RP0,c_726F775F636F756E74
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BEQ +3
    JMP L_363
    LDXI R0,[RP3+3]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+3],R0
    LDXI16 RP0,[RP3+4]
    STXI16 [RP3+6],RP0
    JMP L_370
L_367:
    LDI16 RP0,c_726F775F636F756E74
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_726F775F636F756E74
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    DEC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JR L_376
L_373:
    LDI16 RP0,c_626F617264
    PUSH16 RP0
    LDI16 RP0,c_726F775F62617365
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_626F617264
    PUSH16 RP0
    LDI16 RP0,c_726F775F62617365
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    DEC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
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
L_374:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_376:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BLT L_373
; relaxed conditional jump
L_375:
L_372:
L_371:
L_368:
    LDXI16 RP0,[RP3+6]
    DEC16 RP0
    STXI16 [RP3+6],RP0
L_370:
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLE +3
    JMP L_367
L_369:
L_366:
    LDI16 RP0,c_726F775F636F756E74
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JR L_381
L_378:
    LDI16 RP0,c_626F617264
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_379:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_381:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BLT L_378
; relaxed conditional jump
L_380:
L_377:
L_365:
    JR L_364
L_363:
    LDXI16 RP0,[RP3+4]
    DEC16 RP0
    STXI16 [RP3+4],RP0
L_364:
L_362:
L_359:
L_361:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLT +3
    JMP L_358
L_360:
L_357:
    LDXI R0,[RP3+3]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_382
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_64697274795F626F617264+0],R0
    LD16 RP0,[c_6C696E6573]
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP0,RP1
    ST16 [c_6C696E6573+0],RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_385
; relaxed conditional jump
    LDI16 RP0,0x0028
    LD R2,[c_6C6576656C]
    LDI R3,0
    CALL __mul
    PUSH16 RP0
    CALL c_6164645F73636F7265
    ADJSP +2
    JR L_386
L_385:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_387
; relaxed conditional jump
    LDI16 RP0,0x0064
    LD R2,[c_6C6576656C]
    LDI R3,0
    CALL __mul
    PUSH16 RP0
    CALL c_6164645F73636F7265
    ADJSP +2
    JR L_388
L_387:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_389
; relaxed conditional jump
    LDI16 RP0,0x012C
    LD R2,[c_6C6576656C]
    LDI R3,0
    CALL __mul
    PUSH16 RP0
    CALL c_6164645F73636F7265
    ADJSP +2
    JR L_390
L_389:
    LDI16 RP0,0x04B0
    LD R2,[c_6C6576656C]
    LDI R3,0
    CALL __mul
    PUSH16 RP0
    CALL c_6164645F73636F7265
    ADJSP +2
L_390:
L_388:
L_386:
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BGE L_391
; relaxed conditional jump
    LD16 RP0,[c_6C696E6573]
    LDI16 RP1,0x000A
    CALL __udiv
    INC16 RP0
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BLS L_394
; relaxed conditional jump
    LDI16 RP0,0x0014
    LDI R1,0
    ST [c_6C6576656C+0],R0
    JR L_395
L_394:
    LD16 RP0,[c_6C696E6573]
    LDI16 RP1,0x000A
    CALL __udiv
    INC16 RP0
    LDI R1,0
    LDI R1,0
    ST [c_6C6576656C+0],R0
L_395:
L_393:
L_391:
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    CALL c_656666656374
    ADJSP +2
L_384:
    JR L_383
L_382:
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_656666656374
    ADJSP +2
L_383:
    CALL c_687564
    CALL c_737061776E
L_323:
    LDI16 RP0,0
L_321:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_646F776E:
; C blocktris.c:74  void down(void) { if(fits(px,py+1,rot)) { ++py; changed=1; } else lock(); }
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_397:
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
    BEQ L_399
; relaxed conditional jump
    LD16 RP0,[c_7079]
    INC16 RP0
    ST16 [c_7079+0],RP0
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6368616E676564+0],R0
L_401:
    JR L_400
L_399:
    CALL c_6C6F636B
L_400:
L_398:
    LDI16 RP0,0
L_396:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_726F74617465:
; C blocktris.c:75  void rotate(void) { uint8_t r; r=(uint8_t)((rot+1)&3); if(fits(px,py,r)) rot=r; else if(fits(px-1,py,r)) { --px; rot=r; 
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_403:
L_405:
    LD R0,[c_726F74]
    LDI R1,0
    INC16 RP0
    ANDI R0,3
    LDI R1,0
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
    BEQ L_406
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [c_726F74+0],R0
    JMP L_407
L_406:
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
    BEQ L_408
; relaxed conditional jump
    LD16 RP0,[c_7078]
    DEC16 RP0
    ST16 [c_7078+0],RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [c_726F74+0],R0
L_410:
    JMP L_409
L_408:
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
    BEQ L_411
; relaxed conditional jump
    LD16 RP0,[c_7078]
    INC16 RP0
    ST16 [c_7078+0],RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [c_726F74+0],R0
L_413:
    JMP L_412
L_411:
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
    BEQ L_414
; relaxed conditional jump
    LD16 RP0,[c_7078]
    DEC16 RP0
    DEC16 RP0
    ST16 [c_7078+0],RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [c_726F74+0],R0
L_416:
    JR L_415
L_414:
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
    BEQ L_417
; relaxed conditional jump
    LD16 RP0,[c_7078]
    INC16 RP0
    INC16 RP0
    ST16 [c_7078+0],RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [c_726F74+0],R0
L_419:
    JR L_418
L_417:
    LDI16 RP0,0
    JR L_402
L_418:
L_415:
L_412:
L_409:
L_407:
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6368616E676564+0],R0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_656666656374
    ADJSP +2
L_404:
    LDI16 RP0,0
L_402:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_73746172745F67616D65:
; C blocktris.c:76  void start_game(void) { uint16_t i; uint8_t y; silence(); blank(); for(i=0;i<200;++i) { board[i]=0; } for(y=0;y<20;++y) 
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_421:
L_423:
L_424:
    CALL c_73696C656E6365
    CALL c_626C616E6B
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
    JR L_429
L_426:
    LDI16 RP0,c_626F617264
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_430:
L_427:
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
L_429:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x00C8
    CMP16 RP0,RP1
    BLO L_426
; relaxed conditional jump
L_428:
L_425:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JR L_435
L_432:
    LDI16 RP0,c_726F775F62617365
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x000A
    CALL __mul
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_726F775F636F756E74
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_436:
L_433:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_435:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BLT L_432
; relaxed conditional jump
L_434:
L_431:
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6F6C645F76616C6964+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_64697274795F626F617264+0],R0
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
    LDI16 RP0,str_2
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0017
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_3
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0017
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0008
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_4
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0017
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000C
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_5
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0017
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0010
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_6
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0017
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0015
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_7
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_8
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001C
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_9
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0004
    LDI R1,0
    STXI [RP3+2],R0
    JR L_441
L_438:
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
L_442:
L_439:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_441:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x001A
    CMP16 RP0,RP1
    BLT L_438
; relaxed conditional jump
L_440:
L_437:
    LDI16 RP0,0x000A
    LDI R1,0
    STXI [RP3+2],R0
    JR L_447
L_444:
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
L_445:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_447:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BLT L_444
; relaxed conditional jump
L_446:
L_443:
    CALL c_687564
    CALL c_737061776E
    CALL c_72656E646572
    LDI16 RP0,0xF100
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_422:
    LDI16 RP0,0
L_420:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_7469746C65:
; C blocktris.c:77  void title(void) { blank(); text_at(14,5,"BLOCK TRIS"); text_at(9,9,"AHN 8 CHIPTUNE EDITION"); text_at(8,21,"PRESS ENTER
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_449:
    CALL c_626C616E6B
    LDI16 RP0,0x000E
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_10
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0009
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0009
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_11
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0008
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0015
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_12
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0018
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_13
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
L_450:
    LDI16 RP0,0
L_448:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_73706163655F6576656E74:
; C blocktris.c:79  uint8_t space_event(void) { uint16_t k; uint8_t i,event;  event=0; for(i=0;i<8;++i) { k=ahn8_key(); if(k==65535) break; 
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_452:
L_454:
L_455:
L_456:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_461
L_458:
    CALL c_61686E385F6B6579
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_463
; relaxed conditional jump
    JMP L_460
L_463:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x00F0
    CMP16 RP0,RP1
    BNE L_465
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6272+0],R0
    JMP L_466
L_465:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x00E0
    CMP16 RP0,RP1
    BNE L_467
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_657874+0],R0
    JMP L_468
L_467:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0029
    CMP16 RP0,RP1
    BNE L_472
; relaxed conditional jump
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
    JR L_473
L_472:
    LDI16 RP0,0
L_473:
    OR R0,R1
    BEQ L_470
; relaxed conditional jump
    LD R0,[c_6272]
    LDI R1,0
    OR R0,R1
    BEQ L_475
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_68656C64+0],R0
    JR L_476
L_475:
    LD R0,[c_68656C64]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_477
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_68656C64+0],R0
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+3],R0
L_479:
L_477:
L_476:
L_474:
L_470:
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6272+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_657874+0],R0
L_469:
L_468:
L_466:
L_462:
L_459:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_461:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE +3
    JMP L_458
L_460:
L_457:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    JR L_451
L_453:
    LDI16 RP0,0
L_451:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6D61696E:
; C blocktris.c:80  int main(void) { uint16_t i; uint8_t pad,edge,space,interval,anim; VCTRL=0; (*(volatile uint8_t *)0xF107)=1; (*(volatile
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_481:
L_483:
L_484:
L_485:
L_486:
L_487:
L_488:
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
    JR L_493
L_490:
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_491:
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
L_493:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BLO L_490
; relaxed conditional jump
L_492:
L_489:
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
    JR L_498
L_495:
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
L_496:
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
L_498:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BLO L_495
; relaxed conditional jump
L_497:
L_494:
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
    JMP L_503
L_500:
    JR L_509
L_506:
L_510:
L_507:
L_509:
    LDI16 RP0,0xF101
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    OR R0,R1
    BNE L_506
; relaxed conditional jump
L_508:
L_505:
    JR L_515
L_512:
L_516:
L_513:
L_515:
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
    BNE L_512
; relaxed conditional jump
L_514:
L_511:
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
    ANDI R0,4
    LDI R1,0
    OR R0,R1
    BEQ L_517
; relaxed conditional jump
    CALL c_73696C656E6365
    LDI16 RP0,0xF200
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0000
    JMP L_480
L_519:
L_517:
    LD R0,[c_7374617465]
    LDI R1,0
    OR R0,R1
    BEQ +3
    JMP L_520
    LDXI R0,[RP3+6]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+6],R0
    CALL c_72616E646F6D5F62797465
    LDXI R0,[RP3+6]
    LDI R1,0
    ANDI R0,7
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_523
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
    ANDI R0,15
    LDI R1,0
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
    ANDI R0,15
    LDI R1,0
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
L_525:
L_523:
L_522:
L_520:
    LDXI R0,[RP3+3]
    LDI R1,0
    ANDI R0,8
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_526
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_529
; relaxed conditional jump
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
    LDI16 RP0,str_14
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_531:
    JR L_530
L_529:
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_532
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_7374617465+0],R0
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
L_534:
    JR L_533
L_532:
    CALL c_73746172745F67616D65
L_533:
L_530:
    JMP L_501
L_528:
L_526:
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BEQ L_535
; relaxed conditional jump
    JMP L_501
L_535:
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6368616E676564+0],R0
; C blocktris.c:81  if(space || (edge&3)) { while(fits(px,py+1,rot)) { ++py; add_score(2); } lock(); if(state==1 && changed) render(); conti
    LDXI R0,[RP3+4]
    LDI R1,0
    OR R0,R1
    BNE L_539
; relaxed conditional jump
    LDXI R0,[RP3+3]
    LDI R1,0
    ANDI R0,3
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_540
L_539:
    LDI16 RP0,1
L_540:
    OR R0,R1
    BEQ L_537
; relaxed conditional jump
    JR L_546
L_543:
    LD16 RP0,[c_7079]
    INC16 RP0
    ST16 [c_7079+0],RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    CALL c_6164645F73636F7265
    ADJSP +2
L_547:
L_544:
L_546:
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
    BNE L_543
; relaxed conditional jump
L_545:
L_542:
    CALL c_6C6F636B
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_550
; relaxed conditional jump
    LD R0,[c_6368616E676564]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_551
L_550:
    LDI16 RP0,0
L_551:
    OR R0,R1
    BEQ L_548
; relaxed conditional jump
    CALL c_72656E646572
L_548:
    JMP L_501
L_541:
L_537:
    LDXI R0,[RP3+3]
    LDI R1,0
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    BEQ L_552
; relaxed conditional jump
    CALL c_726F74617465
L_552:
    LD R0,[c_726570656174]
    LDI R1,0
    OR R0,R1
    BEQ L_554
; relaxed conditional jump
    LD R0,[c_726570656174]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [c_726570656174+0],R0
L_554:
    LDXI R0,[RP3+2]
    LDI R1,0
    ANDI R0,192
    LDI R1,0
    OR R0,R1
    BEQ L_558
; relaxed conditional jump
    LD R0,[c_726570656174]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_560
; relaxed conditional jump
    LDXI R0,[RP3+3]
    LDI R1,0
    ANDI R0,192
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_561
L_560:
    LDI16 RP0,1
L_561:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_559
L_558:
    LDI16 RP0,0
L_559:
    OR R0,R1
    BNE +3
    JMP L_556
    LDI16 RP0,0x0005
    LDI R1,0
    ST [c_726570656174+0],R0
    LDXI R0,[RP3+2]
    LDI R1,0
    ANDI R0,64
    LDI R1,0
    OR R0,R1
    BEQ L_565
; relaxed conditional jump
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
    JR L_566
L_565:
    LDI16 RP0,0
L_566:
    OR R0,R1
    BEQ L_563
; relaxed conditional jump
    LD16 RP0,[c_7078]
    DEC16 RP0
    ST16 [c_7078+0],RP0
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6368616E676564+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_656666656374
    ADJSP +2
L_567:
    JR L_564
L_563:
    LDXI R0,[RP3+2]
    LDI R1,0
    ANDI R0,128
    LDI R1,0
    OR R0,R1
    BEQ L_570
; relaxed conditional jump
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
    JR L_571
L_570:
    LDI16 RP0,0
L_571:
    OR R0,R1
    BEQ L_568
; relaxed conditional jump
    LD16 RP0,[c_7078]
    INC16 RP0
    ST16 [c_7078+0],RP0
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6368616E676564+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_656666656374
    ADJSP +2
L_572:
L_568:
L_564:
L_562:
L_556:
    LDI16 RP0,0x0030
    PUSH16 RP0
    LD R0,[c_6C6576656C]
    LDI R1,0
    DEC16 RP0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    LDI R1,0
    LDI R1,0
    STXI [RP3+5],R0
    LDXI R0,[RP3+2]
    LDI R1,0
    ANDI R0,32
    LDI R1,0
    OR R0,R1
    BEQ L_574
; relaxed conditional jump
    LDI16 RP0,0x0003
    LDI R1,0
    STXI [RP3+5],R0
L_574:
    LD R0,[c_636C6F636B]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    ST [c_636C6F636B+0],R0
    LDXI R2,[RP3+5]
    LDI R3,0
    CMP16 RP0,RP1
    BLT L_576
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_636C6F636B+0],R0
    CALL c_646F776E
L_578:
L_576:
L_573:
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_581
; relaxed conditional jump
    LD R0,[c_6368616E676564]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_582
L_581:
    LDI16 RP0,0
L_582:
    OR R0,R1
    BEQ L_579
; relaxed conditional jump
    CALL c_72656E646572
L_579:
L_504:
L_501:
L_503:
; C blocktris.c:80  int main(void) { uint16_t i; uint8_t pad,edge,space,interval,anim; VCTRL=0; (*(volatile uint8_t *)0xF107)=1; (*(volatile
    LDI16 RP0,0x0001
    OR R0,R1
    BEQ +3
    JMP L_500
L_502:
L_499:
; C blocktris.c:81  if(space || (edge&3)) { while(fits(px,py+1,rot)) { ++py; add_score(2); } lock(); if(state==1 && changed) render(); conti
    LDI16 RP0,0x0000
    JR L_480
L_482:
    LDI16 RP0,0
L_480:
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
    .byte 66,76,79,67,75,32,84,82,73,83,0
str_3:
    .byte 83,67,79,82,69,0
str_4:
    .byte 76,73,78,69,83,0
str_5:
    .byte 76,69,86,69,76,0
str_6:
    .byte 66,69,83,84,0
str_7:
    .byte 78,69,88,84,0
str_8:
    .byte 65,82,82,79,87,83,32,77,79,86,69,32,32,85,80,32
    .byte 82,79,84,65,84,69,0
str_9:
    .byte 83,80,65,67,69,32,68,82,79,80,32,32,83,84,65,82
    .byte 84,32,80,65,85,83,69,0
str_10:
    .byte 66,76,79,67,75,32,84,82,73,83,0
str_11:
    .byte 65,72,78,32,56,32,67,72,73,80,84,85,78,69,32,69
    .byte 68,73,84,73,79,78,0
str_12:
    .byte 80,82,69,83,83,32,69,78,84,69,82,32,84,79,32,83
    .byte 84,65,82,84,0
str_13:
    .byte 84,65,66,32,84,79,32,69,88,73,84,0
str_14:
    .byte 80,65,85,83,69,68,0
str_15:
    .byte 32,32,32,32,32,32,0
init_0:
    .byte 0,1,2,3,2,2,2,2,0,1,2,3,1,1,1,1
    .byte 1,2,1,2,1,2,1,2,1,2,1,2,1,2,1,2
    .byte 1,0,1,2,1,1,2,1,0,1,2,1,1,0,1,1
    .byte 1,2,0,1,1,1,2,2,1,2,0,1,0,0,1,1
    .byte 0,1,1,2,2,1,2,1,0,1,1,2,1,0,1,0
    .byte 0,0,1,2,1,2,1,1,0,1,2,2,1,1,0,1
    .byte 2,0,1,2,1,1,1,2,0,1,2,0,0,1,1,1
init_1:
    .byte 1,1,1,1,0,1,2,3,2,2,2,2,0,1,2,3
    .byte 0,0,1,1,0,0,1,1,0,0,1,1,0,0,1,1
    .byte 0,1,1,1,0,1,1,2,1,1,1,2,0,1,1,2
    .byte 0,0,1,1,0,1,1,2,1,1,2,2,0,1,1,2
    .byte 0,0,1,1,0,1,1,2,1,1,2,2,0,1,1,2
    .byte 0,1,1,1,0,0,1,2,1,1,1,2,0,1,2,2
    .byte 0,1,1,1,0,1,2,2,1,1,1,2,0,0,1,2
init_2:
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
init_3:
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
init_4:
    .byte 27,0,34,30,34,0,39,34,30,34,27,0,22,27,34,0
    .byte 30,28,27,0,23,27,30,0,35,30,28,27,23,0,18,0
    .byte 30,0,37,34,37,0,42,37,34,37,30,0,25,30,37,0
    .byte 32,30,29,0,25,29,32,0,37,32,30,29,25,0,20,0
    .byte 27,0,34,30,34,0,39,34,30,34,27,0,22,27,34,0
    .byte 39,37,35,0,32,35,39,0,44,39,37,35,32,0,27,0
    .byte 22,0,29,26,29,0,34,29,26,29,22,0,17,22,29,0
    .byte 34,32,30,0,27,30,34,0,39,34,32,30,27,0,22,0
init_5:
    .byte 15,0,15,0,27,0,15,0,22,0,15,0,27,0,22,0
    .byte 11,0,11,0,23,0,11,0,18,0,11,0,23,0,18,0
    .byte 18,0,18,0,30,0,18,0,25,0,18,0,30,0,25,0
    .byte 13,0,13,0,25,0,13,0,20,0,13,0,25,0,20,0
    .byte 15,0,15,0,27,0,15,0,22,0,15,0,27,0,22,0
    .byte 20,0,20,0,32,0,20,0,27,0,20,0,32,0,27,0
    .byte 10,0,10,0,22,0,10,0,17,0,10,0,22,0,17,0
    .byte 15,0,15,0,27,0,15,0,22,0,15,0,27,0,22,0
init_6:
    .byte 27,30,34,39,27,30,34,39,27,30,34,39,27,30,34,39
    .byte 23,27,30,35,23,27,30,35,23,27,30,35,23,27,30,35
    .byte 30,34,37,42,30,34,37,42,30,34,37,42,30,34,37,42
    .byte 25,29,32,37,25,29,32,37,25,29,32,37,25,29,32,37
    .byte 27,30,34,39,27,30,34,39,27,30,34,39,27,30,34,39
    .byte 32,35,39,44,32,35,39,44,32,35,39,44,32,35,39,44
    .byte 22,26,29,34,22,26,29,34,22,26,29,34,22,26,29,34
    .byte 27,30,34,39,27,30,34,39,27,30,34,39,27,30,34,39
init_7:
    .byte 0,0,18,1,255,5,255,14,207,8,95,2,63,15,159,4
    .byte 240,15,255,15,68,4,119,7,170,10,204,12,238,14,255,15
init_8:
    .byte 39,0,37,0,35,0,34,0,30,0,27,0,29,30,29,26
    .byte 22,0,27,27,27,0,0,0
init_9:
    .byte 15,0,15,0,11,0,11,0,13,0,13,0,10,0,10,0
    .byte 10,0,15,15,15,0,0,0
init_10:
    .byte 27,30,34,39,23,27,30,35,25,29,32,37,22,26,29,34
    .byte 22,26,27,30,34,0,0,0
