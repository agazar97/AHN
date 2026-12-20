; AHN-8 C relocatable module
.extern c_61686E385F746578745F7772697465
.extern c_61686E385F62616E6B5F72656164
.extern c_726561645F736563746F72
.global c_6878
.global c_68657834
.global c_636C656172726F77
.global c_72656E646572
.extern c_7472616E73666572
.extern c_646174615F7374617274
.extern c_7669657765725F726573756C74
.extern c_7669657765725F726F77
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
; C ovl5_view_render.c:11  char hx(uint8_t n) { if(n<10) return 48+n; return 55+n; }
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
    LDI R1,0
    JR L_1
L_4:
    LDI16 RP0,0x0037
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_68657834:
; C ovl5_view_render.c:12  void hex4(uint8_t p,uint16_t n) { uint8_t i; for(i=0;i<4;++i) { row[p+3-i]=hx(n&15); n>>=4; } }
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
; C ovl5_view_render.c:13  void clearrow(void) { uint8_t i; for(i=0;i<40;++i) row[i]=32; row[40]=0; }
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

fn_printable_88:
; C ovl5_view_render.c:14  static uint8_t printable(uint8_t c) { if(c>=32 && c<127) return c; return 46; }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_25:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BLT L_29
; relaxed conditional jump
    LDXI R0,[RP3+0]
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
    JR L_30
L_29:
    LDI16 RP0,0
L_30:
    OR R0,R1
    BEQ L_27
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    JR L_24
L_27:
    LDI16 RP0,0x002E
    LDI R1,0
    JR L_24
L_26:
    LDI16 RP0,0
L_24:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_72656E646572:
; C ovl5_view_render.c:16  void render(uint16_t page,uint16_t total,uint16_t tail,uint8_t mode) {
    LDI16 RP1,32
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
    STXI16 [RP3+4],RP0
    LDS16 RP0,[SP+2]
    STXI [RP3+6],R0
L_32:
L_34:
L_35:
L_36:
L_37:
L_38:
L_39:
L_40:
L_41:
L_42:
; C ovl5_view_render.c:18  for(y=2;y<28;++y) { clearrow(); ahn8_text_write(0,y,0,row); }
    LDI16 RP0,0x0002
    LDI R1,0
    STXI [RP3+21],R0
L_44:
    LDXI R0,[RP3+21]
    LDI R1,0
    LDI16 RP1,0x001C
    CMP16 RP0,RP1
    BGE L_46
; relaxed conditional jump
    CALL c_636C656172726F77
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDXI R0,[RP3+21]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,c_7669657765725F726F77
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
L_47:
L_45:
    LDXI R0,[RP3+21]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+21],R0
    JR L_44
L_46:
L_43:
; C ovl5_view_render.c:19  clearrow(); hex4(0,page>>9); hex4(4,page<<7); ahn8_text_write(0,1,2,row);
    CALL c_636C656172726F77
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    MOV R0,R1
    LDI R1,0
    SHR R1
    RCR R0
    PUSH16 RP0
    CALL c_68657834
    ADJSP +4
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI R2,7
L_48:
    SHL R0
    RCL R1
    DEC R2
    BNE L_48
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
; C ovl5_view_render.c:20  if(!total) { ahn8_text_write(0,3,2,"EMPTY FILE"); return; }
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_49
; relaxed conditional jump
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,str_0
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
    LDI16 RP0,0
    JMP L_31
L_51:
L_49:
; C ovl5_view_render.c:21  viewer_result=ahn8_bank_read(24,(page>>2)<<2,(uint8_t *)&cl,4);
    LDI16 RP0,0x0018
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    PUSH16 RP0
    LDI16 RP0,17
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0004
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F72656164
    ADJSP +8
    ST16 [c_7669657765725F726573756C74+0],RP0
; C ovl5_view_render.c:22  if(!viewer_result)viewer_result=read_sector(data_start+cl-2,transfer);
    LD16 RP0,[c_7669657765725F726573756C74]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_52
