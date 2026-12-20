; Sum 3 + 2 + 1 and store it in RAM
.equ RESULT, 0x8000

.org 0x0000
.word start

.org 0x1000
start:
    LDI   R0, 0
    LDI   R2, 3

loop:
    ADD   R0, R2
    DEC   R2
    BNE   loop

    ST    [RESULT], R0
    HALT
