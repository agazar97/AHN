; Native C ABI, three stack words. All callers pass positive count.
.text
.global c_7370616E5F7772697465
c_7370616E5F7772697465:
    LDS16 RP0,[SP+6]
    LDS16 RP1,[SP+4]
    LDS16 RP2,[SP+2]
    ST [0xF104],R0
    ST [0xF105],R1
span_loop:
    ST [0xF106],R4
    DEC16 RP1
    BNE span_loop
    RET
