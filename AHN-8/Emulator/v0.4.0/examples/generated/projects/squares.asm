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
    CALL 0x10B3 ; CALL 4275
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
    JMP 0x10B0 ; main.c:20      JMP __frame_fault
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
    LDI16 RP0,0x0001 ; main.c:30      LDI16 RP0,1
.org 0x1049
    BLO +4 ; main.c:31      BLO +4
.org 0x104B
    LDI16 RP0,0x0000 ; main.c:32      LDI16 RP0,0
.org 0x104F
    OR R0,R1 ; main.c:33      OR R0,R1
.org 0x1051
    BNE +3 ; main.c:34      BNE +3
.org 0x1053
    JMP 0x1088 ; main.c:35      JMP L_8
.org 0x1056
    LDI16 RP0,0x8000 ; main.c:37      LDI16 RP0,c_726573756C74
.org 0x105A
    PUSH16 RP0 ; main.c:38      PUSH16 RP0
.org 0x105C
    LDXI16 RP0,[RP3+0] ; main.c:39      LDXI16 RP0,[RP3+0]
.org 0x105F
    MOV16 RP1,RP0 ; main.c:40      MOV16 RP1,RP0
.org 0x1061
    POP16 RP0 ; main.c:41      POP16 RP0
.org 0x1063
    ADD16 RP1,RP1 ; main.c:42      ADD16 RP1,RP1
.org 0x1065
    ADD16 RP0,RP1 ; main.c:43      ADD16 RP0,RP1
.org 0x1067
    PUSH16 RP0 ; main.c:44      PUSH16 RP0
.org 0x1069
    LDXI16 RP0,[RP3+0] ; main.c:45      LDXI16 RP0,[RP3+0]
.org 0x106C
    LDI16 RP1,0x0001 ; main.c:46      LDI16 RP1,0x0001
.org 0x1070
    ADD16 RP0,RP1 ; main.c:47      ADD16 RP0,RP1
.org 0x1072
    PUSH16 RP0 ; main.c:48      PUSH16 RP0
.org 0x1074
    CALL 0x10F6 ; main.c:49      CALL c_737175617265
.org 0x1077
    ADJSP +2 ; main.c:50      ADJSP +2
.org 0x1079
    POP16 RP1 ; main.c:51      POP16 RP1
.org 0x107B
    STX16 [RP1],RP0 ; main.c:52      STX16 [RP1],RP0
.org 0x107D
    LDXI16 RP0,[RP3+0] ; main.c:56      LDXI16 RP0,[RP3+0]
.org 0x1080
    INC16 RP0 ; main.c:57      INC16 RP0
.org 0x1082
    STXI16 [RP3+0],RP0 ; main.c:58      STXI16 [RP3+0],RP0
.org 0x1085
    JMP 0x103C ; main.c:59      JMP L_6
.org 0x1088
    LDI16 RP0,0x8000 ; main.c:63      LDI16 RP0,c_726573756C74
.org 0x108C
    LDI16 RP1,0x0004 ; main.c:64      LDI16 RP1,0x0004
.org 0x1090
    ADD16 RP1,RP1 ; main.c:65      ADD16 RP1,RP1
.org 0x1092
    ADD16 RP0,RP1 ; main.c:66      ADD16 RP0,RP1
.org 0x1094
    LDX16 RP0,[RP0] ; main.c:67      LDX16 RP0,[RP0]
.org 0x1096
    PUSH16 RP0 ; main.c:68      PUSH16 RP0
.org 0x1098
    LD16 RP0,[0x800A] ; main.c:69      LD16 RP0,[c_63616C6C73]
.org 0x109C
    MOV16 RP1,RP0 ; main.c:70      MOV16 RP1,RP0
.org 0x109E
    POP16 RP0 ; main.c:71      POP16 RP0
.org 0x10A0
    ADD16 RP0,RP1 ; main.c:72      ADD16 RP0,RP1
.org 0x10A2
    JMP 0x10A9 ; main.c:73      JMP L_1
.org 0x10A5
    LDI16 RP0,0x0000 ; main.c:75      LDI16 RP0,0
.org 0x10A9
    LDI16 RP1,0x000A ; main.c:77      LDI16 RP1,10
.org 0x10AD
    ADD16 RP3,RP1 ; main.c:78      ADD16 RP3,RP1
.org 0x10AF
    RET ; main.c:79      RET
.org 0x10B0
    HALT ; main.c:81      HALT
.org 0x10B1
    JR -3 ; main.c:82      JR __frame_fault
.org 0x10B3
    LDI16 RP0,0x0000 ; math.c:10      LDI16 RP0,0x0000
.org 0x10B7
    ST16 [0x800A],RP0 ; math.c:11      ST16 [c_63616C6C73+0],RP0
.org 0x10BB
    RET ; math.c:12      RET
.org 0x10BC
    LDI16 RP1,0x0008 ; math.c:16      LDI16 RP1,8
.org 0x10C0
    SUB16 RP3,RP1 ; math.c:17      SUB16 RP3,RP1
.org 0x10C2
    LDI16 RP1,0xA000 ; math.c:18      LDI16 RP1,0xA000
.org 0x10C6
    CMP16 RP3,RP1 ; math.c:19      CMP16 RP3,RP1
