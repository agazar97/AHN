; AHN-8 C relocatable module
.extern c_61686E385F746578745F7772697465
.extern c_646973706C61795F6E616D65
.extern c_6B65795F706F6C6C
.extern c_6B65795F77616974
.global c_7669657765725F6F70656E
.extern c_7365745F737461747573
.extern c_73637265656E5F636C656172
.extern c_7175657279
.extern c_646F635F6F70656E
.extern c_646F635F62797465
.extern c_6E6578745F6C696E65
.extern c_707265765F6C696E65
.extern c_6C696E655F7374617274
.extern c_72656E6465725F646F63
.extern c_7669657765725F726573756C74
.extern c_646F635F73697A65
.extern c_646F635F706F73
.extern c_766965775F746F70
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

c_7669657765725F6F70656E:
; C commander.h:67  void viewer_open(uint8_t *e);
    LDI16 RP1,84
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_2:
L_4:
L_5:
L_6:
L_7:
; C ovl5_viewer.c:22  uint32_t end,p,start;uint16_t k;uint8_t hex=0,n=0,i,pat[24];char title[13];
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+16],R0
L_8:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+17],R0
L_9:
L_10:
L_11:
L_12:
; C ovl5_viewer.c:23  display_name(e,title);viewer_result=doc_open(e,0);if(viewer_result){set_status("VIEW ERROR",viewer_result);return;}
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,43
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_646973706C61795F6E616D65
    ADJSP +4
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_646F635F6F70656E
    ADJSP +4
    ST16 [c_7669657765725F726573756C74+0],RP0
    LD16 RP0,[c_7669657765725F726573756C74]
    OR R0,R1
    BEQ L_13
; relaxed conditional jump
    LDI16 RP0,str_2
    PUSH16 RP0
    LD16 RP0,[c_7669657765725F726573756C74]
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
    LDI16 RP0,0
    JMP L_1
L_15:
L_13:
; C ovl5_viewer.c:24  screen_clear();ahn8_text_write(0,0,1,title);
    CALL c_73637265656E5F636C656172
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,43
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
L_17:
; C ovl5_viewer.c:25  while(1){
    LDI16 RP0,0x0001
    OR R0,R1
    BNE +3
    JMP L_19
; C ovl5_viewer.c:26  end=render_doc(hex);
    LDI16 RP0,56
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+16]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_72656E6465725F646F63
    ADJSP +4
    LDI16 RP0,56
    ADD16 RP0,RP3
    LDI16 RP1,2
    ADD16 RP1,RP3
    CALL __os_copy4
; C ovl5_viewer.c:27  ahn8_text_write(0,29,1,"F2 TEXT/HEX F7 FIND F3 NEXT ESC CLOSE   ");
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
; C ovl5_viewer.c:28  k=key_wait();if(k==118||k==9)return;
    CALL c_6B65795F77616974
    STXI16 [RP3+14],RP0
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0076
    CMP16 RP0,RP1
    BEQ L_23
; relaxed conditional jump
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0009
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
    LDI16 RP0,1
L_24:
    OR R0,R1
    BEQ L_21
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_21:
; C ovl5_viewer.c:29  if(viewer_result){set_status("READ ERROR",viewer_result);return;}
    LD16 RP0,[c_7669657765725F726573756C74]
    OR R0,R1
    BEQ L_25
; relaxed conditional jump
    LDI16 RP0,str_4
    PUSH16 RP0
    LD16 RP0,[c_7669657765725F726573756C74]
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
    LDI16 RP0,0
    JMP L_1
L_27:
L_25:
; C ovl5_viewer.c:30  if(k==6){hex=1-hex;n=0;}
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    BNE L_28
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDXI R2,[RP3+16]
    LDI R3,0
    SUB16 RP0,RP1
    LDI R1,0
    STXI [RP3+16],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+17],R0
L_30:
    JMP L_29
