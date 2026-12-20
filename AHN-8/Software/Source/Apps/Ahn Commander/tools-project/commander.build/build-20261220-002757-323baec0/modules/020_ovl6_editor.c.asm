; AHN-8 C relocatable module
.extern c_61686E385F746578745F7772697465
.extern c_61686E385F62616E6B5F72656164
.extern c_61686E385F62616E6B5F7772697465
.extern c_7075743332
.extern c_7075743136
.extern c_62797465735F636F7079
.extern c_62797465735F7A65726F
.extern c_66696E645F656E747279
.extern c_63616368655F72656164
.extern c_63757272656E74
.extern c_72656672657368
.extern c_646973706C61795F6E616D65
.extern c_6B65795F77616974
.extern c_7365745F737461747573
.extern c_6B65795F63686172
.extern c_61736B6E616D65
.extern c_636F6E6669726D
.extern c_73746F72655F66696C65
.extern c_73637265656E5F636C656172
.global c_656469746F725F6F70656E
.extern c_646F635F6F70656E
.extern c_6E6578745F6C696E65
.extern c_707265765F6C696E65
.extern c_6C696E655F7374617274
.extern c_72656E6465725F646F63
.extern c_7472616E73666572
.extern c_636F756E7473
.extern c_637572736F72
.extern c_616374697665
.extern c_7669657765725F726573756C74
.extern c_646F635F73697A65
.extern c_646F635F706F73
.extern c_766965775F746F70
.extern c_646F635F6361636865
.extern c_646F635F6469727479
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

