; AHN-8 C relocatable module
.extern c_61686E385F766964656F5F6D6F6465
.extern c_61686E385F7672616D5F7772697465
.extern c_61686E385F70616C657474655F736574
.extern c_61686E385F7370726974655F736574
.global c_636C6970
.global c_66696C6C
.global c_6672616D65
.global c_626576656C
.global c_6C6162656C
.global c_627574746F6E
.global c_636865636B
.global c_736C69646572
.global c_6D6F76655F706F696E746572
.global c_696E69745F766964656F
.global c_7365745F7468656D65
.extern c_7370616E5F7772697465
.global c_637830
.global c_637930
.global c_637831
.global c_637931
.extern c_6461726B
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
g_cursor_8:
.space 32
.section .text
__module_init:
; C render.c:61  static const uint8_t cursor[32]={0x11,0,0,0,0x12,0x10,0,0,0x12,0x21,0,0,0x12,0x22,0x10,0,0x12,0x22,0x21,0,0x12,0x11,0x10
    LDI16 RP0,g_cursor_8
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

c_636C6970:
; C gui.h:30  void clip(int16_t x,int16_t y,int16_t w,int16_t h);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+8]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+6]
    STXI16 [RP3+2],RP0
    LDS16 RP0,[SP+4]
    STXI16 [RP3+4],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+6],RP0
L_3:
; C render.c:11  cx0=x<0?0:x;cy0=y<0?0:y;cx1=x+w>320?320:x+w;cy1=y+h>240?240:y+h;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_5
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_6
L_5:
    LDXI16 RP0,[RP3+0]
L_6:
    ST16 [c_637830+0],RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_7
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_8
L_7:
    LDXI16 RP0,[RP3+2]
L_8:
    ST16 [c_637930+0],RP0
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    LDI16 RP1,0x0140
    CMP16 RP0,RP1
    BLE L_9
; relaxed conditional jump
    LDI16 RP0,0x0140
    JR L_10
L_9:
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
L_10:
    ST16 [c_637831+0],RP0
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    LDI16 RP1,0x00F0
    CMP16 RP0,RP1
    BLE L_11
; relaxed conditional jump
    LDI16 RP0,0x00F0
    JR L_12
L_11:
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
L_12:
    ST16 [c_637931+0],RP0
L_4:
    LDI16 RP0,0
L_2:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_66696C6C:
; C gui.h:31  void fill(int16_t x,int16_t y,int16_t w,int16_t h,uint8_t c);
    LDI16 RP1,20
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
L_14:
L_16:
L_17:
L_18:
L_19:
L_20:
L_21:
; C render.c:15  r=x+w;b=y+h;if(x<cx0)x=cx0;if(y<cy0)y=cy0;if(r>cx1)r=cx1;if(b>cy1)b=cy1;
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    STXI16 [RP3+9],RP0
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    STXI16 [RP3+11],RP0
    LDXI16 RP0,[RP3+0]
    LD16 RP1,[c_637830]
    CMP16 RP0,RP1
    BGE L_22
; relaxed conditional jump
    LD16 RP0,[c_637830]
    STXI16 [RP3+0],RP0
L_22:
    LDXI16 RP0,[RP3+2]
    LD16 RP1,[c_637930]
    CMP16 RP0,RP1
    BGE L_24
; relaxed conditional jump
    LD16 RP0,[c_637930]
    STXI16 [RP3+2],RP0
L_24:
    LDXI16 RP0,[RP3+9]
    LD16 RP1,[c_637831]
    CMP16 RP0,RP1
    BLE L_26
; relaxed conditional jump
    LD16 RP0,[c_637831]
    STXI16 [RP3+9],RP0
L_26:
    LDXI16 RP0,[RP3+11]
    LD16 RP1,[c_637931]
    CMP16 RP0,RP1
    BLE L_28
; relaxed conditional jump
    LD16 RP0,[c_637931]
    STXI16 [RP3+11],RP0
L_28:
; C render.c:16  if(r<=x||b<=y)return;
    LDXI16 RP0,[RP3+9]
    LDXI16 RP1,[RP3+0]
    CMP16 RP0,RP1
    BLE L_32
; relaxed conditional jump
    LDXI16 RP0,[RP3+11]
    LDXI16 RP1,[RP3+2]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_33
L_32:
    LDI16 RP0,1