L_28:
; C ovl5_viewer.c:31  else if(k==370){if(hex){if(view_top+8<doc_size)view_top+=8;}else if(next_line(view_top)<doc_size)view_top=next_line(view
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0172
    CMP16 RP0,RP1
    BEQ +3
    JMP L_31
    LDXI R0,[RP3+16]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_34
    LDI16 RP0,c_766965775F746F70
    LDI16 RP1,56
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP2,8
    LDXI16 RP1,[RP0+0]
    ADD16 RP1,RP2
    STXI16 [RP0+0],RP1
    LDI16 RP2,0
    LDXI16 RP1,[RP0+2]
    ADC16 RP1,RP2
    STXI16 [RP0+2],RP1
    PUSH16 RP0
    LDI16 RP0,c_646F635F73697A65
    LDI16 RP1,60
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_39
    BNE L_40
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_39
    BNE L_40
    JR L_41
L_39:
    LDI16 RP0,1
    JR L_42
L_40:
    LDI16 RP0,0
    JR L_42
L_41:
    LDI16 RP0,0
L_42:
    POP16 RP3
    OR R0,R1
    BEQ L_37
; relaxed conditional jump
    LDI16 RP0,c_766965775F746F70
    LDI16 RP1,64
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP2,8
    LDXI16 RP1,[RP0+0]
    ADD16 RP1,RP2
    STXI16 [RP0+0],RP1
    LDI16 RP2,0
    LDXI16 RP1,[RP0+2]
    ADC16 RP1,RP2
    STXI16 [RP0+2],RP1
    LDI16 RP1,c_766965775F746F70+0
    CALL __os_copy4
L_37:
L_36:
    JMP L_35
L_34:
    LDI16 RP0,56
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_766965775F746F70
    LDI16 RP1,60
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_6E6578745F6C696E65
    ADJSP +6
    LDI16 RP0,56
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_646F635F73697A65
    LDI16 RP1,64
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_45
    BNE L_46
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_45
    BNE L_46
    JR L_47
L_45:
    LDI16 RP0,1
    JR L_48
L_46:
    LDI16 RP0,0
    JR L_48
L_47:
    LDI16 RP0,0
L_48:
    POP16 RP3
    OR R0,R1
    BEQ L_43
; relaxed conditional jump
    LDI16 RP0,68
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_766965775F746F70
    LDI16 RP1,72
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_6E6578745F6C696E65
    ADJSP +6
    LDI16 RP0,68
    ADD16 RP0,RP3
    LDI16 RP1,c_766965775F746F70+0
    CALL __os_copy4
L_43:
L_35:
L_33:
    JMP L_32
L_31:
; C ovl5_viewer.c:32  else if(k==373){if(hex)view_top=view_top>=8?view_top-8:0;else view_top=prev_line(view_top);}
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0175
    CMP16 RP0,RP1
    BEQ +3
    JMP L_49
    LDXI R0,[RP3+16]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_52
    LDI16 RP0,c_766965775F746F70
    LDI16 RP1,56
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0008
    MOV16 RP2,RP0
    LDI16 RP0,60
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
    BLO L_56
    BNE L_57
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_56
    BNE L_57
    JR L_58
L_56:
    LDI16 RP0,0
    JR L_59
L_57:
    LDI16 RP0,1
    JR L_59
L_58:
    LDI16 RP0,1
L_59:
    POP16 RP3
    OR R0,R1
    BEQ L_54
; relaxed conditional jump
    LDI16 RP0,c_766965775F746F70
    LDI16 RP1,64
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP2,8
    LDXI16 RP1,[RP0+0]
    SUB16 RP1,RP2
    STXI16 [RP0+0],RP1
    LDI16 RP2,0
    LDXI16 RP1,[RP0+2]
    SBC16 RP1,RP2
    STXI16 [RP0+2],RP1
    JR L_55
L_54:
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,68
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
L_55:
    LDI16 RP1,c_766965775F746F70+0
    CALL __os_copy4
    JR L_53
L_52:
    LDI16 RP0,56
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_766965775F746F70
    LDI16 RP1,60
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_707265765F6C696E65
    ADJSP +6
    LDI16 RP0,56
    ADD16 RP0,RP3
    LDI16 RP1,c_766965775F746F70+0
    CALL __os_copy4
L_53:
L_51:
    JMP L_50
L_49:
; C ovl5_viewer.c:33  else if(k==378){if(end<doc_size)view_top=end;}
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x017A
    CMP16 RP0,RP1
    BNE L_60
; relaxed conditional jump
    LDI16 RP0,2
    ADD16 RP0,RP3
    LDI16 RP1,56
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_646F635F73697A65
    LDI16 RP1,60
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_65
    BNE L_66
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_65
    BNE L_66
    JR L_67
L_65:
    LDI16 RP0,1
    JR L_68
L_66:
    LDI16 RP0,0
    JR L_68
L_67:
    LDI16 RP0,0
L_68:
    POP16 RP3
    OR R0,R1
    BEQ L_63
; relaxed conditional jump
    LDI16 RP0,2
    ADD16 RP0,RP3
    LDI16 RP1,64
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP1,c_766965775F746F70+0
    CALL __os_copy4
L_63:
L_62:
    JMP L_61
L_60:
; C ovl5_viewer.c:34  else if(k==381){for(i=0;i<24;++i){if(hex)view_top=view_top>=8?view_top-8:0;else view_top=prev_line(view_top);}}
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x017D
    CMP16 RP0,RP1
    BEQ +3
    JMP L_69
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+18],R0
L_73:
    LDXI R0,[RP3+18]
    LDI R1,0
    LDI16 RP1,0x0018
    CMP16 RP0,RP1
    BLT +3
    JMP L_75
    LDXI R0,[RP3+16]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_77
    LDI16 RP0,c_766965775F746F70
    LDI16 RP1,56
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0008
    MOV16 RP2,RP0
    LDI16 RP0,60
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
    BLO L_81
    BNE L_82
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_81
    BNE L_82
    JR L_83
L_81:
    LDI16 RP0,0
    JR L_84
L_82:
    LDI16 RP0,1
    JR L_84
L_83:
    LDI16 RP0,1
L_84:
    POP16 RP3
    OR R0,R1
    BEQ L_79
; relaxed conditional jump
    LDI16 RP0,c_766965775F746F70
    LDI16 RP1,64
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP2,8
    LDXI16 RP1,[RP0+0]
    SUB16 RP1,RP2
    STXI16 [RP0+0],RP1
    LDI16 RP2,0
    LDXI16 RP1,[RP0+2]
    SBC16 RP1,RP2
    STXI16 [RP0+2],RP1
    JR L_80
L_79:
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,68
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
L_80:
    LDI16 RP1,c_766965775F746F70+0
    CALL __os_copy4
    JR L_78
L_77:
    LDI16 RP0,56
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_766965775F746F70
    LDI16 RP1,60
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_707265765F6C696E65
    ADJSP +6
    LDI16 RP0,56
    ADD16 RP0,RP3
    LDI16 RP1,c_766965775F746F70+0
    CALL __os_copy4
L_78:
L_76:
L_74:
    LDXI R0,[RP3+18]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+18],R0
    JMP L_73
