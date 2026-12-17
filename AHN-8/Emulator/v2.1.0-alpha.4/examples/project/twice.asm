.global twice, answer
.bss
answer:
    .space 2
.text
twice:
    ADD16 RP0,RP0
    RET
