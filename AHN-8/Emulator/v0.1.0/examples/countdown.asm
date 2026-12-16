; Manual page 122. The sum 3 + 2 + 1 goes to RAM at 8000.
; The .org and .word directives describe the supplied flat binary image.
.org 0x0000
.word 0x1000

.org 0x1000
    LDI R0,0          ; 11 00 00
    LDI R2,3          ; 11 40 03
loop:
    ADD R0,R2         ; 30 08
    DEC R2            ; 35 40
    BNE loop          ; 73 FA
    ST [0x8000],R0    ; 21 00 00 80
    HALT              ; 01
