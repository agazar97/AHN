; AHN-8 C relocatable module
.extern c_726564726177
.extern c_696E76616C69646174655F77696E646F77
.extern c_7365745F6D656E75
.extern c_6F70656E5F77696E646F77
.extern c_72616973655F77696E646F77
.extern c_636C6F73655F77696E646F77
.extern c_6D696E696D697A655F77696E646F77
.extern c_6D6178696D697A655F77696E646F77
.global c_636C69636B
.extern c_626567696E5F64726167
.extern c_616374696F6E
.global c_6D656E755F636C69636B
.extern c_77696E
.extern c_6F72646572
.extern c_636F756E74
.extern c_616374697665
.extern c_6D656E75
.extern c_6D6F64616C
.extern c_666F637573
.extern c_766F6C756D65
.extern c_7363726F6C6C
.extern c_65646974696E67
.extern c_64726167
.extern c_71756974
.extern c_7078
.extern c_7079
.extern c_6478
.extern c_6479
.extern c_6477
.extern c_6468
.section .bss
.section .text
__module_init:
    RET

c_636C69636B:
; C gui.h:51  void click(void);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
L_4:
L_5:
L_6:
L_7:
L_8:
; C ovl4_click.c:11  if(drag){win[active].x=dx;win[active].y=dy;win[active].w=dw;win[active].h=dh;drag=0;redraw();return;}
    LD R0,[c_64726167]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_9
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
    PUSH16 RP0
    LD16 RP0,[c_6478]
    POP16 RP1
    STX16 [RP1],RP0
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
    PUSH16 RP0
    LD16 RP0,[c_6479]
    POP16 RP1
    STX16 [RP1],RP0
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
    PUSH16 RP0
    LD16 RP0,[c_6477]
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,6
    ADD16 RP0,RP1
    PUSH16 RP0
    LD16 RP0,[c_6468]
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_64726167+0],R0
    CALL c_726564726177
    LDI16 RP0,0
    JMP L_1
L_11:
L_9:
; C ovl4_click.c:12  if(modal){if(px>=130&&px<186&&py>=140&&py<155){modal=0;redraw();}return;}
    LD R0,[c_6D6F64616C]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_12
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0082
    CMP16 RP0,RP1
    BLT L_21
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x00BA
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_22
L_21:
    LDI16 RP0,0
L_22:
    OR R0,R1
    BEQ L_19
; relaxed conditional jump
    LD16 RP0,[c_7079]
    LDI16 RP1,0x008C
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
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
    LD16 RP0,[c_7079]
    LDI16 RP1,0x009B
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_18
L_17:
    LDI16 RP0,0
L_18:
    OR R0,R1
    BEQ L_15
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6D6F64616C+0],R0
    CALL c_726564726177
L_23:
L_15:
    LDI16 RP0,0
    JMP L_1
