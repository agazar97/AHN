; AHN-8 C relocatable module
.global c_736F756E64
.global c_66785F70656E64696E67
.global c_6972715F646976
.global c_6972715F62656174
.global c_6972715F696E646578
.global c_6972715F6761746530
.global c_6972715F6761746531
.global c_6972715F6761746532
.global c_68616E646C657273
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
c_68616E646C657273:
.space 16
.section .text
__module_init:
    RET

c_736F756E64:
; C game.h:14  void sound(uint8_t v,uint8_t note);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BLO __frame_fault
; relaxed conditional jump
    LDS16 RP0,[SP+4]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+1],R0
L_2:
; C audio.c:8  void sound(uint8_t v,uint8_t note){if(v==2)fx_pending=note;}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_4
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    ST [c_66785F70656E64696E67+0],R0
L_4:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
