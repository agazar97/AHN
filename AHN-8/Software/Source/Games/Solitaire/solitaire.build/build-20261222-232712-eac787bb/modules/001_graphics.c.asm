; AHN-8 C relocatable module
.extern c_61686E385F776169745F76626C616E6B
.global c_6766785F696E6974
.global c_6766785F626567696E
.global c_6766785F74657874
.global c_6766785F70726573656E74
.global c_6766785F636C6561725F726567696F6E
.global c_6766785F70726573656E745F726567696F6E
.global c_6766785F63617264
.global c_6766785F73756974
.extern c_6766785F666C7573685F726F77
.section .bss
g_art_0:
.space 1280
g_desired_1280:
.space 2400
g_shown_3680:
.space 2400
g_first_frame_6080:
.space 1
.section .text
__module_init:
; C graphics.c:3  static const uint8_t art[] = {
    LDI16 RP0,g_art_0
    LDI16 RP1,init_0
    LDI16 RP2,1280
    PUSH16 RP3
L_1:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_1
    POP16 RP3
; C graphics.c:49  static uint8_t first_frame=1;
    LDI16 RP0,0x0001
    LDI R1,0
    ST [g_first_frame_6080+0],R0
    RET

c_6766785F696E6974:
; C graphics.h:4  void gfx_init(void);
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_3:
L_5:
L_6:
; C graphics.c:73  void gfx_init(void) { uint16_t i; uint8_t p; color(0,0,0x052); color(0,1,0xFFF); for(p=1;p<7;++p) { color(p,0,0x052); co
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0052
    PUSH16 RP0
    CALL fn_color_44
    ADJSP +6
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0FFF
    PUSH16 RP0
    CALL fn_color_44
    ADJSP +6
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_11
L_8:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0052
    PUSH16 RP0
    CALL fn_color_44
    ADJSP +6
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BEQ L_15
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_16
L_15:
    LDI16 RP0,1
L_16:
    OR R0,R1
    BEQ L_13
; relaxed conditional jump
    LDI16 RP0,0x0052
    JR L_14
L_13:
    LDI16 RP0,0x0FFF
L_14:
    PUSH16 RP0
    CALL fn_color_44
    ADJSP +6
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BEQ L_19
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_20
L_19:
    LDI16 RP0,1
L_20:
    OR R0,R1
    BEQ L_17
; relaxed conditional jump
    LDI16 RP0,0x0C11
    JR L_18
L_17:
    LDI16 RP0,0x0111
L_18:
    PUSH16 RP0
    CALL fn_color_44
    ADJSP +6
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BEQ L_25
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_26
L_25:
    LDI16 RP0,1
L_26:
    OR R0,R1
    BNE L_23
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0006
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
    LDI16 RP0,0x0FD4
    JR L_22
L_21:
    LDI16 RP0,0x0AAA
L_22:
    PUSH16 RP0
    CALL fn_color_44
    ADJSP +6
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0159
    PUSH16 RP0
    CALL fn_color_44
    ADJSP +6
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x07BE
    PUSH16 RP0
    CALL fn_color_44
    ADJSP +6
L_12:
L_9:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_11:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BGE +3
    JMP L_8
L_10:
L_7:
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0FFF
    PUSH16 RP0
    CALL fn_color_44
    ADJSP +6
    LDI16 RP0,0xF107
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xB600
    PUSH16 RP0
    CALL fn_addr_43
    ADJSP +2
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
    JR L_31
L_28:
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDI16 RP0,g_art_0
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_29:
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
L_31:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0500
    CMP16 RP0,RP1
    BLO L_28
; relaxed conditional jump
L_30:
L_27:
L_4:
    LDI16 RP0,0
L_2:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_6766785F626567696E:
; C graphics.h:5  void gfx_begin(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_33:
L_35:
; C graphics.c:51  void gfx_begin(void) { uint16_t i; for(i=0;i<1200;++i) desired[i]=32; }
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
    JR L_40
L_37:
    LDI16 RP0,g_desired_1280
    LDXI16 RP1,[RP3+0]
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    POP16 RP1
    STX16 [RP1],RP0
L_38:
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
L_40:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x04B0
    CMP16 RP0,RP1
    BLO L_37
; relaxed conditional jump
L_39:
L_36:
L_34:
    LDI16 RP0,0
L_32:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6766785F74657874:
; C graphics.h:6  void gfx_text(uint8_t x,uint8_t y,uint8_t p,const char *s);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+8]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+6]
    STXI [RP3+1],R0
    LDS16 RP0,[SP+4]
    STXI [RP3+2],R0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+3],RP0
L_42:
L_44:
L_45:
; C graphics.c:53  uint8_t c; uint16_t *d; uint16_t attr=(uint16_t)p<<9;
    LDXI R0,[RP3+2]
    LDI R1,0
    MOV R1,R0
    LDI R0,0
    SHL R0
    RCL R1
    STXI16 [RP3+8],RP0
L_46:
; C graphics.c:54  if(y>=30 || x>=40) return;
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x001E
    CMP16 RP0,RP1
    BGE L_49
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0028
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_50
L_49:
    LDI16 RP0,1
L_50:
    OR R0,R1
    BEQ L_47
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_41
L_47:
; C graphics.c:55  d=desired+(uint16_t)y*40+x;
    LDI16 RP0,g_desired_1280
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0028
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    STXI16 [RP3+6],RP0
; C graphics.c:56  while(x<40 && *s) { c=*s; ++s; if(c>=97 && c<=122) c-=32; if(c<32 || c>90) c=63; *d=attr+c; ++d; ++x; }
    JMP L_55
L_52:
    LDXI16 RP0,[RP3+3]
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+5],R0
    LDXI16 RP0,[RP3+3]
    INC16 RP0
    STXI16 [RP3+3],RP0
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x0061
    CMP16 RP0,RP1
    BLT L_59