L_14:
L_12:
; C ovl4_click.c:13  if(py<16){if(px<46)set_menu(menu==1?0:1);else if(px<102)set_menu(menu==2?0:2);else if(px<144)set_menu(menu==3?0:3);else 
    LD16 RP0,[c_7079]
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    BLT +3
    JMP L_24
    LD16 RP0,[c_7078]
    LDI16 RP1,0x002E
    CMP16 RP0,RP1
    BGE L_27
; relaxed conditional jump
    LD R0,[c_6D656E75]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_29
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_30
L_29:
    LDI16 RP0,0x0001
L_30:
    LDI R1,0
    PUSH16 RP0
    CALL c_7365745F6D656E75
    ADJSP +2
    JMP L_28
L_27:
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0066
    CMP16 RP0,RP1
    BGE L_31
; relaxed conditional jump
    LD R0,[c_6D656E75]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_33
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_34
L_33:
    LDI16 RP0,0x0002
L_34:
    LDI R1,0
    PUSH16 RP0
    CALL c_7365745F6D656E75
    ADJSP +2
    JR L_32
L_31:
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0090
    CMP16 RP0,RP1
    BGE L_35
; relaxed conditional jump
    LD R0,[c_6D656E75]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_37
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_38
L_37:
    LDI16 RP0,0x0003
L_38:
    LDI R1,0
    PUSH16 RP0
    CALL c_7365745F6D656E75
    ADJSP +2
    JR L_36
L_35:
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_7365745F6D656E75
    ADJSP +2
L_36:
L_32:
L_28:
    LDI16 RP0,0
    JMP L_1
L_26:
L_24:
; C ovl4_click.c:14  if(menu){menu_click();return;}
    LD R0,[c_6D656E75]
    LDI R1,0
    OR R0,R1
    BEQ L_39
; relaxed conditional jump
    CALL c_6D656E755F636C69636B
    LDI16 RP0,0
    JMP L_1
L_41:
L_39:
; C ovl4_click.c:15  if(py>=224){if(px>=62){i=(px-62)/64;if(i<count){id=order[i];raise_window(id);redraw();}}return;}
    LD16 RP0,[c_7079]
    LDI16 RP1,0x00E0
    CMP16 RP0,RP1
    BLT L_42
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x003E
    CMP16 RP0,RP1
    BLT L_45
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x003E
    SUB16 RP0,RP1
    TEST R1,R1
    BPL L_48
    LDI16 RP1,63
    ADD16 RP0,RP1
L_48:
    LDI R2,6
L_49:
    SAR R1
    RCR R0
    DEC R2
    BNE L_49
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    LD R2,[c_636F756E74]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_50
; relaxed conditional jump
    LDI16 RP0,c_6F72646572
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+8],R0
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_72616973655F77696E646F77
    ADJSP +2
    CALL c_726564726177
L_52:
L_50:
L_47:
L_45:
    LDI16 RP0,0
    JMP L_1
L_44:
L_42:
; C ovl4_click.c:16  for(i=count-1;i>=0;i--){
    LD R0,[c_636F756E74]
    LDI R1,0
    DEC16 RP0
    STXI16 [RP3+0],RP0
L_54:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE +3
    JMP L_56
; C ovl4_click.c:17  id=order[i];if(win[id].hidden)continue;x=px-win[id].x;y=py-win[id].y;w=win[id].w;
    LDI16 RP0,c_6F72646572
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+8],R0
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
    LDI16 RP1,17
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_58
; relaxed conditional jump
    JMP L_55
L_58:
    LD16 RP0,[c_7078]
    PUSH16 RP0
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
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    STXI16 [RP3+2],RP0
    LD16 RP0,[c_7079]
    PUSH16 RP0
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
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    STXI16 [RP3+4],RP0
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
    LDI16 RP1,4
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+6],RP0
; C ovl4_click.c:18  if(x<0||y<0||x>=w||y>=win[id].h)continue;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLT L_66
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_67
L_66:
    LDI16 RP0,1
L_67:
    OR R0,R1
    BNE L_64
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+6]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_65
L_64:
    LDI16 RP0,1
L_65:
    OR R0,R1
    BNE L_62
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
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
    LDI16 RP1,6
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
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
    JR L_63
L_62:
    LDI16 RP0,1
L_63:
    OR R0,R1
    BEQ L_60
; relaxed conditional jump
    JMP L_55
L_60:
; C ovl4_click.c:19  if(active!=id){raise_window(id);redraw();}
    LD R0,[c_616374697665]
    LDI R1,0
    LDXI R2,[RP3+8]
    LDI R3,0
    CMP16 RP0,RP1
    BEQ L_68
; relaxed conditional jump
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_72616973655F77696E646F77
    ADJSP +2
    CALL c_726564726177
