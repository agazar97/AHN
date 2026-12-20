.text
.global c_7061696E745F636F6E74656E74
c_7061696E745F636F6E74656E74:
 LDI16 RP0,57345
 LDI R4,112
 JMP __ovl_enter
.global c_7061696E745F6465736B746F70
c_7061696E745F6465736B746F70:
 LDI16 RP0,57345
 LDI R4,113
 JMP __ovl_enter
.global c_7061696E745F706F707570
c_7061696E745F706F707570:
 LDI16 RP0,58344
 LDI R4,113
 JMP __ovl_enter
.global c_626567696E5F64726167
c_626567696E5F64726167:
 LDI16 RP0,57345
 LDI R4,114
 JMP __ovl_enter
.global c_61646A757374
c_61646A757374:
 LDI16 RP0,57641
 LDI R4,114
 JMP __ovl_enter
.global c_616374696F6E
c_616374696F6E:
 LDI16 RP0,58481
 LDI R4,114
 JMP __ovl_enter
.global c_636C69636B
c_636C69636B:
 LDI16 RP0,57345
 LDI R4,115
 JMP __ovl_enter
.global c_6D656E755F636C69636B
c_6D656E755F636C69636B:
 LDI16 RP0,60087
 LDI R4,115
 JMP __ovl_enter
.global c_6B65795F6576656E74
c_6B65795F6576656E74:
 LDI16 RP0,57345
 LDI R4,116
 JMP __ovl_enter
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