; relaxed conditional jump
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x007A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_60
L_59:
    LDI16 RP0,0
L_60:
    OR R0,R1
    BEQ L_57
; relaxed conditional jump
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x0020
    SUB16 RP0,RP1
    LDI R1,0
    STXI [RP3+5],R0
L_57:
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BLT L_63
; relaxed conditional jump
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x005A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_64
L_63:
    LDI16 RP0,1
L_64:
    OR R0,R1
    BEQ L_61
; relaxed conditional jump
    LDI16 RP0,0x003F
    LDI R1,0
    STXI [RP3+5],R0
L_61:
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    LDXI R2,[RP3+5]
    LDI R3,0
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+6]
    INC16 RP0
    INC16 RP0
    STXI16 [RP3+6],RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_56:
L_53:
L_55:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0028
    CMP16 RP0,RP1
    BGE L_65
; relaxed conditional jump
    LDXI16 RP0,[RP3+3]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_66
L_65:
    LDI16 RP0,0
L_66:
    OR R0,R1
    BEQ +3
    JMP L_52
L_54:
L_51:
L_43:
    LDI16 RP0,0
L_41:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_6766785F70726573656E74:
; C graphics.h:7  void gfx_present(void);
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_68:
; C graphics.c:72  void gfx_present(void) { ahn8_wait_vblank(); gfx_present_region(0,0,40,30); first_frame=0; }
    CALL c_61686E385F776169745F76626C616E6B
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0028
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001E
    LDI R1,0
    PUSH16 RP0
    CALL c_6766785F70726573656E745F726567696F6E
    ADJSP +8
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_first_frame_6080+0],R0
L_69:
    LDI16 RP0,0
L_67:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

c_6766785F636C6561725F726567696F6E:
; C graphics.h:8  void gfx_clear_region(uint8_t x,uint8_t y,uint8_t w,uint8_t h);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+8]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+6]
    STXI [RP3+1],R0
    LDS16 RP0,[SP+4]
    STXI [RP3+2],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+3],R0
