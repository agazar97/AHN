; AHN-8 C relocatable module
.extern c_66696C6C
.extern c_6C6162656C
.global c_62726F777365725F7061696E74
.extern c_637930
.extern c_637931
.extern c_656469745F6D6F6465
.extern c_636F6E6669726D5F64656C657465
.extern c_6974656D73
.extern c_666F6C64657273
.extern c_746F74616C
.extern c_73656C6563746564
.extern c_6465707468
.extern c_6669727374
.extern c_6572726F72
.extern c_656469745F6E616D65
.extern c_7374617475735F74657874
.section .bss
.section .text
__module_init:
    RET

c_62726F777365725F7061696E74:
; C gui.h:88  void browser_paint(int16_t x,int16_t y,int16_t w,int16_t h);
    LDI16 RP1,55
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
L_2:
L_4:
L_5:
L_6:
L_7:
L_8:
L_9:
L_10:
; C ovl7_text.c:9  uint8_t i,j,v;uint16_t n;char text[18],hextext[5],info[19];(void)h;
    LDXI16 RP0,[RP3+6]
; C ovl7_text.c:10  label(x+12,y+23,"SD CARD /",BLUE,FACE);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0017
    ADD16 RP0,RP1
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
; C ovl7_text.c:11  if(depth)label(x+86,y+23,folders[depth-1].name,INK,FACE);
    LD R0,[c_6465707468]
    LDI R1,0
    OR R0,R1
    BEQ L_11
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0056
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0017
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_666F6C64657273
    PUSH16 RP0
    LD R0,[c_6465707468]
    LDI R1,0
    DEC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,22
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
L_11:
; C ovl7_text.c:12  if(error){
    LD16 RP0,[c_6572726F72]
    OR R0,R1
    BNE +3
    JMP L_13
; C ovl7_text.c:13  n=error;for(i=0;i<4;i++){v=(n>>(12-i*4))&15;hextext[i]=v<10?'0'+v:'A'+v-10;}hextext[4]=0;
    LD16 RP0,[c_6572726F72]
    STXI16 [RP3+11],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+8],R0
L_17:
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLT +3
    JMP L_19
    LDXI16 RP0,[RP3+11]
    PUSH16 RP0
    LDI16 RP0,0x000C
    PUSH16 RP0
    LDXI R0,[RP3+8]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ANDI R2,15
    BEQ L_22
L_21:
    SHR R1
    RCR R0
    DEC R2
    BNE L_21
L_22:
    ANDI R0,15
    LDI R1,0
    LDI R1,0
    STXI [RP3+10],R0
    LDI16 RP0,31
    ADD16 RP0,RP3
    LDXI R2,[RP3+8]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BGE L_23
; relaxed conditional jump
    LDI16 RP0,0x0030
    LDXI R2,[RP3+10]
    LDI R3,0
    ADD16 RP0,RP1
    JR L_24
L_23:
    LDI16 RP0,0x0041
    LDXI R2,[RP3+10]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x000A
    SUB16 RP0,RP1
L_24:
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_20:
L_18:
    LDXI R0,[RP3+8]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+8],R0
    MOV16 RP0,RP2
    JMP L_17
L_19:
L_16:
    LDI16 RP0,31
    ADD16 RP0,RP3
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ovl7_text.c:14  label(x+12,y+43,"DISK ERROR",RED,FACE);label(x+12,y+56,hextext,INK,FACE);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x002B
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,str_1
    PUSH16 RP0
    LDI16 RP0,0x000B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0038
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,31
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
; C ovl7_text.c:15  label(x+12,y+145,"R: Retry   Backspace: Up",INK,FACE);return;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0091
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,str_2
    PUSH16 RP0
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
    LDI16 RP0,0
    JMP L_1
L_15:
L_13:
; C ovl7_text.c:17  for(i=0;i<7;i++){
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+8],R0
L_26:
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BLT +3
    JMP L_28
; C ovl7_text.c:18  if(y+38+i*14>=cy1||y+51+i*14<=cy0)continue;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0026
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI16 RP1,0x000E
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LD16 RP1,[c_637931]
    CMP16 RP0,RP1
    BGE L_32
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0033
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI16 RP1,0x000E
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LD16 RP1,[c_637930]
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
    JMP L_27
L_30:
; C ovl7_text.c:19  j=i;
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    STXI [RP3+9],R0
; C ovl7_text.c:20  fill(x+10,y+38+i*14,w-20,13,j==selected&&j<total?BLUE:FACE);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000A
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0026
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI16 RP1,0x000E
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0014
    SUB16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x000D
    PUSH16 RP0
    LDXI R0,[RP3+9]
    LDI R1,0
    LD R2,[c_73656C6563746564]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_36
; relaxed conditional jump
    LDXI R0,[RP3+9]
    LDI R1,0
    LD R2,[c_746F74616C]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_37
