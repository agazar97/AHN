; AHN-8 C relocatable module
.extern c_64697274795F6D6F64616C
.extern c_7365745F6D656E75
.extern c_6F70656E5F77696E646F77
.extern c_636C6F73655F77696E646F77
.extern c_6D696E696D697A655F77696E646F77
.extern c_6D6178696D697A655F77696E646F77
.extern c_626567696E5F64726167
.global c_6D656E755F636C69636B
.extern c_616374697665
.extern c_6D656E75
.extern c_6D6F64616C
.extern c_71756974
.extern c_7078
.extern c_7079
.section .bss
.section .text
__module_init:
    RET

c_6D656E755F636C69636B:
; C gui.h:73  void menu_click(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
L_4:
L_5:
; C ovl19_menu.c:3  uint8_t m,r;m=menu;set_menu(0);
    LD R0,[c_6D656E75]
    LDI R1,0
    LDI R1,0
    STXI [RP3+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_7365745F6D656E75
    ADJSP +2
; C ovl19_menu.c:4  if(py<20){return;}r=(py-20)/14;
    LD16 RP0,[c_7079]
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BGE L_6
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_8:
L_6:
    LD16 RP0,[c_7079]
    LDI16 RP1,0x0014
    SUB16 RP0,RP1
    LDI16 RP1,0x000E
    CALL __sdiv
    LDI R1,0
    STXI [RP3+1],R0
; C ovl19_menu.c:5  if(m==1&&px<118){if(r==0)open_window(DEMO);else if(r==1)open_window(DISK);else if(r==2)open_window(ABOUT);else if(r==3)q
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_11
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
    JR L_12
L_11:
    LDI16 RP0,0
L_12:
    OR R0,R1
    BNE +3
    JMP L_9
    LDXI R0,[RP3+1]
    LDI R1,0
    OR R0,R1
    BNE L_14
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6F70656E5F77696E646F77
    ADJSP +2
    JR L_15
L_14:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_16
; relaxed conditional jump
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    CALL c_6F70656E5F77696E646F77
    ADJSP +2
    JR L_17
L_16:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_18
; relaxed conditional jump
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    CALL c_6F70656E5F77696E646F77
    ADJSP +2
    JR L_19
L_18:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_20
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_71756974+0],R0
L_20:
L_19:
L_17:
L_15:
    LDI16 RP0,0
    JMP L_1
L_13:
L_9:
; C ovl19_menu.c:6  if(m==2&&px>=46&&px<162&&active<8){if(r==0)begin_drag(1);else if(r==1)begin_drag(2);else if(r==2)minimize_window(active)
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_28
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
    JR L_29
L_28:
    LDI16 RP0,0
L_29:
    OR R0,R1
    BEQ L_26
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
    JR L_27
L_26:
    LDI16 RP0,0
L_27:
    OR R0,R1
    BEQ L_24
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
    JR L_25
L_24:
    LDI16 RP0,0
L_25:
    OR R0,R1
    BNE +3
    JMP L_22
    LDXI R0,[RP3+1]
    LDI R1,0
    OR R0,R1
    BNE L_31
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_626567696E5F64726167
    ADJSP +2
    JMP L_32
L_31:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_33
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_626567696E5F64726167
    ADJSP +2
    JR L_34
L_33:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_35
; relaxed conditional jump
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6D696E696D697A655F77696E646F77
    ADJSP +2
    JR L_36
L_35:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_37
; relaxed conditional jump
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6D6178696D697A655F77696E646F77
    ADJSP +2
    JR L_38
L_37:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BNE L_39
; relaxed conditional jump
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_636C6F73655F77696E646F77
    ADJSP +2
L_39:
L_38:
L_36:
L_34:
L_32:
    LDI16 RP0,0
    JMP L_1
L_30:
L_22:
; C ovl19_menu.c:7  if(m==3&&px>=102&&px<234){if(r==0)open_window(ABOUT);else {modal=2;dirty_modal();}return;}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_45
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
    JR L_46
L_45:
    LDI16 RP0,0
L_46:
    OR R0,R1
    BEQ L_43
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
    JR L_44
L_43:
    LDI16 RP0,0
L_44:
    OR R0,R1
    BEQ L_41
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    OR R0,R1
    BNE L_48
; relaxed conditional jump
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    CALL c_6F70656E5F77696E646F77
    ADJSP +2
    JR L_49
L_48:
    LDI16 RP0,0x0002
    LDI R1,0
    ST [c_6D6F64616C+0],R0
    CALL c_64697274795F6D6F64616C
L_50:
L_49:
    LDI16 RP0,0
    JR L_1
L_47:
L_41:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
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
