; AHN-8 C relocatable module
.global c_656E7669726F6E6D656E745F7365747570
.extern c_776F726C6430
.extern c_776F726C6431
.extern c_776F726C6432
.extern c_776F726C6433
.extern c_656E7669726F6E6D656E74
.extern c_67726176697479
.extern c_7465727261696E5F67726970
.section .bss
.section .text
__module_init:
    RET

c_656E7669726F6E6D656E745F7365747570:
; C game.h:41  void environment_setup(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
; C ovl21_world_setup.c:3  void environment_setup(void){gravity=3;terrain_grip=0;if(environment==0)world0();if(environment==1){world1();terrain_gri
    LDI16 RP0,0x0003
    ST16 [c_67726176697479+0],RP0
    LDI16 RP0,0x0000
    ST16 [c_7465727261696E5F67726970+0],RP0
    LD R0,[c_656E7669726F6E6D656E74]
    LDI R1,0
    OR R0,R1
    BNE L_4
; relaxed conditional jump
    CALL c_776F726C6430
L_4:
    LD R0,[c_656E7669726F6E6D656E74]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_6
; relaxed conditional jump
    CALL c_776F726C6431
    LDI16 RP0,0xFFFF
    ST16 [c_7465727261696E5F67726970+0],RP0
L_8:
L_6:
    LD R0,[c_656E7669726F6E6D656E74]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_9
; relaxed conditional jump
    CALL c_776F726C6432
    LDI16 RP0,0xFFFF
    ST16 [c_7465727261696E5F67726970+0],RP0
    LDI16 RP0,0x0004
    ST16 [c_67726176697479+0],RP0
L_11:
L_9:
    LD R0,[c_656E7669726F6E6D656E74]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_12
; relaxed conditional jump
    CALL c_776F726C6433
    LDI16 RP0,0x0001
    ST16 [c_67726176697479+0],RP0
    LDI16 RP0,0x0002
    ST16 [c_7465727261696E5F67726970+0],RP0
L_14:
L_12:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
