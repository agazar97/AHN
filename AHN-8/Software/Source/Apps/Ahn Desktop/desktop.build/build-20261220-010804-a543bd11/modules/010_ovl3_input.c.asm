; AHN-8 C relocatable module
.extern c_636C6970
.extern c_6672616D65
.extern c_72657061696E74
.extern c_726564726177
.extern c_696E76616C69646174655F636F6E74726F6C
.extern c_636C6F73655F77696E646F77
.extern c_7365745F7468656D65
.extern c_62656570
.global c_626567696E5F64726167
.global c_61646A757374
.global c_616374696F6E
.extern c_77696E
.extern c_616374697665
.extern c_6D656E75
.extern c_6D6F64616C
.extern c_6461726B
.extern c_736F756E64
.extern c_766F6C756D65
.extern c_7363726F6C6C
.extern c_65646974696E67
.extern c_64726167
.extern c_6478
.extern c_6479
.extern c_6477
.extern c_6468
.section .bss
.section .text
__module_init:
    RET

c_626567696E5F64726167:
; C gui.h:57  void begin_drag(uint8_t mode);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_2:
; C ovl3_input.c:3  if(active>=8||win[active].max)return;
    LD R0,[c_616374697665]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_6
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
    LDI16 RP1,18
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_7
L_6:
    LDI16 RP0,1
L_7:
    OR R0,R1
    BEQ L_4
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_4:
; C ovl3_input.c:4  dx=win[active].x;dy=win[active].y;dw=win[active].w;dh=win[active].h;drag=mode;menu=0;redraw();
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
    ST16 [c_6478+0],RP0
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
    ST16 [c_6479+0],RP0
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
    ST16 [c_6477+0],RP0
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
    ST16 [c_6468+0],RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [c_64726167+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6D656E75+0],R0
    CALL c_726564726177
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_61646A757374:
; C gui.h:58  void adjust(int16_t x,int16_t y);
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
L_9:
L_11:
L_12:
L_13:
L_14:
L_15:
L_16:
; C ovl3_input.c:7  int16_t ox,oy,ow,oh,mw,mh;ox=dx;oy=dy;ow=dw;oh=dh;
    LD16 RP0,[c_6478]
    STXI16 [RP3+4],RP0
    LD16 RP0,[c_6479]
    STXI16 [RP3+6],RP0
    LD16 RP0,[c_6477]
    STXI16 [RP3+8],RP0
    LD16 RP0,[c_6468]
    STXI16 [RP3+10],RP0
; C ovl3_input.c:8  if(drag==1){dx+=x;dy+=y;if(dx<0)dx=0;if(dy<16)dy=16;if(dx+dw>316)dx=316-dw;if(dy+dh>220)dy=220-dh;}
    LD R0,[c_64726167]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BEQ +3
    JMP L_17
    LD16 RP0,[c_6478]
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    ST16 [c_6478+0],RP0
    LD16 RP0,[c_6479]
    LDXI16 RP1,[RP3+2]
    ADD16 RP0,RP1
    ST16 [c_6479+0],RP0
    LD16 RP0,[c_6478]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_20
; relaxed conditional jump
    LDI16 RP0,0x0000
    ST16 [c_6478+0],RP0
L_20:
    LD16 RP0,[c_6479]
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    BGE L_22
; relaxed conditional jump
    LDI16 RP0,0x0010
    ST16 [c_6479+0],RP0
L_22:
    LD16 RP0,[c_6478]
    LD16 RP1,[c_6477]
    ADD16 RP0,RP1
    LDI16 RP1,0x013C
    CMP16 RP0,RP1
    BLE L_24
; relaxed conditional jump
    LDI16 RP0,0x013C
    LD16 RP1,[c_6477]
    SUB16 RP0,RP1
    ST16 [c_6478+0],RP0
L_24:
    LD16 RP0,[c_6479]
    LD16 RP1,[c_6468]
    ADD16 RP0,RP1
    LDI16 RP1,0x00DC
    CMP16 RP0,RP1
    BLE L_26
; relaxed conditional jump
    LDI16 RP0,0x00DC
    LD16 RP1,[c_6468]
    SUB16 RP0,RP1
    ST16 [c_6479+0],RP0
L_26:
L_19:
    JMP L_18