c_656469746F725F6F70656E:
; C commander.h:79  void editor_open(uint8_t create);
    LDI16 RP1,98
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_2:
L_4:
L_5:
L_6:
; C ovl6_editor.c:25  uint8_t e[32],raw[11],c,newfile=create;uint16_t r,k;uint32_t end,cl;uint16_t pos;uint8_t lfn;char title[13];
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+45],R0
L_7:
L_8:
L_9:
L_10:
L_11:
L_12:
L_13:
L_14:
; C ovl6_editor.c:26  if(create){
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_15
; C ovl6_editor.c:27  if(!askname(2,raw))return;
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,33
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_61736B6E616D65
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_18
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_18:
; C ovl6_editor.c:28  r=find_entry(current(active),raw,&cl,&pos,&lfn);
    LDI16 RP0,74
    ADD16 RP0,RP3
    PUSH16 RP0
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_63757272656E74
    ADJSP +4
    LDI16 RP0,74
    ADD16 RP0,RP3
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,33
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,54
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,58
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,60
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_66696E645F656E747279
    ADJSP +12
    STXI16 [RP3+46],RP0
; C ovl6_editor.c:29  if(r!=ERR_MISSING){set_status("NEW FILE EXISTS / ERROR",r?r:ERR_EXISTS);return;}
    LDXI16 RP0,[RP3+46]
    LDI16 RP1,0x7203
    CMP16 RP0,RP1
    BEQ L_20
; relaxed conditional jump
    LDI16 RP0,str_0
    PUSH16 RP0
    LDXI16 RP0,[RP3+46]
    OR R0,R1
    BEQ L_23
; relaxed conditional jump
    LDXI16 RP0,[RP3+46]
    JR L_24
L_23:
    LDI16 RP0,0x7204
L_24:
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
    LDI16 RP0,0
    JMP L_1
L_22:
L_20:
; C ovl6_editor.c:30  bytes_zero(e,32);bytes_copy(raw,e,11);e[11]=32;put16(e+24,0x5D93);
    LDI16 RP0,1
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0020
    PUSH16 RP0
    CALL c_62797465735F7A65726F
    ADJSP +4
    LDI16 RP0,33
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,1
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x000B
    PUSH16 RP0
    CALL c_62797465735F636F7079
    ADJSP +6
    LDI16 RP0,1
    ADD16 RP0,RP3
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,1
    ADD16 RP0,RP3
    LDI16 RP1,0x0018
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x5D93
    PUSH16 RP0
    CALL c_7075743136
    ADJSP +4
L_17:
    JMP L_16
L_15:
; C ovl6_editor.c:32  if(!counts[active]||cache_read(active,cursor[active],e)||(e[11]&16))return;
    LDI16 RP0,c_636F756E7473
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_30
; relaxed conditional jump
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_637572736F72
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,1
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_63616368655F72656164
    ADJSP +6
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_31
L_30:
    LDI16 RP0,1
L_31:
    OR R0,R1
    BNE L_28
; relaxed conditional jump
    LDI16 RP0,1
    ADD16 RP0,RP3
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_29
L_28:
    LDI16 RP0,1
L_29:
    OR R0,R1
    BEQ L_26
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_26:
; C ovl6_editor.c:33  r=find_entry(current(active),e,&cl,&pos,&lfn);if(r||lfn){set_status("EDITOR REFUSED",r?r:ERR_PROTECT);return;}
    LDI16 RP0,74
    ADD16 RP0,RP3
    PUSH16 RP0
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_63757272656E74
    ADJSP +4
    LDI16 RP0,74
    ADD16 RP0,RP3
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,1
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,54
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,58
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,60
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_66696E645F656E747279
    ADJSP +12
    STXI16 [RP3+46],RP0
    LDXI16 RP0,[RP3+46]
    OR R0,R1
    BNE L_34
; relaxed conditional jump
    LDXI R0,[RP3+60]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_35
L_34:
    LDI16 RP0,1
L_35:
    OR R0,R1
    BEQ L_32
; relaxed conditional jump
    LDI16 RP0,str_1
    PUSH16 RP0
    LDXI16 RP0,[RP3+46]
    OR R0,R1
    BEQ L_37
; relaxed conditional jump
    LDXI16 RP0,[RP3+46]
    JR L_38
L_37:
    LDI16 RP0,0x7206
L_38:
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
    LDI16 RP0,0
    JMP L_1
L_36:
L_32:
L_25:
L_16:
; C ovl6_editor.c:35  r=doc_open(e,1);if(r){set_status("EDITOR REFUSED",r);return;}
    LDI16 RP0,1
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_646F635F6F70656E
    ADJSP +4
    STXI16 [RP3+46],RP0
    LDXI16 RP0,[RP3+46]
    OR R0,R1
    BEQ L_39
; relaxed conditional jump
    LDI16 RP0,str_2
    PUSH16 RP0
    LDXI16 RP0,[RP3+46]
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
    LDI16 RP0,0
    JMP L_1
L_41:
L_39:
; C ovl6_editor.c:36  display_name(e,title);screen_clear();ahn8_text_write(0,0,1,title);
    LDI16 RP0,1
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,61
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_646973706C61795F6E616D65
    ADJSP +4
    CALL c_73637265656E5F636C656172
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,61
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C ovl6_editor.c:37  if(create)doc_dirty=1;
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    BEQ L_42
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_646F635F6469727479+0],R0
L_42:
L_45:
; C ovl6_editor.c:38  while(1){
    LDI16 RP0,0x0001
    OR R0,R1
    BNE +3
    JMP L_47
; C ovl6_editor.c:39  if(doc_pos<view_top)view_top=line_start(doc_pos);
    LDI16 RP0,c_646F635F706F73
    LDI16 RP1,74
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_766965775F746F70
    LDI16 RP1,78
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_51
    BNE L_52
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_51
    BNE L_52
    JR L_53
L_51:
    LDI16 RP0,1
    JR L_54
L_52:
    LDI16 RP0,0
    JR L_54
L_53:
    LDI16 RP0,0
L_54:
    POP16 RP3
    OR R0,R1
    BEQ L_49
; relaxed conditional jump
    LDI16 RP0,82
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_646F635F706F73
    LDI16 RP1,86
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_6C696E655F7374617274
    ADJSP +6
    LDI16 RP0,82
    ADD16 RP0,RP3
    LDI16 RP1,c_766965775F746F70+0
    CALL __os_copy4
L_49:
; C ovl6_editor.c:40  end=render_doc(0);
    LDI16 RP0,74
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_72656E6465725F646F63
    ADJSP +4
    LDI16 RP0,74
    ADD16 RP0,RP3
    LDI16 RP1,50
    ADD16 RP1,RP3
    CALL __os_copy4
; C ovl6_editor.c:41  if(doc_pos>=end && doc_pos>view_top){view_top=line_start(doc_pos);render_doc(0);}
    LDI16 RP0,c_646F635F706F73
    LDI16 RP1,74
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,50
    ADD16 RP0,RP3
    LDI16 RP1,78
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_59
    BNE L_60
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_59
    BNE L_60
    JR L_61
L_59:
    LDI16 RP0,0
    JR L_62
L_60:
    LDI16 RP0,1
    JR L_62
L_61:
    LDI16 RP0,1
L_62:
    POP16 RP3
    OR R0,R1
    BEQ L_57
; relaxed conditional jump
    LDI16 RP0,c_646F635F706F73
    LDI16 RP1,82
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_766965775F746F70
    LDI16 RP1,86
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_63
    BNE L_64
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_63
    BNE L_64
    JR L_65
L_63:
    LDI16 RP0,0
    JR L_66
L_64:
    LDI16 RP0,1
    JR L_66
L_65:
    LDI16 RP0,0
L_66:
    POP16 RP3
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_58
L_57:
    LDI16 RP0,0
L_58:
    OR R0,R1
    BEQ L_55
; relaxed conditional jump
    LDI16 RP0,90
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_646F635F706F73
    LDI16 RP1,94
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_6C696E655F7374617274
    ADJSP +6
    LDI16 RP0,90
    ADD16 RP0,RP3
    LDI16 RP1,c_766965775F746F70+0
    CALL __os_copy4
    LDI16 RP0,90
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_72656E6465725F646F63
    ADJSP +4
    LDI16 RP0,90
    ADD16 RP0,RP3
L_67:
L_55:
; C ovl6_editor.c:42  ahn8_text_write(0,29,1,"F2 SAVE F4 EXIT ESC EXIT  TEXT EDITOR   ");
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x001D
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,str_3
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C ovl6_editor.c:43  ahn8_text_write(30,0,1,doc_dirty?"MODIFIED":" SAVED  ");
    LDI16 RP0,0x001E
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LD R0,[c_646F635F6469727479]
    LDI R1,0
    OR R0,R1
    BEQ L_68
; relaxed conditional jump
    LDI16 RP0,str_4
    JR L_69
L_68:
    LDI16 RP0,str_5
L_69:
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C ovl6_editor.c:44  k=key_wait();r=0;
    CALL c_6B65795F77616974
    STXI16 [RP3+48],RP0
    LDI16 RP0,0x0000
    STXI16 [RP3+46],RP0
; C ovl6_editor.c:45  if(k==118||k==12){if(!doc_dirty||confirm("DISCARD UNSAVED CHANGES?",0))break;}
    LDXI16 RP0,[RP3+48]
    LDI16 RP1,0x0076
    CMP16 RP0,RP1
    BEQ L_72
; relaxed conditional jump
    LDXI16 RP0,[RP3+48]
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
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
    BEQ L_70
; relaxed conditional jump
    LD R0,[c_646F635F6469727479]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_77
; relaxed conditional jump
    LDI16 RP0,str_6
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_636F6E6669726D
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_78
L_77:
    LDI16 RP0,1
L_78:
    OR R0,R1
    BEQ L_75
; relaxed conditional jump
    JMP L_47
L_75:
L_74:
    JMP L_71
L_70:
; C ovl6_editor.c:46  else if(k==6||k==539){
    LDXI16 RP0,[RP3+48]
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    BEQ L_81
; relaxed conditional jump
    LDXI16 RP0,[RP3+48]
    LDI16 RP1,0x021B
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_82
L_81:
    LDI16 RP0,1
L_82:
    OR R0,R1
    BNE +3
    JMP L_79
; C ovl6_editor.c:47  e[12]=0;put32(e+28,doc_size);r=store_file(current(active),e,0,0,!newfile);
    LDI16 RP0,1
    ADD16 RP0,RP3
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,1
    ADD16 RP0,RP3
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_646F635F73697A65
    LDI16 RP1,74
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_7075743332
    ADJSP +6
    LDI16 RP0,74
    ADD16 RP0,RP3
    PUSH16 RP0
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_63757272656E74
    ADJSP +4
    LDI16 RP0,74
    ADD16 RP0,RP3
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,1
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,78
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,82
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDXI R0,[RP3+45]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    LDI R1,0
    PUSH16 RP0
    CALL c_73746F72655F66696C65
    ADJSP +16
    STXI16 [RP3+46],RP0
; C ovl6_editor.c:48  doc_cache=0xFFFFFFFFUL;
    LDI16 RP0,74
    ADD16 RP0,RP3
    LDI16 RP1,0xFFFF
    STXI16 [RP0+0],RP1
    STXI16 [RP0+2],RP1
    LDI16 RP1,c_646F635F6361636865+0
    CALL __os_copy4
; C ovl6_editor.c:49  if(!r){doc_dirty=0;newfile=0;set_status("SAVED",0);}else set_status("SAVE ERROR",r);
    LDXI16 RP0,[RP3+46]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_84
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_646F635F6469727479+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+45],R0
    LDI16 RP0,str_7
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
L_86:
    JR L_85
L_84:
    LDI16 RP0,str_8
    PUSH16 RP0
    LDXI16 RP0,[RP3+46]
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
L_85:
L_83:
    JMP L_80
L_79:
; C ovl6_editor.c:51  else if(k==363 && doc_pos)--doc_pos;
    LDXI16 RP0,[RP3+48]
    LDI16 RP1,0x016B
    CMP16 RP0,RP1
    BNE L_89
; relaxed conditional jump
    LDI16 RP0,c_646F635F706F73
    LDI16 RP1,74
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
    JR L_90
L_89:
    LDI16 RP0,0
L_90:
    OR R0,R1
    BEQ L_87
; relaxed conditional jump
    LDI16 RP0,c_646F635F706F73
    PUSH16 RP0
    LDI16 RP1,78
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
    JMP L_88
L_87:
; C ovl6_editor.c:52  else if(k==372 && doc_pos<doc_size)++doc_pos;
    LDXI16 RP0,[RP3+48]
    LDI16 RP1,0x0174
    CMP16 RP0,RP1
    BNE L_93
; relaxed conditional jump
    LDI16 RP0,c_646F635F706F73
    LDI16 RP1,78
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_646F635F73697A65
    LDI16 RP1,82
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_95
    BNE L_96
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_95
    BNE L_96
    JR L_97
L_95:
    LDI16 RP0,1
    JR L_98
L_96:
    LDI16 RP0,0
    JR L_98
L_97:
    LDI16 RP0,0
L_98:
    POP16 RP3
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_94
L_93:
    LDI16 RP0,0
L_94:
    OR R0,R1
    BEQ L_91
; relaxed conditional jump
    LDI16 RP0,c_646F635F706F73
    PUSH16 RP0
    LDI16 RP1,86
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
    JMP L_92
L_91:
; C ovl6_editor.c:53  else if(k==364)doc_pos=line_start(doc_pos);
    LDXI16 RP0,[RP3+48]
    LDI16 RP1,0x016C
    CMP16 RP0,RP1
    BNE L_99
; relaxed conditional jump
    LDI16 RP0,86
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_646F635F706F73
    LDI16 RP1,90
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_6C696E655F7374617274
    ADJSP +6
    LDI16 RP0,86
    ADD16 RP0,RP3
    LDI16 RP1,c_646F635F706F73+0
    CALL __os_copy4
    JMP L_100
L_99:
; C ovl6_editor.c:54  else if(k==361)doc_pos=next_line(line_start(doc_pos));
    LDXI16 RP0,[RP3+48]
    LDI16 RP1,0x0169
    CMP16 RP0,RP1
    BNE L_101
; relaxed conditional jump
    LDI16 RP0,86
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,90
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_646F635F706F73
    LDI16 RP1,94
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_6C696E655F7374617274
    ADJSP +6
    LDI16 RP0,90
    ADD16 RP0,RP3
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_6E6578745F6C696E65
    ADJSP +6
    LDI16 RP0,86
    ADD16 RP0,RP3
    LDI16 RP1,c_646F635F706F73+0
    CALL __os_copy4
    JMP L_102
L_101:
; C ovl6_editor.c:55  else if(k==373)doc_pos=prev_line(line_start(doc_pos));
    LDXI16 RP0,[RP3+48]
    LDI16 RP1,0x0175
    CMP16 RP0,RP1
    BNE L_103
; relaxed conditional jump
    LDI16 RP0,86
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,90
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_646F635F706F73
    LDI16 RP1,94
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_6C696E655F7374617274
    ADJSP +6
    LDI16 RP0,90
    ADD16 RP0,RP3
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_707265765F6C696E65
    ADJSP +6
    LDI16 RP0,86
    ADD16 RP0,RP3
    LDI16 RP1,c_646F635F706F73+0
    CALL __os_copy4
    JMP L_104
L_103:
; C ovl6_editor.c:56  else if(k==370)doc_pos=next_line(line_start(doc_pos));
    LDXI16 RP0,[RP3+48]
    LDI16 RP1,0x0172
    CMP16 RP0,RP1
    BNE L_105
; relaxed conditional jump
    LDI16 RP0,86
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,90
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_646F635F706F73
    LDI16 RP1,94
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_6C696E655F7374617274
    ADJSP +6
    LDI16 RP0,90
    ADD16 RP0,RP3
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_6E6578745F6C696E65
    ADJSP +6
    LDI16 RP0,86
    ADD16 RP0,RP3
    LDI16 RP1,c_646F635F706F73+0
    CALL __os_copy4
    JMP L_106
L_105:
; C ovl6_editor.c:57  else if(k==368+1)r=change(0,0);
    LDXI16 RP0,[RP3+48]
    LDI16 RP1,0x0171
    CMP16 RP0,RP1
    BNE L_107
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL fn_change_110
    ADJSP +4
    STXI16 [RP3+46],RP0
    JMP L_108
L_107:
; C ovl6_editor.c:58  else if(k==102&&doc_pos){--doc_pos;r=change(0,0);}
    LDXI16 RP0,[RP3+48]
    LDI16 RP1,0x0066
    CMP16 RP0,RP1
    BNE L_111
; relaxed conditional jump
    LDI16 RP0,c_646F635F706F73
    LDI16 RP1,86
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
    JR L_112
L_111:
    LDI16 RP0,0
L_112:
    OR R0,R1
    BEQ L_109
; relaxed conditional jump
    LDI16 RP0,c_646F635F706F73
    PUSH16 RP0
    LDI16 RP1,90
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
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL fn_change_110
    ADJSP +4
    STXI16 [RP3+46],RP0
L_113:
    JMP L_110
L_109:
; C ovl6_editor.c:59  else if(k==90)r=change(1,10);
    LDXI16 RP0,[RP3+48]
    LDI16 RP1,0x005A
    CMP16 RP0,RP1
    BNE L_114
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    CALL fn_change_110
    ADJSP +4
    STXI16 [RP3+46],RP0
    JR L_115
L_114:
; C ovl6_editor.c:60  else if(k==13)r=change(1,9);
    LDXI16 RP0,[RP3+48]
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    BNE L_116
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0009
    LDI R1,0
    PUSH16 RP0
    CALL fn_change_110
    ADJSP +4
    STXI16 [RP3+46],RP0
    JR L_117
L_116:
; C ovl6_editor.c:61  else{c=key_char(k);if(c)r=change(1,c);}
    LDXI16 RP0,[RP3+48]
    PUSH16 RP0
    CALL c_6B65795F63686172
    ADJSP +2
    LDI R1,0
    STXI [RP3+44],R0
    LDXI R0,[RP3+44]
    LDI R1,0
    OR R0,R1
    BEQ L_119
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+44]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_change_110
    ADJSP +4
    STXI16 [RP3+46],RP0