; relaxed conditional jump
    LDI16 RP0,c_646174615F7374617274
    LDI16 RP1,24
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,17
    ADD16 RP0,RP3
    LDI16 RP1,28
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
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
    LDI16 RP2,2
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
    LDI16 RP0,c_7472616E73666572
    PUSH16 RP0
    CALL c_726561645F736563746F72
    ADJSP +6
    ST16 [c_7669657765725F726573756C74+0],RP0
L_52:
; C ovl5_view_render.c:23  if(viewer_result) { clearrow(); hex4(0,viewer_result); ahn8_text_write(0,3,2,"READ ERROR"); ahn8_text_write(0,4,2,row); 
    LD16 RP0,[c_7669657765725F726573756C74]
    OR R0,R1
    BEQ L_54
; relaxed conditional jump
    CALL c_636C656172726F77
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[c_7669657765725F726573756C74]
    PUSH16 RP0
    CALL c_68657834
    ADJSP +4
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,str_1
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0004
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,c_7669657765725F726F77
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
    LDI16 RP0,0
    JMP L_31
L_56:
L_54:
; C ovl5_view_render.c:24  base=(page&3)<<7; n=128;
    LDXI16 RP0,[RP3+0]
    ANDI R0,3
    LDI R1,0
    LDI R2,7
L_57:
    SHL R0
    RCL R1
    DEC R2
    BNE L_57
    STXI16 [RP3+7],RP0
    LDI16 RP0,0x0080
    STXI16 [RP3+11],RP0
; C ovl5_view_render.c:25  if(page==total-1) n=tail;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    DEC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BNE L_58
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    STXI16 [RP3+11],RP0
L_58:
; C ovl5_view_render.c:26  if(mode) {
    LDXI R0,[RP3+6]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_60
; C ovl5_view_render.c:27  for(y=0;y<16;++y) {
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+21],R0
L_64:
    LDXI R0,[RP3+21]
    LDI R1,0
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    BLT +3
    JMP L_66
; C ovl5_view_render.c:28  clearrow(); off=(uint16_t)y*8; if(off>=n) break;
    CALL c_636C656172726F77
    LDXI R0,[RP3+21]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    STXI16 [RP3+9],RP0
    LDXI16 RP0,[RP3+9]
    LDXI16 RP1,[RP3+11]
    CMP16 RP0,RP1
    BLO L_68
; relaxed conditional jump
    JMP L_66
L_68:
; C ovl5_view_render.c:29  hex4(0,page>>9); hex4(4,(page<<7)+off);
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    MOV R0,R1
    LDI R1,0
    SHR R1
    RCR R0
    PUSH16 RP0
    CALL c_68657834
    ADJSP +4
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI R2,7
L_70:
    SHL R0
    RCL R1
    DEC R2
    BNE L_70
    LDXI16 RP1,[RP3+9]
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_68657834
    ADJSP +4
; C ovl5_view_render.c:30  for(k=0;k<8;++k) if(off+k<n) { c=transfer[base+off+k]; row[8+k*3]=hx(c>>4); row[9+k*3]=hx(c&15); row[32+k]=printable(c);
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+22],R0
L_72:
    LDXI R0,[RP3+22]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT +3
    JMP L_74
    LDXI16 RP0,[RP3+9]
    LDXI R2,[RP3+22]
    LDI R3,0
    ADD16 RP0,RP1
    LDXI16 RP1,[RP3+11]
    CMP16 RP0,RP1
    BLO +3
    JMP L_75
    LDI16 RP0,c_7472616E73666572
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    LDXI16 RP1,[RP3+9]
    ADD16 RP0,RP1
    LDXI R2,[RP3+22]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+23],R0
    LDI16 RP0,c_7669657765725F726F77
    PUSH16 RP0
    LDI16 RP0,0x0008
    PUSH16 RP0
    LDXI R0,[RP3+22]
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
    LDXI R0,[RP3+23]
    LDI R1,0
    LDI R2,4
L_78:
    SAR R1
    RCR R0
    DEC R2
    BNE L_78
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
    LDXI R0,[RP3+22]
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
    LDXI R0,[RP3+23]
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
    LDXI R2,[RP3+22]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+23]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_printable_88
    ADJSP +2
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_77:
L_75:
L_73:
    LDXI R0,[RP3+22]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+22],R0
    JMP L_72
