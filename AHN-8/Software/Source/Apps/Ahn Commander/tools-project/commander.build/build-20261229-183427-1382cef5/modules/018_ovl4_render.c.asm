; AHN-8 C relocatable module
.extern c_61686E385F746578745F7772697465
.extern c_646F635F62797465
.extern c_6E6578745F6C696E65
.global c_6878
.global c_68657834
.global c_636C656172726F77
.global c_72656E6465725F646F63
.extern c_7669657765725F726F77
.extern c_646F635F73697A65
.extern c_646F635F706F73
.extern c_766965775F746F70
.extern c_646F635F65646974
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

c_6878:
; C ovl4_render.c:8  char hx(uint8_t n){return n<10?48+n:55+n;}
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_2:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BGE L_4
; relaxed conditional jump
    LDI16 RP0,0x0030
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    JR L_5
L_4:
    LDI16 RP0,0x0037
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
L_5:
    LDI R1,0
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_68657834:
; C ovl4_render.c:9  void hex4(uint8_t p,uint16_t n){uint8_t i;for(i=0;i<4;++i){row[p+3-i]=hx(n&15);n>>=4;}}
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+1],RP0
L_7:
L_9:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
L_11:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BGE L_13
; relaxed conditional jump
    LDI16 RP0,c_7669657765725F726F77
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    LDXI R2,[RP3+3]
    LDI R3,0
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    ANDI R0,15
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6878
    ADJSP +2
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI16 RP0,[RP3+1]
    LDI R2,4
L_15:
    SHR R1
    RCR R0
    DEC R2
    BNE L_15
    STXI16 [RP3+1],RP0
L_14:
L_12:
    LDXI R0,[RP3+3]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+3],R0
    JR L_11
L_13:
L_10:
L_8:
    LDI16 RP0,0
L_6:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_636C656172726F77:
; C ovl4_render.c:10  void clearrow(void){uint8_t i;for(i=0;i<40;++i)row[i]=32;row[40]=0;}
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_17:
L_19:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_21:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0028
    CMP16 RP0,RP1
    BGE L_23
; relaxed conditional jump
    LDI16 RP0,c_7669657765725F726F77
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_22:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    JR L_21
L_23:
L_20:
    LDI16 RP0,c_7669657765725F726F77
    LDI16 RP1,0x0028
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_18:
    LDI16 RP0,0
L_16:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_72656E6465725F646F63:
; C ovl4_render.c:11  uint32_t render_doc(uint8_t hex){
    LDI16 RP1,41
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_25:
; C ovl4_render.c:12  uint32_t p=view_top,q;uint8_t y,k,c,col,highlight,shown=0;char mark[2];
    LDI16 RP0,c_766965775F746F70
    LDI16 RP1,17
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP1,1
    ADD16 RP1,RP3
    CALL __os_copy4
L_27:
L_28:
L_29:
L_30:
L_31:
L_32:
L_33:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+14],R0
L_34:
L_35:
; C ovl4_render.c:13  clearrow();hex4(0,(uint16_t)(p>>16));hex4(4,(uint16_t)p);ahn8_text_write(0,1,2,row);
    CALL c_636C656172726F77
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,1
    ADD16 RP0,RP3
    LDI16 RP1,17
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI R5,0
    LDXI R4,[RP0+2]
    STXI [RP0+0],R4
    LDXI R4,[RP0+3]
    STXI [RP0+1],R4
    STXI [RP0+2],R5
    STXI [RP0+3],R5
    LDX16 RP0,[RP0]
    PUSH16 RP0
    CALL c_68657834
    ADJSP +4
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,1
    ADD16 RP0,RP3
    LDI16 RP1,17
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    CALL c_68657834
    ADJSP +4
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,c_7669657765725F726F77
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C ovl4_render.c:14  for(y=3;y<27;++y){
    LDI16 RP0,0x0003
    LDI R1,0
    STXI [RP3+9],R0
L_37:
    LDXI R0,[RP3+9]
    LDI R1,0
    LDI16 RP1,0x001B
    CMP16 RP0,RP1
    BLT +3
    JMP L_39
; C ovl4_render.c:15  clearrow();highlight=255;
    CALL c_636C656172726F77
    LDI16 RP0,0x00FF
    LDI R1,0
    STXI [RP3+13],R0
; C ovl4_render.c:16  if(hex){
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_41
; C ovl4_render.c:17  if(p<doc_size){hex4(0,(uint16_t)(p>>16));hex4(4,(uint16_t)p);
    LDI16 RP0,1
    ADD16 RP0,RP3
    LDI16 RP1,17
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_646F635F73697A65
    LDI16 RP1,21
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_46
    BNE L_47
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_46
    BNE L_47
    JR L_48
L_46:
    LDI16 RP0,1
    JR L_49
L_47:
    LDI16 RP0,0
    JR L_49
L_48:
    LDI16 RP0,0
L_49:
    POP16 RP3
    OR R0,R1
    BNE +3
    JMP L_44
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,1
    ADD16 RP0,RP3
    LDI16 RP1,25
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI R5,0
    LDXI R4,[RP0+2]
    STXI [RP0+0],R4
    LDXI R4,[RP0+3]
    STXI [RP0+1],R4
    STXI [RP0+2],R5
    STXI [RP0+3],R5
    LDX16 RP0,[RP0]
    PUSH16 RP0
    CALL c_68657834
    ADJSP +4
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,1
    ADD16 RP0,RP3
    LDI16 RP1,25
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    CALL c_68657834
    ADJSP +4
; C ovl4_render.c:18  for(k=0;k<8 && p<doc_size;++k){c=doc_byte(p++);row[8+k*3]=hx(c>>4);row[9+k*3]=hx(c&15);row[32+k]=(c>=32&&c<127)?c:46;}}
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+10],R0
L_52:
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_55
; relaxed conditional jump
    LDI16 RP0,1
    ADD16 RP0,RP3
    LDI16 RP1,25
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_646F635F73697A65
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
    BLO L_57
    BNE L_58
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_57
    BNE L_58
    JR L_59
L_57:
    LDI16 RP0,1
    JR L_60
L_58:
    LDI16 RP0,0
    JR L_60
L_59:
    LDI16 RP0,0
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
    BNE +3
    JMP L_54
    LDI16 RP0,1
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP1,33
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP1,37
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
    LDI16 RP0,37
    ADD16 RP0,RP3
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_646F635F62797465
    ADJSP +4
    LDI R1,0
    STXI [RP3+11],R0
    LDI16 RP0,c_7669657765725F726F77
    PUSH16 RP0
    LDI16 RP0,0x0008
    PUSH16 RP0
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI16 RP1,0x0003
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+11]
    LDI R1,0
    LDI R2,4