L_17:
; C ovl3_input.c:9  else {mw=win[active].kind==DEMO?214:win[active].kind==WELCOME?192:216;mh=win[active].kind==DEMO?166:112;dw+=x;dh+=y;if(d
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
    BNE L_29
; relaxed conditional jump
    LDI16 RP0,0x00D6
    JR L_30
L_29:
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
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_31
; relaxed conditional jump
    LDI16 RP0,0x00C0
    JR L_32
L_31:
    LDI16 RP0,0x00D8
L_32:
L_30:
    STXI16 [RP3+12],RP0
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
    BNE L_33
; relaxed conditional jump
    LDI16 RP0,0x00A6
    JR L_34
L_33:
    LDI16 RP0,0x0070
L_34:
    STXI16 [RP3+14],RP0
    LD16 RP0,[c_6477]
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    ST16 [c_6477+0],RP0
    LD16 RP0,[c_6468]
    LDXI16 RP1,[RP3+2]
    ADD16 RP0,RP1
    ST16 [c_6468+0],RP0
    LD16 RP0,[c_6477]
    LDXI16 RP1,[RP3+12]
    CMP16 RP0,RP1
    BGE L_35
; relaxed conditional jump
    LDXI16 RP0,[RP3+12]
    ST16 [c_6477+0],RP0
L_35:
    LD16 RP0,[c_6468]
    LDXI16 RP1,[RP3+14]
    CMP16 RP0,RP1
    BGE L_37
; relaxed conditional jump
    LDXI16 RP0,[RP3+14]
    ST16 [c_6468+0],RP0
L_37:
    LD16 RP0,[c_6478]
    LD16 RP1,[c_6477]
    ADD16 RP0,RP1
    LDI16 RP1,0x013C
    CMP16 RP0,RP1
    BLE L_39
; relaxed conditional jump
    LDI16 RP0,0x013C
    LD16 RP1,[c_6478]
    SUB16 RP0,RP1
    ST16 [c_6477+0],RP0
L_39:
    LD16 RP0,[c_6479]
    LD16 RP1,[c_6468]
    ADD16 RP0,RP1
    LDI16 RP1,0x00DC
    CMP16 RP0,RP1
    BLE L_41
; relaxed conditional jump
    LDI16 RP0,0x00DC
    LD16 RP1,[c_6479]
    SUB16 RP0,RP1
    ST16 [c_6468+0],RP0
L_41:
L_28:
L_18:
; C ovl3_input.c:10  if(ox==dx&&oy==dy&&ow==dw&&oh==dh)return;
    LDXI16 RP0,[RP3+4]
    LD16 RP1,[c_6478]
    CMP16 RP0,RP1
    BNE L_49
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LD16 RP1,[c_6479]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_50
L_49:
    LDI16 RP0,0
L_50:
    OR R0,R1
    BEQ L_47
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    LD16 RP1,[c_6477]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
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
    BEQ L_45
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    LD16 RP1,[c_6468]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_46
L_45:
    LDI16 RP0,0
L_46:
    OR R0,R1
    BEQ L_43
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_8
L_43:
; C ovl3_input.c:11  repaint(ox,oy,ow,1);repaint(ox,oy+oh-1,ow,1);repaint(ox,oy,2,oh);repaint(ox+ow-2,oy,2,oh);
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    CALL c_72657061696E74
    ADJSP +8
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDXI16 RP1,[RP3+10]
    ADD16 RP0,RP1
    DEC16 RP0
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    CALL c_72657061696E74
    ADJSP +8
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    CALL c_72657061696E74
    ADJSP +8
    LDXI16 RP0,[RP3+4]
    LDXI16 RP1,[RP3+8]
    ADD16 RP0,RP1
    DEC16 RP0
    DEC16 RP0
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    CALL c_72657061696E74
    ADJSP +8
; C ovl3_input.c:12  clip(0,0,320,240);frame(dx,dy,dw,dh,WHITE);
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
L_10:
    LDI16 RP0,0
L_8:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

c_616374696F6E:
; C gui.h:59  void action(uint8_t f);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_52:
; C ovl3_input.c:15  if(f==0){editing=!editing;invalidate_control(f);return;}
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    BNE L_54
; relaxed conditional jump
    LD R0,[c_65646974696E67]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    LDI R1,0
    ST [c_65646974696E67+0],R0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_696E76616C69646174655F636F6E74726F6C
    ADJSP +2
    LDI16 RP0,0
    JMP L_51
L_56:
L_54:
; C ovl3_input.c:16  if(f==1)sound=!sound;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_57
; relaxed conditional jump
    LD R0,[c_736F756E64]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    LDI R1,0
    ST [c_736F756E64+0],R0
L_57:
; C ovl3_input.c:17  if(f==2){dark=0;set_theme();}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_59
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6461726B+0],R0
    CALL c_7365745F7468656D65
L_61:
L_59:
; C ovl3_input.c:18  if(f==3){dark=1;set_theme();}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_62
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6461726B+0],R0
    CALL c_7365745F7468656D65
L_64:
L_62:
; C ovl3_input.c:19  if(f==4){volume=(volume+1)&15;}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BNE L_65
; relaxed conditional jump
    LD R0,[c_766F6C756D65]
    LDI R1,0
    INC16 RP0
    ANDI R0,15
    LDI R1,0
    LDI R1,0
    ST [c_766F6C756D65+0],R0
L_67:
L_65:
; C ovl3_input.c:20  if(f==5){scroll=(scroll+1)&15;}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BNE L_68
; relaxed conditional jump
    LD R0,[c_7363726F6C6C]
    LDI R1,0
    INC16 RP0
    ANDI R0,15
    LDI R1,0
    LDI R1,0
    ST [c_7363726F6C6C+0],R0
L_70:
L_68:
; C ovl3_input.c:21  if(f==6){modal=1;beep();redraw();return;}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    BNE L_71
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6D6F64616C+0],R0
    CALL c_62656570
    CALL c_726564726177
    LDI16 RP0,0
    JR L_51
L_73:
L_71:
; C ovl3_input.c:22  if(f==7){beep();modal=3;redraw();return;}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BNE L_74
; relaxed conditional jump
    CALL c_62656570
    LDI16 RP0,0x0003
    LDI R1,0
    ST [c_6D6F64616C+0],R0
    CALL c_726564726177
    LDI16 RP0,0
    JR L_51
L_76:
L_74:
; C ovl3_input.c:23  if(f==8){close_window(active);return;}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BNE L_77
; relaxed conditional jump
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_636C6F73655F77696E646F77
    ADJSP +2
    LDI16 RP0,0
    JR L_51
L_79:
L_77:
; C ovl3_input.c:24  invalidate_control(f);
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_696E76616C69646174655F636F6E74726F6C
    ADJSP +2
L_53:
    LDI16 RP0,0
L_51:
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
