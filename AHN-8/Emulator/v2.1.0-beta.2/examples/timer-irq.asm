; AHN-8 Timer IRQ demo — Computer profile, Timers/PIC inspector.
; Timer 0 at 10 Hz; timer 1 at 4 Hz; VDP VBlank interrupt at ~59.94 Hz.
; The CPU sleeps in HALT between interrupts; all requests use the same IRQ vector.
; 8000: timer 0 ticks; 8001: timer 1 ticks; 8002: VBlank count.
; Ends after 12 timer0 ticks with external interrupts masked, RP0 = 0.
.equ T0,0xF300
.equ T1,0xF310
.equ PIC_MASK,0xF382
.equ PRIORITY,0xF386
.equ VDP_PENDING,0xF102
.equ VDP_ENABLE,0xF103
.org 0
.word start,nmi,irq
.org 0x1000
start:
    LDI R0,0
    ST [0x8000],R0
    ST [0x8001],R0
    ST [0x8002],R0
    LDI R0,3
    ST [T0+1],R0
    ST [T1+1],R0
    LDI R0,99
    ST [T0+2],R0
    LDI R0,249
    ST [T1+2],R0
    LDI R0,0
    ST [T0+3],R0
    ST [T1+3],R0
    LDI R0,1
    ST [VDP_PENDING],R0
    ST [VDP_ENABLE],R0
    LDI R0,7
    ST [PIC_MASK],R0
    ST [T0],R0
    ST [T1],R0
    EI
sleep:
    HALT
    LD R0,[0x8000]
    LDI R1,12
    CMP R0,R1
    BNE sleep
    DI
    LDI R0,0
    ST [PIC_MASK],R0
    ST [VDP_ENABLE],R0
    ST [T0],R0
    ST [T1],R0
    LDI16 RP0,0
    HALT
nmi:
    RETI
irq:
    PUSH R0
    PUSH R1
dispatch:
    LD R0,[PRIORITY]
    LDI R1,0xFF
    CMP R0,R1
    BEQ done
    TEST R0,R0
    BEQ vblank
    LDI R1,1
    CMP R0,R1
    BEQ tick0
    LDI R1,2
    CMP R0,R1
    BEQ tick1
    JR done
vblank:
    LDI R0,1
    ST [VDP_PENDING],R0
    LD R0,[0x8002]
    INC R0
    ST [0x8002],R0
    JR dispatch
tick0:
    LDI R0,1
    ST [T0+6],R0
    LD R0,[0x8000]
    INC R0
    ST [0x8000],R0
    JR dispatch
tick1:
    LDI R0,1
    ST [T1+6],R0
    LD R0,[0x8001]
    INC R0
    ST [0x8001],R0
    JR dispatch
done:
    POP R1
    POP R0
    RETI
