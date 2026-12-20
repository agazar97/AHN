; AHN-8 C relocatable module
.extern c_66696C6C
.extern c_626576656C
.extern c_6C6162656C
.extern c_7061696E745F636F6E74656E74
.global c_647261775F77696E646F77
.extern c_77696E
.extern c_616374697665
.extern c_637830
.extern c_637930
.extern c_637831
.extern c_637931
.section .bss
.section .text
__module_init:
    RET

fn_title_for_104:
; C ovl6_compositor.c:2  static const char *title_for(uint8_t k){
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_2:
; C ovl6_compositor.c:3  if(k==WELCOME)return "Welcome";if(k==DEMO)return "GUI demonstration";if(k==DISK)return "Disk";return "About";
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_4
; relaxed conditional jump
    LDI16 RP0,str_0
    JR L_1
L_4:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_6
; relaxed conditional jump
    LDI16 RP0,str_1
    JR L_1
L_6:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_8
; relaxed conditional jump
    LDI16 RP0,str_2
    JR L_1
L_8:
    LDI16 RP0,str_3
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_647261775F77696E646F77:
; C ovl6_compositor.c:5  void draw_window(uint8_t id){
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_11:
L_13:
L_14:
L_15:
L_16:
L_17:
; C ovl6_compositor.c:7  x=win[id].x;y=win[id].y;w=win[id].w;h=win[id].h;
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+1],RP0
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+3],RP0
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,4
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+5],RP0
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,6
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+7],RP0
; C ovl6_compositor.c:8  if(win[id].hidden||!win[id].kind||x+w+4<=cx0||x>=cx1||y+h+4<=cy0||y>=cy1)return;
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+0]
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
    OR R0,R1
    BNE L_28
; relaxed conditional jump
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+0]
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
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_29
L_28:
    LDI16 RP0,1
L_29:
    OR R0,R1
    BNE L_26
; relaxed conditional jump
    LDXI16 RP0,[RP3+1]
    LDXI16 RP1,[RP3+5]
    ADD16 RP0,RP1
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    LD16 RP1,[c_637830]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_27
L_26:
    LDI16 RP0,1
L_27:
    OR R0,R1
    BNE L_24
; relaxed conditional jump
    LDXI16 RP0,[RP3+1]
    LD16 RP1,[c_637831]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_25
L_24:
    LDI16 RP0,1
L_25:
    OR R0,R1
    BNE L_22
; relaxed conditional jump
    LDXI16 RP0,[RP3+3]
    LDXI16 RP1,[RP3+7]
    ADD16 RP0,RP1
    LDI16 RP1,0x0004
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
    JR L_23
L_22:
    LDI16 RP0,1
L_23:
    OR R0,R1
    BNE L_20
; relaxed conditional jump
    LDXI16 RP0,[RP3+3]
    LD16 RP1,[c_637931]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_21
L_20:
    LDI16 RP0,1
L_21:
    OR R0,R1
    BEQ L_18
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_10
L_18:
; C ovl6_compositor.c:9  if(cx0>=x+4&&cx1<=x+w-4&&cy0>=y+16&&cy1<=y+h-4){
    LD16 RP0,[c_637830]
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLT L_36
; relaxed conditional jump
    LD16 RP0,[c_637831]
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    LDXI16 RP1,[RP3+5]
    ADD16 RP0,RP1
    LDI16 RP1,0x0004
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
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
    LD16 RP0,[c_637930]
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x0010
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_35
L_34:
    LDI16 RP0,0
L_35:
    OR R0,R1
    BEQ L_32
; relaxed conditional jump
    LD16 RP0,[c_637931]
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    LDXI16 RP1,[RP3+7]
    ADD16 RP0,RP1
    LDI16 RP1,0x0004
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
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
    LDI16 RP0,0
L_33:
    OR R0,R1
    BNE +3
    JMP L_30
; C ovl6_compositor.c:10  fill(cx0,cy0,cx1-cx0,cy1-cy0,FACE);paint_content(win[id].kind,x,y,w,h);return;
    LD16 RP0,[c_637830]
    PUSH16 RP0
    LD16 RP0,[c_637930]
    PUSH16 RP0
    LD16 RP0,[c_637831]
    LD16 RP1,[c_637830]
    SUB16 RP0,RP1
    PUSH16 RP0
    LD16 RP0,[c_637931]
    LD16 RP1,[c_637930]
    SUB16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+0]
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
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    PUSH16 RP0
    LDXI16 RP0,[RP3+5]
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    PUSH16 RP0
    CALL c_7061696E745F636F6E74656E74
    ADJSP +10
    LDI16 RP0,0
    JMP L_10