L_75:
L_72:
L_71:
    JMP L_70
L_69:
; C ovl5_viewer.c:35  else if(k==364)view_top=0;
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x016C
    CMP16 RP0,RP1
    BNE L_85
; relaxed conditional jump
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,56
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    LDI16 RP1,c_766965775F746F70+0
    CALL __os_copy4
    JMP L_86
L_85:
; C ovl5_viewer.c:36  else if(k==361&&doc_size){view_top=hex?(doc_size-1)&0xFFFFFFF8UL:line_start(doc_size-1);}
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0169
    CMP16 RP0,RP1
    BNE L_89
; relaxed conditional jump
    LDI16 RP0,c_646F635F73697A65
    LDI16 RP1,56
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
    BNE +3
    JMP L_87
    LDXI R0,[RP3+16]
    LDI R1,0
    OR R0,R1
    BEQ L_92
; relaxed conditional jump
    LDI16 RP0,c_646F635F73697A65
    LDI16 RP1,60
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
    LDXI R4,[RP0+0]
    ANDI R4,248
    STXI [RP0+0],R4
    JR L_93
L_92:
    LDI16 RP0,64
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_646F635F73697A65
    LDI16 RP1,68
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
    LDI16 RP0,64
    ADD16 RP0,RP3
L_93:
    LDI16 RP1,c_766965775F746F70+0
    CALL __os_copy4
L_91:
    JMP L_88