L_62:
    SAR R1
    RCR R0
    DEC R2
    BNE L_62
    LDI R1,0
    PUSH16 RP0
    CALL c_6878
    ADJSP +2
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_7669657765725F726F77
    PUSH16 RP0
    LDI16 RP0,0x0009
    PUSH16 RP0
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI16 RP1,0x0003
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+11]
    LDI R1,0
    ANDI R0,15
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6878
    ADJSP +2
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_7669657765725F726F77
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDXI R2,[RP3+10]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+11]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BLT L_65
; relaxed conditional jump
    LDXI R0,[RP3+11]
    LDI R1,0
    LDI16 RP1,0x007F
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_66
L_65:
    LDI16 RP0,0
L_66:
    OR R0,R1
    BEQ L_63
; relaxed conditional jump
    LDXI R0,[RP3+11]
    LDI R1,0
    JR L_64
L_63:
    LDI16 RP0,0x002E
L_64:
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_61:
L_53:
    LDXI R0,[RP3+10]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+10],R0
    JMP L_52
L_54:
L_51:
L_50:
L_44:
L_43:
    JMP L_42
L_41:
; C ovl4_render.c:20  col=0;q=next_line(p);
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+12],R0
    LDI16 RP0,17
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,1
    ADD16 RP0,RP3
    LDI16 RP1,21
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_6E6578745F6C696E65
    ADJSP +6
    LDI16 RP0,17
    ADD16 RP0,RP3
    LDI16 RP1,5
    ADD16 RP1,RP3
    CALL __os_copy4
L_69:
; C ovl4_render.c:21  while(p<q && col<40){
    LDI16 RP0,1
    ADD16 RP0,RP3
    LDI16 RP1,17
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,5
    ADD16 RP0,RP3
    LDI16 RP1,21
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
    LDI16 RP0,1
    JR L_77
L_75:
    LDI16 RP0,0
    JR L_77
L_76:
    LDI16 RP0,0
L_77:
    POP16 RP3
    OR R0,R1
    BEQ L_72
; relaxed conditional jump
    LDXI R0,[RP3+12]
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
    JR L_73
L_72:
    LDI16 RP0,0
L_73:
    OR R0,R1
    BNE +3
    JMP L_71
; C ovl4_render.c:22  if(doc_edit && p==doc_pos)highlight=col;
    LD R0,[c_646F635F65646974]
    LDI R1,0
    OR R0,R1
    BEQ L_81
; relaxed conditional jump
    LDI16 RP0,1
    ADD16 RP0,RP3
    LDI16 RP1,25
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_646F635F706F73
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
    BLO L_83
    BNE L_84
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_83
    BNE L_84
    JR L_85
L_83:
    LDI16 RP0,0
    JR L_86
L_84:
    LDI16 RP0,0
    JR L_86
L_85:
    LDI16 RP0,1
L_86:
    POP16 RP3
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_82
L_81:
    LDI16 RP0,0
L_82:
    OR R0,R1
    BEQ L_79
; relaxed conditional jump
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI R1,0
    STXI [RP3+13],R0
L_79:
; C ovl4_render.c:23  c=doc_byte(p++);if(c==10||c==13)continue;row[col++]=(c>=32&&c<127)?c:c==9?32:46;
    LDI16 RP0,1
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP1,25
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP1,29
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
    LDI16 RP0,29
    ADD16 RP0,RP3
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_646F635F62797465
    ADJSP +4
    LDI R1,0
    STXI [RP3+11],R0
    LDXI R0,[RP3+11]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BEQ L_89
; relaxed conditional jump
    LDXI R0,[RP3+11]
    LDI R1,0
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_90
L_89:
    LDI16 RP0,1
L_90:
    OR R0,R1
    BEQ L_87
; relaxed conditional jump
    JMP L_70
L_87:
    LDI16 RP0,c_7669657765725F726F77
    PUSH16 RP0
    LDXI R0,[RP3+12]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+12],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+11]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BLT L_93
