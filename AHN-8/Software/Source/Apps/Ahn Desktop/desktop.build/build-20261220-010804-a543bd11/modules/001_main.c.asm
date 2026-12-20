; AHN-8 C relocatable module
.extern c_61686E385F746578745F7265736574
.extern c_61686E385F706164
.extern c_61686E385F6D696C6C6973
.extern c_61686E385F617564696F5F73746F70
.extern c_61686E385F766964656F5F6D6F6465
.extern c_61686E385F64656C61795F6D73
.extern c_61686E385F746F6E65
.extern c_61686E385F6E6F74655F6F6666
.extern c_61686E385F636F6E736F6C65325F6B6579
.extern c_636C6970
.extern c_66696C6C
.extern c_6672616D65
.extern c_626576656C
.extern c_6C6162656C
.extern c_7061696E745F636F6E74656E74
.extern c_7061696E745F6465736B746F70
.extern c_7061696E745F706F707570
.global c_72657061696E74
.global c_726564726177
.global c_696E76616C69646174655F77696E646F77
.global c_696E76616C69646174655F636F6E74726F6C
.global c_7365745F6D656E75
.global c_6F70656E5F77696E646F77
.global c_72616973655F77696E646F77
.global c_636C6F73655F77696E646F77
.global c_6D696E696D697A655F77696E646F77
.global c_6D6178696D697A655F77696E646F77
.extern c_636C69636B
.extern c_6B65795F6576656E74
.extern c_6D6F76655F706F696E746572
.extern c_696E69745F766964656F
.global c_62656570
.global c_6D61696E
.global c_77696E
.global c_6F72646572
.global c_636F756E74
.global c_616374697665
.global c_6D656E75
.global c_6D6F64616C
.global c_666F637573
.global c_6461726B
.global c_736F756E64
.global c_766F6C756D65
.global c_7363726F6C6C
.global c_65646974696E67
.global c_64726167
.global c_71756974
.global c_7265616479
.global c_7078
.global c_7079
.global c_6478
.global c_6479
.global c_6477
.global c_6468
.global c_6E616D65
.global c_6576656E745F73657269616C
.extern c_637830
.extern c_637930
.extern c_637831
.extern c_637931
.section .bss
c_77696E:
.space 152
c_6F72646572:
.space 8
c_636F756E74:
.space 1
c_616374697665:
.space 1
c_6D656E75:
.space 1
c_6D6F64616C:
.space 1
c_666F637573:
.space 1
c_6461726B:
.space 1
c_736F756E64:
.space 1
c_766F6C756D65:
.space 1
c_7363726F6C6C:
.space 1
c_65646974696E67:
.space 1
c_64726167:
.space 1
c_71756974:
.space 1
c_7265616479:
.space 1
c_7078:
.space 2
c_7079:
.space 2
c_6478:
.space 2
c_6479:
.space 2
c_6477:
.space 2
c_6468:
.space 2
c_6E616D65:
.space 16
c_6576656E745F73657269616C:
.space 2
.section .text
__module_init:
    RET

c_72657061696E74:
; C gui.h:41  void repaint(int16_t x,int16_t y,int16_t w,int16_t h);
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
L_2:
L_4:
; C main.c:22  uint8_t i;clip(x,y,w,h);if(cx0>=cx1||cy0>=cy1)return;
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
    BGE L_7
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
    JR L_8
L_7:
    LDI16 RP0,1
L_8:
    OR R0,R1
    BEQ L_5
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_5:
; C main.c:23  paint_desktop();for(i=0;i<count;i++)draw_window(order[i]);paint_popup();
    CALL c_7061696E745F6465736B746F70
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+8],R0
L_10:
    LDXI R0,[RP3+8]
    LDI R1,0
    LD R2,[c_636F756E74]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_12
; relaxed conditional jump
    LDI16 RP0,c_6F72646572
    LDXI R2,[RP3+8]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_draw_window_83
    ADJSP +2
L_11:
    LDXI R0,[RP3+8]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+8],R0
    MOV16 RP0,RP2
    JR L_10
L_12:
L_9:
    CALL c_7061696E745F706F707570
