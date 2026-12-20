; Call software interrupt 5
.org 0x0000
.word start
.org 0x0010
.word increment

.org 0x1000
start:
    LDI   R0, 0xFF
    LDI   R2, 0x55
    EI
    INT   5
    HALT

.org 0x2000
increment:
    PUSH  R2
    LDI   R2, 1
    ADD   R0, R2
    POP   R2
    RETI
