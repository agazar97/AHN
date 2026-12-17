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
heading:
    .byte 65,32,72,32,78,32,45,32,56,32,32,32,47,32,32,32,83,32,89,32,83,32,84,32,69,32,77,0
subheading:
    .byte 83,89,83,84,69,77,32,70,73,82,77,87,65,82,69,32,32,49,46,48,32,68,69,77,79,0
rule:
    .byte 45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,0
success:
    .byte 66,79,79,84,32,83,85,67,67,69,83,83,70,85,76,0
description:
    .byte 82,85,78,78,73,78,71,32,70,82,79,77,32,80,82,79,71,82,65,77,32,82,65,77,0
source:
    .byte 83,68,32,83,69,67,84,79,82,83,32,76,79,65,68,69,68,32,66,89,32,82,69,83,73,68,69,78,84,32,82,79,77,0
integrity:
    .byte 66,79,79,84,32,73,77,65,71,69,32,67,82,67,32,86,69,82,73,70,73,69,68,0
ram_standard:
    .byte 69,88,80,65,78,83,73,79,78,32,82,65,77,32,53,49,50,32,75,73,66,0
ram_extended:
    .byte 69,88,80,65,78,83,73,79,78,32,82,65,77,32,49,32,77,73,66,0
ready:
    .byte 83,89,83,84,69,77,32,79,78,76,73,78,69,0
prompt:
    .byte 80,82,69,83,83,32,69,78,84,69,82,32,79,82,32,83,84,65,82,84,32,84,79,32,82,69,66,79,79,84,0

.org 0x13FF
.byte 0
