; AHN-8 C relocatable module
.extern c_656E7472795F636C7573746572
.extern c_6469725F637265617465
.extern c_72656E616D655F656E747279
.extern c_64656C6574655F656E747279
.extern c_636F70795F66696C65
.extern c_63616368655F72656164
.extern c_63757272656E74
.extern c_72656672657368
.extern c_6B65795F706F6C6C
.global c_6F7065726174696F6E
.extern c_7365745F737461747573
.extern c_61736B6E616D65
.extern c_636F6E6669726D
.extern c_77726974655F6C6F636B6564
.extern c_636F756E7473
.extern c_637572736F72
.extern c_6D61726B6564
.extern c_6C696D69746564
.extern c_616374697665
.extern c_73656C6563746564
.extern c_7061746873
.extern c_636F6D6D616E6465725F6F7065726174696F6E5F726573756C74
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

c_6F7065726174696F6E:
; C commander.h:66  void operation(uint8_t op);
    LDI16 RP1,33
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_2:
L_4:
; C ovl8_operations.c:5  uint8_t raw[11],p=active,batch,other=1-active;uint16_t i,r=0,done=0;uint32_t c;
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    STXI [RP3+12],R0
L_5:
L_6:
    LDI16 RP0,0x0001
    LD R2,[c_616374697665]
    LDI R3,0
    SUB16 RP0,RP1
    LDI R1,0
    STXI [RP3+14],R0
L_7:
L_8:
    LDI16 RP0,0x0000
    STXI16 [RP3+17],RP0
L_9:
    LDI16 RP0,0x0000
    STXI16 [RP3+19],RP0
L_10:
L_11:
; C ovl8_operations.c:6  commander_operation_result=0;set_status("",0);
    LDI16 RP0,0x0000
    ST16 [c_636F6D6D616E6465725F6F7065726174696F6E5F726573756C74+0],RP0
    LDI16 RP0,str_0
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
; C ovl8_operations.c:7  if(write_locked){set_status("WRITE LOCKED - RESTART/INSPECT DISK",ERR_PROTECT);return;}
    LD R0,[c_77726974655F6C6F636B6564]
    LDI R1,0
    OR R0,R1
    BEQ L_12
; relaxed conditional jump
    LDI16 RP0,str_1
    PUSH16 RP0
    LDI16 RP0,0x7206
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
    LDI16 RP0,0
    JMP L_1
L_14:
L_12:
; C ovl8_operations.c:8  if(limited[p] && marked[p]){set_status("TRUNCATED LIST: BATCH DISABLED",ERR_LIMIT);return;}
    LDI16 RP0,c_6C696D69746564
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_17
; relaxed conditional jump
    LDI16 RP0,c_6D61726B6564
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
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
    LDI16 RP0,str_2
    PUSH16 RP0
    LDI16 RP0,0x7209
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
    LDI16 RP0,0
    JMP L_1
L_19:
L_15:
; C ovl8_operations.c:9  if(op==131){if(askname(0,raw))r=dir_create(current(p),raw);else r=ERR_CANCEL;}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0083
    CMP16 RP0,RP1
    BNE L_20
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,1
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_61736B6E616D65
    ADJSP +4
    OR R0,R1
    BEQ L_23
; relaxed conditional jump
    LDI16 RP0,25
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_63757272656E74
    ADJSP +4
    LDI16 RP0,25
    ADD16 RP0,RP3
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,1
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_6469725F637265617465
    ADJSP +6
    STXI16 [RP3+17],RP0
    JR L_24
L_23:
    LDI16 RP0,0x7207
    STXI16 [RP3+17],RP0
L_24:
L_22:
    JMP L_21
