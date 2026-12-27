; Private C ABI helper: src, dst, n>0, CRC. Preserve RP3.
.text
.global c_61686E385F73746167655F637263
c_61686E385F73746167655F637263:
    LDS16 RP0,[SP+8]
    LDS16 RP1,[SP+6]
    LDS16 RP2,[SP+4]
    ADD16 RP2,RP0
    PUSH16 RP3
    LDS16 RP3,[SP+4]
    PUSH16 RP2
stage_byte:
    LDX R4,[RP0]
    STX [RP1],R4
    LDX R4,[RP1]
    XOR R7,R4
    LDI R5,8
stage_bit:
    SHL R6
    RCL R7
    BCC stage_no_xor
    XORI R6,0x21
    XORI R7,0x10
stage_no_xor:
    DEC R5
    BNE stage_bit
    INC16 RP0
    INC16 RP1
    LDS16 RP2,[SP+0]
    CMP16 RP0,RP2
    BNE stage_byte
    ADJSP 2
    MOV R0,R6
    MOV R1,R7
    POP16 RP3
    RET