L_119:
L_118:
L_117:
L_115:
L_110:
L_108:
L_106:
L_104:
L_102:
L_100:
L_92:
L_88:
L_80:
L_71:
; C ovl6_editor.c:62  if(r)set_status("EDIT ERROR",r);
    LDXI16 RP0,[RP3+46]
    OR R0,R1
    BEQ L_121
; relaxed conditional jump
    LDI16 RP0,str_9
    PUSH16 RP0
    LDXI16 RP0,[RP3+46]
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
L_121:
; C ovl6_editor.c:63  if(viewer_result){set_status("READ ERROR",viewer_result);break;}
    LD16 RP0,[c_7669657765725F726573756C74]
    OR R0,R1
    BEQ L_123
; relaxed conditional jump
    LDI16 RP0,str_10
    PUSH16 RP0
    LD16 RP0,[c_7669657765725F726573756C74]
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
    JR L_47
L_125:
L_123:
L_48:
L_46:
; C ovl6_editor.c:38  while(1){
    JMP L_45
L_47:
L_44:
; C ovl6_editor.c:65  refresh(0);refresh(1);
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_72656672657368
    ADJSP +2
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_72656672657368
    ADJSP +2
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,98
    ADD16 RP3,RP1
    RET

fn_change_110:
; C ovl6_editor.c:10  static uint16_t change(uint8_t insert,uint8_t c){
    LDI16 RP1,18
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+1],R0
L_127:
L_129:
L_130:
L_131:
L_132:
; C ovl6_editor.c:11  uint16_t i,p,n,r;doc_cache=0xFFFFFFFFUL;p=(uint16_t)doc_pos;
    LDI16 RP0,10
    ADD16 RP0,RP3
    LDI16 RP1,0xFFFF
    STXI16 [RP0+0],RP1
    STXI16 [RP0+2],RP1
    LDI16 RP1,c_646F635F6361636865+0
    CALL __os_copy4
    LDI16 RP0,c_646F635F706F73
    LDI16 RP1,10
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+4],RP0
; C ovl6_editor.c:12  if(insert){
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_133
; C ovl6_editor.c:13  if(doc_size>=4096)return ERR_LIMIT;
    LDI16 RP0,c_646F635F73697A65
    LDI16 RP1,10
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x1000
    MOV16 RP2,RP0
    LDI16 RP0,14
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_138
    BNE L_139
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_138
    BNE L_139
    JR L_140
L_138:
    LDI16 RP0,0
    JR L_141
L_139:
    LDI16 RP0,1
    JR L_141
L_140:
    LDI16 RP0,1
L_141:
    POP16 RP3
    OR R0,R1
    BEQ L_136
; relaxed conditional jump
    LDI16 RP0,0x7209
    JMP L_126
L_136:
; C ovl6_editor.c:14  i=(uint16_t)doc_size;
    LDI16 RP0,c_646F635F73697A65
    LDI16 RP1,10
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+2],RP0
L_143:
; C ovl6_editor.c:15  while(i>p){n=i-p;if(n>512)n=512;i-=n;r=ahn8_bank_read(25,i,transfer,n);if(r)return r;r=ahn8_bank_write(25,i+1,transfer,n
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+4]
    CMP16 RP0,RP1
    BHI +3
    JMP L_145
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+4]
    SUB16 RP0,RP1
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BLS L_147
; relaxed conditional jump
    LDI16 RP0,0x0200
    STXI16 [RP3+6],RP0