L_20:
; C ovl8_operations.c:11  if(!counts[p])return;
    LDI16 RP0,c_636F756E7473
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_26
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_26:
; C ovl8_operations.c:12  if(cache_read(p,cursor[p],selected))return;
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_637572736F72
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,c_73656C6563746564
    PUSH16 RP0
    CALL c_63616368655F72656164
    ADJSP +6
    OR R0,R1
    BEQ L_28
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_28:
; C ovl8_operations.c:13  if(op==11){
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    BEQ +3
    JMP L_30
; C ovl8_operations.c:14  if(askname(1,raw)){
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,1
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_61736B6E616D65
    ADJSP +4
    OR R0,R1
    BNE +3
    JMP L_33
; C ovl8_operations.c:15  c=entry_cluster(selected);
    LDI16 RP0,25
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_73656C6563746564
    PUSH16 RP0
    CALL c_656E7472795F636C7573746572
    ADJSP +4
    LDI16 RP0,25
    ADD16 RP0,RP3
    LDI16 RP1,21
    ADD16 RP1,RP3
    CALL __os_copy4
; C ovl8_operations.c:16  if(selected[11]&16){for(i=0;i<32;++i)if(paths[i]==c){r=ERR_PROTECT;break;}}
    LDI16 RP0,c_73656C6563746564
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_36
    LDI16 RP0,0x0000
    STXI16 [RP3+15],RP0
L_40:
    LDXI16 RP0,[RP3+15]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BHS L_42
; relaxed conditional jump
    LDI16 RP0,c_7061746873
    LDXI16 RP1,[RP3+15]
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,25
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,21
    ADD16 RP0,RP3
    LDI16 RP1,29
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
    LDI16 RP0,0
    JR L_48
L_46:
    LDI16 RP0,0
    JR L_48
L_47:
    LDI16 RP0,1
L_48:
    POP16 RP3
    OR R0,R1
    BEQ L_43
; relaxed conditional jump
    LDI16 RP0,0x7206
    STXI16 [RP3+17],RP0
    JR L_42
L_49:
L_43:
L_41:
    LDXI16 RP0,[RP3+15]
    INC16 RP0
    STXI16 [RP3+15],RP0
    JMP L_40
L_42:
L_39:
L_38:
L_36:
; C ovl8_operations.c:17  if(!r)r=rename_entry(current(p),selected,raw);
    LDXI16 RP0,[RP3+17]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_50
; relaxed conditional jump
    LDI16 RP0,25
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_63757272656E74
    ADJSP +4
    LDI16 RP0,25
    ADD16 RP0,RP3
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,c_73656C6563746564
    PUSH16 RP0
    LDI16 RP0,1
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_72656E616D655F656E747279
    ADJSP +8
    STXI16 [RP3+17],RP0
L_50:
L_35:
    JR L_34
L_33:
; C ovl8_operations.c:18  }else r=ERR_CANCEL;
    LDI16 RP0,0x7207
    STXI16 [RP3+17],RP0
L_34:
L_32:
    JMP L_31
L_30:
; C ovl8_operations.c:20  batch=marked[p]!=0;
    LDI16 RP0,c_6D61726B6564
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    LDI R1,0
    STXI [RP3+13],R0
; C ovl8_operations.c:21  if(op==3 && current(p)==current(other)){set_status("CHOOSE DIFFERENT DESTINATION FOLDER",ERR_PROTECT);return;}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BEQ +3
    JMP L_55
    LDI16 RP0,25
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_63757272656E74
    ADJSP +4
    LDI16 RP0,25
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,29
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+14]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_63757272656E74
    ADJSP +4
    LDI16 RP0,29
    ADD16 RP0,RP3
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_57
    BNE L_58
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_57
    BNE L_58
    JR L_59
L_57:
    LDI16 RP0,0
    JR L_60
L_58:
    LDI16 RP0,0
    JR L_60
L_59:
    LDI16 RP0,1
L_60:
    POP16 RP3
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_56
L_55:
    LDI16 RP0,0
L_56:
    OR R0,R1
    BEQ L_53
; relaxed conditional jump
    LDI16 RP0,str_3
    PUSH16 RP0
    LDI16 RP0,0x7206
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
    LDI16 RP0,0
    JMP L_1
L_61:
L_53:
; C ovl8_operations.c:22  if(!confirm(op==3?"COPY TO OTHER PANEL?":"DELETE SELECTED?",batch?0:selected)){r=ERR_CANCEL;}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_64
; relaxed conditional jump
    LDI16 RP0,str_4
    JR L_65
L_64:
    LDI16 RP0,str_5