L_38:
L_30:
; C ovl6_compositor.c:12  fill(x+4,y+4,w,h,BLACK);bevel(x,y,w,h,0);
    LDXI16 RP0,[RP3+1]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+5]
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    PUSH16 RP0
    LDXI16 RP0,[RP3+5]
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_626576656C
    ADJSP +10
; C ovl6_compositor.c:13  c=id==active?BLUE:SHADE;fill(x+4,y+3,w-8,13,c);label(x+8,y+6,title_for(win[id].kind),WHITE,c);
    LDXI R0,[RP3+0]
    LDI R1,0
    LD R2,[c_616374697665]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_39
; relaxed conditional jump
    LDI16 RP0,0x0006
    JR L_40
L_39:
    LDI16 RP0,0x0003
L_40:
    LDI R1,0
    STXI [RP3+9],R0
    LDXI16 RP0,[RP3+1]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+5]
    LDI16 RP1,0x0008
    SUB16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x000D
    PUSH16 RP0
    LDXI R0,[RP3+9]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    LDXI16 RP0,[RP3+1]
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+0]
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
    LDI R1,0
    PUSH16 RP0
    CALL fn_title_for_104
    ADJSP +2
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+9]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
; C ovl6_compositor.c:14  bevel(x+w-42,y+4,12,11,0);label(x+w-40,y+6,"-",INK,FACE);
    LDXI16 RP0,[RP3+1]
    LDXI16 RP1,[RP3+5]
    ADD16 RP0,RP1
    LDI16 RP1,0x002A
    SUB16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x000C
    PUSH16 RP0
    LDI16 RP0,0x000B
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_626576656C
    ADJSP +10
    LDXI16 RP0,[RP3+1]
    LDXI16 RP1,[RP3+5]
    ADD16 RP0,RP1
    LDI16 RP1,0x0028
    SUB16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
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
; C ovl6_compositor.c:15  bevel(x+w-28,y+4,12,11,0);label(x+w-26,y+6,"+",INK,FACE);
    LDXI16 RP0,[RP3+1]
    LDXI16 RP1,[RP3+5]
    ADD16 RP0,RP1
    LDI16 RP1,0x001C
    SUB16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x000C
    PUSH16 RP0
    LDI16 RP0,0x000B
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_626576656C
    ADJSP +10
    LDXI16 RP0,[RP3+1]
    LDXI16 RP1,[RP3+5]
    ADD16 RP0,RP1
    LDI16 RP1,0x001A
    SUB16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,str_5
    PUSH16 RP0
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
; C ovl6_compositor.c:16  bevel(x+w-14,y+4,10,11,0);label(x+w-12,y+6,"x",INK,FACE);
    LDXI16 RP0,[RP3+1]
    LDXI16 RP1,[RP3+5]
    ADD16 RP0,RP1
    LDI16 RP1,0x000E
    SUB16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x000A
    PUSH16 RP0
    LDI16 RP0,0x000B
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_626576656C
    ADJSP +10
    LDXI16 RP0,[RP3+1]
    LDXI16 RP1,[RP3+5]
    ADD16 RP0,RP1
    LDI16 RP1,0x000C
    SUB16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x0006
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
; C ovl6_compositor.c:17  paint_content(win[id].kind,x,y,w,h);fill(x+w-8,y+h-4,4,2,SHADE);
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+0]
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
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    PUSH16 RP0
    LDXI16 RP0,[RP3+5]
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    PUSH16 RP0
    CALL c_7061696E745F636F6E74656E74
    ADJSP +10
    LDXI16 RP0,[RP3+1]
    LDXI16 RP1,[RP3+5]
    ADD16 RP0,RP1
    LDI16 RP1,0x0008
    SUB16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    LDXI16 RP1,[RP3+7]
    ADD16 RP0,RP1
    LDI16 RP1,0x0004
    SUB16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0004
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
L_12:
    LDI16 RP0,0
L_10:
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
    .byte 87,101,108,99,111,109,101,0
str_1:
    .byte 71,85,73,32,100,101,109,111,110,115,116,114,97,116,105,111
    .byte 110,0
str_2:
    .byte 68,105,115,107,0
str_3:
    .byte 65,98,111,117,116,0
str_4:
    .byte 45,0
str_5:
    .byte 43,0
str_6:
    .byte 120,0
