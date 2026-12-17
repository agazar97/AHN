; Linked AHN-8 image / ISA 1.0
.org 0x0000
    .byte 0x00,0x10
.org 0x1000
    LDI16 RP0,0x0015 ; start.asm:5      LDI16 RP0,21
.org 0x1004
    CALL 0x100C ; start.asm:6      CALL twice
.org 0x1007
    ST16 [0x8000],RP0 ; start.asm:7      ST16 [answer],RP0
.org 0x100B
    HALT ; start.asm:8      HALT
.org 0x100C
    ADD16 RP0,RP0 ; twice.asm:7      ADD16 RP0,RP0
.org 0x100E
    RET ; twice.asm:8      RET
