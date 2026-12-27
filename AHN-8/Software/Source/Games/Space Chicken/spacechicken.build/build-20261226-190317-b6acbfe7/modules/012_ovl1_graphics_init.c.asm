; AHN-8 C relocatable module
.extern c_61686E385F766964656F5F6D6F6465
.extern c_61686E385F7672616D5F7772697465
.extern c_61686E385F70616C657474655F736574
.extern c_61686E385F7370726974655F736574
.extern c_6765745F74696C655F6279746573
.extern c_6765745F706F7765725F74696C6573
.global c_67726170686963735F75706C6F6164
.extern c_737461725F64617461
.extern c_74696C655F6D6170
.extern c_70616C65747465
.extern c_636869636B656E5F736F75726365
.extern c_636869636B656E5F636F6C6F7273
.section .bss
.section .text
__module_init:
    RET

fn_clear_bg_80:
; C ovl1_graphics_init.c:13  static void clear_bg(void){
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
L_4:
; C ovl1_graphics_init.c:14  uint16_t i;VLO=0;VHI=0;VINC=1;
    LDI16 RP0,0xF104
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF105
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
; C ovl1_graphics_init.c:15  for(i=0;i<38400;i++)VDATA=0;
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
    JR L_9
L_6:
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_7:
    LDXI16 RP0,[RP3+0]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+0],RP0
    MOV16 RP0,RP2
L_9:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x9600
    CMP16 RP0,RP1
    BLO L_6
