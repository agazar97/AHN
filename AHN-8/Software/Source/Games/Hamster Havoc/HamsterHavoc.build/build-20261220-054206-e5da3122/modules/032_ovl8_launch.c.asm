; AHN-8 C relocatable module
.extern c_736F756E64
.extern c_687564
.extern c_707265766965775F636C656172
.global c_6C61756E6368
.extern c_75736564
.extern c_73686F7473
.extern c_616E676C65
.extern c_706F776572
.extern c_666C69676874
.extern c_736574746C65
.extern c_7078
.extern c_7079
.extern c_7678
.extern c_7679
.extern c_707265766965775F6469727479
.extern c_736C6F706573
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

c_6C61756E6368:
; C state.h:29  void launch(void);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
; C ovl8_launch.c:2  void launch(void){if(!shots||flight||settle)return;preview_clear();preview_dirty=0;shots--;used=0;px=32*16;py=184*16;vx=
    LD R0,[c_73686F7473]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_8
; relaxed conditional jump
    LD R0,[c_666C69676874]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_9
L_8:
    LDI16 RP0,1
L_9:
    OR R0,R1
    BNE L_6
; relaxed conditional jump
    LD R0,[c_736574746C65]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_7
L_6:
    LDI16 RP0,1
L_7:
    OR R0,R1
    BEQ L_4
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_4:
    CALL c_707265766965775F636C656172
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_707265766965775F6469727479+0],R0
    LD R0,[c_73686F7473]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [c_73686F7473+0],R0
    MOV16 RP0,RP2
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_75736564+0],R0
    LDI16 RP0,0x0200
    ST16 [c_7078+0],RP0
    LDI16 RP0,0x0B80
    ST16 [c_7079+0],RP0
    LDI16 RP0,0x0018
    PUSH16 RP0
    LD R0,[c_706F776572]
    LDI R1,0
    LDI16 RP1,0x0007
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    ST16 [c_7678+0],RP0
    LDI16 RP0,c_736C6F706573
    LD R2,[c_616E676C65]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LD R0,[c_706F776572]
    LDI R1,0
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CALL __mul
    NOT R0
    NOT R1
    INC16 RP0
    ST16 [c_7679+0],RP0
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_666C69676874+0],R0
    CALL c_687564
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000C
    LDI R1,0
    PUSH16 RP0
    CALL c_736F756E64
    ADJSP +4
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,10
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
