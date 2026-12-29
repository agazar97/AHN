; AHN-8 C relocatable module
.global c_61686E385F766964656F5F6D6F6465
.global c_61686E385F7672616D5F7772697465
.global c_61686E385F70616C657474655F736574
.global c_61686E385F7370726974655F736574
.section .bss
.section .text
__module_init:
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
L_2:
; C ahn8_hal.c:19  if(mode>7) return AHN8_INVALID;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BLS L_4
; relaxed conditional jump
    LDI16 RP0,0x0082
    JR L_1
L_4:
; C ahn8_hal.c:20  VCTRL=(uint8_t)mode; return AHN8_OK;
    LDI16 RP0,0xF100
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0000
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_61686E385F7672616D5F7772697465:
; C ahn8.h:78  uint16_t ahn8_vram_write(uint16_t address,const uint8_t *data,uint16_t count);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+6]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+4]
    STXI16 [RP3+2],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+4],RP0
L_7:
L_9:
; C ahn8_hal.c:25  if(count && (uint16_t)(count-1)>(uint16_t)(0xFFFF-address)) return AHN8_INVALID;
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    BEQ L_12
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    DEC16 RP0
    PUSH16 RP0
    LDI16 RP0,0xFFFF
    LDXI16 RP1,[RP3+0]
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHI +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_13
L_12:
    LDI16 RP0,0
L_13:
    OR R0,R1
    BEQ L_10
; relaxed conditional jump
    LDI16 RP0,0x0082
    JR L_6
L_10:
; C ahn8_hal.c:26  vaddr(address);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL fn_vaddr_35
    ADJSP +2
; C ahn8_hal.c:27  for(i=0;i<count;++i) VDATA=data[i];
    LDI16 RP0,0x0000
    STXI16 [RP3+6],RP0
    JR L_18
L_15:
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_16:
    LDXI16 RP0,[RP3+6]
    INC16 RP0
    STXI16 [RP3+6],RP0
L_18:
    LDXI16 RP0,[RP3+6]
    LDXI16 RP1,[RP3+4]
    CMP16 RP0,RP1
    BLO L_15
; relaxed conditional jump
L_17:
L_14:
; C ahn8_hal.c:28  return AHN8_OK;
    LDI16 RP0,0x0000
    JR L_6
L_8:
    LDI16 RP0,0
L_6:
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
L_20:
; C ahn8_hal.c:40  if(index>255 || rgb444>0xFFF) return AHN8_INVALID;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x00FF
    CMP16 RP0,RP1
    BHI L_24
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
    JR L_25
L_24:
    LDI16 RP0,1
L_25:
    OR R0,R1
    BEQ L_22
; relaxed conditional jump
    LDI16 RP0,0x0082
    JR L_19
L_22:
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
    JR L_19
L_21:
    LDI16 RP0,0
L_19:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_61686E385F7370726974655F736574:
; C ahn8.h:82  uint16_t ahn8_sprite_set(uint16_t index,int16_t x,int16_t y,uint16_t entry,uint16_t control);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+10]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+8]
    STXI16 [RP3+2],RP0
    LDS16 RP0,[SP+6]
    STXI16 [RP3+4],RP0
    LDS16 RP0,[SP+4]
    STXI16 [RP3+6],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+8],RP0
L_27:
; C ahn8_hal.c:56  if(index>=64 || control>3) return AHN8_INVALID;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0040
    CMP16 RP0,RP1
    BHS L_31
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHI +4
    LDI16 RP0,0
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
    LDI16 RP0,0x0082
    JR L_26
L_29:
; C ahn8_hal.c:57  vaddr(0xF600+(index<<3)); vword((uint16_t)x);vword((uint16_t)y);
    LDI16 RP0,0xF600
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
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
    CALL fn_vaddr_35
    ADJSP +2
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL fn_vword_36
    ADJSP +2
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    CALL fn_vword_36
    ADJSP +2
; C ahn8_hal.c:58  vword(entry);VDATA=(uint8_t)control;VDATA=0;
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    CALL fn_vword_36
    ADJSP +2
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:59  return AHN8_OK;
    LDI16 RP0,0x0000
    JR L_26
L_28:
    LDI16 RP0,0
L_26:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_vaddr_35:
; C ahn8_hal.c:9  static void vaddr(uint16_t addr)
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_34:
; C ahn8_hal.c:11  VINC=1; VADDRL=(uint8_t)addr; VADDRH=(uint8_t)(addr>>8);
    LDI16 RP0,0xF107
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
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
L_35:
    LDI16 RP0,0
L_33:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_vword_36:
; C ahn8_hal.c:13  static void vword(uint16_t value)
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BLO __frame_fault
; relaxed conditional jump
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_37:
; C ahn8_hal.c:15  VDATA=(uint8_t)value; VDATA=(uint8_t)(value>>8);
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_38:
    LDI16 RP0,0
L_36:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