L_70:
L_68:
; C ovl4_click.c:20  if(y<16){if(x>=w-14)close_window(id);else if(x>=w-28)maximize_window(id);else if(x>=w-42)minimize_window(id);else begin_
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    BLT +3
    JMP L_71
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x000E
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLT L_74
; relaxed conditional jump
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_636C6F73655F77696E646F77
    ADJSP +2
    JR L_75
L_74:
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x001C
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLT L_76
; relaxed conditional jump
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6D6178696D697A655F77696E646F77
    ADJSP +2
    JR L_77
L_76:
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x002A
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLT L_78
; relaxed conditional jump
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6D696E696D697A655F77696E646F77
    ADJSP +2
    JR L_79
L_78:
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_626567696E5F64726167
    ADJSP +2
L_79:
L_77:
L_75:
    LDI16 RP0,0
    JMP L_1
L_73:
L_71:
; C ovl4_click.c:21  if(x>=w-10&&y>=win[id].h-8){begin_drag(2);return;}
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x000A
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLT L_82
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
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
    LDI16 RP1,6
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0008
    SUB16 RP0,RP1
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
    JR L_83
L_82:
    LDI16 RP0,0
L_83:
    OR R0,R1
    BEQ L_80
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_626567696E5F64726167
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_84:
L_80:
; C ovl4_click.c:22  if(win[id].kind==WELCOME&&y>=84&&y<99&&x<90){open_window(ABOUT);return;}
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
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_91
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0054
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_92
L_91:
    LDI16 RP0,0
L_92:
    OR R0,R1
    BEQ L_89
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0063
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_90
L_89:
    LDI16 RP0,0
L_90:
    OR R0,R1
    BEQ L_87
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x005A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_88
L_87:
    LDI16 RP0,0
L_88:
    OR R0,R1
    BEQ L_85
; relaxed conditional jump
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    CALL c_6F70656E5F77696E646F77
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_93:
L_85:
; C ovl4_click.c:23  if(win[id].kind!=DEMO)return;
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
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BEQ L_94
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_94:
; C ovl4_click.c:24  editing=0;
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_65646974696E67+0],R0
; C ovl4_click.c:25  if(y>=20&&y<35){focus=0;action(0);return;}
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BLT L_98
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0023
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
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
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_666F637573+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_616374696F6E
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_100:
L_96:
; C ovl4_click.c:26  if(y>=42&&y<55){focus=1;action(1);return;}
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x002A
    CMP16 RP0,RP1
    BLT L_103
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0037
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_104
L_103:
    LDI16 RP0,0
L_104:
    OR R0,R1
    BEQ L_101
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_666F637573+0],R0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_616374696F6E
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_105:
L_101:
; C ovl4_click.c:27  if(y>=60&&y<73){focus=x<130?2:3;action(focus);return;}
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x003C
    CMP16 RP0,RP1
    BLT L_108
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0049
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_109
L_108:
    LDI16 RP0,0
L_109:
    OR R0,R1
    BEQ L_106
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0082
    CMP16 RP0,RP1
    BGE L_111
; relaxed conditional jump
    LDI16 RP0,0x0002
    JR L_112
L_111:
    LDI16 RP0,0x0003
L_112:
    LDI R1,0
    ST [c_666F637573+0],R0
    LD R0,[c_666F637573]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_616374696F6E
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_110:
L_106:
; C ovl4_click.c:28  if(y>=79&&y<93&&x>=64&&x<154){focus=4;volume=(x-64)>>2;if(volume>15)volume=15;invalidate_window(id);return;}
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x004F
    CMP16 RP0,RP1
    BLT L_119
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x005D
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_120
L_119:
    LDI16 RP0,0
L_120:
    OR R0,R1
    BEQ L_117
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0040
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_118
L_117:
    LDI16 RP0,0
L_118:
    OR R0,R1
    BEQ L_115
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x009A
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
    LDI16 RP0,0x0004
    LDI R1,0
    ST [c_666F637573+0],R0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0040
    SUB16 RP0,RP1
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    LDI R1,0
    ST [c_766F6C756D65+0],R0
    LD R0,[c_766F6C756D65]
    LDI R1,0
    LDI16 RP1,0x000F
    CMP16 RP0,RP1
    BLE L_122
; relaxed conditional jump
    LDI16 RP0,0x000F
    LDI R1,0
    ST [c_766F6C756D65+0],R0