; C main.c:24  if(drag)frame(dx,dy,dw,dh,WHITE);
    LD R0,[c_64726167]
    LDI R1,0
    OR R0,R1
    BEQ L_13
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
L_13:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

c_726564726177:
; C gui.h:42  void redraw(void);
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_16:
; C main.c:26  void redraw(void){repaint(0,0,320,240);}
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
L_17:
    LDI16 RP0,0
L_15:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

c_696E76616C69646174655F77696E646F77:
; C gui.h:43  void invalidate_window(uint8_t id);
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_19:
; C main.c:27  void invalidate_window(uint8_t id){if(id<8&&win[id].kind)repaint(win[id].x,win[id].y,win[id].w+4,win[id].h+4);}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_23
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
    JR L_24
L_23:
    LDI16 RP0,0
L_24:
    OR R0,R1
    BNE +3
    JMP L_21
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
L_21:
L_20:
    LDI16 RP0,0
L_18:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

c_696E76616C69646174655F636F6E74726F6C:
; C gui.h:44  void invalidate_control(uint8_t f);
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_26:
L_28:
L_29:
; C main.c:29  int16_t y,h;if(active>=8||win[active].kind!=DEMO)return;
    LD R0,[c_616374697665]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_32
; relaxed conditional jump
    LDI16 RP0,c_77696E
    LD R2,[c_616374697665]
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
    LDI16 RP0,1
    BNE +4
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
    JMP L_25
L_30:
; C main.c:30  y=18;h=19;if(f==1){y=40;h=15;}if(f==2||f==3){y=58;h=16;}
    LDI16 RP0,0x0012
    STXI16 [RP3+1],RP0
    LDI16 RP0,0x0013
    STXI16 [RP3+3],RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_34
; relaxed conditional jump
    LDI16 RP0,0x0028
    STXI16 [RP3+1],RP0
    LDI16 RP0,0x000F
    STXI16 [RP3+3],RP0
L_36:
L_34:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BEQ L_39
; relaxed conditional jump
    LDXI R0,[RP3+0]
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
    JR L_40
L_39:
    LDI16 RP0,1
L_40:
    OR R0,R1
    BEQ L_37
; relaxed conditional jump
    LDI16 RP0,0x003A
    STXI16 [RP3+1],RP0
    LDI16 RP0,0x0010
    STXI16 [RP3+3],RP0
L_41:
L_37:
; C main.c:31  if(f==4){y=77;h=17;}if(f==5){y=97;h=17;}if(f>=6){y=118;h=19;}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BNE L_42
; relaxed conditional jump
    LDI16 RP0,0x004D
    STXI16 [RP3+1],RP0
    LDI16 RP0,0x0011
    STXI16 [RP3+3],RP0
L_44:
L_42:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BNE L_45
; relaxed conditional jump
    LDI16 RP0,0x0061
    STXI16 [RP3+1],RP0
    LDI16 RP0,0x0011
    STXI16 [RP3+3],RP0
L_47:
L_45:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    BLT L_48
; relaxed conditional jump
    LDI16 RP0,0x0076
    STXI16 [RP3+1],RP0
    LDI16 RP0,0x0013
    STXI16 [RP3+3],RP0
L_50:
L_48:
; C main.c:32  repaint(win[active].x+8,win[active].y+y,win[active].w-16,h);
    LDI16 RP0,c_77696E
    LD R2,[c_616374697665]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_77696E
    LD R2,[c_616374697665]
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
    LDXI16 RP1,[RP3+1]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_77696E
    LD R2,[c_616374697665]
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
    LDI16 RP1,0x0010
    SUB16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    PUSH16 RP0
    CALL c_72657061696E74
    ADJSP +8
; C main.c:33  if(f==0)repaint(win[active].x+8,win[active].y+143,win[active].w-16,12);
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    BEQ +3
    JMP L_51
    LDI16 RP0,c_77696E
    LD R2,[c_616374697665]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_77696E
    LD R2,[c_616374697665]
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
    LDI16 RP1,0x008F
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_77696E
    LD R2,[c_616374697665]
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
    LDI16 RP1,0x0010
    SUB16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x000C
    PUSH16 RP0
    CALL c_72657061696E74
    ADJSP +8
