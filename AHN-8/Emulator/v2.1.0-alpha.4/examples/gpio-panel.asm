; GPIO panel — Computer profile. Toggle external P0-P3 in GPIO inspector.
; P4-P7 mirror the sampled lower nibble; both edges request IRQ7.
; RAM 8000 = edge interrupt count modulo 256, 8001 = input, 8002 = last pending.
.org 0
.word start,nmi,irq
.org 0x1000
start:
    LDI R0,0
    ST [0x8000],R0
    ST [0x8001],R0
    ST [0x8002],R0
    ST [0xF801],R0
    LDI R0,0xF0
    ST [0xF802],R0
    LDI R0,0x0F
    ST [0xF803],R0
    ST [0xF804],R0
    ST [0xF805],R0
    ST [0xF806],R0
    LDI R0,0x80
    ST [0xF382],R0
    CALL mirror
    EI
sleep:
    HALT
    JR sleep
nmi:
    RETI
irq:
    PUSH R0
    LD R0,[0xF805]
    ST [0x8002],R0
    ST [0xF805],R0
    LD R0,[0x8000]
    INC R0
    ST [0x8000],R0
    CALL mirror
    POP R0
    RETI
mirror:
    LD R0,[0xF800]
    ANDI R0,0x0F
    ST [0x8001],R0
    SHL R0
    SHL R0
    SHL R0
    SHL R0
    ST [0xF801],R0
    RET