; relaxed conditional jump
L_8:
L_5:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_stars_81:
; C ovl1_graphics_init.c:17  static void stars(void){
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_11:
L_13:
L_14:
; C ovl1_graphics_init.c:19  for(i=0;i<561;i+=3){pos=(uint16_t)star_data[i]|((uint16_t)star_data[i+1]<<8);VLO=(uint8_t)pos;VHI=(uint8_t)(pos>>8);VDAT
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
    JMP L_19
L_16:
    LDI16 RP0,c_737461725F64617461
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_737461725F64617461
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV R1,R0
    LDI R0,0
    MOV16 RP1,RP0
    POP16 RP0
    OR R0,R2
    OR R1,R3
    STXI16 [RP3+2],RP0
    LDI16 RP0,0xF104
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF105
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDI16 RP0,c_737461725F64617461
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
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
L_20:
L_17:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    STXI16 [RP3+0],RP0
L_19:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0231
    CMP16 RP0,RP1
    BHS +3
    JMP L_16
L_18:
L_15:
L_12:
    LDI16 RP0,0
L_10:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_upload_chicken_colors_82:
; C ovl1_graphics_init.c:21  static void upload_chicken_colors(void){
    LDI16 RP1,41
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_22:
L_24:
L_25:
L_26:
L_27:
L_28:
L_29:
L_30:
L_31:
; C ovl1_graphics_init.c:24  const uint8_t *tile_bytes=get_tile_bytes();
    CALL c_6765745F74696C655F6279746573
    STXI16 [RP3+39],RP0
L_32:
; C ovl1_graphics_init.c:27  for(kind=0;kind<4;kind++){
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_37
L_34:
; C ovl1_graphics_init.c:28  color=chicken_colors[kind];
    LDI16 RP0,c_636869636B656E5F636F6C6F7273
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+6],R0
; C ovl1_graphics_init.c:29  for(i=0;i<8;i++){
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
    JMP L_43
L_40:
; C ovl1_graphics_init.c:30  for(j=0;j<32;j++){
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_49
L_46:
; C ovl1_graphics_init.c:31  b=tile_bytes[(uint16_t)chicken_source[i]*32+j];hi=b>>4;lo=b&15;
    LDXI16 RP0,[RP3+39]
    PUSH16 RP0
    LDI16 RP0,c_636869636B656E5F736F75726365
    LDXI R2,[RP3+1]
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
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+3],R0
    LDXI R0,[RP3+3]
    LDI R1,0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    LDI R1,0
    STXI [RP3+4],R0
    LDXI R0,[RP3+3]
    LDI R1,0
    ANDI R0,15
    LDI R1,0
    LDI R1,0
    STXI [RP3+5],R0
; C ovl1_graphics_init.c:32  if(hi==1||hi==2)hi=color;
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BEQ L_53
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
    JR L_54
L_53:
    LDI16 RP0,1
L_54:
    OR R0,R1
    BEQ L_51
; relaxed conditional jump
    LDXI R0,[RP3+6]
    LDI R1,0
    LDI R1,0
    STXI [RP3+4],R0
L_51:
; C ovl1_graphics_init.c:33  if(lo==1||lo==2)lo=color;
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BEQ L_57
; relaxed conditional jump
    LDXI R0,[RP3+5]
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
    JR L_58
L_57:
    LDI16 RP0,1
L_58:
    OR R0,R1
    BEQ L_55
; relaxed conditional jump
    LDXI R0,[RP3+6]
    LDI R1,0
    LDI R1,0
    STXI [RP3+5],R0
L_55:
; C ovl1_graphics_init.c:34  buf[j]=(hi<<4)|lo;
    LDI16 RP0,7
    ADD16 RP0,RP3
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LDXI R2,[RP3+5]
    LDI R3,0
    OR R0,R2
    OR R1,R3
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_50:
L_47:
; C ovl1_graphics_init.c:30  for(j=0;j<32;j++){
    LDXI R0,[RP3+2]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    MOV16 RP0,RP2
L_49:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BGE +3
    JMP L_46
L_48:
L_45:
; C ovl1_graphics_init.c:36  ahn8_vram_write(0x9F00+(uint16_t)kind*256+(uint16_t)i*32,buf,32);
    LDI16 RP0,0x9F00
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV R1,R0
    LDI R0,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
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
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,7
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0020
    PUSH16 RP0
    CALL c_61686E385F7672616D5F7772697465
    ADJSP +6
L_44:
L_41:
; C ovl1_graphics_init.c:29  for(i=0;i<8;i++){
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
L_43:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE +3
    JMP L_40
L_42:
L_39:
L_38:
L_35:
; C ovl1_graphics_init.c:27  for(kind=0;kind<4;kind++){
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
L_37:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BGE +3
    JMP L_34
L_36:
L_33:
L_23:
    LDI16 RP0,0
L_21:
    LDI16 RP1,41
    ADD16 RP3,RP1
    RET

c_67726170686963735F75706C6F6164:
; C ovl1_graphics_init.c:40  void graphics_upload(void){
    LDI16 RP1,38
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_60:
L_62:
L_63:
L_64:
; C ovl1_graphics_init.c:41  uint8_t i,j;uint8_t buf[32];const uint8_t *tile_bytes=get_tile_bytes();const uint8_t *power_tiles=get_power_tiles();ahn8
    CALL c_6765745F74696C655F6279746573
    STXI16 [RP3+34],RP0
L_65:
    CALL c_6765745F706F7765725F74696C6573
    STXI16 [RP3+36],RP0
L_66:
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_61686E385F766964656F5F6D6F6465
    ADJSP +2
; C ovl1_graphics_init.c:51  for(i=0;i<16;i++)ahn8_palette_set(i,palette[i]);
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JR L_71
L_68:
    LDXI R0,[RP3+0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_70616C65747465
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    CALL c_61686E385F70616C657474655F736574
    ADJSP +4
L_69:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
L_71:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    BLT L_68
; relaxed conditional jump
L_70:
L_67:
; C ovl1_graphics_init.c:52  clear_bg();stars();
    CALL fn_clear_bg_80
    CALL fn_stars_81
; C ovl1_graphics_init.c:53  for(i=0;i<sizeof(tile_map);i+=2){for(j=0;j<32;j++)buf[j]=tile_bytes[(uint16_t)tile_map[i+1]*32+j];ahn8_vram_write(0x9600
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_76
L_73:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
    JR L_82
L_79:
    LDI16 RP0,2
    ADD16 RP0,RP3
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+34]
    PUSH16 RP0
    LDI16 RP0,c_74696C655F6D6170
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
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
    LDXI R2,[RP3+1]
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
L_80:
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
L_82:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BLT L_79
; relaxed conditional jump
L_81:
L_78:
    LDI16 RP0,0x9600
    PUSH16 RP0
    LDI16 RP0,c_74696C655F6D6170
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
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,2
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0020
    PUSH16 RP0
    CALL c_61686E385F7672616D5F7772697465
    ADJSP +6
L_77:
L_74:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_76:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x004C
    CMP16 RP0,RP1
    BHS +3
    JMP L_73
L_75:
L_72:
; C ovl1_graphics_init.c:92  for(i=0;i<24;i++){for(j=0;j<32;j++)buf[j]=power_tiles[(uint16_t)i*32+j];ahn8_vram_write(0x9C00+(uint16_t)i*32,buf,32);}
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_87
L_84:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
    JR L_93
L_90:
    LDI16 RP0,2
    ADD16 RP0,RP3
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+36]
    PUSH16 RP0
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
    SHL R0
    RCL R1
    LDXI R2,[RP3+1]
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
L_91:
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
L_93:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BLT L_90
; relaxed conditional jump
L_92:
L_89:
    LDI16 RP0,0x9C00
    PUSH16 RP0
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
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,2
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0020
    PUSH16 RP0
    CALL c_61686E385F7672616D5F7772697465
    ADJSP +6
L_88:
L_85:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
L_87:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0018
    CMP16 RP0,RP1
    BGE +3
    JMP L_84
L_86:
L_83:
; C ovl1_graphics_init.c:93  upload_chicken_colors();
    CALL fn_upload_chicken_colors_82
; C ovl1_graphics_init.c:94  for(i=0;i<64;i++)ahn8_sprite_set(i,0,0,0,0);
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JR L_98
L_95:
    LDXI R0,[RP3+0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_61686E385F7370726974655F736574
    ADJSP +10
L_96:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
L_98:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0040
    CMP16 RP0,RP1
    BLT L_95
; relaxed conditional jump
L_97:
L_94:
; C ovl1_graphics_init.c:95  ahn8_video_mode(7);
    LDI16 RP0,0x0007
    PUSH16 RP0
    CALL c_61686E385F766964656F5F6D6F6465
    ADJSP +2
L_61:
    LDI16 RP0,0
L_59:
    LDI16 RP1,38
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