L_65:
    PUSH16 RP0
    LDXI R0,[RP3+13]
    LDI R1,0
    OR R0,R1
    BEQ L_66
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_67
L_66:
    LDI16 RP0,c_73656C6563746564
L_67:
    PUSH16 RP0
    CALL c_636F6E6669726D
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_62
; relaxed conditional jump
    LDI16 RP0,0x7207
    STXI16 [RP3+17],RP0
L_68:
    JMP L_63
L_62:
; C ovl8_operations.c:24  for(i=0;i<counts[p];++i){
    LDI16 RP0,0x0000
    STXI16 [RP3+15],RP0
L_71:
    LDXI16 RP0,[RP3+15]
    PUSH16 RP0
    LDI16 RP0,c_636F756E7473
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLO +3
    JMP L_73
; C ovl8_operations.c:25  if(batch){if(cache_read(p,i,selected)){r=ERR_VERIFY;break;}if(!selected[12])continue;}
    LDXI R0,[RP3+13]
    LDI R1,0
    OR R0,R1
    BEQ L_75
; relaxed conditional jump
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+15]
    PUSH16 RP0
    LDI16 RP0,c_73656C6563746564
    PUSH16 RP0
    CALL c_63616368655F72656164
    ADJSP +6
    OR R0,R1
    BEQ L_78
; relaxed conditional jump
    LDI16 RP0,0x7208
    STXI16 [RP3+17],RP0
    JMP L_73
L_80:
L_78:
    LDI16 RP0,c_73656C6563746564
    LDI16 RP1,0x000C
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
    JMP L_72
L_81:
L_77:
    JR L_76
L_75:
; C ovl8_operations.c:26  else if(i!=cursor[p])continue;
    LDXI16 RP0,[RP3+15]
    PUSH16 RP0
    LDI16 RP0,c_637572736F72
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BEQ L_83
; relaxed conditional jump
    JMP L_72
L_83:
L_76:
; C ovl8_operations.c:27  if(key_poll()==118){r=ERR_CANCEL;break;}
    CALL c_6B65795F706F6C6C
    LDI16 RP1,0x0076
    CMP16 RP0,RP1
    BNE L_85
; relaxed conditional jump
    LDI16 RP0,0x7207
    STXI16 [RP3+17],RP0
    JMP L_73
L_87:
L_85:
; C ovl8_operations.c:28  if(op==3){
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BEQ +3
    JMP L_88
; C ovl8_operations.c:29  r=copy_file(current(p),current(other),selected,0);
    LDI16 RP0,25
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_63757272656E74
    ADJSP +4
    LDI16 RP0,25
    ADD16 RP0,RP3
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,29
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+14]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_63757272656E74
    ADJSP +4
    LDI16 RP0,29
    ADD16 RP0,RP3
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,c_73656C6563746564
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_636F70795F66696C65
    ADJSP +12
    STXI16 [RP3+17],RP0
; C ovl8_operations.c:30  if(r==ERR_EXISTS){if(confirm("OVERWRITE EXISTING FILE?",selected))r=copy_file(current(p),current(other),selected,1);else
    LDXI16 RP0,[RP3+17]
    LDI16 RP1,0x7204
    CMP16 RP0,RP1
    BEQ +3
    JMP L_91
    LDI16 RP0,str_6
    PUSH16 RP0
    LDI16 RP0,c_73656C6563746564
    PUSH16 RP0
    CALL c_636F6E6669726D
    ADJSP +4
    OR R0,R1
    BEQ L_94
; relaxed conditional jump
    LDI16 RP0,25
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_63757272656E74
    ADJSP +4
    LDI16 RP0,25
    ADD16 RP0,RP3
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,29
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+14]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_63757272656E74
    ADJSP +4
    LDI16 RP0,29
    ADD16 RP0,RP3
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,c_73656C6563746564
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_636F70795F66696C65
    ADJSP +12
    STXI16 [RP3+17],RP0
    JR L_95
L_94:
    LDI16 RP0,0x7207
    STXI16 [RP3+17],RP0
L_95:
L_93:
L_91:
L_90:
    JR L_89
