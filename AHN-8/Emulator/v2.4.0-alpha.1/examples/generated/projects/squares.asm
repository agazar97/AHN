; Linked AHN-8 image / ISA 1.0
.org 0x0000
    .byte 0x00,0x10
.org 0x1000
    LDI16 RP3,0xC000 ; LDI16 RP3,0xC000
.org 0x1004
    LDI16 RP0,0x8000 ; LDI16 RP0,0x8000
.org 0x1008
    LDI R2,0x00 ; LDI R2,0
.org 0x100B
    LDI16 RP2,0x000C ; LDI16 RP2,12
.org 0x100F
    STX [RP0],R2 ; STX [RP0],R2
.org 0x1011
    INC16 RP0 ; INC16 RP0
.org 0x1013
    DEC16 RP2 ; DEC16 RP2
.org 0x1015
    BNE -8 ; BNE __clear
.org 0x1017
    CALL 0x1023 ; CALL 4131
.org 0x101A
    CALL 0x1095 ; CALL 4245
.org 0x101D
    CALL 0x1024 ; CALL 4132
.org 0x1020
    HALT ; HALT
.org 0x1021
    JR -3 ; JR __stop
.org 0x1023
    RET ; main.c:11      RET
.org 0x1024
    LDI16 RP1,0x000A ; main.c:15      LDI16 RP1,10
.org 0x1028
    SUB16 RP3,RP1 ; main.c:16      SUB16 RP3,RP1
.org 0x102A
    LDI16 RP1,0xA000 ; main.c:17      LDI16 RP1,0xA000
.org 0x102E
    CMP16 RP3,RP1 ; main.c:18      CMP16 RP3,RP1
.org 0x1030
    BHS +3 ; main.c:19      BHS +3
.org 0x1032
    JMP 0x1092 ; main.c:20      JMP __frame_fault
.org 0x1035
    LDI16 RP0,0x0000 ; main.c:23      LDI16 RP0,0x0000
.org 0x1039
    STXI16 [RP3+0],RP0 ; main.c:24      STXI16 [RP3+0],RP0
.org 0x103C
    LDXI16 RP0,[RP3+0] ; main.c:27      LDXI16 RP0,[RP3+0]
.org 0x103F
    LDI16 RP1,0x0005 ; main.c:28      LDI16 RP1,0x0005
.org 0x1043
    CMP16 RP0,RP1 ; main.c:29      CMP16 RP0,RP1
.org 0x1045
    BLO +3 ; main.c:30      BLO +3
.org 0x1047
    JMP 0x1072 ; main.c:31      JMP L_8
.org 0x104A
    LDI16 RP0,0x8000 ; main.c:33      LDI16 RP0,c_726573756C74
.org 0x104E
    LDXI16 RP1,[RP3+0] ; main.c:34      LDXI16 RP1,[RP3+0]
.org 0x1051
    ADD16 RP1,RP1 ; main.c:35      ADD16 RP1,RP1
.org 0x1053
    ADD16 RP0,RP1 ; main.c:36      ADD16 RP0,RP1
.org 0x1055
    PUSH16 RP0 ; main.c:37      PUSH16 RP0
.org 0x1057
    LDXI16 RP0,[RP3+0] ; main.c:38      LDXI16 RP0,[RP3+0]
.org 0x105A
    INC16 RP0 ; main.c:39      INC16 RP0
.org 0x105C
    PUSH16 RP0 ; main.c:40      PUSH16 RP0
.org 0x105E
    CALL 0x10D2 ; main.c:41      CALL c_737175617265
.org 0x1061
    ADJSP +2 ; main.c:42      ADJSP +2
.org 0x1063
    POP16 RP1 ; main.c:43      POP16 RP1
.org 0x1065
    STX16 [RP1],RP0 ; main.c:44      STX16 [RP1],RP0
.org 0x1067
    LDXI16 RP0,[RP3+0] ; main.c:48      LDXI16 RP0,[RP3+0]
.org 0x106A
    INC16 RP0 ; main.c:49      INC16 RP0
.org 0x106C
    STXI16 [RP3+0],RP0 ; main.c:50      STXI16 [RP3+0],RP0
.org 0x106F
    JMP 0x103C ; main.c:51      JMP L_6
.org 0x1072
    LDI16 RP0,0x8000 ; main.c:55      LDI16 RP0,c_726573756C74
.org 0x1076
    LDI16 RP1,0x0008 ; main.c:56      LDI16 RP1,0x0008
.org 0x107A
    ADD16 RP0,RP1 ; main.c:57      ADD16 RP0,RP1
.org 0x107C
    LDX16 RP0,[RP0] ; main.c:58      LDX16 RP0,[RP0]
.org 0x107E
    LD16 RP1,[0x800A] ; main.c:59      LD16 RP1,[c_63616C6C73]
.org 0x1082
    ADD16 RP0,RP1 ; main.c:60      ADD16 RP0,RP1
.org 0x1084
    JMP 0x108B ; main.c:61      JMP L_1
.org 0x1087
    LDI16 RP0,0x0000 ; main.c:63      LDI16 RP0,0
.org 0x108B
    LDI16 RP1,0x000A ; main.c:65      LDI16 RP1,10
.org 0x108F
    ADD16 RP3,RP1 ; main.c:66      ADD16 RP3,RP1
.org 0x1091
    RET ; main.c:67      RET
.org 0x1092
    HALT ; main.c:69      HALT
.org 0x1093
    JR -3 ; main.c:70      JR __frame_fault
.org 0x1095
    LDI16 RP0,0x0000 ; math.c:10      LDI16 RP0,0x0000
