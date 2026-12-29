; AHN-8 C relocatable module
.extern c_636C6970
.extern c_6672616D65
.extern c_7061696E745F6465736B746F70
.extern c_7061696E745F706F707570
.extern c_72657061696E74
.global c_726564726177
.global c_64697274795F6F75746C696E65
.global c_64697274795F6D6F64616C
.global c_64697274795F77696E646F77
.global c_64697274795F7461736B626172
.global c_64697274795F7472616E736974696F6E
.global c_7365745F6D656E75
.extern c_647261775F77696E646F77
.global c_7061696E745F726567696F6E
.extern c_77696E
.extern c_6F72646572
.extern c_636F756E74
.extern c_6D656E75
.extern c_6D6F64616C
.extern c_64726167
.extern c_6478
.extern c_6479
.extern c_6477
.extern c_6468
.extern c_637830
.extern c_637930
.extern c_637831
.extern c_637931
.section .bss
.section .text
__module_init:
    RET

c_726564726177:
; C gui.h:46  void redraw(void);
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
; C ovl14_repaint.c:13  void redraw(void){repaint(0,0,320,240);}
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0140
    PUSH16 RP0
    LDI16 RP0,0x00F0
    PUSH16 RP0
    CALL c_72657061696E74
    ADJSP +8
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

c_64697274795F6F75746C696E65:
; C gui.h:48  void dirty_outline(int16_t x,int16_t y,int16_t w,int16_t h);
    LDI16 RP1,14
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
L_5:
; C ovl14_repaint.c:34  repaint(x,y,w,1);repaint(x,y+h-1,w,1);repaint(x,y,2,h);repaint(x+w-2,y,2,h);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    CALL c_72657061696E74
    ADJSP +8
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
    CALL c_72657061696E74
    ADJSP +8
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    CALL c_72657061696E74
    ADJSP +8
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
    CALL c_72657061696E74
    ADJSP +8
L_6:
    LDI16 RP0,0
L_4:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

c_64697274795F6D6F64616C:
; C gui.h:49  void dirty_modal(void);
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_8:
; C ovl14_repaint.c:32  void dirty_modal(void){repaint(50,76,220,92);}
    LDI16 RP0,0x0032
    PUSH16 RP0
    LDI16 RP0,0x004C
    PUSH16 RP0
    LDI16 RP0,0x00DC
    PUSH16 RP0
    LDI16 RP0,0x005C
    PUSH16 RP0
    CALL c_72657061696E74
    ADJSP +8
L_9:
    LDI16 RP0,0
L_7:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

c_64697274795F77696E646F77:
; C gui.h:50  void dirty_window(uint8_t id);
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_11:
; C ovl14_repaint.c:22  if(id<8&&win[id].kind)repaint(win[id].x,win[id].y,win[id].w+4,win[id].h+4);
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_15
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
    BEQ +2
    INC16 RP0
    JR L_16
L_15:
    LDI16 RP0,0
L_16:
    OR R0,R1
    BNE +3
    JMP L_13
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
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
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
    LDI16 RP1,4
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0004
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
    LDI16 RP1,6
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_72657061696E74
    ADJSP +8
L_13:
L_12:
    LDI16 RP0,0
L_10:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

c_64697274795F7461736B626172:
; C gui.h:51  void dirty_taskbar(void);
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_18:
; C ovl14_repaint.c:24  void dirty_taskbar(void){repaint(0,224,320,16);}
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x00E0
    PUSH16 RP0
    LDI16 RP0,0x0140
    PUSH16 RP0
    LDI16 RP0,0x0010
    PUSH16 RP0
    CALL c_72657061696E74
    ADJSP +8
L_19:
    LDI16 RP0,0
L_17:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

c_64697274795F7472616E736974696F6E:
; C gui.h:52  void dirty_transition(int16_t x,int16_t y,int16_t w,int16_t h,uint8_t id);
    LDI16 RP1,14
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
L_21:
; C ovl14_repaint.c:26  repaint(x,y,w+4,h+4);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_72657061696E74
    ADJSP +8
