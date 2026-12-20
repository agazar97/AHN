.global start
.extern twice, answer
.section .text
start:
    LDI16 RP0,21
    CALL twice
    ST16 [answer],RP0
    HALT
