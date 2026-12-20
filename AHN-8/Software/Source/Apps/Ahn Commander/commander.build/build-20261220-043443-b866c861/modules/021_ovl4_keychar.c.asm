; AHN-8 C relocatable module
.global c_6B65795F63686172
.extern c_73686966745F646F776E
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

c_6B65795F63686172:
; C commander.h:72  uint8_t key_char(uint16_t k);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_2:
; C ovl4_keychar.c:4  const char *map="              `      q1   zsaw2  cxde43   vftr5  nbhgy6   mju78  ,kio09  ./l;p-   ' [=     ] \\";
    LDI16 RP0,str_0
    STXI16 [RP3+2],RP0
L_4:
; C ovl4_keychar.c:5  const char *upper="              ~      Q!   ZSAW@  CXDE$#   VFTR%  NBHGY^   MJU&*  <KIO)(  >?L:P_   \" {+     } |";
    LDI16 RP0,str_1
    STXI16 [RP3+4],RP0
L_5:
; C ovl4_keychar.c:6  if(k>=94 || (k!=41 && map[k]==32))return 0;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005E
    CMP16 RP0,RP1
    BHS L_8
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0029
    CMP16 RP0,RP1
    BEQ L_10
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_11
L_10:
    LDI16 RP0,0
L_11:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_9
L_8:
    LDI16 RP0,1
L_9:
    OR R0,R1
    BEQ L_6
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JR L_1
L_6:
; C ovl4_keychar.c:7  return shift_down?upper[k]:map[k];
    LD R0,[c_73686966745F646F776E]
    LDI R1,0
    OR R0,R1
    BEQ L_12
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    JR L_13
L_12:
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
L_13:
    LDI R1,0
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
str_0:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,96,32
    .byte 32,32,32,32,32,113,49,32,32,32,122,115,97,119,50,32
    .byte 32,99,120,100,101,52,51,32,32,32,118,102,116,114,53,32
    .byte 32,110,98,104,103,121,54,32,32,32,109,106,117,55,56,32
    .byte 32,44,107,105,111,48,57,32,32,46,47,108,59,112,45,32
    .byte 32,32,39,32,91,61,32,32,32,32,32,93,32,92,0
str_1:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,126,32
    .byte 32,32,32,32,32,81,33,32,32,32,90,83,65,87,64,32
    .byte 32,67,88,68,69,36,35,32,32,32,86,70,84,82,37,32
    .byte 32,78,66,72,71,89,94,32,32,32,77,74,85,38,42,32
    .byte 32,60,75,73,79,41,40,32,32,62,63,76,58,80,95,32
    .byte 32,32,34,32,123,43,32,32,32,32,32,125,32,124,0
