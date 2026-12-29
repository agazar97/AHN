; Standalone illustrative boot ROM test: GPIO0 high, then guest HALT.
; Assemble/load separately; not linked into the production demo ROM.
; Connect GPIO0 -> 1k resistor -> LED -> ground, 3.3V only.
.org 0
.word 0x0010
.org 0x0010
    SETSP 0xE000
    LDI R0,0x01
    ST [0xF801],R0
    ST [0xF802],R0
    HALT