L_71:
L_73:
L_74:
; C graphics.c:59  uint8_t r,c; uint16_t *d=desired+(uint16_t)y*40+x,*q;
    LDI16 RP0,g_desired_1280
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0028
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    STXI16 [RP3+6],RP0
L_75:
L_76:
; C graphics.c:60  for(r=0;r<h;++r) { q=d; for(c=0;c<w;++c) { *q=32; ++q; } d+=40; }
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
    JR L_81
L_78:
    LDXI16 RP0,[RP3+6]
    STXI16 [RP3+8],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+5],R0
    JR L_87
L_84:
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    LDI16 RP0,0x0020
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+8]
    INC16 RP0
    INC16 RP0
    STXI16 [RP3+8],RP0
L_88:
L_85:
    LDXI R0,[RP3+5]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+5],R0
L_87:
    LDXI R0,[RP3+5]
    LDI R1,0
    LDXI R2,[RP3+2]
    LDI R3,0
    CMP16 RP0,RP1
    BLT L_84
; relaxed conditional jump
L_86:
L_83:
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0050
    ADD16 RP0,RP1
    STXI16 [RP3+6],RP0
L_82:
L_79:
    LDXI R0,[RP3+4]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
L_81:
    LDXI R0,[RP3+4]
    LDI R1,0
    LDXI R2,[RP3+3]
    LDI R3,0
    CMP16 RP0,RP1
    BLT L_78
; relaxed conditional jump
L_80:
L_77:
L_72:
    LDI16 RP0,0
L_70:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_6766785F70726573656E745F726567696F6E:
; C graphics.h:9  void gfx_present_region(uint8_t x,uint8_t y,uint8_t w,uint8_t h);
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+8]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+6]
    STXI [RP3+1],R0
    LDS16 RP0,[SP+4]
    STXI [RP3+2],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+3],R0
L_90:
L_92:
; C graphics.c:65  uint8_t r; uint16_t i=(uint16_t)y*40+x;
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0028
    CALL __mul
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    STXI16 [RP3+5],RP0
L_93:
; C graphics.c:66  uint16_t a=0xD600+((uint16_t)y<<7)+((uint16_t)x<<1),bytes=(uint16_t)w<<1;
    LDI16 RP0,0xD600
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+7],RP0
L_94:
    LDXI R0,[RP3+2]
    LDI R1,0
    SHL R0
    RCL R1
    STXI16 [RP3+9],RP0
L_95:
; C graphics.c:67  if(!w || !h) return;
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_98
; relaxed conditional jump
    LDXI R0,[RP3+3]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_99
L_98:
    LDI16 RP0,1
L_99:
    OR R0,R1
    BEQ L_96
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_89
L_96:
; C graphics.c:68  REG(0xF107)=1;
    LDI16 RP0,0xF107
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C graphics.c:69  for(r=0;r<h;++r) { gfx_flush_row(desired+i,shown+i,a,bytes,first_frame); i+=40; a+=128; }
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
    JR L_104
L_101:
    LDI16 RP0,g_desired_1280
    LDXI16 RP1,[RP3+5]
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_shown_3680
    LDXI16 RP1,[RP3+5]
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    PUSH16 RP0
    LDXI16 RP0,[RP3+9]
    PUSH16 RP0
    LD R0,[g_first_frame_6080]
    LDI R1,0
    PUSH16 RP0
    CALL c_6766785F666C7573685F726F77
    ADJSP +10
    LDXI16 RP0,[RP3+5]
    LDI16 RP1,0x0028
    ADD16 RP0,RP1
    STXI16 [RP3+5],RP0
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x0080
    ADD16 RP0,RP1
    STXI16 [RP3+7],RP0
L_105:
L_102:
    LDXI R0,[RP3+4]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
L_104:
    LDXI R0,[RP3+4]
    LDI R1,0
    LDXI R2,[RP3+3]
    LDI R3,0
    CMP16 RP0,RP1
    BLT L_101
; relaxed conditional jump
L_103:
L_100:
L_91:
    LDI16 RP0,0
L_89:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

c_6766785F63617264:
; C graphics.h:10  void gfx_card(uint8_t x,uint8_t y,uint8_t c,uint8_t mark,uint8_t full);
    LDI16 RP1,13
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+10]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+8]
    STXI [RP3+1],R0
    LDS16 RP0,[SP+6]
    STXI [RP3+2],R0
    LDS16 RP0,[SP+4]
    STXI [RP3+3],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+4],R0
