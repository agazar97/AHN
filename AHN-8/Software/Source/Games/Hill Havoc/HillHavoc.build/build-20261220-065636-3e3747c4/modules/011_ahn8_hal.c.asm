; AHN-8 C relocatable module
.global c_61686E385F6972715F696E7374616C6C
.global c_61686E385F6972715F6D61736B
.extern c_61686E385F62696F735F76657273696F6E
.global c_61686E385F766964656F5F6D6F6465
.global c_61686E385F70616C657474655F736574
.global c_61686E385F7363726F6C6C
.section .bss
.section .text
__module_init:
    RET

c_61686E385F6972715F696E7374616C6C:
; C ahn8.h:55  uint16_t ahn8_irq_install(uint16_t *table);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_2:
; C ahn8_hal.c:134  uint16_t address=(uint16_t)table, i, handler;
    LDXI16 RP0,[RP3+0]
    STXI16 [RP3+2],RP0
L_4:
L_5:
L_6:
; C ahn8_hal.c:135  if(ahn8_bios_version()<0x0103) return AHN8_INVALID;
    CALL c_61686E385F62696F735F76657273696F6E
    LDI16 RP1,0x0103
    CMP16 RP0,RP1
    BHS L_7
; relaxed conditional jump
    LDI16 RP0,0x0082
    JMP L_1
L_7:
; C ahn8_hal.c:136  if((*(volatile uint16_t *)0xF382)!=0) return AHN8_BUSY;
    LDI16 RP0,0xF382
    LDX16 RP0,[RP0]
    OR R0,R1
    BEQ L_9
; relaxed conditional jump
    LDI16 RP0,0x0083
    JMP L_1
L_9:
; C ahn8_hal.c:137  if(address!=0)
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BNE +3
    JMP L_11
; C ahn8_hal.c:139  if(address<0x8010 || address>0x9FF0) return AHN8_INVALID;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x8010
    CMP16 RP0,RP1
    BLO L_16
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x9FF0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHI +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_17
L_16:
    LDI16 RP0,1
L_17:
    OR R0,R1
    BEQ L_14
; relaxed conditional jump
    LDI16 RP0,0x0082
    JMP L_1
L_14:
; C ahn8_hal.c:140  for(i=0;i<8;++i)
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
L_19:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BHS L_21
; relaxed conditional jump
; C ahn8_hal.c:142  handler=table[i];
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+4]
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+6],RP0
; C ahn8_hal.c:143  if(handler!=0 && (handler<0x1000 || handler>=0x8000)) return AHN8_INVALID;
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_25
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x1000
    CMP16 RP0,RP1
    BLO L_27
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x8000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_28
L_27:
    LDI16 RP0,1
L_28:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_26
L_25:
    LDI16 RP0,0
L_26:
    OR R0,R1
    BEQ L_23
; relaxed conditional jump
    LDI16 RP0,0x0082
    JR L_1
L_23:
L_22:
L_20:
; C ahn8_hal.c:140  for(i=0;i<8;++i)
    LDXI16 RP0,[RP3+4]
    INC16 RP0
    STXI16 [RP3+4],RP0
    JMP L_19
L_21:
L_18:
L_13:
L_11:
; C ahn8_hal.c:146  (*(volatile uint16_t *)0x800E)=address;
    LDI16 RP0,0x800E
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    POP16 RP1
    STX16 [RP1],RP0
; C ahn8_hal.c:147  return AHN8_OK;
    LDI16 RP0,0x0000
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_61686E385F6972715F6D61736B:
; C ahn8.h:56  uint16_t ahn8_irq_mask(uint16_t mask);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_30:
; C ahn8_hal.c:151  if(mask>255) return AHN8_INVALID;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x00FF
    CMP16 RP0,RP1
    BLS L_32
; relaxed conditional jump
    LDI16 RP0,0x0082
    JR L_29
L_32:
; C ahn8_hal.c:152  (*(volatile uint8_t *)0xF383)=0;
    LDI16 RP0,0xF383
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:153  (*(volatile uint8_t *)0xF382)=(uint8_t)mask;
    LDI16 RP0,0xF382
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:154  return AHN8_OK;
    LDI16 RP0,0x0000
    JR L_29
L_31:
    LDI16 RP0,0
L_29:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_61686E385F766964656F5F6D6F6465:
; C ahn8.h:77  uint16_t ahn8_video_mode(uint16_t mode);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_35:
; C ahn8_hal.c:19  if(mode>7) return AHN8_INVALID;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BLS L_37
; relaxed conditional jump
    LDI16 RP0,0x0082
    JR L_34
L_37:
; C ahn8_hal.c:20  VCTRL=(uint8_t)mode; return AHN8_OK;
    LDI16 RP0,0xF100
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0000
    JR L_34
L_36:
    LDI16 RP0,0
L_34:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_61686E385F70616C657474655F736574:
; C ahn8.h:80  uint16_t ahn8_palette_set(uint16_t index,uint16_t rgb444);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_40:
; C ahn8_hal.c:40  if(index>255 || rgb444>0xFFF) return AHN8_INVALID;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x00FF
    CMP16 RP0,RP1
    BHI L_44
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0FFF
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHI +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_45
L_44:
    LDI16 RP0,1
L_45:
    OR R0,R1
    BEQ L_42
; relaxed conditional jump
    LDI16 RP0,0x0082
    JR L_39
L_42:
; C ahn8_hal.c:41  index=index<<1;
    LDXI16 RP0,[RP3+0]
    SHL R0
    RCL R1
    STXI16 [RP3+0],RP0
; C ahn8_hal.c:42  (*(volatile uint8_t *)0xF110)=(uint8_t)index;
    LDI16 RP0,0xF110
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:43  (*(volatile uint8_t *)0xF111)=(uint8_t)(index>>8);
    LDI16 RP0,0xF111
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:44  (*(volatile uint8_t *)0xF112)=(uint8_t)rgb444;
    LDI16 RP0,0xF112
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:45  (*(volatile uint8_t *)0xF112)=(uint8_t)(rgb444>>8);
    LDI16 RP0,0xF112
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:46  return AHN8_OK;
    LDI16 RP0,0x0000
    JR L_39
L_41:
    LDI16 RP0,0
L_39:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_61686E385F7363726F6C6C:
; C ahn8.h:83  uint16_t ahn8_scroll(uint16_t x,uint16_t y);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_47:
; C ahn8_hal.c:63  if(x>=512 || y>=512) return AHN8_INVALID;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BHS L_51
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_52
L_51:
    LDI16 RP0,1
L_52:
    OR R0,R1
    BEQ L_49
; relaxed conditional jump
    LDI16 RP0,0x0082
    JR L_46
L_49:
; C ahn8_hal.c:64  (*(volatile uint8_t *)0xF108)=(uint8_t)x;
    LDI16 RP0,0xF108
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:65  (*(volatile uint8_t *)0xF109)=(uint8_t)(x>>8);
    LDI16 RP0,0xF109
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:66  (*(volatile uint8_t *)0xF10A)=(uint8_t)y;
    LDI16 RP0,0xF10A
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:67  (*(volatile uint8_t *)0xF10B)=(uint8_t)(y>>8);
    LDI16 RP0,0xF10B
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:68  return AHN8_OK;
    LDI16 RP0,0x0000
    JR L_46
L_48:
    LDI16 RP0,0
L_46:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
