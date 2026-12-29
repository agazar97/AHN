; AHN-8 C relocatable module
.extern c_66696C6C
.extern c_626576656C
.extern c_6C6162656C
.global c_7061696E745F6465736B746F70
.extern c_77696E
.extern c_6F72646572
.extern c_636F756E74
.extern c_637830
.extern c_637930
.extern c_637931
.section .bss
.section .text
__module_init:
    RET

c_7061696E745F6465736B746F70:
; C gui.h:43  void paint_desktop(void);
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
L_4:
L_5:
L_6:
; C ovl2_shell.c:11  fill(0,0,320,240,TEAL);if(cy0<16){bevel(0,0,320,16,0);
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0140
    PUSH16 RP0
    LDI16 RP0,0x00F0
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    LD16 RP0,[c_637930]
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    BLT +3
    JMP L_7
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0140
    PUSH16 RP0
    LDI16 RP0,0x0010
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_626576656C
    ADJSP +10
; C ovl2_shell.c:12  label(8,4,"AHN",INK,FACE);label(48,4,"Window",INK,FACE);label(104,4,"Help",INK,FACE);
    LDI16 RP0,0x0008
    PUSH16 RP0
    LDI16 RP0,0x0004
    PUSH16 RP0
    LDI16 RP0,str_1
    PUSH16 RP0
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
    LDI16 RP0,0x0030
    PUSH16 RP0
    LDI16 RP0,0x0004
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
    LDI16 RP0,0x0068
    PUSH16 RP0
    LDI16 RP0,0x0004
    PUSH16 RP0
    LDI16 RP0,str_3
    PUSH16 RP0
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
; C ovl2_shell.c:13  label(218,4,"Desktop 0.8.2.1",INK,FACE);}
    LDI16 RP0,0x00DA
    PUSH16 RP0
    LDI16 RP0,0x0004
    PUSH16 RP0
    LDI16 RP0,str_4
    PUSH16 RP0
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
L_9:
L_7:
; C ovl2_shell.c:14  if(cx0<94){if(cy0<162&&cy1>142)icon(144,DISK,"Disk");if(cy0<188&&cy1>168)icon(170,DEMO,"GUI");if(cy0<214&&cy1>194)icon(1
    LD16 RP0,[c_637830]
    LDI16 RP1,0x005E
    CMP16 RP0,RP1
    BLT +3
    JMP L_10
    LD16 RP0,[c_637930]
    LDI16 RP1,0x00A2
    CMP16 RP0,RP1
    BGE L_15
; relaxed conditional jump
    LD16 RP0,[c_637931]
    LDI16 RP1,0x008E
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_16
L_15:
    LDI16 RP0,0
L_16:
    OR R0,R1
    BEQ L_13
; relaxed conditional jump
    LDI16 RP0,0x0090
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_5
    PUSH16 RP0
    CALL fn_icon_104
    ADJSP +6
L_13:
    LD16 RP0,[c_637930]
    LDI16 RP1,0x00BC
    CMP16 RP0,RP1
    BGE L_19
; relaxed conditional jump
    LD16 RP0,[c_637931]
    LDI16 RP1,0x00A8
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_20
L_19:
    LDI16 RP0,0
L_20:
    OR R0,R1
    BEQ L_17
; relaxed conditional jump
    LDI16 RP0,0x00AA
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_6
    PUSH16 RP0
    CALL fn_icon_104
    ADJSP +6
L_17:
    LD16 RP0,[c_637930]
    LDI16 RP1,0x00D6
    CMP16 RP0,RP1
    BGE L_23
; relaxed conditional jump
    LD16 RP0,[c_637931]
    LDI16 RP1,0x00C2
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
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
    LDI16 RP0,0x00C4
    PUSH16 RP0
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_7
    PUSH16 RP0
    CALL fn_icon_104
    ADJSP +6
L_21:
L_12:
L_10:
; C ovl2_shell.c:15  if(cy1<=224)return;
    LD16 RP0,[c_637931]
    LDI16 RP1,0x00E0
    CMP16 RP0,RP1
    BGT L_25
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_25:
; C ovl2_shell.c:16  bevel(0,224,320,16,0);
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x00E0
    PUSH16 RP0
    LDI16 RP0,0x0140
    PUSH16 RP0
    LDI16 RP0,0x0010
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_626576656C
    ADJSP +10
; C ovl2_shell.c:17  label(6,228,"F1 Menu",INK,FACE);x=62;
    LDI16 RP0,0x0006
    PUSH16 RP0
    LDI16 RP0,0x00E4
    PUSH16 RP0
    LDI16 RP0,str_8
    PUSH16 RP0
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
    LDI16 RP0,0x003E
    STXI16 [RP3+2],RP0
; C ovl2_shell.c:18  for(i=0;i<count&&i<4;i++){j=order[i];bevel(x,226,60,12,win[j].hidden);
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_28:
    LDXI R0,[RP3+0]
    LDI R1,0
    LD R2,[c_636F756E74]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_31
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
    JR L_32
L_31:
    LDI16 RP0,0
L_32:
    OR R0,R1
    BNE +3
    JMP L_30
    LDI16 RP0,c_6F72646572
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+1],R0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0x00E2
    PUSH16 RP0
    LDI16 RP0,0x003C
    PUSH16 RP0
    LDI16 RP0,0x000C
    PUSH16 RP0
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+1]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,17
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_626576656C
    ADJSP +10
; C ovl2_shell.c:19  if(win[j].kind==WELCOME)label(x+4,228,"Welcome",INK,FACE);
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+1]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,16
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_34
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00E4
    PUSH16 RP0
    LDI16 RP0,str_9
    PUSH16 RP0
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
L_34:
; C ovl2_shell.c:20  if(win[j].kind==DEMO)label(x+4,228,"GUI demo",INK,FACE);
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+1]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,16
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_36
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00E4
    PUSH16 RP0
    LDI16 RP0,str_10
    PUSH16 RP0
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
L_36:
; C ovl2_shell.c:21  if(win[j].kind==DISK)label(x+4,228,"Disk",INK,FACE);
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+1]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,16
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_38
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00E4
    PUSH16 RP0
    LDI16 RP0,str_11
    PUSH16 RP0
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
L_38:
; C ovl2_shell.c:22  if(win[j].kind==ABOUT)label(x+4,228,"About",INK,FACE);x+=64;}
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+1]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,16
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BNE L_40
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00E4
    PUSH16 RP0
    LDI16 RP0,str_12
    PUSH16 RP0
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
L_40:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0040
    ADD16 RP0,RP1
    STXI16 [RP3+2],RP0