L_122:
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_696E76616C69646174655F77696E646F77
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_121:
L_113:
; C ovl4_click.c:29  if(y>=99&&y<113&&x>=64&&x<154){focus=5;scroll=(x-64)>>2;if(scroll>15)scroll=15;invalidate_window(id);return;}
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0063
    CMP16 RP0,RP1
    BLT L_130
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0071
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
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
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0040
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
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
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x009A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_127
L_126:
    LDI16 RP0,0
L_127:
    OR R0,R1
    BEQ L_124
; relaxed conditional jump
    LDI16 RP0,0x0005
    LDI R1,0
    ST [c_666F637573+0],R0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0040
    SUB16 RP0,RP1
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    LDI R1,0
    ST [c_7363726F6C6C+0],R0
    LD R0,[c_7363726F6C6C]
    LDI R1,0
    LDI16 RP1,0x000F
    CMP16 RP0,RP1
    BLE L_133
; relaxed conditional jump
    LDI16 RP0,0x000F
    LDI R1,0
    ST [c_7363726F6C6C+0],R0
L_133:
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_696E76616C69646174655F77696E646F77
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_132:
L_124:
; C ovl4_click.c:30  if(y>=120&&y<135){focus=x<78?6:(x<144?7:8);action(focus);return;}
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0078
    CMP16 RP0,RP1
    BLT L_137
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0087
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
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
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x004E
    CMP16 RP0,RP1
    BGE L_140
; relaxed conditional jump
    LDI16 RP0,0x0006
    JR L_141
L_140:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0090
    CMP16 RP0,RP1
    BGE L_142
; relaxed conditional jump
    LDI16 RP0,0x0007
    JR L_143
L_142:
    LDI16 RP0,0x0008
