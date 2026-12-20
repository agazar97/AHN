; AHN-8 C relocatable module
.global c_61646472657373
.global c_74696C65
.global c_676C797068
.global c_746578745F6174
.global c_737072697465
.global c_636C6561725F73707269746573
.global c_6C6F61645F617274
.global c_6C6F61645F70616C65747465
.global c_686F6C65
.global c_6C65646765
.global c_647261775F776F726C64
.global c_766F696365
.global c_736F756E64
.global c_6D75736963
.global c_7265737061776E
.global c_73657475705F6C6576656C
.global c_7469746C65
.global c_73746172745F67616D65
.global c_656E645F67616D65
.global c_68757274
.global c_64697374616E6365
.global c_757064617465
.global c_72656E646572
.global c_6D61696E
.global c_617274
.global c_666F6E745F726F7773
.global c_70616C6574746573
.global c_6E6F746573
.global c_6D656C6F6479
.global c_62617373
.global c_7374617465
.global c_6C6576656C
.global c_6C69766573
.global c_6372797374616C73
.global c_636F6C6C6563746564
.global c_67726F756E646564
.global c_696E76756C6E657261626C65
.global c_77616C6B
.global c_66616365
.global c_7469636B
.global c_70726576696F75735F6A756D70
.global c_70726576696F75735F7374617274
.global c_62656174
.global c_6D757369635F696E646578
.global c_7078
.global c_7079
.global c_7679
.global c_63616D657261
.global c_656E656D7931
.global c_656E656D7932
.global c_64697231
.global c_64697232
.global c_70697431
.global c_70697432
.global c_706C6174666F726D31
.global c_706C6174666F726D32
.global c_67656D5F636F6C756D6E
.global c_67656D5F79
.section .bss
c_617274:
.space 640
c_666F6E745F726F7773:
.space 252
c_70616C6574746573:
.space 96
c_6E6F746573:
.space 48
c_6D656C6F6479:
.space 32
c_62617373:
.space 16
c_7374617465:
.space 1
c_6C6576656C:
.space 1
c_6C69766573:
.space 1
c_6372797374616C73:
.space 1
c_636F6C6C6563746564:
.space 1
c_67726F756E646564:
.space 1
c_696E76756C6E657261626C65:
.space 1
c_77616C6B:
.space 1
c_66616365:
.space 1
c_7469636B:
.space 1
c_70726576696F75735F6A756D70:
.space 1
c_70726576696F75735F7374617274:
.space 1
c_62656174:
.space 1
c_6D757369635F696E646578:
.space 1
c_7078:
.space 2
c_7079:
.space 2
c_7679:
.space 2
c_63616D657261:
.space 2
c_656E656D7931:
.space 2
c_656E656D7932:
.space 2
c_64697231:
.space 2
c_64697232:
.space 2
c_70697431:
.space 3
c_70697432:
.space 3
c_706C6174666F726D31:
.space 3
c_706C6174666F726D32:
.space 3
c_67656D5F636F6C756D6E:
.space 5
c_67656D5F79:
.space 5
.section .text
__module_init:
; C untitled.c:3  uint8_t art[640]={
    LDI16 RP0,c_617274
    LDI16 RP1,init_0
    LDI16 RP2,640
    PUSH16 RP3
L_1:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_1
    POP16 RP3
; C untitled.c:45  uint8_t font_rows[252]={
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
; C untitled.c:63  uint8_t palettes[96]={
    LDI16 RP0,c_70616C6574746573
    LDI16 RP1,init_2
    LDI16 RP2,96
    PUSH16 RP3
L_3:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_3
    POP16 RP3
; C untitled.c:71  uint8_t notes[48]={
    LDI16 RP0,c_6E6F746573
    LDI16 RP1,init_3
    LDI16 RP2,48
    PUSH16 RP3
L_4:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_4
    POP16 RP3
; C untitled.c:76  uint8_t melody[32]={
    LDI16 RP0,c_6D656C6F6479
    LDI16 RP1,init_4
    LDI16 RP2,32
    PUSH16 RP3
L_5:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_5
    POP16 RP3
; C untitled.c:80  uint8_t bass[16]={
    LDI16 RP0,c_62617373
    LDI16 RP1,init_5
    LDI16 RP2,16
    PUSH16 RP3
L_6:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_6
    POP16 RP3
; C untitled.c:98  uint8_t pit1[3]={18,15,20};
    LDI16 RP0,0x0012
    LDI R1,0
    ST [c_70697431+0],R0
    LDI16 RP0,0x000F
    LDI R1,0
    ST [c_70697431+1],R0
    LDI16 RP0,0x0014
    LDI R1,0
    ST [c_70697431+2],R0
; C untitled.c:99  uint8_t pit2[3]={40,35,39};
    LDI16 RP0,0x0028
    LDI R1,0
    ST [c_70697432+0],R0
    LDI16 RP0,0x0023
    LDI R1,0
    ST [c_70697432+1],R0
    LDI16 RP0,0x0027
    LDI R1,0
    ST [c_70697432+2],R0
; C untitled.c:100  uint8_t platform1[3]={10,9,10};
    LDI16 RP0,0x000A
    LDI R1,0
    ST [c_706C6174666F726D31+0],R0
    LDI16 RP0,0x0009
    LDI R1,0
    ST [c_706C6174666F726D31+1],R0
    LDI16 RP0,0x000A
    LDI R1,0
    ST [c_706C6174666F726D31+2],R0
; C untitled.c:101  uint8_t platform2[3]={29,25,29};
    LDI16 RP0,0x001D
    LDI R1,0
    ST [c_706C6174666F726D32+0],R0
    LDI16 RP0,0x0019
    LDI R1,0
    ST [c_706C6174666F726D32+1],R0
    LDI16 RP0,0x001D
    LDI R1,0
    ST [c_706C6174666F726D32+2],R0
; C untitled.c:102  uint8_t gem_column[5]={8,12,27,31,51};
    LDI16 RP0,c_67656D5F636F6C756D6E
    LDI16 RP1,init_6
    LDI16 RP2,5
    PUSH16 RP3
L_7:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_7
    POP16 RP3
; C untitled.c:103  uint8_t gem_y[5]={194,164,194,164,194};
    LDI16 RP0,c_67656D5F79
    LDI16 RP1,init_7
    LDI16 RP2,5
    PUSH16 RP3
L_8:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_8
    POP16 RP3
    RET

c_61646472657373:
; C untitled.c:105  void address(uint16_t a) { (*(volatile uint8_t *)0xF104)=(uint8_t)a; (*(volatile uint8_t *)0xF105)=(uint8_t)(a>>8); }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_10:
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
L_11:
    LDI16 RP0,0
L_9:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_74696C65:
; C untitled.c:106  void tile(uint8_t t) { VD=t; VD=0; }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_13:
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
L_14:
    LDI16 RP0,0
L_12:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_676C797068:
; C untitled.c:107  uint8_t glyph(uint8_t c) {
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_16:
; C untitled.c:108  if(c>='A' && c<='Z') return (uint8_t)(32+c-'A');
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0041
    CMP16 RP0,RP1
    BLT L_20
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
    JR L_21
L_20:
    LDI16 RP0,0
L_21:
    OR R0,R1
    BEQ L_18
; relaxed conditional jump
    LDI16 RP0,0x0020
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x0041
    SUB16 RP0,RP1
    LDI R1,0
    LDI R1,0
    JR L_15
L_18:
; C untitled.c:109  if(c>='0' && c<='9') return (uint8_t)(58+c-'0');
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0030
    CMP16 RP0,RP1
    BLT L_24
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
    JR L_25
L_24:
    LDI16 RP0,0
L_25:
    OR R0,R1
    BEQ L_22
; relaxed conditional jump
    LDI16 RP0,0x003A
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x0030
    SUB16 RP0,RP1
    LDI R1,0
    LDI R1,0
    JR L_15
L_22:
; C untitled.c:110  return 0;
    LDI16 RP0,0x0000
    LDI R1,0
    JR L_15
L_17:
    LDI16 RP0,0
L_15:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_746578745F6174:
; C untitled.c:112  void text_at(uint8_t x,uint8_t y,const char *s) {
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
L_27:
; C untitled.c:113  address((uint16_t)(MAP+((uint16_t)y<<7)+((uint16_t)x<<1)));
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
; C untitled.c:114  while(*s) { tile(glyph((uint8_t)*s)); ++s; }
    JR L_33
L_30:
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
L_34:
L_31:
L_33:
    LDXI16 RP0,[RP3+2]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE L_30
; relaxed conditional jump
L_32:
L_29:
L_28:
    LDI16 RP0,0
L_26:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_737072697465:
; C untitled.c:116  void sprite(uint8_t slot,int x,int y,uint8_t pat,uint8_t ctrl,uint8_t flip) {
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+12]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+10]
    STXI16 [RP3+1],RP0
    LDS16 RP0,[SP+8]
    STXI16 [RP3+3],RP0
    LDS16 RP0,[SP+6]
    STXI [RP3+5],R0
    LDS16 RP0,[SP+4]
    STXI [RP3+6],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+7],R0
L_36:
; C untitled.c:117  address((uint16_t)(SPR+((uint16_t)slot<<3)));
    LDI16 RP0,0xF600
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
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
    CALL c_61646472657373
    ADJSP +2
; C untitled.c:118  VD=(uint8_t)x; VD=(uint8_t)((uint16_t)x>>8);
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C untitled.c:119  VD=(uint8_t)y; VD=(uint8_t)((uint16_t)y>>8);
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C untitled.c:120  VD=pat; VD=flip; VD=ctrl; VD=0;
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI R0,[RP3+7]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI R0,[RP3+6]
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
L_37:
    LDI16 RP0,0
L_35:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_636C6561725F73707269746573:
; C untitled.c:122  void clear_sprites(void) {
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_39:
L_41:
; C untitled.c:123  uint16_t i; address(SPR);
    LDI16 RP0,0xF600
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
; C untitled.c:124  for(i=0;i<512;++i) VD=0;
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
    JR L_46
L_43:
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_44:
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
L_46:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BLO L_43
; relaxed conditional jump
L_45:
L_42:
L_40:
    LDI16 RP0,0
L_38:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6C6F61645F617274:
; C untitled.c:126  void load_art(void) {
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_48:
L_50:
L_51:
L_52:
L_53:
L_54:
L_55:
; C untitled.c:128  address(0x9600);
    LDI16 RP0,0x9600
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
; C untitled.c:129  for(i=0;i<640;++i) VD=art[i];
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
    JR L_60
L_57:
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDI16 RP0,c_617274
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_58:
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
L_60:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0280
    CMP16 RP0,RP1
    BLO L_57
; relaxed conditional jump
L_59:
L_56:
; C untitled.c:130  address(0x9A00);
    LDI16 RP0,0x9A00
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
; C untitled.c:131  i=0;
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
; C untitled.c:132  for(t=0;t<36;++t) {
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_65
L_62:
; C untitled.c:133  for(y=0;y<8;++y) {
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
    JMP L_71
L_68:
; C untitled.c:134  bits=0; if(y<7) bits=font_rows[i++];
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BGE L_73
; relaxed conditional jump
    LDI16 RP0,c_666F6E745F726F7773
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+0],RP0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+4],R0
L_73:
; C untitled.c:135  bits=(uint8_t)(bits<<2);
    LDXI R0,[RP3+4]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LDI R1,0
    LDI R1,0
    STXI [RP3+4],R0
; C untitled.c:136  for(k=0;k<4;++k) {
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+5],R0
    JMP L_79
L_76:
; C untitled.c:137  packed=0;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+6],R0
; C untitled.c:138  if(bits&128) packed=0xF0;
    LDXI R0,[RP3+4]
    LDI R1,0
    ANDI R0,128
    LDI R1,0
    OR R0,R1
    BEQ L_81
; relaxed conditional jump
    LDI16 RP0,0x00F0
    LDI R1,0
    STXI [RP3+6],R0
L_81:
; C untitled.c:139  if(bits&64) packed=(uint8_t)(packed|15);
    LDXI R0,[RP3+4]
    LDI R1,0
    ANDI R0,64
    LDI R1,0
    OR R0,R1
    BEQ L_83
; relaxed conditional jump
    LDXI R0,[RP3+6]
    LDI R1,0
    ORI R0,15
    LDI R1,0
    LDI R1,0
    STXI [RP3+6],R0
L_83:
; C untitled.c:140  VD=packed; bits=(uint8_t)(bits<<2);
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI R0,[RP3+6]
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
L_80:
L_77:
; C untitled.c:136  for(k=0;k<4;++k) {
    LDXI R0,[RP3+5]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+5],R0
L_79:
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BGE +3
    JMP L_76
L_78:
L_75:
L_72:
L_69:
; C untitled.c:133  for(y=0;y<8;++y) {
    LDXI R0,[RP3+3]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+3],R0
L_71:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE +3
    JMP L_68
L_70:
L_67:
L_66:
L_63:
; C untitled.c:132  for(t=0;t<36;++t) {
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_65:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0024
    CMP16 RP0,RP1
    BGE +3
    JMP L_62
L_64:
L_61:
L_49:
    LDI16 RP0,0
L_47:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6C6F61645F70616C65747465:
; C untitled.c:145  void load_palette(void) {
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_86:
L_88:
L_89:
; C untitled.c:146  uint8_t i,j; (*(volatile uint8_t *)0xF110)=0; (*(volatile uint8_t *)0xF111)=0;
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
; C untitled.c:147  j=(uint8_t)(level<<5);
    LD R0,[c_6C6576656C]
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
    LDI R1,0
    LDI R1,0
    STXI [RP3+1],R0
; C untitled.c:148  for(i=0;i<32;++i) (*(volatile uint8_t *)0xF112)=palettes[j+i];
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JR L_94
L_91:
    LDI16 RP0,0xF112
    PUSH16 RP0
    LDI16 RP0,c_70616C6574746573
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
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_92:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_94:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BLT L_91
; relaxed conditional jump
L_93:
L_90:
L_87:
    LDI16 RP0,0
L_85:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_686F6C65:
; C untitled.c:150  uint8_t hole(uint8_t x) {
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_96:
; C untitled.c:151  if(x>=pit1[level] && x<pit1[level]+4) return 1;
    LDXI R0,[RP3+0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_70697431
    LD R2,[c_6C6576656C]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLT L_100
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_70697431
    LD R2,[c_6C6576656C]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0004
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
    JR L_101
L_100:
    LDI16 RP0,0
L_101:
    OR R0,R1
    BEQ L_98
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    JMP L_95
L_98:
; C untitled.c:152  if(x>=pit2[level] && x<pit2[level]+4) return 1;
    LDXI R0,[RP3+0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_70697432
    LD R2,[c_6C6576656C]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLT L_104
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_70697432
    LD R2,[c_6C6576656C]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0004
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
    JR L_105
L_104:
    LDI16 RP0,0
L_105:
    OR R0,R1
    BEQ L_102
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    JR L_95
L_102:
; C untitled.c:153  return 0;
    LDI16 RP0,0x0000
    LDI R1,0
    JR L_95
L_97:
    LDI16 RP0,0
L_95:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6C65646765:
; C untitled.c:155  uint8_t ledge(uint8_t x) {
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_107:
; C untitled.c:156  if(x>=platform1[level] && x<platform1[level]+7) return 1;
    LDXI R0,[RP3+0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_706C6174666F726D31
    LD R2,[c_6C6576656C]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLT L_111
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_706C6174666F726D31
    LD R2,[c_6C6576656C]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0007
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
    JR L_112
L_111:
    LDI16 RP0,0
L_112:
    OR R0,R1
    BEQ L_109
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    JMP L_106
L_109:
; C untitled.c:157  if(x>=platform2[level] && x<platform2[level]+7) return 1;
    LDXI R0,[RP3+0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_706C6174666F726D32
    LD R2,[c_6C6576656C]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLT L_115
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_706C6174666F726D32
    LD R2,[c_6C6576656C]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0007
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
    JR L_116
L_115:
    LDI16 RP0,0
L_116:
    OR R0,R1
    BEQ L_113
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    JR L_106
L_113:
; C untitled.c:158  return 0;
    LDI16 RP0,0x0000
    LDI R1,0
    JR L_106
L_108:
    LDI16 RP0,0
L_106:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_647261775F776F726C64:
; C untitled.c:160  void draw_world(void) {
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_118:
L_120:
L_121:
L_122:
; C untitled.c:162  VCTRL=0; (*(volatile uint8_t *)0xF108)=0; (*(volatile uint8_t *)0xF109)=0;
    LDI16 RP0,0xF100
    PUSH16 RP0
    LDI16 RP0,0x0000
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
; C untitled.c:163  load_palette();
    CALL c_6C6F61645F70616C65747465
; C untitled.c:164  address(MAP);
    LDI16 RP0,0xD600
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
; C untitled.c:165  for(y=0;y<30;++y) {
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_127
L_124:
; C untitled.c:166  for(x=0;x<64;++x) {
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
    JMP L_133
L_130:
; C untitled.c:167  t=0;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
; C untitled.c:168  if(y<13 && ((x+y*5)&15)==3) t=1;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    BGE L_137
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP1,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    ANDI R0,15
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
    JR L_138
L_137:
    LDI16 RP0,0
L_138:
    OR R0,R1
    BEQ L_135
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+2],R0
L_135:
; C untitled.c:169  if(y<12 && ((x+y*3)&31)==19) t=7;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BGE L_141
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP1,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    ANDI R0,31
    LDI R1,0
    LDI16 RP1,0x0013
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_142
L_141:
    LDI16 RP0,0
L_142:
    OR R0,R1
    BEQ L_139
; relaxed conditional jump
    LDI16 RP0,0x0007
    LDI R1,0
    STXI [RP3+2],R0
L_139:
; C untitled.c:170  if(y==14 && (x&7)==3) t=2;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000E
    CMP16 RP0,RP1
    BNE L_145
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    ANDI R0,7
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
    JR L_146
L_145:
    LDI16 RP0,0
L_146:
    OR R0,R1
    BEQ L_143
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    STXI [RP3+2],R0
L_143:
; C untitled.c:171  if(y==15 && (x&7)>=2 && (x&7)<=4) t=6;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000F
    CMP16 RP0,RP1
    BNE L_151
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    ANDI R0,7
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_152
L_151:
    LDI16 RP0,0
L_152:
    OR R0,R1
    BEQ L_149
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    ANDI R0,7
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_150
L_149:
    LDI16 RP0,0
L_150:
    OR R0,R1
    BEQ L_147
; relaxed conditional jump
    LDI16 RP0,0x0006
    LDI R1,0
    STXI [RP3+2],R0
L_147:
; C untitled.c:172  if(y>=16 && y<26) t=6;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    BLT L_155
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x001A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_156
L_155:
    LDI16 RP0,0
L_156:
    OR R0,R1
    BEQ L_153
; relaxed conditional jump
    LDI16 RP0,0x0006
    LDI R1,0
    STXI [RP3+2],R0
L_153:
; C untitled.c:173  if(y==22 && ledge(x)) t=5;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0016
    CMP16 RP0,RP1
    BNE L_159
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6C65646765
    ADJSP +2
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_160
L_159:
    LDI16 RP0,0
L_160:
    OR R0,R1
    BEQ L_157
; relaxed conditional jump
    LDI16 RP0,0x0005
    LDI R1,0
    STXI [RP3+2],R0
L_157:
; C untitled.c:174  if(y>=26 && !hole(x)) {
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x001A
    CMP16 RP0,RP1
    BLT L_163
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_686F6C65
    ADJSP +2
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_164
L_163:
    LDI16 RP0,0
L_164:
    OR R0,R1
    BEQ L_161
; relaxed conditional jump
; C untitled.c:175  t=4; if(y==26) t=3;
    LDI16 RP0,0x0004
    LDI R1,0
    STXI [RP3+2],R0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x001A
    CMP16 RP0,RP1
    BNE L_166
; relaxed conditional jump
    LDI16 RP0,0x0003
    LDI R1,0
    STXI [RP3+2],R0
L_166:
L_165:
L_161:
; C untitled.c:177  tile(t);
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C65
    ADJSP +2
L_134:
L_131:
; C untitled.c:166  for(x=0;x<64;++x) {
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
L_133:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0040
    CMP16 RP0,RP1
    BGE +3
    JMP L_130
L_132:
L_129:
L_128:
L_125:
; C untitled.c:165  for(y=0;y<30;++y) {
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_127:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x001E
    CMP16 RP0,RP1
    BGE +3
    JMP L_124
L_126:
L_123:
; C untitled.c:180  VCTRL=5;
    LDI16 RP0,0xF100
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_119:
    LDI16 RP0,0
L_117:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_766F696365:
; C untitled.c:182  void voice(uint8_t v,uint8_t volume,uint8_t pan,uint8_t ratio,uint8_t index) {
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
L_169:
; C untitled.c:183  AVOICE=v; (*(volatile uint8_t *)0xF214)=0; (*(volatile uint8_t *)0xF215)=volume; (*(volatile uint8_t *)0xF216)=pan;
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
; C untitled.c:184  (*(volatile uint8_t *)0xF217)=ratio; (*(volatile uint8_t *)0xF218)=index; (*(volatile uint8_t *)0xF219)=160;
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
; C untitled.c:185  (*(volatile uint8_t *)0xF21A)=0; (*(volatile uint8_t *)0xF21B)=12; (*(volatile uint8_t *)0xF21C)=30; (*(volatile uint8_t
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
; C untitled.c:186  (*(volatile uint8_t *)0xF21E)=255; (*(volatile uint8_t *)0xF21F)=1; (*(volatile uint8_t *)0xF220)=18; (*(volatile uint8_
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
L_170:
    LDI16 RP0,0
L_168:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_736F756E64:
; C untitled.c:188  void sound(uint8_t v,uint8_t note) {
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
L_172:
; C untitled.c:189  uint8_t n=(uint8_t)(note*3); AVOICE=v;
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP1,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP1
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
L_174:
    LDI16 RP0,0xF202
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C untitled.c:190  if(!note) { (*(volatile uint8_t *)0xF213)=4; return; }
    LDXI R0,[RP3+1]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_175
; relaxed conditional jump
    LDI16 RP0,0xF213
    PUSH16 RP0
    LDI16 RP0,0x0004
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0
    JMP L_171
L_177:
L_175:
; C untitled.c:191  (*(volatile uint8_t *)0xF210)=notes[n]; (*(volatile uint8_t *)0xF211)=notes[n+1]; (*(volatile uint8_t *)0xF212)=notes[n+
    LDI16 RP0,0xF210
    PUSH16 RP0
    LDI16 RP0,c_6E6F746573
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF211
    PUSH16 RP0
    LDI16 RP0,c_6E6F746573
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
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
    LDI16 RP0,c_6E6F746573
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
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
L_173:
    LDI16 RP0,0
L_171:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_6D75736963:
; C untitled.c:193  void music(void) {
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_179:
; C untitled.c:194  if(beat) { --beat; return; }
    LD R0,[c_62656174]
    LDI R1,0
    OR R0,R1
    BEQ L_181
; relaxed conditional jump
    LD R0,[c_62656174]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [c_62656174+0],R0
    LDI16 RP0,0
    JMP L_178
L_183:
L_181:
; C untitled.c:195  beat=9;
    LDI16 RP0,0x0009
    LDI R1,0
    ST [c_62656174+0],R0
; C untitled.c:196  sound(0,melody[music_index]);
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_6D656C6F6479
    LD R2,[c_6D757369635F696E646578]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_736F756E64
    ADJSP +4
; C untitled.c:197  if(!(music_index&1)) sound(1,bass[music_index>>1]);
    LD R0,[c_6D757369635F696E646578]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_184
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_62617373
    PUSH16 RP0
    LD R0,[c_6D757369635F696E646578]
    LDI R1,0
    SAR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_736F756E64
    ADJSP +4
L_184:
; C untitled.c:198  music_index=(uint8_t)((music_index+1)&31);
    LD R0,[c_6D757369635F696E646578]
    LDI R1,0
    INC16 RP0
    ANDI R0,31
    LDI R1,0
    LDI R1,0
    LDI R1,0
    ST [c_6D757369635F696E646578+0],R0
L_180:
    LDI16 RP0,0
L_178:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_7265737061776E:
; C untitled.c:200  void respawn(void) {
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_187:
; C untitled.c:201  px=24; py=192; vy=0; camera=0; grounded=1; invulnerable=60;
    LDI16 RP0,0x0018
    ST16 [c_7078+0],RP0
    LDI16 RP0,0x00C0
    ST16 [c_7079+0],RP0
    LDI16 RP0,0x0000
    ST16 [c_7679+0],RP0
    LDI16 RP0,0x0000
    ST16 [c_63616D657261+0],RP0
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_67726F756E646564+0],R0
    LDI16 RP0,0x003C
    LDI R1,0
    ST [c_696E76756C6E657261626C65+0],R0
L_188:
    LDI16 RP0,0
L_186:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_73657475705F6C6576656C:
; C untitled.c:203  void setup_level(void) {
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_190:
; C untitled.c:204  collected=0; crystals=0; respawn();
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_636F6C6C6563746564+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6372797374616C73+0],R0
    CALL c_7265737061776E
; C untitled.c:205  enemy1=232; enemy2=416; dir1=1; dir2=-1;
    LDI16 RP0,0x00E8
    ST16 [c_656E656D7931+0],RP0
    LDI16 RP0,0x01A0
    ST16 [c_656E656D7932+0],RP0
    LDI16 RP0,0x0001
    ST16 [c_64697231+0],RP0
    LDI16 RP0,0xFFFF
    ST16 [c_64697232+0],RP0
; C untitled.c:206  draw_world(); clear_sprites();
    CALL c_647261775F776F726C64
    CALL c_636C6561725F73707269746573
L_191:
    LDI16 RP0,0
L_189:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_7469746C65:
; C untitled.c:208  void title(void) {
    LDI16 RP1,18
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_193:
; C untitled.c:209  state=0; level=0; draw_world(); clear_sprites();
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_7374617465+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6C6576656C+0],R0
    CALL c_647261775F776F726C64
    CALL c_636C6561725F73707269746573
; C untitled.c:210  text_at(14,7,"ASTER TRAIL");
    LDI16 RP0,0x000E
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0007
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_0
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
; C untitled.c:211  text_at(12,10,"ENERGY CRYSTALS");
    LDI16 RP0,0x000C
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_1
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
; C untitled.c:212  text_at(9,12,"ARROWS MOVE  Z JUMP");
    LDI16 RP0,0x0009
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000C
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_2
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
; C untitled.c:213  text_at(8,14,"COLLECT THREE PER STAGE");
    LDI16 RP0,0x0008
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000E
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_3
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
; C untitled.c:214  text_at(12,17,"PRESS ENTER");
    LDI16 RP0,0x000C
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0011
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_4
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
; C untitled.c:215  sprite(0,152,144,8,3,0);
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0098
    PUSH16 RP0
    LDI16 RP0,0x0090
    PUSH16 RP0
    LDI16 RP0,0x0008
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_737072697465
    ADJSP +12
L_194:
    LDI16 RP0,0
L_192:
    LDI16 RP1,18
    ADD16 RP3,RP1
    RET

c_73746172745F67616D65:
; C untitled.c:217  void start_game(void) {
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_196:
; C untitled.c:218  level=0; lives=3; state=1; setup_level();
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6C6576656C+0],R0
    LDI16 RP0,0x0003
    LDI R1,0
    ST [c_6C69766573+0],R0
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_7374617465+0],R0
    CALL c_73657475705F6C6576656C
L_197:
    LDI16 RP0,0
L_195:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_656E645F67616D65:
; C untitled.c:220  void end_game(uint8_t won) {
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_199:
; C untitled.c:221  state=won?2:3; (*(volatile uint8_t *)0xF108)=0; (*(volatile uint8_t *)0xF109)=0;
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    BEQ L_201
; relaxed conditional jump
    LDI16 RP0,0x0002
    JR L_202
L_201:
    LDI16 RP0,0x0003
L_202:
    LDI R1,0
    ST [c_7374617465+0],R0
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
; C untitled.c:222  clear_sprites(); draw_world();
    CALL c_636C6561725F73707269746573
    CALL c_647261775F776F726C64
; C untitled.c:223  if(won) text_at(10,9,"SIGNAL RESTORED");
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    BEQ L_203
; relaxed conditional jump
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0009
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_5
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    JR L_204
L_203:
; C untitled.c:224  else text_at(15,9,"SUIT LOST");
    LDI16 RP0,0x000F
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0009
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_6
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_204:
; C untitled.c:225  text_at(10,13,"PRESS ENTER TO RETRY");
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000D
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_7
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_200:
    LDI16 RP0,0
L_198:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_68757274:
; C untitled.c:227  void hurt(void) {
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_206:
; C untitled.c:228  if(!lives) return;
    LD R0,[c_6C69766573]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_208
; relaxed conditional jump
    LDI16 RP0,0
    JR L_205
L_208:
; C untitled.c:229  --lives; sound(2,HIT_NOTE);
    LD R0,[c_6C69766573]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [c_6C69766573+0],R0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_736F756E64
    ADJSP +4
; C untitled.c:230  if(!lives) { end_game(0); return; }
    LD R0,[c_6C69766573]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_210
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_656E645F67616D65
    ADJSP +2
    LDI16 RP0,0
    JR L_205
L_212:
L_210:
; C untitled.c:231  respawn();
    CALL c_7265737061776E
L_207:
    LDI16 RP0,0
L_205:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_64697374616E6365:
; C untitled.c:233  int distance(int a,int b) { if(a>b) return a-b; return b-a; }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_214:
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+2]
    CMP16 RP0,RP1
    BLE L_216
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+2]
    SUB16 RP0,RP1
    JR L_213
L_216:
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+0]
    SUB16 RP0,RP1
    JR L_213
L_215:
    LDI16 RP0,0
L_213:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_757064617465:
; C untitled.c:234  void update(uint8_t pad,uint8_t jump) {
    LDI16 RP1,15
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+1],R0
L_219:
L_221:
L_222:
L_223:
L_224:
L_225:
L_226:
L_227:
L_228:
; C untitled.c:237  if(invulnerable) --invulnerable;
    LD R0,[c_696E76756C6E657261626C65]
    LDI R1,0
    OR R0,R1
    BEQ L_229
; relaxed conditional jump
    LD R0,[c_696E76756C6E657261626C65]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [c_696E76756C6E657261626C65+0],R0
L_229:
; C untitled.c:238  if(pad&64) { if(px>2) px-=3; else px=0; face=32; ++walk; }
    LDXI R0,[RP3+0]
    LDI R1,0
    ANDI R0,64
    LDI R1,0
    OR R0,R1
    BEQ L_231
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BLE L_234
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0003
    SUB16 RP0,RP1
    ST16 [c_7078+0],RP0
    JR L_235
L_234:
    LDI16 RP0,0x0000
    ST16 [c_7078+0],RP0
L_235:
    LDI16 RP0,0x0020
    LDI R1,0
    ST [c_66616365+0],R0
    LD R0,[c_77616C6B]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    ST [c_77616C6B+0],R0
L_233:
L_231:
; C untitled.c:239  if(pad&128) { if(px<493) px+=3; face=0; ++walk; }
    LDXI R0,[RP3+0]
    LDI R1,0
    ANDI R0,128
    LDI R1,0
    OR R0,R1
    BEQ L_236
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x01ED
    CMP16 RP0,RP1
    BGE L_239
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    ST16 [c_7078+0],RP0
L_239:
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_66616365+0],R0
    LD R0,[c_77616C6B]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    ST [c_77616C6B+0],R0
L_238:
L_236:
; C untitled.c:240  if(jump && !previous_jump && grounded) { vy=-10; grounded=0; sound(2,JUMP_NOTE); }
    LDXI R0,[RP3+1]
    LDI R1,0
    OR R0,R1
    BEQ L_245
; relaxed conditional jump
    LD R0,[c_70726576696F75735F6A756D70]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_246
L_245:
    LDI16 RP0,0
L_246:
    OR R0,R1
    BEQ L_243
; relaxed conditional jump
    LD R0,[c_67726F756E646564]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_244
L_243:
    LDI16 RP0,0
L_244:
    OR R0,R1
    BEQ L_241
; relaxed conditional jump
    LDI16 RP0,0xFFF6
    ST16 [c_7679+0],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_67726F756E646564+0],R0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0006
    LDI R1,0
    PUSH16 RP0
    CALL c_736F756E64
    ADJSP +4
L_247:
L_241:
; C untitled.c:241  previous_jump=jump;
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    ST [c_70726576696F75735F6A756D70+0],R0
; C untitled.c:242  oldbottom=py+16; py+=vy; newbottom=py+16;
    LD16 RP0,[c_7079]
    LDI16 RP1,0x0010
    ADD16 RP0,RP1
    STXI16 [RP3+2],RP0
    LD16 RP0,[c_7079]
    LD16 RP1,[c_7679]
    ADD16 RP0,RP1
    ST16 [c_7079+0],RP0
    LD16 RP0,[c_7079]
    LDI16 RP1,0x0010
    ADD16 RP0,RP1
    STXI16 [RP3+4],RP0
; C untitled.c:243  center=px+8; col=(uint8_t)(center>>3);
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    LDI R1,0
    LDI R1,0
    STXI [RP3+8],R0
; C untitled.c:244  grounded=0;
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_67726F756E646564+0],R0
; C untitled.c:245  if(vy>=0) {
    LD16 RP0,[c_7679]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE +3
    JMP L_248
; C untitled.c:246  if(oldbottom<=176 && newbottom>=176 && ledge(col)) {
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x00B0
    CMP16 RP0,RP1
    BGT L_255
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x00B0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_256
L_255:
    LDI16 RP0,0
L_256:
    OR R0,R1
    BEQ L_253
; relaxed conditional jump
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6C65646765
    ADJSP +2
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_254
L_253:
    LDI16 RP0,0
L_254:
    OR R0,R1
    BEQ L_251
; relaxed conditional jump
; C untitled.c:247  py=160; vy=0; grounded=1;
    LDI16 RP0,0x00A0
    ST16 [c_7079+0],RP0
    LDI16 RP0,0x0000
    ST16 [c_7679+0],RP0
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_67726F756E646564+0],R0
L_257:
    JMP L_252
L_251:
; C untitled.c:248  } else if(oldbottom<=FLOOR && newbottom>=FLOOR && !hole(col)) {
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x00D0
    CMP16 RP0,RP1
    BGT L_262
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x00D0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_263
L_262:
    LDI16 RP0,0
L_263:
    OR R0,R1
    BEQ L_260
; relaxed conditional jump
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_686F6C65
    ADJSP +2
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_261
L_260:
    LDI16 RP0,0
L_261:
    OR R0,R1
    BEQ L_258
; relaxed conditional jump
; C untitled.c:249  py=192; vy=0; grounded=1;
    LDI16 RP0,0x00C0
    ST16 [c_7079+0],RP0
    LDI16 RP0,0x0000
    ST16 [c_7679+0],RP0
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_67726F756E646564+0],R0
L_264:
L_258:
L_252:
L_250:
L_248:
; C untitled.c:252  if(!grounded && vy<9) ++vy;
    LD R0,[c_67726F756E646564]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_267
; relaxed conditional jump
    LD16 RP0,[c_7679]
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_268
L_267:
    LDI16 RP0,0
L_268:
    OR R0,R1
    BEQ L_265
; relaxed conditional jump
    LD16 RP0,[c_7679]
    INC16 RP0
    ST16 [c_7679+0],RP0
L_265:
; C untitled.c:253  if(py>239) { hurt(); return; }
    LD16 RP0,[c_7079]
    LDI16 RP1,0x00EF
    CMP16 RP0,RP1
    BLE L_269
; relaxed conditional jump
    CALL c_68757274
    LDI16 RP0,0
    JMP L_218
L_271:
L_269:
; C untitled.c:254  enemy1+=dir1; enemy2+=dir2;
    LD16 RP0,[c_656E656D7931]
    LD16 RP1,[c_64697231]
    ADD16 RP0,RP1
    ST16 [c_656E656D7931+0],RP0
    LD16 RP0,[c_656E656D7932]
    LD16 RP1,[c_64697232]
    ADD16 RP0,RP1
    ST16 [c_656E656D7932+0],RP0
; C untitled.c:255  if(enemy1>=253) dir1=-1;
    LD16 RP0,[c_656E656D7931]
    LDI16 RP1,0x00FD
    CMP16 RP0,RP1
    BLT L_272
; relaxed conditional jump
    LDI16 RP0,0xFFFF
    ST16 [c_64697231+0],RP0
L_272:
; C untitled.c:256  if(enemy1<=226) dir1=1;
    LD16 RP0,[c_656E656D7931]
    LDI16 RP1,0x00E2
    CMP16 RP0,RP1
    BGT L_274
; relaxed conditional jump
    LDI16 RP0,0x0001
    ST16 [c_64697231+0],RP0
L_274:
; C untitled.c:257  if(enemy2>=434) dir2=-1;
    LD16 RP0,[c_656E656D7932]
    LDI16 RP1,0x01B2
    CMP16 RP0,RP1
    BLT L_276
; relaxed conditional jump
    LDI16 RP0,0xFFFF
    ST16 [c_64697232+0],RP0
L_276:
; C untitled.c:258  if(enemy2<=410) dir2=1;
    LD16 RP0,[c_656E656D7932]
    LDI16 RP1,0x019A
    CMP16 RP0,RP1
    BGT L_278
; relaxed conditional jump
    LDI16 RP0,0x0001
    ST16 [c_64697232+0],RP0
L_278:
; C untitled.c:259  if(!invulnerable && py>181 && (distance(px+5,enemy1)<10 || distance(px+5,enemy2)<10)) { hurt(); return; }
    LD R0,[c_696E76756C6E657261626C65]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_284
; relaxed conditional jump
    LD16 RP0,[c_7079]
    LDI16 RP1,0x00B5
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_285
L_284:
    LDI16 RP0,0
L_285:
    OR R0,R1
    BEQ L_282
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0005
    ADD16 RP0,RP1
    PUSH16 RP0
    LD16 RP0,[c_656E656D7931]
    PUSH16 RP0
    CALL c_64697374616E6365
    ADJSP +4
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BLT L_286
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0005
    ADD16 RP0,RP1
    PUSH16 RP0
    LD16 RP0,[c_656E656D7932]
    PUSH16 RP0
    CALL c_64697374616E6365
    ADJSP +4
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_287
L_286:
    LDI16 RP0,1
L_287:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_283
L_282:
    LDI16 RP0,0
L_283:
    OR R0,R1
    BEQ L_280
; relaxed conditional jump
    CALL c_68757274
    LDI16 RP0,0
    JMP L_218
L_288:
L_280:
; C untitled.c:260  mask=1;
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+10],R0
; C untitled.c:261  for(i=0;i<5;++i) {
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+9],R0
    JMP L_293
L_290:
; C untitled.c:262  gx=(int)gem_column[i]<<3; gy=gem_y[i];
    LDI16 RP0,c_67656D5F636F6C756D6E
    LDXI R2,[RP3+9]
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
    STXI16 [RP3+11],RP0
    LDI16 RP0,c_67656D5F79
    LDXI R2,[RP3+9]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    STXI16 [RP3+13],RP0
; C untitled.c:263  if(!(mask&collected) && distance(px+4,gx)<12 && distance(py+4,gy)<12) {
    LDXI R0,[RP3+10]
    LDI R1,0
    LD R2,[c_636F6C6C6563746564]
    LDI R3,0
    AND R0,R2
    AND R1,R3
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_299
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+11]
    PUSH16 RP0
    CALL c_64697374616E6365
    ADJSP +4
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_300
L_299:
    LDI16 RP0,0
L_300:
    OR R0,R1
    BEQ L_297
; relaxed conditional jump
    LD16 RP0,[c_7079]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+13]
    PUSH16 RP0
    CALL c_64697374616E6365
    ADJSP +4
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_298
L_297:
    LDI16 RP0,0
L_298:
    OR R0,R1
    BEQ L_295
; relaxed conditional jump
; C untitled.c:264  collected|=mask; ++crystals; sound(2,GEM_NOTE);
    LD R0,[c_636F6C6C6563746564]
    LDI R1,0
    LDXI R2,[RP3+10]
    LDI R3,0
    OR R0,R2
    OR R1,R3
    LDI R1,0
    ST [c_636F6C6C6563746564+0],R0
    LD R0,[c_6372797374616C73]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    ST [c_6372797374616C73+0],R0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000F
    LDI R1,0
    PUSH16 RP0
    CALL c_736F756E64
    ADJSP +4
L_301:
L_295:
; C untitled.c:266  mask=(uint8_t)(mask<<1);
    LDXI R0,[RP3+10]
    LDI R1,0
    SHL R0
    RCL R1
    LDI R1,0
    LDI R1,0
    STXI [RP3+10],R0
L_294:
L_291:
; C untitled.c:261  for(i=0;i<5;++i) {
    LDXI R0,[RP3+9]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+9],R0
L_293:
    LDXI R0,[RP3+9]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BGE +3
    JMP L_290
L_292:
L_289:
; C untitled.c:268  if(px>=480 && crystals>=3) {
    LD16 RP0,[c_7078]
    LDI16 RP1,0x01E0
    CMP16 RP0,RP1
    BLT L_304
; relaxed conditional jump
    LD R0,[c_6372797374616C73]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_305
L_304:
    LDI16 RP0,0
L_305:
    OR R0,R1
    BEQ L_302
; relaxed conditional jump
; C untitled.c:269  if(level==2) { end_game(1); return; }
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_307
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_656E645F67616D65
    ADJSP +2
    LDI16 RP0,0
    JR L_218
L_309:
L_307:
; C untitled.c:270  ++level; setup_level(); return;
    LD R0,[c_6C6576656C]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    ST [c_6C6576656C+0],R0
    CALL c_73657475705F6C6576656C
    LDI16 RP0,0
    JR L_218
L_306:
L_302:
; C untitled.c:272  camera=px-144; if(camera<0) camera=0; if(camera>192) camera=192;
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0090
    SUB16 RP0,RP1
    ST16 [c_63616D657261+0],RP0
    LD16 RP0,[c_63616D657261]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_310
; relaxed conditional jump
    LDI16 RP0,0x0000
    ST16 [c_63616D657261+0],RP0
L_310:
    LD16 RP0,[c_63616D657261]
    LDI16 RP1,0x00C0
    CMP16 RP0,RP1
    BLE L_312
; relaxed conditional jump
    LDI16 RP0,0x00C0
    ST16 [c_63616D657261+0],RP0
L_312:
L_220:
    LDI16 RP0,0
L_218:
    LDI16 RP1,15
    ADD16 RP3,RP1
    RET

c_72656E646572:
; C untitled.c:274  void render(void) {
    LDI16 RP1,18
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_315:
L_317:
L_318:
L_319:
L_320:
L_321:
; C untitled.c:277  (*(volatile uint8_t *)0xF108)=(uint8_t)camera; (*(volatile uint8_t *)0xF109)=(uint8_t)((uint16_t)camera>>8);
    LDI16 RP0,0xF108
    PUSH16 RP0
    LD16 RP0,[c_63616D657261]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF109
    PUSH16 RP0
    LD16 RP0,[c_63616D657261]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C untitled.c:278  pat=8; if(walk&8) pat=12;
    LDI16 RP0,0x0008
    LDI R1,0
    STXI [RP3+2],R0
    LD R0,[c_77616C6B]
    LDI R1,0
    ANDI R0,8
    LDI R1,0
    OR R0,R1
    BEQ L_322
; relaxed conditional jump
    LDI16 RP0,0x000C
    LDI R1,0
    STXI [RP3+2],R0
L_322:
; C untitled.c:279  show=3; if(invulnerable && (tick&4)) show=0;
    LDI16 RP0,0x0003
    LDI R1,0
    STXI [RP3+3],R0
    LD R0,[c_696E76756C6E657261626C65]
    LDI R1,0
    OR R0,R1
    BEQ L_326
; relaxed conditional jump
    LD R0,[c_7469636B]
    LDI R1,0
    ANDI R0,4
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_327
L_326:
    LDI16 RP0,0
L_327:
    OR R0,R1
    BEQ L_324
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
L_324:
; C untitled.c:280  sprite(0,px-camera,py,pat,show,face);
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[c_7078]
    LD16 RP1,[c_63616D657261]
    SUB16 RP0,RP1
    PUSH16 RP0
    LD16 RP0,[c_7079]
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_66616365]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_737072697465
    ADJSP +12
; C untitled.c:281  sprite(1,enemy1-camera,200,16,1,0);
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[c_656E656D7931]
    LD16 RP1,[c_63616D657261]
    SUB16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00C8
    PUSH16 RP0
    LDI16 RP0,0x0010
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
; C untitled.c:282  sprite(2,enemy2-camera,200,16,1,0);
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[c_656E656D7932]
    LD16 RP1,[c_63616D657261]
    SUB16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00C8
    PUSH16 RP0
    LDI16 RP0,0x0010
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
; C untitled.c:283  mask=1;
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+1],R0
; C untitled.c:284  for(i=0;i<5;++i) {
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_332
L_329:
; C untitled.c:285  gx=(int)gem_column[i]<<3;
    LDI16 RP0,c_67656D5F636F6C756D6E
    LDXI R2,[RP3+0]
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
    STXI16 [RP3+4],RP0
; C untitled.c:286  show=1; if(mask&collected) show=0;
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+3],R0
    LDXI R0,[RP3+1]
    LDI R1,0
    LD R2,[c_636F6C6C6563746564]
    LDI R3,0
    AND R0,R2
    AND R1,R3
    OR R0,R1
    BEQ L_334
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
L_334:
; C untitled.c:287  sprite((uint8_t)(3+i),gx-camera,gem_y[i],17,show,0);
    LDI16 RP0,0x0003
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LD16 RP1,[c_63616D657261]
    SUB16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_67656D5F79
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0011
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_737072697465
    ADJSP +12
; C untitled.c:288  mask=(uint8_t)(mask<<1);
    LDXI R0,[RP3+1]
    LDI R1,0
    SHL R0
    RCL R1
    LDI R1,0
    LDI R1,0
    STXI [RP3+1],R0
L_333:
L_330:
; C untitled.c:284  for(i=0;i<5;++i) {
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_332:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BGE +3
    JMP L_329
L_331:
L_328:
; C untitled.c:290  show=1; if(crystals<3 && (tick&8)) show=0;
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+3],R0
    LD R0,[c_6372797374616C73]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BGE L_338
; relaxed conditional jump
    LD R0,[c_7469636B]
    LDI R1,0
    ANDI R0,8
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_339
L_338:
    LDI16 RP0,0
L_339:
    OR R0,R1
    BEQ L_336
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
L_336:
; C untitled.c:291  sprite(8,496-camera,194,18,show,0);
    LDI16 RP0,0x0008
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x01F0
    LD16 RP1,[c_63616D657261]
    SUB16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00C2
    PUSH16 RP0
    LDI16 RP0,0x0012
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_737072697465
    ADJSP +12
; C untitled.c:292  sprite(9,8,8,glyph('L'),1,0);
    LDI16 RP0,0x0009
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0008
    PUSH16 RP0
    LDI16 RP0,0x0008
    PUSH16 RP0
    LDI16 RP0,0x004C
    LDI R1,0
    PUSH16 RP0
    CALL c_676C797068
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
; C untitled.c:293  sprite(10,16,8,(uint8_t)(59+level),1,0);
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0010
    PUSH16 RP0
    LDI16 RP0,0x0008
    PUSH16 RP0
    LDI16 RP0,0x003B
    LD R2,[c_6C6576656C]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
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
; C untitled.c:294  sprite(11,52,8,17,1,0);
    LDI16 RP0,0x000B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0034
    PUSH16 RP0
    LDI16 RP0,0x0008
    PUSH16 RP0
    LDI16 RP0,0x0011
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
; C untitled.c:295  sprite(12,62,8,(uint8_t)(58+crystals),1,0);
    LDI16 RP0,0x000C
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x003E
    PUSH16 RP0
    LDI16 RP0,0x0008
    PUSH16 RP0
    LDI16 RP0,0x003A
    LD R2,[c_6372797374616C73]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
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
; C untitled.c:296  sprite(13,100,8,19,1,0);
    LDI16 RP0,0x000D
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0064
    PUSH16 RP0
    LDI16 RP0,0x0008
    PUSH16 RP0
    LDI16 RP0,0x0013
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
; C untitled.c:297  sprite(14,110,8,(uint8_t)(58+lives),1,0);
    LDI16 RP0,0x000E
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x006E
    PUSH16 RP0
    LDI16 RP0,0x0008
    PUSH16 RP0
    LDI16 RP0,0x003A
    LD R2,[c_6C69766573]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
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
L_316:
    LDI16 RP0,0
L_314:
    LDI16 RP1,18
    ADD16 RP3,RP1
    RET

c_6D61696E:
; C untitled.c:299  int main(void) {
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_341:
L_343:
L_344:
L_345:
L_346:
; C untitled.c:301  (*(volatile uint8_t *)0xF100)=0; (*(volatile uint8_t *)0xF107)=1; load_art();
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
    CALL c_6C6F61645F617274
; C untitled.c:302  (*(volatile uint8_t *)0xF200)=1; (*(volatile uint8_t *)0xF201)=230;
    LDI16 RP0,0xF200
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF201
    PUSH16 RP0
    LDI16 RP0,0x00E6
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C untitled.c:303  voice(0,190,92,16,35); voice(1,128,172,32,55); voice(2,185,128,48,65);
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x00BE
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x005C
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0010
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0023
    LDI R1,0
    PUSH16 RP0
    CALL c_766F696365
    ADJSP +10
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0080
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x00AC
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0037
    LDI R1,0
    PUSH16 RP0
    CALL c_766F696365
    ADJSP +10
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x00B9
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0080
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0030
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0041
    LDI R1,0
    PUSH16 RP0
    CALL c_766F696365
    ADJSP +10
; C untitled.c:304  title();
    CALL c_7469746C65
; C untitled.c:305  while(1) {
    JMP L_351
L_348:
; C untitled.c:306  while(VSTAT&1) {}
    JR L_357
L_354:
L_358:
L_355:
L_357:
    LDI16 RP0,0xF101
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    OR R0,R1
    BNE L_354
; relaxed conditional jump
L_356:
L_353:
; C untitled.c:307  while(!(VSTAT&1)) {}
    JR L_363
L_360:
L_364:
L_361:
L_363:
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
    BNE L_360
; relaxed conditional jump
L_362:
L_359:
; C untitled.c:308  ++tick; music();
    LD R0,[c_7469636B]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    ST [c_7469636B+0],R0
    CALL c_6D75736963
; C untitled.c:309  pad=(*(volatile uint8_t *)0xF410); high=(*(volatile uint8_t *)0xF411);
    LDI16 RP0,0xF410
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+0],R0
    LDI16 RP0,0xF411
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+1],R0
; C untitled.c:310  jump=(uint8_t)((pad&17)||(high&1)); start=(uint8_t)(pad&8);
    LDXI R0,[RP3+0]
    LDI R1,0
    ANDI R0,17
    LDI R1,0
    OR R0,R1
    BNE L_365
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_366
L_365:
    LDI16 RP0,1
L_366:
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
    LDXI R0,[RP3+0]
    LDI R1,0
    ANDI R0,8
    LDI R1,0
    LDI R1,0
    LDI R1,0
    STXI [RP3+3],R0
; C untitled.c:311  if(state==1) {
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_367
; relaxed conditional jump
; C untitled.c:312  update(pad,jump);
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_757064617465
    ADJSP +4
; C untitled.c:313  if(state==1) render();
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_370
; relaxed conditional jump
    CALL c_72656E646572
L_370:
L_369:
    JR L_368
L_367:
; C untitled.c:314  } else if(start && !previous_start) start_game();
    LDXI R0,[RP3+3]
    LDI R1,0
    OR R0,R1
    BEQ L_374
; relaxed conditional jump
    LD R0,[c_70726576696F75735F7374617274]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_375
L_374:
    LDI16 RP0,0
L_375:
    OR R0,R1
    BEQ L_372
; relaxed conditional jump
    CALL c_73746172745F67616D65
L_372:
L_368:
; C untitled.c:315  previous_start=start;
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    ST [c_70726576696F75735F7374617274+0],R0
L_352:
L_349:
L_351:
; C untitled.c:305  while(1) {
    LDI16 RP0,0x0001
    OR R0,R1
    BEQ +3
    JMP L_348
L_350:
L_347:
; C untitled.c:317  return 0;
    LDI16 RP0,0x0000
    JR L_340
L_342:
    LDI16 RP0,0
L_340:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
str_0:
    .byte 65,83,84,69,82,32,84,82,65,73,76,0
str_1:
    .byte 69,78,69,82,71,89,32,67,82,89,83,84,65,76,83,0
str_2:
    .byte 65,82,82,79,87,83,32,77,79,86,69,32,32,90,32,74
    .byte 85,77,80,0
str_3:
    .byte 67,79,76,76,69,67,84,32,84,72,82,69,69,32,80,69
    .byte 82,32,83,84,65,71,69,0
str_4:
    .byte 80,82,69,83,83,32,69,78,84,69,82,0
str_5:
    .byte 83,73,71,78,65,76,32,82,69,83,84,79,82,69,68,0
str_6:
    .byte 83,85,73,84,32,76,79,83,84,0
str_7:
    .byte 80,82,69,83,83,32,69,78,84,69,82,32,84,79,32,82
    .byte 69,84,82,89,0
init_0:
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .byte 0,0,0,0,0,0,0,0,0,9,0,0,0,0,0,0
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .byte 0,0,0,0,0,0,32,0,0,2,34,0,0,34,34,32
    .byte 2,34,34,34,34,34,34,34,34,34,34,34,34,34,34,34
    .byte 119,119,119,119,102,102,102,102,85,69,85,69,84,84,69,84
    .byte 68,85,84,69,69,69,68,84,85,84,69,68,68,68,68,68
    .byte 68,68,84,68,69,68,68,84,68,84,84,68,84,68,69,69
    .byte 68,69,68,68,69,68,68,84,68,84,68,69,68,68,84,68
    .byte 187,187,187,187,170,170,170,170,165,165,90,90,85,85,85,85
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .byte 51,51,51,51,51,51,51,51,51,51,51,51,51,51,51,35
    .byte 51,51,51,51,51,51,51,51,50,51,51,51,51,51,51,51
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,9,0,0
    .byte 0,153,144,0,0,9,0,0,0,0,0,0,0,0,0,0
    .byte 0,0,0,0,0,0,11,187,0,0,184,136,0,11,136,221
    .byte 0,11,141,217,0,11,136,221,0,0,184,136,0,0,11,187
    .byte 0,0,0,0,187,176,0,0,136,139,0,0,221,136,176,0
    .byte 157,136,176,0,221,136,176,0,136,139,0,0,187,176,0,0
    .byte 0,0,6,102,0,0,107,102,0,11,107,102,0,11,6,187
    .byte 0,0,6,102,0,0,11,176,0,0,11,176,0,0,187,176
    .byte 102,96,0,0,102,182,0,0,102,182,176,0,187,96,11,0
    .byte 102,96,0,0,11,176,0,0,11,176,0,0,11,187,0,0
    .byte 0,0,0,0,0,0,11,187,0,0,184,136,0,11,136,221
    .byte 0,11,141,217,0,11,136,221,0,0,184,136,0,0,11,187
    .byte 0,0,0,0,187,176,0,0,136,139,0,0,221,136,176,0
    .byte 157,136,176,0,221,136,176,0,136,139,0,0,187,176,0,0
    .byte 0,0,6,102,0,0,107,102,0,11,107,102,0,11,6,187
    .byte 0,0,6,102,0,0,11,176,0,0,187,0,0,11,176,0
    .byte 102,96,0,0,102,182,0,0,102,182,176,0,187,96,11,0
    .byte 102,96,0,0,11,176,0,0,0,187,0,0,0,11,176,0
    .byte 0,0,0,0,0,204,204,0,12,68,68,192,196,228,78,76
    .byte 196,68,68,76,12,204,204,192,0,192,12,0,12,0,0,192
    .byte 0,14,0,0,0,238,224,0,14,233,238,0,238,153,158,224
    .byte 14,233,238,0,0,238,224,0,0,14,0,0,0,0,0,0
    .byte 0,11,176,0,0,185,155,0,11,153,153,176,187,153,153,187
    .byte 11,153,153,176,0,185,155,0,0,11,176,0,0,10,160,0
    .byte 0,0,0,0,0,204,12,192,12,204,204,204,12,204,204,204
    .byte 0,204,204,192,0,12,204,0,0,0,192,0,0,0,0,0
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
    .byte 35,1,53,2,70,3,87,4,52,4,85,6,134,9,200,13
    .byte 171,4,253,15,134,4,254,8,102,13,239,13,229,15,255,15
    .byte 19,2,36,3,54,5,71,7,52,4,69,7,118,10,186,15
    .byte 171,4,253,15,134,4,254,8,102,13,239,13,229,15,255,15
    .byte 36,1,53,2,88,3,138,5,69,3,103,5,154,7,239,12
    .byte 171,4,253,15,134,4,254,8,102,13,239,13,229,15,255,15
init_3:
    .byte 0,0,0,154,178,0,122,200,0,7,225,0,154,11,1,53
    .byte 101,1,52,23,2,81,162,2,106,202,2,231,33,3,26,132
    .byte 3,160,185,3,105,46,4,126,177,4,161,68,5,211,148,5
init_4:
    .byte 8,10,12,10,9,11,13,11,10,12,14,12,9,11,13,7
    .byte 8,10,15,12,9,11,13,11,10,12,14,10,7,9,12,0
init_5:
    .byte 1,1,2,2,3,3,4,4,1,1,2,2,3,3,4,4
init_6:
    .byte 8,12,27,31,51
init_7:
    .byte 194,164,194,164,194
