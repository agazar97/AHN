; AHN-8 C relocatable module
.extern c_61686E385F6D696C6C6973
.global c_61686E385F776169745F76626C616E6B
.section .bss
.section .text
__module_init:
    RET

c_61686E385F776169745F76626C616E6B:
; C ahn8.h:85  uint16_t ahn8_wait_vblank(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
; C ahn8_hal.c:80  uint16_t start=ahn8_millis();
    CALL c_61686E385F6D696C6C6973
    STXI16 [RP3+0],RP0
L_4:
; C ahn8_hal.c:81  while((*(volatile uint8_t *)0xF101)&1)
    JR L_9
L_6:
; C ahn8_hal.c:82  if((uint16_t)(ahn8_millis()-start)>=100) return AHN8_POLL_TIMEOUT;
    CALL c_61686E385F6D696C6C6973
    LDXI16 RP1,[RP3+0]
    SUB16 RP0,RP1
    LDI16 RP1,0x0064
    CMP16 RP0,RP1
    BLO L_10
; relaxed conditional jump
    LDI16 RP0,0x0080
    JR L_1
L_10:
L_7:
L_9:
; C ahn8_hal.c:81  while((*(volatile uint8_t *)0xF101)&1)
    LDI16 RP0,0xF101
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    OR R0,R1
    BNE L_6
; relaxed conditional jump
L_8:
L_5:
; C ahn8_hal.c:83  while(!((*(volatile uint8_t *)0xF101)&1))
    JR L_16
L_13:
; C ahn8_hal.c:84  if((uint16_t)(ahn8_millis()-start)>=100) return AHN8_POLL_TIMEOUT;
    CALL c_61686E385F6D696C6C6973
    LDXI16 RP1,[RP3+0]
    SUB16 RP0,RP1
    LDI16 RP1,0x0064
    CMP16 RP0,RP1
    BLO L_17
; relaxed conditional jump
    LDI16 RP0,0x0080
    JR L_1
L_17:
L_14:
L_16:
; C ahn8_hal.c:83  while(!((*(volatile uint8_t *)0xF101)&1))
    LDI16 RP0,0xF101
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_13
; relaxed conditional jump
L_15:
L_12:
; C ahn8_hal.c:85  return AHN8_OK;
    LDI16 RP0,0x0000
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