; C ovl14_repaint.c:27  if(id<8&&win[id].kind)dirty_window(id);
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_25
; relaxed conditional jump
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+8]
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
    BEQ +2
    INC16 RP0
    JR L_26
L_25:
    LDI16 RP0,0
L_26:
    OR R0,R1
    BEQ L_23
; relaxed conditional jump
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64697274795F77696E646F77
    ADJSP +2
L_23:
; C ovl14_repaint.c:28  dirty_taskbar();
    CALL c_64697274795F7461736B626172
L_22:
    LDI16 RP0,0
L_20:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

c_7365745F6D656E75:
; C gui.h:57  void set_menu(uint8_t m);
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_28:
L_30:
; C ovl14_repaint.c:16  uint8_t prev;prev=menu;menu=m;
    LD R0,[c_6D656E75]
    LDI R1,0
    LDI R1,0
    STXI [RP3+1],R0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [c_6D656E75+0],R0
; C ovl14_repaint.c:17  if(prev==1)repaint(2,16,116,76);if(prev==2)repaint(46,16,116,86);if(prev==3)repaint(102,16,132,34);
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_31
; relaxed conditional jump
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,0x0010
    PUSH16 RP0
    LDI16 RP0,0x0074
    PUSH16 RP0
    LDI16 RP0,0x004C
    PUSH16 RP0
    CALL c_72657061696E74
    ADJSP +8
L_31:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_33
; relaxed conditional jump
    LDI16 RP0,0x002E
    PUSH16 RP0
    LDI16 RP0,0x0010
    PUSH16 RP0
    LDI16 RP0,0x0074
    PUSH16 RP0
    LDI16 RP0,0x0056
    PUSH16 RP0
    CALL c_72657061696E74
    ADJSP +8
L_33:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_35
; relaxed conditional jump
    LDI16 RP0,0x0066
    PUSH16 RP0
    LDI16 RP0,0x0010
    PUSH16 RP0
    LDI16 RP0,0x0084
    PUSH16 RP0
    LDI16 RP0,0x0022
    PUSH16 RP0
    CALL c_72657061696E74
    ADJSP +8
L_35:
; C ovl14_repaint.c:18  if(m==1)repaint(2,16,116,76);if(m==2)repaint(46,16,116,86);if(m==3)repaint(102,16,132,34);
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_37
; relaxed conditional jump
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,0x0010
    PUSH16 RP0
    LDI16 RP0,0x0074
    PUSH16 RP0
    LDI16 RP0,0x004C
    PUSH16 RP0
    CALL c_72657061696E74
    ADJSP +8
L_37:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_39
; relaxed conditional jump
    LDI16 RP0,0x002E
    PUSH16 RP0
    LDI16 RP0,0x0010
    PUSH16 RP0
    LDI16 RP0,0x0074
    PUSH16 RP0
    LDI16 RP0,0x0056
    PUSH16 RP0
    CALL c_72657061696E74
    ADJSP +8
L_39:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_41
; relaxed conditional jump
    LDI16 RP0,0x0066
    PUSH16 RP0
    LDI16 RP0,0x0010
    PUSH16 RP0
    LDI16 RP0,0x0084
    PUSH16 RP0
    LDI16 RP0,0x0022
    PUSH16 RP0
    CALL c_72657061696E74
    ADJSP +8
L_41:
L_29:
    LDI16 RP0,0
L_27:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

c_7061696E745F726567696F6E:
; C ovl14_repaint.c:3  void paint_region(int16_t x,int16_t y,int16_t w,int16_t h){
    LDI16 RP1,16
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
L_44:
L_46:
L_47:
L_48:
; C ovl14_repaint.c:4  uint8_t i,id,start;clip(x,y,w,h);if(cx0>=cx1||cy0>=cy1)return;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    CALL c_636C6970
    ADJSP +8
    LD16 RP0,[c_637830]
    LD16 RP1,[c_637831]
    CMP16 RP0,RP1
    BGE L_51
; relaxed conditional jump
    LD16 RP0,[c_637930]
    LD16 RP1,[c_637931]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_52
L_51:
    LDI16 RP0,1
L_52:
    OR R0,R1
    BEQ L_49
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_43
L_49:
; C ovl14_repaint.c:6  start=0;for(i=count;i>0;i--){id=order[i-1];
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+10],R0
    LD R0,[c_636F756E74]
    LDI R1,0
    LDI R1,0
    STXI [RP3+8],R0
L_54:
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGT +3
    JMP L_56
    LDI16 RP0,c_6F72646572
    PUSH16 RP0
    LDXI R0,[RP3+8]
    LDI R1,0
    DEC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+9],R0
