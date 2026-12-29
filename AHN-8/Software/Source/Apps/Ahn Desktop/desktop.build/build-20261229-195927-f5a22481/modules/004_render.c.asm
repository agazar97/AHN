; AHN-8 C relocatable module
.extern c_61686E385F7370726974655F736574
.extern c_66696C6C
.extern c_6672616D65
.extern c_626576656C
.global c_6C6162656C
.global c_627574746F6E
.global c_636865636B
.global c_6D6F76655F706F696E746572
.global c_637830
.global c_637930
.global c_637831
.global c_637931
.global c_6465736B746F705F637572736F72
.extern c_7078
.extern c_7079
.extern c_666F6E74
.section .bss
c_637830:
.space 2
c_637930:
.space 2
c_637831:
.space 2
c_637931:
.space 2
c_6465736B746F705F637572736F72:
.space 32
.section .text
__module_init:
; C render.c:8  const uint8_t desktop_cursor[32]={0x11,0,0,0,0x12,0x10,0,0,0x12,0x21,0,0,0x12,0x22,0x10,0,0x12,0x22,0x21,0,0x12,0x11,0x1
    LDI16 RP0,c_6465736B746F705F637572736F72
    LDI16 RP1,init_0
    LDI16 RP2,32
    PUSH16 RP3
L_1:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_1
    POP16 RP3
    RET

c_6C6162656C:
; C gui.h:38  void label(int16_t x,int16_t y,const char *s,uint8_t fg,uint8_t bg);
    LDI16 RP1,22
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+10]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+8]
    STXI16 [RP3+2],RP0
    LDS16 RP0,[SP+6]
    STXI16 [RP3+4],RP0
    LDS16 RP0,[SP+4]
    STXI [RP3+6],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+7],R0
L_3:
L_5:
L_6:
L_7:
L_8:
L_9:
L_10:
L_11:
L_12:
L_13:
L_14:
; C render.c:17  if(y+8<=cy0||y>=cy1)return;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    LD16 RP1,[c_637930]
    CMP16 RP0,RP1
    BLE L_17
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LD16 RP1,[c_637931]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_18
L_17:
    LDI16 RP0,1
L_18:
    OR R0,R1
    BEQ L_15
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_2
L_15:
; C render.c:18  INC=1;
    LDI16 RP0,0xF107
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_20:
; C render.c:19  while(*s&&x<cx1){
    LDXI16 RP0,[RP3+4]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_23
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LD16 RP1,[c_637831]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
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
    BNE +3
    JMP L_22
; C render.c:20  c=(uint8_t)*s++;if(c>127)c='?';base=(uint16_t)c<<3;
    LDXI16 RP0,[RP3+4]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+4],RP0
    MOV16 RP0,RP2
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    LDI R1,0
    STXI [RP3+8],R0
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI16 RP1,0x007F
    CMP16 RP0,RP1
    BLE L_26
; relaxed conditional jump
    LDI16 RP0,0x003F
    LDI R1,0
    STXI [RP3+8],R0
L_26:
    LDXI R0,[RP3+8]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    STXI16 [RP3+14],RP0
; C render.c:21  if(x+6>cx0){for(row=0;row<8;row++){
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    LD16 RP1,[c_637830]
    CMP16 RP0,RP1
    BGT +3
    JMP L_28
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+10],R0
L_32:
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT +3
    JMP L_34
; C render.c:22  yy=y+row;if(yy<cy0||yy>=cy1)continue;
    LDXI16 RP0,[RP3+2]
    LDXI R2,[RP3+10]
    LDI R3,0
    ADD16 RP0,RP1
    STXI16 [RP3+20],RP0
    LDXI16 RP0,[RP3+20]
    LD16 RP1,[c_637930]
    CMP16 RP0,RP1
    BLT L_38
; relaxed conditional jump
    LDXI16 RP0,[RP3+20]
    LD16 RP1,[c_637931]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_39
L_38:
    LDI16 RP0,1
L_39:
    OR R0,R1
    BEQ L_36
; relaxed conditional jump
    JMP L_33
L_36:
; C render.c:23  b=font[base+row];pos=(uint16_t)yy*160+(x>>1);
    LDI16 RP0,c_666F6E74
    PUSH16 RP0
    LDXI16 RP0,[RP3+14]
    LDXI R2,[RP3+10]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+9],R0
    LDXI16 RP0,[RP3+20]
    LDI16 RP1,0x00A0
    CALL __mul
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    SAR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+16],RP0
; C render.c:24  for(j=0;j<3;j++){xx=x+(j<<1);if(xx>=cx0&&xx<cx1){
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+13],R0
L_41:
    LDXI R0,[RP3+13]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLT +3
    JMP L_43
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI R0,[RP3+13]
    LDI R1,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+18],RP0
    LDXI16 RP0,[RP3+18]
    LD16 RP1,[c_637830]
    CMP16 RP0,RP1
    BLT L_47
