.text
.global c_61686E385F66735F636F7079
c_61686E385F66735F636F7079:
    PUSH16 RP3
    LDS16 RP0,[SP+8]
    LDS16 RP1,[SP+6]
    LDS16 RP2,[SP+4]
    LDI16 RP3,0
    CMP16 RP2,RP3
    BEQ copy_done
copy_loop:
    LDX R6,[RP0]
    STX [RP1],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE copy_loop
copy_done:
    POP16 RP3
    RET
