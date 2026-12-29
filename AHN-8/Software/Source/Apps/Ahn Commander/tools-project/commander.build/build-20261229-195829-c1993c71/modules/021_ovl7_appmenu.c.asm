; AHN-8 C relocatable module
.extern c_61686E385F746578745F7772697465
.extern c_62797465735F636F7079
.extern c_657175616C
.extern c_6C6567616C
.extern c_726561645F636C7573746572
.extern c_6661745F676574
.extern c_646973706C61795F6E616D65
.extern c_6B65795F77616974
.extern c_7365745F737461747573
.extern c_636F6E6669726D
.extern c_73637265656E5F636C656172
.extern c_6C61756E63685F66696C65
.global c_6170705F6D656E75
.extern c_736563746F72
.extern c_6C6173745F636C7573746572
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

c_6170705F6D656E75:
; C ovl7_appmenu.c:2  void app_menu(void){
    LDI16 RP1,590
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
; C ovl7_appmenu.c:3  uint32_t cl=2,next,steps=0;uint16_t r,i,k;uint8_t count=0,pos=0,y,e[32],list[16*32];char name[13];
    LDI16 RP0,0x0002
    MOV16 RP2,RP0
    LDI16 RP0,578
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    MOV16 RP1,RP3
    CALL __os_copy4
L_4:
L_5:
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,578
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    LDI16 RP1,8
    ADD16 RP1,RP3
    CALL __os_copy4
L_6:
L_7:
L_8:
L_9:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+18],R0
L_10:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+19],R0
L_11:
L_12:
L_13:
L_14:
L_15:
; C ovl7_appmenu.c:4  screen_clear();
    CALL c_73637265656E5F636C656172
L_17:
; C ovl7_appmenu.c:5  while(legal(cl)&&count<16){
    MOV16 RP0,RP3
    LDI16 RP1,578
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_6C6567616C
    ADJSP +4
    OR R0,R1
    BEQ L_20
; relaxed conditional jump
    LDXI R0,[RP3+18]
    LDI R1,0
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_21
L_20:
    LDI16 RP0,0
L_21:
    OR R0,R1
    BNE +3
    JMP L_19
; C ovl7_appmenu.c:6  if(++steps>last_cluster)break;
    LDI16 RP0,8
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP1,582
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
    PUSH16 RP0
    LDI16 RP0,c_6C6173745F636C7573746572
    LDI16 RP1,586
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
    LDI16 RP0,0
    JR L_28
L_26:
    LDI16 RP0,1
    JR L_28
L_27:
    LDI16 RP0,0
L_28:
    POP16 RP3
    OR R0,R1
    BEQ L_23
; relaxed conditional jump
    JMP L_19
L_23:
; C ovl7_appmenu.c:7  r=read_cluster(cl);if(r)break;
    MOV16 RP0,RP3
    LDI16 RP1,582
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_726561645F636C7573746572
    ADJSP +4
    STXI16 [RP3+12],RP0
    LDXI16 RP0,[RP3+12]
    OR R0,R1
    BEQ L_29
; relaxed conditional jump
    JMP L_19
L_29:
; C ovl7_appmenu.c:8  for(i=0;i<512&&count<16;i+=32){
    LDI16 RP0,0x0000
    STXI16 [RP3+14],RP0
L_32:
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BHS L_35
; relaxed conditional jump
    LDXI R0,[RP3+18]
    LDI R1,0
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_36
L_35:
    LDI16 RP0,0
L_36:
    OR R0,R1
    BNE +3
    JMP L_34
; C ovl7_appmenu.c:9  if(!sector[i])break;
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+14]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_38
; relaxed conditional jump
    JMP L_34
L_38:
; C ovl7_appmenu.c:10  if(sector[i]!=229&&!(sector[i+11]&24)&&equal(sector+i+8,(const uint8_t *)"A8X",3)&&!equal(sector+i,(const uint8_t *)"AHN
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+14]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x00E5
    CMP16 RP0,RP1
    BEQ L_46
; relaxed conditional jump
    LDI16 RP0,c_736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,24
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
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
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+14]
    ADD16 RP0,RP1
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,str_0
    PUSH16 RP0
    LDI16 RP0,0x0003
    PUSH16 RP0
    CALL c_657175616C
    ADJSP +6
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_45
L_44:
    LDI16 RP0,0
L_45:
    OR R0,R1
    BEQ L_42
; relaxed conditional jump
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+14]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,str_1
    PUSH16 RP0
    LDI16 RP0,0x0008
    PUSH16 RP0
    CALL c_657175616C
    ADJSP +6
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_43
L_42:
    LDI16 RP0,0