L_107:
; C graphics.c:77  uint8_t p=1,b=0,s=0,r=0; uint16_t *d,attr;
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+5],R0
L_109:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+6],R0
L_110:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+7],R0
L_111:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+8],R0
L_112:
L_113:
L_114:
; C graphics.c:78  if(c==255) p=mark?6:5;
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x00FF
    CMP16 RP0,RP1
    BNE L_115
; relaxed conditional jump
    LDXI R0,[RP3+3]
    LDI R1,0
    OR R0,R1
    BEQ L_117
; relaxed conditional jump
    LDI16 RP0,0x0006
    JR L_118
L_117:
    LDI16 RP0,0x0005
L_118:
    LDI R1,0
    STXI [RP3+5],R0
    JMP L_116
L_115:
; C graphics.c:79  else if(c==254) { p=mark?3:1; b=31; }
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x00FE
    CMP16 RP0,RP1
    BNE L_119
; relaxed conditional jump
    LDXI R0,[RP3+3]
    LDI R1,0
    OR R0,R1
    BEQ L_122
; relaxed conditional jump
    LDI16 RP0,0x0003
    JR L_123
L_122:
    LDI16 RP0,0x0001
L_123:
    LDI R1,0
    STXI [RP3+5],R0
    LDI16 RP0,0x001F
    LDI R1,0
    STXI [RP3+6],R0
L_121:
    JMP L_120
L_119:
; C graphics.c:82  r=c;
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    STXI [RP3+8],R0
; C graphics.c:83  if(c>=39) { s=3; r=c-39; }
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0027
    CMP16 RP0,RP1
    BLT L_125
; relaxed conditional jump
    LDI16 RP0,0x0003
    LDI R1,0
    STXI [RP3+7],R0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0027
    SUB16 RP0,RP1
    LDI R1,0
    STXI [RP3+8],R0
L_127:
    JR L_126
L_125:
; C graphics.c:84  else if(c>=26) { s=2; r=c-26; }
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x001A
    CMP16 RP0,RP1
    BLT L_128
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    STXI [RP3+7],R0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x001A
    SUB16 RP0,RP1
    LDI R1,0
    STXI [RP3+8],R0
L_130:
    JR L_129
L_128:
; C graphics.c:85  else if(c>=13) { s=1; r=c-13; }
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    BLT L_131
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+7],R0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x000D
    SUB16 RP0,RP1
    LDI R1,0
    STXI [RP3+8],R0
L_133:
L_131:
L_129:
L_126:
; C graphics.c:86  p=1+(s&1); if(mark) p+=2;
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDXI R0,[RP3+7]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    STXI [RP3+5],R0
    LDXI R0,[RP3+3]
    LDI R1,0
    OR R0,R1
    BEQ L_134
; relaxed conditional jump
    LDXI R0,[RP3+5]
    LDI R1,0
    INC16 RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+5],R0
L_134:
L_124:
L_120:
L_116:
; C graphics.c:88  attr=256+((uint16_t)p<<9);
    LDI16 RP0,0x0100
    PUSH16 RP0
    LDXI R0,[RP3+5]
    LDI R1,0
    MOV R1,R0
    LDI R0,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+11],RP0
; C graphics.c:89  d=desired+(uint16_t)y*40+x;
    LDI16 RP0,g_desired_1280
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0028
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    STXI16 [RP3+9],RP0
; C graphics.c:90  d[0]=attr+b; d[3]=attr+b+1;
    LDXI16 RP0,[RP3+9]
    PUSH16 RP0
    LDXI16 RP0,[RP3+11]
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+9]
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+11]
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    INC16 RP0
    POP16 RP1
    STX16 [RP1],RP0
; C graphics.c:91  if(c<52) { d[1]=attr+14+r; d[2]=attr+27+s; }
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0034
    CMP16 RP0,RP1
    BGE L_136
