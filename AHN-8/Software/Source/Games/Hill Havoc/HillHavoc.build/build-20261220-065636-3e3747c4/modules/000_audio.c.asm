; AHN-8 C relocatable module
.global c_617564696F5F757064617465
.global c_766F696365
.global c_66785F70656E64696E67
.global c_6972715F646976
.global c_6972715F62656174
.global c_6972715F696E646578
.global c_6972715F6761746530
.global c_6972715F6761746531
.global c_6972715F6761746532
.global c_656E67696E655F7069746368
.global c_656E67696E655F6F6E
.global c_656E67696E655F67617465
.global c_68616E646C657273
.extern c_7678
.extern c_72656172
.extern c_66726F6E74
.extern c_64656164
.section .bss
c_66785F70656E64696E67:
.space 1
c_6972715F646976:
.space 1
c_6972715F62656174:
.space 1
c_6972715F696E646578:
.space 1
c_6972715F6761746530:
.space 1
c_6972715F6761746531:
.space 1
c_6972715F6761746532:
.space 1
c_656E67696E655F7069746368:
.space 1
c_656E67696E655F6F6E:
.space 1
c_656E67696E655F67617465:
.space 1
c_68616E646C657273:
.space 16
.section .text
__module_init:
    RET

c_617564696F5F757064617465:
; C game.h:21  void audio_update(uint16_t pad);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_2:
L_4:
L_5:
; C audio.c:16  void audio_update(uint16_t pad){int speed,target;speed=vx;if(speed<0)speed=-speed;target=58+speed/2;if(pad&(AHN8_PAD_RIG
    LD16 RP0,[c_7678]
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_6
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    NOT R0
    NOT R1
    INC16 RP0
    STXI16 [RP3+2],RP0
L_6:
    LDI16 RP0,0x003A
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    TEST R1,R1
    BPL L_8
    LDI16 RP1,1
    ADD16 RP0,RP1
L_8:
    SAR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+4],RP0
    LDXI16 RP0,[RP3+0]
    ANDI R0,128
    ANDI R1,1
    OR R0,R1
    BEQ L_9
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    STXI16 [RP3+4],RP0
L_9:
    LD16 RP0,[c_72656172]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_13
; relaxed conditional jump
    LD16 RP0,[c_66726F6E74]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_14
L_13:
    LDI16 RP0,0
L_14:
    OR R0,R1
    BEQ L_11
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x000A
    ADD16 RP0,RP1
    STXI16 [RP3+4],RP0
L_11:
    LD R0,[c_656E67696E655F7069746368]
    LDI R1,0
    LDXI16 RP1,[RP3+4]
    CMP16 RP0,RP1
    BGE L_15
; relaxed conditional jump
    LD R0,[c_656E67696E655F7069746368]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_656E67696E655F7069746368+0],R0
    MOV16 RP0,RP2
L_15:
    LD R0,[c_656E67696E655F7069746368]
    LDI R1,0
    LDXI16 RP1,[RP3+4]
    CMP16 RP0,RP1
    BLE L_17
; relaxed conditional jump
    LD R0,[c_656E67696E655F7069746368]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [c_656E67696E655F7069746368+0],R0
    MOV16 RP0,RP2
L_17:
    LD R0,[c_64656164]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    LDI R1,0
    ST [c_656E67696E655F6F6E+0],R0
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_766F696365:
; C audio.c:5  void voice(uint8_t v,uint8_t volume,uint8_t pan,uint8_t ratio,uint8_t index) {
    LDI16 RP1,8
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
L_20:
; C audio.c:6  AVOICE=v; (*(volatile uint8_t *)0xF214)=0; (*(volatile uint8_t *)0xF215)=volume; (*(volatile uint8_t *)0xF216)=pan;
    LDI16 RP0,0xF202
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF214
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF215
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF216
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C audio.c:7  (*(volatile uint8_t *)0xF217)=ratio; (*(volatile uint8_t *)0xF218)=index; (*(volatile uint8_t *)0xF219)=160;
    LDI16 RP0,0xF217
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF218
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF219
    PUSH16 RP0
    LDI16 RP0,0x00A0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C audio.c:8  (*(volatile uint8_t *)0xF21A)=0; (*(volatile uint8_t *)0xF21B)=18; (*(volatile uint8_t *)0xF21C)=100; (*(volatile uint8_
    LDI16 RP0,0xF21A
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF21B
    PUSH16 RP0
    LDI16 RP0,0x0012
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF21C
    PUSH16 RP0
    LDI16 RP0,0x0064
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF21D
    PUSH16 RP0
    LDI16 RP0,0x0004
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C audio.c:9  (*(volatile uint8_t *)0xF21E)=255; (*(volatile uint8_t *)0xF21F)=2; (*(volatile uint8_t *)0xF220)=16; (*(volatile uint8_
    LDI16 RP0,0xF21E
    PUSH16 RP0
    LDI16 RP0,0x00FF
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF21F
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF220
    PUSH16 RP0
    LDI16 RP0,0x0010
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF221
    PUSH16 RP0
    LDI16 RP0,0x0078
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF222
    PUSH16 RP0
    LDI16 RP0,0x000C
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_21:
    LDI16 RP0,0
L_19:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
