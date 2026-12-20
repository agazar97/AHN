; AHN-8 C relocatable module
.extern c_61686E385F6D696C6C6973
.global c_61686E385F766964656F5F6D6F6465
.global c_61686E385F7672616D5F7772697465
.global c_61686E385F70616C657474655F736574
.global c_61686E385F7370726974655F736574
.global c_61686E385F64656C61795F6D73
.global c_61686E385F746F6E65
.global c_61686E385F6E6F74655F6F6666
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
L_15:
    LDXI16 RP0,[RP3+6]
    LDXI16 RP1,[RP3+4]
    CMP16 RP0,RP1
    BHS L_17
; relaxed conditional jump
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
    JR L_15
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
L_19:
; C ahn8_hal.c:40  if(index>255 || rgb444>0xFFF) return AHN8_INVALID;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x00FF
    CMP16 RP0,RP1
    BHI L_23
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
    JR L_24
L_23:
    LDI16 RP0,1
L_24:
    OR R0,R1
    BEQ L_21
; relaxed conditional jump
    LDI16 RP0,0x0082
    JR L_18
L_21:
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
    JR L_18
L_20:
    LDI16 RP0,0
L_18:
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
L_26:
; C ahn8_hal.c:56  if(index>=64 || control>3) return AHN8_INVALID;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0040
    CMP16 RP0,RP1
    BHS L_30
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
    JR L_31
L_30:
    LDI16 RP0,1
L_31:
    OR R0,R1
    BEQ L_28
; relaxed conditional jump
    LDI16 RP0,0x0082
    JR L_25
L_28:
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
    JR L_25
L_27:
    LDI16 RP0,0
L_25:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_61686E385F64656C61795F6D73:
; C ahn8.h:84  uint16_t ahn8_delay_ms(uint16_t ms);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_33:
L_35:
; C ahn8_hal.c:73  if(ms>32767) return AHN8_INVALID;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x7FFF
    CMP16 RP0,RP1
    BLS L_36
; relaxed conditional jump
    LDI16 RP0,0x0082
    JR L_32
L_36:
; C ahn8_hal.c:74  start=ahn8_millis();
    CALL c_61686E385F6D696C6C6973
    STXI16 [RP3+2],RP0
L_39:
; C ahn8_hal.c:75  while((uint16_t)(ahn8_millis()-start)<ms) {}
    CALL c_61686E385F6D696C6C6973
    LDXI16 RP1,[RP3+2]
    SUB16 RP0,RP1
    LDXI16 RP1,[RP3+0]
    CMP16 RP0,RP1
    BHS L_41
; relaxed conditional jump
L_42:
L_40:
    JR L_39
L_41:
L_38:
; C ahn8_hal.c:76  return AHN8_OK;
    LDI16 RP0,0x0000
    JR L_32
L_34:
    LDI16 RP0,0
L_32:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_61686E385F746F6E65:
; C ahn8.h:86  uint16_t ahn8_tone(uint16_t voice,uint16_t pitch_low,uint16_t pitch_high,uint16_t volume);
    LDI16 RP1,8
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
    STXI16 [RP3+6],RP0
L_44:
; C ahn8_hal.c:89  if(voice>=8 || pitch_high>0x7F || volume>255) return AHN8_INVALID;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BHS L_50
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x007F
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHI +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_51
L_50:
    LDI16 RP0,1
L_51:
    OR R0,R1
    BNE L_48
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x00FF
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHI +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_49
L_48:
    LDI16 RP0,1
L_49:
    OR R0,R1
    BEQ L_46
; relaxed conditional jump
    LDI16 RP0,0x0082
    JMP L_43
