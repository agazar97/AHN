; Integrated peripheral acceptance ROM. Host test injects keyboard/pad/GPIO and mounts disk.
.org 0
.word start,irq,irq
.org 0x1000
start:
    LDI R0,0
    ST [0x800F],R0
    LDI R0,0
    ST [0x801F],R0
    LDI R0,127
    ST [0xF000],R0
    LDI R0,165
    ST [0xE123],R0
    LDI R0,255
    ST [0xF000],R0
    LDI R0,90
    ST [0xE123],R0
    LD R0,[0xE123]
    ST [0x8015],R0
    LDI R0,127
    ST [0xF000],R0
    LD R0,[0xE123]
    ST [0x8016],R0
    LDI R0,2
    ST [0xf110],R0
    LDI R0,0
    ST [0xf111],R0
    LDI R0,0
    ST [0xf112],R0
    LDI R0,15
    ST [0xf112],R0
    LDI R0,0
    ST [0xf104],R0
    LDI R0,0
    ST [0xf105],R0
    LDI R0,17
    ST [0xf106],R0
    LDI R0,3
    ST [0xf100],R0
    LDI R0,1
    ST [0xf103],R0
    LDI R0,1
    ST [0xf200],R0
    LDI R0,255
    ST [0xf201],R0
    LDI R0,0
    ST [0xf202],R0
    LDI R0,191
    ST [0xf210],R0
    LDI R0,88
    ST [0xf211],R0
    LDI R0,2
    ST [0xf212],R0
    LDI R0,255
    ST [0xf215],R0
    LDI R0,128
    ST [0xf216],R0
    LDI R0,3
    ST [0xf213],R0
    LDI R0,0
    ST [0xf301],R0
    LDI R0,20
    ST [0xf302],R0
    LDI R0,0
    ST [0xf303],R0
    LDI R0,5
    ST [0xf300],R0
    LDI R0,0
    ST [0xf311],R0
    LDI R0,20
    ST [0xf312],R0
    LDI R0,0
    ST [0xf313],R0
    LDI R0,5
    ST [0xf310],R0
    LDI R0,0
    ST [0xf321],R0
    LDI R0,20
    ST [0xf322],R0
    LDI R0,0
    ST [0xf323],R0
    LDI R0,5
    ST [0xf320],R0
    LDI R0,0
    ST [0xf331],R0
    LDI R0,20
    ST [0xf332],R0
    LDI R0,0
    ST [0xf333],R0
    LDI R0,5
    ST [0xf330],R0
    LDI R0,5
    ST [0xf403],R0
    LDI R0,1
    ST [0xf502],R0
    LDI R0,1
    ST [0xf500],R0
    LDI R0,4
    ST [0xf803],R0
    LDI R0,4
    ST [0xf806],R0
    LDI R0,255
    ST [0xf382],R0
    LDI R0,165
    ST [0x801f],R0
wait_all:
    LD R0,[0xF380]
    LDI R1,0xFF
    CMP R0,R1
    BNE wait_all
    EI
wait_serviced:
    LD R0,[0x800F]
    LDI R1,8
    CMP R0,R1
    BNE wait_serviced
    DI
    LDI R0,0
    ST [0xF382],R0
    LDI R0,2
    ST [0xF504],R0
    LDI R0,0
    ST [0xF502],R0
    LDI R0,2
    ST [0xF500],R0
read_wait:
    LD R0,[0xF501]
    ANDI R0,1
    BNE read_wait
    LD R0,[0xF600]
    ST [0x8011],R0
    LD R0,[0xF800]
    ST [0x8012],R0
    LD R0,[0xF410]
    ST [0x8013],R0
    LD R0,[0xF411]
    ST [0x8014],R0
    HALT
irq:
    PUSH R0
    PUSH R1
    PUSH16 RP1
    LD R0,[0xF386]
    LD R2,[0x800F]
    LDI R3,0
    ADDI R2,0
    LDI R3,0x80
    STX [RP1],R0
    LD R2,[0x800F]
    INC R2
    ST [0x800F],R2
    LDI R1,0
    CMP R0,R1
    BNE not0
    JMP ack0
not0:
    LDI R1,1
    CMP R0,R1
    BNE not1
    JMP ack1
not1:
    LDI R1,2
    CMP R0,R1
    BNE not2
    JMP ack2
not2:
    LDI R1,3
    CMP R0,R1
    BNE not3
    JMP ack3
not3:
    LDI R1,4
    CMP R0,R1
    BNE not4
    JMP ack4
not4:
    LDI R1,5
    CMP R0,R1
    BNE not5
    JMP ack5
not5:
    LDI R1,6
    CMP R0,R1
    BNE not6
    JMP ack6
not6:
    LDI R1,7
    CMP R0,R1
    BNE not7
    JMP ack7
not7:
    JMP done
ack0:
    LDI R0,1
    ST [0xF102],R0
    LDI R0,0
    ST [0xF103],R0
    JMP done
ack1:
    LDI R0,1
    ST [0xf306],R0
    JMP done
ack2:
    LDI R0,1
    ST [0xf316],R0
    JMP done
ack3:
    LDI R0,1
    ST [0xf326],R0
    JMP done
ack4:
    LDI R0,1
    ST [0xf336],R0
    JMP done
ack5:
    LD R0,[0xF400]
    ST [0x8010],R0
    LDI R0,4
    ST [0xF403],R0
    JMP done
ack6:
    LDI R0,12
    ST [0xF501],R0
    JMP done
ack7:
    LDI R0,4
    ST [0xF805],R0
    JMP done
done:
    POP16 RP1
    POP R1
    POP R0
    RETI