L_51:
L_27:
    LDI16 RP0,0
L_25:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

c_7365745F6D656E75:
; C gui.h:45  void set_menu(uint8_t m);
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_54:
L_56:
; C main.c:36  uint8_t prev;prev=menu;menu=m;
    LD R0,[c_6D656E75]
    LDI R1,0
    LDI R1,0
    STXI [RP3+1],R0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [c_6D656E75+0],R0
; C main.c:37  if(prev==1)repaint(2,16,116,76);if(prev==2)repaint(46,16,116,86);if(prev==3)repaint(102,16,132,34);
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_57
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
L_57:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_59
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
L_59:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_61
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
L_61:
; C main.c:38  if(m){clip(0,0,320,240);paint_popup();}
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    BEQ L_63
; relaxed conditional jump
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0140
    PUSH16 RP0
    LDI16 RP0,0x00F0
    PUSH16 RP0
    CALL c_636C6970
    ADJSP +8
    CALL c_7061696E745F706F707570
L_65:
L_63:
L_55:
    LDI16 RP0,0
L_53:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

c_6F70656E5F77696E646F77:
; C gui.h:46  void open_window(uint8_t kind);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_67:
L_69:
; C main.c:50  uint8_t i;for(i=0;i<8;i++)if(win[i].kind==kind){raise_window(i);redraw();return;}
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
L_71:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_73
; relaxed conditional jump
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
    LDXI R2,[RP3+0]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_74
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_72616973655F77696E646F77
    ADJSP +2
    CALL c_726564726177
    LDI16 RP0,0
    JMP L_66
L_76:
L_74:
L_72:
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
    JR L_71
L_73:
L_70:
; C main.c:51  for(i=0;i<8;i++)if(!win[i].kind)break;if(i==8)return;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
L_78:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_80
; relaxed conditional jump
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
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_81
; relaxed conditional jump
    JR L_80
L_81:
L_79:
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
    JR L_78
L_80:
L_77:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BNE L_83
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_66
L_83:
; C main.c:52  win[i].kind=kind;win[i].hidden=0;win[i].max=0;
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
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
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
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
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
    LDI16 RP1,18
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C main.c:53  win[i].x=14;win[i].y=26;win[i].w=192;win[i].h=112;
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
    PUSH16 RP0
    LDI16 RP0,0x000E
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x001A
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,4
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00C0
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,6
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0070
    POP16 RP1
    STX16 [RP1],RP0
; C main.c:54  if(kind==DEMO){win[i].x=96;win[i].y=48;win[i].w=214;win[i].h=166;}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BEQ +3
    JMP L_85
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
    PUSH16 RP0
    LDI16 RP0,0x0060
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0030
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,4
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00D6
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,6
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00A6
    POP16 RP1
    STX16 [RP1],RP0
L_87:
L_85:
; C main.c:55  if(kind==DISK){win[i].x=48;win[i].y=62;win[i].w=216;win[i].h=110;}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BEQ +3
    JMP L_88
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
    PUSH16 RP0
    LDI16 RP0,0x0030
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x003E
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,4
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00D8
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,6
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x006E
    POP16 RP1
    STX16 [RP1],RP0
L_90:
L_88:
; C main.c:56  if(kind==ABOUT){win[i].x=60;win[i].y=66;win[i].w=212;win[i].h=108;}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BEQ +3
    JMP L_91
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
    PUSH16 RP0
    LDI16 RP0,0x003C
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0042
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,4
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00D4
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,6
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x006C
    POP16 RP1
    STX16 [RP1],RP0
L_93:
L_91:
; C main.c:57  order[count++]=i;active=i;focus=editing=0;if(ready)redraw();
    LDI16 RP0,c_6F72646572
    PUSH16 RP0
    LD R0,[c_636F756E74]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_636F756E74+0],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    ST [c_616374697665+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_65646974696E67+0],R0
    LDI R1,0
    ST [c_666F637573+0],R0
    LD R0,[c_7265616479]
    LDI R1,0
    OR R0,R1
    BEQ L_94
