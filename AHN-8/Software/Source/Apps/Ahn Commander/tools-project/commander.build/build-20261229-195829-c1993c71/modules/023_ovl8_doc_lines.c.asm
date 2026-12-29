; AHN-8 C relocatable module
.extern c_646F635F62797465
.global c_6E6578745F6C696E65
.global c_6C696E655F7374617274
.global c_707265765F6C696E65
.extern c_646F635F73697A65
.section .bss
.section .text
__module_init:
    LDI16 RP1,6
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDI16 RP1,6
    ADD16 RP3,RP1
    RET

c_6E6578745F6C696E65:
; C ovl8_doc_lines.c:5  uint32_t next_line(uint32_t p){
    LDI16 RP1,32
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_2:
; C ovl8_doc_lines.c:6  uint8_t col=0,c;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
L_4:
L_5:
L_7:
; C ovl8_doc_lines.c:7  while(p<doc_size && col<40){
    MOV16 RP0,RP3
    LDI16 RP1,8
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_646F635F73697A65
    LDI16 RP1,12
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_12
    BNE L_13
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_12
    BNE L_13
    JR L_14
L_12:
    LDI16 RP0,1
    JR L_15
L_13:
    LDI16 RP0,0
    JR L_15
L_14:
    LDI16 RP0,0
L_15:
    POP16 RP3
    OR R0,R1
    BEQ L_10
; relaxed conditional jump
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0028
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_11
L_10:
    LDI16 RP0,0
L_11:
    OR R0,R1
    BNE +3
    JMP L_9
; C ovl8_doc_lines.c:8  c=doc_byte(p++);if(c==10)break;if(c!=13)++col;
    MOV16 RP0,RP3
    PUSH16 RP0
    LDI16 RP1,16
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP1,20
    ADD16 RP1,RP3
    CALL __os_copy4
    LDI16 RP2,1
    LDXI16 RP1,[RP0+0]
    ADD16 RP1,RP2
    STXI16 [RP0+0],RP1
    LDI16 RP2,0
    LDXI16 RP1,[RP0+2]
    ADC16 RP1,RP2
    STXI16 [RP0+2],RP1
    POP16 RP1
    CALL __os_copy4
    LDI16 RP0,20
    ADD16 RP0,RP3
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_646F635F62797465
    ADJSP +4
    LDI R1,0
    STXI [RP3+5],R0
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BNE L_17
; relaxed conditional jump
    JR L_9
L_17:
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    BEQ L_19
; relaxed conditional jump
    LDXI R0,[RP3+4]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
L_19:
L_16:
L_8:
; C ovl8_doc_lines.c:7  while(p<doc_size && col<40){
    JMP L_7
L_9:
L_6:
; C ovl8_doc_lines.c:10  if(p<doc_size && col==40){if(doc_byte(p)==13)++p;if(p<doc_size&&doc_byte(p)==10)++p;}
    MOV16 RP0,RP3
    LDI16 RP1,8
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_646F635F73697A65
    LDI16 RP1,12
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_25
    BNE L_26
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_25
    BNE L_26
    JR L_27
L_25:
    LDI16 RP0,1
    JR L_28
L_26:
    LDI16 RP0,0
    JR L_28
L_27:
    LDI16 RP0,0
L_28:
    POP16 RP3
    OR R0,R1
    BEQ L_23
; relaxed conditional jump
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0028
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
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
    BNE +3
    JMP L_21
    MOV16 RP0,RP3
    LDI16 RP1,16
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_646F635F62797465
    ADJSP +4
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    BNE L_30
; relaxed conditional jump
    MOV16 RP0,RP3
    PUSH16 RP0
    LDI16 RP1,20
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP2,1
    LDXI16 RP1,[RP0+0]
    ADD16 RP1,RP2
    STXI16 [RP0+0],RP1
    LDI16 RP2,0
    LDXI16 RP1,[RP0+2]
    ADC16 RP1,RP2
    STXI16 [RP0+2],RP1
    POP16 RP1
    CALL __os_copy4
L_30:
    MOV16 RP0,RP3
    LDI16 RP1,16
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_646F635F73697A65
    LDI16 RP1,20
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_36
    BNE L_37
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_36
    BNE L_37
    JR L_38
L_36:
    LDI16 RP0,1
    JR L_39
L_37:
    LDI16 RP0,0
    JR L_39
L_38:
    LDI16 RP0,0
L_39:
    POP16 RP3
    OR R0,R1
    BEQ L_34
; relaxed conditional jump
    MOV16 RP0,RP3
    LDI16 RP1,24
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_646F635F62797465
    ADJSP +4
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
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
    MOV16 RP0,RP3
    PUSH16 RP0
    LDI16 RP1,28
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP2,1
    LDXI16 RP1,[RP0+0]
    ADD16 RP1,RP2
    STXI16 [RP0+0],RP1
    LDI16 RP2,0
    LDXI16 RP1,[RP0+2]
    ADC16 RP1,RP2
    STXI16 [RP0+2],RP1
    POP16 RP1
    CALL __os_copy4
L_32:
L_29:
L_21:
; C ovl8_doc_lines.c:11  return p;
    MOV16 RP0,RP3
    LDI16 RP1,8
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDS16 RP1,[SP+6]
    CALL __os_copy4
    JR L_1
L_3:
    LDS16 RP1,[SP+6]
    LDI16 RP0,0
    STXI16 [RP1+0],RP0
    STXI16 [RP1+2],RP0
L_1:
    LDI16 RP1,32
    ADD16 RP3,RP1
    RET

c_6C696E655F7374617274:
; C ovl8_doc_lines.c:13  uint32_t line_start(uint32_t p){
    LDI16 RP1,36
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_41:
; C ovl8_doc_lines.c:14  uint32_t s=p,t;
    MOV16 RP0,RP3
    LDI16 RP1,12
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP1,4
    ADD16 RP1,RP3
    CALL __os_copy4
L_43:
L_44:
L_46:
; C ovl8_doc_lines.c:16  while(s && p-s<4096UL && doc_byte(s-1)!=10)--s;
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDI16 RP1,12
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI R4,0
    LDXI16 RP1,[RP0+0]
    OR R4,R2
    OR R4,R3
    LDXI16 RP1,[RP0+2]
    OR R4,R2
    OR R4,R3
    TEST R4,R4
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_51
    MOV16 RP0,RP3
    LDI16 RP1,16
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDI16 RP1,20
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    SUB16 RP2,RP3
    STXI16 [RP0+0],RP2
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    SBC16 RP2,RP3
    STXI16 [RP0+2],RP2
    POP16 RP3
    PUSH16 RP0
    LDI16 RP0,24
    ADD16 RP0,RP3
    LDI16 RP1,0x1000
    STXI16 [RP0+0],RP1
    LDI16 RP1,0x0000
    STXI16 [RP0+2],RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_53
    BNE L_54
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_53
    BNE L_54
    JR L_55
L_53:
    LDI16 RP0,1
    JR L_56
L_54:
    LDI16 RP0,0
    JR L_56
L_55:
    LDI16 RP0,0
L_56:
    POP16 RP3
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_52
L_51:
    LDI16 RP0,0
L_52:
    OR R0,R1
    BEQ L_49
; relaxed conditional jump
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDI16 RP1,28
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP2,1
    LDXI16 RP1,[RP0+0]
    SUB16 RP1,RP2
    STXI16 [RP0+0],RP1
    LDI16 RP2,0
    LDXI16 RP1,[RP0+2]
    SBC16 RP1,RP2
    STXI16 [RP0+2],RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_646F635F62797465
    ADJSP +4
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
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
    BEQ L_48
; relaxed conditional jump
    LDI16 RP0,4
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP1,32
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP2,1
    LDXI16 RP1,[RP0+0]
    SUB16 RP1,RP2
    STXI16 [RP0+0],RP1
    LDI16 RP2,0
    LDXI16 RP1,[RP0+2]
    SBC16 RP1,RP2
    STXI16 [RP0+2],RP1
    POP16 RP1
    CALL __os_copy4
L_47:
    JMP L_46
L_48:
L_45:
L_58:
; C ovl8_doc_lines.c:17  while(s<p){t=next_line(s);if(t>p||t==s)break;s=t;}
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDI16 RP1,12
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    MOV16 RP0,RP3
    LDI16 RP1,16
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_61
    BNE L_62
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_61
    BNE L_62
    JR L_63
L_61:
    LDI16 RP0,1
    JR L_64
L_62:
    LDI16 RP0,0
    JR L_64
L_63:
    LDI16 RP0,0
L_64:
    POP16 RP3
    OR R0,R1
    BNE +3
    JMP L_60
    LDI16 RP0,20
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDI16 RP1,24
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_6E6578745F6C696E65
    ADJSP +6
    LDI16 RP0,20
    ADD16 RP0,RP3
    LDI16 RP1,8
    ADD16 RP1,RP3
    CALL __os_copy4
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDI16 RP1,20
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    MOV16 RP0,RP3
    LDI16 RP1,24
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_70
    BNE L_71
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_70
    BNE L_71
    JR L_72
L_70:
    LDI16 RP0,0
    JR L_73
L_71:
    LDI16 RP0,1
    JR L_73
L_72:
    LDI16 RP0,0
L_73:
    POP16 RP3
    OR R0,R1
    BNE L_68
; relaxed conditional jump
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDI16 RP1,28
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDI16 RP1,32
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_74
    BNE L_75
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_74
    BNE L_75
    JR L_76
L_74:
    LDI16 RP0,0
    JR L_77
L_75:
    LDI16 RP0,0
    JR L_77
L_76:
    LDI16 RP0,1
L_77:
    POP16 RP3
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
    JR L_60
L_66:
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDI16 RP1,20
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP1,4
    ADD16 RP1,RP3
    CALL __os_copy4
L_65:
L_59:
    JMP L_58
L_60:
L_57:
; C ovl8_doc_lines.c:18  return s;
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDI16 RP1,12
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDS16 RP1,[SP+6]
    CALL __os_copy4
    JR L_40
L_42:
    LDS16 RP1,[SP+6]
    LDI16 RP0,0
    STXI16 [RP1+0],RP0
    STXI16 [RP1+2],RP0
L_40:
    LDI16 RP1,36
    ADD16 RP3,RP1
    RET

c_707265765F6C696E65:
; C ovl8_doc_lines.c:20  uint32_t prev_line(uint32_t p){if(!p)return 0;return line_start(p-1);}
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
L_79:
    MOV16 RP0,RP3
    LDI16 RP1,8
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI R4,0
    LDXI16 RP1,[RP0+0]
    OR R4,R2
    OR R4,R3
    LDXI16 RP1,[RP0+2]
    OR R4,R2
    OR R4,R3
    TEST R4,R4
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_81
; relaxed conditional jump
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,12
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    LDS16 RP1,[SP+6]
    CALL __os_copy4
    JR L_78
L_81:
    LDI16 RP0,8
    ADD16 RP0,RP3
    PUSH16 RP0
    MOV16 RP0,RP3
    LDI16 RP1,12
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP2,1
    LDXI16 RP1,[RP0+0]
    SUB16 RP1,RP2
    STXI16 [RP0+0],RP1
    LDI16 RP2,0
    LDXI16 RP1,[RP0+2]
    SBC16 RP1,RP2
    STXI16 [RP0+2],RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_6C696E655F7374617274
    ADJSP +6
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDS16 RP1,[SP+6]
    CALL __os_copy4
    JR L_78
L_80:
    LDS16 RP1,[SP+6]
    LDI16 RP0,0
    STXI16 [RP1+0],RP0
    STXI16 [RP1+2],RP0
L_78:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
__os_copy4:
    LDXI16 RP2,[RP0+0]
    STXI16 [RP1+0],RP2
    LDXI16 RP2,[RP0+2]
    STXI16 [RP1+2],RP2
    RET
