; AHN-8 C relocatable module
.global c_76656869636C655F617274
.extern c_6361725F61727430
.extern c_6361725F61727431
.extern c_6361725F61727432
.extern c_6361725F61727433
.extern c_6361725F61727434
.extern c_76656869636C65
.section .bss
.section .text
__module_init:
    RET

c_76656869636C655F617274:
; C game.h:36  void vehicle_art(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BLO __frame_fault
; relaxed conditional jump
L_2:
; C ovl19_vehicle_art.c:7  void vehicle_art(void){if(vehicle==0)car_art0();else if(vehicle==1)car_art1();else if(vehicle==2)car_art2();else if(vehi
    LD R0,[c_76656869636C65]
    LDI R1,0
    OR R0,R1
    BNE L_4
; relaxed conditional jump
    CALL c_6361725F61727430
    JR L_5
L_4:
    LD R0,[c_76656869636C65]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_6
; relaxed conditional jump
    CALL c_6361725F61727431
    JR L_7
L_6:
    LD R0,[c_76656869636C65]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_8
; relaxed conditional jump
    CALL c_6361725F61727432
    JR L_9
L_8:
    LD R0,[c_76656869636C65]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_10
; relaxed conditional jump
    CALL c_6361725F61727433
    JR L_11
L_10:
    CALL c_6361725F61727434
L_11:
L_9:
L_7:
L_5:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