; C ovl14_repaint.c:7  if(!win[id].hidden&&win[id].kind&&win[id].x<=cx0&&win[id].y<=cy0&&win[id].x+win[id].w>=cx1&&win[id].y+win[id].h>=cy1){st
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+9]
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
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_68
; relaxed conditional jump
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+9]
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
    BEQ +2
    INC16 RP0
    JR L_69
L_68:
    LDI16 RP0,0
L_69:
    OR R0,R1
    BEQ L_66
; relaxed conditional jump
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+9]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LD16 RP1,[c_637830]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_67
L_66:
    LDI16 RP0,0
L_67:
    OR R0,R1
    BEQ L_64
; relaxed conditional jump
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+9]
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
    LD16 RP1,[c_637930]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_65
L_64:
    LDI16 RP0,0
L_65:
    OR R0,R1
    BEQ L_62
; relaxed conditional jump
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+9]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+9]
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
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LD16 RP1,[c_637831]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_63
L_62:
    LDI16 RP0,0
L_63:
    OR R0,R1
    BEQ L_60
; relaxed conditional jump
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+9]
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
    PUSH16 RP0
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+9]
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
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LD16 RP1,[c_637931]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_61
L_60:
    LDI16 RP0,0
L_61:
    OR R0,R1
    BEQ L_58
; relaxed conditional jump
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    STXI [RP3+10],R0
    JR L_56
L_70:
L_58:
L_57:
L_55:
; C ovl14_repaint.c:6  start=0;for(i=count;i>0;i--){id=order[i-1];
    LDXI R0,[RP3+8]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    STXI [RP3+8],R0
    MOV16 RP0,RP2
    JMP L_54
L_56:
L_53:
; C ovl14_repaint.c:9  if(!start)paint_desktop();else start--;
    LDXI R0,[RP3+10]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_71
; relaxed conditional jump
    CALL c_7061696E745F6465736B746F70
    JR L_72
L_71:
    LDXI R0,[RP3+10]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    STXI [RP3+10],R0
    MOV16 RP0,RP2
L_72:
; C ovl14_repaint.c:10  for(i=start;i<count;i++)draw_window(order[i]);
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI R1,0
    STXI [RP3+8],R0
L_74:
    LDXI R0,[RP3+8]
    LDI R1,0
    LD R2,[c_636F756E74]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_76
; relaxed conditional jump
    LDI16 RP0,c_6F72646572
    LDXI R2,[RP3+8]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_647261775F77696E646F77
    ADJSP +2
L_75:
    LDXI R0,[RP3+8]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+8],R0
    MOV16 RP0,RP2
    JR L_74
L_76:
L_73:
; C ovl14_repaint.c:11  if(menu||modal)paint_popup();if(drag)frame(dx,dy,dw,dh,WHITE);
    LD R0,[c_6D656E75]
    LDI R1,0
    OR R0,R1
    BNE L_79
; relaxed conditional jump
    LD R0,[c_6D6F64616C]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_80
L_79:
    LDI16 RP0,1
L_80:
    OR R0,R1
    BEQ L_77
; relaxed conditional jump
    CALL c_7061696E745F706F707570
L_77:
    LD R0,[c_64726167]
    LDI R1,0
    OR R0,R1
    BEQ L_81
; relaxed conditional jump
    LD16 RP0,[c_6478]
    PUSH16 RP0
    LD16 RP0,[c_6479]
    PUSH16 RP0
    LD16 RP0,[c_6477]
    PUSH16 RP0
    LD16 RP0,[c_6468]
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_6672616D65
    ADJSP +10
L_81:
L_45:
    LDI16 RP0,0
L_43:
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