L_33:
    OR R0,R1
    BEQ L_30
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_13
L_30:
; C render.c:18  v=c|(c<<4);n=(r-x)>>1;if(!n)return;pos=(uint16_t)y*160+(x>>1);INC=1;
    LDXI R0,[RP3+8]
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R2,4
L_34:
    SHL R0
    RCL R1
    DEC R2
    BNE L_34
    MOV16 RP1,RP0
    POP16 RP0
    OR R0,R2
    OR R1,R3
    LDI R1,0
    STXI [RP3+19],R0
    LDXI16 RP0,[RP3+9]
    LDXI16 RP1,[RP3+0]
    SUB16 RP0,RP1
    SAR R1
    RCR R0
    STXI16 [RP3+15],RP0
    LDXI16 RP0,[RP3+15]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_35
; relaxed conditional jump
    LDI16 RP0,0
    JR L_13
L_35:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x00A0
    CALL __mul
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    SAR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+17],RP0
    LDI16 RP0,0xF107
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C render.c:19  for(j=y;j<b;j++){span_write(pos,n,v);pos+=160;}
    LDXI16 RP0,[RP3+2]
    STXI16 [RP3+13],RP0
L_38:
    LDXI16 RP0,[RP3+13]
    LDXI16 RP1,[RP3+11]
    CMP16 RP0,RP1
    BGE L_40
; relaxed conditional jump
    LDXI16 RP0,[RP3+17]
    PUSH16 RP0
    LDXI16 RP0,[RP3+15]
    PUSH16 RP0
    LDXI R0,[RP3+19]
    LDI R1,0
    PUSH16 RP0
    CALL c_7370616E5F7772697465
    ADJSP +6
    LDXI16 RP0,[RP3+17]
    LDI16 RP1,0x00A0
    ADD16 RP0,RP1
    STXI16 [RP3+17],RP0
L_41:
L_39:
    LDXI16 RP0,[RP3+13]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+13],RP0
    MOV16 RP0,RP2
    JR L_38
L_40:
L_37:
L_15:
    LDI16 RP0,0
L_13:
    LDI16 RP1,20
    ADD16 RP3,RP1
    RET

c_6672616D65:
; C gui.h:32  void frame(int16_t x,int16_t y,int16_t w,int16_t h,uint8_t c);
    LDI16 RP1,16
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
L_43:
; C render.c:22  fill(x,y,w,1,c);fill(x,y+h-1,w,1,c);fill(x,y,2,h,c);fill(x+w-2,y,2,h,c);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    DEC16 RP0
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    DEC16 RP0
    DEC16 RP0
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
L_44:
    LDI16 RP0,0
L_42:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

c_626576656C:
; C gui.h:33  void bevel(int16_t x,int16_t y,int16_t w,int16_t h,uint8_t down);
    LDI16 RP1,16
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
L_46:
L_48:
L_49:
; C render.c:25  uint8_t a,b;a=down?SHADE:LIGHT;b=down?LIGHT:SHADE;
    LDXI R0,[RP3+8]
    LDI R1,0
    OR R0,R1
    BEQ L_50
; relaxed conditional jump
    LDI16 RP0,0x0003
    JR L_51
L_50:
    LDI16 RP0,0x0004
L_51:
    LDI R1,0
    STXI [RP3+9],R0
    LDXI R0,[RP3+8]
    LDI R1,0
    OR R0,R1
    BEQ L_52
; relaxed conditional jump
    LDI16 RP0,0x0004
    JR L_53
L_52:
    LDI16 RP0,0x0003
L_53:
    LDI R1,0
    STXI [RP3+10],R0
; C render.c:26  fill(x,y,w,h,FACE);fill(x,y,w,1,a);fill(x,y,2,h,a);fill(x+w-2,y,2,h,b);fill(x,y+h-1,w,1,b);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDXI R0,[RP3+9]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDXI R0,[RP3+9]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    DEC16 RP0
    DEC16 RP0
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    DEC16 RP0
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
L_47:
    LDI16 RP0,0
L_45:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

c_6C6162656C:
; C gui.h:34  void label(int16_t x,int16_t y,const char *s,uint8_t fg,uint8_t bg);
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
L_55:
L_57:
L_58:
L_59:
L_60:
L_61:
L_62:
L_63:
L_64:
L_65:
L_66:
; C render.c:30  if(y+8<=cy0||y>=cy1)return;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    LD16 RP1,[c_637930]
    CMP16 RP0,RP1
    BLE L_69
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
    JR L_70
L_69:
    LDI16 RP0,1
