.text
.global c_6C6576656C5F696E6974
c_6C6576656C5F696E6974:
 LDI16 RP0,57345
 LDI R4,112
 JMP __ovl_enter
.global c_656E656D6965735F7469636B
c_656E656D6965735F7469636B:
 LDI16 RP0,57345
 LDI R4,113
 JMP __ovl_enter
.global c_72656E646572
c_72656E646572:
 LDI16 RP0,57345
 LDI R4,114
 JMP __ovl_enter
.global c_7469746C655F73637265656E
c_7469746C655F73637265656E:
 LDI16 RP0,57345
 LDI R4,115
 JMP __ovl_enter
.extern c_61686E385F766964656F5F6D6F6465
.extern c_61686E385F70616C657474655F736574
.extern c_61686E385F7363726F6C6C
.extern c_61686E385F706164
.extern c_61686E385F636F6E736F6C65325F6B6579
__ovl_enter:
    POP16 RP1
    PUSH16 RP0
    PUSH16 RP2
    LD R0,[__ovl_depth]
    LDI R1,16
    CMP R0,R1
    BLO __ovl_room
    JMP __ovl_fault
__ovl_room:
    LDI R1,0
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    LDI16 RP2,__ovl_records
    ADD16 RP0,RP2
    STX16 [RP0],RP1
    INC16 RP0
    INC16 RP0
    LD R4,[0xF000]
    STX [RP0],R4
    LD R0,[__ovl_depth]
    INC R0
    ST [__ovl_depth],R0
    POP16 RP2
    ST [0xF000],R4
    POP16 RP0
    LDI16 RP1,__ovl_return
    PUSH16 RP1
    PUSH16 RP0
    RET
__ovl_return:
    PUSH16 RP0
    LD R0,[__ovl_depth]
    DEC R0
    ST [__ovl_depth],R0
    LDI R1,0
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    LDI16 RP2,__ovl_records
    ADD16 RP0,RP2
    LDX16 RP1,[RP0]
    INC16 RP0
    INC16 RP0
    LDX R4,[RP0]
    ST [0xF000],R4
    POP16 RP0
    PUSH16 RP1
    RET
__ovl_fault:
    DI
    HALT
    JR __ovl_fault
.section .bss
__ovl_depth:
    .space 1
__ovl_records:
    .space 64
