; AHN-8 C relocatable module
.extern c_61686E385F62616E6B5F7772697465
.extern c_6765743332
.extern c_656E7472795F636C7573746572
.extern c_76616C69646174655F66696C65
.extern c_696E6465785F66696C65
.extern c_696E64657865645F72656164
.global c_646F635F6F70656E
.extern c_736563746F72
.extern c_7669657765725F726573756C74
.extern c_646F635F73697A65
.extern c_646F635F706F73
.extern c_766965775F746F70
.extern c_646F635F6361636865
.extern c_646F635F65646974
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

c_646F635F6F70656E:
; C ovl7_doc_open.c:5  uint16_t doc_open(uint8_t *e,uint8_t edit){
    LDI16 RP1,30
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI [RP3+2],R0
L_2:
L_4:
L_5:
L_6:
L_7:
; C ovl7_doc_open.c:7  doc_size=get32(e+28);doc_pos=0;view_top=0;doc_cache=0xFFFFFFFFUL;doc_edit=edit;doc_dirty=0;viewer_result=0;
    LDI16 RP0,14
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743332
    ADJSP +4
    LDI16 RP0,14
    ADD16 RP0,RP3
    LDI16 RP1,c_646F635F73697A65+0
    CALL __os_copy4
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,14
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    LDI16 RP1,c_646F635F706F73+0
    CALL __os_copy4
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,14
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    LDI16 RP1,c_766965775F746F70+0
    CALL __os_copy4
    LDI16 RP0,14
    ADD16 RP0,RP3
    LDI16 RP1,0xFFFF
    STXI16 [RP0+0],RP1
    STXI16 [RP0+2],RP1
    LDI16 RP1,c_646F635F6361636865+0
    CALL __os_copy4
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    ST [c_646F635F65646974+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_646F635F6469727479+0],R0
    LDI16 RP0,0x0000
    ST16 [c_7669657765725F726573756C74+0],RP0
; C ovl7_doc_open.c:8  if(doc_size>(edit?4096UL:524288UL))return ERR_LIMIT;
    LDI16 RP0,c_646F635F73697A65
    LDI16 RP1,14
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    BEQ L_10
; relaxed conditional jump
    LDI16 RP0,18
    ADD16 RP0,RP3
    LDI16 RP1,0x1000
    STXI16 [RP0+0],RP1
    LDI16 RP1,0x0000
    STXI16 [RP0+2],RP1
    JR L_11
L_10:
    LDI16 RP0,22
    ADD16 RP0,RP3
    LDI16 RP1,0x0000
    STXI16 [RP0+0],RP1
    LDI16 RP1,0x0008
    STXI16 [RP0+2],RP1
L_11:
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
    LDI16 RP0,0
    JR L_15
L_13:
    LDI16 RP0,1
    JR L_15
L_14:
    LDI16 RP0,0
L_15:
    POP16 RP3
    OR R0,R1
    BEQ L_8
; relaxed conditional jump
    LDI16 RP0,0x7209
    JMP L_1
L_8:
; C ovl7_doc_open.c:9  r=validate_file(e,&tail);if(r)return r;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,9
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_76616C69646174655F66696C65
    ADJSP +4
    STXI16 [RP3+3],RP0
    LDXI16 RP0,[RP3+3]
    OR R0,R1
    BEQ L_16
; relaxed conditional jump
    LDXI16 RP0,[RP3+3]
    JMP L_1
L_16:
; C ovl7_doc_open.c:10  r=index_file(entry_cluster(e),(uint16_t)((doc_size+511)>>9));if(r)return r;
    LDI16 RP0,14
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_656E7472795F636C7573746572
    ADJSP +4
    LDI16 RP0,14
    ADD16 RP0,RP3
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,c_646F635F73697A65
    LDI16 RP1,18
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP2,511
    LDXI16 RP1,[RP0+0]
    ADD16 RP1,RP2
    STXI16 [RP0+0],RP1
    LDI16 RP2,0
    LDXI16 RP1,[RP0+2]
    ADC16 RP1,RP2
    STXI16 [RP0+2],RP1
    LDI R5,0
    LDXI R4,[RP0+1]
    STXI [RP0+0],R4
    LDXI R4,[RP0+2]
    STXI [RP0+1],R4
    LDXI R4,[RP0+3]
    STXI [RP0+2],R4
    STXI [RP0+3],R5
    LDXI R4,[RP0+3]
    SHR R4
    STXI [RP0+3],R4
    LDXI R4,[RP0+2]
    RCR R4
    STXI [RP0+2],R4
    LDXI R4,[RP0+1]
    RCR R4
    STXI [RP0+1],R4
    LDXI R4,[RP0+0]
    RCR R4
    STXI [RP0+0],R4
    LDX16 RP0,[RP0]
    PUSH16 RP0
    CALL c_696E6465785F66696C65
    ADJSP +6
    STXI16 [RP3+3],RP0
    LDXI16 RP0,[RP3+3]
    OR R0,R1
    BEQ L_18
; relaxed conditional jump
    LDXI16 RP0,[RP3+3]
    JMP L_1
L_18:
; C ovl7_doc_open.c:11  if(edit){
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_20
; C ovl7_doc_open.c:12  if(e[11]&25)return ERR_PROTECT;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,25
    LDI R1,0
    OR R0,R1
    BEQ L_23
; relaxed conditional jump
    LDI16 RP0,0x7206
    JMP L_1
L_23:
; C ovl7_doc_open.c:13  for(off=0;off<(uint16_t)doc_size;off+=n){
    LDI16 RP0,0x0000
    STXI16 [RP3+5],RP0
L_26:
    LDXI16 RP0,[RP3+5]
    PUSH16 RP0
    LDI16 RP0,c_646F635F73697A65
    LDI16 RP1,14
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLO +3
    JMP L_28
; C ovl7_doc_open.c:14  n=(uint16_t)doc_size-off;if(n>512)n=512;
    LDI16 RP0,c_646F635F73697A65
    LDI16 RP1,18
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDX16 RP0,[RP0]
    LDXI16 RP1,[RP3+5]
    SUB16 RP0,RP1
    STXI16 [RP3+7],RP0
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BLS L_30
; relaxed conditional jump
    LDI16 RP0,0x0200
    STXI16 [RP3+7],RP0
L_30:
; C ovl7_doc_open.c:15  r=indexed_read(off,sector,n);if(r)return r;
    LDXI16 RP0,[RP3+5]
    MOV16 RP2,RP0
    LDI16 RP0,18
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    STXI16 [RP0+2],RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,c_736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    PUSH16 RP0
    CALL c_696E64657865645F72656164
    ADJSP +8
    STXI16 [RP3+3],RP0
    LDXI16 RP0,[RP3+3]
    OR R0,R1
    BEQ L_32
; relaxed conditional jump
    LDXI16 RP0,[RP3+3]
    JMP L_1
L_32:
; C ovl7_doc_open.c:17  for(tail=0;tail<n;++tail){uint8_t c=sector[(uint16_t)tail];if(c!=9&&c!=10&&c!=13&&(c<32||c>126))return ERR_FORMAT;}
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,18
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    LDI16 RP1,9
    ADD16 RP1,RP3
    CALL __os_copy4
L_35:
    LDI16 RP0,9
    ADD16 RP0,RP3
    LDI16 RP1,18
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    MOV16 RP2,RP0
    LDI16 RP0,22
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    STXI16 [RP0+2],RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_38
    BNE L_39
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_38
    BNE L_39
    JR L_40
L_38:
    LDI16 RP0,1
    JR L_41
L_39:
    LDI16 RP0,0
    JR L_41
L_40:
    LDI16 RP0,0
L_41:
    POP16 RP3
    OR R0,R1
    BNE +3
    JMP L_37
    LDI16 RP0,c_736563746F72
    PUSH16 RP0
    LDI16 RP0,9
    ADD16 RP0,RP3
    LDI16 RP1,26
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+13],R0
L_43:
    LDXI R0,[RP3+13]
    LDI R1,0
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BEQ L_50
; relaxed conditional jump
    LDXI R0,[RP3+13]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_51
L_50:
    LDI16 RP0,0
L_51:
    OR R0,R1
    BEQ L_48
; relaxed conditional jump
    LDXI R0,[RP3+13]
    LDI R1,0
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_49
L_48:
    LDI16 RP0,0
L_49:
    OR R0,R1
    BEQ L_46
; relaxed conditional jump
    LDXI R0,[RP3+13]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BLT L_52
; relaxed conditional jump
    LDXI R0,[RP3+13]
    LDI R1,0
    LDI16 RP1,0x007E
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_53
L_52:
    LDI16 RP0,1
L_53:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_47
L_46:
    LDI16 RP0,0
L_47:
    OR R0,R1
    BEQ L_44
; relaxed conditional jump
    LDI16 RP0,0x7201
    JR L_1
L_44:
L_42:
L_36:
    LDI16 RP0,9
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP1,26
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
    JMP L_35
L_37:
L_34:
; C ovl7_doc_open.c:18  r=ahn8_bank_write(25,off,sector,n);if(r)return r;
    LDI16 RP0,0x0019
    PUSH16 RP0
    LDXI16 RP0,[RP3+5]
    PUSH16 RP0
    LDI16 RP0,c_736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F7772697465
    ADJSP +8
    STXI16 [RP3+3],RP0
    LDXI16 RP0,[RP3+3]
    OR R0,R1
    BEQ L_54
; relaxed conditional jump
    LDXI16 RP0,[RP3+3]
    JR L_1
L_54:
L_29:
L_27:
; C ovl7_doc_open.c:13  for(off=0;off<(uint16_t)doc_size;off+=n){
    LDXI16 RP0,[RP3+5]
    LDXI16 RP1,[RP3+7]
    ADD16 RP0,RP1
    STXI16 [RP3+5],RP0
    JMP L_26
L_28:
L_25:
L_22:
L_20:
; C ovl7_doc_open.c:21  return 0;
    LDI16 RP0,0x0000
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,30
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