; relaxed conditional jump
    LDXI16 RP0,[RP3+18]
    LD16 RP1,[c_637831]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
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
    BNE +3
    JMP L_45
; C render.c:25  a=(b&64)?fg:bg;v=(b&32)?fg:bg;address(pos+j);DATA=(a<<4)|v;
    LDXI R0,[RP3+9]
    LDI R1,0
    ANDI R0,64
    LDI R1,0
    OR R0,R1
    BEQ L_50
; relaxed conditional jump
    LDXI R0,[RP3+6]
    LDI R1,0
    JR L_51
L_50:
    LDXI R0,[RP3+7]
    LDI R1,0
L_51:
    LDI R1,0
    STXI [RP3+11],R0
    LDXI R0,[RP3+9]
    LDI R1,0
    ANDI R0,32
    LDI R1,0
    OR R0,R1
    BEQ L_52
; relaxed conditional jump
    LDXI R0,[RP3+6]
    LDI R1,0
    JR L_53
L_52:
    LDXI R0,[RP3+7]
    LDI R1,0
L_53:
    LDI R1,0
    STXI [RP3+12],R0
    LDXI16 RP0,[RP3+16]
    LDXI R2,[RP3+13]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_address_104
    ADJSP +2
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI R0,[RP3+11]
    LDI R1,0
    LDI R2,4
L_54:
    SHL R0
    RCL R1
    DEC R2
    BNE L_54
    LDXI R2,[RP3+12]
    LDI R3,0
    OR R0,R2
    OR R1,R3
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_49:
L_45:
; C render.c:26  }b<<=2;}
    LDXI R0,[RP3+9]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LDI R1,0
    STXI [RP3+9],R0
L_44:
L_42:
; C render.c:24  for(j=0;j<3;j++){xx=x+(j<<1);if(xx>=cx0&&xx<cx1){
    LDXI R0,[RP3+13]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+13],R0
    MOV16 RP0,RP2
    JMP L_41
L_43:
L_40:
L_35:
L_33:
; C render.c:21  if(x+6>cx0){for(row=0;row<8;row++){
    LDXI R0,[RP3+10]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+10],R0
    MOV16 RP0,RP2
    JMP L_32
L_34:
L_31:
L_30:
L_28:
; C render.c:28  x+=6;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    STXI16 [RP3+0],RP0
L_25:
L_21:
; C render.c:19  while(*s&&x<cx1){
    JMP L_20
L_22:
L_19:
L_4:
    LDI16 RP0,0
L_2:
    LDI16 RP1,22
    ADD16 RP3,RP1
    RET

c_627574746F6E:
; C gui.h:39  void button(int16_t x,int16_t y,int16_t w,const char *s,uint8_t selected);
    LDI16 RP1,34
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+10]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+8]
    STXI16 [RP3+2],RP0
    LDS16 RP0,[SP+6]
    STXI16 [RP3+4],RP0
    LDS16 RP0,[SP+4]
    STXI16 [RP3+6],RP0
    LDS16 RP0,[SP+2]
    STXI [RP3+8],R0
L_56:
L_58:
L_59:
; C render.c:33  char copy[24];uint8_t i;for(i=0;i<23&&s[i];i++)copy[i]=s[i];copy[i]=0;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+33],R0
L_61:
    LDXI R0,[RP3+33]
    LDI R1,0
    LDI16 RP1,0x0017
    CMP16 RP0,RP1
    BGE L_64
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDXI R2,[RP3+33]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_65
L_64:
    LDI16 RP0,0
L_65:
    OR R0,R1
    BEQ L_63
; relaxed conditional jump
    LDI16 RP0,9
    ADD16 RP0,RP3
    LDXI R2,[RP3+33]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDXI R2,[RP3+33]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_62:
    LDXI R0,[RP3+33]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+33],R0
    MOV16 RP0,RP2
    JR L_61
L_63:
L_60:
    LDI16 RP0,9
    ADD16 RP0,RP3
    LDXI R2,[RP3+33]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C render.c:34  bevel(x,y,w,15,0);if(selected)frame(x+2,y+2,w-4,11,BLUE);label(x+6,y+4,copy,INK,FACE);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,0x000F
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_626576656C
    ADJSP +10
    LDXI R0,[RP3+8]
    LDI R1,0
    OR R0,R1
    BEQ L_66
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0004
    SUB16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x000B
    PUSH16 RP0
    LDI16 RP0,0x0006
    LDI R1,0
    PUSH16 RP0
    CALL c_6672616D65
    ADJSP +10
L_66:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,9
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
L_57:
    LDI16 RP0,0