; relaxed conditional jump
    CALL c_726564726177
L_94:
L_68:
    LDI16 RP0,0
L_66:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_72616973655F77696E646F77:
; C gui.h:47  void raise_window(uint8_t id);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_97:
L_99:
L_100:
; C main.c:41  uint8_t i,j;if(id>=8||!win[id].kind)return;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_103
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
    JR L_104
L_103:
    LDI16 RP0,1
L_104:
    OR R0,R1
    BEQ L_101
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_96
L_101:
; C main.c:42  for(i=0;i<count;i++)if(order[i]==id)break;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
L_106:
    LDXI R0,[RP3+1]
    LDI R1,0
    LD R2,[c_636F756E74]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_108
; relaxed conditional jump
    LDI16 RP0,c_6F72646572
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDXI R2,[RP3+0]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_109
; relaxed conditional jump
    JR L_108
L_109:
L_107:
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
    JR L_106
L_108:
L_105:
; C main.c:43  for(j=i;j+1<count;j++)order[j]=order[j+1];order[count-1]=id;
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
L_112:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LD R2,[c_636F756E74]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_114
; relaxed conditional jump
    LDI16 RP0,c_6F72646572
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_6F72646572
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
L_113:
    LDXI R0,[RP3+2]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    MOV16 RP0,RP2
    JR L_112
L_114:
L_111:
    LDI16 RP0,c_6F72646572
    PUSH16 RP0
    LD R0,[c_636F756E74]
    LDI R1,0
    DEC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C main.c:44  win[id].hidden=0;active=id;focus=0;editing=0;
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
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [c_616374697665+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_666F637573+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_65646974696E67+0],R0
L_98:
    LDI16 RP0,0
L_96:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_636C6F73655F77696E646F77:
; C gui.h:48  void close_window(uint8_t id);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_116:
L_118:
L_119:
; C main.c:60  uint8_t i,j;if(id>=8||!win[id].kind)return;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_122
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
    JR L_123
L_122:
    LDI16 RP0,1
L_123:
    OR R0,R1
    BEQ L_120
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_115
L_120:
; C main.c:61  for(i=0;i<count;i++)if(order[i]==id)break;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
L_125:
    LDXI R0,[RP3+1]
    LDI R1,0
    LD R2,[c_636F756E74]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_127
; relaxed conditional jump
    LDI16 RP0,c_6F72646572
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDXI R2,[RP3+0]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_128
; relaxed conditional jump
    JR L_127
L_128:
L_126:
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
    JR L_125
L_127:
L_124:
; C main.c:62  for(j=i;j+1<count;j++)order[j]=order[j+1];count--;win[id].kind=0;choose_active();redraw();
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
L_131:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LD R2,[c_636F756E74]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_133
; relaxed conditional jump
    LDI16 RP0,c_6F72646572
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_6F72646572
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
L_132:
    LDXI R0,[RP3+2]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    MOV16 RP0,RP2
    JR L_131
L_133:
L_130:
    LD R0,[c_636F756E74]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [c_636F756E74+0],R0
    MOV16 RP0,RP2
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
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    CALL fn_choose_active_84
    CALL c_726564726177
L_117:
    LDI16 RP0,0
L_115:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_6D696E696D697A655F77696E646F77:
; C gui.h:49  void minimize_window(uint8_t id);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_135:
; C main.c:64  void minimize_window(uint8_t id){win[id].hidden=1;choose_active();redraw();}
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
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    CALL fn_choose_active_84
    CALL c_726564726177
L_136:
    LDI16 RP0,0