; relaxed conditional jump
    LDXI R0,[RP3+11]
    LDI R1,0
    LDI16 RP1,0x007F
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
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
    LDXI R0,[RP3+11]
    LDI R1,0
    JR L_92
L_91:
    LDXI R0,[RP3+11]
    LDI R1,0
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BNE L_95
; relaxed conditional jump
    LDI16 RP0,0x0020
    JR L_96
L_95:
    LDI16 RP0,0x002E
L_96:
L_92:
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_78:
L_70:
; C ovl4_render.c:21  while(p<q && col<40){
    JMP L_69
L_71:
L_68:
; C ovl4_render.c:25  if(doc_edit && p==doc_pos && col<40 && highlight==255)highlight=col;
    LD R0,[c_646F635F65646974]
    LDI R1,0
    OR R0,R1
    BEQ L_103
; relaxed conditional jump
    LDI16 RP0,1
    ADD16 RP0,RP3
    LDI16 RP1,17
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_646F635F706F73
    LDI16 RP1,21
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_105
    BNE L_106
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_105
    BNE L_106
    JR L_107
L_105:
    LDI16 RP0,0
    JR L_108
L_106:
    LDI16 RP0,0
    JR L_108
L_107:
    LDI16 RP0,1
L_108:
    POP16 RP3
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_104
L_103:
    LDI16 RP0,0
L_104:
    OR R0,R1
    BEQ L_101
; relaxed conditional jump
    LDXI R0,[RP3+12]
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
    JR L_102
L_101:
    LDI16 RP0,0
L_102:
    OR R0,R1
    BEQ L_99
; relaxed conditional jump
    LDXI R0,[RP3+13]
    LDI R1,0
    LDI16 RP1,0x00FF
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_100
L_99:
    LDI16 RP0,0
L_100:
    OR R0,R1
    BEQ L_97
; relaxed conditional jump
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI R1,0
    STXI [RP3+13],R0
L_97:
; C ovl4_render.c:26  p=q;
    LDI16 RP0,5
    ADD16 RP0,RP3
    LDI16 RP1,17
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP1,1
    ADD16 RP1,RP3
    CALL __os_copy4
L_67:
L_42:
; C ovl4_render.c:28  ahn8_text_write(0,y,0,row);
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDXI R0,[RP3+9]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,c_7669657765725F726F77
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C ovl4_render.c:29  if(highlight<40&&!shown){shown=1;mark[0]=row[highlight];mark[1]=0;ahn8_text_write(highlight,y,1,mark);}
    LDXI R0,[RP3+13]
    LDI R1,0
    LDI16 RP1,0x0028
    CMP16 RP0,RP1
    BGE L_111
; relaxed conditional jump
    LDXI R0,[RP3+14]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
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
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+14],R0
    LDI16 RP0,15
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_7669657765725F726F77
    LDXI R2,[RP3+13]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,15
    ADD16 RP0,RP3
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI R0,[RP3+13]
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+9]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,15
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
L_113:
L_109:
L_40:
L_38:
; C ovl4_render.c:14  for(y=3;y<27;++y){
    LDXI R0,[RP3+9]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+9],R0
    JMP L_37
L_39:
L_36:
; C ovl4_render.c:31  return p;
    LDI16 RP0,1
    ADD16 RP0,RP3
    LDI16 RP1,17
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDS16 RP1,[SP+4]
    CALL __os_copy4
    JR L_24
L_26:
    LDS16 RP1,[SP+4]
    LDI16 RP0,0
    STXI16 [RP1+0],RP0
    STXI16 [RP1+2],RP0
L_24:
    LDI16 RP1,41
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
__os_copy4:
    LDXI16 RP2,[RP0+0]
    STXI16 [RP1+0],RP2
    LDXI16 RP2,[RP0+2]
    STXI16 [RP1+2],RP2
    RET