L_147:
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+6]
    SUB16 RP0,RP1
    STXI16 [RP3+2],RP0
    LDI16 RP0,0x0019
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,c_7472616E73666572
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F72656164
    ADJSP +8
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_149
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_126
L_149:
    LDI16 RP0,0x0019
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,c_7472616E73666572
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F7772697465
    ADJSP +8
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_151
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_126
L_151:
L_146:
L_144:
    JMP L_143
L_145:
L_142:
; C ovl6_editor.c:16  r=ahn8_bank_write(25,p,&c,1);if(r)return r;++doc_size;++doc_pos;
    LDI16 RP0,0x0019
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,1
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F7772697465
    ADJSP +8
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_153
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_126
L_153:
    LDI16 RP0,c_646F635F73697A65
    PUSH16 RP0
    LDI16 RP1,10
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
    LDI16 RP0,c_646F635F706F73
    PUSH16 RP0
    LDI16 RP1,10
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
L_135:
    JMP L_134
L_133:
; C ovl6_editor.c:18  if(doc_pos>=doc_size)return 0;
    LDI16 RP0,c_646F635F706F73
    LDI16 RP1,10
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_646F635F73697A65
    LDI16 RP1,14
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_158
    BNE L_159
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_158
    BNE L_159
    JR L_160