L_87:
; C ovl5_viewer.c:37  else if(k==131||k==4){
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0083
    CMP16 RP0,RP1
    BEQ L_96
; relaxed conditional jump
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_97
L_96:
    LDI16 RP0,1
L_97:
    OR R0,R1
    BNE +3
    JMP L_94
; C ovl5_viewer.c:38  if(k==131)n=pattern(pat,hex);if(!n)continue;
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0083
    CMP16 RP0,RP1
    BNE L_99
; relaxed conditional jump
    LDI16 RP0,19
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+16]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_pattern_111
    ADJSP +4
    LDI R1,0
    STXI [RP3+17],R0
L_99:
    LDXI R0,[RP3+17]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_101
; relaxed conditional jump
    JMP L_18
L_101:
; C ovl5_viewer.c:39  start=k==131?view_top:doc_pos+1;i=0;
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0083
    CMP16 RP0,RP1
    BNE L_103
; relaxed conditional jump
    LDI16 RP0,c_766965775F746F70
    LDI16 RP1,60
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    JR L_104
L_103:
    LDI16 RP0,c_646F635F706F73
    LDI16 RP1,64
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
L_104:
    LDI16 RP1,10
    ADD16 RP1,RP3
    CALL __os_copy4
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+18],R0
; C ovl5_viewer.c:40  set_status("SEARCHING - ESC CANCEL",0);
    LDI16 RP0,str_5
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
; C ovl5_viewer.c:41  for(p=start;p+n<=doc_size;++p){
    LDI16 RP0,10
    ADD16 RP0,RP3
    LDI16 RP1,60
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP1,6
    ADD16 RP1,RP3
    CALL __os_copy4
L_106:
    LDI16 RP0,6
    ADD16 RP0,RP3
    LDI16 RP1,60
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+17]
    LDI R1,0
    MOV16 RP2,RP0
    LDI16 RP0,64
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    STXI16 [RP0+2],RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    ADD16 RP2,RP3
    STXI16 [RP0+0],RP2
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    ADC16 RP2,RP3
    STXI16 [RP0+2],RP2
    POP16 RP3
    PUSH16 RP0
    LDI16 RP0,c_646F635F73697A65
    LDI16 RP1,68
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_109
    BNE L_110
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_109
    BNE L_110
    JR L_111
L_109:
    LDI16 RP0,1
    JR L_112
L_110:
    LDI16 RP0,0
    JR L_112
L_111:
    LDI16 RP0,1
L_112:
    POP16 RP3
    OR R0,R1
    BNE +3
    JMP L_108
; C ovl5_viewer.c:42  if(!(p&511)&&key_poll()==118)break;
    LDI16 RP0,6
    ADD16 RP0,RP3
    LDI16 RP1,72
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI R4,[RP0+1]
    ANDI R4,1
    STXI [RP0+1],R4
    LDI R4,0
    STXI [RP0+2],R4
    LDI R4,0
    STXI [RP0+3],R4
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
    BEQ L_116
; relaxed conditional jump
    CALL c_6B65795F706F6C6C
    LDI16 RP1,0x0076
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_117
L_116:
    LDI16 RP0,0
L_117:
    OR R0,R1
    BEQ L_114
; relaxed conditional jump
    JMP L_108
L_114:
; C ovl5_viewer.c:43  for(i=0;i<n;++i)if(doc_byte(p+i)!=pat[i])break;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+18],R0
L_119:
    LDXI R0,[RP3+18]
    LDI R1,0
    LDXI R2,[RP3+17]
    LDI R3,0
    CMP16 RP0,RP1
    BLT +3
    JMP L_121
    LDI16 RP0,6
    ADD16 RP0,RP3
    LDI16 RP1,72
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+18]
    LDI R1,0
    MOV16 RP2,RP0
    LDI16 RP0,76
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    STXI16 [RP0+2],RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    ADD16 RP2,RP3
    STXI16 [RP0+0],RP2
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    ADC16 RP2,RP3
    STXI16 [RP0+2],RP2
    POP16 RP3
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_646F635F62797465
    ADJSP +4
    PUSH16 RP0
    LDI16 RP0,19
    ADD16 RP0,RP3
    LDXI R2,[RP3+18]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BEQ L_122
; relaxed conditional jump
    JR L_121
L_122:
L_120:
    LDXI R0,[RP3+18]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+18],R0
    JMP L_119
L_121:
L_118:
; C ovl5_viewer.c:44  if(i==n){doc_pos=p;view_top=hex?p:line_start(p);break;}
    LDXI R0,[RP3+18]
    LDI R1,0
    LDXI R2,[RP3+17]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_124