L_33:
L_29:
; C ovl2_shell.c:18  for(i=0;i<count&&i<4;i++){j=order[i];bevel(x,226,60,12,win[j].hidden);
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
    JMP L_28
L_30:
L_27:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

fn_icon_104:
; C ovl2_shell.c:2  static void icon(int16_t y,uint8_t kind,const char *s){
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+6]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+4]
    STXI [RP3+2],R0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+3],RP0
L_43:
; C ovl2_shell.c:3  fill(12,y,26,18,BLACK);fill(10,y-2,26,18,WHITE);fill(12,y,22,14,NAVY);
    LDI16 RP0,0x000C
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0x001A
    PUSH16 RP0
    LDI16 RP0,0x0012
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    LDI16 RP0,0x000A
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    DEC16 RP0
    DEC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x001A
    PUSH16 RP0
    LDI16 RP0,0x0012
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    LDI16 RP0,0x000C
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0x0016
    PUSH16 RP0
    LDI16 RP0,0x000E
    PUSH16 RP0
    LDI16 RP0,0x0007
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
; C ovl2_shell.c:4  if(kind==DISK){fill(16,y+2,14,6,FACE);fill(20,y+10,8,2,YELLOW);}
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_45
; relaxed conditional jump
    LDI16 RP0,0x0010
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x000E
    PUSH16 RP0
    LDI16 RP0,0x0006
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    LDI16 RP0,0x0014
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000A
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0008
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,0x0008
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
L_47:
L_45:
; C ovl2_shell.c:5  if(kind==DEMO){fill(14,y+2,18,10,TEAL);fill(16,y+4,14,2,WHITE);}
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_48
; relaxed conditional jump
    LDI16 RP0,0x000E
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x0012
    PUSH16 RP0
    LDI16 RP0,0x000A
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    LDI16 RP0,0x0010
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x000E
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
L_50:
L_48:
; C ovl2_shell.c:6  if(kind==ABOUT){label(20,y+3,"i",WHITE,NAVY);}
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BNE L_51
; relaxed conditional jump
    LDI16 RP0,0x0014
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,str_0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0007
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
L_53:
L_51:
; C ovl2_shell.c:7  label(42,y+4,s,WHITE,TEAL);
    LDI16 RP0,0x002A
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
L_44:
    LDI16 RP0,0
L_42:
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
str_0:
    .byte 105,0
str_1:
    .byte 65,72,78,0
str_2:
    .byte 87,105,110,100,111,119,0
str_3:
    .byte 72,101,108,112,0
str_4:
    .byte 68,101,115,107,116,111,112,32,48,46,56,46,50,46,49,0
str_5:
    .byte 68,105,115,107,0
str_6:
    .byte 71,85,73,0
str_7:
    .byte 65,98,111,117,116,0
str_8:
    .byte 70,49,32,77,101,110,117,0
str_9:
    .byte 87,101,108,99,111,109,101,0
str_10:
    .byte 71,85,73,32,100,101,109,111,0
str_11:
    .byte 68,105,115,107,0
str_12:
    .byte 65,98,111,117,116,0