L_43:
    OR R0,R1
    BEQ L_40
; relaxed conditional jump
; C ovl7_appmenu.c:11  bytes_copy(sector+i,list+count*32,32);++count;
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+14]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,53
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+18]
    LDI R1,0
    LDI R2,5
L_49:
    SHL R0
    RCL R1
    DEC R2
    BNE L_49
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    PUSH16 RP0
    CALL c_62797465735F636F7079
    ADJSP +6
    LDXI R0,[RP3+18]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+18],R0
L_48:
L_40:
L_37:
L_33:
; C ovl7_appmenu.c:8  for(i=0;i<512&&count<16;i+=32){
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0020
    ADD16 RP0,RP1
    STXI16 [RP3+14],RP0
    JMP L_32
L_34:
L_31:
; C ovl7_appmenu.c:14  if(i<512)break;r=fat_get(cl,&next);if(r||next==EOC)break;cl=next;
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BHS L_50
; relaxed conditional jump
    JMP L_19
L_50:
    MOV16 RP0,RP3
    LDI16 RP1,582
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,4
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_6661745F676574
    ADJSP +6
    STXI16 [RP3+12],RP0
    LDXI16 RP0,[RP3+12]
    OR R0,R1
    BNE L_54
; relaxed conditional jump
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDI16 RP1,582
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,586
    ADD16 RP0,RP3
    LDI16 RP1,0xFFFF
    STXI16 [RP0+0],RP1
    LDI16 RP1,0x0FFF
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
    LDI16 RP0,0
    JR L_59
L_58:
    LDI16 RP0,1
L_59:
    POP16 RP3
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_55
L_54:
    LDI16 RP0,1
L_55:
    OR R0,R1
    BEQ L_52
; relaxed conditional jump
    JR L_19
L_52:
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDI16 RP1,582
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP3
    CALL __os_copy4
L_22:
L_18:
; C ovl7_appmenu.c:5  while(legal(cl)&&count<16){
    JMP L_17
L_19:
L_16:
L_61:
; C ovl7_appmenu.c:16  while(1){
    LDI16 RP0,0x0001
    OR R0,R1
    BNE +3
    JMP L_63
; C ovl7_appmenu.c:17  ahn8_text_write(0,0,1," USER APPLICATION MENU (ROOT)");
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,str_2
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C ovl7_appmenu.c:18  for(y=0;y<count;++y){display_name(list+y*32,name);ahn8_text_write(2,y+3,y==pos?1:0,name);}
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+20],R0
L_66:
    LDXI R0,[RP3+20]
    LDI R1,0
    LDXI R2,[RP3+18]
    LDI R3,0
    CMP16 RP0,RP1
    BLT +3
    JMP L_68
    LDI16 RP0,53
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+20]
    LDI R1,0
    LDI R2,5
L_70:
    SHL R0
    RCL R1
    DEC R2
    BNE L_70
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,565
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_646973706C61795F6E616D65
    ADJSP +4
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDXI R0,[RP3+20]
    LDI R1,0
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+20]
    LDI R1,0
    LDXI R2,[RP3+19]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_71
; relaxed conditional jump
    LDI16 RP0,0x0001
    JR L_72
L_71:
    LDI16 RP0,0x0000
L_72:
    PUSH16 RP0
    LDI16 RP0,565
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
L_69:
L_67:
    LDXI R0,[RP3+20]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+20],R0
    JMP L_66
L_68:
L_65:
; C ovl7_appmenu.c:19  if(!count)ahn8_text_write(2,3,0,"NO APPLICATIONS");
    LDXI R0,[RP3+18]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_73
