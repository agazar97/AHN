; AHN-8 C relocatable module
.extern c_62726F777365725F7363616E
.global c_62726F777365725F7061737465
.extern c_61686E385F66735F6F70656E
.extern c_61686E385F66735F72656164
.extern c_61686E385F66735F636C6F7365
.extern c_61686E385F66735F6372656174655F6174
.extern c_61686E385F66735F72656D6F76655F6174
.extern c_62726F777365725F737461747573
.extern c_62726F777365725F646972
.extern c_6D61726B5F6D6F6465
.extern c_6D61726B6564
.extern c_73656C6563746564
.extern c_6669727374
.extern c_6572726F72
.extern c_6D61726B5F646972
.extern c_636F70795F627566666572
.section .bss
.section .text
__module_init:
    RET

c_62726F777365725F7061737465:
; C gui.h:86  void browser_paste(void);
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
L_4:
; C ovl16_paste.c:11  uint16_t r,n=0,got=0,size,dir=browser_dir();
    LDI16 RP0,0x0000
    STXI16 [RP3+2],RP0
L_5:
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
L_6:
L_7:
    CALL c_62726F777365725F646972
    STXI16 [RP3+8],RP0
L_8:
; C ovl16_paste.c:12  if(!mark_mode)return;
    LD R0,[c_6D61726B5F6D6F6465]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_9
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_9:
; C ovl16_paste.c:13  if(marked.size_high||marked.size_low>512){error=AHN8_FS_LIMIT;browser_status("Max copy 512 B");return;}
    LDI16 RP0,c_6D61726B6564
    LDI16 RP1,20
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    BNE L_13
; relaxed conditional jump
    LDI16 RP0,c_6D61726B6564
    LDI16 RP1,18
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHI +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_14
L_13:
    LDI16 RP0,1
L_14:
    OR R0,R1
    BEQ L_11
; relaxed conditional jump
    LDI16 RP0,0x0104
    ST16 [c_6572726F72+0],RP0
    LDI16 RP0,str_0
    PUSH16 RP0
    CALL c_62726F777365725F737461747573
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_15:
L_11:
; C ovl16_paste.c:14  if(mark_dir==dir&&mark_mode==2){browser_status("Choose other folder");return;}
    LD16 RP0,[c_6D61726B5F646972]
    LDXI16 RP1,[RP3+8]
    CMP16 RP0,RP1
    BNE L_18
; relaxed conditional jump
    LD R0,[c_6D61726B5F6D6F6465]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_19
L_18:
    LDI16 RP0,0
L_19:
    OR R0,R1
    BEQ L_16
; relaxed conditional jump
    LDI16 RP0,str_1
    PUSH16 RP0
    CALL c_62726F777365725F737461747573
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_20:
L_16:
; C ovl16_paste.c:15  r=ahn8_fs_open(&marked);if(r){error=r;return;}
    LDI16 RP0,c_6D61726B6564
    PUSH16 RP0
    CALL c_61686E385F66735F6F70656E
    ADJSP +2
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    BEQ L_21
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    ST16 [c_6572726F72+0],RP0
    LDI16 RP0,0
    JMP L_1
L_23:
L_21:
; C ovl16_paste.c:16  size=marked.size_low;
    LDI16 RP0,c_6D61726B6564
    LDI16 RP1,18
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+6],RP0
L_25:
; C ovl16_paste.c:17  while(n<size){r=ahn8_fs_read(copy_buffer+n,size-n,&got);if(r||!got)break;n+=got;}
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+6]
    CMP16 RP0,RP1
    BHS L_27
; relaxed conditional jump
    LDI16 RP0,c_636F70795F627566666572
    LDXI16 RP1,[RP3+2]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDXI16 RP1,[RP3+2]
    SUB16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,4
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_61686E385F66735F72656164
    ADJSP +6
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    BNE L_31
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_32
L_31:
    LDI16 RP0,1
L_32:
    OR R0,R1
    BEQ L_29
; relaxed conditional jump
    JR L_27
L_29:
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    STXI16 [RP3+2],RP0
L_28:
L_26:
    JR L_25
L_27:
L_24:
; C ovl16_paste.c:18  ahn8_fs_close();if(r||n!=size){error=r?r:AHN8_FS_CHAIN;return;}
    CALL c_61686E385F66735F636C6F7365
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    BNE L_35
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+6]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_36
L_35:
    LDI16 RP0,1
L_36:
    OR R0,R1
    BEQ L_33
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    BEQ L_38
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    JR L_39
L_38:
    LDI16 RP0,0x0102
L_39:
    ST16 [c_6572726F72+0],RP0
    LDI16 RP0,0
    JMP L_1
L_37:
L_33:
; C ovl16_paste.c:19  r=ahn8_fs_create_at(dir,marked.name,copy_buffer,size);if(r){error=r;browser_status("Paste failed");return;}
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    LDI16 RP0,c_6D61726B6564
    PUSH16 RP0
    LDI16 RP0,c_636F70795F627566666572
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    CALL c_61686E385F66735F6372656174655F6174
    ADJSP +8
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    BEQ L_40
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    ST16 [c_6572726F72+0],RP0
    LDI16 RP0,str_2
    PUSH16 RP0
    CALL c_62726F777365725F737461747573
    ADJSP +2
    LDI16 RP0,0
    JR L_1
L_42:
L_40:
; C ovl16_paste.c:20  if(mark_mode==2){r=ahn8_fs_remove_at(mark_dir,marked.name);if(r){error=r;browser_status("Copied; source kept");return;}}
    LD R0,[c_6D61726B5F6D6F6465]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_43
; relaxed conditional jump
    LD16 RP0,[c_6D61726B5F646972]
    PUSH16 RP0
    LDI16 RP0,c_6D61726B6564
    PUSH16 RP0
    CALL c_61686E385F66735F72656D6F76655F6174
    ADJSP +4
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    BEQ L_46
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    ST16 [c_6572726F72+0],RP0
    LDI16 RP0,str_3
    PUSH16 RP0
    CALL c_62726F777365725F737461747573
    ADJSP +2
    LDI16 RP0,0
    JR L_1
L_48:
L_46:
L_45:
L_43:
; C ovl16_paste.c:21  mark_mode=0;browser_status("Operation complete");first=selected=0;browser_scan();
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6D61726B5F6D6F6465+0],R0
    LDI16 RP0,str_4
    PUSH16 RP0
    CALL c_62726F777365725F737461747573
    ADJSP +2
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_73656C6563746564+0],R0
    ST16 [c_6669727374+0],RP0
    CALL c_62726F777365725F7363616E
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
str_0:
    .byte 77,97,120,32,99,111,112,121,32,53,49,50,32,66,0
str_1:
    .byte 67,104,111,111,115,101,32,111,116,104,101,114,32,102,111,108
    .byte 100,101,114,0
str_2:
    .byte 80,97,115,116,101,32,102,97,105,108,101,100,0
str_3:
    .byte 67,111,112,105,101,100,59,32,115,111,117,114,99,101,32,107
    .byte 101,112,116,0
str_4:
    .byte 79,112,101,114,97,116,105,111,110,32,99,111,109,112,108,101
    .byte 116,101,0