L_134:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6D6178696D697A655F77696E646F77:
; C gui.h:50  void maximize_window(uint8_t id);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_138:
; C main.c:66  if(!win[id].max){win[id].rx=win[id].x;win[id].ry=win[id].y;win[id].rw=win[id].w;win[id].rh=win[id].h;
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
    LDI16 RP1,18
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_140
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
    LDI16 RP1,8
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
    LDX16 RP0,[RP0]
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,10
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
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,12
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
    LDI16 RP1,4
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,14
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
    POP16 RP1
    STX16 [RP1],RP0
; C main.c:67  win[id].x=0;win[id].y=16;win[id].w=316;win[id].h=204;win[id].max=1;}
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
    PUSH16 RP0
    LDI16 RP0,0x0000
    POP16 RP1
    STX16 [RP1],RP0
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
    PUSH16 RP0
    LDI16 RP0,0x0010
    POP16 RP1
    STX16 [RP1],RP0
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
    PUSH16 RP0
    LDI16 RP0,0x013C
    POP16 RP1
    STX16 [RP1],RP0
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
    PUSH16 RP0
    LDI16 RP0,0x00CC
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,18
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_142:
    JMP L_141
L_140:
; C main.c:68  else{win[id].x=win[id].rx;win[id].y=win[id].ry;win[id].w=win[id].rw;win[id].h=win[id].rh;win[id].max=0;}redraw();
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
    LDI16 RP1,8
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,10
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,12
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,14
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,18
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_143:
L_141:
    CALL c_726564726177
L_139:
    LDI16 RP0,0
L_137:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_62656570:
; C gui.h:56  void beep(void);
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_145:
; C main.c:70  void beep(void){if(sound&&volume){ahn8_tone(0,0x9000,0,volume<<3);ahn8_delay_ms(24);ahn8_note_off(0);}}
    LD R0,[c_736F756E64]
    LDI R1,0
    OR R0,R1
    BEQ L_149
; relaxed conditional jump
    LD R0,[c_766F6C756D65]
    LDI R1,0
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
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x9000
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LD R0,[c_766F6C756D65]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    PUSH16 RP0
    CALL c_61686E385F746F6E65
    ADJSP +8
    LDI16 RP0,0x0018
    PUSH16 RP0
    CALL c_61686E385F64656C61795F6D73
    ADJSP +2
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_61686E385F6E6F74655F6F6666
    ADJSP +2
L_151:
L_147:
L_146:
    LDI16 RP0,0
