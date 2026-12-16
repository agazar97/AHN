; Manual page 123. INT 5 increments R0 while preserving R2 and FLAGS.
.org 0x0000
.word 0x1000
.org 0x0010
.word 0x2000

.org 0x1000
    LDI R0,0xFF       ; 11 00 FF
    LDI R2,0x55       ; 11 40 55
    EI                ; 02
    INT 5             ; 06 05
    HALT              ; 01

.org 0x2000
    PUSH R2           ; 92 40
    LDI R2,1          ; 11 40 01
    ADD R0,R2         ; 30 08
    POP R2            ; 93 40
    RETI              ; 05
