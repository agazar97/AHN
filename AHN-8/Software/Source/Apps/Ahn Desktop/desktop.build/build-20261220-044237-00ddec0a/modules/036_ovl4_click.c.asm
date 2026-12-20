; AHN-8 C relocatable module
.extern c_64697274795F6D6F64616C
.extern c_64697274795F77696E646F77
.extern c_64697274795F7461736B626172
.extern c_64697274795F7472616E736974696F6E
.extern c_696E76616C69646174655F636F6E74726F6C
.extern c_7365745F6D656E75
.extern c_6F70656E5F77696E646F77
.extern c_72616973655F77696E646F77
.extern c_636C6F73655F77696E646F77
.extern c_6D696E696D697A655F77696E646F77
.extern c_6D6178696D697A655F77696E646F77
.global c_636C69636B
.extern c_626567696E5F64726167
.extern c_616374696F6E
.extern c_6D656E755F636C69636B
.extern c_62726F777365725F72656672657368
.extern c_62726F777365725F7570
.extern c_62726F777365725F73656C6563745F726F77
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
; C gui.h:63  void click(void);
    LDI16 RP1,19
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
L_9:
; C ovl4_click.c:4  if(drag){{int16_t ox=win[active].x,oy=win[active].y,ow=win[active].w,oh=win[active].h;win[active].x=dx;win[active].y=dy;
    LD R0,[c_64726167]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_10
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
    STXI16 [RP3+10],RP0
L_14:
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
    STXI16 [RP3+12],RP0
L_15:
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
    STXI16 [RP3+14],RP0
L_16:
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
    LDX16 RP0,[RP0]
    STXI16 [RP3+16],RP0
L_17:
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
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    LDXI16 RP0,[RP3+12]
    PUSH16 RP0
    LDXI16 RP0,[RP3+14]
    PUSH16 RP0
    LDXI16 RP0,[RP3+16]
    PUSH16 RP0
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64697274795F7472616E736974696F6E
    ADJSP +10
L_13:
    LDI16 RP0,0
    JMP L_1
L_12:
L_10:
; C ovl4_click.c:5  if(modal){if(px>=130&&px<186&&py>=140&&py<155){modal=0;dirty_modal();}return;}
    LD R0,[c_6D6F64616C]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_18
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0082
    CMP16 RP0,RP1
    BLT L_27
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
    JR L_28
L_27:
    LDI16 RP0,0
L_28:
    OR R0,R1
    BEQ L_25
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
    JR L_26
L_25:
    LDI16 RP0,0
L_26:
    OR R0,R1
    BEQ L_23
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
    JR L_24
L_23:
    LDI16 RP0,0
L_24:
    OR R0,R1
    BEQ L_21
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6D6F64616C+0],R0
    CALL c_64697274795F6D6F64616C
L_29:
L_21:
    LDI16 RP0,0
    JMP L_1
L_20:
L_18:
; C ovl4_click.c:6  if(py<16){if(px<46)set_menu(menu==1?0:1);else if(px<102)set_menu(menu==2?0:2);else if(px<144)set_menu(menu==3?0:3);else 
    LD16 RP0,[c_7079]
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    BLT +3
    JMP L_30
    LD16 RP0,[c_7078]
    LDI16 RP1,0x002E
    CMP16 RP0,RP1
    BGE L_33
; relaxed conditional jump
    LD R0,[c_6D656E75]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_35
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_36
L_35:
    LDI16 RP0,0x0001
L_36:
    LDI R1,0
    PUSH16 RP0
    CALL c_7365745F6D656E75
    ADJSP +2
    JMP L_34
L_33:
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0066
    CMP16 RP0,RP1
    BGE L_37
; relaxed conditional jump
    LD R0,[c_6D656E75]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_39
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_40
L_39:
    LDI16 RP0,0x0002
L_40:
    LDI R1,0
    PUSH16 RP0
    CALL c_7365745F6D656E75
    ADJSP +2
    JR L_38
L_37:
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0090
    CMP16 RP0,RP1
    BGE L_41
; relaxed conditional jump
    LD R0,[c_6D656E75]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_43
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_44
L_43:
    LDI16 RP0,0x0003
L_44:
    LDI R1,0
    PUSH16 RP0
    CALL c_7365745F6D656E75
    ADJSP +2
    JR L_42
L_41:
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_7365745F6D656E75
    ADJSP +2
L_42:
L_38:
L_34:
    LDI16 RP0,0
    JMP L_1
L_32:
L_30:
; C ovl4_click.c:7  if(menu){menu_click();return;}
    LD R0,[c_6D656E75]
    LDI R1,0
    OR R0,R1
    BEQ L_45
; relaxed conditional jump
    CALL c_6D656E755F636C69636B
    LDI16 RP0,0
    JMP L_1
L_47:
L_45:
; C ovl4_click.c:8  if(py>=224){if(px>=62){i=(px-62)/64;if(i<count){id=order[i];raise_window(id);dirty_window(id);dirty_taskbar();}}return;}
    LD16 RP0,[c_7079]
    LDI16 RP1,0x00E0
    CMP16 RP0,RP1
    BGE +3
    JMP L_48
    LD16 RP0,[c_7078]
    LDI16 RP1,0x003E
    CMP16 RP0,RP1
    BLT L_51
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x003E
    SUB16 RP0,RP1
    TEST R1,R1
    BPL L_54
    LDI16 RP1,63
    ADD16 RP0,RP1
L_54:
    LDI R2,6
L_55:
    SAR R1
    RCR R0
    DEC R2
    BNE L_55
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    LD R2,[c_636F756E74]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_56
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
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64697274795F77696E646F77
    ADJSP +2
    CALL c_64697274795F7461736B626172
L_58:
L_56:
L_53:
L_51:
    LDI16 RP0,0
    JMP L_1
L_50:
L_48:
; C ovl4_click.c:9  for(i=count-1;i>=0;i--){
    LD R0,[c_636F756E74]
    LDI R1,0
    DEC16 RP0
    STXI16 [RP3+0],RP0
L_60:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE +3
    JMP L_62
; C ovl4_click.c:10  id=order[i];if(win[id].hidden)continue;x=px-win[id].x;y=py-win[id].y;w=win[id].w;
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
    BEQ L_64
; relaxed conditional jump
    JMP L_61
L_64:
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
; C ovl4_click.c:11  if(x<0||y<0||x>=w||y>=win[id].h)continue;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLT L_72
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
    JR L_73
L_72:
    LDI16 RP0,1
L_73:
    OR R0,R1
    BNE L_70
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
    JR L_71
L_70:
    LDI16 RP0,1
L_71:
    OR R0,R1
    BNE L_68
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
    JR L_69
L_68:
    LDI16 RP0,1
L_69:
    OR R0,R1
    BEQ L_66
; relaxed conditional jump
    JMP L_61
L_66:
; C ovl4_click.c:12  if(active!=id){uint8_t prev=active;raise_window(id);dirty_window(prev);dirty_window(id);dirty_taskbar();}
    LD R0,[c_616374697665]
    LDI R1,0
    LDXI R2,[RP3+8]
    LDI R3,0
    CMP16 RP0,RP1
    BEQ L_74
; relaxed conditional jump
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    STXI [RP3+18],R0
L_77:
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_72616973655F77696E646F77
    ADJSP +2
    LDXI R0,[RP3+18]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64697274795F77696E646F77
    ADJSP +2
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64697274795F77696E646F77
    ADJSP +2
    CALL c_64697274795F7461736B626172
L_76:
L_74:
; C ovl4_click.c:13  if(y<16){if(x>=w-14)close_window(id);else if(x>=w-28)maximize_window(id);else if(x>=w-42)minimize_window(id);else begin_
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    BLT +3
    JMP L_78
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x000E
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLT L_81
; relaxed conditional jump
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_636C6F73655F77696E646F77
    ADJSP +2
    JR L_82
L_81:
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x001C
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLT L_83
; relaxed conditional jump
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6D6178696D697A655F77696E646F77
    ADJSP +2
    JR L_84
L_83:
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x002A
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLT L_85
; relaxed conditional jump
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6D696E696D697A655F77696E646F77
    ADJSP +2
    JR L_86
L_85:
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_626567696E5F64726167
    ADJSP +2
L_86:
L_84:
L_82:
    LDI16 RP0,0
    JMP L_1
L_80:
L_78:
; C ovl4_click.c:14  if(x>=w-10&&y>=win[id].h-8){begin_drag(2);return;}
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x000A
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLT L_89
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
    JR L_90
L_89:
    LDI16 RP0,0
L_90:
    OR R0,R1
    BEQ L_87
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_626567696E5F64726167
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_91:
L_87:
; C ovl4_click.c:15  if(win[id].kind==WELCOME&&y>=84&&y<99&&x<90){open_window(ABOUT);return;}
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
    BNE L_98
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
    JR L_99
L_98:
    LDI16 RP0,0
L_99:
    OR R0,R1
    BEQ L_96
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
    JR L_97
L_96:
    LDI16 RP0,0
L_97:
    OR R0,R1
    BEQ L_94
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
    JR L_95
L_94:
    LDI16 RP0,0
L_95:
    OR R0,R1
    BEQ L_92
; relaxed conditional jump
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    CALL c_6F70656E5F77696E646F77
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_100:
L_92:
; C ovl4_click.c:16  if(win[id].kind==DISK){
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
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BEQ +3
    JMP L_101
; C ovl4_click.c:17  if(y>=38&&y<136){browser_select_row((y-38)/14);invalidate_window(id);}
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0026
    CMP16 RP0,RP1
    BLT L_106
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0088
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_107
L_106:
    LDI16 RP0,0
L_107:
    OR R0,R1
    BEQ L_104
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0026
    SUB16 RP0,RP1
    LDI16 RP1,0x000E
    CALL __sdiv
    LDI R1,0
    PUSH16 RP0
    CALL c_62726F777365725F73656C6563745F726F77
    ADJSP +2
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64697274795F77696E646F77
    ADJSP +2
L_108:
    JR L_105
L_104:
; C ovl4_click.c:18  else if(y>=140){if(x<44)browser_up();else browser_refresh();invalidate_window(id);}return;
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x008C
    CMP16 RP0,RP1
    BLT L_109
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x002C
    CMP16 RP0,RP1
    BGE L_112
; relaxed conditional jump
    CALL c_62726F777365725F7570
    JR L_113
L_112:
    CALL c_62726F777365725F72656672657368
L_113:
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64697274795F77696E646F77
    ADJSP +2
L_111:
L_109:
L_105:
    LDI16 RP0,0
    JMP L_1
L_103:
L_101:
; C ovl4_click.c:20  if(win[id].kind!=DEMO)return;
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
    BEQ L_114
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_114:
; C ovl4_click.c:21  prevfocus=focus;editing=0;
    LD R0,[c_666F637573]
    LDI R1,0
    LDI R1,0
    STXI [RP3+9],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_65646974696E67+0],R0
; C ovl4_click.c:22  if(y>=20&&y<35){focus=0;action(0);return;}
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BLT L_118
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
    JR L_119
L_118:
    LDI16 RP0,0
L_119:
    OR R0,R1
    BEQ L_116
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
L_120:
L_116:
; C ovl4_click.c:23  if(y>=42&&y<55){focus=1;action(1);return;}
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x002A
    CMP16 RP0,RP1
    BLT L_123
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
    JR L_124
L_123:
    LDI16 RP0,0
L_124:
    OR R0,R1
    BEQ L_121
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
L_125:
L_121:
; C ovl4_click.c:24  if(y>=60&&y<73){focus=x<130?2:3;action(focus);return;}
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x003C
    CMP16 RP0,RP1
    BLT L_128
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
    JR L_129
L_128:
    LDI16 RP0,0
L_129:
    OR R0,R1
    BEQ L_126
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0082
    CMP16 RP0,RP1
    BGE L_131
; relaxed conditional jump
    LDI16 RP0,0x0002
    JR L_132
L_131:
    LDI16 RP0,0x0003
L_132:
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
L_130:
L_126:
; C ovl4_click.c:25  if(y>=79&&y<93&&x>=64&&x<154){focus=4;volume=(x-64)>>2;if(volume>15)volume=15;invalidate_control(prevfocus);invalidate_c
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x004F
    CMP16 RP0,RP1
    BLT L_139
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
    JR L_140
L_139:
    LDI16 RP0,0
L_140:
    OR R0,R1
    BEQ L_137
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
    JR L_138
L_137:
    LDI16 RP0,0
L_138:
    OR R0,R1
    BEQ L_135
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
    JR L_136
L_135:
    LDI16 RP0,0
L_136:
    OR R0,R1
    BEQ L_133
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
    BLE L_142
; relaxed conditional jump
    LDI16 RP0,0x000F
    LDI R1,0
    ST [c_766F6C756D65+0],R0
L_142:
    LDXI R0,[RP3+9]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_696E76616C69646174655F636F6E74726F6C
    ADJSP +2
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    CALL c_696E76616C69646174655F636F6E74726F6C
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_141:
L_133:
; C ovl4_click.c:26  if(y>=99&&y<113&&x>=64&&x<154){focus=5;scroll=(x-64)>>2;if(scroll>15)scroll=15;invalidate_control(prevfocus);invalidate_
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0063
    CMP16 RP0,RP1
    BLT L_150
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
    JR L_151
L_150:
    LDI16 RP0,0
L_151:
    OR R0,R1
    BEQ L_148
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
    JR L_149
L_148:
    LDI16 RP0,0
L_149:
    OR R0,R1
    BEQ L_146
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
    JR L_147
L_146:
    LDI16 RP0,0
L_147:
    OR R0,R1
    BEQ L_144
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
    BLE L_153
; relaxed conditional jump
    LDI16 RP0,0x000F
    LDI R1,0
    ST [c_7363726F6C6C+0],R0
L_153:
    LDXI R0,[RP3+9]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_696E76616C69646174655F636F6E74726F6C
    ADJSP +2
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    CALL c_696E76616C69646174655F636F6E74726F6C
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_152:
L_144:
; C ovl4_click.c:27  if(y>=120&&y<135){focus=x<78?6:(x<144?7:8);action(focus);return;}
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0078
    CMP16 RP0,RP1
    BLT L_157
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
    JR L_158
L_157:
    LDI16 RP0,0
L_158:
    OR R0,R1
    BEQ L_155
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x004E
    CMP16 RP0,RP1
    BGE L_160
; relaxed conditional jump
    LDI16 RP0,0x0006
    JR L_161
L_160:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0090
    CMP16 RP0,RP1
    BGE L_162
; relaxed conditional jump
    LDI16 RP0,0x0007
    JR L_163
L_162:
    LDI16 RP0,0x0008
L_163:
L_161:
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
L_159:
L_155:
; C ovl4_click.c:28  invalidate_window(id);return;
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64697274795F77696E646F77
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_63:
L_61:
; C ovl4_click.c:9  for(i=count-1;i>=0;i--){
    LDXI16 RP0,[RP3+0]
    MOV16 RP2,RP0
    DEC16 RP0
    STXI16 [RP3+0],RP0
    MOV16 RP0,RP2
    JMP L_60
L_62:
L_59:
; C ovl4_click.c:30  if(px<94){if(py>=140&&py<164)open_window(DISK);else if(py>=166&&py<190)open_window(DEMO);else if(py>=192&&py<216)open_wi
    LD16 RP0,[c_7078]
    LDI16 RP1,0x005E
    CMP16 RP0,RP1
    BLT +3
    JMP L_164
    LD16 RP0,[c_7079]
    LDI16 RP1,0x008C
    CMP16 RP0,RP1
    BLT L_169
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
    JR L_170
L_169:
    LDI16 RP0,0
L_170:
    OR R0,R1
    BEQ L_167
; relaxed conditional jump
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    CALL c_6F70656E5F77696E646F77
    ADJSP +2
    JMP L_168
L_167:
    LD16 RP0,[c_7079]
    LDI16 RP1,0x00A6
    CMP16 RP0,RP1
    BLT L_173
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
    JR L_174
L_173:
    LDI16 RP0,0
L_174:
    OR R0,R1
    BEQ L_171
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6F70656E5F77696E646F77
    ADJSP +2
    JR L_172
L_171:
    LD16 RP0,[c_7079]
    LDI16 RP1,0x00C0
    CMP16 RP0,RP1
    BLT L_177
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
    JR L_178
L_177:
    LDI16 RP0,0
L_178:
    OR R0,R1
    BEQ L_175
; relaxed conditional jump
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    CALL c_6F70656E5F77696E646F77
    ADJSP +2
L_175:
L_172:
L_168:
L_166:
L_164:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,19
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