L_46:
; C ahn8_hal.c:90  (*(volatile uint8_t *)0xF202)=(uint8_t)voice;
    LDI16 RP0,0xF202
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:91  (*(volatile uint8_t *)0xF213)=8;
    LDI16 RP0,0xF213
    PUSH16 RP0
    LDI16 RP0,0x0008
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:92  (*(volatile uint8_t *)0xF200)=1;
    LDI16 RP0,0xF200
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:93  (*(volatile uint8_t *)0xF201)=255;
    LDI16 RP0,0xF201
    PUSH16 RP0
    LDI16 RP0,0x00FF
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:94  (*(volatile uint8_t *)0xF210)=(uint8_t)pitch_low;
    LDI16 RP0,0xF210
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:95  (*(volatile uint8_t *)0xF211)=(uint8_t)(pitch_low>>8);
    LDI16 RP0,0xF211
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:96  (*(volatile uint8_t *)0xF212)=(uint8_t)pitch_high;
    LDI16 RP0,0xF212
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:97  (*(volatile uint8_t *)0xF214)=0;
    LDI16 RP0,0xF214
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:98  (*(volatile uint8_t *)0xF215)=(uint8_t)volume;
    LDI16 RP0,0xF215
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:99  (*(volatile uint8_t *)0xF216)=128;
    LDI16 RP0,0xF216
    PUSH16 RP0
    LDI16 RP0,0x0080
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:100  (*(volatile uint8_t *)0xF217)=16;
    LDI16 RP0,0xF217
    PUSH16 RP0
    LDI16 RP0,0x0010
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:101  (*(volatile uint8_t *)0xF218)=0;
    LDI16 RP0,0xF218
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:102  (*(volatile uint8_t *)0xF219)=0;
    LDI16 RP0,0xF219
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:103  (*(volatile uint8_t *)0xF21A)=0;
    LDI16 RP0,0xF21A
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:104  (*(volatile uint8_t *)0xF21B)=0;
    LDI16 RP0,0xF21B
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:105  (*(volatile uint8_t *)0xF21C)=0;
    LDI16 RP0,0xF21C
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:106  (*(volatile uint8_t *)0xF21D)=0;
    LDI16 RP0,0xF21D
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:107  (*(volatile uint8_t *)0xF21E)=255;
    LDI16 RP0,0xF21E
    PUSH16 RP0
    LDI16 RP0,0x00FF
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:108  (*(volatile uint8_t *)0xF21F)=1;
    LDI16 RP0,0xF21F
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:109  (*(volatile uint8_t *)0xF220)=0;
    LDI16 RP0,0xF220
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:110  (*(volatile uint8_t *)0xF221)=255;
    LDI16 RP0,0xF221
    PUSH16 RP0
    LDI16 RP0,0x00FF
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:111  (*(volatile uint8_t *)0xF222)=2;
    LDI16 RP0,0xF222
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:112  (*(volatile uint8_t *)0xF213)=3;
    LDI16 RP0,0xF213
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:113  return AHN8_OK;
    LDI16 RP0,0x0000
    JR L_43
L_45:
    LDI16 RP0,0
L_43:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_61686E385F6E6F74655F6F6666:
; C ahn8.h:87  uint16_t ahn8_note_off(uint16_t voice);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_53:
; C ahn8_hal.c:117  if(voice>=8) return AHN8_INVALID;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLO L_55
; relaxed conditional jump
    LDI16 RP0,0x0082
    JR L_52
L_55:
; C ahn8_hal.c:118  (*(volatile uint8_t *)0xF202)=(uint8_t)voice;
    LDI16 RP0,0xF202
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:119  (*(volatile uint8_t *)0xF213)=4;
    LDI16 RP0,0xF213
    PUSH16 RP0
    LDI16 RP0,0x0004
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_hal.c:120  return AHN8_OK;
    LDI16 RP0,0x0000
    JR L_52
L_54:
    LDI16 RP0,0
L_52:
    LDI16 RP1,8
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
L_58:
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
L_59:
    LDI16 RP0,0
L_57:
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
L_61:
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
L_62:
    LDI16 RP0,0
L_60:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
