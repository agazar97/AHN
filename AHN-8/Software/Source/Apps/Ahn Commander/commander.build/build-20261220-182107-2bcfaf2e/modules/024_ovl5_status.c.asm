; AHN-8 C relocatable module
.extern c_61686E385F746578745F7772697465
.extern c_6765743332
.extern c_6765743136
.extern c_63616368655F72656164
.extern c_646973706C61795F6E616D65
.extern c_646563696D616C
.global c_647261775F737461747573
.extern c_636F756E7473
.extern c_637572736F72
.extern c_6469725F726573756C74
.extern c_6D61726B6564
.extern c_616374697665
.extern c_656E747279
.extern c_6D61726B65645F6279746573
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

c_647261775F737461747573:
; C commander.h:69  void draw_status(void);
    LDI16 RP1,82
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
L_4:
L_5:
L_6:
L_7:
L_8:
; C ovl5_status.c:6  clear(row,40);
    MOV16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0028
    LDI R1,0
    PUSH16 RP0
    CALL fn_clear_104
    ADJSP +4
; C ovl5_status.c:7  if(marked[active]){decimal(marked[active],num);append(row,num,0,5);append(row,"TAGGED",5,15);decimal(marked_bytes[active
    LDI16 RP0,c_6D61726B6564
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    BNE +3
    JMP L_9
    LDI16 RP0,c_6D61726B6564
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP2,RP0
    LDI16 RP0,70
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    STXI16 [RP0+2],RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,41
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_646563696D616C
    ADJSP +6
    MOV16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,41
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    CALL fn_append_105
    ADJSP +8
    MOV16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,str_0
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000F
    LDI R1,0
    PUSH16 RP0
    CALL fn_append_105
    ADJSP +8
    LDI16 RP0,c_6D61726B65645F6279746573
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,70
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,41
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_646563696D616C
    ADJSP +6
    MOV16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,41
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0010
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001B
    LDI R1,0
    PUSH16 RP0
    CALL fn_append_105
    ADJSP +8
    MOV16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,str_1
    PUSH16 RP0
    LDI16 RP0,0x001C
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0028
    LDI R1,0
    PUSH16 RP0
    CALL fn_append_105
    ADJSP +8
L_11:
    JMP L_10
L_9:
; C ovl5_status.c:8  else if(counts[active]&&!dir_result[active]&&!cache_read(active,cursor[active],entry)){
    LDI16 RP0,c_636F756E7473
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    BEQ L_16
; relaxed conditional jump
    LDI16 RP0,c_6469725F726573756C74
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
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_17
L_16:
    LDI16 RP0,0
L_17:
    OR R0,R1
    BEQ L_14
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
    LDI16 RP0,c_656E747279
    PUSH16 RP0
    CALL c_63616368655F72656164
    ADJSP +6
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_15
L_14:
    LDI16 RP0,0
L_15:
    OR R0,R1
    BNE +3
    JMP L_12
; C ovl5_status.c:9  display_name(entry,n);append(row,n,0,13);
    LDI16 RP0,c_656E747279
    PUSH16 RP0
    LDI16 RP0,52
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_646973706C61795F6E616D65
    ADJSP +4
    MOV16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,52
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000D
    LDI R1,0
    PUSH16 RP0
    CALL fn_append_105
    ADJSP +8
; C ovl5_status.c:10  if(entry[11]&16)append(row,"DIR",14,40);
    LDI16 RP0,c_656E747279
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    BEQ L_19
; relaxed conditional jump
    MOV16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,str_2
    PUSH16 RP0
    LDI16 RP0,0x000E
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0028
    LDI R1,0
    PUSH16 RP0
    CALL fn_append_105
    ADJSP +8
    JR L_20
L_19:
; C ovl5_status.c:11  else{decimal(get32(entry+28),num);append(row,num,14,25);}
    LDI16 RP0,70
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_656E747279
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743332
    ADJSP +4
    LDI16 RP0,70
    ADD16 RP0,RP3
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,41
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_646563696D616C
    ADJSP +6
    MOV16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,41
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x000E
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0019
    LDI R1,0
    PUSH16 RP0
    CALL fn_append_105
    ADJSP +8
L_21:
L_20:
; C ovl5_status.c:12  if(entry[11]&1)row[25]='R';if(entry[11]&2)row[26]='H';if(entry[11]&4)row[27]='S';if(entry[11]&32)row[28]='A';
    LDI16 RP0,c_656E747279
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    OR R0,R1
    BEQ L_22
; relaxed conditional jump
    MOV16 RP0,RP3
    LDI16 RP1,0x0019
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0052
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_22:
    LDI16 RP0,c_656E747279
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,2
    LDI R1,0
    OR R0,R1
    BEQ L_24
; relaxed conditional jump
    MOV16 RP0,RP3
    LDI16 RP1,0x001A
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0048
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_24:
    LDI16 RP0,c_656E747279
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,4
    LDI R1,0
    OR R0,R1
    BEQ L_26
; relaxed conditional jump
    MOV16 RP0,RP3
    LDI16 RP1,0x001B
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0053
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_26:
    LDI16 RP0,c_656E747279
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,32
    LDI R1,0
    OR R0,R1
    BEQ L_28
; relaxed conditional jump
    MOV16 RP0,RP3
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0041
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_28:
; C ovl5_status.c:14  size=get16(entry+24);if(size){
    LDI16 RP0,c_656E747279
    LDI16 RP1,0x0018
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743136
    ADJSP +2
    MOV16 RP2,RP0
    LDI16 RP0,70
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    STXI16 [RP0+2],RP1
    LDI16 RP1,66
    ADD16 RP1,RP3
    CALL __os_copy4
    LDI16 RP0,66
    ADD16 RP0,RP3
    LDI16 RP1,70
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
    JMP L_30
; C ovl5_status.c:15  decimal(1980+(size>>9),num);append(row,num,30,34);row[34]='-';
    LDI16 RP0,0x07BC
    MOV16 RP2,RP0
    LDI16 RP0,74
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    PUSH16 RP0
    LDI16 RP0,66
    ADD16 RP0,RP3
    LDI16 RP1,78
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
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
    LDI16 RP0,41
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_646563696D616C
    ADJSP +6
    MOV16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,41
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x001E
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0022
    LDI R1,0
    PUSH16 RP0
    CALL fn_append_105
    ADJSP +8
    MOV16 RP0,RP3
    LDI16 RP1,0x0022
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x002D
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ovl5_status.c:16  i=(size>>5)&15;row[35]=48+i/10;row[36]=48+i%10;row[37]='-';
    LDI16 RP0,66
    ADD16 RP0,RP3
    LDI16 RP1,74
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI R2,5
    ANDI R2,31
    BEQ L_34
L_33:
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
    DEC R2
    BNE L_33
L_34:
    LDXI R4,[RP0+0]
    ANDI R4,15
    STXI [RP0+0],R4
    LDI R4,0
    STXI [RP0+1],R4
    LDI R4,0
    STXI [RP0+2],R4
    LDI R4,0
    STXI [RP0+3],R4
    LDX16 RP0,[RP0]
    LDI R1,0
    STXI [RP3+65],R0
    MOV16 RP0,RP3
    LDI16 RP1,0x0023
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0030
    PUSH16 RP0
    LDXI R0,[RP3+65]
    LDI R1,0
    LDI16 RP1,0x000A
    CALL __sdiv
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP3
    LDI16 RP1,0x0024
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0030
    PUSH16 RP0
    LDXI R0,[RP3+65]
    LDI R1,0
    LDI16 RP1,0x000A
    CALL __sdiv
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP3
    LDI16 RP1,0x0025
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x002D
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ovl5_status.c:17  i=size&31;row[38]=48+i/10;row[39]=48+i%10;
    LDI16 RP0,66
    ADD16 RP0,RP3
    LDI16 RP1,74
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI R4,[RP0+0]
    ANDI R4,31
    STXI [RP0+0],R4
    LDI R4,0
    STXI [RP0+1],R4
    LDI R4,0
    STXI [RP0+2],R4
    LDI R4,0
    STXI [RP0+3],R4
    LDX16 RP0,[RP0]
    LDI R1,0
    STXI [RP3+65],R0
    MOV16 RP0,RP3
    LDI16 RP1,0x0026
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0030
    PUSH16 RP0
    LDXI R0,[RP3+65]
    LDI R1,0
    LDI16 RP1,0x000A
    CALL __sdiv
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP3
    LDI16 RP1,0x0027
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0030
    PUSH16 RP0
    LDXI R0,[RP3+65]
    LDI R1,0
    LDI16 RP1,0x000A
    CALL __sdiv
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_32:
L_30:
L_18:
L_12:
L_10:
; C ovl5_status.c:20  ahn8_text_write(0,26,0,row);
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x001A
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    MOV16 RP0,RP3
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,82
    ADD16 RP3,RP1
    RET

fn_clear_104:
; C ovl5_status.c:2  static void clear(char *s,uint8_t n){uint8_t i;for(i=0;i<n;++i)s[i]=32;s[n]=0;}
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI [RP3+2],R0
L_36:
L_38:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
L_40:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDXI R2,[RP3+2]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_42
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_41:
    LDXI R0,[RP3+3]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+3],R0
    JR L_40
L_42:
L_39:
    LDXI16 RP0,[RP3+0]
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_37:
    LDI16 RP0,0
L_35:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_append_105:
; C ovl5_status.c:3  static void append(char *s,const char *t,uint8_t pos,uint8_t max){uint8_t i=0;while(t[i]&&pos<max)s[pos++]=t[i++];}
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+8]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+6]
    STXI16 [RP3+2],RP0
    LDS16 RP0,[SP+4]
    STXI [RP3+4],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+5],R0
L_44:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+6],R0
L_46:
L_48:
    LDXI16 RP0,[RP3+2]
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_51
; relaxed conditional jump
    LDXI R0,[RP3+4]
    LDI R1,0
    LDXI R2,[RP3+5]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_52
L_51:
    LDI16 RP0,0
L_52:
    OR R0,R1
    BEQ L_50
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI R0,[RP3+6]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+6],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_49:
    JMP L_48
L_50:
L_47:
L_45:
    LDI16 RP0,0
L_43:
    LDI16 RP1,10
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
__os_copy4:
    LDXI16 RP2,[RP0+0]
    STXI16 [RP1+0],RP2
    LDXI16 RP2,[RP0+2]
    STXI16 [RP1+2],RP2
    RET
str_0:
    .byte 84,65,71,71,69,68,0
str_1:
    .byte 66,89,84,69,83,0
str_2:
    .byte 68,73,82,0