L_36:
    LDI16 RP0,0
L_37:
    OR R0,R1
    BEQ L_34
; relaxed conditional jump
    LDI16 RP0,0x0006
    JR L_35
L_34:
    LDI16 RP0,0x0002
L_35:
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
; C ovl7_text.c:21  if(j>=total)continue;
    LDXI R0,[RP3+9]
    LDI R1,0
    LD R2,[c_746F74616C]
    LDI R3,0
    CMP16 RP0,RP1
    BLT L_38
; relaxed conditional jump
    JMP L_27
L_38:
; C ovl7_text.c:22  text[0]=(items[j].attributes&AHN8_FS_DIRECTORY)?'>':' ';
    LDI16 RP0,13
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_6974656D73
    LDXI R2,[RP3+9]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,22
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,13
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    BEQ L_40
; relaxed conditional jump
    LDI16 RP0,0x003E
    JR L_41
L_40:
    LDI16 RP0,0x0020
L_41:
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ovl7_text.c:23  text[1]=' ';
    LDI16 RP0,13
    ADD16 RP0,RP3
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ovl7_text.c:24  for(v=0;v<13&&items[j].name[v];v++)text[v+2]=items[j].name[v];
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+10],R0
L_43:
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    BGE L_46
; relaxed conditional jump
    LDI16 RP0,c_6974656D73
    LDXI R2,[RP3+9]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,22
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDXI R2,[RP3+10]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_47
L_46:
    LDI16 RP0,0
L_47:
    OR R0,R1
    BEQ L_45
; relaxed conditional jump
    LDI16 RP0,13
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+10]
    LDI R1,0
    INC16 RP0
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_6974656D73
    LDXI R2,[RP3+9]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,22
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDXI R2,[RP3+10]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_44:
    LDXI R0,[RP3+10]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+10],R0
    MOV16 RP0,RP2
    JMP L_43
L_45:
L_42:
; C ovl7_text.c:25  text[v+2]=0;
    LDI16 RP0,13
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+10]
    LDI R1,0
    INC16 RP0
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ovl7_text.c:26  label(x+13,y+40+i*14,text,j==selected?WHITE:INK,j==selected?BLUE:FACE);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000D
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0028
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI16 RP1,0x000E
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,13
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+9]
    LDI R1,0
    LD R2,[c_73656C6563746564]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_48
; relaxed conditional jump
    LDI16 RP0,0x0001
    JR L_49
L_48:
    LDI16 RP0,0x000A
L_49:
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+9]
    LDI R1,0
    LD R2,[c_73656C6563746564]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_50
; relaxed conditional jump
    LDI16 RP0,0x0006
    JR L_51
L_50:
    LDI16 RP0,0x0002
L_51:
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
L_29:
L_27:
; C ovl7_text.c:17  for(i=0;i<7;i++){
    LDXI R0,[RP3+8]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+8],R0
    MOV16 RP0,RP2
    JMP L_26
L_28:
L_25:
; C ovl7_text.c:28  if(total){
    LD R0,[c_746F74616C]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_52
; C ovl7_text.c:29  n=items[selected].size_low;
    LDI16 RP0,c_6974656D73
    LD R2,[c_73656C6563746564]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,22
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,18
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+11],RP0
; C ovl7_text.c:30  info[0]=(items[selected].attributes&AHN8_FS_DIRECTORY)?'D':'F';info[1]=' ';
    LDI16 RP0,36
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_6974656D73
    LD R2,[c_73656C6563746564]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,22
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,13
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    BEQ L_55
; relaxed conditional jump
    LDI16 RP0,0x0044
    JR L_56
L_55:
    LDI16 RP0,0x0046
L_56:
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,36
    ADD16 RP0,RP3
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ovl7_text.c:31  for(i=0;i<4;i++){v=(n>>(12-i*4))&15;info[i+2]=v<10?'0'+v:'A'+v-10;}
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+8],R0
L_58:
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLT +3
    JMP L_60
    LDXI16 RP0,[RP3+11]
    PUSH16 RP0
    LDI16 RP0,0x000C
    PUSH16 RP0
    LDXI R0,[RP3+8]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ANDI R2,15
    BEQ L_63
L_62:
    SHR R1
    RCR R0
    DEC R2
    BNE L_62
L_63:
    ANDI R0,15
    LDI R1,0
    LDI R1,0
    STXI [RP3+10],R0
    LDI16 RP0,36
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+8]
    LDI R1,0
    INC16 RP0
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BGE L_64
; relaxed conditional jump
    LDI16 RP0,0x0030
    LDXI R2,[RP3+10]
    LDI R3,0
    ADD16 RP0,RP1
    JR L_65
