; AHN-8 C relocatable module
.extern c_61686E385F7370726974655F736574
.extern c_626F73735F75706C6F6164
.global c_67726170686963735F696E6974
.extern c_656666656374735F64726177
.global c_67726170686963735F656666656374
.global c_67726170686963735F6C6576656C5F62616E6E6572
.global c_67726170686963735F6672616D65
.global c_67726170686963735F737461747573
.global c_67726170686963735F6D657373616765
.global c_67726170686963735F7469746C65
.global c_6269746D61705F74657874
.global c_646563696D616C
.extern c_67726170686963735F7469746C655F776F726473
.extern c_62616E6E65725F72656E646572
.extern c_67726170686963735F75706C6F6164
.global c_737461725F64617461
.global c_74696C655F6D6170
.global c_70616C65747465
.global c_7469746C655F6368617273
.global c_7469746C655F726F7773
.global c_636869636B656E5F736F75726365
.global c_636869636B656E5F636F6C6F7273
.extern c_736869656C64
.extern c_636869636B656E73
.extern c_73686F7473
.extern c_64726F7073
.extern c_706C617965725F78
.extern c_6C6576656C
.extern c_6C69766573
.extern c_6D6F6465
.extern c_696E76756C6E
.extern c_73636F7265
.extern c_7469636B
.extern c_636F6D626F
.extern c_636F6D626F5F74696D65
.extern c_626F6E75735F74696D65
.extern c_626F73735F6870
.extern c_626F73735F7761726E696E67
.extern c_626F73735F6B696E64
.extern c_626F73735F78
.extern c_626F73735F79
.extern c_7472616E736974696F6E
.section .bss
g_oldx_0:
.space 84
g_oldy_84:
.space 84
g_oldtile_168:
.space 84
g_oldon_252:
.space 42
g_lastlevel_294:
.space 1
g_lastlives_295:
.space 1
g_banner_on_296:
.space 1
g_lastscore_297:
.space 2
g_lastcombo_299:
.space 1
g_lastmeter_300:
.space 1
g_lastbonus_301:
.space 1
g_lastboss_302:
.space 1
g_lastwarning_303:
.space 1
c_737461725F64617461:
.space 561
g_glyph_chars_865:
.space 38
g_glyph_data_903:
.space 296
g_pixel_pair_1199:
.space 4
c_74696C655F6D6170:
.space 76
c_70616C65747465:
.space 32
g_shape_1311:
.space 8
c_7469746C655F6368617273:
.space 10
c_7469746C655F726F7773:
.space 63
c_636869636B656E5F736F75726365:
.space 8
c_636869636B656E5F636F6C6F7273:
.space 4
.section .text
__module_init:
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
; C graphics.c:44  const uint8_t star_data[561]={195,12,160,134,14,176,37,15,11,38,15,43,119,15,160,198,15,176,139,16,16,208,16,32,51,18,16
    LDI16 RP0,c_737461725F64617461
    LDI16 RP1,init_0
    LDI16 RP2,561
    PUSH16 RP3
L_1:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_1
    POP16 RP3
; C graphics.c:46  static const char glyph_chars[]="0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ ";
    LDI16 RP0,g_glyph_chars_865
    LDI16 RP1,init_1
    LDI16 RP2,38
    PUSH16 RP3
L_2:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_2
    POP16 RP3
; C graphics.c:47  static const uint8_t glyph_data[296]={28,34,38,42,50,34,28,0,8,24,8,8,8,8,28,0,28,34,2,4,8,16,62,0,60,2,2,28,2,2,60,0,4,
    LDI16 RP0,g_glyph_data_903
    LDI16 RP1,init_2
    LDI16 RP2,296
    PUSH16 RP3
L_3:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_3
    POP16 RP3
; C graphics.c:48  static const uint8_t pixel_pair[4]={0,1,16,17};
    LDI16 RP0,g_pixel_pair_1199
    LDI16 RP1,init_3
    LDI16 RP2,4
    PUSH16 RP3
L_4:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_4
    POP16 RP3
; C graphics.c:76  const uint8_t tile_map[76]={8,0,9,1,10,2,11,3,12,4,13,5,14,6,15,7,4,8,16,0,17,1,18,9,19,3,20,4,21,5,22,10,23,11,24,12,28
    LDI16 RP0,c_74696C655F6D6170
    LDI16 RP1,init_4
    LDI16 RP2,76
    PUSH16 RP3
L_5:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_5
    POP16 RP3
; C graphics.c:78  const uint16_t palette[16]={0x000,0xFFF,0xFDE,0xF90,0x0BF,0x08A,0xFFE,0xA63,0xE94,0xF33,0x667,0x334,0xF45,0x657,0x9FF,0x
    LDI16 RP0,c_70616C65747465
    LDI16 RP1,init_5
    LDI16 RP2,32
    PUSH16 RP3
L_6:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_6
    POP16 RP3
; C graphics.c:83  static const uint8_t shape[8]={0,102,255,255,126,60,24,0};
    LDI16 RP0,g_shape_1311
    LDI16 RP1,init_6
    LDI16 RP2,8
    PUSH16 RP3
L_7:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_7
    POP16 RP3
; C graphics.c:139  const char title_chars[]="SPACEHIKN";
    LDI16 RP0,c_7469746C655F6368617273
    LDI16 RP1,init_7
    LDI16 RP2,10
    PUSH16 RP3
L_8:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_8
    POP16 RP3
; C graphics.c:140  const uint8_t title_rows[63]={31,16,16,31,1,1,31,30,17,17,30,16,16,16,14,17,17,31,17,17,17,15,16,16,16,16,16,15,31,16,16
    LDI16 RP0,c_7469746C655F726F7773
    LDI16 RP1,init_8
    LDI16 RP2,63
    PUSH16 RP3
L_9:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_9
    POP16 RP3
; C graphics.c:155  const uint8_t chicken_source[8]={0,1,2,3,0,1,9,3};
    LDI16 RP0,c_636869636B656E5F736F75726365
    LDI16 RP1,init_9
    LDI16 RP2,8
    PUSH16 RP3
L_10:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_10
    POP16 RP3
; C graphics.c:157  const uint8_t chicken_colors[4]={9,4,10,3};
    LDI16 RP0,c_636869636B656E5F636F6C6F7273
    LDI16 RP1,init_10
    LDI16 RP2,4
    PUSH16 RP3
L_11:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_11
    POP16 RP3
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_67726170686963735F696E6974:
; C game.h:29  void graphics_init(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_13:
L_15:
; C graphics.c:160  void graphics_init(void){uint8_t i;banner_on=0;lastlevel=255;lastlives=255;lastscore=65535;lastcombo=255;lastmeter=255;l
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_banner_on_296+0],R0
    LDI16 RP0,0x00FF
    LDI R1,0
    ST [g_lastlevel_294+0],R0
    LDI16 RP0,0x00FF
    LDI R1,0
    ST [g_lastlives_295+0],R0
    LDI16 RP0,0xFFFF
    ST16 [g_lastscore_297+0],RP0
    LDI16 RP0,0x00FF
    LDI R1,0
    ST [g_lastcombo_299+0],R0
    LDI16 RP0,0x00FF
    LDI R1,0
    ST [g_lastmeter_300+0],R0
    LDI16 RP0,0x00FF
    LDI R1,0
    ST [g_lastbonus_301+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_lastboss_302+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_lastwarning_303+0],R0
; C graphics.c:161  for(i=0;i<42;i++)oldon[i]=0;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JR L_20
L_17:
    LDI16 RP0,g_oldon_252
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_18:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
L_20:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x002A
    CMP16 RP0,RP1
    BLT L_17
; relaxed conditional jump
L_19:
L_16:
; C graphics.c:162  graphics_upload();boss_upload();
    CALL c_67726170686963735F75706C6F6164
    CALL c_626F73735F75706C6F6164
L_14:
    LDI16 RP0,0
L_12:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_67726170686963735F656666656374:
; C game.h:34  void graphics_effect(uint8_t i,int16_t x,int16_t y,uint16_t tile,uint8_t on);
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+10]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+8]
    STXI16 [RP3+1],RP0
    LDS16 RP0,[SP+6]
    STXI16 [RP3+3],RP0
    LDS16 RP0,[SP+4]
    STXI16 [RP3+5],RP0
    LDS16 RP0,[SP+2]
    STXI [RP3+7],R0
L_22:
; C graphics.c:151  void graphics_effect(uint8_t i,int16_t x,int16_t y,uint16_t tile,uint8_t on){sprite(33+i,x,y,tile,on);}
    LDI16 RP0,0x0021
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    PUSH16 RP0
    LDXI16 RP0,[RP3+5]
    PUSH16 RP0
    LDXI R0,[RP3+7]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_sprite_78
    ADJSP +10
L_23:
    LDI16 RP0,0
L_21:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

c_67726170686963735F6C6576656C5F62616E6E6572:
; C game.h:35  void graphics_level_banner(uint8_t show);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_25:
; C graphics.c:153  void graphics_level_banner(uint8_t show){if(show==banner_on)return;banner_on=show;banner_render(show);}
    LDXI R0,[RP3+0]
    LDI R1,0
    LD R2,[g_banner_on_296]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_27
; relaxed conditional jump
    LDI16 RP0,0
    JR L_24
L_27:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [g_banner_on_296+0],R0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_62616E6E65725F72656E646572
    ADJSP +2
L_26:
    LDI16 RP0,0
L_24:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_67726170686963735F6672616D65:
; C game.h:37  void graphics_frame(void);
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_30:
L_32:
L_33:
; C graphics.c:126  for(i=0;i<CHICKENS;i++){
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_38
L_35:
; C graphics.c:127  if(boss_hp&&i<4){sprite(i,boss_x+(i&1)*16,boss_y+(i>>1)*16,0x8068+(uint16_t)i*4,3);continue;}
    LD R0,[c_626F73735F6870]
    LDI R1,0
    OR R0,R1
    BEQ L_42
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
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
    BNE +3
    JMP L_40
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[c_626F73735F78]
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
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
    LD16 RP0,[c_626F73735F79]
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    SAR R1
    RCR R0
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
    LDI16 RP0,0x8068
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    CALL fn_sprite_78
    ADJSP +10
    JMP L_36
L_44:
L_40:
; C graphics.c:128  if(chickens[i].kind)tile=0x8048+(uint16_t)(chickens[i].kind-1)*8+((tick&8)?4:0);
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,6
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_45
; relaxed conditional jump
    LDI16 RP0,0x8048
    PUSH16 RP0
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,6
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    DEC16 RP0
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
    LD16 RP0,[c_7469636B]
    ANDI R0,8
    LDI R1,0
    OR R0,R1
    BEQ L_47
; relaxed conditional jump
    LDI16 RP0,0x0004
    JR L_48
L_47:
    LDI16 RP0,0x0000
L_48:
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+1],RP0
    JR L_46
L_45:
; C graphics.c:129  else tile=(tick&8)?0x8010:0x8008;
    LD16 RP0,[c_7469636B]
    ANDI R0,8
    LDI R1,0
    OR R0,R1
    BEQ L_49
; relaxed conditional jump
    LDI16 RP0,0x8010
    JR L_50
L_49:
    LDI16 RP0,0x8008
L_50:
    STXI16 [RP3+1],RP0
L_46:
; C graphics.c:130  sprite(i,chickens[i].x,chickens[i].y,tile,chickens[i].alive?3:0);
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,4
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_51
; relaxed conditional jump
    LDI16 RP0,0x0003
    JR L_52
L_51:
    LDI16 RP0,0x0000
L_52:
    LDI R1,0
    PUSH16 RP0
    CALL fn_sprite_78
    ADJSP +10
L_39:
L_36:
; C graphics.c:126  for(i=0;i<CHICKENS;i++){
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
L_38:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BGE +3
    JMP L_35
L_37:
L_34:
; C graphics.c:132  sprite(12,player_x,206,(tick&4)?0x8014:0x800C,((mode==1||mode==4)&&(!invuln||(tick&2)||transition))?3:0);
    LDI16 RP0,0x000C
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[c_706C617965725F78]
    PUSH16 RP0
    LDI16 RP0,0x00CE
    PUSH16 RP0
    LD16 RP0,[c_7469636B]
    ANDI R0,4
    LDI R1,0
    OR R0,R1
    BEQ L_53
; relaxed conditional jump
    LDI16 RP0,0x8014
    JR L_54
L_53:
    LDI16 RP0,0x800C
L_54:
    PUSH16 RP0
    LD R0,[c_6D6F6465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BEQ L_59
; relaxed conditional jump
    LD R0,[c_6D6F6465]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_60
L_59:
    LDI16 RP0,1
L_60:
    OR R0,R1
    BEQ L_57
; relaxed conditional jump
    LD R0,[c_696E76756C6E]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_63
; relaxed conditional jump
    LD16 RP0,[c_7469636B]
    ANDI R0,2
    LDI R1,0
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
    LD R0,[c_7472616E736974696F6E]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_62
L_61:
    LDI16 RP0,1
L_62:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_58
L_57:
    LDI16 RP0,0
L_58:
    OR R0,R1
    BEQ L_55
; relaxed conditional jump
    LDI16 RP0,0x0003
    JR L_56
L_55:
    LDI16 RP0,0x0000
L_56:
    LDI R1,0
    PUSH16 RP0
    CALL fn_sprite_78
    ADJSP +10
; C graphics.c:133  for(i=0;i<SHOTS;i++)sprite(13+i,shots[i].x,shots[i].y,0x8004,shots[i].active?1:0);
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_69
L_66:
    LDI16 RP0,0x000D
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_73686F7473
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,c_73686F7473
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,0x8004
    PUSH16 RP0
    LDI16 RP0,c_73686F7473
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,4
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_70
; relaxed conditional jump
    LDI16 RP0,0x0001
    JR L_71
L_70:
    LDI16 RP0,0x0000
L_71:
    LDI R1,0
    PUSH16 RP0
    CALL fn_sprite_78
    ADJSP +10
L_67:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
L_69:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BGE +3
    JMP L_66
L_68:
L_65:
; C graphics.c:134  for(i=0;i<DROPS;i++)sprite(25+i,drops[i].x,drops[i].y,drops[i].type>=2?0x8030+(drops[i].type-2)*4:(drops[i].type?0x801C:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_76
L_73:
    LDI16 RP0,0x0019
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,5
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BLT L_77
; relaxed conditional jump
    LDI16 RP0,0x8030
    PUSH16 RP0
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,5
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    DEC16 RP0
    DEC16 RP0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    JR L_78
L_77:
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,5
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_79
; relaxed conditional jump
    LDI16 RP0,0x801C
    JR L_80
L_79:
    LDI16 RP0,0x8018
L_80:
L_78:
    PUSH16 RP0
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,4
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_81
; relaxed conditional jump
    LDI16 RP0,0x0003
    JR L_82
L_81:
    LDI16 RP0,0x0000
L_82:
    LDI R1,0
    PUSH16 RP0
    CALL fn_sprite_78
    ADJSP +10
L_74:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
L_76:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE +3
    JMP L_73
L_75:
L_72:
; C graphics.c:135  sprite(41,player_x,206,0x8044,(shield&&mode==1)?3:0);
    LDI16 RP0,0x0029
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[c_706C617965725F78]
    PUSH16 RP0
    LDI16 RP0,0x00CE
    PUSH16 RP0
    LDI16 RP0,0x8044
    PUSH16 RP0
    LD R0,[c_736869656C64]
    LDI R1,0
    OR R0,R1
    BEQ L_85
; relaxed conditional jump
    LD R0,[c_6D6F6465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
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
    LDI16 RP0,0x0003
    JR L_84
L_83:
    LDI16 RP0,0x0000
L_84:
    LDI R1,0
    PUSH16 RP0
    CALL fn_sprite_78
    ADJSP +10
; C graphics.c:136  effects_draw();
    CALL c_656666656374735F64726177
L_31:
    LDI16 RP0,0
L_29:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

c_67726170686963735F737461747573:
; C game.h:38  void graphics_status(void);
    LDI16 RP1,24
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_88:
L_90:
; C graphics.c:107  if(lastwarning!=boss_warning){lastwarning=boss_warning;bitmap_text(96,22,boss_warning?"EGG STORM INCOMING":"            
    LD R0,[g_lastwarning_303]
    LDI R1,0
    LD R2,[c_626F73735F7761726E696E67]
    LDI R3,0
    CMP16 RP0,RP1
    BEQ L_91
; relaxed conditional jump
    LD R0,[c_626F73735F7761726E696E67]
    LDI R1,0
    LDI R1,0
    ST [g_lastwarning_303+0],R0
    LDI16 RP0,0x0060
    PUSH16 RP0
    LDI16 RP0,0x0016
    PUSH16 RP0
    LD R0,[c_626F73735F7761726E696E67]
    LDI R1,0
    OR R0,R1
    BEQ L_94
; relaxed conditional jump
    LDI16 RP0,str_7
    JR L_95
L_94:
    LDI16 RP0,str_8
L_95:
    PUSH16 RP0
    CALL c_6269746D61705F74657874
    ADJSP +6
L_93:
L_91:
; C graphics.c:108  combo_hud();
    CALL fn_combo_hud_82
; C graphics.c:109  if(lastlevel==level&&lastlives==lives&&lastscore==score)return;
    LD R0,[g_lastlevel_294]
    LDI R1,0
    LD R2,[c_6C6576656C]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_100
; relaxed conditional jump
    LD R0,[g_lastlives_295]
    LDI R1,0
    LD R2,[c_6C69766573]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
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
    LD16 RP0,[g_lastscore_297]
    LD16 RP1,[c_73636F7265]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_99
L_98:
    LDI16 RP0,0
L_99:
    OR R0,R1
    BEQ L_96
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_87
L_96:
; C graphics.c:110  lastlevel=level;lastlives=lives;lastscore=score;
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI R1,0
    ST [g_lastlevel_294+0],R0
    LD R0,[c_6C69766573]
    LDI R1,0
    LDI R1,0
    ST [g_lastlives_295+0],R0
    LD16 RP0,[c_73636F7265]
    ST16 [g_lastscore_297+0],RP0
; C graphics.c:112  b[0]='L';b[1]='V';b[2]='L';b[3]=' ';decimal(b+4,level,2);
    MOV16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x004C
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP3
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x0056
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP3
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x004C
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP3
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP3
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LD R0,[c_6C6576656C]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_646563696D616C
    ADJSP +6
; C graphics.c:113  b[6]=0;
    MOV16 RP0,RP3
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C graphics.c:114  bitmap_text(210,4,b);
    LDI16 RP0,0x00D2
    PUSH16 RP0
    LDI16 RP0,0x0004
    PUSH16 RP0
    MOV16 RP0,RP3
    PUSH16 RP0
    CALL c_6269746D61705F74657874
    ADJSP +6
; C graphics.c:115  draw_hearts();
    CALL fn_draw_hearts_80
; C graphics.c:117  b[0]='S';b[1]='C';b[2]='O';b[3]='R';b[4]='E';b[5]=' ';
    MOV16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0053
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP3
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x0043
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP3
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x004F
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP3
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0052
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP3
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0045
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP3
    LDI16 RP1,0x0005
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C graphics.c:118  decimal(b+6,score,5);b[11]=0;
    MOV16 RP0,RP3
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    PUSH16 RP0
    LD16 RP0,[c_73636F7265]
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    CALL c_646563696D616C
    ADJSP +6
    MOV16 RP0,RP3
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C graphics.c:119  bitmap_text(8,4,b);
    LDI16 RP0,0x0008
    PUSH16 RP0
    LDI16 RP0,0x0004
    PUSH16 RP0
    MOV16 RP0,RP3
    PUSH16 RP0
    CALL c_6269746D61705F74657874
    ADJSP +6
L_89:
    LDI16 RP0,0
L_87:
    LDI16 RP1,24
    ADD16 RP3,RP1
    RET

c_67726170686963735F6D657373616765:
; C game.h:39  void graphics_message(const char *a,const char *b);
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_103:
; C graphics.c:122  bitmap_text(132,104,a);bitmap_text(100,120,b);
    LDI16 RP0,0x0084
    PUSH16 RP0
    LDI16 RP0,0x0068
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_6269746D61705F74657874
    ADJSP +6
    LDI16 RP0,0x0064
    PUSH16 RP0
    LDI16 RP0,0x0078
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL c_6269746D61705F74657874
    ADJSP +6
L_104:
    LDI16 RP0,0
L_102:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_67726170686963735F7469746C65:
; C game.h:43  void graphics_title(uint16_t frame);
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_106:
; C graphics.c:144  if(!frame){graphics_title_words();bitmap_text(102,160,"PRESS FIRE TO START");bitmap_text(100,180,"COPYRIGHT AHMED GAZAR"
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_108
; relaxed conditional jump
    CALL c_67726170686963735F7469746C655F776F726473
    LDI16 RP0,0x0066
    PUSH16 RP0
    LDI16 RP0,0x00A0
    PUSH16 RP0
    LDI16 RP0,str_9
    PUSH16 RP0
    CALL c_6269746D61705F74657874
    ADJSP +6
    LDI16 RP0,0x0064
    PUSH16 RP0
    LDI16 RP0,0x00B4
    PUSH16 RP0
    LDI16 RP0,str_10
    PUSH16 RP0
    CALL c_6269746D61705F74657874
    ADJSP +6
L_110:
L_108:
; C graphics.c:145  sprite(0,92,126,(frame&8)?0x8010:0x8008,3);
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x005C
    PUSH16 RP0
    LDI16 RP0,0x007E
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    ANDI R0,8
    LDI R1,0
    OR R0,R1
    BEQ L_111
; relaxed conditional jump
    LDI16 RP0,0x8010
    JR L_112
L_111:
    LDI16 RP0,0x8008
L_112:
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    CALL fn_sprite_78
    ADJSP +10
; C graphics.c:146  sprite(1,152,126,(frame&8)?0x8008:0x8010,3);
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0098
    PUSH16 RP0
    LDI16 RP0,0x007E
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    ANDI R0,8
    LDI R1,0
    OR R0,R1
    BEQ L_113
; relaxed conditional jump
    LDI16 RP0,0x8008
    JR L_114
L_113:
    LDI16 RP0,0x8010
L_114:
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    CALL fn_sprite_78
    ADJSP +10
; C graphics.c:147  sprite(2,212,126,(frame&8)?0x8010:0x8008,3);
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x00D4
    PUSH16 RP0
    LDI16 RP0,0x007E
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    ANDI R0,8
    LDI R1,0
    OR R0,R1
    BEQ L_115
; relaxed conditional jump
    LDI16 RP0,0x8010
    JR L_116
L_115:
    LDI16 RP0,0x8008
L_116:
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    CALL fn_sprite_78
    ADJSP +10
; C graphics.c:148  sprite(12,152,204,(frame&4)?0x8014:0x800C,3);
    LDI16 RP0,0x000C
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0098
    PUSH16 RP0
    LDI16 RP0,0x00CC
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    ANDI R0,4
    LDI R1,0
    OR R0,R1
    BEQ L_117
; relaxed conditional jump
    LDI16 RP0,0x8014
    JR L_118
L_117:
    LDI16 RP0,0x800C
L_118:
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    CALL fn_sprite_78
    ADJSP +10
L_107:
    LDI16 RP0,0
L_105:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

fn_sprite_78:
; C graphics.c:37  static void sprite(uint8_t i,int16_t x,int16_t y,uint16_t tile,uint8_t on){
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+10]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+8]
    STXI16 [RP3+1],RP0
    LDS16 RP0,[SP+6]
    STXI16 [RP3+3],RP0
    LDS16 RP0,[SP+4]
    STXI16 [RP3+5],RP0
    LDS16 RP0,[SP+2]
    STXI [RP3+7],R0
L_120:
; C graphics.c:38  if(!on&&!oldon[i])return;
    LDXI R0,[RP3+7]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_124
; relaxed conditional jump
    LDI16 RP0,g_oldon_252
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
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_125
L_124:
    LDI16 RP0,0
L_125:
    OR R0,R1
    BEQ L_122
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_119
L_122:
; C graphics.c:39  if(on==oldon[i]&&x==oldx[i]&&y==oldy[i]&&tile==oldtile[i])return;
    LDXI R0,[RP3+7]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,g_oldon_252
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BNE L_132
; relaxed conditional jump
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    LDI16 RP0,g_oldx_0
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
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
    JR L_133
L_132:
    LDI16 RP0,0
L_133:
    OR R0,R1
    BEQ L_130
; relaxed conditional jump
    LDXI16 RP0,[RP3+3]
    PUSH16 RP0
    LDI16 RP0,g_oldy_84
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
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
    JR L_131
L_130:
    LDI16 RP0,0
L_131:
    OR R0,R1
    BEQ L_128
; relaxed conditional jump
    LDXI16 RP0,[RP3+5]
    PUSH16 RP0
    LDI16 RP0,g_oldtile_168
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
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
    JR L_129
L_128:
    LDI16 RP0,0
L_129:
    OR R0,R1
    BEQ L_126
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_119
L_126:
; C graphics.c:40  ahn8_sprite_set(i,x,y,tile,on);
    LDXI R0,[RP3+0]
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    PUSH16 RP0
    LDXI16 RP0,[RP3+5]
    PUSH16 RP0
    LDXI R0,[RP3+7]
    LDI R1,0
    PUSH16 RP0
    CALL c_61686E385F7370726974655F736574
    ADJSP +10
; C graphics.c:41  oldx[i]=x;oldy[i]=y;oldtile[i]=tile;oldon[i]=on;
    LDI16 RP0,g_oldx_0
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,g_oldy_84
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,g_oldtile_168
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+5]
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,g_oldon_252
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+7]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_121:
    LDI16 RP0,0
L_119:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

c_6269746D61705F74657874:
; C graphics.c:49  void bitmap_text(uint16_t x,uint16_t y,const char *t){
    LDI16 RP1,13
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
    STXI16 [RP3+4],RP0
L_135:
L_137:
L_138:
L_139:
L_140:
L_141:
; C graphics.c:51  while(*t){
    JMP L_146
L_143:
; C graphics.c:52  g=0;while(glyph_chars[g]&&glyph_chars[g]!=*t)g++;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+10],R0
    JR L_152
L_149:
    LDXI R0,[RP3+10]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+10],R0
    MOV16 RP0,RP2
L_150:
L_152:
    LDI16 RP0,g_glyph_chars_865
    LDXI R2,[RP3+10]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_153
; relaxed conditional jump
    LDI16 RP0,g_glyph_chars_865
    LDXI R2,[RP3+10]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDX R0,[RP0]
    LDI R1,0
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
    JR L_154
L_153:
    LDI16 RP0,0
L_154:
    OR R0,R1
    BNE L_149
; relaxed conditional jump
L_151:
L_148:
; C graphics.c:53  if(!glyph_chars[g])g=36;
    LDI16 RP0,g_glyph_chars_865
    LDXI R2,[RP3+10]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_155
; relaxed conditional jump
    LDI16 RP0,0x0024
    LDI R1,0
    STXI [RP3+10],R0
L_155:
; C graphics.c:54  off=(uint16_t)g*8;
    LDXI R0,[RP3+10]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    STXI16 [RP3+8],RP0
; C graphics.c:55  for(row=0;row<8;row++){
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+11],R0
    JMP L_161
L_158:
; C graphics.c:56  pos=(y+row)*160+x/2;VLO=(uint8_t)pos;VHI=(uint8_t)(pos>>8);VINC=1;
    LDXI16 RP0,[RP3+2]
    LDXI R2,[RP3+11]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x00A0
    CALL __mul
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    SHR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+6],RP0
    LDI16 RP0,0xF104
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF105
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF107
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C graphics.c:57  b=glyph_data[off++];VDATA=pixel_pair[b>>4];VDATA=pixel_pair[(b>>2)&3];VDATA=pixel_pair[b&3];
    LDI16 RP0,g_glyph_data_903
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+8],RP0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+12],R0
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDI16 RP0,g_pixel_pair_1199
    PUSH16 RP0
    LDXI R0,[RP3+12]
    LDI R1,0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDI16 RP0,g_pixel_pair_1199
    PUSH16 RP0
    LDXI R0,[RP3+12]
    LDI R1,0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    ANDI R0,3
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDI16 RP0,g_pixel_pair_1199
    PUSH16 RP0
    LDXI R0,[RP3+12]
    LDI R1,0
    ANDI R0,3
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_162:
L_159:
; C graphics.c:55  for(row=0;row<8;row++){
    LDXI R0,[RP3+11]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+11],R0
    MOV16 RP0,RP2
L_161:
    LDXI R0,[RP3+11]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE +3
    JMP L_158
L_160:
L_157:
; C graphics.c:59  x+=6;t++;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+4]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+4],RP0
    MOV16 RP0,RP2
L_147:
L_144:
L_146:
; C graphics.c:51  while(*t){
    LDXI16 RP0,[RP3+4]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ +3
    JMP L_143
L_145:
L_142:
L_136:
    LDI16 RP0,0
L_134:
    LDI16 RP1,13
    ADD16 RP3,RP1
    RET

fn_draw_hearts_80:
; C graphics.c:81  static void draw_hearts(void){
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_164:
L_166:
L_167:
L_168:
L_169:
L_170:
L_171:
; C graphics.c:84  for(i=0;i<3;i++){c=i<lives?9:11;for(r=0;r<8;r++){pos=(4+r)*160+132+i*6;VLO=(uint8_t)pos;VHI=(uint8_t)(pos>>8);VINC=1;for
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_176
L_173:
    LDXI R0,[RP3+0]
    LDI R1,0
    LD R2,[c_6C69766573]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_178
; relaxed conditional jump
    LDI16 RP0,0x0009
    JR L_179
L_178:
    LDI16 RP0,0x000B
L_179:
    LDI R1,0
    STXI [RP3+3],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
    JMP L_184
L_181:
    LDI16 RP0,0x0004
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x00A0
    CALL __mul
    LDI16 RP1,0x0084
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0006
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+4],RP0
    LDI16 RP0,0xF104
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF105
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF107
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_190
L_187:
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDI16 RP0,g_shape_1311
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0080
    LDXI R2,[RP3+2]
    LDI R3,0
    ANDI R2,15
    BEQ L_194
L_193:
    SAR R1
    RCR R0
    DEC R2
    BNE L_193
L_194:
    MOV16 RP1,RP0
    POP16 RP0
    AND R0,R2
    AND R1,R3
    OR R0,R1
    BEQ L_191
; relaxed conditional jump
    LDXI R0,[RP3+3]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    JR L_192
L_191:
    LDI16 RP0,0x0000
L_192:
    PUSH16 RP0
    LDI16 RP0,g_shape_1311
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0040
    LDXI R2,[RP3+2]
    LDI R3,0
    ANDI R2,15
    BEQ L_198
L_197:
    SAR R1
    RCR R0
    DEC R2
    BNE L_197
L_198:
    MOV16 RP1,RP0
    POP16 RP0
    AND R0,R2
    AND R1,R3
    OR R0,R1
    BEQ L_195
; relaxed conditional jump
    LDXI R0,[RP3+3]
    LDI R1,0
    JR L_196
L_195:
    LDI16 RP0,0x0000
L_196:
    MOV16 RP1,RP0
    POP16 RP0
    OR R0,R2
    OR R1,R3
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_188:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_190:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE +3
    JMP L_187
L_189:
L_186:
L_185:
L_182:
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
L_184:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE +3
    JMP L_181
L_183:
L_180:
L_177:
L_174:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
L_176:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BGE +3
    JMP L_173
L_175:
L_172:
L_165:
    LDI16 RP0,0
L_163:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_646563696D616C:
; C graphics.c:86  void decimal(char *out,uint16_t value,uint8_t count){
    LDI16 RP1,10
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
L_200:
; C graphics.c:87  while(count){count--;out[count]='0'+value%10;value/=10;}
    JR L_206
L_203:
    LDXI R0,[RP3+4]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
    MOV16 RP0,RP2
    LDXI16 RP0,[RP3+0]
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0030
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x000A
    CALL __udiv
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x000A
    CALL __udiv
    STXI16 [RP3+2],RP0
L_207:
L_204:
L_206:
    LDXI R0,[RP3+4]
    LDI R1,0
    OR R0,R1
    BNE L_203
; relaxed conditional jump
L_205:
L_202:
L_201:
    LDI16 RP0,0
L_199:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_combo_hud_82:
; C graphics.c:89  static void combo_hud(void){
    LDI16 RP1,21
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_209:
L_211:
L_212:
L_213:
L_214:
L_215:
; C graphics.c:91  if(boss_hp){
    LD R0,[c_626F73735F6870]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_216
; C graphics.c:92  if(lastboss!=boss_hp){lastboss=boss_hp;bitmap_text(90,4,boss_kind==0?"MOTHERCLUCKER  ":boss_kind==1?"MAD HEN        ":bo
    LD R0,[g_lastboss_302]
    LDI R1,0
    LD R2,[c_626F73735F6870]
    LDI R3,0
    CMP16 RP0,RP1
    BNE +3
    JMP L_219
    LD R0,[c_626F73735F6870]
    LDI R1,0
    LDI R1,0
    ST [g_lastboss_302+0],R0
    LDI16 RP0,0x005A
    PUSH16 RP0
    LDI16 RP0,0x0004
    PUSH16 RP0
    LD R0,[c_626F73735F6B696E64]
    LDI R1,0
    OR R0,R1
    BNE L_222
; relaxed conditional jump
    LDI16 RP0,str_0
    JR L_223
L_222:
    LD R0,[c_626F73735F6B696E64]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_224
; relaxed conditional jump
    LDI16 RP0,str_1
    JR L_225
L_224:
    LD R0,[c_626F73735F6B696E64]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_226
; relaxed conditional jump
    LDI16 RP0,str_2
    JR L_227
L_226:
    LD R0,[c_626F73735F6B696E64]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_228
; relaxed conditional jump
    LDI16 RP0,str_3
    JR L_229
L_228:
    LDI16 RP0,str_4
L_229:
L_227:
L_225:
L_223:
    PUSH16 RP0
    CALL c_6269746D61705F74657874
    ADJSP +6
    LDI16 RP0,0x000C
    LDI R1,0
    STXI [RP3+18],R0
    JMP L_234
L_231:
    LDXI R0,[RP3+18]
    LDI R1,0
    LDI16 RP1,0x00A0
    CALL __mul
    LDI16 RP1,0x002D
    ADD16 RP0,RP1
    STXI16 [RP3+19],RP0
    LDI16 RP0,0xF104
    PUSH16 RP0
    LDXI16 RP0,[RP3+19]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF105
    PUSH16 RP0
    LDXI16 RP0,[RP3+19]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF107
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+17],R0
    JR L_240
L_237:
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI R0,[RP3+17]
    LDI R1,0
    LDI16 RP1,0x0030
    CALL __mul
    PUSH16 RP0
    LD R0,[c_626F73735F6870]
    LDI R1,0
    LDI16 RP1,0x001E
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BHS L_241
; relaxed conditional jump
    LD R0,[c_626F73735F6B696E64]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    OR R0,R1
    BEQ L_243
; relaxed conditional jump
    LDI16 RP0,0x0044
    JR L_244
L_243:
    LDI16 RP0,0x0099
L_244:
    JR L_242
L_241:
    LDI16 RP0,0x0000
L_242:
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_238:
    LDXI R0,[RP3+17]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+17],R0
    MOV16 RP0,RP2
L_240:
    LDXI R0,[RP3+17]
    LDI R1,0
    LDI16 RP1,0x001E
    CMP16 RP0,RP1
    BLT L_237
; relaxed conditional jump
L_239:
L_236:
L_235:
L_232:
    LDXI R0,[RP3+18]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+18],R0
    MOV16 RP0,RP2
L_234:
    LDXI R0,[RP3+18]
    LDI R1,0
    LDI16 RP1,0x000E
    CMP16 RP0,RP1
    BGE +3
    JMP L_231
L_233:
L_230:
L_221:
L_219:
; C graphics.c:93  return;
    LDI16 RP0,0
    JMP L_208
L_218:
L_216:
; C graphics.c:95  if(lastboss){lastboss=0;lastcombo=255;lastmeter=255;lastbonus=255;}
    LD R0,[g_lastboss_302]
    LDI R1,0
    OR R0,R1
    BEQ L_245
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_lastboss_302+0],R0
    LDI16 RP0,0x00FF
    LDI R1,0
    ST [g_lastcombo_299+0],R0
    LDI16 RP0,0x00FF
    LDI R1,0
    ST [g_lastmeter_300+0],R0
    LDI16 RP0,0x00FF
    LDI R1,0
    ST [g_lastbonus_301+0],R0
L_247:
L_245:
; C graphics.c:96  meter=(combo_time+9)/10;
    LD R0,[c_636F6D626F5F74696D65]
    LDI R1,0
    LDI16 RP1,0x0009
    ADD16 RP0,RP1
    LDI16 RP1,0x000A
    CALL __sdiv
    LDI R1,0
    STXI [RP3+16],R0
; C graphics.c:97  if(lastcombo!=combo||lastbonus!=bonus_time){
    LD R0,[g_lastcombo_299]
    LDI R1,0
    LD R2,[c_636F6D626F]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_250
; relaxed conditional jump
    LD R0,[g_lastbonus_301]
    LDI R1,0
    LD R2,[c_626F6E75735F74696D65]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_251
L_250:
    LDI16 RP0,1
L_251:
    OR R0,R1
    BNE +3
    JMP L_248
; C graphics.c:98  if(bonus_time)bitmap_text(90,4,"PERFECT WAVE   ");
    LD R0,[c_626F6E75735F74696D65]
    LDI R1,0
    OR R0,R1
    BEQ L_253
; relaxed conditional jump
    LDI16 RP0,0x005A
    PUSH16 RP0
    LDI16 RP0,0x0004
    PUSH16 RP0
    LDI16 RP0,str_5
    PUSH16 RP0
    CALL c_6269746D61705F74657874
    ADJSP +6
    JMP L_254
L_253:
; C graphics.c:99  else if(combo){b[0]='C';b[1]='O';b[2]='M';b[3]='B';b[4]='O';b[5]=' ';decimal(b+6,combo,2);b[8]=' ';b[9]='X';b[10]='0'+1+
    LD R0,[c_636F6D626F]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_255
    MOV16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0043
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP3
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x004F
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP3
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x004D
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP3
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0042
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP3
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x004F
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP3
    LDI16 RP1,0x0005
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP3
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    PUSH16 RP0
    LD R0,[c_636F6D626F]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_646563696D616C
    ADJSP +6
    MOV16 RP0,RP3
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP3
    LDI16 RP1,0x0009
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0058
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP3
    LDI16 RP1,0x000A
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0031
    PUSH16 RP0
    LD R0,[c_636F6D626F]
    LDI R1,0
    DEC16 RP0
    LDI16 RP1,0x0003
    CALL __sdiv
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP3
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP3
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP3
    LDI16 RP1,0x000D
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP3
    LDI16 RP1,0x000E
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP3
    LDI16 RP1,0x000F
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x005A
    PUSH16 RP0
    LDI16 RP0,0x0004
    PUSH16 RP0
    MOV16 RP0,RP3
    PUSH16 RP0
    CALL c_6269746D61705F74657874
    ADJSP +6
L_257:
    JR L_256
L_255:
; C graphics.c:100  else bitmap_text(90,4,"               ");
    LDI16 RP0,0x005A
    PUSH16 RP0
    LDI16 RP0,0x0004
    PUSH16 RP0
    LDI16 RP0,str_6
    PUSH16 RP0
    CALL c_6269746D61705F74657874
    ADJSP +6
L_256:
L_254:
; C graphics.c:101  lastcombo=combo;lastbonus=bonus_time;
    LD R0,[c_636F6D626F]
    LDI R1,0
    LDI R1,0
    ST [g_lastcombo_299+0],R0
    LD R0,[c_626F6E75735F74696D65]
    LDI R1,0
    LDI R1,0
    ST [g_lastbonus_301+0],R0
L_252:
L_248:
; C graphics.c:103  if(lastmeter!=meter){lastmeter=meter;for(r=12;r<14;r++){pos=(uint16_t)r*160+45;VLO=(uint8_t)pos;VHI=(uint8_t)(pos>>8);VI
    LD R0,[g_lastmeter_300]
    LDI R1,0
    LDXI R2,[RP3+16]
    LDI R3,0
    CMP16 RP0,RP1
    BNE +3
    JMP L_258
    LDXI R0,[RP3+16]
    LDI R1,0
    LDI R1,0
    ST [g_lastmeter_300+0],R0
    LDI16 RP0,0x000C
    LDI R1,0
    STXI [RP3+18],R0
    JMP L_265
L_262:
    LDXI R0,[RP3+18]
    LDI R1,0
    LDI16 RP1,0x00A0
    CALL __mul
    LDI16 RP1,0x002D
    ADD16 RP0,RP1
    STXI16 [RP3+19],RP0
    LDI16 RP0,0xF104
    PUSH16 RP0
    LDXI16 RP0,[RP3+19]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF105
    PUSH16 RP0
    LDXI16 RP0,[RP3+19]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF107
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+17],R0
    JR L_271
L_268:
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI R0,[RP3+17]
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+16]
    LDI R1,0
    MOV16 RP1,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BGE L_272
; relaxed conditional jump
    LDI16 RP0,0x00EE
    JR L_273
L_272:
    LDI16 RP0,0x0000
L_273:
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_269:
    LDXI R0,[RP3+17]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+17],R0
    MOV16 RP0,RP2
L_271:
    LDXI R0,[RP3+17]
    LDI R1,0
    LDI16 RP1,0x001E
    CMP16 RP0,RP1
    BLT L_268
; relaxed conditional jump
L_270:
L_267:
L_266:
L_263:
    LDXI R0,[RP3+18]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+18],R0
    MOV16 RP0,RP2
L_265:
    LDXI R0,[RP3+18]
    LDI R1,0
    LDI16 RP1,0x000E
    CMP16 RP0,RP1
    BGE +3
    JMP L_262
L_264:
L_261:
L_260:
L_258:
L_210:
    LDI16 RP0,0
L_208:
    LDI16 RP1,21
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
    .byte 77,79,84,72,69,82,67,76,85,67,75,69,82,32,32,0
str_1:
    .byte 77,65,68,32,72,69,78,32,32,32,32,32,32,32,32,0
str_2:
    .byte 81,85,69,69,78,32,67,76,85,67,75,32,32,32,32,0
str_3:
    .byte 69,77,80,82,69,83,83,32,72,69,78,32,32,32,32,0
str_4:
    .byte 79,77,69,71,65,32,67,76,85,67,75,32,32,32,32,32
    .byte 0
str_5:
    .byte 80,69,82,70,69,67,84,32,87,65,86,69,32,32,32,0
str_6:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,0
str_7:
    .byte 69,71,71,32,83,84,79,82,77,32,73,78,67,79,77,73
    .byte 78,71,0
str_8:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,0
str_9:
    .byte 80,82,69,83,83,32,70,73,82,69,32,84,79,32,83,84
    .byte 65,82,84,0
str_10:
    .byte 67,79,80,89,82,73,71,72,84,32,65,72,77,69,68,32
    .byte 71,65,90,65,82,0
init_0:
    .byte 195,12,160,134,14,176,37,15,11,38,15,43,119,15,160,198
    .byte 15,176,139,16,16,208,16,32,51,18,160,57,18,176,157,18
    .byte 14,216,18,11,217,18,187,121,19,176,247,21,160,45,22,160
    .byte 62,23,11,238,23,11,38,24,10,216,24,176,110,25,160,255
    .byte 26,176,107,27,32,148,28,176,172,28,11,40,30,2,132,30
    .byte 176,27,31,14,44,31,2,171,32,1,176,33,176,144,34,160
    .byte 39,36,10,170,36,160,178,36,160,251,38,10,24,40,11,83
    .byte 40,10,184,40,187,185,40,176,204,40,176,250,40,10,88,41
    .byte 11,61,42,160,184,43,11,226,43,160,82,44,11,247,44,160
    .byte 51,45,10,8,47,176,23,47,176,152,47,2,167,47,11,168
    .byte 47,187,185,47,160,194,47,11,72,48,176,170,48,176,113,50
    .byte 10,240,50,11,4,51,160,52,51,11,79,51,10,217,51,11
    .byte 220,52,14,37,54,32,181,54,160,220,55,160,224,55,224,39
    .byte 57,11,245,57,11,237,59,176,5,61,11,62,61,32,11,62
    .byte 224,171,62,160,14,63,10,213,64,11,201,65,176,104,66,11
    .byte 105,66,235,9,67,176,12,68,11,42,68,176,62,68,160,133
    .byte 69,10,124,71,176,54,72,160,26,73,11,129,76,224,174,76
    .byte 11,227,76,11,72,77,160,131,77,187,132,77,176,166,77,10
    .byte 238,77,16,35,78,11,148,80,11,208,80,10,52,81,187,53
    .byte 81,176,212,81,11,55,83,176,64,83,160,111,83,160,181,83
    .byte 160,93,84,176,226,85,1,102,86,16,9,87,10,103,90,11
    .byte 163,90,16,212,91,176,7,93,160,82,95,11,242,95,190,243
    .byte 95,176,31,96,11,107,96,11,146,96,11,18,98,176,124,99
    .byte 1,150,101,10,81,102,11,187,103,10,131,104,10,147,104,176
    .byte 38,105,32,42,105,10,240,106,160,225,108,1,201,109,160,206
    .byte 109,176,106,110,1,28,111,160,220,111,160,206,112,160,21,113
    .byte 160,39,115,176,198,115,11,199,115,171,103,116,176,112,116,176
    .byte 216,116,1,222,116,176,243,116,11,245,116,10,251,116,2,35
    .byte 117,16,26,118,176,236,120,160,102,121,11,216,121,11,64,122
    .byte 176,112,122,160,147,126,14,250,126,160,177,127,10,143,129,11
    .byte 150,129,16,182,130,160,14,131,32,125,133,11,188,133,11,8
    .byte 135,160,74,135,16,200,135,176,52,136,10,212,136,176,214,136
    .byte 160,143,137,176,40,138,176,204,138,160,109,140,10,117,141,176
    .byte 231,141,176,56,142,160,16,145,176,120,145,10,135,145,16,139
    .byte 145,160,242,146,11,23,147,11,62,147,2,150,147,10,175,148
    .byte 11
init_1:
    .byte 48,49,50,51,52,53,54,55,56,57,65,66,67,68,69,70
    .byte 71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86
    .byte 87,88,89,90,32,0
init_2:
    .byte 28,34,38,42,50,34,28,0,8,24,8,8,8,8,28,0
    .byte 28,34,2,4,8,16,62,0,60,2,2,28,2,2,60,0
    .byte 4,12,20,36,62,4,4,0,62,32,32,60,2,2,60,0
    .byte 28,32,32,60,34,34,28,0,62,2,4,8,16,16,16,0
    .byte 28,34,34,28,34,34,28,0,28,34,34,30,2,2,28,0
    .byte 28,34,34,62,34,34,34,0,60,34,34,60,34,34,60,0
    .byte 28,34,32,32,32,34,28,0,60,34,34,34,34,34,60,0
    .byte 62,32,32,60,32,32,62,0,62,32,32,60,32,32,32,0
    .byte 28,34,32,46,34,34,30,0,34,34,34,62,34,34,34,0
    .byte 28,8,8,8,8,8,28,0,14,4,4,4,36,36,24,0
    .byte 34,36,40,48,40,36,34,0,32,32,32,32,32,32,62,0
    .byte 34,54,42,42,34,34,34,0,34,50,42,38,34,34,34,0
    .byte 28,34,34,34,34,34,28,0,60,34,34,60,32,32,32,0
    .byte 28,34,34,34,42,36,26,0,60,34,34,60,40,36,34,0
    .byte 30,32,32,28,2,2,60,0,62,8,8,8,8,8,8,0
    .byte 34,34,34,34,34,34,28,0,34,34,34,34,34,20,8,0
    .byte 34,34,34,42,42,54,34,0,34,34,20,8,20,34,34,0
    .byte 34,34,20,8,8,8,8,0,62,2,4,8,16,32,62,0
    .byte 0,0,0,0,0,0,0,0
init_3:
    .byte 0,1,16,17
init_4:
    .byte 8,0,9,1,10,2,11,3,12,4,13,5,14,6,15,7
    .byte 4,8,16,0,17,1,18,9,19,3,20,4,21,5,22,10
    .byte 23,11,24,12,28,13,25,14,29,15,26,16,30,17,27,18
    .byte 31,19,32,20,33,21,34,22,35,23,36,24,37,25,38,26
    .byte 39,27,40,28,41,29,42,30,43,31,44,32
init_5:
    .byte 0,0,255,15,222,15,144,15,191,0,138,0,254,15,99,10
    .byte 148,14,51,15,103,6,52,3,69,15,87,6,255,9,35,1
init_6:
    .byte 0,102,255,255,126,60,24,0
init_7:
    .byte 83,80,65,67,69,72,73,75,78,0
init_8:
    .byte 31,16,16,31,1,1,31,30,17,17,30,16,16,16,14,17
    .byte 17,31,17,17,17,15,16,16,16,16,16,15,31,16,16,30
    .byte 16,16,31,17,17,17,31,17,17,17,31,4,4,4,4,4
    .byte 31,17,18,20,24,20,18,17,17,25,21,19,17,17,17
init_9:
    .byte 0,1,2,3,0,1,9,3
init_10:
    .byte 9,4,10,3
