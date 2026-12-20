; Run to HALT. Pulse NMI, or hold IRQ.
; Release IRQ to let the handler return.
.org 0
.word start, nmi, irq

.org 0x1000
start:
    EI
wait:
    HALT
    JR wait

nmi:
    INC R0
    ST [0x8000], R0
    RETI
irq:
    INC R1
    ST [0x8001], R1
    RETI