L_143:
L_141:
    LDI R1,0
    ST [c_666F637573+0],R0
    LD R0,[c_666F637573]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_616374696F6E
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_139:
L_135:
; C ovl4_click.c:31  invalidate_window(id);return;
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_696E76616C69646174655F77696E646F77
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_57:
L_55:
; C ovl4_click.c:16  for(i=count-1;i>=0;i--){
    LDXI16 RP0,[RP3+0]
    MOV16 RP2,RP0
    DEC16 RP0
    STXI16 [RP3+0],RP0
    MOV16 RP0,RP2
    JMP L_54
L_56:
L_53:
; C ovl4_click.c:33  if(px<94){if(py>=140&&py<164)open_window(DISK);else if(py>=166&&py<190)open_window(DEMO);else if(py>=192&&py<216)open_wi
    LD16 RP0,[c_7078]
    LDI16 RP1,0x005E
    CMP16 RP0,RP1
    BLT +3
    JMP L_144
    LD16 RP0,[c_7079]
    LDI16 RP1,0x008C
    CMP16 RP0,RP1
    BLT L_149
; relaxed conditional jump
    LD16 RP0,[c_7079]
    LDI16 RP1,0x00A4
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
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
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    CALL c_6F70656E5F77696E646F77
    ADJSP +2
    JMP L_148
L_147:
    LD16 RP0,[c_7079]
    LDI16 RP1,0x00A6
    CMP16 RP0,RP1
    BLT L_153
; relaxed conditional jump
    LD16 RP0,[c_7079]
    LDI16 RP1,0x00BE
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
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
    BEQ L_151
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6F70656E5F77696E646F77
    ADJSP +2
    JR L_152
L_151:
    LD16 RP0,[c_7079]
    LDI16 RP1,0x00C0
    CMP16 RP0,RP1
    BLT L_157
; relaxed conditional jump
    LD16 RP0,[c_7079]
    LDI16 RP1,0x00D8
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_158
L_157:
    LDI16 RP0,0
L_158:
    OR R0,R1
    BEQ L_155
; relaxed conditional jump
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    CALL c_6F70656E5F77696E646F77
    ADJSP +2
L_155:
L_152:
L_148:
L_146:
L_144:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_6D656E755F636C69636B:
; C gui.h:60  void menu_click(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_160:
L_162:
L_163:
; C ovl4_click.c:3  uint8_t m,r;m=menu;menu=0;
    LD R0,[c_6D656E75]
    LDI R1,0
    LDI R1,0
    STXI [RP3+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6D656E75+0],R0
; C ovl4_click.c:4  if(py<20){redraw();return;}r=(py-20)/14;
    LD16 RP0,[c_7079]
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BGE L_164
; relaxed conditional jump
    CALL c_726564726177
    LDI16 RP0,0
    JMP L_159
L_166:
L_164:
    LD16 RP0,[c_7079]
    LDI16 RP1,0x0014
    SUB16 RP0,RP1
    LDI16 RP1,0x000E
    CALL __sdiv
    LDI R1,0
    STXI [RP3+1],R0
; C ovl4_click.c:5  if(m==1&&px<118){if(r==0)open_window(DEMO);else if(r==1)open_window(DISK);else if(r==2)open_window(ABOUT);else if(r==3)q
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_169
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0076
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_170
L_169:
    LDI16 RP0,0
L_170:
    OR R0,R1
    BNE +3
    JMP L_167
    LDXI R0,[RP3+1]
    LDI R1,0
    OR R0,R1
    BNE L_172
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6F70656E5F77696E646F77
    ADJSP +2
    JR L_173
L_172:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_174
; relaxed conditional jump
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    CALL c_6F70656E5F77696E646F77
    ADJSP +2
    JR L_175
L_174:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_176
; relaxed conditional jump
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    CALL c_6F70656E5F77696E646F77
    ADJSP +2
    JR L_177
L_176:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_178
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_71756974+0],R0
    JR L_179
L_178:
    CALL c_726564726177
L_179:
L_177:
L_175:
L_173:
    LDI16 RP0,0
    JMP L_159
L_171:
L_167:
; C ovl4_click.c:6  if(m==2&&px>=46&&px<162&&active<8){if(r==0)begin_drag(1);else if(r==1)begin_drag(2);else if(r==2)minimize_window(active)
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_186
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x002E
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_187
L_186:
    LDI16 RP0,0
L_187:
    OR R0,R1
    BEQ L_184
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x00A2
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_185
L_184:
    LDI16 RP0,0
L_185:
    OR R0,R1
    BEQ L_182
; relaxed conditional jump
    LD R0,[c_616374697665]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_183
L_182:
    LDI16 RP0,0
L_183:
    OR R0,R1
    BNE +3
    JMP L_180
    LDXI R0,[RP3+1]
    LDI R1,0
    OR R0,R1
    BNE L_189
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_626567696E5F64726167
    ADJSP +2
    JMP L_190
L_189:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_191
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_626567696E5F64726167
    ADJSP +2
    JR L_192
L_191:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_193
; relaxed conditional jump
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6D696E696D697A655F77696E646F77
    ADJSP +2
    JR L_194
L_193:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_195
; relaxed conditional jump
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6D6178696D697A655F77696E646F77
    ADJSP +2
    JR L_196
L_195:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BNE L_197
; relaxed conditional jump
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_636C6F73655F77696E646F77
    ADJSP +2
    JR L_198
L_197:
    CALL c_726564726177
L_198:
L_196:
L_194:
L_192:
L_190:
    LDI16 RP0,0
    JMP L_159
L_188:
L_180:
; C ovl4_click.c:7  if(m==3&&px>=102&&px<234){if(r==0)open_window(ABOUT);else {modal=2;redraw();}return;}redraw();
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_203
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0066
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_204
L_203:
    LDI16 RP0,0
L_204:
    OR R0,R1
    BEQ L_201
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x00EA
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_202
L_201:
    LDI16 RP0,0
L_202:
    OR R0,R1
    BEQ L_199
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    OR R0,R1
    BNE L_206
; relaxed conditional jump
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    CALL c_6F70656E5F77696E646F77
    ADJSP +2
    JR L_207
L_206:
    LDI16 RP0,0x0002
    LDI R1,0
    ST [c_6D6F64616C+0],R0
    CALL c_726564726177
L_208:
L_207:
    LDI16 RP0,0
    JR L_159
L_205:
L_199:
    CALL c_726564726177
L_161:
    LDI16 RP0,0
L_159:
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