; relaxed conditional jump
    LDI16 RP0,6
    ADD16 RP0,RP3
    LDI16 RP1,72
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP1,c_646F635F706F73+0
    CALL __os_copy4
    LDXI R0,[RP3+16]
    LDI R1,0
    OR R0,R1
    BEQ L_127
; relaxed conditional jump
    LDI16 RP0,6
    ADD16 RP0,RP3
    LDI16 RP1,72
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    JR L_128
L_127:
    LDI16 RP0,76
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,6
    ADD16 RP0,RP3
    LDI16 RP1,80
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_6C696E655F7374617274
    ADJSP +6
    LDI16 RP0,76
    ADD16 RP0,RP3
L_128:
    LDI16 RP1,c_766965775F746F70+0
    CALL __os_copy4
    JR L_108
L_126:
L_124:
; C ovl5_viewer.c:45  if(viewer_result)break;
    LD16 RP0,[c_7669657765725F726573756C74]
    OR R0,R1
    BEQ L_129
; relaxed conditional jump
    JR L_108
L_129:
L_113:
L_107:
; C ovl5_viewer.c:41  for(p=start;p+n<=doc_size;++p){
    LDI16 RP0,6
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP1,72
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
    JMP L_106
L_108:
L_105:
; C ovl5_viewer.c:47  set_status(p+n<=doc_size&&i==n?"MATCH FOUND":"NOT FOUND / CANCELLED",0);
    LDI16 RP0,6
    ADD16 RP0,RP3
    LDI16 RP1,60
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+17]
    LDI R1,0
    MOV16 RP2,RP0
    LDI16 RP0,64
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    STXI16 [RP0+2],RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    ADD16 RP2,RP3
    STXI16 [RP0+0],RP2
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    ADC16 RP2,RP3
    STXI16 [RP0+2],RP2
    POP16 RP3
    PUSH16 RP0
    LDI16 RP0,c_646F635F73697A65
    LDI16 RP1,68
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_135
    BNE L_136
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_135
    BNE L_136
    JR L_137
L_135:
    LDI16 RP0,1
    JR L_138
L_136:
    LDI16 RP0,0
    JR L_138
L_137:
    LDI16 RP0,1
L_138:
    POP16 RP3
    OR R0,R1
    BEQ L_133
; relaxed conditional jump
    LDXI R0,[RP3+18]
    LDI R1,0
    LDXI R2,[RP3+17]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_134
L_133:
    LDI16 RP0,0
L_134:
    OR R0,R1
    BEQ L_131
; relaxed conditional jump
    LDI16 RP0,str_6
    JR L_132
L_131:
    LDI16 RP0,str_7