L_74:
L_71:
; C ovl5_view_render.c:31  row[40]=0; ahn8_text_write(0,y+3,0,row);
    LDI16 RP0,c_7669657765725F726F77
    LDI16 RP1,0x0028
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDXI R0,[RP3+21]
    LDI R1,0
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,c_7669657765725F726F77
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
L_67:
L_65:
; C ovl5_view_render.c:27  for(y=0;y<16;++y) {
    LDXI R0,[RP3+21]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+21],R0
    JMP L_64
L_66:
L_63:
L_62:
    JMP L_61
L_60:
; C ovl5_view_render.c:34  y=3; k=0; clearrow();
    LDI16 RP0,0x0003
    LDI R1,0
    STXI [RP3+21],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+22],R0
    CALL c_636C656172726F77
; C ovl5_view_render.c:35  for(i=0;i<n;++i) {
    LDI16 RP0,0x0000
    STXI16 [RP3+13],RP0
L_81:
    LDXI16 RP0,[RP3+13]
    LDXI16 RP1,[RP3+11]
    CMP16 RP0,RP1
    BLO +3
    JMP L_83
; C ovl5_view_render.c:36  c=transfer[base+i]; if(c==13) continue;
    LDI16 RP0,c_7472616E73666572
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    LDXI16 RP1,[RP3+13]
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+23],R0
    LDXI R0,[RP3+23]
    LDI R1,0
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    BNE L_85
; relaxed conditional jump
    JMP L_82
L_85:
; C ovl5_view_render.c:37  if(c==10 || k==40) { ahn8_text_write(0,y,0,row); ++y; k=0; clearrow(); if(y==27) { ahn8_text_write(0,27,2,"MORE LINE BRE
    LDXI R0,[RP3+23]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BEQ L_89
; relaxed conditional jump
    LDXI R0,[RP3+22]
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
    JR L_90
L_89:
    LDI16 RP0,1
L_90:
    OR R0,R1
    BNE +3
    JMP L_87
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDXI R0,[RP3+21]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,c_7669657765725F726F77
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
    LDXI R0,[RP3+21]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+21],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+22],R0
    CALL c_636C656172726F77
    LDXI R0,[RP3+21]
    LDI R1,0
    LDI16 RP1,0x001B
    CMP16 RP0,RP1
    BNE L_92
; relaxed conditional jump
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x001B
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,str_2
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
    LDI16 RP0,0
    JMP L_31
L_94:
L_92:
    LDXI R0,[RP3+23]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BNE L_95
; relaxed conditional jump
    JR L_82
L_95:
L_91:
L_87:
; C ovl5_view_render.c:38  if(c==9) c=32; row[k++]=printable(c);
    LDXI R0,[RP3+23]
    LDI R1,0
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BNE L_97
; relaxed conditional jump
    LDI16 RP0,0x0020
    LDI R1,0
    STXI [RP3+23],R0
L_97:
    LDI16 RP0,c_7669657765725F726F77
    PUSH16 RP0
    LDXI R0,[RP3+22]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+22],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+23]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_printable_88
    ADJSP +2
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_84:
L_82:
; C ovl5_view_render.c:35  for(i=0;i<n;++i) {
    LDXI16 RP0,[RP3+13]
    INC16 RP0
    STXI16 [RP3+13],RP0
    JMP L_81
L_83:
L_80:
; C ovl5_view_render.c:40  ahn8_text_write(0,y,0,row);
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDXI R0,[RP3+21]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,c_7669657765725F726F77
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
L_79:
L_61:
L_33:
    LDI16 RP0,0
L_31:
    LDI16 RP1,32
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
str_0:
    .byte 69,77,80,84,89,32,70,73,76,69,0
str_1:
    .byte 82,69,65,68,32,69,82,82,79,82,0
str_2:
    .byte 77,79,82,69,32,76,73,78,69,32,66,82,69,65,75,83
    .byte 58,32,85,83,69,32,72,69,88,32,77,79,68,69,0