; relaxed conditional jump
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,str_3
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
L_73:
; C ovl7_appmenu.c:20  ahn8_text_write(0,29,1," UP/DOWN ENTER RUN ESC RETURN");
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x001D
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,str_4
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C ovl7_appmenu.c:21  k=key_wait();if(k==118)return;
    CALL c_6B65795F77616974
    STXI16 [RP3+16],RP0
    LDXI16 RP0,[RP3+16]
    LDI16 RP1,0x0076
    CMP16 RP0,RP1
    BNE L_75
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_75:
; C ovl7_appmenu.c:22  if(k==373&&pos)--pos;else if(k==370&&pos+1<count)++pos;
    LDXI16 RP0,[RP3+16]
    LDI16 RP1,0x0175
    CMP16 RP0,RP1
    BNE L_79
; relaxed conditional jump
    LDXI R0,[RP3+19]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_80
L_79:
    LDI16 RP0,0
L_80:
    OR R0,R1
    BEQ L_77
; relaxed conditional jump
    LDXI R0,[RP3+19]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    STXI [RP3+19],R0
    JMP L_78
L_77:
    LDXI16 RP0,[RP3+16]
    LDI16 RP1,0x0172
    CMP16 RP0,RP1
    BNE L_83
; relaxed conditional jump
    LDXI R0,[RP3+19]
    LDI R1,0
    INC16 RP0
    LDXI R2,[RP3+18]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_84
L_83:
    LDI16 RP0,0
L_84:
    OR R0,R1
    BEQ L_81
; relaxed conditional jump
    LDXI R0,[RP3+19]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+19],R0
    JMP L_82
L_81:
; C ovl7_appmenu.c:23  else if(k==90&&count){bytes_copy(list+pos*32,e,32);if(confirm("RUN SELECTED APPLICATION?",e)){r=launch_file(e);set_statu
    LDXI16 RP0,[RP3+16]
    LDI16 RP1,0x005A
    CMP16 RP0,RP1
    BNE L_87
; relaxed conditional jump
    LDXI R0,[RP3+18]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_88
L_87:
    LDI16 RP0,0
L_88:
    OR R0,R1
    BEQ L_85
; relaxed conditional jump
    LDI16 RP0,53
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+19]
    LDI R1,0
    LDI R2,5
L_90:
    SHL R0
    RCL R1
    DEC R2
    BNE L_90
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,21
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0020
    PUSH16 RP0
    CALL c_62797465735F636F7079
    ADJSP +6
    LDI16 RP0,str_5
    PUSH16 RP0
    LDI16 RP0,21
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_636F6E6669726D
    ADJSP +4
    OR R0,R1
    BEQ L_91
; relaxed conditional jump
    LDI16 RP0,21
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_6C61756E63685F66696C65
    ADJSP +2
    STXI16 [RP3+12],RP0
    LDI16 RP0,str_6
    PUSH16 RP0
    LDXI16 RP0,[RP3+12]
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
L_93:
L_91:
L_89:
L_85:
L_82:
L_78:
L_64:
L_62:
; C ovl7_appmenu.c:16  while(1){
    JMP L_61
L_63:
L_60:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,590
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
    .byte 65,56,88,0
str_1:
    .byte 65,72,78,84,79,79,76,83,0
str_2:
    .byte 32,85,83,69,82,32,65,80,80,76,73,67,65,84,73,79
    .byte 78,32,77,69,78,85,32,40,82,79,79,84,41,0
str_3:
    .byte 78,79,32,65,80,80,76,73,67,65,84,73,79,78,83,0
str_4:
    .byte 32,85,80,47,68,79,87,78,32,69,78,84,69,82,32,82
    .byte 85,78,32,69,83,67,32,82,69,84,85,82,78,0
str_5:
    .byte 82,85,78,32,83,69,76,69,67,84,69,68,32,65,80,80
    .byte 76,73,67,65,84,73,79,78,63,0
str_6:
    .byte 65,80,80,76,73,67,65,84,73,79,78,32,76,79,65,68
    .byte 32,70,65,73,76,69,68,0