L_70:
    OR R0,R1
    BEQ L_67
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_54
L_67:
; C render.c:31  INC=1;
    LDI16 RP0,0xF107
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_72:
; C render.c:32  while(*s&&x<cx1){
    LDXI16 RP0,[RP3+4]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_75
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
    JR L_76
L_75:
    LDI16 RP0,0
L_76:
    OR R0,R1
    BNE +3
    JMP L_74
; C render.c:33  c=(uint8_t)*s++;if(c>127)c='?';base=(uint16_t)c<<3;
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
    BLE L_78
; relaxed conditional jump
    LDI16 RP0,0x003F
    LDI R1,0
    STXI [RP3+8],R0
L_78:
    LDXI R0,[RP3+8]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    STXI16 [RP3+14],RP0
; C render.c:34  if(x+6>cx0){for(row=0;row<8;row++){
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    LD16 RP1,[c_637830]
    CMP16 RP0,RP1
    BGT +3
    JMP L_80
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+10],R0
L_84:
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT +3
    JMP L_86
; C render.c:35  yy=y+row;if(yy<cy0||yy>=cy1)continue;
    LDXI16 RP0,[RP3+2]
    LDXI R2,[RP3+10]
    LDI R3,0
    ADD16 RP0,RP1
    STXI16 [RP3+20],RP0
    LDXI16 RP0,[RP3+20]
    LD16 RP1,[c_637930]
    CMP16 RP0,RP1
    BLT L_90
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
    JR L_91
L_90:
    LDI16 RP0,1
L_91:
    OR R0,R1
    BEQ L_88
; relaxed conditional jump
    JMP L_85
L_88:
; C render.c:36  b=font[base+row];pos=(uint16_t)yy*160+(x>>1);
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
; C render.c:37  for(j=0;j<3;j++){xx=x+(j<<1);if(xx>=cx0&&xx<cx1){
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+13],R0
L_93:
    LDXI R0,[RP3+13]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLT +3
    JMP L_95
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
    BLT L_99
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
    JR L_100
L_99:
    LDI16 RP0,0
L_100:
    OR R0,R1
    BNE +3
    JMP L_97
; C render.c:38  a=(b&64)?fg:bg;v=(b&32)?fg:bg;address(pos+j);DATA=(a<<4)|v;
    LDXI R0,[RP3+9]
    LDI R1,0
    ANDI R0,64
    LDI R1,0
    OR R0,R1
    BEQ L_102
; relaxed conditional jump
    LDXI R0,[RP3+6]
    LDI R1,0
    JR L_103
L_102:
    LDXI R0,[RP3+7]
    LDI R1,0
L_103:
    LDI R1,0
    STXI [RP3+11],R0
    LDXI R0,[RP3+9]
    LDI R1,0
    ANDI R0,32
    LDI R1,0
    OR R0,R1
    BEQ L_104
; relaxed conditional jump
    LDXI R0,[RP3+6]
    LDI R1,0
    JR L_105
L_104:
    LDXI R0,[RP3+7]
    LDI R1,0
L_105:
    LDI R1,0
    STXI [RP3+12],R0
    LDXI16 RP0,[RP3+16]
    LDXI R2,[RP3+13]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_address_83
    ADJSP +2
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI R0,[RP3+11]
    LDI R1,0
    LDI R2,4
L_106:
    SHL R0
    RCL R1
    DEC R2
    BNE L_106
    LDXI R2,[RP3+12]
    LDI R3,0
    OR R0,R2
    OR R1,R3
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_101:
L_97:
; C render.c:39  }b<<=2;}
    LDXI R0,[RP3+9]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LDI R1,0
    STXI [RP3+9],R0
L_96:
L_94:
; C render.c:37  for(j=0;j<3;j++){xx=x+(j<<1);if(xx>=cx0&&xx<cx1){
    LDXI R0,[RP3+13]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+13],R0
    MOV16 RP0,RP2
    JMP L_93
L_95:
L_92:
L_87:
L_85:
; C render.c:34  if(x+6>cx0){for(row=0;row<8;row++){
    LDXI R0,[RP3+10]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+10],R0
    MOV16 RP0,RP2
    JMP L_84
L_86:
L_83:
L_82:
L_80:
; C render.c:41  x+=6;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    STXI16 [RP3+0],RP0
L_77:
L_73:
; C render.c:32  while(*s&&x<cx1){
    JMP L_72
L_74:
L_71:
L_56:
    LDI16 RP0,0
L_54:
    LDI16 RP1,22
    ADD16 RP3,RP1
    RET

c_627574746F6E:
; C gui.h:35  void button(int16_t x,int16_t y,int16_t w,const char *s,uint8_t selected);
    LDI16 RP1,16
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
L_108:
; C render.c:45  bevel(x,y,w,15,0);if(selected)frame(x+2,y+2,w-4,11,BLUE);label(x+6,y+4,s,INK,FACE);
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
    BEQ L_110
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
L_110:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
L_109:
    LDI16 RP0,0
L_107:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

c_636865636B:
; C gui.h:36  void check(int16_t x,int16_t y,const char *s,uint8_t on,uint8_t selected,uint8_t radio);
    LDI16 RP1,16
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
L_113:
; C render.c:48  bevel(x,y,12,11,1);if(on){if(radio)fill(x+4,y+3,4,5,BLUE);else label(x+4,y+2,"x",BLUE,FACE);}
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
    BEQ L_115
; relaxed conditional jump
    LDXI R0,[RP3+8]
    LDI R1,0
    OR R0,R1
    BEQ L_118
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
    JR L_119
L_118:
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
L_119:
L_117:
L_115:
; C render.c:49  label(x+16,y+2,s,selected?BLUE:INK,FACE);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0010
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDXI R0,[RP3+7]
    LDI R1,0
    OR R0,R1
    BEQ L_120
; relaxed conditional jump
    LDI16 RP0,0x0006
    JR L_121
L_120:
    LDI16 RP0,0x000A
L_121:
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
L_114:
    LDI16 RP0,0
L_112:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

c_736C69646572:
; C gui.h:37  void slider(int16_t x,int16_t y,int16_t w,uint8_t val,uint8_t selected);
    LDI16 RP1,16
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
L_123:
; C render.c:52  fill(x,y+5,w,3,SHADE);fill(x,y+8,w,1,LIGHT);bevel(x+((uint16_t)val<<2),y,10,13,0);if(selected)frame(x,y,w,13,BLUE);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0005
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI R0,[RP3+6]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0x000A
    PUSH16 RP0
    LDI16 RP0,0x000D
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_626576656C
    ADJSP +10
    LDXI R0,[RP3+7]
    LDI R1,0
    OR R0,R1
    BEQ L_125
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,0x000D
    PUSH16 RP0
    LDI16 RP0,0x0006
    LDI R1,0
    PUSH16 RP0
    CALL c_6672616D65
    ADJSP +10
L_125:
L_124:
    LDI16 RP0,0
L_122:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

c_6D6F76655F706F696E746572:
; C gui.h:53  void move_pointer(int16_t x,int16_t y);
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
L_128:
; C render.c:69  if(x<0)x=0;if(x>318)x=318;if(y<0)y=0;if(y>239)y=239;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_130
; relaxed conditional jump
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
L_130:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x013E
    CMP16 RP0,RP1
    BLE L_132
; relaxed conditional jump
    LDI16 RP0,0x013E
    STXI16 [RP3+0],RP0
L_132:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_134
; relaxed conditional jump
    LDI16 RP0,0x0000
    STXI16 [RP3+2],RP0
L_134:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x00EF
    CMP16 RP0,RP1
    BLE L_136
; relaxed conditional jump
    LDI16 RP0,0x00EF
    STXI16 [RP3+2],RP0
L_136:
; C render.c:70  px=x;py=y;ahn8_sprite_set(0,px,py,0x8000,1);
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
L_129:
    LDI16 RP0,0
L_127:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

c_696E69745F766964656F:
; C gui.h:54  void init_video(void);
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_139:
L_141:
; C render.c:63  uint8_t i;ahn8_video_mode(0);set_theme();
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_61686E385F766964656F5F6D6F6465
    ADJSP +2
    CALL c_7365745F7468656D65
; C render.c:64  (*(volatile uint8_t*)0xF10C)=0;
    LDI16 RP0,0xF10C
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C render.c:65  for(i=0;i<64;i++)ahn8_sprite_set(i,0,0,0,0);
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_143:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0040
    CMP16 RP0,RP1
    BGE L_145
; relaxed conditional jump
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
L_144:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
    JR L_143
L_145:
L_142:
; C render.c:66  ahn8_vram_write(0x9600,cursor,32);ahn8_sprite_set(0,px,py,0x8000,1);
    LDI16 RP0,0x9600
    PUSH16 RP0
    LDI16 RP0,g_cursor_8
    PUSH16 RP0
    LDI16 RP0,0x0020
    PUSH16 RP0
    CALL c_61686E385F7672616D5F7772697465
    ADJSP +6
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
L_140:
    LDI16 RP0,0
L_138:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

c_7365745F7468656D65:
; C gui.h:55  void set_theme(void);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_147:
; C render.c:55  ahn8_palette_set(0,0x111);ahn8_palette_set(1,0xFFF);ahn8_palette_set(2,dark?0x445:0xBBC);
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0111
    PUSH16 RP0
    CALL c_61686E385F70616C657474655F736574
    ADJSP +4
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,0x0FFF
    PUSH16 RP0
    CALL c_61686E385F70616C657474655F736574
    ADJSP +4
    LDI16 RP0,0x0002
    PUSH16 RP0
    LD R0,[c_6461726B]
    LDI R1,0
    OR R0,R1
    BEQ L_149
; relaxed conditional jump
    LDI16 RP0,0x0445
    JR L_150
L_149:
    LDI16 RP0,0x0BBC
L_150:
    PUSH16 RP0
    CALL c_61686E385F70616C657474655F736574
    ADJSP +4
; C render.c:56  ahn8_palette_set(3,dark?0x223:0x667);ahn8_palette_set(4,dark?0x778:0xEEF);
    LDI16 RP0,0x0003
    PUSH16 RP0
    LD R0,[c_6461726B]
    LDI R1,0
    OR R0,R1
    BEQ L_151
; relaxed conditional jump
    LDI16 RP0,0x0223
    JR L_152
L_151:
    LDI16 RP0,0x0667
L_152:
    PUSH16 RP0
    CALL c_61686E385F70616C657474655F736574
    ADJSP +4
    LDI16 RP0,0x0004
    PUSH16 RP0
    LD R0,[c_6461726B]
    LDI R1,0
    OR R0,R1
    BEQ L_153
; relaxed conditional jump
    LDI16 RP0,0x0778
    JR L_154
L_153:
    LDI16 RP0,0x0EEF
L_154:
    PUSH16 RP0
    CALL c_61686E385F70616C657474655F736574
    ADJSP +4
; C render.c:57  ahn8_palette_set(5,dark?0x123:0x077);ahn8_palette_set(6,dark?0x9CF:0x036);
    LDI16 RP0,0x0005
    PUSH16 RP0
    LD R0,[c_6461726B]
    LDI R1,0
    OR R0,R1
    BEQ L_155
; relaxed conditional jump
    LDI16 RP0,0x0123
    JR L_156
L_155:
    LDI16 RP0,0x0077
L_156:
    PUSH16 RP0
    CALL c_61686E385F70616C657474655F736574
    ADJSP +4
    LDI16 RP0,0x0006
    PUSH16 RP0
    LD R0,[c_6461726B]
    LDI R1,0
    OR R0,R1
    BEQ L_157
; relaxed conditional jump
    LDI16 RP0,0x09CF
    JR L_158
L_157:
    LDI16 RP0,0x0036
L_158:
    PUSH16 RP0
    CALL c_61686E385F70616C657474655F736574
    ADJSP +4
; C render.c:58  ahn8_palette_set(7,0x124);ahn8_palette_set(8,0xFC5);ahn8_palette_set(9,0x3B8);
    LDI16 RP0,0x0007
    PUSH16 RP0
    LDI16 RP0,0x0124
    PUSH16 RP0
    CALL c_61686E385F70616C657474655F736574
    ADJSP +4
    LDI16 RP0,0x0008
    PUSH16 RP0
    LDI16 RP0,0x0FC5
    PUSH16 RP0
    CALL c_61686E385F70616C657474655F736574
    ADJSP +4
    LDI16 RP0,0x0009
    PUSH16 RP0
    LDI16 RP0,0x03B8
    PUSH16 RP0
    CALL c_61686E385F70616C657474655F736574
    ADJSP +4
; C render.c:59  ahn8_palette_set(10,dark?0xFFF:0x112);ahn8_palette_set(11,0xC44);
    LDI16 RP0,0x000A
    PUSH16 RP0
    LD R0,[c_6461726B]
    LDI R1,0
    OR R0,R1
    BEQ L_159
; relaxed conditional jump
    LDI16 RP0,0x0FFF
    JR L_160
L_159:
    LDI16 RP0,0x0112
L_160:
    PUSH16 RP0
    CALL c_61686E385F70616C657474655F736574
    ADJSP +4
    LDI16 RP0,0x000B
    PUSH16 RP0
    LDI16 RP0,0x0C44
    PUSH16 RP0
    CALL c_61686E385F70616C657474655F736574
    ADJSP +4
L_148:
    LDI16 RP0,0
L_146:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_address_83:
; C render.c:9  static void address(uint16_t a){LO=(uint8_t)a;HI=(uint8_t)(a>>8);}
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BLO __frame_fault
; relaxed conditional jump
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_162:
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
L_163:
    LDI16 RP0,0
L_161:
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