.org 0x1099
    ST16 [0x800A],RP0 ; math.c:11      ST16 [c_63616C6C73+0],RP0
.org 0x109D
    RET ; math.c:12      RET
.org 0x109E
    LDI16 RP1,0x0008 ; math.c:16      LDI16 RP1,8
.org 0x10A2
    SUB16 RP3,RP1 ; math.c:17      SUB16 RP3,RP1
.org 0x10A4
    LDI16 RP1,0xA000 ; math.c:18      LDI16 RP1,0xA000
.org 0x10A8
    CMP16 RP3,RP1 ; math.c:19      CMP16 RP3,RP1
.org 0x10AA
    BHS +3 ; math.c:20      BHS +3
.org 0x10AC
    JMP 0x1110 ; math.c:21      JMP __frame_fault
.org 0x10AF
    LDS16 RP0,[SP+4] ; math.c:22      LDS16 RP0,[SP+4]
.org 0x10B2
    STXI16 [RP3+0],RP0 ; math.c:23      STXI16 [RP3+0],RP0
.org 0x10B5
    LDS16 RP0,[SP+2] ; math.c:24      LDS16 RP0,[SP+2]
.org 0x10B8
    STXI16 [RP3+2],RP0 ; math.c:25      STXI16 [RP3+2],RP0
.org 0x10BB
    LDXI16 RP0,[RP3+0] ; math.c:28      LDXI16 RP0,[RP3+0]
.org 0x10BE
    LDXI16 RP1,[RP3+2] ; math.c:29      LDXI16 RP1,[RP3+2]
.org 0x10C1
    CALL 0x1113 ; math.c:30      CALL __mul
.org 0x10C4
    JMP 0x10CB ; math.c:31      JMP L_1
.org 0x10C7
    LDI16 RP0,0x0000 ; math.c:33      LDI16 RP0,0
.org 0x10CB
    LDI16 RP1,0x0008 ; math.c:35      LDI16 RP1,8
.org 0x10CF
    ADD16 RP3,RP1 ; math.c:36      ADD16 RP3,RP1
.org 0x10D1
    RET ; math.c:37      RET
.org 0x10D2
    LDI16 RP1,0x000A ; math.c:41      LDI16 RP1,10
.org 0x10D6
    SUB16 RP3,RP1 ; math.c:42      SUB16 RP3,RP1
.org 0x10D8
    LDI16 RP1,0xA000 ; math.c:43      LDI16 RP1,0xA000
.org 0x10DC
    CMP16 RP3,RP1 ; math.c:44      CMP16 RP3,RP1
.org 0x10DE
    BHS +3 ; math.c:45      BHS +3
.org 0x10E0
    JMP 0x1110 ; math.c:46      JMP __frame_fault
.org 0x10E3
    LDS16 RP0,[SP+2] ; math.c:47      LDS16 RP0,[SP+2]
.org 0x10E6
    STXI16 [RP3+0],RP0 ; math.c:48      STXI16 [RP3+0],RP0
.org 0x10E9
    LD16 RP0,[0x800A] ; math.c:51      LD16 RP0,[c_63616C6C73]
.org 0x10ED
    INC16 RP0 ; math.c:52      INC16 RP0
.org 0x10EF
    ST16 [0x800A],RP0 ; math.c:53      ST16 [c_63616C6C73+0],RP0
.org 0x10F3
    LDXI16 RP0,[RP3+0] ; math.c:55      LDXI16 RP0,[RP3+0]
.org 0x10F6
    PUSH16 RP0 ; math.c:56      PUSH16 RP0
.org 0x10F8
    LDXI16 RP0,[RP3+0] ; math.c:57      LDXI16 RP0,[RP3+0]
.org 0x10FB
    PUSH16 RP0 ; math.c:58      PUSH16 RP0
.org 0x10FD
    CALL 0x109E ; math.c:59      CALL fn_multiply_0
.org 0x1100
    ADJSP +4 ; math.c:60      ADJSP +4
.org 0x1102
    JMP 0x1109 ; math.c:61      JMP L_4
.org 0x1105
    LDI16 RP0,0x0000 ; math.c:63      LDI16 RP0,0
.org 0x1109
    LDI16 RP1,0x000A ; math.c:65      LDI16 RP1,10
.org 0x110D
    ADD16 RP3,RP1 ; math.c:66      ADD16 RP3,RP1
.org 0x110F
    RET ; math.c:67      RET
.org 0x1110
    HALT ; math.c:69      HALT
.org 0x1111
    JR -3 ; math.c:70      JR __frame_fault
.org 0x1113
    LDI16 RP2,0x0000 ; math.c:73      LDI16 RP2,0
.org 0x1117
    SHR R3 ; math.c:75      SHR R3
.org 0x1119
    RCR R2 ; math.c:76      RCR R2
.org 0x111B
    BCC +2 ; math.c:77      BCC __mul_next
.org 0x111D
    ADD16 RP2,RP0 ; math.c:78      ADD16 RP2,RP0
.org 0x111F
    ADD16 RP0,RP0 ; math.c:80      ADD16 RP0,RP0
.org 0x1121
    TEST R3,R3 ; math.c:81      TEST R3,R3
.org 0x1123
    BNE -14 ; math.c:82      BNE __mul_loop
.org 0x1125
    TEST R2,R2 ; math.c:83      TEST R2,R2
.org 0x1127
    BNE -18 ; math.c:84      BNE __mul_loop
.org 0x1129
    MOV16 RP0,RP2 ; math.c:85      MOV16 RP0,RP2
.org 0x112B
    RET ; math.c:86      RET
