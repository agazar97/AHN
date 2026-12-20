; Non-destructive SD probe. Mount examples/storage-demo.img in Storage.
; Result RAM: 8000 error, 8001 status, 8002..5 sector count, 8006 checksum,
; 8010..820F complete sector 0. No writes to the image.
.equ CMD,0xF500
.equ STATUS,0xF501
.equ ERROR,0xF503
.org 0
.word start
.org 0x1000
start:
    LDI R0,0
    ST [0x8000],R0
    ST [0x8006],R0
    LDI R0,1
    ST [CMD],R0
    CALL wait
    ANDI R0,8
    BNE failed
    LDI16 RP0,0xF508
    LDI16 RP1,0x8002
    LDI R6,4
capacity_loop:
    LDX R4,[RP0]
    STX [RP1],R4
    INC16 RP0
    INC16 RP1
    DEC R6
    BNE capacity_loop
    LDI R0,0
    ST [0xF504],R0
    ST [0xF505],R0
    ST [0xF506],R0
    ST [0xF507],R0
    LDI R0,2
    ST [CMD],R0
    CALL wait
    ANDI R0,8
    BNE failed
    LDI16 RP0,0xF600
    LDI16 RP1,0x8010
    LDI16 RP2,512
    LDI R7,0
copy_loop:
    LDX R6,[RP0]
    STX [RP1],R6
    ADD R7,R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE copy_loop
    ST [0x8006],R7
    HALT
failed:
    LD R0,[ERROR]
    ST [0x8000],R0
    HALT
wait:
    LD R0,[STATUS]
    MOV R1,R0
    ANDI R1,1
    BNE wait
    ST [0x8001],R0
    RET