L_158:
    LDI16 RP0,0
    JR L_161
L_159:
    LDI16 RP0,1
    JR L_161
L_160:
    LDI16 RP0,1
L_161:
    POP16 RP3
    OR R0,R1
    BEQ L_156
; relaxed conditional jump
    LDI16 RP0,0x0000
    JMP L_126
L_156:
; C ovl6_editor.c:19  for(i=p+1;i<(uint16_t)doc_size;i+=n){n=(uint16_t)doc_size-i;if(n>512)n=512;r=ahn8_bank_read(25,i,transfer,n);if(r)return
    LDXI16 RP0,[RP3+4]
    INC16 RP0
    STXI16 [RP3+2],RP0
L_163:
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,c_646F635F73697A65
    LDI16 RP1,10
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLO +3
    JMP L_165
    LDI16 RP0,c_646F635F73697A65
    LDI16 RP1,14
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDX16 RP0,[RP0]
    LDXI16 RP1,[RP3+2]
    SUB16 RP0,RP1
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BLS L_167
; relaxed conditional jump
    LDI16 RP0,0x0200
    STXI16 [RP3+6],RP0
L_167:
    LDI16 RP0,0x0019
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,c_7472616E73666572
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F72656164
    ADJSP +8
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_169
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_126
L_169:
    LDI16 RP0,0x0019
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    DEC16 RP0
    PUSH16 RP0
    LDI16 RP0,c_7472616E73666572
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F7772697465
    ADJSP +8
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_171
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JR L_126
L_171:
L_166:
L_164:
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    STXI16 [RP3+2],RP0
    JMP L_163
L_165:
L_162:
; C ovl6_editor.c:20  --doc_size;
    LDI16 RP0,c_646F635F73697A65
    PUSH16 RP0
    LDI16 RP1,10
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
L_155:
L_134:
; C ovl6_editor.c:22  doc_dirty=1;return 0;
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_646F635F6469727479+0],R0
    LDI16 RP0,0x0000
    JR L_126