L_132:
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
L_98:
L_94:
L_88:
L_86:
L_70:
L_61:
L_50:
L_32:
L_29:
L_20:
L_18:
; C ovl5_viewer.c:25  while(1){
    JMP L_17
L_19:
L_16:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,84
    ADD16 RP3,RP1
    RET

fn_hexval_110:
; C ovl5_viewer.c:11  static uint8_t hexval(uint8_t c){if(c>='0'&&c<='9')return c-48;if(c>='a'&&c<='f')return c-87;if(c>='A'&&c<='F')return c-
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_140:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0030
    CMP16 RP0,RP1
    BLT L_144
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0039
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_145
L_144:
    LDI16 RP0,0
L_145:
    OR R0,R1
    BEQ L_142
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0030
    SUB16 RP0,RP1
    LDI R1,0
    JMP L_139
L_142:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0061
    CMP16 RP0,RP1
    BLT L_148
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0066
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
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
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0057
    SUB16 RP0,RP1
    LDI R1,0
    JR L_139
L_146:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0041
    CMP16 RP0,RP1
    BLT L_152
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0046
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_153
L_152:
    LDI16 RP0,0
L_153:
    OR R0,R1
    BEQ L_150
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0037
    SUB16 RP0,RP1
    LDI R1,0
    JR L_139
L_150:
    LDI16 RP0,0x00FF
    LDI R1,0
    JR L_139
L_141:
    LDI16 RP0,0
L_139:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_pattern_111:
; C ovl5_viewer.c:12  static uint8_t pattern(uint8_t *pat,uint8_t hex){
    LDI16 RP1,32
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI [RP3+2],R0
L_155:
L_157:
L_158:
; C ovl5_viewer.c:13  char s[25];uint8_t i,n=0,a,b;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+29],R0
L_159:
L_160:
L_161:
; C ovl5_viewer.c:14  if(!query(s,24,hex?"HEX BYTES (E.G. 4142)":"SEARCH TEXT"))return 0;
    LDI16 RP0,3
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0018
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    BEQ L_164
; relaxed conditional jump
    LDI16 RP0,str_0
    JR L_165
L_164:
    LDI16 RP0,str_1
L_165:
    PUSH16 RP0
    CALL c_7175657279
    ADJSP +6
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_162
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_154
L_162:
; C ovl5_viewer.c:15  for(i=0;s[i];++i){
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+28],R0
L_167:
    LDI16 RP0,3
    ADD16 RP0,RP3
    LDXI R2,[RP3+28]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_169
; C ovl5_viewer.c:16  if(!hex)pat[n++]=s[i];
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_171
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI R0,[RP3+29]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+29],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,3
    ADD16 RP0,RP3
    LDXI R2,[RP3+28]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    JMP L_172
L_171:
; C ovl5_viewer.c:17  else{if(s[i]==32)continue;a=hexval(s[i]);if(!s[i+1])return 0;b=hexval(s[++i]);if(a>15||b>15)return 0;pat[n++]=(a<<4)|b;}
    LDI16 RP0,3
    ADD16 RP0,RP3
    LDXI R2,[RP3+28]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BNE L_174
; relaxed conditional jump
    JMP L_168
L_174:
    LDI16 RP0,3
    ADD16 RP0,RP3
    LDXI R2,[RP3+28]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_hexval_110
    ADJSP +2
    LDI R1,0
    STXI [RP3+30],R0
    LDI16 RP0,3
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+28]
    LDI R1,0
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_176
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_154
L_176:
    LDI16 RP0,3
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+28]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+28],R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_hexval_110
    ADJSP +2
    LDI R1,0
    STXI [RP3+31],R0
    LDXI R0,[RP3+30]
    LDI R1,0
    LDI16 RP1,0x000F
    CMP16 RP0,RP1
    BGT L_180
; relaxed conditional jump
    LDXI R0,[RP3+31]
    LDI R1,0
    LDI16 RP1,0x000F
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_181
L_180:
    LDI16 RP0,1
L_181:
    OR R0,R1
    BEQ L_178
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JR L_154
L_178:
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI R0,[RP3+29]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+29],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+30]
    LDI R1,0
    LDI R2,4
L_182:
    SHL R0
    RCL R1
    DEC R2
    BNE L_182
    LDXI R2,[RP3+31]
    LDI R3,0
    OR R0,R2
    OR R1,R3
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_173:
L_172:
L_170:
L_168:
; C ovl5_viewer.c:15  for(i=0;s[i];++i){
    LDXI R0,[RP3+28]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+28],R0
    JMP L_167
L_169:
L_166:
; C ovl5_viewer.c:19  return n;
    LDXI R0,[RP3+29]
    LDI R1,0
    LDI R1,0
    JR L_154
L_156:
    LDI16 RP0,0
L_154:
    LDI16 RP1,32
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
    .byte 72,69,88,32,66,89,84,69,83,32,40,69,46,71,46,32
    .byte 52,49,52,50,41,0
str_1:
    .byte 83,69,65,82,67,72,32,84,69,88,84,0
str_2:
    .byte 86,73,69,87,32,69,82,82,79,82,0
str_3:
    .byte 70,50,32,84,69,88,84,47,72,69,88,32,70,55,32,70
    .byte 73,78,68,32,70,51,32,78,69,88,84,32,69,83,67,32
    .byte 67,76,79,83,69,32,32,32,0
str_4:
    .byte 82,69,65,68,32,69,82,82,79,82,0
str_5:
    .byte 83,69,65,82,67,72,73,78,71,32,45,32,69,83,67,32
    .byte 67,65,78,67,69,76,0
str_6:
    .byte 77,65,84,67,72,32,70,79,85,78,68,0
str_7:
    .byte 78,79,84,32,70,79,85,78,68,32,47,32,67,65,78,67
    .byte 69,76,76,69,68,0