L_55:
    LDI16 RP1,34
    ADD16 RP3,RP1
    RET

c_636865636B:
; C gui.h:40  void check(int16_t x,int16_t y,const char *s,uint8_t on,uint8_t selected,uint8_t radio);
    LDI16 RP1,34
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+12]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+10]
    STXI16 [RP3+2],RP0
    LDS16 RP0,[SP+8]
    STXI16 [RP3+4],RP0
    LDS16 RP0,[SP+6]
    STXI [RP3+6],R0
    LDS16 RP0,[SP+4]
    STXI [RP3+7],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+8],R0
L_69:
L_71:
L_72:
; C render.c:37  char copy[24];uint8_t i;for(i=0;i<23&&s[i];i++)copy[i]=s[i];copy[i]=0;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+33],R0
L_74:
    LDXI R0,[RP3+33]
    LDI R1,0
    LDI16 RP1,0x0017
    CMP16 RP0,RP1
    BGE L_77
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDXI R2,[RP3+33]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_78
L_77:
    LDI16 RP0,0
L_78:
    OR R0,R1
    BEQ L_76
; relaxed conditional jump
    LDI16 RP0,9
    ADD16 RP0,RP3
    LDXI R2,[RP3+33]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDXI R2,[RP3+33]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_75:
    LDXI R0,[RP3+33]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+33],R0
    MOV16 RP0,RP2
    JR L_74
L_76:
L_73:
    LDI16 RP0,9
    ADD16 RP0,RP3
    LDXI R2,[RP3+33]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C render.c:38  bevel(x,y,12,11,1);if(on){if(radio)fill(x+4,y+3,4,5,BLUE);else label(x+4,y+2,"x",BLUE,FACE);}
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0x000C
    PUSH16 RP0
    LDI16 RP0,0x000B
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_626576656C
    ADJSP +10
    LDXI R0,[RP3+6]
    LDI R1,0
    OR R0,R1
    BEQ L_79
; relaxed conditional jump
    LDXI R0,[RP3+8]
    LDI R1,0
    OR R0,R1
    BEQ L_82
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0004
    PUSH16 RP0
    LDI16 RP0,0x0005
    PUSH16 RP0
    LDI16 RP0,0x0006
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    JR L_83
L_82:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,str_0
    PUSH16 RP0
    LDI16 RP0,0x0006
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
L_83:
L_81:
L_79:
; C render.c:39  label(x+16,y+2,copy,selected?BLUE:INK,FACE);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0010
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,9
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+7]
    LDI R1,0
    OR R0,R1
    BEQ L_84
; relaxed conditional jump
    LDI16 RP0,0x0006
    JR L_85
L_84:
    LDI16 RP0,0x000A
L_85:
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
L_70:
    LDI16 RP0,0
L_68:
    LDI16 RP1,34
    ADD16 RP3,RP1
    RET

c_6D6F76655F706F696E746572:
; C gui.h:66  void move_pointer(int16_t x,int16_t y);
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_87:
; C render.c:10  if(x<0)x=0;if(x>318)x=318;if(y<0)y=0;if(y>239)y=239;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_89
; relaxed conditional jump
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
L_89:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x013E
    CMP16 RP0,RP1
    BLE L_91
; relaxed conditional jump
    LDI16 RP0,0x013E
    STXI16 [RP3+0],RP0
L_91:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_93
; relaxed conditional jump
    LDI16 RP0,0x0000
    STXI16 [RP3+2],RP0
L_93:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x00EF
    CMP16 RP0,RP1
    BLE L_95
; relaxed conditional jump
    LDI16 RP0,0x00EF
    STXI16 [RP3+2],RP0
L_95:
; C render.c:11  px=x;py=y;ahn8_sprite_set(0,px,py,0x8000,1);
    LDXI16 RP0,[RP3+0]
    ST16 [c_7078+0],RP0
    LDXI16 RP0,[RP3+2]
    ST16 [c_7079+0],RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LD16 RP0,[c_7078]
    PUSH16 RP0
    LD16 RP0,[c_7079]
    PUSH16 RP0
    LDI16 RP0,0x8000
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    CALL c_61686E385F7370726974655F736574
    ADJSP +10
L_88:
    LDI16 RP0,0
L_86:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

fn_address_104:
; C render.c:14  static void address(uint16_t a){LO=(uint8_t)a;HI=(uint8_t)(a>>8);}
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BLO __frame_fault
; relaxed conditional jump
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_98:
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
L_99:
    LDI16 RP0,0
L_97:
    LDI16 RP1,8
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
str_0:
    .byte 120,0
init_0:
    .byte 17,0,0,0,18,16,0,0,18,33,0,0,18,34,16,0
    .byte 18,34,33,0,18,17,16,0,17,1,32,0,0,0,17,0