; relaxed conditional jump
    LDXI16 RP0,[RP3+9]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDXI16 RP0,[RP3+11]
    LDI16 RP1,0x000E
    ADD16 RP0,RP1
    LDXI R2,[RP3+8]
    LDI R3,0
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+9]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+11]
    LDI16 RP1,0x001B
    ADD16 RP0,RP1
    LDXI R2,[RP3+7]
    LDI R3,0
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
L_138:
    JR L_137
L_136:
; C graphics.c:92  else { d[1]=attr+b+2; d[2]=attr+b+2; }
    LDXI16 RP0,[RP3+9]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDXI16 RP0,[RP3+11]
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    INC16 RP0
    INC16 RP0
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+9]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+11]
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    INC16 RP0
    INC16 RP0
    POP16 RP1
    STX16 [RP1],RP0
L_139:
L_137:
; C graphics.c:93  if(full) {
    LDXI R0,[RP3+4]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_140
; C graphics.c:94  d+=40; d[0]=attr+b+3; d[3]=attr+b+4; d[1]=attr+b+5; d[2]=attr+(c<52?10+s:b+5);
    LDXI16 RP0,[RP3+9]
    LDI16 RP1,0x0050
    ADD16 RP0,RP1
    STXI16 [RP3+9],RP0
    LDXI16 RP0,[RP3+9]
    PUSH16 RP0
    LDXI16 RP0,[RP3+11]
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+9]
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+11]
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+9]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDXI16 RP0,[RP3+11]
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x0005
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+9]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+11]
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0034
    CMP16 RP0,RP1
    BGE L_143
; relaxed conditional jump
    LDI16 RP0,0x000A
    LDXI R2,[RP3+7]
    LDI R3,0
    ADD16 RP0,RP1
    JR L_144
L_143:
    LDXI R0,[RP3+6]
    LDI R1,0
    LDI16 RP1,0x0005
    ADD16 RP0,RP1
L_144:
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
; C graphics.c:95  d+=40; d[0]=attr+b+6; d[3]=attr+b+7; d[1]=attr+b+8; d[2]=attr+b+8;
    LDXI16 RP0,[RP3+9]
    LDI16 RP1,0x0050
    ADD16 RP0,RP1
    STXI16 [RP3+9],RP0
    LDXI16 RP0,[RP3+9]
    PUSH16 RP0
    LDXI16 RP0,[RP3+11]
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+9]
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+11]
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x0007
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+9]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDXI16 RP0,[RP3+11]
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+9]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+11]
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
L_142:
L_140:
L_108:
    LDI16 RP0,0
L_106:
    LDI16 RP1,13
    ADD16 RP3,RP1
    RET

c_6766785F73756974:
; C graphics.h:11  void gfx_suit(uint8_t x,uint8_t y,uint8_t suit);
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+6]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+4]
    STXI [RP3+1],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+2],R0
L_146:
; C graphics.c:74  void gfx_suit(uint8_t x,uint8_t y,uint8_t suit) { tile(x,y,10+suit,5); }
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000A
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    CALL fn_tile_45
    ADJSP +8
L_147:
    LDI16 RP0,0
L_145:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_addr_43:
; C graphics.c:45  static void addr(uint16_t a) { REG(0xF104)=(uint8_t)a; REG(0xF105)=(uint8_t)(a>>8); }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_149:
    LDI16 RP0,0xF104
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF105
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_150:
    LDI16 RP0,0
L_148:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_color_44:
; C graphics.c:46  static void color(uint8_t bank,uint8_t index,uint16_t rgb) { uint16_t a=(uint16_t)bank*32+(uint16_t)index*2; REG(0xF110)
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+6]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+4]
    STXI [RP3+1],R0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_152:
    LDXI R0,[RP3+0]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+4],RP0
L_154:
    LDI16 RP0,0xF110
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF111
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF112
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF112
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_153:
    LDI16 RP0,0
