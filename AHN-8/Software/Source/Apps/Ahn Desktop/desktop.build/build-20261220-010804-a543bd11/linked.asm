; Linked AHN-8 image / ISA 1.0
.org 0x0000
    .byte 0x00,0x10
.org 0x1000
    DI ; DI
.org 0x1001
    SETSP 0xE000 ; SETSP 0xE000
.org 0x1004
    LD16 RP0,[0x0F80] ; LD16 RP0,[0x0F80]
.org 0x1008
    LDI16 RP1,0x3841 ; LDI16 RP1,0x3841
.org 0x100C
    CMP16 RP0,RP1 ; CMP16 RP0,RP1
.org 0x100E
    BNE +47 ; BNE __bios_fault
.org 0x1010
    LD16 RP0,[0x0F82] ; LD16 RP0,[0x0F82]
.org 0x1014
    LDI16 RP1,0x4942 ; LDI16 RP1,0x4942
.org 0x1018
    CMP16 RP0,RP1 ; CMP16 RP0,RP1
.org 0x101A
    BNE +35 ; BNE __bios_fault
.org 0x101C
    LD R0,[0x0F84] ; LD R0,[0x0F84]
.org 0x1020
    LDI R1,0x01 ; LDI R1,1
.org 0x1023
    CMP R0,R1 ; CMP R0,R1
.org 0x1025
    BNE +24 ; BNE __bios_fault
.org 0x1027
    LD R0,[0x0F86] ; LD R0,[0x0F86]
.org 0x102B
    LDI R1,0x0F ; LDI R1,15
.org 0x102E
    CMP R0,R1 ; CMP R0,R1
.org 0x1030
    BLO +13 ; BLO __bios_fault
.org 0x1032
    LD R0,[0x0F87] ; LD R0,[0x0F87]
.org 0x1036
    LDI R1,0x03 ; LDI R1,3
.org 0x1039
    CMP R0,R1 ; CMP R0,R1
.org 0x103B
    BNE +2 ; BNE __bios_fault
.org 0x103D
    JR +7 ; JR __bios_ready
.org 0x103F
    LDI16 RP0,0xE001 ; LDI16 RP0,0xE001
.org 0x1043
    HALT ; HALT
.org 0x1044
    JR -3 ; JR __bios_halt
.org 0x1046
    LDI16 RP3,0xC000 ; LDI16 RP3,0xC000
.org 0x104A
    LDI16 RP0,0x8010 ; LDI16 RP0,0x8010
.org 0x104E
    LDI R2,0x00 ; LDI R2,0
.org 0x1051
    LDI16 RP2,0x0646 ; LDI16 RP2,1606
.org 0x1055
    STX [RP0],R2 ; STX [RP0],R2
.org 0x1057
    INC16 RP0 ; INC16 RP0
.org 0x1059
    DEC16 RP2 ; DEC16 RP2
.org 0x105B
    BNE -8 ; BNE __clear
.org 0x105D
    CALL 0x1072 ; CALL 4210
.org 0x1060
    CALL 0x1492 ; CALL 5266
.org 0x1063
    CALL 0x2F1B ; CALL 12059
.org 0x1066
    CALL 0x3D69 ; CALL 15721
.org 0x1069
    CALL 0x4394 ; CALL 17300
.org 0x106C
    CALL 0x2C3E ; CALL 11326
.org 0x106F
    JMP 0x0208 ; JMP 0x0208
.org 0x1072
    LDI16 RP0,0x8010 ; font.c:9      LDI16 RP0,c_666F6E74
.org 0x1076
    LDI16 RP1,0x1092 ; font.c:10      LDI16 RP1,init_0
.org 0x107A
    LDI16 RP2,0x0400 ; font.c:11      LDI16 RP2,1024
.org 0x107E
    PUSH16 RP3 ; font.c:12      PUSH16 RP3
.org 0x1080
    LDX R6,[RP1] ; font.c:14      LDX R6,[RP1]
.org 0x1082
    STX [RP0],R6 ; font.c:15      STX [RP0],R6
.org 0x1084
    INC16 RP0 ; font.c:16      INC16 RP0
.org 0x1086
    INC16 RP1 ; font.c:17      INC16 RP1
.org 0x1088
    DEC16 RP2 ; font.c:18      DEC16 RP2
.org 0x108A
    BNE -12 ; font.c:19      BNE L_1
.org 0x108C
    POP16 RP3 ; font.c:20      POP16 RP3
.org 0x108E
    RET ; font.c:21      RET
.org 0x108F
    HALT ; font.c:23      HALT
.org 0x1090
    JR -3 ; font.c:24      JR __frame_fault
.org 0x1092
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x10A2
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x10B2
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x10C2
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x10D2
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x10E2
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x10F2
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1102
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1112
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1122
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1132
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1142
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1152
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1162
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1172
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1182
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1192
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x10,0x10,0x10,0x10,0x10,0x00,0x10,0x00
.org 0x11A2
    .byte 0x28,0x28,0x28,0x00,0x00,0x00,0x00,0x00,0x28,0x28,0x7C,0x28,0x7C,0x28,0x28,0x00
.org 0x11B2
    .byte 0x10,0x3C,0x50,0x38,0x14,0x78,0x10,0x00,0x64,0x64,0x08,0x10,0x20,0x4C,0x4C,0x00
.org 0x11C2
    .byte 0x30,0x48,0x50,0x20,0x54,0x48,0x34,0x00,0x10,0x10,0x20,0x00,0x00,0x00,0x00,0x00
.org 0x11D2
    .byte 0x08,0x10,0x20,0x20,0x20,0x10,0x08,0x00,0x20,0x10,0x08,0x08,0x08,0x10,0x20,0x00
.org 0x11E2
    .byte 0x00,0x54,0x38,0x7C,0x38,0x54,0x00,0x00,0x00,0x10,0x10,0x7C,0x10,0x10,0x00,0x00
.org 0x11F2
    .byte 0x00,0x00,0x00,0x00,0x10,0x10,0x20,0x00,0x00,0x00,0x00,0x7C,0x00,0x00,0x00,0x00
.org 0x1202
    .byte 0x00,0x00,0x00,0x00,0x00,0x30,0x30,0x00,0x04,0x04,0x08,0x10,0x20,0x40,0x40,0x00
.org 0x1212
    .byte 0x38,0x44,0x4C,0x54,0x64,0x44,0x38,0x00,0x10,0x30,0x10,0x10,0x10,0x10,0x38,0x00
.org 0x1222
    .byte 0x38,0x44,0x04,0x08,0x10,0x20,0x7C,0x00,0x78,0x04,0x04,0x38,0x04,0x04,0x78,0x00
.org 0x1232
    .byte 0x08,0x18,0x28,0x48,0x7C,0x08,0x08,0x00,0x7C,0x40,0x40,0x78,0x04,0x04,0x78,0x00
.org 0x1242
    .byte 0x38,0x40,0x40,0x78,0x44,0x44,0x38,0x00,0x7C,0x04,0x08,0x10,0x20,0x20,0x20,0x00
.org 0x1252
    .byte 0x38,0x44,0x44,0x38,0x44,0x44,0x38,0x00,0x38,0x44,0x44,0x3C,0x04,0x04,0x38,0x00
.org 0x1262
    .byte 0x00,0x10,0x10,0x00,0x10,0x10,0x00,0x00,0x00,0x10,0x10,0x00,0x10,0x10,0x20,0x00
.org 0x1272
    .byte 0x04,0x08,0x10,0x20,0x10,0x08,0x04,0x00,0x00,0x00,0x7C,0x00,0x7C,0x00,0x00,0x00
.org 0x1282
    .byte 0x40,0x20,0x10,0x08,0x10,0x20,0x40,0x00,0x38,0x44,0x04,0x08,0x10,0x00,0x10,0x00
.org 0x1292
    .byte 0x38,0x44,0x5C,0x54,0x5C,0x40,0x38,0x00,0x38,0x44,0x44,0x7C,0x44,0x44,0x44,0x00
.org 0x12A2
    .byte 0x78,0x44,0x44,0x78,0x44,0x44,0x78,0x00,0x38,0x44,0x40,0x40,0x40,0x44,0x38,0x00
.org 0x12B2
    .byte 0x78,0x44,0x44,0x44,0x44,0x44,0x78,0x00,0x7C,0x40,0x40,0x78,0x40,0x40,0x7C,0x00
.org 0x12C2
    .byte 0x7C,0x40,0x40,0x78,0x40,0x40,0x40,0x00,0x38,0x44,0x40,0x5C,0x44,0x44,0x3C,0x00
.org 0x12D2
    .byte 0x44,0x44,0x44,0x7C,0x44,0x44,0x44,0x00,0x38,0x10,0x10,0x10,0x10,0x10,0x38,0x00
.org 0x12E2
    .byte 0x1C,0x08,0x08,0x08,0x48,0x48,0x30,0x00,0x44,0x48,0x50,0x60,0x50,0x48,0x44,0x00
.org 0x12F2
    .byte 0x40,0x40,0x40,0x40,0x40,0x40,0x7C,0x00,0x44,0x6C,0x54,0x54,0x44,0x44,0x44,0x00
.org 0x1302
    .byte 0x44,0x64,0x54,0x4C,0x44,0x44,0x44,0x00,0x38,0x44,0x44,0x44,0x44,0x44,0x38,0x00
.org 0x1312
    .byte 0x78,0x44,0x44,0x78,0x40,0x40,0x40,0x00,0x38,0x44,0x44,0x44,0x54,0x48,0x34,0x00
.org 0x1322
    .byte 0x78,0x44,0x44,0x78,0x50,0x48,0x44,0x00,0x3C,0x40,0x40,0x38,0x04,0x04,0x78,0x00
.org 0x1332
    .byte 0x7C,0x10,0x10,0x10,0x10,0x10,0x10,0x00,0x44,0x44,0x44,0x44,0x44,0x44,0x38,0x00
.org 0x1342
    .byte 0x44,0x44,0x44,0x44,0x44,0x28,0x10,0x00,0x44,0x44,0x44,0x54,0x54,0x6C,0x44,0x00
.org 0x1352
    .byte 0x44,0x44,0x28,0x10,0x28,0x44,0x44,0x00,0x44,0x44,0x28,0x10,0x10,0x10,0x10,0x00
.org 0x1362
    .byte 0x7C,0x04,0x08,0x10,0x20,0x40,0x7C,0x00,0x38,0x20,0x20,0x20,0x20,0x20,0x38,0x00
.org 0x1372
    .byte 0x40,0x40,0x20,0x10,0x08,0x04,0x04,0x00,0x38,0x08,0x08,0x08,0x08,0x08,0x38,0x00
.org 0x1382
    .byte 0x10,0x28,0x44,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x7C,0x00
.org 0x1392
    .byte 0x20,0x10,0x08,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x38,0x04,0x3C,0x44,0x3C,0x00
.org 0x13A2
    .byte 0x40,0x40,0x78,0x44,0x44,0x44,0x78,0x00,0x00,0x00,0x38,0x44,0x40,0x44,0x38,0x00
.org 0x13B2
    .byte 0x04,0x04,0x3C,0x44,0x44,0x44,0x3C,0x00,0x00,0x00,0x38,0x44,0x7C,0x40,0x38,0x00
.org 0x13C2
    .byte 0x18,0x24,0x20,0x70,0x20,0x20,0x20,0x00,0x00,0x00,0x3C,0x44,0x3C,0x04,0x38,0x00
.org 0x13D2
    .byte 0x40,0x40,0x78,0x44,0x44,0x44,0x44,0x00,0x10,0x00,0x30,0x10,0x10,0x10,0x38,0x00
.org 0x13E2
    .byte 0x08,0x00,0x18,0x08,0x08,0x48,0x30,0x00,0x40,0x40,0x48,0x50,0x60,0x50,0x48,0x00
.org 0x13F2
    .byte 0x30,0x10,0x10,0x10,0x10,0x10,0x38,0x00,0x00,0x00,0x68,0x54,0x54,0x54,0x54,0x00
.org 0x1402
    .byte 0x00,0x00,0x78,0x44,0x44,0x44,0x44,0x00,0x00,0x00,0x38,0x44,0x44,0x44,0x38,0x00
.org 0x1412
    .byte 0x00,0x00,0x78,0x44,0x78,0x40,0x40,0x00,0x00,0x00,0x3C,0x44,0x3C,0x04,0x04,0x00
.org 0x1422
    .byte 0x00,0x00,0x58,0x64,0x40,0x40,0x40,0x00,0x00,0x00,0x3C,0x40,0x38,0x04,0x78,0x00
.org 0x1432
    .byte 0x20,0x20,0x70,0x20,0x20,0x24,0x18,0x00,0x00,0x00,0x44,0x44,0x44,0x4C,0x34,0x00
.org 0x1442
    .byte 0x00,0x00,0x44,0x44,0x44,0x28,0x10,0x00,0x00,0x00,0x44,0x44,0x54,0x54,0x28,0x00
.org 0x1452
    .byte 0x00,0x00,0x44,0x28,0x10,0x28,0x44,0x00,0x00,0x00,0x44,0x44,0x3C,0x04,0x38,0x00
.org 0x1462
    .byte 0x00,0x00,0x7C,0x08,0x10,0x20,0x7C,0x00,0x0C,0x10,0x10,0x60,0x10,0x10,0x0C,0x00
.org 0x1472
    .byte 0x10,0x10,0x10,0x10,0x10,0x10,0x10,0x00,0x60,0x10,0x10,0x0C,0x10,0x10,0x60,0x00
.org 0x1482
    .byte 0x00,0x00,0x24,0x58,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1492
    RET ; main.c:111      RET
.org 0x1493
    LDI16 RP1,0x0010 ; main.c:115      LDI16 RP1,16
.org 0x1497
    SUB16 RP3,RP1 ; main.c:116      SUB16 RP3,RP1
.org 0x1499
    LDI16 RP1,0xA000 ; main.c:117      LDI16 RP1,0xA000
.org 0x149D
    CMP16 RP3,RP1 ; main.c:118      CMP16 RP3,RP1
.org 0x149F
    BHS +3 ; main.c:119      BHS +3
.org 0x14A1
    JMP 0x2ED4 ; main.c:120      JMP __frame_fault
.org 0x14A4
    LDS16 RP0,[SP+8] ; main.c:121      LDS16 RP0,[SP+8]
.org 0x14A7
    STXI16 [RP3+0],RP0 ; main.c:122      STXI16 [RP3+0],RP0
.org 0x14AA
    LDS16 RP0,[SP+6] ; main.c:123      LDS16 RP0,[SP+6]
.org 0x14AD
    STXI16 [RP3+2],RP0 ; main.c:124      STXI16 [RP3+2],RP0
.org 0x14B0
    LDS16 RP0,[SP+4] ; main.c:125      LDS16 RP0,[SP+4]
.org 0x14B3
    STXI16 [RP3+4],RP0 ; main.c:126      STXI16 [RP3+4],RP0
.org 0x14B6
    LDS16 RP0,[SP+2] ; main.c:127      LDS16 RP0,[SP+2]
.org 0x14B9
    STXI16 [RP3+6],RP0 ; main.c:128      STXI16 [RP3+6],RP0
.org 0x14BC
    LDXI16 RP0,[RP3+0] ; main.c:132      LDXI16 RP0,[RP3+0]
.org 0x14BF
    PUSH16 RP0 ; main.c:133      PUSH16 RP0
.org 0x14C1
    LDXI16 RP0,[RP3+2] ; main.c:134      LDXI16 RP0,[RP3+2]
.org 0x14C4
    PUSH16 RP0 ; main.c:135      PUSH16 RP0
.org 0x14C6
    LDXI16 RP0,[RP3+4] ; main.c:136      LDXI16 RP0,[RP3+4]
.org 0x14C9
    PUSH16 RP0 ; main.c:137      PUSH16 RP0
.org 0x14CB
    LDXI16 RP0,[RP3+6] ; main.c:138      LDXI16 RP0,[RP3+6]
.org 0x14CE
    PUSH16 RP0 ; main.c:139      PUSH16 RP0
.org 0x14D0
    CALL 0x2F38 ; main.c:140      CALL c_636C6970
.org 0x14D3
    ADJSP +8 ; main.c:141      ADJSP +8
.org 0x14D5
    LD16 RP0,[0x84DB] ; main.c:142      LD16 RP0,[c_637830]
.org 0x14D9
    LD16 RP1,[0x84DF] ; main.c:143      LD16 RP1,[c_637831]
.org 0x14DD
    CMP16 RP0,RP1 ; main.c:144      CMP16 RP0,RP1
.org 0x14DF
    BGE +32 ; main.c:145      BGE L_7
.org 0x14E1
    LD16 RP0,[0x84DD] ; main.c:147      LD16 RP0,[c_637930]
.org 0x14E5
    LD16 RP1,[0x84E1] ; main.c:148      LD16 RP1,[c_637931]
.org 0x14E9
    CMP16 RP0,RP1 ; main.c:149      CMP16 RP0,RP1
.org 0x14EB
    LDI16 RP0,0x0001 ; main.c:150      LDI16 RP0,1
.org 0x14EF
    BGE +4 ; main.c:151      BGE +4
.org 0x14F1
    LDI16 RP0,0x0000 ; main.c:152      LDI16 RP0,0
.org 0x14F5
    OR R0,R1 ; main.c:153      OR R0,R1
.org 0x14F7
    LDI16 RP0,0x0000 ; main.c:154      LDI16 RP0,0
.org 0x14FB
    BEQ +2 ; main.c:155      BEQ +2
.org 0x14FD
    INC16 RP0 ; main.c:156      INC16 RP0
.org 0x14FF
    JR +4 ; main.c:157      JR L_8
.org 0x1501
    LDI16 RP0,0x0001 ; main.c:159      LDI16 RP0,1
.org 0x1505
    OR R0,R1 ; main.c:161      OR R0,R1
.org 0x1507
    BEQ +7 ; main.c:162      BEQ L_5
.org 0x1509
    LDI16 RP0,0x0000 ; main.c:164      LDI16 RP0,0
.org 0x150D
    JMP 0x1595 ; main.c:165      JMP L_1
.org 0x1510
    CALL 0x3CA3 ; main.c:168      CALL c_7061696E745F6465736B746F70
.org 0x1513
    LDI16 RP0,0x0000 ; main.c:169      LDI16 RP0,0x0000
.org 0x1517
    LDI R1,0x00 ; main.c:170      LDI R1,0
.org 0x151A
    STXI [RP3+8],R0 ; main.c:171      STXI [RP3+8],R0
.org 0x151D
    LDXI R0,[RP3+8] ; main.c:173      LDXI R0,[RP3+8]
.org 0x1520
    LDI R1,0x00 ; main.c:174      LDI R1,0
.org 0x1523
    LD R2,[0x84B0] ; main.c:175      LD R2,[c_636F756E74]
.org 0x1527
    LDI R3,0x00 ; main.c:176      LDI R3,0
.org 0x152A
    CMP16 RP0,RP1 ; main.c:177      CMP16 RP0,RP1
.org 0x152C
    BGE +47 ; main.c:178      BGE L_12
.org 0x152E
    LDI16 RP0,0x84A8 ; main.c:180      LDI16 RP0,c_6F72646572
.org 0x1532
    LDXI R2,[RP3+8] ; main.c:181      LDXI R2,[RP3+8]
.org 0x1535
    LDI R3,0x00 ; main.c:182      LDI R3,0
.org 0x1538
    ADD16 RP0,RP1 ; main.c:183      ADD16 RP0,RP1
.org 0x153A
    LDX R0,[RP0] ; main.c:184      LDX R0,[RP0]
.org 0x153C
    LDI R1,0x00 ; main.c:185      LDI R1,0
.org 0x153F
    LDI R1,0x00 ; main.c:186      LDI R1,0
.org 0x1542
    PUSH16 RP0 ; main.c:187      PUSH16 RP0
.org 0x1544
    CALL 0x26DE ; main.c:188      CALL fn_draw_window_83
.org 0x1547
    ADJSP +2 ; main.c:189      ADJSP +2
.org 0x1549
    LDXI R0,[RP3+8] ; main.c:191      LDXI R0,[RP3+8]
.org 0x154C
    LDI R1,0x00 ; main.c:192      LDI R1,0
.org 0x154F
    MOV16 RP2,RP0 ; main.c:193      MOV16 RP2,RP0
.org 0x1551
    INC16 RP0 ; main.c:194      INC16 RP0
.org 0x1553
    LDI R1,0x00 ; main.c:195      LDI R1,0
.org 0x1556
    STXI [RP3+8],R0 ; main.c:196      STXI [RP3+8],R0
.org 0x1559
    MOV16 RP0,RP2 ; main.c:197      MOV16 RP0,RP2
.org 0x155B
    JR -64 ; main.c:198      JR L_10
.org 0x155D
    CALL 0x3CAD ; main.c:201      CALL c_7061696E745F706F707570
.org 0x1560
    LD R0,[0x84BA] ; main.c:203      LD R0,[c_64726167]
.org 0x1564
    LDI R1,0x00 ; main.c:204      LDI R1,0
.org 0x1567
    OR R0,R1 ; main.c:205      OR R0,R1
.org 0x1569
    BEQ +38 ; main.c:206      BEQ L_13
.org 0x156B
    LD16 RP0,[0x84C1] ; main.c:208      LD16 RP0,[c_6478]
.org 0x156F
    PUSH16 RP0 ; main.c:209      PUSH16 RP0
.org 0x1571
    LD16 RP0,[0x84C3] ; main.c:210      LD16 RP0,[c_6479]
.org 0x1575
    PUSH16 RP0 ; main.c:211      PUSH16 RP0
.org 0x1577
    LD16 RP0,[0x84C5] ; main.c:212      LD16 RP0,[c_6477]
.org 0x157B
    PUSH16 RP0 ; main.c:213      PUSH16 RP0
.org 0x157D
    LD16 RP0,[0x84C7] ; main.c:214      LD16 RP0,[c_6468]
.org 0x1581
    PUSH16 RP0 ; main.c:215      PUSH16 RP0
.org 0x1583
    LDI16 RP0,0x0001 ; main.c:216      LDI16 RP0,0x0001
.org 0x1587
    LDI R1,0x00 ; main.c:217      LDI R1,0
.org 0x158A
    PUSH16 RP0 ; main.c:218      PUSH16 RP0
.org 0x158C
    CALL 0x316A ; main.c:219      CALL c_6672616D65
.org 0x158F
    ADJSP +10 ; main.c:220      ADJSP +10
.org 0x1591
    LDI16 RP0,0x0000 ; main.c:223      LDI16 RP0,0
.org 0x1595
    LDI16 RP1,0x0010 ; main.c:225      LDI16 RP1,16
.org 0x1599
    ADD16 RP3,RP1 ; main.c:226      ADD16 RP3,RP1
.org 0x159B
    RET ; main.c:227      RET
.org 0x159C
    LDI16 RP1,0x000E ; main.c:231      LDI16 RP1,14
.org 0x15A0
    SUB16 RP3,RP1 ; main.c:232      SUB16 RP3,RP1
.org 0x15A2
    LDI16 RP1,0xA000 ; main.c:233      LDI16 RP1,0xA000
.org 0x15A6
    CMP16 RP3,RP1 ; main.c:234      CMP16 RP3,RP1
.org 0x15A8
    BHS +3 ; main.c:235      BHS +3
.org 0x15AA
    JMP 0x2ED4 ; main.c:236      JMP __frame_fault
.org 0x15AD
    LDI16 RP0,0x0000 ; main.c:239      LDI16 RP0,0x0000
.org 0x15B1
    PUSH16 RP0 ; main.c:240      PUSH16 RP0
.org 0x15B3
    LDI16 RP0,0x0000 ; main.c:241      LDI16 RP0,0x0000
.org 0x15B7
    PUSH16 RP0 ; main.c:242      PUSH16 RP0
.org 0x15B9
    LDI16 RP0,0x0140 ; main.c:243      LDI16 RP0,0x0140
.org 0x15BD
    PUSH16 RP0 ; main.c:244      PUSH16 RP0
.org 0x15BF
    LDI16 RP0,0x00F0 ; main.c:245      LDI16 RP0,0x00F0
.org 0x15C3
    PUSH16 RP0 ; main.c:246      PUSH16 RP0
.org 0x15C5
    CALL 0x1493 ; main.c:247      CALL c_72657061696E74
.org 0x15C8
    ADJSP +8 ; main.c:248      ADJSP +8
.org 0x15CA
    LDI16 RP0,0x0000 ; main.c:250      LDI16 RP0,0
.org 0x15CE
    LDI16 RP1,0x000E ; main.c:252      LDI16 RP1,14
.org 0x15D2
    ADD16 RP3,RP1 ; main.c:253      ADD16 RP3,RP1
.org 0x15D4
    RET ; main.c:254      RET
.org 0x15D5
    LDI16 RP1,0x000E ; main.c:258      LDI16 RP1,14
.org 0x15D9
    SUB16 RP3,RP1 ; main.c:259      SUB16 RP3,RP1
.org 0x15DB
    LDI16 RP1,0xA000 ; main.c:260      LDI16 RP1,0xA000
.org 0x15DF
    CMP16 RP3,RP1 ; main.c:261      CMP16 RP3,RP1
.org 0x15E1
    BHS +3 ; main.c:262      BHS +3
.org 0x15E3
    JMP 0x2ED4 ; main.c:263      JMP __frame_fault
.org 0x15E6
    LDS16 RP0,[SP+2] ; main.c:264      LDS16 RP0,[SP+2]
.org 0x15E9
    STXI [RP3+0],R0 ; main.c:265      STXI [RP3+0],R0
.org 0x15EC
    LDXI R0,[RP3+0] ; main.c:268      LDXI R0,[RP3+0]
.org 0x15EF
    LDI R1,0x00 ; main.c:269      LDI R1,0
.org 0x15F2
    LDI16 RP1,0x0008 ; main.c:270      LDI16 RP1,0x0008
.org 0x15F6
    CMP16 RP0,RP1 ; main.c:271      CMP16 RP0,RP1
.org 0x15F8
    BGE +50 ; main.c:272      BGE L_23
.org 0x15FA
    LDI16 RP0,0x8410 ; main.c:274      LDI16 RP0,c_77696E
.org 0x15FE
    LDXI R2,[RP3+0] ; main.c:275      LDXI R2,[RP3+0]
.org 0x1601
    LDI R3,0x00 ; main.c:276      LDI R3,0
.org 0x1604
    PUSH16 RP0 ; main.c:277      PUSH16 RP0
.org 0x1606
    MOV16 RP0,RP1 ; main.c:278      MOV16 RP0,RP1
.org 0x1608
    LDI16 RP1,0x0013 ; main.c:279      LDI16 RP1,19
.org 0x160C
    CALL 0x2ED7 ; main.c:280      CALL __mul
.org 0x160F
    MOV16 RP1,RP0 ; main.c:281      MOV16 RP1,RP0
.org 0x1611
    POP16 RP0 ; main.c:282      POP16 RP0
.org 0x1613
    ADD16 RP0,RP1 ; main.c:283      ADD16 RP0,RP1
.org 0x1615
    LDI16 RP1,0x0010 ; main.c:284      LDI16 RP1,16
.org 0x1619
    ADD16 RP0,RP1 ; main.c:285      ADD16 RP0,RP1
.org 0x161B
    LDX R0,[RP0] ; main.c:286      LDX R0,[RP0]
.org 0x161D
    LDI R1,0x00 ; main.c:287      LDI R1,0
.org 0x1620
    OR R0,R1 ; main.c:288      OR R0,R1
.org 0x1622
    LDI16 RP0,0x0000 ; main.c:289      LDI16 RP0,0
.org 0x1626
    BEQ +2 ; main.c:290      BEQ +2
.org 0x1628
    INC16 RP0 ; main.c:291      INC16 RP0
.org 0x162A
    JR +4 ; main.c:292      JR L_24
.org 0x162C
    LDI16 RP0,0x0000 ; main.c:294      LDI16 RP0,0
.org 0x1630
    OR R0,R1 ; main.c:296      OR R0,R1
.org 0x1632
    BNE +3 ; main.c:297      BNE +3
.org 0x1634
    JMP 0x16D6 ; main.c:298      JMP L_21
.org 0x1637
    LDI16 RP0,0x8410 ; main.c:299      LDI16 RP0,c_77696E
.org 0x163B
    LDXI R2,[RP3+0] ; main.c:300      LDXI R2,[RP3+0]
.org 0x163E
    LDI R3,0x00 ; main.c:301      LDI R3,0
.org 0x1641
    PUSH16 RP0 ; main.c:302      PUSH16 RP0
.org 0x1643
    MOV16 RP0,RP1 ; main.c:303      MOV16 RP0,RP1
.org 0x1645
    LDI16 RP1,0x0013 ; main.c:304      LDI16 RP1,19
.org 0x1649
    CALL 0x2ED7 ; main.c:305      CALL __mul
.org 0x164C
    MOV16 RP1,RP0 ; main.c:306      MOV16 RP1,RP0
.org 0x164E
    POP16 RP0 ; main.c:307      POP16 RP0
.org 0x1650
    ADD16 RP0,RP1 ; main.c:308      ADD16 RP0,RP1
.org 0x1652
    LDX16 RP0,[RP0] ; main.c:309      LDX16 RP0,[RP0]
.org 0x1654
    PUSH16 RP0 ; main.c:310      PUSH16 RP0
.org 0x1656
    LDI16 RP0,0x8410 ; main.c:311      LDI16 RP0,c_77696E
.org 0x165A
    LDXI R2,[RP3+0] ; main.c:312      LDXI R2,[RP3+0]
.org 0x165D
    LDI R3,0x00 ; main.c:313      LDI R3,0
.org 0x1660
    PUSH16 RP0 ; main.c:314      PUSH16 RP0
.org 0x1662
    MOV16 RP0,RP1 ; main.c:315      MOV16 RP0,RP1
.org 0x1664
    LDI16 RP1,0x0013 ; main.c:316      LDI16 RP1,19
.org 0x1668
    CALL 0x2ED7 ; main.c:317      CALL __mul
.org 0x166B
    MOV16 RP1,RP0 ; main.c:318      MOV16 RP1,RP0
.org 0x166D
    POP16 RP0 ; main.c:319      POP16 RP0
.org 0x166F
    ADD16 RP0,RP1 ; main.c:320      ADD16 RP0,RP1
.org 0x1671
    LDI16 RP1,0x0002 ; main.c:321      LDI16 RP1,2
.org 0x1675
    ADD16 RP0,RP1 ; main.c:322      ADD16 RP0,RP1
.org 0x1677
    LDX16 RP0,[RP0] ; main.c:323      LDX16 RP0,[RP0]
.org 0x1679
    PUSH16 RP0 ; main.c:324      PUSH16 RP0
.org 0x167B
    LDI16 RP0,0x8410 ; main.c:325      LDI16 RP0,c_77696E
.org 0x167F
    LDXI R2,[RP3+0] ; main.c:326      LDXI R2,[RP3+0]
.org 0x1682
    LDI R3,0x00 ; main.c:327      LDI R3,0
.org 0x1685
    PUSH16 RP0 ; main.c:328      PUSH16 RP0
.org 0x1687
    MOV16 RP0,RP1 ; main.c:329      MOV16 RP0,RP1
.org 0x1689
    LDI16 RP1,0x0013 ; main.c:330      LDI16 RP1,19
.org 0x168D
    CALL 0x2ED7 ; main.c:331      CALL __mul
.org 0x1690
    MOV16 RP1,RP0 ; main.c:332      MOV16 RP1,RP0
.org 0x1692
    POP16 RP0 ; main.c:333      POP16 RP0
.org 0x1694
    ADD16 RP0,RP1 ; main.c:334      ADD16 RP0,RP1
.org 0x1696
    LDI16 RP1,0x0004 ; main.c:335      LDI16 RP1,4
.org 0x169A
    ADD16 RP0,RP1 ; main.c:336      ADD16 RP0,RP1
.org 0x169C
    LDX16 RP0,[RP0] ; main.c:337      LDX16 RP0,[RP0]
.org 0x169E
    LDI16 RP1,0x0004 ; main.c:338      LDI16 RP1,0x0004
.org 0x16A2
    ADD16 RP0,RP1 ; main.c:339      ADD16 RP0,RP1
.org 0x16A4
    PUSH16 RP0 ; main.c:340      PUSH16 RP0
.org 0x16A6
    LDI16 RP0,0x8410 ; main.c:341      LDI16 RP0,c_77696E
.org 0x16AA
    LDXI R2,[RP3+0] ; main.c:342      LDXI R2,[RP3+0]
.org 0x16AD
    LDI R3,0x00 ; main.c:343      LDI R3,0
.org 0x16B0
    PUSH16 RP0 ; main.c:344      PUSH16 RP0
.org 0x16B2
    MOV16 RP0,RP1 ; main.c:345      MOV16 RP0,RP1
.org 0x16B4
    LDI16 RP1,0x0013 ; main.c:346      LDI16 RP1,19
.org 0x16B8
    CALL 0x2ED7 ; main.c:347      CALL __mul
.org 0x16BB
    MOV16 RP1,RP0 ; main.c:348      MOV16 RP1,RP0
.org 0x16BD
    POP16 RP0 ; main.c:349      POP16 RP0
.org 0x16BF
    ADD16 RP0,RP1 ; main.c:350      ADD16 RP0,RP1
.org 0x16C1
    LDI16 RP1,0x0006 ; main.c:351      LDI16 RP1,6
.org 0x16C5
    ADD16 RP0,RP1 ; main.c:352      ADD16 RP0,RP1
.org 0x16C7
    LDX16 RP0,[RP0] ; main.c:353      LDX16 RP0,[RP0]
.org 0x16C9
    LDI16 RP1,0x0004 ; main.c:354      LDI16 RP1,0x0004
.org 0x16CD
    ADD16 RP0,RP1 ; main.c:355      ADD16 RP0,RP1
.org 0x16CF
    PUSH16 RP0 ; main.c:356      PUSH16 RP0
.org 0x16D1
    CALL 0x1493 ; main.c:357      CALL c_72657061696E74
.org 0x16D4
    ADJSP +8 ; main.c:358      ADJSP +8
.org 0x16D6
    LDI16 RP0,0x0000 ; main.c:361      LDI16 RP0,0
.org 0x16DA
    LDI16 RP1,0x000E ; main.c:363      LDI16 RP1,14
.org 0x16DE
    ADD16 RP3,RP1 ; main.c:364      ADD16 RP3,RP1
.org 0x16E0
    RET ; main.c:365      RET
.org 0x16E1
    LDI16 RP1,0x000E ; main.c:369      LDI16 RP1,14
.org 0x16E5
    SUB16 RP3,RP1 ; main.c:370      SUB16 RP3,RP1
.org 0x16E7
    LDI16 RP1,0xA000 ; main.c:371      LDI16 RP1,0xA000
.org 0x16EB
    CMP16 RP3,RP1 ; main.c:372      CMP16 RP3,RP1
.org 0x16ED
    BHS +3 ; main.c:373      BHS +3
.org 0x16EF
    JMP 0x2ED4 ; main.c:374      JMP __frame_fault
.org 0x16F2
    LDS16 RP0,[SP+2] ; main.c:375      LDS16 RP0,[SP+2]
.org 0x16F5
    STXI [RP3+0],R0 ; main.c:376      STXI [RP3+0],R0
.org 0x16F8
    LD R0,[0x84B1] ; main.c:381      LD R0,[c_616374697665]
.org 0x16FC
    LDI R1,0x00 ; main.c:382      LDI R1,0
.org 0x16FF
    LDI16 RP1,0x0008 ; main.c:383      LDI16 RP1,0x0008
.org 0x1703
    CMP16 RP0,RP1 ; main.c:384      CMP16 RP0,RP1
.org 0x1705
    BGE +67 ; main.c:385      BGE L_32
.org 0x1707
    LDI16 RP0,0x8410 ; main.c:387      LDI16 RP0,c_77696E
.org 0x170B
    LD R2,[0x84B1] ; main.c:388      LD R2,[c_616374697665]
.org 0x170F
    LDI R3,0x00 ; main.c:389      LDI R3,0
.org 0x1712
    PUSH16 RP0 ; main.c:390      PUSH16 RP0
.org 0x1714
    MOV16 RP0,RP1 ; main.c:391      MOV16 RP0,RP1
.org 0x1716
    LDI16 RP1,0x0013 ; main.c:392      LDI16 RP1,19
.org 0x171A
    CALL 0x2ED7 ; main.c:393      CALL __mul
.org 0x171D
    MOV16 RP1,RP0 ; main.c:394      MOV16 RP1,RP0
.org 0x171F
    POP16 RP0 ; main.c:395      POP16 RP0
.org 0x1721
    ADD16 RP0,RP1 ; main.c:396      ADD16 RP0,RP1
.org 0x1723
    LDI16 RP1,0x0010 ; main.c:397      LDI16 RP1,16
.org 0x1727
    ADD16 RP0,RP1 ; main.c:398      ADD16 RP0,RP1
.org 0x1729
    LDX R0,[RP0] ; main.c:399      LDX R0,[RP0]
.org 0x172B
    LDI R1,0x00 ; main.c:400      LDI R1,0
.org 0x172E
    LDI16 RP1,0x0002 ; main.c:401      LDI16 RP1,0x0002
.org 0x1732
    CMP16 RP0,RP1 ; main.c:402      CMP16 RP0,RP1
.org 0x1734
    LDI16 RP0,0x0001 ; main.c:403      LDI16 RP0,1
.org 0x1738
    BNE +4 ; main.c:404      BNE +4
.org 0x173A
    LDI16 RP0,0x0000 ; main.c:405      LDI16 RP0,0
.org 0x173E
    OR R0,R1 ; main.c:406      OR R0,R1
.org 0x1740
    LDI16 RP0,0x0000 ; main.c:407      LDI16 RP0,0
.org 0x1744
    BEQ +2 ; main.c:408      BEQ +2
.org 0x1746
    INC16 RP0 ; main.c:409      INC16 RP0
.org 0x1748
    JR +4 ; main.c:410      JR L_33
.org 0x174A
    LDI16 RP0,0x0001 ; main.c:412      LDI16 RP0,1
.org 0x174E
    OR R0,R1 ; main.c:414      OR R0,R1
.org 0x1750
    BEQ +7 ; main.c:415      BEQ L_30
.org 0x1752
    LDI16 RP0,0x0000 ; main.c:417      LDI16 RP0,0
.org 0x1756
    JMP 0x193E ; main.c:418      JMP L_25
.org 0x1759
    LDI16 RP0,0x0012 ; main.c:421      LDI16 RP0,0x0012
.org 0x175D
    STXI16 [RP3+1],RP0 ; main.c:422      STXI16 [RP3+1],RP0
.org 0x1760
    LDI16 RP0,0x0013 ; main.c:423      LDI16 RP0,0x0013
.org 0x1764
    STXI16 [RP3+3],RP0 ; main.c:424      STXI16 [RP3+3],RP0
.org 0x1767
    LDXI R0,[RP3+0] ; main.c:425      LDXI R0,[RP3+0]
.org 0x176A
    LDI R1,0x00 ; main.c:426      LDI R1,0
.org 0x176D
    LDI16 RP1,0x0001 ; main.c:427      LDI16 RP1,0x0001
.org 0x1771
    CMP16 RP0,RP1 ; main.c:428      CMP16 RP0,RP1
.org 0x1773
    BNE +14 ; main.c:429      BNE L_34
.org 0x1775
    LDI16 RP0,0x0028 ; main.c:431      LDI16 RP0,0x0028
.org 0x1779
    STXI16 [RP3+1],RP0 ; main.c:432      STXI16 [RP3+1],RP0
.org 0x177C
    LDI16 RP0,0x000F ; main.c:433      LDI16 RP0,0x000F
.org 0x1780
    STXI16 [RP3+3],RP0 ; main.c:434      STXI16 [RP3+3],RP0
.org 0x1783
    LDXI R0,[RP3+0] ; main.c:437      LDXI R0,[RP3+0]
.org 0x1786
    LDI R1,0x00 ; main.c:438      LDI R1,0
.org 0x1789
    LDI16 RP1,0x0002 ; main.c:439      LDI16 RP1,0x0002
.org 0x178D
    CMP16 RP0,RP1 ; main.c:440      CMP16 RP0,RP1
.org 0x178F
    BEQ +34 ; main.c:441      BEQ L_39
.org 0x1791
    LDXI R0,[RP3+0] ; main.c:443      LDXI R0,[RP3+0]
.org 0x1794
    LDI R1,0x00 ; main.c:444      LDI R1,0
.org 0x1797
    LDI16 RP1,0x0003 ; main.c:445      LDI16 RP1,0x0003
.org 0x179B
    CMP16 RP0,RP1 ; main.c:446      CMP16 RP0,RP1
.org 0x179D
    LDI16 RP0,0x0001 ; main.c:447      LDI16 RP0,1
.org 0x17A1
    BEQ +4 ; main.c:448      BEQ +4
.org 0x17A3
    LDI16 RP0,0x0000 ; main.c:449      LDI16 RP0,0
.org 0x17A7
    OR R0,R1 ; main.c:450      OR R0,R1
.org 0x17A9
    LDI16 RP0,0x0000 ; main.c:451      LDI16 RP0,0
.org 0x17AD
    BEQ +2 ; main.c:452      BEQ +2
.org 0x17AF
    INC16 RP0 ; main.c:453      INC16 RP0
.org 0x17B1
    JR +4 ; main.c:454      JR L_40
.org 0x17B3
    LDI16 RP0,0x0001 ; main.c:456      LDI16 RP0,1
.org 0x17B7
    OR R0,R1 ; main.c:458      OR R0,R1
.org 0x17B9
    BEQ +14 ; main.c:459      BEQ L_37
.org 0x17BB
    LDI16 RP0,0x003A ; main.c:461      LDI16 RP0,0x003A
.org 0x17BF
    STXI16 [RP3+1],RP0 ; main.c:462      STXI16 [RP3+1],RP0
.org 0x17C2
    LDI16 RP0,0x0010 ; main.c:463      LDI16 RP0,0x0010
.org 0x17C6
    STXI16 [RP3+3],RP0 ; main.c:464      STXI16 [RP3+3],RP0
.org 0x17C9
    LDXI R0,[RP3+0] ; main.c:468      LDXI R0,[RP3+0]
.org 0x17CC
    LDI R1,0x00 ; main.c:469      LDI R1,0
.org 0x17CF
    LDI16 RP1,0x0004 ; main.c:470      LDI16 RP1,0x0004
.org 0x17D3
    CMP16 RP0,RP1 ; main.c:471      CMP16 RP0,RP1
.org 0x17D5
    BNE +14 ; main.c:472      BNE L_42
.org 0x17D7
    LDI16 RP0,0x004D ; main.c:474      LDI16 RP0,0x004D
.org 0x17DB
    STXI16 [RP3+1],RP0 ; main.c:475      STXI16 [RP3+1],RP0
.org 0x17DE
    LDI16 RP0,0x0011 ; main.c:476      LDI16 RP0,0x0011
.org 0x17E2
    STXI16 [RP3+3],RP0 ; main.c:477      STXI16 [RP3+3],RP0
.org 0x17E5
    LDXI R0,[RP3+0] ; main.c:480      LDXI R0,[RP3+0]
.org 0x17E8
    LDI R1,0x00 ; main.c:481      LDI R1,0
.org 0x17EB
    LDI16 RP1,0x0005 ; main.c:482      LDI16 RP1,0x0005
.org 0x17EF
    CMP16 RP0,RP1 ; main.c:483      CMP16 RP0,RP1
.org 0x17F1
    BNE +14 ; main.c:484      BNE L_45
.org 0x17F3
    LDI16 RP0,0x0061 ; main.c:486      LDI16 RP0,0x0061
.org 0x17F7
    STXI16 [RP3+1],RP0 ; main.c:487      STXI16 [RP3+1],RP0
.org 0x17FA
    LDI16 RP0,0x0011 ; main.c:488      LDI16 RP0,0x0011
.org 0x17FE
    STXI16 [RP3+3],RP0 ; main.c:489      STXI16 [RP3+3],RP0
.org 0x1801
    LDXI R0,[RP3+0] ; main.c:492      LDXI R0,[RP3+0]
.org 0x1804
    LDI R1,0x00 ; main.c:493      LDI R1,0
.org 0x1807
    LDI16 RP1,0x0006 ; main.c:494      LDI16 RP1,0x0006
.org 0x180B
    CMP16 RP0,RP1 ; main.c:495      CMP16 RP0,RP1
.org 0x180D
    BLT +14 ; main.c:496      BLT L_48
.org 0x180F
    LDI16 RP0,0x0076 ; main.c:498      LDI16 RP0,0x0076
.org 0x1813
    STXI16 [RP3+1],RP0 ; main.c:499      STXI16 [RP3+1],RP0
.org 0x1816
    LDI16 RP0,0x0013 ; main.c:500      LDI16 RP0,0x0013
.org 0x181A
    STXI16 [RP3+3],RP0 ; main.c:501      STXI16 [RP3+3],RP0
.org 0x181D
    LDI16 RP0,0x8410 ; main.c:505      LDI16 RP0,c_77696E
.org 0x1821
    LD R2,[0x84B1] ; main.c:506      LD R2,[c_616374697665]
.org 0x1825
    LDI R3,0x00 ; main.c:507      LDI R3,0
.org 0x1828
    PUSH16 RP0 ; main.c:508      PUSH16 RP0
.org 0x182A
    MOV16 RP0,RP1 ; main.c:509      MOV16 RP0,RP1
.org 0x182C
    LDI16 RP1,0x0013 ; main.c:510      LDI16 RP1,19
.org 0x1830
    CALL 0x2ED7 ; main.c:511      CALL __mul
.org 0x1833
    MOV16 RP1,RP0 ; main.c:512      MOV16 RP1,RP0
.org 0x1835
    POP16 RP0 ; main.c:513      POP16 RP0
.org 0x1837
    ADD16 RP0,RP1 ; main.c:514      ADD16 RP0,RP1
.org 0x1839
    LDX16 RP0,[RP0] ; main.c:515      LDX16 RP0,[RP0]
.org 0x183B
    LDI16 RP1,0x0008 ; main.c:516      LDI16 RP1,0x0008
.org 0x183F
    ADD16 RP0,RP1 ; main.c:517      ADD16 RP0,RP1
.org 0x1841
    PUSH16 RP0 ; main.c:518      PUSH16 RP0
.org 0x1843
    LDI16 RP0,0x8410 ; main.c:519      LDI16 RP0,c_77696E
.org 0x1847
    LD R2,[0x84B1] ; main.c:520      LD R2,[c_616374697665]
.org 0x184B
    LDI R3,0x00 ; main.c:521      LDI R3,0
.org 0x184E
    PUSH16 RP0 ; main.c:522      PUSH16 RP0
.org 0x1850
    MOV16 RP0,RP1 ; main.c:523      MOV16 RP0,RP1
.org 0x1852
    LDI16 RP1,0x0013 ; main.c:524      LDI16 RP1,19
.org 0x1856
    CALL 0x2ED7 ; main.c:525      CALL __mul
.org 0x1859
    MOV16 RP1,RP0 ; main.c:526      MOV16 RP1,RP0
.org 0x185B
    POP16 RP0 ; main.c:527      POP16 RP0
.org 0x185D
    ADD16 RP0,RP1 ; main.c:528      ADD16 RP0,RP1
.org 0x185F
    LDI16 RP1,0x0002 ; main.c:529      LDI16 RP1,2
.org 0x1863
    ADD16 RP0,RP1 ; main.c:530      ADD16 RP0,RP1
.org 0x1865
    LDX16 RP0,[RP0] ; main.c:531      LDX16 RP0,[RP0]
.org 0x1867
    LDXI16 RP1,[RP3+1] ; main.c:532      LDXI16 RP1,[RP3+1]
.org 0x186A
    ADD16 RP0,RP1 ; main.c:533      ADD16 RP0,RP1
.org 0x186C
    PUSH16 RP0 ; main.c:534      PUSH16 RP0
.org 0x186E
    LDI16 RP0,0x8410 ; main.c:535      LDI16 RP0,c_77696E
.org 0x1872
    LD R2,[0x84B1] ; main.c:536      LD R2,[c_616374697665]
.org 0x1876
    LDI R3,0x00 ; main.c:537      LDI R3,0
.org 0x1879
    PUSH16 RP0 ; main.c:538      PUSH16 RP0
.org 0x187B
    MOV16 RP0,RP1 ; main.c:539      MOV16 RP0,RP1
.org 0x187D
    LDI16 RP1,0x0013 ; main.c:540      LDI16 RP1,19
.org 0x1881
    CALL 0x2ED7 ; main.c:541      CALL __mul
.org 0x1884
    MOV16 RP1,RP0 ; main.c:542      MOV16 RP1,RP0
.org 0x1886
    POP16 RP0 ; main.c:543      POP16 RP0
.org 0x1888
    ADD16 RP0,RP1 ; main.c:544      ADD16 RP0,RP1
.org 0x188A
    LDI16 RP1,0x0004 ; main.c:545      LDI16 RP1,4
.org 0x188E
    ADD16 RP0,RP1 ; main.c:546      ADD16 RP0,RP1
.org 0x1890
    LDX16 RP0,[RP0] ; main.c:547      LDX16 RP0,[RP0]
.org 0x1892
    LDI16 RP1,0x0010 ; main.c:548      LDI16 RP1,0x0010
.org 0x1896
    SUB16 RP0,RP1 ; main.c:549      SUB16 RP0,RP1
.org 0x1898
    PUSH16 RP0 ; main.c:550      PUSH16 RP0
.org 0x189A
    LDXI16 RP0,[RP3+3] ; main.c:551      LDXI16 RP0,[RP3+3]
.org 0x189D
    PUSH16 RP0 ; main.c:552      PUSH16 RP0
.org 0x189F
    CALL 0x1493 ; main.c:553      CALL c_72657061696E74
.org 0x18A2
    ADJSP +8 ; main.c:554      ADJSP +8
.org 0x18A4
    LDXI R0,[RP3+0] ; main.c:556      LDXI R0,[RP3+0]
.org 0x18A7
    LDI R1,0x00 ; main.c:557      LDI R1,0
.org 0x18AA
    OR R0,R1 ; main.c:558      OR R0,R1
.org 0x18AC
    BEQ +3 ; main.c:559      BEQ +3
.org 0x18AE
    JMP 0x193A ; main.c:560      JMP L_51
.org 0x18B1
    LDI16 RP0,0x8410 ; main.c:561      LDI16 RP0,c_77696E
.org 0x18B5
    LD R2,[0x84B1] ; main.c:562      LD R2,[c_616374697665]
.org 0x18B9
    LDI R3,0x00 ; main.c:563      LDI R3,0
.org 0x18BC
    PUSH16 RP0 ; main.c:564      PUSH16 RP0
.org 0x18BE
    MOV16 RP0,RP1 ; main.c:565      MOV16 RP0,RP1
.org 0x18C0
    LDI16 RP1,0x0013 ; main.c:566      LDI16 RP1,19
.org 0x18C4
    CALL 0x2ED7 ; main.c:567      CALL __mul
.org 0x18C7
    MOV16 RP1,RP0 ; main.c:568      MOV16 RP1,RP0
.org 0x18C9
    POP16 RP0 ; main.c:569      POP16 RP0
.org 0x18CB
    ADD16 RP0,RP1 ; main.c:570      ADD16 RP0,RP1
.org 0x18CD
    LDX16 RP0,[RP0] ; main.c:571      LDX16 RP0,[RP0]
.org 0x18CF
    LDI16 RP1,0x0008 ; main.c:572      LDI16 RP1,0x0008
.org 0x18D3
    ADD16 RP0,RP1 ; main.c:573      ADD16 RP0,RP1
.org 0x18D5
    PUSH16 RP0 ; main.c:574      PUSH16 RP0
.org 0x18D7
    LDI16 RP0,0x8410 ; main.c:575      LDI16 RP0,c_77696E
.org 0x18DB
    LD R2,[0x84B1] ; main.c:576      LD R2,[c_616374697665]
.org 0x18DF
    LDI R3,0x00 ; main.c:577      LDI R3,0
.org 0x18E2
    PUSH16 RP0 ; main.c:578      PUSH16 RP0
.org 0x18E4
    MOV16 RP0,RP1 ; main.c:579      MOV16 RP0,RP1
.org 0x18E6
    LDI16 RP1,0x0013 ; main.c:580      LDI16 RP1,19
.org 0x18EA
    CALL 0x2ED7 ; main.c:581      CALL __mul
.org 0x18ED
    MOV16 RP1,RP0 ; main.c:582      MOV16 RP1,RP0
.org 0x18EF
    POP16 RP0 ; main.c:583      POP16 RP0
.org 0x18F1
    ADD16 RP0,RP1 ; main.c:584      ADD16 RP0,RP1
.org 0x18F3
    LDI16 RP1,0x0002 ; main.c:585      LDI16 RP1,2
.org 0x18F7
    ADD16 RP0,RP1 ; main.c:586      ADD16 RP0,RP1
.org 0x18F9
    LDX16 RP0,[RP0] ; main.c:587      LDX16 RP0,[RP0]
.org 0x18FB
    LDI16 RP1,0x008F ; main.c:588      LDI16 RP1,0x008F
.org 0x18FF
    ADD16 RP0,RP1 ; main.c:589      ADD16 RP0,RP1
.org 0x1901
    PUSH16 RP0 ; main.c:590      PUSH16 RP0
.org 0x1903
    LDI16 RP0,0x8410 ; main.c:591      LDI16 RP0,c_77696E
.org 0x1907
    LD R2,[0x84B1] ; main.c:592      LD R2,[c_616374697665]
.org 0x190B
    LDI R3,0x00 ; main.c:593      LDI R3,0
.org 0x190E
    PUSH16 RP0 ; main.c:594      PUSH16 RP0
.org 0x1910
    MOV16 RP0,RP1 ; main.c:595      MOV16 RP0,RP1
.org 0x1912
    LDI16 RP1,0x0013 ; main.c:596      LDI16 RP1,19
.org 0x1916
    CALL 0x2ED7 ; main.c:597      CALL __mul
.org 0x1919
    MOV16 RP1,RP0 ; main.c:598      MOV16 RP1,RP0
.org 0x191B
    POP16 RP0 ; main.c:599      POP16 RP0
.org 0x191D
    ADD16 RP0,RP1 ; main.c:600      ADD16 RP0,RP1
.org 0x191F
    LDI16 RP1,0x0004 ; main.c:601      LDI16 RP1,4
.org 0x1923
    ADD16 RP0,RP1 ; main.c:602      ADD16 RP0,RP1
.org 0x1925
    LDX16 RP0,[RP0] ; main.c:603      LDX16 RP0,[RP0]
.org 0x1927
    LDI16 RP1,0x0010 ; main.c:604      LDI16 RP1,0x0010
.org 0x192B
    SUB16 RP0,RP1 ; main.c:605      SUB16 RP0,RP1
.org 0x192D
    PUSH16 RP0 ; main.c:606      PUSH16 RP0
.org 0x192F
    LDI16 RP0,0x000C ; main.c:607      LDI16 RP0,0x000C
.org 0x1933
    PUSH16 RP0 ; main.c:608      PUSH16 RP0
.org 0x1935
    CALL 0x1493 ; main.c:609      CALL c_72657061696E74
.org 0x1938
    ADJSP +8 ; main.c:610      ADJSP +8
.org 0x193A
    LDI16 RP0,0x0000 ; main.c:613      LDI16 RP0,0
.org 0x193E
    LDI16 RP1,0x000E ; main.c:615      LDI16 RP1,14
.org 0x1942
    ADD16 RP3,RP1 ; main.c:616      ADD16 RP3,RP1
.org 0x1944
    RET ; main.c:617      RET
.org 0x1945
    LDI16 RP1,0x000E ; main.c:621      LDI16 RP1,14
.org 0x1949
    SUB16 RP3,RP1 ; main.c:622      SUB16 RP3,RP1
.org 0x194B
    LDI16 RP1,0xA000 ; main.c:623      LDI16 RP1,0xA000
.org 0x194F
    CMP16 RP3,RP1 ; main.c:624      CMP16 RP3,RP1
.org 0x1951
    BHS +3 ; main.c:625      BHS +3
.org 0x1953
    JMP 0x2ED4 ; main.c:626      JMP __frame_fault
.org 0x1956
    LDS16 RP0,[SP+2] ; main.c:627      LDS16 RP0,[SP+2]
.org 0x1959
    STXI [RP3+0],R0 ; main.c:628      STXI [RP3+0],R0
.org 0x195C
    LD R0,[0x84B2] ; main.c:632      LD R0,[c_6D656E75]
.org 0x1960
    LDI R1,0x00 ; main.c:633      LDI R1,0
.org 0x1963
    LDI R1,0x00 ; main.c:634      LDI R1,0
.org 0x1966
    STXI [RP3+1],R0 ; main.c:635      STXI [RP3+1],R0
.org 0x1969
    LDXI R0,[RP3+0] ; main.c:636      LDXI R0,[RP3+0]
.org 0x196C
    LDI R1,0x00 ; main.c:637      LDI R1,0
.org 0x196F
    LDI R1,0x00 ; main.c:638      LDI R1,0
.org 0x1972
    ST [0x84B2],R0 ; main.c:639      ST [c_6D656E75+0],R0
.org 0x1976
    LDXI R0,[RP3+1] ; main.c:641      LDXI R0,[RP3+1]
.org 0x1979
    LDI R1,0x00 ; main.c:642      LDI R1,0
.org 0x197C
    LDI16 RP1,0x0001 ; main.c:643      LDI16 RP1,0x0001
.org 0x1980
    CMP16 RP0,RP1 ; main.c:644      CMP16 RP0,RP1
.org 0x1982
    BNE +29 ; main.c:645      BNE L_57
.org 0x1984
    LDI16 RP0,0x0002 ; main.c:647      LDI16 RP0,0x0002
.org 0x1988
    PUSH16 RP0 ; main.c:648      PUSH16 RP0
.org 0x198A
    LDI16 RP0,0x0010 ; main.c:649      LDI16 RP0,0x0010
.org 0x198E
    PUSH16 RP0 ; main.c:650      PUSH16 RP0
.org 0x1990
    LDI16 RP0,0x0074 ; main.c:651      LDI16 RP0,0x0074
.org 0x1994
    PUSH16 RP0 ; main.c:652      PUSH16 RP0
.org 0x1996
    LDI16 RP0,0x004C ; main.c:653      LDI16 RP0,0x004C
.org 0x199A
    PUSH16 RP0 ; main.c:654      PUSH16 RP0
.org 0x199C
    CALL 0x1493 ; main.c:655      CALL c_72657061696E74
.org 0x199F
    ADJSP +8 ; main.c:656      ADJSP +8
.org 0x19A1
    LDXI R0,[RP3+1] ; main.c:658      LDXI R0,[RP3+1]
.org 0x19A4
    LDI R1,0x00 ; main.c:659      LDI R1,0
.org 0x19A7
    LDI16 RP1,0x0002 ; main.c:660      LDI16 RP1,0x0002
.org 0x19AB
    CMP16 RP0,RP1 ; main.c:661      CMP16 RP0,RP1
.org 0x19AD
    BNE +29 ; main.c:662      BNE L_59
.org 0x19AF
    LDI16 RP0,0x002E ; main.c:664      LDI16 RP0,0x002E
.org 0x19B3
    PUSH16 RP0 ; main.c:665      PUSH16 RP0
.org 0x19B5
    LDI16 RP0,0x0010 ; main.c:666      LDI16 RP0,0x0010
.org 0x19B9
    PUSH16 RP0 ; main.c:667      PUSH16 RP0
.org 0x19BB
    LDI16 RP0,0x0074 ; main.c:668      LDI16 RP0,0x0074
.org 0x19BF
    PUSH16 RP0 ; main.c:669      PUSH16 RP0
.org 0x19C1
    LDI16 RP0,0x0056 ; main.c:670      LDI16 RP0,0x0056
.org 0x19C5
    PUSH16 RP0 ; main.c:671      PUSH16 RP0
.org 0x19C7
    CALL 0x1493 ; main.c:672      CALL c_72657061696E74
.org 0x19CA
    ADJSP +8 ; main.c:673      ADJSP +8
.org 0x19CC
    LDXI R0,[RP3+1] ; main.c:675      LDXI R0,[RP3+1]
.org 0x19CF
    LDI R1,0x00 ; main.c:676      LDI R1,0
.org 0x19D2
    LDI16 RP1,0x0003 ; main.c:677      LDI16 RP1,0x0003
.org 0x19D6
    CMP16 RP0,RP1 ; main.c:678      CMP16 RP0,RP1
.org 0x19D8
    BNE +29 ; main.c:679      BNE L_61
.org 0x19DA
    LDI16 RP0,0x0066 ; main.c:681      LDI16 RP0,0x0066
.org 0x19DE
    PUSH16 RP0 ; main.c:682      PUSH16 RP0
.org 0x19E0
    LDI16 RP0,0x0010 ; main.c:683      LDI16 RP0,0x0010
.org 0x19E4
    PUSH16 RP0 ; main.c:684      PUSH16 RP0
.org 0x19E6
    LDI16 RP0,0x0084 ; main.c:685      LDI16 RP0,0x0084
.org 0x19EA
    PUSH16 RP0 ; main.c:686      PUSH16 RP0
.org 0x19EC
    LDI16 RP0,0x0022 ; main.c:687      LDI16 RP0,0x0022
.org 0x19F0
    PUSH16 RP0 ; main.c:688      PUSH16 RP0
.org 0x19F2
    CALL 0x1493 ; main.c:689      CALL c_72657061696E74
.org 0x19F5
    ADJSP +8 ; main.c:690      ADJSP +8
.org 0x19F7
    LDXI R0,[RP3+0] ; main.c:693      LDXI R0,[RP3+0]
.org 0x19FA
    LDI R1,0x00 ; main.c:694      LDI R1,0
.org 0x19FD
    OR R0,R1 ; main.c:695      OR R0,R1
.org 0x19FF
    BEQ +32 ; main.c:696      BEQ L_63
.org 0x1A01
    LDI16 RP0,0x0000 ; main.c:698      LDI16 RP0,0x0000
.org 0x1A05
    PUSH16 RP0 ; main.c:699      PUSH16 RP0
.org 0x1A07
    LDI16 RP0,0x0000 ; main.c:700      LDI16 RP0,0x0000
.org 0x1A0B
    PUSH16 RP0 ; main.c:701      PUSH16 RP0
.org 0x1A0D
    LDI16 RP0,0x0140 ; main.c:702      LDI16 RP0,0x0140
.org 0x1A11
    PUSH16 RP0 ; main.c:703      PUSH16 RP0
.org 0x1A13
    LDI16 RP0,0x00F0 ; main.c:704      LDI16 RP0,0x00F0
.org 0x1A17
    PUSH16 RP0 ; main.c:705      PUSH16 RP0
.org 0x1A19
    CALL 0x2F38 ; main.c:706      CALL c_636C6970
.org 0x1A1C
    ADJSP +8 ; main.c:707      ADJSP +8
.org 0x1A1E
    CALL 0x3CAD ; main.c:708      CALL c_7061696E745F706F707570
.org 0x1A21
    LDI16 RP0,0x0000 ; main.c:712      LDI16 RP0,0
.org 0x1A25
    LDI16 RP1,0x000E ; main.c:714      LDI16 RP1,14
.org 0x1A29
    ADD16 RP3,RP1 ; main.c:715      ADD16 RP3,RP1
.org 0x1A2B
    RET ; main.c:716      RET
.org 0x1A2C
    LDI16 RP1,0x0008 ; main.c:720      LDI16 RP1,8
.org 0x1A30
    SUB16 RP3,RP1 ; main.c:721      SUB16 RP3,RP1
.org 0x1A32
    LDI16 RP1,0xA000 ; main.c:722      LDI16 RP1,0xA000
.org 0x1A36
    CMP16 RP3,RP1 ; main.c:723      CMP16 RP3,RP1
.org 0x1A38
    BHS +3 ; main.c:724      BHS +3
.org 0x1A3A
    JMP 0x2ED4 ; main.c:725      JMP __frame_fault
.org 0x1A3D
    LDS16 RP0,[SP+2] ; main.c:726      LDS16 RP0,[SP+2]
.org 0x1A40
    STXI [RP3+0],R0 ; main.c:727      STXI [RP3+0],R0
.org 0x1A43
    LDI16 RP0,0x0000 ; main.c:731      LDI16 RP0,0x0000
.org 0x1A47
    LDI R1,0x00 ; main.c:732      LDI R1,0
.org 0x1A4A
    STXI [RP3+1],R0 ; main.c:733      STXI [RP3+1],R0
.org 0x1A4D
    LDXI R0,[RP3+1] ; main.c:735      LDXI R0,[RP3+1]
.org 0x1A50
    LDI R1,0x00 ; main.c:736      LDI R1,0
.org 0x1A53
    LDI16 RP1,0x0008 ; main.c:737      LDI16 RP1,0x0008
.org 0x1A57
    CMP16 RP0,RP1 ; main.c:738      CMP16 RP0,RP1
.org 0x1A59
    BGE +94 ; main.c:739      BGE L_73
.org 0x1A5B
    LDI16 RP0,0x8410 ; main.c:741      LDI16 RP0,c_77696E
.org 0x1A5F
    LDXI R2,[RP3+1] ; main.c:742      LDXI R2,[RP3+1]
.org 0x1A62
    LDI R3,0x00 ; main.c:743      LDI R3,0
.org 0x1A65
    PUSH16 RP0 ; main.c:744      PUSH16 RP0
.org 0x1A67
    MOV16 RP0,RP1 ; main.c:745      MOV16 RP0,RP1
.org 0x1A69
    LDI16 RP1,0x0013 ; main.c:746      LDI16 RP1,19
.org 0x1A6D
    CALL 0x2ED7 ; main.c:747      CALL __mul
.org 0x1A70
    MOV16 RP1,RP0 ; main.c:748      MOV16 RP1,RP0
.org 0x1A72
    POP16 RP0 ; main.c:749      POP16 RP0
.org 0x1A74
    ADD16 RP0,RP1 ; main.c:750      ADD16 RP0,RP1
.org 0x1A76
    LDI16 RP1,0x0010 ; main.c:751      LDI16 RP1,16
.org 0x1A7A
    ADD16 RP0,RP1 ; main.c:752      ADD16 RP0,RP1
.org 0x1A7C
    LDX R0,[RP0] ; main.c:753      LDX R0,[RP0]
.org 0x1A7E
    LDI R1,0x00 ; main.c:754      LDI R1,0
.org 0x1A81
    LDXI R2,[RP3+0] ; main.c:755      LDXI R2,[RP3+0]
.org 0x1A84
    LDI R3,0x00 ; main.c:756      LDI R3,0
.org 0x1A87
    CMP16 RP0,RP1 ; main.c:757      CMP16 RP0,RP1
.org 0x1A89
    BNE +26 ; main.c:758      BNE L_74
.org 0x1A8B
    LDXI R0,[RP3+1] ; main.c:760      LDXI R0,[RP3+1]
.org 0x1A8E
    LDI R1,0x00 ; main.c:761      LDI R1,0
.org 0x1A91
    LDI R1,0x00 ; main.c:762      LDI R1,0
.org 0x1A94
    PUSH16 RP0 ; main.c:763      PUSH16 RP0
.org 0x1A96
    CALL 0x1EEE ; main.c:764      CALL c_72616973655F77696E646F77
.org 0x1A99
    ADJSP +2 ; main.c:765      ADJSP +2
.org 0x1A9B
    CALL 0x159C ; main.c:766      CALL c_726564726177
.org 0x1A9E
    LDI16 RP0,0x0000 ; main.c:767      LDI16 RP0,0
.org 0x1AA2
    JMP 0x1EE7 ; main.c:768      JMP L_66
.org 0x1AA5
    LDXI R0,[RP3+1] ; main.c:772      LDXI R0,[RP3+1]
.org 0x1AA8
    LDI R1,0x00 ; main.c:773      LDI R1,0
.org 0x1AAB
    MOV16 RP2,RP0 ; main.c:774      MOV16 RP2,RP0
.org 0x1AAD
    INC16 RP0 ; main.c:775      INC16 RP0
.org 0x1AAF
    LDI R1,0x00 ; main.c:776      LDI R1,0
.org 0x1AB2
    STXI [RP3+1],R0 ; main.c:777      STXI [RP3+1],R0
.org 0x1AB5
    MOV16 RP0,RP2 ; main.c:778      MOV16 RP0,RP2
.org 0x1AB7
    JR -108 ; main.c:779      JR L_71
.org 0x1AB9
    LDI16 RP0,0x0000 ; main.c:783      LDI16 RP0,0x0000
.org 0x1ABD
    LDI R1,0x00 ; main.c:784      LDI R1,0
.org 0x1AC0
    STXI [RP3+1],R0 ; main.c:785      STXI [RP3+1],R0
.org 0x1AC3
    LDXI R0,[RP3+1] ; main.c:787      LDXI R0,[RP3+1]
.org 0x1AC6
    LDI R1,0x00 ; main.c:788      LDI R1,0
.org 0x1AC9
    LDI16 RP1,0x0008 ; main.c:789      LDI16 RP1,0x0008
.org 0x1ACD
    CMP16 RP0,RP1 ; main.c:790      CMP16 RP0,RP1
.org 0x1ACF
    BGE +74 ; main.c:791      BGE L_80
.org 0x1AD1
    LDI16 RP0,0x8410 ; main.c:793      LDI16 RP0,c_77696E
.org 0x1AD5
    LDXI R2,[RP3+1] ; main.c:794      LDXI R2,[RP3+1]
.org 0x1AD8
    LDI R3,0x00 ; main.c:795      LDI R3,0
.org 0x1ADB
    PUSH16 RP0 ; main.c:796      PUSH16 RP0
.org 0x1ADD
    MOV16 RP0,RP1 ; main.c:797      MOV16 RP0,RP1
.org 0x1ADF
    LDI16 RP1,0x0013 ; main.c:798      LDI16 RP1,19
.org 0x1AE3
    CALL 0x2ED7 ; main.c:799      CALL __mul
.org 0x1AE6
    MOV16 RP1,RP0 ; main.c:800      MOV16 RP1,RP0
.org 0x1AE8
    POP16 RP0 ; main.c:801      POP16 RP0
.org 0x1AEA
    ADD16 RP0,RP1 ; main.c:802      ADD16 RP0,RP1
.org 0x1AEC
    LDI16 RP1,0x0010 ; main.c:803      LDI16 RP1,16
.org 0x1AF0
    ADD16 RP0,RP1 ; main.c:804      ADD16 RP0,RP1
.org 0x1AF2
    LDX R0,[RP0] ; main.c:805      LDX R0,[RP0]
.org 0x1AF4
    LDI R1,0x00 ; main.c:806      LDI R1,0
.org 0x1AF7
    OR R0,R1 ; main.c:807      OR R0,R1
.org 0x1AF9
    LDI16 RP0,0x0000 ; main.c:808      LDI16 RP0,0
.org 0x1AFD
    BNE +2 ; main.c:809      BNE +2
.org 0x1AFF
    INC16 RP0 ; main.c:810      INC16 RP0
.org 0x1B01
    OR R0,R1 ; main.c:811      OR R0,R1
.org 0x1B03
    BEQ +2 ; main.c:812      BEQ L_81
.org 0x1B05
    JR +20 ; main.c:814      JR L_80
.org 0x1B07
    LDXI R0,[RP3+1] ; main.c:817      LDXI R0,[RP3+1]
.org 0x1B0A
    LDI R1,0x00 ; main.c:818      LDI R1,0
.org 0x1B0D
    MOV16 RP2,RP0 ; main.c:819      MOV16 RP2,RP0
.org 0x1B0F
    INC16 RP0 ; main.c:820      INC16 RP0
.org 0x1B11
    LDI R1,0x00 ; main.c:821      LDI R1,0
.org 0x1B14
    STXI [RP3+1],R0 ; main.c:822      STXI [RP3+1],R0
.org 0x1B17
    MOV16 RP0,RP2 ; main.c:823      MOV16 RP0,RP2
.org 0x1B19
    JR -88 ; main.c:824      JR L_78
.org 0x1B1B
    LDXI R0,[RP3+1] ; main.c:827      LDXI R0,[RP3+1]
.org 0x1B1E
    LDI R1,0x00 ; main.c:828      LDI R1,0
.org 0x1B21
    LDI16 RP1,0x0008 ; main.c:829      LDI16 RP1,0x0008
.org 0x1B25
    CMP16 RP0,RP1 ; main.c:830      CMP16 RP0,RP1
.org 0x1B27
    BNE +7 ; main.c:831      BNE L_83
.org 0x1B29
    LDI16 RP0,0x0000 ; main.c:833      LDI16 RP0,0
.org 0x1B2D
    JMP 0x1EE7 ; main.c:834      JMP L_66
.org 0x1B30
    LDI16 RP0,0x8410 ; main.c:837      LDI16 RP0,c_77696E
.org 0x1B34
    LDXI R2,[RP3+1] ; main.c:838      LDXI R2,[RP3+1]
.org 0x1B37
    LDI R3,0x00 ; main.c:839      LDI R3,0
.org 0x1B3A
    PUSH16 RP0 ; main.c:840      PUSH16 RP0
.org 0x1B3C
    MOV16 RP0,RP1 ; main.c:841      MOV16 RP0,RP1
.org 0x1B3E
    LDI16 RP1,0x0013 ; main.c:842      LDI16 RP1,19
.org 0x1B42
    CALL 0x2ED7 ; main.c:843      CALL __mul
.org 0x1B45
    MOV16 RP1,RP0 ; main.c:844      MOV16 RP1,RP0
.org 0x1B47
    POP16 RP0 ; main.c:845      POP16 RP0
.org 0x1B49
    ADD16 RP0,RP1 ; main.c:846      ADD16 RP0,RP1
.org 0x1B4B
    LDI16 RP1,0x0010 ; main.c:847      LDI16 RP1,16
.org 0x1B4F
    ADD16 RP0,RP1 ; main.c:848      ADD16 RP0,RP1
.org 0x1B51
    PUSH16 RP0 ; main.c:849      PUSH16 RP0
.org 0x1B53
    LDXI R0,[RP3+0] ; main.c:850      LDXI R0,[RP3+0]
.org 0x1B56
    LDI R1,0x00 ; main.c:851      LDI R1,0
.org 0x1B59
    LDI R1,0x00 ; main.c:852      LDI R1,0
.org 0x1B5C
    POP16 RP1 ; main.c:853      POP16 RP1
.org 0x1B5E
    STX [RP1],R0 ; main.c:854      STX [RP1],R0
.org 0x1B60
    LDI16 RP0,0x8410 ; main.c:855      LDI16 RP0,c_77696E
.org 0x1B64
    LDXI R2,[RP3+1] ; main.c:856      LDXI R2,[RP3+1]
.org 0x1B67
    LDI R3,0x00 ; main.c:857      LDI R3,0
.org 0x1B6A
    PUSH16 RP0 ; main.c:858      PUSH16 RP0
.org 0x1B6C
    MOV16 RP0,RP1 ; main.c:859      MOV16 RP0,RP1
.org 0x1B6E
    LDI16 RP1,0x0013 ; main.c:860      LDI16 RP1,19
.org 0x1B72
    CALL 0x2ED7 ; main.c:861      CALL __mul
.org 0x1B75
    MOV16 RP1,RP0 ; main.c:862      MOV16 RP1,RP0
.org 0x1B77
    POP16 RP0 ; main.c:863      POP16 RP0
.org 0x1B79
    ADD16 RP0,RP1 ; main.c:864      ADD16 RP0,RP1
.org 0x1B7B
    LDI16 RP1,0x0011 ; main.c:865      LDI16 RP1,17
.org 0x1B7F
    ADD16 RP0,RP1 ; main.c:866      ADD16 RP0,RP1
.org 0x1B81
    PUSH16 RP0 ; main.c:867      PUSH16 RP0
.org 0x1B83
    LDI16 RP0,0x0000 ; main.c:868      LDI16 RP0,0x0000
.org 0x1B87
    LDI R1,0x00 ; main.c:869      LDI R1,0
.org 0x1B8A
    POP16 RP1 ; main.c:870      POP16 RP1
.org 0x1B8C
    STX [RP1],R0 ; main.c:871      STX [RP1],R0
.org 0x1B8E
    LDI16 RP0,0x8410 ; main.c:872      LDI16 RP0,c_77696E
.org 0x1B92
    LDXI R2,[RP3+1] ; main.c:873      LDXI R2,[RP3+1]
.org 0x1B95
    LDI R3,0x00 ; main.c:874      LDI R3,0
.org 0x1B98
    PUSH16 RP0 ; main.c:875      PUSH16 RP0
.org 0x1B9A
    MOV16 RP0,RP1 ; main.c:876      MOV16 RP0,RP1
.org 0x1B9C
    LDI16 RP1,0x0013 ; main.c:877      LDI16 RP1,19
.org 0x1BA0
    CALL 0x2ED7 ; main.c:878      CALL __mul
.org 0x1BA3
    MOV16 RP1,RP0 ; main.c:879      MOV16 RP1,RP0
.org 0x1BA5
    POP16 RP0 ; main.c:880      POP16 RP0
.org 0x1BA7
    ADD16 RP0,RP1 ; main.c:881      ADD16 RP0,RP1
.org 0x1BA9
    LDI16 RP1,0x0012 ; main.c:882      LDI16 RP1,18
.org 0x1BAD
    ADD16 RP0,RP1 ; main.c:883      ADD16 RP0,RP1
.org 0x1BAF
    PUSH16 RP0 ; main.c:884      PUSH16 RP0
.org 0x1BB1
    LDI16 RP0,0x0000 ; main.c:885      LDI16 RP0,0x0000
.org 0x1BB5
    LDI R1,0x00 ; main.c:886      LDI R1,0
.org 0x1BB8
    POP16 RP1 ; main.c:887      POP16 RP1
.org 0x1BBA
    STX [RP1],R0 ; main.c:888      STX [RP1],R0
.org 0x1BBC
    LDI16 RP0,0x8410 ; main.c:890      LDI16 RP0,c_77696E
.org 0x1BC0
    LDXI R2,[RP3+1] ; main.c:891      LDXI R2,[RP3+1]
.org 0x1BC3
    LDI R3,0x00 ; main.c:892      LDI R3,0
.org 0x1BC6
    PUSH16 RP0 ; main.c:893      PUSH16 RP0
.org 0x1BC8
    MOV16 RP0,RP1 ; main.c:894      MOV16 RP0,RP1
.org 0x1BCA
    LDI16 RP1,0x0013 ; main.c:895      LDI16 RP1,19
.org 0x1BCE
    CALL 0x2ED7 ; main.c:896      CALL __mul
.org 0x1BD1
    MOV16 RP1,RP0 ; main.c:897      MOV16 RP1,RP0
.org 0x1BD3
    POP16 RP0 ; main.c:898      POP16 RP0
.org 0x1BD5
    ADD16 RP0,RP1 ; main.c:899      ADD16 RP0,RP1
.org 0x1BD7
    PUSH16 RP0 ; main.c:900      PUSH16 RP0
.org 0x1BD9
    LDI16 RP0,0x000E ; main.c:901      LDI16 RP0,0x000E
.org 0x1BDD
    POP16 RP1 ; main.c:902      POP16 RP1
.org 0x1BDF
    STX16 [RP1],RP0 ; main.c:903      STX16 [RP1],RP0
.org 0x1BE1
    LDI16 RP0,0x8410 ; main.c:904      LDI16 RP0,c_77696E
.org 0x1BE5
    LDXI R2,[RP3+1] ; main.c:905      LDXI R2,[RP3+1]
.org 0x1BE8
    LDI R3,0x00 ; main.c:906      LDI R3,0
.org 0x1BEB
    PUSH16 RP0 ; main.c:907      PUSH16 RP0
.org 0x1BED
    MOV16 RP0,RP1 ; main.c:908      MOV16 RP0,RP1
.org 0x1BEF
    LDI16 RP1,0x0013 ; main.c:909      LDI16 RP1,19
.org 0x1BF3
    CALL 0x2ED7 ; main.c:910      CALL __mul
.org 0x1BF6
    MOV16 RP1,RP0 ; main.c:911      MOV16 RP1,RP0
.org 0x1BF8
    POP16 RP0 ; main.c:912      POP16 RP0
.org 0x1BFA
    ADD16 RP0,RP1 ; main.c:913      ADD16 RP0,RP1
.org 0x1BFC
    LDI16 RP1,0x0002 ; main.c:914      LDI16 RP1,2
.org 0x1C00
    ADD16 RP0,RP1 ; main.c:915      ADD16 RP0,RP1
.org 0x1C02
    PUSH16 RP0 ; main.c:916      PUSH16 RP0
.org 0x1C04
    LDI16 RP0,0x001A ; main.c:917      LDI16 RP0,0x001A
.org 0x1C08
    POP16 RP1 ; main.c:918      POP16 RP1
.org 0x1C0A
    STX16 [RP1],RP0 ; main.c:919      STX16 [RP1],RP0
.org 0x1C0C
    LDI16 RP0,0x8410 ; main.c:920      LDI16 RP0,c_77696E
.org 0x1C10
    LDXI R2,[RP3+1] ; main.c:921      LDXI R2,[RP3+1]
.org 0x1C13
    LDI R3,0x00 ; main.c:922      LDI R3,0
.org 0x1C16
    PUSH16 RP0 ; main.c:923      PUSH16 RP0
.org 0x1C18
    MOV16 RP0,RP1 ; main.c:924      MOV16 RP0,RP1
.org 0x1C1A
    LDI16 RP1,0x0013 ; main.c:925      LDI16 RP1,19
.org 0x1C1E
    CALL 0x2ED7 ; main.c:926      CALL __mul
.org 0x1C21
    MOV16 RP1,RP0 ; main.c:927      MOV16 RP1,RP0
.org 0x1C23
    POP16 RP0 ; main.c:928      POP16 RP0
.org 0x1C25
    ADD16 RP0,RP1 ; main.c:929      ADD16 RP0,RP1
.org 0x1C27
    LDI16 RP1,0x0004 ; main.c:930      LDI16 RP1,4
.org 0x1C2B
    ADD16 RP0,RP1 ; main.c:931      ADD16 RP0,RP1
.org 0x1C2D
    PUSH16 RP0 ; main.c:932      PUSH16 RP0
.org 0x1C2F
    LDI16 RP0,0x00C0 ; main.c:933      LDI16 RP0,0x00C0
.org 0x1C33
    POP16 RP1 ; main.c:934      POP16 RP1
.org 0x1C35
    STX16 [RP1],RP0 ; main.c:935      STX16 [RP1],RP0
.org 0x1C37
    LDI16 RP0,0x8410 ; main.c:936      LDI16 RP0,c_77696E
.org 0x1C3B
    LDXI R2,[RP3+1] ; main.c:937      LDXI R2,[RP3+1]
.org 0x1C3E
    LDI R3,0x00 ; main.c:938      LDI R3,0
.org 0x1C41
    PUSH16 RP0 ; main.c:939      PUSH16 RP0
.org 0x1C43
    MOV16 RP0,RP1 ; main.c:940      MOV16 RP0,RP1
.org 0x1C45
    LDI16 RP1,0x0013 ; main.c:941      LDI16 RP1,19
.org 0x1C49
    CALL 0x2ED7 ; main.c:942      CALL __mul
.org 0x1C4C
    MOV16 RP1,RP0 ; main.c:943      MOV16 RP1,RP0
.org 0x1C4E
    POP16 RP0 ; main.c:944      POP16 RP0
.org 0x1C50
    ADD16 RP0,RP1 ; main.c:945      ADD16 RP0,RP1
.org 0x1C52
    LDI16 RP1,0x0006 ; main.c:946      LDI16 RP1,6
.org 0x1C56
    ADD16 RP0,RP1 ; main.c:947      ADD16 RP0,RP1
.org 0x1C58
    PUSH16 RP0 ; main.c:948      PUSH16 RP0
.org 0x1C5A
    LDI16 RP0,0x0070 ; main.c:949      LDI16 RP0,0x0070
.org 0x1C5E
    POP16 RP1 ; main.c:950      POP16 RP1
.org 0x1C60
    STX16 [RP1],RP0 ; main.c:951      STX16 [RP1],RP0
.org 0x1C62
    LDXI R0,[RP3+0] ; main.c:953      LDXI R0,[RP3+0]
.org 0x1C65
    LDI R1,0x00 ; main.c:954      LDI R1,0
.org 0x1C68
    LDI16 RP1,0x0002 ; main.c:955      LDI16 RP1,0x0002
.org 0x1C6C
    CMP16 RP0,RP1 ; main.c:956      CMP16 RP0,RP1
.org 0x1C6E
    BEQ +3 ; main.c:957      BEQ +3
.org 0x1C70
    JMP 0x1D19 ; main.c:958      JMP L_85
.org 0x1C73
    LDI16 RP0,0x8410 ; main.c:959      LDI16 RP0,c_77696E
.org 0x1C77
    LDXI R2,[RP3+1] ; main.c:960      LDXI R2,[RP3+1]
.org 0x1C7A
    LDI R3,0x00 ; main.c:961      LDI R3,0
.org 0x1C7D
    PUSH16 RP0 ; main.c:962      PUSH16 RP0
.org 0x1C7F
    MOV16 RP0,RP1 ; main.c:963      MOV16 RP0,RP1
.org 0x1C81
    LDI16 RP1,0x0013 ; main.c:964      LDI16 RP1,19
.org 0x1C85
    CALL 0x2ED7 ; main.c:965      CALL __mul
.org 0x1C88
    MOV16 RP1,RP0 ; main.c:966      MOV16 RP1,RP0
.org 0x1C8A
    POP16 RP0 ; main.c:967      POP16 RP0
.org 0x1C8C
    ADD16 RP0,RP1 ; main.c:968      ADD16 RP0,RP1
.org 0x1C8E
    PUSH16 RP0 ; main.c:969      PUSH16 RP0
.org 0x1C90
    LDI16 RP0,0x0060 ; main.c:970      LDI16 RP0,0x0060
.org 0x1C94
    POP16 RP1 ; main.c:971      POP16 RP1
.org 0x1C96
    STX16 [RP1],RP0 ; main.c:972      STX16 [RP1],RP0
.org 0x1C98
    LDI16 RP0,0x8410 ; main.c:973      LDI16 RP0,c_77696E
.org 0x1C9C
    LDXI R2,[RP3+1] ; main.c:974      LDXI R2,[RP3+1]
.org 0x1C9F
    LDI R3,0x00 ; main.c:975      LDI R3,0
.org 0x1CA2
    PUSH16 RP0 ; main.c:976      PUSH16 RP0
.org 0x1CA4
    MOV16 RP0,RP1 ; main.c:977      MOV16 RP0,RP1
.org 0x1CA6
    LDI16 RP1,0x0013 ; main.c:978      LDI16 RP1,19
.org 0x1CAA
    CALL 0x2ED7 ; main.c:979      CALL __mul
.org 0x1CAD
    MOV16 RP1,RP0 ; main.c:980      MOV16 RP1,RP0
.org 0x1CAF
    POP16 RP0 ; main.c:981      POP16 RP0
.org 0x1CB1
    ADD16 RP0,RP1 ; main.c:982      ADD16 RP0,RP1
.org 0x1CB3
    LDI16 RP1,0x0002 ; main.c:983      LDI16 RP1,2
.org 0x1CB7
    ADD16 RP0,RP1 ; main.c:984      ADD16 RP0,RP1
.org 0x1CB9
    PUSH16 RP0 ; main.c:985      PUSH16 RP0
.org 0x1CBB
    LDI16 RP0,0x0030 ; main.c:986      LDI16 RP0,0x0030
.org 0x1CBF
    POP16 RP1 ; main.c:987      POP16 RP1
.org 0x1CC1
    STX16 [RP1],RP0 ; main.c:988      STX16 [RP1],RP0
.org 0x1CC3
    LDI16 RP0,0x8410 ; main.c:989      LDI16 RP0,c_77696E
.org 0x1CC7
    LDXI R2,[RP3+1] ; main.c:990      LDXI R2,[RP3+1]
.org 0x1CCA
    LDI R3,0x00 ; main.c:991      LDI R3,0
.org 0x1CCD
    PUSH16 RP0 ; main.c:992      PUSH16 RP0
.org 0x1CCF
    MOV16 RP0,RP1 ; main.c:993      MOV16 RP0,RP1
.org 0x1CD1
    LDI16 RP1,0x0013 ; main.c:994      LDI16 RP1,19
.org 0x1CD5
    CALL 0x2ED7 ; main.c:995      CALL __mul
.org 0x1CD8
    MOV16 RP1,RP0 ; main.c:996      MOV16 RP1,RP0
.org 0x1CDA
    POP16 RP0 ; main.c:997      POP16 RP0
.org 0x1CDC
    ADD16 RP0,RP1 ; main.c:998      ADD16 RP0,RP1
.org 0x1CDE
    LDI16 RP1,0x0004 ; main.c:999      LDI16 RP1,4
.org 0x1CE2
    ADD16 RP0,RP1 ; main.c:1000      ADD16 RP0,RP1
.org 0x1CE4
    PUSH16 RP0 ; main.c:1001      PUSH16 RP0
.org 0x1CE6
    LDI16 RP0,0x00D6 ; main.c:1002      LDI16 RP0,0x00D6
.org 0x1CEA
    POP16 RP1 ; main.c:1003      POP16 RP1
.org 0x1CEC
    STX16 [RP1],RP0 ; main.c:1004      STX16 [RP1],RP0
.org 0x1CEE
    LDI16 RP0,0x8410 ; main.c:1005      LDI16 RP0,c_77696E
.org 0x1CF2
    LDXI R2,[RP3+1] ; main.c:1006      LDXI R2,[RP3+1]
.org 0x1CF5
    LDI R3,0x00 ; main.c:1007      LDI R3,0
.org 0x1CF8
    PUSH16 RP0 ; main.c:1008      PUSH16 RP0
.org 0x1CFA
    MOV16 RP0,RP1 ; main.c:1009      MOV16 RP0,RP1
.org 0x1CFC
    LDI16 RP1,0x0013 ; main.c:1010      LDI16 RP1,19
.org 0x1D00
    CALL 0x2ED7 ; main.c:1011      CALL __mul
.org 0x1D03
    MOV16 RP1,RP0 ; main.c:1012      MOV16 RP1,RP0
.org 0x1D05
    POP16 RP0 ; main.c:1013      POP16 RP0
.org 0x1D07
    ADD16 RP0,RP1 ; main.c:1014      ADD16 RP0,RP1
.org 0x1D09
    LDI16 RP1,0x0006 ; main.c:1015      LDI16 RP1,6
.org 0x1D0D
    ADD16 RP0,RP1 ; main.c:1016      ADD16 RP0,RP1
.org 0x1D0F
    PUSH16 RP0 ; main.c:1017      PUSH16 RP0
.org 0x1D11
    LDI16 RP0,0x00A6 ; main.c:1018      LDI16 RP0,0x00A6
.org 0x1D15
    POP16 RP1 ; main.c:1019      POP16 RP1
.org 0x1D17
    STX16 [RP1],RP0 ; main.c:1020      STX16 [RP1],RP0
.org 0x1D19
    LDXI R0,[RP3+0] ; main.c:1024      LDXI R0,[RP3+0]
.org 0x1D1C
    LDI R1,0x00 ; main.c:1025      LDI R1,0
.org 0x1D1F
    LDI16 RP1,0x0003 ; main.c:1026      LDI16 RP1,0x0003
.org 0x1D23
    CMP16 RP0,RP1 ; main.c:1027      CMP16 RP0,RP1
.org 0x1D25
    BEQ +3 ; main.c:1028      BEQ +3
.org 0x1D27
    JMP 0x1DD0 ; main.c:1029      JMP L_88
.org 0x1D2A
    LDI16 RP0,0x8410 ; main.c:1030      LDI16 RP0,c_77696E
.org 0x1D2E
    LDXI R2,[RP3+1] ; main.c:1031      LDXI R2,[RP3+1]
.org 0x1D31
    LDI R3,0x00 ; main.c:1032      LDI R3,0
.org 0x1D34
    PUSH16 RP0 ; main.c:1033      PUSH16 RP0
.org 0x1D36
    MOV16 RP0,RP1 ; main.c:1034      MOV16 RP0,RP1
.org 0x1D38
    LDI16 RP1,0x0013 ; main.c:1035      LDI16 RP1,19
.org 0x1D3C
    CALL 0x2ED7 ; main.c:1036      CALL __mul
.org 0x1D3F
    MOV16 RP1,RP0 ; main.c:1037      MOV16 RP1,RP0
.org 0x1D41
    POP16 RP0 ; main.c:1038      POP16 RP0
.org 0x1D43
    ADD16 RP0,RP1 ; main.c:1039      ADD16 RP0,RP1
.org 0x1D45
    PUSH16 RP0 ; main.c:1040      PUSH16 RP0
.org 0x1D47
    LDI16 RP0,0x0030 ; main.c:1041      LDI16 RP0,0x0030
.org 0x1D4B
    POP16 RP1 ; main.c:1042      POP16 RP1
.org 0x1D4D
    STX16 [RP1],RP0 ; main.c:1043      STX16 [RP1],RP0
.org 0x1D4F
    LDI16 RP0,0x8410 ; main.c:1044      LDI16 RP0,c_77696E
.org 0x1D53
    LDXI R2,[RP3+1] ; main.c:1045      LDXI R2,[RP3+1]
.org 0x1D56
    LDI R3,0x00 ; main.c:1046      LDI R3,0
.org 0x1D59
    PUSH16 RP0 ; main.c:1047      PUSH16 RP0
.org 0x1D5B
    MOV16 RP0,RP1 ; main.c:1048      MOV16 RP0,RP1
.org 0x1D5D
    LDI16 RP1,0x0013 ; main.c:1049      LDI16 RP1,19
.org 0x1D61
    CALL 0x2ED7 ; main.c:1050      CALL __mul
.org 0x1D64
    MOV16 RP1,RP0 ; main.c:1051      MOV16 RP1,RP0
.org 0x1D66
    POP16 RP0 ; main.c:1052      POP16 RP0
.org 0x1D68
    ADD16 RP0,RP1 ; main.c:1053      ADD16 RP0,RP1
.org 0x1D6A
    LDI16 RP1,0x0002 ; main.c:1054      LDI16 RP1,2
.org 0x1D6E
    ADD16 RP0,RP1 ; main.c:1055      ADD16 RP0,RP1
.org 0x1D70
    PUSH16 RP0 ; main.c:1056      PUSH16 RP0
.org 0x1D72
    LDI16 RP0,0x003E ; main.c:1057      LDI16 RP0,0x003E
.org 0x1D76
    POP16 RP1 ; main.c:1058      POP16 RP1
.org 0x1D78
    STX16 [RP1],RP0 ; main.c:1059      STX16 [RP1],RP0
.org 0x1D7A
    LDI16 RP0,0x8410 ; main.c:1060      LDI16 RP0,c_77696E
.org 0x1D7E
    LDXI R2,[RP3+1] ; main.c:1061      LDXI R2,[RP3+1]
.org 0x1D81
    LDI R3,0x00 ; main.c:1062      LDI R3,0
.org 0x1D84
    PUSH16 RP0 ; main.c:1063      PUSH16 RP0
.org 0x1D86
    MOV16 RP0,RP1 ; main.c:1064      MOV16 RP0,RP1
.org 0x1D88
    LDI16 RP1,0x0013 ; main.c:1065      LDI16 RP1,19
.org 0x1D8C
    CALL 0x2ED7 ; main.c:1066      CALL __mul
.org 0x1D8F
    MOV16 RP1,RP0 ; main.c:1067      MOV16 RP1,RP0
.org 0x1D91
    POP16 RP0 ; main.c:1068      POP16 RP0
.org 0x1D93
    ADD16 RP0,RP1 ; main.c:1069      ADD16 RP0,RP1
.org 0x1D95
    LDI16 RP1,0x0004 ; main.c:1070      LDI16 RP1,4
.org 0x1D99
    ADD16 RP0,RP1 ; main.c:1071      ADD16 RP0,RP1
.org 0x1D9B
    PUSH16 RP0 ; main.c:1072      PUSH16 RP0
.org 0x1D9D
    LDI16 RP0,0x00D8 ; main.c:1073      LDI16 RP0,0x00D8
.org 0x1DA1
    POP16 RP1 ; main.c:1074      POP16 RP1
.org 0x1DA3
    STX16 [RP1],RP0 ; main.c:1075      STX16 [RP1],RP0
.org 0x1DA5
    LDI16 RP0,0x8410 ; main.c:1076      LDI16 RP0,c_77696E
.org 0x1DA9
    LDXI R2,[RP3+1] ; main.c:1077      LDXI R2,[RP3+1]
.org 0x1DAC
    LDI R3,0x00 ; main.c:1078      LDI R3,0
.org 0x1DAF
    PUSH16 RP0 ; main.c:1079      PUSH16 RP0
.org 0x1DB1
    MOV16 RP0,RP1 ; main.c:1080      MOV16 RP0,RP1
.org 0x1DB3
    LDI16 RP1,0x0013 ; main.c:1081      LDI16 RP1,19
.org 0x1DB7
    CALL 0x2ED7 ; main.c:1082      CALL __mul
.org 0x1DBA
    MOV16 RP1,RP0 ; main.c:1083      MOV16 RP1,RP0
.org 0x1DBC
    POP16 RP0 ; main.c:1084      POP16 RP0
.org 0x1DBE
    ADD16 RP0,RP1 ; main.c:1085      ADD16 RP0,RP1
.org 0x1DC0
    LDI16 RP1,0x0006 ; main.c:1086      LDI16 RP1,6
.org 0x1DC4
    ADD16 RP0,RP1 ; main.c:1087      ADD16 RP0,RP1
.org 0x1DC6
    PUSH16 RP0 ; main.c:1088      PUSH16 RP0
.org 0x1DC8
    LDI16 RP0,0x006E ; main.c:1089      LDI16 RP0,0x006E
.org 0x1DCC
    POP16 RP1 ; main.c:1090      POP16 RP1
.org 0x1DCE
    STX16 [RP1],RP0 ; main.c:1091      STX16 [RP1],RP0
.org 0x1DD0
    LDXI R0,[RP3+0] ; main.c:1095      LDXI R0,[RP3+0]
.org 0x1DD3
    LDI R1,0x00 ; main.c:1096      LDI R1,0
.org 0x1DD6
    LDI16 RP1,0x0004 ; main.c:1097      LDI16 RP1,0x0004
.org 0x1DDA
    CMP16 RP0,RP1 ; main.c:1098      CMP16 RP0,RP1
.org 0x1DDC
    BEQ +3 ; main.c:1099      BEQ +3
.org 0x1DDE
    JMP 0x1E87 ; main.c:1100      JMP L_91
.org 0x1DE1
    LDI16 RP0,0x8410 ; main.c:1101      LDI16 RP0,c_77696E
.org 0x1DE5
    LDXI R2,[RP3+1] ; main.c:1102      LDXI R2,[RP3+1]
.org 0x1DE8
    LDI R3,0x00 ; main.c:1103      LDI R3,0
.org 0x1DEB
    PUSH16 RP0 ; main.c:1104      PUSH16 RP0
.org 0x1DED
    MOV16 RP0,RP1 ; main.c:1105      MOV16 RP0,RP1
.org 0x1DEF
    LDI16 RP1,0x0013 ; main.c:1106      LDI16 RP1,19
.org 0x1DF3
    CALL 0x2ED7 ; main.c:1107      CALL __mul
.org 0x1DF6
    MOV16 RP1,RP0 ; main.c:1108      MOV16 RP1,RP0
.org 0x1DF8
    POP16 RP0 ; main.c:1109      POP16 RP0
.org 0x1DFA
    ADD16 RP0,RP1 ; main.c:1110      ADD16 RP0,RP1
.org 0x1DFC
    PUSH16 RP0 ; main.c:1111      PUSH16 RP0
.org 0x1DFE
    LDI16 RP0,0x003C ; main.c:1112      LDI16 RP0,0x003C
.org 0x1E02
    POP16 RP1 ; main.c:1113      POP16 RP1
.org 0x1E04
    STX16 [RP1],RP0 ; main.c:1114      STX16 [RP1],RP0
.org 0x1E06
    LDI16 RP0,0x8410 ; main.c:1115      LDI16 RP0,c_77696E
.org 0x1E0A
    LDXI R2,[RP3+1] ; main.c:1116      LDXI R2,[RP3+1]
.org 0x1E0D
    LDI R3,0x00 ; main.c:1117      LDI R3,0
.org 0x1E10
    PUSH16 RP0 ; main.c:1118      PUSH16 RP0
.org 0x1E12
    MOV16 RP0,RP1 ; main.c:1119      MOV16 RP0,RP1
.org 0x1E14
    LDI16 RP1,0x0013 ; main.c:1120      LDI16 RP1,19
.org 0x1E18
    CALL 0x2ED7 ; main.c:1121      CALL __mul
.org 0x1E1B
    MOV16 RP1,RP0 ; main.c:1122      MOV16 RP1,RP0
.org 0x1E1D
    POP16 RP0 ; main.c:1123      POP16 RP0
.org 0x1E1F
    ADD16 RP0,RP1 ; main.c:1124      ADD16 RP0,RP1
.org 0x1E21
    LDI16 RP1,0x0002 ; main.c:1125      LDI16 RP1,2
.org 0x1E25
    ADD16 RP0,RP1 ; main.c:1126      ADD16 RP0,RP1
.org 0x1E27
    PUSH16 RP0 ; main.c:1127      PUSH16 RP0
.org 0x1E29
    LDI16 RP0,0x0042 ; main.c:1128      LDI16 RP0,0x0042
.org 0x1E2D
    POP16 RP1 ; main.c:1129      POP16 RP1
.org 0x1E2F
    STX16 [RP1],RP0 ; main.c:1130      STX16 [RP1],RP0
.org 0x1E31
    LDI16 RP0,0x8410 ; main.c:1131      LDI16 RP0,c_77696E
.org 0x1E35
    LDXI R2,[RP3+1] ; main.c:1132      LDXI R2,[RP3+1]
.org 0x1E38
    LDI R3,0x00 ; main.c:1133      LDI R3,0
.org 0x1E3B
    PUSH16 RP0 ; main.c:1134      PUSH16 RP0
.org 0x1E3D
    MOV16 RP0,RP1 ; main.c:1135      MOV16 RP0,RP1
.org 0x1E3F
    LDI16 RP1,0x0013 ; main.c:1136      LDI16 RP1,19
.org 0x1E43
    CALL 0x2ED7 ; main.c:1137      CALL __mul
.org 0x1E46
    MOV16 RP1,RP0 ; main.c:1138      MOV16 RP1,RP0
.org 0x1E48
    POP16 RP0 ; main.c:1139      POP16 RP0
.org 0x1E4A
    ADD16 RP0,RP1 ; main.c:1140      ADD16 RP0,RP1
.org 0x1E4C
    LDI16 RP1,0x0004 ; main.c:1141      LDI16 RP1,4
.org 0x1E50
    ADD16 RP0,RP1 ; main.c:1142      ADD16 RP0,RP1
.org 0x1E52
    PUSH16 RP0 ; main.c:1143      PUSH16 RP0
.org 0x1E54
    LDI16 RP0,0x00D4 ; main.c:1144      LDI16 RP0,0x00D4
.org 0x1E58
    POP16 RP1 ; main.c:1145      POP16 RP1
.org 0x1E5A
    STX16 [RP1],RP0 ; main.c:1146      STX16 [RP1],RP0
.org 0x1E5C
    LDI16 RP0,0x8410 ; main.c:1147      LDI16 RP0,c_77696E
.org 0x1E60
    LDXI R2,[RP3+1] ; main.c:1148      LDXI R2,[RP3+1]
.org 0x1E63
    LDI R3,0x00 ; main.c:1149      LDI R3,0
.org 0x1E66
    PUSH16 RP0 ; main.c:1150      PUSH16 RP0
.org 0x1E68
    MOV16 RP0,RP1 ; main.c:1151      MOV16 RP0,RP1
.org 0x1E6A
    LDI16 RP1,0x0013 ; main.c:1152      LDI16 RP1,19
.org 0x1E6E
    CALL 0x2ED7 ; main.c:1153      CALL __mul
.org 0x1E71
    MOV16 RP1,RP0 ; main.c:1154      MOV16 RP1,RP0
.org 0x1E73
    POP16 RP0 ; main.c:1155      POP16 RP0
.org 0x1E75
    ADD16 RP0,RP1 ; main.c:1156      ADD16 RP0,RP1
.org 0x1E77
    LDI16 RP1,0x0006 ; main.c:1157      LDI16 RP1,6
.org 0x1E7B
    ADD16 RP0,RP1 ; main.c:1158      ADD16 RP0,RP1
.org 0x1E7D
    PUSH16 RP0 ; main.c:1159      PUSH16 RP0
.org 0x1E7F
    LDI16 RP0,0x006C ; main.c:1160      LDI16 RP0,0x006C
.org 0x1E83
    POP16 RP1 ; main.c:1161      POP16 RP1
.org 0x1E85
    STX16 [RP1],RP0 ; main.c:1162      STX16 [RP1],RP0
.org 0x1E87
    LDI16 RP0,0x84A8 ; main.c:1166      LDI16 RP0,c_6F72646572
.org 0x1E8B
    PUSH16 RP0 ; main.c:1167      PUSH16 RP0
.org 0x1E8D
    LD R0,[0x84B0] ; main.c:1168      LD R0,[c_636F756E74]
.org 0x1E91
    LDI R1,0x00 ; main.c:1169      LDI R1,0
.org 0x1E94
    MOV16 RP2,RP0 ; main.c:1170      MOV16 RP2,RP0
.org 0x1E96
    INC16 RP0 ; main.c:1171      INC16 RP0
.org 0x1E98
    LDI R1,0x00 ; main.c:1172      LDI R1,0
.org 0x1E9B
    ST [0x84B0],R0 ; main.c:1173      ST [c_636F756E74+0],R0
.org 0x1E9F
    MOV16 RP0,RP2 ; main.c:1174      MOV16 RP0,RP2
.org 0x1EA1
    MOV16 RP1,RP0 ; main.c:1175      MOV16 RP1,RP0
.org 0x1EA3
    POP16 RP0 ; main.c:1176      POP16 RP0
.org 0x1EA5
    ADD16 RP0,RP1 ; main.c:1177      ADD16 RP0,RP1
.org 0x1EA7
    PUSH16 RP0 ; main.c:1178      PUSH16 RP0
.org 0x1EA9
    LDXI R0,[RP3+1] ; main.c:1179      LDXI R0,[RP3+1]
.org 0x1EAC
    LDI R1,0x00 ; main.c:1180      LDI R1,0
.org 0x1EAF
    LDI R1,0x00 ; main.c:1181      LDI R1,0
.org 0x1EB2
    POP16 RP1 ; main.c:1182      POP16 RP1
.org 0x1EB4
    STX [RP1],R0 ; main.c:1183      STX [RP1],R0
.org 0x1EB6
    LDXI R0,[RP3+1] ; main.c:1184      LDXI R0,[RP3+1]
.org 0x1EB9
    LDI R1,0x00 ; main.c:1185      LDI R1,0
.org 0x1EBC
    LDI R1,0x00 ; main.c:1186      LDI R1,0
.org 0x1EBF
    ST [0x84B1],R0 ; main.c:1187      ST [c_616374697665+0],R0
.org 0x1EC3
    LDI16 RP0,0x0000 ; main.c:1188      LDI16 RP0,0x0000
.org 0x1EC7
    LDI R1,0x00 ; main.c:1189      LDI R1,0
.org 0x1ECA
    ST [0x84B9],R0 ; main.c:1190      ST [c_65646974696E67+0],R0
.org 0x1ECE
    LDI R1,0x00 ; main.c:1191      LDI R1,0
.org 0x1ED1
    ST [0x84B4],R0 ; main.c:1192      ST [c_666F637573+0],R0
.org 0x1ED5
    LD R0,[0x84BC] ; main.c:1193      LD R0,[c_7265616479]
.org 0x1ED9
    LDI R1,0x00 ; main.c:1194      LDI R1,0
.org 0x1EDC
    OR R0,R1 ; main.c:1195      OR R0,R1
.org 0x1EDE
    BEQ +3 ; main.c:1196      BEQ L_94
.org 0x1EE0
    CALL 0x159C ; main.c:1198      CALL c_726564726177
.org 0x1EE3
    LDI16 RP0,0x0000 ; main.c:1201      LDI16 RP0,0
.org 0x1EE7
    LDI16 RP1,0x0008 ; main.c:1203      LDI16 RP1,8
.org 0x1EEB
    ADD16 RP3,RP1 ; main.c:1204      ADD16 RP3,RP1
.org 0x1EED
    RET ; main.c:1205      RET
.org 0x1EEE
    LDI16 RP1,0x000A ; main.c:1209      LDI16 RP1,10
.org 0x1EF2
    SUB16 RP3,RP1 ; main.c:1210      SUB16 RP3,RP1
.org 0x1EF4
    LDI16 RP1,0xA000 ; main.c:1211      LDI16 RP1,0xA000
.org 0x1EF8
    CMP16 RP3,RP1 ; main.c:1212      CMP16 RP3,RP1
.org 0x1EFA
    BHS +3 ; main.c:1213      BHS +3
.org 0x1EFC
    JMP 0x2ED4 ; main.c:1214      JMP __frame_fault
.org 0x1EFF
    LDS16 RP0,[SP+2] ; main.c:1215      LDS16 RP0,[SP+2]
.org 0x1F02
    STXI [RP3+0],R0 ; main.c:1216      STXI [RP3+0],R0
.org 0x1F05
    LDXI R0,[RP3+0] ; main.c:1221      LDXI R0,[RP3+0]
.org 0x1F08
    LDI R1,0x00 ; main.c:1222      LDI R1,0
.org 0x1F0B
    LDI16 RP1,0x0008 ; main.c:1223      LDI16 RP1,0x0008
.org 0x1F0F
    CMP16 RP0,RP1 ; main.c:1224      CMP16 RP0,RP1
.org 0x1F11
    BGE +60 ; main.c:1225      BGE L_103
.org 0x1F13
    LDI16 RP0,0x8410 ; main.c:1227      LDI16 RP0,c_77696E
.org 0x1F17
    LDXI R2,[RP3+0] ; main.c:1228      LDXI R2,[RP3+0]
.org 0x1F1A
    LDI R3,0x00 ; main.c:1229      LDI R3,0
.org 0x1F1D
    PUSH16 RP0 ; main.c:1230      PUSH16 RP0
.org 0x1F1F
    MOV16 RP0,RP1 ; main.c:1231      MOV16 RP0,RP1
.org 0x1F21
    LDI16 RP1,0x0013 ; main.c:1232      LDI16 RP1,19
.org 0x1F25
    CALL 0x2ED7 ; main.c:1233      CALL __mul
.org 0x1F28
    MOV16 RP1,RP0 ; main.c:1234      MOV16 RP1,RP0
.org 0x1F2A
    POP16 RP0 ; main.c:1235      POP16 RP0
.org 0x1F2C
    ADD16 RP0,RP1 ; main.c:1236      ADD16 RP0,RP1
.org 0x1F2E
    LDI16 RP1,0x0010 ; main.c:1237      LDI16 RP1,16
.org 0x1F32
    ADD16 RP0,RP1 ; main.c:1238      ADD16 RP0,RP1
.org 0x1F34
    LDX R0,[RP0] ; main.c:1239      LDX R0,[RP0]
.org 0x1F36
    LDI R1,0x00 ; main.c:1240      LDI R1,0
.org 0x1F39
    OR R0,R1 ; main.c:1241      OR R0,R1
.org 0x1F3B
    LDI16 RP0,0x0000 ; main.c:1242      LDI16 RP0,0
.org 0x1F3F
    BNE +2 ; main.c:1243      BNE +2
.org 0x1F41
    INC16 RP0 ; main.c:1244      INC16 RP0
.org 0x1F43
    OR R0,R1 ; main.c:1245      OR R0,R1
.org 0x1F45
    LDI16 RP0,0x0000 ; main.c:1246      LDI16 RP0,0
.org 0x1F49
    BEQ +2 ; main.c:1247      BEQ +2
.org 0x1F4B
    INC16 RP0 ; main.c:1248      INC16 RP0
.org 0x1F4D
    JR +4 ; main.c:1249      JR L_104
.org 0x1F4F
    LDI16 RP0,0x0001 ; main.c:1251      LDI16 RP0,1
.org 0x1F53
    OR R0,R1 ; main.c:1253      OR R0,R1
.org 0x1F55
    BEQ +7 ; main.c:1254      BEQ L_101
.org 0x1F57
    LDI16 RP0,0x0000 ; main.c:1256      LDI16 RP0,0
.org 0x1F5B
    JMP 0x2084 ; main.c:1257      JMP L_96
.org 0x1F5E
    LDI16 RP0,0x0000 ; main.c:1260      LDI16 RP0,0x0000
.org 0x1F62
    LDI R1,0x00 ; main.c:1261      LDI R1,0
.org 0x1F65
    STXI [RP3+1],R0 ; main.c:1262      STXI [RP3+1],R0
.org 0x1F68
    LDXI R0,[RP3+1] ; main.c:1264      LDXI R0,[RP3+1]
.org 0x1F6B
    LDI R1,0x00 ; main.c:1265      LDI R1,0
.org 0x1F6E
    LD R2,[0x84B0] ; main.c:1266      LD R2,[c_636F756E74]
.org 0x1F72
    LDI R3,0x00 ; main.c:1267      LDI R3,0
.org 0x1F75
    CMP16 RP0,RP1 ; main.c:1268      CMP16 RP0,RP1
.org 0x1F77
    BGE +49 ; main.c:1269      BGE L_108
.org 0x1F79
    LDI16 RP0,0x84A8 ; main.c:1271      LDI16 RP0,c_6F72646572
.org 0x1F7D
    LDXI R2,[RP3+1] ; main.c:1272      LDXI R2,[RP3+1]
.org 0x1F80
    LDI R3,0x00 ; main.c:1273      LDI R3,0
.org 0x1F83
    ADD16 RP0,RP1 ; main.c:1274      ADD16 RP0,RP1
.org 0x1F85
    LDX R0,[RP0] ; main.c:1275      LDX R0,[RP0]
.org 0x1F87
    LDI R1,0x00 ; main.c:1276      LDI R1,0
.org 0x1F8A
    LDXI R2,[RP3+0] ; main.c:1277      LDXI R2,[RP3+0]
.org 0x1F8D
    LDI R3,0x00 ; main.c:1278      LDI R3,0
.org 0x1F90
    CMP16 RP0,RP1 ; main.c:1279      CMP16 RP0,RP1
.org 0x1F92
    BNE +2 ; main.c:1280      BNE L_109
.org 0x1F94
    JR +20 ; main.c:1282      JR L_108
.org 0x1F96
    LDXI R0,[RP3+1] ; main.c:1285      LDXI R0,[RP3+1]
.org 0x1F99
    LDI R1,0x00 ; main.c:1286      LDI R1,0
.org 0x1F9C
    MOV16 RP2,RP0 ; main.c:1287      MOV16 RP2,RP0
.org 0x1F9E
    INC16 RP0 ; main.c:1288      INC16 RP0
.org 0x1FA0
    LDI R1,0x00 ; main.c:1289      LDI R1,0
.org 0x1FA3
    STXI [RP3+1],R0 ; main.c:1290      STXI [RP3+1],R0
.org 0x1FA6
    MOV16 RP0,RP2 ; main.c:1291      MOV16 RP0,RP2
.org 0x1FA8
    JR -66 ; main.c:1292      JR L_106
.org 0x1FAA
    LDXI R0,[RP3+1] ; main.c:1296      LDXI R0,[RP3+1]
.org 0x1FAD
    LDI R1,0x00 ; main.c:1297      LDI R1,0
.org 0x1FB0
    LDI R1,0x00 ; main.c:1298      LDI R1,0
.org 0x1FB3
    STXI [RP3+2],R0 ; main.c:1299      STXI [RP3+2],R0
.org 0x1FB6
    LDXI R0,[RP3+2] ; main.c:1301      LDXI R0,[RP3+2]
.org 0x1FB9
    LDI R1,0x00 ; main.c:1302      LDI R1,0
.org 0x1FBC
    INC16 RP0 ; main.c:1303      INC16 RP0
.org 0x1FBE
    LD R2,[0x84B0] ; main.c:1304      LD R2,[c_636F756E74]
.org 0x1FC2
    LDI R3,0x00 ; main.c:1305      LDI R3,0
.org 0x1FC5
    CMP16 RP0,RP1 ; main.c:1306      CMP16 RP0,RP1
.org 0x1FC7
    BGE +66 ; main.c:1307      BGE L_114
.org 0x1FC9
    LDI16 RP0,0x84A8 ; main.c:1309      LDI16 RP0,c_6F72646572
.org 0x1FCD
    LDXI R2,[RP3+2] ; main.c:1310      LDXI R2,[RP3+2]
.org 0x1FD0
    LDI R3,0x00 ; main.c:1311      LDI R3,0
.org 0x1FD3
    ADD16 RP0,RP1 ; main.c:1312      ADD16 RP0,RP1
.org 0x1FD5
    PUSH16 RP0 ; main.c:1313      PUSH16 RP0
.org 0x1FD7
    LDI16 RP0,0x84A8 ; main.c:1314      LDI16 RP0,c_6F72646572
.org 0x1FDB
    PUSH16 RP0 ; main.c:1315      PUSH16 RP0
.org 0x1FDD
    LDXI R0,[RP3+2] ; main.c:1316      LDXI R0,[RP3+2]
.org 0x1FE0
    LDI R1,0x00 ; main.c:1317      LDI R1,0
.org 0x1FE3
    INC16 RP0 ; main.c:1318      INC16 RP0
.org 0x1FE5
    MOV16 RP1,RP0 ; main.c:1319      MOV16 RP1,RP0
.org 0x1FE7
    POP16 RP0 ; main.c:1320      POP16 RP0
.org 0x1FE9
    ADD16 RP0,RP1 ; main.c:1321      ADD16 RP0,RP1
.org 0x1FEB
    LDX R0,[RP0] ; main.c:1322      LDX R0,[RP0]
.org 0x1FED
    LDI R1,0x00 ; main.c:1323      LDI R1,0
.org 0x1FF0
    LDI R1,0x00 ; main.c:1324      LDI R1,0
.org 0x1FF3
    POP16 RP1 ; main.c:1325      POP16 RP1
.org 0x1FF5
    STX [RP1],R0 ; main.c:1326      STX [RP1],R0
.org 0x1FF7
    LDXI R0,[RP3+2] ; main.c:1328      LDXI R0,[RP3+2]
.org 0x1FFA
    LDI R1,0x00 ; main.c:1329      LDI R1,0
.org 0x1FFD
    MOV16 RP2,RP0 ; main.c:1330      MOV16 RP2,RP0
.org 0x1FFF
    INC16 RP0 ; main.c:1331      INC16 RP0
.org 0x2001
    LDI R1,0x00 ; main.c:1332      LDI R1,0
.org 0x2004
    STXI [RP3+2],R0 ; main.c:1333      STXI [RP3+2],R0
.org 0x2007
    MOV16 RP0,RP2 ; main.c:1334      MOV16 RP0,RP2
.org 0x2009
    JR -85 ; main.c:1335      JR L_112
.org 0x200B
    LDI16 RP0,0x84A8 ; main.c:1338      LDI16 RP0,c_6F72646572
.org 0x200F
    PUSH16 RP0 ; main.c:1339      PUSH16 RP0
.org 0x2011
    LD R0,[0x84B0] ; main.c:1340      LD R0,[c_636F756E74]
.org 0x2015
    LDI R1,0x00 ; main.c:1341      LDI R1,0
.org 0x2018
    DEC16 RP0 ; main.c:1342      DEC16 RP0
.org 0x201A
    MOV16 RP1,RP0 ; main.c:1343      MOV16 RP1,RP0
.org 0x201C
    POP16 RP0 ; main.c:1344      POP16 RP0
.org 0x201E
    ADD16 RP0,RP1 ; main.c:1345      ADD16 RP0,RP1
.org 0x2020
    PUSH16 RP0 ; main.c:1346      PUSH16 RP0
.org 0x2022
    LDXI R0,[RP3+0] ; main.c:1347      LDXI R0,[RP3+0]
.org 0x2025
    LDI R1,0x00 ; main.c:1348      LDI R1,0
.org 0x2028
    LDI R1,0x00 ; main.c:1349      LDI R1,0
.org 0x202B
    POP16 RP1 ; main.c:1350      POP16 RP1
.org 0x202D
    STX [RP1],R0 ; main.c:1351      STX [RP1],R0
.org 0x202F
    LDI16 RP0,0x8410 ; main.c:1353      LDI16 RP0,c_77696E
.org 0x2033
    LDXI R2,[RP3+0] ; main.c:1354      LDXI R2,[RP3+0]
.org 0x2036
    LDI R3,0x00 ; main.c:1355      LDI R3,0
.org 0x2039
    PUSH16 RP0 ; main.c:1356      PUSH16 RP0
.org 0x203B
    MOV16 RP0,RP1 ; main.c:1357      MOV16 RP0,RP1
.org 0x203D
    LDI16 RP1,0x0013 ; main.c:1358      LDI16 RP1,19
.org 0x2041
    CALL 0x2ED7 ; main.c:1359      CALL __mul
.org 0x2044
    MOV16 RP1,RP0 ; main.c:1360      MOV16 RP1,RP0
.org 0x2046
    POP16 RP0 ; main.c:1361      POP16 RP0
.org 0x2048
    ADD16 RP0,RP1 ; main.c:1362      ADD16 RP0,RP1
.org 0x204A
    LDI16 RP1,0x0011 ; main.c:1363      LDI16 RP1,17
.org 0x204E
    ADD16 RP0,RP1 ; main.c:1364      ADD16 RP0,RP1
.org 0x2050
    PUSH16 RP0 ; main.c:1365      PUSH16 RP0
.org 0x2052
    LDI16 RP0,0x0000 ; main.c:1366      LDI16 RP0,0x0000
.org 0x2056
    LDI R1,0x00 ; main.c:1367      LDI R1,0
.org 0x2059
    POP16 RP1 ; main.c:1368      POP16 RP1
.org 0x205B
    STX [RP1],R0 ; main.c:1369      STX [RP1],R0
.org 0x205D
    LDXI R0,[RP3+0] ; main.c:1370      LDXI R0,[RP3+0]
.org 0x2060
    LDI R1,0x00 ; main.c:1371      LDI R1,0
.org 0x2063
    LDI R1,0x00 ; main.c:1372      LDI R1,0
.org 0x2066
    ST [0x84B1],R0 ; main.c:1373      ST [c_616374697665+0],R0
.org 0x206A
    LDI16 RP0,0x0000 ; main.c:1374      LDI16 RP0,0x0000
.org 0x206E
    LDI R1,0x00 ; main.c:1375      LDI R1,0
.org 0x2071
    ST [0x84B4],R0 ; main.c:1376      ST [c_666F637573+0],R0
.org 0x2075
    LDI16 RP0,0x0000 ; main.c:1377      LDI16 RP0,0x0000
.org 0x2079
    LDI R1,0x00 ; main.c:1378      LDI R1,0
.org 0x207C
    ST [0x84B9],R0 ; main.c:1379      ST [c_65646974696E67+0],R0
.org 0x2080
    LDI16 RP0,0x0000 ; main.c:1381      LDI16 RP0,0
.org 0x2084
    LDI16 RP1,0x000A ; main.c:1383      LDI16 RP1,10
.org 0x2088
    ADD16 RP3,RP1 ; main.c:1384      ADD16 RP3,RP1
.org 0x208A
    RET ; main.c:1385      RET
.org 0x208B
    LDI16 RP1,0x000A ; main.c:1389      LDI16 RP1,10
.org 0x208F
    SUB16 RP3,RP1 ; main.c:1390      SUB16 RP3,RP1
.org 0x2091
    LDI16 RP1,0xA000 ; main.c:1391      LDI16 RP1,0xA000
.org 0x2095
    CMP16 RP3,RP1 ; main.c:1392      CMP16 RP3,RP1
.org 0x2097
    BHS +3 ; main.c:1393      BHS +3
.org 0x2099
    JMP 0x2ED4 ; main.c:1394      JMP __frame_fault
.org 0x209C
    LDS16 RP0,[SP+2] ; main.c:1395      LDS16 RP0,[SP+2]
.org 0x209F
    STXI [RP3+0],R0 ; main.c:1396      STXI [RP3+0],R0
.org 0x20A2
    LDXI R0,[RP3+0] ; main.c:1401      LDXI R0,[RP3+0]
.org 0x20A5
    LDI R1,0x00 ; main.c:1402      LDI R1,0
.org 0x20A8
    LDI16 RP1,0x0008 ; main.c:1403      LDI16 RP1,0x0008
.org 0x20AC
    CMP16 RP0,RP1 ; main.c:1404      CMP16 RP0,RP1
.org 0x20AE
    BGE +60 ; main.c:1405      BGE L_122
.org 0x20B0
    LDI16 RP0,0x8410 ; main.c:1407      LDI16 RP0,c_77696E
.org 0x20B4
    LDXI R2,[RP3+0] ; main.c:1408      LDXI R2,[RP3+0]
.org 0x20B7
    LDI R3,0x00 ; main.c:1409      LDI R3,0
.org 0x20BA
    PUSH16 RP0 ; main.c:1410      PUSH16 RP0
.org 0x20BC
    MOV16 RP0,RP1 ; main.c:1411      MOV16 RP0,RP1
.org 0x20BE
    LDI16 RP1,0x0013 ; main.c:1412      LDI16 RP1,19
.org 0x20C2
    CALL 0x2ED7 ; main.c:1413      CALL __mul
.org 0x20C5
    MOV16 RP1,RP0 ; main.c:1414      MOV16 RP1,RP0
.org 0x20C7
    POP16 RP0 ; main.c:1415      POP16 RP0
.org 0x20C9
    ADD16 RP0,RP1 ; main.c:1416      ADD16 RP0,RP1
.org 0x20CB
    LDI16 RP1,0x0010 ; main.c:1417      LDI16 RP1,16
.org 0x20CF
    ADD16 RP0,RP1 ; main.c:1418      ADD16 RP0,RP1
.org 0x20D1
    LDX R0,[RP0] ; main.c:1419      LDX R0,[RP0]
.org 0x20D3
    LDI R1,0x00 ; main.c:1420      LDI R1,0
.org 0x20D6
    OR R0,R1 ; main.c:1421      OR R0,R1
.org 0x20D8
    LDI16 RP0,0x0000 ; main.c:1422      LDI16 RP0,0
.org 0x20DC
    BNE +2 ; main.c:1423      BNE +2
.org 0x20DE
    INC16 RP0 ; main.c:1424      INC16 RP0
.org 0x20E0
    OR R0,R1 ; main.c:1425      OR R0,R1
.org 0x20E2
    LDI16 RP0,0x0000 ; main.c:1426      LDI16 RP0,0
.org 0x20E6
    BEQ +2 ; main.c:1427      BEQ +2
.org 0x20E8
    INC16 RP0 ; main.c:1428      INC16 RP0
.org 0x20EA
    JR +4 ; main.c:1429      JR L_123
.org 0x20EC
    LDI16 RP0,0x0001 ; main.c:1431      LDI16 RP0,1
.org 0x20F0
    OR R0,R1 ; main.c:1433      OR R0,R1
.org 0x20F2
    BEQ +7 ; main.c:1434      BEQ L_120
.org 0x20F4
    LDI16 RP0,0x0000 ; main.c:1436      LDI16 RP0,0
.org 0x20F8
    JMP 0x21F4 ; main.c:1437      JMP L_115
.org 0x20FB
    LDI16 RP0,0x0000 ; main.c:1440      LDI16 RP0,0x0000
.org 0x20FF
    LDI R1,0x00 ; main.c:1441      LDI R1,0
.org 0x2102
    STXI [RP3+1],R0 ; main.c:1442      STXI [RP3+1],R0
.org 0x2105
    LDXI R0,[RP3+1] ; main.c:1444      LDXI R0,[RP3+1]
.org 0x2108
    LDI R1,0x00 ; main.c:1445      LDI R1,0
.org 0x210B
    LD R2,[0x84B0] ; main.c:1446      LD R2,[c_636F756E74]
.org 0x210F
    LDI R3,0x00 ; main.c:1447      LDI R3,0
.org 0x2112
    CMP16 RP0,RP1 ; main.c:1448      CMP16 RP0,RP1
.org 0x2114
    BGE +49 ; main.c:1449      BGE L_127
.org 0x2116
    LDI16 RP0,0x84A8 ; main.c:1451      LDI16 RP0,c_6F72646572
.org 0x211A
    LDXI R2,[RP3+1] ; main.c:1452      LDXI R2,[RP3+1]
.org 0x211D
    LDI R3,0x00 ; main.c:1453      LDI R3,0
.org 0x2120
    ADD16 RP0,RP1 ; main.c:1454      ADD16 RP0,RP1
.org 0x2122
    LDX R0,[RP0] ; main.c:1455      LDX R0,[RP0]
.org 0x2124
    LDI R1,0x00 ; main.c:1456      LDI R1,0
.org 0x2127
    LDXI R2,[RP3+0] ; main.c:1457      LDXI R2,[RP3+0]
.org 0x212A
    LDI R3,0x00 ; main.c:1458      LDI R3,0
.org 0x212D
    CMP16 RP0,RP1 ; main.c:1459      CMP16 RP0,RP1
.org 0x212F
    BNE +2 ; main.c:1460      BNE L_128
.org 0x2131
    JR +20 ; main.c:1462      JR L_127
.org 0x2133
    LDXI R0,[RP3+1] ; main.c:1465      LDXI R0,[RP3+1]
.org 0x2136
    LDI R1,0x00 ; main.c:1466      LDI R1,0
.org 0x2139
    MOV16 RP2,RP0 ; main.c:1467      MOV16 RP2,RP0
.org 0x213B
    INC16 RP0 ; main.c:1468      INC16 RP0
.org 0x213D
    LDI R1,0x00 ; main.c:1469      LDI R1,0
.org 0x2140
    STXI [RP3+1],R0 ; main.c:1470      STXI [RP3+1],R0
.org 0x2143
    MOV16 RP0,RP2 ; main.c:1471      MOV16 RP0,RP2
.org 0x2145
    JR -66 ; main.c:1472      JR L_125
.org 0x2147
    LDXI R0,[RP3+1] ; main.c:1476      LDXI R0,[RP3+1]
.org 0x214A
    LDI R1,0x00 ; main.c:1477      LDI R1,0
.org 0x214D
    LDI R1,0x00 ; main.c:1478      LDI R1,0
.org 0x2150
    STXI [RP3+2],R0 ; main.c:1479      STXI [RP3+2],R0
.org 0x2153
    LDXI R0,[RP3+2] ; main.c:1481      LDXI R0,[RP3+2]
.org 0x2156
    LDI R1,0x00 ; main.c:1482      LDI R1,0
.org 0x2159
    INC16 RP0 ; main.c:1483      INC16 RP0
.org 0x215B
    LD R2,[0x84B0] ; main.c:1484      LD R2,[c_636F756E74]
.org 0x215F
    LDI R3,0x00 ; main.c:1485      LDI R3,0
.org 0x2162
    CMP16 RP0,RP1 ; main.c:1486      CMP16 RP0,RP1
.org 0x2164
    BGE +66 ; main.c:1487      BGE L_133
.org 0x2166
    LDI16 RP0,0x84A8 ; main.c:1489      LDI16 RP0,c_6F72646572
.org 0x216A
    LDXI R2,[RP3+2] ; main.c:1490      LDXI R2,[RP3+2]
.org 0x216D
    LDI R3,0x00 ; main.c:1491      LDI R3,0
.org 0x2170
    ADD16 RP0,RP1 ; main.c:1492      ADD16 RP0,RP1
.org 0x2172
    PUSH16 RP0 ; main.c:1493      PUSH16 RP0
.org 0x2174
    LDI16 RP0,0x84A8 ; main.c:1494      LDI16 RP0,c_6F72646572
.org 0x2178
    PUSH16 RP0 ; main.c:1495      PUSH16 RP0
.org 0x217A
    LDXI R0,[RP3+2] ; main.c:1496      LDXI R0,[RP3+2]
.org 0x217D
    LDI R1,0x00 ; main.c:1497      LDI R1,0
.org 0x2180
    INC16 RP0 ; main.c:1498      INC16 RP0
.org 0x2182
    MOV16 RP1,RP0 ; main.c:1499      MOV16 RP1,RP0
.org 0x2184
    POP16 RP0 ; main.c:1500      POP16 RP0
.org 0x2186
    ADD16 RP0,RP1 ; main.c:1501      ADD16 RP0,RP1
.org 0x2188
    LDX R0,[RP0] ; main.c:1502      LDX R0,[RP0]
.org 0x218A
    LDI R1,0x00 ; main.c:1503      LDI R1,0
.org 0x218D
    LDI R1,0x00 ; main.c:1504      LDI R1,0
.org 0x2190
    POP16 RP1 ; main.c:1505      POP16 RP1
.org 0x2192
    STX [RP1],R0 ; main.c:1506      STX [RP1],R0
.org 0x2194
    LDXI R0,[RP3+2] ; main.c:1508      LDXI R0,[RP3+2]
.org 0x2197
    LDI R1,0x00 ; main.c:1509      LDI R1,0
.org 0x219A
    MOV16 RP2,RP0 ; main.c:1510      MOV16 RP2,RP0
.org 0x219C
    INC16 RP0 ; main.c:1511      INC16 RP0
.org 0x219E
    LDI R1,0x00 ; main.c:1512      LDI R1,0
.org 0x21A1
    STXI [RP3+2],R0 ; main.c:1513      STXI [RP3+2],R0
.org 0x21A4
    MOV16 RP0,RP2 ; main.c:1514      MOV16 RP0,RP2
.org 0x21A6
    JR -85 ; main.c:1515      JR L_131
.org 0x21A8
    LD R0,[0x84B0] ; main.c:1518      LD R0,[c_636F756E74]
.org 0x21AC
    LDI R1,0x00 ; main.c:1519      LDI R1,0
.org 0x21AF
    MOV16 RP2,RP0 ; main.c:1520      MOV16 RP2,RP0
.org 0x21B1
    DEC16 RP0 ; main.c:1521      DEC16 RP0
.org 0x21B3
    LDI R1,0x00 ; main.c:1522      LDI R1,0
.org 0x21B6
    ST [0x84B0],R0 ; main.c:1523      ST [c_636F756E74+0],R0
.org 0x21BA
    MOV16 RP0,RP2 ; main.c:1524      MOV16 RP0,RP2
.org 0x21BC
    LDI16 RP0,0x8410 ; main.c:1525      LDI16 RP0,c_77696E
.org 0x21C0
    LDXI R2,[RP3+0] ; main.c:1526      LDXI R2,[RP3+0]
.org 0x21C3
    LDI R3,0x00 ; main.c:1527      LDI R3,0
.org 0x21C6
    PUSH16 RP0 ; main.c:1528      PUSH16 RP0
.org 0x21C8
    MOV16 RP0,RP1 ; main.c:1529      MOV16 RP0,RP1
.org 0x21CA
    LDI16 RP1,0x0013 ; main.c:1530      LDI16 RP1,19
.org 0x21CE
    CALL 0x2ED7 ; main.c:1531      CALL __mul
.org 0x21D1
    MOV16 RP1,RP0 ; main.c:1532      MOV16 RP1,RP0
.org 0x21D3
    POP16 RP0 ; main.c:1533      POP16 RP0
.org 0x21D5
    ADD16 RP0,RP1 ; main.c:1534      ADD16 RP0,RP1
.org 0x21D7
    LDI16 RP1,0x0010 ; main.c:1535      LDI16 RP1,16
.org 0x21DB
    ADD16 RP0,RP1 ; main.c:1536      ADD16 RP0,RP1
.org 0x21DD
    PUSH16 RP0 ; main.c:1537      PUSH16 RP0
.org 0x21DF
    LDI16 RP0,0x0000 ; main.c:1538      LDI16 RP0,0x0000
.org 0x21E3
    LDI R1,0x00 ; main.c:1539      LDI R1,0
.org 0x21E6
    POP16 RP1 ; main.c:1540      POP16 RP1
.org 0x21E8
    STX [RP1],R0 ; main.c:1541      STX [RP1],R0
.org 0x21EA
    CALL 0x2B87 ; main.c:1542      CALL fn_choose_active_84
.org 0x21ED
    CALL 0x159C ; main.c:1543      CALL c_726564726177
.org 0x21F0
    LDI16 RP0,0x0000 ; main.c:1545      LDI16 RP0,0
.org 0x21F4
    LDI16 RP1,0x000A ; main.c:1547      LDI16 RP1,10
.org 0x21F8
    ADD16 RP3,RP1 ; main.c:1548      ADD16 RP3,RP1
.org 0x21FA
    RET ; main.c:1549      RET
.org 0x21FB
    LDI16 RP1,0x0008 ; main.c:1553      LDI16 RP1,8
.org 0x21FF
    SUB16 RP3,RP1 ; main.c:1554      SUB16 RP3,RP1
.org 0x2201
    LDI16 RP1,0xA000 ; main.c:1555      LDI16 RP1,0xA000
.org 0x2205
    CMP16 RP3,RP1 ; main.c:1556      CMP16 RP3,RP1
.org 0x2207
    BHS +3 ; main.c:1557      BHS +3
.org 0x2209
    JMP 0x2ED4 ; main.c:1558      JMP __frame_fault
.org 0x220C
    LDS16 RP0,[SP+2] ; main.c:1559      LDS16 RP0,[SP+2]
.org 0x220F
    STXI [RP3+0],R0 ; main.c:1560      STXI [RP3+0],R0
.org 0x2212
    LDI16 RP0,0x8410 ; main.c:1563      LDI16 RP0,c_77696E
.org 0x2216
    LDXI R2,[RP3+0] ; main.c:1564      LDXI R2,[RP3+0]
.org 0x2219
    LDI R3,0x00 ; main.c:1565      LDI R3,0
.org 0x221C
    PUSH16 RP0 ; main.c:1566      PUSH16 RP0
.org 0x221E
    MOV16 RP0,RP1 ; main.c:1567      MOV16 RP0,RP1
.org 0x2220
    LDI16 RP1,0x0013 ; main.c:1568      LDI16 RP1,19
.org 0x2224
    CALL 0x2ED7 ; main.c:1569      CALL __mul
.org 0x2227
    MOV16 RP1,RP0 ; main.c:1570      MOV16 RP1,RP0
.org 0x2229
    POP16 RP0 ; main.c:1571      POP16 RP0
.org 0x222B
    ADD16 RP0,RP1 ; main.c:1572      ADD16 RP0,RP1
.org 0x222D
    LDI16 RP1,0x0011 ; main.c:1573      LDI16 RP1,17
.org 0x2231
    ADD16 RP0,RP1 ; main.c:1574      ADD16 RP0,RP1
.org 0x2233
    PUSH16 RP0 ; main.c:1575      PUSH16 RP0
.org 0x2235
    LDI16 RP0,0x0001 ; main.c:1576      LDI16 RP0,0x0001
.org 0x2239
    LDI R1,0x00 ; main.c:1577      LDI R1,0
.org 0x223C
    POP16 RP1 ; main.c:1578      POP16 RP1
.org 0x223E
    STX [RP1],R0 ; main.c:1579      STX [RP1],R0
.org 0x2240
    CALL 0x2B87 ; main.c:1580      CALL fn_choose_active_84
.org 0x2243
    CALL 0x159C ; main.c:1581      CALL c_726564726177
.org 0x2246
    LDI16 RP0,0x0000 ; main.c:1583      LDI16 RP0,0
.org 0x224A
    LDI16 RP1,0x0008 ; main.c:1585      LDI16 RP1,8
.org 0x224E
    ADD16 RP3,RP1 ; main.c:1586      ADD16 RP3,RP1
.org 0x2250
    RET ; main.c:1587      RET
.org 0x2251
    LDI16 RP1,0x000A ; main.c:1591      LDI16 RP1,10
.org 0x2255
    SUB16 RP3,RP1 ; main.c:1592      SUB16 RP3,RP1
.org 0x2257
    LDI16 RP1,0xA000 ; main.c:1593      LDI16 RP1,0xA000
.org 0x225B
    CMP16 RP3,RP1 ; main.c:1594      CMP16 RP3,RP1
.org 0x225D
    BHS +3 ; main.c:1595      BHS +3
.org 0x225F
    JMP 0x2ED4 ; main.c:1596      JMP __frame_fault
.org 0x2262
    LDS16 RP0,[SP+2] ; main.c:1597      LDS16 RP0,[SP+2]
.org 0x2265
    STXI [RP3+0],R0 ; main.c:1598      STXI [RP3+0],R0
.org 0x2268
    LDI16 RP0,0x8410 ; main.c:1601      LDI16 RP0,c_77696E
.org 0x226C
    LDXI R2,[RP3+0] ; main.c:1602      LDXI R2,[RP3+0]
.org 0x226F
    LDI R3,0x00 ; main.c:1603      LDI R3,0
.org 0x2272
    PUSH16 RP0 ; main.c:1604      PUSH16 RP0
.org 0x2274
    MOV16 RP0,RP1 ; main.c:1605      MOV16 RP0,RP1
.org 0x2276
    LDI16 RP1,0x0013 ; main.c:1606      LDI16 RP1,19
.org 0x227A
    CALL 0x2ED7 ; main.c:1607      CALL __mul
.org 0x227D
    MOV16 RP1,RP0 ; main.c:1608      MOV16 RP1,RP0
.org 0x227F
    POP16 RP0 ; main.c:1609      POP16 RP0
.org 0x2281
    ADD16 RP0,RP1 ; main.c:1610      ADD16 RP0,RP1
.org 0x2283
    LDI16 RP1,0x0012 ; main.c:1611      LDI16 RP1,18
.org 0x2287
    ADD16 RP0,RP1 ; main.c:1612      ADD16 RP0,RP1
.org 0x2289
    LDX R0,[RP0] ; main.c:1613      LDX R0,[RP0]
.org 0x228B
    LDI R1,0x00 ; main.c:1614      LDI R1,0
.org 0x228E
    OR R0,R1 ; main.c:1615      OR R0,R1
.org 0x2290
    LDI16 RP0,0x0000 ; main.c:1616      LDI16 RP0,0
.org 0x2294
    BNE +2 ; main.c:1617      BNE +2
.org 0x2296
    INC16 RP0 ; main.c:1618      INC16 RP0
.org 0x2298
    OR R0,R1 ; main.c:1619      OR R0,R1
.org 0x229A
    BNE +3 ; main.c:1620      BNE +3
.org 0x229C
    JMP 0x2498 ; main.c:1621      JMP L_140
.org 0x229F
    LDI16 RP0,0x8410 ; main.c:1622      LDI16 RP0,c_77696E
.org 0x22A3
    LDXI R2,[RP3+0] ; main.c:1623      LDXI R2,[RP3+0]
.org 0x22A6
    LDI R3,0x00 ; main.c:1624      LDI R3,0
.org 0x22A9
    PUSH16 RP0 ; main.c:1625      PUSH16 RP0
.org 0x22AB
    MOV16 RP0,RP1 ; main.c:1626      MOV16 RP0,RP1
.org 0x22AD
    LDI16 RP1,0x0013 ; main.c:1627      LDI16 RP1,19
.org 0x22B1
    CALL 0x2ED7 ; main.c:1628      CALL __mul
.org 0x22B4
    MOV16 RP1,RP0 ; main.c:1629      MOV16 RP1,RP0
.org 0x22B6
    POP16 RP0 ; main.c:1630      POP16 RP0
.org 0x22B8
    ADD16 RP0,RP1 ; main.c:1631      ADD16 RP0,RP1
.org 0x22BA
    LDI16 RP1,0x0008 ; main.c:1632      LDI16 RP1,8
.org 0x22BE
    ADD16 RP0,RP1 ; main.c:1633      ADD16 RP0,RP1
.org 0x22C0
    PUSH16 RP0 ; main.c:1634      PUSH16 RP0
.org 0x22C2
    LDI16 RP0,0x8410 ; main.c:1635      LDI16 RP0,c_77696E
.org 0x22C6
    LDXI R2,[RP3+0] ; main.c:1636      LDXI R2,[RP3+0]
.org 0x22C9
    LDI R3,0x00 ; main.c:1637      LDI R3,0
.org 0x22CC
    PUSH16 RP0 ; main.c:1638      PUSH16 RP0
.org 0x22CE
    MOV16 RP0,RP1 ; main.c:1639      MOV16 RP0,RP1
.org 0x22D0
    LDI16 RP1,0x0013 ; main.c:1640      LDI16 RP1,19
.org 0x22D4
    CALL 0x2ED7 ; main.c:1641      CALL __mul
.org 0x22D7
    MOV16 RP1,RP0 ; main.c:1642      MOV16 RP1,RP0
.org 0x22D9
    POP16 RP0 ; main.c:1643      POP16 RP0
.org 0x22DB
    ADD16 RP0,RP1 ; main.c:1644      ADD16 RP0,RP1
.org 0x22DD
    LDX16 RP0,[RP0] ; main.c:1645      LDX16 RP0,[RP0]
.org 0x22DF
    POP16 RP1 ; main.c:1646      POP16 RP1
.org 0x22E1
    STX16 [RP1],RP0 ; main.c:1647      STX16 [RP1],RP0
.org 0x22E3
    LDI16 RP0,0x8410 ; main.c:1648      LDI16 RP0,c_77696E
.org 0x22E7
    LDXI R2,[RP3+0] ; main.c:1649      LDXI R2,[RP3+0]
.org 0x22EA
    LDI R3,0x00 ; main.c:1650      LDI R3,0
.org 0x22ED
    PUSH16 RP0 ; main.c:1651      PUSH16 RP0
.org 0x22EF
    MOV16 RP0,RP1 ; main.c:1652      MOV16 RP0,RP1
.org 0x22F1
    LDI16 RP1,0x0013 ; main.c:1653      LDI16 RP1,19
.org 0x22F5
    CALL 0x2ED7 ; main.c:1654      CALL __mul
.org 0x22F8
    MOV16 RP1,RP0 ; main.c:1655      MOV16 RP1,RP0
.org 0x22FA
    POP16 RP0 ; main.c:1656      POP16 RP0
.org 0x22FC
    ADD16 RP0,RP1 ; main.c:1657      ADD16 RP0,RP1
.org 0x22FE
    LDI16 RP1,0x000A ; main.c:1658      LDI16 RP1,10
.org 0x2302
    ADD16 RP0,RP1 ; main.c:1659      ADD16 RP0,RP1
.org 0x2304
    PUSH16 RP0 ; main.c:1660      PUSH16 RP0
.org 0x2306
    LDI16 RP0,0x8410 ; main.c:1661      LDI16 RP0,c_77696E
.org 0x230A
    LDXI R2,[RP3+0] ; main.c:1662      LDXI R2,[RP3+0]
.org 0x230D
    LDI R3,0x00 ; main.c:1663      LDI R3,0
.org 0x2310
    PUSH16 RP0 ; main.c:1664      PUSH16 RP0
.org 0x2312
    MOV16 RP0,RP1 ; main.c:1665      MOV16 RP0,RP1
.org 0x2314
    LDI16 RP1,0x0013 ; main.c:1666      LDI16 RP1,19
.org 0x2318
    CALL 0x2ED7 ; main.c:1667      CALL __mul
.org 0x231B
    MOV16 RP1,RP0 ; main.c:1668      MOV16 RP1,RP0
.org 0x231D
    POP16 RP0 ; main.c:1669      POP16 RP0
.org 0x231F
    ADD16 RP0,RP1 ; main.c:1670      ADD16 RP0,RP1
.org 0x2321
    LDI16 RP1,0x0002 ; main.c:1671      LDI16 RP1,2
.org 0x2325
    ADD16 RP0,RP1 ; main.c:1672      ADD16 RP0,RP1
.org 0x2327
    LDX16 RP0,[RP0] ; main.c:1673      LDX16 RP0,[RP0]
.org 0x2329
    POP16 RP1 ; main.c:1674      POP16 RP1
.org 0x232B
    STX16 [RP1],RP0 ; main.c:1675      STX16 [RP1],RP0
.org 0x232D
    LDI16 RP0,0x8410 ; main.c:1676      LDI16 RP0,c_77696E
.org 0x2331
    LDXI R2,[RP3+0] ; main.c:1677      LDXI R2,[RP3+0]
.org 0x2334
    LDI R3,0x00 ; main.c:1678      LDI R3,0
.org 0x2337
    PUSH16 RP0 ; main.c:1679      PUSH16 RP0
.org 0x2339
    MOV16 RP0,RP1 ; main.c:1680      MOV16 RP0,RP1
.org 0x233B
    LDI16 RP1,0x0013 ; main.c:1681      LDI16 RP1,19
.org 0x233F
    CALL 0x2ED7 ; main.c:1682      CALL __mul
.org 0x2342
    MOV16 RP1,RP0 ; main.c:1683      MOV16 RP1,RP0
.org 0x2344
    POP16 RP0 ; main.c:1684      POP16 RP0
.org 0x2346
    ADD16 RP0,RP1 ; main.c:1685      ADD16 RP0,RP1
.org 0x2348
    LDI16 RP1,0x000C ; main.c:1686      LDI16 RP1,12
.org 0x234C
    ADD16 RP0,RP1 ; main.c:1687      ADD16 RP0,RP1
.org 0x234E
    PUSH16 RP0 ; main.c:1688      PUSH16 RP0
.org 0x2350
    LDI16 RP0,0x8410 ; main.c:1689      LDI16 RP0,c_77696E
.org 0x2354
    LDXI R2,[RP3+0] ; main.c:1690      LDXI R2,[RP3+0]
.org 0x2357
    LDI R3,0x00 ; main.c:1691      LDI R3,0
.org 0x235A
    PUSH16 RP0 ; main.c:1692      PUSH16 RP0
.org 0x235C
    MOV16 RP0,RP1 ; main.c:1693      MOV16 RP0,RP1
.org 0x235E
    LDI16 RP1,0x0013 ; main.c:1694      LDI16 RP1,19
.org 0x2362
    CALL 0x2ED7 ; main.c:1695      CALL __mul
.org 0x2365
    MOV16 RP1,RP0 ; main.c:1696      MOV16 RP1,RP0
.org 0x2367
    POP16 RP0 ; main.c:1697      POP16 RP0
.org 0x2369
    ADD16 RP0,RP1 ; main.c:1698      ADD16 RP0,RP1
.org 0x236B
    LDI16 RP1,0x0004 ; main.c:1699      LDI16 RP1,4
.org 0x236F
    ADD16 RP0,RP1 ; main.c:1700      ADD16 RP0,RP1
.org 0x2371
    LDX16 RP0,[RP0] ; main.c:1701      LDX16 RP0,[RP0]
.org 0x2373
    POP16 RP1 ; main.c:1702      POP16 RP1
.org 0x2375
    STX16 [RP1],RP0 ; main.c:1703      STX16 [RP1],RP0
.org 0x2377
    LDI16 RP0,0x8410 ; main.c:1704      LDI16 RP0,c_77696E
.org 0x237B
    LDXI R2,[RP3+0] ; main.c:1705      LDXI R2,[RP3+0]
.org 0x237E
    LDI R3,0x00 ; main.c:1706      LDI R3,0
.org 0x2381
    PUSH16 RP0 ; main.c:1707      PUSH16 RP0
.org 0x2383
    MOV16 RP0,RP1 ; main.c:1708      MOV16 RP0,RP1
.org 0x2385
    LDI16 RP1,0x0013 ; main.c:1709      LDI16 RP1,19
.org 0x2389
    CALL 0x2ED7 ; main.c:1710      CALL __mul
.org 0x238C
    MOV16 RP1,RP0 ; main.c:1711      MOV16 RP1,RP0
.org 0x238E
    POP16 RP0 ; main.c:1712      POP16 RP0
.org 0x2390
    ADD16 RP0,RP1 ; main.c:1713      ADD16 RP0,RP1
.org 0x2392
    LDI16 RP1,0x000E ; main.c:1714      LDI16 RP1,14
.org 0x2396
    ADD16 RP0,RP1 ; main.c:1715      ADD16 RP0,RP1
.org 0x2398
    PUSH16 RP0 ; main.c:1716      PUSH16 RP0
.org 0x239A
    LDI16 RP0,0x8410 ; main.c:1717      LDI16 RP0,c_77696E
.org 0x239E
    LDXI R2,[RP3+0] ; main.c:1718      LDXI R2,[RP3+0]
.org 0x23A1
    LDI R3,0x00 ; main.c:1719      LDI R3,0
.org 0x23A4
    PUSH16 RP0 ; main.c:1720      PUSH16 RP0
.org 0x23A6
    MOV16 RP0,RP1 ; main.c:1721      MOV16 RP0,RP1
.org 0x23A8
    LDI16 RP1,0x0013 ; main.c:1722      LDI16 RP1,19
.org 0x23AC
    CALL 0x2ED7 ; main.c:1723      CALL __mul
.org 0x23AF
    MOV16 RP1,RP0 ; main.c:1724      MOV16 RP1,RP0
.org 0x23B1
    POP16 RP0 ; main.c:1725      POP16 RP0
.org 0x23B3
    ADD16 RP0,RP1 ; main.c:1726      ADD16 RP0,RP1
.org 0x23B5
    LDI16 RP1,0x0006 ; main.c:1727      LDI16 RP1,6
.org 0x23B9
    ADD16 RP0,RP1 ; main.c:1728      ADD16 RP0,RP1
.org 0x23BB
    LDX16 RP0,[RP0] ; main.c:1729      LDX16 RP0,[RP0]
.org 0x23BD
    POP16 RP1 ; main.c:1730      POP16 RP1
.org 0x23BF
    STX16 [RP1],RP0 ; main.c:1731      STX16 [RP1],RP0
.org 0x23C1
    LDI16 RP0,0x8410 ; main.c:1733      LDI16 RP0,c_77696E
.org 0x23C5
    LDXI R2,[RP3+0] ; main.c:1734      LDXI R2,[RP3+0]
.org 0x23C8
    LDI R3,0x00 ; main.c:1735      LDI R3,0
.org 0x23CB
    PUSH16 RP0 ; main.c:1736      PUSH16 RP0
.org 0x23CD
    MOV16 RP0,RP1 ; main.c:1737      MOV16 RP0,RP1
.org 0x23CF
    LDI16 RP1,0x0013 ; main.c:1738      LDI16 RP1,19
.org 0x23D3
    CALL 0x2ED7 ; main.c:1739      CALL __mul
.org 0x23D6
    MOV16 RP1,RP0 ; main.c:1740      MOV16 RP1,RP0
.org 0x23D8
    POP16 RP0 ; main.c:1741      POP16 RP0
.org 0x23DA
    ADD16 RP0,RP1 ; main.c:1742      ADD16 RP0,RP1
.org 0x23DC
    PUSH16 RP0 ; main.c:1743      PUSH16 RP0
.org 0x23DE
    LDI16 RP0,0x0000 ; main.c:1744      LDI16 RP0,0x0000
.org 0x23E2
    POP16 RP1 ; main.c:1745      POP16 RP1
.org 0x23E4
    STX16 [RP1],RP0 ; main.c:1746      STX16 [RP1],RP0
.org 0x23E6
    LDI16 RP0,0x8410 ; main.c:1747      LDI16 RP0,c_77696E
.org 0x23EA
    LDXI R2,[RP3+0] ; main.c:1748      LDXI R2,[RP3+0]
.org 0x23ED
    LDI R3,0x00 ; main.c:1749      LDI R3,0
.org 0x23F0
    PUSH16 RP0 ; main.c:1750      PUSH16 RP0
.org 0x23F2
    MOV16 RP0,RP1 ; main.c:1751      MOV16 RP0,RP1
.org 0x23F4
    LDI16 RP1,0x0013 ; main.c:1752      LDI16 RP1,19
.org 0x23F8
    CALL 0x2ED7 ; main.c:1753      CALL __mul
.org 0x23FB
    MOV16 RP1,RP0 ; main.c:1754      MOV16 RP1,RP0
.org 0x23FD
    POP16 RP0 ; main.c:1755      POP16 RP0
.org 0x23FF
    ADD16 RP0,RP1 ; main.c:1756      ADD16 RP0,RP1
.org 0x2401
    LDI16 RP1,0x0002 ; main.c:1757      LDI16 RP1,2
.org 0x2405
    ADD16 RP0,RP1 ; main.c:1758      ADD16 RP0,RP1
.org 0x2407
    PUSH16 RP0 ; main.c:1759      PUSH16 RP0
.org 0x2409
    LDI16 RP0,0x0010 ; main.c:1760      LDI16 RP0,0x0010
.org 0x240D
    POP16 RP1 ; main.c:1761      POP16 RP1
.org 0x240F
    STX16 [RP1],RP0 ; main.c:1762      STX16 [RP1],RP0
.org 0x2411
    LDI16 RP0,0x8410 ; main.c:1763      LDI16 RP0,c_77696E
.org 0x2415
    LDXI R2,[RP3+0] ; main.c:1764      LDXI R2,[RP3+0]
.org 0x2418
    LDI R3,0x00 ; main.c:1765      LDI R3,0
.org 0x241B
    PUSH16 RP0 ; main.c:1766      PUSH16 RP0
.org 0x241D
    MOV16 RP0,RP1 ; main.c:1767      MOV16 RP0,RP1
.org 0x241F
    LDI16 RP1,0x0013 ; main.c:1768      LDI16 RP1,19
.org 0x2423
    CALL 0x2ED7 ; main.c:1769      CALL __mul
.org 0x2426
    MOV16 RP1,RP0 ; main.c:1770      MOV16 RP1,RP0
.org 0x2428
    POP16 RP0 ; main.c:1771      POP16 RP0
.org 0x242A
    ADD16 RP0,RP1 ; main.c:1772      ADD16 RP0,RP1
.org 0x242C
    LDI16 RP1,0x0004 ; main.c:1773      LDI16 RP1,4
.org 0x2430
    ADD16 RP0,RP1 ; main.c:1774      ADD16 RP0,RP1
.org 0x2432
    PUSH16 RP0 ; main.c:1775      PUSH16 RP0
.org 0x2434
    LDI16 RP0,0x013C ; main.c:1776      LDI16 RP0,0x013C
.org 0x2438
    POP16 RP1 ; main.c:1777      POP16 RP1
.org 0x243A
    STX16 [RP1],RP0 ; main.c:1778      STX16 [RP1],RP0
.org 0x243C
    LDI16 RP0,0x8410 ; main.c:1779      LDI16 RP0,c_77696E
.org 0x2440
    LDXI R2,[RP3+0] ; main.c:1780      LDXI R2,[RP3+0]
.org 0x2443
    LDI R3,0x00 ; main.c:1781      LDI R3,0
.org 0x2446
    PUSH16 RP0 ; main.c:1782      PUSH16 RP0
.org 0x2448
    MOV16 RP0,RP1 ; main.c:1783      MOV16 RP0,RP1
.org 0x244A
    LDI16 RP1,0x0013 ; main.c:1784      LDI16 RP1,19
.org 0x244E
    CALL 0x2ED7 ; main.c:1785      CALL __mul
.org 0x2451
    MOV16 RP1,RP0 ; main.c:1786      MOV16 RP1,RP0
.org 0x2453
    POP16 RP0 ; main.c:1787      POP16 RP0
.org 0x2455
    ADD16 RP0,RP1 ; main.c:1788      ADD16 RP0,RP1
.org 0x2457
    LDI16 RP1,0x0006 ; main.c:1789      LDI16 RP1,6
.org 0x245B
    ADD16 RP0,RP1 ; main.c:1790      ADD16 RP0,RP1
.org 0x245D
    PUSH16 RP0 ; main.c:1791      PUSH16 RP0
.org 0x245F
    LDI16 RP0,0x00CC ; main.c:1792      LDI16 RP0,0x00CC
.org 0x2463
    POP16 RP1 ; main.c:1793      POP16 RP1
.org 0x2465
    STX16 [RP1],RP0 ; main.c:1794      STX16 [RP1],RP0
.org 0x2467
    LDI16 RP0,0x8410 ; main.c:1795      LDI16 RP0,c_77696E
.org 0x246B
    LDXI R2,[RP3+0] ; main.c:1796      LDXI R2,[RP3+0]
.org 0x246E
    LDI R3,0x00 ; main.c:1797      LDI R3,0
.org 0x2471
    PUSH16 RP0 ; main.c:1798      PUSH16 RP0
.org 0x2473
    MOV16 RP0,RP1 ; main.c:1799      MOV16 RP0,RP1
.org 0x2475
    LDI16 RP1,0x0013 ; main.c:1800      LDI16 RP1,19
.org 0x2479
    CALL 0x2ED7 ; main.c:1801      CALL __mul
.org 0x247C
    MOV16 RP1,RP0 ; main.c:1802      MOV16 RP1,RP0
.org 0x247E
    POP16 RP0 ; main.c:1803      POP16 RP0
.org 0x2480
    ADD16 RP0,RP1 ; main.c:1804      ADD16 RP0,RP1
.org 0x2482
    LDI16 RP1,0x0012 ; main.c:1805      LDI16 RP1,18
.org 0x2486
    ADD16 RP0,RP1 ; main.c:1806      ADD16 RP0,RP1
.org 0x2488
    PUSH16 RP0 ; main.c:1807      PUSH16 RP0
.org 0x248A
    LDI16 RP0,0x0001 ; main.c:1808      LDI16 RP0,0x0001
.org 0x248E
    LDI R1,0x00 ; main.c:1809      LDI R1,0
.org 0x2491
    POP16 RP1 ; main.c:1810      POP16 RP1
.org 0x2493
    STX [RP1],R0 ; main.c:1811      STX [RP1],R0
.org 0x2495
    JMP 0x25E8 ; main.c:1813      JMP L_141
.org 0x2498
    LDI16 RP0,0x8410 ; main.c:1816      LDI16 RP0,c_77696E
.org 0x249C
    LDXI R2,[RP3+0] ; main.c:1817      LDXI R2,[RP3+0]
.org 0x249F
    LDI R3,0x00 ; main.c:1818      LDI R3,0
.org 0x24A2
    PUSH16 RP0 ; main.c:1819      PUSH16 RP0
.org 0x24A4
    MOV16 RP0,RP1 ; main.c:1820      MOV16 RP0,RP1
.org 0x24A6
    LDI16 RP1,0x0013 ; main.c:1821      LDI16 RP1,19
.org 0x24AA
    CALL 0x2ED7 ; main.c:1822      CALL __mul
.org 0x24AD
    MOV16 RP1,RP0 ; main.c:1823      MOV16 RP1,RP0
.org 0x24AF
    POP16 RP0 ; main.c:1824      POP16 RP0
.org 0x24B1
    ADD16 RP0,RP1 ; main.c:1825      ADD16 RP0,RP1
.org 0x24B3
    PUSH16 RP0 ; main.c:1826      PUSH16 RP0
.org 0x24B5
    LDI16 RP0,0x8410 ; main.c:1827      LDI16 RP0,c_77696E
.org 0x24B9
    LDXI R2,[RP3+0] ; main.c:1828      LDXI R2,[RP3+0]
.org 0x24BC
    LDI R3,0x00 ; main.c:1829      LDI R3,0
.org 0x24BF
    PUSH16 RP0 ; main.c:1830      PUSH16 RP0
.org 0x24C1
    MOV16 RP0,RP1 ; main.c:1831      MOV16 RP0,RP1
.org 0x24C3
    LDI16 RP1,0x0013 ; main.c:1832      LDI16 RP1,19
.org 0x24C7
    CALL 0x2ED7 ; main.c:1833      CALL __mul
.org 0x24CA
    MOV16 RP1,RP0 ; main.c:1834      MOV16 RP1,RP0
.org 0x24CC
    POP16 RP0 ; main.c:1835      POP16 RP0
.org 0x24CE
    ADD16 RP0,RP1 ; main.c:1836      ADD16 RP0,RP1
.org 0x24D0
    LDI16 RP1,0x0008 ; main.c:1837      LDI16 RP1,8
.org 0x24D4
    ADD16 RP0,RP1 ; main.c:1838      ADD16 RP0,RP1
.org 0x24D6
    LDX16 RP0,[RP0] ; main.c:1839      LDX16 RP0,[RP0]
.org 0x24D8
    POP16 RP1 ; main.c:1840      POP16 RP1
.org 0x24DA
    STX16 [RP1],RP0 ; main.c:1841      STX16 [RP1],RP0
.org 0x24DC
    LDI16 RP0,0x8410 ; main.c:1842      LDI16 RP0,c_77696E
.org 0x24E0
    LDXI R2,[RP3+0] ; main.c:1843      LDXI R2,[RP3+0]
.org 0x24E3
    LDI R3,0x00 ; main.c:1844      LDI R3,0
.org 0x24E6
    PUSH16 RP0 ; main.c:1845      PUSH16 RP0
.org 0x24E8
    MOV16 RP0,RP1 ; main.c:1846      MOV16 RP0,RP1
.org 0x24EA
    LDI16 RP1,0x0013 ; main.c:1847      LDI16 RP1,19
.org 0x24EE
    CALL 0x2ED7 ; main.c:1848      CALL __mul
.org 0x24F1
    MOV16 RP1,RP0 ; main.c:1849      MOV16 RP1,RP0
.org 0x24F3
    POP16 RP0 ; main.c:1850      POP16 RP0
.org 0x24F5
    ADD16 RP0,RP1 ; main.c:1851      ADD16 RP0,RP1
.org 0x24F7
    LDI16 RP1,0x0002 ; main.c:1852      LDI16 RP1,2
.org 0x24FB
    ADD16 RP0,RP1 ; main.c:1853      ADD16 RP0,RP1
.org 0x24FD
    PUSH16 RP0 ; main.c:1854      PUSH16 RP0
.org 0x24FF
    LDI16 RP0,0x8410 ; main.c:1855      LDI16 RP0,c_77696E
.org 0x2503
    LDXI R2,[RP3+0] ; main.c:1856      LDXI R2,[RP3+0]
.org 0x2506
    LDI R3,0x00 ; main.c:1857      LDI R3,0
.org 0x2509
    PUSH16 RP0 ; main.c:1858      PUSH16 RP0
.org 0x250B
    MOV16 RP0,RP1 ; main.c:1859      MOV16 RP0,RP1
.org 0x250D
    LDI16 RP1,0x0013 ; main.c:1860      LDI16 RP1,19
.org 0x2511
    CALL 0x2ED7 ; main.c:1861      CALL __mul
.org 0x2514
    MOV16 RP1,RP0 ; main.c:1862      MOV16 RP1,RP0
.org 0x2516
    POP16 RP0 ; main.c:1863      POP16 RP0
.org 0x2518
    ADD16 RP0,RP1 ; main.c:1864      ADD16 RP0,RP1
.org 0x251A
    LDI16 RP1,0x000A ; main.c:1865      LDI16 RP1,10
.org 0x251E
    ADD16 RP0,RP1 ; main.c:1866      ADD16 RP0,RP1
.org 0x2520
    LDX16 RP0,[RP0] ; main.c:1867      LDX16 RP0,[RP0]
.org 0x2522
    POP16 RP1 ; main.c:1868      POP16 RP1
.org 0x2524
    STX16 [RP1],RP0 ; main.c:1869      STX16 [RP1],RP0
.org 0x2526
    LDI16 RP0,0x8410 ; main.c:1870      LDI16 RP0,c_77696E
.org 0x252A
    LDXI R2,[RP3+0] ; main.c:1871      LDXI R2,[RP3+0]
.org 0x252D
    LDI R3,0x00 ; main.c:1872      LDI R3,0
.org 0x2530
    PUSH16 RP0 ; main.c:1873      PUSH16 RP0
.org 0x2532
    MOV16 RP0,RP1 ; main.c:1874      MOV16 RP0,RP1
.org 0x2534
    LDI16 RP1,0x0013 ; main.c:1875      LDI16 RP1,19
.org 0x2538
    CALL 0x2ED7 ; main.c:1876      CALL __mul
.org 0x253B
    MOV16 RP1,RP0 ; main.c:1877      MOV16 RP1,RP0
.org 0x253D
    POP16 RP0 ; main.c:1878      POP16 RP0
.org 0x253F
    ADD16 RP0,RP1 ; main.c:1879      ADD16 RP0,RP1
.org 0x2541
    LDI16 RP1,0x0004 ; main.c:1880      LDI16 RP1,4
.org 0x2545
    ADD16 RP0,RP1 ; main.c:1881      ADD16 RP0,RP1
.org 0x2547
    PUSH16 RP0 ; main.c:1882      PUSH16 RP0
.org 0x2549
    LDI16 RP0,0x8410 ; main.c:1883      LDI16 RP0,c_77696E
.org 0x254D
    LDXI R2,[RP3+0] ; main.c:1884      LDXI R2,[RP3+0]
.org 0x2550
    LDI R3,0x00 ; main.c:1885      LDI R3,0
.org 0x2553
    PUSH16 RP0 ; main.c:1886      PUSH16 RP0
.org 0x2555
    MOV16 RP0,RP1 ; main.c:1887      MOV16 RP0,RP1
.org 0x2557
    LDI16 RP1,0x0013 ; main.c:1888      LDI16 RP1,19
.org 0x255B
    CALL 0x2ED7 ; main.c:1889      CALL __mul
.org 0x255E
    MOV16 RP1,RP0 ; main.c:1890      MOV16 RP1,RP0
.org 0x2560
    POP16 RP0 ; main.c:1891      POP16 RP0
.org 0x2562
    ADD16 RP0,RP1 ; main.c:1892      ADD16 RP0,RP1
.org 0x2564
    LDI16 RP1,0x000C ; main.c:1893      LDI16 RP1,12
.org 0x2568
    ADD16 RP0,RP1 ; main.c:1894      ADD16 RP0,RP1
.org 0x256A
    LDX16 RP0,[RP0] ; main.c:1895      LDX16 RP0,[RP0]
.org 0x256C
    POP16 RP1 ; main.c:1896      POP16 RP1
.org 0x256E
    STX16 [RP1],RP0 ; main.c:1897      STX16 [RP1],RP0
.org 0x2570
    LDI16 RP0,0x8410 ; main.c:1898      LDI16 RP0,c_77696E
.org 0x2574
    LDXI R2,[RP3+0] ; main.c:1899      LDXI R2,[RP3+0]
.org 0x2577
    LDI R3,0x00 ; main.c:1900      LDI R3,0
.org 0x257A
    PUSH16 RP0 ; main.c:1901      PUSH16 RP0
.org 0x257C
    MOV16 RP0,RP1 ; main.c:1902      MOV16 RP0,RP1
.org 0x257E
    LDI16 RP1,0x0013 ; main.c:1903      LDI16 RP1,19
.org 0x2582
    CALL 0x2ED7 ; main.c:1904      CALL __mul
.org 0x2585
    MOV16 RP1,RP0 ; main.c:1905      MOV16 RP1,RP0
.org 0x2587
    POP16 RP0 ; main.c:1906      POP16 RP0
.org 0x2589
    ADD16 RP0,RP1 ; main.c:1907      ADD16 RP0,RP1
.org 0x258B
    LDI16 RP1,0x0006 ; main.c:1908      LDI16 RP1,6
.org 0x258F
    ADD16 RP0,RP1 ; main.c:1909      ADD16 RP0,RP1
.org 0x2591
    PUSH16 RP0 ; main.c:1910      PUSH16 RP0
.org 0x2593
    LDI16 RP0,0x8410 ; main.c:1911      LDI16 RP0,c_77696E
.org 0x2597
    LDXI R2,[RP3+0] ; main.c:1912      LDXI R2,[RP3+0]
.org 0x259A
    LDI R3,0x00 ; main.c:1913      LDI R3,0
.org 0x259D
    PUSH16 RP0 ; main.c:1914      PUSH16 RP0
.org 0x259F
    MOV16 RP0,RP1 ; main.c:1915      MOV16 RP0,RP1
.org 0x25A1
    LDI16 RP1,0x0013 ; main.c:1916      LDI16 RP1,19
.org 0x25A5
    CALL 0x2ED7 ; main.c:1917      CALL __mul
.org 0x25A8
    MOV16 RP1,RP0 ; main.c:1918      MOV16 RP1,RP0
.org 0x25AA
    POP16 RP0 ; main.c:1919      POP16 RP0
.org 0x25AC
    ADD16 RP0,RP1 ; main.c:1920      ADD16 RP0,RP1
.org 0x25AE
    LDI16 RP1,0x000E ; main.c:1921      LDI16 RP1,14
.org 0x25B2
    ADD16 RP0,RP1 ; main.c:1922      ADD16 RP0,RP1
.org 0x25B4
    LDX16 RP0,[RP0] ; main.c:1923      LDX16 RP0,[RP0]
.org 0x25B6
    POP16 RP1 ; main.c:1924      POP16 RP1
.org 0x25B8
    STX16 [RP1],RP0 ; main.c:1925      STX16 [RP1],RP0
.org 0x25BA
    LDI16 RP0,0x8410 ; main.c:1926      LDI16 RP0,c_77696E
.org 0x25BE
    LDXI R2,[RP3+0] ; main.c:1927      LDXI R2,[RP3+0]
.org 0x25C1
    LDI R3,0x00 ; main.c:1928      LDI R3,0
.org 0x25C4
    PUSH16 RP0 ; main.c:1929      PUSH16 RP0
.org 0x25C6
    MOV16 RP0,RP1 ; main.c:1930      MOV16 RP0,RP1
.org 0x25C8
    LDI16 RP1,0x0013 ; main.c:1931      LDI16 RP1,19
.org 0x25CC
    CALL 0x2ED7 ; main.c:1932      CALL __mul
.org 0x25CF
    MOV16 RP1,RP0 ; main.c:1933      MOV16 RP1,RP0
.org 0x25D1
    POP16 RP0 ; main.c:1934      POP16 RP0
.org 0x25D3
    ADD16 RP0,RP1 ; main.c:1935      ADD16 RP0,RP1
.org 0x25D5
    LDI16 RP1,0x0012 ; main.c:1936      LDI16 RP1,18
.org 0x25D9
    ADD16 RP0,RP1 ; main.c:1937      ADD16 RP0,RP1
.org 0x25DB
    PUSH16 RP0 ; main.c:1938      PUSH16 RP0
.org 0x25DD
    LDI16 RP0,0x0000 ; main.c:1939      LDI16 RP0,0x0000
.org 0x25E1
    LDI R1,0x00 ; main.c:1940      LDI R1,0
.org 0x25E4
    POP16 RP1 ; main.c:1941      POP16 RP1
.org 0x25E6
    STX [RP1],R0 ; main.c:1942      STX [RP1],R0
.org 0x25E8
    CALL 0x159C ; main.c:1945      CALL c_726564726177
.org 0x25EB
    LDI16 RP0,0x0000 ; main.c:1947      LDI16 RP0,0
.org 0x25EF
    LDI16 RP1,0x000A ; main.c:1949      LDI16 RP1,10
.org 0x25F3
    ADD16 RP3,RP1 ; main.c:1950      ADD16 RP3,RP1
.org 0x25F5
    RET ; main.c:1951      RET
.org 0x25F6
    LDI16 RP1,0x000E ; main.c:1955      LDI16 RP1,14
.org 0x25FA
    SUB16 RP3,RP1 ; main.c:1956      SUB16 RP3,RP1
.org 0x25FC
    LDI16 RP1,0xA000 ; main.c:1957      LDI16 RP1,0xA000
.org 0x2600
    CMP16 RP3,RP1 ; main.c:1958      CMP16 RP3,RP1
.org 0x2602
    BHS +3 ; main.c:1959      BHS +3
.org 0x2604
    JMP 0x2ED4 ; main.c:1960      JMP __frame_fault
.org 0x2607
    LD R0,[0x84B6] ; main.c:1963      LD R0,[c_736F756E64]
.org 0x260B
    LDI R1,0x00 ; main.c:1964      LDI R1,0
.org 0x260E
    OR R0,R1 ; main.c:1965      OR R0,R1
.org 0x2610
    BEQ +19 ; main.c:1966      BEQ L_149
.org 0x2612
    LD R0,[0x84B7] ; main.c:1968      LD R0,[c_766F6C756D65]
.org 0x2616
    LDI R1,0x00 ; main.c:1969      LDI R1,0
.org 0x2619
    OR R0,R1 ; main.c:1970      OR R0,R1
.org 0x261B
    LDI16 RP0,0x0000 ; main.c:1971      LDI16 RP0,0
.org 0x261F
    BEQ +2 ; main.c:1972      BEQ +2
.org 0x2621
    INC16 RP0 ; main.c:1973      INC16 RP0
.org 0x2623
    JR +4 ; main.c:1974      JR L_150
.org 0x2625
    LDI16 RP0,0x0000 ; main.c:1976      LDI16 RP0,0
.org 0x2629
    OR R0,R1 ; main.c:1978      OR R0,R1
.org 0x262B
    BEQ +66 ; main.c:1979      BEQ L_147
.org 0x262D
    LDI16 RP0,0x0000 ; main.c:1981      LDI16 RP0,0x0000
.org 0x2631
    PUSH16 RP0 ; main.c:1982      PUSH16 RP0
.org 0x2633
    LDI16 RP0,0x9000 ; main.c:1983      LDI16 RP0,0x9000
.org 0x2637
    PUSH16 RP0 ; main.c:1984      PUSH16 RP0
.org 0x2639
    LDI16 RP0,0x0000 ; main.c:1985      LDI16 RP0,0x0000
.org 0x263D
    PUSH16 RP0 ; main.c:1986      PUSH16 RP0
.org 0x263F
    LD R0,[0x84B7] ; main.c:1987      LD R0,[c_766F6C756D65]
.org 0x2643
    LDI R1,0x00 ; main.c:1988      LDI R1,0
.org 0x2646
    SHL R0 ; main.c:1989      SHL R0
.org 0x2648
    RCL R1 ; main.c:1990      RCL R1
.org 0x264A
    SHL R0 ; main.c:1991      SHL R0
.org 0x264C
    RCL R1 ; main.c:1992      RCL R1
.org 0x264E
    SHL R0 ; main.c:1993      SHL R0
.org 0x2650
    RCL R1 ; main.c:1994      RCL R1
.org 0x2652
    PUSH16 RP0 ; main.c:1995      PUSH16 RP0
.org 0x2654
    CALL 0x405C ; main.c:1996      CALL c_61686E385F746F6E65
.org 0x2657
    ADJSP +8 ; main.c:1997      ADJSP +8
.org 0x2659
    LDI16 RP0,0x0018 ; main.c:1998      LDI16 RP0,0x0018
.org 0x265D
    PUSH16 RP0 ; main.c:1999      PUSH16 RP0
.org 0x265F
    CALL 0x400C ; main.c:2000      CALL c_61686E385F64656C61795F6D73
.org 0x2662
    ADJSP +2 ; main.c:2001      ADJSP +2
.org 0x2664
    LDI16 RP0,0x0000 ; main.c:2002      LDI16 RP0,0x0000
.org 0x2668
    PUSH16 RP0 ; main.c:2003      PUSH16 RP0
.org 0x266A
    CALL 0x428C ; main.c:2004      CALL c_61686E385F6E6F74655F6F6666
.org 0x266D
    ADJSP +2 ; main.c:2005      ADJSP +2
.org 0x266F
    LDI16 RP0,0x0000 ; main.c:2009      LDI16 RP0,0
.org 0x2673
    LDI16 RP1,0x000E ; main.c:2011      LDI16 RP1,14
.org 0x2677
    ADD16 RP3,RP1 ; main.c:2012      ADD16 RP3,RP1
.org 0x2679
    RET ; main.c:2013      RET
.org 0x267A
    LDI16 RP1,0x0008 ; main.c:2017      LDI16 RP1,8
.org 0x267E
    SUB16 RP3,RP1 ; main.c:2018      SUB16 RP3,RP1
.org 0x2680
    LDI16 RP1,0xA000 ; main.c:2019      LDI16 RP1,0xA000
.org 0x2684
    CMP16 RP3,RP1 ; main.c:2020      CMP16 RP3,RP1
.org 0x2686
    BHS +3 ; main.c:2021      BHS +3
.org 0x2688
    JMP 0x2ED4 ; main.c:2022      JMP __frame_fault
.org 0x268B
    LDS16 RP0,[SP+2] ; main.c:2023      LDS16 RP0,[SP+2]
.org 0x268E
    STXI [RP3+0],R0 ; main.c:2024      STXI [RP3+0],R0
.org 0x2691
    LDXI R0,[RP3+0] ; main.c:2027      LDXI R0,[RP3+0]
.org 0x2694
    LDI R1,0x00 ; main.c:2028      LDI R1,0
.org 0x2697
    LDI16 RP1,0x0001 ; main.c:2029      LDI16 RP1,0x0001
.org 0x269B
    CMP16 RP0,RP1 ; main.c:2030      CMP16 RP0,RP1
.org 0x269D
    BNE +6 ; main.c:2031      BNE L_155
.org 0x269F
    LDI16 RP0,0x2EF0 ; main.c:2033      LDI16 RP0,str_0
.org 0x26A3
    JR +50 ; main.c:2034      JR L_152
.org 0x26A5
    LDXI R0,[RP3+0] ; main.c:2036      LDXI R0,[RP3+0]
.org 0x26A8
    LDI R1,0x00 ; main.c:2037      LDI R1,0
.org 0x26AB
    LDI16 RP1,0x0002 ; main.c:2038      LDI16 RP1,0x0002
.org 0x26AF
    CMP16 RP0,RP1 ; main.c:2039      CMP16 RP0,RP1
.org 0x26B1
    BNE +6 ; main.c:2040      BNE L_157
.org 0x26B3
    LDI16 RP0,0x2EF8 ; main.c:2042      LDI16 RP0,str_1
.org 0x26B7
    JR +30 ; main.c:2043      JR L_152
.org 0x26B9
    LDXI R0,[RP3+0] ; main.c:2045      LDXI R0,[RP3+0]
.org 0x26BC
    LDI R1,0x00 ; main.c:2046      LDI R1,0
.org 0x26BF
    LDI16 RP1,0x0003 ; main.c:2047      LDI16 RP1,0x0003
.org 0x26C3
    CMP16 RP0,RP1 ; main.c:2048      CMP16 RP0,RP1
.org 0x26C5
    BNE +6 ; main.c:2049      BNE L_159
.org 0x26C7
    LDI16 RP0,0x2F0A ; main.c:2051      LDI16 RP0,str_2
.org 0x26CB
    JR +10 ; main.c:2052      JR L_152
.org 0x26CD
    LDI16 RP0,0x2F0F ; main.c:2054      LDI16 RP0,str_3
.org 0x26D1
    JR +4 ; main.c:2055      JR L_152
.org 0x26D3
    LDI16 RP0,0x0000 ; main.c:2057      LDI16 RP0,0
.org 0x26D7
    LDI16 RP1,0x0008 ; main.c:2059      LDI16 RP1,8
.org 0x26DB
    ADD16 RP3,RP1 ; main.c:2060      ADD16 RP3,RP1
.org 0x26DD
    RET ; main.c:2061      RET
.org 0x26DE
    LDI16 RP1,0x0010 ; main.c:2065      LDI16 RP1,16
.org 0x26E2
    SUB16 RP3,RP1 ; main.c:2066      SUB16 RP3,RP1
.org 0x26E4
    LDI16 RP1,0xA000 ; main.c:2067      LDI16 RP1,0xA000
.org 0x26E8
    CMP16 RP3,RP1 ; main.c:2068      CMP16 RP3,RP1
.org 0x26EA
    BHS +3 ; main.c:2069      BHS +3
.org 0x26EC
    JMP 0x2ED4 ; main.c:2070      JMP __frame_fault
.org 0x26EF
    LDS16 RP0,[SP+2] ; main.c:2071      LDS16 RP0,[SP+2]
.org 0x26F2
    STXI [RP3+0],R0 ; main.c:2072      STXI [RP3+0],R0
.org 0x26F5
    LDI16 RP0,0x8410 ; main.c:2080      LDI16 RP0,c_77696E
.org 0x26F9
    LDXI R2,[RP3+0] ; main.c:2081      LDXI R2,[RP3+0]
.org 0x26FC
    LDI R3,0x00 ; main.c:2082      LDI R3,0
.org 0x26FF
    PUSH16 RP0 ; main.c:2083      PUSH16 RP0
.org 0x2701
    MOV16 RP0,RP1 ; main.c:2084      MOV16 RP0,RP1
.org 0x2703
    LDI16 RP1,0x0013 ; main.c:2085      LDI16 RP1,19
.org 0x2707
    CALL 0x2ED7 ; main.c:2086      CALL __mul
.org 0x270A
    MOV16 RP1,RP0 ; main.c:2087      MOV16 RP1,RP0
.org 0x270C
    POP16 RP0 ; main.c:2088      POP16 RP0
.org 0x270E
    ADD16 RP0,RP1 ; main.c:2089      ADD16 RP0,RP1
.org 0x2710
    LDX16 RP0,[RP0] ; main.c:2090      LDX16 RP0,[RP0]
.org 0x2712
    STXI16 [RP3+1],RP0 ; main.c:2091      STXI16 [RP3+1],RP0
.org 0x2715
    LDI16 RP0,0x8410 ; main.c:2092      LDI16 RP0,c_77696E
.org 0x2719
    LDXI R2,[RP3+0] ; main.c:2093      LDXI R2,[RP3+0]
.org 0x271C
    LDI R3,0x00 ; main.c:2094      LDI R3,0
.org 0x271F
    PUSH16 RP0 ; main.c:2095      PUSH16 RP0
.org 0x2721
    MOV16 RP0,RP1 ; main.c:2096      MOV16 RP0,RP1
.org 0x2723
    LDI16 RP1,0x0013 ; main.c:2097      LDI16 RP1,19
.org 0x2727
    CALL 0x2ED7 ; main.c:2098      CALL __mul
.org 0x272A
    MOV16 RP1,RP0 ; main.c:2099      MOV16 RP1,RP0
.org 0x272C
    POP16 RP0 ; main.c:2100      POP16 RP0
.org 0x272E
    ADD16 RP0,RP1 ; main.c:2101      ADD16 RP0,RP1
.org 0x2730
    LDI16 RP1,0x0002 ; main.c:2102      LDI16 RP1,2
.org 0x2734
    ADD16 RP0,RP1 ; main.c:2103      ADD16 RP0,RP1
.org 0x2736
    LDX16 RP0,[RP0] ; main.c:2104      LDX16 RP0,[RP0]
.org 0x2738
    STXI16 [RP3+3],RP0 ; main.c:2105      STXI16 [RP3+3],RP0
.org 0x273B
    LDI16 RP0,0x8410 ; main.c:2106      LDI16 RP0,c_77696E
.org 0x273F
    LDXI R2,[RP3+0] ; main.c:2107      LDXI R2,[RP3+0]
.org 0x2742
    LDI R3,0x00 ; main.c:2108      LDI R3,0
.org 0x2745
    PUSH16 RP0 ; main.c:2109      PUSH16 RP0
.org 0x2747
    MOV16 RP0,RP1 ; main.c:2110      MOV16 RP0,RP1
.org 0x2749
    LDI16 RP1,0x0013 ; main.c:2111      LDI16 RP1,19
.org 0x274D
    CALL 0x2ED7 ; main.c:2112      CALL __mul
.org 0x2750
    MOV16 RP1,RP0 ; main.c:2113      MOV16 RP1,RP0
.org 0x2752
    POP16 RP0 ; main.c:2114      POP16 RP0
.org 0x2754
    ADD16 RP0,RP1 ; main.c:2115      ADD16 RP0,RP1
.org 0x2756
    LDI16 RP1,0x0004 ; main.c:2116      LDI16 RP1,4
.org 0x275A
    ADD16 RP0,RP1 ; main.c:2117      ADD16 RP0,RP1
.org 0x275C
    LDX16 RP0,[RP0] ; main.c:2118      LDX16 RP0,[RP0]
.org 0x275E
    STXI16 [RP3+5],RP0 ; main.c:2119      STXI16 [RP3+5],RP0
.org 0x2761
    LDI16 RP0,0x8410 ; main.c:2120      LDI16 RP0,c_77696E
.org 0x2765
    LDXI R2,[RP3+0] ; main.c:2121      LDXI R2,[RP3+0]
.org 0x2768
    LDI R3,0x00 ; main.c:2122      LDI R3,0
.org 0x276B
    PUSH16 RP0 ; main.c:2123      PUSH16 RP0
.org 0x276D
    MOV16 RP0,RP1 ; main.c:2124      MOV16 RP0,RP1
.org 0x276F
    LDI16 RP1,0x0013 ; main.c:2125      LDI16 RP1,19
.org 0x2773
    CALL 0x2ED7 ; main.c:2126      CALL __mul
.org 0x2776
    MOV16 RP1,RP0 ; main.c:2127      MOV16 RP1,RP0
.org 0x2778
    POP16 RP0 ; main.c:2128      POP16 RP0
.org 0x277A
    ADD16 RP0,RP1 ; main.c:2129      ADD16 RP0,RP1
.org 0x277C
    LDI16 RP1,0x0006 ; main.c:2130      LDI16 RP1,6
.org 0x2780
    ADD16 RP0,RP1 ; main.c:2131      ADD16 RP0,RP1
.org 0x2782
    LDX16 RP0,[RP0] ; main.c:2132      LDX16 RP0,[RP0]
.org 0x2784
    STXI16 [RP3+7],RP0 ; main.c:2133      STXI16 [RP3+7],RP0
.org 0x2787
    LDI16 RP0,0x8410 ; main.c:2135      LDI16 RP0,c_77696E
.org 0x278B
    LDXI R2,[RP3+0] ; main.c:2136      LDXI R2,[RP3+0]
.org 0x278E
    LDI R3,0x00 ; main.c:2137      LDI R3,0
.org 0x2791
    PUSH16 RP0 ; main.c:2138      PUSH16 RP0
.org 0x2793
    MOV16 RP0,RP1 ; main.c:2139      MOV16 RP0,RP1
.org 0x2795
    LDI16 RP1,0x0013 ; main.c:2140      LDI16 RP1,19
.org 0x2799
    CALL 0x2ED7 ; main.c:2141      CALL __mul
.org 0x279C
    MOV16 RP1,RP0 ; main.c:2142      MOV16 RP1,RP0
.org 0x279E
    POP16 RP0 ; main.c:2143      POP16 RP0
.org 0x27A0
    ADD16 RP0,RP1 ; main.c:2144      ADD16 RP0,RP1
.org 0x27A2
    LDI16 RP1,0x0011 ; main.c:2145      LDI16 RP1,17
.org 0x27A6
    ADD16 RP0,RP1 ; main.c:2146      ADD16 RP0,RP1
.org 0x27A8
    LDX R0,[RP0] ; main.c:2147      LDX R0,[RP0]
.org 0x27AA
    LDI R1,0x00 ; main.c:2148      LDI R1,0
.org 0x27AD
    OR R0,R1 ; main.c:2149      OR R0,R1
.org 0x27AF
    BNE +60 ; main.c:2150      BNE L_179
.org 0x27B1
    LDI16 RP0,0x8410 ; main.c:2152      LDI16 RP0,c_77696E
.org 0x27B5
    LDXI R2,[RP3+0] ; main.c:2153      LDXI R2,[RP3+0]
.org 0x27B8
    LDI R3,0x00 ; main.c:2154      LDI R3,0
.org 0x27BB
    PUSH16 RP0 ; main.c:2155      PUSH16 RP0
.org 0x27BD
    MOV16 RP0,RP1 ; main.c:2156      MOV16 RP0,RP1
.org 0x27BF
    LDI16 RP1,0x0013 ; main.c:2157      LDI16 RP1,19
.org 0x27C3
    CALL 0x2ED7 ; main.c:2158      CALL __mul
.org 0x27C6
    MOV16 RP1,RP0 ; main.c:2159      MOV16 RP1,RP0
.org 0x27C8
    POP16 RP0 ; main.c:2160      POP16 RP0
.org 0x27CA
    ADD16 RP0,RP1 ; main.c:2161      ADD16 RP0,RP1
.org 0x27CC
    LDI16 RP1,0x0010 ; main.c:2162      LDI16 RP1,16
.org 0x27D0
    ADD16 RP0,RP1 ; main.c:2163      ADD16 RP0,RP1
.org 0x27D2
    LDX R0,[RP0] ; main.c:2164      LDX R0,[RP0]
.org 0x27D4
    LDI R1,0x00 ; main.c:2165      LDI R1,0
.org 0x27D7
    OR R0,R1 ; main.c:2166      OR R0,R1
.org 0x27D9
    LDI16 RP0,0x0000 ; main.c:2167      LDI16 RP0,0
.org 0x27DD
    BNE +2 ; main.c:2168      BNE +2
.org 0x27DF
    INC16 RP0 ; main.c:2169      INC16 RP0
.org 0x27E1
    OR R0,R1 ; main.c:2170      OR R0,R1
.org 0x27E3
    LDI16 RP0,0x0000 ; main.c:2171      LDI16 RP0,0
.org 0x27E7
    BEQ +2 ; main.c:2172      BEQ +2
.org 0x27E9
    INC16 RP0 ; main.c:2173      INC16 RP0
.org 0x27EB
    JR +4 ; main.c:2174      JR L_180
.org 0x27ED
    LDI16 RP0,0x0001 ; main.c:2176      LDI16 RP0,1
.org 0x27F1
    OR R0,R1 ; main.c:2178      OR R0,R1
.org 0x27F3
    BNE +42 ; main.c:2179      BNE L_177
.org 0x27F5
    LDXI16 RP0,[RP3+1] ; main.c:2181      LDXI16 RP0,[RP3+1]
.org 0x27F8
    LDXI16 RP1,[RP3+5] ; main.c:2182      LDXI16 RP1,[RP3+5]
.org 0x27FB
    ADD16 RP0,RP1 ; main.c:2183      ADD16 RP0,RP1
.org 0x27FD
    LDI16 RP1,0x0004 ; main.c:2184      LDI16 RP1,0x0004
.org 0x2801
    ADD16 RP0,RP1 ; main.c:2185      ADD16 RP0,RP1
.org 0x2803
    LD16 RP1,[0x84DB] ; main.c:2186      LD16 RP1,[c_637830]
.org 0x2807
    CMP16 RP0,RP1 ; main.c:2187      CMP16 RP0,RP1
.org 0x2809
    LDI16 RP0,0x0001 ; main.c:2188      LDI16 RP0,1
.org 0x280D
    BLE +4 ; main.c:2189      BLE +4
.org 0x280F
    LDI16 RP0,0x0000 ; main.c:2190      LDI16 RP0,0
.org 0x2813
    OR R0,R1 ; main.c:2191      OR R0,R1
.org 0x2815
    LDI16 RP0,0x0000 ; main.c:2192      LDI16 RP0,0
.org 0x2819
    BEQ +2 ; main.c:2193      BEQ +2
.org 0x281B
    INC16 RP0 ; main.c:2194      INC16 RP0
.org 0x281D
    JR +4 ; main.c:2195      JR L_178
.org 0x281F
    LDI16 RP0,0x0001 ; main.c:2197      LDI16 RP0,1
.org 0x2823
    OR R0,R1 ; main.c:2199      OR R0,R1
.org 0x2825
    BNE +31 ; main.c:2200      BNE L_175
.org 0x2827
    LDXI16 RP0,[RP3+1] ; main.c:2202      LDXI16 RP0,[RP3+1]
.org 0x282A
    LD16 RP1,[0x84DF] ; main.c:2203      LD16 RP1,[c_637831]
.org 0x282E
    CMP16 RP0,RP1 ; main.c:2204      CMP16 RP0,RP1
.org 0x2830
    LDI16 RP0,0x0001 ; main.c:2205      LDI16 RP0,1
.org 0x2834
    BGE +4 ; main.c:2206      BGE +4
.org 0x2836
    LDI16 RP0,0x0000 ; main.c:2207      LDI16 RP0,0
.org 0x283A
    OR R0,R1 ; main.c:2208      OR R0,R1
.org 0x283C
    LDI16 RP0,0x0000 ; main.c:2209      LDI16 RP0,0
.org 0x2840
    BEQ +2 ; main.c:2210      BEQ +2
.org 0x2842
    INC16 RP0 ; main.c:2211      INC16 RP0
.org 0x2844
    JR +4 ; main.c:2212      JR L_176
.org 0x2846
    LDI16 RP0,0x0001 ; main.c:2214      LDI16 RP0,1
.org 0x284A
    OR R0,R1 ; main.c:2216      OR R0,R1
.org 0x284C
    BNE +42 ; main.c:2217      BNE L_173
.org 0x284E
    LDXI16 RP0,[RP3+3] ; main.c:2219      LDXI16 RP0,[RP3+3]
.org 0x2851
    LDXI16 RP1,[RP3+7] ; main.c:2220      LDXI16 RP1,[RP3+7]
.org 0x2854
    ADD16 RP0,RP1 ; main.c:2221      ADD16 RP0,RP1
.org 0x2856
    LDI16 RP1,0x0004 ; main.c:2222      LDI16 RP1,0x0004
.org 0x285A
    ADD16 RP0,RP1 ; main.c:2223      ADD16 RP0,RP1
.org 0x285C
    LD16 RP1,[0x84DD] ; main.c:2224      LD16 RP1,[c_637930]
.org 0x2860
    CMP16 RP0,RP1 ; main.c:2225      CMP16 RP0,RP1
.org 0x2862
    LDI16 RP0,0x0001 ; main.c:2226      LDI16 RP0,1
.org 0x2866
    BLE +4 ; main.c:2227      BLE +4
.org 0x2868
    LDI16 RP0,0x0000 ; main.c:2228      LDI16 RP0,0
.org 0x286C
    OR R0,R1 ; main.c:2229      OR R0,R1
.org 0x286E
    LDI16 RP0,0x0000 ; main.c:2230      LDI16 RP0,0
.org 0x2872
    BEQ +2 ; main.c:2231      BEQ +2
.org 0x2874
    INC16 RP0 ; main.c:2232      INC16 RP0
.org 0x2876
    JR +4 ; main.c:2233      JR L_174
.org 0x2878
    LDI16 RP0,0x0001 ; main.c:2235      LDI16 RP0,1
.org 0x287C
    OR R0,R1 ; main.c:2237      OR R0,R1
.org 0x287E
    BNE +31 ; main.c:2238      BNE L_171
.org 0x2880
    LDXI16 RP0,[RP3+3] ; main.c:2240      LDXI16 RP0,[RP3+3]
.org 0x2883
    LD16 RP1,[0x84E1] ; main.c:2241      LD16 RP1,[c_637931]
.org 0x2887
    CMP16 RP0,RP1 ; main.c:2242      CMP16 RP0,RP1
.org 0x2889
    LDI16 RP0,0x0001 ; main.c:2243      LDI16 RP0,1
.org 0x288D
    BGE +4 ; main.c:2244      BGE +4
.org 0x288F
    LDI16 RP0,0x0000 ; main.c:2245      LDI16 RP0,0
.org 0x2893
    OR R0,R1 ; main.c:2246      OR R0,R1
.org 0x2895
    LDI16 RP0,0x0000 ; main.c:2247      LDI16 RP0,0
.org 0x2899
    BEQ +2 ; main.c:2248      BEQ +2
.org 0x289B
    INC16 RP0 ; main.c:2249      INC16 RP0
.org 0x289D
    JR +4 ; main.c:2250      JR L_172
.org 0x289F
    LDI16 RP0,0x0001 ; main.c:2252      LDI16 RP0,1
.org 0x28A3
    OR R0,R1 ; main.c:2254      OR R0,R1
.org 0x28A5
    BEQ +7 ; main.c:2255      BEQ L_169
.org 0x28A7
    LDI16 RP0,0x0000 ; main.c:2257      LDI16 RP0,0
.org 0x28AB
    JMP 0x2B80 ; main.c:2258      JMP L_161
.org 0x28AE
    LDXI16 RP0,[RP3+1] ; main.c:2261      LDXI16 RP0,[RP3+1]
.org 0x28B1
    LDI16 RP1,0x0004 ; main.c:2262      LDI16 RP1,0x0004
.org 0x28B5
    ADD16 RP0,RP1 ; main.c:2263      ADD16 RP0,RP1
.org 0x28B7
    PUSH16 RP0 ; main.c:2264      PUSH16 RP0
.org 0x28B9
    LDXI16 RP0,[RP3+3] ; main.c:2265      LDXI16 RP0,[RP3+3]
.org 0x28BC
    LDI16 RP1,0x0004 ; main.c:2266      LDI16 RP1,0x0004
.org 0x28C0
    ADD16 RP0,RP1 ; main.c:2267      ADD16 RP0,RP1
.org 0x28C2
    PUSH16 RP0 ; main.c:2268      PUSH16 RP0
.org 0x28C4
    LDXI16 RP0,[RP3+5] ; main.c:2269      LDXI16 RP0,[RP3+5]
.org 0x28C7
    PUSH16 RP0 ; main.c:2270      PUSH16 RP0
.org 0x28C9
    LDXI16 RP0,[RP3+7] ; main.c:2271      LDXI16 RP0,[RP3+7]
.org 0x28CC
    PUSH16 RP0 ; main.c:2272      PUSH16 RP0
.org 0x28CE
    LDI16 RP0,0x0000 ; main.c:2273      LDI16 RP0,0x0000
.org 0x28D2
    LDI R1,0x00 ; main.c:2274      LDI R1,0
.org 0x28D5
    PUSH16 RP0 ; main.c:2275      PUSH16 RP0
.org 0x28D7
    CALL 0x2FE0 ; main.c:2276      CALL c_66696C6C
.org 0x28DA
    ADJSP +10 ; main.c:2277      ADJSP +10
.org 0x28DC
    LDXI16 RP0,[RP3+1] ; main.c:2278      LDXI16 RP0,[RP3+1]
.org 0x28DF
    PUSH16 RP0 ; main.c:2279      PUSH16 RP0
.org 0x28E1
    LDXI16 RP0,[RP3+3] ; main.c:2280      LDXI16 RP0,[RP3+3]
.org 0x28E4
    PUSH16 RP0 ; main.c:2281      PUSH16 RP0
.org 0x28E6
    LDXI16 RP0,[RP3+5] ; main.c:2282      LDXI16 RP0,[RP3+5]
.org 0x28E9
    PUSH16 RP0 ; main.c:2283      PUSH16 RP0
.org 0x28EB
    LDXI16 RP0,[RP3+7] ; main.c:2284      LDXI16 RP0,[RP3+7]
.org 0x28EE
    PUSH16 RP0 ; main.c:2285      PUSH16 RP0
.org 0x28F0
    LDI16 RP0,0x0000 ; main.c:2286      LDI16 RP0,0x0000
.org 0x28F4
    LDI R1,0x00 ; main.c:2287      LDI R1,0
.org 0x28F7
    PUSH16 RP0 ; main.c:2288      PUSH16 RP0
.org 0x28F9
    CALL 0x3248 ; main.c:2289      CALL c_626576656C
.org 0x28FC
    ADJSP +10 ; main.c:2290      ADJSP +10
.org 0x28FE
    LDXI R0,[RP3+0] ; main.c:2292      LDXI R0,[RP3+0]
.org 0x2901
    LDI R1,0x00 ; main.c:2293      LDI R1,0
.org 0x2904
    LD R2,[0x84B1] ; main.c:2294      LD R2,[c_616374697665]
.org 0x2908
    LDI R3,0x00 ; main.c:2295      LDI R3,0
.org 0x290B
    CMP16 RP0,RP1 ; main.c:2296      CMP16 RP0,RP1
.org 0x290D
    BNE +6 ; main.c:2297      BNE L_181
.org 0x290F
    LDI16 RP0,0x0006 ; main.c:2299      LDI16 RP0,0x0006
.org 0x2913
    JR +4 ; main.c:2300      JR L_182
.org 0x2915
    LDI16 RP0,0x0003 ; main.c:2302      LDI16 RP0,0x0003
.org 0x2919
    LDI R1,0x00 ; main.c:2304      LDI R1,0
.org 0x291C
    STXI [RP3+9],R0 ; main.c:2305      STXI [RP3+9],R0
.org 0x291F
    LDXI16 RP0,[RP3+1] ; main.c:2306      LDXI16 RP0,[RP3+1]
.org 0x2922
    LDI16 RP1,0x0004 ; main.c:2307      LDI16 RP1,0x0004
.org 0x2926
    ADD16 RP0,RP1 ; main.c:2308      ADD16 RP0,RP1
.org 0x2928
    PUSH16 RP0 ; main.c:2309      PUSH16 RP0
.org 0x292A
    LDXI16 RP0,[RP3+3] ; main.c:2310      LDXI16 RP0,[RP3+3]
.org 0x292D
    LDI16 RP1,0x0003 ; main.c:2311      LDI16 RP1,0x0003
.org 0x2931
    ADD16 RP0,RP1 ; main.c:2312      ADD16 RP0,RP1
.org 0x2933
    PUSH16 RP0 ; main.c:2313      PUSH16 RP0
.org 0x2935
    LDXI16 RP0,[RP3+5] ; main.c:2314      LDXI16 RP0,[RP3+5]
.org 0x2938
    LDI16 RP1,0x0008 ; main.c:2315      LDI16 RP1,0x0008
.org 0x293C
    SUB16 RP0,RP1 ; main.c:2316      SUB16 RP0,RP1
.org 0x293E
    PUSH16 RP0 ; main.c:2317      PUSH16 RP0
.org 0x2940
    LDI16 RP0,0x000D ; main.c:2318      LDI16 RP0,0x000D
.org 0x2944
    PUSH16 RP0 ; main.c:2319      PUSH16 RP0
.org 0x2946
    LDXI R0,[RP3+9] ; main.c:2320      LDXI R0,[RP3+9]
.org 0x2949
    LDI R1,0x00 ; main.c:2321      LDI R1,0
.org 0x294C
    LDI R1,0x00 ; main.c:2322      LDI R1,0
.org 0x294F
    PUSH16 RP0 ; main.c:2323      PUSH16 RP0
.org 0x2951
    CALL 0x2FE0 ; main.c:2324      CALL c_66696C6C
.org 0x2954
    ADJSP +10 ; main.c:2325      ADJSP +10
.org 0x2956
    LDXI16 RP0,[RP3+1] ; main.c:2326      LDXI16 RP0,[RP3+1]
.org 0x2959
    LDI16 RP1,0x0008 ; main.c:2327      LDI16 RP1,0x0008
.org 0x295D
    ADD16 RP0,RP1 ; main.c:2328      ADD16 RP0,RP1
.org 0x295F
    PUSH16 RP0 ; main.c:2329      PUSH16 RP0
.org 0x2961
    LDXI16 RP0,[RP3+3] ; main.c:2330      LDXI16 RP0,[RP3+3]
.org 0x2964
    LDI16 RP1,0x0006 ; main.c:2331      LDI16 RP1,0x0006
.org 0x2968
    ADD16 RP0,RP1 ; main.c:2332      ADD16 RP0,RP1
.org 0x296A
    PUSH16 RP0 ; main.c:2333      PUSH16 RP0
.org 0x296C
    LDI16 RP0,0x8410 ; main.c:2334      LDI16 RP0,c_77696E
.org 0x2970
    LDXI R2,[RP3+0] ; main.c:2335      LDXI R2,[RP3+0]
.org 0x2973
    LDI R3,0x00 ; main.c:2336      LDI R3,0
.org 0x2976
    PUSH16 RP0 ; main.c:2337      PUSH16 RP0
.org 0x2978
    MOV16 RP0,RP1 ; main.c:2338      MOV16 RP0,RP1
.org 0x297A
    LDI16 RP1,0x0013 ; main.c:2339      LDI16 RP1,19
.org 0x297E
    CALL 0x2ED7 ; main.c:2340      CALL __mul
.org 0x2981
    MOV16 RP1,RP0 ; main.c:2341      MOV16 RP1,RP0
.org 0x2983
    POP16 RP0 ; main.c:2342      POP16 RP0
.org 0x2985
    ADD16 RP0,RP1 ; main.c:2343      ADD16 RP0,RP1
.org 0x2987
    LDI16 RP1,0x0010 ; main.c:2344      LDI16 RP1,16
.org 0x298B
    ADD16 RP0,RP1 ; main.c:2345      ADD16 RP0,RP1
.org 0x298D
    LDX R0,[RP0] ; main.c:2346      LDX R0,[RP0]
.org 0x298F
    LDI R1,0x00 ; main.c:2347      LDI R1,0
.org 0x2992
    LDI R1,0x00 ; main.c:2348      LDI R1,0
.org 0x2995
    PUSH16 RP0 ; main.c:2349      PUSH16 RP0
.org 0x2997
    CALL 0x267A ; main.c:2350      CALL fn_title_for_82
.org 0x299A
    ADJSP +2 ; main.c:2351      ADJSP +2
.org 0x299C
    PUSH16 RP0 ; main.c:2352      PUSH16 RP0
.org 0x299E
    LDI16 RP0,0x0001 ; main.c:2353      LDI16 RP0,0x0001
.org 0x29A2
    LDI R1,0x00 ; main.c:2354      LDI R1,0
.org 0x29A5
    PUSH16 RP0 ; main.c:2355      PUSH16 RP0
.org 0x29A7
    LDXI R0,[RP3+9] ; main.c:2356      LDXI R0,[RP3+9]
.org 0x29AA
    LDI R1,0x00 ; main.c:2357      LDI R1,0
.org 0x29AD
    LDI R1,0x00 ; main.c:2358      LDI R1,0
.org 0x29B0
    PUSH16 RP0 ; main.c:2359      PUSH16 RP0
.org 0x29B2
    CALL 0x337C ; main.c:2360      CALL c_6C6162656C
.org 0x29B5
    ADJSP +10 ; main.c:2361      ADJSP +10
.org 0x29B7
    LDXI16 RP0,[RP3+1] ; main.c:2363      LDXI16 RP0,[RP3+1]
.org 0x29BA
    LDXI16 RP1,[RP3+5] ; main.c:2364      LDXI16 RP1,[RP3+5]
.org 0x29BD
    ADD16 RP0,RP1 ; main.c:2365      ADD16 RP0,RP1
.org 0x29BF
    LDI16 RP1,0x002A ; main.c:2366      LDI16 RP1,0x002A
.org 0x29C3
    SUB16 RP0,RP1 ; main.c:2367      SUB16 RP0,RP1
.org 0x29C5
    PUSH16 RP0 ; main.c:2368      PUSH16 RP0
.org 0x29C7
    LDXI16 RP0,[RP3+3] ; main.c:2369      LDXI16 RP0,[RP3+3]
.org 0x29CA
    LDI16 RP1,0x0004 ; main.c:2370      LDI16 RP1,0x0004
.org 0x29CE
    ADD16 RP0,RP1 ; main.c:2371      ADD16 RP0,RP1
.org 0x29D0
    PUSH16 RP0 ; main.c:2372      PUSH16 RP0
.org 0x29D2
    LDI16 RP0,0x000C ; main.c:2373      LDI16 RP0,0x000C
.org 0x29D6
    PUSH16 RP0 ; main.c:2374      PUSH16 RP0
.org 0x29D8
    LDI16 RP0,0x000B ; main.c:2375      LDI16 RP0,0x000B
.org 0x29DC
    PUSH16 RP0 ; main.c:2376      PUSH16 RP0
.org 0x29DE
    LDI16 RP0,0x0000 ; main.c:2377      LDI16 RP0,0x0000
.org 0x29E2
    LDI R1,0x00 ; main.c:2378      LDI R1,0
.org 0x29E5
    PUSH16 RP0 ; main.c:2379      PUSH16 RP0
.org 0x29E7
    CALL 0x3248 ; main.c:2380      CALL c_626576656C
.org 0x29EA
    ADJSP +10 ; main.c:2381      ADJSP +10
.org 0x29EC
    LDXI16 RP0,[RP3+1] ; main.c:2382      LDXI16 RP0,[RP3+1]
.org 0x29EF
    LDXI16 RP1,[RP3+5] ; main.c:2383      LDXI16 RP1,[RP3+5]
.org 0x29F2
    ADD16 RP0,RP1 ; main.c:2384      ADD16 RP0,RP1
.org 0x29F4
    LDI16 RP1,0x0028 ; main.c:2385      LDI16 RP1,0x0028
.org 0x29F8
    SUB16 RP0,RP1 ; main.c:2386      SUB16 RP0,RP1
.org 0x29FA
    PUSH16 RP0 ; main.c:2387      PUSH16 RP0
.org 0x29FC
    LDXI16 RP0,[RP3+3] ; main.c:2388      LDXI16 RP0,[RP3+3]
.org 0x29FF
    LDI16 RP1,0x0006 ; main.c:2389      LDI16 RP1,0x0006
.org 0x2A03
    ADD16 RP0,RP1 ; main.c:2390      ADD16 RP0,RP1
.org 0x2A05
    PUSH16 RP0 ; main.c:2391      PUSH16 RP0
.org 0x2A07
    LDI16 RP0,0x2F15 ; main.c:2392      LDI16 RP0,str_4
.org 0x2A0B
    PUSH16 RP0 ; main.c:2393      PUSH16 RP0
.org 0x2A0D
    LDI16 RP0,0x000A ; main.c:2394      LDI16 RP0,0x000A
.org 0x2A11
    LDI R1,0x00 ; main.c:2395      LDI R1,0
.org 0x2A14
    PUSH16 RP0 ; main.c:2396      PUSH16 RP0
.org 0x2A16
    LDI16 RP0,0x0002 ; main.c:2397      LDI16 RP0,0x0002
.org 0x2A1A
    LDI R1,0x00 ; main.c:2398      LDI R1,0
.org 0x2A1D
    PUSH16 RP0 ; main.c:2399      PUSH16 RP0
.org 0x2A1F
    CALL 0x337C ; main.c:2400      CALL c_6C6162656C
.org 0x2A22
    ADJSP +10 ; main.c:2401      ADJSP +10
.org 0x2A24
    LDXI16 RP0,[RP3+1] ; main.c:2403      LDXI16 RP0,[RP3+1]
.org 0x2A27
    LDXI16 RP1,[RP3+5] ; main.c:2404      LDXI16 RP1,[RP3+5]
.org 0x2A2A
    ADD16 RP0,RP1 ; main.c:2405      ADD16 RP0,RP1
.org 0x2A2C
    LDI16 RP1,0x001C ; main.c:2406      LDI16 RP1,0x001C
.org 0x2A30
    SUB16 RP0,RP1 ; main.c:2407      SUB16 RP0,RP1
.org 0x2A32
    PUSH16 RP0 ; main.c:2408      PUSH16 RP0
.org 0x2A34
    LDXI16 RP0,[RP3+3] ; main.c:2409      LDXI16 RP0,[RP3+3]
.org 0x2A37
    LDI16 RP1,0x0004 ; main.c:2410      LDI16 RP1,0x0004
.org 0x2A3B
    ADD16 RP0,RP1 ; main.c:2411      ADD16 RP0,RP1
.org 0x2A3D
    PUSH16 RP0 ; main.c:2412      PUSH16 RP0
.org 0x2A3F
    LDI16 RP0,0x000C ; main.c:2413      LDI16 RP0,0x000C
.org 0x2A43
    PUSH16 RP0 ; main.c:2414      PUSH16 RP0
.org 0x2A45
    LDI16 RP0,0x000B ; main.c:2415      LDI16 RP0,0x000B
.org 0x2A49
    PUSH16 RP0 ; main.c:2416      PUSH16 RP0
.org 0x2A4B
    LDI16 RP0,0x0000 ; main.c:2417      LDI16 RP0,0x0000
.org 0x2A4F
    LDI R1,0x00 ; main.c:2418      LDI R1,0
.org 0x2A52
    PUSH16 RP0 ; main.c:2419      PUSH16 RP0
.org 0x2A54
    CALL 0x3248 ; main.c:2420      CALL c_626576656C
.org 0x2A57
    ADJSP +10 ; main.c:2421      ADJSP +10
.org 0x2A59
    LDXI16 RP0,[RP3+1] ; main.c:2422      LDXI16 RP0,[RP3+1]
.org 0x2A5C
    LDXI16 RP1,[RP3+5] ; main.c:2423      LDXI16 RP1,[RP3+5]
.org 0x2A5F
    ADD16 RP0,RP1 ; main.c:2424      ADD16 RP0,RP1
.org 0x2A61
    LDI16 RP1,0x001A ; main.c:2425      LDI16 RP1,0x001A
.org 0x2A65
    SUB16 RP0,RP1 ; main.c:2426      SUB16 RP0,RP1
.org 0x2A67
    PUSH16 RP0 ; main.c:2427      PUSH16 RP0
.org 0x2A69
    LDXI16 RP0,[RP3+3] ; main.c:2428      LDXI16 RP0,[RP3+3]
.org 0x2A6C
    LDI16 RP1,0x0006 ; main.c:2429      LDI16 RP1,0x0006
.org 0x2A70
    ADD16 RP0,RP1 ; main.c:2430      ADD16 RP0,RP1
.org 0x2A72
    PUSH16 RP0 ; main.c:2431      PUSH16 RP0
.org 0x2A74
    LDI16 RP0,0x2F17 ; main.c:2432      LDI16 RP0,str_5
.org 0x2A78
    PUSH16 RP0 ; main.c:2433      PUSH16 RP0
.org 0x2A7A
    LDI16 RP0,0x000A ; main.c:2434      LDI16 RP0,0x000A
.org 0x2A7E
    LDI R1,0x00 ; main.c:2435      LDI R1,0
.org 0x2A81
    PUSH16 RP0 ; main.c:2436      PUSH16 RP0
.org 0x2A83
    LDI16 RP0,0x0002 ; main.c:2437      LDI16 RP0,0x0002
.org 0x2A87
    LDI R1,0x00 ; main.c:2438      LDI R1,0
.org 0x2A8A
    PUSH16 RP0 ; main.c:2439      PUSH16 RP0
.org 0x2A8C
    CALL 0x337C ; main.c:2440      CALL c_6C6162656C
.org 0x2A8F
    ADJSP +10 ; main.c:2441      ADJSP +10
.org 0x2A91
    LDXI16 RP0,[RP3+1] ; main.c:2443      LDXI16 RP0,[RP3+1]
.org 0x2A94
    LDXI16 RP1,[RP3+5] ; main.c:2444      LDXI16 RP1,[RP3+5]
.org 0x2A97
    ADD16 RP0,RP1 ; main.c:2445      ADD16 RP0,RP1
.org 0x2A99
    LDI16 RP1,0x000E ; main.c:2446      LDI16 RP1,0x000E
.org 0x2A9D
    SUB16 RP0,RP1 ; main.c:2447      SUB16 RP0,RP1
.org 0x2A9F
    PUSH16 RP0 ; main.c:2448      PUSH16 RP0
.org 0x2AA1
    LDXI16 RP0,[RP3+3] ; main.c:2449      LDXI16 RP0,[RP3+3]
.org 0x2AA4
    LDI16 RP1,0x0004 ; main.c:2450      LDI16 RP1,0x0004
.org 0x2AA8
    ADD16 RP0,RP1 ; main.c:2451      ADD16 RP0,RP1
.org 0x2AAA
    PUSH16 RP0 ; main.c:2452      PUSH16 RP0
.org 0x2AAC
    LDI16 RP0,0x000A ; main.c:2453      LDI16 RP0,0x000A
.org 0x2AB0
    PUSH16 RP0 ; main.c:2454      PUSH16 RP0
.org 0x2AB2
    LDI16 RP0,0x000B ; main.c:2455      LDI16 RP0,0x000B
.org 0x2AB6
    PUSH16 RP0 ; main.c:2456      PUSH16 RP0
.org 0x2AB8
    LDI16 RP0,0x0000 ; main.c:2457      LDI16 RP0,0x0000
.org 0x2ABC
    LDI R1,0x00 ; main.c:2458      LDI R1,0
.org 0x2ABF
    PUSH16 RP0 ; main.c:2459      PUSH16 RP0
.org 0x2AC1
    CALL 0x3248 ; main.c:2460      CALL c_626576656C
.org 0x2AC4
    ADJSP +10 ; main.c:2461      ADJSP +10
.org 0x2AC6
    LDXI16 RP0,[RP3+1] ; main.c:2462      LDXI16 RP0,[RP3+1]
.org 0x2AC9
    LDXI16 RP1,[RP3+5] ; main.c:2463      LDXI16 RP1,[RP3+5]
.org 0x2ACC
    ADD16 RP0,RP1 ; main.c:2464      ADD16 RP0,RP1
.org 0x2ACE
    LDI16 RP1,0x000C ; main.c:2465      LDI16 RP1,0x000C
.org 0x2AD2
    SUB16 RP0,RP1 ; main.c:2466      SUB16 RP0,RP1
.org 0x2AD4
    PUSH16 RP0 ; main.c:2467      PUSH16 RP0
.org 0x2AD6
    LDXI16 RP0,[RP3+3] ; main.c:2468      LDXI16 RP0,[RP3+3]
.org 0x2AD9
    LDI16 RP1,0x0006 ; main.c:2469      LDI16 RP1,0x0006
.org 0x2ADD
    ADD16 RP0,RP1 ; main.c:2470      ADD16 RP0,RP1
.org 0x2ADF
    PUSH16 RP0 ; main.c:2471      PUSH16 RP0
.org 0x2AE1
    LDI16 RP0,0x2F19 ; main.c:2472      LDI16 RP0,str_6
.org 0x2AE5
    PUSH16 RP0 ; main.c:2473      PUSH16 RP0
.org 0x2AE7
    LDI16 RP0,0x000A ; main.c:2474      LDI16 RP0,0x000A
.org 0x2AEB
    LDI R1,0x00 ; main.c:2475      LDI R1,0
.org 0x2AEE
    PUSH16 RP0 ; main.c:2476      PUSH16 RP0
.org 0x2AF0
    LDI16 RP0,0x0002 ; main.c:2477      LDI16 RP0,0x0002
.org 0x2AF4
    LDI R1,0x00 ; main.c:2478      LDI R1,0
.org 0x2AF7
    PUSH16 RP0 ; main.c:2479      PUSH16 RP0
.org 0x2AF9
    CALL 0x337C ; main.c:2480      CALL c_6C6162656C
.org 0x2AFC
    ADJSP +10 ; main.c:2481      ADJSP +10
.org 0x2AFE
    LDI16 RP0,0x8410 ; main.c:2483      LDI16 RP0,c_77696E
.org 0x2B02
    LDXI R2,[RP3+0] ; main.c:2484      LDXI R2,[RP3+0]
.org 0x2B05
    LDI R3,0x00 ; main.c:2485      LDI R3,0
.org 0x2B08
    PUSH16 RP0 ; main.c:2486      PUSH16 RP0
.org 0x2B0A
    MOV16 RP0,RP1 ; main.c:2487      MOV16 RP0,RP1
.org 0x2B0C
    LDI16 RP1,0x0013 ; main.c:2488      LDI16 RP1,19
.org 0x2B10
    CALL 0x2ED7 ; main.c:2489      CALL __mul
.org 0x2B13
    MOV16 RP1,RP0 ; main.c:2490      MOV16 RP1,RP0
.org 0x2B15
    POP16 RP0 ; main.c:2491      POP16 RP0
.org 0x2B17
    ADD16 RP0,RP1 ; main.c:2492      ADD16 RP0,RP1
.org 0x2B19
    LDI16 RP1,0x0010 ; main.c:2493      LDI16 RP1,16
.org 0x2B1D
    ADD16 RP0,RP1 ; main.c:2494      ADD16 RP0,RP1
.org 0x2B1F
    LDX R0,[RP0] ; main.c:2495      LDX R0,[RP0]
.org 0x2B21
    LDI R1,0x00 ; main.c:2496      LDI R1,0
.org 0x2B24
    LDI R1,0x00 ; main.c:2497      LDI R1,0
.org 0x2B27
    PUSH16 RP0 ; main.c:2498      PUSH16 RP0
.org 0x2B29
    LDXI16 RP0,[RP3+1] ; main.c:2499      LDXI16 RP0,[RP3+1]
.org 0x2B2C
    PUSH16 RP0 ; main.c:2500      PUSH16 RP0
.org 0x2B2E
    LDXI16 RP0,[RP3+3] ; main.c:2501      LDXI16 RP0,[RP3+3]
.org 0x2B31
    PUSH16 RP0 ; main.c:2502      PUSH16 RP0
.org 0x2B33
    LDXI16 RP0,[RP3+5] ; main.c:2503      LDXI16 RP0,[RP3+5]
.org 0x2B36
    PUSH16 RP0 ; main.c:2504      PUSH16 RP0
.org 0x2B38
    LDXI16 RP0,[RP3+7] ; main.c:2505      LDXI16 RP0,[RP3+7]
.org 0x2B3B
    PUSH16 RP0 ; main.c:2506      PUSH16 RP0
.org 0x2B3D
    CALL 0x3C99 ; main.c:2507      CALL c_7061696E745F636F6E74656E74
.org 0x2B40
    ADJSP +10 ; main.c:2508      ADJSP +10
.org 0x2B42
    LDXI16 RP0,[RP3+1] ; main.c:2509      LDXI16 RP0,[RP3+1]
.org 0x2B45
    LDXI16 RP1,[RP3+5] ; main.c:2510      LDXI16 RP1,[RP3+5]
.org 0x2B48
    ADD16 RP0,RP1 ; main.c:2511      ADD16 RP0,RP1
.org 0x2B4A
    LDI16 RP1,0x0008 ; main.c:2512      LDI16 RP1,0x0008
.org 0x2B4E
    SUB16 RP0,RP1 ; main.c:2513      SUB16 RP0,RP1
.org 0x2B50
    PUSH16 RP0 ; main.c:2514      PUSH16 RP0
.org 0x2B52
    LDXI16 RP0,[RP3+3] ; main.c:2515      LDXI16 RP0,[RP3+3]
.org 0x2B55
    LDXI16 RP1,[RP3+7] ; main.c:2516      LDXI16 RP1,[RP3+7]
.org 0x2B58
    ADD16 RP0,RP1 ; main.c:2517      ADD16 RP0,RP1
.org 0x2B5A
    LDI16 RP1,0x0004 ; main.c:2518      LDI16 RP1,0x0004
.org 0x2B5E
    SUB16 RP0,RP1 ; main.c:2519      SUB16 RP0,RP1
.org 0x2B60
    PUSH16 RP0 ; main.c:2520      PUSH16 RP0
.org 0x2B62
    LDI16 RP0,0x0004 ; main.c:2521      LDI16 RP0,0x0004
.org 0x2B66
    PUSH16 RP0 ; main.c:2522      PUSH16 RP0
.org 0x2B68
    LDI16 RP0,0x0002 ; main.c:2523      LDI16 RP0,0x0002
.org 0x2B6C
    PUSH16 RP0 ; main.c:2524      PUSH16 RP0
.org 0x2B6E
    LDI16 RP0,0x0003 ; main.c:2525      LDI16 RP0,0x0003
.org 0x2B72
    LDI R1,0x00 ; main.c:2526      LDI R1,0
.org 0x2B75
    PUSH16 RP0 ; main.c:2527      PUSH16 RP0
.org 0x2B77
    CALL 0x2FE0 ; main.c:2528      CALL c_66696C6C
.org 0x2B7A
    ADJSP +10 ; main.c:2529      ADJSP +10
.org 0x2B7C
    LDI16 RP0,0x0000 ; main.c:2531      LDI16 RP0,0
.org 0x2B80
    LDI16 RP1,0x0010 ; main.c:2533      LDI16 RP1,16
.org 0x2B84
    ADD16 RP3,RP1 ; main.c:2534      ADD16 RP3,RP1
.org 0x2B86
    RET ; main.c:2535      RET
.org 0x2B87
    LDI16 RP1,0x0008 ; main.c:2539      LDI16 RP1,8
.org 0x2B8B
    SUB16 RP3,RP1 ; main.c:2540      SUB16 RP3,RP1
.org 0x2B8D
    LDI16 RP1,0xA000 ; main.c:2541      LDI16 RP1,0xA000
.org 0x2B91
    CMP16 RP3,RP1 ; main.c:2542      CMP16 RP3,RP1
.org 0x2B93
    BHS +3 ; main.c:2543      BHS +3
.org 0x2B95
    JMP 0x2ED4 ; main.c:2544      JMP __frame_fault
.org 0x2B98
    LDI16 RP0,0x00FF ; main.c:2548      LDI16 RP0,0x00FF
.org 0x2B9C
    LDI R1,0x00 ; main.c:2549      LDI R1,0
.org 0x2B9F
    ST [0x84B1],R0 ; main.c:2550      ST [c_616374697665+0],R0
.org 0x2BA3
    LD R0,[0x84B0] ; main.c:2551      LD R0,[c_636F756E74]
.org 0x2BA7
    LDI R1,0x00 ; main.c:2552      LDI R1,0
.org 0x2BAA
    DEC16 RP0 ; main.c:2553      DEC16 RP0
.org 0x2BAC
    STXI16 [RP3+0],RP0 ; main.c:2554      STXI16 [RP3+0],RP0
.org 0x2BAF
    LDXI16 RP0,[RP3+0] ; main.c:2556      LDXI16 RP0,[RP3+0]
.org 0x2BB2
    LDI16 RP1,0x0000 ; main.c:2557      LDI16 RP1,0x0000
.org 0x2BB6
    CMP16 RP0,RP1 ; main.c:2558      CMP16 RP0,RP1
.org 0x2BB8
    BLT +103 ; main.c:2559      BLT L_190
.org 0x2BBA
    LDI16 RP0,0x8410 ; main.c:2561      LDI16 RP0,c_77696E
.org 0x2BBE
    PUSH16 RP0 ; main.c:2562      PUSH16 RP0
.org 0x2BC0
    LDI16 RP0,0x84A8 ; main.c:2563      LDI16 RP0,c_6F72646572
.org 0x2BC4
    LDXI16 RP1,[RP3+0] ; main.c:2564      LDXI16 RP1,[RP3+0]
.org 0x2BC7
    ADD16 RP0,RP1 ; main.c:2565      ADD16 RP0,RP1
.org 0x2BC9
    LDX R0,[RP0] ; main.c:2566      LDX R0,[RP0]
.org 0x2BCB
    LDI R1,0x00 ; main.c:2567      LDI R1,0
.org 0x2BCE
    MOV16 RP1,RP0 ; main.c:2568      MOV16 RP1,RP0
.org 0x2BD0
    POP16 RP0 ; main.c:2569      POP16 RP0
.org 0x2BD2
    PUSH16 RP0 ; main.c:2570      PUSH16 RP0
.org 0x2BD4
    MOV16 RP0,RP1 ; main.c:2571      MOV16 RP0,RP1
.org 0x2BD6
    LDI16 RP1,0x0013 ; main.c:2572      LDI16 RP1,19
.org 0x2BDA
    CALL 0x2ED7 ; main.c:2573      CALL __mul
.org 0x2BDD
    MOV16 RP1,RP0 ; main.c:2574      MOV16 RP1,RP0
.org 0x2BDF
    POP16 RP0 ; main.c:2575      POP16 RP0
.org 0x2BE1
    ADD16 RP0,RP1 ; main.c:2576      ADD16 RP0,RP1
.org 0x2BE3
    LDI16 RP1,0x0011 ; main.c:2577      LDI16 RP1,17
.org 0x2BE7
    ADD16 RP0,RP1 ; main.c:2578      ADD16 RP0,RP1
.org 0x2BE9
    LDX R0,[RP0] ; main.c:2579      LDX R0,[RP0]
.org 0x2BEB
    LDI R1,0x00 ; main.c:2580      LDI R1,0
.org 0x2BEE
    OR R0,R1 ; main.c:2581      OR R0,R1
.org 0x2BF0
    LDI16 RP0,0x0000 ; main.c:2582      LDI16 RP0,0
.org 0x2BF4
    BNE +2 ; main.c:2583      BNE +2
.org 0x2BF6
    INC16 RP0 ; main.c:2584      INC16 RP0
.org 0x2BF8
    OR R0,R1 ; main.c:2585      OR R0,R1
.org 0x2BFA
    BEQ +23 ; main.c:2586      BEQ L_191
.org 0x2BFC
    LDI16 RP0,0x84A8 ; main.c:2588      LDI16 RP0,c_6F72646572
.org 0x2C00
    LDXI16 RP1,[RP3+0] ; main.c:2589      LDXI16 RP1,[RP3+0]
.org 0x2C03
    ADD16 RP0,RP1 ; main.c:2590      ADD16 RP0,RP1
.org 0x2C05
    LDX R0,[RP0] ; main.c:2591      LDX R0,[RP0]
.org 0x2C07
    LDI R1,0x00 ; main.c:2592      LDI R1,0
.org 0x2C0A
    LDI R1,0x00 ; main.c:2593      LDI R1,0
.org 0x2C0D
    ST [0x84B1],R0 ; main.c:2594      ST [c_616374697665+0],R0
.org 0x2C11
    JR +14 ; main.c:2595      JR L_190
.org 0x2C13
    LDXI16 RP0,[RP3+0] ; main.c:2599      LDXI16 RP0,[RP3+0]
.org 0x2C16
    MOV16 RP2,RP0 ; main.c:2600      MOV16 RP2,RP0
.org 0x2C18
    DEC16 RP0 ; main.c:2601      DEC16 RP0
.org 0x2C1A
    STXI16 [RP3+0],RP0 ; main.c:2602      STXI16 [RP3+0],RP0
.org 0x2C1D
    MOV16 RP0,RP2 ; main.c:2603      MOV16 RP0,RP2
.org 0x2C1F
    JR -114 ; main.c:2604      JR L_188
.org 0x2C21
    LDI16 RP0,0x0000 ; main.c:2607      LDI16 RP0,0x0000
.org 0x2C25
    LDI R1,0x00 ; main.c:2608      LDI R1,0
.org 0x2C28
    ST [0x84B9],R0 ; main.c:2609      ST [c_65646974696E67+0],R0
.org 0x2C2C
    LDI R1,0x00 ; main.c:2610      LDI R1,0
.org 0x2C2F
    ST [0x84B4],R0 ; main.c:2611      ST [c_666F637573+0],R0
.org 0x2C33
    LDI16 RP0,0x0000 ; main.c:2613      LDI16 RP0,0
.org 0x2C37
    LDI16 RP1,0x0008 ; main.c:2615      LDI16 RP1,8
.org 0x2C3B
    ADD16 RP3,RP1 ; main.c:2616      ADD16 RP3,RP1
.org 0x2C3D
    RET ; main.c:2617      RET
.org 0x2C3E
    LDI16 RP1,0x000A ; main.c:2621      LDI16 RP1,10
.org 0x2C42
    SUB16 RP3,RP1 ; main.c:2622      SUB16 RP3,RP1
.org 0x2C44
    LDI16 RP1,0xA000 ; main.c:2623      LDI16 RP1,0xA000
.org 0x2C48
    CMP16 RP3,RP1 ; main.c:2624      CMP16 RP3,RP1
.org 0x2C4A
    BHS +3 ; main.c:2625      BHS +3
.org 0x2C4C
    JMP 0x2ED4 ; main.c:2626      JMP __frame_fault
.org 0x2C4F
    LDI16 RP0,0x0052 ; main.c:2633      LDI16 RP0,0x0052
.org 0x2C53
    ST16 [0x84BD],RP0 ; main.c:2634      ST16 [c_7078+0],RP0
.org 0x2C57
    LDI16 RP0,0x00B6 ; main.c:2635      LDI16 RP0,0x00B6
.org 0x2C5B
    ST16 [0x84BF],RP0 ; main.c:2636      ST16 [c_7079+0],RP0
.org 0x2C5F
    LDI16 RP0,0x0001 ; main.c:2637      LDI16 RP0,0x0001
.org 0x2C63
    LDI R1,0x00 ; main.c:2638      LDI R1,0
.org 0x2C66
    ST [0x84B6],R0 ; main.c:2639      ST [c_736F756E64+0],R0
.org 0x2C6A
    LDI16 RP0,0x000C ; main.c:2640      LDI16 RP0,0x000C
.org 0x2C6E
    LDI R1,0x00 ; main.c:2641      LDI R1,0
.org 0x2C71
    ST [0x84B7],R0 ; main.c:2642      ST [c_766F6C756D65+0],R0
.org 0x2C75
    LDI16 RP0,0x84C9 ; main.c:2643      LDI16 RP0,c_6E616D65
.org 0x2C79
    PUSH16 RP0 ; main.c:2644      PUSH16 RP0
.org 0x2C7B
    LDI16 RP0,0x0041 ; main.c:2645      LDI16 RP0,0x0041
.org 0x2C7F
    LDI R1,0x00 ; main.c:2646      LDI R1,0
.org 0x2C82
    POP16 RP1 ; main.c:2647      POP16 RP1
.org 0x2C84
    STX [RP1],R0 ; main.c:2648      STX [RP1],R0
.org 0x2C86
    LDI16 RP0,0x84C9 ; main.c:2649      LDI16 RP0,c_6E616D65
.org 0x2C8A
    INC16 RP0 ; main.c:2650      INC16 RP0
.org 0x2C8C
    PUSH16 RP0 ; main.c:2651      PUSH16 RP0
.org 0x2C8E
    LDI16 RP0,0x0048 ; main.c:2652      LDI16 RP0,0x0048
.org 0x2C92
    LDI R1,0x00 ; main.c:2653      LDI R1,0
.org 0x2C95
    POP16 RP1 ; main.c:2654      POP16 RP1
.org 0x2C97
    STX [RP1],R0 ; main.c:2655      STX [RP1],R0
.org 0x2C99
    LDI16 RP0,0x84C9 ; main.c:2656      LDI16 RP0,c_6E616D65
.org 0x2C9D
    INC16 RP0 ; main.c:2657      INC16 RP0
.org 0x2C9F
    INC16 RP0 ; main.c:2658      INC16 RP0
.org 0x2CA1
    PUSH16 RP0 ; main.c:2659      PUSH16 RP0
.org 0x2CA3
    LDI16 RP0,0x004E ; main.c:2660      LDI16 RP0,0x004E
.org 0x2CA7
    LDI R1,0x00 ; main.c:2661      LDI R1,0
.org 0x2CAA
    POP16 RP1 ; main.c:2662      POP16 RP1
.org 0x2CAC
    STX [RP1],R0 ; main.c:2663      STX [RP1],R0
.org 0x2CAE
    LDI16 RP0,0x84C9 ; main.c:2664      LDI16 RP0,c_6E616D65
.org 0x2CB2
    LDI16 RP1,0x0003 ; main.c:2665      LDI16 RP1,0x0003
.org 0x2CB6
    ADD16 RP0,RP1 ; main.c:2666      ADD16 RP0,RP1
.org 0x2CB8
    PUSH16 RP0 ; main.c:2667      PUSH16 RP0
.org 0x2CBA
    LDI16 RP0,0x002D ; main.c:2668      LDI16 RP0,0x002D
.org 0x2CBE
    LDI R1,0x00 ; main.c:2669      LDI R1,0
.org 0x2CC1
    POP16 RP1 ; main.c:2670      POP16 RP1
.org 0x2CC3
    STX [RP1],R0 ; main.c:2671      STX [RP1],R0
.org 0x2CC5
    LDI16 RP0,0x84C9 ; main.c:2672      LDI16 RP0,c_6E616D65
.org 0x2CC9
    LDI16 RP1,0x0004 ; main.c:2673      LDI16 RP1,0x0004
.org 0x2CCD
    ADD16 RP0,RP1 ; main.c:2674      ADD16 RP0,RP1
.org 0x2CCF
    PUSH16 RP0 ; main.c:2675      PUSH16 RP0
.org 0x2CD1
    LDI16 RP0,0x0038 ; main.c:2676      LDI16 RP0,0x0038
.org 0x2CD5
    LDI R1,0x00 ; main.c:2677      LDI R1,0
.org 0x2CD8
    POP16 RP1 ; main.c:2678      POP16 RP1
.org 0x2CDA
    STX [RP1],R0 ; main.c:2679      STX [RP1],R0
.org 0x2CDC
    LDI16 RP0,0x84C9 ; main.c:2680      LDI16 RP0,c_6E616D65
.org 0x2CE0
    LDI16 RP1,0x0005 ; main.c:2681      LDI16 RP1,0x0005
.org 0x2CE4
    ADD16 RP0,RP1 ; main.c:2682      ADD16 RP0,RP1
.org 0x2CE6
    PUSH16 RP0 ; main.c:2683      PUSH16 RP0
.org 0x2CE8
    LDI16 RP0,0x0000 ; main.c:2684      LDI16 RP0,0x0000
.org 0x2CEC
    LDI R1,0x00 ; main.c:2685      LDI R1,0
.org 0x2CEF
    POP16 RP1 ; main.c:2686      POP16 RP1
.org 0x2CF1
    STX [RP1],R0 ; main.c:2687      STX [RP1],R0
.org 0x2CF3
    LDI16 RP0,0x00FF ; main.c:2688      LDI16 RP0,0x00FF
.org 0x2CF7
    LDI R1,0x00 ; main.c:2689      LDI R1,0
.org 0x2CFA
    ST [0x84B1],R0 ; main.c:2690      ST [c_616374697665+0],R0
.org 0x2CFE
    CALL 0x39E3 ; main.c:2692      CALL c_696E69745F766964656F
.org 0x2D01
    LDI16 RP0,0x0001 ; main.c:2693      LDI16 RP0,0x0001
.org 0x2D05
    LDI R1,0x00 ; main.c:2694      LDI R1,0
.org 0x2D08
    PUSH16 RP0 ; main.c:2695      PUSH16 RP0
.org 0x2D0A
    CALL 0x1A2C ; main.c:2696      CALL c_6F70656E5F77696E646F77
.org 0x2D0D
    ADJSP +2 ; main.c:2697      ADJSP +2
.org 0x2D0F
    LDI16 RP0,0x0002 ; main.c:2698      LDI16 RP0,0x0002
.org 0x2D13
    LDI R1,0x00 ; main.c:2699      LDI R1,0
.org 0x2D16
    PUSH16 RP0 ; main.c:2700      PUSH16 RP0
.org 0x2D18
    CALL 0x1A2C ; main.c:2701      CALL c_6F70656E5F77696E646F77
.org 0x2D1B
    ADJSP +2 ; main.c:2702      ADJSP +2
.org 0x2D1D
    CALL 0x159C ; main.c:2703      CALL c_726564726177
.org 0x2D20
    LDI16 RP0,0x0007 ; main.c:2704      LDI16 RP0,0x0007
.org 0x2D24
    PUSH16 RP0 ; main.c:2705      PUSH16 RP0
.org 0x2D26
    CALL 0x3D6A ; main.c:2706      CALL c_61686E385F766964656F5F6D6F6465
.org 0x2D29
    ADJSP +2 ; main.c:2707      ADJSP +2
.org 0x2D2B
    LDI16 RP0,0x0001 ; main.c:2708      LDI16 RP0,0x0001
.org 0x2D2F
    LDI R1,0x00 ; main.c:2709      LDI R1,0
.org 0x2D32
    ST [0x84BC],R0 ; main.c:2710      ST [c_7265616479+0],R0
.org 0x2D36
    LDI16 RP0,0x0000 ; main.c:2711      LDI16 RP0,0x0000
.org 0x2D3A
    STXI16 [RP3+4],RP0 ; main.c:2712      STXI16 [RP3+4],RP0
.org 0x2D3D
    LDI16 RP0,0x0000 ; main.c:2713      LDI16 RP0,0x0000
.org 0x2D41
    STXI16 [RP3+6],RP0 ; main.c:2714      STXI16 [RP3+6],RP0
.org 0x2D44
    LD R0,[0x84BB] ; main.c:2717      LD R0,[c_71756974]
.org 0x2D48
    LDI R1,0x00 ; main.c:2718      LDI R1,0
.org 0x2D4B
    OR R0,R1 ; main.c:2719      OR R0,R1
.org 0x2D4D
    LDI16 RP0,0x0000 ; main.c:2720      LDI16 RP0,0
.org 0x2D51
    BNE +2 ; main.c:2721      BNE +2
.org 0x2D53
    INC16 RP0 ; main.c:2722      INC16 RP0
.org 0x2D55
    OR R0,R1 ; main.c:2723      OR R0,R1
.org 0x2D57
    BNE +3 ; main.c:2724      BNE +3
.org 0x2D59
    JMP 0x2EBD ; main.c:2725      JMP L_204
.org 0x2D5C
    CALL 0x43CD ; main.c:2727      CALL c_61686E385F636F6E736F6C65325F6B6579
.org 0x2D5F
    STXI16 [RP3+0],RP0 ; main.c:2728      STXI16 [RP3+0],RP0
.org 0x2D62
    LDXI16 RP0,[RP3+0] ; main.c:2729      LDXI16 RP0,[RP3+0]
.org 0x2D65
    OR R0,R1 ; main.c:2730      OR R0,R1
.org 0x2D67
    BEQ +24 ; main.c:2731      BEQ L_206
.org 0x2D69
    LDXI16 RP0,[RP3+0] ; main.c:2733      LDXI16 RP0,[RP3+0]
.org 0x2D6C
    PUSH16 RP0 ; main.c:2734      PUSH16 RP0
.org 0x2D6E
    CALL 0x3CE9 ; main.c:2735      CALL c_6B65795F6576656E74
.org 0x2D71
    ADJSP +2 ; main.c:2736      ADJSP +2
.org 0x2D73
    LD16 RP0,[0x84D9] ; main.c:2737      LD16 RP0,[c_6576656E745F73657269616C]
.org 0x2D77
    MOV16 RP2,RP0 ; main.c:2738      MOV16 RP2,RP0
.org 0x2D79
    INC16 RP0 ; main.c:2739      INC16 RP0
.org 0x2D7B
    ST16 [0x84D9],RP0 ; main.c:2740      ST16 [c_6576656E745F73657269616C+0],RP0
.org 0x2D7F
    MOV16 RP0,RP2 ; main.c:2741      MOV16 RP0,RP2
.org 0x2D81
    LDI16 RP0,0x0000 ; main.c:2745      LDI16 RP0,0x0000
.org 0x2D85
    PUSH16 RP0 ; main.c:2746      PUSH16 RP0
.org 0x2D87
    CALL 0x0F97 ; main.c:2747      CALL c_61686E385F706164
.org 0x2D8A
    ADJSP +2 ; main.c:2748      ADJSP +2
.org 0x2D8C
    STXI16 [RP3+2],RP0 ; main.c:2749      STXI16 [RP3+2],RP0
.org 0x2D8F
    LDXI16 RP0,[RP3+2] ; main.c:2750      LDXI16 RP0,[RP3+2]
.org 0x2D92
    LDI16 RP1,0xFFFF ; main.c:2751      LDI16 RP1,0xFFFF
.org 0x2D96
    CMP16 RP0,RP1 ; main.c:2752      CMP16 RP0,RP1
.org 0x2D98
    BNE +3 ; main.c:2753      BNE +3
.org 0x2D9A
    JMP 0x2EBA ; main.c:2754      JMP L_209
.org 0x2D9D
    LDXI16 RP0,[RP3+2] ; main.c:2756      LDXI16 RP0,[RP3+2]
.org 0x2DA0
    ANDI R0,0xF0 ; main.c:2757      ANDI R0,240
.org 0x2DA3
    LDI R1,0x00 ; main.c:2758      LDI R1,0
.org 0x2DA6
    OR R0,R1 ; main.c:2759      OR R0,R1
.org 0x2DA8
    BEQ +36 ; main.c:2760      BEQ L_214
.org 0x2DAA
    CALL 0x0F9D ; main.c:2762      CALL c_61686E385F6D696C6C6973
.org 0x2DAD
    LDXI16 RP1,[RP3+6] ; main.c:2763      LDXI16 RP1,[RP3+6]
.org 0x2DB0
    SUB16 RP0,RP1 ; main.c:2764      SUB16 RP0,RP1
.org 0x2DB2
    LDI16 RP1,0x0046 ; main.c:2765      LDI16 RP1,0x0046
.org 0x2DB6
    CMP16 RP0,RP1 ; main.c:2766      CMP16 RP0,RP1
.org 0x2DB8
    LDI16 RP0,0x0001 ; main.c:2767      LDI16 RP0,1
.org 0x2DBC
    BHI +4 ; main.c:2768      BHI +4
.org 0x2DBE
    LDI16 RP0,0x0000 ; main.c:2769      LDI16 RP0,0
.org 0x2DC2
    OR R0,R1 ; main.c:2770      OR R0,R1
.org 0x2DC4
    LDI16 RP0,0x0000 ; main.c:2771      LDI16 RP0,0
.org 0x2DC8
    BEQ +2 ; main.c:2772      BEQ +2
.org 0x2DCA
    INC16 RP0 ; main.c:2773      INC16 RP0
.org 0x2DCC
    JR +4 ; main.c:2774      JR L_215
.org 0x2DCE
    LDI16 RP0,0x0000 ; main.c:2776      LDI16 RP0,0
.org 0x2DD2
    OR R0,R1 ; main.c:2778      OR R0,R1
.org 0x2DD4
    BNE +3 ; main.c:2779      BNE +3
.org 0x2DD6
    JMP 0x2E6F ; main.c:2780      JMP L_212
.org 0x2DD9
    CALL 0x0F9D ; main.c:2781      CALL c_61686E385F6D696C6C6973
.org 0x2DDC
    STXI16 [RP3+6],RP0 ; main.c:2782      STXI16 [RP3+6],RP0
.org 0x2DDF
    LDXI16 RP0,[RP3+2] ; main.c:2784      LDXI16 RP0,[RP3+2]
.org 0x2DE2
    ANDI R0,0x40 ; main.c:2785      ANDI R0,64
.org 0x2DE5
    LDI R1,0x00 ; main.c:2786      LDI R1,0
.org 0x2DE8
    OR R0,R1 ; main.c:2787      OR R0,R1
.org 0x2DEA
    BEQ +23 ; main.c:2788      BEQ L_217
.org 0x2DEC
    LD16 RP0,[0x84BD] ; main.c:2790      LD16 RP0,[c_7078]
.org 0x2DF0
    LDI16 RP1,0x0004 ; main.c:2791      LDI16 RP1,0x0004
.org 0x2DF4
    SUB16 RP0,RP1 ; main.c:2792      SUB16 RP0,RP1
.org 0x2DF6
    PUSH16 RP0 ; main.c:2793      PUSH16 RP0
.org 0x2DF8
    LD16 RP0,[0x84BF] ; main.c:2794      LD16 RP0,[c_7079]
.org 0x2DFC
    PUSH16 RP0 ; main.c:2795      PUSH16 RP0
.org 0x2DFE
    CALL 0x3942 ; main.c:2796      CALL c_6D6F76655F706F696E746572
.org 0x2E01
    ADJSP +4 ; main.c:2797      ADJSP +4
.org 0x2E03
    LDXI16 RP0,[RP3+2] ; main.c:2799      LDXI16 RP0,[RP3+2]
.org 0x2E06
    ANDI R0,0x80 ; main.c:2800      ANDI R0,128
.org 0x2E09
    LDI R1,0x00 ; main.c:2801      LDI R1,0
.org 0x2E0C
    OR R0,R1 ; main.c:2802      OR R0,R1
.org 0x2E0E
    BEQ +23 ; main.c:2803      BEQ L_219
.org 0x2E10
    LD16 RP0,[0x84BD] ; main.c:2805      LD16 RP0,[c_7078]
.org 0x2E14
    LDI16 RP1,0x0004 ; main.c:2806      LDI16 RP1,0x0004
.org 0x2E18
    ADD16 RP0,RP1 ; main.c:2807      ADD16 RP0,RP1
.org 0x2E1A
    PUSH16 RP0 ; main.c:2808      PUSH16 RP0
.org 0x2E1C
    LD16 RP0,[0x84BF] ; main.c:2809      LD16 RP0,[c_7079]
.org 0x2E20
    PUSH16 RP0 ; main.c:2810      PUSH16 RP0
.org 0x2E22
    CALL 0x3942 ; main.c:2811      CALL c_6D6F76655F706F696E746572
.org 0x2E25
    ADJSP +4 ; main.c:2812      ADJSP +4
.org 0x2E27
    LDXI16 RP0,[RP3+2] ; main.c:2815      LDXI16 RP0,[RP3+2]
.org 0x2E2A
    ANDI R0,0x10 ; main.c:2816      ANDI R0,16
.org 0x2E2D
    LDI R1,0x00 ; main.c:2817      LDI R1,0
.org 0x2E30
    OR R0,R1 ; main.c:2818      OR R0,R1
.org 0x2E32
    BEQ +23 ; main.c:2819      BEQ L_221
.org 0x2E34
    LD16 RP0,[0x84BD] ; main.c:2821      LD16 RP0,[c_7078]
.org 0x2E38
    PUSH16 RP0 ; main.c:2822      PUSH16 RP0
.org 0x2E3A
    LD16 RP0,[0x84BF] ; main.c:2823      LD16 RP0,[c_7079]
.org 0x2E3E
    LDI16 RP1,0x0004 ; main.c:2824      LDI16 RP1,0x0004
.org 0x2E42
    SUB16 RP0,RP1 ; main.c:2825      SUB16 RP0,RP1
.org 0x2E44
    PUSH16 RP0 ; main.c:2826      PUSH16 RP0
.org 0x2E46
    CALL 0x3942 ; main.c:2827      CALL c_6D6F76655F706F696E746572
.org 0x2E49
    ADJSP +4 ; main.c:2828      ADJSP +4
.org 0x2E4B
    LDXI16 RP0,[RP3+2] ; main.c:2830      LDXI16 RP0,[RP3+2]
.org 0x2E4E
    ANDI R0,0x20 ; main.c:2831      ANDI R0,32
.org 0x2E51
    LDI R1,0x00 ; main.c:2832      LDI R1,0
.org 0x2E54
    OR R0,R1 ; main.c:2833      OR R0,R1
.org 0x2E56
    BEQ +23 ; main.c:2834      BEQ L_223
.org 0x2E58
    LD16 RP0,[0x84BD] ; main.c:2836      LD16 RP0,[c_7078]
.org 0x2E5C
    PUSH16 RP0 ; main.c:2837      PUSH16 RP0
.org 0x2E5E
    LD16 RP0,[0x84BF] ; main.c:2838      LD16 RP0,[c_7079]
.org 0x2E62
    LDI16 RP1,0x0004 ; main.c:2839      LDI16 RP1,0x0004
.org 0x2E66
    ADD16 RP0,RP1 ; main.c:2840      ADD16 RP0,RP1
.org 0x2E68
    PUSH16 RP0 ; main.c:2841      PUSH16 RP0
.org 0x2E6A
    CALL 0x3942 ; main.c:2842      CALL c_6D6F76655F706F696E746572
.org 0x2E6D
    ADJSP +4 ; main.c:2843      ADJSP +4
.org 0x2E6F
    LDXI16 RP0,[RP3+2] ; main.c:2848      LDXI16 RP0,[RP3+2]
.org 0x2E72
    LDI R0,0x00 ; main.c:2849      LDI R0,0
.org 0x2E75
    ANDI R1,0x01 ; main.c:2850      ANDI R1,1
.org 0x2E78
    OR R0,R1 ; main.c:2851      OR R0,R1
.org 0x2E7A
    BEQ +31 ; main.c:2852      BEQ L_227
.org 0x2E7C
    LDXI16 RP0,[RP3+4] ; main.c:2854      LDXI16 RP0,[RP3+4]
.org 0x2E7F
    LDI R0,0x00 ; main.c:2855      LDI R0,0
.org 0x2E82
    ANDI R1,0x01 ; main.c:2856      ANDI R1,1
.org 0x2E85
    OR R0,R1 ; main.c:2857      OR R0,R1
.org 0x2E87
    LDI16 RP0,0x0000 ; main.c:2858      LDI16 RP0,0
.org 0x2E8B
    BNE +2 ; main.c:2859      BNE +2
.org 0x2E8D
    INC16 RP0 ; main.c:2860      INC16 RP0
.org 0x2E8F
    OR R0,R1 ; main.c:2861      OR R0,R1
.org 0x2E91
    LDI16 RP0,0x0000 ; main.c:2862      LDI16 RP0,0
.org 0x2E95
    BEQ +2 ; main.c:2863      BEQ +2
.org 0x2E97
    INC16 RP0 ; main.c:2864      INC16 RP0
.org 0x2E99
    JR +4 ; main.c:2865      JR L_228
.org 0x2E9B
    LDI16 RP0,0x0000 ; main.c:2867      LDI16 RP0,0
.org 0x2E9F
    OR R0,R1 ; main.c:2869      OR R0,R1
.org 0x2EA1
    BEQ +17 ; main.c:2870      BEQ L_225
.org 0x2EA3
    CALL 0x3CD5 ; main.c:2872      CALL c_636C69636B
.org 0x2EA6
    LD16 RP0,[0x84D9] ; main.c:2873      LD16 RP0,[c_6576656E745F73657269616C]
.org 0x2EAA
    MOV16 RP2,RP0 ; main.c:2874      MOV16 RP2,RP0
.org 0x2EAC
    INC16 RP0 ; main.c:2875      INC16 RP0
.org 0x2EAE
    ST16 [0x84D9],RP0 ; main.c:2876      ST16 [c_6576656E745F73657269616C+0],RP0
.org 0x2EB2
    MOV16 RP0,RP2 ; main.c:2877      MOV16 RP0,RP2
.org 0x2EB4
    LDXI16 RP0,[RP3+2] ; main.c:2880      LDXI16 RP0,[RP3+2]
.org 0x2EB7
    STXI16 [RP3+4],RP0 ; main.c:2881      STXI16 [RP3+4],RP0
.org 0x2EBA
    JMP 0x2D44 ; main.c:2887      JMP L_202
.org 0x2EBD
    CALL 0x0FA0 ; main.c:2891      CALL c_61686E385F617564696F5F73746F70
.org 0x2EC0
    CALL 0x0F91 ; main.c:2892      CALL c_61686E385F746578745F7265736574
.org 0x2EC3
    LDI16 RP0,0x0000 ; main.c:2893      LDI16 RP0,0x0000
.org 0x2EC7
    JR +4 ; main.c:2894      JR L_194
.org 0x2EC9
    LDI16 RP0,0x0000 ; main.c:2896      LDI16 RP0,0
.org 0x2ECD
    LDI16 RP1,0x000A ; main.c:2898      LDI16 RP1,10
.org 0x2ED1
    ADD16 RP3,RP1 ; main.c:2899      ADD16 RP3,RP1
.org 0x2ED3
    RET ; main.c:2900      RET
.org 0x2ED4
    HALT ; main.c:2902      HALT
.org 0x2ED5
    JR -3 ; main.c:2903      JR __frame_fault
.org 0x2ED7
    LDI16 RP2,0x0000 ; main.c:2906      LDI16 RP2,0
.org 0x2EDB
    SHR R3 ; main.c:2908      SHR R3
.org 0x2EDD
    RCR R2 ; main.c:2909      RCR R2
.org 0x2EDF
    BCC +2 ; main.c:2910      BCC __mul_next
.org 0x2EE1
    ADD16 RP2,RP0 ; main.c:2911      ADD16 RP2,RP0
.org 0x2EE3
    ADD16 RP0,RP0 ; main.c:2913      ADD16 RP0,RP0
.org 0x2EE5
    TEST R3,R3 ; main.c:2914      TEST R3,R3
.org 0x2EE7
    BNE -14 ; main.c:2915      BNE __mul_loop
.org 0x2EE9
    TEST R2,R2 ; main.c:2916      TEST R2,R2
.org 0x2EEB
    BNE -18 ; main.c:2917      BNE __mul_loop
.org 0x2EED
    MOV16 RP0,RP2 ; main.c:2918      MOV16 RP0,RP2
.org 0x2EEF
    RET ; main.c:2919      RET
.org 0x2EF0
    .byte 0x57,0x65,0x6C,0x63,0x6F,0x6D,0x65,0x00
.org 0x2EF8
    .byte 0x47,0x55,0x49,0x20,0x64,0x65,0x6D,0x6F,0x6E,0x73,0x74,0x72,0x61,0x74,0x69,0x6F
.org 0x2F08
    .byte 0x6E,0x00
.org 0x2F0A
    .byte 0x44,0x69,0x73,0x6B,0x00
.org 0x2F0F
    .byte 0x41,0x62,0x6F,0x75,0x74,0x00
.org 0x2F15
    .byte 0x2D,0x00
.org 0x2F17
    .byte 0x2B,0x00
.org 0x2F19
    .byte 0x78,0x00
.org 0x2F1B
    LDI16 RP0,0x84E3 ; render.c:40      LDI16 RP0,g_cursor_8
.org 0x2F1F
    LDI16 RP1,0x3C5F ; render.c:41      LDI16 RP1,init_0
.org 0x2F23
    LDI16 RP2,0x0020 ; render.c:42      LDI16 RP2,32
.org 0x2F27
    PUSH16 RP3 ; render.c:43      PUSH16 RP3
.org 0x2F29
    LDX R6,[RP1] ; render.c:45      LDX R6,[RP1]
.org 0x2F2B
    STX [RP0],R6 ; render.c:46      STX [RP0],R6
.org 0x2F2D
    INC16 RP0 ; render.c:47      INC16 RP0
.org 0x2F2F
    INC16 RP1 ; render.c:48      INC16 RP1
.org 0x2F31
    DEC16 RP2 ; render.c:49      DEC16 RP2
.org 0x2F33
    BNE -12 ; render.c:50      BNE L_1
.org 0x2F35
    POP16 RP3 ; render.c:51      POP16 RP3
.org 0x2F37
    RET ; render.c:52      RET
.org 0x2F38
    LDI16 RP1,0x0008 ; render.c:56      LDI16 RP1,8
.org 0x2F3C
    SUB16 RP3,RP1 ; render.c:57      SUB16 RP3,RP1
.org 0x2F3E
    LDI16 RP1,0xA000 ; render.c:58      LDI16 RP1,0xA000
.org 0x2F42
    CMP16 RP3,RP1 ; render.c:59      CMP16 RP3,RP1
.org 0x2F44
    BHS +3 ; render.c:60      BHS +3
.org 0x2F46
    JMP 0x3C41 ; render.c:61      JMP __frame_fault
.org 0x2F49
    LDS16 RP0,[SP+8] ; render.c:62      LDS16 RP0,[SP+8]
.org 0x2F4C
    STXI16 [RP3+0],RP0 ; render.c:63      STXI16 [RP3+0],RP0
.org 0x2F4F
    LDS16 RP0,[SP+6] ; render.c:64      LDS16 RP0,[SP+6]
.org 0x2F52
    STXI16 [RP3+2],RP0 ; render.c:65      STXI16 [RP3+2],RP0
.org 0x2F55
    LDS16 RP0,[SP+4] ; render.c:66      LDS16 RP0,[SP+4]
.org 0x2F58
    STXI16 [RP3+4],RP0 ; render.c:67      STXI16 [RP3+4],RP0
.org 0x2F5B
    LDS16 RP0,[SP+2] ; render.c:68      LDS16 RP0,[SP+2]
.org 0x2F5E
    STXI16 [RP3+6],RP0 ; render.c:69      STXI16 [RP3+6],RP0
.org 0x2F61
    LDXI16 RP0,[RP3+0] ; render.c:72      LDXI16 RP0,[RP3+0]
.org 0x2F64
    LDI16 RP1,0x0000 ; render.c:73      LDI16 RP1,0x0000
.org 0x2F68
    CMP16 RP0,RP1 ; render.c:74      CMP16 RP0,RP1
.org 0x2F6A
    BGE +6 ; render.c:75      BGE L_5
.org 0x2F6C
    LDI16 RP0,0x0000 ; render.c:77      LDI16 RP0,0x0000
.org 0x2F70
    JR +3 ; render.c:78      JR L_6
.org 0x2F72
    LDXI16 RP0,[RP3+0] ; render.c:80      LDXI16 RP0,[RP3+0]
.org 0x2F75
    ST16 [0x84DB],RP0 ; render.c:82      ST16 [c_637830+0],RP0
.org 0x2F79
    LDXI16 RP0,[RP3+2] ; render.c:83      LDXI16 RP0,[RP3+2]
.org 0x2F7C
    LDI16 RP1,0x0000 ; render.c:84      LDI16 RP1,0x0000
.org 0x2F80
    CMP16 RP0,RP1 ; render.c:85      CMP16 RP0,RP1
.org 0x2F82
    BGE +6 ; render.c:86      BGE L_7
.org 0x2F84
    LDI16 RP0,0x0000 ; render.c:88      LDI16 RP0,0x0000
.org 0x2F88
    JR +3 ; render.c:89      JR L_8
.org 0x2F8A
    LDXI16 RP0,[RP3+2] ; render.c:91      LDXI16 RP0,[RP3+2]
.org 0x2F8D
    ST16 [0x84DD],RP0 ; render.c:93      ST16 [c_637930+0],RP0
.org 0x2F91
    LDXI16 RP0,[RP3+0] ; render.c:94      LDXI16 RP0,[RP3+0]
.org 0x2F94
    LDXI16 RP1,[RP3+4] ; render.c:95      LDXI16 RP1,[RP3+4]
.org 0x2F97
    ADD16 RP0,RP1 ; render.c:96      ADD16 RP0,RP1
.org 0x2F99
    LDI16 RP1,0x0140 ; render.c:97      LDI16 RP1,0x0140
.org 0x2F9D
    CMP16 RP0,RP1 ; render.c:98      CMP16 RP0,RP1
.org 0x2F9F
    BLE +6 ; render.c:99      BLE L_9
.org 0x2FA1
    LDI16 RP0,0x0140 ; render.c:101      LDI16 RP0,0x0140
.org 0x2FA5
    JR +8 ; render.c:102      JR L_10
.org 0x2FA7
    LDXI16 RP0,[RP3+0] ; render.c:104      LDXI16 RP0,[RP3+0]
.org 0x2FAA
    LDXI16 RP1,[RP3+4] ; render.c:105      LDXI16 RP1,[RP3+4]
.org 0x2FAD
    ADD16 RP0,RP1 ; render.c:106      ADD16 RP0,RP1
.org 0x2FAF
    ST16 [0x84DF],RP0 ; render.c:108      ST16 [c_637831+0],RP0
.org 0x2FB3
    LDXI16 RP0,[RP3+2] ; render.c:109      LDXI16 RP0,[RP3+2]
.org 0x2FB6
    LDXI16 RP1,[RP3+6] ; render.c:110      LDXI16 RP1,[RP3+6]
.org 0x2FB9
    ADD16 RP0,RP1 ; render.c:111      ADD16 RP0,RP1
.org 0x2FBB
    LDI16 RP1,0x00F0 ; render.c:112      LDI16 RP1,0x00F0
.org 0x2FBF
    CMP16 RP0,RP1 ; render.c:113      CMP16 RP0,RP1
.org 0x2FC1
    BLE +6 ; render.c:114      BLE L_11
.org 0x2FC3
    LDI16 RP0,0x00F0 ; render.c:116      LDI16 RP0,0x00F0
.org 0x2FC7
    JR +8 ; render.c:117      JR L_12
.org 0x2FC9
    LDXI16 RP0,[RP3+2] ; render.c:119      LDXI16 RP0,[RP3+2]
.org 0x2FCC
    LDXI16 RP1,[RP3+6] ; render.c:120      LDXI16 RP1,[RP3+6]
.org 0x2FCF
    ADD16 RP0,RP1 ; render.c:121      ADD16 RP0,RP1
.org 0x2FD1
    ST16 [0x84E1],RP0 ; render.c:123      ST16 [c_637931+0],RP0
.org 0x2FD5
    LDI16 RP0,0x0000 ; render.c:125      LDI16 RP0,0
.org 0x2FD9
    LDI16 RP1,0x0008 ; render.c:127      LDI16 RP1,8
.org 0x2FDD
    ADD16 RP3,RP1 ; render.c:128      ADD16 RP3,RP1
.org 0x2FDF
    RET ; render.c:129      RET
.org 0x2FE0
    LDI16 RP1,0x0014 ; render.c:133      LDI16 RP1,20
.org 0x2FE4
    SUB16 RP3,RP1 ; render.c:134      SUB16 RP3,RP1
.org 0x2FE6
    LDI16 RP1,0xA000 ; render.c:135      LDI16 RP1,0xA000
.org 0x2FEA
    CMP16 RP3,RP1 ; render.c:136      CMP16 RP3,RP1
.org 0x2FEC
    BHS +3 ; render.c:137      BHS +3
.org 0x2FEE
    JMP 0x3C41 ; render.c:138      JMP __frame_fault
.org 0x2FF1
    LDS16 RP0,[SP+10] ; render.c:139      LDS16 RP0,[SP+10]
.org 0x2FF4
    STXI16 [RP3+0],RP0 ; render.c:140      STXI16 [RP3+0],RP0
.org 0x2FF7
    LDS16 RP0,[SP+8] ; render.c:141      LDS16 RP0,[SP+8]
.org 0x2FFA
    STXI16 [RP3+2],RP0 ; render.c:142      STXI16 [RP3+2],RP0
.org 0x2FFD
    LDS16 RP0,[SP+6] ; render.c:143      LDS16 RP0,[SP+6]
.org 0x3000
    STXI16 [RP3+4],RP0 ; render.c:144      STXI16 [RP3+4],RP0
.org 0x3003
    LDS16 RP0,[SP+4] ; render.c:145      LDS16 RP0,[SP+4]
.org 0x3006
    STXI16 [RP3+6],RP0 ; render.c:146      STXI16 [RP3+6],RP0
.org 0x3009
    LDS16 RP0,[SP+2] ; render.c:147      LDS16 RP0,[SP+2]
.org 0x300C
    STXI [RP3+8],R0 ; render.c:148      STXI [RP3+8],R0
.org 0x300F
    LDXI16 RP0,[RP3+0] ; render.c:157      LDXI16 RP0,[RP3+0]
.org 0x3012
    LDXI16 RP1,[RP3+4] ; render.c:158      LDXI16 RP1,[RP3+4]
.org 0x3015
    ADD16 RP0,RP1 ; render.c:159      ADD16 RP0,RP1
.org 0x3017
    STXI16 [RP3+9],RP0 ; render.c:160      STXI16 [RP3+9],RP0
.org 0x301A
    LDXI16 RP0,[RP3+2] ; render.c:161      LDXI16 RP0,[RP3+2]
.org 0x301D
    LDXI16 RP1,[RP3+6] ; render.c:162      LDXI16 RP1,[RP3+6]
.org 0x3020
    ADD16 RP0,RP1 ; render.c:163      ADD16 RP0,RP1
.org 0x3022
    STXI16 [RP3+11],RP0 ; render.c:164      STXI16 [RP3+11],RP0
.org 0x3025
    LDXI16 RP0,[RP3+0] ; render.c:165      LDXI16 RP0,[RP3+0]
.org 0x3028
    LD16 RP1,[0x84DB] ; render.c:166      LD16 RP1,[c_637830]
.org 0x302C
    CMP16 RP0,RP1 ; render.c:167      CMP16 RP0,RP1
.org 0x302E
    BGE +7 ; render.c:168      BGE L_22
.org 0x3030
    LD16 RP0,[0x84DB] ; render.c:170      LD16 RP0,[c_637830]
.org 0x3034
    STXI16 [RP3+0],RP0 ; render.c:171      STXI16 [RP3+0],RP0
.org 0x3037
    LDXI16 RP0,[RP3+2] ; render.c:173      LDXI16 RP0,[RP3+2]
.org 0x303A
    LD16 RP1,[0x84DD] ; render.c:174      LD16 RP1,[c_637930]
.org 0x303E
    CMP16 RP0,RP1 ; render.c:175      CMP16 RP0,RP1
.org 0x3040
    BGE +7 ; render.c:176      BGE L_24
.org 0x3042
    LD16 RP0,[0x84DD] ; render.c:178      LD16 RP0,[c_637930]
.org 0x3046
    STXI16 [RP3+2],RP0 ; render.c:179      STXI16 [RP3+2],RP0
.org 0x3049
    LDXI16 RP0,[RP3+9] ; render.c:181      LDXI16 RP0,[RP3+9]
.org 0x304C
    LD16 RP1,[0x84DF] ; render.c:182      LD16 RP1,[c_637831]
.org 0x3050
    CMP16 RP0,RP1 ; render.c:183      CMP16 RP0,RP1
.org 0x3052
    BLE +7 ; render.c:184      BLE L_26
.org 0x3054
    LD16 RP0,[0x84DF] ; render.c:186      LD16 RP0,[c_637831]
.org 0x3058
    STXI16 [RP3+9],RP0 ; render.c:187      STXI16 [RP3+9],RP0
.org 0x305B
    LDXI16 RP0,[RP3+11] ; render.c:189      LDXI16 RP0,[RP3+11]
.org 0x305E
    LD16 RP1,[0x84E1] ; render.c:190      LD16 RP1,[c_637931]
.org 0x3062
    CMP16 RP0,RP1 ; render.c:191      CMP16 RP0,RP1
.org 0x3064
    BLE +7 ; render.c:192      BLE L_28
.org 0x3066
    LD16 RP0,[0x84E1] ; render.c:194      LD16 RP0,[c_637931]
.org 0x306A
    STXI16 [RP3+11],RP0 ; render.c:195      STXI16 [RP3+11],RP0
.org 0x306D
    LDXI16 RP0,[RP3+9] ; render.c:198      LDXI16 RP0,[RP3+9]
.org 0x3070
    LDXI16 RP1,[RP3+0] ; render.c:199      LDXI16 RP1,[RP3+0]
.org 0x3073
    CMP16 RP0,RP1 ; render.c:200      CMP16 RP0,RP1
.org 0x3075
    BLE +30 ; render.c:201      BLE L_32
.org 0x3077
    LDXI16 RP0,[RP3+11] ; render.c:203      LDXI16 RP0,[RP3+11]
.org 0x307A
    LDXI16 RP1,[RP3+2] ; render.c:204      LDXI16 RP1,[RP3+2]
.org 0x307D
    CMP16 RP0,RP1 ; render.c:205      CMP16 RP0,RP1
.org 0x307F
    LDI16 RP0,0x0001 ; render.c:206      LDI16 RP0,1
.org 0x3083
    BLE +4 ; render.c:207      BLE +4
.org 0x3085
    LDI16 RP0,0x0000 ; render.c:208      LDI16 RP0,0
.org 0x3089
    OR R0,R1 ; render.c:209      OR R0,R1
.org 0x308B
    LDI16 RP0,0x0000 ; render.c:210      LDI16 RP0,0
.org 0x308F
    BEQ +2 ; render.c:211      BEQ +2
.org 0x3091
    INC16 RP0 ; render.c:212      INC16 RP0
.org 0x3093
    JR +4 ; render.c:213      JR L_33
.org 0x3095
    LDI16 RP0,0x0001 ; render.c:215      LDI16 RP0,1
.org 0x3099
    OR R0,R1 ; render.c:217      OR R0,R1
.org 0x309B
    BEQ +7 ; render.c:218      BEQ L_30
.org 0x309D
    LDI16 RP0,0x0000 ; render.c:220      LDI16 RP0,0
.org 0x30A1
    JMP 0x3163 ; render.c:221      JMP L_13
.org 0x30A4
    LDXI R0,[RP3+8] ; render.c:224      LDXI R0,[RP3+8]
.org 0x30A7
    LDI R1,0x00 ; render.c:225      LDI R1,0
.org 0x30AA
    PUSH16 RP0 ; render.c:226      PUSH16 RP0
.org 0x30AC
    LDXI R0,[RP3+8] ; render.c:227      LDXI R0,[RP3+8]
.org 0x30AF
    LDI R1,0x00 ; render.c:228      LDI R1,0
.org 0x30B2
    LDI R2,0x04 ; render.c:229      LDI R2,4
.org 0x30B5
    SHL R0 ; render.c:231      SHL R0
.org 0x30B7
    RCL R1 ; render.c:232      RCL R1
.org 0x30B9
    DEC R2 ; render.c:233      DEC R2
.org 0x30BB
    BNE -8 ; render.c:234      BNE L_34
.org 0x30BD
    MOV16 RP1,RP0 ; render.c:235      MOV16 RP1,RP0
.org 0x30BF
    POP16 RP0 ; render.c:236      POP16 RP0
.org 0x30C1
    OR R0,R2 ; render.c:237      OR R0,R2
.org 0x30C3
    OR R1,R3 ; render.c:238      OR R1,R3
.org 0x30C5
    LDI R1,0x00 ; render.c:239      LDI R1,0
.org 0x30C8
    STXI [RP3+19],R0 ; render.c:240      STXI [RP3+19],R0
.org 0x30CB
    LDXI16 RP0,[RP3+9] ; render.c:241      LDXI16 RP0,[RP3+9]
.org 0x30CE
    LDXI16 RP1,[RP3+0] ; render.c:242      LDXI16 RP1,[RP3+0]
.org 0x30D1
    SUB16 RP0,RP1 ; render.c:243      SUB16 RP0,RP1
.org 0x30D3
    SAR R1 ; render.c:244      SAR R1
.org 0x30D5
    RCR R0 ; render.c:245      RCR R0
.org 0x30D7
    STXI16 [RP3+15],RP0 ; render.c:246      STXI16 [RP3+15],RP0
.org 0x30DA
    LDXI16 RP0,[RP3+15] ; render.c:247      LDXI16 RP0,[RP3+15]
.org 0x30DD
    OR R0,R1 ; render.c:248      OR R0,R1
.org 0x30DF
    LDI16 RP0,0x0000 ; render.c:249      LDI16 RP0,0
.org 0x30E3
    BNE +2 ; render.c:250      BNE +2
.org 0x30E5
    INC16 RP0 ; render.c:251      INC16 RP0
.org 0x30E7
    OR R0,R1 ; render.c:252      OR R0,R1
.org 0x30E9
    BEQ +6 ; render.c:253      BEQ L_35
.org 0x30EB
    LDI16 RP0,0x0000 ; render.c:255      LDI16 RP0,0
.org 0x30EF
    JR +114 ; render.c:256      JR L_13
.org 0x30F1
    LDXI16 RP0,[RP3+2] ; render.c:258      LDXI16 RP0,[RP3+2]
.org 0x30F4
    LDI16 RP1,0x00A0 ; render.c:259      LDI16 RP1,0x00A0
.org 0x30F8
    CALL 0x3C44 ; render.c:260      CALL __mul
.org 0x30FB
    PUSH16 RP0 ; render.c:261      PUSH16 RP0
.org 0x30FD
    LDXI16 RP0,[RP3+0] ; render.c:262      LDXI16 RP0,[RP3+0]
.org 0x3100
    SAR R1 ; render.c:263      SAR R1
.org 0x3102
    RCR R0 ; render.c:264      RCR R0
.org 0x3104
    MOV16 RP1,RP0 ; render.c:265      MOV16 RP1,RP0
.org 0x3106
    POP16 RP0 ; render.c:266      POP16 RP0
.org 0x3108
    ADD16 RP0,RP1 ; render.c:267      ADD16 RP0,RP1
.org 0x310A
    STXI16 [RP3+17],RP0 ; render.c:268      STXI16 [RP3+17],RP0
.org 0x310D
    LDI16 RP0,0xF107 ; render.c:269      LDI16 RP0,0xF107
.org 0x3111
    PUSH16 RP0 ; render.c:270      PUSH16 RP0
.org 0x3113
    LDI16 RP0,0x0001 ; render.c:271      LDI16 RP0,0x0001
.org 0x3117
    LDI R1,0x00 ; render.c:272      LDI R1,0
.org 0x311A
    POP16 RP1 ; render.c:273      POP16 RP1
.org 0x311C
    STX [RP1],R0 ; render.c:274      STX [RP1],R0
.org 0x311E
    LDXI16 RP0,[RP3+2] ; render.c:276      LDXI16 RP0,[RP3+2]
.org 0x3121
    STXI16 [RP3+13],RP0 ; render.c:277      STXI16 [RP3+13],RP0
.org 0x3124
    LDXI16 RP0,[RP3+13] ; render.c:279      LDXI16 RP0,[RP3+13]
.org 0x3127
    LDXI16 RP1,[RP3+11] ; render.c:280      LDXI16 RP1,[RP3+11]
.org 0x312A
    CMP16 RP0,RP1 ; render.c:281      CMP16 RP0,RP1
.org 0x312C
    BGE +49 ; render.c:282      BGE L_40
.org 0x312E
    LDXI16 RP0,[RP3+17] ; render.c:284      LDXI16 RP0,[RP3+17]
.org 0x3131
    PUSH16 RP0 ; render.c:285      PUSH16 RP0
.org 0x3133
    LDXI16 RP0,[RP3+15] ; render.c:286      LDXI16 RP0,[RP3+15]
.org 0x3136
    PUSH16 RP0 ; render.c:287      PUSH16 RP0
.org 0x3138
    LDXI R0,[RP3+19] ; render.c:288      LDXI R0,[RP3+19]
.org 0x313B
    LDI R1,0x00 ; render.c:289      LDI R1,0
.org 0x313E
    PUSH16 RP0 ; render.c:290      PUSH16 RP0
.org 0x3140
    CALL 0x3C7F ; render.c:291      CALL c_7370616E5F7772697465
.org 0x3143
    ADJSP +6 ; render.c:292      ADJSP +6
.org 0x3145
    LDXI16 RP0,[RP3+17] ; render.c:293      LDXI16 RP0,[RP3+17]
.org 0x3148
    LDI16 RP1,0x00A0 ; render.c:294      LDI16 RP1,0x00A0
.org 0x314C
    ADD16 RP0,RP1 ; render.c:295      ADD16 RP0,RP1
.org 0x314E
    STXI16 [RP3+17],RP0 ; render.c:296      STXI16 [RP3+17],RP0
.org 0x3151
    LDXI16 RP0,[RP3+13] ; render.c:299      LDXI16 RP0,[RP3+13]
.org 0x3154
    MOV16 RP2,RP0 ; render.c:300      MOV16 RP2,RP0
.org 0x3156
    INC16 RP0 ; render.c:301      INC16 RP0
.org 0x3158
    STXI16 [RP3+13],RP0 ; render.c:302      STXI16 [RP3+13],RP0
.org 0x315B
    MOV16 RP0,RP2 ; render.c:303      MOV16 RP0,RP2
.org 0x315D
    JR -59 ; render.c:304      JR L_38
.org 0x315F
    LDI16 RP0,0x0000 ; render.c:308      LDI16 RP0,0
.org 0x3163
    LDI16 RP1,0x0014 ; render.c:310      LDI16 RP1,20
.org 0x3167
    ADD16 RP3,RP1 ; render.c:311      ADD16 RP3,RP1
.org 0x3169
    RET ; render.c:312      RET
.org 0x316A
    LDI16 RP1,0x0010 ; render.c:316      LDI16 RP1,16
.org 0x316E
    SUB16 RP3,RP1 ; render.c:317      SUB16 RP3,RP1
.org 0x3170
    LDI16 RP1,0xA000 ; render.c:318      LDI16 RP1,0xA000
.org 0x3174
    CMP16 RP3,RP1 ; render.c:319      CMP16 RP3,RP1
.org 0x3176
    BHS +3 ; render.c:320      BHS +3
.org 0x3178
    JMP 0x3C41 ; render.c:321      JMP __frame_fault
.org 0x317B
    LDS16 RP0,[SP+10] ; render.c:322      LDS16 RP0,[SP+10]
.org 0x317E
    STXI16 [RP3+0],RP0 ; render.c:323      STXI16 [RP3+0],RP0
.org 0x3181
    LDS16 RP0,[SP+8] ; render.c:324      LDS16 RP0,[SP+8]
.org 0x3184
    STXI16 [RP3+2],RP0 ; render.c:325      STXI16 [RP3+2],RP0
.org 0x3187
    LDS16 RP0,[SP+6] ; render.c:326      LDS16 RP0,[SP+6]
.org 0x318A
    STXI16 [RP3+4],RP0 ; render.c:327      STXI16 [RP3+4],RP0
.org 0x318D
    LDS16 RP0,[SP+4] ; render.c:328      LDS16 RP0,[SP+4]
.org 0x3190
    STXI16 [RP3+6],RP0 ; render.c:329      STXI16 [RP3+6],RP0
.org 0x3193
    LDS16 RP0,[SP+2] ; render.c:330      LDS16 RP0,[SP+2]
.org 0x3196
    STXI [RP3+8],R0 ; render.c:331      STXI [RP3+8],R0
.org 0x3199
    LDXI16 RP0,[RP3+0] ; render.c:334      LDXI16 RP0,[RP3+0]
.org 0x319C
    PUSH16 RP0 ; render.c:335      PUSH16 RP0
.org 0x319E
    LDXI16 RP0,[RP3+2] ; render.c:336      LDXI16 RP0,[RP3+2]
.org 0x31A1
    PUSH16 RP0 ; render.c:337      PUSH16 RP0
.org 0x31A3
    LDXI16 RP0,[RP3+4] ; render.c:338      LDXI16 RP0,[RP3+4]
.org 0x31A6
    PUSH16 RP0 ; render.c:339      PUSH16 RP0
.org 0x31A8
    LDI16 RP0,0x0001 ; render.c:340      LDI16 RP0,0x0001
.org 0x31AC
    PUSH16 RP0 ; render.c:341      PUSH16 RP0
.org 0x31AE
    LDXI R0,[RP3+8] ; render.c:342      LDXI R0,[RP3+8]
.org 0x31B1
    LDI R1,0x00 ; render.c:343      LDI R1,0
.org 0x31B4
    LDI R1,0x00 ; render.c:344      LDI R1,0
.org 0x31B7
    PUSH16 RP0 ; render.c:345      PUSH16 RP0
.org 0x31B9
    CALL 0x2FE0 ; render.c:346      CALL c_66696C6C
.org 0x31BC
    ADJSP +10 ; render.c:347      ADJSP +10
.org 0x31BE
    LDXI16 RP0,[RP3+0] ; render.c:348      LDXI16 RP0,[RP3+0]
.org 0x31C1
    PUSH16 RP0 ; render.c:349      PUSH16 RP0
.org 0x31C3
    LDXI16 RP0,[RP3+2] ; render.c:350      LDXI16 RP0,[RP3+2]
.org 0x31C6
    LDXI16 RP1,[RP3+6] ; render.c:351      LDXI16 RP1,[RP3+6]
.org 0x31C9
    ADD16 RP0,RP1 ; render.c:352      ADD16 RP0,RP1
.org 0x31CB
    DEC16 RP0 ; render.c:353      DEC16 RP0
.org 0x31CD
    PUSH16 RP0 ; render.c:354      PUSH16 RP0
.org 0x31CF
    LDXI16 RP0,[RP3+4] ; render.c:355      LDXI16 RP0,[RP3+4]
.org 0x31D2
    PUSH16 RP0 ; render.c:356      PUSH16 RP0
.org 0x31D4
    LDI16 RP0,0x0001 ; render.c:357      LDI16 RP0,0x0001
.org 0x31D8
    PUSH16 RP0 ; render.c:358      PUSH16 RP0
.org 0x31DA
    LDXI R0,[RP3+8] ; render.c:359      LDXI R0,[RP3+8]
.org 0x31DD
    LDI R1,0x00 ; render.c:360      LDI R1,0
.org 0x31E0
    LDI R1,0x00 ; render.c:361      LDI R1,0
.org 0x31E3
    PUSH16 RP0 ; render.c:362      PUSH16 RP0
.org 0x31E5
    CALL 0x2FE0 ; render.c:363      CALL c_66696C6C
.org 0x31E8
    ADJSP +10 ; render.c:364      ADJSP +10
.org 0x31EA
    LDXI16 RP0,[RP3+0] ; render.c:365      LDXI16 RP0,[RP3+0]
.org 0x31ED
    PUSH16 RP0 ; render.c:366      PUSH16 RP0
.org 0x31EF
    LDXI16 RP0,[RP3+2] ; render.c:367      LDXI16 RP0,[RP3+2]
.org 0x31F2
    PUSH16 RP0 ; render.c:368      PUSH16 RP0
.org 0x31F4
    LDI16 RP0,0x0002 ; render.c:369      LDI16 RP0,0x0002
.org 0x31F8
    PUSH16 RP0 ; render.c:370      PUSH16 RP0
.org 0x31FA
    LDXI16 RP0,[RP3+6] ; render.c:371      LDXI16 RP0,[RP3+6]
.org 0x31FD
    PUSH16 RP0 ; render.c:372      PUSH16 RP0
.org 0x31FF
    LDXI R0,[RP3+8] ; render.c:373      LDXI R0,[RP3+8]
.org 0x3202
    LDI R1,0x00 ; render.c:374      LDI R1,0
.org 0x3205
    LDI R1,0x00 ; render.c:375      LDI R1,0
.org 0x3208
    PUSH16 RP0 ; render.c:376      PUSH16 RP0
.org 0x320A
    CALL 0x2FE0 ; render.c:377      CALL c_66696C6C
.org 0x320D
    ADJSP +10 ; render.c:378      ADJSP +10
.org 0x320F
    LDXI16 RP0,[RP3+0] ; render.c:379      LDXI16 RP0,[RP3+0]
.org 0x3212
    LDXI16 RP1,[RP3+4] ; render.c:380      LDXI16 RP1,[RP3+4]
.org 0x3215
    ADD16 RP0,RP1 ; render.c:381      ADD16 RP0,RP1
.org 0x3217
    DEC16 RP0 ; render.c:382      DEC16 RP0
.org 0x3219
    DEC16 RP0 ; render.c:383      DEC16 RP0
.org 0x321B
    PUSH16 RP0 ; render.c:384      PUSH16 RP0
.org 0x321D
    LDXI16 RP0,[RP3+2] ; render.c:385      LDXI16 RP0,[RP3+2]
.org 0x3220
    PUSH16 RP0 ; render.c:386      PUSH16 RP0
.org 0x3222
    LDI16 RP0,0x0002 ; render.c:387      LDI16 RP0,0x0002
.org 0x3226
    PUSH16 RP0 ; render.c:388      PUSH16 RP0
.org 0x3228
    LDXI16 RP0,[RP3+6] ; render.c:389      LDXI16 RP0,[RP3+6]
.org 0x322B
    PUSH16 RP0 ; render.c:390      PUSH16 RP0
.org 0x322D
    LDXI R0,[RP3+8] ; render.c:391      LDXI R0,[RP3+8]
.org 0x3230
    LDI R1,0x00 ; render.c:392      LDI R1,0
.org 0x3233
    LDI R1,0x00 ; render.c:393      LDI R1,0
.org 0x3236
    PUSH16 RP0 ; render.c:394      PUSH16 RP0
.org 0x3238
    CALL 0x2FE0 ; render.c:395      CALL c_66696C6C
.org 0x323B
    ADJSP +10 ; render.c:396      ADJSP +10
.org 0x323D
    LDI16 RP0,0x0000 ; render.c:398      LDI16 RP0,0
.org 0x3241
    LDI16 RP1,0x0010 ; render.c:400      LDI16 RP1,16
.org 0x3245
    ADD16 RP3,RP1 ; render.c:401      ADD16 RP3,RP1
.org 0x3247
    RET ; render.c:402      RET
.org 0x3248
    LDI16 RP1,0x0010 ; render.c:406      LDI16 RP1,16
.org 0x324C
    SUB16 RP3,RP1 ; render.c:407      SUB16 RP3,RP1
.org 0x324E
    LDI16 RP1,0xA000 ; render.c:408      LDI16 RP1,0xA000
.org 0x3252
    CMP16 RP3,RP1 ; render.c:409      CMP16 RP3,RP1
.org 0x3254
    BHS +3 ; render.c:410      BHS +3
.org 0x3256
    JMP 0x3C41 ; render.c:411      JMP __frame_fault
.org 0x3259
    LDS16 RP0,[SP+10] ; render.c:412      LDS16 RP0,[SP+10]
.org 0x325C
    STXI16 [RP3+0],RP0 ; render.c:413      STXI16 [RP3+0],RP0
.org 0x325F
    LDS16 RP0,[SP+8] ; render.c:414      LDS16 RP0,[SP+8]
.org 0x3262
    STXI16 [RP3+2],RP0 ; render.c:415      STXI16 [RP3+2],RP0
.org 0x3265
    LDS16 RP0,[SP+6] ; render.c:416      LDS16 RP0,[SP+6]
.org 0x3268
    STXI16 [RP3+4],RP0 ; render.c:417      STXI16 [RP3+4],RP0
.org 0x326B
    LDS16 RP0,[SP+4] ; render.c:418      LDS16 RP0,[SP+4]
.org 0x326E
    STXI16 [RP3+6],RP0 ; render.c:419      STXI16 [RP3+6],RP0
.org 0x3271
    LDS16 RP0,[SP+2] ; render.c:420      LDS16 RP0,[SP+2]
.org 0x3274
    STXI [RP3+8],R0 ; render.c:421      STXI [RP3+8],R0
.org 0x3277
    LDXI R0,[RP3+8] ; render.c:426      LDXI R0,[RP3+8]
.org 0x327A
    LDI R1,0x00 ; render.c:427      LDI R1,0
.org 0x327D
    OR R0,R1 ; render.c:428      OR R0,R1
.org 0x327F
    BEQ +6 ; render.c:429      BEQ L_50
.org 0x3281
    LDI16 RP0,0x0003 ; render.c:431      LDI16 RP0,0x0003
.org 0x3285
    JR +4 ; render.c:432      JR L_51
.org 0x3287
    LDI16 RP0,0x0004 ; render.c:434      LDI16 RP0,0x0004
.org 0x328B
    LDI R1,0x00 ; render.c:436      LDI R1,0
.org 0x328E
    STXI [RP3+9],R0 ; render.c:437      STXI [RP3+9],R0
.org 0x3291
    LDXI R0,[RP3+8] ; render.c:438      LDXI R0,[RP3+8]
.org 0x3294
    LDI R1,0x00 ; render.c:439      LDI R1,0
.org 0x3297
    OR R0,R1 ; render.c:440      OR R0,R1
.org 0x3299
    BEQ +6 ; render.c:441      BEQ L_52
.org 0x329B
    LDI16 RP0,0x0004 ; render.c:443      LDI16 RP0,0x0004
.org 0x329F
    JR +4 ; render.c:444      JR L_53
.org 0x32A1
    LDI16 RP0,0x0003 ; render.c:446      LDI16 RP0,0x0003
.org 0x32A5
    LDI R1,0x00 ; render.c:448      LDI R1,0
.org 0x32A8
    STXI [RP3+10],R0 ; render.c:449      STXI [RP3+10],R0
.org 0x32AB
    LDXI16 RP0,[RP3+0] ; render.c:451      LDXI16 RP0,[RP3+0]
.org 0x32AE
    PUSH16 RP0 ; render.c:452      PUSH16 RP0
.org 0x32B0
    LDXI16 RP0,[RP3+2] ; render.c:453      LDXI16 RP0,[RP3+2]
.org 0x32B3
    PUSH16 RP0 ; render.c:454      PUSH16 RP0
.org 0x32B5
    LDXI16 RP0,[RP3+4] ; render.c:455      LDXI16 RP0,[RP3+4]
.org 0x32B8
    PUSH16 RP0 ; render.c:456      PUSH16 RP0
.org 0x32BA
    LDXI16 RP0,[RP3+6] ; render.c:457      LDXI16 RP0,[RP3+6]
.org 0x32BD
    PUSH16 RP0 ; render.c:458      PUSH16 RP0
.org 0x32BF
    LDI16 RP0,0x0002 ; render.c:459      LDI16 RP0,0x0002
.org 0x32C3
    LDI R1,0x00 ; render.c:460      LDI R1,0
.org 0x32C6
    PUSH16 RP0 ; render.c:461      PUSH16 RP0
.org 0x32C8
    CALL 0x2FE0 ; render.c:462      CALL c_66696C6C
.org 0x32CB
    ADJSP +10 ; render.c:463      ADJSP +10
.org 0x32CD
    LDXI16 RP0,[RP3+0] ; render.c:464      LDXI16 RP0,[RP3+0]
.org 0x32D0
    PUSH16 RP0 ; render.c:465      PUSH16 RP0
.org 0x32D2
    LDXI16 RP0,[RP3+2] ; render.c:466      LDXI16 RP0,[RP3+2]
.org 0x32D5
    PUSH16 RP0 ; render.c:467      PUSH16 RP0
.org 0x32D7
    LDXI16 RP0,[RP3+4] ; render.c:468      LDXI16 RP0,[RP3+4]
.org 0x32DA
    PUSH16 RP0 ; render.c:469      PUSH16 RP0
.org 0x32DC
    LDI16 RP0,0x0001 ; render.c:470      LDI16 RP0,0x0001
.org 0x32E0
    PUSH16 RP0 ; render.c:471      PUSH16 RP0
.org 0x32E2
    LDXI R0,[RP3+9] ; render.c:472      LDXI R0,[RP3+9]
.org 0x32E5
    LDI R1,0x00 ; render.c:473      LDI R1,0
.org 0x32E8
    LDI R1,0x00 ; render.c:474      LDI R1,0
.org 0x32EB
    PUSH16 RP0 ; render.c:475      PUSH16 RP0
.org 0x32ED
    CALL 0x2FE0 ; render.c:476      CALL c_66696C6C
.org 0x32F0
    ADJSP +10 ; render.c:477      ADJSP +10
.org 0x32F2
    LDXI16 RP0,[RP3+0] ; render.c:478      LDXI16 RP0,[RP3+0]
.org 0x32F5
    PUSH16 RP0 ; render.c:479      PUSH16 RP0
.org 0x32F7
    LDXI16 RP0,[RP3+2] ; render.c:480      LDXI16 RP0,[RP3+2]
.org 0x32FA
    PUSH16 RP0 ; render.c:481      PUSH16 RP0
.org 0x32FC
    LDI16 RP0,0x0002 ; render.c:482      LDI16 RP0,0x0002
.org 0x3300
    PUSH16 RP0 ; render.c:483      PUSH16 RP0
.org 0x3302
    LDXI16 RP0,[RP3+6] ; render.c:484      LDXI16 RP0,[RP3+6]
.org 0x3305
    PUSH16 RP0 ; render.c:485      PUSH16 RP0
.org 0x3307
    LDXI R0,[RP3+9] ; render.c:486      LDXI R0,[RP3+9]
.org 0x330A
    LDI R1,0x00 ; render.c:487      LDI R1,0
.org 0x330D
    LDI R1,0x00 ; render.c:488      LDI R1,0
.org 0x3310
    PUSH16 RP0 ; render.c:489      PUSH16 RP0
.org 0x3312
    CALL 0x2FE0 ; render.c:490      CALL c_66696C6C
.org 0x3315
    ADJSP +10 ; render.c:491      ADJSP +10
.org 0x3317
    LDXI16 RP0,[RP3+0] ; render.c:492      LDXI16 RP0,[RP3+0]
.org 0x331A
    LDXI16 RP1,[RP3+4] ; render.c:493      LDXI16 RP1,[RP3+4]
.org 0x331D
    ADD16 RP0,RP1 ; render.c:494      ADD16 RP0,RP1
.org 0x331F
    DEC16 RP0 ; render.c:495      DEC16 RP0
.org 0x3321
    DEC16 RP0 ; render.c:496      DEC16 RP0
.org 0x3323
    PUSH16 RP0 ; render.c:497      PUSH16 RP0
.org 0x3325
    LDXI16 RP0,[RP3+2] ; render.c:498      LDXI16 RP0,[RP3+2]
.org 0x3328
    PUSH16 RP0 ; render.c:499      PUSH16 RP0
.org 0x332A
    LDI16 RP0,0x0002 ; render.c:500      LDI16 RP0,0x0002
.org 0x332E
    PUSH16 RP0 ; render.c:501      PUSH16 RP0
.org 0x3330
    LDXI16 RP0,[RP3+6] ; render.c:502      LDXI16 RP0,[RP3+6]
.org 0x3333
    PUSH16 RP0 ; render.c:503      PUSH16 RP0
.org 0x3335
    LDXI R0,[RP3+10] ; render.c:504      LDXI R0,[RP3+10]
.org 0x3338
    LDI R1,0x00 ; render.c:505      LDI R1,0
.org 0x333B
    LDI R1,0x00 ; render.c:506      LDI R1,0
.org 0x333E
    PUSH16 RP0 ; render.c:507      PUSH16 RP0
.org 0x3340
    CALL 0x2FE0 ; render.c:508      CALL c_66696C6C
.org 0x3343
    ADJSP +10 ; render.c:509      ADJSP +10
.org 0x3345
    LDXI16 RP0,[RP3+0] ; render.c:510      LDXI16 RP0,[RP3+0]
.org 0x3348
    PUSH16 RP0 ; render.c:511      PUSH16 RP0
.org 0x334A
    LDXI16 RP0,[RP3+2] ; render.c:512      LDXI16 RP0,[RP3+2]
.org 0x334D
    LDXI16 RP1,[RP3+6] ; render.c:513      LDXI16 RP1,[RP3+6]
.org 0x3350
    ADD16 RP0,RP1 ; render.c:514      ADD16 RP0,RP1
.org 0x3352
    DEC16 RP0 ; render.c:515      DEC16 RP0
.org 0x3354
    PUSH16 RP0 ; render.c:516      PUSH16 RP0
.org 0x3356
    LDXI16 RP0,[RP3+4] ; render.c:517      LDXI16 RP0,[RP3+4]
.org 0x3359
    PUSH16 RP0 ; render.c:518      PUSH16 RP0
.org 0x335B
    LDI16 RP0,0x0001 ; render.c:519      LDI16 RP0,0x0001
.org 0x335F
    PUSH16 RP0 ; render.c:520      PUSH16 RP0
.org 0x3361
    LDXI R0,[RP3+10] ; render.c:521      LDXI R0,[RP3+10]
.org 0x3364
    LDI R1,0x00 ; render.c:522      LDI R1,0
.org 0x3367
    LDI R1,0x00 ; render.c:523      LDI R1,0
.org 0x336A
    PUSH16 RP0 ; render.c:524      PUSH16 RP0
.org 0x336C
    CALL 0x2FE0 ; render.c:525      CALL c_66696C6C
.org 0x336F
    ADJSP +10 ; render.c:526      ADJSP +10
.org 0x3371
    LDI16 RP0,0x0000 ; render.c:528      LDI16 RP0,0
.org 0x3375
    LDI16 RP1,0x0010 ; render.c:530      LDI16 RP1,16
.org 0x3379
    ADD16 RP3,RP1 ; render.c:531      ADD16 RP3,RP1
.org 0x337B
    RET ; render.c:532      RET
.org 0x337C
    LDI16 RP1,0x0016 ; render.c:536      LDI16 RP1,22
.org 0x3380
    SUB16 RP3,RP1 ; render.c:537      SUB16 RP3,RP1
.org 0x3382
    LDI16 RP1,0xA000 ; render.c:538      LDI16 RP1,0xA000
.org 0x3386
    CMP16 RP3,RP1 ; render.c:539      CMP16 RP3,RP1
.org 0x3388
    BHS +3 ; render.c:540      BHS +3
.org 0x338A
    JMP 0x3C41 ; render.c:541      JMP __frame_fault
.org 0x338D
    LDS16 RP0,[SP+10] ; render.c:542      LDS16 RP0,[SP+10]
.org 0x3390
    STXI16 [RP3+0],RP0 ; render.c:543      STXI16 [RP3+0],RP0
.org 0x3393
    LDS16 RP0,[SP+8] ; render.c:544      LDS16 RP0,[SP+8]
.org 0x3396
    STXI16 [RP3+2],RP0 ; render.c:545      STXI16 [RP3+2],RP0
.org 0x3399
    LDS16 RP0,[SP+6] ; render.c:546      LDS16 RP0,[SP+6]
.org 0x339C
    STXI16 [RP3+4],RP0 ; render.c:547      STXI16 [RP3+4],RP0
.org 0x339F
    LDS16 RP0,[SP+4] ; render.c:548      LDS16 RP0,[SP+4]
.org 0x33A2
    STXI [RP3+6],R0 ; render.c:549      STXI [RP3+6],R0
.org 0x33A5
    LDS16 RP0,[SP+2] ; render.c:550      LDS16 RP0,[SP+2]
.org 0x33A8
    STXI [RP3+7],R0 ; render.c:551      STXI [RP3+7],R0
.org 0x33AB
    LDXI16 RP0,[RP3+2] ; render.c:564      LDXI16 RP0,[RP3+2]
.org 0x33AE
    LDI16 RP1,0x0008 ; render.c:565      LDI16 RP1,0x0008
.org 0x33B2
    ADD16 RP0,RP1 ; render.c:566      ADD16 RP0,RP1
.org 0x33B4
    LD16 RP1,[0x84DD] ; render.c:567      LD16 RP1,[c_637930]
.org 0x33B8
    CMP16 RP0,RP1 ; render.c:568      CMP16 RP0,RP1
.org 0x33BA
    BLE +31 ; render.c:569      BLE L_69
.org 0x33BC
    LDXI16 RP0,[RP3+2] ; render.c:571      LDXI16 RP0,[RP3+2]
.org 0x33BF
    LD16 RP1,[0x84E1] ; render.c:572      LD16 RP1,[c_637931]
.org 0x33C3
    CMP16 RP0,RP1 ; render.c:573      CMP16 RP0,RP1
.org 0x33C5
    LDI16 RP0,0x0001 ; render.c:574      LDI16 RP0,1
.org 0x33C9
    BGE +4 ; render.c:575      BGE +4
.org 0x33CB
    LDI16 RP0,0x0000 ; render.c:576      LDI16 RP0,0
.org 0x33CF
    OR R0,R1 ; render.c:577      OR R0,R1
.org 0x33D1
    LDI16 RP0,0x0000 ; render.c:578      LDI16 RP0,0
.org 0x33D5
    BEQ +2 ; render.c:579      BEQ +2
.org 0x33D7
    INC16 RP0 ; render.c:580      INC16 RP0
.org 0x33D9
    JR +4 ; render.c:581      JR L_70
.org 0x33DB
    LDI16 RP0,0x0001 ; render.c:583      LDI16 RP0,1
.org 0x33DF
    OR R0,R1 ; render.c:585      OR R0,R1
.org 0x33E1
    BEQ +7 ; render.c:586      BEQ L_67
.org 0x33E3
    LDI16 RP0,0x0000 ; render.c:588      LDI16 RP0,0
.org 0x33E7
    JMP 0x3663 ; render.c:589      JMP L_54
.org 0x33EA
    LDI16 RP0,0xF107 ; render.c:592      LDI16 RP0,0xF107
.org 0x33EE
    PUSH16 RP0 ; render.c:593      PUSH16 RP0
.org 0x33F0
    LDI16 RP0,0x0001 ; render.c:594      LDI16 RP0,0x0001
.org 0x33F4
    LDI R1,0x00 ; render.c:595      LDI R1,0
.org 0x33F7
    POP16 RP1 ; render.c:596      POP16 RP1
.org 0x33F9
    STX [RP1],R0 ; render.c:597      STX [RP1],R0
.org 0x33FB
    LDXI16 RP0,[RP3+4] ; render.c:600      LDXI16 RP0,[RP3+4]
.org 0x33FE
    LDX R0,[RP0] ; render.c:601      LDX R0,[RP0]
.org 0x3400
    LDI R1,0x00 ; render.c:602      LDI R1,0
.org 0x3403
    OR R0,R1 ; render.c:603      OR R0,R1
.org 0x3405
    BEQ +31 ; render.c:604      BEQ L_75
.org 0x3407
    LDXI16 RP0,[RP3+0] ; render.c:606      LDXI16 RP0,[RP3+0]
.org 0x340A
    LD16 RP1,[0x84DF] ; render.c:607      LD16 RP1,[c_637831]
.org 0x340E
    CMP16 RP0,RP1 ; render.c:608      CMP16 RP0,RP1
.org 0x3410
    LDI16 RP0,0x0001 ; render.c:609      LDI16 RP0,1
.org 0x3414
    BLT +4 ; render.c:610      BLT +4
.org 0x3416
    LDI16 RP0,0x0000 ; render.c:611      LDI16 RP0,0
.org 0x341A
    OR R0,R1 ; render.c:612      OR R0,R1
.org 0x341C
    LDI16 RP0,0x0000 ; render.c:613      LDI16 RP0,0
.org 0x3420
    BEQ +2 ; render.c:614      BEQ +2
.org 0x3422
    INC16 RP0 ; render.c:615      INC16 RP0
.org 0x3424
    JR +4 ; render.c:616      JR L_76
.org 0x3426
    LDI16 RP0,0x0000 ; render.c:618      LDI16 RP0,0
.org 0x342A
    OR R0,R1 ; render.c:620      OR R0,R1
.org 0x342C
    BNE +3 ; render.c:621      BNE +3
.org 0x342E
    JMP 0x365F ; render.c:622      JMP L_74
.org 0x3431
    LDXI16 RP0,[RP3+4] ; render.c:624      LDXI16 RP0,[RP3+4]
.org 0x3434
    MOV16 RP2,RP0 ; render.c:625      MOV16 RP2,RP0
.org 0x3436
    INC16 RP0 ; render.c:626      INC16 RP0
.org 0x3438
    STXI16 [RP3+4],RP0 ; render.c:627      STXI16 [RP3+4],RP0
.org 0x343B
    MOV16 RP0,RP2 ; render.c:628      MOV16 RP0,RP2
.org 0x343D
    LDX R0,[RP0] ; render.c:629      LDX R0,[RP0]
.org 0x343F
    LDI R1,0x00 ; render.c:630      LDI R1,0
.org 0x3442
    LDI R1,0x00 ; render.c:631      LDI R1,0
.org 0x3445
    LDI R1,0x00 ; render.c:632      LDI R1,0
.org 0x3448
    STXI [RP3+8],R0 ; render.c:633      STXI [RP3+8],R0
.org 0x344B
    LDXI R0,[RP3+8] ; render.c:634      LDXI R0,[RP3+8]
.org 0x344E
    LDI R1,0x00 ; render.c:635      LDI R1,0
.org 0x3451
    LDI16 RP1,0x007F ; render.c:636      LDI16 RP1,0x007F
.org 0x3455
    CMP16 RP0,RP1 ; render.c:637      CMP16 RP0,RP1
.org 0x3457
    BLE +10 ; render.c:638      BLE L_78
.org 0x3459
    LDI16 RP0,0x003F ; render.c:640      LDI16 RP0,0x003F
.org 0x345D
    LDI R1,0x00 ; render.c:641      LDI R1,0
.org 0x3460
    STXI [RP3+8],R0 ; render.c:642      STXI [RP3+8],R0
.org 0x3463
    LDXI R0,[RP3+8] ; render.c:644      LDXI R0,[RP3+8]
.org 0x3466
    LDI R1,0x00 ; render.c:645      LDI R1,0
.org 0x3469
    SHL R0 ; render.c:646      SHL R0
.org 0x346B
    RCL R1 ; render.c:647      RCL R1
.org 0x346D
    SHL R0 ; render.c:648      SHL R0
.org 0x346F
    RCL R1 ; render.c:649      RCL R1
.org 0x3471
    SHL R0 ; render.c:650      SHL R0
.org 0x3473
    RCL R1 ; render.c:651      RCL R1
.org 0x3475
    STXI16 [RP3+14],RP0 ; render.c:652      STXI16 [RP3+14],RP0
.org 0x3478
    LDXI16 RP0,[RP3+0] ; render.c:654      LDXI16 RP0,[RP3+0]
.org 0x347B
    LDI16 RP1,0x0006 ; render.c:655      LDI16 RP1,0x0006
.org 0x347F
    ADD16 RP0,RP1 ; render.c:656      ADD16 RP0,RP1
.org 0x3481
    LD16 RP1,[0x84DB] ; render.c:657      LD16 RP1,[c_637830]
.org 0x3485
    CMP16 RP0,RP1 ; render.c:658      CMP16 RP0,RP1
.org 0x3487
    BGT +3 ; render.c:659      BGT +3
.org 0x3489
    JMP 0x3650 ; render.c:660      JMP L_80
.org 0x348C
    LDI16 RP0,0x0000 ; render.c:661      LDI16 RP0,0x0000
.org 0x3490
    LDI R1,0x00 ; render.c:662      LDI R1,0
.org 0x3493
    STXI [RP3+10],R0 ; render.c:663      STXI [RP3+10],R0
.org 0x3496
    LDXI R0,[RP3+10] ; render.c:665      LDXI R0,[RP3+10]
.org 0x3499
    LDI R1,0x00 ; render.c:666      LDI R1,0
.org 0x349C
    LDI16 RP1,0x0008 ; render.c:667      LDI16 RP1,0x0008
.org 0x34A0
    CMP16 RP0,RP1 ; render.c:668      CMP16 RP0,RP1
.org 0x34A2
    BLT +3 ; render.c:669      BLT +3
.org 0x34A4
    JMP 0x3650 ; render.c:670      JMP L_86
.org 0x34A7
    LDXI16 RP0,[RP3+2] ; render.c:672      LDXI16 RP0,[RP3+2]
.org 0x34AA
    LDXI R2,[RP3+10] ; render.c:673      LDXI R2,[RP3+10]
.org 0x34AD
    LDI R3,0x00 ; render.c:674      LDI R3,0
.org 0x34B0
    ADD16 RP0,RP1 ; render.c:675      ADD16 RP0,RP1
.org 0x34B2
    STXI16 [RP3+20],RP0 ; render.c:676      STXI16 [RP3+20],RP0
.org 0x34B5
    LDXI16 RP0,[RP3+20] ; render.c:677      LDXI16 RP0,[RP3+20]
.org 0x34B8
    LD16 RP1,[0x84DD] ; render.c:678      LD16 RP1,[c_637930]
.org 0x34BC
    CMP16 RP0,RP1 ; render.c:679      CMP16 RP0,RP1
.org 0x34BE
    BLT +31 ; render.c:680      BLT L_90
.org 0x34C0
    LDXI16 RP0,[RP3+20] ; render.c:682      LDXI16 RP0,[RP3+20]
.org 0x34C3
    LD16 RP1,[0x84E1] ; render.c:683      LD16 RP1,[c_637931]
.org 0x34C7
    CMP16 RP0,RP1 ; render.c:684      CMP16 RP0,RP1
.org 0x34C9
    LDI16 RP0,0x0001 ; render.c:685      LDI16 RP0,1
.org 0x34CD
    BGE +4 ; render.c:686      BGE +4
.org 0x34CF
    LDI16 RP0,0x0000 ; render.c:687      LDI16 RP0,0
.org 0x34D3
    OR R0,R1 ; render.c:688      OR R0,R1
.org 0x34D5
    LDI16 RP0,0x0000 ; render.c:689      LDI16 RP0,0
.org 0x34D9
    BEQ +2 ; render.c:690      BEQ +2
.org 0x34DB
    INC16 RP0 ; render.c:691      INC16 RP0
.org 0x34DD
    JR +4 ; render.c:692      JR L_91
.org 0x34DF
    LDI16 RP0,0x0001 ; render.c:694      LDI16 RP0,1
.org 0x34E3
    OR R0,R1 ; render.c:696      OR R0,R1
.org 0x34E5
    BEQ +3 ; render.c:697      BEQ L_88
.org 0x34E7
    JMP 0x363B ; render.c:699      JMP L_85
.org 0x34EA
    LDI16 RP0,0x8010 ; render.c:702      LDI16 RP0,c_666F6E74
.org 0x34EE
    PUSH16 RP0 ; render.c:703      PUSH16 RP0
.org 0x34F0
    LDXI16 RP0,[RP3+14] ; render.c:704      LDXI16 RP0,[RP3+14]
.org 0x34F3
    LDXI R2,[RP3+10] ; render.c:705      LDXI R2,[RP3+10]
.org 0x34F6
    LDI R3,0x00 ; render.c:706      LDI R3,0
.org 0x34F9
    ADD16 RP0,RP1 ; render.c:707      ADD16 RP0,RP1
.org 0x34FB
    MOV16 RP1,RP0 ; render.c:708      MOV16 RP1,RP0
.org 0x34FD
    POP16 RP0 ; render.c:709      POP16 RP0
.org 0x34FF
    ADD16 RP0,RP1 ; render.c:710      ADD16 RP0,RP1
.org 0x3501
    LDX R0,[RP0] ; render.c:711      LDX R0,[RP0]
.org 0x3503
    LDI R1,0x00 ; render.c:712      LDI R1,0
.org 0x3506
    LDI R1,0x00 ; render.c:713      LDI R1,0
.org 0x3509
    STXI [RP3+9],R0 ; render.c:714      STXI [RP3+9],R0
.org 0x350C
    LDXI16 RP0,[RP3+20] ; render.c:715      LDXI16 RP0,[RP3+20]
.org 0x350F
    LDI16 RP1,0x00A0 ; render.c:716      LDI16 RP1,0x00A0
.org 0x3513
    CALL 0x3C44 ; render.c:717      CALL __mul
.org 0x3516
    PUSH16 RP0 ; render.c:718      PUSH16 RP0
.org 0x3518
    LDXI16 RP0,[RP3+0] ; render.c:719      LDXI16 RP0,[RP3+0]
.org 0x351B
    SAR R1 ; render.c:720      SAR R1
.org 0x351D
    RCR R0 ; render.c:721      RCR R0
.org 0x351F
    MOV16 RP1,RP0 ; render.c:722      MOV16 RP1,RP0
.org 0x3521
    POP16 RP0 ; render.c:723      POP16 RP0
.org 0x3523
    ADD16 RP0,RP1 ; render.c:724      ADD16 RP0,RP1
.org 0x3525
    STXI16 [RP3+16],RP0 ; render.c:725      STXI16 [RP3+16],RP0
.org 0x3528
    LDI16 RP0,0x0000 ; render.c:727      LDI16 RP0,0x0000
.org 0x352C
    LDI R1,0x00 ; render.c:728      LDI R1,0
.org 0x352F
    STXI [RP3+13],R0 ; render.c:729      STXI [RP3+13],R0
.org 0x3532
    LDXI R0,[RP3+13] ; render.c:731      LDXI R0,[RP3+13]
.org 0x3535
    LDI R1,0x00 ; render.c:732      LDI R1,0
.org 0x3538
    LDI16 RP1,0x0003 ; render.c:733      LDI16 RP1,0x0003
.org 0x353C
    CMP16 RP0,RP1 ; render.c:734      CMP16 RP0,RP1
.org 0x353E
    BLT +3 ; render.c:735      BLT +3
.org 0x3540
    JMP 0x363B ; render.c:736      JMP L_95
.org 0x3543
    LDXI16 RP0,[RP3+0] ; render.c:737      LDXI16 RP0,[RP3+0]
.org 0x3546
    PUSH16 RP0 ; render.c:738      PUSH16 RP0
.org 0x3548
    LDXI R0,[RP3+13] ; render.c:739      LDXI R0,[RP3+13]
.org 0x354B
    LDI R1,0x00 ; render.c:740      LDI R1,0
.org 0x354E
    SHL R0 ; render.c:741      SHL R0
.org 0x3550
    RCL R1 ; render.c:742      RCL R1
.org 0x3552
    MOV16 RP1,RP0 ; render.c:743      MOV16 RP1,RP0
.org 0x3554
    POP16 RP0 ; render.c:744      POP16 RP0
.org 0x3556
    ADD16 RP0,RP1 ; render.c:745      ADD16 RP0,RP1
.org 0x3558
    STXI16 [RP3+18],RP0 ; render.c:746      STXI16 [RP3+18],RP0
.org 0x355B
    LDXI16 RP0,[RP3+18] ; render.c:747      LDXI16 RP0,[RP3+18]
.org 0x355E
    LD16 RP1,[0x84DB] ; render.c:748      LD16 RP1,[c_637830]
.org 0x3562
    CMP16 RP0,RP1 ; render.c:749      CMP16 RP0,RP1
.org 0x3564
    BLT +31 ; render.c:750      BLT L_99
.org 0x3566
    LDXI16 RP0,[RP3+18] ; render.c:752      LDXI16 RP0,[RP3+18]
.org 0x3569
    LD16 RP1,[0x84DF] ; render.c:753      LD16 RP1,[c_637831]
.org 0x356D
    CMP16 RP0,RP1 ; render.c:754      CMP16 RP0,RP1
.org 0x356F
    LDI16 RP0,0x0001 ; render.c:755      LDI16 RP0,1
.org 0x3573
    BLT +4 ; render.c:756      BLT +4
.org 0x3575
    LDI16 RP0,0x0000 ; render.c:757      LDI16 RP0,0
.org 0x3579
    OR R0,R1 ; render.c:758      OR R0,R1
.org 0x357B
    LDI16 RP0,0x0000 ; render.c:759      LDI16 RP0,0
.org 0x357F
    BEQ +2 ; render.c:760      BEQ +2
.org 0x3581
    INC16 RP0 ; render.c:761      INC16 RP0
.org 0x3583
    JR +4 ; render.c:762      JR L_100
.org 0x3585
    LDI16 RP0,0x0000 ; render.c:764      LDI16 RP0,0
.org 0x3589
    OR R0,R1 ; render.c:766      OR R0,R1
.org 0x358B
    BNE +3 ; render.c:767      BNE +3
.org 0x358D
    JMP 0x3612 ; render.c:768      JMP L_97
.org 0x3590
    LDXI R0,[RP3+9] ; render.c:770      LDXI R0,[RP3+9]
.org 0x3593
    LDI R1,0x00 ; render.c:771      LDI R1,0
.org 0x3596
    ANDI R0,0x40 ; render.c:772      ANDI R0,64
.org 0x3599
    LDI R1,0x00 ; render.c:773      LDI R1,0
.org 0x359C
    OR R0,R1 ; render.c:774      OR R0,R1
.org 0x359E
    BEQ +8 ; render.c:775      BEQ L_102
.org 0x35A0
    LDXI R0,[RP3+6] ; render.c:777      LDXI R0,[RP3+6]
.org 0x35A3
    LDI R1,0x00 ; render.c:778      LDI R1,0
.org 0x35A6
    JR +6 ; render.c:779      JR L_103
.org 0x35A8
    LDXI R0,[RP3+7] ; render.c:781      LDXI R0,[RP3+7]
.org 0x35AB
    LDI R1,0x00 ; render.c:782      LDI R1,0
.org 0x35AE
    LDI R1,0x00 ; render.c:784      LDI R1,0
.org 0x35B1
    STXI [RP3+11],R0 ; render.c:785      STXI [RP3+11],R0
.org 0x35B4
    LDXI R0,[RP3+9] ; render.c:786      LDXI R0,[RP3+9]
.org 0x35B7
    LDI R1,0x00 ; render.c:787      LDI R1,0
.org 0x35BA
    ANDI R0,0x20 ; render.c:788      ANDI R0,32
.org 0x35BD
    LDI R1,0x00 ; render.c:789      LDI R1,0
.org 0x35C0
    OR R0,R1 ; render.c:790      OR R0,R1
.org 0x35C2
    BEQ +8 ; render.c:791      BEQ L_104
.org 0x35C4
    LDXI R0,[RP3+6] ; render.c:793      LDXI R0,[RP3+6]
.org 0x35C7
    LDI R1,0x00 ; render.c:794      LDI R1,0
.org 0x35CA
    JR +6 ; render.c:795      JR L_105
.org 0x35CC
    LDXI R0,[RP3+7] ; render.c:797      LDXI R0,[RP3+7]
.org 0x35CF
    LDI R1,0x00 ; render.c:798      LDI R1,0
.org 0x35D2
    LDI R1,0x00 ; render.c:800      LDI R1,0
.org 0x35D5
    STXI [RP3+12],R0 ; render.c:801      STXI [RP3+12],R0
.org 0x35D8
    LDXI16 RP0,[RP3+16] ; render.c:802      LDXI16 RP0,[RP3+16]
.org 0x35DB
    LDXI R2,[RP3+13] ; render.c:803      LDXI R2,[RP3+13]
.org 0x35DE
    LDI R3,0x00 ; render.c:804      LDI R3,0
.org 0x35E1
    ADD16 RP0,RP1 ; render.c:805      ADD16 RP0,RP1
.org 0x35E3
    PUSH16 RP0 ; render.c:806      PUSH16 RP0
.org 0x35E5
    CALL 0x3BF7 ; render.c:807      CALL fn_address_83
.org 0x35E8
    ADJSP +2 ; render.c:808      ADJSP +2
.org 0x35EA
    LDI16 RP0,0xF106 ; render.c:809      LDI16 RP0,0xF106
.org 0x35EE
    PUSH16 RP0 ; render.c:810      PUSH16 RP0
.org 0x35F0
    LDXI R0,[RP3+11] ; render.c:811      LDXI R0,[RP3+11]
.org 0x35F3
    LDI R1,0x00 ; render.c:812      LDI R1,0
.org 0x35F6
    LDI R2,0x04 ; render.c:813      LDI R2,4
.org 0x35F9
    SHL R0 ; render.c:815      SHL R0
.org 0x35FB
    RCL R1 ; render.c:816      RCL R1
.org 0x35FD
    DEC R2 ; render.c:817      DEC R2
.org 0x35FF
    BNE -8 ; render.c:818      BNE L_106
.org 0x3601
    LDXI R2,[RP3+12] ; render.c:819      LDXI R2,[RP3+12]
.org 0x3604
    LDI R3,0x00 ; render.c:820      LDI R3,0
.org 0x3607
    OR R0,R2 ; render.c:821      OR R0,R2
.org 0x3609
    OR R1,R3 ; render.c:822      OR R1,R3
.org 0x360B
    LDI R1,0x00 ; render.c:823      LDI R1,0
.org 0x360E
    POP16 RP1 ; render.c:824      POP16 RP1
.org 0x3610
    STX [RP1],R0 ; render.c:825      STX [RP1],R0
.org 0x3612
    LDXI R0,[RP3+9] ; render.c:829      LDXI R0,[RP3+9]
.org 0x3615
    LDI R1,0x00 ; render.c:830      LDI R1,0
.org 0x3618
    SHL R0 ; render.c:831      SHL R0
.org 0x361A
    RCL R1 ; render.c:832      RCL R1
.org 0x361C
    SHL R0 ; render.c:833      SHL R0
.org 0x361E
    RCL R1 ; render.c:834      RCL R1
.org 0x3620
    LDI R1,0x00 ; render.c:835      LDI R1,0
.org 0x3623
    STXI [RP3+9],R0 ; render.c:836      STXI [RP3+9],R0
.org 0x3626
    LDXI R0,[RP3+13] ; render.c:840      LDXI R0,[RP3+13]
.org 0x3629
    LDI R1,0x00 ; render.c:841      LDI R1,0
.org 0x362C
    MOV16 RP2,RP0 ; render.c:842      MOV16 RP2,RP0
.org 0x362E
    INC16 RP0 ; render.c:843      INC16 RP0
.org 0x3630
    LDI R1,0x00 ; render.c:844      LDI R1,0
.org 0x3633
    STXI [RP3+13],R0 ; render.c:845      STXI [RP3+13],R0
.org 0x3636
    MOV16 RP0,RP2 ; render.c:846      MOV16 RP0,RP2
.org 0x3638
    JMP 0x3532 ; render.c:847      JMP L_93
.org 0x363B
    LDXI R0,[RP3+10] ; render.c:853      LDXI R0,[RP3+10]
.org 0x363E
    LDI R1,0x00 ; render.c:854      LDI R1,0
.org 0x3641
    MOV16 RP2,RP0 ; render.c:855      MOV16 RP2,RP0
.org 0x3643
    INC16 RP0 ; render.c:856      INC16 RP0
.org 0x3645
    LDI R1,0x00 ; render.c:857      LDI R1,0
.org 0x3648
    STXI [RP3+10],R0 ; render.c:858      STXI [RP3+10],R0
.org 0x364B
    MOV16 RP0,RP2 ; render.c:859      MOV16 RP0,RP2
.org 0x364D
    JMP 0x3496 ; render.c:860      JMP L_84
.org 0x3650
    LDXI16 RP0,[RP3+0] ; render.c:866      LDXI16 RP0,[RP3+0]
.org 0x3653
    LDI16 RP1,0x0006 ; render.c:867      LDI16 RP1,0x0006
.org 0x3657
    ADD16 RP0,RP1 ; render.c:868      ADD16 RP0,RP1
.org 0x3659
    STXI16 [RP3+0],RP0 ; render.c:869      STXI16 [RP3+0],RP0
.org 0x365C
    JMP 0x33FB ; render.c:873      JMP L_72
.org 0x365F
    LDI16 RP0,0x0000 ; render.c:877      LDI16 RP0,0
.org 0x3663
    LDI16 RP1,0x0016 ; render.c:879      LDI16 RP1,22
.org 0x3667
    ADD16 RP3,RP1 ; render.c:880      ADD16 RP3,RP1
.org 0x3669
    RET ; render.c:881      RET
.org 0x366A
    LDI16 RP1,0x0010 ; render.c:885      LDI16 RP1,16
.org 0x366E
    SUB16 RP3,RP1 ; render.c:886      SUB16 RP3,RP1
.org 0x3670
    LDI16 RP1,0xA000 ; render.c:887      LDI16 RP1,0xA000
.org 0x3674
    CMP16 RP3,RP1 ; render.c:888      CMP16 RP3,RP1
.org 0x3676
    BHS +3 ; render.c:889      BHS +3
.org 0x3678
    JMP 0x3C41 ; render.c:890      JMP __frame_fault
.org 0x367B
    LDS16 RP0,[SP+10] ; render.c:891      LDS16 RP0,[SP+10]
.org 0x367E
    STXI16 [RP3+0],RP0 ; render.c:892      STXI16 [RP3+0],RP0
.org 0x3681
    LDS16 RP0,[SP+8] ; render.c:893      LDS16 RP0,[SP+8]
.org 0x3684
    STXI16 [RP3+2],RP0 ; render.c:894      STXI16 [RP3+2],RP0
.org 0x3687
    LDS16 RP0,[SP+6] ; render.c:895      LDS16 RP0,[SP+6]
.org 0x368A
    STXI16 [RP3+4],RP0 ; render.c:896      STXI16 [RP3+4],RP0
.org 0x368D
    LDS16 RP0,[SP+4] ; render.c:897      LDS16 RP0,[SP+4]
.org 0x3690
    STXI16 [RP3+6],RP0 ; render.c:898      STXI16 [RP3+6],RP0
.org 0x3693
    LDS16 RP0,[SP+2] ; render.c:899      LDS16 RP0,[SP+2]
.org 0x3696
    STXI [RP3+8],R0 ; render.c:900      STXI [RP3+8],R0
.org 0x3699
    LDXI16 RP0,[RP3+0] ; render.c:903      LDXI16 RP0,[RP3+0]
.org 0x369C
    PUSH16 RP0 ; render.c:904      PUSH16 RP0
.org 0x369E
    LDXI16 RP0,[RP3+2] ; render.c:905      LDXI16 RP0,[RP3+2]
.org 0x36A1
    PUSH16 RP0 ; render.c:906      PUSH16 RP0
.org 0x36A3
    LDXI16 RP0,[RP3+4] ; render.c:907      LDXI16 RP0,[RP3+4]
.org 0x36A6
    PUSH16 RP0 ; render.c:908      PUSH16 RP0
.org 0x36A8
    LDI16 RP0,0x000F ; render.c:909      LDI16 RP0,0x000F
.org 0x36AC
    PUSH16 RP0 ; render.c:910      PUSH16 RP0
.org 0x36AE
    LDI16 RP0,0x0000 ; render.c:911      LDI16 RP0,0x0000
.org 0x36B2
    LDI R1,0x00 ; render.c:912      LDI R1,0
.org 0x36B5
    PUSH16 RP0 ; render.c:913      PUSH16 RP0
.org 0x36B7
    CALL 0x3248 ; render.c:914      CALL c_626576656C
.org 0x36BA
    ADJSP +10 ; render.c:915      ADJSP +10
.org 0x36BC
    LDXI R0,[RP3+8] ; render.c:916      LDXI R0,[RP3+8]
.org 0x36BF
    LDI R1,0x00 ; render.c:917      LDI R1,0
.org 0x36C2
    OR R0,R1 ; render.c:918      OR R0,R1
.org 0x36C4
    BEQ +49 ; render.c:919      BEQ L_110
.org 0x36C6
    LDXI16 RP0,[RP3+0] ; render.c:921      LDXI16 RP0,[RP3+0]
.org 0x36C9
    INC16 RP0 ; render.c:922      INC16 RP0
.org 0x36CB
    INC16 RP0 ; render.c:923      INC16 RP0
.org 0x36CD
    PUSH16 RP0 ; render.c:924      PUSH16 RP0
.org 0x36CF
    LDXI16 RP0,[RP3+2] ; render.c:925      LDXI16 RP0,[RP3+2]
.org 0x36D2
    INC16 RP0 ; render.c:926      INC16 RP0
.org 0x36D4
    INC16 RP0 ; render.c:927      INC16 RP0
.org 0x36D6
    PUSH16 RP0 ; render.c:928      PUSH16 RP0
.org 0x36D8
    LDXI16 RP0,[RP3+4] ; render.c:929      LDXI16 RP0,[RP3+4]
.org 0x36DB
    LDI16 RP1,0x0004 ; render.c:930      LDI16 RP1,0x0004
.org 0x36DF
    SUB16 RP0,RP1 ; render.c:931      SUB16 RP0,RP1
.org 0x36E1
    PUSH16 RP0 ; render.c:932      PUSH16 RP0
.org 0x36E3
    LDI16 RP0,0x000B ; render.c:933      LDI16 RP0,0x000B
.org 0x36E7
    PUSH16 RP0 ; render.c:934      PUSH16 RP0
.org 0x36E9
    LDI16 RP0,0x0006 ; render.c:935      LDI16 RP0,0x0006
.org 0x36ED
    LDI R1,0x00 ; render.c:936      LDI R1,0
.org 0x36F0
    PUSH16 RP0 ; render.c:937      PUSH16 RP0
.org 0x36F2
    CALL 0x316A ; render.c:938      CALL c_6672616D65
.org 0x36F5
    ADJSP +10 ; render.c:939      ADJSP +10
.org 0x36F7
    LDXI16 RP0,[RP3+0] ; render.c:941      LDXI16 RP0,[RP3+0]
.org 0x36FA
    LDI16 RP1,0x0006 ; render.c:942      LDI16 RP1,0x0006
.org 0x36FE
    ADD16 RP0,RP1 ; render.c:943      ADD16 RP0,RP1
.org 0x3700
    PUSH16 RP0 ; render.c:944      PUSH16 RP0
.org 0x3702
    LDXI16 RP0,[RP3+2] ; render.c:945      LDXI16 RP0,[RP3+2]
.org 0x3705
    LDI16 RP1,0x0004 ; render.c:946      LDI16 RP1,0x0004
.org 0x3709
    ADD16 RP0,RP1 ; render.c:947      ADD16 RP0,RP1
.org 0x370B
    PUSH16 RP0 ; render.c:948      PUSH16 RP0
.org 0x370D
    LDXI16 RP0,[RP3+6] ; render.c:949      LDXI16 RP0,[RP3+6]
.org 0x3710
    PUSH16 RP0 ; render.c:950      PUSH16 RP0
.org 0x3712
    LDI16 RP0,0x000A ; render.c:951      LDI16 RP0,0x000A
.org 0x3716
    LDI R1,0x00 ; render.c:952      LDI R1,0
.org 0x3719
    PUSH16 RP0 ; render.c:953      PUSH16 RP0
.org 0x371B
    LDI16 RP0,0x0002 ; render.c:954      LDI16 RP0,0x0002
.org 0x371F
    LDI R1,0x00 ; render.c:955      LDI R1,0
.org 0x3722
    PUSH16 RP0 ; render.c:956      PUSH16 RP0
.org 0x3724
    CALL 0x337C ; render.c:957      CALL c_6C6162656C
.org 0x3727
    ADJSP +10 ; render.c:958      ADJSP +10
.org 0x3729
    LDI16 RP0,0x0000 ; render.c:960      LDI16 RP0,0
.org 0x372D
    LDI16 RP1,0x0010 ; render.c:962      LDI16 RP1,16
.org 0x3731
    ADD16 RP3,RP1 ; render.c:963      ADD16 RP3,RP1
.org 0x3733
    RET ; render.c:964      RET
.org 0x3734
    LDI16 RP1,0x0010 ; render.c:968      LDI16 RP1,16
.org 0x3738
    SUB16 RP3,RP1 ; render.c:969      SUB16 RP3,RP1
.org 0x373A
    LDI16 RP1,0xA000 ; render.c:970      LDI16 RP1,0xA000
.org 0x373E
    CMP16 RP3,RP1 ; render.c:971      CMP16 RP3,RP1
.org 0x3740
    BHS +3 ; render.c:972      BHS +3
.org 0x3742
    JMP 0x3C41 ; render.c:973      JMP __frame_fault
.org 0x3745
    LDS16 RP0,[SP+12] ; render.c:974      LDS16 RP0,[SP+12]
.org 0x3748
    STXI16 [RP3+0],RP0 ; render.c:975      STXI16 [RP3+0],RP0
.org 0x374B
    LDS16 RP0,[SP+10] ; render.c:976      LDS16 RP0,[SP+10]
.org 0x374E
    STXI16 [RP3+2],RP0 ; render.c:977      STXI16 [RP3+2],RP0
.org 0x3751
    LDS16 RP0,[SP+8] ; render.c:978      LDS16 RP0,[SP+8]
.org 0x3754
    STXI16 [RP3+4],RP0 ; render.c:979      STXI16 [RP3+4],RP0
.org 0x3757
    LDS16 RP0,[SP+6] ; render.c:980      LDS16 RP0,[SP+6]
.org 0x375A
    STXI [RP3+6],R0 ; render.c:981      STXI [RP3+6],R0
.org 0x375D
    LDS16 RP0,[SP+4] ; render.c:982      LDS16 RP0,[SP+4]
.org 0x3760
    STXI [RP3+7],R0 ; render.c:983      STXI [RP3+7],R0
.org 0x3763
    LDS16 RP0,[SP+2] ; render.c:984      LDS16 RP0,[SP+2]
.org 0x3766
    STXI [RP3+8],R0 ; render.c:985      STXI [RP3+8],R0
.org 0x3769
    LDXI16 RP0,[RP3+0] ; render.c:988      LDXI16 RP0,[RP3+0]
.org 0x376C
    PUSH16 RP0 ; render.c:989      PUSH16 RP0
.org 0x376E
    LDXI16 RP0,[RP3+2] ; render.c:990      LDXI16 RP0,[RP3+2]
.org 0x3771
    PUSH16 RP0 ; render.c:991      PUSH16 RP0
.org 0x3773
    LDI16 RP0,0x000C ; render.c:992      LDI16 RP0,0x000C
.org 0x3777
    PUSH16 RP0 ; render.c:993      PUSH16 RP0
.org 0x3779
    LDI16 RP0,0x000B ; render.c:994      LDI16 RP0,0x000B
.org 0x377D
    PUSH16 RP0 ; render.c:995      PUSH16 RP0
.org 0x377F
    LDI16 RP0,0x0001 ; render.c:996      LDI16 RP0,0x0001
.org 0x3783
    LDI R1,0x00 ; render.c:997      LDI R1,0
.org 0x3786
    PUSH16 RP0 ; render.c:998      PUSH16 RP0
.org 0x3788
    CALL 0x3248 ; render.c:999      CALL c_626576656C
.org 0x378B
    ADJSP +10 ; render.c:1000      ADJSP +10
.org 0x378D
    LDXI R0,[RP3+6] ; render.c:1001      LDXI R0,[RP3+6]
.org 0x3790
    LDI R1,0x00 ; render.c:1002      LDI R1,0
.org 0x3793
    OR R0,R1 ; render.c:1003      OR R0,R1
.org 0x3795
    BEQ +109 ; render.c:1004      BEQ L_115
.org 0x3797
    LDXI R0,[RP3+8] ; render.c:1006      LDXI R0,[RP3+8]
.org 0x379A
    LDI R1,0x00 ; render.c:1007      LDI R1,0
.org 0x379D
    OR R0,R1 ; render.c:1008      OR R0,R1
.org 0x379F
    BEQ +50 ; render.c:1009      BEQ L_118
.org 0x37A1
    LDXI16 RP0,[RP3+0] ; render.c:1011      LDXI16 RP0,[RP3+0]
.org 0x37A4
    LDI16 RP1,0x0004 ; render.c:1012      LDI16 RP1,0x0004
.org 0x37A8
    ADD16 RP0,RP1 ; render.c:1013      ADD16 RP0,RP1
.org 0x37AA
    PUSH16 RP0 ; render.c:1014      PUSH16 RP0
.org 0x37AC
    LDXI16 RP0,[RP3+2] ; render.c:1015      LDXI16 RP0,[RP3+2]
.org 0x37AF
    LDI16 RP1,0x0003 ; render.c:1016      LDI16 RP1,0x0003
.org 0x37B3
    ADD16 RP0,RP1 ; render.c:1017      ADD16 RP0,RP1
.org 0x37B5
    PUSH16 RP0 ; render.c:1018      PUSH16 RP0
.org 0x37B7
    LDI16 RP0,0x0004 ; render.c:1019      LDI16 RP0,0x0004
.org 0x37BB
    PUSH16 RP0 ; render.c:1020      PUSH16 RP0
.org 0x37BD
    LDI16 RP0,0x0005 ; render.c:1021      LDI16 RP0,0x0005
.org 0x37C1
    PUSH16 RP0 ; render.c:1022      PUSH16 RP0
.org 0x37C3
    LDI16 RP0,0x0006 ; render.c:1023      LDI16 RP0,0x0006
.org 0x37C7
    LDI R1,0x00 ; render.c:1024      LDI R1,0
.org 0x37CA
    PUSH16 RP0 ; render.c:1025      PUSH16 RP0
.org 0x37CC
    CALL 0x2FE0 ; render.c:1026      CALL c_66696C6C
.org 0x37CF
    ADJSP +10 ; render.c:1027      ADJSP +10
.org 0x37D1
    JR +49 ; render.c:1028      JR L_119
.org 0x37D3
    LDXI16 RP0,[RP3+0] ; render.c:1030      LDXI16 RP0,[RP3+0]
.org 0x37D6
    LDI16 RP1,0x0004 ; render.c:1031      LDI16 RP1,0x0004
.org 0x37DA
    ADD16 RP0,RP1 ; render.c:1032      ADD16 RP0,RP1
.org 0x37DC
    PUSH16 RP0 ; render.c:1033      PUSH16 RP0
.org 0x37DE
    LDXI16 RP0,[RP3+2] ; render.c:1034      LDXI16 RP0,[RP3+2]
.org 0x37E1
    INC16 RP0 ; render.c:1035      INC16 RP0
.org 0x37E3
    INC16 RP0 ; render.c:1036      INC16 RP0
.org 0x37E5
    PUSH16 RP0 ; render.c:1037      PUSH16 RP0
.org 0x37E7
    LDI16 RP0,0x3C5D ; render.c:1038      LDI16 RP0,str_0
.org 0x37EB
    PUSH16 RP0 ; render.c:1039      PUSH16 RP0
.org 0x37ED
    LDI16 RP0,0x0006 ; render.c:1040      LDI16 RP0,0x0006
.org 0x37F1
    LDI R1,0x00 ; render.c:1041      LDI R1,0
.org 0x37F4
    PUSH16 RP0 ; render.c:1042      PUSH16 RP0
.org 0x37F6
    LDI16 RP0,0x0002 ; render.c:1043      LDI16 RP0,0x0002
.org 0x37FA
    LDI R1,0x00 ; render.c:1044      LDI R1,0
.org 0x37FD
    PUSH16 RP0 ; render.c:1045      PUSH16 RP0
.org 0x37FF
    CALL 0x337C ; render.c:1046      CALL c_6C6162656C
.org 0x3802
    ADJSP +10 ; render.c:1047      ADJSP +10
.org 0x3804
    LDXI16 RP0,[RP3+0] ; render.c:1052      LDXI16 RP0,[RP3+0]
.org 0x3807
    LDI16 RP1,0x0010 ; render.c:1053      LDI16 RP1,0x0010
.org 0x380B
    ADD16 RP0,RP1 ; render.c:1054      ADD16 RP0,RP1
.org 0x380D
    PUSH16 RP0 ; render.c:1055      PUSH16 RP0
.org 0x380F
    LDXI16 RP0,[RP3+2] ; render.c:1056      LDXI16 RP0,[RP3+2]
.org 0x3812
    INC16 RP0 ; render.c:1057      INC16 RP0
.org 0x3814
    INC16 RP0 ; render.c:1058      INC16 RP0
.org 0x3816
    PUSH16 RP0 ; render.c:1059      PUSH16 RP0
.org 0x3818
    LDXI16 RP0,[RP3+4] ; render.c:1060      LDXI16 RP0,[RP3+4]
.org 0x381B
    PUSH16 RP0 ; render.c:1061      PUSH16 RP0
.org 0x381D
    LDXI R0,[RP3+7] ; render.c:1062      LDXI R0,[RP3+7]
.org 0x3820
    LDI R1,0x00 ; render.c:1063      LDI R1,0
.org 0x3823
    OR R0,R1 ; render.c:1064      OR R0,R1
.org 0x3825
    BEQ +6 ; render.c:1065      BEQ L_120
.org 0x3827
    LDI16 RP0,0x0006 ; render.c:1067      LDI16 RP0,0x0006
.org 0x382B
    JR +4 ; render.c:1068      JR L_121
.org 0x382D
    LDI16 RP0,0x000A ; render.c:1070      LDI16 RP0,0x000A
.org 0x3831
    LDI R1,0x00 ; render.c:1072      LDI R1,0
.org 0x3834
    PUSH16 RP0 ; render.c:1073      PUSH16 RP0
.org 0x3836
    LDI16 RP0,0x0002 ; render.c:1074      LDI16 RP0,0x0002
.org 0x383A
    LDI R1,0x00 ; render.c:1075      LDI R1,0
.org 0x383D
    PUSH16 RP0 ; render.c:1076      PUSH16 RP0
.org 0x383F
    CALL 0x337C ; render.c:1077      CALL c_6C6162656C
.org 0x3842
    ADJSP +10 ; render.c:1078      ADJSP +10
.org 0x3844
    LDI16 RP0,0x0000 ; render.c:1080      LDI16 RP0,0
.org 0x3848
    LDI16 RP1,0x0010 ; render.c:1082      LDI16 RP1,16
.org 0x384C
    ADD16 RP3,RP1 ; render.c:1083      ADD16 RP3,RP1
.org 0x384E
    RET ; render.c:1084      RET
.org 0x384F
    LDI16 RP1,0x0010 ; render.c:1088      LDI16 RP1,16
.org 0x3853
    SUB16 RP3,RP1 ; render.c:1089      SUB16 RP3,RP1
.org 0x3855
    LDI16 RP1,0xA000 ; render.c:1090      LDI16 RP1,0xA000
.org 0x3859
    CMP16 RP3,RP1 ; render.c:1091      CMP16 RP3,RP1
.org 0x385B
    BHS +3 ; render.c:1092      BHS +3
.org 0x385D
    JMP 0x3C41 ; render.c:1093      JMP __frame_fault
.org 0x3860
    LDS16 RP0,[SP+10] ; render.c:1094      LDS16 RP0,[SP+10]
.org 0x3863
    STXI16 [RP3+0],RP0 ; render.c:1095      STXI16 [RP3+0],RP0
.org 0x3866
    LDS16 RP0,[SP+8] ; render.c:1096      LDS16 RP0,[SP+8]
.org 0x3869
    STXI16 [RP3+2],RP0 ; render.c:1097      STXI16 [RP3+2],RP0
.org 0x386C
    LDS16 RP0,[SP+6] ; render.c:1098      LDS16 RP0,[SP+6]
.org 0x386F
    STXI16 [RP3+4],RP0 ; render.c:1099      STXI16 [RP3+4],RP0
.org 0x3872
    LDS16 RP0,[SP+4] ; render.c:1100      LDS16 RP0,[SP+4]
.org 0x3875
    STXI [RP3+6],R0 ; render.c:1101      STXI [RP3+6],R0
.org 0x3878
    LDS16 RP0,[SP+2] ; render.c:1102      LDS16 RP0,[SP+2]
.org 0x387B
    STXI [RP3+7],R0 ; render.c:1103      STXI [RP3+7],R0
.org 0x387E
    LDXI16 RP0,[RP3+0] ; render.c:1106      LDXI16 RP0,[RP3+0]
.org 0x3881
    PUSH16 RP0 ; render.c:1107      PUSH16 RP0
.org 0x3883
    LDXI16 RP0,[RP3+2] ; render.c:1108      LDXI16 RP0,[RP3+2]
.org 0x3886
    LDI16 RP1,0x0005 ; render.c:1109      LDI16 RP1,0x0005
.org 0x388A
    ADD16 RP0,RP1 ; render.c:1110      ADD16 RP0,RP1
.org 0x388C
    PUSH16 RP0 ; render.c:1111      PUSH16 RP0
.org 0x388E
    LDXI16 RP0,[RP3+4] ; render.c:1112      LDXI16 RP0,[RP3+4]
.org 0x3891
    PUSH16 RP0 ; render.c:1113      PUSH16 RP0
.org 0x3893
    LDI16 RP0,0x0003 ; render.c:1114      LDI16 RP0,0x0003
.org 0x3897
    PUSH16 RP0 ; render.c:1115      PUSH16 RP0
.org 0x3899
    LDI16 RP0,0x0003 ; render.c:1116      LDI16 RP0,0x0003
.org 0x389D
    LDI R1,0x00 ; render.c:1117      LDI R1,0
.org 0x38A0
    PUSH16 RP0 ; render.c:1118      PUSH16 RP0
.org 0x38A2
    CALL 0x2FE0 ; render.c:1119      CALL c_66696C6C
.org 0x38A5
    ADJSP +10 ; render.c:1120      ADJSP +10
.org 0x38A7
    LDXI16 RP0,[RP3+0] ; render.c:1121      LDXI16 RP0,[RP3+0]
.org 0x38AA
    PUSH16 RP0 ; render.c:1122      PUSH16 RP0
.org 0x38AC
    LDXI16 RP0,[RP3+2] ; render.c:1123      LDXI16 RP0,[RP3+2]
.org 0x38AF
    LDI16 RP1,0x0008 ; render.c:1124      LDI16 RP1,0x0008
.org 0x38B3
    ADD16 RP0,RP1 ; render.c:1125      ADD16 RP0,RP1
.org 0x38B5
    PUSH16 RP0 ; render.c:1126      PUSH16 RP0
.org 0x38B7
    LDXI16 RP0,[RP3+4] ; render.c:1127      LDXI16 RP0,[RP3+4]
.org 0x38BA
    PUSH16 RP0 ; render.c:1128      PUSH16 RP0
.org 0x38BC
    LDI16 RP0,0x0001 ; render.c:1129      LDI16 RP0,0x0001
.org 0x38C0
    PUSH16 RP0 ; render.c:1130      PUSH16 RP0
.org 0x38C2
    LDI16 RP0,0x0004 ; render.c:1131      LDI16 RP0,0x0004
.org 0x38C6
    LDI R1,0x00 ; render.c:1132      LDI R1,0
.org 0x38C9
    PUSH16 RP0 ; render.c:1133      PUSH16 RP0
.org 0x38CB
    CALL 0x2FE0 ; render.c:1134      CALL c_66696C6C
.org 0x38CE
    ADJSP +10 ; render.c:1135      ADJSP +10
.org 0x38D0
    LDXI16 RP0,[RP3+0] ; render.c:1136      LDXI16 RP0,[RP3+0]
.org 0x38D3
    PUSH16 RP0 ; render.c:1137      PUSH16 RP0
.org 0x38D5
    LDXI R0,[RP3+6] ; render.c:1138      LDXI R0,[RP3+6]
.org 0x38D8
    LDI R1,0x00 ; render.c:1139      LDI R1,0
.org 0x38DB
    SHL R0 ; render.c:1140      SHL R0
.org 0x38DD
    RCL R1 ; render.c:1141      RCL R1
.org 0x38DF
    SHL R0 ; render.c:1142      SHL R0
.org 0x38E1
    RCL R1 ; render.c:1143      RCL R1
.org 0x38E3
    MOV16 RP1,RP0 ; render.c:1144      MOV16 RP1,RP0
.org 0x38E5
    POP16 RP0 ; render.c:1145      POP16 RP0
.org 0x38E7
    ADD16 RP0,RP1 ; render.c:1146      ADD16 RP0,RP1
.org 0x38E9
    PUSH16 RP0 ; render.c:1147      PUSH16 RP0
.org 0x38EB
    LDXI16 RP0,[RP3+2] ; render.c:1148      LDXI16 RP0,[RP3+2]
.org 0x38EE
    PUSH16 RP0 ; render.c:1149      PUSH16 RP0
.org 0x38F0
    LDI16 RP0,0x000A ; render.c:1150      LDI16 RP0,0x000A
.org 0x38F4
    PUSH16 RP0 ; render.c:1151      PUSH16 RP0
.org 0x38F6
    LDI16 RP0,0x000D ; render.c:1152      LDI16 RP0,0x000D
.org 0x38FA
    PUSH16 RP0 ; render.c:1153      PUSH16 RP0
.org 0x38FC
    LDI16 RP0,0x0000 ; render.c:1154      LDI16 RP0,0x0000
.org 0x3900
    LDI R1,0x00 ; render.c:1155      LDI R1,0
.org 0x3903
    PUSH16 RP0 ; render.c:1156      PUSH16 RP0
.org 0x3905
    CALL 0x3248 ; render.c:1157      CALL c_626576656C
.org 0x3908
    ADJSP +10 ; render.c:1158      ADJSP +10
.org 0x390A
    LDXI R0,[RP3+7] ; render.c:1159      LDXI R0,[RP3+7]
.org 0x390D
    LDI R1,0x00 ; render.c:1160      LDI R1,0
.org 0x3910
    OR R0,R1 ; render.c:1161      OR R0,R1
.org 0x3912
    BEQ +35 ; render.c:1162      BEQ L_125
.org 0x3914
    LDXI16 RP0,[RP3+0] ; render.c:1164      LDXI16 RP0,[RP3+0]
.org 0x3917
    PUSH16 RP0 ; render.c:1165      PUSH16 RP0
.org 0x3919
    LDXI16 RP0,[RP3+2] ; render.c:1166      LDXI16 RP0,[RP3+2]
.org 0x391C
    PUSH16 RP0 ; render.c:1167      PUSH16 RP0
.org 0x391E
    LDXI16 RP0,[RP3+4] ; render.c:1168      LDXI16 RP0,[RP3+4]
.org 0x3921
    PUSH16 RP0 ; render.c:1169      PUSH16 RP0
.org 0x3923
    LDI16 RP0,0x000D ; render.c:1170      LDI16 RP0,0x000D
.org 0x3927
    PUSH16 RP0 ; render.c:1171      PUSH16 RP0
.org 0x3929
    LDI16 RP0,0x0006 ; render.c:1172      LDI16 RP0,0x0006
.org 0x392D
    LDI R1,0x00 ; render.c:1173      LDI R1,0
.org 0x3930
    PUSH16 RP0 ; render.c:1174      PUSH16 RP0
.org 0x3932
    CALL 0x316A ; render.c:1175      CALL c_6672616D65
.org 0x3935
    ADJSP +10 ; render.c:1176      ADJSP +10
.org 0x3937
    LDI16 RP0,0x0000 ; render.c:1179      LDI16 RP0,0
.org 0x393B
    LDI16 RP1,0x0010 ; render.c:1181      LDI16 RP1,16
.org 0x393F
    ADD16 RP3,RP1 ; render.c:1182      ADD16 RP3,RP1
.org 0x3941
    RET ; render.c:1183      RET
.org 0x3942
    LDI16 RP1,0x0010 ; render.c:1187      LDI16 RP1,16
.org 0x3946
    SUB16 RP3,RP1 ; render.c:1188      SUB16 RP3,RP1
.org 0x3948
    LDI16 RP1,0xA000 ; render.c:1189      LDI16 RP1,0xA000
.org 0x394C
    CMP16 RP3,RP1 ; render.c:1190      CMP16 RP3,RP1
.org 0x394E
    BHS +3 ; render.c:1191      BHS +3
.org 0x3950
    JMP 0x3C41 ; render.c:1192      JMP __frame_fault
.org 0x3953
    LDS16 RP0,[SP+4] ; render.c:1193      LDS16 RP0,[SP+4]
.org 0x3956
    STXI16 [RP3+0],RP0 ; render.c:1194      STXI16 [RP3+0],RP0
.org 0x3959
    LDS16 RP0,[SP+2] ; render.c:1195      LDS16 RP0,[SP+2]
.org 0x395C
    STXI16 [RP3+2],RP0 ; render.c:1196      STXI16 [RP3+2],RP0
.org 0x395F
    LDXI16 RP0,[RP3+0] ; render.c:1199      LDXI16 RP0,[RP3+0]
.org 0x3962
    LDI16 RP1,0x0000 ; render.c:1200      LDI16 RP1,0x0000
.org 0x3966
    CMP16 RP0,RP1 ; render.c:1201      CMP16 RP0,RP1
.org 0x3968
    BGE +7 ; render.c:1202      BGE L_130
.org 0x396A
    LDI16 RP0,0x0000 ; render.c:1204      LDI16 RP0,0x0000
.org 0x396E
    STXI16 [RP3+0],RP0 ; render.c:1205      STXI16 [RP3+0],RP0
.org 0x3971
    LDXI16 RP0,[RP3+0] ; render.c:1207      LDXI16 RP0,[RP3+0]
.org 0x3974
    LDI16 RP1,0x013E ; render.c:1208      LDI16 RP1,0x013E
.org 0x3978
    CMP16 RP0,RP1 ; render.c:1209      CMP16 RP0,RP1
.org 0x397A
    BLE +7 ; render.c:1210      BLE L_132
.org 0x397C
    LDI16 RP0,0x013E ; render.c:1212      LDI16 RP0,0x013E
.org 0x3980
    STXI16 [RP3+0],RP0 ; render.c:1213      STXI16 [RP3+0],RP0
.org 0x3983
    LDXI16 RP0,[RP3+2] ; render.c:1215      LDXI16 RP0,[RP3+2]
.org 0x3986
    LDI16 RP1,0x0000 ; render.c:1216      LDI16 RP1,0x0000
.org 0x398A
    CMP16 RP0,RP1 ; render.c:1217      CMP16 RP0,RP1
.org 0x398C
    BGE +7 ; render.c:1218      BGE L_134
.org 0x398E
    LDI16 RP0,0x0000 ; render.c:1220      LDI16 RP0,0x0000
.org 0x3992
    STXI16 [RP3+2],RP0 ; render.c:1221      STXI16 [RP3+2],RP0
.org 0x3995
    LDXI16 RP0,[RP3+2] ; render.c:1223      LDXI16 RP0,[RP3+2]
.org 0x3998
    LDI16 RP1,0x00EF ; render.c:1224      LDI16 RP1,0x00EF
.org 0x399C
    CMP16 RP0,RP1 ; render.c:1225      CMP16 RP0,RP1
.org 0x399E
    BLE +7 ; render.c:1226      BLE L_136
.org 0x39A0
    LDI16 RP0,0x00EF ; render.c:1228      LDI16 RP0,0x00EF
.org 0x39A4
    STXI16 [RP3+2],RP0 ; render.c:1229      STXI16 [RP3+2],RP0
.org 0x39A7
    LDXI16 RP0,[RP3+0] ; render.c:1232      LDXI16 RP0,[RP3+0]
.org 0x39AA
    ST16 [0x84BD],RP0 ; render.c:1233      ST16 [c_7078+0],RP0
.org 0x39AE
    LDXI16 RP0,[RP3+2] ; render.c:1234      LDXI16 RP0,[RP3+2]
.org 0x39B1
    ST16 [0x84BF],RP0 ; render.c:1235      ST16 [c_7079+0],RP0
.org 0x39B5
    LDI16 RP0,0x0000 ; render.c:1236      LDI16 RP0,0x0000
.org 0x39B9
    PUSH16 RP0 ; render.c:1237      PUSH16 RP0
.org 0x39BB
    LD16 RP0,[0x84BD] ; render.c:1238      LD16 RP0,[c_7078]
.org 0x39BF
    PUSH16 RP0 ; render.c:1239      PUSH16 RP0
.org 0x39C1
    LD16 RP0,[0x84BF] ; render.c:1240      LD16 RP0,[c_7079]
.org 0x39C5
    PUSH16 RP0 ; render.c:1241      PUSH16 RP0
.org 0x39C7
    LDI16 RP0,0x8000 ; render.c:1242      LDI16 RP0,0x8000
.org 0x39CB
    PUSH16 RP0 ; render.c:1243      PUSH16 RP0
.org 0x39CD
    LDI16 RP0,0x0001 ; render.c:1244      LDI16 RP0,0x0001
.org 0x39D1
    PUSH16 RP0 ; render.c:1245      PUSH16 RP0
.org 0x39D3
    CALL 0x3F30 ; render.c:1246      CALL c_61686E385F7370726974655F736574
.org 0x39D6
    ADJSP +10 ; render.c:1247      ADJSP +10
.org 0x39D8
    LDI16 RP0,0x0000 ; render.c:1249      LDI16 RP0,0
.org 0x39DC
    LDI16 RP1,0x0010 ; render.c:1251      LDI16 RP1,16
.org 0x39E0
    ADD16 RP3,RP1 ; render.c:1252      ADD16 RP3,RP1
.org 0x39E2
    RET ; render.c:1253      RET
.org 0x39E3
    LDI16 RP1,0x0010 ; render.c:1257      LDI16 RP1,16
.org 0x39E7
    SUB16 RP3,RP1 ; render.c:1258      SUB16 RP3,RP1
.org 0x39E9
    LDI16 RP1,0xA000 ; render.c:1259      LDI16 RP1,0xA000
.org 0x39ED
    CMP16 RP3,RP1 ; render.c:1260      CMP16 RP3,RP1
.org 0x39EF
    BHS +3 ; render.c:1261      BHS +3
.org 0x39F1
    JMP 0x3C41 ; render.c:1262      JMP __frame_fault
.org 0x39F4
    LDI16 RP0,0x0000 ; render.c:1266      LDI16 RP0,0x0000
.org 0x39F8
    PUSH16 RP0 ; render.c:1267      PUSH16 RP0
.org 0x39FA
    CALL 0x3D6A ; render.c:1268      CALL c_61686E385F766964656F5F6D6F6465
.org 0x39FD
    ADJSP +2 ; render.c:1269      ADJSP +2
.org 0x39FF
    CALL 0x3AA9 ; render.c:1270      CALL c_7365745F7468656D65
.org 0x3A02
    LDI16 RP0,0xF10C ; render.c:1272      LDI16 RP0,0xF10C
.org 0x3A06
    PUSH16 RP0 ; render.c:1273      PUSH16 RP0
.org 0x3A08
    LDI16 RP0,0x0000 ; render.c:1274      LDI16 RP0,0x0000
.org 0x3A0C
    LDI R1,0x00 ; render.c:1275      LDI R1,0
.org 0x3A0F
    POP16 RP1 ; render.c:1276      POP16 RP1
.org 0x3A11
    STX [RP1],R0 ; render.c:1277      STX [RP1],R0
.org 0x3A13
    LDI16 RP0,0x0000 ; render.c:1279      LDI16 RP0,0x0000
.org 0x3A17
    LDI R1,0x00 ; render.c:1280      LDI R1,0
.org 0x3A1A
    STXI [RP3+0],R0 ; render.c:1281      STXI [RP3+0],R0
.org 0x3A1D
    LDXI R0,[RP3+0] ; render.c:1283      LDXI R0,[RP3+0]
.org 0x3A20
    LDI R1,0x00 ; render.c:1284      LDI R1,0
.org 0x3A23
    LDI16 RP1,0x0040 ; render.c:1285      LDI16 RP1,0x0040
.org 0x3A27
    CMP16 RP0,RP1 ; render.c:1286      CMP16 RP0,RP1
.org 0x3A29
    BGE +57 ; render.c:1287      BGE L_145
.org 0x3A2B
    LDXI R0,[RP3+0] ; render.c:1289      LDXI R0,[RP3+0]
.org 0x3A2E
    LDI R1,0x00 ; render.c:1290      LDI R1,0
.org 0x3A31
    PUSH16 RP0 ; render.c:1291      PUSH16 RP0
.org 0x3A33
    LDI16 RP0,0x0000 ; render.c:1292      LDI16 RP0,0x0000
.org 0x3A37
    PUSH16 RP0 ; render.c:1293      PUSH16 RP0
.org 0x3A39
    LDI16 RP0,0x0000 ; render.c:1294      LDI16 RP0,0x0000
.org 0x3A3D
    PUSH16 RP0 ; render.c:1295      PUSH16 RP0
.org 0x3A3F
    LDI16 RP0,0x0000 ; render.c:1296      LDI16 RP0,0x0000
.org 0x3A43
    PUSH16 RP0 ; render.c:1297      PUSH16 RP0
.org 0x3A45
    LDI16 RP0,0x0000 ; render.c:1298      LDI16 RP0,0x0000
.org 0x3A49
    PUSH16 RP0 ; render.c:1299      PUSH16 RP0
.org 0x3A4B
    CALL 0x3F30 ; render.c:1300      CALL c_61686E385F7370726974655F736574
.org 0x3A4E
    ADJSP +10 ; render.c:1301      ADJSP +10
.org 0x3A50
    LDXI R0,[RP3+0] ; render.c:1303      LDXI R0,[RP3+0]
.org 0x3A53
    LDI R1,0x00 ; render.c:1304      LDI R1,0
.org 0x3A56
    MOV16 RP2,RP0 ; render.c:1305      MOV16 RP2,RP0
.org 0x3A58
    INC16 RP0 ; render.c:1306      INC16 RP0
.org 0x3A5A
    LDI R1,0x00 ; render.c:1307      LDI R1,0
.org 0x3A5D
    STXI [RP3+0],R0 ; render.c:1308      STXI [RP3+0],R0
.org 0x3A60
    MOV16 RP0,RP2 ; render.c:1309      MOV16 RP0,RP2
.org 0x3A62
    JR -71 ; render.c:1310      JR L_143
.org 0x3A64
    LDI16 RP0,0x9600 ; render.c:1314      LDI16 RP0,0x9600
.org 0x3A68
    PUSH16 RP0 ; render.c:1315      PUSH16 RP0
.org 0x3A6A
    LDI16 RP0,0x84E3 ; render.c:1316      LDI16 RP0,g_cursor_8
.org 0x3A6E
    PUSH16 RP0 ; render.c:1317      PUSH16 RP0
.org 0x3A70
    LDI16 RP0,0x0020 ; render.c:1318      LDI16 RP0,0x0020
.org 0x3A74
    PUSH16 RP0 ; render.c:1319      PUSH16 RP0
.org 0x3A76
    CALL 0x3DB6 ; render.c:1320      CALL c_61686E385F7672616D5F7772697465
.org 0x3A79
    ADJSP +6 ; render.c:1321      ADJSP +6
.org 0x3A7B
    LDI16 RP0,0x0000 ; render.c:1322      LDI16 RP0,0x0000
.org 0x3A7F
    PUSH16 RP0 ; render.c:1323      PUSH16 RP0
.org 0x3A81
    LD16 RP0,[0x84BD] ; render.c:1324      LD16 RP0,[c_7078]
.org 0x3A85
    PUSH16 RP0 ; render.c:1325      PUSH16 RP0
.org 0x3A87
    LD16 RP0,[0x84BF] ; render.c:1326      LD16 RP0,[c_7079]
.org 0x3A8B
    PUSH16 RP0 ; render.c:1327      PUSH16 RP0
.org 0x3A8D
    LDI16 RP0,0x8000 ; render.c:1328      LDI16 RP0,0x8000
.org 0x3A91
    PUSH16 RP0 ; render.c:1329      PUSH16 RP0
.org 0x3A93
    LDI16 RP0,0x0001 ; render.c:1330      LDI16 RP0,0x0001
.org 0x3A97
    PUSH16 RP0 ; render.c:1331      PUSH16 RP0
.org 0x3A99
    CALL 0x3F30 ; render.c:1332      CALL c_61686E385F7370726974655F736574
.org 0x3A9C
    ADJSP +10 ; render.c:1333      ADJSP +10
.org 0x3A9E
    LDI16 RP0,0x0000 ; render.c:1335      LDI16 RP0,0
.org 0x3AA2
    LDI16 RP1,0x0010 ; render.c:1337      LDI16 RP1,16
.org 0x3AA6
    ADD16 RP3,RP1 ; render.c:1338      ADD16 RP3,RP1
.org 0x3AA8
    RET ; render.c:1339      RET
.org 0x3AA9
    LDI16 RP1,0x000A ; render.c:1343      LDI16 RP1,10
.org 0x3AAD
    SUB16 RP3,RP1 ; render.c:1344      SUB16 RP3,RP1
.org 0x3AAF
    LDI16 RP1,0xA000 ; render.c:1345      LDI16 RP1,0xA000
.org 0x3AB3
    CMP16 RP3,RP1 ; render.c:1346      CMP16 RP3,RP1
.org 0x3AB5
    BHS +3 ; render.c:1347      BHS +3
.org 0x3AB7
    JMP 0x3C41 ; render.c:1348      JMP __frame_fault
.org 0x3ABA
    LDI16 RP0,0x0000 ; render.c:1351      LDI16 RP0,0x0000
.org 0x3ABE
    PUSH16 RP0 ; render.c:1352      PUSH16 RP0
.org 0x3AC0
    LDI16 RP0,0x0111 ; render.c:1353      LDI16 RP0,0x0111
.org 0x3AC4
    PUSH16 RP0 ; render.c:1354      PUSH16 RP0
.org 0x3AC6
    CALL 0x3E6A ; render.c:1355      CALL c_61686E385F70616C657474655F736574
.org 0x3AC9
    ADJSP +4 ; render.c:1356      ADJSP +4
.org 0x3ACB
    LDI16 RP0,0x0001 ; render.c:1357      LDI16 RP0,0x0001
.org 0x3ACF
    PUSH16 RP0 ; render.c:1358      PUSH16 RP0
.org 0x3AD1
    LDI16 RP0,0x0FFF ; render.c:1359      LDI16 RP0,0x0FFF
.org 0x3AD5
    PUSH16 RP0 ; render.c:1360      PUSH16 RP0
.org 0x3AD7
    CALL 0x3E6A ; render.c:1361      CALL c_61686E385F70616C657474655F736574
.org 0x3ADA
    ADJSP +4 ; render.c:1362      ADJSP +4
.org 0x3ADC
    LDI16 RP0,0x0002 ; render.c:1363      LDI16 RP0,0x0002
.org 0x3AE0
    PUSH16 RP0 ; render.c:1364      PUSH16 RP0
.org 0x3AE2
    LD R0,[0x84B5] ; render.c:1365      LD R0,[c_6461726B]
.org 0x3AE6
    LDI R1,0x00 ; render.c:1366      LDI R1,0
.org 0x3AE9
    OR R0,R1 ; render.c:1367      OR R0,R1
.org 0x3AEB
    BEQ +6 ; render.c:1368      BEQ L_149
.org 0x3AED
    LDI16 RP0,0x0445 ; render.c:1370      LDI16 RP0,0x0445
.org 0x3AF1
    JR +4 ; render.c:1371      JR L_150
.org 0x3AF3
    LDI16 RP0,0x0BBC ; render.c:1373      LDI16 RP0,0x0BBC
.org 0x3AF7
    PUSH16 RP0 ; render.c:1375      PUSH16 RP0
.org 0x3AF9
    CALL 0x3E6A ; render.c:1376      CALL c_61686E385F70616C657474655F736574
.org 0x3AFC
    ADJSP +4 ; render.c:1377      ADJSP +4
.org 0x3AFE
    LDI16 RP0,0x0003 ; render.c:1379      LDI16 RP0,0x0003
.org 0x3B02
    PUSH16 RP0 ; render.c:1380      PUSH16 RP0
.org 0x3B04
    LD R0,[0x84B5] ; render.c:1381      LD R0,[c_6461726B]
.org 0x3B08
    LDI R1,0x00 ; render.c:1382      LDI R1,0
.org 0x3B0B
    OR R0,R1 ; render.c:1383      OR R0,R1
.org 0x3B0D
    BEQ +6 ; render.c:1384      BEQ L_151
.org 0x3B0F
    LDI16 RP0,0x0223 ; render.c:1386      LDI16 RP0,0x0223
.org 0x3B13
    JR +4 ; render.c:1387      JR L_152
.org 0x3B15
    LDI16 RP0,0x0667 ; render.c:1389      LDI16 RP0,0x0667
.org 0x3B19
    PUSH16 RP0 ; render.c:1391      PUSH16 RP0
.org 0x3B1B
    CALL 0x3E6A ; render.c:1392      CALL c_61686E385F70616C657474655F736574
.org 0x3B1E
    ADJSP +4 ; render.c:1393      ADJSP +4
.org 0x3B20
    LDI16 RP0,0x0004 ; render.c:1394      LDI16 RP0,0x0004
.org 0x3B24
    PUSH16 RP0 ; render.c:1395      PUSH16 RP0
.org 0x3B26
    LD R0,[0x84B5] ; render.c:1396      LD R0,[c_6461726B]
.org 0x3B2A
    LDI R1,0x00 ; render.c:1397      LDI R1,0
.org 0x3B2D
    OR R0,R1 ; render.c:1398      OR R0,R1
.org 0x3B2F
    BEQ +6 ; render.c:1399      BEQ L_153
.org 0x3B31
    LDI16 RP0,0x0778 ; render.c:1401      LDI16 RP0,0x0778
.org 0x3B35
    JR +4 ; render.c:1402      JR L_154
.org 0x3B37
    LDI16 RP0,0x0EEF ; render.c:1404      LDI16 RP0,0x0EEF
.org 0x3B3B
    PUSH16 RP0 ; render.c:1406      PUSH16 RP0
.org 0x3B3D
    CALL 0x3E6A ; render.c:1407      CALL c_61686E385F70616C657474655F736574
.org 0x3B40
    ADJSP +4 ; render.c:1408      ADJSP +4
.org 0x3B42
    LDI16 RP0,0x0005 ; render.c:1410      LDI16 RP0,0x0005
.org 0x3B46
    PUSH16 RP0 ; render.c:1411      PUSH16 RP0
.org 0x3B48
    LD R0,[0x84B5] ; render.c:1412      LD R0,[c_6461726B]
.org 0x3B4C
    LDI R1,0x00 ; render.c:1413      LDI R1,0
.org 0x3B4F
    OR R0,R1 ; render.c:1414      OR R0,R1
.org 0x3B51
    BEQ +6 ; render.c:1415      BEQ L_155
.org 0x3B53
    LDI16 RP0,0x0123 ; render.c:1417      LDI16 RP0,0x0123
.org 0x3B57
    JR +4 ; render.c:1418      JR L_156
.org 0x3B59
    LDI16 RP0,0x0077 ; render.c:1420      LDI16 RP0,0x0077
.org 0x3B5D
    PUSH16 RP0 ; render.c:1422      PUSH16 RP0
.org 0x3B5F
    CALL 0x3E6A ; render.c:1423      CALL c_61686E385F70616C657474655F736574
.org 0x3B62
    ADJSP +4 ; render.c:1424      ADJSP +4
.org 0x3B64
    LDI16 RP0,0x0006 ; render.c:1425      LDI16 RP0,0x0006
.org 0x3B68
    PUSH16 RP0 ; render.c:1426      PUSH16 RP0
.org 0x3B6A
    LD R0,[0x84B5] ; render.c:1427      LD R0,[c_6461726B]
.org 0x3B6E
    LDI R1,0x00 ; render.c:1428      LDI R1,0
.org 0x3B71
    OR R0,R1 ; render.c:1429      OR R0,R1
.org 0x3B73
    BEQ +6 ; render.c:1430      BEQ L_157
.org 0x3B75
    LDI16 RP0,0x09CF ; render.c:1432      LDI16 RP0,0x09CF
.org 0x3B79
    JR +4 ; render.c:1433      JR L_158
.org 0x3B7B
    LDI16 RP0,0x0036 ; render.c:1435      LDI16 RP0,0x0036
.org 0x3B7F
    PUSH16 RP0 ; render.c:1437      PUSH16 RP0
.org 0x3B81
    CALL 0x3E6A ; render.c:1438      CALL c_61686E385F70616C657474655F736574
.org 0x3B84
    ADJSP +4 ; render.c:1439      ADJSP +4
.org 0x3B86
    LDI16 RP0,0x0007 ; render.c:1441      LDI16 RP0,0x0007
.org 0x3B8A
    PUSH16 RP0 ; render.c:1442      PUSH16 RP0
.org 0x3B8C
    LDI16 RP0,0x0124 ; render.c:1443      LDI16 RP0,0x0124
.org 0x3B90
    PUSH16 RP0 ; render.c:1444      PUSH16 RP0
.org 0x3B92
    CALL 0x3E6A ; render.c:1445      CALL c_61686E385F70616C657474655F736574
.org 0x3B95
    ADJSP +4 ; render.c:1446      ADJSP +4
.org 0x3B97
    LDI16 RP0,0x0008 ; render.c:1447      LDI16 RP0,0x0008
.org 0x3B9B
    PUSH16 RP0 ; render.c:1448      PUSH16 RP0
.org 0x3B9D
    LDI16 RP0,0x0FC5 ; render.c:1449      LDI16 RP0,0x0FC5
.org 0x3BA1
    PUSH16 RP0 ; render.c:1450      PUSH16 RP0
.org 0x3BA3
    CALL 0x3E6A ; render.c:1451      CALL c_61686E385F70616C657474655F736574
.org 0x3BA6
    ADJSP +4 ; render.c:1452      ADJSP +4
.org 0x3BA8
    LDI16 RP0,0x0009 ; render.c:1453      LDI16 RP0,0x0009
.org 0x3BAC
    PUSH16 RP0 ; render.c:1454      PUSH16 RP0
.org 0x3BAE
    LDI16 RP0,0x03B8 ; render.c:1455      LDI16 RP0,0x03B8
.org 0x3BB2
    PUSH16 RP0 ; render.c:1456      PUSH16 RP0
.org 0x3BB4
    CALL 0x3E6A ; render.c:1457      CALL c_61686E385F70616C657474655F736574
.org 0x3BB7
    ADJSP +4 ; render.c:1458      ADJSP +4
.org 0x3BB9
    LDI16 RP0,0x000A ; render.c:1460      LDI16 RP0,0x000A
.org 0x3BBD
    PUSH16 RP0 ; render.c:1461      PUSH16 RP0
.org 0x3BBF
    LD R0,[0x84B5] ; render.c:1462      LD R0,[c_6461726B]
.org 0x3BC3
    LDI R1,0x00 ; render.c:1463      LDI R1,0
.org 0x3BC6
    OR R0,R1 ; render.c:1464      OR R0,R1
.org 0x3BC8
    BEQ +6 ; render.c:1465      BEQ L_159
.org 0x3BCA
    LDI16 RP0,0x0FFF ; render.c:1467      LDI16 RP0,0x0FFF
.org 0x3BCE
    JR +4 ; render.c:1468      JR L_160
.org 0x3BD0
    LDI16 RP0,0x0112 ; render.c:1470      LDI16 RP0,0x0112
.org 0x3BD4
    PUSH16 RP0 ; render.c:1472      PUSH16 RP0
.org 0x3BD6
    CALL 0x3E6A ; render.c:1473      CALL c_61686E385F70616C657474655F736574
.org 0x3BD9
    ADJSP +4 ; render.c:1474      ADJSP +4
.org 0x3BDB
    LDI16 RP0,0x000B ; render.c:1475      LDI16 RP0,0x000B
.org 0x3BDF
    PUSH16 RP0 ; render.c:1476      PUSH16 RP0
.org 0x3BE1
    LDI16 RP0,0x0C44 ; render.c:1477      LDI16 RP0,0x0C44
.org 0x3BE5
    PUSH16 RP0 ; render.c:1478      PUSH16 RP0
.org 0x3BE7
    CALL 0x3E6A ; render.c:1479      CALL c_61686E385F70616C657474655F736574
.org 0x3BEA
    ADJSP +4 ; render.c:1480      ADJSP +4
.org 0x3BEC
    LDI16 RP0,0x0000 ; render.c:1482      LDI16 RP0,0
.org 0x3BF0
    LDI16 RP1,0x000A ; render.c:1484      LDI16 RP1,10
.org 0x3BF4
    ADD16 RP3,RP1 ; render.c:1485      ADD16 RP3,RP1
.org 0x3BF6
    RET ; render.c:1486      RET
.org 0x3BF7
    LDI16 RP1,0x0008 ; render.c:1490      LDI16 RP1,8
.org 0x3BFB
    SUB16 RP3,RP1 ; render.c:1491      SUB16 RP3,RP1
.org 0x3BFD
    LDI16 RP1,0xA000 ; render.c:1492      LDI16 RP1,0xA000
.org 0x3C01
    CMP16 RP3,RP1 ; render.c:1493      CMP16 RP3,RP1
.org 0x3C03
    BLO +60 ; render.c:1494      BLO __frame_fault
.org 0x3C05
    LDS16 RP0,[SP+2] ; render.c:1496      LDS16 RP0,[SP+2]
.org 0x3C08
    STXI16 [RP3+0],RP0 ; render.c:1497      STXI16 [RP3+0],RP0
.org 0x3C0B
    LDI16 RP0,0xF104 ; render.c:1499      LDI16 RP0,0xF104
.org 0x3C0F
    PUSH16 RP0 ; render.c:1500      PUSH16 RP0
.org 0x3C11
    LDXI16 RP0,[RP3+0] ; render.c:1501      LDXI16 RP0,[RP3+0]
.org 0x3C14
    LDI R1,0x00 ; render.c:1502      LDI R1,0
.org 0x3C17
    LDI R1,0x00 ; render.c:1503      LDI R1,0
.org 0x3C1A
    POP16 RP1 ; render.c:1504      POP16 RP1
.org 0x3C1C
    STX [RP1],R0 ; render.c:1505      STX [RP1],R0
.org 0x3C1E
    LDI16 RP0,0xF105 ; render.c:1506      LDI16 RP0,0xF105
.org 0x3C22
    PUSH16 RP0 ; render.c:1507      PUSH16 RP0
.org 0x3C24
    LDXI16 RP0,[RP3+0] ; render.c:1508      LDXI16 RP0,[RP3+0]
.org 0x3C27
    MOV R0,R1 ; render.c:1509      MOV R0,R1
.org 0x3C29
    LDI R1,0x00 ; render.c:1510      LDI R1,0
.org 0x3C2C
    LDI R1,0x00 ; render.c:1511      LDI R1,0
.org 0x3C2F
    LDI R1,0x00 ; render.c:1512      LDI R1,0
.org 0x3C32
    POP16 RP1 ; render.c:1513      POP16 RP1
.org 0x3C34
    STX [RP1],R0 ; render.c:1514      STX [RP1],R0
.org 0x3C36
    LDI16 RP0,0x0000 ; render.c:1516      LDI16 RP0,0
.org 0x3C3A
    LDI16 RP1,0x0008 ; render.c:1518      LDI16 RP1,8
.org 0x3C3E
    ADD16 RP3,RP1 ; render.c:1519      ADD16 RP3,RP1
.org 0x3C40
    RET ; render.c:1520      RET
.org 0x3C41
    HALT ; render.c:1522      HALT
.org 0x3C42
    JR -3 ; render.c:1523      JR __frame_fault
.org 0x3C44
    LDI16 RP2,0x0000 ; render.c:1526      LDI16 RP2,0
.org 0x3C48
    SHR R3 ; render.c:1528      SHR R3
.org 0x3C4A
    RCR R2 ; render.c:1529      RCR R2
.org 0x3C4C
    BCC +2 ; render.c:1530      BCC __mul_next
.org 0x3C4E
    ADD16 RP2,RP0 ; render.c:1531      ADD16 RP2,RP0
.org 0x3C50
    ADD16 RP0,RP0 ; render.c:1533      ADD16 RP0,RP0
.org 0x3C52
    TEST R3,R3 ; render.c:1534      TEST R3,R3
.org 0x3C54
    BNE -14 ; render.c:1535      BNE __mul_loop
.org 0x3C56
    TEST R2,R2 ; render.c:1536      TEST R2,R2
.org 0x3C58
    BNE -18 ; render.c:1537      BNE __mul_loop
.org 0x3C5A
    MOV16 RP0,RP2 ; render.c:1538      MOV16 RP0,RP2
.org 0x3C5C
    RET ; render.c:1539      RET
.org 0x3C5D
    .byte 0x78,0x00
.org 0x3C5F
    .byte 0x11,0x00,0x00,0x00,0x12,0x10,0x00,0x00,0x12,0x21,0x00,0x00,0x12,0x22,0x10,0x00
.org 0x3C6F
    .byte 0x12,0x22,0x21,0x00,0x12,0x11,0x10,0x00,0x11,0x01,0x20,0x00,0x00,0x00,0x11,0x00
.org 0x3C7F
    LDS16 RP0,[SP+6] ; span.asm:5      LDS16 RP0,[SP+6]
.org 0x3C82
    LDS16 RP1,[SP+4] ; span.asm:6      LDS16 RP1,[SP+4]
.org 0x3C85
    LDS16 RP2,[SP+2] ; span.asm:7      LDS16 RP2,[SP+2]
.org 0x3C88
    ST [0xF104],R0 ; span.asm:8      ST [0xF104],R0
.org 0x3C8C
    ST [0xF105],R1 ; span.asm:9      ST [0xF105],R1
.org 0x3C90
    ST [0xF106],R4 ; span.asm:11      ST [0xF106],R4
.org 0x3C94
    DEC16 RP1 ; span.asm:12      DEC16 RP1
.org 0x3C96
    BNE -8 ; span.asm:13      BNE span_loop
.org 0x3C98
    RET ; span.asm:14      RET
.org 0x3C99
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:4   LDI16 RP0,57345
.org 0x3C9D
    LDI R4,0x70 ; __overlay_dispatch.asm:5   LDI R4,112
.org 0x3CA0
    JMP 0x3CF3 ; __overlay_dispatch.asm:6   JMP __ovl_enter
.org 0x3CA3
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:9   LDI16 RP0,57345
.org 0x3CA7
    LDI R4,0x71 ; __overlay_dispatch.asm:10   LDI R4,113
.org 0x3CAA
    JMP 0x3CF3 ; __overlay_dispatch.asm:11   JMP __ovl_enter
.org 0x3CAD
    LDI16 RP0,0xE3E8 ; __overlay_dispatch.asm:14   LDI16 RP0,58344
.org 0x3CB1
    LDI R4,0x71 ; __overlay_dispatch.asm:15   LDI R4,113
.org 0x3CB4
    JMP 0x3CF3 ; __overlay_dispatch.asm:16   JMP __ovl_enter
.org 0x3CB7
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:19   LDI16 RP0,57345
.org 0x3CBB
    LDI R4,0x72 ; __overlay_dispatch.asm:20   LDI R4,114
.org 0x3CBE
    JMP 0x3CF3 ; __overlay_dispatch.asm:21   JMP __ovl_enter
.org 0x3CC1
    LDI16 RP0,0xE129 ; __overlay_dispatch.asm:24   LDI16 RP0,57641
.org 0x3CC5
    LDI R4,0x72 ; __overlay_dispatch.asm:25   LDI R4,114
.org 0x3CC8
    JMP 0x3CF3 ; __overlay_dispatch.asm:26   JMP __ovl_enter
.org 0x3CCB
    LDI16 RP0,0xE471 ; __overlay_dispatch.asm:29   LDI16 RP0,58481
.org 0x3CCF
    LDI R4,0x72 ; __overlay_dispatch.asm:30   LDI R4,114
.org 0x3CD2
    JMP 0x3CF3 ; __overlay_dispatch.asm:31   JMP __ovl_enter
.org 0x3CD5
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:34   LDI16 RP0,57345
.org 0x3CD9
    LDI R4,0x73 ; __overlay_dispatch.asm:35   LDI R4,115
.org 0x3CDC
    JMP 0x3CF3 ; __overlay_dispatch.asm:36   JMP __ovl_enter
.org 0x3CDF
    LDI16 RP0,0xEAB7 ; __overlay_dispatch.asm:39   LDI16 RP0,60087
.org 0x3CE3
    LDI R4,0x73 ; __overlay_dispatch.asm:40   LDI R4,115
.org 0x3CE6
    JMP 0x3CF3 ; __overlay_dispatch.asm:41   JMP __ovl_enter
.org 0x3CE9
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:44   LDI16 RP0,57345
.org 0x3CED
    LDI R4,0x74 ; __overlay_dispatch.asm:45   LDI R4,116
.org 0x3CF0
    JMP 0x3CF3 ; __overlay_dispatch.asm:46   JMP __ovl_enter
.org 0x3CF3
    POP16 RP1 ; __overlay_dispatch.asm:48      POP16 RP1
.org 0x3CF5
    PUSH16 RP0 ; __overlay_dispatch.asm:49      PUSH16 RP0
.org 0x3CF7
    PUSH16 RP2 ; __overlay_dispatch.asm:50      PUSH16 RP2
.org 0x3CF9
    LD R0,[0x8503] ; __overlay_dispatch.asm:51      LD R0,[__ovl_depth]
.org 0x3CFD
    LDI R1,0x10 ; __overlay_dispatch.asm:52      LDI R1,16
.org 0x3D00
    CMP R0,R1 ; __overlay_dispatch.asm:53      CMP R0,R1
.org 0x3D02
    BLO +3 ; __overlay_dispatch.asm:54      BLO __ovl_room
.org 0x3D04
    JMP 0x3D65 ; __overlay_dispatch.asm:55      JMP __ovl_fault
.org 0x3D07
    LDI R1,0x00 ; __overlay_dispatch.asm:57      LDI R1,0
.org 0x3D0A
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:58      ADD16 RP0,RP0
.org 0x3D0C
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:59      ADD16 RP0,RP0
.org 0x3D0E
    LDI16 RP2,0x8504 ; __overlay_dispatch.asm:60      LDI16 RP2,__ovl_records
.org 0x3D12
    ADD16 RP0,RP2 ; __overlay_dispatch.asm:61      ADD16 RP0,RP2
.org 0x3D14
    STX16 [RP0],RP1 ; __overlay_dispatch.asm:62      STX16 [RP0],RP1
.org 0x3D16
    INC16 RP0 ; __overlay_dispatch.asm:63      INC16 RP0
.org 0x3D18
    INC16 RP0 ; __overlay_dispatch.asm:64      INC16 RP0
.org 0x3D1A
    LD R4,[0xF000] ; __overlay_dispatch.asm:65      LD R4,[0xF000]
.org 0x3D1E
    STX [RP0],R4 ; __overlay_dispatch.asm:66      STX [RP0],R4
.org 0x3D20
    LD R0,[0x8503] ; __overlay_dispatch.asm:67      LD R0,[__ovl_depth]
.org 0x3D24
    INC R0 ; __overlay_dispatch.asm:68      INC R0
.org 0x3D26
    ST [0x8503],R0 ; __overlay_dispatch.asm:69      ST [__ovl_depth],R0
.org 0x3D2A
    POP16 RP2 ; __overlay_dispatch.asm:70      POP16 RP2
.org 0x3D2C
    ST [0xF000],R4 ; __overlay_dispatch.asm:71      ST [0xF000],R4
.org 0x3D30
    POP16 RP0 ; __overlay_dispatch.asm:72      POP16 RP0
.org 0x3D32
    LDI16 RP1,0x3D3B ; __overlay_dispatch.asm:73      LDI16 RP1,__ovl_return
.org 0x3D36
    PUSH16 RP1 ; __overlay_dispatch.asm:74      PUSH16 RP1
.org 0x3D38
    PUSH16 RP0 ; __overlay_dispatch.asm:75      PUSH16 RP0
.org 0x3D3A
    RET ; __overlay_dispatch.asm:76      RET
.org 0x3D3B
    PUSH16 RP0 ; __overlay_dispatch.asm:78      PUSH16 RP0
.org 0x3D3D
    LD R0,[0x8503] ; __overlay_dispatch.asm:79      LD R0,[__ovl_depth]
.org 0x3D41
    DEC R0 ; __overlay_dispatch.asm:80      DEC R0
.org 0x3D43
    ST [0x8503],R0 ; __overlay_dispatch.asm:81      ST [__ovl_depth],R0
.org 0x3D47
    LDI R1,0x00 ; __overlay_dispatch.asm:82      LDI R1,0
.org 0x3D4A
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:83      ADD16 RP0,RP0
.org 0x3D4C
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:84      ADD16 RP0,RP0
.org 0x3D4E
    LDI16 RP2,0x8504 ; __overlay_dispatch.asm:85      LDI16 RP2,__ovl_records
.org 0x3D52
    ADD16 RP0,RP2 ; __overlay_dispatch.asm:86      ADD16 RP0,RP2
.org 0x3D54
    LDX16 RP1,[RP0] ; __overlay_dispatch.asm:87      LDX16 RP1,[RP0]
.org 0x3D56
    INC16 RP0 ; __overlay_dispatch.asm:88      INC16 RP0
.org 0x3D58
    INC16 RP0 ; __overlay_dispatch.asm:89      INC16 RP0
.org 0x3D5A
    LDX R4,[RP0] ; __overlay_dispatch.asm:90      LDX R4,[RP0]
.org 0x3D5C
    ST [0xF000],R4 ; __overlay_dispatch.asm:91      ST [0xF000],R4
.org 0x3D60
    POP16 RP0 ; __overlay_dispatch.asm:92      POP16 RP0
.org 0x3D62
    PUSH16 RP1 ; __overlay_dispatch.asm:93      PUSH16 RP1
.org 0x3D64
    RET ; __overlay_dispatch.asm:94      RET
.org 0x3D65
    DI ; __overlay_dispatch.asm:96      DI
.org 0x3D66
    HALT ; __overlay_dispatch.asm:97      HALT
.org 0x3D67
    JR -4 ; __overlay_dispatch.asm:98      JR __ovl_fault
.org 0x3D69
    RET ; ahn8_hal.c:13      RET
.org 0x3D6A
    LDI16 RP1,0x0008 ; ahn8_hal.c:17      LDI16 RP1,8
.org 0x3D6E
    SUB16 RP3,RP1 ; ahn8_hal.c:18      SUB16 RP3,RP1
.org 0x3D70
    LDI16 RP1,0xA000 ; ahn8_hal.c:19      LDI16 RP1,0xA000
.org 0x3D74
    CMP16 RP3,RP1 ; ahn8_hal.c:20      CMP16 RP3,RP1
.org 0x3D76
    BHS +3 ; ahn8_hal.c:21      BHS +3
.org 0x3D78
    JMP 0x4391 ; ahn8_hal.c:22      JMP __frame_fault
.org 0x3D7B
    LDS16 RP0,[SP+2] ; ahn8_hal.c:23      LDS16 RP0,[SP+2]
.org 0x3D7E
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:24      STXI16 [RP3+0],RP0
.org 0x3D81
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:27      LDXI16 RP0,[RP3+0]
.org 0x3D84
    LDI16 RP1,0x0007 ; ahn8_hal.c:28      LDI16 RP1,0x0007
.org 0x3D88
    CMP16 RP0,RP1 ; ahn8_hal.c:29      CMP16 RP0,RP1
.org 0x3D8A
    BLS +6 ; ahn8_hal.c:30      BLS L_4
.org 0x3D8C
    LDI16 RP0,0x0082 ; ahn8_hal.c:32      LDI16 RP0,0x0082
.org 0x3D90
    JR +29 ; ahn8_hal.c:33      JR L_1
.org 0x3D92
    LDI16 RP0,0xF100 ; ahn8_hal.c:36      LDI16 RP0,0xF100
.org 0x3D96
    PUSH16 RP0 ; ahn8_hal.c:37      PUSH16 RP0
.org 0x3D98
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:38      LDXI16 RP0,[RP3+0]
.org 0x3D9B
    LDI R1,0x00 ; ahn8_hal.c:39      LDI R1,0
.org 0x3D9E
    LDI R1,0x00 ; ahn8_hal.c:40      LDI R1,0
.org 0x3DA1
    POP16 RP1 ; ahn8_hal.c:41      POP16 RP1
.org 0x3DA3
    STX [RP1],R0 ; ahn8_hal.c:42      STX [RP1],R0
.org 0x3DA5
    LDI16 RP0,0x0000 ; ahn8_hal.c:43      LDI16 RP0,0x0000
.org 0x3DA9
    JR +4 ; ahn8_hal.c:44      JR L_1
.org 0x3DAB
    LDI16 RP0,0x0000 ; ahn8_hal.c:46      LDI16 RP0,0
.org 0x3DAF
    LDI16 RP1,0x0008 ; ahn8_hal.c:48      LDI16 RP1,8
.org 0x3DB3
    ADD16 RP3,RP1 ; ahn8_hal.c:49      ADD16 RP3,RP1
.org 0x3DB5
    RET ; ahn8_hal.c:50      RET
.org 0x3DB6
    LDI16 RP1,0x0008 ; ahn8_hal.c:54      LDI16 RP1,8
.org 0x3DBA
    SUB16 RP3,RP1 ; ahn8_hal.c:55      SUB16 RP3,RP1
.org 0x3DBC
    LDI16 RP1,0xA000 ; ahn8_hal.c:56      LDI16 RP1,0xA000
.org 0x3DC0
    CMP16 RP3,RP1 ; ahn8_hal.c:57      CMP16 RP3,RP1
.org 0x3DC2
    BHS +3 ; ahn8_hal.c:58      BHS +3
.org 0x3DC4
    JMP 0x4391 ; ahn8_hal.c:59      JMP __frame_fault
.org 0x3DC7
    LDS16 RP0,[SP+6] ; ahn8_hal.c:60      LDS16 RP0,[SP+6]
.org 0x3DCA
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:61      STXI16 [RP3+0],RP0
.org 0x3DCD
    LDS16 RP0,[SP+4] ; ahn8_hal.c:62      LDS16 RP0,[SP+4]
.org 0x3DD0
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:63      STXI16 [RP3+2],RP0
.org 0x3DD3
    LDS16 RP0,[SP+2] ; ahn8_hal.c:64      LDS16 RP0,[SP+2]
.org 0x3DD6
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:65      STXI16 [RP3+4],RP0
.org 0x3DD9
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:69      LDXI16 RP0,[RP3+4]
.org 0x3DDC
    OR R0,R1 ; ahn8_hal.c:70      OR R0,R1
.org 0x3DDE
    BEQ +44 ; ahn8_hal.c:71      BEQ L_12
.org 0x3DE0
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:73      LDXI16 RP0,[RP3+4]
.org 0x3DE3
    DEC16 RP0 ; ahn8_hal.c:74      DEC16 RP0
.org 0x3DE5
    PUSH16 RP0 ; ahn8_hal.c:75      PUSH16 RP0
.org 0x3DE7
    LDI16 RP0,0xFFFF ; ahn8_hal.c:76      LDI16 RP0,0xFFFF
.org 0x3DEB
    LDXI16 RP1,[RP3+0] ; ahn8_hal.c:77      LDXI16 RP1,[RP3+0]
.org 0x3DEE
    SUB16 RP0,RP1 ; ahn8_hal.c:78      SUB16 RP0,RP1
.org 0x3DF0
    MOV16 RP1,RP0 ; ahn8_hal.c:79      MOV16 RP1,RP0
.org 0x3DF2
    POP16 RP0 ; ahn8_hal.c:80      POP16 RP0
.org 0x3DF4
    CMP16 RP0,RP1 ; ahn8_hal.c:81      CMP16 RP0,RP1
.org 0x3DF6
    LDI16 RP0,0x0001 ; ahn8_hal.c:82      LDI16 RP0,1
.org 0x3DFA
    BHI +4 ; ahn8_hal.c:83      BHI +4
.org 0x3DFC
    LDI16 RP0,0x0000 ; ahn8_hal.c:84      LDI16 RP0,0
.org 0x3E00
    OR R0,R1 ; ahn8_hal.c:85      OR R0,R1
.org 0x3E02
    LDI16 RP0,0x0000 ; ahn8_hal.c:86      LDI16 RP0,0
.org 0x3E06
    BEQ +2 ; ahn8_hal.c:87      BEQ +2
.org 0x3E08
    INC16 RP0 ; ahn8_hal.c:88      INC16 RP0
.org 0x3E0A
    JR +4 ; ahn8_hal.c:89      JR L_13
.org 0x3E0C
    LDI16 RP0,0x0000 ; ahn8_hal.c:91      LDI16 RP0,0
.org 0x3E10
    OR R0,R1 ; ahn8_hal.c:93      OR R0,R1
.org 0x3E12
    BEQ +6 ; ahn8_hal.c:94      BEQ L_10
.org 0x3E14
    LDI16 RP0,0x0082 ; ahn8_hal.c:96      LDI16 RP0,0x0082
.org 0x3E18
    JR +73 ; ahn8_hal.c:97      JR L_6
.org 0x3E1A
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:100      LDXI16 RP0,[RP3+0]
.org 0x3E1D
    PUSH16 RP0 ; ahn8_hal.c:101      PUSH16 RP0
.org 0x3E1F
    CALL 0x42E9 ; ahn8_hal.c:102      CALL fn_vaddr_35
.org 0x3E22
    ADJSP +2 ; ahn8_hal.c:103      ADJSP +2
.org 0x3E24
    LDI16 RP0,0x0000 ; ahn8_hal.c:105      LDI16 RP0,0x0000
.org 0x3E28
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:106      STXI16 [RP3+6],RP0
.org 0x3E2B
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:108      LDXI16 RP0,[RP3+6]
.org 0x3E2E
    LDXI16 RP1,[RP3+4] ; ahn8_hal.c:109      LDXI16 RP1,[RP3+4]
.org 0x3E31
    CMP16 RP0,RP1 ; ahn8_hal.c:110      CMP16 RP0,RP1
.org 0x3E33
    BHS +36 ; ahn8_hal.c:111      BHS L_17
.org 0x3E35
    LDI16 RP0,0xF106 ; ahn8_hal.c:113      LDI16 RP0,0xF106
.org 0x3E39
    PUSH16 RP0 ; ahn8_hal.c:114      PUSH16 RP0
.org 0x3E3B
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:115      LDXI16 RP0,[RP3+2]
.org 0x3E3E
    LDXI16 RP1,[RP3+6] ; ahn8_hal.c:116      LDXI16 RP1,[RP3+6]
.org 0x3E41
    ADD16 RP0,RP1 ; ahn8_hal.c:117      ADD16 RP0,RP1
.org 0x3E43
    LDX R0,[RP0] ; ahn8_hal.c:118      LDX R0,[RP0]
.org 0x3E45
    LDI R1,0x00 ; ahn8_hal.c:119      LDI R1,0
.org 0x3E48
    LDI R1,0x00 ; ahn8_hal.c:120      LDI R1,0
.org 0x3E4B
    POP16 RP1 ; ahn8_hal.c:121      POP16 RP1
.org 0x3E4D
    STX [RP1],R0 ; ahn8_hal.c:122      STX [RP1],R0
.org 0x3E4F
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:124      LDXI16 RP0,[RP3+6]
.org 0x3E52
    INC16 RP0 ; ahn8_hal.c:125      INC16 RP0
.org 0x3E54
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:126      STXI16 [RP3+6],RP0
.org 0x3E57
    JR -46 ; ahn8_hal.c:127      JR L_15
.org 0x3E59
    LDI16 RP0,0x0000 ; ahn8_hal.c:131      LDI16 RP0,0x0000
.org 0x3E5D
    JR +4 ; ahn8_hal.c:132      JR L_6
.org 0x3E5F
    LDI16 RP0,0x0000 ; ahn8_hal.c:134      LDI16 RP0,0
.org 0x3E63
    LDI16 RP1,0x0008 ; ahn8_hal.c:136      LDI16 RP1,8
.org 0x3E67
    ADD16 RP3,RP1 ; ahn8_hal.c:137      ADD16 RP3,RP1
.org 0x3E69
    RET ; ahn8_hal.c:138      RET
.org 0x3E6A
    LDI16 RP1,0x0008 ; ahn8_hal.c:142      LDI16 RP1,8
.org 0x3E6E
    SUB16 RP3,RP1 ; ahn8_hal.c:143      SUB16 RP3,RP1
.org 0x3E70
    LDI16 RP1,0xA000 ; ahn8_hal.c:144      LDI16 RP1,0xA000
.org 0x3E74
    CMP16 RP3,RP1 ; ahn8_hal.c:145      CMP16 RP3,RP1
.org 0x3E76
    BHS +3 ; ahn8_hal.c:146      BHS +3
.org 0x3E78
    JMP 0x4391 ; ahn8_hal.c:147      JMP __frame_fault
.org 0x3E7B
    LDS16 RP0,[SP+4] ; ahn8_hal.c:148      LDS16 RP0,[SP+4]
.org 0x3E7E
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:149      STXI16 [RP3+0],RP0
.org 0x3E81
    LDS16 RP0,[SP+2] ; ahn8_hal.c:150      LDS16 RP0,[SP+2]
.org 0x3E84
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:151      STXI16 [RP3+2],RP0
.org 0x3E87
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:154      LDXI16 RP0,[RP3+0]
.org 0x3E8A
    LDI16 RP1,0x00FF ; ahn8_hal.c:155      LDI16 RP1,0x00FF
.org 0x3E8E
    CMP16 RP0,RP1 ; ahn8_hal.c:156      CMP16 RP0,RP1
.org 0x3E90
    BHI +31 ; ahn8_hal.c:157      BHI L_23
.org 0x3E92
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:159      LDXI16 RP0,[RP3+2]
.org 0x3E95
    LDI16 RP1,0x0FFF ; ahn8_hal.c:160      LDI16 RP1,0x0FFF
.org 0x3E99
    CMP16 RP0,RP1 ; ahn8_hal.c:161      CMP16 RP0,RP1
.org 0x3E9B
    LDI16 RP0,0x0001 ; ahn8_hal.c:162      LDI16 RP0,1
.org 0x3E9F
    BHI +4 ; ahn8_hal.c:163      BHI +4
.org 0x3EA1
    LDI16 RP0,0x0000 ; ahn8_hal.c:164      LDI16 RP0,0
.org 0x3EA5
    OR R0,R1 ; ahn8_hal.c:165      OR R0,R1
.org 0x3EA7
    LDI16 RP0,0x0000 ; ahn8_hal.c:166      LDI16 RP0,0
.org 0x3EAB
    BEQ +2 ; ahn8_hal.c:167      BEQ +2
.org 0x3EAD
    INC16 RP0 ; ahn8_hal.c:168      INC16 RP0
.org 0x3EAF
    JR +4 ; ahn8_hal.c:169      JR L_24
.org 0x3EB1
    LDI16 RP0,0x0001 ; ahn8_hal.c:171      LDI16 RP0,1
.org 0x3EB5
    OR R0,R1 ; ahn8_hal.c:173      OR R0,R1
.org 0x3EB7
    BEQ +6 ; ahn8_hal.c:174      BEQ L_21
.org 0x3EB9
    LDI16 RP0,0x0082 ; ahn8_hal.c:176      LDI16 RP0,0x0082
.org 0x3EBD
    JR +106 ; ahn8_hal.c:177      JR L_18
.org 0x3EBF
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:180      LDXI16 RP0,[RP3+0]
.org 0x3EC2
    SHL R0 ; ahn8_hal.c:181      SHL R0
.org 0x3EC4
    RCL R1 ; ahn8_hal.c:182      RCL R1
.org 0x3EC6
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:183      STXI16 [RP3+0],RP0
.org 0x3EC9
    LDI16 RP0,0xF110 ; ahn8_hal.c:185      LDI16 RP0,0xF110
.org 0x3ECD
    PUSH16 RP0 ; ahn8_hal.c:186      PUSH16 RP0
.org 0x3ECF
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:187      LDXI16 RP0,[RP3+0]
.org 0x3ED2
    LDI R1,0x00 ; ahn8_hal.c:188      LDI R1,0
.org 0x3ED5
    LDI R1,0x00 ; ahn8_hal.c:189      LDI R1,0
.org 0x3ED8
    POP16 RP1 ; ahn8_hal.c:190      POP16 RP1
.org 0x3EDA
    STX [RP1],R0 ; ahn8_hal.c:191      STX [RP1],R0
.org 0x3EDC
    LDI16 RP0,0xF111 ; ahn8_hal.c:193      LDI16 RP0,0xF111
.org 0x3EE0
    PUSH16 RP0 ; ahn8_hal.c:194      PUSH16 RP0
.org 0x3EE2
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:195      LDXI16 RP0,[RP3+0]
.org 0x3EE5
    MOV R0,R1 ; ahn8_hal.c:196      MOV R0,R1
.org 0x3EE7
    LDI R1,0x00 ; ahn8_hal.c:197      LDI R1,0
.org 0x3EEA
    LDI R1,0x00 ; ahn8_hal.c:198      LDI R1,0
.org 0x3EED
    LDI R1,0x00 ; ahn8_hal.c:199      LDI R1,0
.org 0x3EF0
    POP16 RP1 ; ahn8_hal.c:200      POP16 RP1
.org 0x3EF2
    STX [RP1],R0 ; ahn8_hal.c:201      STX [RP1],R0
.org 0x3EF4
    LDI16 RP0,0xF112 ; ahn8_hal.c:203      LDI16 RP0,0xF112
.org 0x3EF8
    PUSH16 RP0 ; ahn8_hal.c:204      PUSH16 RP0
.org 0x3EFA
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:205      LDXI16 RP0,[RP3+2]
.org 0x3EFD
    LDI R1,0x00 ; ahn8_hal.c:206      LDI R1,0
.org 0x3F00
    LDI R1,0x00 ; ahn8_hal.c:207      LDI R1,0
.org 0x3F03
    POP16 RP1 ; ahn8_hal.c:208      POP16 RP1
.org 0x3F05
    STX [RP1],R0 ; ahn8_hal.c:209      STX [RP1],R0
.org 0x3F07
    LDI16 RP0,0xF112 ; ahn8_hal.c:211      LDI16 RP0,0xF112
.org 0x3F0B
    PUSH16 RP0 ; ahn8_hal.c:212      PUSH16 RP0
.org 0x3F0D
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:213      LDXI16 RP0,[RP3+2]
.org 0x3F10
    MOV R0,R1 ; ahn8_hal.c:214      MOV R0,R1
.org 0x3F12
    LDI R1,0x00 ; ahn8_hal.c:215      LDI R1,0
.org 0x3F15
    LDI R1,0x00 ; ahn8_hal.c:216      LDI R1,0
.org 0x3F18
    LDI R1,0x00 ; ahn8_hal.c:217      LDI R1,0
.org 0x3F1B
    POP16 RP1 ; ahn8_hal.c:218      POP16 RP1
.org 0x3F1D
    STX [RP1],R0 ; ahn8_hal.c:219      STX [RP1],R0
.org 0x3F1F
    LDI16 RP0,0x0000 ; ahn8_hal.c:221      LDI16 RP0,0x0000
.org 0x3F23
    JR +4 ; ahn8_hal.c:222      JR L_18
.org 0x3F25
    LDI16 RP0,0x0000 ; ahn8_hal.c:224      LDI16 RP0,0
.org 0x3F29
    LDI16 RP1,0x0008 ; ahn8_hal.c:226      LDI16 RP1,8
.org 0x3F2D
    ADD16 RP3,RP1 ; ahn8_hal.c:227      ADD16 RP3,RP1
.org 0x3F2F
    RET ; ahn8_hal.c:228      RET
.org 0x3F30
    LDI16 RP1,0x000A ; ahn8_hal.c:232      LDI16 RP1,10
.org 0x3F34
    SUB16 RP3,RP1 ; ahn8_hal.c:233      SUB16 RP3,RP1
.org 0x3F36
    LDI16 RP1,0xA000 ; ahn8_hal.c:234      LDI16 RP1,0xA000
.org 0x3F3A
    CMP16 RP3,RP1 ; ahn8_hal.c:235      CMP16 RP3,RP1
.org 0x3F3C
    BHS +3 ; ahn8_hal.c:236      BHS +3
.org 0x3F3E
    JMP 0x4391 ; ahn8_hal.c:237      JMP __frame_fault
.org 0x3F41
    LDS16 RP0,[SP+10] ; ahn8_hal.c:238      LDS16 RP0,[SP+10]
.org 0x3F44
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:239      STXI16 [RP3+0],RP0
.org 0x3F47
    LDS16 RP0,[SP+8] ; ahn8_hal.c:240      LDS16 RP0,[SP+8]
.org 0x3F4A
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:241      STXI16 [RP3+2],RP0
.org 0x3F4D
    LDS16 RP0,[SP+6] ; ahn8_hal.c:242      LDS16 RP0,[SP+6]
.org 0x3F50
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:243      STXI16 [RP3+4],RP0
.org 0x3F53
    LDS16 RP0,[SP+4] ; ahn8_hal.c:244      LDS16 RP0,[SP+4]
.org 0x3F56
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:245      STXI16 [RP3+6],RP0
.org 0x3F59
    LDS16 RP0,[SP+2] ; ahn8_hal.c:246      LDS16 RP0,[SP+2]
.org 0x3F5C
    STXI16 [RP3+8],RP0 ; ahn8_hal.c:247      STXI16 [RP3+8],RP0
.org 0x3F5F
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:250      LDXI16 RP0,[RP3+0]
.org 0x3F62
    LDI16 RP1,0x0040 ; ahn8_hal.c:251      LDI16 RP1,0x0040
.org 0x3F66
    CMP16 RP0,RP1 ; ahn8_hal.c:252      CMP16 RP0,RP1
.org 0x3F68
    BHS +31 ; ahn8_hal.c:253      BHS L_30
.org 0x3F6A
    LDXI16 RP0,[RP3+8] ; ahn8_hal.c:255      LDXI16 RP0,[RP3+8]
.org 0x3F6D
    LDI16 RP1,0x0003 ; ahn8_hal.c:256      LDI16 RP1,0x0003
.org 0x3F71
    CMP16 RP0,RP1 ; ahn8_hal.c:257      CMP16 RP0,RP1
.org 0x3F73
    LDI16 RP0,0x0001 ; ahn8_hal.c:258      LDI16 RP0,1
.org 0x3F77
    BHI +4 ; ahn8_hal.c:259      BHI +4
.org 0x3F79
    LDI16 RP0,0x0000 ; ahn8_hal.c:260      LDI16 RP0,0
.org 0x3F7D
    OR R0,R1 ; ahn8_hal.c:261      OR R0,R1
.org 0x3F7F
    LDI16 RP0,0x0000 ; ahn8_hal.c:262      LDI16 RP0,0
.org 0x3F83
    BEQ +2 ; ahn8_hal.c:263      BEQ +2
.org 0x3F85
    INC16 RP0 ; ahn8_hal.c:264      INC16 RP0
.org 0x3F87
    JR +4 ; ahn8_hal.c:265      JR L_31
.org 0x3F89
    LDI16 RP0,0x0001 ; ahn8_hal.c:267      LDI16 RP0,1
.org 0x3F8D
    OR R0,R1 ; ahn8_hal.c:269      OR R0,R1
.org 0x3F8F
    BEQ +6 ; ahn8_hal.c:270      BEQ L_28
.org 0x3F91
    LDI16 RP0,0x0082 ; ahn8_hal.c:272      LDI16 RP0,0x0082
.org 0x3F95
    JR +110 ; ahn8_hal.c:273      JR L_25
.org 0x3F97
    LDI16 RP0,0xF600 ; ahn8_hal.c:276      LDI16 RP0,0xF600
.org 0x3F9B
    PUSH16 RP0 ; ahn8_hal.c:277      PUSH16 RP0
.org 0x3F9D
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:278      LDXI16 RP0,[RP3+0]
.org 0x3FA0
    SHL R0 ; ahn8_hal.c:279      SHL R0
.org 0x3FA2
    RCL R1 ; ahn8_hal.c:280      RCL R1
.org 0x3FA4
    SHL R0 ; ahn8_hal.c:281      SHL R0
.org 0x3FA6
    RCL R1 ; ahn8_hal.c:282      RCL R1
.org 0x3FA8
    SHL R0 ; ahn8_hal.c:283      SHL R0
.org 0x3FAA
    RCL R1 ; ahn8_hal.c:284      RCL R1
.org 0x3FAC
    MOV16 RP1,RP0 ; ahn8_hal.c:285      MOV16 RP1,RP0
.org 0x3FAE
    POP16 RP0 ; ahn8_hal.c:286      POP16 RP0
.org 0x3FB0
    ADD16 RP0,RP1 ; ahn8_hal.c:287      ADD16 RP0,RP1
.org 0x3FB2
    PUSH16 RP0 ; ahn8_hal.c:288      PUSH16 RP0
.org 0x3FB4
    CALL 0x42E9 ; ahn8_hal.c:289      CALL fn_vaddr_35
.org 0x3FB7
    ADJSP +2 ; ahn8_hal.c:290      ADJSP +2
.org 0x3FB9
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:291      LDXI16 RP0,[RP3+2]
.org 0x3FBC
    PUSH16 RP0 ; ahn8_hal.c:292      PUSH16 RP0
.org 0x3FBE
    CALL 0x4347 ; ahn8_hal.c:293      CALL fn_vword_36
.org 0x3FC1
    ADJSP +2 ; ahn8_hal.c:294      ADJSP +2
.org 0x3FC3
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:295      LDXI16 RP0,[RP3+4]
.org 0x3FC6
    PUSH16 RP0 ; ahn8_hal.c:296      PUSH16 RP0
.org 0x3FC8
    CALL 0x4347 ; ahn8_hal.c:297      CALL fn_vword_36
.org 0x3FCB
    ADJSP +2 ; ahn8_hal.c:298      ADJSP +2
.org 0x3FCD
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:300      LDXI16 RP0,[RP3+6]
.org 0x3FD0
    PUSH16 RP0 ; ahn8_hal.c:301      PUSH16 RP0
.org 0x3FD2
    CALL 0x4347 ; ahn8_hal.c:302      CALL fn_vword_36
.org 0x3FD5
    ADJSP +2 ; ahn8_hal.c:303      ADJSP +2
.org 0x3FD7
    LDI16 RP0,0xF106 ; ahn8_hal.c:304      LDI16 RP0,0xF106
.org 0x3FDB
    PUSH16 RP0 ; ahn8_hal.c:305      PUSH16 RP0
.org 0x3FDD
    LDXI16 RP0,[RP3+8] ; ahn8_hal.c:306      LDXI16 RP0,[RP3+8]
.org 0x3FE0
    LDI R1,0x00 ; ahn8_hal.c:307      LDI R1,0
.org 0x3FE3
    LDI R1,0x00 ; ahn8_hal.c:308      LDI R1,0
.org 0x3FE6
    POP16 RP1 ; ahn8_hal.c:309      POP16 RP1
.org 0x3FE8
    STX [RP1],R0 ; ahn8_hal.c:310      STX [RP1],R0
.org 0x3FEA
    LDI16 RP0,0xF106 ; ahn8_hal.c:311      LDI16 RP0,0xF106
.org 0x3FEE
    PUSH16 RP0 ; ahn8_hal.c:312      PUSH16 RP0
.org 0x3FF0
    LDI16 RP0,0x0000 ; ahn8_hal.c:313      LDI16 RP0,0x0000
.org 0x3FF4
    LDI R1,0x00 ; ahn8_hal.c:314      LDI R1,0
.org 0x3FF7
    POP16 RP1 ; ahn8_hal.c:315      POP16 RP1
.org 0x3FF9
    STX [RP1],R0 ; ahn8_hal.c:316      STX [RP1],R0
.org 0x3FFB
    LDI16 RP0,0x0000 ; ahn8_hal.c:318      LDI16 RP0,0x0000
.org 0x3FFF
    JR +4 ; ahn8_hal.c:319      JR L_25
.org 0x4001
    LDI16 RP0,0x0000 ; ahn8_hal.c:321      LDI16 RP0,0
.org 0x4005
    LDI16 RP1,0x000A ; ahn8_hal.c:323      LDI16 RP1,10
.org 0x4009
    ADD16 RP3,RP1 ; ahn8_hal.c:324      ADD16 RP3,RP1
.org 0x400B
    RET ; ahn8_hal.c:325      RET
.org 0x400C
    LDI16 RP1,0x0008 ; ahn8_hal.c:329      LDI16 RP1,8
.org 0x4010
    SUB16 RP3,RP1 ; ahn8_hal.c:330      SUB16 RP3,RP1
.org 0x4012
    LDI16 RP1,0xA000 ; ahn8_hal.c:331      LDI16 RP1,0xA000
.org 0x4016
    CMP16 RP3,RP1 ; ahn8_hal.c:332      CMP16 RP3,RP1
.org 0x4018
    BHS +3 ; ahn8_hal.c:333      BHS +3
.org 0x401A
    JMP 0x4391 ; ahn8_hal.c:334      JMP __frame_fault
.org 0x401D
    LDS16 RP0,[SP+2] ; ahn8_hal.c:335      LDS16 RP0,[SP+2]
.org 0x4020
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:336      STXI16 [RP3+0],RP0
.org 0x4023
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:340      LDXI16 RP0,[RP3+0]
.org 0x4026
    LDI16 RP1,0x7FFF ; ahn8_hal.c:341      LDI16 RP1,0x7FFF
.org 0x402A
    CMP16 RP0,RP1 ; ahn8_hal.c:342      CMP16 RP0,RP1
.org 0x402C
    BLS +6 ; ahn8_hal.c:343      BLS L_36
.org 0x402E
    LDI16 RP0,0x0082 ; ahn8_hal.c:345      LDI16 RP0,0x0082
.org 0x4032
    JR +33 ; ahn8_hal.c:346      JR L_32
.org 0x4034
    CALL 0x0F9D ; ahn8_hal.c:349      CALL c_61686E385F6D696C6C6973
.org 0x4037
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:350      STXI16 [RP3+2],RP0
.org 0x403A
    CALL 0x0F9D ; ahn8_hal.c:353      CALL c_61686E385F6D696C6C6973
.org 0x403D
    LDXI16 RP1,[RP3+2] ; ahn8_hal.c:354      LDXI16 RP1,[RP3+2]
.org 0x4040
    SUB16 RP0,RP1 ; ahn8_hal.c:355      SUB16 RP0,RP1
.org 0x4042
    LDXI16 RP1,[RP3+0] ; ahn8_hal.c:356      LDXI16 RP1,[RP3+0]
.org 0x4045
    CMP16 RP0,RP1 ; ahn8_hal.c:357      CMP16 RP0,RP1
.org 0x4047
    BHS +2 ; ahn8_hal.c:358      BHS L_41
.org 0x4049
    JR -17 ; ahn8_hal.c:362      JR L_39
.org 0x404B
    LDI16 RP0,0x0000 ; ahn8_hal.c:366      LDI16 RP0,0x0000
.org 0x404F
    JR +4 ; ahn8_hal.c:367      JR L_32
.org 0x4051
    LDI16 RP0,0x0000 ; ahn8_hal.c:369      LDI16 RP0,0
.org 0x4055
    LDI16 RP1,0x0008 ; ahn8_hal.c:371      LDI16 RP1,8
.org 0x4059
    ADD16 RP3,RP1 ; ahn8_hal.c:372      ADD16 RP3,RP1
.org 0x405B
    RET ; ahn8_hal.c:373      RET
.org 0x405C
    LDI16 RP1,0x0008 ; ahn8_hal.c:377      LDI16 RP1,8
.org 0x4060
    SUB16 RP3,RP1 ; ahn8_hal.c:378      SUB16 RP3,RP1
.org 0x4062
    LDI16 RP1,0xA000 ; ahn8_hal.c:379      LDI16 RP1,0xA000
.org 0x4066
    CMP16 RP3,RP1 ; ahn8_hal.c:380      CMP16 RP3,RP1
.org 0x4068
    BHS +3 ; ahn8_hal.c:381      BHS +3
.org 0x406A
    JMP 0x4391 ; ahn8_hal.c:382      JMP __frame_fault
.org 0x406D
    LDS16 RP0,[SP+8] ; ahn8_hal.c:383      LDS16 RP0,[SP+8]
.org 0x4070
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:384      STXI16 [RP3+0],RP0
.org 0x4073
    LDS16 RP0,[SP+6] ; ahn8_hal.c:385      LDS16 RP0,[SP+6]
.org 0x4076
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:386      STXI16 [RP3+2],RP0
.org 0x4079
    LDS16 RP0,[SP+4] ; ahn8_hal.c:387      LDS16 RP0,[SP+4]
.org 0x407C
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:388      STXI16 [RP3+4],RP0
.org 0x407F
    LDS16 RP0,[SP+2] ; ahn8_hal.c:389      LDS16 RP0,[SP+2]
.org 0x4082
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:390      STXI16 [RP3+6],RP0
.org 0x4085
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:393      LDXI16 RP0,[RP3+0]
.org 0x4088
    LDI16 RP1,0x0008 ; ahn8_hal.c:394      LDI16 RP1,0x0008
.org 0x408C
    CMP16 RP0,RP1 ; ahn8_hal.c:395      CMP16 RP0,RP1
.org 0x408E
    BHS +31 ; ahn8_hal.c:396      BHS L_50
.org 0x4090
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:398      LDXI16 RP0,[RP3+4]
.org 0x4093
    LDI16 RP1,0x007F ; ahn8_hal.c:399      LDI16 RP1,0x007F
.org 0x4097
    CMP16 RP0,RP1 ; ahn8_hal.c:400      CMP16 RP0,RP1
.org 0x4099
    LDI16 RP0,0x0001 ; ahn8_hal.c:401      LDI16 RP0,1
.org 0x409D
    BHI +4 ; ahn8_hal.c:402      BHI +4
.org 0x409F
    LDI16 RP0,0x0000 ; ahn8_hal.c:403      LDI16 RP0,0
.org 0x40A3
    OR R0,R1 ; ahn8_hal.c:404      OR R0,R1
.org 0x40A5
    LDI16 RP0,0x0000 ; ahn8_hal.c:405      LDI16 RP0,0
.org 0x40A9
    BEQ +2 ; ahn8_hal.c:406      BEQ +2
.org 0x40AB
    INC16 RP0 ; ahn8_hal.c:407      INC16 RP0
.org 0x40AD
    JR +4 ; ahn8_hal.c:408      JR L_51
.org 0x40AF
    LDI16 RP0,0x0001 ; ahn8_hal.c:410      LDI16 RP0,1
.org 0x40B3
    OR R0,R1 ; ahn8_hal.c:412      OR R0,R1
.org 0x40B5
    BNE +31 ; ahn8_hal.c:413      BNE L_48
.org 0x40B7
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:415      LDXI16 RP0,[RP3+6]
.org 0x40BA
    LDI16 RP1,0x00FF ; ahn8_hal.c:416      LDI16 RP1,0x00FF
.org 0x40BE
    CMP16 RP0,RP1 ; ahn8_hal.c:417      CMP16 RP0,RP1
.org 0x40C0
    LDI16 RP0,0x0001 ; ahn8_hal.c:418      LDI16 RP0,1
.org 0x40C4
    BHI +4 ; ahn8_hal.c:419      BHI +4
.org 0x40C6
    LDI16 RP0,0x0000 ; ahn8_hal.c:420      LDI16 RP0,0
.org 0x40CA
    OR R0,R1 ; ahn8_hal.c:421      OR R0,R1
.org 0x40CC
    LDI16 RP0,0x0000 ; ahn8_hal.c:422      LDI16 RP0,0
.org 0x40D0
    BEQ +2 ; ahn8_hal.c:423      BEQ +2
.org 0x40D2
    INC16 RP0 ; ahn8_hal.c:424      INC16 RP0
.org 0x40D4
    JR +4 ; ahn8_hal.c:425      JR L_49
.org 0x40D6
    LDI16 RP0,0x0001 ; ahn8_hal.c:427      LDI16 RP0,1
.org 0x40DA
    OR R0,R1 ; ahn8_hal.c:429      OR R0,R1
.org 0x40DC
    BEQ +7 ; ahn8_hal.c:430      BEQ L_46
.org 0x40DE
    LDI16 RP0,0x0082 ; ahn8_hal.c:432      LDI16 RP0,0x0082
.org 0x40E2
    JMP 0x4285 ; ahn8_hal.c:433      JMP L_43
.org 0x40E5
    LDI16 RP0,0xF202 ; ahn8_hal.c:436      LDI16 RP0,0xF202
.org 0x40E9
    PUSH16 RP0 ; ahn8_hal.c:437      PUSH16 RP0
.org 0x40EB
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:438      LDXI16 RP0,[RP3+0]
.org 0x40EE
    LDI R1,0x00 ; ahn8_hal.c:439      LDI R1,0
.org 0x40F1
    LDI R1,0x00 ; ahn8_hal.c:440      LDI R1,0
.org 0x40F4
    POP16 RP1 ; ahn8_hal.c:441      POP16 RP1
.org 0x40F6
    STX [RP1],R0 ; ahn8_hal.c:442      STX [RP1],R0
.org 0x40F8
    LDI16 RP0,0xF213 ; ahn8_hal.c:444      LDI16 RP0,0xF213
.org 0x40FC
    PUSH16 RP0 ; ahn8_hal.c:445      PUSH16 RP0
.org 0x40FE
    LDI16 RP0,0x0008 ; ahn8_hal.c:446      LDI16 RP0,0x0008
.org 0x4102
    LDI R1,0x00 ; ahn8_hal.c:447      LDI R1,0
.org 0x4105
    POP16 RP1 ; ahn8_hal.c:448      POP16 RP1
.org 0x4107
    STX [RP1],R0 ; ahn8_hal.c:449      STX [RP1],R0
.org 0x4109
    LDI16 RP0,0xF200 ; ahn8_hal.c:451      LDI16 RP0,0xF200
.org 0x410D
    PUSH16 RP0 ; ahn8_hal.c:452      PUSH16 RP0
.org 0x410F
    LDI16 RP0,0x0001 ; ahn8_hal.c:453      LDI16 RP0,0x0001
.org 0x4113
    LDI R1,0x00 ; ahn8_hal.c:454      LDI R1,0
.org 0x4116
    POP16 RP1 ; ahn8_hal.c:455      POP16 RP1
.org 0x4118
    STX [RP1],R0 ; ahn8_hal.c:456      STX [RP1],R0
.org 0x411A
    LDI16 RP0,0xF201 ; ahn8_hal.c:458      LDI16 RP0,0xF201
.org 0x411E
    PUSH16 RP0 ; ahn8_hal.c:459      PUSH16 RP0
.org 0x4120
    LDI16 RP0,0x00FF ; ahn8_hal.c:460      LDI16 RP0,0x00FF
.org 0x4124
    LDI R1,0x00 ; ahn8_hal.c:461      LDI R1,0
.org 0x4127
    POP16 RP1 ; ahn8_hal.c:462      POP16 RP1
.org 0x4129
    STX [RP1],R0 ; ahn8_hal.c:463      STX [RP1],R0
.org 0x412B
    LDI16 RP0,0xF210 ; ahn8_hal.c:465      LDI16 RP0,0xF210
.org 0x412F
    PUSH16 RP0 ; ahn8_hal.c:466      PUSH16 RP0
.org 0x4131
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:467      LDXI16 RP0,[RP3+2]
.org 0x4134
    LDI R1,0x00 ; ahn8_hal.c:468      LDI R1,0
.org 0x4137
    LDI R1,0x00 ; ahn8_hal.c:469      LDI R1,0
.org 0x413A
    POP16 RP1 ; ahn8_hal.c:470      POP16 RP1
.org 0x413C
    STX [RP1],R0 ; ahn8_hal.c:471      STX [RP1],R0
.org 0x413E
    LDI16 RP0,0xF211 ; ahn8_hal.c:473      LDI16 RP0,0xF211
.org 0x4142
    PUSH16 RP0 ; ahn8_hal.c:474      PUSH16 RP0
.org 0x4144
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:475      LDXI16 RP0,[RP3+2]
.org 0x4147
    MOV R0,R1 ; ahn8_hal.c:476      MOV R0,R1
.org 0x4149
    LDI R1,0x00 ; ahn8_hal.c:477      LDI R1,0
.org 0x414C
    LDI R1,0x00 ; ahn8_hal.c:478      LDI R1,0
.org 0x414F
    LDI R1,0x00 ; ahn8_hal.c:479      LDI R1,0
.org 0x4152
    POP16 RP1 ; ahn8_hal.c:480      POP16 RP1
.org 0x4154
    STX [RP1],R0 ; ahn8_hal.c:481      STX [RP1],R0
.org 0x4156
    LDI16 RP0,0xF212 ; ahn8_hal.c:483      LDI16 RP0,0xF212
.org 0x415A
    PUSH16 RP0 ; ahn8_hal.c:484      PUSH16 RP0
.org 0x415C
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:485      LDXI16 RP0,[RP3+4]
.org 0x415F
    LDI R1,0x00 ; ahn8_hal.c:486      LDI R1,0
.org 0x4162
    LDI R1,0x00 ; ahn8_hal.c:487      LDI R1,0
.org 0x4165
    POP16 RP1 ; ahn8_hal.c:488      POP16 RP1
.org 0x4167
    STX [RP1],R0 ; ahn8_hal.c:489      STX [RP1],R0
.org 0x4169
    LDI16 RP0,0xF214 ; ahn8_hal.c:491      LDI16 RP0,0xF214
.org 0x416D
    PUSH16 RP0 ; ahn8_hal.c:492      PUSH16 RP0
.org 0x416F
    LDI16 RP0,0x0000 ; ahn8_hal.c:493      LDI16 RP0,0x0000
.org 0x4173
    LDI R1,0x00 ; ahn8_hal.c:494      LDI R1,0
.org 0x4176
    POP16 RP1 ; ahn8_hal.c:495      POP16 RP1
.org 0x4178
    STX [RP1],R0 ; ahn8_hal.c:496      STX [RP1],R0
.org 0x417A
    LDI16 RP0,0xF215 ; ahn8_hal.c:498      LDI16 RP0,0xF215
.org 0x417E
    PUSH16 RP0 ; ahn8_hal.c:499      PUSH16 RP0
.org 0x4180
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:500      LDXI16 RP0,[RP3+6]
.org 0x4183
    LDI R1,0x00 ; ahn8_hal.c:501      LDI R1,0
.org 0x4186
    LDI R1,0x00 ; ahn8_hal.c:502      LDI R1,0
.org 0x4189
    POP16 RP1 ; ahn8_hal.c:503      POP16 RP1
.org 0x418B
    STX [RP1],R0 ; ahn8_hal.c:504      STX [RP1],R0
.org 0x418D
    LDI16 RP0,0xF216 ; ahn8_hal.c:506      LDI16 RP0,0xF216
.org 0x4191
    PUSH16 RP0 ; ahn8_hal.c:507      PUSH16 RP0
.org 0x4193
    LDI16 RP0,0x0080 ; ahn8_hal.c:508      LDI16 RP0,0x0080
.org 0x4197
    LDI R1,0x00 ; ahn8_hal.c:509      LDI R1,0
.org 0x419A
    POP16 RP1 ; ahn8_hal.c:510      POP16 RP1
.org 0x419C
    STX [RP1],R0 ; ahn8_hal.c:511      STX [RP1],R0
.org 0x419E
    LDI16 RP0,0xF217 ; ahn8_hal.c:513      LDI16 RP0,0xF217
.org 0x41A2
    PUSH16 RP0 ; ahn8_hal.c:514      PUSH16 RP0
.org 0x41A4
    LDI16 RP0,0x0010 ; ahn8_hal.c:515      LDI16 RP0,0x0010
.org 0x41A8
    LDI R1,0x00 ; ahn8_hal.c:516      LDI R1,0
.org 0x41AB
    POP16 RP1 ; ahn8_hal.c:517      POP16 RP1
.org 0x41AD
    STX [RP1],R0 ; ahn8_hal.c:518      STX [RP1],R0
.org 0x41AF
    LDI16 RP0,0xF218 ; ahn8_hal.c:520      LDI16 RP0,0xF218
.org 0x41B3
    PUSH16 RP0 ; ahn8_hal.c:521      PUSH16 RP0
.org 0x41B5
    LDI16 RP0,0x0000 ; ahn8_hal.c:522      LDI16 RP0,0x0000
.org 0x41B9
    LDI R1,0x00 ; ahn8_hal.c:523      LDI R1,0
.org 0x41BC
    POP16 RP1 ; ahn8_hal.c:524      POP16 RP1
.org 0x41BE
    STX [RP1],R0 ; ahn8_hal.c:525      STX [RP1],R0
.org 0x41C0
    LDI16 RP0,0xF219 ; ahn8_hal.c:527      LDI16 RP0,0xF219
.org 0x41C4
    PUSH16 RP0 ; ahn8_hal.c:528      PUSH16 RP0
.org 0x41C6
    LDI16 RP0,0x0000 ; ahn8_hal.c:529      LDI16 RP0,0x0000
.org 0x41CA
    LDI R1,0x00 ; ahn8_hal.c:530      LDI R1,0
.org 0x41CD
    POP16 RP1 ; ahn8_hal.c:531      POP16 RP1
.org 0x41CF
    STX [RP1],R0 ; ahn8_hal.c:532      STX [RP1],R0
.org 0x41D1
    LDI16 RP0,0xF21A ; ahn8_hal.c:534      LDI16 RP0,0xF21A
.org 0x41D5
    PUSH16 RP0 ; ahn8_hal.c:535      PUSH16 RP0
.org 0x41D7
    LDI16 RP0,0x0000 ; ahn8_hal.c:536      LDI16 RP0,0x0000
.org 0x41DB
    LDI R1,0x00 ; ahn8_hal.c:537      LDI R1,0
.org 0x41DE
    POP16 RP1 ; ahn8_hal.c:538      POP16 RP1
.org 0x41E0
    STX [RP1],R0 ; ahn8_hal.c:539      STX [RP1],R0
.org 0x41E2
    LDI16 RP0,0xF21B ; ahn8_hal.c:541      LDI16 RP0,0xF21B
.org 0x41E6
    PUSH16 RP0 ; ahn8_hal.c:542      PUSH16 RP0
.org 0x41E8
    LDI16 RP0,0x0000 ; ahn8_hal.c:543      LDI16 RP0,0x0000
.org 0x41EC
    LDI R1,0x00 ; ahn8_hal.c:544      LDI R1,0
.org 0x41EF
    POP16 RP1 ; ahn8_hal.c:545      POP16 RP1
.org 0x41F1
    STX [RP1],R0 ; ahn8_hal.c:546      STX [RP1],R0
.org 0x41F3
    LDI16 RP0,0xF21C ; ahn8_hal.c:548      LDI16 RP0,0xF21C
.org 0x41F7
    PUSH16 RP0 ; ahn8_hal.c:549      PUSH16 RP0
.org 0x41F9
    LDI16 RP0,0x0000 ; ahn8_hal.c:550      LDI16 RP0,0x0000
.org 0x41FD
    LDI R1,0x00 ; ahn8_hal.c:551      LDI R1,0
.org 0x4200
    POP16 RP1 ; ahn8_hal.c:552      POP16 RP1
.org 0x4202
    STX [RP1],R0 ; ahn8_hal.c:553      STX [RP1],R0
.org 0x4204
    LDI16 RP0,0xF21D ; ahn8_hal.c:555      LDI16 RP0,0xF21D
.org 0x4208
    PUSH16 RP0 ; ahn8_hal.c:556      PUSH16 RP0
.org 0x420A
    LDI16 RP0,0x0000 ; ahn8_hal.c:557      LDI16 RP0,0x0000
.org 0x420E
    LDI R1,0x00 ; ahn8_hal.c:558      LDI R1,0
.org 0x4211
    POP16 RP1 ; ahn8_hal.c:559      POP16 RP1
.org 0x4213
    STX [RP1],R0 ; ahn8_hal.c:560      STX [RP1],R0
.org 0x4215
    LDI16 RP0,0xF21E ; ahn8_hal.c:562      LDI16 RP0,0xF21E
.org 0x4219
    PUSH16 RP0 ; ahn8_hal.c:563      PUSH16 RP0
.org 0x421B
    LDI16 RP0,0x00FF ; ahn8_hal.c:564      LDI16 RP0,0x00FF
.org 0x421F
    LDI R1,0x00 ; ahn8_hal.c:565      LDI R1,0
.org 0x4222
    POP16 RP1 ; ahn8_hal.c:566      POP16 RP1
.org 0x4224
    STX [RP1],R0 ; ahn8_hal.c:567      STX [RP1],R0
.org 0x4226
    LDI16 RP0,0xF21F ; ahn8_hal.c:569      LDI16 RP0,0xF21F
.org 0x422A
    PUSH16 RP0 ; ahn8_hal.c:570      PUSH16 RP0
.org 0x422C
    LDI16 RP0,0x0001 ; ahn8_hal.c:571      LDI16 RP0,0x0001
.org 0x4230
    LDI R1,0x00 ; ahn8_hal.c:572      LDI R1,0
.org 0x4233
    POP16 RP1 ; ahn8_hal.c:573      POP16 RP1
.org 0x4235
    STX [RP1],R0 ; ahn8_hal.c:574      STX [RP1],R0
.org 0x4237
    LDI16 RP0,0xF220 ; ahn8_hal.c:576      LDI16 RP0,0xF220
.org 0x423B
    PUSH16 RP0 ; ahn8_hal.c:577      PUSH16 RP0
.org 0x423D
    LDI16 RP0,0x0000 ; ahn8_hal.c:578      LDI16 RP0,0x0000
.org 0x4241
    LDI R1,0x00 ; ahn8_hal.c:579      LDI R1,0
.org 0x4244
    POP16 RP1 ; ahn8_hal.c:580      POP16 RP1
.org 0x4246
    STX [RP1],R0 ; ahn8_hal.c:581      STX [RP1],R0
.org 0x4248
    LDI16 RP0,0xF221 ; ahn8_hal.c:583      LDI16 RP0,0xF221
.org 0x424C
    PUSH16 RP0 ; ahn8_hal.c:584      PUSH16 RP0
.org 0x424E
    LDI16 RP0,0x00FF ; ahn8_hal.c:585      LDI16 RP0,0x00FF
.org 0x4252
    LDI R1,0x00 ; ahn8_hal.c:586      LDI R1,0
.org 0x4255
    POP16 RP1 ; ahn8_hal.c:587      POP16 RP1
.org 0x4257
    STX [RP1],R0 ; ahn8_hal.c:588      STX [RP1],R0
.org 0x4259
    LDI16 RP0,0xF222 ; ahn8_hal.c:590      LDI16 RP0,0xF222
.org 0x425D
    PUSH16 RP0 ; ahn8_hal.c:591      PUSH16 RP0
.org 0x425F
    LDI16 RP0,0x0002 ; ahn8_hal.c:592      LDI16 RP0,0x0002
.org 0x4263
    LDI R1,0x00 ; ahn8_hal.c:593      LDI R1,0
.org 0x4266
    POP16 RP1 ; ahn8_hal.c:594      POP16 RP1
.org 0x4268
    STX [RP1],R0 ; ahn8_hal.c:595      STX [RP1],R0
.org 0x426A
    LDI16 RP0,0xF213 ; ahn8_hal.c:597      LDI16 RP0,0xF213
.org 0x426E
    PUSH16 RP0 ; ahn8_hal.c:598      PUSH16 RP0
.org 0x4270
    LDI16 RP0,0x0003 ; ahn8_hal.c:599      LDI16 RP0,0x0003
.org 0x4274
    LDI R1,0x00 ; ahn8_hal.c:600      LDI R1,0
.org 0x4277
    POP16 RP1 ; ahn8_hal.c:601      POP16 RP1
.org 0x4279
    STX [RP1],R0 ; ahn8_hal.c:602      STX [RP1],R0
.org 0x427B
    LDI16 RP0,0x0000 ; ahn8_hal.c:604      LDI16 RP0,0x0000
.org 0x427F
    JR +4 ; ahn8_hal.c:605      JR L_43
.org 0x4281
    LDI16 RP0,0x0000 ; ahn8_hal.c:607      LDI16 RP0,0
.org 0x4285
    LDI16 RP1,0x0008 ; ahn8_hal.c:609      LDI16 RP1,8
.org 0x4289
    ADD16 RP3,RP1 ; ahn8_hal.c:610      ADD16 RP3,RP1
.org 0x428B
    RET ; ahn8_hal.c:611      RET
.org 0x428C
    LDI16 RP1,0x0008 ; ahn8_hal.c:615      LDI16 RP1,8
.org 0x4290
    SUB16 RP3,RP1 ; ahn8_hal.c:616      SUB16 RP3,RP1
.org 0x4292
    LDI16 RP1,0xA000 ; ahn8_hal.c:617      LDI16 RP1,0xA000
.org 0x4296
    CMP16 RP3,RP1 ; ahn8_hal.c:618      CMP16 RP3,RP1
.org 0x4298
    BHS +3 ; ahn8_hal.c:619      BHS +3
.org 0x429A
    JMP 0x4391 ; ahn8_hal.c:620      JMP __frame_fault
.org 0x429D
    LDS16 RP0,[SP+2] ; ahn8_hal.c:621      LDS16 RP0,[SP+2]
.org 0x42A0
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:622      STXI16 [RP3+0],RP0
.org 0x42A3
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:625      LDXI16 RP0,[RP3+0]
.org 0x42A6
    LDI16 RP1,0x0008 ; ahn8_hal.c:626      LDI16 RP1,0x0008
.org 0x42AA
    CMP16 RP0,RP1 ; ahn8_hal.c:627      CMP16 RP0,RP1
.org 0x42AC
    BLO +6 ; ahn8_hal.c:628      BLO L_55
.org 0x42AE
    LDI16 RP0,0x0082 ; ahn8_hal.c:630      LDI16 RP0,0x0082
.org 0x42B2
    JR +46 ; ahn8_hal.c:631      JR L_52
.org 0x42B4
    LDI16 RP0,0xF202 ; ahn8_hal.c:634      LDI16 RP0,0xF202
.org 0x42B8
    PUSH16 RP0 ; ahn8_hal.c:635      PUSH16 RP0
.org 0x42BA
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:636      LDXI16 RP0,[RP3+0]
.org 0x42BD
    LDI R1,0x00 ; ahn8_hal.c:637      LDI R1,0
.org 0x42C0
    LDI R1,0x00 ; ahn8_hal.c:638      LDI R1,0
.org 0x42C3
    POP16 RP1 ; ahn8_hal.c:639      POP16 RP1
.org 0x42C5
    STX [RP1],R0 ; ahn8_hal.c:640      STX [RP1],R0
.org 0x42C7
    LDI16 RP0,0xF213 ; ahn8_hal.c:642      LDI16 RP0,0xF213
.org 0x42CB
    PUSH16 RP0 ; ahn8_hal.c:643      PUSH16 RP0
.org 0x42CD
    LDI16 RP0,0x0004 ; ahn8_hal.c:644      LDI16 RP0,0x0004
.org 0x42D1
    LDI R1,0x00 ; ahn8_hal.c:645      LDI R1,0
.org 0x42D4
    POP16 RP1 ; ahn8_hal.c:646      POP16 RP1
.org 0x42D6
    STX [RP1],R0 ; ahn8_hal.c:647      STX [RP1],R0
.org 0x42D8
    LDI16 RP0,0x0000 ; ahn8_hal.c:649      LDI16 RP0,0x0000
.org 0x42DC
    JR +4 ; ahn8_hal.c:650      JR L_52
.org 0x42DE
    LDI16 RP0,0x0000 ; ahn8_hal.c:652      LDI16 RP0,0
.org 0x42E2
    LDI16 RP1,0x0008 ; ahn8_hal.c:654      LDI16 RP1,8
.org 0x42E6
    ADD16 RP3,RP1 ; ahn8_hal.c:655      ADD16 RP3,RP1
.org 0x42E8
    RET ; ahn8_hal.c:656      RET
.org 0x42E9
    LDI16 RP1,0x0008 ; ahn8_hal.c:660      LDI16 RP1,8
.org 0x42ED
    SUB16 RP3,RP1 ; ahn8_hal.c:661      SUB16 RP3,RP1
.org 0x42EF
    LDI16 RP1,0xA000 ; ahn8_hal.c:662      LDI16 RP1,0xA000
.org 0x42F3
    CMP16 RP3,RP1 ; ahn8_hal.c:663      CMP16 RP3,RP1
.org 0x42F5
    BHS +3 ; ahn8_hal.c:664      BHS +3
.org 0x42F7
    JMP 0x4391 ; ahn8_hal.c:665      JMP __frame_fault
.org 0x42FA
    LDS16 RP0,[SP+2] ; ahn8_hal.c:666      LDS16 RP0,[SP+2]
.org 0x42FD
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:667      STXI16 [RP3+0],RP0
.org 0x4300
    LDI16 RP0,0xF107 ; ahn8_hal.c:670      LDI16 RP0,0xF107
.org 0x4304
    PUSH16 RP0 ; ahn8_hal.c:671      PUSH16 RP0
.org 0x4306
    LDI16 RP0,0x0001 ; ahn8_hal.c:672      LDI16 RP0,0x0001
.org 0x430A
    LDI R1,0x00 ; ahn8_hal.c:673      LDI R1,0
.org 0x430D
    POP16 RP1 ; ahn8_hal.c:674      POP16 RP1
.org 0x430F
    STX [RP1],R0 ; ahn8_hal.c:675      STX [RP1],R0
.org 0x4311
    LDI16 RP0,0xF104 ; ahn8_hal.c:676      LDI16 RP0,0xF104
.org 0x4315
    PUSH16 RP0 ; ahn8_hal.c:677      PUSH16 RP0
.org 0x4317
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:678      LDXI16 RP0,[RP3+0]
.org 0x431A
    LDI R1,0x00 ; ahn8_hal.c:679      LDI R1,0
.org 0x431D
    LDI R1,0x00 ; ahn8_hal.c:680      LDI R1,0
.org 0x4320
    POP16 RP1 ; ahn8_hal.c:681      POP16 RP1
.org 0x4322
    STX [RP1],R0 ; ahn8_hal.c:682      STX [RP1],R0
.org 0x4324
    LDI16 RP0,0xF105 ; ahn8_hal.c:683      LDI16 RP0,0xF105
.org 0x4328
    PUSH16 RP0 ; ahn8_hal.c:684      PUSH16 RP0
.org 0x432A
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:685      LDXI16 RP0,[RP3+0]
.org 0x432D
    MOV R0,R1 ; ahn8_hal.c:686      MOV R0,R1
.org 0x432F
    LDI R1,0x00 ; ahn8_hal.c:687      LDI R1,0
.org 0x4332
    LDI R1,0x00 ; ahn8_hal.c:688      LDI R1,0
.org 0x4335
    LDI R1,0x00 ; ahn8_hal.c:689      LDI R1,0
.org 0x4338
    POP16 RP1 ; ahn8_hal.c:690      POP16 RP1
.org 0x433A
    STX [RP1],R0 ; ahn8_hal.c:691      STX [RP1],R0
.org 0x433C
    LDI16 RP0,0x0000 ; ahn8_hal.c:693      LDI16 RP0,0
.org 0x4340
    LDI16 RP1,0x0008 ; ahn8_hal.c:695      LDI16 RP1,8
.org 0x4344
    ADD16 RP3,RP1 ; ahn8_hal.c:696      ADD16 RP3,RP1
.org 0x4346
    RET ; ahn8_hal.c:697      RET
.org 0x4347
    LDI16 RP1,0x0008 ; ahn8_hal.c:701      LDI16 RP1,8
.org 0x434B
    SUB16 RP3,RP1 ; ahn8_hal.c:702      SUB16 RP3,RP1
.org 0x434D
    LDI16 RP1,0xA000 ; ahn8_hal.c:703      LDI16 RP1,0xA000
.org 0x4351
    CMP16 RP3,RP1 ; ahn8_hal.c:704      CMP16 RP3,RP1
.org 0x4353
    BLO +60 ; ahn8_hal.c:705      BLO __frame_fault
.org 0x4355
    LDS16 RP0,[SP+2] ; ahn8_hal.c:707      LDS16 RP0,[SP+2]
.org 0x4358
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:708      STXI16 [RP3+0],RP0
.org 0x435B
    LDI16 RP0,0xF106 ; ahn8_hal.c:711      LDI16 RP0,0xF106
.org 0x435F
    PUSH16 RP0 ; ahn8_hal.c:712      PUSH16 RP0
.org 0x4361
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:713      LDXI16 RP0,[RP3+0]
.org 0x4364
    LDI R1,0x00 ; ahn8_hal.c:714      LDI R1,0
.org 0x4367
    LDI R1,0x00 ; ahn8_hal.c:715      LDI R1,0
.org 0x436A
    POP16 RP1 ; ahn8_hal.c:716      POP16 RP1
.org 0x436C
    STX [RP1],R0 ; ahn8_hal.c:717      STX [RP1],R0
.org 0x436E
    LDI16 RP0,0xF106 ; ahn8_hal.c:718      LDI16 RP0,0xF106
.org 0x4372
    PUSH16 RP0 ; ahn8_hal.c:719      PUSH16 RP0
.org 0x4374
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:720      LDXI16 RP0,[RP3+0]
.org 0x4377
    MOV R0,R1 ; ahn8_hal.c:721      MOV R0,R1
.org 0x4379
    LDI R1,0x00 ; ahn8_hal.c:722      LDI R1,0
.org 0x437C
    LDI R1,0x00 ; ahn8_hal.c:723      LDI R1,0
.org 0x437F
    LDI R1,0x00 ; ahn8_hal.c:724      LDI R1,0
.org 0x4382
    POP16 RP1 ; ahn8_hal.c:725      POP16 RP1
.org 0x4384
    STX [RP1],R0 ; ahn8_hal.c:726      STX [RP1],R0
.org 0x4386
    LDI16 RP0,0x0000 ; ahn8_hal.c:728      LDI16 RP0,0
.org 0x438A
    LDI16 RP1,0x0008 ; ahn8_hal.c:730      LDI16 RP1,8
.org 0x438E
    ADD16 RP3,RP1 ; ahn8_hal.c:731      ADD16 RP3,RP1
.org 0x4390
    RET ; ahn8_hal.c:732      RET
.org 0x4391
    HALT ; ahn8_hal.c:734      HALT
.org 0x4392
    JR -3 ; ahn8_hal.c:735      JR __frame_fault
.org 0x4394
    LDI16 RP0,0x8556 ; ahn8_input2.c:30      LDI16 RP0,g_normal_18
.org 0x4398
    LDI16 RP1,0x50A0 ; ahn8_input2.c:31      LDI16 RP1,init_0
.org 0x439C
    LDI16 RP2,0x0080 ; ahn8_input2.c:32      LDI16 RP2,128
.org 0x43A0
    PUSH16 RP3 ; ahn8_input2.c:33      PUSH16 RP3
.org 0x43A2
    LDX R6,[RP1] ; ahn8_input2.c:35      LDX R6,[RP1]
.org 0x43A4
    STX [RP0],R6 ; ahn8_input2.c:36      STX [RP0],R6
.org 0x43A6
    INC16 RP0 ; ahn8_input2.c:37      INC16 RP0
.org 0x43A8
    INC16 RP1 ; ahn8_input2.c:38      INC16 RP1
.org 0x43AA
    DEC16 RP2 ; ahn8_input2.c:39      DEC16 RP2
.org 0x43AC
    BNE -12 ; ahn8_input2.c:40      BNE L_1
.org 0x43AE
    POP16 RP3 ; ahn8_input2.c:41      POP16 RP3
.org 0x43B0
    LDI16 RP0,0x85D6 ; ahn8_input2.c:43      LDI16 RP0,g_upper_146
.org 0x43B4
    LDI16 RP1,0x5120 ; ahn8_input2.c:44      LDI16 RP1,init_1
.org 0x43B8
    LDI16 RP2,0x0080 ; ahn8_input2.c:45      LDI16 RP2,128
.org 0x43BC
    PUSH16 RP3 ; ahn8_input2.c:46      PUSH16 RP3
.org 0x43BE
    LDX R6,[RP1] ; ahn8_input2.c:48      LDX R6,[RP1]
.org 0x43C0
    STX [RP0],R6 ; ahn8_input2.c:49      STX [RP0],R6
.org 0x43C2
    INC16 RP0 ; ahn8_input2.c:50      INC16 RP0
.org 0x43C4
    INC16 RP1 ; ahn8_input2.c:51      INC16 RP1
.org 0x43C6
    DEC16 RP2 ; ahn8_input2.c:52      DEC16 RP2
.org 0x43C8
    BNE -12 ; ahn8_input2.c:53      BNE L_2
.org 0x43CA
    POP16 RP3 ; ahn8_input2.c:54      POP16 RP3
.org 0x43CC
    RET ; ahn8_input2.c:55      RET
.org 0x43CD
    LDI16 RP1,0x000A ; ahn8_input2.c:59      LDI16 RP1,10
.org 0x43D1
    SUB16 RP3,RP1 ; ahn8_input2.c:60      SUB16 RP3,RP1
.org 0x43D3
    LDI16 RP1,0xA000 ; ahn8_input2.c:61      LDI16 RP1,0xA000
.org 0x43D7
    CMP16 RP3,RP1 ; ahn8_input2.c:62      CMP16 RP3,RP1
.org 0x43D9
    BHS +3 ; ahn8_input2.c:63      BHS +3
.org 0x43DB
    JMP 0x509D ; ahn8_input2.c:64      JMP __frame_fault
.org 0x43DE
    LD16 RP0,[0x8554] ; ahn8_input2.c:70      LD16 RP0,[g_queued_16]
.org 0x43E2
    OR R0,R1 ; ahn8_input2.c:71      OR R0,R1
.org 0x43E4
    BEQ +21 ; ahn8_input2.c:72      BEQ L_9
.org 0x43E6
    LD16 RP0,[0x8554] ; ahn8_input2.c:74      LD16 RP0,[g_queued_16]
.org 0x43EA
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:75      STXI16 [RP3+2],RP0
.org 0x43ED
    LDI16 RP0,0x0000 ; ahn8_input2.c:76      LDI16 RP0,0x0000
.org 0x43F1
    ST16 [0x8554],RP0 ; ahn8_input2.c:77      ST16 [g_queued_16+0],RP0
.org 0x43F5
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:78      LDXI16 RP0,[RP3+2]
.org 0x43F8
    JMP 0x5096 ; ahn8_input2.c:79      JMP L_3
.org 0x43FB
    CALL 0x0F9A ; ahn8_input2.c:84      CALL c_61686E385F6B6579
.org 0x43FE
    STXI16 [RP3+0],RP0 ; ahn8_input2.c:85      STXI16 [RP3+0],RP0
.org 0x4401
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:86      LDXI16 RP0,[RP3+0]
.org 0x4404
    LDI16 RP1,0xFFFF ; ahn8_input2.c:87      LDI16 RP1,0xFFFF
.org 0x4408
    CMP16 RP0,RP1 ; ahn8_input2.c:88      CMP16 RP0,RP1
.org 0x440A
    BNE +7 ; ahn8_input2.c:89      BNE L_17
.org 0x440C
    LDI16 RP0,0x0000 ; ahn8_input2.c:91      LDI16 RP0,0x0000
.org 0x4410
    JMP 0x5096 ; ahn8_input2.c:92      JMP L_3
.org 0x4413
    LD16 RP0,[0x854C] ; ahn8_input2.c:95      LD16 RP0,[g_pause_bytes_8]
.org 0x4417
    OR R0,R1 ; ahn8_input2.c:96      OR R0,R1
.org 0x4419
    BEQ +17 ; ahn8_input2.c:97      BEQ L_19
.org 0x441B
    LD16 RP0,[0x854C] ; ahn8_input2.c:99      LD16 RP0,[g_pause_bytes_8]
.org 0x441F
    MOV16 RP2,RP0 ; ahn8_input2.c:100      MOV16 RP2,RP0
.org 0x4421
    DEC16 RP0 ; ahn8_input2.c:101      DEC16 RP0
.org 0x4423
    ST16 [0x854C],RP0 ; ahn8_input2.c:102      ST16 [g_pause_bytes_8+0],RP0
.org 0x4427
    MOV16 RP0,RP2 ; ahn8_input2.c:103      MOV16 RP0,RP2
.org 0x4429
    JMP 0x508F ; ahn8_input2.c:104      JMP L_14
.org 0x442C
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:108      LDXI16 RP0,[RP3+0]
.org 0x442F
    LDI16 RP1,0x00E1 ; ahn8_input2.c:109      LDI16 RP1,0x00E1
.org 0x4433
    CMP16 RP0,RP1 ; ahn8_input2.c:110      CMP16 RP0,RP1
.org 0x4435
    BNE +27 ; ahn8_input2.c:111      BNE L_22
.org 0x4437
    LDI16 RP0,0x0007 ; ahn8_input2.c:113      LDI16 RP0,0x0007
.org 0x443B
    ST16 [0x854C],RP0 ; ahn8_input2.c:114      ST16 [g_pause_bytes_8+0],RP0
.org 0x443F
    LDI16 RP0,0x0000 ; ahn8_input2.c:115      LDI16 RP0,0x0000
.org 0x4443
    ST16 [0x8546],RP0 ; ahn8_input2.c:116      ST16 [g_release_2+0],RP0
.org 0x4447
    LDI16 RP0,0x0000 ; ahn8_input2.c:117      LDI16 RP0,0x0000
.org 0x444B
    ST16 [0x8548],RP0 ; ahn8_input2.c:118      ST16 [g_extended_4+0],RP0
.org 0x444F
    JMP 0x508F ; ahn8_input2.c:119      JMP L_14
.org 0x4452
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:123      LDXI16 RP0,[RP3+0]
.org 0x4455
    LDI16 RP1,0x00E0 ; ahn8_input2.c:124      LDI16 RP1,0x00E0
.org 0x4459
    CMP16 RP0,RP1 ; ahn8_input2.c:125      CMP16 RP0,RP1
.org 0x445B
    BNE +11 ; ahn8_input2.c:126      BNE L_25
.org 0x445D
    LDI16 RP0,0x0001 ; ahn8_input2.c:128      LDI16 RP0,0x0001
.org 0x4461
    ST16 [0x8548],RP0 ; ahn8_input2.c:129      ST16 [g_extended_4+0],RP0
.org 0x4465
    JMP 0x508F ; ahn8_input2.c:130      JMP L_14
.org 0x4468
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:134      LDXI16 RP0,[RP3+0]
.org 0x446B
    LDI16 RP1,0x00F0 ; ahn8_input2.c:135      LDI16 RP1,0x00F0
.org 0x446F
    CMP16 RP0,RP1 ; ahn8_input2.c:136      CMP16 RP0,RP1
.org 0x4471
    BNE +11 ; ahn8_input2.c:137      BNE L_28
.org 0x4473
    LDI16 RP0,0x0001 ; ahn8_input2.c:139      LDI16 RP0,0x0001
.org 0x4477
    ST16 [0x8546],RP0 ; ahn8_input2.c:140      ST16 [g_release_2+0],RP0
.org 0x447B
    JMP 0x508F ; ahn8_input2.c:141      JMP L_14
.org 0x447E
    LD16 RP0,[0x8548] ; ahn8_input2.c:145      LD16 RP0,[g_extended_4]
.org 0x4482
    OR R0,R1 ; ahn8_input2.c:146      OR R0,R1
.org 0x4484
    BNE +3 ; ahn8_input2.c:147      BNE +3
.org 0x4486
    JMP 0x45D9 ; ahn8_input2.c:148      JMP L_31
.org 0x4489
    LDI16 RP0,0x0000 ; ahn8_input2.c:150      LDI16 RP0,0x0000
.org 0x448D
    ST16 [0x8548],RP0 ; ahn8_input2.c:151      ST16 [g_extended_4+0],RP0
.org 0x4491
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:153      LDXI16 RP0,[RP3+0]
.org 0x4494
    LDI16 RP1,0x0011 ; ahn8_input2.c:154      LDI16 RP1,0x0011
.org 0x4498
    CMP16 RP0,RP1 ; ahn8_input2.c:155      CMP16 RP0,RP1
.org 0x449A
    BNE +43 ; ahn8_input2.c:156      BNE L_34
.org 0x449C
    LD16 RP0,[0x8546] ; ahn8_input2.c:158      LD16 RP0,[g_release_2]
.org 0x44A0
    OR R0,R1 ; ahn8_input2.c:159      OR R0,R1
.org 0x44A2
    BEQ +13 ; ahn8_input2.c:160      BEQ L_37
.org 0x44A4
    LD16 RP0,[0x8550] ; ahn8_input2.c:162      LD16 RP0,[g_mods_12]
.org 0x44A8
    ANDI R0,0xEF ; ahn8_input2.c:163      ANDI R0,239
.org 0x44AB
    ST16 [0x8550],RP0 ; ahn8_input2.c:164      ST16 [g_mods_12+0],RP0
.org 0x44AF
    JR +11 ; ahn8_input2.c:165      JR L_38
.org 0x44B1
    LD16 RP0,[0x8550] ; ahn8_input2.c:167      LD16 RP0,[g_mods_12]
.org 0x44B5
    ORI R0,0x10 ; ahn8_input2.c:168      ORI R0,16
.org 0x44B8
    ST16 [0x8550],RP0 ; ahn8_input2.c:169      ST16 [g_mods_12+0],RP0
.org 0x44BC
    LDI16 RP0,0x0000 ; ahn8_input2.c:171      LDI16 RP0,0x0000
.org 0x44C0
    ST16 [0x8546],RP0 ; ahn8_input2.c:172      ST16 [g_release_2+0],RP0
.org 0x44C4
    JMP 0x508F ; ahn8_input2.c:173      JMP L_14
.org 0x44C7
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:177      LDXI16 RP0,[RP3+0]
.org 0x44CA
    LDI16 RP1,0x0014 ; ahn8_input2.c:178      LDI16 RP1,0x0014
.org 0x44CE
    CMP16 RP0,RP1 ; ahn8_input2.c:179      CMP16 RP0,RP1
.org 0x44D0
    BNE +43 ; ahn8_input2.c:180      BNE L_39
.org 0x44D2
    LD16 RP0,[0x8546] ; ahn8_input2.c:182      LD16 RP0,[g_release_2]
.org 0x44D6
    OR R0,R1 ; ahn8_input2.c:183      OR R0,R1
.org 0x44D8
    BEQ +13 ; ahn8_input2.c:184      BEQ L_42
.org 0x44DA
    LD16 RP0,[0x8550] ; ahn8_input2.c:186      LD16 RP0,[g_mods_12]
.org 0x44DE
    ANDI R0,0xFB ; ahn8_input2.c:187      ANDI R0,251
.org 0x44E1
    ST16 [0x8550],RP0 ; ahn8_input2.c:188      ST16 [g_mods_12+0],RP0
.org 0x44E5
    JR +11 ; ahn8_input2.c:189      JR L_43
.org 0x44E7
    LD16 RP0,[0x8550] ; ahn8_input2.c:191      LD16 RP0,[g_mods_12]
.org 0x44EB
    ORI R0,0x04 ; ahn8_input2.c:192      ORI R0,4
.org 0x44EE
    ST16 [0x8550],RP0 ; ahn8_input2.c:193      ST16 [g_mods_12+0],RP0
.org 0x44F2
    LDI16 RP0,0x0000 ; ahn8_input2.c:195      LDI16 RP0,0x0000
.org 0x44F6
    ST16 [0x8546],RP0 ; ahn8_input2.c:196      ST16 [g_release_2+0],RP0
.org 0x44FA
    JMP 0x508F ; ahn8_input2.c:197      JMP L_14
.org 0x44FD
    LD16 RP0,[0x8546] ; ahn8_input2.c:201      LD16 RP0,[g_release_2]
.org 0x4501
    OR R0,R1 ; ahn8_input2.c:202      OR R0,R1
.org 0x4503
    BEQ +11 ; ahn8_input2.c:203      BEQ L_44
.org 0x4505
    LDI16 RP0,0x0000 ; ahn8_input2.c:205      LDI16 RP0,0x0000
.org 0x4509
    ST16 [0x8546],RP0 ; ahn8_input2.c:206      ST16 [g_release_2+0],RP0
.org 0x450D
    JMP 0x508F ; ahn8_input2.c:207      JMP L_14
.org 0x4510
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:211      LDXI16 RP0,[RP3+0]
.org 0x4513
    LDI16 RP1,0x006B ; ahn8_input2.c:212      LDI16 RP1,0x006B
.org 0x4517
    CMP16 RP0,RP1 ; ahn8_input2.c:213      CMP16 RP0,RP1
.org 0x4519
    BNE +7 ; ahn8_input2.c:214      BNE L_47
.org 0x451B
    LDI16 RP0,0x0101 ; ahn8_input2.c:216      LDI16 RP0,0x0101
.org 0x451F
    JMP 0x5096 ; ahn8_input2.c:217      JMP L_3
.org 0x4522
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:219      LDXI16 RP0,[RP3+0]
.org 0x4525
    LDI16 RP1,0x0074 ; ahn8_input2.c:220      LDI16 RP1,0x0074
.org 0x4529
    CMP16 RP0,RP1 ; ahn8_input2.c:221      CMP16 RP0,RP1
.org 0x452B
    BNE +7 ; ahn8_input2.c:222      BNE L_49
.org 0x452D
    LDI16 RP0,0x0102 ; ahn8_input2.c:224      LDI16 RP0,0x0102
.org 0x4531
    JMP 0x5096 ; ahn8_input2.c:225      JMP L_3
.org 0x4534
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:228      LDXI16 RP0,[RP3+0]
.org 0x4537
    LDI16 RP1,0x0075 ; ahn8_input2.c:229      LDI16 RP1,0x0075
.org 0x453B
    CMP16 RP0,RP1 ; ahn8_input2.c:230      CMP16 RP0,RP1
.org 0x453D
    BNE +7 ; ahn8_input2.c:231      BNE L_51
.org 0x453F
    LDI16 RP0,0x0103 ; ahn8_input2.c:233      LDI16 RP0,0x0103
.org 0x4543
    JMP 0x5096 ; ahn8_input2.c:234      JMP L_3
.org 0x4546
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:236      LDXI16 RP0,[RP3+0]
.org 0x4549
    LDI16 RP1,0x0072 ; ahn8_input2.c:237      LDI16 RP1,0x0072
.org 0x454D
    CMP16 RP0,RP1 ; ahn8_input2.c:238      CMP16 RP0,RP1
.org 0x454F
    BNE +7 ; ahn8_input2.c:239      BNE L_53
.org 0x4551
    LDI16 RP0,0x0104 ; ahn8_input2.c:241      LDI16 RP0,0x0104
.org 0x4555
    JMP 0x5096 ; ahn8_input2.c:242      JMP L_3
.org 0x4558
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:245      LDXI16 RP0,[RP3+0]
.org 0x455B
    LDI16 RP1,0x006C ; ahn8_input2.c:246      LDI16 RP1,0x006C
.org 0x455F
    CMP16 RP0,RP1 ; ahn8_input2.c:247      CMP16 RP0,RP1
.org 0x4561
    BNE +7 ; ahn8_input2.c:248      BNE L_55
.org 0x4563
    LDI16 RP0,0x0105 ; ahn8_input2.c:250      LDI16 RP0,0x0105
.org 0x4567
    JMP 0x5096 ; ahn8_input2.c:251      JMP L_3
.org 0x456A
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:253      LDXI16 RP0,[RP3+0]
.org 0x456D
    LDI16 RP1,0x0069 ; ahn8_input2.c:254      LDI16 RP1,0x0069
.org 0x4571
    CMP16 RP0,RP1 ; ahn8_input2.c:255      CMP16 RP0,RP1
.org 0x4573
    BNE +7 ; ahn8_input2.c:256      BNE L_57
.org 0x4575
    LDI16 RP0,0x0106 ; ahn8_input2.c:258      LDI16 RP0,0x0106
.org 0x4579
    JMP 0x5096 ; ahn8_input2.c:259      JMP L_3
.org 0x457C
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:262      LDXI16 RP0,[RP3+0]
.org 0x457F
    LDI16 RP1,0x0070 ; ahn8_input2.c:263      LDI16 RP1,0x0070
.org 0x4583
    CMP16 RP0,RP1 ; ahn8_input2.c:264      CMP16 RP0,RP1
.org 0x4585
    BNE +7 ; ahn8_input2.c:265      BNE L_59
.org 0x4587
    LDI16 RP0,0x010B ; ahn8_input2.c:267      LDI16 RP0,0x010B
.org 0x458B
    JMP 0x5096 ; ahn8_input2.c:268      JMP L_3
.org 0x458E
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:270      LDXI16 RP0,[RP3+0]
.org 0x4591
    LDI16 RP1,0x007D ; ahn8_input2.c:271      LDI16 RP1,0x007D
.org 0x4595
    CMP16 RP0,RP1 ; ahn8_input2.c:272      CMP16 RP0,RP1
.org 0x4597
    BNE +7 ; ahn8_input2.c:273      BNE L_61
.org 0x4599
    LDI16 RP0,0x010C ; ahn8_input2.c:275      LDI16 RP0,0x010C
.org 0x459D
    JMP 0x5096 ; ahn8_input2.c:276      JMP L_3
.org 0x45A0
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:278      LDXI16 RP0,[RP3+0]
.org 0x45A3
    LDI16 RP1,0x007A ; ahn8_input2.c:279      LDI16 RP1,0x007A
.org 0x45A7
    CMP16 RP0,RP1 ; ahn8_input2.c:280      CMP16 RP0,RP1
.org 0x45A9
    BNE +7 ; ahn8_input2.c:281      BNE L_63
.org 0x45AB
    LDI16 RP0,0x010D ; ahn8_input2.c:283      LDI16 RP0,0x010D
.org 0x45AF
    JMP 0x5096 ; ahn8_input2.c:284      JMP L_3
.org 0x45B2
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:287      LDXI16 RP0,[RP3+0]
.org 0x45B5
    LDI16 RP1,0x0071 ; ahn8_input2.c:288      LDI16 RP1,0x0071
.org 0x45B9
    CMP16 RP0,RP1 ; ahn8_input2.c:289      CMP16 RP0,RP1
.org 0x45BB
    BNE +7 ; ahn8_input2.c:290      BNE L_65
.org 0x45BD
    LDI16 RP0,0x0107 ; ahn8_input2.c:292      LDI16 RP0,0x0107
.org 0x45C1
    JMP 0x5096 ; ahn8_input2.c:293      JMP L_3
.org 0x45C4
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:295      LDXI16 RP0,[RP3+0]
.org 0x45C7
    LDI16 RP1,0x005A ; ahn8_input2.c:296      LDI16 RP1,0x005A
.org 0x45CB
    CMP16 RP0,RP1 ; ahn8_input2.c:297      CMP16 RP0,RP1
.org 0x45CD
    BNE +7 ; ahn8_input2.c:298      BNE L_67
.org 0x45CF
    LDI16 RP0,0x000A ; ahn8_input2.c:300      LDI16 RP0,0x000A
.org 0x45D3
    JMP 0x5096 ; ahn8_input2.c:301      JMP L_3
.org 0x45D6
    JMP 0x508F ; ahn8_input2.c:304      JMP L_14
.org 0x45D9
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:308      LDXI16 RP0,[RP3+0]
.org 0x45DC
    LDI16 RP1,0x0012 ; ahn8_input2.c:309      LDI16 RP1,0x0012
.org 0x45E0
    CMP16 RP0,RP1 ; ahn8_input2.c:310      CMP16 RP0,RP1
.org 0x45E2
    BEQ +31 ; ahn8_input2.c:311      BEQ L_71
.org 0x45E4
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:313      LDXI16 RP0,[RP3+0]
.org 0x45E7
    LDI16 RP1,0x0059 ; ahn8_input2.c:314      LDI16 RP1,0x0059
.org 0x45EB
    CMP16 RP0,RP1 ; ahn8_input2.c:315      CMP16 RP0,RP1
.org 0x45ED
    LDI16 RP0,0x0001 ; ahn8_input2.c:316      LDI16 RP0,1
.org 0x45F1
    BEQ +4 ; ahn8_input2.c:317      BEQ +4
.org 0x45F3
    LDI16 RP0,0x0000 ; ahn8_input2.c:318      LDI16 RP0,0
.org 0x45F7
    OR R0,R1 ; ahn8_input2.c:319      OR R0,R1
.org 0x45F9
    LDI16 RP0,0x0000 ; ahn8_input2.c:320      LDI16 RP0,0
.org 0x45FD
    BEQ +2 ; ahn8_input2.c:321      BEQ +2
.org 0x45FF
    INC16 RP0 ; ahn8_input2.c:322      INC16 RP0
.org 0x4601
    JR +4 ; ahn8_input2.c:323      JR L_72
.org 0x4603
    LDI16 RP0,0x0001 ; ahn8_input2.c:325      LDI16 RP0,1
.org 0x4607
    OR R0,R1 ; ahn8_input2.c:327      OR R0,R1
.org 0x4609
    BEQ +85 ; ahn8_input2.c:328      BEQ L_69
.org 0x460B
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:331      LDXI16 RP0,[RP3+0]
.org 0x460E
    LDI16 RP1,0x0012 ; ahn8_input2.c:332      LDI16 RP1,0x0012
.org 0x4612
    CMP16 RP0,RP1 ; ahn8_input2.c:333      CMP16 RP0,RP1
.org 0x4614
    BNE +6 ; ahn8_input2.c:334      BNE L_74
.org 0x4616
    LDI16 RP0,0x0001 ; ahn8_input2.c:336      LDI16 RP0,0x0001
.org 0x461A
    JR +4 ; ahn8_input2.c:337      JR L_75
.org 0x461C
    LDI16 RP0,0x0002 ; ahn8_input2.c:339      LDI16 RP0,0x0002
.org 0x4620
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:341      STXI16 [RP3+2],RP0
.org 0x4623
    LD16 RP0,[0x8546] ; ahn8_input2.c:342      LD16 RP0,[g_release_2]
.org 0x4627
    OR R0,R1 ; ahn8_input2.c:343      OR R0,R1
.org 0x4629
    BEQ +27 ; ahn8_input2.c:344      BEQ L_76
.org 0x462B
    LD16 RP0,[0x8544] ; ahn8_input2.c:346      LD16 RP0,[g_shift_0]
.org 0x462F
    PUSH16 RP0 ; ahn8_input2.c:347      PUSH16 RP0
.org 0x4631
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:348      LDXI16 RP0,[RP3+2]
.org 0x4634
    NOT R0 ; ahn8_input2.c:349      NOT R0
.org 0x4636
    NOT R1 ; ahn8_input2.c:350      NOT R1
.org 0x4638
    MOV16 RP1,RP0 ; ahn8_input2.c:351      MOV16 RP1,RP0
.org 0x463A
    POP16 RP0 ; ahn8_input2.c:352      POP16 RP0
.org 0x463C
    AND R0,R2 ; ahn8_input2.c:353      AND R0,R2
.org 0x463E
    AND R1,R3 ; ahn8_input2.c:354      AND R1,R3
.org 0x4640
    ST16 [0x8544],RP0 ; ahn8_input2.c:355      ST16 [g_shift_0+0],RP0
.org 0x4644
    JR +15 ; ahn8_input2.c:356      JR L_77
.org 0x4646
    LD16 RP0,[0x8544] ; ahn8_input2.c:358      LD16 RP0,[g_shift_0]
.org 0x464A
    LDXI16 RP1,[RP3+2] ; ahn8_input2.c:359      LDXI16 RP1,[RP3+2]
.org 0x464D
    OR R0,R2 ; ahn8_input2.c:360      OR R0,R2
.org 0x464F
    OR R1,R3 ; ahn8_input2.c:361      OR R1,R3
.org 0x4651
    ST16 [0x8544],RP0 ; ahn8_input2.c:362      ST16 [g_shift_0+0],RP0
.org 0x4655
    LDI16 RP0,0x0000 ; ahn8_input2.c:365      LDI16 RP0,0x0000
.org 0x4659
    ST16 [0x8546],RP0 ; ahn8_input2.c:366      ST16 [g_release_2+0],RP0
.org 0x465D
    JMP 0x508F ; ahn8_input2.c:367      JMP L_14
.org 0x4660
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:371      LDXI16 RP0,[RP3+0]
.org 0x4663
    LDI16 RP1,0x0014 ; ahn8_input2.c:372      LDI16 RP1,0x0014
.org 0x4667
    CMP16 RP0,RP1 ; ahn8_input2.c:373      CMP16 RP0,RP1
.org 0x4669
    BEQ +31 ; ahn8_input2.c:374      BEQ L_80
.org 0x466B
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:376      LDXI16 RP0,[RP3+0]
.org 0x466E
    LDI16 RP1,0x0011 ; ahn8_input2.c:377      LDI16 RP1,0x0011
.org 0x4672
    CMP16 RP0,RP1 ; ahn8_input2.c:378      CMP16 RP0,RP1
.org 0x4674
    LDI16 RP0,0x0001 ; ahn8_input2.c:379      LDI16 RP0,1
.org 0x4678
    BEQ +4 ; ahn8_input2.c:380      BEQ +4
.org 0x467A
    LDI16 RP0,0x0000 ; ahn8_input2.c:381      LDI16 RP0,0
.org 0x467E
    OR R0,R1 ; ahn8_input2.c:382      OR R0,R1
.org 0x4680
    LDI16 RP0,0x0000 ; ahn8_input2.c:383      LDI16 RP0,0
.org 0x4684
    BEQ +2 ; ahn8_input2.c:384      BEQ +2
.org 0x4686
    INC16 RP0 ; ahn8_input2.c:385      INC16 RP0
.org 0x4688
    JR +4 ; ahn8_input2.c:386      JR L_81
.org 0x468A
    LDI16 RP0,0x0001 ; ahn8_input2.c:388      LDI16 RP0,1
.org 0x468E
    OR R0,R1 ; ahn8_input2.c:390      OR R0,R1
.org 0x4690
    BEQ +85 ; ahn8_input2.c:391      BEQ L_78
.org 0x4692
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:393      LDXI16 RP0,[RP3+0]
.org 0x4695
    LDI16 RP1,0x0014 ; ahn8_input2.c:394      LDI16 RP1,0x0014
.org 0x4699
    CMP16 RP0,RP1 ; ahn8_input2.c:395      CMP16 RP0,RP1
.org 0x469B
    BNE +6 ; ahn8_input2.c:396      BNE L_83
.org 0x469D
    LDI16 RP0,0x0004 ; ahn8_input2.c:398      LDI16 RP0,0x0004
.org 0x46A1
    JR +4 ; ahn8_input2.c:399      JR L_84
.org 0x46A3
    LDI16 RP0,0x0008 ; ahn8_input2.c:401      LDI16 RP0,0x0008
.org 0x46A7
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:403      STXI16 [RP3+2],RP0
.org 0x46AA
    LD16 RP0,[0x8546] ; ahn8_input2.c:404      LD16 RP0,[g_release_2]
.org 0x46AE
    OR R0,R1 ; ahn8_input2.c:405      OR R0,R1
.org 0x46B0
    BEQ +27 ; ahn8_input2.c:406      BEQ L_85
.org 0x46B2
    LD16 RP0,[0x8550] ; ahn8_input2.c:408      LD16 RP0,[g_mods_12]
.org 0x46B6
    PUSH16 RP0 ; ahn8_input2.c:409      PUSH16 RP0
.org 0x46B8
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:410      LDXI16 RP0,[RP3+2]
.org 0x46BB
    NOT R0 ; ahn8_input2.c:411      NOT R0
.org 0x46BD
    NOT R1 ; ahn8_input2.c:412      NOT R1
.org 0x46BF
    MOV16 RP1,RP0 ; ahn8_input2.c:413      MOV16 RP1,RP0
.org 0x46C1
    POP16 RP0 ; ahn8_input2.c:414      POP16 RP0
.org 0x46C3
    AND R0,R2 ; ahn8_input2.c:415      AND R0,R2
.org 0x46C5
    AND R1,R3 ; ahn8_input2.c:416      AND R1,R3
.org 0x46C7
    ST16 [0x8550],RP0 ; ahn8_input2.c:417      ST16 [g_mods_12+0],RP0
.org 0x46CB
    JR +15 ; ahn8_input2.c:418      JR L_86
.org 0x46CD
    LD16 RP0,[0x8550] ; ahn8_input2.c:420      LD16 RP0,[g_mods_12]
.org 0x46D1
    LDXI16 RP1,[RP3+2] ; ahn8_input2.c:421      LDXI16 RP1,[RP3+2]
.org 0x46D4
    OR R0,R2 ; ahn8_input2.c:422      OR R0,R2
.org 0x46D6
    OR R1,R3 ; ahn8_input2.c:423      OR R1,R3
.org 0x46D8
    ST16 [0x8550],RP0 ; ahn8_input2.c:424      ST16 [g_mods_12+0],RP0
.org 0x46DC
    LDI16 RP0,0x0000 ; ahn8_input2.c:426      LDI16 RP0,0x0000
.org 0x46E0
    ST16 [0x8546],RP0 ; ahn8_input2.c:427      ST16 [g_release_2+0],RP0
.org 0x46E4
    JMP 0x508F ; ahn8_input2.c:428      JMP L_14
.org 0x46E7
    LD16 RP0,[0x8546] ; ahn8_input2.c:432      LD16 RP0,[g_release_2]
.org 0x46EB
    OR R0,R1 ; ahn8_input2.c:433      OR R0,R1
.org 0x46ED
    BEQ +11 ; ahn8_input2.c:434      BEQ L_87
.org 0x46EF
    LDI16 RP0,0x0000 ; ahn8_input2.c:436      LDI16 RP0,0x0000
.org 0x46F3
    ST16 [0x8546],RP0 ; ahn8_input2.c:437      ST16 [g_release_2+0],RP0
.org 0x46F7
    JMP 0x508F ; ahn8_input2.c:438      JMP L_14
.org 0x46FA
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:442      LDXI16 RP0,[RP3+0]
.org 0x46FD
    LDI16 RP1,0x0058 ; ahn8_input2.c:443      LDI16 RP1,0x0058
.org 0x4701
    CMP16 RP0,RP1 ; ahn8_input2.c:444      CMP16 RP0,RP1
.org 0x4703
    BNE +21 ; ahn8_input2.c:445      BNE L_90
.org 0x4705
    LD16 RP0,[0x854A] ; ahn8_input2.c:447      LD16 RP0,[g_caps_6]
.org 0x4709
    OR R0,R1 ; ahn8_input2.c:448      OR R0,R1
.org 0x470B
    LDI16 RP0,0x0000 ; ahn8_input2.c:449      LDI16 RP0,0
.org 0x470F
    BNE +2 ; ahn8_input2.c:450      BNE +2
.org 0x4711
    INC16 RP0 ; ahn8_input2.c:451      INC16 RP0
.org 0x4713
    ST16 [0x854A],RP0 ; ahn8_input2.c:452      ST16 [g_caps_6+0],RP0
.org 0x4717
    JMP 0x508F ; ahn8_input2.c:453      JMP L_14
.org 0x471A
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:457      LDXI16 RP0,[RP3+0]
.org 0x471D
    LDI16 RP1,0x0005 ; ahn8_input2.c:458      LDI16 RP1,0x0005
.org 0x4721
    CMP16 RP0,RP1 ; ahn8_input2.c:459      CMP16 RP0,RP1
.org 0x4723
    BNE +7 ; ahn8_input2.c:460      BNE L_93
.org 0x4725
    LDI16 RP0,0x0109 ; ahn8_input2.c:462      LDI16 RP0,0x0109
.org 0x4729
    JMP 0x5096 ; ahn8_input2.c:463      JMP L_3
.org 0x472C
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:465      LDXI16 RP0,[RP3+0]
.org 0x472F
    LDI16 RP1,0x0004 ; ahn8_input2.c:466      LDI16 RP1,0x0004
.org 0x4733
    CMP16 RP0,RP1 ; ahn8_input2.c:467      CMP16 RP0,RP1
.org 0x4735
    BNE +7 ; ahn8_input2.c:468      BNE L_95
.org 0x4737
    LDI16 RP0,0x010A ; ahn8_input2.c:470      LDI16 RP0,0x010A
.org 0x473B
    JMP 0x5096 ; ahn8_input2.c:471      JMP L_3
.org 0x473E
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:474      LDXI16 RP0,[RP3+0]
.org 0x4741
    LDI16 RP1,0x0006 ; ahn8_input2.c:475      LDI16 RP1,0x0006
.org 0x4745
    CMP16 RP0,RP1 ; ahn8_input2.c:476      CMP16 RP0,RP1
.org 0x4747
    BNE +7 ; ahn8_input2.c:477      BNE L_97
.org 0x4749
    LDI16 RP0,0x0108 ; ahn8_input2.c:479      LDI16 RP0,0x0108
.org 0x474D
    JMP 0x5096 ; ahn8_input2.c:480      JMP L_3
.org 0x4750
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:483      LDXI16 RP0,[RP3+0]
.org 0x4753
    LDI16 RP1,0x000D ; ahn8_input2.c:484      LDI16 RP1,0x000D
.org 0x4757
    CMP16 RP0,RP1 ; ahn8_input2.c:485      CMP16 RP0,RP1
.org 0x4759
    BNE +7 ; ahn8_input2.c:486      BNE L_99
.org 0x475B
    LDI16 RP0,0x0009 ; ahn8_input2.c:488      LDI16 RP0,0x0009
.org 0x475F
    JMP 0x5096 ; ahn8_input2.c:489      JMP L_3
.org 0x4762
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:492      LDXI16 RP0,[RP3+0]
.org 0x4765
    LDI16 RP1,0x005A ; ahn8_input2.c:493      LDI16 RP1,0x005A
.org 0x4769
    CMP16 RP0,RP1 ; ahn8_input2.c:494      CMP16 RP0,RP1
.org 0x476B
    BNE +7 ; ahn8_input2.c:495      BNE L_101
.org 0x476D
    LDI16 RP0,0x000A ; ahn8_input2.c:497      LDI16 RP0,0x000A
.org 0x4771
    JMP 0x5096 ; ahn8_input2.c:498      JMP L_3
.org 0x4774
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:501      LDXI16 RP0,[RP3+0]
.org 0x4777
    LDI16 RP1,0x0066 ; ahn8_input2.c:502      LDI16 RP1,0x0066
.org 0x477B
    CMP16 RP0,RP1 ; ahn8_input2.c:503      CMP16 RP0,RP1
.org 0x477D
    BNE +7 ; ahn8_input2.c:504      BNE L_103
.org 0x477F
    LDI16 RP0,0x0008 ; ahn8_input2.c:506      LDI16 RP0,0x0008
.org 0x4783
    JMP 0x5096 ; ahn8_input2.c:507      JMP L_3
.org 0x4786
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:510      LDXI16 RP0,[RP3+0]
.org 0x4789
    LDI16 RP1,0x0076 ; ahn8_input2.c:511      LDI16 RP1,0x0076
.org 0x478D
    CMP16 RP0,RP1 ; ahn8_input2.c:512      CMP16 RP0,RP1
.org 0x478F
    BNE +7 ; ahn8_input2.c:513      BNE L_105
.org 0x4791
    LDI16 RP0,0x001B ; ahn8_input2.c:515      LDI16 RP0,0x001B
.org 0x4795
    JMP 0x5096 ; ahn8_input2.c:516      JMP L_3
.org 0x4798
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:519      LDXI16 RP0,[RP3+0]
.org 0x479B
    LDI16 RP1,0x0080 ; ahn8_input2.c:520      LDI16 RP1,0x0080
.org 0x479F
    CMP16 RP0,RP1 ; ahn8_input2.c:521      CMP16 RP0,RP1
.org 0x47A1
    BLO +3 ; ahn8_input2.c:522      BLO L_107
.org 0x47A3
    JMP 0x508F ; ahn8_input2.c:524      JMP L_14
.org 0x47A6
    LDI16 RP0,0x8556 ; ahn8_input2.c:527      LDI16 RP0,g_normal_18
.org 0x47AA
    LDXI16 RP1,[RP3+0] ; ahn8_input2.c:528      LDXI16 RP1,[RP3+0]
.org 0x47AD
    ADD16 RP0,RP1 ; ahn8_input2.c:529      ADD16 RP0,RP1
.org 0x47AF
    LDX R0,[RP0] ; ahn8_input2.c:530      LDX R0,[RP0]
.org 0x47B1
    LDI R1,0x00 ; ahn8_input2.c:531      LDI R1,0
.org 0x47B4
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:532      STXI16 [RP3+2],RP0
.org 0x47B7
    LD16 RP0,[0x854E] ; ahn8_input2.c:534      LD16 RP0,[g_layout_10]
.org 0x47BB
    LDI16 RP1,0x0002 ; ahn8_input2.c:535      LDI16 RP1,0x0002
.org 0x47BF
    CMP16 RP0,RP1 ; ahn8_input2.c:536      CMP16 RP0,RP1
.org 0x47C1
    BNE +58 ; ahn8_input2.c:537      BNE L_111
.org 0x47C3
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:539      LDXI16 RP0,[RP3+0]
.org 0x47C6
    LDI16 RP1,0x001A ; ahn8_input2.c:540      LDI16 RP1,0x001A
.org 0x47CA
    CMP16 RP0,RP1 ; ahn8_input2.c:541      CMP16 RP0,RP1
.org 0x47CC
    BEQ +31 ; ahn8_input2.c:542      BEQ L_113
.org 0x47CE
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:544      LDXI16 RP0,[RP3+0]
.org 0x47D1
    LDI16 RP1,0x0035 ; ahn8_input2.c:545      LDI16 RP1,0x0035
.org 0x47D5
    CMP16 RP0,RP1 ; ahn8_input2.c:546      CMP16 RP0,RP1
.org 0x47D7
    LDI16 RP0,0x0001 ; ahn8_input2.c:547      LDI16 RP0,1
.org 0x47DB
    BEQ +4 ; ahn8_input2.c:548      BEQ +4
.org 0x47DD
    LDI16 RP0,0x0000 ; ahn8_input2.c:549      LDI16 RP0,0
.org 0x47E1
    OR R0,R1 ; ahn8_input2.c:550      OR R0,R1
.org 0x47E3
    LDI16 RP0,0x0000 ; ahn8_input2.c:551      LDI16 RP0,0
.org 0x47E7
    BEQ +2 ; ahn8_input2.c:552      BEQ +2
.org 0x47E9
    INC16 RP0 ; ahn8_input2.c:553      INC16 RP0
.org 0x47EB
    JR +4 ; ahn8_input2.c:554      JR L_114
.org 0x47ED
    LDI16 RP0,0x0001 ; ahn8_input2.c:556      LDI16 RP0,1
.org 0x47F1
    OR R0,R1 ; ahn8_input2.c:558      OR R0,R1
.org 0x47F3
    LDI16 RP0,0x0000 ; ahn8_input2.c:559      LDI16 RP0,0
.org 0x47F7
    BEQ +2 ; ahn8_input2.c:560      BEQ +2
.org 0x47F9
    INC16 RP0 ; ahn8_input2.c:561      INC16 RP0
.org 0x47FB
    JR +4 ; ahn8_input2.c:562      JR L_112
.org 0x47FD
    LDI16 RP0,0x0000 ; ahn8_input2.c:564      LDI16 RP0,0
.org 0x4801
    OR R0,R1 ; ahn8_input2.c:566      OR R0,R1
.org 0x4803
    BEQ +24 ; ahn8_input2.c:567      BEQ L_109
.org 0x4805
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:569      LDXI16 RP0,[RP3+0]
.org 0x4808
    LDI16 RP1,0x001A ; ahn8_input2.c:570      LDI16 RP1,0x001A
.org 0x480C
    CMP16 RP0,RP1 ; ahn8_input2.c:571      CMP16 RP0,RP1
.org 0x480E
    BNE +6 ; ahn8_input2.c:572      BNE L_115
.org 0x4810
    LDI16 RP0,0x0079 ; ahn8_input2.c:574      LDI16 RP0,0x0079
.org 0x4814
    JR +4 ; ahn8_input2.c:575      JR L_116
.org 0x4816
    LDI16 RP0,0x007A ; ahn8_input2.c:577      LDI16 RP0,0x007A
.org 0x481A
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:579      STXI16 [RP3+2],RP0
.org 0x481D
    LD16 RP0,[0x854E] ; ahn8_input2.c:582      LD16 RP0,[g_layout_10]
.org 0x4821
    LDI16 RP1,0x0001 ; ahn8_input2.c:583      LDI16 RP1,0x0001
.org 0x4825
    CMP16 RP0,RP1 ; ahn8_input2.c:584      CMP16 RP0,RP1
.org 0x4827
    BEQ +3 ; ahn8_input2.c:585      BEQ +3
.org 0x4829
    JMP 0x4B06 ; ahn8_input2.c:586      JMP L_117
.org 0x482C
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:588      LDXI16 RP0,[RP3+0]
.org 0x482F
    LDI16 RP1,0x004C ; ahn8_input2.c:589      LDI16 RP1,0x004C
.org 0x4833
    CMP16 RP0,RP1 ; ahn8_input2.c:590      CMP16 RP0,RP1
.org 0x4835
    BNE +41 ; ahn8_input2.c:591      BNE L_120
.org 0x4837
    LD16 RP0,[0x8544] ; ahn8_input2.c:593      LD16 RP0,[g_shift_0]
.org 0x483B
    LDI16 RP1,0x0000 ; ahn8_input2.c:594      LDI16 RP1,0x0000
.org 0x483F
    CMP16 RP0,RP1 ; ahn8_input2.c:595      CMP16 RP0,RP1
.org 0x4841
    LDI16 RP0,0x0001 ; ahn8_input2.c:596      LDI16 RP0,1
.org 0x4845
    BNE +4 ; ahn8_input2.c:597      BNE +4
.org 0x4847
    LDI16 RP0,0x0000 ; ahn8_input2.c:598      LDI16 RP0,0
.org 0x484B
    LD16 RP1,[0x854A] ; ahn8_input2.c:599      LD16 RP1,[g_caps_6]
.org 0x484F
    CMP16 RP0,RP1 ; ahn8_input2.c:600      CMP16 RP0,RP1
.org 0x4851
    BEQ +6 ; ahn8_input2.c:601      BEQ L_122
.org 0x4853
    LDI16 RP0,0x00D1 ; ahn8_input2.c:603      LDI16 RP0,0x00D1
.org 0x4857
    JR +4 ; ahn8_input2.c:604      JR L_123
.org 0x4859
    LDI16 RP0,0x00F1 ; ahn8_input2.c:606      LDI16 RP0,0x00F1
.org 0x485D
    JMP 0x5096 ; ahn8_input2.c:608      JMP L_3
.org 0x4860
    LD16 RP0,[0x8550] ; ahn8_input2.c:611      LD16 RP0,[g_mods_12]
.org 0x4864
    ANDI R0,0x10 ; ahn8_input2.c:612      ANDI R0,16
.org 0x4867
    LDI R1,0x00 ; ahn8_input2.c:613      LDI R1,0
.org 0x486A
    OR R0,R1 ; ahn8_input2.c:614      OR R0,R1
.org 0x486C
    BNE +3 ; ahn8_input2.c:615      BNE +3
.org 0x486E
    JMP 0x4901 ; ahn8_input2.c:616      JMP L_124
.org 0x4871
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:618      LDXI16 RP0,[RP3+0]
.org 0x4874
    LDI16 RP1,0x001E ; ahn8_input2.c:619      LDI16 RP1,0x001E
.org 0x4878
    CMP16 RP0,RP1 ; ahn8_input2.c:620      CMP16 RP0,RP1
.org 0x487A
    BNE +7 ; ahn8_input2.c:621      BNE L_127
.org 0x487C
    LDI16 RP0,0x0040 ; ahn8_input2.c:623      LDI16 RP0,0x0040
.org 0x4880
    JMP 0x5096 ; ahn8_input2.c:624      JMP L_3
.org 0x4883
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:626      LDXI16 RP0,[RP3+0]
.org 0x4886
    LDI16 RP1,0x0026 ; ahn8_input2.c:627      LDI16 RP1,0x0026
.org 0x488A
    CMP16 RP0,RP1 ; ahn8_input2.c:628      CMP16 RP0,RP1
.org 0x488C
    BNE +7 ; ahn8_input2.c:629      BNE L_129
.org 0x488E
    LDI16 RP0,0x0023 ; ahn8_input2.c:631      LDI16 RP0,0x0023
.org 0x4892
    JMP 0x5096 ; ahn8_input2.c:632      JMP L_3
.org 0x4895
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:634      LDXI16 RP0,[RP3+0]
.org 0x4898
    LDI16 RP1,0x0025 ; ahn8_input2.c:635      LDI16 RP1,0x0025
.org 0x489C
    CMP16 RP0,RP1 ; ahn8_input2.c:636      CMP16 RP0,RP1
.org 0x489E
    BNE +7 ; ahn8_input2.c:637      BNE L_131
.org 0x48A0
    LDI16 RP0,0x007E ; ahn8_input2.c:639      LDI16 RP0,0x007E
.org 0x48A4
    JMP 0x5096 ; ahn8_input2.c:640      JMP L_3
.org 0x48A7
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:643      LDXI16 RP0,[RP3+0]
.org 0x48AA
    LDI16 RP1,0x000E ; ahn8_input2.c:644      LDI16 RP1,0x000E
.org 0x48AE
    CMP16 RP0,RP1 ; ahn8_input2.c:645      CMP16 RP0,RP1
.org 0x48B0
    BNE +7 ; ahn8_input2.c:646      BNE L_133
.org 0x48B2
    LDI16 RP0,0x005C ; ahn8_input2.c:648      LDI16 RP0,0x005C
.org 0x48B6
    JMP 0x5096 ; ahn8_input2.c:649      JMP L_3
.org 0x48B9
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:651      LDXI16 RP0,[RP3+0]
.org 0x48BC
    LDI16 RP1,0x0054 ; ahn8_input2.c:652      LDI16 RP1,0x0054
.org 0x48C0
    CMP16 RP0,RP1 ; ahn8_input2.c:653      CMP16 RP0,RP1
.org 0x48C2
    BNE +7 ; ahn8_input2.c:654      BNE L_135
.org 0x48C4
    LDI16 RP0,0x005B ; ahn8_input2.c:656      LDI16 RP0,0x005B
.org 0x48C8
    JMP 0x5096 ; ahn8_input2.c:657      JMP L_3
.org 0x48CB
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:659      LDXI16 RP0,[RP3+0]
.org 0x48CE
    LDI16 RP1,0x005B ; ahn8_input2.c:660      LDI16 RP1,0x005B
.org 0x48D2
    CMP16 RP0,RP1 ; ahn8_input2.c:661      CMP16 RP0,RP1
.org 0x48D4
    BNE +7 ; ahn8_input2.c:662      BNE L_137
.org 0x48D6
    LDI16 RP0,0x005D ; ahn8_input2.c:664      LDI16 RP0,0x005D
.org 0x48DA
    JMP 0x5096 ; ahn8_input2.c:665      JMP L_3
.org 0x48DD
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:667      LDXI16 RP0,[RP3+0]
.org 0x48E0
    LDI16 RP1,0x0052 ; ahn8_input2.c:668      LDI16 RP1,0x0052
.org 0x48E4
    CMP16 RP0,RP1 ; ahn8_input2.c:669      CMP16 RP0,RP1
.org 0x48E6
    BNE +7 ; ahn8_input2.c:670      BNE L_139
.org 0x48E8
    LDI16 RP0,0x007B ; ahn8_input2.c:672      LDI16 RP0,0x007B
.org 0x48EC
    JMP 0x5096 ; ahn8_input2.c:673      JMP L_3
.org 0x48EF
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:675      LDXI16 RP0,[RP3+0]
.org 0x48F2
    LDI16 RP1,0x005D ; ahn8_input2.c:676      LDI16 RP1,0x005D
.org 0x48F6
    CMP16 RP0,RP1 ; ahn8_input2.c:677      CMP16 RP0,RP1
.org 0x48F8
    BNE +7 ; ahn8_input2.c:678      BNE L_141
.org 0x48FA
    LDI16 RP0,0x007D ; ahn8_input2.c:680      LDI16 RP0,0x007D
.org 0x48FE
    JMP 0x5096 ; ahn8_input2.c:681      JMP L_3
.org 0x4901
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:686      LDXI16 RP0,[RP3+0]
.org 0x4904
    LDI16 RP1,0x0052 ; ahn8_input2.c:687      LDI16 RP1,0x0052
.org 0x4908
    CMP16 RP0,RP1 ; ahn8_input2.c:688      CMP16 RP0,RP1
.org 0x490A
    BNE +25 ; ahn8_input2.c:689      BNE L_143
.org 0x490C
    LD16 RP0,[0x8544] ; ahn8_input2.c:691      LD16 RP0,[g_shift_0]
.org 0x4910
    OR R0,R1 ; ahn8_input2.c:692      OR R0,R1
.org 0x4912
    BEQ +6 ; ahn8_input2.c:693      BEQ L_146
.org 0x4914
    LDI16 RP0,0x0002 ; ahn8_input2.c:695      LDI16 RP0,0x0002
.org 0x4918
    JR +4 ; ahn8_input2.c:696      JR L_147
.org 0x491A
    LDI16 RP0,0x0001 ; ahn8_input2.c:698      LDI16 RP0,0x0001
.org 0x491E
    ST16 [0x8552],RP0 ; ahn8_input2.c:700      ST16 [g_dead_14+0],RP0
.org 0x4922
    JMP 0x508F ; ahn8_input2.c:701      JMP L_14
.org 0x4925
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:705      LDXI16 RP0,[RP3+0]
.org 0x4928
    LDI16 RP1,0x0054 ; ahn8_input2.c:706      LDI16 RP1,0x0054
.org 0x492C
    CMP16 RP0,RP1 ; ahn8_input2.c:707      CMP16 RP0,RP1
.org 0x492E
    BNE +25 ; ahn8_input2.c:708      BNE L_148
.org 0x4930
    LD16 RP0,[0x8544] ; ahn8_input2.c:710      LD16 RP0,[g_shift_0]
.org 0x4934
    OR R0,R1 ; ahn8_input2.c:711      OR R0,R1
.org 0x4936
    BEQ +6 ; ahn8_input2.c:712      BEQ L_151
.org 0x4938
    LDI16 RP0,0x0003 ; ahn8_input2.c:714      LDI16 RP0,0x0003
.org 0x493C
    JR +4 ; ahn8_input2.c:715      JR L_152
.org 0x493E
    LDI16 RP0,0x0004 ; ahn8_input2.c:717      LDI16 RP0,0x0004
.org 0x4942
    ST16 [0x8552],RP0 ; ahn8_input2.c:719      ST16 [g_dead_14+0],RP0
.org 0x4946
    JMP 0x508F ; ahn8_input2.c:720      JMP L_14
.org 0x4949
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:724      LDXI16 RP0,[RP3+0]
.org 0x494C
    LDI16 RP1,0x005D ; ahn8_input2.c:725      LDI16 RP1,0x005D
.org 0x4950
    CMP16 RP0,RP1 ; ahn8_input2.c:726      CMP16 RP0,RP1
.org 0x4952
    BNE +41 ; ahn8_input2.c:727      BNE L_153
.org 0x4954
    LD16 RP0,[0x8544] ; ahn8_input2.c:729      LD16 RP0,[g_shift_0]
.org 0x4958
    LDI16 RP1,0x0000 ; ahn8_input2.c:730      LDI16 RP1,0x0000
.org 0x495C
    CMP16 RP0,RP1 ; ahn8_input2.c:731      CMP16 RP0,RP1
.org 0x495E
    LDI16 RP0,0x0001 ; ahn8_input2.c:732      LDI16 RP0,1
.org 0x4962
    BNE +4 ; ahn8_input2.c:733      BNE +4
.org 0x4964
    LDI16 RP0,0x0000 ; ahn8_input2.c:734      LDI16 RP0,0
.org 0x4968
    LD16 RP1,[0x854A] ; ahn8_input2.c:735      LD16 RP1,[g_caps_6]
.org 0x496C
    CMP16 RP0,RP1 ; ahn8_input2.c:736      CMP16 RP0,RP1
.org 0x496E
    BEQ +6 ; ahn8_input2.c:737      BEQ L_155
.org 0x4970
    LDI16 RP0,0x00C7 ; ahn8_input2.c:739      LDI16 RP0,0x00C7
.org 0x4974
    JR +4 ; ahn8_input2.c:740      JR L_156
.org 0x4976
    LDI16 RP0,0x00E7 ; ahn8_input2.c:742      LDI16 RP0,0x00E7
.org 0x497A
    JMP 0x5096 ; ahn8_input2.c:744      JMP L_3
.org 0x497D
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:747      LDXI16 RP0,[RP3+0]
.org 0x4980
    LDI16 RP1,0x000E ; ahn8_input2.c:748      LDI16 RP1,0x000E
.org 0x4984
    CMP16 RP0,RP1 ; ahn8_input2.c:749      CMP16 RP0,RP1
.org 0x4986
    BNE +21 ; ahn8_input2.c:750      BNE L_157
.org 0x4988
    LD16 RP0,[0x8544] ; ahn8_input2.c:752      LD16 RP0,[g_shift_0]
.org 0x498C
    OR R0,R1 ; ahn8_input2.c:753      OR R0,R1
.org 0x498E
    BEQ +6 ; ahn8_input2.c:754      BEQ L_159
.org 0x4990
    LDI16 RP0,0x00AA ; ahn8_input2.c:756      LDI16 RP0,0x00AA
.org 0x4994
    JR +4 ; ahn8_input2.c:757      JR L_160
.org 0x4996
    LDI16 RP0,0x00BA ; ahn8_input2.c:759      LDI16 RP0,0x00BA
.org 0x499A
    JMP 0x5096 ; ahn8_input2.c:761      JMP L_3
.org 0x499D
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:764      LDXI16 RP0,[RP3+0]
.org 0x49A0
    LDI16 RP1,0x004E ; ahn8_input2.c:765      LDI16 RP1,0x004E
.org 0x49A4
    CMP16 RP0,RP1 ; ahn8_input2.c:766      CMP16 RP0,RP1
.org 0x49A6
    BNE +21 ; ahn8_input2.c:767      BNE L_161
.org 0x49A8
    LD16 RP0,[0x8544] ; ahn8_input2.c:769      LD16 RP0,[g_shift_0]
.org 0x49AC
    OR R0,R1 ; ahn8_input2.c:770      OR R0,R1
.org 0x49AE
    BEQ +6 ; ahn8_input2.c:771      BEQ L_163
.org 0x49B0
    LDI16 RP0,0x003F ; ahn8_input2.c:773      LDI16 RP0,0x003F
.org 0x49B4
    JR +4 ; ahn8_input2.c:774      JR L_164
.org 0x49B6
    LDI16 RP0,0x0027 ; ahn8_input2.c:776      LDI16 RP0,0x0027
.org 0x49BA
    JMP 0x5096 ; ahn8_input2.c:778      JMP L_3
.org 0x49BD
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:781      LDXI16 RP0,[RP3+0]
.org 0x49C0
    LDI16 RP1,0x0055 ; ahn8_input2.c:782      LDI16 RP1,0x0055
.org 0x49C4
    CMP16 RP0,RP1 ; ahn8_input2.c:783      CMP16 RP0,RP1
.org 0x49C6
    BNE +21 ; ahn8_input2.c:784      BNE L_165
.org 0x49C8
    LD16 RP0,[0x8544] ; ahn8_input2.c:786      LD16 RP0,[g_shift_0]
.org 0x49CC
    OR R0,R1 ; ahn8_input2.c:787      OR R0,R1
.org 0x49CE
    BEQ +6 ; ahn8_input2.c:788      BEQ L_167
.org 0x49D0
    LDI16 RP0,0x00BF ; ahn8_input2.c:790      LDI16 RP0,0x00BF
.org 0x49D4
    JR +4 ; ahn8_input2.c:791      JR L_168
.org 0x49D6
    LDI16 RP0,0x00A1 ; ahn8_input2.c:793      LDI16 RP0,0x00A1
.org 0x49DA
    JMP 0x5096 ; ahn8_input2.c:795      JMP L_3
.org 0x49DD
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:798      LDXI16 RP0,[RP3+0]
.org 0x49E0
    LDI16 RP1,0x005B ; ahn8_input2.c:799      LDI16 RP1,0x005B
.org 0x49E4
    CMP16 RP0,RP1 ; ahn8_input2.c:800      CMP16 RP0,RP1
.org 0x49E6
    BNE +21 ; ahn8_input2.c:801      BNE L_169
.org 0x49E8
    LD16 RP0,[0x8544] ; ahn8_input2.c:803      LD16 RP0,[g_shift_0]
.org 0x49EC
    OR R0,R1 ; ahn8_input2.c:804      OR R0,R1
.org 0x49EE
    BEQ +6 ; ahn8_input2.c:805      BEQ L_171
.org 0x49F0
    LDI16 RP0,0x002A ; ahn8_input2.c:807      LDI16 RP0,0x002A
.org 0x49F4
    JR +4 ; ahn8_input2.c:808      JR L_172
.org 0x49F6
    LDI16 RP0,0x002B ; ahn8_input2.c:810      LDI16 RP0,0x002B
.org 0x49FA
    JMP 0x5096 ; ahn8_input2.c:812      JMP L_3
.org 0x49FD
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:815      LDXI16 RP0,[RP3+0]
.org 0x4A00
    LDI16 RP1,0x0041 ; ahn8_input2.c:816      LDI16 RP1,0x0041
.org 0x4A04
    CMP16 RP0,RP1 ; ahn8_input2.c:817      CMP16 RP0,RP1
.org 0x4A06
    BNE +21 ; ahn8_input2.c:818      BNE L_173
.org 0x4A08
    LD16 RP0,[0x8544] ; ahn8_input2.c:820      LD16 RP0,[g_shift_0]
.org 0x4A0C
    OR R0,R1 ; ahn8_input2.c:821      OR R0,R1
.org 0x4A0E
    BEQ +6 ; ahn8_input2.c:822      BEQ L_175
.org 0x4A10
    LDI16 RP0,0x003B ; ahn8_input2.c:824      LDI16 RP0,0x003B
.org 0x4A14
    JR +4 ; ahn8_input2.c:825      JR L_176
.org 0x4A16
    LDI16 RP0,0x002C ; ahn8_input2.c:827      LDI16 RP0,0x002C
.org 0x4A1A
    JMP 0x5096 ; ahn8_input2.c:829      JMP L_3
.org 0x4A1D
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:832      LDXI16 RP0,[RP3+0]
.org 0x4A20
    LDI16 RP1,0x0049 ; ahn8_input2.c:833      LDI16 RP1,0x0049
.org 0x4A24
    CMP16 RP0,RP1 ; ahn8_input2.c:834      CMP16 RP0,RP1
.org 0x4A26
    BNE +21 ; ahn8_input2.c:835      BNE L_177
.org 0x4A28
    LD16 RP0,[0x8544] ; ahn8_input2.c:837      LD16 RP0,[g_shift_0]
.org 0x4A2C
    OR R0,R1 ; ahn8_input2.c:838      OR R0,R1
.org 0x4A2E
    BEQ +6 ; ahn8_input2.c:839      BEQ L_179
.org 0x4A30
    LDI16 RP0,0x003A ; ahn8_input2.c:841      LDI16 RP0,0x003A
.org 0x4A34
    JR +4 ; ahn8_input2.c:842      JR L_180
.org 0x4A36
    LDI16 RP0,0x002E ; ahn8_input2.c:844      LDI16 RP0,0x002E
.org 0x4A3A
    JMP 0x5096 ; ahn8_input2.c:846      JMP L_3
.org 0x4A3D
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:849      LDXI16 RP0,[RP3+0]
.org 0x4A40
    LDI16 RP1,0x004A ; ahn8_input2.c:850      LDI16 RP1,0x004A
.org 0x4A44
    CMP16 RP0,RP1 ; ahn8_input2.c:851      CMP16 RP0,RP1
.org 0x4A46
    BNE +21 ; ahn8_input2.c:852      BNE L_181
.org 0x4A48
    LD16 RP0,[0x8544] ; ahn8_input2.c:854      LD16 RP0,[g_shift_0]
.org 0x4A4C
    OR R0,R1 ; ahn8_input2.c:855      OR R0,R1
.org 0x4A4E
    BEQ +6 ; ahn8_input2.c:856      BEQ L_183
.org 0x4A50
    LDI16 RP0,0x005F ; ahn8_input2.c:858      LDI16 RP0,0x005F
.org 0x4A54
    JR +4 ; ahn8_input2.c:859      JR L_184
.org 0x4A56
    LDI16 RP0,0x002D ; ahn8_input2.c:861      LDI16 RP0,0x002D
.org 0x4A5A
    JMP 0x5096 ; ahn8_input2.c:863      JMP L_3
.org 0x4A5D
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:866      LDXI16 RP0,[RP3+0]
.org 0x4A60
    LDI16 RP1,0x0061 ; ahn8_input2.c:867      LDI16 RP1,0x0061
.org 0x4A64
    CMP16 RP0,RP1 ; ahn8_input2.c:868      CMP16 RP0,RP1
.org 0x4A66
    BNE +21 ; ahn8_input2.c:869      BNE L_185
.org 0x4A68
    LD16 RP0,[0x8544] ; ahn8_input2.c:871      LD16 RP0,[g_shift_0]
.org 0x4A6C
    OR R0,R1 ; ahn8_input2.c:872      OR R0,R1
.org 0x4A6E
    BEQ +6 ; ahn8_input2.c:873      BEQ L_187
.org 0x4A70
    LDI16 RP0,0x003E ; ahn8_input2.c:875      LDI16 RP0,0x003E
.org 0x4A74
    JR +4 ; ahn8_input2.c:876      JR L_188
.org 0x4A76
    LDI16 RP0,0x003C ; ahn8_input2.c:878      LDI16 RP0,0x003C
.org 0x4A7A
    JMP 0x5096 ; ahn8_input2.c:880      JMP L_3
.org 0x4A7D
    LD16 RP0,[0x8544] ; ahn8_input2.c:883      LD16 RP0,[g_shift_0]
.org 0x4A81
    OR R0,R1 ; ahn8_input2.c:884      OR R0,R1
.org 0x4A83
    BNE +3 ; ahn8_input2.c:885      BNE +3
.org 0x4A85
    JMP 0x4B06 ; ahn8_input2.c:886      JMP L_189
.org 0x4A88
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:888      LDXI16 RP0,[RP3+0]
.org 0x4A8B
    LDI16 RP1,0x001E ; ahn8_input2.c:889      LDI16 RP1,0x001E
.org 0x4A8F
    CMP16 RP0,RP1 ; ahn8_input2.c:890      CMP16 RP0,RP1
.org 0x4A91
    BNE +7 ; ahn8_input2.c:891      BNE L_192
.org 0x4A93
    LDI16 RP0,0x0022 ; ahn8_input2.c:893      LDI16 RP0,0x0022
.org 0x4A97
    JMP 0x5096 ; ahn8_input2.c:894      JMP L_3
.org 0x4A9A
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:896      LDXI16 RP0,[RP3+0]
.org 0x4A9D
    LDI16 RP1,0x0026 ; ahn8_input2.c:897      LDI16 RP1,0x0026
.org 0x4AA1
    CMP16 RP0,RP1 ; ahn8_input2.c:898      CMP16 RP0,RP1
.org 0x4AA3
    BNE +7 ; ahn8_input2.c:899      BNE L_194
.org 0x4AA5
    LDI16 RP0,0x00B7 ; ahn8_input2.c:901      LDI16 RP0,0x00B7
.org 0x4AA9
    JMP 0x5096 ; ahn8_input2.c:902      JMP L_3
.org 0x4AAC
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:905      LDXI16 RP0,[RP3+0]
.org 0x4AAF
    LDI16 RP1,0x0036 ; ahn8_input2.c:906      LDI16 RP1,0x0036
.org 0x4AB3
    CMP16 RP0,RP1 ; ahn8_input2.c:907      CMP16 RP0,RP1
.org 0x4AB5
    BNE +7 ; ahn8_input2.c:908      BNE L_196
.org 0x4AB7
    LDI16 RP0,0x0026 ; ahn8_input2.c:910      LDI16 RP0,0x0026
.org 0x4ABB
    JMP 0x5096 ; ahn8_input2.c:911      JMP L_3
.org 0x4ABE
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:913      LDXI16 RP0,[RP3+0]
.org 0x4AC1
    LDI16 RP1,0x003D ; ahn8_input2.c:914      LDI16 RP1,0x003D
.org 0x4AC5
    CMP16 RP0,RP1 ; ahn8_input2.c:915      CMP16 RP0,RP1
.org 0x4AC7
    BNE +7 ; ahn8_input2.c:916      BNE L_198
.org 0x4AC9
    LDI16 RP0,0x002F ; ahn8_input2.c:918      LDI16 RP0,0x002F
.org 0x4ACD
    JMP 0x5096 ; ahn8_input2.c:919      JMP L_3
.org 0x4AD0
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:921      LDXI16 RP0,[RP3+0]
.org 0x4AD3
    LDI16 RP1,0x003E ; ahn8_input2.c:922      LDI16 RP1,0x003E
.org 0x4AD7
    CMP16 RP0,RP1 ; ahn8_input2.c:923      CMP16 RP0,RP1
.org 0x4AD9
    BNE +7 ; ahn8_input2.c:924      BNE L_200
.org 0x4ADB
    LDI16 RP0,0x0028 ; ahn8_input2.c:926      LDI16 RP0,0x0028
.org 0x4ADF
    JMP 0x5096 ; ahn8_input2.c:927      JMP L_3
.org 0x4AE2
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:930      LDXI16 RP0,[RP3+0]
.org 0x4AE5
    LDI16 RP1,0x0046 ; ahn8_input2.c:931      LDI16 RP1,0x0046
.org 0x4AE9
    CMP16 RP0,RP1 ; ahn8_input2.c:932      CMP16 RP0,RP1
.org 0x4AEB
    BNE +7 ; ahn8_input2.c:933      BNE L_202
.org 0x4AED
    LDI16 RP0,0x0029 ; ahn8_input2.c:935      LDI16 RP0,0x0029
.org 0x4AF1
    JMP 0x5096 ; ahn8_input2.c:936      JMP L_3
.org 0x4AF4
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:938      LDXI16 RP0,[RP3+0]
.org 0x4AF7
    LDI16 RP1,0x0045 ; ahn8_input2.c:939      LDI16 RP1,0x0045
.org 0x4AFB
    CMP16 RP0,RP1 ; ahn8_input2.c:940      CMP16 RP0,RP1
.org 0x4AFD
    BNE +7 ; ahn8_input2.c:941      BNE L_204
.org 0x4AFF
    LDI16 RP0,0x003D ; ahn8_input2.c:943      LDI16 RP0,0x003D
.org 0x4B03
    JMP 0x5096 ; ahn8_input2.c:944      JMP L_3
.org 0x4B06
    LD16 RP0,[0x854E] ; ahn8_input2.c:951      LD16 RP0,[g_layout_10]
.org 0x4B0A
    LDI16 RP1,0x0002 ; ahn8_input2.c:952      LDI16 RP1,0x0002
.org 0x4B0E
    CMP16 RP0,RP1 ; ahn8_input2.c:953      CMP16 RP0,RP1
.org 0x4B10
    BEQ +3 ; ahn8_input2.c:954      BEQ +3
.org 0x4B12
    JMP 0x4C52 ; ahn8_input2.c:955      JMP L_206
.org 0x4B15
    LDI16 RP0,0x0000 ; ahn8_input2.c:957      LDI16 RP0,0x0000
.org 0x4B19
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:958      STXI16 [RP3+6],RP0
.org 0x4B1C
    LDI16 RP0,0x0000 ; ahn8_input2.c:960      LDI16 RP0,0x0000
.org 0x4B20
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:961      STXI16 [RP3+8],RP0
.org 0x4B23
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:964      LDXI16 RP0,[RP3+0]
.org 0x4B26
    LDI16 RP1,0x0061 ; ahn8_input2.c:965      LDI16 RP1,0x0061
.org 0x4B2A
    CMP16 RP0,RP1 ; ahn8_input2.c:966      CMP16 RP0,RP1
.org 0x4B2C
    BNE +14 ; ahn8_input2.c:967      BNE L_211
.org 0x4B2E
    LDI16 RP0,0x00ED ; ahn8_input2.c:969      LDI16 RP0,0x00ED
.org 0x4B32
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:970      STXI16 [RP3+6],RP0
.org 0x4B35
    LDI16 RP0,0x00CD ; ahn8_input2.c:971      LDI16 RP0,0x00CD
.org 0x4B39
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:972      STXI16 [RP3+8],RP0
.org 0x4B3C
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:976      LDXI16 RP0,[RP3+0]
.org 0x4B3F
    LDI16 RP1,0x000E ; ahn8_input2.c:977      LDI16 RP1,0x000E
.org 0x4B43
    CMP16 RP0,RP1 ; ahn8_input2.c:978      CMP16 RP0,RP1
.org 0x4B45
    BNE +21 ; ahn8_input2.c:979      BNE L_214
.org 0x4B47
    LD16 RP0,[0x8544] ; ahn8_input2.c:981      LD16 RP0,[g_shift_0]
.org 0x4B4B
    OR R0,R1 ; ahn8_input2.c:982      OR R0,R1
.org 0x4B4D
    BEQ +6 ; ahn8_input2.c:983      BEQ L_216
.org 0x4B4F
    LDI16 RP0,0x00A7 ; ahn8_input2.c:985      LDI16 RP0,0x00A7
.org 0x4B53
    JR +4 ; ahn8_input2.c:986      JR L_217
.org 0x4B55
    LDI16 RP0,0x0030 ; ahn8_input2.c:988      LDI16 RP0,0x0030
.org 0x4B59
    JMP 0x5096 ; ahn8_input2.c:990      JMP L_3
.org 0x4B5C
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:993      LDXI16 RP0,[RP3+0]
.org 0x4B5F
    LDI16 RP1,0x0045 ; ahn8_input2.c:994      LDI16 RP1,0x0045
.org 0x4B63
    CMP16 RP0,RP1 ; ahn8_input2.c:995      CMP16 RP0,RP1
.org 0x4B65
    BNE +14 ; ahn8_input2.c:996      BNE L_218
.org 0x4B67
    LDI16 RP0,0x00F6 ; ahn8_input2.c:998      LDI16 RP0,0x00F6
.org 0x4B6B
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:999      STXI16 [RP3+6],RP0
.org 0x4B6E
    LDI16 RP0,0x00D6 ; ahn8_input2.c:1000      LDI16 RP0,0x00D6
.org 0x4B72
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1001      STXI16 [RP3+8],RP0
.org 0x4B75
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1005      LDXI16 RP0,[RP3+0]
.org 0x4B78
    LDI16 RP1,0x004E ; ahn8_input2.c:1006      LDI16 RP1,0x004E
.org 0x4B7C
    CMP16 RP0,RP1 ; ahn8_input2.c:1007      CMP16 RP0,RP1
.org 0x4B7E
    BNE +14 ; ahn8_input2.c:1008      BNE L_221
.org 0x4B80
    LDI16 RP0,0x00FC ; ahn8_input2.c:1010      LDI16 RP0,0x00FC
.org 0x4B84
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1011      STXI16 [RP3+6],RP0
.org 0x4B87
    LDI16 RP0,0x00DC ; ahn8_input2.c:1012      LDI16 RP0,0x00DC
.org 0x4B8B
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1013      STXI16 [RP3+8],RP0
.org 0x4B8E
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1017      LDXI16 RP0,[RP3+0]
.org 0x4B91
    LDI16 RP1,0x0055 ; ahn8_input2.c:1018      LDI16 RP1,0x0055
.org 0x4B95
    CMP16 RP0,RP1 ; ahn8_input2.c:1019      CMP16 RP0,RP1
.org 0x4B97
    BNE +14 ; ahn8_input2.c:1020      BNE L_224
.org 0x4B99
    LDI16 RP0,0x00F3 ; ahn8_input2.c:1022      LDI16 RP0,0x00F3
.org 0x4B9D
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1023      STXI16 [RP3+6],RP0
.org 0x4BA0
    LDI16 RP0,0x00D3 ; ahn8_input2.c:1024      LDI16 RP0,0x00D3
.org 0x4BA4
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1025      STXI16 [RP3+8],RP0
.org 0x4BA7
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1029      LDXI16 RP0,[RP3+0]
.org 0x4BAA
    LDI16 RP1,0x0054 ; ahn8_input2.c:1030      LDI16 RP1,0x0054
.org 0x4BAE
    CMP16 RP0,RP1 ; ahn8_input2.c:1031      CMP16 RP0,RP1
.org 0x4BB0
    BNE +14 ; ahn8_input2.c:1032      BNE L_227
.org 0x4BB2
    LDI16 RP0,0x0081 ; ahn8_input2.c:1034      LDI16 RP0,0x0081
.org 0x4BB6
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1035      STXI16 [RP3+6],RP0
.org 0x4BB9
    LDI16 RP0,0x0080 ; ahn8_input2.c:1036      LDI16 RP0,0x0080
.org 0x4BBD
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1037      STXI16 [RP3+8],RP0
.org 0x4BC0
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1041      LDXI16 RP0,[RP3+0]
.org 0x4BC3
    LDI16 RP1,0x005B ; ahn8_input2.c:1042      LDI16 RP1,0x005B
.org 0x4BC7
    CMP16 RP0,RP1 ; ahn8_input2.c:1043      CMP16 RP0,RP1
.org 0x4BC9
    BNE +14 ; ahn8_input2.c:1044      BNE L_230
.org 0x4BCB
    LDI16 RP0,0x00FA ; ahn8_input2.c:1046      LDI16 RP0,0x00FA
.org 0x4BCF
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1047      STXI16 [RP3+6],RP0
.org 0x4BD2
    LDI16 RP0,0x00DA ; ahn8_input2.c:1048      LDI16 RP0,0x00DA
.org 0x4BD6
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1049      STXI16 [RP3+8],RP0
.org 0x4BD9
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1053      LDXI16 RP0,[RP3+0]
.org 0x4BDC
    LDI16 RP1,0x004C ; ahn8_input2.c:1054      LDI16 RP1,0x004C
.org 0x4BE0
    CMP16 RP0,RP1 ; ahn8_input2.c:1055      CMP16 RP0,RP1
.org 0x4BE2
    BNE +14 ; ahn8_input2.c:1056      BNE L_233
.org 0x4BE4
    LDI16 RP0,0x00E9 ; ahn8_input2.c:1058      LDI16 RP0,0x00E9
.org 0x4BE8
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1059      STXI16 [RP3+6],RP0
.org 0x4BEB
    LDI16 RP0,0x00C9 ; ahn8_input2.c:1060      LDI16 RP0,0x00C9
.org 0x4BEF
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1061      STXI16 [RP3+8],RP0
.org 0x4BF2
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1065      LDXI16 RP0,[RP3+0]
.org 0x4BF5
    LDI16 RP1,0x0052 ; ahn8_input2.c:1066      LDI16 RP1,0x0052
.org 0x4BF9
    CMP16 RP0,RP1 ; ahn8_input2.c:1067      CMP16 RP0,RP1
.org 0x4BFB
    BNE +14 ; ahn8_input2.c:1068      BNE L_236
.org 0x4BFD
    LDI16 RP0,0x00E1 ; ahn8_input2.c:1070      LDI16 RP0,0x00E1
.org 0x4C01
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1071      STXI16 [RP3+6],RP0
.org 0x4C04
    LDI16 RP0,0x00C1 ; ahn8_input2.c:1072      LDI16 RP0,0x00C1
.org 0x4C08
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1073      STXI16 [RP3+8],RP0
.org 0x4C0B
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1077      LDXI16 RP0,[RP3+0]
.org 0x4C0E
    LDI16 RP1,0x005D ; ahn8_input2.c:1078      LDI16 RP1,0x005D
.org 0x4C12
    CMP16 RP0,RP1 ; ahn8_input2.c:1079      CMP16 RP0,RP1
.org 0x4C14
    BNE +14 ; ahn8_input2.c:1080      BNE L_239
.org 0x4C16
    LDI16 RP0,0x0083 ; ahn8_input2.c:1082      LDI16 RP0,0x0083
.org 0x4C1A
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1083      STXI16 [RP3+6],RP0
.org 0x4C1D
    LDI16 RP0,0x0082 ; ahn8_input2.c:1084      LDI16 RP0,0x0082
.org 0x4C21
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1085      STXI16 [RP3+8],RP0
.org 0x4C24
    LDXI16 RP0,[RP3+6] ; ahn8_input2.c:1089      LDXI16 RP0,[RP3+6]
.org 0x4C27
    OR R0,R1 ; ahn8_input2.c:1090      OR R0,R1
.org 0x4C29
    BEQ +39 ; ahn8_input2.c:1091      BEQ L_242
.org 0x4C2B
    LD16 RP0,[0x8544] ; ahn8_input2.c:1093      LD16 RP0,[g_shift_0]
.org 0x4C2F
    LDI16 RP1,0x0000 ; ahn8_input2.c:1094      LDI16 RP1,0x0000
.org 0x4C33
    CMP16 RP0,RP1 ; ahn8_input2.c:1095      CMP16 RP0,RP1
.org 0x4C35
    LDI16 RP0,0x0001 ; ahn8_input2.c:1096      LDI16 RP0,1
.org 0x4C39
    BNE +4 ; ahn8_input2.c:1097      BNE +4
.org 0x4C3B
    LDI16 RP0,0x0000 ; ahn8_input2.c:1098      LDI16 RP0,0
.org 0x4C3F
    LD16 RP1,[0x854A] ; ahn8_input2.c:1099      LD16 RP1,[g_caps_6]
.org 0x4C43
    CMP16 RP0,RP1 ; ahn8_input2.c:1100      CMP16 RP0,RP1
.org 0x4C45
    BEQ +5 ; ahn8_input2.c:1101      BEQ L_244
.org 0x4C47
    LDXI16 RP0,[RP3+8] ; ahn8_input2.c:1103      LDXI16 RP0,[RP3+8]
.org 0x4C4A
    JR +3 ; ahn8_input2.c:1104      JR L_245
.org 0x4C4C
    LDXI16 RP0,[RP3+6] ; ahn8_input2.c:1106      LDXI16 RP0,[RP3+6]
.org 0x4C4F
    JMP 0x5096 ; ahn8_input2.c:1108      JMP L_3
.org 0x4C52
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1113      LDXI16 RP0,[RP3+2]
.org 0x4C55
    LDI16 RP1,0x0061 ; ahn8_input2.c:1114      LDI16 RP1,0x0061
.org 0x4C59
    CMP16 RP0,RP1 ; ahn8_input2.c:1115      CMP16 RP0,RP1
.org 0x4C5B
    BLO +31 ; ahn8_input2.c:1116      BLO L_248
.org 0x4C5D
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1118      LDXI16 RP0,[RP3+2]
.org 0x4C60
    LDI16 RP1,0x007A ; ahn8_input2.c:1119      LDI16 RP1,0x007A
.org 0x4C64
    CMP16 RP0,RP1 ; ahn8_input2.c:1120      CMP16 RP0,RP1
.org 0x4C66
    LDI16 RP0,0x0001 ; ahn8_input2.c:1121      LDI16 RP0,1
.org 0x4C6A
    BLS +4 ; ahn8_input2.c:1122      BLS +4
.org 0x4C6C
    LDI16 RP0,0x0000 ; ahn8_input2.c:1123      LDI16 RP0,0
.org 0x4C70
    OR R0,R1 ; ahn8_input2.c:1124      OR R0,R1
.org 0x4C72
    LDI16 RP0,0x0000 ; ahn8_input2.c:1125      LDI16 RP0,0
.org 0x4C76
    BEQ +2 ; ahn8_input2.c:1126      BEQ +2
.org 0x4C78
    INC16 RP0 ; ahn8_input2.c:1127      INC16 RP0
.org 0x4C7A
    JR +4 ; ahn8_input2.c:1128      JR L_249
.org 0x4C7C
    LDI16 RP0,0x0000 ; ahn8_input2.c:1130      LDI16 RP0,0
.org 0x4C80
    OR R0,R1 ; ahn8_input2.c:1132      OR R0,R1
.org 0x4C82
    BEQ +42 ; ahn8_input2.c:1133      BEQ L_246
.org 0x4C84
    LD16 RP0,[0x8544] ; ahn8_input2.c:1135      LD16 RP0,[g_shift_0]
.org 0x4C88
    LDI16 RP1,0x0000 ; ahn8_input2.c:1136      LDI16 RP1,0x0000
.org 0x4C8C
    CMP16 RP0,RP1 ; ahn8_input2.c:1137      CMP16 RP0,RP1
.org 0x4C8E
    LDI16 RP0,0x0001 ; ahn8_input2.c:1138      LDI16 RP0,1
.org 0x4C92
    BNE +4 ; ahn8_input2.c:1139      BNE +4
.org 0x4C94
    LDI16 RP0,0x0000 ; ahn8_input2.c:1140      LDI16 RP0,0
.org 0x4C98
    LD16 RP1,[0x854A] ; ahn8_input2.c:1141      LD16 RP1,[g_caps_6]
.org 0x4C9C
    CMP16 RP0,RP1 ; ahn8_input2.c:1142      CMP16 RP0,RP1
.org 0x4C9E
    BEQ +12 ; ahn8_input2.c:1143      BEQ L_251
.org 0x4CA0
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1145      LDXI16 RP0,[RP3+2]
.org 0x4CA3
    LDI16 RP1,0x0020 ; ahn8_input2.c:1146      LDI16 RP1,0x0020
.org 0x4CA7
    SUB16 RP0,RP1 ; ahn8_input2.c:1147      SUB16 RP0,RP1
.org 0x4CA9
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:1148      STXI16 [RP3+2],RP0
.org 0x4CAC
    JR +25 ; ahn8_input2.c:1151      JR L_247
.org 0x4CAE
    LD16 RP0,[0x8544] ; ahn8_input2.c:1154      LD16 RP0,[g_shift_0]
.org 0x4CB2
    OR R0,R1 ; ahn8_input2.c:1155      OR R0,R1
.org 0x4CB4
    BEQ +17 ; ahn8_input2.c:1156      BEQ L_253
.org 0x4CB6
    LDI16 RP0,0x85D6 ; ahn8_input2.c:1158      LDI16 RP0,g_upper_146
.org 0x4CBA
    LDXI16 RP1,[RP3+0] ; ahn8_input2.c:1159      LDXI16 RP1,[RP3+0]
.org 0x4CBD
    ADD16 RP0,RP1 ; ahn8_input2.c:1160      ADD16 RP0,RP1
.org 0x4CBF
    LDX R0,[RP0] ; ahn8_input2.c:1161      LDX R0,[RP0]
.org 0x4CC1
    LDI R1,0x00 ; ahn8_input2.c:1162      LDI R1,0
.org 0x4CC4
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:1163      STXI16 [RP3+2],RP0
.org 0x4CC7
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1167      LDXI16 RP0,[RP3+2]
.org 0x4CCA
    OR R0,R1 ; ahn8_input2.c:1168      OR R0,R1
.org 0x4CCC
    BEQ +16 ; ahn8_input2.c:1169      BEQ L_257
.org 0x4CCE
    LD16 RP0,[0x8552] ; ahn8_input2.c:1171      LD16 RP0,[g_dead_14]
.org 0x4CD2
    OR R0,R1 ; ahn8_input2.c:1172      OR R0,R1
.org 0x4CD4
    LDI16 RP0,0x0000 ; ahn8_input2.c:1173      LDI16 RP0,0
.org 0x4CD8
    BEQ +2 ; ahn8_input2.c:1174      BEQ +2
.org 0x4CDA
    INC16 RP0 ; ahn8_input2.c:1175      INC16 RP0
.org 0x4CDC
    JR +4 ; ahn8_input2.c:1176      JR L_258
.org 0x4CDE
    LDI16 RP0,0x0000 ; ahn8_input2.c:1178      LDI16 RP0,0
.org 0x4CE2
    OR R0,R1 ; ahn8_input2.c:1180      OR R0,R1
.org 0x4CE4
    BNE +3 ; ahn8_input2.c:1181      BNE +3
.org 0x4CE6
    JMP 0x5083 ; ahn8_input2.c:1182      JMP L_255
.org 0x4CE9
    LD16 RP0,[0x8552] ; ahn8_input2.c:1184      LD16 RP0,[g_dead_14]
.org 0x4CED
    STXI16 [RP3+4],RP0 ; ahn8_input2.c:1185      STXI16 [RP3+4],RP0
.org 0x4CF0
    LDI16 RP0,0x0000 ; ahn8_input2.c:1186      LDI16 RP0,0x0000
.org 0x4CF4
    ST16 [0x8552],RP0 ; ahn8_input2.c:1187      ST16 [g_dead_14+0],RP0
.org 0x4CF8
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1189      LDXI16 RP0,[RP3+2]
.org 0x4CFB
    LDI16 RP1,0x0020 ; ahn8_input2.c:1190      LDI16 RP1,0x0020
.org 0x4CFF
    CMP16 RP0,RP1 ; ahn8_input2.c:1191      CMP16 RP0,RP1
.org 0x4D01
    BNE +58 ; ahn8_input2.c:1192      BNE L_260
.org 0x4D03
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1194      LDXI16 RP0,[RP3+4]
.org 0x4D06
    LDI16 RP1,0x0001 ; ahn8_input2.c:1195      LDI16 RP1,0x0001
.org 0x4D0A
    CMP16 RP0,RP1 ; ahn8_input2.c:1196      CMP16 RP0,RP1
.org 0x4D0C
    BNE +6 ; ahn8_input2.c:1197      BNE L_262
.org 0x4D0E
    LDI16 RP0,0x00B4 ; ahn8_input2.c:1199      LDI16 RP0,0x00B4
.org 0x4D12
    JR +38 ; ahn8_input2.c:1200      JR L_263
.org 0x4D14
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1202      LDXI16 RP0,[RP3+4]
.org 0x4D17
    LDI16 RP1,0x0002 ; ahn8_input2.c:1203      LDI16 RP1,0x0002
.org 0x4D1B
    CMP16 RP0,RP1 ; ahn8_input2.c:1204      CMP16 RP0,RP1
.org 0x4D1D
    BNE +6 ; ahn8_input2.c:1205      BNE L_264
.org 0x4D1F
    LDI16 RP0,0x00A8 ; ahn8_input2.c:1207      LDI16 RP0,0x00A8
.org 0x4D23
    JR +21 ; ahn8_input2.c:1208      JR L_265
.org 0x4D25
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1210      LDXI16 RP0,[RP3+4]
.org 0x4D28
    LDI16 RP1,0x0003 ; ahn8_input2.c:1211      LDI16 RP1,0x0003
.org 0x4D2C
    CMP16 RP0,RP1 ; ahn8_input2.c:1212      CMP16 RP0,RP1
.org 0x4D2E
    BNE +6 ; ahn8_input2.c:1213      BNE L_266
.org 0x4D30
    LDI16 RP0,0x005E ; ahn8_input2.c:1215      LDI16 RP0,0x005E
.org 0x4D34
    JR +4 ; ahn8_input2.c:1216      JR L_267
.org 0x4D36
    LDI16 RP0,0x0060 ; ahn8_input2.c:1218      LDI16 RP0,0x0060
.org 0x4D3A
    JMP 0x5096 ; ahn8_input2.c:1222      JMP L_3
.org 0x4D3D
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1225      LDXI16 RP0,[RP3+4]
.org 0x4D40
    LDI16 RP1,0x0001 ; ahn8_input2.c:1226      LDI16 RP1,0x0001
.org 0x4D44
    CMP16 RP0,RP1 ; ahn8_input2.c:1227      CMP16 RP0,RP1
.org 0x4D46
    BEQ +3 ; ahn8_input2.c:1228      BEQ +3
.org 0x4D48
    JMP 0x4DFF ; ahn8_input2.c:1229      JMP L_268
.org 0x4D4B
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1231      LDXI16 RP0,[RP3+2]
.org 0x4D4E
    LDI16 RP1,0x0061 ; ahn8_input2.c:1232      LDI16 RP1,0x0061
.org 0x4D52
    CMP16 RP0,RP1 ; ahn8_input2.c:1233      CMP16 RP0,RP1
.org 0x4D54
    BNE +7 ; ahn8_input2.c:1234      BNE L_271
.org 0x4D56
    LDI16 RP0,0x00E1 ; ahn8_input2.c:1236      LDI16 RP0,0x00E1
.org 0x4D5A
    JMP 0x5096 ; ahn8_input2.c:1237      JMP L_3
.org 0x4D5D
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1239      LDXI16 RP0,[RP3+2]
.org 0x4D60
    LDI16 RP1,0x0065 ; ahn8_input2.c:1240      LDI16 RP1,0x0065
.org 0x4D64
    CMP16 RP0,RP1 ; ahn8_input2.c:1241      CMP16 RP0,RP1
.org 0x4D66
    BNE +7 ; ahn8_input2.c:1242      BNE L_273
.org 0x4D68
    LDI16 RP0,0x00E9 ; ahn8_input2.c:1244      LDI16 RP0,0x00E9
.org 0x4D6C
    JMP 0x5096 ; ahn8_input2.c:1245      JMP L_3
.org 0x4D6F
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1247      LDXI16 RP0,[RP3+2]
.org 0x4D72
    LDI16 RP1,0x0069 ; ahn8_input2.c:1248      LDI16 RP1,0x0069
.org 0x4D76
    CMP16 RP0,RP1 ; ahn8_input2.c:1249      CMP16 RP0,RP1
.org 0x4D78
    BNE +7 ; ahn8_input2.c:1250      BNE L_275
.org 0x4D7A
    LDI16 RP0,0x00ED ; ahn8_input2.c:1252      LDI16 RP0,0x00ED
.org 0x4D7E
    JMP 0x5096 ; ahn8_input2.c:1253      JMP L_3
.org 0x4D81
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1255      LDXI16 RP0,[RP3+2]
.org 0x4D84
    LDI16 RP1,0x006F ; ahn8_input2.c:1256      LDI16 RP1,0x006F
.org 0x4D88
    CMP16 RP0,RP1 ; ahn8_input2.c:1257      CMP16 RP0,RP1
.org 0x4D8A
    BNE +7 ; ahn8_input2.c:1258      BNE L_277
.org 0x4D8C
    LDI16 RP0,0x00F3 ; ahn8_input2.c:1260      LDI16 RP0,0x00F3
.org 0x4D90
    JMP 0x5096 ; ahn8_input2.c:1261      JMP L_3
.org 0x4D93
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1263      LDXI16 RP0,[RP3+2]
.org 0x4D96
    LDI16 RP1,0x0075 ; ahn8_input2.c:1264      LDI16 RP1,0x0075
.org 0x4D9A
    CMP16 RP0,RP1 ; ahn8_input2.c:1265      CMP16 RP0,RP1
.org 0x4D9C
    BNE +7 ; ahn8_input2.c:1266      BNE L_279
.org 0x4D9E
    LDI16 RP0,0x00FA ; ahn8_input2.c:1268      LDI16 RP0,0x00FA
.org 0x4DA2
    JMP 0x5096 ; ahn8_input2.c:1269      JMP L_3
.org 0x4DA5
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1272      LDXI16 RP0,[RP3+2]
.org 0x4DA8
    LDI16 RP1,0x0041 ; ahn8_input2.c:1273      LDI16 RP1,0x0041
.org 0x4DAC
    CMP16 RP0,RP1 ; ahn8_input2.c:1274      CMP16 RP0,RP1
.org 0x4DAE
    BNE +7 ; ahn8_input2.c:1275      BNE L_281
.org 0x4DB0
    LDI16 RP0,0x00C1 ; ahn8_input2.c:1277      LDI16 RP0,0x00C1
.org 0x4DB4
    JMP 0x5096 ; ahn8_input2.c:1278      JMP L_3
.org 0x4DB7
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1280      LDXI16 RP0,[RP3+2]
.org 0x4DBA
    LDI16 RP1,0x0045 ; ahn8_input2.c:1281      LDI16 RP1,0x0045
.org 0x4DBE
    CMP16 RP0,RP1 ; ahn8_input2.c:1282      CMP16 RP0,RP1
.org 0x4DC0
    BNE +7 ; ahn8_input2.c:1283      BNE L_283
.org 0x4DC2
    LDI16 RP0,0x00C9 ; ahn8_input2.c:1285      LDI16 RP0,0x00C9
.org 0x4DC6
    JMP 0x5096 ; ahn8_input2.c:1286      JMP L_3
.org 0x4DC9
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1288      LDXI16 RP0,[RP3+2]
.org 0x4DCC
    LDI16 RP1,0x0049 ; ahn8_input2.c:1289      LDI16 RP1,0x0049
.org 0x4DD0
    CMP16 RP0,RP1 ; ahn8_input2.c:1290      CMP16 RP0,RP1
.org 0x4DD2
    BNE +7 ; ahn8_input2.c:1291      BNE L_285
.org 0x4DD4
    LDI16 RP0,0x00CD ; ahn8_input2.c:1293      LDI16 RP0,0x00CD
.org 0x4DD8
    JMP 0x5096 ; ahn8_input2.c:1294      JMP L_3
.org 0x4DDB
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1296      LDXI16 RP0,[RP3+2]
.org 0x4DDE
    LDI16 RP1,0x004F ; ahn8_input2.c:1297      LDI16 RP1,0x004F
.org 0x4DE2
    CMP16 RP0,RP1 ; ahn8_input2.c:1298      CMP16 RP0,RP1
.org 0x4DE4
    BNE +7 ; ahn8_input2.c:1299      BNE L_287
.org 0x4DE6
    LDI16 RP0,0x00D3 ; ahn8_input2.c:1301      LDI16 RP0,0x00D3
.org 0x4DEA
    JMP 0x5096 ; ahn8_input2.c:1302      JMP L_3
.org 0x4DED
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1304      LDXI16 RP0,[RP3+2]
.org 0x4DF0
    LDI16 RP1,0x0055 ; ahn8_input2.c:1305      LDI16 RP1,0x0055
.org 0x4DF4
    CMP16 RP0,RP1 ; ahn8_input2.c:1306      CMP16 RP0,RP1
.org 0x4DF6
    BNE +7 ; ahn8_input2.c:1307      BNE L_289
.org 0x4DF8
    LDI16 RP0,0x00DA ; ahn8_input2.c:1309      LDI16 RP0,0x00DA
.org 0x4DFC
    JMP 0x5096 ; ahn8_input2.c:1310      JMP L_3
.org 0x4DFF
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1315      LDXI16 RP0,[RP3+4]
.org 0x4E02
    LDI16 RP1,0x0002 ; ahn8_input2.c:1316      LDI16 RP1,0x0002
.org 0x4E06
    CMP16 RP0,RP1 ; ahn8_input2.c:1317      CMP16 RP0,RP1
.org 0x4E08
    BEQ +3 ; ahn8_input2.c:1318      BEQ +3
.org 0x4E0A
    JMP 0x4EC1 ; ahn8_input2.c:1319      JMP L_291
.org 0x4E0D
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1321      LDXI16 RP0,[RP3+2]
.org 0x4E10
    LDI16 RP1,0x0061 ; ahn8_input2.c:1322      LDI16 RP1,0x0061
.org 0x4E14
    CMP16 RP0,RP1 ; ahn8_input2.c:1323      CMP16 RP0,RP1
.org 0x4E16
    BNE +7 ; ahn8_input2.c:1324      BNE L_294
.org 0x4E18
    LDI16 RP0,0x00E4 ; ahn8_input2.c:1326      LDI16 RP0,0x00E4
.org 0x4E1C
    JMP 0x5096 ; ahn8_input2.c:1327      JMP L_3
.org 0x4E1F
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1329      LDXI16 RP0,[RP3+2]
.org 0x4E22
    LDI16 RP1,0x0065 ; ahn8_input2.c:1330      LDI16 RP1,0x0065
.org 0x4E26
    CMP16 RP0,RP1 ; ahn8_input2.c:1331      CMP16 RP0,RP1
.org 0x4E28
    BNE +7 ; ahn8_input2.c:1332      BNE L_296
.org 0x4E2A
    LDI16 RP0,0x00EB ; ahn8_input2.c:1334      LDI16 RP0,0x00EB
.org 0x4E2E
    JMP 0x5096 ; ahn8_input2.c:1335      JMP L_3
.org 0x4E31
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1337      LDXI16 RP0,[RP3+2]
.org 0x4E34
    LDI16 RP1,0x0069 ; ahn8_input2.c:1338      LDI16 RP1,0x0069
.org 0x4E38
    CMP16 RP0,RP1 ; ahn8_input2.c:1339      CMP16 RP0,RP1
.org 0x4E3A
    BNE +7 ; ahn8_input2.c:1340      BNE L_298
.org 0x4E3C
    LDI16 RP0,0x00EF ; ahn8_input2.c:1342      LDI16 RP0,0x00EF
.org 0x4E40
    JMP 0x5096 ; ahn8_input2.c:1343      JMP L_3
.org 0x4E43
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1345      LDXI16 RP0,[RP3+2]
.org 0x4E46
    LDI16 RP1,0x006F ; ahn8_input2.c:1346      LDI16 RP1,0x006F
.org 0x4E4A
    CMP16 RP0,RP1 ; ahn8_input2.c:1347      CMP16 RP0,RP1
.org 0x4E4C
    BNE +7 ; ahn8_input2.c:1348      BNE L_300
.org 0x4E4E
    LDI16 RP0,0x00F6 ; ahn8_input2.c:1350      LDI16 RP0,0x00F6
.org 0x4E52
    JMP 0x5096 ; ahn8_input2.c:1351      JMP L_3
.org 0x4E55
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1353      LDXI16 RP0,[RP3+2]
.org 0x4E58
    LDI16 RP1,0x0075 ; ahn8_input2.c:1354      LDI16 RP1,0x0075
.org 0x4E5C
    CMP16 RP0,RP1 ; ahn8_input2.c:1355      CMP16 RP0,RP1
.org 0x4E5E
    BNE +7 ; ahn8_input2.c:1356      BNE L_302
.org 0x4E60
    LDI16 RP0,0x00FC ; ahn8_input2.c:1358      LDI16 RP0,0x00FC
.org 0x4E64
    JMP 0x5096 ; ahn8_input2.c:1359      JMP L_3
.org 0x4E67
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1362      LDXI16 RP0,[RP3+2]
.org 0x4E6A
    LDI16 RP1,0x0041 ; ahn8_input2.c:1363      LDI16 RP1,0x0041
.org 0x4E6E
    CMP16 RP0,RP1 ; ahn8_input2.c:1364      CMP16 RP0,RP1
.org 0x4E70
    BNE +7 ; ahn8_input2.c:1365      BNE L_304
.org 0x4E72
    LDI16 RP0,0x00C4 ; ahn8_input2.c:1367      LDI16 RP0,0x00C4
.org 0x4E76
    JMP 0x5096 ; ahn8_input2.c:1368      JMP L_3
.org 0x4E79
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1370      LDXI16 RP0,[RP3+2]
.org 0x4E7C
    LDI16 RP1,0x0045 ; ahn8_input2.c:1371      LDI16 RP1,0x0045
.org 0x4E80
    CMP16 RP0,RP1 ; ahn8_input2.c:1372      CMP16 RP0,RP1
.org 0x4E82
    BNE +7 ; ahn8_input2.c:1373      BNE L_306
.org 0x4E84
    LDI16 RP0,0x00CB ; ahn8_input2.c:1375      LDI16 RP0,0x00CB
.org 0x4E88
    JMP 0x5096 ; ahn8_input2.c:1376      JMP L_3
.org 0x4E8B
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1378      LDXI16 RP0,[RP3+2]
.org 0x4E8E
    LDI16 RP1,0x0049 ; ahn8_input2.c:1379      LDI16 RP1,0x0049
.org 0x4E92
    CMP16 RP0,RP1 ; ahn8_input2.c:1380      CMP16 RP0,RP1
.org 0x4E94
    BNE +7 ; ahn8_input2.c:1381      BNE L_308
.org 0x4E96
    LDI16 RP0,0x00CF ; ahn8_input2.c:1383      LDI16 RP0,0x00CF
.org 0x4E9A
    JMP 0x5096 ; ahn8_input2.c:1384      JMP L_3
.org 0x4E9D
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1386      LDXI16 RP0,[RP3+2]
.org 0x4EA0
    LDI16 RP1,0x004F ; ahn8_input2.c:1387      LDI16 RP1,0x004F
.org 0x4EA4
    CMP16 RP0,RP1 ; ahn8_input2.c:1388      CMP16 RP0,RP1
.org 0x4EA6
    BNE +7 ; ahn8_input2.c:1389      BNE L_310
.org 0x4EA8
    LDI16 RP0,0x00D6 ; ahn8_input2.c:1391      LDI16 RP0,0x00D6
.org 0x4EAC
    JMP 0x5096 ; ahn8_input2.c:1392      JMP L_3
.org 0x4EAF
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1394      LDXI16 RP0,[RP3+2]
.org 0x4EB2
    LDI16 RP1,0x0055 ; ahn8_input2.c:1395      LDI16 RP1,0x0055
.org 0x4EB6
    CMP16 RP0,RP1 ; ahn8_input2.c:1396      CMP16 RP0,RP1
.org 0x4EB8
    BNE +7 ; ahn8_input2.c:1397      BNE L_312
.org 0x4EBA
    LDI16 RP0,0x00DC ; ahn8_input2.c:1399      LDI16 RP0,0x00DC
.org 0x4EBE
    JMP 0x5096 ; ahn8_input2.c:1400      JMP L_3
.org 0x4EC1
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1405      LDXI16 RP0,[RP3+4]
.org 0x4EC4
    LDI16 RP1,0x0004 ; ahn8_input2.c:1406      LDI16 RP1,0x0004
.org 0x4EC8
    CMP16 RP0,RP1 ; ahn8_input2.c:1407      CMP16 RP0,RP1
.org 0x4ECA
    BEQ +3 ; ahn8_input2.c:1408      BEQ +3
.org 0x4ECC
    JMP 0x4F83 ; ahn8_input2.c:1409      JMP L_314
.org 0x4ECF
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1411      LDXI16 RP0,[RP3+2]
.org 0x4ED2
    LDI16 RP1,0x0061 ; ahn8_input2.c:1412      LDI16 RP1,0x0061
.org 0x4ED6
    CMP16 RP0,RP1 ; ahn8_input2.c:1413      CMP16 RP0,RP1
.org 0x4ED8
    BNE +7 ; ahn8_input2.c:1414      BNE L_317
.org 0x4EDA
    LDI16 RP0,0x00E0 ; ahn8_input2.c:1416      LDI16 RP0,0x00E0
.org 0x4EDE
    JMP 0x5096 ; ahn8_input2.c:1417      JMP L_3
.org 0x4EE1
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1419      LDXI16 RP0,[RP3+2]
.org 0x4EE4
    LDI16 RP1,0x0065 ; ahn8_input2.c:1420      LDI16 RP1,0x0065
.org 0x4EE8
    CMP16 RP0,RP1 ; ahn8_input2.c:1421      CMP16 RP0,RP1
.org 0x4EEA
    BNE +7 ; ahn8_input2.c:1422      BNE L_319
.org 0x4EEC
    LDI16 RP0,0x00E8 ; ahn8_input2.c:1424      LDI16 RP0,0x00E8
.org 0x4EF0
    JMP 0x5096 ; ahn8_input2.c:1425      JMP L_3
.org 0x4EF3
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1427      LDXI16 RP0,[RP3+2]
.org 0x4EF6
    LDI16 RP1,0x0069 ; ahn8_input2.c:1428      LDI16 RP1,0x0069
.org 0x4EFA
    CMP16 RP0,RP1 ; ahn8_input2.c:1429      CMP16 RP0,RP1
.org 0x4EFC
    BNE +7 ; ahn8_input2.c:1430      BNE L_321
.org 0x4EFE
    LDI16 RP0,0x00EC ; ahn8_input2.c:1432      LDI16 RP0,0x00EC
.org 0x4F02
    JMP 0x5096 ; ahn8_input2.c:1433      JMP L_3
.org 0x4F05
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1435      LDXI16 RP0,[RP3+2]
.org 0x4F08
    LDI16 RP1,0x006F ; ahn8_input2.c:1436      LDI16 RP1,0x006F
.org 0x4F0C
    CMP16 RP0,RP1 ; ahn8_input2.c:1437      CMP16 RP0,RP1
.org 0x4F0E
    BNE +7 ; ahn8_input2.c:1438      BNE L_323
.org 0x4F10
    LDI16 RP0,0x00F2 ; ahn8_input2.c:1440      LDI16 RP0,0x00F2
.org 0x4F14
    JMP 0x5096 ; ahn8_input2.c:1441      JMP L_3
.org 0x4F17
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1443      LDXI16 RP0,[RP3+2]
.org 0x4F1A
    LDI16 RP1,0x0075 ; ahn8_input2.c:1444      LDI16 RP1,0x0075
.org 0x4F1E
    CMP16 RP0,RP1 ; ahn8_input2.c:1445      CMP16 RP0,RP1
.org 0x4F20
    BNE +7 ; ahn8_input2.c:1446      BNE L_325
.org 0x4F22
    LDI16 RP0,0x00F9 ; ahn8_input2.c:1448      LDI16 RP0,0x00F9
.org 0x4F26
    JMP 0x5096 ; ahn8_input2.c:1449      JMP L_3
.org 0x4F29
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1452      LDXI16 RP0,[RP3+2]
.org 0x4F2C
    LDI16 RP1,0x0041 ; ahn8_input2.c:1453      LDI16 RP1,0x0041
.org 0x4F30
    CMP16 RP0,RP1 ; ahn8_input2.c:1454      CMP16 RP0,RP1
.org 0x4F32
    BNE +7 ; ahn8_input2.c:1455      BNE L_327
.org 0x4F34
    LDI16 RP0,0x00C0 ; ahn8_input2.c:1457      LDI16 RP0,0x00C0
.org 0x4F38
    JMP 0x5096 ; ahn8_input2.c:1458      JMP L_3
.org 0x4F3B
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1460      LDXI16 RP0,[RP3+2]
.org 0x4F3E
    LDI16 RP1,0x0045 ; ahn8_input2.c:1461      LDI16 RP1,0x0045
.org 0x4F42
    CMP16 RP0,RP1 ; ahn8_input2.c:1462      CMP16 RP0,RP1
.org 0x4F44
    BNE +7 ; ahn8_input2.c:1463      BNE L_329
.org 0x4F46
    LDI16 RP0,0x00C8 ; ahn8_input2.c:1465      LDI16 RP0,0x00C8
.org 0x4F4A
    JMP 0x5096 ; ahn8_input2.c:1466      JMP L_3
.org 0x4F4D
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1468      LDXI16 RP0,[RP3+2]
.org 0x4F50
    LDI16 RP1,0x0049 ; ahn8_input2.c:1469      LDI16 RP1,0x0049
.org 0x4F54
    CMP16 RP0,RP1 ; ahn8_input2.c:1470      CMP16 RP0,RP1
.org 0x4F56
    BNE +7 ; ahn8_input2.c:1471      BNE L_331
.org 0x4F58
    LDI16 RP0,0x00CC ; ahn8_input2.c:1473      LDI16 RP0,0x00CC
.org 0x4F5C
    JMP 0x5096 ; ahn8_input2.c:1474      JMP L_3
.org 0x4F5F
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1476      LDXI16 RP0,[RP3+2]
.org 0x4F62
    LDI16 RP1,0x004F ; ahn8_input2.c:1477      LDI16 RP1,0x004F
.org 0x4F66
    CMP16 RP0,RP1 ; ahn8_input2.c:1478      CMP16 RP0,RP1
.org 0x4F68
    BNE +7 ; ahn8_input2.c:1479      BNE L_333
.org 0x4F6A
    LDI16 RP0,0x00D2 ; ahn8_input2.c:1481      LDI16 RP0,0x00D2
.org 0x4F6E
    JMP 0x5096 ; ahn8_input2.c:1482      JMP L_3
.org 0x4F71
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1484      LDXI16 RP0,[RP3+2]
.org 0x4F74
    LDI16 RP1,0x0055 ; ahn8_input2.c:1485      LDI16 RP1,0x0055
.org 0x4F78
    CMP16 RP0,RP1 ; ahn8_input2.c:1486      CMP16 RP0,RP1
.org 0x4F7A
    BNE +7 ; ahn8_input2.c:1487      BNE L_335
.org 0x4F7C
    LDI16 RP0,0x00D9 ; ahn8_input2.c:1489      LDI16 RP0,0x00D9
.org 0x4F80
    JMP 0x5096 ; ahn8_input2.c:1490      JMP L_3
.org 0x4F83
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1495      LDXI16 RP0,[RP3+4]
.org 0x4F86
    LDI16 RP1,0x0003 ; ahn8_input2.c:1496      LDI16 RP1,0x0003
.org 0x4F8A
    CMP16 RP0,RP1 ; ahn8_input2.c:1497      CMP16 RP0,RP1
.org 0x4F8C
    BEQ +3 ; ahn8_input2.c:1498      BEQ +3
.org 0x4F8E
    JMP 0x5043 ; ahn8_input2.c:1499      JMP L_337
.org 0x4F91
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1501      LDXI16 RP0,[RP3+2]
.org 0x4F94
    LDI16 RP1,0x0061 ; ahn8_input2.c:1502      LDI16 RP1,0x0061
.org 0x4F98
    CMP16 RP0,RP1 ; ahn8_input2.c:1503      CMP16 RP0,RP1
.org 0x4F9A
    BNE +7 ; ahn8_input2.c:1504      BNE L_340
.org 0x4F9C
    LDI16 RP0,0x00E2 ; ahn8_input2.c:1506      LDI16 RP0,0x00E2
.org 0x4FA0
    JMP 0x5096 ; ahn8_input2.c:1507      JMP L_3
.org 0x4FA3
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1509      LDXI16 RP0,[RP3+2]
.org 0x4FA6
    LDI16 RP1,0x0065 ; ahn8_input2.c:1510      LDI16 RP1,0x0065
.org 0x4FAA
    CMP16 RP0,RP1 ; ahn8_input2.c:1511      CMP16 RP0,RP1
.org 0x4FAC
    BNE +7 ; ahn8_input2.c:1512      BNE L_342
.org 0x4FAE
    LDI16 RP0,0x00EA ; ahn8_input2.c:1514      LDI16 RP0,0x00EA
.org 0x4FB2
    JMP 0x5096 ; ahn8_input2.c:1515      JMP L_3
.org 0x4FB5
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1517      LDXI16 RP0,[RP3+2]
.org 0x4FB8
    LDI16 RP1,0x0069 ; ahn8_input2.c:1518      LDI16 RP1,0x0069
.org 0x4FBC
    CMP16 RP0,RP1 ; ahn8_input2.c:1519      CMP16 RP0,RP1
.org 0x4FBE
    BNE +7 ; ahn8_input2.c:1520      BNE L_344
.org 0x4FC0
    LDI16 RP0,0x00EE ; ahn8_input2.c:1522      LDI16 RP0,0x00EE
.org 0x4FC4
    JMP 0x5096 ; ahn8_input2.c:1523      JMP L_3
.org 0x4FC7
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1525      LDXI16 RP0,[RP3+2]
.org 0x4FCA
    LDI16 RP1,0x006F ; ahn8_input2.c:1526      LDI16 RP1,0x006F
.org 0x4FCE
    CMP16 RP0,RP1 ; ahn8_input2.c:1527      CMP16 RP0,RP1
.org 0x4FD0
    BNE +7 ; ahn8_input2.c:1528      BNE L_346
.org 0x4FD2
    LDI16 RP0,0x00F4 ; ahn8_input2.c:1530      LDI16 RP0,0x00F4
.org 0x4FD6
    JMP 0x5096 ; ahn8_input2.c:1531      JMP L_3
.org 0x4FD9
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1533      LDXI16 RP0,[RP3+2]
.org 0x4FDC
    LDI16 RP1,0x0075 ; ahn8_input2.c:1534      LDI16 RP1,0x0075
.org 0x4FE0
    CMP16 RP0,RP1 ; ahn8_input2.c:1535      CMP16 RP0,RP1
.org 0x4FE2
    BNE +7 ; ahn8_input2.c:1536      BNE L_348
.org 0x4FE4
    LDI16 RP0,0x00FB ; ahn8_input2.c:1538      LDI16 RP0,0x00FB
.org 0x4FE8
    JMP 0x5096 ; ahn8_input2.c:1539      JMP L_3
.org 0x4FEB
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1542      LDXI16 RP0,[RP3+2]
.org 0x4FEE
    LDI16 RP1,0x0041 ; ahn8_input2.c:1543      LDI16 RP1,0x0041
.org 0x4FF2
    CMP16 RP0,RP1 ; ahn8_input2.c:1544      CMP16 RP0,RP1
.org 0x4FF4
    BNE +7 ; ahn8_input2.c:1545      BNE L_350
.org 0x4FF6
    LDI16 RP0,0x00C2 ; ahn8_input2.c:1547      LDI16 RP0,0x00C2
.org 0x4FFA
    JMP 0x5096 ; ahn8_input2.c:1548      JMP L_3
.org 0x4FFD
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1550      LDXI16 RP0,[RP3+2]
.org 0x5000
    LDI16 RP1,0x0045 ; ahn8_input2.c:1551      LDI16 RP1,0x0045
.org 0x5004
    CMP16 RP0,RP1 ; ahn8_input2.c:1552      CMP16 RP0,RP1
.org 0x5006
    BNE +7 ; ahn8_input2.c:1553      BNE L_352
.org 0x5008
    LDI16 RP0,0x00CA ; ahn8_input2.c:1555      LDI16 RP0,0x00CA
.org 0x500C
    JMP 0x5096 ; ahn8_input2.c:1556      JMP L_3
.org 0x500F
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1558      LDXI16 RP0,[RP3+2]
.org 0x5012
    LDI16 RP1,0x0049 ; ahn8_input2.c:1559      LDI16 RP1,0x0049
.org 0x5016
    CMP16 RP0,RP1 ; ahn8_input2.c:1560      CMP16 RP0,RP1
.org 0x5018
    BNE +7 ; ahn8_input2.c:1561      BNE L_354
.org 0x501A
    LDI16 RP0,0x00CE ; ahn8_input2.c:1563      LDI16 RP0,0x00CE
.org 0x501E
    JMP 0x5096 ; ahn8_input2.c:1564      JMP L_3
.org 0x5021
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1566      LDXI16 RP0,[RP3+2]
.org 0x5024
    LDI16 RP1,0x004F ; ahn8_input2.c:1567      LDI16 RP1,0x004F
.org 0x5028
    CMP16 RP0,RP1 ; ahn8_input2.c:1568      CMP16 RP0,RP1
.org 0x502A
    BNE +6 ; ahn8_input2.c:1569      BNE L_356
.org 0x502C
    LDI16 RP0,0x00D4 ; ahn8_input2.c:1571      LDI16 RP0,0x00D4
.org 0x5030
    JR +100 ; ahn8_input2.c:1572      JR L_3
.org 0x5032
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1574      LDXI16 RP0,[RP3+2]
.org 0x5035
    LDI16 RP1,0x0055 ; ahn8_input2.c:1575      LDI16 RP1,0x0055
.org 0x5039
    CMP16 RP0,RP1 ; ahn8_input2.c:1576      CMP16 RP0,RP1
.org 0x503B
    BNE +6 ; ahn8_input2.c:1577      BNE L_358
.org 0x503D
    LDI16 RP0,0x00DB ; ahn8_input2.c:1579      LDI16 RP0,0x00DB
.org 0x5041
    JR +83 ; ahn8_input2.c:1580      JR L_3
.org 0x5043
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1585      LDXI16 RP0,[RP3+2]
.org 0x5046
    ST16 [0x8554],RP0 ; ahn8_input2.c:1586      ST16 [g_queued_16+0],RP0
.org 0x504A
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1587      LDXI16 RP0,[RP3+4]
.org 0x504D
    LDI16 RP1,0x0001 ; ahn8_input2.c:1588      LDI16 RP1,0x0001
.org 0x5051
    CMP16 RP0,RP1 ; ahn8_input2.c:1589      CMP16 RP0,RP1
.org 0x5053
    BNE +6 ; ahn8_input2.c:1590      BNE L_360
.org 0x5055
    LDI16 RP0,0x00B4 ; ahn8_input2.c:1592      LDI16 RP0,0x00B4
.org 0x5059
    JR +38 ; ahn8_input2.c:1593      JR L_361
.org 0x505B
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1595      LDXI16 RP0,[RP3+4]
.org 0x505E
    LDI16 RP1,0x0002 ; ahn8_input2.c:1596      LDI16 RP1,0x0002
.org 0x5062
    CMP16 RP0,RP1 ; ahn8_input2.c:1597      CMP16 RP0,RP1
.org 0x5064
    BNE +6 ; ahn8_input2.c:1598      BNE L_362
.org 0x5066
    LDI16 RP0,0x00A8 ; ahn8_input2.c:1600      LDI16 RP0,0x00A8
.org 0x506A
    JR +21 ; ahn8_input2.c:1601      JR L_363
.org 0x506C
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1603      LDXI16 RP0,[RP3+4]
.org 0x506F
    LDI16 RP1,0x0003 ; ahn8_input2.c:1604      LDI16 RP1,0x0003
.org 0x5073
    CMP16 RP0,RP1 ; ahn8_input2.c:1605      CMP16 RP0,RP1
.org 0x5075
    BNE +6 ; ahn8_input2.c:1606      BNE L_364
.org 0x5077
    LDI16 RP0,0x005E ; ahn8_input2.c:1608      LDI16 RP0,0x005E
.org 0x507B
    JR +4 ; ahn8_input2.c:1609      JR L_365
.org 0x507D
    LDI16 RP0,0x0060 ; ahn8_input2.c:1611      LDI16 RP0,0x0060
.org 0x5081
    JR +19 ; ahn8_input2.c:1615      JR L_3
.org 0x5083
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1619      LDXI16 RP0,[RP3+2]
.org 0x5086
    OR R0,R1 ; ahn8_input2.c:1620      OR R0,R1
.org 0x5088
    BEQ +5 ; ahn8_input2.c:1621      BEQ L_366
.org 0x508A
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1623      LDXI16 RP0,[RP3+2]
.org 0x508D
    JR +7 ; ahn8_input2.c:1624      JR L_3
.org 0x508F
    JMP 0x43FB ; ahn8_input2.c:1629      JMP L_13
.org 0x5092
    LDI16 RP0,0x0000 ; ahn8_input2.c:1633      LDI16 RP0,0
.org 0x5096
    LDI16 RP1,0x000A ; ahn8_input2.c:1635      LDI16 RP1,10
.org 0x509A
    ADD16 RP3,RP1 ; ahn8_input2.c:1636      ADD16 RP3,RP1
.org 0x509C
    RET ; ahn8_input2.c:1637      RET
.org 0x509D
    HALT ; ahn8_input2.c:1639      HALT
.org 0x509E
    JR -3 ; ahn8_input2.c:1640      JR __frame_fault
.org 0x50A0
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x60,0x00
.org 0x50B0
    .byte 0x00,0x00,0x00,0x00,0x00,0x71,0x31,0x00,0x00,0x00,0x7A,0x73,0x61,0x77,0x32,0x00
.org 0x50C0
    .byte 0x00,0x63,0x78,0x64,0x65,0x34,0x33,0x00,0x00,0x20,0x76,0x66,0x74,0x72,0x35,0x00
.org 0x50D0
    .byte 0x00,0x6E,0x62,0x68,0x67,0x79,0x36,0x00,0x00,0x00,0x6D,0x6A,0x75,0x37,0x38,0x00
.org 0x50E0
    .byte 0x00,0x2C,0x6B,0x69,0x6F,0x30,0x39,0x00,0x00,0x2E,0x2F,0x6C,0x3B,0x70,0x2D,0x00
.org 0x50F0
    .byte 0x00,0x00,0x27,0x00,0x5B,0x3D,0x00,0x00,0x00,0x00,0x00,0x5D,0x00,0x5C,0x00,0x00
.org 0x5100
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x5110
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x5120
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x7E,0x00
.org 0x5130
    .byte 0x00,0x00,0x00,0x00,0x00,0x51,0x21,0x00,0x00,0x00,0x5A,0x53,0x41,0x57,0x40,0x00
.org 0x5140
    .byte 0x00,0x43,0x58,0x44,0x45,0x24,0x23,0x00,0x00,0x20,0x56,0x46,0x54,0x52,0x25,0x00
.org 0x5150
    .byte 0x00,0x4E,0x42,0x48,0x47,0x59,0x5E,0x00,0x00,0x00,0x4D,0x4A,0x55,0x26,0x2A,0x00
.org 0x5160
    .byte 0x00,0x3C,0x4B,0x49,0x4F,0x29,0x28,0x00,0x00,0x3E,0x3F,0x4C,0x3A,0x50,0x5F,0x00
.org 0x5170
    .byte 0x00,0x00,0x22,0x00,0x7B,0x2B,0x00,0x00,0x00,0x00,0x00,0x7D,0x00,0x7C,0x00,0x00
.org 0x5180
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x5190
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