L_88:
; C ovl8_operations.c:31  }else r=delete_entry(current(p),selected);
    LDI16 RP0,25
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_63757272656E74
    ADJSP +4
    LDI16 RP0,25
    ADD16 RP0,RP3
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,c_73656C6563746564
    PUSH16 RP0
    CALL c_64656C6574655F656E747279
    ADJSP +6
    STXI16 [RP3+17],RP0
L_89:
; C ovl8_operations.c:32  if(r)break;++done;
    LDXI16 RP0,[RP3+17]
    OR R0,R1
    BEQ L_96
; relaxed conditional jump
    JR L_73
L_96:
    LDXI16 RP0,[RP3+19]
    INC16 RP0
    STXI16 [RP3+19],RP0
L_74:
L_72:
; C ovl8_operations.c:24  for(i=0;i<counts[p];++i){
    LDXI16 RP0,[RP3+15]
    INC16 RP0
    STXI16 [RP3+15],RP0
    JMP L_71
L_73:
L_70:
L_69:
L_63:
L_52:
L_31:
L_25:
L_21:
; C ovl8_operations.c:37  commander_operation_result=r;
    LDXI16 RP0,[RP3+17]
    ST16 [c_636F6D6D616E6465725F6F7065726174696F6E5F726573756C74+0],RP0
; C ovl8_operations.c:38  refresh(0);refresh(1);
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
; C ovl8_operations.c:39  if(r==ERR_CANCEL)set_status(done?"CANCELLED - EARLIER FILES COMPLETE":"CANCELLED",0);
    LDXI16 RP0,[RP3+17]
    LDI16 RP1,0x7207
    CMP16 RP0,RP1
    BNE L_98
; relaxed conditional jump
    LDXI16 RP0,[RP3+19]
    OR R0,R1
    BEQ L_100
; relaxed conditional jump
    LDI16 RP0,str_7
    JR L_101
L_100:
    LDI16 RP0,str_8
L_101:
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
    JR L_99
L_98:
; C ovl8_operations.c:40  else if(r)set_status("OPERATION STOPPED - ERROR",r);
    LDXI16 RP0,[RP3+17]
    OR R0,R1
    BEQ L_102
; relaxed conditional jump
    LDI16 RP0,str_9
    PUSH16 RP0
    LDXI16 RP0,[RP3+17]
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
    JR L_103
L_102:
; C ovl8_operations.c:41  else set_status("OPERATION COMPLETE",0);
    LDI16 RP0,str_10
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
L_103:
L_99:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,33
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
    .byte 0
str_1:
    .byte 87,82,73,84,69,32,76,79,67,75,69,68,32,45,32,82
    .byte 69,83,84,65,82,84,47,73,78,83,80,69,67,84,32,68
    .byte 73,83,75,0
str_2:
    .byte 84,82,85,78,67,65,84,69,68,32,76,73,83,84,58,32
    .byte 66,65,84,67,72,32,68,73,83,65,66,76,69,68,0
str_3:
    .byte 67,72,79,79,83,69,32,68,73,70,70,69,82,69,78,84
    .byte 32,68,69,83,84,73,78,65,84,73,79,78,32,70,79,76
    .byte 68,69,82,0
str_4:
    .byte 67,79,80,89,32,84,79,32,79,84,72,69,82,32,80,65
    .byte 78,69,76,63,0
str_5:
    .byte 68,69,76,69,84,69,32,83,69,76,69,67,84,69,68,63
    .byte 0
str_6:
    .byte 79,86,69,82,87,82,73,84,69,32,69,88,73,83,84,73
    .byte 78,71,32,70,73,76,69,63,0
str_7:
    .byte 67,65,78,67,69,76,76,69,68,32,45,32,69,65,82,76
    .byte 73,69,82,32,70,73,76,69,83,32,67,79,77,80,76,69
    .byte 84,69,0
str_8:
    .byte 67,65,78,67,69,76,76,69,68,0
str_9:
    .byte 79,80,69,82,65,84,73,79,78,32,83,84,79,80,80,69
    .byte 68,32,45,32,69,82,82,79,82,0
str_10:
    .byte 79,80,69,82,65,84,73,79,78,32,67,79,77,80,76,69
    .byte 84,69,0
