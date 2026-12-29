; AHN-8 C relocatable module
.extern c_636C6970
.extern c_66696C6C
.extern c_6C6162656C
.extern c_72657061696E74
.extern c_666C7573685F64616D616765
.global c_696E76616C69646174655F6469736B5F65646974
.extern c_77696E
.extern c_616374697665
.extern c_6D656E75
.extern c_6D6F64616C
.extern c_64726167
.extern c_656469745F6D6F6465
.extern c_636F6E6669726D5F64656C657465
.extern c_656469745F6E616D65
.extern c_7374617475735F74657874
.section .bss
.section .text
__module_init:
    RET

c_696E76616C69646174655F6469736B5F65646974:
; C gui.h:55  void invalidate_disk_edit(void);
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
; C ovl21_editpaint.c:6  if(active>=8||win[active].kind!=DISK||win[active].hidden)return;
    LD R0,[c_616374697665]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_11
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
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_12
L_11:
    LDI16 RP0,1
L_12:
    OR R0,R1
    BNE L_9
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
    LDI16 RP1,17
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_10
L_9:
    LDI16 RP0,1
L_10:
    OR R0,R1
    BEQ L_7
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_7:
; C ovl21_editpaint.c:7  x=win[active].x;y=win[active].y;w=win[active].w;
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
    STXI16 [RP3+0],RP0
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
    STXI16 [RP3+2],RP0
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
    STXI16 [RP3+4],RP0
; C ovl21_editpaint.c:10  if(menu||modal||drag){repaint(x+10,y+136,w-20,13);return;}
    LD R0,[c_6D656E75]
    LDI R1,0
    OR R0,R1
    BNE L_17
; relaxed conditional jump
    LD R0,[c_6D6F64616C]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_18
L_17:
    LDI16 RP0,1
L_18:
    OR R0,R1
    BNE L_15
; relaxed conditional jump
    LD R0,[c_64726167]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_16
L_15:
    LDI16 RP0,1
L_16:
    OR R0,R1
    BEQ L_13
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000A
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0088
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0014
    SUB16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x000D
    PUSH16 RP0
    CALL c_72657061696E74
    ADJSP +8
    LDI16 RP0,0
    JMP L_1
L_19:
L_13:
; C ovl21_editpaint.c:11  flush_damage();
    CALL c_666C7573685F64616D616765
; C ovl21_editpaint.c:12  clip(x+10,y+136,w-20,13);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000A
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0088
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0014
    SUB16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x000D
    PUSH16 RP0
    CALL c_636C6970
    ADJSP +8
; C ovl21_editpaint.c:13  fill(x+10,y+136,w-20,13,FACE);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000A
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0088
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0014
    SUB16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x000D
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
; C ovl21_editpaint.c:14  if(edit_mode){
    LD R0,[c_656469745F6D6F6465]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_20
; C ovl21_editpaint.c:15  label(x+12,y+138,edit_mode==1?"New folder:":"Rename:",INK,FACE);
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
    BNE L_23
; relaxed conditional jump
    LDI16 RP0,str_0
    JR L_24
L_23:
    LDI16 RP0,str_1
L_24:
    PUSH16 RP0
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
; C ovl21_editpaint.c:16  label(x+96,y+138,edit_name,BLUE,FACE);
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
L_22:
    JR L_21
L_20:
; C ovl21_editpaint.c:17  }else if(confirm_delete){
    LD R0,[c_636F6E6669726D5F64656C657465]
    LDI R1,0
    OR R0,R1
    BEQ L_25
; relaxed conditional jump
; C ovl21_editpaint.c:18  label(x+12,y+138,"Delete selected? Y / N",RED,FACE);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x008A
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,str_2
    PUSH16 RP0
    LDI16 RP0,0x000B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6C6162656C
    ADJSP +10
L_27:
    JR L_26
L_25:
; C ovl21_editpaint.c:20  label(x+12,y+138,status_text,INK,FACE);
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
L_28:
L_26:
L_21:
L_3:
    LDI16 RP0,0
L_1:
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
    .byte 78,101,119,32,102,111,108,100,101,114,58,0
str_1:
    .byte 82,101,110,97,109,101,58,0
str_2:
    .byte 68,101,108,101,116,101,32,115,101,108,101,99,116,101,100,63
    .byte 32,89,32,47,32,78,0