L_128:
    LDI16 RP0,0
L_126:
    LDI16 RP1,18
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
str_0:
    .byte 78,69,87,32,70,73,76,69,32,69,88,73,83,84,83,32
    .byte 47,32,69,82,82,79,82,0
str_1:
    .byte 69,68,73,84,79,82,32,82,69,70,85,83,69,68,0
str_2:
    .byte 69,68,73,84,79,82,32,82,69,70,85,83,69,68,0
str_3:
    .byte 70,50,32,83,65,86,69,32,70,52,32,69,88,73,84,32
    .byte 69,83,67,32,69,88,73,84,32,32,84,69,88,84,32,69
    .byte 68,73,84,79,82,32,32,32,0
str_4:
    .byte 77,79,68,73,70,73,69,68,0
str_5:
    .byte 32,83,65,86,69,68,32,32,0
str_6:
    .byte 68,73,83,67,65,82,68,32,85,78,83,65,86,69,68,32
    .byte 67,72,65,78,71,69,83,63,0
str_7:
    .byte 83,65,86,69,68,0
str_8:
    .byte 83,65,86,69,32,69,82,82,79,82,0
str_9:
    .byte 69,68,73,84,32,69,82,82,79,82,0
str_10:
    .byte 82,69,65,68,32,69,82,82,79,82,0