.org 0x10C8
    BHS +3 ; math.c:20      BHS +3
.org 0x10CA
    JMP 0x1134 ; math.c:21      JMP __frame_fault
.org 0x10CD
    LDS16 RP0,[SP+4] ; math.c:22      LDS16 RP0,[SP+4]
.org 0x10D0
    STXI16 [RP3+0],RP0 ; math.c:23      STXI16 [RP3+0],RP0
.org 0x10D3
    LDS16 RP0,[SP+2] ; math.c:24      LDS16 RP0,[SP+2]
.org 0x10D6
    STXI16 [RP3+2],RP0 ; math.c:25      STXI16 [RP3+2],RP0
.org 0x10D9
    LDXI16 RP0,[RP3+0] ; math.c:28      LDXI16 RP0,[RP3+0]
.org 0x10DC
    PUSH16 RP0 ; math.c:29      PUSH16 RP0
.org 0x10DE
    LDXI16 RP0,[RP3+2] ; math.c:30      LDXI16 RP0,[RP3+2]
.org 0x10E1
    MOV16 RP1,RP0 ; math.c:31      MOV16 RP1,RP0
.org 0x10E3
    POP16 RP0 ; math.c:32      POP16 RP0
.org 0x10E5
    CALL 0x1137 ; math.c:33      CALL __mul
.org 0x10E8
    JMP 0x10EF ; math.c:34      JMP L_1
.org 0x10EB
    LDI16 RP0,0x0000 ; math.c:36      LDI16 RP0,0
.org 0x10EF
    LDI16 RP1,0x0008 ; math.c:38      LDI16 RP1,8
.org 0x10F3
    ADD16 RP3,RP1 ; math.c:39      ADD16 RP3,RP1
.org 0x10F5
    RET ; math.c:40      RET
.org 0x10F6
    LDI16 RP1,0x000A ; math.c:44      LDI16 RP1,10
.org 0x10FA
    SUB16 RP3,RP1 ; math.c:45      SUB16 RP3,RP1
.org 0x10FC
    LDI16 RP1,0xA000 ; math.c:46      LDI16 RP1,0xA000
.org 0x1100
    CMP16 RP3,RP1 ; math.c:47      CMP16 RP3,RP1
.org 0x1102
    BHS +3 ; math.c:48      BHS +3
.org 0x1104
    JMP 0x1134 ; math.c:49      JMP __frame_fault
.org 0x1107
    LDS16 RP0,[SP+2] ; math.c:50      LDS16 RP0,[SP+2]
.org 0x110A
    STXI16 [RP3+0],RP0 ; math.c:51      STXI16 [RP3+0],RP0
.org 0x110D
    LD16 RP0,[0x800A] ; math.c:54      LD16 RP0,[c_63616C6C73]
.org 0x1111
    INC16 RP0 ; math.c:55      INC16 RP0
.org 0x1113
    ST16 [0x800A],RP0 ; math.c:56      ST16 [c_63616C6C73+0],RP0
.org 0x1117
    LDXI16 RP0,[RP3+0] ; math.c:58      LDXI16 RP0,[RP3+0]
.org 0x111A
    PUSH16 RP0 ; math.c:59      PUSH16 RP0
.org 0x111C
    LDXI16 RP0,[RP3+0] ; math.c:60      LDXI16 RP0,[RP3+0]
.org 0x111F
    PUSH16 RP0 ; math.c:61      PUSH16 RP0
.org 0x1121
    CALL 0x10BC ; math.c:62      CALL fn_multiply_0
.org 0x1124
    ADJSP +4 ; math.c:63      ADJSP +4
.org 0x1126
    JMP 0x112D ; math.c:64      JMP L_4
.org 0x1129
    LDI16 RP0,0x0000 ; math.c:66      LDI16 RP0,0
.org 0x112D
    LDI16 RP1,0x000A ; math.c:68      LDI16 RP1,10
.org 0x1131
    ADD16 RP3,RP1 ; math.c:69      ADD16 RP3,RP1
.org 0x1133
    RET ; math.c:70      RET
.org 0x1134
    HALT ; math.c:72      HALT
.org 0x1135
    JR -3 ; math.c:73      JR __frame_fault
.org 0x1137
    LDI16 RP2,0x0000 ; math.c:76      LDI16 RP2,0
.org 0x113B
    SHR R3 ; math.c:78      SHR R3
.org 0x113D
    RCR R2 ; math.c:79      RCR R2
.org 0x113F
    BCC +2 ; math.c:80      BCC __mul_next
.org 0x1141
    ADD16 RP2,RP0 ; math.c:81      ADD16 RP2,RP0
.org 0x1143
    ADD16 RP0,RP0 ; math.c:83      ADD16 RP0,RP0
.org 0x1145
    TEST R3,R3 ; math.c:84      TEST R3,R3
.org 0x1147
    BNE -14 ; math.c:85      BNE __mul_loop
.org 0x1149
    TEST R2,R2 ; math.c:86      TEST R2,R2
.org 0x114B
    BNE -18 ; math.c:87      BNE __mul_loop
.org 0x114D
    MOV16 RP0,RP2 ; math.c:88      MOV16 RP0,RP2
.org 0x114F
    RET ; math.c:89      RET