L_151:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_tile_45:
; C graphics.c:50  static void tile(uint8_t x,uint8_t y,uint8_t t,uint8_t p) { if(x<40 && y<30) desired[(uint16_t)y*40+x]=(uint16_t)t+((uin
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+8]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+6]
    STXI [RP3+1],R0
    LDS16 RP0,[SP+4]
    STXI [RP3+2],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+3],R0
L_156:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0028
    CMP16 RP0,RP1
    BGE L_160
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x001E
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_161
L_160:
    LDI16 RP0,0
L_161:
    OR R0,R1
    BEQ L_158
; relaxed conditional jump
    LDI16 RP0,g_desired_1280
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0028
    CALL __mul
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    MOV R1,R0
    LDI R0,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
L_158:
L_157:
    LDI16 RP0,0
L_155:
    LDI16 RP1,12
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
init_0:
    .byte 3,51,51,51,49,17,17,17,49,17,17,17,49,17,17,17
    .byte 49,17,17,17,49,17,17,17,49,17,17,17,49,17,17,17
    .byte 51,51,51,48,17,17,17,19,17,17,17,19,17,17,17,19
    .byte 17,17,17,19,17,17,17,19,17,17,17,19,17,17,17,19
    .byte 51,51,51,51,17,17,17,17,17,17,17,17,17,17,17,17
    .byte 17,17,17,17,17,17,17,17,17,17,17,17,17,17,17,17
    .byte 49,17,17,17,49,17,17,17,49,17,17,17,49,17,17,17
    .byte 49,17,17,17,49,17,17,17,49,17,17,17,49,17,17,17
    .byte 17,17,17,19,17,17,17,19,17,17,17,19,17,17,17,19
    .byte 17,17,17,19,17,17,17,19,17,17,17,19,17,17,17,19
    .byte 17,17,17,17,17,17,17,17,17,17,17,17,17,17,17,17
    .byte 17,17,17,17,17,17,17,17,17,17,17,17,17,17,17,17
    .byte 49,17,17,17,49,17,17,17,49,17,17,17,49,17,17,17
    .byte 49,17,17,17,49,17,17,17,49,17,17,17,3,51,51,51
    .byte 17,17,17,19,17,17,17,19,17,17,17,19,17,17,17,19
    .byte 17,17,17,19,17,17,17,19,17,17,17,19,51,51,51,48
    .byte 17,17,17,17,17,17,17,17,17,17,17,17,17,17,17,17
    .byte 17,17,17,17,17,17,17,17,17,17,17,17,51,51,51,51
    .byte 84,68,84,68,69,69,69,69,68,84,68,84,69,69,69,69
    .byte 84,68,84,68,69,69,69,69,68,84,68,84,69,69,69,69
    .byte 17,17,17,17,17,18,17,17,17,34,33,17,18,34,34,17
    .byte 18,34,34,17,17,18,17,17,17,34,33,17,17,17,17,17
    .byte 17,17,17,17,17,33,33,17,18,34,34,17,18,34,34,17
    .byte 17,34,33,17,17,18,17,17,17,17,17,17,17,17,17,17
    .byte 17,17,17,17,17,18,17,17,17,34,33,17,18,18,18,17
    .byte 18,34,34,17,17,18,17,17,17,34,33,17,17,17,17,17
    .byte 17,17,17,17,17,18,17,17,17,34,33,17,18,34,34,17
    .byte 17,34,33,17,17,18,17,17,17,17,17,17,17,17,17,17
    .byte 51,51,51,51,17,17,17,17,17,34,33,17,18,17,18,17
    .byte 18,34,34,17,18,17,18,17,18,17,18,17,17,17,17,17
    .byte 51,51,51,51,17,17,17,17,17,34,33,17,18,17,18,17
    .byte 17,18,33,17,17,33,17,17,18,34,34,17,17,17,17,17
    .byte 51,51,51,51,17,17,17,17,18,34,33,17,17,17,18,17
    .byte 17,34,33,17,17,17,18,17,18,34,33,17,17,17,17,17
    .byte 51,51,51,51,17,17,17,17,18,17,33,17,18,17,33,17
    .byte 18,34,34,17,17,17,33,17,17,17,33,17,17,17,17,17
    .byte 51,51,51,51,17,17,17,17,18,34,34,17,18,17,17,17
    .byte 18,34,33,17,17,17,18,17,18,34,33,17,17,17,17,17
    .byte 51,51,51,51,17,17,17,17,17,34,34,17,18,17,17,17
    .byte 18,34,33,17,18,17,18,17,17,34,33,17,17,17,17,17
    .byte 51,51,51,51,17,17,17,17,18,34,34,17,17,17,33,17
    .byte 17,18,17,17,17,33,17,17,17,33,17,17,17,17,17,17
    .byte 51,51,51,51,17,17,17,17,17,34,33,17,18,17,18,17
    .byte 17,34,33,17,18,17,18,17,17,34,33,17,17,17,17,17
    .byte 51,51,51,51,17,17,17,17,17,34,33,17,18,17,18,17
    .byte 17,34,34,17,17,17,18,17,18,34,33,17,17,17,17,17
    .byte 51,51,51,51,17,17,17,17,18,18,34,17,18,18,18,17
    .byte 18,18,18,17,18,18,18,17,18,18,34,17,17,17,17,17
    .byte 51,51,51,51,17,17,17,17,17,18,34,17,17,17,33,17
    .byte 17,17,33,17,18,17,33,17,17,34,17,17,17,17,17,17
    .byte 51,51,51,51,17,17,17,17,17,34,33,17,18,17,18,17
    .byte 18,17,18,17,18,18,18,17,17,34,34,17,17,17,17,17
    .byte 51,51,51,51,17,17,17,17,18,17,33,17,18,18,17,17
    .byte 18,33,17,17,18,18,17,17,18,17,33,17,17,17,17,17
    .byte 51,51,51,51,17,18,17,17,17,34,33,17,18,34,34,17
    .byte 18,34,34,17,17,18,17,17,17,34,33,17,17,17,17,17
    .byte 51,51,51,51,17,33,33,17,18,34,34,17,18,34,34,17
    .byte 17,34,33,17,17,18,17,17,17,17,17,17,17,17,17,17
    .byte 51,51,51,51,17,18,17,17,17,34,33,17,18,18,18,17
    .byte 18,34,34,17,17,18,17,17,17,34,33,17,17,17,17,17
    .byte 51,51,51,51,17,18,17,17,17,34,33,17,18,34,34,17
    .byte 17,34,33,17,17,18,17,17,17,17,17,17,17,17,17,17
    .byte 3,51,51,51,52,69,68,69,52,84,68,84,53,68,69,68
    .byte 52,68,84,68,52,69,68,69,52,84,68,84,53,68,69,68
    .byte 51,51,51,48,68,69,68,67,68,84,68,83,69,68,69,67
    .byte 84,68,84,67,68,69,68,67,68,84,68,83,69,68,69,67
    .byte 51,51,51,51,68,69,68,69,68,84,68,84,69,68,69,68
    .byte 84,68,84,68,68,69,68,69,68,84,68,84,69,68,69,68
    .byte 52,68,84,68,52,69,68,69,52,84,68,84,53,68,69,68
    .byte 52,68,84,68,52,69,68,69,52,84,68,84,53,68,69,68
    .byte 84,68,84,67,68,69,68,67,68,84,68,83,69,68,69,67
    .byte 84,68,84,67,68,69,68,67,68,84,68,83,69,68,69,67
    .byte 84,68,84,68,68,69,68,69,68,84,68,84,69,68,69,68
    .byte 84,68,84,68,68,69,68,69,68,84,68,84,69,68,69,68
    .byte 52,68,84,68,52,69,68,69,52,84,68,84,53,68,69,68
    .byte 52,68,84,68,52,69,68,69,52,84,68,84,3,51,51,51
    .byte 84,68,84,67,68,69,68,67,68,84,68,83,69,68,69,67
    .byte 84,68,84,67,68,69,68,67,68,84,68,83,51,51,51,48
    .byte 84,68,84,68,68,69,68,69,68,84,68,84,69,68,69,68
    .byte 84,68,84,68,68,69,68,69,68,84,68,84,51,51,51,51
