; AHN-8 second-stage firmware demonstrator v1.0.
; Entry 1000. Relies only on documented boot video state and scratch.
; This code must come from SD, not from host ROM injection.
.org 0x1000
stage2_entry:
    DI
    SETSP 0xE000
    LDI R0,5
    ST [0x8000],R0
    LDI R0,0
    ST [0xF100],R0
    ST [0xF104],R0
    LDI R0,0xD6
    ST [0xF105],R0
    LDI16 RP0,1920
    LDI R4,32
    LDI R5,0
clear:
    ST [0xF106],R4
    ST [0xF106],R5
    DEC16 RP0
    BNE clear
    LDI16 RP0,heading
    LDI16 RP1,0xD786
    LDI R4,2
    CALL print
    LDI16 RP0,subheading
    LDI16 RP1,0xD886
    LDI R4,0
    CALL print
    LDI16 RP0,rule
    LDI16 RP1,0xD986
    LDI R4,2
    CALL print
    LDI16 RP0,success
    LDI16 RP1,0xDB86
    LDI R4,2
    CALL print
    LDI16 RP0,description
    LDI16 RP1,0xDC86
    LDI R4,0
    CALL print
    LDI16 RP0,source
    LDI16 RP1,0xDD06
    LDI R4,0
    CALL print
    LDI16 RP0,integrity
    LDI16 RP1,0xDD86
    LDI R4,0
    CALL print
    LD R0,[0xF003]
    TEST R0,R0
    BNE show_extended
    LDI16 RP0,ram_standard
    JR show_memory
show_extended:
    LDI16 RP0,ram_extended
show_memory:
    LDI16 RP1,0xDE86
    LDI R4,0
    CALL print
    LDI16 RP0,ready
    LDI16 RP1,0xDF86
    LDI R4,2
    CALL print
    LDI16 RP0,prompt
    LDI16 RP1,0xE186
    LDI R4,0
    CALL print
    LDI R0,1
    ST [0xF100],R0
    ; Stage 2 has actually completed rendering.
    LDI R0,6
    ST [0x8000],R0
release_start:
    LD R0,[0xF410]
    ANDI R0,8
    BNE release_start
idle:
    LD R0,[0xF410]
    ANDI R0,8
    BEQ idle
    JMP 0x0208
print:
    ST [0xF104],R2
    ST [0xF105],R3
next:
    LDX R6,[RP0]
    TEST R6,R6
    BEQ done
    ST [0xF106],R6
    ST [0xF106],R4
    INC16 RP0
    JR next
done:
    RET