L_64:
    LDI16 RP0,0x0041
    LDXI R2,[RP3+10]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x000A
    SUB16 RP0,RP1
L_65:
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_61:
L_59:
    LDXI R0,[RP3+8]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+8],R0
    MOV16 RP0,RP2
    JMP L_58
L_60:
L_57:
; C ovl7_text.c:32  info[6]=' ';info[7]='#';n=first+selected+1;
    LDI16 RP0,36
    ADD16 RP0,RP3
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,36
    ADD16 RP0,RP3
    LDI16 RP1,0x0007
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0023
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LD16 RP0,[c_6669727374]
    LD R2,[c_73656C6563746564]
    LDI R3,0
    ADD16 RP0,RP1
    INC16 RP0
    STXI16 [RP3+11],RP0
; C ovl7_text.c:33  for(i=0;i<4;i++){v=(n>>(12-i*4))&15;info[8+i]=v<10?'0'+v:'A'+v-10;}
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+8],R0
L_67:
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLT +3
    JMP L_69
    LDXI16 RP0,[RP3+11]
    PUSH16 RP0
    LDI16 RP0,0x000C
    PUSH16 RP0
    LDXI R0,[RP3+8]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ANDI R2,15
    BEQ L_72
L_71:
    SHR R1
    RCR R0
    DEC R2
    BNE L_71
L_72:
    ANDI R0,15
    LDI R1,0
    LDI R1,0
    STXI [RP3+10],R0
    LDI16 RP0,36
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0008
    LDXI R2,[RP3+8]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BGE L_73
; relaxed conditional jump
    LDI16 RP0,0x0030
    LDXI R2,[RP3+10]
    LDI R3,0
    ADD16 RP0,RP1
    JR L_74
L_73:
    LDI16 RP0,0x0041
    LDXI R2,[RP3+10]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x000A
    SUB16 RP0,RP1
L_74:
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_70:
L_68:
    LDXI R0,[RP3+8]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+8],R0
    MOV16 RP0,RP2
    JMP L_67
L_69:
L_66:
; C ovl7_text.c:34  info[12]=0;label(x+12,y+30,info,INK,FACE);
    LDI16 RP0,36
    ADD16 RP0,RP3
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x001E
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,36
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
L_54:
L_52:
; C ovl7_text.c:36  if(edit_mode){label(x+12,y+138,edit_mode==1?"New folder:":"Rename:",INK,FACE);label(x+96,y+138,edit_name,BLUE,FACE);}
    LD R0,[c_656469745F6D6F6465]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_75
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x008A
    ADD16 RP0,RP1
    PUSH16 RP0
    LD R0,[c_656469745F6D6F6465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_78
; relaxed conditional jump
    LDI16 RP0,str_3
    JR L_79
L_78:
    LDI16 RP0,str_4
L_79:
    PUSH16 RP0
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0060
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x008A
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_656469745F6E616D65
    PUSH16 RP0
    LDI16 RP0,0x0006
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
L_77:
    JR L_76
L_75:
; C ovl7_text.c:37  else if(confirm_delete)label(x+12,y+138,"Delete selected? Y / N",RED,FACE);
    LD R0,[c_636F6E6669726D5F64656C657465]
    LDI R1,0
    OR R0,R1
    BEQ L_80
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x008A
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,str_5
    PUSH16 RP0
    LDI16 RP0,0x000B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
    JR L_81
L_80:
; C ovl7_text.c:38  else label(x+12,y+138,status_text,INK,FACE);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x008A
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_7374617475735F74657874
    PUSH16 RP0
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
L_81:
L_76:
; C ovl7_text.c:39  label(x+12,y+150,"N New F2 Rename D Delete",INK,FACE);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0096
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,str_6
    PUSH16 RP0
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
; C ovl7_text.c:40  label(x+12,y+161,"C Copy X Move P Paste",INK,FACE);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x00A1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,str_7
    PUSH16 RP0
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,55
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
    .byte 83,68,32,67,65,82,68,32,47,0
str_1:
    .byte 68,73,83,75,32,69,82,82,79,82,0
str_2:
    .byte 82,58,32,82,101,116,114,121,32,32,32,66,97,99,107,115
    .byte 112,97,99,101,58,32,85,112,0
str_3:
    .byte 78,101,119,32,102,111,108,100,101,114,58,0
str_4:
    .byte 82,101,110,97,109,101,58,0
str_5:
    .byte 68,101,108,101,116,101,32,115,101,108,101,99,116,101,100,63
    .byte 32,89,32,47,32,78,0
str_6:
    .byte 78,32,78,101,119,32,70,50,32,82,101,110,97,109,101,32
    .byte 68,32,68,101,108,101,116,101,0
str_7:
    .byte 67,32,67,111,112,121,32,88,32,77,111,118,101,32,80,32
    .byte 80,97,115,116,101,0