L_144:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_title_for_82:
; C main.c:7  static const char *title_for(uint8_t k){
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_153:
; C main.c:8  if(k==WELCOME)return "Welcome";if(k==DEMO)return "GUI demonstration";if(k==DISK)return "Disk";return "About";
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_155
; relaxed conditional jump
    LDI16 RP0,str_0
    JR L_152
L_155:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_157
; relaxed conditional jump
    LDI16 RP0,str_1
    JR L_152
L_157:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_159
; relaxed conditional jump
    LDI16 RP0,str_2
    JR L_152
L_159:
    LDI16 RP0,str_3
    JR L_152
L_154:
    LDI16 RP0,0
L_152:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_draw_window_83:
; C main.c:10  static void draw_window(uint8_t id){
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_162:
L_164:
L_165:
L_166:
L_167:
L_168:
; C main.c:12  x=win[id].x;y=win[id].y;w=win[id].w;h=win[id].h;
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
; C main.c:13  if(win[id].hidden||!win[id].kind||x+w+4<=cx0||x>=cx1||y+h+4<=cy0||y>=cy1)return;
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
    BNE L_179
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
    JR L_180
L_179:
    LDI16 RP0,1
L_180:
    OR R0,R1
    BNE L_177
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
    JR L_178
L_177:
    LDI16 RP0,1
L_178:
    OR R0,R1
    BNE L_175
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
    JR L_176
L_175:
    LDI16 RP0,1
L_176:
    OR R0,R1
    BNE L_173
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
    JR L_174
L_173:
    LDI16 RP0,1
L_174:
    OR R0,R1
    BNE L_171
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
    JR L_172
L_171:
    LDI16 RP0,1
L_172:
    OR R0,R1
    BEQ L_169
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_161
L_169:
; C main.c:14  fill(x+4,y+4,w,h,BLACK);bevel(x,y,w,h,0);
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
; C main.c:15  c=id==active?BLUE:SHADE;fill(x+4,y+3,w-8,13,c);label(x+8,y+6,title_for(win[id].kind),WHITE,c);
    LDXI R0,[RP3+0]
    LDI R1,0
    LD R2,[c_616374697665]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_181
; relaxed conditional jump
    LDI16 RP0,0x0006
    JR L_182
L_181:
    LDI16 RP0,0x0003
L_182:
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
    CALL fn_title_for_82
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
; C main.c:16  bevel(x+w-42,y+4,12,11,0);label(x+w-40,y+6,"-",INK,FACE);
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
; C main.c:17  bevel(x+w-28,y+4,12,11,0);label(x+w-26,y+6,"+",INK,FACE);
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
; C main.c:18  bevel(x+w-14,y+4,10,11,0);label(x+w-12,y+6,"x",INK,FACE);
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
; C main.c:19  paint_content(win[id].kind,x,y,w,h);fill(x+w-8,y+h-4,4,2,SHADE);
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
L_163:
    LDI16 RP0,0
L_161:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

fn_choose_active_84:
; C main.c:46  static void choose_active(void){
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_184:
L_186:
; C main.c:47  int16_t i;active=255;for(i=count-1;i>=0;i--)if(!win[order[i]].hidden){active=order[i];break;}focus=editing=0;
    LDI16 RP0,0x00FF
    LDI R1,0
    ST [c_616374697665+0],R0
    LD R0,[c_636F756E74]
    LDI R1,0
    DEC16 RP0
    STXI16 [RP3+0],RP0
L_188:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLT L_190
; relaxed conditional jump
    LDI16 RP0,c_77696E
    PUSH16 RP0
    LDI16 RP0,c_6F72646572
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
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
    BEQ L_191
; relaxed conditional jump
    LDI16 RP0,c_6F72646572
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    ST [c_616374697665+0],R0
    JR L_190
L_193:
L_191:
L_189:
    LDXI16 RP0,[RP3+0]
    MOV16 RP2,RP0
    DEC16 RP0
    STXI16 [RP3+0],RP0
    MOV16 RP0,RP2
    JR L_188
L_190:
L_187:
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_65646974696E67+0],R0
    LDI R1,0
    ST [c_666F637573+0],R0
L_185:
    LDI16 RP0,0
L_183:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6D61696E:
; C main.c:71  int main(void){
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_195:
L_197:
L_198:
L_199:
L_200:
; C main.c:72  uint16_t k,p,old,t;px=82;py=182;sound=1;volume=12;name[0]='A';name[1]='H';name[2]='N';name[3]='-';name[4]='8';name[5]=0;
    LDI16 RP0,0x0052
    ST16 [c_7078+0],RP0
    LDI16 RP0,0x00B6
    ST16 [c_7079+0],RP0
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_736F756E64+0],R0
    LDI16 RP0,0x000C
    LDI R1,0
    ST [c_766F6C756D65+0],R0
    LDI16 RP0,c_6E616D65
    PUSH16 RP0
    LDI16 RP0,0x0041
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6E616D65
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x0048
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6E616D65
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x004E
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6E616D65
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x002D
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6E616D65
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0038
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6E616D65
    LDI16 RP1,0x0005
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x00FF
    LDI R1,0
    ST [c_616374697665+0],R0
; C main.c:73  init_video();open_window(WELCOME);open_window(DEMO);redraw();ahn8_video_mode(7);ready=1;old=0;t=0;
    CALL c_696E69745F766964656F
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_6F70656E5F77696E646F77
    ADJSP +2
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6F70656E5F77696E646F77
    ADJSP +2
    CALL c_726564726177
    LDI16 RP0,0x0007
    PUSH16 RP0
    CALL c_61686E385F766964656F5F6D6F6465
    ADJSP +2
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_7265616479+0],R0
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
    LDI16 RP0,0x0000
    STXI16 [RP3+6],RP0
L_202:
; C main.c:74  while(!quit){
    LD R0,[c_71756974]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_204
; C main.c:75  k=ahn8_console_key();if(k){key_event(k);event_serial++;}
    CALL c_61686E385F636F6E736F6C65325F6B6579
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    BEQ L_206
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_6B65795F6576656E74
    ADJSP +2
    LD16 RP0,[c_6576656E745F73657269616C]
    MOV16 RP2,RP0
    INC16 RP0
    ST16 [c_6576656E745F73657269616C+0],RP0
    MOV16 RP0,RP2
L_208:
L_206:
; C main.c:76  p=ahn8_pad(0);if(p!=65535){
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_61686E385F706164
    ADJSP +2
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE +3
    JMP L_209
; C main.c:77  if((p&0xF0)&&((uint16_t)(ahn8_millis()-t)>70)){t=ahn8_millis();
    LDXI16 RP0,[RP3+2]
    ANDI R0,240
    LDI R1,0
    OR R0,R1
    BEQ L_214
; relaxed conditional jump
    CALL c_61686E385F6D696C6C6973
    LDXI16 RP1,[RP3+6]
    SUB16 RP0,RP1
    LDI16 RP1,0x0046
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHI +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_215
L_214:
    LDI16 RP0,0
L_215:
    OR R0,R1
    BNE +3
    JMP L_212
    CALL c_61686E385F6D696C6C6973
    STXI16 [RP3+6],RP0
; C main.c:78  if(p&AHN8_PAD_LEFT)move_pointer(px-4,py);if(p&AHN8_PAD_RIGHT)move_pointer(px+4,py);
    LDXI16 RP0,[RP3+2]
    ANDI R0,64
    LDI R1,0
    OR R0,R1
    BEQ L_217
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0004
    SUB16 RP0,RP1
    PUSH16 RP0
    LD16 RP0,[c_7079]
    PUSH16 RP0
    CALL c_6D6F76655F706F696E746572
    ADJSP +4
L_217:
    LDXI16 RP0,[RP3+2]
    ANDI R0,128
    LDI R1,0
    OR R0,R1
    BEQ L_219
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LD16 RP0,[c_7079]
    PUSH16 RP0
    CALL c_6D6F76655F706F696E746572
    ADJSP +4
L_219:
; C main.c:79  if(p&AHN8_PAD_UP)move_pointer(px,py-4);if(p&AHN8_PAD_DOWN)move_pointer(px,py+4);}
    LDXI16 RP0,[RP3+2]
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    BEQ L_221
; relaxed conditional jump
    LD16 RP0,[c_7078]
    PUSH16 RP0
    LD16 RP0,[c_7079]
    LDI16 RP1,0x0004
    SUB16 RP0,RP1
    PUSH16 RP0
    CALL c_6D6F76655F706F696E746572
    ADJSP +4
L_221:
    LDXI16 RP0,[RP3+2]
    ANDI R0,32
    LDI R1,0
    OR R0,R1
    BEQ L_223
; relaxed conditional jump
    LD16 RP0,[c_7078]
    PUSH16 RP0
    LD16 RP0,[c_7079]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6D6F76655F706F696E746572
    ADJSP +4
L_223:
L_216:
L_212:
; C main.c:80  if((p&AHN8_PAD_A)&&!(old&AHN8_PAD_A)){click();event_serial++;}old=p;
    LDXI16 RP0,[RP3+2]
    LDI R0,0
    ANDI R1,1
    OR R0,R1
    BEQ L_227
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI R0,0
    ANDI R1,1
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_228
L_227:
    LDI16 RP0,0
L_228:
    OR R0,R1
    BEQ L_225
; relaxed conditional jump
    CALL c_636C69636B
    LD16 RP0,[c_6576656E745F73657269616C]
    MOV16 RP2,RP0
    INC16 RP0
    ST16 [c_6576656E745F73657269616C+0],RP0
    MOV16 RP0,RP2
L_229:
L_225:
    LDXI16 RP0,[RP3+2]
    STXI16 [RP3+4],RP0
L_211:
L_209:
L_205:
L_203:
; C main.c:74  while(!quit){
    JMP L_202
L_204:
L_201:
; C main.c:83  ahn8_audio_stop();ahn8_text_reset();return 0;
    CALL c_61686E385F617564696F5F73746F70
    CALL c_61686E385F746578745F7265736574
    LDI16 RP0,0x0000
    JR L_194
L_196:
    LDI16 RP0,0
L_194:
    LDI16 RP1,10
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
