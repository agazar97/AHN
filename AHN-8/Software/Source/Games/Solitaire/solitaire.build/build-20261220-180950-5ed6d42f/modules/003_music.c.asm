; AHN-8 C relocatable module
.global c_6D757369635F696E6974
.global c_6D757369635F7265736574
.global c_6D757369635F766963746F7279
.extern c_6D757369635F6972715F7374617274
.extern c_6D757369635F6972715F7265736574
.extern c_6D757369635F6972715F77696E
.section .bss
g_patch_0:
.space 120
g_was_won_120:
.space 1
.section .text
__module_init:
; C music.c:6  static const uint8_t patch[] = {
    LDI16 RP0,g_patch_0
    LDI16 RP1,init_0
    LDI16 RP2,120
    PUSH16 RP3
L_1:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_1
    POP16 RP3
    RET

c_6D757369635F696E6974:
; C music.h:4  void music_init(void);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_3:
L_5:
L_6:
; C music.c:17  void music_init(void) { uint8_t v,j; volatile uint8_t *r=(volatile uint8_t *)0xF214; R(0xF200)=1; R(0xF201)=230; for(v=0
    LDI16 RP0,0xF214
    STXI16 [RP3+2],RP0
L_7:
    LDI16 RP0,0xF200
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF201
    PUSH16 RP0
    LDI16 RP0,0x00E6
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_12
L_9:
    LDI16 RP0,0xF202
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF213
    PUSH16 RP0
    LDI16 RP0,0x0008
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
    JR L_18
L_15:
    LDXI16 RP0,[RP3+2]
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_patch_0
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP1,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    SUB16 RP0,RP1
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_16:
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
L_18:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x000F
    CMP16 RP0,RP1
    BLT L_15
; relaxed conditional jump
L_17:
L_14:
L_13:
L_10:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_12:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE +3
    JMP L_9
L_11:
L_8:
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_was_won_120+0],R0
    CALL c_6D757369635F6972715F7374617274
L_4:
    LDI16 RP0,0
L_2:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_6D757369635F7265736574:
; C music.h:5  void music_reset(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_20:
; C music.c:18  void music_reset(void) { was_won=0; music_irq_reset(); }
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_was_won_120+0],R0
    CALL c_6D757369635F6972715F7265736574
L_21:
    LDI16 RP0,0
L_19:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6D757369635F766963746F7279:
; C music.h:7  void music_victory(uint8_t victory);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BLO __frame_fault
; relaxed conditional jump
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_23:
; C music.c:19  void music_victory(uint8_t victory) { if(victory && !was_won) music_irq_win(); was_won=victory; }
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    BEQ L_27
; relaxed conditional jump
    LD R0,[g_was_won_120]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_28
L_27:
    LDI16 RP0,0
L_28:
    OR R0,R1
    BEQ L_25
; relaxed conditional jump
    CALL c_6D757369635F6972715F77696E
L_25:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [g_was_won_120+0],R0
L_24:
    LDI16 RP0,0
L_22:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
init_0:
    .byte 0,65,128,24,55,150,1,18,85,12,255,0,16,45,8,0
    .byte 85,128,16,65,160,0,14,100,5,255,0,12,50,4,0,42
    .byte 45,32,55,140,0,25,55,15,255,0,16,30,10,0,42,210
    .byte 32,55,140,0,25,55,15,255,0,16,30,10,0,32,150,48
    .byte 40,130,0,22,50,12,255,0,14,25,8,0,28,205,56,85
    .byte 170,0,12,0,8,255,0,8,0,5,0,75,128,16,180,220
    .byte 0,5,0,3,255,0,3,0,2,0,24,55,112,220,220,0
    .byte 4,0,2,255,0,3,0,2
