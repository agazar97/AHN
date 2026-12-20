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
    LDI16 RP2,0x055A ; LDI16 RP2,1370
.org 0x1055
    STX [RP0],R2 ; STX [RP0],R2
.org 0x1057
    INC16 RP0 ; INC16 RP0
.org 0x1059
    DEC16 RP2 ; DEC16 RP2
.org 0x105B
    BNE -8 ; BNE __clear
.org 0x105D
    CALL 0x106F ; CALL 4207
.org 0x1060
    CALL 0x1B9C ; CALL 7068
.org 0x1063
    CALL 0x25E2 ; CALL 9698
.org 0x1066
    CALL 0x421B ; CALL 16923
.org 0x1069
    CALL 0x170C ; CALL 5900
.org 0x106C
    HALT ; HALT
.org 0x106D
    JR -3 ; JR __stop
.org 0x106F
    RET ; application-menu.c:29      RET
.org 0x1070
    LDI16 RP1,0x000F ; application-menu.c:33      LDI16 RP1,15
.org 0x1074
    SUB16 RP3,RP1 ; application-menu.c:34      SUB16 RP3,RP1
.org 0x1076
    LDI16 RP1,0xA000 ; application-menu.c:35      LDI16 RP1,0xA000
.org 0x107A
    CMP16 RP3,RP1 ; application-menu.c:36      CMP16 RP3,RP1
.org 0x107C
    BHS +3 ; application-menu.c:37      BHS +3
.org 0x107E
    JMP 0x1A63 ; application-menu.c:38      JMP __frame_fault
.org 0x1081
    LDS16 RP0,[SP+6] ; application-menu.c:39      LDS16 RP0,[SP+6]
.org 0x1084
    STXI16 [RP3+0],RP0 ; application-menu.c:40      STXI16 [RP3+0],RP0
.org 0x1087
    LDS16 RP0,[SP+4] ; application-menu.c:41      LDS16 RP0,[SP+4]
.org 0x108A
    STXI16 [RP3+2],RP0 ; application-menu.c:42      STXI16 [RP3+2],RP0
.org 0x108D
    LDS16 RP0,[SP+2] ; application-menu.c:43      LDS16 RP0,[SP+2]
.org 0x1090
    STXI16 [RP3+4],RP0 ; application-menu.c:44      STXI16 [RP3+4],RP0
.org 0x1093
    LDI16 RP0,0x0000 ; application-menu.c:50      LDI16 RP0,0x0000
.org 0x1097
    STXI16 [RP3+11],RP0 ; application-menu.c:51      STXI16 [RP3+11],RP0
.org 0x109A
    LDXI16 RP0,[RP3+11] ; application-menu.c:53      LDXI16 RP0,[RP3+11]
.org 0x109D
    LDI16 RP1,0x0004 ; application-menu.c:54      LDI16 RP1,0x0004
.org 0x10A1
    CMP16 RP0,RP1 ; application-menu.c:55      CMP16 RP0,RP1
.org 0x10A3
    BLO +3 ; application-menu.c:56      BLO +3
.org 0x10A5
    JMP 0x1127 ; application-menu.c:57      JMP L_10
.org 0x10A8
    LDXI16 RP0,[RP3+4] ; application-menu.c:58      LDXI16 RP0,[RP3+4]
.org 0x10AB
    LDI16 RP1,0x000C ; application-menu.c:59      LDI16 RP1,0x000C
.org 0x10AF
    ANDI R2,0x0F ; application-menu.c:60      ANDI R2,15
.org 0x10B2
    BEQ +8 ; application-menu.c:61      BEQ L_13
.org 0x10B4
    SHR R1 ; application-menu.c:63      SHR R1
.org 0x10B6
    RCR R0 ; application-menu.c:64      RCR R0
.org 0x10B8
    DEC R2 ; application-menu.c:65      DEC R2
.org 0x10BA
    BNE -8 ; application-menu.c:66      BNE L_12
.org 0x10BC
    LDI16 RP1,0x000F ; application-menu.c:68      LDI16 RP1,0x000F
.org 0x10C0
    AND R0,R2 ; application-menu.c:69      AND R0,R2
.org 0x10C2
    AND R1,R3 ; application-menu.c:70      AND R1,R3
.org 0x10C4
    STXI16 [RP3+13],RP0 ; application-menu.c:71      STXI16 [RP3+13],RP0
.org 0x10C7
    LDI16 RP0,0x0006 ; application-menu.c:72      LDI16 RP0,6
.org 0x10CB
    ADD16 RP0,RP3 ; application-menu.c:73      ADD16 RP0,RP3
.org 0x10CD
    LDXI16 RP1,[RP3+11] ; application-menu.c:74      LDXI16 RP1,[RP3+11]
.org 0x10D0
    ADD16 RP0,RP1 ; application-menu.c:75      ADD16 RP0,RP1
.org 0x10D2
    PUSH16 RP0 ; application-menu.c:76      PUSH16 RP0
.org 0x10D4
    LDXI16 RP0,[RP3+13] ; application-menu.c:77      LDXI16 RP0,[RP3+13]
.org 0x10D7
    LDI16 RP1,0x000A ; application-menu.c:78      LDI16 RP1,0x000A
.org 0x10DB
    CMP16 RP0,RP1 ; application-menu.c:79      CMP16 RP0,RP1
.org 0x10DD
    BLO +3 ; application-menu.c:80      BLO +3
.org 0x10DF
    JMP 0x10EE ; application-menu.c:81      JMP L_14
.org 0x10E2
    LDI16 RP0,0x0030 ; application-menu.c:82      LDI16 RP0,0x0030
.org 0x10E6
    LDXI16 RP1,[RP3+13] ; application-menu.c:83      LDXI16 RP1,[RP3+13]
.org 0x10E9
    ADD16 RP0,RP1 ; application-menu.c:84      ADD16 RP0,RP1
.org 0x10EB
    JMP 0x10F7 ; application-menu.c:85      JMP L_15
.org 0x10EE
    LDI16 RP0,0x0037 ; application-menu.c:87      LDI16 RP0,0x0037
.org 0x10F2
    LDXI16 RP1,[RP3+13] ; application-menu.c:88      LDXI16 RP1,[RP3+13]
.org 0x10F5
    ADD16 RP0,RP1 ; application-menu.c:89      ADD16 RP0,RP1
.org 0x10F7
    LDI R1,0x00 ; application-menu.c:91      LDI R1,0
.org 0x10FA
    LDI R1,0x00 ; application-menu.c:92      LDI R1,0
.org 0x10FD
    POP16 RP1 ; application-menu.c:93      POP16 RP1
.org 0x10FF
    STX [RP1],R0 ; application-menu.c:94      STX [RP1],R0
.org 0x1101
    LDXI16 RP0,[RP3+4] ; application-menu.c:95      LDXI16 RP0,[RP3+4]
.org 0x1104
    LDI16 RP1,0x0004 ; application-menu.c:96      LDI16 RP1,0x0004
.org 0x1108
    ANDI R2,0x0F ; application-menu.c:97      ANDI R2,15
.org 0x110B
    BEQ +8 ; application-menu.c:98      BEQ L_17
.org 0x110D
    SHL R0 ; application-menu.c:100      SHL R0
.org 0x110F
    RCL R1 ; application-menu.c:101      RCL R1
.org 0x1111
    DEC R2 ; application-menu.c:102      DEC R2
.org 0x1113
    BNE -8 ; application-menu.c:103      BNE L_16
.org 0x1115
    STXI16 [RP3+4],RP0 ; application-menu.c:105      STXI16 [RP3+4],RP0
.org 0x1118
    LDXI16 RP0,[RP3+11] ; application-menu.c:108      LDXI16 RP0,[RP3+11]
.org 0x111B
    MOV16 RP2,RP0 ; application-menu.c:109      MOV16 RP2,RP0
.org 0x111D
    INC16 RP0 ; application-menu.c:110      INC16 RP0
.org 0x111F
    STXI16 [RP3+11],RP0 ; application-menu.c:111      STXI16 [RP3+11],RP0
.org 0x1122
    MOV16 RP0,RP2 ; application-menu.c:112      MOV16 RP0,RP2
.org 0x1124
    JMP 0x109A ; application-menu.c:113      JMP L_8
.org 0x1127
    LDI16 RP0,0x0006 ; application-menu.c:117      LDI16 RP0,6
.org 0x112B
    ADD16 RP0,RP3 ; application-menu.c:118      ADD16 RP0,RP3
.org 0x112D
    LDI16 RP1,0x0004 ; application-menu.c:119      LDI16 RP1,0x0004
.org 0x1131
    ADD16 RP0,RP1 ; application-menu.c:120      ADD16 RP0,RP1
.org 0x1133
    PUSH16 RP0 ; application-menu.c:121      PUSH16 RP0
.org 0x1135
    LDI16 RP0,0x0000 ; application-menu.c:122      LDI16 RP0,0x0000
.org 0x1139
    LDI R1,0x00 ; application-menu.c:123      LDI R1,0
.org 0x113C
    POP16 RP1 ; application-menu.c:124      POP16 RP1
.org 0x113E
    STX [RP1],R0 ; application-menu.c:125      STX [RP1],R0
.org 0x1140
    LDXI16 RP0,[RP3+0] ; application-menu.c:126      LDXI16 RP0,[RP3+0]
.org 0x1143
    PUSH16 RP0 ; application-menu.c:127      PUSH16 RP0
.org 0x1145
    LDXI16 RP0,[RP3+2] ; application-menu.c:128      LDXI16 RP0,[RP3+2]
.org 0x1148
    PUSH16 RP0 ; application-menu.c:129      PUSH16 RP0
.org 0x114A
    LDI16 RP0,0x0002 ; application-menu.c:130      LDI16 RP0,0x0002
.org 0x114E
    PUSH16 RP0 ; application-menu.c:131      PUSH16 RP0
.org 0x1150
    LDI16 RP0,0x0006 ; application-menu.c:132      LDI16 RP0,6
.org 0x1154
    ADD16 RP0,RP3 ; application-menu.c:133      ADD16 RP0,RP3
.org 0x1156
    PUSH16 RP0 ; application-menu.c:134      PUSH16 RP0
.org 0x1158
    CALL 0x0F94 ; application-menu.c:135      CALL c_61686E385F746578745F7772697465
.org 0x115B
    ADJSP +8 ; application-menu.c:136      ADJSP +8
.org 0x115D
    LDI16 RP0,0x0000 ; application-menu.c:138      LDI16 RP0,0
.org 0x1161
    LDI16 RP1,0x000F ; application-menu.c:140      LDI16 RP1,15
.org 0x1165
    ADD16 RP3,RP1 ; application-menu.c:141      ADD16 RP3,RP1
.org 0x1167
    RET ; application-menu.c:142      RET
.org 0x1168
    LDI16 RP1,0x0008 ; application-menu.c:146      LDI16 RP1,8
.org 0x116C
    SUB16 RP3,RP1 ; application-menu.c:147      SUB16 RP3,RP1
.org 0x116E
    LDI16 RP1,0xA000 ; application-menu.c:148      LDI16 RP1,0xA000
.org 0x1172
    CMP16 RP3,RP1 ; application-menu.c:149      CMP16 RP3,RP1
.org 0x1174
    BHS +3 ; application-menu.c:150      BHS +3
.org 0x1176
    JMP 0x1A63 ; application-menu.c:151      JMP __frame_fault
.org 0x1179
    LDS16 RP0,[SP+2] ; application-menu.c:152      LDS16 RP0,[SP+2]
.org 0x117C
    STXI16 [RP3+0],RP0 ; application-menu.c:153      STXI16 [RP3+0],RP0
.org 0x117F
    LDI16 RP0,0x0000 ; application-menu.c:156      LDI16 RP0,0x0000
.org 0x1183
    STXI16 [RP3+2],RP0 ; application-menu.c:157      STXI16 [RP3+2],RP0
.org 0x1186
    LDXI16 RP0,[RP3+2] ; application-menu.c:161      LDXI16 RP0,[RP3+2]
.org 0x1189
    LDI16 RP1,0x000C ; application-menu.c:162      LDI16 RP1,0x000C
.org 0x118D
    CMP16 RP0,RP1 ; application-menu.c:163      CMP16 RP0,RP1
.org 0x118F
    BLO +3 ; application-menu.c:164      BLO +3
.org 0x1191
    JMP 0x11AE ; application-menu.c:165      JMP L_26
.org 0x1194
    LDXI16 RP0,[RP3+0] ; application-menu.c:166      LDXI16 RP0,[RP3+0]
.org 0x1197
    LDXI16 RP1,[RP3+2] ; application-menu.c:167      LDXI16 RP1,[RP3+2]
.org 0x119A
    ADD16 RP0,RP1 ; application-menu.c:168      ADD16 RP0,RP1
.org 0x119C
    LDX R0,[RP0] ; application-menu.c:169      LDX R0,[RP0]
.org 0x119E
    LDI R1,0x00 ; application-menu.c:170      LDI R1,0
.org 0x11A1
    OR R0,R1 ; application-menu.c:171      OR R0,R1
.org 0x11A3
    LDI16 RP0,0x0000 ; application-menu.c:172      LDI16 RP0,0
.org 0x11A7
    BEQ +2 ; application-menu.c:173      BEQ +2
.org 0x11A9
    INC16 RP0 ; application-menu.c:174      INC16 RP0
.org 0x11AB
    JMP 0x11B2 ; application-menu.c:175      JMP L_27
.org 0x11AE
    LDI16 RP0,0x0000 ; application-menu.c:177      LDI16 RP0,0
.org 0x11B2
    OR R0,R1 ; application-menu.c:179      OR R0,R1
.org 0x11B4
    BNE +3 ; application-menu.c:180      BNE +3
.org 0x11B6
    JMP 0x11C8 ; application-menu.c:181      JMP L_25
.org 0x11B9
    LDXI16 RP0,[RP3+2] ; application-menu.c:182      LDXI16 RP0,[RP3+2]
.org 0x11BC
    MOV16 RP2,RP0 ; application-menu.c:183      MOV16 RP2,RP0
.org 0x11BE
    INC16 RP0 ; application-menu.c:184      INC16 RP0
.org 0x11C0
    STXI16 [RP3+2],RP0 ; application-menu.c:185      STXI16 [RP3+2],RP0
.org 0x11C3
    MOV16 RP0,RP2 ; application-menu.c:186      MOV16 RP0,RP2
.org 0x11C5
    JMP 0x1186 ; application-menu.c:188      JMP L_23
.org 0x11C8
    LDXI16 RP0,[RP3+2] ; application-menu.c:192      LDXI16 RP0,[RP3+2]
.org 0x11CB
    LDI16 RP1,0x0004 ; application-menu.c:193      LDI16 RP1,0x0004
.org 0x11CF
    CMP16 RP0,RP1 ; application-menu.c:194      CMP16 RP0,RP1
.org 0x11D1
    BHS +3 ; application-menu.c:195      BHS +3
.org 0x11D3
    JMP 0x120C ; application-menu.c:196      JMP L_34
.org 0x11D6
    LDXI16 RP0,[RP3+0] ; application-menu.c:197      LDXI16 RP0,[RP3+0]
.org 0x11D9
    PUSH16 RP0 ; application-menu.c:198      PUSH16 RP0
.org 0x11DB
    LDXI16 RP0,[RP3+2] ; application-menu.c:199      LDXI16 RP0,[RP3+2]
.org 0x11DE
    LDI16 RP1,0x0004 ; application-menu.c:200      LDI16 RP1,0x0004
.org 0x11E2
    SUB16 RP0,RP1 ; application-menu.c:201      SUB16 RP0,RP1
.org 0x11E4
    MOV16 RP1,RP0 ; application-menu.c:202      MOV16 RP1,RP0
.org 0x11E6
    POP16 RP0 ; application-menu.c:203      POP16 RP0
.org 0x11E8
    ADD16 RP0,RP1 ; application-menu.c:204      ADD16 RP0,RP1
.org 0x11EA
    LDX R0,[RP0] ; application-menu.c:205      LDX R0,[RP0]
.org 0x11EC
    LDI R1,0x00 ; application-menu.c:206      LDI R1,0
.org 0x11EF
    LDI16 RP1,0x002E ; application-menu.c:207      LDI16 RP1,0x002E
.org 0x11F3
    CMP16 RP0,RP1 ; application-menu.c:208      CMP16 RP0,RP1
.org 0x11F5
    LDI16 RP0,0x0001 ; application-menu.c:209      LDI16 RP0,1
.org 0x11F9
    BEQ +4 ; application-menu.c:210      BEQ +4
.org 0x11FB
    LDI16 RP0,0x0000 ; application-menu.c:211      LDI16 RP0,0
.org 0x11FF
    OR R0,R1 ; application-menu.c:212      OR R0,R1
.org 0x1201
    LDI16 RP0,0x0000 ; application-menu.c:213      LDI16 RP0,0
.org 0x1205
    BEQ +2 ; application-menu.c:214      BEQ +2
.org 0x1207
    INC16 RP0 ; application-menu.c:215      INC16 RP0
.org 0x1209
    JMP 0x1210 ; application-menu.c:216      JMP L_35
.org 0x120C
    LDI16 RP0,0x0000 ; application-menu.c:218      LDI16 RP0,0
.org 0x1210
    OR R0,R1 ; application-menu.c:220      OR R0,R1
.org 0x1212
    BNE +3 ; application-menu.c:221      BNE +3
.org 0x1214
    JMP 0x124D ; application-menu.c:222      JMP L_32
.org 0x1217
    LDXI16 RP0,[RP3+0] ; application-menu.c:223      LDXI16 RP0,[RP3+0]
.org 0x121A
    PUSH16 RP0 ; application-menu.c:224      PUSH16 RP0
.org 0x121C
    LDXI16 RP0,[RP3+2] ; application-menu.c:225      LDXI16 RP0,[RP3+2]
.org 0x121F
    LDI16 RP1,0x0003 ; application-menu.c:226      LDI16 RP1,0x0003
.org 0x1223
    SUB16 RP0,RP1 ; application-menu.c:227      SUB16 RP0,RP1
.org 0x1225
    MOV16 RP1,RP0 ; application-menu.c:228      MOV16 RP1,RP0
.org 0x1227
    POP16 RP0 ; application-menu.c:229      POP16 RP0
.org 0x1229
    ADD16 RP0,RP1 ; application-menu.c:230      ADD16 RP0,RP1
.org 0x122B
    LDX R0,[RP0] ; application-menu.c:231      LDX R0,[RP0]
.org 0x122D
    LDI R1,0x00 ; application-menu.c:232      LDI R1,0
.org 0x1230
    LDI16 RP1,0x0041 ; application-menu.c:233      LDI16 RP1,0x0041
.org 0x1234
    CMP16 RP0,RP1 ; application-menu.c:234      CMP16 RP0,RP1
.org 0x1236
    LDI16 RP0,0x0001 ; application-menu.c:235      LDI16 RP0,1
.org 0x123A
    BEQ +4 ; application-menu.c:236      BEQ +4
.org 0x123C
    LDI16 RP0,0x0000 ; application-menu.c:237      LDI16 RP0,0
.org 0x1240
    OR R0,R1 ; application-menu.c:238      OR R0,R1
.org 0x1242
    LDI16 RP0,0x0000 ; application-menu.c:239      LDI16 RP0,0
.org 0x1246
    BEQ +2 ; application-menu.c:240      BEQ +2
.org 0x1248
    INC16 RP0 ; application-menu.c:241      INC16 RP0
.org 0x124A
    JMP 0x1251 ; application-menu.c:242      JMP L_33
.org 0x124D
    LDI16 RP0,0x0000 ; application-menu.c:244      LDI16 RP0,0
.org 0x1251
    OR R0,R1 ; application-menu.c:246      OR R0,R1
.org 0x1253
    BNE +3 ; application-menu.c:247      BNE +3
.org 0x1255
    JMP 0x128C ; application-menu.c:248      JMP L_30
.org 0x1258
    LDXI16 RP0,[RP3+0] ; application-menu.c:249      LDXI16 RP0,[RP3+0]
.org 0x125B
    PUSH16 RP0 ; application-menu.c:250      PUSH16 RP0
.org 0x125D
    LDXI16 RP0,[RP3+2] ; application-menu.c:251      LDXI16 RP0,[RP3+2]
.org 0x1260
    DEC16 RP0 ; application-menu.c:252      DEC16 RP0
.org 0x1262
    DEC16 RP0 ; application-menu.c:253      DEC16 RP0
.org 0x1264
    MOV16 RP1,RP0 ; application-menu.c:254      MOV16 RP1,RP0
.org 0x1266
    POP16 RP0 ; application-menu.c:255      POP16 RP0
.org 0x1268
    ADD16 RP0,RP1 ; application-menu.c:256      ADD16 RP0,RP1
.org 0x126A
    LDX R0,[RP0] ; application-menu.c:257      LDX R0,[RP0]
.org 0x126C
    LDI R1,0x00 ; application-menu.c:258      LDI R1,0
.org 0x126F
    LDI16 RP1,0x0038 ; application-menu.c:259      LDI16 RP1,0x0038
.org 0x1273
    CMP16 RP0,RP1 ; application-menu.c:260      CMP16 RP0,RP1
.org 0x1275
    LDI16 RP0,0x0001 ; application-menu.c:261      LDI16 RP0,1
.org 0x1279
    BEQ +4 ; application-menu.c:262      BEQ +4
.org 0x127B
    LDI16 RP0,0x0000 ; application-menu.c:263      LDI16 RP0,0
.org 0x127F
    OR R0,R1 ; application-menu.c:264      OR R0,R1
.org 0x1281
    LDI16 RP0,0x0000 ; application-menu.c:265      LDI16 RP0,0
.org 0x1285
    BEQ +2 ; application-menu.c:266      BEQ +2
.org 0x1287
    INC16 RP0 ; application-menu.c:267      INC16 RP0
.org 0x1289
    JMP 0x1290 ; application-menu.c:268      JMP L_31
.org 0x128C
    LDI16 RP0,0x0000 ; application-menu.c:270      LDI16 RP0,0
.org 0x1290
    OR R0,R1 ; application-menu.c:272      OR R0,R1
.org 0x1292
    BNE +3 ; application-menu.c:273      BNE +3
.org 0x1294
    JMP 0x12C9 ; application-menu.c:274      JMP L_28
.org 0x1297
    LDXI16 RP0,[RP3+0] ; application-menu.c:275      LDXI16 RP0,[RP3+0]
.org 0x129A
    PUSH16 RP0 ; application-menu.c:276      PUSH16 RP0
.org 0x129C
    LDXI16 RP0,[RP3+2] ; application-menu.c:277      LDXI16 RP0,[RP3+2]
.org 0x129F
    DEC16 RP0 ; application-menu.c:278      DEC16 RP0
.org 0x12A1
    MOV16 RP1,RP0 ; application-menu.c:279      MOV16 RP1,RP0
.org 0x12A3
    POP16 RP0 ; application-menu.c:280      POP16 RP0
.org 0x12A5
    ADD16 RP0,RP1 ; application-menu.c:281      ADD16 RP0,RP1
.org 0x12A7
    LDX R0,[RP0] ; application-menu.c:282      LDX R0,[RP0]
.org 0x12A9
    LDI R1,0x00 ; application-menu.c:283      LDI R1,0
.org 0x12AC
    LDI16 RP1,0x0058 ; application-menu.c:284      LDI16 RP1,0x0058
.org 0x12B0
    CMP16 RP0,RP1 ; application-menu.c:285      CMP16 RP0,RP1
.org 0x12B2
    LDI16 RP0,0x0001 ; application-menu.c:286      LDI16 RP0,1
.org 0x12B6
    BEQ +4 ; application-menu.c:287      BEQ +4
.org 0x12B8
    LDI16 RP0,0x0000 ; application-menu.c:288      LDI16 RP0,0
.org 0x12BC
    OR R0,R1 ; application-menu.c:289      OR R0,R1
.org 0x12BE
    LDI16 RP0,0x0000 ; application-menu.c:290      LDI16 RP0,0
.org 0x12C2
    BEQ +2 ; application-menu.c:291      BEQ +2
.org 0x12C4
    INC16 RP0 ; application-menu.c:292      INC16 RP0
.org 0x12C6
    JMP 0x12CD ; application-menu.c:293      JMP L_29
.org 0x12C9
    LDI16 RP0,0x0000 ; application-menu.c:295      LDI16 RP0,0
.org 0x12CD
    JMP 0x12D4 ; application-menu.c:297      JMP L_18
.org 0x12D0
    LDI16 RP0,0x0000 ; application-menu.c:299      LDI16 RP0,0
.org 0x12D4
    LDI16 RP1,0x0008 ; application-menu.c:301      LDI16 RP1,8
.org 0x12D8
    ADD16 RP3,RP1 ; application-menu.c:302      ADD16 RP3,RP1
.org 0x12DA
    RET ; application-menu.c:303      RET
.org 0x12DB
    LDI16 RP1,0x0018 ; application-menu.c:307      LDI16 RP1,24
.org 0x12DF
    SUB16 RP3,RP1 ; application-menu.c:308      SUB16 RP3,RP1
.org 0x12E1
    LDI16 RP1,0xA000 ; application-menu.c:309      LDI16 RP1,0xA000
.org 0x12E5
    CMP16 RP3,RP1 ; application-menu.c:310      CMP16 RP3,RP1
.org 0x12E7
    BHS +3 ; application-menu.c:311      BHS +3
.org 0x12E9
    JMP 0x1A63 ; application-menu.c:312      JMP __frame_fault
.org 0x12EC
    LDI16 RP0,0x0000 ; application-menu.c:317      LDI16 RP0,0x0000
.org 0x12F0
    ST16 [0x8130],RP0 ; application-menu.c:318      ST16 [g_selected_288+0],RP0
.org 0x12F4
    LDI16 RP0,0x0000 ; application-menu.c:319      LDI16 RP0,0x0000
.org 0x12F8
    ST16 [0x812E],RP0 ; application-menu.c:320      ST16 [g_count_286+0],RP0
.org 0x12FC
    LDI16 RP0,0x0000 ; application-menu.c:321      LDI16 RP0,0x0000
.org 0x1300
    ST16 [0x8134],RP0 ; application-menu.c:322      ST16 [g_more_292+0],RP0
.org 0x1304
    LD16 RP0,[0x8132] ; application-menu.c:324      LD16 RP0,[g_in_folder_290]
.org 0x1308
    OR R0,R1 ; application-menu.c:325      OR R0,R1
.org 0x130A
    BNE +3 ; application-menu.c:326      BNE +3
.org 0x130C
    JMP 0x1320 ; application-menu.c:327      JMP L_41
.org 0x130F
    LDI16 RP0,0x8118 ; application-menu.c:328      LDI16 RP0,g_folder_264
.org 0x1313
    PUSH16 RP0 ; application-menu.c:329      PUSH16 RP0
.org 0x1315
    CALL 0x2DEC ; application-menu.c:330      CALL c_61686E385F66735F656E746572
.org 0x1318
    ADJSP +2 ; application-menu.c:331      ADJSP +2
.org 0x131A
    STXI16 [RP3+22],RP0 ; application-menu.c:332      STXI16 [RP3+22],RP0
.org 0x131D
    JMP 0x1326 ; application-menu.c:333      JMP L_42
.org 0x1320
    CALL 0x2DAC ; application-menu.c:335      CALL c_61686E385F66735F726F6F74
.org 0x1323
    STXI16 [RP3+22],RP0 ; application-menu.c:336      STXI16 [RP3+22],RP0
.org 0x1326
    LDXI16 RP0,[RP3+22] ; application-menu.c:339      LDXI16 RP0,[RP3+22]
.org 0x1329
    OR R0,R1 ; application-menu.c:340      OR R0,R1
.org 0x132B
    BNE +3 ; application-menu.c:341      BNE +3
.org 0x132D
    JMP 0x1336 ; application-menu.c:342      JMP L_43
.org 0x1330
    LDXI16 RP0,[RP3+22] ; application-menu.c:343      LDXI16 RP0,[RP3+22]
.org 0x1333
    JMP 0x1413 ; application-menu.c:344      JMP L_36
.org 0x1336
    MOV16 RP0,RP3 ; application-menu.c:348      MOV16 RP0,RP3
.org 0x1338
    PUSH16 RP0 ; application-menu.c:349      PUSH16 RP0
.org 0x133A
    CALL 0x2E64 ; application-menu.c:350      CALL c_61686E385F66735F6E657874
.org 0x133D
    ADJSP +2 ; application-menu.c:351      ADJSP +2
.org 0x133F
    STXI16 [RP3+22],RP0 ; application-menu.c:352      STXI16 [RP3+22],RP0
.org 0x1342
    LDXI16 RP0,[RP3+22] ; application-menu.c:354      LDXI16 RP0,[RP3+22]
.org 0x1345
    LDI16 RP1,0x0100 ; application-menu.c:355      LDI16 RP1,0x0100
.org 0x1349
    CMP16 RP0,RP1 ; application-menu.c:356      CMP16 RP0,RP1
.org 0x134B
    BEQ +3 ; application-menu.c:357      BEQ +3
.org 0x134D
    JMP 0x1357 ; application-menu.c:358      JMP L_50
.org 0x1350
    LDI16 RP0,0x0000 ; application-menu.c:359      LDI16 RP0,0x0000
.org 0x1354
    JMP 0x1413 ; application-menu.c:360      JMP L_36
.org 0x1357
    LDXI16 RP0,[RP3+22] ; application-menu.c:363      LDXI16 RP0,[RP3+22]
.org 0x135A
    OR R0,R1 ; application-menu.c:364      OR R0,R1
.org 0x135C
    BNE +3 ; application-menu.c:365      BNE +3
.org 0x135E
    JMP 0x1367 ; application-menu.c:366      JMP L_52
.org 0x1361
    LDXI16 RP0,[RP3+22] ; application-menu.c:367      LDXI16 RP0,[RP3+22]
.org 0x1364
    JMP 0x1413 ; application-menu.c:368      JMP L_36
.org 0x1367
    MOV16 RP0,RP3 ; application-menu.c:371      MOV16 RP0,RP3
.org 0x1369
    LDI16 RP1,0x000D ; application-menu.c:372      LDI16 RP1,13
.org 0x136D
    ADD16 RP0,RP1 ; application-menu.c:373      ADD16 RP0,RP1
.org 0x136F
    LDX R0,[RP0] ; application-menu.c:374      LDX R0,[RP0]
.org 0x1371
    LDI R1,0x00 ; application-menu.c:375      LDI R1,0
.org 0x1374
    LDI16 RP1,0x0010 ; application-menu.c:376      LDI16 RP1,0x0010
.org 0x1378
    AND R0,R2 ; application-menu.c:377      AND R0,R2
.org 0x137A
    AND R1,R3 ; application-menu.c:378      AND R1,R3
.org 0x137C
    OR R0,R1 ; application-menu.c:379      OR R0,R1
.org 0x137E
    BEQ +3 ; application-menu.c:380      BEQ +3
.org 0x1380
    JMP 0x1399 ; application-menu.c:381      JMP L_56
.org 0x1383
    MOV16 RP0,RP3 ; application-menu.c:382      MOV16 RP0,RP3
.org 0x1385
    PUSH16 RP0 ; application-menu.c:383      PUSH16 RP0
.org 0x1387
    CALL 0x1168 ; application-menu.c:384      CALL fn_app_39
.org 0x138A
    ADJSP +2 ; application-menu.c:385      ADJSP +2
.org 0x138C
    OR R0,R1 ; application-menu.c:386      OR R0,R1
.org 0x138E
    LDI16 RP0,0x0000 ; application-menu.c:387      LDI16 RP0,0
.org 0x1392
    BEQ +2 ; application-menu.c:388      BEQ +2
.org 0x1394
    INC16 RP0 ; application-menu.c:389      INC16 RP0
.org 0x1396
    JMP 0x139D ; application-menu.c:390      JMP L_57
.org 0x1399
    LDI16 RP0,0x0001 ; application-menu.c:392      LDI16 RP0,1
.org 0x139D
    OR R0,R1 ; application-menu.c:394      OR R0,R1
.org 0x139F
    BNE +3 ; application-menu.c:395      BNE +3
.org 0x13A1
    JMP 0x140C ; application-menu.c:396      JMP L_54
.org 0x13A4
    LD16 RP0,[0x812E] ; application-menu.c:398      LD16 RP0,[g_count_286]
.org 0x13A8
    LDI16 RP1,0x000C ; application-menu.c:399      LDI16 RP1,0x000C
.org 0x13AC
    CMP16 RP0,RP1 ; application-menu.c:400      CMP16 RP0,RP1
.org 0x13AE
    BEQ +3 ; application-menu.c:401      BEQ +3
.org 0x13B0
    JMP 0x13C5 ; application-menu.c:402      JMP L_59
.org 0x13B3
    LDI16 RP0,0x0001 ; application-menu.c:403      LDI16 RP0,0x0001
.org 0x13B7
    ST16 [0x8134],RP0 ; application-menu.c:404      ST16 [g_more_292+0],RP0
.org 0x13BB
    CALL 0x3626 ; application-menu.c:405      CALL c_61686E385F66735F636C6F7365
.org 0x13BE
    LDI16 RP0,0x0000 ; application-menu.c:406      LDI16 RP0,0x0000
.org 0x13C2
    JMP 0x1413 ; application-menu.c:407      JMP L_36
.org 0x13C5
    LDI16 RP0,0x8010 ; application-menu.c:411      LDI16 RP0,g_items_0
.org 0x13C9
    LD16 RP1,[0x812E] ; application-menu.c:412      LD16 RP1,[g_count_286]
.org 0x13CD
    PUSH16 RP0 ; application-menu.c:413      PUSH16 RP0
.org 0x13CF
    MOV16 RP0,RP1 ; application-menu.c:414      MOV16 RP0,RP1
.org 0x13D1
    LDI16 RP1,0x0016 ; application-menu.c:415      LDI16 RP1,22
.org 0x13D5
    CALL 0x1A66 ; application-menu.c:416      CALL __mul
.org 0x13D8
    MOV16 RP1,RP0 ; application-menu.c:417      MOV16 RP1,RP0
.org 0x13DA
    POP16 RP0 ; application-menu.c:418      POP16 RP0
.org 0x13DC
    ADD16 RP0,RP1 ; application-menu.c:419      ADD16 RP0,RP1
.org 0x13DE
    PUSH16 RP0 ; application-menu.c:420      PUSH16 RP0
.org 0x13E0
    MOV16 RP0,RP3 ; application-menu.c:421      MOV16 RP0,RP3
.org 0x13E2
    MOV16 RP1,RP0 ; application-menu.c:422      MOV16 RP1,RP0
.org 0x13E4
    POP16 RP0 ; application-menu.c:423      POP16 RP0
.org 0x13E6
    PUSH16 RP0 ; application-menu.c:424      PUSH16 RP0
.org 0x13E8
    PUSH16 RP3 ; application-menu.c:425      PUSH16 RP3
.org 0x13EA
    LDI16 RP2,0x0016 ; application-menu.c:426      LDI16 RP2,22
.org 0x13EE
    LDX R6,[RP1] ; application-menu.c:428      LDX R6,[RP1]
.org 0x13F0
    STX [RP0],R6 ; application-menu.c:429      STX [RP0],R6
.org 0x13F2
    INC16 RP0 ; application-menu.c:430      INC16 RP0
.org 0x13F4
    INC16 RP1 ; application-menu.c:431      INC16 RP1
.org 0x13F6
    DEC16 RP2 ; application-menu.c:432      DEC16 RP2
.org 0x13F8
    BNE -12 ; application-menu.c:433      BNE L_62
.org 0x13FA
    POP16 RP3 ; application-menu.c:434      POP16 RP3
.org 0x13FC
    POP16 RP0 ; application-menu.c:435      POP16 RP0
.org 0x13FE
    LD16 RP0,[0x812E] ; application-menu.c:436      LD16 RP0,[g_count_286]
.org 0x1402
    MOV16 RP2,RP0 ; application-menu.c:437      MOV16 RP2,RP0
.org 0x1404
    INC16 RP0 ; application-menu.c:438      INC16 RP0
.org 0x1406
    ST16 [0x812E],RP0 ; application-menu.c:439      ST16 [g_count_286+0],RP0
.org 0x140A
    MOV16 RP0,RP2 ; application-menu.c:440      MOV16 RP0,RP2
.org 0x140C
    JMP 0x1336 ; application-menu.c:446      JMP L_46
.org 0x140F
    LDI16 RP0,0x0000 ; application-menu.c:450      LDI16 RP0,0
.org 0x1413
    LDI16 RP1,0x0018 ; application-menu.c:452      LDI16 RP1,24
.org 0x1417
    ADD16 RP3,RP1 ; application-menu.c:453      ADD16 RP3,RP1
.org 0x1419
    RET ; application-menu.c:454      RET
.org 0x141A
    LDI16 RP1,0x000E ; application-menu.c:458      LDI16 RP1,14
.org 0x141E
    SUB16 RP3,RP1 ; application-menu.c:459      SUB16 RP3,RP1
.org 0x1420
    LDI16 RP1,0xA000 ; application-menu.c:460      LDI16 RP1,0xA000
.org 0x1424
    CMP16 RP3,RP1 ; application-menu.c:461      CMP16 RP3,RP1
.org 0x1426
    BHS +3 ; application-menu.c:462      BHS +3
.org 0x1428
    JMP 0x1A63 ; application-menu.c:463      JMP __frame_fault
.org 0x142B
    LDS16 RP0,[SP+2] ; application-menu.c:464      LDS16 RP0,[SP+2]
.org 0x142E
    STXI16 [RP3+0],RP0 ; application-menu.c:465      STXI16 [RP3+0],RP0
.org 0x1431
    CALL 0x0F91 ; application-menu.c:470      CALL c_61686E385F746578745F7265736574
.org 0x1434
    LDI16 RP0,0x0003 ; application-menu.c:472      LDI16 RP0,0x0003
.org 0x1438
    PUSH16 RP0 ; application-menu.c:473      PUSH16 RP0
.org 0x143A
    LDI16 RP0,0x0002 ; application-menu.c:474      LDI16 RP0,0x0002
.org 0x143E
    PUSH16 RP0 ; application-menu.c:475      PUSH16 RP0
.org 0x1440
    LDI16 RP0,0x0001 ; application-menu.c:476      LDI16 RP0,0x0001
.org 0x1444
    PUSH16 RP0 ; application-menu.c:477      PUSH16 RP0
.org 0x1446
    LDI16 RP0,0x1A7F ; application-menu.c:478      LDI16 RP0,str_0
.org 0x144A
    PUSH16 RP0 ; application-menu.c:479      PUSH16 RP0
.org 0x144C
    CALL 0x0F94 ; application-menu.c:480      CALL c_61686E385F746578745F7772697465
.org 0x144F
    ADJSP +8 ; application-menu.c:481      ADJSP +8
.org 0x1451
    LDI16 RP0,0x0003 ; application-menu.c:483      LDI16 RP0,0x0003
.org 0x1455
    PUSH16 RP0 ; application-menu.c:484      PUSH16 RP0
.org 0x1457
    LDI16 RP0,0x0004 ; application-menu.c:485      LDI16 RP0,0x0004
.org 0x145B
    PUSH16 RP0 ; application-menu.c:486      PUSH16 RP0
.org 0x145D
    LDI16 RP0,0x0000 ; application-menu.c:487      LDI16 RP0,0x0000
.org 0x1461
    PUSH16 RP0 ; application-menu.c:488      PUSH16 RP0
.org 0x1463
    LDI16 RP0,0x1A9F ; application-menu.c:489      LDI16 RP0,str_1
.org 0x1467
    PUSH16 RP0 ; application-menu.c:490      PUSH16 RP0
.org 0x1469
    CALL 0x0F94 ; application-menu.c:491      CALL c_61686E385F746578745F7772697465
.org 0x146C
    ADJSP +8 ; application-menu.c:492      ADJSP +8
.org 0x146E
    LDI16 RP0,0x0003 ; application-menu.c:494      LDI16 RP0,0x0003
.org 0x1472
    PUSH16 RP0 ; application-menu.c:495      PUSH16 RP0
.org 0x1474
    LDI16 RP0,0x0005 ; application-menu.c:496      LDI16 RP0,0x0005
.org 0x1478
    PUSH16 RP0 ; application-menu.c:497      PUSH16 RP0
.org 0x147A
    LDI16 RP0,0x0001 ; application-menu.c:498      LDI16 RP0,0x0001
.org 0x147E
    PUSH16 RP0 ; application-menu.c:499      PUSH16 RP0
.org 0x1480
    LDI16 RP0,0x1AB9 ; application-menu.c:500      LDI16 RP0,str_2
.org 0x1484
    PUSH16 RP0 ; application-menu.c:501      PUSH16 RP0
.org 0x1486
    CALL 0x0F94 ; application-menu.c:502      CALL c_61686E385F746578745F7772697465
.org 0x1489
    ADJSP +8 ; application-menu.c:503      ADJSP +8
.org 0x148B
    LD16 RP0,[0x8132] ; application-menu.c:505      LD16 RP0,[g_in_folder_290]
.org 0x148F
    OR R0,R1 ; application-menu.c:506      OR R0,R1
.org 0x1491
    BNE +3 ; application-menu.c:507      BNE +3
.org 0x1493
    JMP 0x14B6 ; application-menu.c:508      JMP L_68
.org 0x1496
    LDI16 RP0,0x0003 ; application-menu.c:509      LDI16 RP0,0x0003
.org 0x149A
    PUSH16 RP0 ; application-menu.c:510      PUSH16 RP0
.org 0x149C
    LDI16 RP0,0x0007 ; application-menu.c:511      LDI16 RP0,0x0007
.org 0x14A0
    PUSH16 RP0 ; application-menu.c:512      PUSH16 RP0
.org 0x14A2
    LDI16 RP0,0x0000 ; application-menu.c:513      LDI16 RP0,0x0000
.org 0x14A6
    PUSH16 RP0 ; application-menu.c:514      PUSH16 RP0
.org 0x14A8
    LDI16 RP0,0x8118 ; application-menu.c:515      LDI16 RP0,g_folder_264
.org 0x14AC
    PUSH16 RP0 ; application-menu.c:516      PUSH16 RP0
.org 0x14AE
    CALL 0x0F94 ; application-menu.c:517      CALL c_61686E385F746578745F7772697465
.org 0x14B1
    ADJSP +8 ; application-menu.c:518      ADJSP +8
.org 0x14B3
    JMP 0x14D3 ; application-menu.c:519      JMP L_69
.org 0x14B6
    LDI16 RP0,0x0003 ; application-menu.c:522      LDI16 RP0,0x0003
.org 0x14BA
    PUSH16 RP0 ; application-menu.c:523      PUSH16 RP0
.org 0x14BC
    LDI16 RP0,0x0007 ; application-menu.c:524      LDI16 RP0,0x0007
.org 0x14C0
    PUSH16 RP0 ; application-menu.c:525      PUSH16 RP0
.org 0x14C2
    LDI16 RP0,0x0000 ; application-menu.c:526      LDI16 RP0,0x0000
.org 0x14C6
    PUSH16 RP0 ; application-menu.c:527      PUSH16 RP0
.org 0x14C8
    LDI16 RP0,0x1ADC ; application-menu.c:528      LDI16 RP0,str_3
.org 0x14CC
    PUSH16 RP0 ; application-menu.c:529      PUSH16 RP0
.org 0x14CE
    CALL 0x0F94 ; application-menu.c:530      CALL c_61686E385F746578745F7772697465
.org 0x14D1
    ADJSP +8 ; application-menu.c:531      ADJSP +8
.org 0x14D3
    LDI16 RP0,0x0000 ; application-menu.c:534      LDI16 RP0,0x0000
.org 0x14D7
    STXI16 [RP3+2],RP0 ; application-menu.c:535      STXI16 [RP3+2],RP0
.org 0x14DA
    LDXI16 RP0,[RP3+2] ; application-menu.c:537      LDXI16 RP0,[RP3+2]
.org 0x14DD
    LD16 RP1,[0x812E] ; application-menu.c:538      LD16 RP1,[g_count_286]
.org 0x14E1
    CMP16 RP0,RP1 ; application-menu.c:539      CMP16 RP0,RP1
.org 0x14E3
    BLO +3 ; application-menu.c:540      BLO +3
.org 0x14E5
    JMP 0x15EE ; application-menu.c:541      JMP L_73
.org 0x14E8
    LDXI16 RP0,[RP3+2] ; application-menu.c:543      LDXI16 RP0,[RP3+2]
.org 0x14EB
    LD16 RP1,[0x8130] ; application-menu.c:544      LD16 RP1,[g_selected_288]
.org 0x14EF
    CMP16 RP0,RP1 ; application-menu.c:545      CMP16 RP0,RP1
.org 0x14F1
    BEQ +3 ; application-menu.c:546      BEQ +3
.org 0x14F3
    JMP 0x14FD ; application-menu.c:547      JMP L_75
.org 0x14F6
    LDI16 RP0,0x0001 ; application-menu.c:548      LDI16 RP0,0x0001
.org 0x14FA
    JMP 0x1501 ; application-menu.c:549      JMP L_76
.org 0x14FD
    LDI16 RP0,0x0000 ; application-menu.c:551      LDI16 RP0,0x0000
.org 0x1501
    STXI16 [RP3+4],RP0 ; application-menu.c:553      STXI16 [RP3+4],RP0
.org 0x1504
    LDXI16 RP0,[RP3+2] ; application-menu.c:555      LDXI16 RP0,[RP3+2]
.org 0x1507
    LD16 RP1,[0x8130] ; application-menu.c:556      LD16 RP1,[g_selected_288]
.org 0x150B
    CMP16 RP0,RP1 ; application-menu.c:557      CMP16 RP0,RP1
.org 0x150D
    BEQ +3 ; application-menu.c:558      BEQ +3
.org 0x150F
    JMP 0x1533 ; application-menu.c:559      JMP L_77
.org 0x1512
    LDI16 RP0,0x0003 ; application-menu.c:560      LDI16 RP0,0x0003
.org 0x1516
    PUSH16 RP0 ; application-menu.c:561      PUSH16 RP0
.org 0x1518
    LDI16 RP0,0x0009 ; application-menu.c:562      LDI16 RP0,0x0009
.org 0x151C
    LDXI16 RP1,[RP3+2] ; application-menu.c:563      LDXI16 RP1,[RP3+2]
.org 0x151F
    ADD16 RP0,RP1 ; application-menu.c:564      ADD16 RP0,RP1
.org 0x1521
    PUSH16 RP0 ; application-menu.c:565      PUSH16 RP0
.org 0x1523
    LDXI16 RP0,[RP3+4] ; application-menu.c:566      LDXI16 RP0,[RP3+4]
.org 0x1526
    PUSH16 RP0 ; application-menu.c:567      PUSH16 RP0
.org 0x1528
    LDI16 RP0,0x1AEB ; application-menu.c:568      LDI16 RP0,str_4
.org 0x152C
    PUSH16 RP0 ; application-menu.c:569      PUSH16 RP0
.org 0x152E
    CALL 0x0F94 ; application-menu.c:570      CALL c_61686E385F746578745F7772697465
.org 0x1531
    ADJSP +8 ; application-menu.c:571      ADJSP +8
.org 0x1533
    LDI16 RP0,0x0005 ; application-menu.c:574      LDI16 RP0,0x0005
.org 0x1537
    PUSH16 RP0 ; application-menu.c:575      PUSH16 RP0
.org 0x1539
    LDI16 RP0,0x0009 ; application-menu.c:576      LDI16 RP0,0x0009
.org 0x153D
    LDXI16 RP1,[RP3+2] ; application-menu.c:577      LDXI16 RP1,[RP3+2]
.org 0x1540
    ADD16 RP0,RP1 ; application-menu.c:578      ADD16 RP0,RP1
.org 0x1542
    PUSH16 RP0 ; application-menu.c:579      PUSH16 RP0
.org 0x1544
    LDXI16 RP0,[RP3+4] ; application-menu.c:580      LDXI16 RP0,[RP3+4]
.org 0x1547
    PUSH16 RP0 ; application-menu.c:581      PUSH16 RP0
.org 0x1549
    LDI16 RP0,0x8010 ; application-menu.c:582      LDI16 RP0,g_items_0
.org 0x154D
    LDXI16 RP1,[RP3+2] ; application-menu.c:583      LDXI16 RP1,[RP3+2]
.org 0x1550
    PUSH16 RP0 ; application-menu.c:584      PUSH16 RP0
.org 0x1552
    MOV16 RP0,RP1 ; application-menu.c:585      MOV16 RP0,RP1
.org 0x1554
    LDI16 RP1,0x0016 ; application-menu.c:586      LDI16 RP1,22
.org 0x1558
    CALL 0x1A66 ; application-menu.c:587      CALL __mul
.org 0x155B
    MOV16 RP1,RP0 ; application-menu.c:588      MOV16 RP1,RP0
.org 0x155D
    POP16 RP0 ; application-menu.c:589      POP16 RP0
.org 0x155F
    ADD16 RP0,RP1 ; application-menu.c:590      ADD16 RP0,RP1
.org 0x1561
    PUSH16 RP0 ; application-menu.c:591      PUSH16 RP0
.org 0x1563
    CALL 0x0F94 ; application-menu.c:592      CALL c_61686E385F746578745F7772697465
.org 0x1566
    ADJSP +8 ; application-menu.c:593      ADJSP +8
.org 0x1568
    LDI16 RP0,0x8010 ; application-menu.c:595      LDI16 RP0,g_items_0
.org 0x156C
    LDXI16 RP1,[RP3+2] ; application-menu.c:596      LDXI16 RP1,[RP3+2]
.org 0x156F
    PUSH16 RP0 ; application-menu.c:597      PUSH16 RP0
.org 0x1571
    MOV16 RP0,RP1 ; application-menu.c:598      MOV16 RP0,RP1
.org 0x1573
    LDI16 RP1,0x0016 ; application-menu.c:599      LDI16 RP1,22
.org 0x1577
    CALL 0x1A66 ; application-menu.c:600      CALL __mul
.org 0x157A
    MOV16 RP1,RP0 ; application-menu.c:601      MOV16 RP1,RP0
.org 0x157C
    POP16 RP0 ; application-menu.c:602      POP16 RP0
.org 0x157E
    ADD16 RP0,RP1 ; application-menu.c:603      ADD16 RP0,RP1
.org 0x1580
    LDI16 RP1,0x000D ; application-menu.c:604      LDI16 RP1,13
.org 0x1584
    ADD16 RP0,RP1 ; application-menu.c:605      ADD16 RP0,RP1
.org 0x1586
    LDX R0,[RP0] ; application-menu.c:606      LDX R0,[RP0]
.org 0x1588
    LDI R1,0x00 ; application-menu.c:607      LDI R1,0
.org 0x158B
    LDI16 RP1,0x0010 ; application-menu.c:608      LDI16 RP1,0x0010
.org 0x158F
    AND R0,R2 ; application-menu.c:609      AND R0,R2
.org 0x1591
    AND R1,R3 ; application-menu.c:610      AND R1,R3
.org 0x1593
    OR R0,R1 ; application-menu.c:611      OR R0,R1
.org 0x1595
    BNE +3 ; application-menu.c:612      BNE +3
.org 0x1597
    JMP 0x15BE ; application-menu.c:613      JMP L_79
.org 0x159A
    LDI16 RP0,0x0018 ; application-menu.c:614      LDI16 RP0,0x0018
.org 0x159E
    PUSH16 RP0 ; application-menu.c:615      PUSH16 RP0
.org 0x15A0
    LDI16 RP0,0x0009 ; application-menu.c:616      LDI16 RP0,0x0009
.org 0x15A4
    LDXI16 RP1,[RP3+2] ; application-menu.c:617      LDXI16 RP1,[RP3+2]
.org 0x15A7
    ADD16 RP0,RP1 ; application-menu.c:618      ADD16 RP0,RP1
.org 0x15A9
    PUSH16 RP0 ; application-menu.c:619      PUSH16 RP0
.org 0x15AB
    LDXI16 RP0,[RP3+4] ; application-menu.c:620      LDXI16 RP0,[RP3+4]
.org 0x15AE
    PUSH16 RP0 ; application-menu.c:621      PUSH16 RP0
.org 0x15B0
    LDI16 RP0,0x1AED ; application-menu.c:622      LDI16 RP0,str_5
.org 0x15B4
    PUSH16 RP0 ; application-menu.c:623      PUSH16 RP0
.org 0x15B6
    CALL 0x0F94 ; application-menu.c:624      CALL c_61686E385F746578745F7772697465
.org 0x15B9
    ADJSP +8 ; application-menu.c:625      ADJSP +8
.org 0x15BB
    JMP 0x15DF ; application-menu.c:626      JMP L_80
.org 0x15BE
    LDI16 RP0,0x0018 ; application-menu.c:629      LDI16 RP0,0x0018
.org 0x15C2
    PUSH16 RP0 ; application-menu.c:630      PUSH16 RP0
.org 0x15C4
    LDI16 RP0,0x0009 ; application-menu.c:631      LDI16 RP0,0x0009
.org 0x15C8
    LDXI16 RP1,[RP3+2] ; application-menu.c:632      LDXI16 RP1,[RP3+2]
.org 0x15CB
    ADD16 RP0,RP1 ; application-menu.c:633      ADD16 RP0,RP1
.org 0x15CD
    PUSH16 RP0 ; application-menu.c:634      PUSH16 RP0
.org 0x15CF
    LDXI16 RP0,[RP3+4] ; application-menu.c:635      LDXI16 RP0,[RP3+4]
.org 0x15D2
    PUSH16 RP0 ; application-menu.c:636      PUSH16 RP0
.org 0x15D4
    LDI16 RP0,0x1AF1 ; application-menu.c:637      LDI16 RP0,str_6
.org 0x15D8
    PUSH16 RP0 ; application-menu.c:638      PUSH16 RP0
.org 0x15DA
    CALL 0x0F94 ; application-menu.c:639      CALL c_61686E385F746578745F7772697465
.org 0x15DD
    ADJSP +8 ; application-menu.c:640      ADJSP +8
.org 0x15DF
    LDXI16 RP0,[RP3+2] ; application-menu.c:645      LDXI16 RP0,[RP3+2]
.org 0x15E2
    MOV16 RP2,RP0 ; application-menu.c:646      MOV16 RP2,RP0
.org 0x15E4
    INC16 RP0 ; application-menu.c:647      INC16 RP0
.org 0x15E6
    STXI16 [RP3+2],RP0 ; application-menu.c:648      STXI16 [RP3+2],RP0
.org 0x15E9
    MOV16 RP0,RP2 ; application-menu.c:649      MOV16 RP0,RP2
.org 0x15EB
    JMP 0x14DA ; application-menu.c:650      JMP L_71
.org 0x15EE
    LD16 RP0,[0x812E] ; application-menu.c:654      LD16 RP0,[g_count_286]
.org 0x15F2
    OR R0,R1 ; application-menu.c:655      OR R0,R1
.org 0x15F4
    LDI16 RP0,0x0000 ; application-menu.c:656      LDI16 RP0,0
.org 0x15F8
    BNE +2 ; application-menu.c:657      BNE +2
.org 0x15FA
    INC16 RP0 ; application-menu.c:658      INC16 RP0
.org 0x15FC
    OR R0,R1 ; application-menu.c:659      OR R0,R1
.org 0x15FE
    BNE +3 ; application-menu.c:660      BNE +3
.org 0x1600
    JMP 0x161D ; application-menu.c:661      JMP L_83
.org 0x1603
    LDXI16 RP0,[RP3+0] ; application-menu.c:662      LDXI16 RP0,[RP3+0]
.org 0x1606
    OR R0,R1 ; application-menu.c:663      OR R0,R1
.org 0x1608
    LDI16 RP0,0x0000 ; application-menu.c:664      LDI16 RP0,0
.org 0x160C
    BNE +2 ; application-menu.c:665      BNE +2
.org 0x160E
    INC16 RP0 ; application-menu.c:666      INC16 RP0
.org 0x1610
    OR R0,R1 ; application-menu.c:667      OR R0,R1
.org 0x1612
    LDI16 RP0,0x0000 ; application-menu.c:668      LDI16 RP0,0
.org 0x1616
    BEQ +2 ; application-menu.c:669      BEQ +2
.org 0x1618
    INC16 RP0 ; application-menu.c:670      INC16 RP0
.org 0x161A
    JMP 0x1621 ; application-menu.c:671      JMP L_84
.org 0x161D
    LDI16 RP0,0x0000 ; application-menu.c:673      LDI16 RP0,0
.org 0x1621
    OR R0,R1 ; application-menu.c:675      OR R0,R1
.org 0x1623
    BNE +3 ; application-menu.c:676      BNE +3
.org 0x1625
    JMP 0x1645 ; application-menu.c:677      JMP L_81
.org 0x1628
    LDI16 RP0,0x0003 ; application-menu.c:678      LDI16 RP0,0x0003
.org 0x162C
    PUSH16 RP0 ; application-menu.c:679      PUSH16 RP0
.org 0x162E
    LDI16 RP0,0x000A ; application-menu.c:680      LDI16 RP0,0x000A
.org 0x1632
    PUSH16 RP0 ; application-menu.c:681      PUSH16 RP0
.org 0x1634
    LDI16 RP0,0x0000 ; application-menu.c:682      LDI16 RP0,0x0000
.org 0x1638
    PUSH16 RP0 ; application-menu.c:683      PUSH16 RP0
.org 0x163A
    LDI16 RP0,0x1AF5 ; application-menu.c:684      LDI16 RP0,str_7
.org 0x163E
    PUSH16 RP0 ; application-menu.c:685      PUSH16 RP0
.org 0x1640
    CALL 0x0F94 ; application-menu.c:686      CALL c_61686E385F746578745F7772697465
.org 0x1643
    ADJSP +8 ; application-menu.c:687      ADJSP +8
.org 0x1645
    LD16 RP0,[0x8134] ; application-menu.c:690      LD16 RP0,[g_more_292]
.org 0x1649
    OR R0,R1 ; application-menu.c:691      OR R0,R1
.org 0x164B
    BNE +3 ; application-menu.c:692      BNE +3
.org 0x164D
    JMP 0x166D ; application-menu.c:693      JMP L_85
.org 0x1650
    LDI16 RP0,0x0003 ; application-menu.c:694      LDI16 RP0,0x0003
.org 0x1654
    PUSH16 RP0 ; application-menu.c:695      PUSH16 RP0
.org 0x1656
    LDI16 RP0,0x0016 ; application-menu.c:696      LDI16 RP0,0x0016
.org 0x165A
    PUSH16 RP0 ; application-menu.c:697      PUSH16 RP0
.org 0x165C
    LDI16 RP0,0x0002 ; application-menu.c:698      LDI16 RP0,0x0002
.org 0x1660
    PUSH16 RP0 ; application-menu.c:699      PUSH16 RP0
.org 0x1662
    LDI16 RP0,0x1B0B ; application-menu.c:700      LDI16 RP0,str_8
.org 0x1666
    PUSH16 RP0 ; application-menu.c:701      PUSH16 RP0
.org 0x1668
    CALL 0x0F94 ; application-menu.c:702      CALL c_61686E385F746578745F7772697465
.org 0x166B
    ADJSP +8 ; application-menu.c:703      ADJSP +8
.org 0x166D
    LDXI16 RP0,[RP3+0] ; application-menu.c:706      LDXI16 RP0,[RP3+0]
.org 0x1670
    OR R0,R1 ; application-menu.c:707      OR R0,R1
.org 0x1672
    BNE +3 ; application-menu.c:708      BNE +3
.org 0x1674
    JMP 0x16AA ; application-menu.c:709      JMP L_87
.org 0x1677
    LDI16 RP0,0x0003 ; application-menu.c:710      LDI16 RP0,0x0003
.org 0x167B
    PUSH16 RP0 ; application-menu.c:711      PUSH16 RP0
.org 0x167D
    LDI16 RP0,0x0016 ; application-menu.c:712      LDI16 RP0,0x0016
.org 0x1681
    PUSH16 RP0 ; application-menu.c:713      PUSH16 RP0
.org 0x1683
    LDI16 RP0,0x0002 ; application-menu.c:714      LDI16 RP0,0x0002
.org 0x1687
    PUSH16 RP0 ; application-menu.c:715      PUSH16 RP0
.org 0x1689
    LDI16 RP0,0x1B2D ; application-menu.c:716      LDI16 RP0,str_9
.org 0x168D
    PUSH16 RP0 ; application-menu.c:717      PUSH16 RP0
.org 0x168F
    CALL 0x0F94 ; application-menu.c:718      CALL c_61686E385F746578745F7772697465
.org 0x1692
    ADJSP +8 ; application-menu.c:719      ADJSP +8
.org 0x1694
    LDI16 RP0,0x000A ; application-menu.c:720      LDI16 RP0,0x000A
.org 0x1698
    PUSH16 RP0 ; application-menu.c:721      PUSH16 RP0
.org 0x169A
    LDI16 RP0,0x0016 ; application-menu.c:722      LDI16 RP0,0x0016
.org 0x169E
    PUSH16 RP0 ; application-menu.c:723      PUSH16 RP0
.org 0x16A0
    LDXI16 RP0,[RP3+0] ; application-menu.c:724      LDXI16 RP0,[RP3+0]
.org 0x16A3
    PUSH16 RP0 ; application-menu.c:725      PUSH16 RP0
.org 0x16A5
    CALL 0x1070 ; application-menu.c:726      CALL fn_hex_at_38
.org 0x16A8
    ADJSP +6 ; application-menu.c:727      ADJSP +6
.org 0x16AA
    LDI16 RP0,0x0003 ; application-menu.c:731      LDI16 RP0,0x0003
.org 0x16AE
    PUSH16 RP0 ; application-menu.c:732      PUSH16 RP0
.org 0x16B0
    LDI16 RP0,0x0018 ; application-menu.c:733      LDI16 RP0,0x0018
.org 0x16B4
    PUSH16 RP0 ; application-menu.c:734      PUSH16 RP0
.org 0x16B6
    LDI16 RP0,0x0001 ; application-menu.c:735      LDI16 RP0,0x0001
.org 0x16BA
    PUSH16 RP0 ; application-menu.c:736      PUSH16 RP0
.org 0x16BC
    LDI16 RP0,0x1B33 ; application-menu.c:737      LDI16 RP0,str_10
.org 0x16C0
    PUSH16 RP0 ; application-menu.c:738      PUSH16 RP0
.org 0x16C2
    CALL 0x0F94 ; application-menu.c:739      CALL c_61686E385F746578745F7772697465
.org 0x16C5
    ADJSP +8 ; application-menu.c:740      ADJSP +8
.org 0x16C7
    LDI16 RP0,0x0003 ; application-menu.c:742      LDI16 RP0,0x0003
.org 0x16CB
    PUSH16 RP0 ; application-menu.c:743      PUSH16 RP0
.org 0x16CD
    LDI16 RP0,0x0019 ; application-menu.c:744      LDI16 RP0,0x0019
.org 0x16D1
    PUSH16 RP0 ; application-menu.c:745      PUSH16 RP0
.org 0x16D3
    LDI16 RP0,0x0000 ; application-menu.c:746      LDI16 RP0,0x0000
.org 0x16D7
    PUSH16 RP0 ; application-menu.c:747      PUSH16 RP0
.org 0x16D9
    LDI16 RP0,0x1B50 ; application-menu.c:748      LDI16 RP0,str_11
.org 0x16DD
    PUSH16 RP0 ; application-menu.c:749      PUSH16 RP0
.org 0x16DF
    CALL 0x0F94 ; application-menu.c:750      CALL c_61686E385F746578745F7772697465
.org 0x16E2
    ADJSP +8 ; application-menu.c:751      ADJSP +8
.org 0x16E4
    LDI16 RP0,0x0003 ; application-menu.c:753      LDI16 RP0,0x0003
.org 0x16E8
    PUSH16 RP0 ; application-menu.c:754      PUSH16 RP0
.org 0x16EA
    LDI16 RP0,0x001B ; application-menu.c:755      LDI16 RP0,0x001B
.org 0x16EE
    PUSH16 RP0 ; application-menu.c:756      PUSH16 RP0
.org 0x16F0
    LDI16 RP0,0x0000 ; application-menu.c:757      LDI16 RP0,0x0000
.org 0x16F4
    PUSH16 RP0 ; application-menu.c:758      PUSH16 RP0
.org 0x16F6
    LDI16 RP0,0x1B6B ; application-menu.c:759      LDI16 RP0,str_12
.org 0x16FA
    PUSH16 RP0 ; application-menu.c:760      PUSH16 RP0
.org 0x16FC
    CALL 0x0F94 ; application-menu.c:761      CALL c_61686E385F746578745F7772697465
.org 0x16FF
    ADJSP +8 ; application-menu.c:762      ADJSP +8
.org 0x1701
    LDI16 RP0,0x0000 ; application-menu.c:764      LDI16 RP0,0
.org 0x1705
    LDI16 RP1,0x000E ; application-menu.c:766      LDI16 RP1,14
.org 0x1709
    ADD16 RP3,RP1 ; application-menu.c:767      ADD16 RP3,RP1
.org 0x170B
    RET ; application-menu.c:768      RET
.org 0x170C
    LDI16 RP1,0x000E ; application-menu.c:772      LDI16 RP1,14
.org 0x1710
    SUB16 RP3,RP1 ; application-menu.c:773      SUB16 RP3,RP1
.org 0x1712
    LDI16 RP1,0xA000 ; application-menu.c:774      LDI16 RP1,0xA000
.org 0x1716
    CMP16 RP3,RP1 ; application-menu.c:775      CMP16 RP3,RP1
.org 0x1718
    BHS +3 ; application-menu.c:776      BHS +3
.org 0x171A
    JMP 0x1A63 ; application-menu.c:777      JMP __frame_fault
.org 0x171D
    CALL 0x0F88 ; application-menu.c:784      CALL c_61686E385F62696F735F76657273696F6E
.org 0x1720
    LDI16 RP1,0x0101 ; application-menu.c:785      LDI16 RP1,0x0101
.org 0x1724
    CMP16 RP0,RP1 ; application-menu.c:786      CMP16 RP0,RP1
.org 0x1726
    BLO +3 ; application-menu.c:787      BLO +3
.org 0x1728
    JMP 0x1732 ; application-menu.c:788      JMP L_97
.org 0x172B
    LDI16 RP0,0x0001 ; application-menu.c:789      LDI16 RP0,0x0001
.org 0x172F
    JMP 0x1A5C ; application-menu.c:790      JMP L_90
.org 0x1732
    LDI16 RP0,0x0000 ; application-menu.c:793      LDI16 RP0,0x0000
.org 0x1736
    ST16 [0x8132],RP0 ; application-menu.c:794      ST16 [g_in_folder_290+0],RP0
.org 0x173A
    LDI16 RP0,0x0000 ; application-menu.c:795      LDI16 RP0,0x0000
.org 0x173E
    ST16 [0x812E],RP0 ; application-menu.c:796      ST16 [g_count_286+0],RP0
.org 0x1742
    LDI16 RP0,0x0000 ; application-menu.c:797      LDI16 RP0,0x0000
.org 0x1746
    ST16 [0x8130],RP0 ; application-menu.c:798      ST16 [g_selected_288+0],RP0
.org 0x174A
    CALL 0x25E3 ; application-menu.c:800      CALL c_61686E385F66735F6D6F756E74
.org 0x174D
    STXI16 [RP3+0],RP0 ; application-menu.c:801      STXI16 [RP3+0],RP0
.org 0x1750
    LDXI16 RP0,[RP3+0] ; application-menu.c:802      LDXI16 RP0,[RP3+0]
.org 0x1753
    OR R0,R1 ; application-menu.c:803      OR R0,R1
.org 0x1755
    LDI16 RP0,0x0000 ; application-menu.c:804      LDI16 RP0,0
.org 0x1759
    BNE +2 ; application-menu.c:805      BNE +2
.org 0x175B
    INC16 RP0 ; application-menu.c:806      INC16 RP0
.org 0x175D
    OR R0,R1 ; application-menu.c:807      OR R0,R1
.org 0x175F
    BNE +3 ; application-menu.c:808      BNE +3
.org 0x1761
    JMP 0x176A ; application-menu.c:809      JMP L_99
.org 0x1764
    CALL 0x12DB ; application-menu.c:810      CALL fn_scan_40
.org 0x1767
    STXI16 [RP3+0],RP0 ; application-menu.c:811      STXI16 [RP3+0],RP0
.org 0x176A
    LDXI16 RP0,[RP3+0] ; application-menu.c:814      LDXI16 RP0,[RP3+0]
.org 0x176D
    OR R0,R1 ; application-menu.c:815      OR R0,R1
.org 0x176F
    BNE +3 ; application-menu.c:816      BNE +3
.org 0x1771
    JMP 0x177C ; application-menu.c:817      JMP L_101
.org 0x1774
    LDI16 RP0,0x0000 ; application-menu.c:818      LDI16 RP0,0x0000
.org 0x1778
    ST16 [0x812E],RP0 ; application-menu.c:819      ST16 [g_count_286+0],RP0
.org 0x177C
    LDXI16 RP0,[RP3+0] ; application-menu.c:822      LDXI16 RP0,[RP3+0]
.org 0x177F
    PUSH16 RP0 ; application-menu.c:823      PUSH16 RP0
.org 0x1781
    CALL 0x141A ; application-menu.c:824      CALL fn_draw_41
.org 0x1784
    ADJSP +2 ; application-menu.c:825      ADJSP +2
.org 0x1786
    LDI16 RP0,0x8000 ; application-menu.c:827      LDI16 RP0,0x8000
.org 0x178A
    PUSH16 RP0 ; application-menu.c:828      PUSH16 RP0
.org 0x178C
    LDI16 RP0,0x0009 ; application-menu.c:829      LDI16 RP0,0x0009
.org 0x1790
    LDI R1,0x00 ; application-menu.c:830      LDI R1,0
.org 0x1793
    POP16 RP1 ; application-menu.c:831      POP16 RP1
.org 0x1795
    STX [RP1],R0 ; application-menu.c:832      STX [RP1],R0
.org 0x1797
    LDI16 RP0,0x0000 ; application-menu.c:834      LDI16 RP0,0x0000
.org 0x179B
    PUSH16 RP0 ; application-menu.c:835      PUSH16 RP0
.org 0x179D
    CALL 0x0F97 ; application-menu.c:836      CALL c_61686E385F706164
.org 0x17A0
    ADJSP +2 ; application-menu.c:837      ADJSP +2
.org 0x17A2
    STXI16 [RP3+4],RP0 ; application-menu.c:838      STXI16 [RP3+4],RP0
.org 0x17A5
    CALL 0x2127 ; application-menu.c:841      CALL c_61686E385F776169745F76626C616E6B
.org 0x17A8
    LDI16 RP0,0x0000 ; application-menu.c:842      LDI16 RP0,0x0000
.org 0x17AC
    PUSH16 RP0 ; application-menu.c:843      PUSH16 RP0
.org 0x17AE
    CALL 0x0F97 ; application-menu.c:844      CALL c_61686E385F706164
.org 0x17B1
    ADJSP +2 ; application-menu.c:845      ADJSP +2
.org 0x17B3
    STXI16 [RP3+2],RP0 ; application-menu.c:846      STXI16 [RP3+2],RP0
.org 0x17B6
    LDXI16 RP0,[RP3+2] ; application-menu.c:847      LDXI16 RP0,[RP3+2]
.org 0x17B9
    PUSH16 RP0 ; application-menu.c:848      PUSH16 RP0
.org 0x17BB
    LDXI16 RP0,[RP3+4] ; application-menu.c:849      LDXI16 RP0,[RP3+4]
.org 0x17BE
    NOT R0 ; application-menu.c:850      NOT R0
.org 0x17C0
    NOT R1 ; application-menu.c:851      NOT R1
.org 0x17C2
    MOV16 RP1,RP0 ; application-menu.c:852      MOV16 RP1,RP0
.org 0x17C4
    POP16 RP0 ; application-menu.c:853      POP16 RP0
.org 0x17C6
    AND R0,R2 ; application-menu.c:854      AND R0,R2
.org 0x17C8
    AND R1,R3 ; application-menu.c:855      AND R1,R3
.org 0x17CA
    STXI16 [RP3+6],RP0 ; application-menu.c:856      STXI16 [RP3+6],RP0
.org 0x17CD
    LDXI16 RP0,[RP3+2] ; application-menu.c:857      LDXI16 RP0,[RP3+2]
.org 0x17D0
    STXI16 [RP3+4],RP0 ; application-menu.c:858      STXI16 [RP3+4],RP0
.org 0x17D3
    LDXI16 RP0,[RP3+6] ; application-menu.c:860      LDXI16 RP0,[RP3+6]
.org 0x17D6
    LDI16 RP1,0x0004 ; application-menu.c:861      LDI16 RP1,0x0004
.org 0x17DA
    AND R0,R2 ; application-menu.c:862      AND R0,R2
.org 0x17DC
    AND R1,R3 ; application-menu.c:863      AND R1,R3
.org 0x17DE
    OR R0,R1 ; application-menu.c:864      OR R0,R1
.org 0x17E0
    BNE +3 ; application-menu.c:865      BNE +3
.org 0x17E2
    JMP 0x182C ; application-menu.c:866      JMP L_108
.org 0x17E5
    LDI16 RP0,0x0000 ; application-menu.c:868      LDI16 RP0,0x0000
.org 0x17E9
    ST16 [0x8132],RP0 ; application-menu.c:869      ST16 [g_in_folder_290+0],RP0
.org 0x17ED
    CALL 0x25E3 ; application-menu.c:870      CALL c_61686E385F66735F6D6F756E74
.org 0x17F0
    STXI16 [RP3+0],RP0 ; application-menu.c:871      STXI16 [RP3+0],RP0
.org 0x17F3
    LDXI16 RP0,[RP3+0] ; application-menu.c:872      LDXI16 RP0,[RP3+0]
.org 0x17F6
    OR R0,R1 ; application-menu.c:873      OR R0,R1
.org 0x17F8
    LDI16 RP0,0x0000 ; application-menu.c:874      LDI16 RP0,0
.org 0x17FC
    BNE +2 ; application-menu.c:875      BNE +2
.org 0x17FE
    INC16 RP0 ; application-menu.c:876      INC16 RP0
.org 0x1800
    OR R0,R1 ; application-menu.c:877      OR R0,R1
.org 0x1802
    BNE +3 ; application-menu.c:878      BNE +3
.org 0x1804
    JMP 0x180D ; application-menu.c:879      JMP L_111
.org 0x1807
    CALL 0x12DB ; application-menu.c:880      CALL fn_scan_40
.org 0x180A
    STXI16 [RP3+0],RP0 ; application-menu.c:881      STXI16 [RP3+0],RP0
.org 0x180D
    LDXI16 RP0,[RP3+0] ; application-menu.c:884      LDXI16 RP0,[RP3+0]
.org 0x1810
    OR R0,R1 ; application-menu.c:885      OR R0,R1
.org 0x1812
    BNE +3 ; application-menu.c:886      BNE +3
.org 0x1814
    JMP 0x181F ; application-menu.c:887      JMP L_113
.org 0x1817
    LDI16 RP0,0x0000 ; application-menu.c:888      LDI16 RP0,0x0000
.org 0x181B
    ST16 [0x812E],RP0 ; application-menu.c:889      ST16 [g_count_286+0],RP0
.org 0x181F
    LDXI16 RP0,[RP3+0] ; application-menu.c:891      LDXI16 RP0,[RP3+0]
.org 0x1822
    PUSH16 RP0 ; application-menu.c:892      PUSH16 RP0
.org 0x1824
    CALL 0x141A ; application-menu.c:893      CALL fn_draw_41
.org 0x1827
    ADJSP +2 ; application-menu.c:894      ADJSP +2
.org 0x1829
    JMP 0x1A55 ; application-menu.c:896      JMP L_109
.org 0x182C
    LDXI16 RP0,[RP3+6] ; application-menu.c:899      LDXI16 RP0,[RP3+6]
.org 0x182F
    LDI16 RP1,0x0001 ; application-menu.c:900      LDI16 RP1,0x0001
.org 0x1833
    AND R0,R2 ; application-menu.c:901      AND R0,R2
.org 0x1835
    AND R1,R3 ; application-menu.c:902      AND R1,R3
.org 0x1837
    OR R0,R1 ; application-menu.c:903      OR R0,R1
.org 0x1839
    BNE +3 ; application-menu.c:904      BNE +3
.org 0x183B
    JMP 0x1885 ; application-menu.c:905      JMP L_115
.org 0x183E
    LDI16 RP0,0x0000 ; application-menu.c:907      LDI16 RP0,0x0000
.org 0x1842
    ST16 [0x8132],RP0 ; application-menu.c:908      ST16 [g_in_folder_290+0],RP0
.org 0x1846
    CALL 0x25E3 ; application-menu.c:909      CALL c_61686E385F66735F6D6F756E74
.org 0x1849
    STXI16 [RP3+0],RP0 ; application-menu.c:910      STXI16 [RP3+0],RP0
.org 0x184C
    LDXI16 RP0,[RP3+0] ; application-menu.c:911      LDXI16 RP0,[RP3+0]
.org 0x184F
    OR R0,R1 ; application-menu.c:912      OR R0,R1
.org 0x1851
    LDI16 RP0,0x0000 ; application-menu.c:913      LDI16 RP0,0
.org 0x1855
    BNE +2 ; application-menu.c:914      BNE +2
.org 0x1857
    INC16 RP0 ; application-menu.c:915      INC16 RP0
.org 0x1859
    OR R0,R1 ; application-menu.c:916      OR R0,R1
.org 0x185B
    BNE +3 ; application-menu.c:917      BNE +3
.org 0x185D
    JMP 0x1866 ; application-menu.c:918      JMP L_118
.org 0x1860
    CALL 0x12DB ; application-menu.c:919      CALL fn_scan_40
.org 0x1863
    STXI16 [RP3+0],RP0 ; application-menu.c:920      STXI16 [RP3+0],RP0
.org 0x1866
    LDXI16 RP0,[RP3+0] ; application-menu.c:923      LDXI16 RP0,[RP3+0]
.org 0x1869
    OR R0,R1 ; application-menu.c:924      OR R0,R1
.org 0x186B
    BNE +3 ; application-menu.c:925      BNE +3
.org 0x186D
    JMP 0x1878 ; application-menu.c:926      JMP L_120
.org 0x1870
    LDI16 RP0,0x0000 ; application-menu.c:927      LDI16 RP0,0x0000
.org 0x1874
    ST16 [0x812E],RP0 ; application-menu.c:928      ST16 [g_count_286+0],RP0
.org 0x1878
    LDXI16 RP0,[RP3+0] ; application-menu.c:930      LDXI16 RP0,[RP3+0]
.org 0x187B
    PUSH16 RP0 ; application-menu.c:931      PUSH16 RP0
.org 0x187D
    CALL 0x141A ; application-menu.c:932      CALL fn_draw_41
.org 0x1880
    ADJSP +2 ; application-menu.c:933      ADJSP +2
.org 0x1882
    JMP 0x1A55 ; application-menu.c:935      JMP L_116
.org 0x1885
    LDXI16 RP0,[RP3+0] ; application-menu.c:938      LDXI16 RP0,[RP3+0]
.org 0x1888
    OR R0,R1 ; application-menu.c:939      OR R0,R1
.org 0x188A
    LDI16 RP0,0x0000 ; application-menu.c:940      LDI16 RP0,0
.org 0x188E
    BNE +2 ; application-menu.c:941      BNE +2
.org 0x1890
    INC16 RP0 ; application-menu.c:942      INC16 RP0
.org 0x1892
    OR R0,R1 ; application-menu.c:943      OR R0,R1
.org 0x1894
    BNE +3 ; application-menu.c:944      BNE +3
.org 0x1896
    JMP 0x18AA ; application-menu.c:945      JMP L_126
.org 0x1899
    LD16 RP0,[0x812E] ; application-menu.c:946      LD16 RP0,[g_count_286]
.org 0x189D
    OR R0,R1 ; application-menu.c:947      OR R0,R1
.org 0x189F
    LDI16 RP0,0x0000 ; application-menu.c:948      LDI16 RP0,0
.org 0x18A3
    BEQ +2 ; application-menu.c:949      BEQ +2
.org 0x18A5
    INC16 RP0 ; application-menu.c:950      INC16 RP0
.org 0x18A7
    JMP 0x18AE ; application-menu.c:951      JMP L_127
.org 0x18AA
    LDI16 RP0,0x0000 ; application-menu.c:953      LDI16 RP0,0
.org 0x18AE
    OR R0,R1 ; application-menu.c:955      OR R0,R1
.org 0x18B0
    BNE +3 ; application-menu.c:956      BNE +3
.org 0x18B2
    JMP 0x18CD ; application-menu.c:957      JMP L_124
.org 0x18B5
    LDXI16 RP0,[RP3+6] ; application-menu.c:958      LDXI16 RP0,[RP3+6]
.org 0x18B8
    LDI16 RP1,0x0030 ; application-menu.c:959      LDI16 RP1,0x0030
.org 0x18BC
    AND R0,R2 ; application-menu.c:960      AND R0,R2
.org 0x18BE
    AND R1,R3 ; application-menu.c:961      AND R1,R3
.org 0x18C0
    OR R0,R1 ; application-menu.c:962      OR R0,R1
.org 0x18C2
    LDI16 RP0,0x0000 ; application-menu.c:963      LDI16 RP0,0
.org 0x18C6
    BEQ +2 ; application-menu.c:964      BEQ +2
.org 0x18C8
    INC16 RP0 ; application-menu.c:965      INC16 RP0
.org 0x18CA
    JMP 0x18D1 ; application-menu.c:966      JMP L_125
.org 0x18CD
    LDI16 RP0,0x0000 ; application-menu.c:968      LDI16 RP0,0
.org 0x18D1
    OR R0,R1 ; application-menu.c:970      OR R0,R1
.org 0x18D3
    BNE +3 ; application-menu.c:971      BNE +3
.org 0x18D5
    JMP 0x193B ; application-menu.c:972      JMP L_122
.org 0x18D8
    LDXI16 RP0,[RP3+6] ; application-menu.c:974      LDXI16 RP0,[RP3+6]
.org 0x18DB
    LDI16 RP1,0x0010 ; application-menu.c:975      LDI16 RP1,0x0010
.org 0x18DF
    AND R0,R2 ; application-menu.c:976      AND R0,R2
.org 0x18E1
    AND R1,R3 ; application-menu.c:977      AND R1,R3
.org 0x18E3
    OR R0,R1 ; application-menu.c:978      OR R0,R1
.org 0x18E5
    BNE +3 ; application-menu.c:979      BNE +3
.org 0x18E7
    JMP 0x190B ; application-menu.c:980      JMP L_129
.org 0x18EA
    LD16 RP0,[0x8130] ; application-menu.c:981      LD16 RP0,[g_selected_288]
.org 0x18EE
    OR R0,R1 ; application-menu.c:982      OR R0,R1
.org 0x18F0
    BNE +3 ; application-menu.c:983      BNE +3
.org 0x18F2
    JMP 0x18FE ; application-menu.c:984      JMP L_131
.org 0x18F5
    LD16 RP0,[0x8130] ; application-menu.c:985      LD16 RP0,[g_selected_288]
.org 0x18F9
    DEC16 RP0 ; application-menu.c:986      DEC16 RP0
.org 0x18FB
    JMP 0x1904 ; application-menu.c:987      JMP L_132
.org 0x18FE
    LD16 RP0,[0x812E] ; application-menu.c:989      LD16 RP0,[g_count_286]
.org 0x1902
    DEC16 RP0 ; application-menu.c:990      DEC16 RP0
.org 0x1904
    ST16 [0x8130],RP0 ; application-menu.c:992      ST16 [g_selected_288+0],RP0
.org 0x1908
    JMP 0x192D ; application-menu.c:993      JMP L_130
.org 0x190B
    LD16 RP0,[0x8130] ; application-menu.c:996      LD16 RP0,[g_selected_288]
.org 0x190F
    INC16 RP0 ; application-menu.c:997      INC16 RP0
.org 0x1911
    LD16 RP1,[0x812E] ; application-menu.c:998      LD16 RP1,[g_count_286]
.org 0x1915
    CMP16 RP0,RP1 ; application-menu.c:999      CMP16 RP0,RP1
.org 0x1917
    BEQ +3 ; application-menu.c:1000      BEQ +3
.org 0x1919
    JMP 0x1923 ; application-menu.c:1001      JMP L_133
.org 0x191C
    LDI16 RP0,0x0000 ; application-menu.c:1002      LDI16 RP0,0x0000
.org 0x1920
    JMP 0x1929 ; application-menu.c:1003      JMP L_134
.org 0x1923
    LD16 RP0,[0x8130] ; application-menu.c:1005      LD16 RP0,[g_selected_288]
.org 0x1927
    INC16 RP0 ; application-menu.c:1006      INC16 RP0
.org 0x1929
    ST16 [0x8130],RP0 ; application-menu.c:1008      ST16 [g_selected_288+0],RP0
.org 0x192D
    LDI16 RP0,0x0000 ; application-menu.c:1011      LDI16 RP0,0x0000
.org 0x1931
    PUSH16 RP0 ; application-menu.c:1012      PUSH16 RP0
.org 0x1933
    CALL 0x141A ; application-menu.c:1013      CALL fn_draw_41
.org 0x1936
    ADJSP +2 ; application-menu.c:1014      ADJSP +2
.org 0x1938
    JMP 0x1A55 ; application-menu.c:1016      JMP L_123
.org 0x193B
    LD16 RP0,[0x812E] ; application-menu.c:1019      LD16 RP0,[g_count_286]
.org 0x193F
    OR R0,R1 ; application-menu.c:1020      OR R0,R1
.org 0x1941
    BNE +3 ; application-menu.c:1021      BNE +3
.org 0x1943
    JMP 0x195E ; application-menu.c:1022      JMP L_137
.org 0x1946
    LDXI16 RP0,[RP3+6] ; application-menu.c:1023      LDXI16 RP0,[RP3+6]
.org 0x1949
    LDI16 RP1,0x0108 ; application-menu.c:1024      LDI16 RP1,0x0108
.org 0x194D
    AND R0,R2 ; application-menu.c:1025      AND R0,R2
.org 0x194F
    AND R1,R3 ; application-menu.c:1026      AND R1,R3
.org 0x1951
    OR R0,R1 ; application-menu.c:1027      OR R0,R1
.org 0x1953
    LDI16 RP0,0x0000 ; application-menu.c:1028      LDI16 RP0,0
.org 0x1957
    BEQ +2 ; application-menu.c:1029      BEQ +2
.org 0x1959
    INC16 RP0 ; application-menu.c:1030      INC16 RP0
.org 0x195B
    JMP 0x1962 ; application-menu.c:1031      JMP L_138
.org 0x195E
    LDI16 RP0,0x0000 ; application-menu.c:1033      LDI16 RP0,0
.org 0x1962
    OR R0,R1 ; application-menu.c:1035      OR R0,R1
.org 0x1964
    BNE +3 ; application-menu.c:1036      BNE +3
.org 0x1966
    JMP 0x1A55 ; application-menu.c:1037      JMP L_135
.org 0x1969
    LDI16 RP0,0x8010 ; application-menu.c:1039      LDI16 RP0,g_items_0
.org 0x196D
    LD16 RP1,[0x8130] ; application-menu.c:1040      LD16 RP1,[g_selected_288]
.org 0x1971
    PUSH16 RP0 ; application-menu.c:1041      PUSH16 RP0
.org 0x1973
    MOV16 RP0,RP1 ; application-menu.c:1042      MOV16 RP0,RP1
.org 0x1975
    LDI16 RP1,0x0016 ; application-menu.c:1043      LDI16 RP1,22
.org 0x1979
    CALL 0x1A66 ; application-menu.c:1044      CALL __mul
.org 0x197C
    MOV16 RP1,RP0 ; application-menu.c:1045      MOV16 RP1,RP0
.org 0x197E
    POP16 RP0 ; application-menu.c:1046      POP16 RP0
.org 0x1980
    ADD16 RP0,RP1 ; application-menu.c:1047      ADD16 RP0,RP1
.org 0x1982
    LDI16 RP1,0x000D ; application-menu.c:1048      LDI16 RP1,13
.org 0x1986
    ADD16 RP0,RP1 ; application-menu.c:1049      ADD16 RP0,RP1
.org 0x1988
    LDX R0,[RP0] ; application-menu.c:1050      LDX R0,[RP0]
.org 0x198A
    LDI R1,0x00 ; application-menu.c:1051      LDI R1,0
.org 0x198D
    LDI16 RP1,0x0010 ; application-menu.c:1052      LDI16 RP1,0x0010
.org 0x1991
    AND R0,R2 ; application-menu.c:1053      AND R0,R2
.org 0x1993
    AND R1,R3 ; application-menu.c:1054      AND R1,R3
.org 0x1995
    OR R0,R1 ; application-menu.c:1055      OR R0,R1
.org 0x1997
    BNE +3 ; application-menu.c:1056      BNE +3
.org 0x1999
    JMP 0x1A04 ; application-menu.c:1057      JMP L_140
.org 0x199C
    LDI16 RP0,0x8118 ; application-menu.c:1059      LDI16 RP0,g_folder_264
.org 0x19A0
    PUSH16 RP0 ; application-menu.c:1060      PUSH16 RP0
.org 0x19A2
    LDI16 RP0,0x8010 ; application-menu.c:1061      LDI16 RP0,g_items_0
.org 0x19A6
    LD16 RP1,[0x8130] ; application-menu.c:1062      LD16 RP1,[g_selected_288]
.org 0x19AA
    PUSH16 RP0 ; application-menu.c:1063      PUSH16 RP0
.org 0x19AC
    MOV16 RP0,RP1 ; application-menu.c:1064      MOV16 RP0,RP1
.org 0x19AE
    LDI16 RP1,0x0016 ; application-menu.c:1065      LDI16 RP1,22
.org 0x19B2
    CALL 0x1A66 ; application-menu.c:1066      CALL __mul
.org 0x19B5
    MOV16 RP1,RP0 ; application-menu.c:1067      MOV16 RP1,RP0
.org 0x19B7
    POP16 RP0 ; application-menu.c:1068      POP16 RP0
.org 0x19B9
    ADD16 RP0,RP1 ; application-menu.c:1069      ADD16 RP0,RP1
.org 0x19BB
    MOV16 RP1,RP0 ; application-menu.c:1070      MOV16 RP1,RP0
.org 0x19BD
    POP16 RP0 ; application-menu.c:1071      POP16 RP0
.org 0x19BF
    PUSH16 RP0 ; application-menu.c:1072      PUSH16 RP0
.org 0x19C1
    PUSH16 RP3 ; application-menu.c:1073      PUSH16 RP3
.org 0x19C3
    LDI16 RP2,0x0016 ; application-menu.c:1074      LDI16 RP2,22
.org 0x19C7
    LDX R6,[RP1] ; application-menu.c:1076      LDX R6,[RP1]
.org 0x19C9
    STX [RP0],R6 ; application-menu.c:1077      STX [RP0],R6
.org 0x19CB
    INC16 RP0 ; application-menu.c:1078      INC16 RP0
.org 0x19CD
    INC16 RP1 ; application-menu.c:1079      INC16 RP1
.org 0x19CF
    DEC16 RP2 ; application-menu.c:1080      DEC16 RP2
.org 0x19D1
    BNE -12 ; application-menu.c:1081      BNE L_143
.org 0x19D3
    POP16 RP3 ; application-menu.c:1082      POP16 RP3
.org 0x19D5
    POP16 RP0 ; application-menu.c:1083      POP16 RP0
.org 0x19D7
    LDI16 RP0,0x0001 ; application-menu.c:1084      LDI16 RP0,0x0001
.org 0x19DB
    ST16 [0x8132],RP0 ; application-menu.c:1085      ST16 [g_in_folder_290+0],RP0
.org 0x19DF
    CALL 0x12DB ; application-menu.c:1086      CALL fn_scan_40
.org 0x19E2
    STXI16 [RP3+0],RP0 ; application-menu.c:1087      STXI16 [RP3+0],RP0
.org 0x19E5
    LDXI16 RP0,[RP3+0] ; application-menu.c:1088      LDXI16 RP0,[RP3+0]
.org 0x19E8
    OR R0,R1 ; application-menu.c:1089      OR R0,R1
.org 0x19EA
    BNE +3 ; application-menu.c:1090      BNE +3
.org 0x19EC
    JMP 0x19F7 ; application-menu.c:1091      JMP L_144
.org 0x19EF
    LDI16 RP0,0x0000 ; application-menu.c:1092      LDI16 RP0,0x0000
.org 0x19F3
    ST16 [0x812E],RP0 ; application-menu.c:1093      ST16 [g_count_286+0],RP0
.org 0x19F7
    LDXI16 RP0,[RP3+0] ; application-menu.c:1095      LDXI16 RP0,[RP3+0]
.org 0x19FA
    PUSH16 RP0 ; application-menu.c:1096      PUSH16 RP0
.org 0x19FC
    CALL 0x141A ; application-menu.c:1097      CALL fn_draw_41
.org 0x19FF
    ADJSP +2 ; application-menu.c:1098      ADJSP +2
.org 0x1A01
    JMP 0x1A55 ; application-menu.c:1100      JMP L_141
.org 0x1A04
    LDI16 RP0,0x0003 ; application-menu.c:1103      LDI16 RP0,0x0003
.org 0x1A08
    PUSH16 RP0 ; application-menu.c:1104      PUSH16 RP0
.org 0x1A0A
    LDI16 RP0,0x0016 ; application-menu.c:1105      LDI16 RP0,0x0016
.org 0x1A0E
    PUSH16 RP0 ; application-menu.c:1106      PUSH16 RP0
.org 0x1A10
    LDI16 RP0,0x0001 ; application-menu.c:1107      LDI16 RP0,0x0001
.org 0x1A14
    PUSH16 RP0 ; application-menu.c:1108      PUSH16 RP0
.org 0x1A16
    LDI16 RP0,0x1B83 ; application-menu.c:1109      LDI16 RP0,str_13
.org 0x1A1A
    PUSH16 RP0 ; application-menu.c:1110      PUSH16 RP0
.org 0x1A1C
    CALL 0x0F94 ; application-menu.c:1111      CALL c_61686E385F746578745F7772697465
.org 0x1A1F
    ADJSP +8 ; application-menu.c:1112      ADJSP +8
.org 0x1A21
    LDI16 RP0,0x8010 ; application-menu.c:1114      LDI16 RP0,g_items_0
.org 0x1A25
    LD16 RP1,[0x8130] ; application-menu.c:1115      LD16 RP1,[g_selected_288]
.org 0x1A29
    PUSH16 RP0 ; application-menu.c:1116      PUSH16 RP0
.org 0x1A2B
    MOV16 RP0,RP1 ; application-menu.c:1117      MOV16 RP0,RP1
.org 0x1A2D
    LDI16 RP1,0x0016 ; application-menu.c:1118      LDI16 RP1,22
.org 0x1A31
    CALL 0x1A66 ; application-menu.c:1119      CALL __mul
.org 0x1A34
    MOV16 RP1,RP0 ; application-menu.c:1120      MOV16 RP1,RP0
.org 0x1A36
    POP16 RP0 ; application-menu.c:1121      POP16 RP0
.org 0x1A38
    ADD16 RP0,RP1 ; application-menu.c:1122      ADD16 RP0,RP1
.org 0x1A3A
    PUSH16 RP0 ; application-menu.c:1123      PUSH16 RP0
.org 0x1A3C
    CALL 0x421C ; application-menu.c:1124      CALL c_61686E385F65786563
.org 0x1A3F
    ADJSP +2 ; application-menu.c:1125      ADJSP +2
.org 0x1A41
    STXI16 [RP3+0],RP0 ; application-menu.c:1126      STXI16 [RP3+0],RP0
.org 0x1A44
    LDXI16 RP0,[RP3+0] ; application-menu.c:1128      LDXI16 RP0,[RP3+0]
.org 0x1A47
    PUSH16 RP0 ; application-menu.c:1129      PUSH16 RP0
.org 0x1A49
    CALL 0x141A ; application-menu.c:1130      CALL fn_draw_41
.org 0x1A4C
    ADJSP +2 ; application-menu.c:1131      ADJSP +2
.org 0x1A4E
    LDI16 RP0,0x0000 ; application-menu.c:1133      LDI16 RP0,0x0000
.org 0x1A52
    STXI16 [RP3+0],RP0 ; application-menu.c:1134      STXI16 [RP3+0],RP0
.org 0x1A55
    JMP 0x17A5 ; application-menu.c:1145      JMP L_104
.org 0x1A58
    LDI16 RP0,0x0000 ; application-menu.c:1149      LDI16 RP0,0
.org 0x1A5C
    LDI16 RP1,0x000E ; application-menu.c:1151      LDI16 RP1,14
.org 0x1A60
    ADD16 RP3,RP1 ; application-menu.c:1152      ADD16 RP3,RP1
.org 0x1A62
    RET ; application-menu.c:1153      RET
.org 0x1A63
    HALT ; application-menu.c:1155      HALT
.org 0x1A64
    JR -3 ; application-menu.c:1156      JR __frame_fault
.org 0x1A66
    LDI16 RP2,0x0000 ; application-menu.c:1159      LDI16 RP2,0
.org 0x1A6A
    SHR R3 ; application-menu.c:1161      SHR R3
.org 0x1A6C
    RCR R2 ; application-menu.c:1162      RCR R2
.org 0x1A6E
    BCC +2 ; application-menu.c:1163      BCC __mul_next
.org 0x1A70
    ADD16 RP2,RP0 ; application-menu.c:1164      ADD16 RP2,RP0
.org 0x1A72
    ADD16 RP0,RP0 ; application-menu.c:1166      ADD16 RP0,RP0
.org 0x1A74
    TEST R3,R3 ; application-menu.c:1167      TEST R3,R3
.org 0x1A76
    BNE -14 ; application-menu.c:1168      BNE __mul_loop
.org 0x1A78
    TEST R2,R2 ; application-menu.c:1169      TEST R2,R2
.org 0x1A7A
    BNE -18 ; application-menu.c:1170      BNE __mul_loop
.org 0x1A7C
    MOV16 RP0,RP2 ; application-menu.c:1171      MOV16 RP0,RP2
.org 0x1A7E
    RET ; application-menu.c:1172      RET
.org 0x1A7F
    .byte 0x41,0x20,0x48,0x20,0x4E,0x20,0x2D,0x20,0x38,0x20,0x20,0x20,0x2F,0x20,0x20,0x20
.org 0x1A8F
    .byte 0x4C,0x20,0x41,0x20,0x55,0x20,0x4E,0x20,0x43,0x20,0x48,0x20,0x45,0x20,0x52,0x00
.org 0x1A9F
    .byte 0x46,0x41,0x54,0x33,0x32,0x20,0x41,0x50,0x50,0x4C,0x49,0x43,0x41,0x54,0x49,0x4F
.org 0x1AAF
    .byte 0x4E,0x20,0x4C,0x49,0x42,0x52,0x41,0x52,0x59,0x00
.org 0x1AB9
    .byte 0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D
.org 0x1AC9
    .byte 0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D
.org 0x1AD9
    .byte 0x2D,0x2D,0x00
.org 0x1ADC
    .byte 0x52,0x4F,0x4F,0x54,0x20,0x44,0x49,0x52,0x45,0x43,0x54,0x4F,0x52,0x59,0x00
.org 0x1AEB
    .byte 0x2D,0x00
.org 0x1AED
    .byte 0x44,0x49,0x52,0x00
.org 0x1AF1
    .byte 0x41,0x38,0x58,0x00
.org 0x1AF5
    .byte 0x4E,0x4F,0x20,0x41,0x50,0x50,0x4C,0x49,0x43,0x41,0x54,0x49,0x4F,0x4E,0x53,0x20
.org 0x1B05
    .byte 0x46,0x4F,0x55,0x4E,0x44,0x00
.org 0x1B0B
    .byte 0x4D,0x4F,0x52,0x45,0x20,0x45,0x4E,0x54,0x52,0x49,0x45,0x53,0x20,0x2D,0x20,0x55
.org 0x1B1B
    .byte 0x53,0x45,0x20,0x53,0x55,0x42,0x44,0x49,0x52,0x45,0x43,0x54,0x4F,0x52,0x49,0x45
.org 0x1B2B
    .byte 0x53,0x00
.org 0x1B2D
    .byte 0x45,0x52,0x52,0x4F,0x52,0x00
.org 0x1B33
    .byte 0x55,0x50,0x2F,0x44,0x4F,0x57,0x4E,0x20,0x53,0x45,0x4C,0x45,0x43,0x54,0x20,0x20
.org 0x1B43
    .byte 0x5A,0x2F,0x45,0x4E,0x54,0x45,0x52,0x20,0x4F,0x50,0x45,0x4E,0x00
.org 0x1B50
    .byte 0x58,0x20,0x42,0x41,0x43,0x4B,0x20,0x54,0x4F,0x20,0x52,0x4F,0x4F,0x54,0x20,0x20
.org 0x1B60
    .byte 0x54,0x41,0x42,0x20,0x52,0x45,0x53,0x43,0x41,0x4E,0x00
.org 0x1B6B
    .byte 0x4E,0x41,0x54,0x49,0x56,0x45,0x20,0x46,0x41,0x54,0x33,0x32,0x20,0x2F,0x20,0x42
.org 0x1B7B
    .byte 0x49,0x4F,0x53,0x20,0x31,0x2E,0x31,0x00
.org 0x1B83
    .byte 0x56,0x45,0x52,0x49,0x46,0x59,0x49,0x4E,0x47,0x20,0x41,0x4E,0x44,0x20,0x4C,0x4F
.org 0x1B93
    .byte 0x41,0x44,0x49,0x4E,0x47,0x2E,0x2E,0x2E,0x00
.org 0x1B9C
    RET ; ahn8_hal.c:20      RET
.org 0x1B9D
    LDI16 RP1,0x0008 ; ahn8_hal.c:24      LDI16 RP1,8
.org 0x1BA1
    SUB16 RP3,RP1 ; ahn8_hal.c:25      SUB16 RP3,RP1
.org 0x1BA3
    LDI16 RP1,0xA000 ; ahn8_hal.c:26      LDI16 RP1,0xA000
.org 0x1BA7
    CMP16 RP3,RP1 ; ahn8_hal.c:27      CMP16 RP3,RP1
.org 0x1BA9
    BHS +3 ; ahn8_hal.c:28      BHS +3
.org 0x1BAB
    JMP 0x25DF ; ahn8_hal.c:29      JMP __frame_fault
.org 0x1BAE
    LDS16 RP0,[SP+2] ; ahn8_hal.c:30      LDS16 RP0,[SP+2]
.org 0x1BB1
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:31      STXI16 [RP3+0],RP0
.org 0x1BB4
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:34      LDXI16 RP0,[RP3+0]
.org 0x1BB7
    LDI16 RP1,0x0007 ; ahn8_hal.c:35      LDI16 RP1,0x0007
.org 0x1BBB
    CMP16 RP0,RP1 ; ahn8_hal.c:36      CMP16 RP0,RP1
.org 0x1BBD
    BHI +3 ; ahn8_hal.c:37      BHI +3
.org 0x1BBF
    JMP 0x1BC9 ; ahn8_hal.c:38      JMP L_4
.org 0x1BC2
    LDI16 RP0,0x0082 ; ahn8_hal.c:39      LDI16 RP0,0x0082
.org 0x1BC6
    JMP 0x1BE7 ; ahn8_hal.c:40      JMP L_1
.org 0x1BC9
    LDI16 RP0,0xF100 ; ahn8_hal.c:43      LDI16 RP0,0xF100
.org 0x1BCD
    PUSH16 RP0 ; ahn8_hal.c:44      PUSH16 RP0
.org 0x1BCF
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:45      LDXI16 RP0,[RP3+0]
.org 0x1BD2
    LDI R1,0x00 ; ahn8_hal.c:46      LDI R1,0
.org 0x1BD5
    LDI R1,0x00 ; ahn8_hal.c:47      LDI R1,0
.org 0x1BD8
    POP16 RP1 ; ahn8_hal.c:48      POP16 RP1
.org 0x1BDA
    STX [RP1],R0 ; ahn8_hal.c:49      STX [RP1],R0
.org 0x1BDC
    LDI16 RP0,0x0000 ; ahn8_hal.c:50      LDI16 RP0,0x0000
.org 0x1BE0
    JMP 0x1BE7 ; ahn8_hal.c:51      JMP L_1
.org 0x1BE3
    LDI16 RP0,0x0000 ; ahn8_hal.c:53      LDI16 RP0,0
.org 0x1BE7
    LDI16 RP1,0x0008 ; ahn8_hal.c:55      LDI16 RP1,8
.org 0x1BEB
    ADD16 RP3,RP1 ; ahn8_hal.c:56      ADD16 RP3,RP1
.org 0x1BED
    RET ; ahn8_hal.c:57      RET
.org 0x1BEE
    LDI16 RP1,0x0008 ; ahn8_hal.c:61      LDI16 RP1,8
.org 0x1BF2
    SUB16 RP3,RP1 ; ahn8_hal.c:62      SUB16 RP3,RP1
.org 0x1BF4
    LDI16 RP1,0xA000 ; ahn8_hal.c:63      LDI16 RP1,0xA000
.org 0x1BF8
    CMP16 RP3,RP1 ; ahn8_hal.c:64      CMP16 RP3,RP1
.org 0x1BFA
    BHS +3 ; ahn8_hal.c:65      BHS +3
.org 0x1BFC
    JMP 0x25DF ; ahn8_hal.c:66      JMP __frame_fault
.org 0x1BFF
    LDS16 RP0,[SP+6] ; ahn8_hal.c:67      LDS16 RP0,[SP+6]
.org 0x1C02
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:68      STXI16 [RP3+0],RP0
.org 0x1C05
    LDS16 RP0,[SP+4] ; ahn8_hal.c:69      LDS16 RP0,[SP+4]
.org 0x1C08
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:70      STXI16 [RP3+2],RP0
.org 0x1C0B
    LDS16 RP0,[SP+2] ; ahn8_hal.c:71      LDS16 RP0,[SP+2]
.org 0x1C0E
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:72      STXI16 [RP3+4],RP0
.org 0x1C11
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:76      LDXI16 RP0,[RP3+4]
.org 0x1C14
    OR R0,R1 ; ahn8_hal.c:77      OR R0,R1
.org 0x1C16
    BNE +3 ; ahn8_hal.c:78      BNE +3
.org 0x1C18
    JMP 0x1C48 ; ahn8_hal.c:79      JMP L_12
.org 0x1C1B
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:80      LDXI16 RP0,[RP3+4]
.org 0x1C1E
    DEC16 RP0 ; ahn8_hal.c:81      DEC16 RP0
.org 0x1C20
    PUSH16 RP0 ; ahn8_hal.c:82      PUSH16 RP0
.org 0x1C22
    LDI16 RP0,0xFFFF ; ahn8_hal.c:83      LDI16 RP0,0xFFFF
.org 0x1C26
    LDXI16 RP1,[RP3+0] ; ahn8_hal.c:84      LDXI16 RP1,[RP3+0]
.org 0x1C29
    SUB16 RP0,RP1 ; ahn8_hal.c:85      SUB16 RP0,RP1
.org 0x1C2B
    MOV16 RP1,RP0 ; ahn8_hal.c:86      MOV16 RP1,RP0
.org 0x1C2D
    POP16 RP0 ; ahn8_hal.c:87      POP16 RP0
.org 0x1C2F
    CMP16 RP0,RP1 ; ahn8_hal.c:88      CMP16 RP0,RP1
.org 0x1C31
    LDI16 RP0,0x0001 ; ahn8_hal.c:89      LDI16 RP0,1
.org 0x1C35
    BHI +4 ; ahn8_hal.c:90      BHI +4
.org 0x1C37
    LDI16 RP0,0x0000 ; ahn8_hal.c:91      LDI16 RP0,0
.org 0x1C3B
    OR R0,R1 ; ahn8_hal.c:92      OR R0,R1
.org 0x1C3D
    LDI16 RP0,0x0000 ; ahn8_hal.c:93      LDI16 RP0,0
.org 0x1C41
    BEQ +2 ; ahn8_hal.c:94      BEQ +2
.org 0x1C43
    INC16 RP0 ; ahn8_hal.c:95      INC16 RP0
.org 0x1C45
    JMP 0x1C4C ; ahn8_hal.c:96      JMP L_13
.org 0x1C48
    LDI16 RP0,0x0000 ; ahn8_hal.c:98      LDI16 RP0,0
.org 0x1C4C
    OR R0,R1 ; ahn8_hal.c:100      OR R0,R1
.org 0x1C4E
    BNE +3 ; ahn8_hal.c:101      BNE +3
.org 0x1C50
    JMP 0x1C5A ; ahn8_hal.c:102      JMP L_10
.org 0x1C53
    LDI16 RP0,0x0082 ; ahn8_hal.c:103      LDI16 RP0,0x0082
.org 0x1C57
    JMP 0x1CA8 ; ahn8_hal.c:104      JMP L_6
.org 0x1C5A
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:107      LDXI16 RP0,[RP3+0]
.org 0x1C5D
    PUSH16 RP0 ; ahn8_hal.c:108      PUSH16 RP0
.org 0x1C5F
    CALL 0x251C ; ahn8_hal.c:109      CALL fn_vaddr_30
.org 0x1C62
    ADJSP +2 ; ahn8_hal.c:110      ADJSP +2
.org 0x1C64
    LDI16 RP0,0x0000 ; ahn8_hal.c:112      LDI16 RP0,0x0000
.org 0x1C68
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:113      STXI16 [RP3+6],RP0
.org 0x1C6B
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:115      LDXI16 RP0,[RP3+6]
.org 0x1C6E
    LDXI16 RP1,[RP3+4] ; ahn8_hal.c:116      LDXI16 RP1,[RP3+4]
.org 0x1C71
    CMP16 RP0,RP1 ; ahn8_hal.c:117      CMP16 RP0,RP1
.org 0x1C73
    BLO +3 ; ahn8_hal.c:118      BLO +3
.org 0x1C75
    JMP 0x1C9D ; ahn8_hal.c:119      JMP L_17
.org 0x1C78
    LDI16 RP0,0xF106 ; ahn8_hal.c:120      LDI16 RP0,0xF106
.org 0x1C7C
    PUSH16 RP0 ; ahn8_hal.c:121      PUSH16 RP0
.org 0x1C7E
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:122      LDXI16 RP0,[RP3+2]
.org 0x1C81
    LDXI16 RP1,[RP3+6] ; ahn8_hal.c:123      LDXI16 RP1,[RP3+6]
.org 0x1C84
    ADD16 RP0,RP1 ; ahn8_hal.c:124      ADD16 RP0,RP1
.org 0x1C86
    LDX R0,[RP0] ; ahn8_hal.c:125      LDX R0,[RP0]
.org 0x1C88
    LDI R1,0x00 ; ahn8_hal.c:126      LDI R1,0
.org 0x1C8B
    LDI R1,0x00 ; ahn8_hal.c:127      LDI R1,0
.org 0x1C8E
    POP16 RP1 ; ahn8_hal.c:128      POP16 RP1
.org 0x1C90
    STX [RP1],R0 ; ahn8_hal.c:129      STX [RP1],R0
.org 0x1C92
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:131      LDXI16 RP0,[RP3+6]
.org 0x1C95
    INC16 RP0 ; ahn8_hal.c:132      INC16 RP0
.org 0x1C97
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:133      STXI16 [RP3+6],RP0
.org 0x1C9A
    JMP 0x1C6B ; ahn8_hal.c:134      JMP L_15
.org 0x1C9D
    LDI16 RP0,0x0000 ; ahn8_hal.c:138      LDI16 RP0,0x0000
.org 0x1CA1
    JMP 0x1CA8 ; ahn8_hal.c:139      JMP L_6
.org 0x1CA4
    LDI16 RP0,0x0000 ; ahn8_hal.c:141      LDI16 RP0,0
.org 0x1CA8
    LDI16 RP1,0x0008 ; ahn8_hal.c:143      LDI16 RP1,8
.org 0x1CAC
    ADD16 RP3,RP1 ; ahn8_hal.c:144      ADD16 RP3,RP1
.org 0x1CAE
    RET ; ahn8_hal.c:145      RET
.org 0x1CAF
    LDI16 RP1,0x0008 ; ahn8_hal.c:149      LDI16 RP1,8
.org 0x1CB3
    SUB16 RP3,RP1 ; ahn8_hal.c:150      SUB16 RP3,RP1
.org 0x1CB5
    LDI16 RP1,0xA000 ; ahn8_hal.c:151      LDI16 RP1,0xA000
.org 0x1CB9
    CMP16 RP3,RP1 ; ahn8_hal.c:152      CMP16 RP3,RP1
.org 0x1CBB
    BHS +3 ; ahn8_hal.c:153      BHS +3
.org 0x1CBD
    JMP 0x25DF ; ahn8_hal.c:154      JMP __frame_fault
.org 0x1CC0
    LDS16 RP0,[SP+6] ; ahn8_hal.c:155      LDS16 RP0,[SP+6]
.org 0x1CC3
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:156      STXI16 [RP3+0],RP0
.org 0x1CC6
    LDS16 RP0,[SP+4] ; ahn8_hal.c:157      LDS16 RP0,[SP+4]
.org 0x1CC9
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:158      STXI16 [RP3+2],RP0
.org 0x1CCC
    LDS16 RP0,[SP+2] ; ahn8_hal.c:159      LDS16 RP0,[SP+2]
.org 0x1CCF
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:160      STXI16 [RP3+4],RP0
.org 0x1CD2
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:164      LDXI16 RP0,[RP3+4]
.org 0x1CD5
    OR R0,R1 ; ahn8_hal.c:165      OR R0,R1
.org 0x1CD7
    BNE +3 ; ahn8_hal.c:166      BNE +3
.org 0x1CD9
    JMP 0x1D09 ; ahn8_hal.c:167      JMP L_24
.org 0x1CDC
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:168      LDXI16 RP0,[RP3+4]
.org 0x1CDF
    DEC16 RP0 ; ahn8_hal.c:169      DEC16 RP0
.org 0x1CE1
    PUSH16 RP0 ; ahn8_hal.c:170      PUSH16 RP0
.org 0x1CE3
    LDI16 RP0,0xFFFF ; ahn8_hal.c:171      LDI16 RP0,0xFFFF
.org 0x1CE7
    LDXI16 RP1,[RP3+0] ; ahn8_hal.c:172      LDXI16 RP1,[RP3+0]
.org 0x1CEA
    SUB16 RP0,RP1 ; ahn8_hal.c:173      SUB16 RP0,RP1
.org 0x1CEC
    MOV16 RP1,RP0 ; ahn8_hal.c:174      MOV16 RP1,RP0
.org 0x1CEE
    POP16 RP0 ; ahn8_hal.c:175      POP16 RP0
.org 0x1CF0
    CMP16 RP0,RP1 ; ahn8_hal.c:176      CMP16 RP0,RP1
.org 0x1CF2
    LDI16 RP0,0x0001 ; ahn8_hal.c:177      LDI16 RP0,1
.org 0x1CF6
    BHI +4 ; ahn8_hal.c:178      BHI +4
.org 0x1CF8
    LDI16 RP0,0x0000 ; ahn8_hal.c:179      LDI16 RP0,0
.org 0x1CFC
    OR R0,R1 ; ahn8_hal.c:180      OR R0,R1
.org 0x1CFE
    LDI16 RP0,0x0000 ; ahn8_hal.c:181      LDI16 RP0,0
.org 0x1D02
    BEQ +2 ; ahn8_hal.c:182      BEQ +2
.org 0x1D04
    INC16 RP0 ; ahn8_hal.c:183      INC16 RP0
.org 0x1D06
    JMP 0x1D0D ; ahn8_hal.c:184      JMP L_25
.org 0x1D09
    LDI16 RP0,0x0000 ; ahn8_hal.c:186      LDI16 RP0,0
.org 0x1D0D
    OR R0,R1 ; ahn8_hal.c:188      OR R0,R1
.org 0x1D0F
    BNE +3 ; ahn8_hal.c:189      BNE +3
.org 0x1D11
    JMP 0x1D1B ; ahn8_hal.c:190      JMP L_22
.org 0x1D14
    LDI16 RP0,0x0082 ; ahn8_hal.c:191      LDI16 RP0,0x0082
.org 0x1D18
    JMP 0x1D69 ; ahn8_hal.c:192      JMP L_18
.org 0x1D1B
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:195      LDXI16 RP0,[RP3+0]
.org 0x1D1E
    PUSH16 RP0 ; ahn8_hal.c:196      PUSH16 RP0
.org 0x1D20
    CALL 0x251C ; ahn8_hal.c:197      CALL fn_vaddr_30
.org 0x1D23
    ADJSP +2 ; ahn8_hal.c:198      ADJSP +2
.org 0x1D25
    LDI16 RP0,0x0000 ; ahn8_hal.c:200      LDI16 RP0,0x0000
.org 0x1D29
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:201      STXI16 [RP3+6],RP0
.org 0x1D2C
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:203      LDXI16 RP0,[RP3+6]
.org 0x1D2F
    LDXI16 RP1,[RP3+4] ; ahn8_hal.c:204      LDXI16 RP1,[RP3+4]
.org 0x1D32
    CMP16 RP0,RP1 ; ahn8_hal.c:205      CMP16 RP0,RP1
.org 0x1D34
    BLO +3 ; ahn8_hal.c:206      BLO +3
.org 0x1D36
    JMP 0x1D5E ; ahn8_hal.c:207      JMP L_29
.org 0x1D39
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:208      LDXI16 RP0,[RP3+2]
.org 0x1D3C
    LDXI16 RP1,[RP3+6] ; ahn8_hal.c:209      LDXI16 RP1,[RP3+6]
.org 0x1D3F
    ADD16 RP0,RP1 ; ahn8_hal.c:210      ADD16 RP0,RP1
.org 0x1D41
    PUSH16 RP0 ; ahn8_hal.c:211      PUSH16 RP0
.org 0x1D43
    LDI16 RP0,0xF106 ; ahn8_hal.c:212      LDI16 RP0,0xF106
.org 0x1D47
    LDX R0,[RP0] ; ahn8_hal.c:213      LDX R0,[RP0]
.org 0x1D49
    LDI R1,0x00 ; ahn8_hal.c:214      LDI R1,0
.org 0x1D4C
    LDI R1,0x00 ; ahn8_hal.c:215      LDI R1,0
.org 0x1D4F
    POP16 RP1 ; ahn8_hal.c:216      POP16 RP1
.org 0x1D51
    STX [RP1],R0 ; ahn8_hal.c:217      STX [RP1],R0
.org 0x1D53
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:219      LDXI16 RP0,[RP3+6]
.org 0x1D56
    INC16 RP0 ; ahn8_hal.c:220      INC16 RP0
.org 0x1D58
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:221      STXI16 [RP3+6],RP0
.org 0x1D5B
    JMP 0x1D2C ; ahn8_hal.c:222      JMP L_27
.org 0x1D5E
    LDI16 RP0,0x0000 ; ahn8_hal.c:226      LDI16 RP0,0x0000
.org 0x1D62
    JMP 0x1D69 ; ahn8_hal.c:227      JMP L_18
.org 0x1D65
    LDI16 RP0,0x0000 ; ahn8_hal.c:229      LDI16 RP0,0
.org 0x1D69
    LDI16 RP1,0x0008 ; ahn8_hal.c:231      LDI16 RP1,8
.org 0x1D6D
    ADD16 RP3,RP1 ; ahn8_hal.c:232      ADD16 RP3,RP1
.org 0x1D6F
    RET ; ahn8_hal.c:233      RET
.org 0x1D70
    LDI16 RP1,0x0008 ; ahn8_hal.c:237      LDI16 RP1,8
.org 0x1D74
    SUB16 RP3,RP1 ; ahn8_hal.c:238      SUB16 RP3,RP1
.org 0x1D76
    LDI16 RP1,0xA000 ; ahn8_hal.c:239      LDI16 RP1,0xA000
.org 0x1D7A
    CMP16 RP3,RP1 ; ahn8_hal.c:240      CMP16 RP3,RP1
.org 0x1D7C
    BHS +3 ; ahn8_hal.c:241      BHS +3
.org 0x1D7E
    JMP 0x25DF ; ahn8_hal.c:242      JMP __frame_fault
.org 0x1D81
    LDS16 RP0,[SP+4] ; ahn8_hal.c:243      LDS16 RP0,[SP+4]
.org 0x1D84
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:244      STXI16 [RP3+0],RP0
.org 0x1D87
    LDS16 RP0,[SP+2] ; ahn8_hal.c:245      LDS16 RP0,[SP+2]
.org 0x1D8A
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:246      STXI16 [RP3+2],RP0
.org 0x1D8D
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:249      LDXI16 RP0,[RP3+0]
.org 0x1D90
    LDI16 RP1,0x00FF ; ahn8_hal.c:250      LDI16 RP1,0x00FF
.org 0x1D94
    CMP16 RP0,RP1 ; ahn8_hal.c:251      CMP16 RP0,RP1
.org 0x1D96
    BLS +3 ; ahn8_hal.c:252      BLS +3
.org 0x1D98
    JMP 0x1DBB ; ahn8_hal.c:253      JMP L_35
.org 0x1D9B
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:254      LDXI16 RP0,[RP3+2]
.org 0x1D9E
    LDI16 RP1,0x0FFF ; ahn8_hal.c:255      LDI16 RP1,0x0FFF
.org 0x1DA2
    CMP16 RP0,RP1 ; ahn8_hal.c:256      CMP16 RP0,RP1
.org 0x1DA4
    LDI16 RP0,0x0001 ; ahn8_hal.c:257      LDI16 RP0,1
.org 0x1DA8
    BHI +4 ; ahn8_hal.c:258      BHI +4
.org 0x1DAA
    LDI16 RP0,0x0000 ; ahn8_hal.c:259      LDI16 RP0,0
.org 0x1DAE
    OR R0,R1 ; ahn8_hal.c:260      OR R0,R1
.org 0x1DB0
    LDI16 RP0,0x0000 ; ahn8_hal.c:261      LDI16 RP0,0
.org 0x1DB4
    BEQ +2 ; ahn8_hal.c:262      BEQ +2
.org 0x1DB6
    INC16 RP0 ; ahn8_hal.c:263      INC16 RP0
.org 0x1DB8
    JMP 0x1DBF ; ahn8_hal.c:264      JMP L_36
.org 0x1DBB
    LDI16 RP0,0x0001 ; ahn8_hal.c:266      LDI16 RP0,1
.org 0x1DBF
    OR R0,R1 ; ahn8_hal.c:268      OR R0,R1
.org 0x1DC1
    BNE +3 ; ahn8_hal.c:269      BNE +3
.org 0x1DC3
    JMP 0x1DCD ; ahn8_hal.c:270      JMP L_33
.org 0x1DC6
    LDI16 RP0,0x0082 ; ahn8_hal.c:271      LDI16 RP0,0x0082
.org 0x1DCA
    JMP 0x1E50 ; ahn8_hal.c:272      JMP L_30
.org 0x1DCD
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:275      LDXI16 RP0,[RP3+0]
.org 0x1DD0
    SHL R0 ; ahn8_hal.c:276      SHL R0
.org 0x1DD2
    RCL R1 ; ahn8_hal.c:277      RCL R1
.org 0x1DD4
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:278      STXI16 [RP3+0],RP0
.org 0x1DD7
    LDI16 RP0,0xF110 ; ahn8_hal.c:280      LDI16 RP0,0xF110
.org 0x1DDB
    PUSH16 RP0 ; ahn8_hal.c:281      PUSH16 RP0
.org 0x1DDD
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:282      LDXI16 RP0,[RP3+0]
.org 0x1DE0
    LDI R1,0x00 ; ahn8_hal.c:283      LDI R1,0
.org 0x1DE3
    LDI R1,0x00 ; ahn8_hal.c:284      LDI R1,0
.org 0x1DE6
    POP16 RP1 ; ahn8_hal.c:285      POP16 RP1
.org 0x1DE8
    STX [RP1],R0 ; ahn8_hal.c:286      STX [RP1],R0
.org 0x1DEA
    LDI16 RP0,0xF111 ; ahn8_hal.c:288      LDI16 RP0,0xF111
.org 0x1DEE
    PUSH16 RP0 ; ahn8_hal.c:289      PUSH16 RP0
.org 0x1DF0
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:290      LDXI16 RP0,[RP3+0]
.org 0x1DF3
    LDI16 RP1,0x0008 ; ahn8_hal.c:291      LDI16 RP1,0x0008
.org 0x1DF7
    ANDI R2,0x0F ; ahn8_hal.c:292      ANDI R2,15
.org 0x1DFA
    BEQ +8 ; ahn8_hal.c:293      BEQ L_38
.org 0x1DFC
    SHR R1 ; ahn8_hal.c:295      SHR R1
.org 0x1DFE
    RCR R0 ; ahn8_hal.c:296      RCR R0
.org 0x1E00
    DEC R2 ; ahn8_hal.c:297      DEC R2
.org 0x1E02
    BNE -8 ; ahn8_hal.c:298      BNE L_37
.org 0x1E04
    LDI R1,0x00 ; ahn8_hal.c:300      LDI R1,0
.org 0x1E07
    LDI R1,0x00 ; ahn8_hal.c:301      LDI R1,0
.org 0x1E0A
    POP16 RP1 ; ahn8_hal.c:302      POP16 RP1
.org 0x1E0C
    STX [RP1],R0 ; ahn8_hal.c:303      STX [RP1],R0
.org 0x1E0E
    LDI16 RP0,0xF112 ; ahn8_hal.c:305      LDI16 RP0,0xF112
.org 0x1E12
    PUSH16 RP0 ; ahn8_hal.c:306      PUSH16 RP0
.org 0x1E14
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:307      LDXI16 RP0,[RP3+2]
.org 0x1E17
    LDI R1,0x00 ; ahn8_hal.c:308      LDI R1,0
.org 0x1E1A
    LDI R1,0x00 ; ahn8_hal.c:309      LDI R1,0
.org 0x1E1D
    POP16 RP1 ; ahn8_hal.c:310      POP16 RP1
.org 0x1E1F
    STX [RP1],R0 ; ahn8_hal.c:311      STX [RP1],R0
.org 0x1E21
    LDI16 RP0,0xF112 ; ahn8_hal.c:313      LDI16 RP0,0xF112
.org 0x1E25
    PUSH16 RP0 ; ahn8_hal.c:314      PUSH16 RP0
.org 0x1E27
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:315      LDXI16 RP0,[RP3+2]
.org 0x1E2A
    LDI16 RP1,0x0008 ; ahn8_hal.c:316      LDI16 RP1,0x0008
.org 0x1E2E
    ANDI R2,0x0F ; ahn8_hal.c:317      ANDI R2,15
.org 0x1E31
    BEQ +8 ; ahn8_hal.c:318      BEQ L_40
.org 0x1E33
    SHR R1 ; ahn8_hal.c:320      SHR R1
.org 0x1E35
    RCR R0 ; ahn8_hal.c:321      RCR R0
.org 0x1E37
    DEC R2 ; ahn8_hal.c:322      DEC R2
.org 0x1E39
    BNE -8 ; ahn8_hal.c:323      BNE L_39
.org 0x1E3B
    LDI R1,0x00 ; ahn8_hal.c:325      LDI R1,0
.org 0x1E3E
    LDI R1,0x00 ; ahn8_hal.c:326      LDI R1,0
.org 0x1E41
    POP16 RP1 ; ahn8_hal.c:327      POP16 RP1
.org 0x1E43
    STX [RP1],R0 ; ahn8_hal.c:328      STX [RP1],R0
.org 0x1E45
    LDI16 RP0,0x0000 ; ahn8_hal.c:330      LDI16 RP0,0x0000
.org 0x1E49
    JMP 0x1E50 ; ahn8_hal.c:331      JMP L_30
.org 0x1E4C
    LDI16 RP0,0x0000 ; ahn8_hal.c:333      LDI16 RP0,0
.org 0x1E50
    LDI16 RP1,0x0008 ; ahn8_hal.c:335      LDI16 RP1,8
.org 0x1E54
    ADD16 RP3,RP1 ; ahn8_hal.c:336      ADD16 RP3,RP1
.org 0x1E56
    RET ; ahn8_hal.c:337      RET
.org 0x1E57
    LDI16 RP1,0x0008 ; ahn8_hal.c:341      LDI16 RP1,8
.org 0x1E5B
    SUB16 RP3,RP1 ; ahn8_hal.c:342      SUB16 RP3,RP1
.org 0x1E5D
    LDI16 RP1,0xA000 ; ahn8_hal.c:343      LDI16 RP1,0xA000
.org 0x1E61
    CMP16 RP3,RP1 ; ahn8_hal.c:344      CMP16 RP3,RP1
.org 0x1E63
    BHS +3 ; ahn8_hal.c:345      BHS +3
.org 0x1E65
    JMP 0x25DF ; ahn8_hal.c:346      JMP __frame_fault
.org 0x1E68
    LDS16 RP0,[SP+6] ; ahn8_hal.c:347      LDS16 RP0,[SP+6]
.org 0x1E6B
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:348      STXI16 [RP3+0],RP0
.org 0x1E6E
    LDS16 RP0,[SP+4] ; ahn8_hal.c:349      LDS16 RP0,[SP+4]
.org 0x1E71
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:350      STXI16 [RP3+2],RP0
.org 0x1E74
    LDS16 RP0,[SP+2] ; ahn8_hal.c:351      LDS16 RP0,[SP+2]
.org 0x1E77
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:352      STXI16 [RP3+4],RP0
.org 0x1E7A
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:355      LDXI16 RP0,[RP3+0]
.org 0x1E7D
    LDI16 RP1,0x0040 ; ahn8_hal.c:356      LDI16 RP1,0x0040
.org 0x1E81
    CMP16 RP0,RP1 ; ahn8_hal.c:357      CMP16 RP0,RP1
.org 0x1E83
    BLO +3 ; ahn8_hal.c:358      BLO +3
.org 0x1E85
    JMP 0x1EA8 ; ahn8_hal.c:359      JMP L_46
.org 0x1E88
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:360      LDXI16 RP0,[RP3+2]
.org 0x1E8B
    LDI16 RP1,0x0040 ; ahn8_hal.c:361      LDI16 RP1,0x0040
.org 0x1E8F
    CMP16 RP0,RP1 ; ahn8_hal.c:362      CMP16 RP0,RP1
.org 0x1E91
    LDI16 RP0,0x0001 ; ahn8_hal.c:363      LDI16 RP0,1
.org 0x1E95
    BHS +4 ; ahn8_hal.c:364      BHS +4
.org 0x1E97
    LDI16 RP0,0x0000 ; ahn8_hal.c:365      LDI16 RP0,0
.org 0x1E9B
    OR R0,R1 ; ahn8_hal.c:366      OR R0,R1
.org 0x1E9D
    LDI16 RP0,0x0000 ; ahn8_hal.c:367      LDI16 RP0,0
.org 0x1EA1
    BEQ +2 ; ahn8_hal.c:368      BEQ +2
.org 0x1EA3
    INC16 RP0 ; ahn8_hal.c:369      INC16 RP0
.org 0x1EA5
    JMP 0x1EAC ; ahn8_hal.c:370      JMP L_47
.org 0x1EA8
    LDI16 RP0,0x0001 ; ahn8_hal.c:372      LDI16 RP0,1
.org 0x1EAC
    OR R0,R1 ; ahn8_hal.c:374      OR R0,R1
.org 0x1EAE
    BNE +3 ; ahn8_hal.c:375      BNE +3
.org 0x1EB0
    JMP 0x1EBA ; ahn8_hal.c:376      JMP L_44
.org 0x1EB3
    LDI16 RP0,0x0082 ; ahn8_hal.c:377      LDI16 RP0,0x0082
.org 0x1EB7
    JMP 0x1F05 ; ahn8_hal.c:378      JMP L_41
.org 0x1EBA
    LDI16 RP0,0xD600 ; ahn8_hal.c:381      LDI16 RP0,0xD600
.org 0x1EBE
    PUSH16 RP0 ; ahn8_hal.c:382      PUSH16 RP0
.org 0x1EC0
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:383      LDXI16 RP0,[RP3+2]
.org 0x1EC3
    LDI16 RP1,0x0007 ; ahn8_hal.c:384      LDI16 RP1,0x0007
.org 0x1EC7
    ANDI R2,0x0F ; ahn8_hal.c:385      ANDI R2,15
.org 0x1ECA
    BEQ +8 ; ahn8_hal.c:386      BEQ L_49
.org 0x1ECC
    SHL R0 ; ahn8_hal.c:388      SHL R0
.org 0x1ECE
    RCL R1 ; ahn8_hal.c:389      RCL R1
.org 0x1ED0
    DEC R2 ; ahn8_hal.c:390      DEC R2
.org 0x1ED2
    BNE -8 ; ahn8_hal.c:391      BNE L_48
.org 0x1ED4
    MOV16 RP1,RP0 ; ahn8_hal.c:393      MOV16 RP1,RP0
.org 0x1ED6
    POP16 RP0 ; ahn8_hal.c:394      POP16 RP0
.org 0x1ED8
    ADD16 RP0,RP1 ; ahn8_hal.c:395      ADD16 RP0,RP1
.org 0x1EDA
    PUSH16 RP0 ; ahn8_hal.c:396      PUSH16 RP0
.org 0x1EDC
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:397      LDXI16 RP0,[RP3+0]
.org 0x1EDF
    SHL R0 ; ahn8_hal.c:398      SHL R0
.org 0x1EE1
    RCL R1 ; ahn8_hal.c:399      RCL R1
.org 0x1EE3
    MOV16 RP1,RP0 ; ahn8_hal.c:400      MOV16 RP1,RP0
.org 0x1EE5
    POP16 RP0 ; ahn8_hal.c:401      POP16 RP0
.org 0x1EE7
    ADD16 RP0,RP1 ; ahn8_hal.c:402      ADD16 RP0,RP1
.org 0x1EE9
    PUSH16 RP0 ; ahn8_hal.c:403      PUSH16 RP0
.org 0x1EEB
    CALL 0x251C ; ahn8_hal.c:404      CALL fn_vaddr_30
.org 0x1EEE
    ADJSP +2 ; ahn8_hal.c:405      ADJSP +2
.org 0x1EF0
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:407      LDXI16 RP0,[RP3+4]
.org 0x1EF3
    PUSH16 RP0 ; ahn8_hal.c:408      PUSH16 RP0
.org 0x1EF5
    CALL 0x2586 ; ahn8_hal.c:409      CALL fn_vword_31
.org 0x1EF8
    ADJSP +2 ; ahn8_hal.c:410      ADJSP +2
.org 0x1EFA
    LDI16 RP0,0x0000 ; ahn8_hal.c:411      LDI16 RP0,0x0000
.org 0x1EFE
    JMP 0x1F05 ; ahn8_hal.c:412      JMP L_41
.org 0x1F01
    LDI16 RP0,0x0000 ; ahn8_hal.c:414      LDI16 RP0,0
.org 0x1F05
    LDI16 RP1,0x0008 ; ahn8_hal.c:416      LDI16 RP1,8
.org 0x1F09
    ADD16 RP3,RP1 ; ahn8_hal.c:417      ADD16 RP3,RP1
.org 0x1F0B
    RET ; ahn8_hal.c:418      RET
.org 0x1F0C
    LDI16 RP1,0x000A ; ahn8_hal.c:422      LDI16 RP1,10
.org 0x1F10
    SUB16 RP3,RP1 ; ahn8_hal.c:423      SUB16 RP3,RP1
.org 0x1F12
    LDI16 RP1,0xA000 ; ahn8_hal.c:424      LDI16 RP1,0xA000
.org 0x1F16
    CMP16 RP3,RP1 ; ahn8_hal.c:425      CMP16 RP3,RP1
.org 0x1F18
    BHS +3 ; ahn8_hal.c:426      BHS +3
.org 0x1F1A
    JMP 0x25DF ; ahn8_hal.c:427      JMP __frame_fault
.org 0x1F1D
    LDS16 RP0,[SP+10] ; ahn8_hal.c:428      LDS16 RP0,[SP+10]
.org 0x1F20
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:429      STXI16 [RP3+0],RP0
.org 0x1F23
    LDS16 RP0,[SP+8] ; ahn8_hal.c:430      LDS16 RP0,[SP+8]
.org 0x1F26
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:431      STXI16 [RP3+2],RP0
.org 0x1F29
    LDS16 RP0,[SP+6] ; ahn8_hal.c:432      LDS16 RP0,[SP+6]
.org 0x1F2C
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:433      STXI16 [RP3+4],RP0
.org 0x1F2F
    LDS16 RP0,[SP+4] ; ahn8_hal.c:434      LDS16 RP0,[SP+4]
.org 0x1F32
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:435      STXI16 [RP3+6],RP0
.org 0x1F35
    LDS16 RP0,[SP+2] ; ahn8_hal.c:436      LDS16 RP0,[SP+2]
.org 0x1F38
    STXI16 [RP3+8],RP0 ; ahn8_hal.c:437      STXI16 [RP3+8],RP0
.org 0x1F3B
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:440      LDXI16 RP0,[RP3+0]
.org 0x1F3E
    LDI16 RP1,0x0040 ; ahn8_hal.c:441      LDI16 RP1,0x0040
.org 0x1F42
    CMP16 RP0,RP1 ; ahn8_hal.c:442      CMP16 RP0,RP1
.org 0x1F44
    BLO +3 ; ahn8_hal.c:443      BLO +3
.org 0x1F46
    JMP 0x1F69 ; ahn8_hal.c:444      JMP L_55
.org 0x1F49
    LDXI16 RP0,[RP3+8] ; ahn8_hal.c:445      LDXI16 RP0,[RP3+8]
.org 0x1F4C
    LDI16 RP1,0x0003 ; ahn8_hal.c:446      LDI16 RP1,0x0003
.org 0x1F50
    CMP16 RP0,RP1 ; ahn8_hal.c:447      CMP16 RP0,RP1
.org 0x1F52
    LDI16 RP0,0x0001 ; ahn8_hal.c:448      LDI16 RP0,1
.org 0x1F56
    BHI +4 ; ahn8_hal.c:449      BHI +4
.org 0x1F58
    LDI16 RP0,0x0000 ; ahn8_hal.c:450      LDI16 RP0,0
.org 0x1F5C
    OR R0,R1 ; ahn8_hal.c:451      OR R0,R1
.org 0x1F5E
    LDI16 RP0,0x0000 ; ahn8_hal.c:452      LDI16 RP0,0
.org 0x1F62
    BEQ +2 ; ahn8_hal.c:453      BEQ +2
.org 0x1F64
    INC16 RP0 ; ahn8_hal.c:454      INC16 RP0
.org 0x1F66
    JMP 0x1F6D ; ahn8_hal.c:455      JMP L_56
.org 0x1F69
    LDI16 RP0,0x0001 ; ahn8_hal.c:457      LDI16 RP0,1
.org 0x1F6D
    OR R0,R1 ; ahn8_hal.c:459      OR R0,R1
.org 0x1F6F
    BNE +3 ; ahn8_hal.c:460      BNE +3
.org 0x1F71
    JMP 0x1F7B ; ahn8_hal.c:461      JMP L_53
.org 0x1F74
    LDI16 RP0,0x0082 ; ahn8_hal.c:462      LDI16 RP0,0x0082
.org 0x1F78
    JMP 0x1FEA ; ahn8_hal.c:463      JMP L_50
.org 0x1F7B
    LDI16 RP0,0xF600 ; ahn8_hal.c:466      LDI16 RP0,0xF600
.org 0x1F7F
    PUSH16 RP0 ; ahn8_hal.c:467      PUSH16 RP0
.org 0x1F81
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:468      LDXI16 RP0,[RP3+0]
.org 0x1F84
    SHL R0 ; ahn8_hal.c:469      SHL R0
.org 0x1F86
    RCL R1 ; ahn8_hal.c:470      RCL R1
.org 0x1F88
    SHL R0 ; ahn8_hal.c:471      SHL R0
.org 0x1F8A
    RCL R1 ; ahn8_hal.c:472      RCL R1
.org 0x1F8C
    SHL R0 ; ahn8_hal.c:473      SHL R0
.org 0x1F8E
    RCL R1 ; ahn8_hal.c:474      RCL R1
.org 0x1F90
    MOV16 RP1,RP0 ; ahn8_hal.c:475      MOV16 RP1,RP0
.org 0x1F92
    POP16 RP0 ; ahn8_hal.c:476      POP16 RP0
.org 0x1F94
    ADD16 RP0,RP1 ; ahn8_hal.c:477      ADD16 RP0,RP1
.org 0x1F96
    PUSH16 RP0 ; ahn8_hal.c:478      PUSH16 RP0
.org 0x1F98
    CALL 0x251C ; ahn8_hal.c:479      CALL fn_vaddr_30
.org 0x1F9B
    ADJSP +2 ; ahn8_hal.c:480      ADJSP +2
.org 0x1F9D
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:481      LDXI16 RP0,[RP3+2]
.org 0x1FA0
    PUSH16 RP0 ; ahn8_hal.c:482      PUSH16 RP0
.org 0x1FA2
    CALL 0x2586 ; ahn8_hal.c:483      CALL fn_vword_31
.org 0x1FA5
    ADJSP +2 ; ahn8_hal.c:484      ADJSP +2
.org 0x1FA7
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:485      LDXI16 RP0,[RP3+4]
.org 0x1FAA
    PUSH16 RP0 ; ahn8_hal.c:486      PUSH16 RP0
.org 0x1FAC
    CALL 0x2586 ; ahn8_hal.c:487      CALL fn_vword_31
.org 0x1FAF
    ADJSP +2 ; ahn8_hal.c:488      ADJSP +2
.org 0x1FB1
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:490      LDXI16 RP0,[RP3+6]
.org 0x1FB4
    PUSH16 RP0 ; ahn8_hal.c:491      PUSH16 RP0
.org 0x1FB6
    CALL 0x2586 ; ahn8_hal.c:492      CALL fn_vword_31
.org 0x1FB9
    ADJSP +2 ; ahn8_hal.c:493      ADJSP +2
.org 0x1FBB
    LDI16 RP0,0xF106 ; ahn8_hal.c:494      LDI16 RP0,0xF106
.org 0x1FBF
    PUSH16 RP0 ; ahn8_hal.c:495      PUSH16 RP0
.org 0x1FC1
    LDXI16 RP0,[RP3+8] ; ahn8_hal.c:496      LDXI16 RP0,[RP3+8]
.org 0x1FC4
    LDI R1,0x00 ; ahn8_hal.c:497      LDI R1,0
.org 0x1FC7
    LDI R1,0x00 ; ahn8_hal.c:498      LDI R1,0
.org 0x1FCA
    POP16 RP1 ; ahn8_hal.c:499      POP16 RP1
.org 0x1FCC
    STX [RP1],R0 ; ahn8_hal.c:500      STX [RP1],R0
.org 0x1FCE
    LDI16 RP0,0xF106 ; ahn8_hal.c:501      LDI16 RP0,0xF106
.org 0x1FD2
    PUSH16 RP0 ; ahn8_hal.c:502      PUSH16 RP0
.org 0x1FD4
    LDI16 RP0,0x0000 ; ahn8_hal.c:503      LDI16 RP0,0x0000
.org 0x1FD8
    LDI R1,0x00 ; ahn8_hal.c:504      LDI R1,0
.org 0x1FDB
    POP16 RP1 ; ahn8_hal.c:505      POP16 RP1
.org 0x1FDD
    STX [RP1],R0 ; ahn8_hal.c:506      STX [RP1],R0
.org 0x1FDF
    LDI16 RP0,0x0000 ; ahn8_hal.c:508      LDI16 RP0,0x0000
.org 0x1FE3
    JMP 0x1FEA ; ahn8_hal.c:509      JMP L_50
.org 0x1FE6
    LDI16 RP0,0x0000 ; ahn8_hal.c:511      LDI16 RP0,0
.org 0x1FEA
    LDI16 RP1,0x000A ; ahn8_hal.c:513      LDI16 RP1,10
.org 0x1FEE
    ADD16 RP3,RP1 ; ahn8_hal.c:514      ADD16 RP3,RP1
.org 0x1FF0
    RET ; ahn8_hal.c:515      RET
.org 0x1FF1
    LDI16 RP1,0x0008 ; ahn8_hal.c:519      LDI16 RP1,8
.org 0x1FF5
    SUB16 RP3,RP1 ; ahn8_hal.c:520      SUB16 RP3,RP1
.org 0x1FF7
    LDI16 RP1,0xA000 ; ahn8_hal.c:521      LDI16 RP1,0xA000
.org 0x1FFB
    CMP16 RP3,RP1 ; ahn8_hal.c:522      CMP16 RP3,RP1
.org 0x1FFD
    BHS +3 ; ahn8_hal.c:523      BHS +3
.org 0x1FFF
    JMP 0x25DF ; ahn8_hal.c:524      JMP __frame_fault
.org 0x2002
    LDS16 RP0,[SP+4] ; ahn8_hal.c:525      LDS16 RP0,[SP+4]
.org 0x2005
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:526      STXI16 [RP3+0],RP0
.org 0x2008
    LDS16 RP0,[SP+2] ; ahn8_hal.c:527      LDS16 RP0,[SP+2]
.org 0x200B
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:528      STXI16 [RP3+2],RP0
.org 0x200E
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:531      LDXI16 RP0,[RP3+0]
.org 0x2011
    LDI16 RP1,0x0200 ; ahn8_hal.c:532      LDI16 RP1,0x0200
.org 0x2015
    CMP16 RP0,RP1 ; ahn8_hal.c:533      CMP16 RP0,RP1
.org 0x2017
    BLO +3 ; ahn8_hal.c:534      BLO +3
.org 0x2019
    JMP 0x203C ; ahn8_hal.c:535      JMP L_62
.org 0x201C
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:536      LDXI16 RP0,[RP3+2]
.org 0x201F
    LDI16 RP1,0x0200 ; ahn8_hal.c:537      LDI16 RP1,0x0200
.org 0x2023
    CMP16 RP0,RP1 ; ahn8_hal.c:538      CMP16 RP0,RP1
.org 0x2025
    LDI16 RP0,0x0001 ; ahn8_hal.c:539      LDI16 RP0,1
.org 0x2029
    BHS +4 ; ahn8_hal.c:540      BHS +4
.org 0x202B
    LDI16 RP0,0x0000 ; ahn8_hal.c:541      LDI16 RP0,0
.org 0x202F
    OR R0,R1 ; ahn8_hal.c:542      OR R0,R1
.org 0x2031
    LDI16 RP0,0x0000 ; ahn8_hal.c:543      LDI16 RP0,0
.org 0x2035
    BEQ +2 ; ahn8_hal.c:544      BEQ +2
.org 0x2037
    INC16 RP0 ; ahn8_hal.c:545      INC16 RP0
.org 0x2039
    JMP 0x2040 ; ahn8_hal.c:546      JMP L_63
.org 0x203C
    LDI16 RP0,0x0001 ; ahn8_hal.c:548      LDI16 RP0,1
.org 0x2040
    OR R0,R1 ; ahn8_hal.c:550      OR R0,R1
.org 0x2042
    BNE +3 ; ahn8_hal.c:551      BNE +3
.org 0x2044
    JMP 0x204E ; ahn8_hal.c:552      JMP L_60
.org 0x2047
    LDI16 RP0,0x0082 ; ahn8_hal.c:553      LDI16 RP0,0x0082
.org 0x204B
    JMP 0x20C7 ; ahn8_hal.c:554      JMP L_57
.org 0x204E
    LDI16 RP0,0xF108 ; ahn8_hal.c:557      LDI16 RP0,0xF108
.org 0x2052
    PUSH16 RP0 ; ahn8_hal.c:558      PUSH16 RP0
.org 0x2054
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:559      LDXI16 RP0,[RP3+0]
.org 0x2057
    LDI R1,0x00 ; ahn8_hal.c:560      LDI R1,0
.org 0x205A
    LDI R1,0x00 ; ahn8_hal.c:561      LDI R1,0
.org 0x205D
    POP16 RP1 ; ahn8_hal.c:562      POP16 RP1
.org 0x205F
    STX [RP1],R0 ; ahn8_hal.c:563      STX [RP1],R0
.org 0x2061
    LDI16 RP0,0xF109 ; ahn8_hal.c:565      LDI16 RP0,0xF109
.org 0x2065
    PUSH16 RP0 ; ahn8_hal.c:566      PUSH16 RP0
.org 0x2067
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:567      LDXI16 RP0,[RP3+0]
.org 0x206A
    LDI16 RP1,0x0008 ; ahn8_hal.c:568      LDI16 RP1,0x0008
.org 0x206E
    ANDI R2,0x0F ; ahn8_hal.c:569      ANDI R2,15
.org 0x2071
    BEQ +8 ; ahn8_hal.c:570      BEQ L_65
.org 0x2073
    SHR R1 ; ahn8_hal.c:572      SHR R1
.org 0x2075
    RCR R0 ; ahn8_hal.c:573      RCR R0
.org 0x2077
    DEC R2 ; ahn8_hal.c:574      DEC R2
.org 0x2079
    BNE -8 ; ahn8_hal.c:575      BNE L_64
.org 0x207B
    LDI R1,0x00 ; ahn8_hal.c:577      LDI R1,0
.org 0x207E
    LDI R1,0x00 ; ahn8_hal.c:578      LDI R1,0
.org 0x2081
    POP16 RP1 ; ahn8_hal.c:579      POP16 RP1
.org 0x2083
    STX [RP1],R0 ; ahn8_hal.c:580      STX [RP1],R0
.org 0x2085
    LDI16 RP0,0xF10A ; ahn8_hal.c:582      LDI16 RP0,0xF10A
.org 0x2089
    PUSH16 RP0 ; ahn8_hal.c:583      PUSH16 RP0
.org 0x208B
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:584      LDXI16 RP0,[RP3+2]
.org 0x208E
    LDI R1,0x00 ; ahn8_hal.c:585      LDI R1,0
.org 0x2091
    LDI R1,0x00 ; ahn8_hal.c:586      LDI R1,0
.org 0x2094
    POP16 RP1 ; ahn8_hal.c:587      POP16 RP1
.org 0x2096
    STX [RP1],R0 ; ahn8_hal.c:588      STX [RP1],R0
.org 0x2098
    LDI16 RP0,0xF10B ; ahn8_hal.c:590      LDI16 RP0,0xF10B
.org 0x209C
    PUSH16 RP0 ; ahn8_hal.c:591      PUSH16 RP0
.org 0x209E
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:592      LDXI16 RP0,[RP3+2]
.org 0x20A1
    LDI16 RP1,0x0008 ; ahn8_hal.c:593      LDI16 RP1,0x0008
.org 0x20A5
    ANDI R2,0x0F ; ahn8_hal.c:594      ANDI R2,15
.org 0x20A8
    BEQ +8 ; ahn8_hal.c:595      BEQ L_67
.org 0x20AA
    SHR R1 ; ahn8_hal.c:597      SHR R1
.org 0x20AC
    RCR R0 ; ahn8_hal.c:598      RCR R0
.org 0x20AE
    DEC R2 ; ahn8_hal.c:599      DEC R2
.org 0x20B0
    BNE -8 ; ahn8_hal.c:600      BNE L_66
.org 0x20B2
    LDI R1,0x00 ; ahn8_hal.c:602      LDI R1,0
.org 0x20B5
    LDI R1,0x00 ; ahn8_hal.c:603      LDI R1,0
.org 0x20B8
    POP16 RP1 ; ahn8_hal.c:604      POP16 RP1
.org 0x20BA
    STX [RP1],R0 ; ahn8_hal.c:605      STX [RP1],R0
.org 0x20BC
    LDI16 RP0,0x0000 ; ahn8_hal.c:607      LDI16 RP0,0x0000
.org 0x20C0
    JMP 0x20C7 ; ahn8_hal.c:608      JMP L_57
.org 0x20C3
    LDI16 RP0,0x0000 ; ahn8_hal.c:610      LDI16 RP0,0
.org 0x20C7
    LDI16 RP1,0x0008 ; ahn8_hal.c:612      LDI16 RP1,8
.org 0x20CB
    ADD16 RP3,RP1 ; ahn8_hal.c:613      ADD16 RP3,RP1
.org 0x20CD
    RET ; ahn8_hal.c:614      RET
.org 0x20CE
    LDI16 RP1,0x0008 ; ahn8_hal.c:618      LDI16 RP1,8
.org 0x20D2
    SUB16 RP3,RP1 ; ahn8_hal.c:619      SUB16 RP3,RP1
.org 0x20D4
    LDI16 RP1,0xA000 ; ahn8_hal.c:620      LDI16 RP1,0xA000
.org 0x20D8
    CMP16 RP3,RP1 ; ahn8_hal.c:621      CMP16 RP3,RP1
.org 0x20DA
    BHS +3 ; ahn8_hal.c:622      BHS +3
.org 0x20DC
    JMP 0x25DF ; ahn8_hal.c:623      JMP __frame_fault
.org 0x20DF
    LDS16 RP0,[SP+2] ; ahn8_hal.c:624      LDS16 RP0,[SP+2]
.org 0x20E2
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:625      STXI16 [RP3+0],RP0
.org 0x20E5
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:629      LDXI16 RP0,[RP3+0]
.org 0x20E8
    LDI16 RP1,0x7FFF ; ahn8_hal.c:630      LDI16 RP1,0x7FFF
.org 0x20EC
    CMP16 RP0,RP1 ; ahn8_hal.c:631      CMP16 RP0,RP1
.org 0x20EE
    BHI +3 ; ahn8_hal.c:632      BHI +3
.org 0x20F0
    JMP 0x20FA ; ahn8_hal.c:633      JMP L_72
.org 0x20F3
    LDI16 RP0,0x0082 ; ahn8_hal.c:634      LDI16 RP0,0x0082
.org 0x20F7
    JMP 0x2120 ; ahn8_hal.c:635      JMP L_68
.org 0x20FA
    CALL 0x0F9D ; ahn8_hal.c:638      CALL c_61686E385F6D696C6C6973
.org 0x20FD
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:639      STXI16 [RP3+2],RP0
.org 0x2100
    CALL 0x0F9D ; ahn8_hal.c:642      CALL c_61686E385F6D696C6C6973
.org 0x2103
    LDXI16 RP1,[RP3+2] ; ahn8_hal.c:643      LDXI16 RP1,[RP3+2]
.org 0x2106
    SUB16 RP0,RP1 ; ahn8_hal.c:644      SUB16 RP0,RP1
.org 0x2108
    LDXI16 RP1,[RP3+0] ; ahn8_hal.c:645      LDXI16 RP1,[RP3+0]
.org 0x210B
    CMP16 RP0,RP1 ; ahn8_hal.c:646      CMP16 RP0,RP1
.org 0x210D
    BLO +3 ; ahn8_hal.c:647      BLO +3
.org 0x210F
    JMP 0x2115 ; ahn8_hal.c:648      JMP L_77
.org 0x2112
    JMP 0x2100 ; ahn8_hal.c:651      JMP L_75
.org 0x2115
    LDI16 RP0,0x0000 ; ahn8_hal.c:655      LDI16 RP0,0x0000
.org 0x2119
    JMP 0x2120 ; ahn8_hal.c:656      JMP L_68
.org 0x211C
    LDI16 RP0,0x0000 ; ahn8_hal.c:658      LDI16 RP0,0
.org 0x2120
    LDI16 RP1,0x0008 ; ahn8_hal.c:660      LDI16 RP1,8
.org 0x2124
    ADD16 RP3,RP1 ; ahn8_hal.c:661      ADD16 RP3,RP1
.org 0x2126
    RET ; ahn8_hal.c:662      RET
.org 0x2127
    LDI16 RP1,0x0008 ; ahn8_hal.c:666      LDI16 RP1,8
.org 0x212B
    SUB16 RP3,RP1 ; ahn8_hal.c:667      SUB16 RP3,RP1
.org 0x212D
    LDI16 RP1,0xA000 ; ahn8_hal.c:668      LDI16 RP1,0xA000
.org 0x2131
    CMP16 RP3,RP1 ; ahn8_hal.c:669      CMP16 RP3,RP1
.org 0x2133
    BHS +3 ; ahn8_hal.c:670      BHS +3
.org 0x2135
    JMP 0x25DF ; ahn8_hal.c:671      JMP __frame_fault
.org 0x2138
    CALL 0x0F9D ; ahn8_hal.c:674      CALL c_61686E385F6D696C6C6973
.org 0x213B
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:675      STXI16 [RP3+0],RP0
.org 0x213E
    LDI16 RP0,0xF101 ; ahn8_hal.c:679      LDI16 RP0,0xF101
.org 0x2142
    LDX R0,[RP0] ; ahn8_hal.c:680      LDX R0,[RP0]
.org 0x2144
    LDI R1,0x00 ; ahn8_hal.c:681      LDI R1,0
.org 0x2147
    LDI16 RP1,0x0001 ; ahn8_hal.c:682      LDI16 RP1,0x0001
.org 0x214B
    AND R0,R2 ; ahn8_hal.c:683      AND R0,R2
.org 0x214D
    AND R1,R3 ; ahn8_hal.c:684      AND R1,R3
.org 0x214F
    OR R0,R1 ; ahn8_hal.c:685      OR R0,R1
.org 0x2151
    BNE +3 ; ahn8_hal.c:686      BNE +3
.org 0x2153
    JMP 0x2173 ; ahn8_hal.c:687      JMP L_86
.org 0x2156
    CALL 0x0F9D ; ahn8_hal.c:689      CALL c_61686E385F6D696C6C6973
.org 0x2159
    LDXI16 RP1,[RP3+0] ; ahn8_hal.c:690      LDXI16 RP1,[RP3+0]
.org 0x215C
    SUB16 RP0,RP1 ; ahn8_hal.c:691      SUB16 RP0,RP1
.org 0x215E
    LDI16 RP1,0x0064 ; ahn8_hal.c:692      LDI16 RP1,0x0064
.org 0x2162
    CMP16 RP0,RP1 ; ahn8_hal.c:693      CMP16 RP0,RP1
.org 0x2164
    BHS +3 ; ahn8_hal.c:694      BHS +3
.org 0x2166
    JMP 0x2170 ; ahn8_hal.c:695      JMP L_87
.org 0x2169
    LDI16 RP0,0x0080 ; ahn8_hal.c:696      LDI16 RP0,0x0080
.org 0x216D
    JMP 0x21BD ; ahn8_hal.c:697      JMP L_79
.org 0x2170
    JMP 0x213E ; ahn8_hal.c:701      JMP L_84
.org 0x2173
    LDI16 RP0,0xF101 ; ahn8_hal.c:706      LDI16 RP0,0xF101
.org 0x2177
    LDX R0,[RP0] ; ahn8_hal.c:707      LDX R0,[RP0]
.org 0x2179
    LDI R1,0x00 ; ahn8_hal.c:708      LDI R1,0
.org 0x217C
    LDI16 RP1,0x0001 ; ahn8_hal.c:709      LDI16 RP1,0x0001
.org 0x2180
    AND R0,R2 ; ahn8_hal.c:710      AND R0,R2
.org 0x2182
    AND R1,R3 ; ahn8_hal.c:711      AND R1,R3
.org 0x2184
    OR R0,R1 ; ahn8_hal.c:712      OR R0,R1
.org 0x2186
    LDI16 RP0,0x0000 ; ahn8_hal.c:713      LDI16 RP0,0
.org 0x218A
    BNE +2 ; ahn8_hal.c:714      BNE +2
.org 0x218C
    INC16 RP0 ; ahn8_hal.c:715      INC16 RP0
.org 0x218E
    OR R0,R1 ; ahn8_hal.c:716      OR R0,R1
.org 0x2190
    BNE +3 ; ahn8_hal.c:717      BNE +3
.org 0x2192
    JMP 0x21B2 ; ahn8_hal.c:718      JMP L_92
.org 0x2195
    CALL 0x0F9D ; ahn8_hal.c:720      CALL c_61686E385F6D696C6C6973
.org 0x2198
    LDXI16 RP1,[RP3+0] ; ahn8_hal.c:721      LDXI16 RP1,[RP3+0]
.org 0x219B
    SUB16 RP0,RP1 ; ahn8_hal.c:722      SUB16 RP0,RP1
.org 0x219D
    LDI16 RP1,0x0064 ; ahn8_hal.c:723      LDI16 RP1,0x0064
.org 0x21A1
    CMP16 RP0,RP1 ; ahn8_hal.c:724      CMP16 RP0,RP1
.org 0x21A3
    BHS +3 ; ahn8_hal.c:725      BHS +3
.org 0x21A5
    JMP 0x21AF ; ahn8_hal.c:726      JMP L_93
.org 0x21A8
    LDI16 RP0,0x0080 ; ahn8_hal.c:727      LDI16 RP0,0x0080
.org 0x21AC
    JMP 0x21BD ; ahn8_hal.c:728      JMP L_79
.org 0x21AF
    JMP 0x2173 ; ahn8_hal.c:732      JMP L_90
.org 0x21B2
    LDI16 RP0,0x0000 ; ahn8_hal.c:736      LDI16 RP0,0x0000
.org 0x21B6
    JMP 0x21BD ; ahn8_hal.c:737      JMP L_79
.org 0x21B9
    LDI16 RP0,0x0000 ; ahn8_hal.c:739      LDI16 RP0,0
.org 0x21BD
    LDI16 RP1,0x0008 ; ahn8_hal.c:741      LDI16 RP1,8
.org 0x21C1
    ADD16 RP3,RP1 ; ahn8_hal.c:742      ADD16 RP3,RP1
.org 0x21C3
    RET ; ahn8_hal.c:743      RET
.org 0x21C4
    LDI16 RP1,0x0008 ; ahn8_hal.c:747      LDI16 RP1,8
.org 0x21C8
    SUB16 RP3,RP1 ; ahn8_hal.c:748      SUB16 RP3,RP1
.org 0x21CA
    LDI16 RP1,0xA000 ; ahn8_hal.c:749      LDI16 RP1,0xA000
.org 0x21CE
    CMP16 RP3,RP1 ; ahn8_hal.c:750      CMP16 RP3,RP1
.org 0x21D0
    BHS +3 ; ahn8_hal.c:751      BHS +3
.org 0x21D2
    JMP 0x25DF ; ahn8_hal.c:752      JMP __frame_fault
.org 0x21D5
    LDS16 RP0,[SP+8] ; ahn8_hal.c:753      LDS16 RP0,[SP+8]
.org 0x21D8
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:754      STXI16 [RP3+0],RP0
.org 0x21DB
    LDS16 RP0,[SP+6] ; ahn8_hal.c:755      LDS16 RP0,[SP+6]
.org 0x21DE
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:756      STXI16 [RP3+2],RP0
.org 0x21E1
    LDS16 RP0,[SP+4] ; ahn8_hal.c:757      LDS16 RP0,[SP+4]
.org 0x21E4
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:758      STXI16 [RP3+4],RP0
.org 0x21E7
    LDS16 RP0,[SP+2] ; ahn8_hal.c:759      LDS16 RP0,[SP+2]
.org 0x21EA
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:760      STXI16 [RP3+6],RP0
.org 0x21ED
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:763      LDXI16 RP0,[RP3+0]
.org 0x21F0
    LDI16 RP1,0x0008 ; ahn8_hal.c:764      LDI16 RP1,0x0008
.org 0x21F4
    CMP16 RP0,RP1 ; ahn8_hal.c:765      CMP16 RP0,RP1
.org 0x21F6
    BLO +3 ; ahn8_hal.c:766      BLO +3
.org 0x21F8
    JMP 0x221B ; ahn8_hal.c:767      JMP L_102
.org 0x21FB
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:768      LDXI16 RP0,[RP3+4]
.org 0x21FE
    LDI16 RP1,0x007F ; ahn8_hal.c:769      LDI16 RP1,0x007F
.org 0x2202
    CMP16 RP0,RP1 ; ahn8_hal.c:770      CMP16 RP0,RP1
.org 0x2204
    LDI16 RP0,0x0001 ; ahn8_hal.c:771      LDI16 RP0,1
.org 0x2208
    BHI +4 ; ahn8_hal.c:772      BHI +4
.org 0x220A
    LDI16 RP0,0x0000 ; ahn8_hal.c:773      LDI16 RP0,0
.org 0x220E
    OR R0,R1 ; ahn8_hal.c:774      OR R0,R1
.org 0x2210
    LDI16 RP0,0x0000 ; ahn8_hal.c:775      LDI16 RP0,0
.org 0x2214
    BEQ +2 ; ahn8_hal.c:776      BEQ +2
.org 0x2216
    INC16 RP0 ; ahn8_hal.c:777      INC16 RP0
.org 0x2218
    JMP 0x221F ; ahn8_hal.c:778      JMP L_103
.org 0x221B
    LDI16 RP0,0x0001 ; ahn8_hal.c:780      LDI16 RP0,1
.org 0x221F
    OR R0,R1 ; ahn8_hal.c:782      OR R0,R1
.org 0x2221
    BEQ +3 ; ahn8_hal.c:783      BEQ +3
.org 0x2223
    JMP 0x2246 ; ahn8_hal.c:784      JMP L_100
.org 0x2226
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:785      LDXI16 RP0,[RP3+6]
.org 0x2229
    LDI16 RP1,0x00FF ; ahn8_hal.c:786      LDI16 RP1,0x00FF
.org 0x222D
    CMP16 RP0,RP1 ; ahn8_hal.c:787      CMP16 RP0,RP1
.org 0x222F
    LDI16 RP0,0x0001 ; ahn8_hal.c:788      LDI16 RP0,1
.org 0x2233
    BHI +4 ; ahn8_hal.c:789      BHI +4
.org 0x2235
    LDI16 RP0,0x0000 ; ahn8_hal.c:790      LDI16 RP0,0
.org 0x2239
    OR R0,R1 ; ahn8_hal.c:791      OR R0,R1
.org 0x223B
    LDI16 RP0,0x0000 ; ahn8_hal.c:792      LDI16 RP0,0
.org 0x223F
    BEQ +2 ; ahn8_hal.c:793      BEQ +2
.org 0x2241
    INC16 RP0 ; ahn8_hal.c:794      INC16 RP0
.org 0x2243
    JMP 0x224A ; ahn8_hal.c:795      JMP L_101
.org 0x2246
    LDI16 RP0,0x0001 ; ahn8_hal.c:797      LDI16 RP0,1
.org 0x224A
    OR R0,R1 ; ahn8_hal.c:799      OR R0,R1
.org 0x224C
    BNE +3 ; ahn8_hal.c:800      BNE +3
.org 0x224E
    JMP 0x2258 ; ahn8_hal.c:801      JMP L_98
.org 0x2251
    LDI16 RP0,0x0082 ; ahn8_hal.c:802      LDI16 RP0,0x0082
.org 0x2255
    JMP 0x2405 ; ahn8_hal.c:803      JMP L_95
.org 0x2258
    LDI16 RP0,0xF202 ; ahn8_hal.c:806      LDI16 RP0,0xF202
.org 0x225C
    PUSH16 RP0 ; ahn8_hal.c:807      PUSH16 RP0
.org 0x225E
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:808      LDXI16 RP0,[RP3+0]
.org 0x2261
    LDI R1,0x00 ; ahn8_hal.c:809      LDI R1,0
.org 0x2264
    LDI R1,0x00 ; ahn8_hal.c:810      LDI R1,0
.org 0x2267
    POP16 RP1 ; ahn8_hal.c:811      POP16 RP1
.org 0x2269
    STX [RP1],R0 ; ahn8_hal.c:812      STX [RP1],R0
.org 0x226B
    LDI16 RP0,0xF213 ; ahn8_hal.c:814      LDI16 RP0,0xF213
.org 0x226F
    PUSH16 RP0 ; ahn8_hal.c:815      PUSH16 RP0
.org 0x2271
    LDI16 RP0,0x0008 ; ahn8_hal.c:816      LDI16 RP0,0x0008
.org 0x2275
    LDI R1,0x00 ; ahn8_hal.c:817      LDI R1,0
.org 0x2278
    POP16 RP1 ; ahn8_hal.c:818      POP16 RP1
.org 0x227A
    STX [RP1],R0 ; ahn8_hal.c:819      STX [RP1],R0
.org 0x227C
    LDI16 RP0,0xF200 ; ahn8_hal.c:821      LDI16 RP0,0xF200
.org 0x2280
    PUSH16 RP0 ; ahn8_hal.c:822      PUSH16 RP0
.org 0x2282
    LDI16 RP0,0x0001 ; ahn8_hal.c:823      LDI16 RP0,0x0001
.org 0x2286
    LDI R1,0x00 ; ahn8_hal.c:824      LDI R1,0
.org 0x2289
    POP16 RP1 ; ahn8_hal.c:825      POP16 RP1
.org 0x228B
    STX [RP1],R0 ; ahn8_hal.c:826      STX [RP1],R0
.org 0x228D
    LDI16 RP0,0xF201 ; ahn8_hal.c:828      LDI16 RP0,0xF201
.org 0x2291
    PUSH16 RP0 ; ahn8_hal.c:829      PUSH16 RP0
.org 0x2293
    LDI16 RP0,0x00FF ; ahn8_hal.c:830      LDI16 RP0,0x00FF
.org 0x2297
    LDI R1,0x00 ; ahn8_hal.c:831      LDI R1,0
.org 0x229A
    POP16 RP1 ; ahn8_hal.c:832      POP16 RP1
.org 0x229C
    STX [RP1],R0 ; ahn8_hal.c:833      STX [RP1],R0
.org 0x229E
    LDI16 RP0,0xF210 ; ahn8_hal.c:835      LDI16 RP0,0xF210
.org 0x22A2
    PUSH16 RP0 ; ahn8_hal.c:836      PUSH16 RP0
.org 0x22A4
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:837      LDXI16 RP0,[RP3+2]
.org 0x22A7
    LDI R1,0x00 ; ahn8_hal.c:838      LDI R1,0
.org 0x22AA
    LDI R1,0x00 ; ahn8_hal.c:839      LDI R1,0
.org 0x22AD
    POP16 RP1 ; ahn8_hal.c:840      POP16 RP1
.org 0x22AF
    STX [RP1],R0 ; ahn8_hal.c:841      STX [RP1],R0
.org 0x22B1
    LDI16 RP0,0xF211 ; ahn8_hal.c:843      LDI16 RP0,0xF211
.org 0x22B5
    PUSH16 RP0 ; ahn8_hal.c:844      PUSH16 RP0
.org 0x22B7
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:845      LDXI16 RP0,[RP3+2]
.org 0x22BA
    LDI16 RP1,0x0008 ; ahn8_hal.c:846      LDI16 RP1,0x0008
.org 0x22BE
    ANDI R2,0x0F ; ahn8_hal.c:847      ANDI R2,15
.org 0x22C1
    BEQ +8 ; ahn8_hal.c:848      BEQ L_105
.org 0x22C3
    SHR R1 ; ahn8_hal.c:850      SHR R1
.org 0x22C5
    RCR R0 ; ahn8_hal.c:851      RCR R0
.org 0x22C7
    DEC R2 ; ahn8_hal.c:852      DEC R2
.org 0x22C9
    BNE -8 ; ahn8_hal.c:853      BNE L_104
.org 0x22CB
    LDI R1,0x00 ; ahn8_hal.c:855      LDI R1,0
.org 0x22CE
    LDI R1,0x00 ; ahn8_hal.c:856      LDI R1,0
.org 0x22D1
    POP16 RP1 ; ahn8_hal.c:857      POP16 RP1
.org 0x22D3
    STX [RP1],R0 ; ahn8_hal.c:858      STX [RP1],R0
.org 0x22D5
    LDI16 RP0,0xF212 ; ahn8_hal.c:860      LDI16 RP0,0xF212
.org 0x22D9
    PUSH16 RP0 ; ahn8_hal.c:861      PUSH16 RP0
.org 0x22DB
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:862      LDXI16 RP0,[RP3+4]
.org 0x22DE
    LDI R1,0x00 ; ahn8_hal.c:863      LDI R1,0
.org 0x22E1
    LDI R1,0x00 ; ahn8_hal.c:864      LDI R1,0
.org 0x22E4
    POP16 RP1 ; ahn8_hal.c:865      POP16 RP1
.org 0x22E6
    STX [RP1],R0 ; ahn8_hal.c:866      STX [RP1],R0
.org 0x22E8
    LDI16 RP0,0xF214 ; ahn8_hal.c:868      LDI16 RP0,0xF214
.org 0x22EC
    PUSH16 RP0 ; ahn8_hal.c:869      PUSH16 RP0
.org 0x22EE
    LDI16 RP0,0x0000 ; ahn8_hal.c:870      LDI16 RP0,0x0000
.org 0x22F2
    LDI R1,0x00 ; ahn8_hal.c:871      LDI R1,0
.org 0x22F5
    POP16 RP1 ; ahn8_hal.c:872      POP16 RP1
.org 0x22F7
    STX [RP1],R0 ; ahn8_hal.c:873      STX [RP1],R0
.org 0x22F9
    LDI16 RP0,0xF215 ; ahn8_hal.c:875      LDI16 RP0,0xF215
.org 0x22FD
    PUSH16 RP0 ; ahn8_hal.c:876      PUSH16 RP0
.org 0x22FF
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:877      LDXI16 RP0,[RP3+6]
.org 0x2302
    LDI R1,0x00 ; ahn8_hal.c:878      LDI R1,0
.org 0x2305
    LDI R1,0x00 ; ahn8_hal.c:879      LDI R1,0
.org 0x2308
    POP16 RP1 ; ahn8_hal.c:880      POP16 RP1
.org 0x230A
    STX [RP1],R0 ; ahn8_hal.c:881      STX [RP1],R0
.org 0x230C
    LDI16 RP0,0xF216 ; ahn8_hal.c:883      LDI16 RP0,0xF216
.org 0x2310
    PUSH16 RP0 ; ahn8_hal.c:884      PUSH16 RP0
.org 0x2312
    LDI16 RP0,0x0080 ; ahn8_hal.c:885      LDI16 RP0,0x0080
.org 0x2316
    LDI R1,0x00 ; ahn8_hal.c:886      LDI R1,0
.org 0x2319
    POP16 RP1 ; ahn8_hal.c:887      POP16 RP1
.org 0x231B
    STX [RP1],R0 ; ahn8_hal.c:888      STX [RP1],R0
.org 0x231D
    LDI16 RP0,0xF217 ; ahn8_hal.c:890      LDI16 RP0,0xF217
.org 0x2321
    PUSH16 RP0 ; ahn8_hal.c:891      PUSH16 RP0
.org 0x2323
    LDI16 RP0,0x0010 ; ahn8_hal.c:892      LDI16 RP0,0x0010
.org 0x2327
    LDI R1,0x00 ; ahn8_hal.c:893      LDI R1,0
.org 0x232A
    POP16 RP1 ; ahn8_hal.c:894      POP16 RP1
.org 0x232C
    STX [RP1],R0 ; ahn8_hal.c:895      STX [RP1],R0
.org 0x232E
    LDI16 RP0,0xF218 ; ahn8_hal.c:897      LDI16 RP0,0xF218
.org 0x2332
    PUSH16 RP0 ; ahn8_hal.c:898      PUSH16 RP0
.org 0x2334
    LDI16 RP0,0x0000 ; ahn8_hal.c:899      LDI16 RP0,0x0000
.org 0x2338
    LDI R1,0x00 ; ahn8_hal.c:900      LDI R1,0
.org 0x233B
    POP16 RP1 ; ahn8_hal.c:901      POP16 RP1
.org 0x233D
    STX [RP1],R0 ; ahn8_hal.c:902      STX [RP1],R0
.org 0x233F
    LDI16 RP0,0xF219 ; ahn8_hal.c:904      LDI16 RP0,0xF219
.org 0x2343
    PUSH16 RP0 ; ahn8_hal.c:905      PUSH16 RP0
.org 0x2345
    LDI16 RP0,0x0000 ; ahn8_hal.c:906      LDI16 RP0,0x0000
.org 0x2349
    LDI R1,0x00 ; ahn8_hal.c:907      LDI R1,0
.org 0x234C
    POP16 RP1 ; ahn8_hal.c:908      POP16 RP1
.org 0x234E
    STX [RP1],R0 ; ahn8_hal.c:909      STX [RP1],R0
.org 0x2350
    LDI16 RP0,0xF21A ; ahn8_hal.c:911      LDI16 RP0,0xF21A
.org 0x2354
    PUSH16 RP0 ; ahn8_hal.c:912      PUSH16 RP0
.org 0x2356
    LDI16 RP0,0x0000 ; ahn8_hal.c:913      LDI16 RP0,0x0000
.org 0x235A
    LDI R1,0x00 ; ahn8_hal.c:914      LDI R1,0
.org 0x235D
    POP16 RP1 ; ahn8_hal.c:915      POP16 RP1
.org 0x235F
    STX [RP1],R0 ; ahn8_hal.c:916      STX [RP1],R0
.org 0x2361
    LDI16 RP0,0xF21B ; ahn8_hal.c:918      LDI16 RP0,0xF21B
.org 0x2365
    PUSH16 RP0 ; ahn8_hal.c:919      PUSH16 RP0
.org 0x2367
    LDI16 RP0,0x0000 ; ahn8_hal.c:920      LDI16 RP0,0x0000
.org 0x236B
    LDI R1,0x00 ; ahn8_hal.c:921      LDI R1,0
.org 0x236E
    POP16 RP1 ; ahn8_hal.c:922      POP16 RP1
.org 0x2370
    STX [RP1],R0 ; ahn8_hal.c:923      STX [RP1],R0
.org 0x2372
    LDI16 RP0,0xF21C ; ahn8_hal.c:925      LDI16 RP0,0xF21C
.org 0x2376
    PUSH16 RP0 ; ahn8_hal.c:926      PUSH16 RP0
.org 0x2378
    LDI16 RP0,0x0000 ; ahn8_hal.c:927      LDI16 RP0,0x0000
.org 0x237C
    LDI R1,0x00 ; ahn8_hal.c:928      LDI R1,0
.org 0x237F
    POP16 RP1 ; ahn8_hal.c:929      POP16 RP1
.org 0x2381
    STX [RP1],R0 ; ahn8_hal.c:930      STX [RP1],R0
.org 0x2383
    LDI16 RP0,0xF21D ; ahn8_hal.c:932      LDI16 RP0,0xF21D
.org 0x2387
    PUSH16 RP0 ; ahn8_hal.c:933      PUSH16 RP0
.org 0x2389
    LDI16 RP0,0x0000 ; ahn8_hal.c:934      LDI16 RP0,0x0000
.org 0x238D
    LDI R1,0x00 ; ahn8_hal.c:935      LDI R1,0
.org 0x2390
    POP16 RP1 ; ahn8_hal.c:936      POP16 RP1
.org 0x2392
    STX [RP1],R0 ; ahn8_hal.c:937      STX [RP1],R0
.org 0x2394
    LDI16 RP0,0xF21E ; ahn8_hal.c:939      LDI16 RP0,0xF21E
.org 0x2398
    PUSH16 RP0 ; ahn8_hal.c:940      PUSH16 RP0
.org 0x239A
    LDI16 RP0,0x00FF ; ahn8_hal.c:941      LDI16 RP0,0x00FF
.org 0x239E
    LDI R1,0x00 ; ahn8_hal.c:942      LDI R1,0
.org 0x23A1
    POP16 RP1 ; ahn8_hal.c:943      POP16 RP1
.org 0x23A3
    STX [RP1],R0 ; ahn8_hal.c:944      STX [RP1],R0
.org 0x23A5
    LDI16 RP0,0xF21F ; ahn8_hal.c:946      LDI16 RP0,0xF21F
.org 0x23A9
    PUSH16 RP0 ; ahn8_hal.c:947      PUSH16 RP0
.org 0x23AB
    LDI16 RP0,0x0001 ; ahn8_hal.c:948      LDI16 RP0,0x0001
.org 0x23AF
    LDI R1,0x00 ; ahn8_hal.c:949      LDI R1,0
.org 0x23B2
    POP16 RP1 ; ahn8_hal.c:950      POP16 RP1
.org 0x23B4
    STX [RP1],R0 ; ahn8_hal.c:951      STX [RP1],R0
.org 0x23B6
    LDI16 RP0,0xF220 ; ahn8_hal.c:953      LDI16 RP0,0xF220
.org 0x23BA
    PUSH16 RP0 ; ahn8_hal.c:954      PUSH16 RP0
.org 0x23BC
    LDI16 RP0,0x0000 ; ahn8_hal.c:955      LDI16 RP0,0x0000
.org 0x23C0
    LDI R1,0x00 ; ahn8_hal.c:956      LDI R1,0
.org 0x23C3
    POP16 RP1 ; ahn8_hal.c:957      POP16 RP1
.org 0x23C5
    STX [RP1],R0 ; ahn8_hal.c:958      STX [RP1],R0
.org 0x23C7
    LDI16 RP0,0xF221 ; ahn8_hal.c:960      LDI16 RP0,0xF221
.org 0x23CB
    PUSH16 RP0 ; ahn8_hal.c:961      PUSH16 RP0
.org 0x23CD
    LDI16 RP0,0x00FF ; ahn8_hal.c:962      LDI16 RP0,0x00FF
.org 0x23D1
    LDI R1,0x00 ; ahn8_hal.c:963      LDI R1,0
.org 0x23D4
    POP16 RP1 ; ahn8_hal.c:964      POP16 RP1
.org 0x23D6
    STX [RP1],R0 ; ahn8_hal.c:965      STX [RP1],R0
.org 0x23D8
    LDI16 RP0,0xF222 ; ahn8_hal.c:967      LDI16 RP0,0xF222
.org 0x23DC
    PUSH16 RP0 ; ahn8_hal.c:968      PUSH16 RP0
.org 0x23DE
    LDI16 RP0,0x0002 ; ahn8_hal.c:969      LDI16 RP0,0x0002
.org 0x23E2
    LDI R1,0x00 ; ahn8_hal.c:970      LDI R1,0
.org 0x23E5
    POP16 RP1 ; ahn8_hal.c:971      POP16 RP1
.org 0x23E7
    STX [RP1],R0 ; ahn8_hal.c:972      STX [RP1],R0
.org 0x23E9
    LDI16 RP0,0xF213 ; ahn8_hal.c:974      LDI16 RP0,0xF213
.org 0x23ED
    PUSH16 RP0 ; ahn8_hal.c:975      PUSH16 RP0
.org 0x23EF
    LDI16 RP0,0x0003 ; ahn8_hal.c:976      LDI16 RP0,0x0003
.org 0x23F3
    LDI R1,0x00 ; ahn8_hal.c:977      LDI R1,0
.org 0x23F6
    POP16 RP1 ; ahn8_hal.c:978      POP16 RP1
.org 0x23F8
    STX [RP1],R0 ; ahn8_hal.c:979      STX [RP1],R0
.org 0x23FA
    LDI16 RP0,0x0000 ; ahn8_hal.c:981      LDI16 RP0,0x0000
.org 0x23FE
    JMP 0x2405 ; ahn8_hal.c:982      JMP L_95
.org 0x2401
    LDI16 RP0,0x0000 ; ahn8_hal.c:984      LDI16 RP0,0
.org 0x2405
    LDI16 RP1,0x0008 ; ahn8_hal.c:986      LDI16 RP1,8
.org 0x2409
    ADD16 RP3,RP1 ; ahn8_hal.c:987      ADD16 RP3,RP1
.org 0x240B
    RET ; ahn8_hal.c:988      RET
.org 0x240C
    LDI16 RP1,0x0008 ; ahn8_hal.c:992      LDI16 RP1,8
.org 0x2410
    SUB16 RP3,RP1 ; ahn8_hal.c:993      SUB16 RP3,RP1
.org 0x2412
    LDI16 RP1,0xA000 ; ahn8_hal.c:994      LDI16 RP1,0xA000
.org 0x2416
    CMP16 RP3,RP1 ; ahn8_hal.c:995      CMP16 RP3,RP1
.org 0x2418
    BHS +3 ; ahn8_hal.c:996      BHS +3
.org 0x241A
    JMP 0x25DF ; ahn8_hal.c:997      JMP __frame_fault
.org 0x241D
    LDS16 RP0,[SP+2] ; ahn8_hal.c:998      LDS16 RP0,[SP+2]
.org 0x2420
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:999      STXI16 [RP3+0],RP0
.org 0x2423
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:1002      LDXI16 RP0,[RP3+0]
.org 0x2426
    LDI16 RP1,0x0008 ; ahn8_hal.c:1003      LDI16 RP1,0x0008
.org 0x242A
    CMP16 RP0,RP1 ; ahn8_hal.c:1004      CMP16 RP0,RP1
.org 0x242C
    BHS +3 ; ahn8_hal.c:1005      BHS +3
.org 0x242E
    JMP 0x2438 ; ahn8_hal.c:1006      JMP L_109
.org 0x2431
    LDI16 RP0,0x0082 ; ahn8_hal.c:1007      LDI16 RP0,0x0082
.org 0x2435
    JMP 0x2467 ; ahn8_hal.c:1008      JMP L_106
.org 0x2438
    LDI16 RP0,0xF202 ; ahn8_hal.c:1011      LDI16 RP0,0xF202
.org 0x243C
    PUSH16 RP0 ; ahn8_hal.c:1012      PUSH16 RP0
.org 0x243E
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:1013      LDXI16 RP0,[RP3+0]
.org 0x2441
    LDI R1,0x00 ; ahn8_hal.c:1014      LDI R1,0
.org 0x2444
    LDI R1,0x00 ; ahn8_hal.c:1015      LDI R1,0
.org 0x2447
    POP16 RP1 ; ahn8_hal.c:1016      POP16 RP1
.org 0x2449
    STX [RP1],R0 ; ahn8_hal.c:1017      STX [RP1],R0
.org 0x244B
    LDI16 RP0,0xF213 ; ahn8_hal.c:1019      LDI16 RP0,0xF213
.org 0x244F
    PUSH16 RP0 ; ahn8_hal.c:1020      PUSH16 RP0
.org 0x2451
    LDI16 RP0,0x0004 ; ahn8_hal.c:1021      LDI16 RP0,0x0004
.org 0x2455
    LDI R1,0x00 ; ahn8_hal.c:1022      LDI R1,0
.org 0x2458
    POP16 RP1 ; ahn8_hal.c:1023      POP16 RP1
.org 0x245A
    STX [RP1],R0 ; ahn8_hal.c:1024      STX [RP1],R0
.org 0x245C
    LDI16 RP0,0x0000 ; ahn8_hal.c:1026      LDI16 RP0,0x0000
.org 0x2460
    JMP 0x2467 ; ahn8_hal.c:1027      JMP L_106
.org 0x2463
    LDI16 RP0,0x0000 ; ahn8_hal.c:1029      LDI16 RP0,0
.org 0x2467
    LDI16 RP1,0x0008 ; ahn8_hal.c:1031      LDI16 RP1,8
.org 0x246B
    ADD16 RP3,RP1 ; ahn8_hal.c:1032      ADD16 RP3,RP1
.org 0x246D
    RET ; ahn8_hal.c:1033      RET
.org 0x246E
    LDI16 RP1,0x0008 ; ahn8_hal.c:1037      LDI16 RP1,8
.org 0x2472
    SUB16 RP3,RP1 ; ahn8_hal.c:1038      SUB16 RP3,RP1
.org 0x2474
    LDI16 RP1,0xA000 ; ahn8_hal.c:1039      LDI16 RP1,0xA000
.org 0x2478
    CMP16 RP3,RP1 ; ahn8_hal.c:1040      CMP16 RP3,RP1
.org 0x247A
    BHS +3 ; ahn8_hal.c:1041      BHS +3
.org 0x247C
    JMP 0x25DF ; ahn8_hal.c:1042      JMP __frame_fault
.org 0x247F
    LDS16 RP0,[SP+4] ; ahn8_hal.c:1043      LDS16 RP0,[SP+4]
.org 0x2482
    STXI [RP3+0],R0 ; ahn8_hal.c:1044      STXI [RP3+0],R0
.org 0x2485
    LDS16 RP0,[SP+2] ; ahn8_hal.c:1045      LDS16 RP0,[SP+2]
.org 0x2488
    STXI [RP3+1],R0 ; ahn8_hal.c:1046      STXI [RP3+1],R0
.org 0x248B
    LDI16 RP0,0xF801 ; ahn8_hal.c:1049      LDI16 RP0,0xF801
.org 0x248F
    PUSH16 RP0 ; ahn8_hal.c:1050      PUSH16 RP0
.org 0x2491
    LDXI R0,[RP3+1] ; ahn8_hal.c:1051      LDXI R0,[RP3+1]
.org 0x2494
    LDI R1,0x00 ; ahn8_hal.c:1052      LDI R1,0
.org 0x2497
    LDI R1,0x00 ; ahn8_hal.c:1053      LDI R1,0
.org 0x249A
    POP16 RP1 ; ahn8_hal.c:1054      POP16 RP1
.org 0x249C
    STX [RP1],R0 ; ahn8_hal.c:1055      STX [RP1],R0
.org 0x249E
    LDI16 RP0,0xF802 ; ahn8_hal.c:1057      LDI16 RP0,0xF802
.org 0x24A2
    PUSH16 RP0 ; ahn8_hal.c:1058      PUSH16 RP0
.org 0x24A4
    LDXI R0,[RP3+0] ; ahn8_hal.c:1059      LDXI R0,[RP3+0]
.org 0x24A7
    LDI R1,0x00 ; ahn8_hal.c:1060      LDI R1,0
.org 0x24AA
    LDI R1,0x00 ; ahn8_hal.c:1061      LDI R1,0
.org 0x24AD
    POP16 RP1 ; ahn8_hal.c:1062      POP16 RP1
.org 0x24AF
    STX [RP1],R0 ; ahn8_hal.c:1063      STX [RP1],R0
.org 0x24B1
    LDI16 RP0,0x0000 ; ahn8_hal.c:1065      LDI16 RP0,0
.org 0x24B5
    LDI16 RP1,0x0008 ; ahn8_hal.c:1067      LDI16 RP1,8
.org 0x24B9
    ADD16 RP3,RP1 ; ahn8_hal.c:1068      ADD16 RP3,RP1
.org 0x24BB
    RET ; ahn8_hal.c:1069      RET
.org 0x24BC
    LDI16 RP1,0x0008 ; ahn8_hal.c:1073      LDI16 RP1,8
.org 0x24C0
    SUB16 RP3,RP1 ; ahn8_hal.c:1074      SUB16 RP3,RP1
.org 0x24C2
    LDI16 RP1,0xA000 ; ahn8_hal.c:1075      LDI16 RP1,0xA000
.org 0x24C6
    CMP16 RP3,RP1 ; ahn8_hal.c:1076      CMP16 RP3,RP1
.org 0x24C8
    BHS +3 ; ahn8_hal.c:1077      BHS +3
.org 0x24CA
    JMP 0x25DF ; ahn8_hal.c:1078      JMP __frame_fault
.org 0x24CD
    LDI16 RP0,0xF800 ; ahn8_hal.c:1081      LDI16 RP0,0xF800
.org 0x24D1
    LDX R0,[RP0] ; ahn8_hal.c:1082      LDX R0,[RP0]
.org 0x24D3
    LDI R1,0x00 ; ahn8_hal.c:1083      LDI R1,0
.org 0x24D6
    LDI R1,0x00 ; ahn8_hal.c:1084      LDI R1,0
.org 0x24D9
    JMP 0x24E0 ; ahn8_hal.c:1085      JMP L_114
.org 0x24DC
    LDI16 RP0,0x0000 ; ahn8_hal.c:1087      LDI16 RP0,0
.org 0x24E0
    LDI16 RP1,0x0008 ; ahn8_hal.c:1089      LDI16 RP1,8
.org 0x24E4
    ADD16 RP3,RP1 ; ahn8_hal.c:1090      ADD16 RP3,RP1
.org 0x24E6
    RET ; ahn8_hal.c:1091      RET
.org 0x24E7
    LDI16 RP1,0x0008 ; ahn8_hal.c:1095      LDI16 RP1,8
.org 0x24EB
    SUB16 RP3,RP1 ; ahn8_hal.c:1096      SUB16 RP3,RP1
.org 0x24ED
    LDI16 RP1,0xA000 ; ahn8_hal.c:1097      LDI16 RP1,0xA000
.org 0x24F1
    CMP16 RP3,RP1 ; ahn8_hal.c:1098      CMP16 RP3,RP1
.org 0x24F3
    BHS +3 ; ahn8_hal.c:1099      BHS +3
.org 0x24F5
    JMP 0x25DF ; ahn8_hal.c:1100      JMP __frame_fault
.org 0x24F8
    LDS16 RP0,[SP+2] ; ahn8_hal.c:1101      LDS16 RP0,[SP+2]
.org 0x24FB
    STXI [RP3+0],R0 ; ahn8_hal.c:1102      STXI [RP3+0],R0
.org 0x24FE
    LDI16 RP0,0xF801 ; ahn8_hal.c:1105      LDI16 RP0,0xF801
.org 0x2502
    PUSH16 RP0 ; ahn8_hal.c:1106      PUSH16 RP0
.org 0x2504
    LDXI R0,[RP3+0] ; ahn8_hal.c:1107      LDXI R0,[RP3+0]
.org 0x2507
    LDI R1,0x00 ; ahn8_hal.c:1108      LDI R1,0
.org 0x250A
    LDI R1,0x00 ; ahn8_hal.c:1109      LDI R1,0
.org 0x250D
    POP16 RP1 ; ahn8_hal.c:1110      POP16 RP1
.org 0x250F
    STX [RP1],R0 ; ahn8_hal.c:1111      STX [RP1],R0
.org 0x2511
    LDI16 RP0,0x0000 ; ahn8_hal.c:1113      LDI16 RP0,0
.org 0x2515
    LDI16 RP1,0x0008 ; ahn8_hal.c:1115      LDI16 RP1,8
.org 0x2519
    ADD16 RP3,RP1 ; ahn8_hal.c:1116      ADD16 RP3,RP1
.org 0x251B
    RET ; ahn8_hal.c:1117      RET
.org 0x251C
    LDI16 RP1,0x0008 ; ahn8_hal.c:1121      LDI16 RP1,8
.org 0x2520
    SUB16 RP3,RP1 ; ahn8_hal.c:1122      SUB16 RP3,RP1
.org 0x2522
    LDI16 RP1,0xA000 ; ahn8_hal.c:1123      LDI16 RP1,0xA000
.org 0x2526
    CMP16 RP3,RP1 ; ahn8_hal.c:1124      CMP16 RP3,RP1
.org 0x2528
    BHS +3 ; ahn8_hal.c:1125      BHS +3
.org 0x252A
    JMP 0x25DF ; ahn8_hal.c:1126      JMP __frame_fault
.org 0x252D
    LDS16 RP0,[SP+2] ; ahn8_hal.c:1127      LDS16 RP0,[SP+2]
.org 0x2530
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:1128      STXI16 [RP3+0],RP0
.org 0x2533
    LDI16 RP0,0xF107 ; ahn8_hal.c:1131      LDI16 RP0,0xF107
.org 0x2537
    PUSH16 RP0 ; ahn8_hal.c:1132      PUSH16 RP0
.org 0x2539
    LDI16 RP0,0x0001 ; ahn8_hal.c:1133      LDI16 RP0,0x0001
.org 0x253D
    LDI R1,0x00 ; ahn8_hal.c:1134      LDI R1,0
.org 0x2540
    POP16 RP1 ; ahn8_hal.c:1135      POP16 RP1
.org 0x2542
    STX [RP1],R0 ; ahn8_hal.c:1136      STX [RP1],R0
.org 0x2544
    LDI16 RP0,0xF104 ; ahn8_hal.c:1137      LDI16 RP0,0xF104
.org 0x2548
    PUSH16 RP0 ; ahn8_hal.c:1138      PUSH16 RP0
.org 0x254A
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:1139      LDXI16 RP0,[RP3+0]
.org 0x254D
    LDI R1,0x00 ; ahn8_hal.c:1140      LDI R1,0
.org 0x2550
    LDI R1,0x00 ; ahn8_hal.c:1141      LDI R1,0
.org 0x2553
    POP16 RP1 ; ahn8_hal.c:1142      POP16 RP1
.org 0x2555
    STX [RP1],R0 ; ahn8_hal.c:1143      STX [RP1],R0
.org 0x2557
    LDI16 RP0,0xF105 ; ahn8_hal.c:1144      LDI16 RP0,0xF105
.org 0x255B
    PUSH16 RP0 ; ahn8_hal.c:1145      PUSH16 RP0
.org 0x255D
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:1146      LDXI16 RP0,[RP3+0]
.org 0x2560
    LDI16 RP1,0x0008 ; ahn8_hal.c:1147      LDI16 RP1,0x0008
.org 0x2564
    ANDI R2,0x0F ; ahn8_hal.c:1148      ANDI R2,15
.org 0x2567
    BEQ +8 ; ahn8_hal.c:1149      BEQ L_124
.org 0x2569
    SHR R1 ; ahn8_hal.c:1151      SHR R1
.org 0x256B
    RCR R0 ; ahn8_hal.c:1152      RCR R0
.org 0x256D
    DEC R2 ; ahn8_hal.c:1153      DEC R2
.org 0x256F
    BNE -8 ; ahn8_hal.c:1154      BNE L_123
.org 0x2571
    LDI R1,0x00 ; ahn8_hal.c:1156      LDI R1,0
.org 0x2574
    LDI R1,0x00 ; ahn8_hal.c:1157      LDI R1,0
.org 0x2577
    POP16 RP1 ; ahn8_hal.c:1158      POP16 RP1
.org 0x2579
    STX [RP1],R0 ; ahn8_hal.c:1159      STX [RP1],R0
.org 0x257B
    LDI16 RP0,0x0000 ; ahn8_hal.c:1161      LDI16 RP0,0
.org 0x257F
    LDI16 RP1,0x0008 ; ahn8_hal.c:1163      LDI16 RP1,8
.org 0x2583
    ADD16 RP3,RP1 ; ahn8_hal.c:1164      ADD16 RP3,RP1
.org 0x2585
    RET ; ahn8_hal.c:1165      RET
.org 0x2586
    LDI16 RP1,0x0008 ; ahn8_hal.c:1169      LDI16 RP1,8
.org 0x258A
    SUB16 RP3,RP1 ; ahn8_hal.c:1170      SUB16 RP3,RP1
.org 0x258C
    LDI16 RP1,0xA000 ; ahn8_hal.c:1171      LDI16 RP1,0xA000
.org 0x2590
    CMP16 RP3,RP1 ; ahn8_hal.c:1172      CMP16 RP3,RP1
.org 0x2592
    BHS +3 ; ahn8_hal.c:1173      BHS +3
.org 0x2594
    JMP 0x25DF ; ahn8_hal.c:1174      JMP __frame_fault
.org 0x2597
    LDS16 RP0,[SP+2] ; ahn8_hal.c:1175      LDS16 RP0,[SP+2]
.org 0x259A
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:1176      STXI16 [RP3+0],RP0
.org 0x259D
    LDI16 RP0,0xF106 ; ahn8_hal.c:1179      LDI16 RP0,0xF106
.org 0x25A1
    PUSH16 RP0 ; ahn8_hal.c:1180      PUSH16 RP0
.org 0x25A3
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:1181      LDXI16 RP0,[RP3+0]
.org 0x25A6
    LDI R1,0x00 ; ahn8_hal.c:1182      LDI R1,0
.org 0x25A9
    LDI R1,0x00 ; ahn8_hal.c:1183      LDI R1,0
.org 0x25AC
    POP16 RP1 ; ahn8_hal.c:1184      POP16 RP1
.org 0x25AE
    STX [RP1],R0 ; ahn8_hal.c:1185      STX [RP1],R0
.org 0x25B0
    LDI16 RP0,0xF106 ; ahn8_hal.c:1186      LDI16 RP0,0xF106
.org 0x25B4
    PUSH16 RP0 ; ahn8_hal.c:1187      PUSH16 RP0
.org 0x25B6
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:1188      LDXI16 RP0,[RP3+0]
.org 0x25B9
    LDI16 RP1,0x0008 ; ahn8_hal.c:1189      LDI16 RP1,0x0008
.org 0x25BD
    ANDI R2,0x0F ; ahn8_hal.c:1190      ANDI R2,15
.org 0x25C0
    BEQ +8 ; ahn8_hal.c:1191      BEQ L_129
.org 0x25C2
    SHR R1 ; ahn8_hal.c:1193      SHR R1
.org 0x25C4
    RCR R0 ; ahn8_hal.c:1194      RCR R0
.org 0x25C6
    DEC R2 ; ahn8_hal.c:1195      DEC R2
.org 0x25C8
    BNE -8 ; ahn8_hal.c:1196      BNE L_128
.org 0x25CA
    LDI R1,0x00 ; ahn8_hal.c:1198      LDI R1,0
.org 0x25CD
    LDI R1,0x00 ; ahn8_hal.c:1199      LDI R1,0
.org 0x25D0
    POP16 RP1 ; ahn8_hal.c:1200      POP16 RP1
.org 0x25D2
    STX [RP1],R0 ; ahn8_hal.c:1201      STX [RP1],R0
.org 0x25D4
    LDI16 RP0,0x0000 ; ahn8_hal.c:1203      LDI16 RP0,0
.org 0x25D8
    LDI16 RP1,0x0008 ; ahn8_hal.c:1205      LDI16 RP1,8
.org 0x25DC
    ADD16 RP3,RP1 ; ahn8_hal.c:1206      ADD16 RP3,RP1
.org 0x25DE
    RET ; ahn8_hal.c:1207      RET
.org 0x25DF
    HALT ; ahn8_hal.c:1209      HALT
.org 0x25E0
    JR -3 ; ahn8_hal.c:1210      JR __frame_fault
.org 0x25E2
    RET ; ahn8_fs.c:51      RET
.org 0x25E3
    LDI16 RP1,0x002A ; ahn8_fs.c:55      LDI16 RP1,42
.org 0x25E7
    SUB16 RP3,RP1 ; ahn8_fs.c:56      SUB16 RP3,RP1
.org 0x25E9
    LDI16 RP1,0xA000 ; ahn8_fs.c:57      LDI16 RP1,0xA000
.org 0x25ED
    CMP16 RP3,RP1 ; ahn8_fs.c:58      CMP16 RP3,RP1
.org 0x25EF
    BHS +3 ; ahn8_fs.c:59      BHS +3
.org 0x25F1
    JMP 0x4218 ; ahn8_fs.c:60      JMP __frame_fault
.org 0x25F4
    LDI16 RP0,0x0000 ; ahn8_fs.c:76      LDI16 RP0,0x0000
.org 0x25F8
    LDI R1,0x00 ; ahn8_fs.c:77      LDI R1,0
.org 0x25FB
    ST [0x8368],R0 ; ahn8_fs.c:78      ST [g_mounted_562+0],R0
.org 0x25FF
    LDI16 RP0,0x0000 ; ahn8_fs.c:79      LDI16 RP0,0x0000
.org 0x2603
    ST16 [0x8360],RP0 ; ahn8_fs.c:80      ST16 [g_mode_554+0],RP0
.org 0x2607
    LDI16 RP0,0x0000 ; ahn8_fs.c:81      LDI16 RP0,0x0000
.org 0x260B
    LDI R1,0x00 ; ahn8_fs.c:82      LDI R1,0
.org 0x260E
    ST [0x8369],R0 ; ahn8_fs.c:83      ST [g_cache_valid_563+0],R0
.org 0x2612
    CALL 0x0FA3 ; ahn8_fs.c:85      CALL c_61686E385F73645F696E6974
.org 0x2615
    STXI16 [RP3+32],RP0 ; ahn8_fs.c:86      STXI16 [RP3+32],RP0
.org 0x2618
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:87      LDXI16 RP0,[RP3+32]
.org 0x261B
    OR R0,R1 ; ahn8_fs.c:88      OR R0,R1
.org 0x261D
    BNE +3 ; ahn8_fs.c:89      BNE +3
.org 0x261F
    JMP 0x2628 ; ahn8_fs.c:90      JMP L_17
.org 0x2622
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:91      LDXI16 RP0,[RP3+32]
.org 0x2625
    JMP 0x2DA5 ; ahn8_fs.c:92      JMP L_1
.org 0x2628
    LDI16 RP0,0x0004 ; ahn8_fs.c:95      LDI16 RP0,4
.org 0x262C
    ADD16 RP0,RP3 ; ahn8_fs.c:96      ADD16 RP0,RP3
.org 0x262E
    PUSH16 RP0 ; ahn8_fs.c:97      PUSH16 RP0
.org 0x2630
    LDI16 RP0,0x0000 ; ahn8_fs.c:98      LDI16 RP0,0x0000
.org 0x2634
    PUSH16 RP0 ; ahn8_fs.c:99      PUSH16 RP0
.org 0x2636
    CALL 0x0FAC ; ahn8_fs.c:100      CALL c_61686E385F73645F6361706163697479
.org 0x2639
    ADJSP +2 ; ahn8_fs.c:101      ADJSP +2
.org 0x263B
    PUSH16 RP0 ; ahn8_fs.c:102      PUSH16 RP0
.org 0x263D
    LDI16 RP0,0x0001 ; ahn8_fs.c:103      LDI16 RP0,0x0001
.org 0x2641
    PUSH16 RP0 ; ahn8_fs.c:104      PUSH16 RP0
.org 0x2643
    CALL 0x0FAC ; ahn8_fs.c:105      CALL c_61686E385F73645F6361706163697479
.org 0x2646
    ADJSP +2 ; ahn8_fs.c:106      ADJSP +2
.org 0x2648
    PUSH16 RP0 ; ahn8_fs.c:107      PUSH16 RP0
.org 0x264A
    CALL 0x3711 ; ahn8_fs.c:108      CALL fn_set32_40
.org 0x264D
    ADJSP +6 ; ahn8_fs.c:109      ADJSP +6
.org 0x264F
    MOV16 RP0,RP3 ; ahn8_fs.c:111      MOV16 RP0,RP3
.org 0x2651
    PUSH16 RP0 ; ahn8_fs.c:112      PUSH16 RP0
.org 0x2653
    LDI16 RP0,0x0000 ; ahn8_fs.c:113      LDI16 RP0,0x0000
.org 0x2657
    PUSH16 RP0 ; ahn8_fs.c:114      PUSH16 RP0
.org 0x2659
    LDI16 RP0,0x0000 ; ahn8_fs.c:115      LDI16 RP0,0x0000
.org 0x265D
    PUSH16 RP0 ; ahn8_fs.c:116      PUSH16 RP0
.org 0x265F
    CALL 0x3711 ; ahn8_fs.c:117      CALL fn_set32_40
.org 0x2662
    ADJSP +6 ; ahn8_fs.c:118      ADJSP +6
.org 0x2664
    MOV16 RP0,RP3 ; ahn8_fs.c:119      MOV16 RP0,RP3
.org 0x2666
    PUSH16 RP0 ; ahn8_fs.c:120      PUSH16 RP0
.org 0x2668
    CALL 0x3C14 ; ahn8_fs.c:121      CALL fn_block_49
.org 0x266B
    ADJSP +2 ; ahn8_fs.c:122      ADJSP +2
.org 0x266D
    STXI16 [RP3+32],RP0 ; ahn8_fs.c:123      STXI16 [RP3+32],RP0
.org 0x2670
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:124      LDXI16 RP0,[RP3+32]
.org 0x2673
    OR R0,R1 ; ahn8_fs.c:125      OR R0,R1
.org 0x2675
    BNE +3 ; ahn8_fs.c:126      BNE +3
.org 0x2677
    JMP 0x2680 ; ahn8_fs.c:127      JMP L_19
.org 0x267A
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:128      LDXI16 RP0,[RP3+32]
.org 0x267D
    JMP 0x2DA5 ; ahn8_fs.c:129      JMP L_1
.org 0x2680
    LDI16 RP0,0x01FE ; ahn8_fs.c:132      LDI16 RP0,0x01FE
.org 0x2684
    PUSH16 RP0 ; ahn8_fs.c:133      PUSH16 RP0
.org 0x2686
    CALL 0x3655 ; ahn8_fs.c:134      CALL fn_word_at_38
.org 0x2689
    ADJSP +2 ; ahn8_fs.c:135      ADJSP +2
.org 0x268B
    LDI16 RP1,0xAA55 ; ahn8_fs.c:136      LDI16 RP1,0xAA55
.org 0x268F
    CMP16 RP0,RP1 ; ahn8_fs.c:137      CMP16 RP0,RP1
.org 0x2691
    BNE +3 ; ahn8_fs.c:138      BNE +3
.org 0x2693
    JMP 0x269D ; ahn8_fs.c:139      JMP L_21
.org 0x2696
    LDI16 RP0,0x0101 ; ahn8_fs.c:140      LDI16 RP0,0x0101
.org 0x269A
    JMP 0x2DA5 ; ahn8_fs.c:141      JMP L_1
.org 0x269D
    LDI16 RP0,0x8136 ; ahn8_fs.c:144      LDI16 RP0,g_sector_0
.org 0x26A1
    LDI16 RP1,0x01C2 ; ahn8_fs.c:145      LDI16 RP1,0x01C2
.org 0x26A5
    ADD16 RP0,RP1 ; ahn8_fs.c:146      ADD16 RP0,RP1
.org 0x26A7
    LDX R0,[RP0] ; ahn8_fs.c:147      LDX R0,[RP0]
.org 0x26A9
    LDI R1,0x00 ; ahn8_fs.c:148      LDI R1,0
.org 0x26AC
    LDI16 RP1,0x000B ; ahn8_fs.c:149      LDI16 RP1,0x000B
.org 0x26B0
    CMP16 RP0,RP1 ; ahn8_fs.c:150      CMP16 RP0,RP1
.org 0x26B2
    BNE +3 ; ahn8_fs.c:151      BNE +3
.org 0x26B4
    JMP 0x26E3 ; ahn8_fs.c:152      JMP L_25
.org 0x26B7
    LDI16 RP0,0x8136 ; ahn8_fs.c:153      LDI16 RP0,g_sector_0
.org 0x26BB
    LDI16 RP1,0x01C2 ; ahn8_fs.c:154      LDI16 RP1,0x01C2
.org 0x26BF
    ADD16 RP0,RP1 ; ahn8_fs.c:155      ADD16 RP0,RP1
.org 0x26C1
    LDX R0,[RP0] ; ahn8_fs.c:156      LDX R0,[RP0]
.org 0x26C3
    LDI R1,0x00 ; ahn8_fs.c:157      LDI R1,0
.org 0x26C6
    LDI16 RP1,0x000C ; ahn8_fs.c:158      LDI16 RP1,0x000C
.org 0x26CA
    CMP16 RP0,RP1 ; ahn8_fs.c:159      CMP16 RP0,RP1
.org 0x26CC
    LDI16 RP0,0x0001 ; ahn8_fs.c:160      LDI16 RP0,1
.org 0x26D0
    BNE +4 ; ahn8_fs.c:161      BNE +4
.org 0x26D2
    LDI16 RP0,0x0000 ; ahn8_fs.c:162      LDI16 RP0,0
.org 0x26D6
    OR R0,R1 ; ahn8_fs.c:163      OR R0,R1
.org 0x26D8
    LDI16 RP0,0x0000 ; ahn8_fs.c:164      LDI16 RP0,0
.org 0x26DC
    BEQ +2 ; ahn8_fs.c:165      BEQ +2
.org 0x26DE
    INC16 RP0 ; ahn8_fs.c:166      INC16 RP0
.org 0x26E0
    JMP 0x26E7 ; ahn8_fs.c:167      JMP L_26
.org 0x26E3
    LDI16 RP0,0x0000 ; ahn8_fs.c:169      LDI16 RP0,0
.org 0x26E7
    OR R0,R1 ; ahn8_fs.c:171      OR R0,R1
.org 0x26E9
    BNE +3 ; ahn8_fs.c:172      BNE +3
.org 0x26EB
    JMP 0x26F5 ; ahn8_fs.c:173      JMP L_23
.org 0x26EE
    LDI16 RP0,0x0101 ; ahn8_fs.c:174      LDI16 RP0,0x0101
.org 0x26F2
    JMP 0x2DA5 ; ahn8_fs.c:175      JMP L_1
.org 0x26F5
    LDI16 RP0,0x8336 ; ahn8_fs.c:178      LDI16 RP0,g_partition_512
.org 0x26F9
    PUSH16 RP0 ; ahn8_fs.c:179      PUSH16 RP0
.org 0x26FB
    LDI16 RP0,0x01C6 ; ahn8_fs.c:180      LDI16 RP0,0x01C6
.org 0x26FF
    PUSH16 RP0 ; ahn8_fs.c:181      PUSH16 RP0
.org 0x2701
    CALL 0x36B9 ; ahn8_fs.c:182      CALL fn_read32_39
.org 0x2704
    ADJSP +4 ; ahn8_fs.c:183      ADJSP +4
.org 0x2706
    LDI16 RP0,0x0008 ; ahn8_fs.c:184      LDI16 RP0,8
.org 0x270A
    ADD16 RP0,RP3 ; ahn8_fs.c:185      ADD16 RP0,RP3
.org 0x270C
    PUSH16 RP0 ; ahn8_fs.c:186      PUSH16 RP0
.org 0x270E
    LDI16 RP0,0x01CA ; ahn8_fs.c:187      LDI16 RP0,0x01CA
.org 0x2712
    PUSH16 RP0 ; ahn8_fs.c:188      PUSH16 RP0
.org 0x2714
    CALL 0x36B9 ; ahn8_fs.c:189      CALL fn_read32_39
.org 0x2717
    ADJSP +4 ; ahn8_fs.c:190      ADJSP +4
.org 0x2719
    LDI16 RP0,0x8336 ; ahn8_fs.c:192      LDI16 RP0,g_partition_512
.org 0x271D
    LDI16 RP1,0x0002 ; ahn8_fs.c:193      LDI16 RP1,2
.org 0x2721
    ADD16 RP0,RP1 ; ahn8_fs.c:194      ADD16 RP0,RP1
.org 0x2723
    LDX16 RP0,[RP0] ; ahn8_fs.c:195      LDX16 RP0,[RP0]
.org 0x2725
    LDI16 RP1,0x0000 ; ahn8_fs.c:196      LDI16 RP1,0x0000
.org 0x2729
    CMP16 RP0,RP1 ; ahn8_fs.c:197      CMP16 RP0,RP1
.org 0x272B
    BEQ +3 ; ahn8_fs.c:198      BEQ +3
.org 0x272D
    JMP 0x2753 ; ahn8_fs.c:199      JMP L_29
.org 0x2730
    LDI16 RP0,0x8336 ; ahn8_fs.c:200      LDI16 RP0,g_partition_512
.org 0x2734
    LDX16 RP0,[RP0] ; ahn8_fs.c:201      LDX16 RP0,[RP0]
.org 0x2736
    LDI16 RP1,0x0040 ; ahn8_fs.c:202      LDI16 RP1,0x0040
.org 0x273A
    CMP16 RP0,RP1 ; ahn8_fs.c:203      CMP16 RP0,RP1
.org 0x273C
    LDI16 RP0,0x0001 ; ahn8_fs.c:204      LDI16 RP0,1
.org 0x2740
    BLO +4 ; ahn8_fs.c:205      BLO +4
.org 0x2742
    LDI16 RP0,0x0000 ; ahn8_fs.c:206      LDI16 RP0,0
.org 0x2746
    OR R0,R1 ; ahn8_fs.c:207      OR R0,R1
.org 0x2748
    LDI16 RP0,0x0000 ; ahn8_fs.c:208      LDI16 RP0,0
.org 0x274C
    BEQ +2 ; ahn8_fs.c:209      BEQ +2
.org 0x274E
    INC16 RP0 ; ahn8_fs.c:210      INC16 RP0
.org 0x2750
    JMP 0x2757 ; ahn8_fs.c:211      JMP L_30
.org 0x2753
    LDI16 RP0,0x0000 ; ahn8_fs.c:213      LDI16 RP0,0
.org 0x2757
    OR R0,R1 ; ahn8_fs.c:215      OR R0,R1
.org 0x2759
    BNE +3 ; ahn8_fs.c:216      BNE +3
.org 0x275B
    JMP 0x2765 ; ahn8_fs.c:217      JMP L_27
.org 0x275E
    LDI16 RP0,0x0101 ; ahn8_fs.c:218      LDI16 RP0,0x0101
.org 0x2762
    JMP 0x2DA5 ; ahn8_fs.c:219      JMP L_1
.org 0x2765
    LDI16 RP0,0x000C ; ahn8_fs.c:222      LDI16 RP0,12
.org 0x2769
    ADD16 RP0,RP3 ; ahn8_fs.c:223      ADD16 RP0,RP3
.org 0x276B
    PUSH16 RP0 ; ahn8_fs.c:224      PUSH16 RP0
.org 0x276D
    LDI16 RP0,0x8336 ; ahn8_fs.c:225      LDI16 RP0,g_partition_512
.org 0x2771
    PUSH16 RP0 ; ahn8_fs.c:226      PUSH16 RP0
.org 0x2773
    LDI16 RP0,0x0008 ; ahn8_fs.c:227      LDI16 RP0,8
.org 0x2777
    ADD16 RP0,RP3 ; ahn8_fs.c:228      ADD16 RP0,RP3
.org 0x2779
    PUSH16 RP0 ; ahn8_fs.c:229      PUSH16 RP0
.org 0x277B
    CALL 0x38BD ; ahn8_fs.c:230      CALL fn_add32_44
.org 0x277E
    ADJSP +6 ; ahn8_fs.c:231      ADJSP +6
.org 0x2780
    OR R0,R1 ; ahn8_fs.c:232      OR R0,R1
.org 0x2782
    BEQ +3 ; ahn8_fs.c:233      BEQ +3
.org 0x2784
    JMP 0x27A9 ; ahn8_fs.c:234      JMP L_33
.org 0x2787
    LDI16 RP0,0x0004 ; ahn8_fs.c:235      LDI16 RP0,4
.org 0x278B
    ADD16 RP0,RP3 ; ahn8_fs.c:236      ADD16 RP0,RP3
.org 0x278D
    PUSH16 RP0 ; ahn8_fs.c:237      PUSH16 RP0
.org 0x278F
    LDI16 RP0,0x000C ; ahn8_fs.c:238      LDI16 RP0,12
.org 0x2793
    ADD16 RP0,RP3 ; ahn8_fs.c:239      ADD16 RP0,RP3
.org 0x2795
    PUSH16 RP0 ; ahn8_fs.c:240      PUSH16 RP0
.org 0x2797
    CALL 0x3828 ; ahn8_fs.c:241      CALL fn_lt32_43
.org 0x279A
    ADJSP +4 ; ahn8_fs.c:242      ADJSP +4
.org 0x279C
    OR R0,R1 ; ahn8_fs.c:243      OR R0,R1
.org 0x279E
    LDI16 RP0,0x0000 ; ahn8_fs.c:244      LDI16 RP0,0
.org 0x27A2
    BEQ +2 ; ahn8_fs.c:245      BEQ +2
.org 0x27A4
    INC16 RP0 ; ahn8_fs.c:246      INC16 RP0
.org 0x27A6
    JMP 0x27AD ; ahn8_fs.c:247      JMP L_34
.org 0x27A9
    LDI16 RP0,0x0001 ; ahn8_fs.c:249      LDI16 RP0,1
.org 0x27AD
    OR R0,R1 ; ahn8_fs.c:251      OR R0,R1
.org 0x27AF
    BNE +3 ; ahn8_fs.c:252      BNE +3
.org 0x27B1
    JMP 0x27BB ; ahn8_fs.c:253      JMP L_31
.org 0x27B4
    LDI16 RP0,0x0101 ; ahn8_fs.c:254      LDI16 RP0,0x0101
.org 0x27B8
    JMP 0x2DA5 ; ahn8_fs.c:255      JMP L_1
.org 0x27BB
    LDI16 RP0,0x8336 ; ahn8_fs.c:258      LDI16 RP0,g_partition_512
.org 0x27BF
    PUSH16 RP0 ; ahn8_fs.c:259      PUSH16 RP0
.org 0x27C1
    CALL 0x3C14 ; ahn8_fs.c:260      CALL fn_block_49
.org 0x27C4
    ADJSP +2 ; ahn8_fs.c:261      ADJSP +2
.org 0x27C6
    STXI16 [RP3+32],RP0 ; ahn8_fs.c:262      STXI16 [RP3+32],RP0
.org 0x27C9
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:263      LDXI16 RP0,[RP3+32]
.org 0x27CC
    OR R0,R1 ; ahn8_fs.c:264      OR R0,R1
.org 0x27CE
    BNE +3 ; ahn8_fs.c:265      BNE +3
.org 0x27D0
    JMP 0x27D9 ; ahn8_fs.c:266      JMP L_35
.org 0x27D3
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:267      LDXI16 RP0,[RP3+32]
.org 0x27D6
    JMP 0x2DA5 ; ahn8_fs.c:268      JMP L_1
.org 0x27D9
    LDI16 RP0,0x01FE ; ahn8_fs.c:271      LDI16 RP0,0x01FE
.org 0x27DD
    PUSH16 RP0 ; ahn8_fs.c:272      PUSH16 RP0
.org 0x27DF
    CALL 0x3655 ; ahn8_fs.c:273      CALL fn_word_at_38
.org 0x27E2
    ADJSP +2 ; ahn8_fs.c:274      ADJSP +2
.org 0x27E4
    LDI16 RP1,0xAA55 ; ahn8_fs.c:275      LDI16 RP1,0xAA55
.org 0x27E8
    CMP16 RP0,RP1 ; ahn8_fs.c:276      CMP16 RP0,RP1
.org 0x27EA
    BEQ +3 ; ahn8_fs.c:277      BEQ +3
.org 0x27EC
    JMP 0x2817 ; ahn8_fs.c:278      JMP L_47
.org 0x27EF
    LDI16 RP0,0x000B ; ahn8_fs.c:279      LDI16 RP0,0x000B
.org 0x27F3
    PUSH16 RP0 ; ahn8_fs.c:280      PUSH16 RP0
.org 0x27F5
    CALL 0x3655 ; ahn8_fs.c:281      CALL fn_word_at_38
.org 0x27F8
    ADJSP +2 ; ahn8_fs.c:282      ADJSP +2
.org 0x27FA
    LDI16 RP1,0x0200 ; ahn8_fs.c:283      LDI16 RP1,0x0200
.org 0x27FE
    CMP16 RP0,RP1 ; ahn8_fs.c:284      CMP16 RP0,RP1
.org 0x2800
    LDI16 RP0,0x0001 ; ahn8_fs.c:285      LDI16 RP0,1
.org 0x2804
    BNE +4 ; ahn8_fs.c:286      BNE +4
.org 0x2806
    LDI16 RP0,0x0000 ; ahn8_fs.c:287      LDI16 RP0,0
.org 0x280A
    OR R0,R1 ; ahn8_fs.c:288      OR R0,R1
.org 0x280C
    LDI16 RP0,0x0000 ; ahn8_fs.c:289      LDI16 RP0,0
.org 0x2810
    BEQ +2 ; ahn8_fs.c:290      BEQ +2
.org 0x2812
    INC16 RP0 ; ahn8_fs.c:291      INC16 RP0
.org 0x2814
    JMP 0x281B ; ahn8_fs.c:292      JMP L_48
.org 0x2817
    LDI16 RP0,0x0001 ; ahn8_fs.c:294      LDI16 RP0,1
.org 0x281B
    OR R0,R1 ; ahn8_fs.c:296      OR R0,R1
.org 0x281D
    BEQ +3 ; ahn8_fs.c:297      BEQ +3
.org 0x281F
    JMP 0x284A ; ahn8_fs.c:298      JMP L_45
.org 0x2822
    LDI16 RP0,0x0011 ; ahn8_fs.c:299      LDI16 RP0,0x0011
.org 0x2826
    PUSH16 RP0 ; ahn8_fs.c:300      PUSH16 RP0
.org 0x2828
    CALL 0x3655 ; ahn8_fs.c:301      CALL fn_word_at_38
.org 0x282B
    ADJSP +2 ; ahn8_fs.c:302      ADJSP +2
.org 0x282D
    LDI16 RP1,0x0000 ; ahn8_fs.c:303      LDI16 RP1,0x0000
.org 0x2831
    CMP16 RP0,RP1 ; ahn8_fs.c:304      CMP16 RP0,RP1
.org 0x2833
    LDI16 RP0,0x0001 ; ahn8_fs.c:305      LDI16 RP0,1
.org 0x2837
    BNE +4 ; ahn8_fs.c:306      BNE +4
.org 0x2839
    LDI16 RP0,0x0000 ; ahn8_fs.c:307      LDI16 RP0,0
.org 0x283D
    OR R0,R1 ; ahn8_fs.c:308      OR R0,R1
.org 0x283F
    LDI16 RP0,0x0000 ; ahn8_fs.c:309      LDI16 RP0,0
.org 0x2843
    BEQ +2 ; ahn8_fs.c:310      BEQ +2
.org 0x2845
    INC16 RP0 ; ahn8_fs.c:311      INC16 RP0
.org 0x2847
    JMP 0x284E ; ahn8_fs.c:312      JMP L_46
.org 0x284A
    LDI16 RP0,0x0001 ; ahn8_fs.c:314      LDI16 RP0,1
.org 0x284E
    OR R0,R1 ; ahn8_fs.c:316      OR R0,R1
.org 0x2850
    BEQ +3 ; ahn8_fs.c:317      BEQ +3
.org 0x2852
    JMP 0x287D ; ahn8_fs.c:318      JMP L_43
.org 0x2855
    LDI16 RP0,0x0013 ; ahn8_fs.c:319      LDI16 RP0,0x0013
.org 0x2859
    PUSH16 RP0 ; ahn8_fs.c:320      PUSH16 RP0
.org 0x285B
    CALL 0x3655 ; ahn8_fs.c:321      CALL fn_word_at_38
.org 0x285E
    ADJSP +2 ; ahn8_fs.c:322      ADJSP +2
.org 0x2860
    LDI16 RP1,0x0000 ; ahn8_fs.c:323      LDI16 RP1,0x0000
.org 0x2864
    CMP16 RP0,RP1 ; ahn8_fs.c:324      CMP16 RP0,RP1
.org 0x2866
    LDI16 RP0,0x0001 ; ahn8_fs.c:325      LDI16 RP0,1
.org 0x286A
    BNE +4 ; ahn8_fs.c:326      BNE +4
.org 0x286C
    LDI16 RP0,0x0000 ; ahn8_fs.c:327      LDI16 RP0,0
.org 0x2870
    OR R0,R1 ; ahn8_fs.c:328      OR R0,R1
.org 0x2872
    LDI16 RP0,0x0000 ; ahn8_fs.c:329      LDI16 RP0,0
.org 0x2876
    BEQ +2 ; ahn8_fs.c:330      BEQ +2
.org 0x2878
    INC16 RP0 ; ahn8_fs.c:331      INC16 RP0
.org 0x287A
    JMP 0x2881 ; ahn8_fs.c:332      JMP L_44
.org 0x287D
    LDI16 RP0,0x0001 ; ahn8_fs.c:334      LDI16 RP0,1
.org 0x2881
    OR R0,R1 ; ahn8_fs.c:336      OR R0,R1
.org 0x2883
    BEQ +3 ; ahn8_fs.c:337      BEQ +3
.org 0x2885
    JMP 0x28B0 ; ahn8_fs.c:338      JMP L_41
.org 0x2888
    LDI16 RP0,0x0016 ; ahn8_fs.c:339      LDI16 RP0,0x0016
.org 0x288C
    PUSH16 RP0 ; ahn8_fs.c:340      PUSH16 RP0
.org 0x288E
    CALL 0x3655 ; ahn8_fs.c:341      CALL fn_word_at_38
.org 0x2891
    ADJSP +2 ; ahn8_fs.c:342      ADJSP +2
.org 0x2893
    LDI16 RP1,0x0000 ; ahn8_fs.c:343      LDI16 RP1,0x0000
.org 0x2897
    CMP16 RP0,RP1 ; ahn8_fs.c:344      CMP16 RP0,RP1
.org 0x2899
    LDI16 RP0,0x0001 ; ahn8_fs.c:345      LDI16 RP0,1
.org 0x289D
    BNE +4 ; ahn8_fs.c:346      BNE +4
.org 0x289F
    LDI16 RP0,0x0000 ; ahn8_fs.c:347      LDI16 RP0,0
.org 0x28A3
    OR R0,R1 ; ahn8_fs.c:348      OR R0,R1
.org 0x28A5
    LDI16 RP0,0x0000 ; ahn8_fs.c:349      LDI16 RP0,0
.org 0x28A9
    BEQ +2 ; ahn8_fs.c:350      BEQ +2
.org 0x28AB
    INC16 RP0 ; ahn8_fs.c:351      INC16 RP0
.org 0x28AD
    JMP 0x28B4 ; ahn8_fs.c:352      JMP L_42
.org 0x28B0
    LDI16 RP0,0x0001 ; ahn8_fs.c:354      LDI16 RP0,1
.org 0x28B4
    OR R0,R1 ; ahn8_fs.c:356      OR R0,R1
.org 0x28B6
    BEQ +3 ; ahn8_fs.c:357      BEQ +3
.org 0x28B8
    JMP 0x28E3 ; ahn8_fs.c:358      JMP L_39
.org 0x28BB
    LDI16 RP0,0x002A ; ahn8_fs.c:359      LDI16 RP0,0x002A
.org 0x28BF
    PUSH16 RP0 ; ahn8_fs.c:360      PUSH16 RP0
.org 0x28C1
    CALL 0x3655 ; ahn8_fs.c:361      CALL fn_word_at_38
.org 0x28C4
    ADJSP +2 ; ahn8_fs.c:362      ADJSP +2
.org 0x28C6
    LDI16 RP1,0x0000 ; ahn8_fs.c:363      LDI16 RP1,0x0000
.org 0x28CA
    CMP16 RP0,RP1 ; ahn8_fs.c:364      CMP16 RP0,RP1
.org 0x28CC
    LDI16 RP0,0x0001 ; ahn8_fs.c:365      LDI16 RP0,1
.org 0x28D0
    BNE +4 ; ahn8_fs.c:366      BNE +4
.org 0x28D2
    LDI16 RP0,0x0000 ; ahn8_fs.c:367      LDI16 RP0,0
.org 0x28D6
    OR R0,R1 ; ahn8_fs.c:368      OR R0,R1
.org 0x28D8
    LDI16 RP0,0x0000 ; ahn8_fs.c:369      LDI16 RP0,0
.org 0x28DC
    BEQ +2 ; ahn8_fs.c:370      BEQ +2
.org 0x28DE
    INC16 RP0 ; ahn8_fs.c:371      INC16 RP0
.org 0x28E0
    JMP 0x28E7 ; ahn8_fs.c:372      JMP L_40
.org 0x28E3
    LDI16 RP0,0x0001 ; ahn8_fs.c:374      LDI16 RP0,1
.org 0x28E7
    OR R0,R1 ; ahn8_fs.c:376      OR R0,R1
.org 0x28E9
    BNE +3 ; ahn8_fs.c:377      BNE +3
.org 0x28EB
    JMP 0x28F5 ; ahn8_fs.c:378      JMP L_37
.org 0x28EE
    LDI16 RP0,0x0101 ; ahn8_fs.c:379      LDI16 RP0,0x0101
.org 0x28F2
    JMP 0x2DA5 ; ahn8_fs.c:380      JMP L_1
.org 0x28F5
    LDI16 RP0,0x8136 ; ahn8_fs.c:383      LDI16 RP0,g_sector_0
.org 0x28F9
    LDI16 RP1,0x000D ; ahn8_fs.c:384      LDI16 RP1,0x000D
.org 0x28FD
    ADD16 RP0,RP1 ; ahn8_fs.c:385      ADD16 RP0,RP1
.org 0x28FF
    LDX R0,[RP0] ; ahn8_fs.c:386      LDX R0,[RP0]
.org 0x2901
    LDI R1,0x00 ; ahn8_fs.c:387      LDI R1,0
.org 0x2904
    ST16 [0x835E],RP0 ; ahn8_fs.c:388      ST16 [g_spc_552+0],RP0
.org 0x2908
    LD16 RP0,[0x835E] ; ahn8_fs.c:389      LD16 RP0,[g_spc_552]
.org 0x290C
    LDI16 RP1,0x0000 ; ahn8_fs.c:390      LDI16 RP1,0x0000
.org 0x2910
    CMP16 RP0,RP1 ; ahn8_fs.c:391      CMP16 RP0,RP1
.org 0x2912
    BNE +3 ; ahn8_fs.c:392      BNE +3
.org 0x2914
    JMP 0x2938 ; ahn8_fs.c:393      JMP L_53
.org 0x2917
    LD16 RP0,[0x835E] ; ahn8_fs.c:394      LD16 RP0,[g_spc_552]
.org 0x291B
    LDI16 RP1,0x0080 ; ahn8_fs.c:395      LDI16 RP1,0x0080
.org 0x291F
    CMP16 RP0,RP1 ; ahn8_fs.c:396      CMP16 RP0,RP1
.org 0x2921
    LDI16 RP0,0x0001 ; ahn8_fs.c:397      LDI16 RP0,1
.org 0x2925
    BHI +4 ; ahn8_fs.c:398      BHI +4
.org 0x2927
    LDI16 RP0,0x0000 ; ahn8_fs.c:399      LDI16 RP0,0
.org 0x292B
    OR R0,R1 ; ahn8_fs.c:400      OR R0,R1
.org 0x292D
    LDI16 RP0,0x0000 ; ahn8_fs.c:401      LDI16 RP0,0
.org 0x2931
    BEQ +2 ; ahn8_fs.c:402      BEQ +2
.org 0x2933
    INC16 RP0 ; ahn8_fs.c:403      INC16 RP0
.org 0x2935
    JMP 0x293C ; ahn8_fs.c:404      JMP L_54
.org 0x2938
    LDI16 RP0,0x0001 ; ahn8_fs.c:406      LDI16 RP0,1
.org 0x293C
    OR R0,R1 ; ahn8_fs.c:408      OR R0,R1
.org 0x293E
    BEQ +3 ; ahn8_fs.c:409      BEQ +3
.org 0x2940
    JMP 0x2964 ; ahn8_fs.c:410      JMP L_51
.org 0x2943
    LD16 RP0,[0x835E] ; ahn8_fs.c:411      LD16 RP0,[g_spc_552]
.org 0x2947
    PUSH16 RP0 ; ahn8_fs.c:412      PUSH16 RP0
.org 0x2949
    LD16 RP0,[0x835E] ; ahn8_fs.c:413      LD16 RP0,[g_spc_552]
.org 0x294D
    DEC16 RP0 ; ahn8_fs.c:414      DEC16 RP0
.org 0x294F
    MOV16 RP1,RP0 ; ahn8_fs.c:415      MOV16 RP1,RP0
.org 0x2951
    POP16 RP0 ; ahn8_fs.c:416      POP16 RP0
.org 0x2953
    AND R0,R2 ; ahn8_fs.c:417      AND R0,R2
.org 0x2955
    AND R1,R3 ; ahn8_fs.c:418      AND R1,R3
.org 0x2957
    OR R0,R1 ; ahn8_fs.c:419      OR R0,R1
.org 0x2959
    LDI16 RP0,0x0000 ; ahn8_fs.c:420      LDI16 RP0,0
.org 0x295D
    BEQ +2 ; ahn8_fs.c:421      BEQ +2
.org 0x295F
    INC16 RP0 ; ahn8_fs.c:422      INC16 RP0
.org 0x2961
    JMP 0x2968 ; ahn8_fs.c:423      JMP L_52
.org 0x2964
    LDI16 RP0,0x0001 ; ahn8_fs.c:425      LDI16 RP0,1
.org 0x2968
    OR R0,R1 ; ahn8_fs.c:427      OR R0,R1
.org 0x296A
    BNE +3 ; ahn8_fs.c:428      BNE +3
.org 0x296C
    JMP 0x2976 ; ahn8_fs.c:429      JMP L_49
.org 0x296F
    LDI16 RP0,0x0101 ; ahn8_fs.c:430      LDI16 RP0,0x0101
.org 0x2973
    JMP 0x2DA5 ; ahn8_fs.c:431      JMP L_1
.org 0x2976
    LDI16 RP0,0x000E ; ahn8_fs.c:434      LDI16 RP0,0x000E
.org 0x297A
    PUSH16 RP0 ; ahn8_fs.c:435      PUSH16 RP0
.org 0x297C
    CALL 0x3655 ; ahn8_fs.c:436      CALL fn_word_at_38
.org 0x297F
    ADJSP +2 ; ahn8_fs.c:437      ADJSP +2
.org 0x2981
    STXI16 [RP3+34],RP0 ; ahn8_fs.c:438      STXI16 [RP3+34],RP0
.org 0x2984
    LDI16 RP0,0x8136 ; ahn8_fs.c:439      LDI16 RP0,g_sector_0
.org 0x2988
    LDI16 RP1,0x0010 ; ahn8_fs.c:440      LDI16 RP1,0x0010
.org 0x298C
    ADD16 RP0,RP1 ; ahn8_fs.c:441      ADD16 RP0,RP1
.org 0x298E
    LDX R0,[RP0] ; ahn8_fs.c:442      LDX R0,[RP0]
.org 0x2990
    LDI R1,0x00 ; ahn8_fs.c:443      LDI R1,0
.org 0x2993
    STXI16 [RP3+36],RP0 ; ahn8_fs.c:444      STXI16 [RP3+36],RP0
.org 0x2996
    LDI16 RP0,0x0028 ; ahn8_fs.c:445      LDI16 RP0,0x0028
.org 0x299A
    PUSH16 RP0 ; ahn8_fs.c:446      PUSH16 RP0
.org 0x299C
    CALL 0x3655 ; ahn8_fs.c:447      CALL fn_word_at_38
.org 0x299F
    ADJSP +2 ; ahn8_fs.c:448      ADJSP +2
.org 0x29A1
    STXI16 [RP3+40],RP0 ; ahn8_fs.c:449      STXI16 [RP3+40],RP0
.org 0x29A4
    LDXI16 RP0,[RP3+34] ; ahn8_fs.c:451      LDXI16 RP0,[RP3+34]
.org 0x29A7
    LDI16 RP1,0x0001 ; ahn8_fs.c:452      LDI16 RP1,0x0001
.org 0x29AB
    CMP16 RP0,RP1 ; ahn8_fs.c:453      CMP16 RP0,RP1
.org 0x29AD
    BHS +3 ; ahn8_fs.c:454      BHS +3
.org 0x29AF
    JMP 0x29F1 ; ahn8_fs.c:455      JMP L_59
.org 0x29B2
    LDXI16 RP0,[RP3+36] ; ahn8_fs.c:456      LDXI16 RP0,[RP3+36]
.org 0x29B5
    LDI16 RP1,0x0001 ; ahn8_fs.c:457      LDI16 RP1,0x0001
.org 0x29B9
    CMP16 RP0,RP1 ; ahn8_fs.c:458      CMP16 RP0,RP1
.org 0x29BB
    BNE +3 ; ahn8_fs.c:459      BNE +3
.org 0x29BD
    JMP 0x29E0 ; ahn8_fs.c:460      JMP L_61
.org 0x29C0
    LDXI16 RP0,[RP3+36] ; ahn8_fs.c:461      LDXI16 RP0,[RP3+36]
.org 0x29C3
    LDI16 RP1,0x0002 ; ahn8_fs.c:462      LDI16 RP1,0x0002
.org 0x29C7
    CMP16 RP0,RP1 ; ahn8_fs.c:463      CMP16 RP0,RP1
.org 0x29C9
    LDI16 RP0,0x0001 ; ahn8_fs.c:464      LDI16 RP0,1
.org 0x29CD
    BNE +4 ; ahn8_fs.c:465      BNE +4
.org 0x29CF
    LDI16 RP0,0x0000 ; ahn8_fs.c:466      LDI16 RP0,0
.org 0x29D3
    OR R0,R1 ; ahn8_fs.c:467      OR R0,R1
.org 0x29D5
    LDI16 RP0,0x0000 ; ahn8_fs.c:468      LDI16 RP0,0
.org 0x29D9
    BEQ +2 ; ahn8_fs.c:469      BEQ +2
.org 0x29DB
    INC16 RP0 ; ahn8_fs.c:470      INC16 RP0
.org 0x29DD
    JMP 0x29E4 ; ahn8_fs.c:471      JMP L_62
.org 0x29E0
    LDI16 RP0,0x0000 ; ahn8_fs.c:473      LDI16 RP0,0
.org 0x29E4
    OR R0,R1 ; ahn8_fs.c:475      OR R0,R1
.org 0x29E6
    LDI16 RP0,0x0000 ; ahn8_fs.c:476      LDI16 RP0,0
.org 0x29EA
    BEQ +2 ; ahn8_fs.c:477      BEQ +2
.org 0x29EC
    INC16 RP0 ; ahn8_fs.c:478      INC16 RP0
.org 0x29EE
    JMP 0x29F5 ; ahn8_fs.c:479      JMP L_60
.org 0x29F1
    LDI16 RP0,0x0001 ; ahn8_fs.c:481      LDI16 RP0,1
.org 0x29F5
    OR R0,R1 ; ahn8_fs.c:483      OR R0,R1
.org 0x29F7
    BEQ +3 ; ahn8_fs.c:484      BEQ +3
.org 0x29F9
    JMP 0x2A14 ; ahn8_fs.c:485      JMP L_57
.org 0x29FC
    LDXI16 RP0,[RP3+40] ; ahn8_fs.c:486      LDXI16 RP0,[RP3+40]
.org 0x29FF
    LDI16 RP1,0x0080 ; ahn8_fs.c:487      LDI16 RP1,0x0080
.org 0x2A03
    AND R0,R2 ; ahn8_fs.c:488      AND R0,R2
.org 0x2A05
    AND R1,R3 ; ahn8_fs.c:489      AND R1,R3
.org 0x2A07
    OR R0,R1 ; ahn8_fs.c:490      OR R0,R1
.org 0x2A09
    LDI16 RP0,0x0000 ; ahn8_fs.c:491      LDI16 RP0,0
.org 0x2A0D
    BEQ +2 ; ahn8_fs.c:492      BEQ +2
.org 0x2A0F
    INC16 RP0 ; ahn8_fs.c:493      INC16 RP0
.org 0x2A11
    JMP 0x2A18 ; ahn8_fs.c:494      JMP L_58
.org 0x2A14
    LDI16 RP0,0x0001 ; ahn8_fs.c:496      LDI16 RP0,1
.org 0x2A18
    OR R0,R1 ; ahn8_fs.c:498      OR R0,R1
.org 0x2A1A
    BNE +3 ; ahn8_fs.c:499      BNE +3
.org 0x2A1C
    JMP 0x2A26 ; ahn8_fs.c:500      JMP L_55
.org 0x2A1F
    LDI16 RP0,0x0101 ; ahn8_fs.c:501      LDI16 RP0,0x0101
.org 0x2A23
    JMP 0x2DA5 ; ahn8_fs.c:502      JMP L_1
.org 0x2A26
    LDI16 RP0,0x0010 ; ahn8_fs.c:505      LDI16 RP0,16
.org 0x2A2A
    ADD16 RP0,RP3 ; ahn8_fs.c:506      ADD16 RP0,RP3
.org 0x2A2C
    PUSH16 RP0 ; ahn8_fs.c:507      PUSH16 RP0
.org 0x2A2E
    LDI16 RP0,0x0020 ; ahn8_fs.c:508      LDI16 RP0,0x0020
.org 0x2A32
    PUSH16 RP0 ; ahn8_fs.c:509      PUSH16 RP0
.org 0x2A34
    CALL 0x36B9 ; ahn8_fs.c:510      CALL fn_read32_39
.org 0x2A37
    ADJSP +4 ; ahn8_fs.c:511      ADJSP +4
.org 0x2A39
    LDI16 RP0,0x8342 ; ahn8_fs.c:512      LDI16 RP0,g_fat_size_524
.org 0x2A3D
    PUSH16 RP0 ; ahn8_fs.c:513      PUSH16 RP0
.org 0x2A3F
    LDI16 RP0,0x0024 ; ahn8_fs.c:514      LDI16 RP0,0x0024
.org 0x2A43
    PUSH16 RP0 ; ahn8_fs.c:515      PUSH16 RP0
.org 0x2A45
    CALL 0x36B9 ; ahn8_fs.c:516      CALL fn_read32_39
.org 0x2A48
    ADJSP +4 ; ahn8_fs.c:517      ADJSP +4
.org 0x2A4A
    LDI16 RP0,0x834E ; ahn8_fs.c:518      LDI16 RP0,g_root_536
.org 0x2A4E
    PUSH16 RP0 ; ahn8_fs.c:519      PUSH16 RP0
.org 0x2A50
    LDI16 RP0,0x002C ; ahn8_fs.c:520      LDI16 RP0,0x002C
.org 0x2A54
    PUSH16 RP0 ; ahn8_fs.c:521      PUSH16 RP0
.org 0x2A56
    CALL 0x36B9 ; ahn8_fs.c:522      CALL fn_read32_39
.org 0x2A59
    ADJSP +4 ; ahn8_fs.c:523      ADJSP +4
.org 0x2A5B
    LDI16 RP0,0x8342 ; ahn8_fs.c:525      LDI16 RP0,g_fat_size_524
.org 0x2A5F
    LDX16 RP0,[RP0] ; ahn8_fs.c:526      LDX16 RP0,[RP0]
.org 0x2A61
    LDI16 RP1,0x0000 ; ahn8_fs.c:527      LDI16 RP1,0x0000
.org 0x2A65
    CMP16 RP0,RP1 ; ahn8_fs.c:528      CMP16 RP0,RP1
.org 0x2A67
    BEQ +3 ; ahn8_fs.c:529      BEQ +3
.org 0x2A69
    JMP 0x2A95 ; ahn8_fs.c:530      JMP L_67
.org 0x2A6C
    LDI16 RP0,0x8342 ; ahn8_fs.c:531      LDI16 RP0,g_fat_size_524
.org 0x2A70
    LDI16 RP1,0x0002 ; ahn8_fs.c:532      LDI16 RP1,2
.org 0x2A74
    ADD16 RP0,RP1 ; ahn8_fs.c:533      ADD16 RP0,RP1
.org 0x2A76
    LDX16 RP0,[RP0] ; ahn8_fs.c:534      LDX16 RP0,[RP0]
.org 0x2A78
    LDI16 RP1,0x0000 ; ahn8_fs.c:535      LDI16 RP1,0x0000
.org 0x2A7C
    CMP16 RP0,RP1 ; ahn8_fs.c:536      CMP16 RP0,RP1
.org 0x2A7E
    LDI16 RP0,0x0001 ; ahn8_fs.c:537      LDI16 RP0,1
.org 0x2A82
    BEQ +4 ; ahn8_fs.c:538      BEQ +4
.org 0x2A84
    LDI16 RP0,0x0000 ; ahn8_fs.c:539      LDI16 RP0,0
.org 0x2A88
    OR R0,R1 ; ahn8_fs.c:540      OR R0,R1
.org 0x2A8A
    LDI16 RP0,0x0000 ; ahn8_fs.c:541      LDI16 RP0,0
.org 0x2A8E
    BEQ +2 ; ahn8_fs.c:542      BEQ +2
.org 0x2A90
    INC16 RP0 ; ahn8_fs.c:543      INC16 RP0
.org 0x2A92
    JMP 0x2A99 ; ahn8_fs.c:544      JMP L_68
.org 0x2A95
    LDI16 RP0,0x0000 ; ahn8_fs.c:546      LDI16 RP0,0
.org 0x2A99
    OR R0,R1 ; ahn8_fs.c:548      OR R0,R1
.org 0x2A9B
    BEQ +3 ; ahn8_fs.c:549      BEQ +3
.org 0x2A9D
    JMP 0x2AC2 ; ahn8_fs.c:550      JMP L_65
.org 0x2AA0
    LDI16 RP0,0x0008 ; ahn8_fs.c:551      LDI16 RP0,8
.org 0x2AA4
    ADD16 RP0,RP3 ; ahn8_fs.c:552      ADD16 RP0,RP3
.org 0x2AA6
    PUSH16 RP0 ; ahn8_fs.c:553      PUSH16 RP0
.org 0x2AA8
    LDI16 RP0,0x0010 ; ahn8_fs.c:554      LDI16 RP0,16
.org 0x2AAC
    ADD16 RP0,RP3 ; ahn8_fs.c:555      ADD16 RP0,RP3
.org 0x2AAE
    PUSH16 RP0 ; ahn8_fs.c:556      PUSH16 RP0
.org 0x2AB0
    CALL 0x3828 ; ahn8_fs.c:557      CALL fn_lt32_43
.org 0x2AB3
    ADJSP +4 ; ahn8_fs.c:558      ADJSP +4
.org 0x2AB5
    OR R0,R1 ; ahn8_fs.c:559      OR R0,R1
.org 0x2AB7
    LDI16 RP0,0x0000 ; ahn8_fs.c:560      LDI16 RP0,0
.org 0x2ABB
    BEQ +2 ; ahn8_fs.c:561      BEQ +2
.org 0x2ABD
    INC16 RP0 ; ahn8_fs.c:562      INC16 RP0
.org 0x2ABF
    JMP 0x2AC6 ; ahn8_fs.c:563      JMP L_66
.org 0x2AC2
    LDI16 RP0,0x0001 ; ahn8_fs.c:565      LDI16 RP0,1
.org 0x2AC6
    OR R0,R1 ; ahn8_fs.c:567      OR R0,R1
.org 0x2AC8
    BNE +3 ; ahn8_fs.c:568      BNE +3
.org 0x2ACA
    JMP 0x2AD4 ; ahn8_fs.c:569      JMP L_63
.org 0x2ACD
    LDI16 RP0,0x0101 ; ahn8_fs.c:570      LDI16 RP0,0x0101
.org 0x2AD1
    JMP 0x2DA5 ; ahn8_fs.c:571      JMP L_1
.org 0x2AD4
    LDI16 RP0,0x833A ; ahn8_fs.c:574      LDI16 RP0,g_volume_end_516
.org 0x2AD8
    PUSH16 RP0 ; ahn8_fs.c:575      PUSH16 RP0
.org 0x2ADA
    LDI16 RP0,0x8336 ; ahn8_fs.c:576      LDI16 RP0,g_partition_512
.org 0x2ADE
    PUSH16 RP0 ; ahn8_fs.c:577      PUSH16 RP0
.org 0x2AE0
    LDI16 RP0,0x0010 ; ahn8_fs.c:578      LDI16 RP0,16
.org 0x2AE4
    ADD16 RP0,RP3 ; ahn8_fs.c:579      ADD16 RP0,RP3
.org 0x2AE6
    PUSH16 RP0 ; ahn8_fs.c:580      PUSH16 RP0
.org 0x2AE8
    CALL 0x38BD ; ahn8_fs.c:581      CALL fn_add32_44
.org 0x2AEB
    ADJSP +6 ; ahn8_fs.c:582      ADJSP +6
.org 0x2AED
    OR R0,R1 ; ahn8_fs.c:583      OR R0,R1
.org 0x2AEF
    BNE +3 ; ahn8_fs.c:584      BNE +3
.org 0x2AF1
    JMP 0x2AFB ; ahn8_fs.c:585      JMP L_69
.org 0x2AF4
    LDI16 RP0,0x0101 ; ahn8_fs.c:586      LDI16 RP0,0x0101
.org 0x2AF8
    JMP 0x2DA5 ; ahn8_fs.c:587      JMP L_1
.org 0x2AFB
    LDI16 RP0,0x833E ; ahn8_fs.c:590      LDI16 RP0,g_fat_start_520
.org 0x2AFF
    PUSH16 RP0 ; ahn8_fs.c:591      PUSH16 RP0
.org 0x2B01
    LDI16 RP0,0x8336 ; ahn8_fs.c:592      LDI16 RP0,g_partition_512
.org 0x2B05
    PUSH16 RP0 ; ahn8_fs.c:593      PUSH16 RP0
.org 0x2B07
    CALL 0x375D ; ahn8_fs.c:594      CALL fn_copy32_41
.org 0x2B0A
    ADJSP +4 ; ahn8_fs.c:595      ADJSP +4
.org 0x2B0C
    LDI16 RP0,0x833E ; ahn8_fs.c:596      LDI16 RP0,g_fat_start_520
.org 0x2B10
    PUSH16 RP0 ; ahn8_fs.c:597      PUSH16 RP0
.org 0x2B12
    LDXI16 RP0,[RP3+34] ; ahn8_fs.c:598      LDXI16 RP0,[RP3+34]
.org 0x2B15
    PUSH16 RP0 ; ahn8_fs.c:599      PUSH16 RP0
.org 0x2B17
    CALL 0x39C6 ; ahn8_fs.c:600      CALL fn_add16_45
.org 0x2B1A
    ADJSP +4 ; ahn8_fs.c:601      ADJSP +4
.org 0x2B1C
    OR R0,R1 ; ahn8_fs.c:602      OR R0,R1
.org 0x2B1E
    BNE +3 ; ahn8_fs.c:603      BNE +3
.org 0x2B20
    JMP 0x2B2A ; ahn8_fs.c:604      JMP L_71
.org 0x2B23
    LDI16 RP0,0x0101 ; ahn8_fs.c:605      LDI16 RP0,0x0101
.org 0x2B27
    JMP 0x2DA5 ; ahn8_fs.c:606      JMP L_1
.org 0x2B2A
    LDI16 RP0,0x0018 ; ahn8_fs.c:609      LDI16 RP0,24
.org 0x2B2E
    ADD16 RP0,RP3 ; ahn8_fs.c:610      ADD16 RP0,RP3
.org 0x2B30
    PUSH16 RP0 ; ahn8_fs.c:611      PUSH16 RP0
.org 0x2B32
    LDXI16 RP0,[RP3+34] ; ahn8_fs.c:612      LDXI16 RP0,[RP3+34]
.org 0x2B35
    PUSH16 RP0 ; ahn8_fs.c:613      PUSH16 RP0
.org 0x2B37
    LDI16 RP0,0x0000 ; ahn8_fs.c:614      LDI16 RP0,0x0000
.org 0x2B3B
    PUSH16 RP0 ; ahn8_fs.c:615      PUSH16 RP0
.org 0x2B3D
    CALL 0x3711 ; ahn8_fs.c:616      CALL fn_set32_40
.org 0x2B40
    ADJSP +6 ; ahn8_fs.c:617      ADJSP +6
.org 0x2B42
    LDI16 RP0,0x0000 ; ahn8_fs.c:619      LDI16 RP0,0x0000
.org 0x2B46
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:620      STXI16 [RP3+38],RP0
.org 0x2B49
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:622      LDXI16 RP0,[RP3+38]
.org 0x2B4C
    LDXI16 RP1,[RP3+36] ; ahn8_fs.c:623      LDXI16 RP1,[RP3+36]
.org 0x2B4F
    CMP16 RP0,RP1 ; ahn8_fs.c:624      CMP16 RP0,RP1
.org 0x2B51
    BLO +3 ; ahn8_fs.c:625      BLO +3
.org 0x2B53
    JMP 0x2B8E ; ahn8_fs.c:626      JMP L_76
.org 0x2B56
    LDI16 RP0,0x0018 ; ahn8_fs.c:627      LDI16 RP0,24
.org 0x2B5A
    ADD16 RP0,RP3 ; ahn8_fs.c:628      ADD16 RP0,RP3
.org 0x2B5C
    PUSH16 RP0 ; ahn8_fs.c:629      PUSH16 RP0
.org 0x2B5E
    LDI16 RP0,0x0018 ; ahn8_fs.c:630      LDI16 RP0,24
.org 0x2B62
    ADD16 RP0,RP3 ; ahn8_fs.c:631      ADD16 RP0,RP3
.org 0x2B64
    PUSH16 RP0 ; ahn8_fs.c:632      PUSH16 RP0
.org 0x2B66
    LDI16 RP0,0x8342 ; ahn8_fs.c:633      LDI16 RP0,g_fat_size_524
.org 0x2B6A
    PUSH16 RP0 ; ahn8_fs.c:634      PUSH16 RP0
.org 0x2B6C
    CALL 0x38BD ; ahn8_fs.c:635      CALL fn_add32_44
.org 0x2B6F
    ADJSP +6 ; ahn8_fs.c:636      ADJSP +6
.org 0x2B71
    OR R0,R1 ; ahn8_fs.c:637      OR R0,R1
.org 0x2B73
    BNE +3 ; ahn8_fs.c:638      BNE +3
.org 0x2B75
    JMP 0x2B7F ; ahn8_fs.c:639      JMP L_77
.org 0x2B78
    LDI16 RP0,0x0101 ; ahn8_fs.c:640      LDI16 RP0,0x0101
.org 0x2B7C
    JMP 0x2DA5 ; ahn8_fs.c:641      JMP L_1
.org 0x2B7F
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:644      LDXI16 RP0,[RP3+38]
.org 0x2B82
    MOV16 RP2,RP0 ; ahn8_fs.c:645      MOV16 RP2,RP0
.org 0x2B84
    INC16 RP0 ; ahn8_fs.c:646      INC16 RP0
.org 0x2B86
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:647      STXI16 [RP3+38],RP0
.org 0x2B89
    MOV16 RP0,RP2 ; ahn8_fs.c:648      MOV16 RP0,RP2
.org 0x2B8B
    JMP 0x2B49 ; ahn8_fs.c:649      JMP L_74
.org 0x2B8E
    LDI16 RP0,0x0018 ; ahn8_fs.c:653      LDI16 RP0,24
.org 0x2B92
    ADD16 RP0,RP3 ; ahn8_fs.c:654      ADD16 RP0,RP3
.org 0x2B94
    PUSH16 RP0 ; ahn8_fs.c:655      PUSH16 RP0
.org 0x2B96
    LDI16 RP0,0x0010 ; ahn8_fs.c:656      LDI16 RP0,16
.org 0x2B9A
    ADD16 RP0,RP3 ; ahn8_fs.c:657      ADD16 RP0,RP3
.org 0x2B9C
    PUSH16 RP0 ; ahn8_fs.c:658      PUSH16 RP0
.org 0x2B9E
    CALL 0x3828 ; ahn8_fs.c:659      CALL fn_lt32_43
.org 0x2BA1
    ADJSP +4 ; ahn8_fs.c:660      ADJSP +4
.org 0x2BA3
    OR R0,R1 ; ahn8_fs.c:661      OR R0,R1
.org 0x2BA5
    LDI16 RP0,0x0000 ; ahn8_fs.c:662      LDI16 RP0,0
.org 0x2BA9
    BNE +2 ; ahn8_fs.c:663      BNE +2
.org 0x2BAB
    INC16 RP0 ; ahn8_fs.c:664      INC16 RP0
.org 0x2BAD
    OR R0,R1 ; ahn8_fs.c:665      OR R0,R1
.org 0x2BAF
    BEQ +3 ; ahn8_fs.c:666      BEQ +3
.org 0x2BB1
    JMP 0x2BDA ; ahn8_fs.c:667      JMP L_81
.org 0x2BB4
    LDI16 RP0,0x8346 ; ahn8_fs.c:668      LDI16 RP0,g_data_start_528
.org 0x2BB8
    PUSH16 RP0 ; ahn8_fs.c:669      PUSH16 RP0
.org 0x2BBA
    LDI16 RP0,0x8336 ; ahn8_fs.c:670      LDI16 RP0,g_partition_512
.org 0x2BBE
    PUSH16 RP0 ; ahn8_fs.c:671      PUSH16 RP0
.org 0x2BC0
    LDI16 RP0,0x0018 ; ahn8_fs.c:672      LDI16 RP0,24
.org 0x2BC4
    ADD16 RP0,RP3 ; ahn8_fs.c:673      ADD16 RP0,RP3
.org 0x2BC6
    PUSH16 RP0 ; ahn8_fs.c:674      PUSH16 RP0
.org 0x2BC8
    CALL 0x38BD ; ahn8_fs.c:675      CALL fn_add32_44
.org 0x2BCB
    ADJSP +6 ; ahn8_fs.c:676      ADJSP +6
.org 0x2BCD
    OR R0,R1 ; ahn8_fs.c:677      OR R0,R1
.org 0x2BCF
    LDI16 RP0,0x0000 ; ahn8_fs.c:678      LDI16 RP0,0
.org 0x2BD3
    BEQ +2 ; ahn8_fs.c:679      BEQ +2
.org 0x2BD5
    INC16 RP0 ; ahn8_fs.c:680      INC16 RP0
.org 0x2BD7
    JMP 0x2BDE ; ahn8_fs.c:681      JMP L_82
.org 0x2BDA
    LDI16 RP0,0x0001 ; ahn8_fs.c:683      LDI16 RP0,1
.org 0x2BDE
    OR R0,R1 ; ahn8_fs.c:685      OR R0,R1
.org 0x2BE0
    BNE +3 ; ahn8_fs.c:686      BNE +3
.org 0x2BE2
    JMP 0x2BEC ; ahn8_fs.c:687      JMP L_79
.org 0x2BE5
    LDI16 RP0,0x0101 ; ahn8_fs.c:688      LDI16 RP0,0x0101
.org 0x2BE9
    JMP 0x2DA5 ; ahn8_fs.c:689      JMP L_1
.org 0x2BEC
    LDI16 RP0,0x0014 ; ahn8_fs.c:692      LDI16 RP0,20
.org 0x2BF0
    ADD16 RP0,RP3 ; ahn8_fs.c:693      ADD16 RP0,RP3
.org 0x2BF2
    PUSH16 RP0 ; ahn8_fs.c:694      PUSH16 RP0
.org 0x2BF4
    LDI16 RP0,0x0010 ; ahn8_fs.c:695      LDI16 RP0,16
.org 0x2BF8
    ADD16 RP0,RP3 ; ahn8_fs.c:696      ADD16 RP0,RP3
.org 0x2BFA
    PUSH16 RP0 ; ahn8_fs.c:697      PUSH16 RP0
.org 0x2BFC
    LDI16 RP0,0x0018 ; ahn8_fs.c:698      LDI16 RP0,24
.org 0x2C00
    ADD16 RP0,RP3 ; ahn8_fs.c:699      ADD16 RP0,RP3
.org 0x2C02
    PUSH16 RP0 ; ahn8_fs.c:700      PUSH16 RP0
.org 0x2C04
    CALL 0x3A5C ; ahn8_fs.c:701      CALL fn_sub32_46
.org 0x2C07
    ADJSP +6 ; ahn8_fs.c:702      ADJSP +6
.org 0x2C09
    LD16 RP0,[0x835E] ; ahn8_fs.c:704      LD16 RP0,[g_spc_552]
.org 0x2C0D
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:705      STXI16 [RP3+38],RP0
.org 0x2C10
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:707      LDXI16 RP0,[RP3+38]
.org 0x2C13
    LDI16 RP1,0x0001 ; ahn8_fs.c:708      LDI16 RP1,0x0001
.org 0x2C17
    CMP16 RP0,RP1 ; ahn8_fs.c:709      CMP16 RP0,RP1
.org 0x2C19
    BHI +3 ; ahn8_fs.c:710      BHI +3
.org 0x2C1B
    JMP 0x2C38 ; ahn8_fs.c:711      JMP L_86
.org 0x2C1E
    LDI16 RP0,0x0014 ; ahn8_fs.c:712      LDI16 RP0,20
.org 0x2C22
    ADD16 RP0,RP3 ; ahn8_fs.c:713      ADD16 RP0,RP3
.org 0x2C24
    PUSH16 RP0 ; ahn8_fs.c:714      PUSH16 RP0
.org 0x2C26
    CALL 0x3B02 ; ahn8_fs.c:715      CALL fn_shr32_47
.org 0x2C29
    ADJSP +2 ; ahn8_fs.c:716      ADJSP +2
.org 0x2C2B
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:718      LDXI16 RP0,[RP3+38]
.org 0x2C2E
    SHR R1 ; ahn8_fs.c:719      SHR R1
.org 0x2C30
    RCR R0 ; ahn8_fs.c:720      RCR R0
.org 0x2C32
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:721      STXI16 [RP3+38],RP0
.org 0x2C35
    JMP 0x2C10 ; ahn8_fs.c:722      JMP L_84
.org 0x2C38
    LDI16 RP0,0x001C ; ahn8_fs.c:726      LDI16 RP0,28
.org 0x2C3C
    ADD16 RP0,RP3 ; ahn8_fs.c:727      ADD16 RP0,RP3
.org 0x2C3E
    PUSH16 RP0 ; ahn8_fs.c:728      PUSH16 RP0
.org 0x2C40
    LDI16 RP0,0xFFF5 ; ahn8_fs.c:729      LDI16 RP0,0xFFF5
.org 0x2C44
    PUSH16 RP0 ; ahn8_fs.c:730      PUSH16 RP0
.org 0x2C46
    LDI16 RP0,0x0000 ; ahn8_fs.c:731      LDI16 RP0,0x0000
.org 0x2C4A
    PUSH16 RP0 ; ahn8_fs.c:732      PUSH16 RP0
.org 0x2C4C
    CALL 0x3711 ; ahn8_fs.c:733      CALL fn_set32_40
.org 0x2C4F
    ADJSP +6 ; ahn8_fs.c:734      ADJSP +6
.org 0x2C51
    LDI16 RP0,0x0014 ; ahn8_fs.c:736      LDI16 RP0,20
.org 0x2C55
    ADD16 RP0,RP3 ; ahn8_fs.c:737      ADD16 RP0,RP3
.org 0x2C57
    PUSH16 RP0 ; ahn8_fs.c:738      PUSH16 RP0
.org 0x2C59
    LDI16 RP0,0x001C ; ahn8_fs.c:739      LDI16 RP0,28
.org 0x2C5D
    ADD16 RP0,RP3 ; ahn8_fs.c:740      ADD16 RP0,RP3
.org 0x2C5F
    PUSH16 RP0 ; ahn8_fs.c:741      PUSH16 RP0
.org 0x2C61
    CALL 0x3828 ; ahn8_fs.c:742      CALL fn_lt32_43
.org 0x2C64
    ADJSP +4 ; ahn8_fs.c:743      ADJSP +4
.org 0x2C66
    OR R0,R1 ; ahn8_fs.c:744      OR R0,R1
.org 0x2C68
    BEQ +3 ; ahn8_fs.c:745      BEQ +3
.org 0x2C6A
    JMP 0x2C98 ; ahn8_fs.c:746      JMP L_89
.org 0x2C6D
    LDI16 RP0,0x0014 ; ahn8_fs.c:747      LDI16 RP0,20
.org 0x2C71
    ADD16 RP0,RP3 ; ahn8_fs.c:748      ADD16 RP0,RP3
.org 0x2C73
    LDI16 RP1,0x0002 ; ahn8_fs.c:749      LDI16 RP1,2
.org 0x2C77
    ADD16 RP0,RP1 ; ahn8_fs.c:750      ADD16 RP0,RP1
.org 0x2C79
    LDX16 RP0,[RP0] ; ahn8_fs.c:751      LDX16 RP0,[RP0]
.org 0x2C7B
    LDI16 RP1,0x0FF0 ; ahn8_fs.c:752      LDI16 RP1,0x0FF0
.org 0x2C7F
    CMP16 RP0,RP1 ; ahn8_fs.c:753      CMP16 RP0,RP1
.org 0x2C81
    LDI16 RP0,0x0001 ; ahn8_fs.c:754      LDI16 RP0,1
.org 0x2C85
    BHS +4 ; ahn8_fs.c:755      BHS +4
.org 0x2C87
    LDI16 RP0,0x0000 ; ahn8_fs.c:756      LDI16 RP0,0
.org 0x2C8B
    OR R0,R1 ; ahn8_fs.c:757      OR R0,R1
.org 0x2C8D
    LDI16 RP0,0x0000 ; ahn8_fs.c:758      LDI16 RP0,0
.org 0x2C91
    BEQ +2 ; ahn8_fs.c:759      BEQ +2
.org 0x2C93
    INC16 RP0 ; ahn8_fs.c:760      INC16 RP0
.org 0x2C95
    JMP 0x2C9C ; ahn8_fs.c:761      JMP L_90
.org 0x2C98
    LDI16 RP0,0x0001 ; ahn8_fs.c:763      LDI16 RP0,1
.org 0x2C9C
    OR R0,R1 ; ahn8_fs.c:765      OR R0,R1
.org 0x2C9E
    BNE +3 ; ahn8_fs.c:766      BNE +3
.org 0x2CA0
    JMP 0x2CAA ; ahn8_fs.c:767      JMP L_87
.org 0x2CA3
    LDI16 RP0,0x0101 ; ahn8_fs.c:768      LDI16 RP0,0x0101
.org 0x2CA7
    JMP 0x2DA5 ; ahn8_fs.c:769      JMP L_1
.org 0x2CAA
    LDI16 RP0,0x834A ; ahn8_fs.c:772      LDI16 RP0,g_last_cluster_532
.org 0x2CAE
    PUSH16 RP0 ; ahn8_fs.c:773      PUSH16 RP0
.org 0x2CB0
    LDI16 RP0,0x0014 ; ahn8_fs.c:774      LDI16 RP0,20
.org 0x2CB4
    ADD16 RP0,RP3 ; ahn8_fs.c:775      ADD16 RP0,RP3
.org 0x2CB6
    PUSH16 RP0 ; ahn8_fs.c:776      PUSH16 RP0
.org 0x2CB8
    CALL 0x375D ; ahn8_fs.c:777      CALL fn_copy32_41
.org 0x2CBB
    ADJSP +4 ; ahn8_fs.c:778      ADJSP +4
.org 0x2CBD
    LDI16 RP0,0x834A ; ahn8_fs.c:779      LDI16 RP0,g_last_cluster_532
.org 0x2CC1
    PUSH16 RP0 ; ahn8_fs.c:780      PUSH16 RP0
.org 0x2CC3
    LDI16 RP0,0x0001 ; ahn8_fs.c:781      LDI16 RP0,0x0001
.org 0x2CC7
    PUSH16 RP0 ; ahn8_fs.c:782      PUSH16 RP0
.org 0x2CC9
    CALL 0x39C6 ; ahn8_fs.c:783      CALL fn_add16_45
.org 0x2CCC
    ADJSP +4 ; ahn8_fs.c:784      ADJSP +4
.org 0x2CCE
    OR R0,R1 ; ahn8_fs.c:785      OR R0,R1
.org 0x2CD0
    BEQ +3 ; ahn8_fs.c:786      BEQ +3
.org 0x2CD2
    JMP 0x2CF7 ; ahn8_fs.c:787      JMP L_93
.org 0x2CD5
    LDI16 RP0,0x834E ; ahn8_fs.c:788      LDI16 RP0,g_root_536
.org 0x2CD9
    PUSH16 RP0 ; ahn8_fs.c:789      PUSH16 RP0
.org 0x2CDB
    CALL 0x3CD2 ; ahn8_fs.c:790      CALL fn_legal_cluster_50
.org 0x2CDE
    ADJSP +2 ; ahn8_fs.c:791      ADJSP +2
.org 0x2CE0
    OR R0,R1 ; ahn8_fs.c:792      OR R0,R1
.org 0x2CE2
    LDI16 RP0,0x0000 ; ahn8_fs.c:793      LDI16 RP0,0
.org 0x2CE6
    BNE +2 ; ahn8_fs.c:794      BNE +2
.org 0x2CE8
    INC16 RP0 ; ahn8_fs.c:795      INC16 RP0
.org 0x2CEA
    OR R0,R1 ; ahn8_fs.c:796      OR R0,R1
.org 0x2CEC
    LDI16 RP0,0x0000 ; ahn8_fs.c:797      LDI16 RP0,0
.org 0x2CF0
    BEQ +2 ; ahn8_fs.c:798      BEQ +2
.org 0x2CF2
    INC16 RP0 ; ahn8_fs.c:799      INC16 RP0
.org 0x2CF4
    JMP 0x2CFB ; ahn8_fs.c:800      JMP L_94
.org 0x2CF7
    LDI16 RP0,0x0001 ; ahn8_fs.c:802      LDI16 RP0,1
.org 0x2CFB
    OR R0,R1 ; ahn8_fs.c:804      OR R0,R1
.org 0x2CFD
    BNE +3 ; ahn8_fs.c:805      BNE +3
.org 0x2CFF
    JMP 0x2D09 ; ahn8_fs.c:806      JMP L_91
.org 0x2D02
    LDI16 RP0,0x0101 ; ahn8_fs.c:807      LDI16 RP0,0x0101
.org 0x2D06
    JMP 0x2DA5 ; ahn8_fs.c:808      JMP L_1
.org 0x2D09
    LDI16 RP0,0x001C ; ahn8_fs.c:811      LDI16 RP0,28
.org 0x2D0D
    ADD16 RP0,RP3 ; ahn8_fs.c:812      ADD16 RP0,RP3
.org 0x2D0F
    PUSH16 RP0 ; ahn8_fs.c:813      PUSH16 RP0
.org 0x2D11
    LDI16 RP0,0x834A ; ahn8_fs.c:814      LDI16 RP0,g_last_cluster_532
.org 0x2D15
    PUSH16 RP0 ; ahn8_fs.c:815      PUSH16 RP0
.org 0x2D17
    CALL 0x375D ; ahn8_fs.c:816      CALL fn_copy32_41
.org 0x2D1A
    ADJSP +4 ; ahn8_fs.c:817      ADJSP +4
.org 0x2D1C
    LDI16 RP0,0x001C ; ahn8_fs.c:818      LDI16 RP0,28
.org 0x2D20
    ADD16 RP0,RP3 ; ahn8_fs.c:819      ADD16 RP0,RP3
.org 0x2D22
    PUSH16 RP0 ; ahn8_fs.c:820      PUSH16 RP0
.org 0x2D24
    LDI16 RP0,0x0080 ; ahn8_fs.c:821      LDI16 RP0,0x0080
.org 0x2D28
    PUSH16 RP0 ; ahn8_fs.c:822      PUSH16 RP0
.org 0x2D2A
    CALL 0x39C6 ; ahn8_fs.c:823      CALL fn_add16_45
.org 0x2D2D
    ADJSP +4 ; ahn8_fs.c:824      ADJSP +4
.org 0x2D2F
    OR R0,R1 ; ahn8_fs.c:825      OR R0,R1
.org 0x2D31
    BNE +3 ; ahn8_fs.c:826      BNE +3
.org 0x2D33
    JMP 0x2D3D ; ahn8_fs.c:827      JMP L_95
.org 0x2D36
    LDI16 RP0,0x0101 ; ahn8_fs.c:828      LDI16 RP0,0x0101
.org 0x2D3A
    JMP 0x2DA5 ; ahn8_fs.c:829      JMP L_1
.org 0x2D3D
    LDI16 RP0,0x0000 ; ahn8_fs.c:832      LDI16 RP0,0x0000
.org 0x2D41
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:833      STXI16 [RP3+38],RP0
.org 0x2D44
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:835      LDXI16 RP0,[RP3+38]
.org 0x2D47
    LDI16 RP1,0x0007 ; ahn8_fs.c:836      LDI16 RP1,0x0007
.org 0x2D4B
    CMP16 RP0,RP1 ; ahn8_fs.c:837      CMP16 RP0,RP1
.org 0x2D4D
    BLO +3 ; ahn8_fs.c:838      BLO +3
.org 0x2D4F
    JMP 0x2D6E ; ahn8_fs.c:839      JMP L_100
.org 0x2D52
    LDI16 RP0,0x001C ; ahn8_fs.c:840      LDI16 RP0,28
.org 0x2D56
    ADD16 RP0,RP3 ; ahn8_fs.c:841      ADD16 RP0,RP3
.org 0x2D58
    PUSH16 RP0 ; ahn8_fs.c:842      PUSH16 RP0
.org 0x2D5A
    CALL 0x3B02 ; ahn8_fs.c:843      CALL fn_shr32_47
.org 0x2D5D
    ADJSP +2 ; ahn8_fs.c:844      ADJSP +2
.org 0x2D5F
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:846      LDXI16 RP0,[RP3+38]
.org 0x2D62
    MOV16 RP2,RP0 ; ahn8_fs.c:847      MOV16 RP2,RP0
.org 0x2D64
    INC16 RP0 ; ahn8_fs.c:848      INC16 RP0
.org 0x2D66
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:849      STXI16 [RP3+38],RP0
.org 0x2D69
    MOV16 RP0,RP2 ; ahn8_fs.c:850      MOV16 RP0,RP2
.org 0x2D6B
    JMP 0x2D44 ; ahn8_fs.c:851      JMP L_98
.org 0x2D6E
    LDI16 RP0,0x8342 ; ahn8_fs.c:855      LDI16 RP0,g_fat_size_524
.org 0x2D72
    PUSH16 RP0 ; ahn8_fs.c:856      PUSH16 RP0
.org 0x2D74
    LDI16 RP0,0x001C ; ahn8_fs.c:857      LDI16 RP0,28
.org 0x2D78
    ADD16 RP0,RP3 ; ahn8_fs.c:858      ADD16 RP0,RP3
.org 0x2D7A
    PUSH16 RP0 ; ahn8_fs.c:859      PUSH16 RP0
.org 0x2D7C
    CALL 0x3828 ; ahn8_fs.c:860      CALL fn_lt32_43
.org 0x2D7F
    ADJSP +4 ; ahn8_fs.c:861      ADJSP +4
.org 0x2D81
    OR R0,R1 ; ahn8_fs.c:862      OR R0,R1
.org 0x2D83
    BNE +3 ; ahn8_fs.c:863      BNE +3
.org 0x2D85
    JMP 0x2D8F ; ahn8_fs.c:864      JMP L_101
.org 0x2D88
    LDI16 RP0,0x0101 ; ahn8_fs.c:865      LDI16 RP0,0x0101
.org 0x2D8C
    JMP 0x2DA5 ; ahn8_fs.c:866      JMP L_1
.org 0x2D8F
    LDI16 RP0,0x0001 ; ahn8_fs.c:869      LDI16 RP0,0x0001
.org 0x2D93
    LDI R1,0x00 ; ahn8_fs.c:870      LDI R1,0
.org 0x2D96
    ST [0x8368],R0 ; ahn8_fs.c:871      ST [g_mounted_562+0],R0
.org 0x2D9A
    LDI16 RP0,0x0000 ; ahn8_fs.c:872      LDI16 RP0,0x0000
.org 0x2D9E
    JMP 0x2DA5 ; ahn8_fs.c:873      JMP L_1
.org 0x2DA1
    LDI16 RP0,0x0000 ; ahn8_fs.c:875      LDI16 RP0,0
.org 0x2DA5
    LDI16 RP1,0x002A ; ahn8_fs.c:877      LDI16 RP1,42
.org 0x2DA9
    ADD16 RP3,RP1 ; ahn8_fs.c:878      ADD16 RP3,RP1
.org 0x2DAB
    RET ; ahn8_fs.c:879      RET
.org 0x2DAC
    LDI16 RP1,0x000C ; ahn8_fs.c:883      LDI16 RP1,12
.org 0x2DB0
    SUB16 RP3,RP1 ; ahn8_fs.c:884      SUB16 RP3,RP1
.org 0x2DB2
    LDI16 RP1,0xA000 ; ahn8_fs.c:885      LDI16 RP1,0xA000
.org 0x2DB6
    CMP16 RP3,RP1 ; ahn8_fs.c:886      CMP16 RP3,RP1
.org 0x2DB8
    BHS +3 ; ahn8_fs.c:887      BHS +3
.org 0x2DBA
    JMP 0x4218 ; ahn8_fs.c:888      JMP __frame_fault
.org 0x2DBD
    LDI16 RP0,0x834E ; ahn8_fs.c:891      LDI16 RP0,g_root_536
.org 0x2DC1
    LDX16 RP0,[RP0] ; ahn8_fs.c:892      LDX16 RP0,[RP0]
.org 0x2DC3
    PUSH16 RP0 ; ahn8_fs.c:893      PUSH16 RP0
.org 0x2DC5
    LDI16 RP0,0x834E ; ahn8_fs.c:894      LDI16 RP0,g_root_536
.org 0x2DC9
    LDI16 RP1,0x0002 ; ahn8_fs.c:895      LDI16 RP1,2
.org 0x2DCD
    ADD16 RP0,RP1 ; ahn8_fs.c:896      ADD16 RP0,RP1
.org 0x2DCF
    LDX16 RP0,[RP0] ; ahn8_fs.c:897      LDX16 RP0,[RP0]
.org 0x2DD1
    PUSH16 RP0 ; ahn8_fs.c:898      PUSH16 RP0
.org 0x2DD3
    LDI16 RP0,0x0001 ; ahn8_fs.c:899      LDI16 RP0,0x0001
.org 0x2DD7
    PUSH16 RP0 ; ahn8_fs.c:900      PUSH16 RP0
.org 0x2DD9
    CALL 0x4165 ; ahn8_fs.c:901      CALL fn_make_cursor_54
.org 0x2DDC
    ADJSP +6 ; ahn8_fs.c:902      ADJSP +6
.org 0x2DDE
    JMP 0x2DE5 ; ahn8_fs.c:903      JMP L_103
.org 0x2DE1
    LDI16 RP0,0x0000 ; ahn8_fs.c:905      LDI16 RP0,0
.org 0x2DE5
    LDI16 RP1,0x000C ; ahn8_fs.c:907      LDI16 RP1,12
.org 0x2DE9
    ADD16 RP3,RP1 ; ahn8_fs.c:908      ADD16 RP3,RP1
.org 0x2DEB
    RET ; ahn8_fs.c:909      RET
.org 0x2DEC
    LDI16 RP1,0x000C ; ahn8_fs.c:913      LDI16 RP1,12
.org 0x2DF0
    SUB16 RP3,RP1 ; ahn8_fs.c:914      SUB16 RP3,RP1
.org 0x2DF2
    LDI16 RP1,0xA000 ; ahn8_fs.c:915      LDI16 RP1,0xA000
.org 0x2DF6
    CMP16 RP3,RP1 ; ahn8_fs.c:916      CMP16 RP3,RP1
.org 0x2DF8
    BHS +3 ; ahn8_fs.c:917      BHS +3
.org 0x2DFA
    JMP 0x4218 ; ahn8_fs.c:918      JMP __frame_fault
.org 0x2DFD
    LDS16 RP0,[SP+2] ; ahn8_fs.c:919      LDS16 RP0,[SP+2]
.org 0x2E00
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:920      STXI16 [RP3+0],RP0
.org 0x2E03
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:923      LDXI16 RP0,[RP3+0]
.org 0x2E06
    LDI16 RP1,0x000D ; ahn8_fs.c:924      LDI16 RP1,13
.org 0x2E0A
    ADD16 RP0,RP1 ; ahn8_fs.c:925      ADD16 RP0,RP1
.org 0x2E0C
    LDX R0,[RP0] ; ahn8_fs.c:926      LDX R0,[RP0]
.org 0x2E0E
    LDI R1,0x00 ; ahn8_fs.c:927      LDI R1,0
.org 0x2E11
    LDI16 RP1,0x0010 ; ahn8_fs.c:928      LDI16 RP1,0x0010
.org 0x2E15
    AND R0,R2 ; ahn8_fs.c:929      AND R0,R2
.org 0x2E17
    AND R1,R3 ; ahn8_fs.c:930      AND R1,R3
.org 0x2E19
    OR R0,R1 ; ahn8_fs.c:931      OR R0,R1
.org 0x2E1B
    LDI16 RP0,0x0000 ; ahn8_fs.c:932      LDI16 RP0,0
.org 0x2E1F
    BNE +2 ; ahn8_fs.c:933      BNE +2
.org 0x2E21
    INC16 RP0 ; ahn8_fs.c:934      INC16 RP0
.org 0x2E23
    OR R0,R1 ; ahn8_fs.c:935      OR R0,R1
.org 0x2E25
    BNE +3 ; ahn8_fs.c:936      BNE +3
.org 0x2E27
    JMP 0x2E31 ; ahn8_fs.c:937      JMP L_109
.org 0x2E2A
    LDI16 RP0,0x0101 ; ahn8_fs.c:938      LDI16 RP0,0x0101
.org 0x2E2E
    JMP 0x2E5D ; ahn8_fs.c:939      JMP L_106
.org 0x2E31
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:942      LDXI16 RP0,[RP3+0]
.org 0x2E34
    LDI16 RP1,0x000E ; ahn8_fs.c:943      LDI16 RP1,14
.org 0x2E38
    ADD16 RP0,RP1 ; ahn8_fs.c:944      ADD16 RP0,RP1
.org 0x2E3A
    LDX16 RP0,[RP0] ; ahn8_fs.c:945      LDX16 RP0,[RP0]
.org 0x2E3C
    PUSH16 RP0 ; ahn8_fs.c:946      PUSH16 RP0
.org 0x2E3E
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:947      LDXI16 RP0,[RP3+0]
.org 0x2E41
    LDI16 RP1,0x0010 ; ahn8_fs.c:948      LDI16 RP1,16
.org 0x2E45
    ADD16 RP0,RP1 ; ahn8_fs.c:949      ADD16 RP0,RP1
.org 0x2E47
    LDX16 RP0,[RP0] ; ahn8_fs.c:950      LDX16 RP0,[RP0]
.org 0x2E49
    PUSH16 RP0 ; ahn8_fs.c:951      PUSH16 RP0
.org 0x2E4B
    LDI16 RP0,0x0001 ; ahn8_fs.c:952      LDI16 RP0,0x0001
.org 0x2E4F
    PUSH16 RP0 ; ahn8_fs.c:953      PUSH16 RP0
.org 0x2E51
    CALL 0x4165 ; ahn8_fs.c:954      CALL fn_make_cursor_54
.org 0x2E54
    ADJSP +6 ; ahn8_fs.c:955      ADJSP +6
.org 0x2E56
    JMP 0x2E5D ; ahn8_fs.c:956      JMP L_106
.org 0x2E59
    LDI16 RP0,0x0000 ; ahn8_fs.c:958      LDI16 RP0,0
.org 0x2E5D
    LDI16 RP1,0x000C ; ahn8_fs.c:960      LDI16 RP1,12
.org 0x2E61
    ADD16 RP3,RP1 ; ahn8_fs.c:961      ADD16 RP3,RP1
.org 0x2E63
    RET ; ahn8_fs.c:962      RET
.org 0x2E64
    LDI16 RP1,0x000C ; ahn8_fs.c:966      LDI16 RP1,12
.org 0x2E68
    SUB16 RP3,RP1 ; ahn8_fs.c:967      SUB16 RP3,RP1
.org 0x2E6A
    LDI16 RP1,0xA000 ; ahn8_fs.c:968      LDI16 RP1,0xA000
.org 0x2E6E
    CMP16 RP3,RP1 ; ahn8_fs.c:969      CMP16 RP3,RP1
.org 0x2E70
    BHS +3 ; ahn8_fs.c:970      BHS +3
.org 0x2E72
    JMP 0x4218 ; ahn8_fs.c:971      JMP __frame_fault
.org 0x2E75
    LDS16 RP0,[SP+2] ; ahn8_fs.c:972      LDS16 RP0,[SP+2]
.org 0x2E78
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:973      STXI16 [RP3+0],RP0
.org 0x2E7B
    LD16 RP0,[0x8360] ; ahn8_fs.c:982      LD16 RP0,[g_mode_554]
.org 0x2E7F
    LDI16 RP1,0x0001 ; ahn8_fs.c:983      LDI16 RP1,0x0001
.org 0x2E83
    CMP16 RP0,RP1 ; ahn8_fs.c:984      CMP16 RP0,RP1
.org 0x2E85
    BNE +3 ; ahn8_fs.c:985      BNE +3
.org 0x2E87
    JMP 0x2E91 ; ahn8_fs.c:986      JMP L_120
.org 0x2E8A
    LDI16 RP0,0x0103 ; ahn8_fs.c:987      LDI16 RP0,0x0103
.org 0x2E8E
    JMP 0x3249 ; ahn8_fs.c:988      JMP L_111
.org 0x2E91
    CALL 0x40DB ; ahn8_fs.c:992      CALL fn_cursor_block_53
.org 0x2E94
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:993      STXI16 [RP3+2],RP0
.org 0x2E97
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:994      LDXI16 RP0,[RP3+2]
.org 0x2E9A
    OR R0,R1 ; ahn8_fs.c:995      OR R0,R1
.org 0x2E9C
    BNE +3 ; ahn8_fs.c:996      BNE +3
.org 0x2E9E
    JMP 0x2EAF ; ahn8_fs.c:997      JMP L_127
.org 0x2EA1
    LDI16 RP0,0x0000 ; ahn8_fs.c:998      LDI16 RP0,0x0000
.org 0x2EA5
    ST16 [0x8360],RP0 ; ahn8_fs.c:999      ST16 [g_mode_554+0],RP0
.org 0x2EA9
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1000      LDXI16 RP0,[RP3+2]
.org 0x2EAC
    JMP 0x3249 ; ahn8_fs.c:1001      JMP L_111
.org 0x2EAF
    LD16 RP0,[0x8364] ; ahn8_fs.c:1005      LD16 RP0,[g_offset_558]
.org 0x2EB3
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:1006      STXI16 [RP3+4],RP0
.org 0x2EB6
    LD16 RP0,[0x8364] ; ahn8_fs.c:1007      LD16 RP0,[g_offset_558]
.org 0x2EBA
    LDI16 RP1,0x0020 ; ahn8_fs.c:1008      LDI16 RP1,0x0020
.org 0x2EBE
    ADD16 RP0,RP1 ; ahn8_fs.c:1009      ADD16 RP0,RP1
.org 0x2EC0
    ST16 [0x8364],RP0 ; ahn8_fs.c:1010      ST16 [g_offset_558+0],RP0
.org 0x2EC4
    LDI16 RP0,0x8136 ; ahn8_fs.c:1011      LDI16 RP0,g_sector_0
.org 0x2EC8
    LDXI16 RP1,[RP3+4] ; ahn8_fs.c:1012      LDXI16 RP1,[RP3+4]
.org 0x2ECB
    ADD16 RP0,RP1 ; ahn8_fs.c:1013      ADD16 RP0,RP1
.org 0x2ECD
    LDX R0,[RP0] ; ahn8_fs.c:1014      LDX R0,[RP0]
.org 0x2ECF
    LDI R1,0x00 ; ahn8_fs.c:1015      LDI R1,0
.org 0x2ED2
    LDI R1,0x00 ; ahn8_fs.c:1016      LDI R1,0
.org 0x2ED5
    STXI [RP3+10],R0 ; ahn8_fs.c:1017      STXI [RP3+10],R0
.org 0x2ED8
    LDI16 RP0,0x8136 ; ahn8_fs.c:1018      LDI16 RP0,g_sector_0
.org 0x2EDC
    PUSH16 RP0 ; ahn8_fs.c:1019      PUSH16 RP0
.org 0x2EDE
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1020      LDXI16 RP0,[RP3+4]
.org 0x2EE1
    LDI16 RP1,0x000B ; ahn8_fs.c:1021      LDI16 RP1,0x000B
.org 0x2EE5
    ADD16 RP0,RP1 ; ahn8_fs.c:1022      ADD16 RP0,RP1
.org 0x2EE7
    MOV16 RP1,RP0 ; ahn8_fs.c:1023      MOV16 RP1,RP0
.org 0x2EE9
    POP16 RP0 ; ahn8_fs.c:1024      POP16 RP0
.org 0x2EEB
    ADD16 RP0,RP1 ; ahn8_fs.c:1025      ADD16 RP0,RP1
.org 0x2EED
    LDX R0,[RP0] ; ahn8_fs.c:1026      LDX R0,[RP0]
.org 0x2EEF
    LDI R1,0x00 ; ahn8_fs.c:1027      LDI R1,0
.org 0x2EF2
    LDI R1,0x00 ; ahn8_fs.c:1028      LDI R1,0
.org 0x2EF5
    STXI [RP3+11],R0 ; ahn8_fs.c:1029      STXI [RP3+11],R0
.org 0x2EF8
    LDXI R0,[RP3+10] ; ahn8_fs.c:1031      LDXI R0,[RP3+10]
.org 0x2EFB
    LDI R1,0x00 ; ahn8_fs.c:1032      LDI R1,0
.org 0x2EFE
    LDI16 RP1,0x0000 ; ahn8_fs.c:1033      LDI16 RP1,0x0000
.org 0x2F02
    CMP16 RP0,RP1 ; ahn8_fs.c:1034      CMP16 RP0,RP1
.org 0x2F04
    BEQ +3 ; ahn8_fs.c:1035      BEQ +3
.org 0x2F06
    JMP 0x2F18 ; ahn8_fs.c:1036      JMP L_130
.org 0x2F09
    LDI16 RP0,0x0000 ; ahn8_fs.c:1037      LDI16 RP0,0x0000
.org 0x2F0D
    ST16 [0x8360],RP0 ; ahn8_fs.c:1038      ST16 [g_mode_554+0],RP0
.org 0x2F11
    LDI16 RP0,0x0100 ; ahn8_fs.c:1039      LDI16 RP0,0x0100
.org 0x2F15
    JMP 0x3249 ; ahn8_fs.c:1040      JMP L_111
.org 0x2F18
    LDXI R0,[RP3+10] ; ahn8_fs.c:1044      LDXI R0,[RP3+10]
.org 0x2F1B
    LDI R1,0x00 ; ahn8_fs.c:1045      LDI R1,0
.org 0x2F1E
    LDI16 RP1,0x00E5 ; ahn8_fs.c:1046      LDI16 RP1,0x00E5
.org 0x2F22
    CMP16 RP0,RP1 ; ahn8_fs.c:1047      CMP16 RP0,RP1
.org 0x2F24
    BNE +3 ; ahn8_fs.c:1048      BNE +3
.org 0x2F26
    JMP 0x2F4C ; ahn8_fs.c:1049      JMP L_139
.org 0x2F29
    LDXI R0,[RP3+10] ; ahn8_fs.c:1050      LDXI R0,[RP3+10]
.org 0x2F2C
    LDI R1,0x00 ; ahn8_fs.c:1051      LDI R1,0
.org 0x2F2F
    LDI16 RP1,0x002E ; ahn8_fs.c:1052      LDI16 RP1,0x002E
.org 0x2F33
    CMP16 RP0,RP1 ; ahn8_fs.c:1053      CMP16 RP0,RP1
.org 0x2F35
    LDI16 RP0,0x0001 ; ahn8_fs.c:1054      LDI16 RP0,1
.org 0x2F39
    BEQ +4 ; ahn8_fs.c:1055      BEQ +4
.org 0x2F3B
    LDI16 RP0,0x0000 ; ahn8_fs.c:1056      LDI16 RP0,0
.org 0x2F3F
    OR R0,R1 ; ahn8_fs.c:1057      OR R0,R1
.org 0x2F41
    LDI16 RP0,0x0000 ; ahn8_fs.c:1058      LDI16 RP0,0
.org 0x2F45
    BEQ +2 ; ahn8_fs.c:1059      BEQ +2
.org 0x2F47
    INC16 RP0 ; ahn8_fs.c:1060      INC16 RP0
.org 0x2F49
    JMP 0x2F50 ; ahn8_fs.c:1061      JMP L_140
.org 0x2F4C
    LDI16 RP0,0x0001 ; ahn8_fs.c:1063      LDI16 RP0,1
.org 0x2F50
    OR R0,R1 ; ahn8_fs.c:1065      OR R0,R1
.org 0x2F52
    BEQ +3 ; ahn8_fs.c:1066      BEQ +3
.org 0x2F54
    JMP 0x2F72 ; ahn8_fs.c:1067      JMP L_137
.org 0x2F57
    LDXI R0,[RP3+11] ; ahn8_fs.c:1068      LDXI R0,[RP3+11]
.org 0x2F5A
    LDI R1,0x00 ; ahn8_fs.c:1069      LDI R1,0
.org 0x2F5D
    LDI16 RP1,0x0008 ; ahn8_fs.c:1070      LDI16 RP1,0x0008
.org 0x2F61
    AND R0,R2 ; ahn8_fs.c:1071      AND R0,R2
.org 0x2F63
    AND R1,R3 ; ahn8_fs.c:1072      AND R1,R3
.org 0x2F65
    OR R0,R1 ; ahn8_fs.c:1073      OR R0,R1
.org 0x2F67
    LDI16 RP0,0x0000 ; ahn8_fs.c:1074      LDI16 RP0,0
.org 0x2F6B
    BEQ +2 ; ahn8_fs.c:1075      BEQ +2
.org 0x2F6D
    INC16 RP0 ; ahn8_fs.c:1076      INC16 RP0
.org 0x2F6F
    JMP 0x2F76 ; ahn8_fs.c:1077      JMP L_138
.org 0x2F72
    LDI16 RP0,0x0001 ; ahn8_fs.c:1079      LDI16 RP0,1
.org 0x2F76
    OR R0,R1 ; ahn8_fs.c:1081      OR R0,R1
.org 0x2F78
    BEQ +3 ; ahn8_fs.c:1082      BEQ +3
.org 0x2F7A
    JMP 0x2FA0 ; ahn8_fs.c:1083      JMP L_135
.org 0x2F7D
    LDXI R0,[RP3+11] ; ahn8_fs.c:1084      LDXI R0,[RP3+11]
.org 0x2F80
    LDI R1,0x00 ; ahn8_fs.c:1085      LDI R1,0
.org 0x2F83
    LDI16 RP1,0x000F ; ahn8_fs.c:1086      LDI16 RP1,0x000F
.org 0x2F87
    CMP16 RP0,RP1 ; ahn8_fs.c:1087      CMP16 RP0,RP1
.org 0x2F89
    LDI16 RP0,0x0001 ; ahn8_fs.c:1088      LDI16 RP0,1
.org 0x2F8D
    BEQ +4 ; ahn8_fs.c:1089      BEQ +4
.org 0x2F8F
    LDI16 RP0,0x0000 ; ahn8_fs.c:1090      LDI16 RP0,0
.org 0x2F93
    OR R0,R1 ; ahn8_fs.c:1091      OR R0,R1
.org 0x2F95
    LDI16 RP0,0x0000 ; ahn8_fs.c:1092      LDI16 RP0,0
.org 0x2F99
    BEQ +2 ; ahn8_fs.c:1093      BEQ +2
.org 0x2F9B
    INC16 RP0 ; ahn8_fs.c:1094      INC16 RP0
.org 0x2F9D
    JMP 0x2FA4 ; ahn8_fs.c:1095      JMP L_136
.org 0x2FA0
    LDI16 RP0,0x0001 ; ahn8_fs.c:1097      LDI16 RP0,1
.org 0x2FA4
    OR R0,R1 ; ahn8_fs.c:1099      OR R0,R1
.org 0x2FA6
    BNE +3 ; ahn8_fs.c:1100      BNE +3
.org 0x2FA8
    JMP 0x2FAE ; ahn8_fs.c:1101      JMP L_133
.org 0x2FAB
    JMP 0x3242 ; ahn8_fs.c:1102      JMP L_124
.org 0x2FAE
    LDI16 RP0,0x0000 ; ahn8_fs.c:1105      LDI16 RP0,0x0000
.org 0x2FB2
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1106      STXI16 [RP3+6],RP0
.org 0x2FB5
    LDI16 RP0,0x0000 ; ahn8_fs.c:1108      LDI16 RP0,0x0000
.org 0x2FB9
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1109      STXI16 [RP3+8],RP0
.org 0x2FBC
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1111      LDXI16 RP0,[RP3+8]
.org 0x2FBF
    LDI16 RP1,0x0008 ; ahn8_fs.c:1112      LDI16 RP1,0x0008
.org 0x2FC3
    CMP16 RP0,RP1 ; ahn8_fs.c:1113      CMP16 RP0,RP1
.org 0x2FC5
    BLO +3 ; ahn8_fs.c:1114      BLO +3
.org 0x2FC7
    JMP 0x307B ; ahn8_fs.c:1115      JMP L_144
.org 0x2FCA
    LDI16 RP0,0x8136 ; ahn8_fs.c:1116      LDI16 RP0,g_sector_0
.org 0x2FCE
    PUSH16 RP0 ; ahn8_fs.c:1117      PUSH16 RP0
.org 0x2FD0
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1118      LDXI16 RP0,[RP3+4]
.org 0x2FD3
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1119      LDXI16 RP1,[RP3+8]
.org 0x2FD6
    ADD16 RP0,RP1 ; ahn8_fs.c:1120      ADD16 RP0,RP1
.org 0x2FD8
    MOV16 RP1,RP0 ; ahn8_fs.c:1121      MOV16 RP1,RP0
.org 0x2FDA
    POP16 RP0 ; ahn8_fs.c:1122      POP16 RP0
.org 0x2FDC
    ADD16 RP0,RP1 ; ahn8_fs.c:1123      ADD16 RP0,RP1
.org 0x2FDE
    LDX R0,[RP0] ; ahn8_fs.c:1124      LDX R0,[RP0]
.org 0x2FE0
    LDI R1,0x00 ; ahn8_fs.c:1125      LDI R1,0
.org 0x2FE3
    LDI R1,0x00 ; ahn8_fs.c:1126      LDI R1,0
.org 0x2FE6
    STXI [RP3+10],R0 ; ahn8_fs.c:1127      STXI [RP3+10],R0
.org 0x2FE9
    LDXI R0,[RP3+10] ; ahn8_fs.c:1128      LDXI R0,[RP3+10]
.org 0x2FEC
    LDI R1,0x00 ; ahn8_fs.c:1129      LDI R1,0
.org 0x2FEF
    LDI16 RP1,0x0020 ; ahn8_fs.c:1130      LDI16 RP1,0x0020
.org 0x2FF3
    CMP16 RP0,RP1 ; ahn8_fs.c:1131      CMP16 RP0,RP1
.org 0x2FF5
    BEQ +3 ; ahn8_fs.c:1132      BEQ +3
.org 0x2FF7
    JMP 0x2FFD ; ahn8_fs.c:1133      JMP L_146
.org 0x2FFA
    JMP 0x307B ; ahn8_fs.c:1134      JMP L_144
.org 0x2FFD
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1136      LDXI16 RP0,[RP3+0]
.org 0x3000
    PUSH16 RP0 ; ahn8_fs.c:1137      PUSH16 RP0
.org 0x3002
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1138      LDXI16 RP0,[RP3+6]
.org 0x3005
    MOV16 RP2,RP0 ; ahn8_fs.c:1139      MOV16 RP2,RP0
.org 0x3007
    INC16 RP0 ; ahn8_fs.c:1140      INC16 RP0
.org 0x3009
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1141      STXI16 [RP3+6],RP0
.org 0x300C
    MOV16 RP0,RP2 ; ahn8_fs.c:1142      MOV16 RP0,RP2
.org 0x300E
    MOV16 RP1,RP0 ; ahn8_fs.c:1143      MOV16 RP1,RP0
.org 0x3010
    POP16 RP0 ; ahn8_fs.c:1144      POP16 RP0
.org 0x3012
    ADD16 RP0,RP1 ; ahn8_fs.c:1145      ADD16 RP0,RP1
.org 0x3014
    PUSH16 RP0 ; ahn8_fs.c:1146      PUSH16 RP0
.org 0x3016
    LDXI R0,[RP3+10] ; ahn8_fs.c:1147      LDXI R0,[RP3+10]
.org 0x3019
    LDI R1,0x00 ; ahn8_fs.c:1148      LDI R1,0
.org 0x301C
    LDI16 RP1,0x0020 ; ahn8_fs.c:1149      LDI16 RP1,0x0020
.org 0x3020
    CMP16 RP0,RP1 ; ahn8_fs.c:1150      CMP16 RP0,RP1
.org 0x3022
    BGE +3 ; ahn8_fs.c:1151      BGE +3
.org 0x3024
    JMP 0x304A ; ahn8_fs.c:1152      JMP L_150
.org 0x3027
    LDXI R0,[RP3+10] ; ahn8_fs.c:1153      LDXI R0,[RP3+10]
.org 0x302A
    LDI R1,0x00 ; ahn8_fs.c:1154      LDI R1,0
.org 0x302D
    LDI16 RP1,0x007E ; ahn8_fs.c:1155      LDI16 RP1,0x007E
.org 0x3031
    CMP16 RP0,RP1 ; ahn8_fs.c:1156      CMP16 RP0,RP1
.org 0x3033
    LDI16 RP0,0x0001 ; ahn8_fs.c:1157      LDI16 RP0,1
.org 0x3037
    BLE +4 ; ahn8_fs.c:1158      BLE +4
.org 0x3039
    LDI16 RP0,0x0000 ; ahn8_fs.c:1159      LDI16 RP0,0
.org 0x303D
    OR R0,R1 ; ahn8_fs.c:1160      OR R0,R1
.org 0x303F
    LDI16 RP0,0x0000 ; ahn8_fs.c:1161      LDI16 RP0,0
.org 0x3043
    BEQ +2 ; ahn8_fs.c:1162      BEQ +2
.org 0x3045
    INC16 RP0 ; ahn8_fs.c:1163      INC16 RP0
.org 0x3047
    JMP 0x304E ; ahn8_fs.c:1164      JMP L_151
.org 0x304A
    LDI16 RP0,0x0000 ; ahn8_fs.c:1166      LDI16 RP0,0
.org 0x304E
    OR R0,R1 ; ahn8_fs.c:1168      OR R0,R1
.org 0x3050
    BNE +3 ; ahn8_fs.c:1169      BNE +3
.org 0x3052
    JMP 0x305E ; ahn8_fs.c:1170      JMP L_148
.org 0x3055
    LDXI R0,[RP3+10] ; ahn8_fs.c:1171      LDXI R0,[RP3+10]
.org 0x3058
    LDI R1,0x00 ; ahn8_fs.c:1172      LDI R1,0
.org 0x305B
    JMP 0x3062 ; ahn8_fs.c:1173      JMP L_149
.org 0x305E
    LDI16 RP0,0x003F ; ahn8_fs.c:1175      LDI16 RP0,0x003F
.org 0x3062
    LDI R1,0x00 ; ahn8_fs.c:1177      LDI R1,0
.org 0x3065
    LDI R1,0x00 ; ahn8_fs.c:1178      LDI R1,0
.org 0x3068
    POP16 RP1 ; ahn8_fs.c:1179      POP16 RP1
.org 0x306A
    STX [RP1],R0 ; ahn8_fs.c:1180      STX [RP1],R0
.org 0x306C
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1183      LDXI16 RP0,[RP3+8]
.org 0x306F
    MOV16 RP2,RP0 ; ahn8_fs.c:1184      MOV16 RP2,RP0
.org 0x3071
    INC16 RP0 ; ahn8_fs.c:1185      INC16 RP0
.org 0x3073
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1186      STXI16 [RP3+8],RP0
.org 0x3076
    MOV16 RP0,RP2 ; ahn8_fs.c:1187      MOV16 RP0,RP2
.org 0x3078
    JMP 0x2FBC ; ahn8_fs.c:1188      JMP L_142
.org 0x307B
    LDI16 RP0,0x8136 ; ahn8_fs.c:1192      LDI16 RP0,g_sector_0
.org 0x307F
    PUSH16 RP0 ; ahn8_fs.c:1193      PUSH16 RP0
.org 0x3081
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1194      LDXI16 RP0,[RP3+4]
.org 0x3084
    LDI16 RP1,0x0008 ; ahn8_fs.c:1195      LDI16 RP1,0x0008
.org 0x3088
    ADD16 RP0,RP1 ; ahn8_fs.c:1196      ADD16 RP0,RP1
.org 0x308A
    MOV16 RP1,RP0 ; ahn8_fs.c:1197      MOV16 RP1,RP0
.org 0x308C
    POP16 RP0 ; ahn8_fs.c:1198      POP16 RP0
.org 0x308E
    ADD16 RP0,RP1 ; ahn8_fs.c:1199      ADD16 RP0,RP1
.org 0x3090
    LDX R0,[RP0] ; ahn8_fs.c:1200      LDX R0,[RP0]
.org 0x3092
    LDI R1,0x00 ; ahn8_fs.c:1201      LDI R1,0
.org 0x3095
    LDI16 RP1,0x0020 ; ahn8_fs.c:1202      LDI16 RP1,0x0020
.org 0x3099
    CMP16 RP0,RP1 ; ahn8_fs.c:1203      CMP16 RP0,RP1
.org 0x309B
    BNE +3 ; ahn8_fs.c:1204      BNE +3
.org 0x309D
    JMP 0x318A ; ahn8_fs.c:1205      JMP L_152
.org 0x30A0
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1207      LDXI16 RP0,[RP3+0]
.org 0x30A3
    PUSH16 RP0 ; ahn8_fs.c:1208      PUSH16 RP0
.org 0x30A5
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1209      LDXI16 RP0,[RP3+6]
.org 0x30A8
    MOV16 RP2,RP0 ; ahn8_fs.c:1210      MOV16 RP2,RP0
.org 0x30AA
    INC16 RP0 ; ahn8_fs.c:1211      INC16 RP0
.org 0x30AC
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1212      STXI16 [RP3+6],RP0
.org 0x30AF
    MOV16 RP0,RP2 ; ahn8_fs.c:1213      MOV16 RP0,RP2
.org 0x30B1
    MOV16 RP1,RP0 ; ahn8_fs.c:1214      MOV16 RP1,RP0
.org 0x30B3
    POP16 RP0 ; ahn8_fs.c:1215      POP16 RP0
.org 0x30B5
    ADD16 RP0,RP1 ; ahn8_fs.c:1216      ADD16 RP0,RP1
.org 0x30B7
    PUSH16 RP0 ; ahn8_fs.c:1217      PUSH16 RP0
.org 0x30B9
    LDI16 RP0,0x002E ; ahn8_fs.c:1218      LDI16 RP0,0x002E
.org 0x30BD
    LDI R1,0x00 ; ahn8_fs.c:1219      LDI R1,0
.org 0x30C0
    POP16 RP1 ; ahn8_fs.c:1220      POP16 RP1
.org 0x30C2
    STX [RP1],R0 ; ahn8_fs.c:1221      STX [RP1],R0
.org 0x30C4
    LDI16 RP0,0x0008 ; ahn8_fs.c:1223      LDI16 RP0,0x0008
.org 0x30C8
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1224      STXI16 [RP3+8],RP0
.org 0x30CB
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1226      LDXI16 RP0,[RP3+8]
.org 0x30CE
    LDI16 RP1,0x000B ; ahn8_fs.c:1227      LDI16 RP1,0x000B
.org 0x30D2
    CMP16 RP0,RP1 ; ahn8_fs.c:1228      CMP16 RP0,RP1
.org 0x30D4
    BLO +3 ; ahn8_fs.c:1229      BLO +3
.org 0x30D6
    JMP 0x318A ; ahn8_fs.c:1230      JMP L_158
.org 0x30D9
    LDI16 RP0,0x8136 ; ahn8_fs.c:1231      LDI16 RP0,g_sector_0
.org 0x30DD
    PUSH16 RP0 ; ahn8_fs.c:1232      PUSH16 RP0
.org 0x30DF
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1233      LDXI16 RP0,[RP3+4]
.org 0x30E2
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1234      LDXI16 RP1,[RP3+8]
.org 0x30E5
    ADD16 RP0,RP1 ; ahn8_fs.c:1235      ADD16 RP0,RP1
.org 0x30E7
    MOV16 RP1,RP0 ; ahn8_fs.c:1236      MOV16 RP1,RP0
.org 0x30E9
    POP16 RP0 ; ahn8_fs.c:1237      POP16 RP0
.org 0x30EB
    ADD16 RP0,RP1 ; ahn8_fs.c:1238      ADD16 RP0,RP1
.org 0x30ED
    LDX R0,[RP0] ; ahn8_fs.c:1239      LDX R0,[RP0]
.org 0x30EF
    LDI R1,0x00 ; ahn8_fs.c:1240      LDI R1,0
.org 0x30F2
    LDI R1,0x00 ; ahn8_fs.c:1241      LDI R1,0
.org 0x30F5
    STXI [RP3+10],R0 ; ahn8_fs.c:1242      STXI [RP3+10],R0
.org 0x30F8
    LDXI R0,[RP3+10] ; ahn8_fs.c:1243      LDXI R0,[RP3+10]
.org 0x30FB
    LDI R1,0x00 ; ahn8_fs.c:1244      LDI R1,0
.org 0x30FE
    LDI16 RP1,0x0020 ; ahn8_fs.c:1245      LDI16 RP1,0x0020
.org 0x3102
    CMP16 RP0,RP1 ; ahn8_fs.c:1246      CMP16 RP0,RP1
.org 0x3104
    BEQ +3 ; ahn8_fs.c:1247      BEQ +3
.org 0x3106
    JMP 0x310C ; ahn8_fs.c:1248      JMP L_160
.org 0x3109
    JMP 0x318A ; ahn8_fs.c:1249      JMP L_158
.org 0x310C
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1251      LDXI16 RP0,[RP3+0]
.org 0x310F
    PUSH16 RP0 ; ahn8_fs.c:1252      PUSH16 RP0
.org 0x3111
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1253      LDXI16 RP0,[RP3+6]
.org 0x3114
    MOV16 RP2,RP0 ; ahn8_fs.c:1254      MOV16 RP2,RP0
.org 0x3116
    INC16 RP0 ; ahn8_fs.c:1255      INC16 RP0
.org 0x3118
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1256      STXI16 [RP3+6],RP0
.org 0x311B
    MOV16 RP0,RP2 ; ahn8_fs.c:1257      MOV16 RP0,RP2
.org 0x311D
    MOV16 RP1,RP0 ; ahn8_fs.c:1258      MOV16 RP1,RP0
.org 0x311F
    POP16 RP0 ; ahn8_fs.c:1259      POP16 RP0
.org 0x3121
    ADD16 RP0,RP1 ; ahn8_fs.c:1260      ADD16 RP0,RP1
.org 0x3123
    PUSH16 RP0 ; ahn8_fs.c:1261      PUSH16 RP0
.org 0x3125
    LDXI R0,[RP3+10] ; ahn8_fs.c:1262      LDXI R0,[RP3+10]
.org 0x3128
    LDI R1,0x00 ; ahn8_fs.c:1263      LDI R1,0
.org 0x312B
    LDI16 RP1,0x0020 ; ahn8_fs.c:1264      LDI16 RP1,0x0020
.org 0x312F
    CMP16 RP0,RP1 ; ahn8_fs.c:1265      CMP16 RP0,RP1
.org 0x3131
    BGE +3 ; ahn8_fs.c:1266      BGE +3
.org 0x3133
    JMP 0x3159 ; ahn8_fs.c:1267      JMP L_164
.org 0x3136
    LDXI R0,[RP3+10] ; ahn8_fs.c:1268      LDXI R0,[RP3+10]
.org 0x3139
    LDI R1,0x00 ; ahn8_fs.c:1269      LDI R1,0
.org 0x313C
    LDI16 RP1,0x007E ; ahn8_fs.c:1270      LDI16 RP1,0x007E
.org 0x3140
    CMP16 RP0,RP1 ; ahn8_fs.c:1271      CMP16 RP0,RP1
.org 0x3142
    LDI16 RP0,0x0001 ; ahn8_fs.c:1272      LDI16 RP0,1
.org 0x3146
    BLE +4 ; ahn8_fs.c:1273      BLE +4
.org 0x3148
    LDI16 RP0,0x0000 ; ahn8_fs.c:1274      LDI16 RP0,0
.org 0x314C
    OR R0,R1 ; ahn8_fs.c:1275      OR R0,R1
.org 0x314E
    LDI16 RP0,0x0000 ; ahn8_fs.c:1276      LDI16 RP0,0
.org 0x3152
    BEQ +2 ; ahn8_fs.c:1277      BEQ +2
.org 0x3154
    INC16 RP0 ; ahn8_fs.c:1278      INC16 RP0
.org 0x3156
    JMP 0x315D ; ahn8_fs.c:1279      JMP L_165
.org 0x3159
    LDI16 RP0,0x0000 ; ahn8_fs.c:1281      LDI16 RP0,0
.org 0x315D
    OR R0,R1 ; ahn8_fs.c:1283      OR R0,R1
.org 0x315F
    BNE +3 ; ahn8_fs.c:1284      BNE +3
.org 0x3161
    JMP 0x316D ; ahn8_fs.c:1285      JMP L_162
.org 0x3164
    LDXI R0,[RP3+10] ; ahn8_fs.c:1286      LDXI R0,[RP3+10]
.org 0x3167
    LDI R1,0x00 ; ahn8_fs.c:1287      LDI R1,0
.org 0x316A
    JMP 0x3171 ; ahn8_fs.c:1288      JMP L_163
.org 0x316D
    LDI16 RP0,0x003F ; ahn8_fs.c:1290      LDI16 RP0,0x003F
.org 0x3171
    LDI R1,0x00 ; ahn8_fs.c:1292      LDI R1,0
.org 0x3174
    LDI R1,0x00 ; ahn8_fs.c:1293      LDI R1,0
.org 0x3177
    POP16 RP1 ; ahn8_fs.c:1294      POP16 RP1
.org 0x3179
    STX [RP1],R0 ; ahn8_fs.c:1295      STX [RP1],R0
.org 0x317B
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1298      LDXI16 RP0,[RP3+8]
.org 0x317E
    MOV16 RP2,RP0 ; ahn8_fs.c:1299      MOV16 RP2,RP0
.org 0x3180
    INC16 RP0 ; ahn8_fs.c:1300      INC16 RP0
.org 0x3182
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1301      STXI16 [RP3+8],RP0
.org 0x3185
    MOV16 RP0,RP2 ; ahn8_fs.c:1302      MOV16 RP0,RP2
.org 0x3187
    JMP 0x30CB ; ahn8_fs.c:1303      JMP L_156
.org 0x318A
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1309      LDXI16 RP0,[RP3+0]
.org 0x318D
    LDXI16 RP1,[RP3+6] ; ahn8_fs.c:1310      LDXI16 RP1,[RP3+6]
.org 0x3190
    ADD16 RP0,RP1 ; ahn8_fs.c:1311      ADD16 RP0,RP1
.org 0x3192
    PUSH16 RP0 ; ahn8_fs.c:1312      PUSH16 RP0
.org 0x3194
    LDI16 RP0,0x0000 ; ahn8_fs.c:1313      LDI16 RP0,0x0000
.org 0x3198
    LDI R1,0x00 ; ahn8_fs.c:1314      LDI R1,0
.org 0x319B
    POP16 RP1 ; ahn8_fs.c:1315      POP16 RP1
.org 0x319D
    STX [RP1],R0 ; ahn8_fs.c:1316      STX [RP1],R0
.org 0x319F
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1317      LDXI16 RP0,[RP3+0]
.org 0x31A2
    LDI16 RP1,0x000D ; ahn8_fs.c:1318      LDI16 RP1,13
.org 0x31A6
    ADD16 RP0,RP1 ; ahn8_fs.c:1319      ADD16 RP0,RP1
.org 0x31A8
    PUSH16 RP0 ; ahn8_fs.c:1320      PUSH16 RP0
.org 0x31AA
    LDXI R0,[RP3+11] ; ahn8_fs.c:1321      LDXI R0,[RP3+11]
.org 0x31AD
    LDI R1,0x00 ; ahn8_fs.c:1322      LDI R1,0
.org 0x31B0
    LDI R1,0x00 ; ahn8_fs.c:1323      LDI R1,0
.org 0x31B3
    POP16 RP1 ; ahn8_fs.c:1324      POP16 RP1
.org 0x31B5
    STX [RP1],R0 ; ahn8_fs.c:1325      STX [RP1],R0
.org 0x31B7
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1327      LDXI16 RP0,[RP3+0]
.org 0x31BA
    LDI16 RP1,0x000E ; ahn8_fs.c:1328      LDI16 RP1,14
.org 0x31BE
    ADD16 RP0,RP1 ; ahn8_fs.c:1329      ADD16 RP0,RP1
.org 0x31C0
    PUSH16 RP0 ; ahn8_fs.c:1330      PUSH16 RP0
.org 0x31C2
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1331      LDXI16 RP0,[RP3+4]
.org 0x31C5
    LDI16 RP1,0x001A ; ahn8_fs.c:1332      LDI16 RP1,0x001A
.org 0x31C9
    ADD16 RP0,RP1 ; ahn8_fs.c:1333      ADD16 RP0,RP1
.org 0x31CB
    PUSH16 RP0 ; ahn8_fs.c:1334      PUSH16 RP0
.org 0x31CD
    CALL 0x3655 ; ahn8_fs.c:1335      CALL fn_word_at_38
.org 0x31D0
    ADJSP +2 ; ahn8_fs.c:1336      ADJSP +2
.org 0x31D2
    POP16 RP1 ; ahn8_fs.c:1337      POP16 RP1
.org 0x31D4
    STX16 [RP1],RP0 ; ahn8_fs.c:1338      STX16 [RP1],RP0
.org 0x31D6
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1339      LDXI16 RP0,[RP3+0]
.org 0x31D9
    LDI16 RP1,0x0010 ; ahn8_fs.c:1340      LDI16 RP1,16
.org 0x31DD
    ADD16 RP0,RP1 ; ahn8_fs.c:1341      ADD16 RP0,RP1
.org 0x31DF
    PUSH16 RP0 ; ahn8_fs.c:1342      PUSH16 RP0
.org 0x31E1
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1343      LDXI16 RP0,[RP3+4]
.org 0x31E4
    LDI16 RP1,0x0014 ; ahn8_fs.c:1344      LDI16 RP1,0x0014
.org 0x31E8
    ADD16 RP0,RP1 ; ahn8_fs.c:1345      ADD16 RP0,RP1
.org 0x31EA
    PUSH16 RP0 ; ahn8_fs.c:1346      PUSH16 RP0
.org 0x31EC
    CALL 0x3655 ; ahn8_fs.c:1347      CALL fn_word_at_38
.org 0x31EF
    ADJSP +2 ; ahn8_fs.c:1348      ADJSP +2
.org 0x31F1
    LDI16 RP1,0x0FFF ; ahn8_fs.c:1349      LDI16 RP1,0x0FFF
.org 0x31F5
    AND R0,R2 ; ahn8_fs.c:1350      AND R0,R2
.org 0x31F7
    AND R1,R3 ; ahn8_fs.c:1351      AND R1,R3
.org 0x31F9
    POP16 RP1 ; ahn8_fs.c:1352      POP16 RP1
.org 0x31FB
    STX16 [RP1],RP0 ; ahn8_fs.c:1353      STX16 [RP1],RP0
.org 0x31FD
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1355      LDXI16 RP0,[RP3+0]
.org 0x3200
    LDI16 RP1,0x0012 ; ahn8_fs.c:1356      LDI16 RP1,18
.org 0x3204
    ADD16 RP0,RP1 ; ahn8_fs.c:1357      ADD16 RP0,RP1
.org 0x3206
    PUSH16 RP0 ; ahn8_fs.c:1358      PUSH16 RP0
.org 0x3208
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1359      LDXI16 RP0,[RP3+4]
.org 0x320B
    LDI16 RP1,0x001C ; ahn8_fs.c:1360      LDI16 RP1,0x001C
.org 0x320F
    ADD16 RP0,RP1 ; ahn8_fs.c:1361      ADD16 RP0,RP1
.org 0x3211
    PUSH16 RP0 ; ahn8_fs.c:1362      PUSH16 RP0
.org 0x3213
    CALL 0x3655 ; ahn8_fs.c:1363      CALL fn_word_at_38
.org 0x3216
    ADJSP +2 ; ahn8_fs.c:1364      ADJSP +2
.org 0x3218
    POP16 RP1 ; ahn8_fs.c:1365      POP16 RP1
.org 0x321A
    STX16 [RP1],RP0 ; ahn8_fs.c:1366      STX16 [RP1],RP0
.org 0x321C
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1367      LDXI16 RP0,[RP3+0]
.org 0x321F
    LDI16 RP1,0x0014 ; ahn8_fs.c:1368      LDI16 RP1,20
.org 0x3223
    ADD16 RP0,RP1 ; ahn8_fs.c:1369      ADD16 RP0,RP1
.org 0x3225
    PUSH16 RP0 ; ahn8_fs.c:1370      PUSH16 RP0
.org 0x3227
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1371      LDXI16 RP0,[RP3+4]
.org 0x322A
    LDI16 RP1,0x001E ; ahn8_fs.c:1372      LDI16 RP1,0x001E
.org 0x322E
    ADD16 RP0,RP1 ; ahn8_fs.c:1373      ADD16 RP0,RP1
.org 0x3230
    PUSH16 RP0 ; ahn8_fs.c:1374      PUSH16 RP0
.org 0x3232
    CALL 0x3655 ; ahn8_fs.c:1375      CALL fn_word_at_38
.org 0x3235
    ADJSP +2 ; ahn8_fs.c:1376      ADJSP +2
.org 0x3237
    POP16 RP1 ; ahn8_fs.c:1377      POP16 RP1
.org 0x3239
    STX16 [RP1],RP0 ; ahn8_fs.c:1378      STX16 [RP1],RP0
.org 0x323B
    LDI16 RP0,0x0000 ; ahn8_fs.c:1380      LDI16 RP0,0x0000
.org 0x323F
    JMP 0x3249 ; ahn8_fs.c:1381      JMP L_111
.org 0x3242
    JMP 0x2E91 ; ahn8_fs.c:1385      JMP L_123
.org 0x3245
    LDI16 RP0,0x0000 ; ahn8_fs.c:1389      LDI16 RP0,0
.org 0x3249
    LDI16 RP1,0x000C ; ahn8_fs.c:1391      LDI16 RP1,12
.org 0x324D
    ADD16 RP3,RP1 ; ahn8_fs.c:1392      ADD16 RP3,RP1
.org 0x324F
    RET ; ahn8_fs.c:1393      RET
.org 0x3250
    LDI16 RP1,0x000C ; ahn8_fs.c:1397      LDI16 RP1,12
.org 0x3254
    SUB16 RP3,RP1 ; ahn8_fs.c:1398      SUB16 RP3,RP1
.org 0x3256
    LDI16 RP1,0xA000 ; ahn8_fs.c:1399      LDI16 RP1,0xA000
.org 0x325A
    CMP16 RP3,RP1 ; ahn8_fs.c:1400      CMP16 RP3,RP1
.org 0x325C
    BHS +3 ; ahn8_fs.c:1401      BHS +3
.org 0x325E
    JMP 0x4218 ; ahn8_fs.c:1402      JMP __frame_fault
.org 0x3261
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1403      LDS16 RP0,[SP+2]
.org 0x3264
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1404      STXI16 [RP3+0],RP0
.org 0x3267
    LD R0,[0x8368] ; ahn8_fs.c:1407      LD R0,[g_mounted_562]
.org 0x326B
    LDI R1,0x00 ; ahn8_fs.c:1408      LDI R1,0
.org 0x326E
    OR R0,R1 ; ahn8_fs.c:1409      OR R0,R1
.org 0x3270
    LDI16 RP0,0x0000 ; ahn8_fs.c:1410      LDI16 RP0,0
.org 0x3274
    BNE +2 ; ahn8_fs.c:1411      BNE +2
.org 0x3276
    INC16 RP0 ; ahn8_fs.c:1412      INC16 RP0
.org 0x3278
    OR R0,R1 ; ahn8_fs.c:1413      OR R0,R1
.org 0x327A
    BNE +3 ; ahn8_fs.c:1414      BNE +3
.org 0x327C
    JMP 0x3286 ; ahn8_fs.c:1415      JMP L_169
.org 0x327F
    LDI16 RP0,0x0103 ; ahn8_fs.c:1416      LDI16 RP0,0x0103
.org 0x3283
    JMP 0x334F ; ahn8_fs.c:1417      JMP L_166
.org 0x3286
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1420      LDXI16 RP0,[RP3+0]
.org 0x3289
    LDI16 RP1,0x000D ; ahn8_fs.c:1421      LDI16 RP1,13
.org 0x328D
    ADD16 RP0,RP1 ; ahn8_fs.c:1422      ADD16 RP0,RP1
.org 0x328F
    LDX R0,[RP0] ; ahn8_fs.c:1423      LDX R0,[RP0]
.org 0x3291
    LDI R1,0x00 ; ahn8_fs.c:1424      LDI R1,0
.org 0x3294
    LDI16 RP1,0x0018 ; ahn8_fs.c:1425      LDI16 RP1,0x0018
.org 0x3298
    AND R0,R2 ; ahn8_fs.c:1426      AND R0,R2
.org 0x329A
    AND R1,R3 ; ahn8_fs.c:1427      AND R1,R3
.org 0x329C
    OR R0,R1 ; ahn8_fs.c:1428      OR R0,R1
.org 0x329E
    BNE +3 ; ahn8_fs.c:1429      BNE +3
.org 0x32A0
    JMP 0x32AA ; ahn8_fs.c:1430      JMP L_171
.org 0x32A3
    LDI16 RP0,0x0101 ; ahn8_fs.c:1431      LDI16 RP0,0x0101
.org 0x32A7
    JMP 0x334F ; ahn8_fs.c:1432      JMP L_166
.org 0x32AA
    LDI16 RP0,0x835A ; ahn8_fs.c:1435      LDI16 RP0,g_remaining_548
.org 0x32AE
    PUSH16 RP0 ; ahn8_fs.c:1436      PUSH16 RP0
.org 0x32B0
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1437      LDXI16 RP0,[RP3+0]
.org 0x32B3
    LDI16 RP1,0x0012 ; ahn8_fs.c:1438      LDI16 RP1,18
.org 0x32B7
    ADD16 RP0,RP1 ; ahn8_fs.c:1439      ADD16 RP0,RP1
.org 0x32B9
    LDX16 RP0,[RP0] ; ahn8_fs.c:1440      LDX16 RP0,[RP0]
.org 0x32BB
    PUSH16 RP0 ; ahn8_fs.c:1441      PUSH16 RP0
.org 0x32BD
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1442      LDXI16 RP0,[RP3+0]
.org 0x32C0
    LDI16 RP1,0x0014 ; ahn8_fs.c:1443      LDI16 RP1,20
.org 0x32C4
    ADD16 RP0,RP1 ; ahn8_fs.c:1444      ADD16 RP0,RP1
.org 0x32C6
    LDX16 RP0,[RP0] ; ahn8_fs.c:1445      LDX16 RP0,[RP0]
.org 0x32C8
    PUSH16 RP0 ; ahn8_fs.c:1446      PUSH16 RP0
.org 0x32CA
    CALL 0x3711 ; ahn8_fs.c:1447      CALL fn_set32_40
.org 0x32CD
    ADJSP +6 ; ahn8_fs.c:1448      ADJSP +6
.org 0x32CF
    LDI16 RP0,0x835A ; ahn8_fs.c:1450      LDI16 RP0,g_remaining_548
.org 0x32D3
    LDX16 RP0,[RP0] ; ahn8_fs.c:1451      LDX16 RP0,[RP0]
.org 0x32D5
    OR R0,R1 ; ahn8_fs.c:1452      OR R0,R1
.org 0x32D7
    LDI16 RP0,0x0000 ; ahn8_fs.c:1453      LDI16 RP0,0
.org 0x32DB
    BNE +2 ; ahn8_fs.c:1454      BNE +2
.org 0x32DD
    INC16 RP0 ; ahn8_fs.c:1455      INC16 RP0
.org 0x32DF
    OR R0,R1 ; ahn8_fs.c:1456      OR R0,R1
.org 0x32E1
    BNE +3 ; ahn8_fs.c:1457      BNE +3
.org 0x32E3
    JMP 0x3309 ; ahn8_fs.c:1458      JMP L_175
.org 0x32E6
    LDI16 RP0,0x835A ; ahn8_fs.c:1459      LDI16 RP0,g_remaining_548
.org 0x32EA
    LDI16 RP1,0x0002 ; ahn8_fs.c:1460      LDI16 RP1,2
.org 0x32EE
    ADD16 RP0,RP1 ; ahn8_fs.c:1461      ADD16 RP0,RP1
.org 0x32F0
    LDX16 RP0,[RP0] ; ahn8_fs.c:1462      LDX16 RP0,[RP0]
.org 0x32F2
    OR R0,R1 ; ahn8_fs.c:1463      OR R0,R1
.org 0x32F4
    LDI16 RP0,0x0000 ; ahn8_fs.c:1464      LDI16 RP0,0
.org 0x32F8
    BNE +2 ; ahn8_fs.c:1465      BNE +2
.org 0x32FA
    INC16 RP0 ; ahn8_fs.c:1466      INC16 RP0
.org 0x32FC
    OR R0,R1 ; ahn8_fs.c:1467      OR R0,R1
.org 0x32FE
    LDI16 RP0,0x0000 ; ahn8_fs.c:1468      LDI16 RP0,0
.org 0x3302
    BEQ +2 ; ahn8_fs.c:1469      BEQ +2
.org 0x3304
    INC16 RP0 ; ahn8_fs.c:1470      INC16 RP0
.org 0x3306
    JMP 0x330D ; ahn8_fs.c:1471      JMP L_176
.org 0x3309
    LDI16 RP0,0x0000 ; ahn8_fs.c:1473      LDI16 RP0,0
.org 0x330D
    OR R0,R1 ; ahn8_fs.c:1475      OR R0,R1
.org 0x330F
    BNE +3 ; ahn8_fs.c:1476      BNE +3
.org 0x3311
    JMP 0x3323 ; ahn8_fs.c:1477      JMP L_173
.org 0x3314
    LDI16 RP0,0x0002 ; ahn8_fs.c:1478      LDI16 RP0,0x0002
.org 0x3318
    ST16 [0x8360],RP0 ; ahn8_fs.c:1479      ST16 [g_mode_554+0],RP0
.org 0x331C
    LDI16 RP0,0x0000 ; ahn8_fs.c:1480      LDI16 RP0,0x0000
.org 0x3320
    JMP 0x334F ; ahn8_fs.c:1481      JMP L_166
.org 0x3323
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1485      LDXI16 RP0,[RP3+0]
.org 0x3326
    LDI16 RP1,0x000E ; ahn8_fs.c:1486      LDI16 RP1,14
.org 0x332A
    ADD16 RP0,RP1 ; ahn8_fs.c:1487      ADD16 RP0,RP1
.org 0x332C
    LDX16 RP0,[RP0] ; ahn8_fs.c:1488      LDX16 RP0,[RP0]
.org 0x332E
    PUSH16 RP0 ; ahn8_fs.c:1489      PUSH16 RP0
.org 0x3330
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1490      LDXI16 RP0,[RP3+0]
.org 0x3333
    LDI16 RP1,0x0010 ; ahn8_fs.c:1491      LDI16 RP1,16
.org 0x3337
    ADD16 RP0,RP1 ; ahn8_fs.c:1492      ADD16 RP0,RP1
.org 0x3339
    LDX16 RP0,[RP0] ; ahn8_fs.c:1493      LDX16 RP0,[RP0]
.org 0x333B
    PUSH16 RP0 ; ahn8_fs.c:1494      PUSH16 RP0
.org 0x333D
    LDI16 RP0,0x0002 ; ahn8_fs.c:1495      LDI16 RP0,0x0002
.org 0x3341
    PUSH16 RP0 ; ahn8_fs.c:1496      PUSH16 RP0
.org 0x3343
    CALL 0x4165 ; ahn8_fs.c:1497      CALL fn_make_cursor_54
.org 0x3346
    ADJSP +6 ; ahn8_fs.c:1498      ADJSP +6
.org 0x3348
    JMP 0x334F ; ahn8_fs.c:1499      JMP L_166
.org 0x334B
    LDI16 RP0,0x0000 ; ahn8_fs.c:1501      LDI16 RP0,0
.org 0x334F
    LDI16 RP1,0x000C ; ahn8_fs.c:1503      LDI16 RP1,12
.org 0x3353
    ADD16 RP3,RP1 ; ahn8_fs.c:1504      ADD16 RP3,RP1
.org 0x3355
    RET ; ahn8_fs.c:1505      RET
.org 0x3356
    LDI16 RP1,0x0010 ; ahn8_fs.c:1509      LDI16 RP1,16
.org 0x335A
    SUB16 RP3,RP1 ; ahn8_fs.c:1510      SUB16 RP3,RP1
.org 0x335C
    LDI16 RP1,0xA000 ; ahn8_fs.c:1511      LDI16 RP1,0xA000
.org 0x3360
    CMP16 RP3,RP1 ; ahn8_fs.c:1512      CMP16 RP3,RP1
.org 0x3362
    BHS +3 ; ahn8_fs.c:1513      BHS +3
.org 0x3364
    JMP 0x4218 ; ahn8_fs.c:1514      JMP __frame_fault
.org 0x3367
    LDS16 RP0,[SP+6] ; ahn8_fs.c:1515      LDS16 RP0,[SP+6]
.org 0x336A
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1516      STXI16 [RP3+0],RP0
.org 0x336D
    LDS16 RP0,[SP+4] ; ahn8_fs.c:1517      LDS16 RP0,[SP+4]
.org 0x3370
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1518      STXI16 [RP3+2],RP0
.org 0x3373
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1519      LDS16 RP0,[SP+2]
.org 0x3376
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:1520      STXI16 [RP3+4],RP0
.org 0x3379
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1527      LDXI16 RP0,[RP3+4]
.org 0x337C
    PUSH16 RP0 ; ahn8_fs.c:1528      PUSH16 RP0
.org 0x337E
    LDI16 RP0,0x0000 ; ahn8_fs.c:1529      LDI16 RP0,0x0000
.org 0x3382
    POP16 RP1 ; ahn8_fs.c:1530      POP16 RP1
.org 0x3384
    STX16 [RP1],RP0 ; ahn8_fs.c:1531      STX16 [RP1],RP0
.org 0x3386
    LD16 RP0,[0x8360] ; ahn8_fs.c:1533      LD16 RP0,[g_mode_554]
.org 0x338A
    LDI16 RP1,0x0002 ; ahn8_fs.c:1534      LDI16 RP1,0x0002
.org 0x338E
    CMP16 RP0,RP1 ; ahn8_fs.c:1535      CMP16 RP0,RP1
.org 0x3390
    BNE +3 ; ahn8_fs.c:1536      BNE +3
.org 0x3392
    JMP 0x339C ; ahn8_fs.c:1537      JMP L_185
.org 0x3395
    LDI16 RP0,0x0103 ; ahn8_fs.c:1538      LDI16 RP0,0x0103
.org 0x3399
    JMP 0x361F ; ahn8_fs.c:1539      JMP L_178
.org 0x339C
    LDI16 RP0,0x835A ; ahn8_fs.c:1542      LDI16 RP0,g_remaining_548
.org 0x33A0
    LDX16 RP0,[RP0] ; ahn8_fs.c:1543      LDX16 RP0,[RP0]
.org 0x33A2
    OR R0,R1 ; ahn8_fs.c:1544      OR R0,R1
.org 0x33A4
    LDI16 RP0,0x0000 ; ahn8_fs.c:1545      LDI16 RP0,0
.org 0x33A8
    BNE +2 ; ahn8_fs.c:1546      BNE +2
.org 0x33AA
    INC16 RP0 ; ahn8_fs.c:1547      INC16 RP0
.org 0x33AC
    OR R0,R1 ; ahn8_fs.c:1548      OR R0,R1
.org 0x33AE
    BNE +3 ; ahn8_fs.c:1549      BNE +3
.org 0x33B0
    JMP 0x33D6 ; ahn8_fs.c:1550      JMP L_189
.org 0x33B3
    LDI16 RP0,0x835A ; ahn8_fs.c:1551      LDI16 RP0,g_remaining_548
.org 0x33B7
    LDI16 RP1,0x0002 ; ahn8_fs.c:1552      LDI16 RP1,2
.org 0x33BB
    ADD16 RP0,RP1 ; ahn8_fs.c:1553      ADD16 RP0,RP1
.org 0x33BD
    LDX16 RP0,[RP0] ; ahn8_fs.c:1554      LDX16 RP0,[RP0]
.org 0x33BF
    OR R0,R1 ; ahn8_fs.c:1555      OR R0,R1
.org 0x33C1
    LDI16 RP0,0x0000 ; ahn8_fs.c:1556      LDI16 RP0,0
.org 0x33C5
    BNE +2 ; ahn8_fs.c:1557      BNE +2
.org 0x33C7
    INC16 RP0 ; ahn8_fs.c:1558      INC16 RP0
.org 0x33C9
    OR R0,R1 ; ahn8_fs.c:1559      OR R0,R1
.org 0x33CB
    LDI16 RP0,0x0000 ; ahn8_fs.c:1560      LDI16 RP0,0
.org 0x33CF
    BEQ +2 ; ahn8_fs.c:1561      BEQ +2
.org 0x33D1
    INC16 RP0 ; ahn8_fs.c:1562      INC16 RP0
.org 0x33D3
    JMP 0x33DA ; ahn8_fs.c:1563      JMP L_190
.org 0x33D6
    LDI16 RP0,0x0000 ; ahn8_fs.c:1565      LDI16 RP0,0
.org 0x33DA
    OR R0,R1 ; ahn8_fs.c:1567      OR R0,R1
.org 0x33DC
    BNE +3 ; ahn8_fs.c:1568      BNE +3
.org 0x33DE
    JMP 0x33E8 ; ahn8_fs.c:1569      JMP L_187
.org 0x33E1
    LDI16 RP0,0x0100 ; ahn8_fs.c:1570      LDI16 RP0,0x0100
.org 0x33E5
    JMP 0x361F ; ahn8_fs.c:1571      JMP L_178
.org 0x33E8
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1575      LDXI16 RP0,[RP3+2]
.org 0x33EB
    OR R0,R1 ; ahn8_fs.c:1576      OR R0,R1
.org 0x33ED
    BNE +3 ; ahn8_fs.c:1577      BNE +3
.org 0x33EF
    JMP 0x3429 ; ahn8_fs.c:1578      JMP L_195
.org 0x33F2
    LDI16 RP0,0x835A ; ahn8_fs.c:1579      LDI16 RP0,g_remaining_548
.org 0x33F6
    LDX16 RP0,[RP0] ; ahn8_fs.c:1580      LDX16 RP0,[RP0]
.org 0x33F8
    OR R0,R1 ; ahn8_fs.c:1581      OR R0,R1
.org 0x33FA
    BEQ +3 ; ahn8_fs.c:1582      BEQ +3
.org 0x33FC
    JMP 0x3418 ; ahn8_fs.c:1583      JMP L_197
.org 0x33FF
    LDI16 RP0,0x835A ; ahn8_fs.c:1584      LDI16 RP0,g_remaining_548
.org 0x3403
    LDI16 RP1,0x0002 ; ahn8_fs.c:1585      LDI16 RP1,2
.org 0x3407
    ADD16 RP0,RP1 ; ahn8_fs.c:1586      ADD16 RP0,RP1
.org 0x3409
    LDX16 RP0,[RP0] ; ahn8_fs.c:1587      LDX16 RP0,[RP0]
.org 0x340B
    OR R0,R1 ; ahn8_fs.c:1588      OR R0,R1
.org 0x340D
    LDI16 RP0,0x0000 ; ahn8_fs.c:1589      LDI16 RP0,0
.org 0x3411
    BEQ +2 ; ahn8_fs.c:1590      BEQ +2
.org 0x3413
    INC16 RP0 ; ahn8_fs.c:1591      INC16 RP0
.org 0x3415
    JMP 0x341C ; ahn8_fs.c:1592      JMP L_198
.org 0x3418
    LDI16 RP0,0x0001 ; ahn8_fs.c:1594      LDI16 RP0,1
.org 0x341C
    OR R0,R1 ; ahn8_fs.c:1596      OR R0,R1
.org 0x341E
    LDI16 RP0,0x0000 ; ahn8_fs.c:1597      LDI16 RP0,0
.org 0x3422
    BEQ +2 ; ahn8_fs.c:1598      BEQ +2
.org 0x3424
    INC16 RP0 ; ahn8_fs.c:1599      INC16 RP0
.org 0x3426
    JMP 0x342D ; ahn8_fs.c:1600      JMP L_196
.org 0x3429
    LDI16 RP0,0x0000 ; ahn8_fs.c:1602      LDI16 RP0,0
.org 0x342D
    OR R0,R1 ; ahn8_fs.c:1604      OR R0,R1
.org 0x342F
    BNE +3 ; ahn8_fs.c:1605      BNE +3
.org 0x3431
    JMP 0x3598 ; ahn8_fs.c:1606      JMP L_194
.org 0x3434
    CALL 0x40DB ; ahn8_fs.c:1608      CALL fn_cursor_block_53
.org 0x3437
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1609      STXI16 [RP3+6],RP0
.org 0x343A
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1610      LDXI16 RP0,[RP3+6]
.org 0x343D
    OR R0,R1 ; ahn8_fs.c:1611      OR R0,R1
.org 0x343F
    BNE +3 ; ahn8_fs.c:1612      BNE +3
.org 0x3441
    JMP 0x3467 ; ahn8_fs.c:1613      JMP L_200
.org 0x3444
    LDI16 RP0,0x0000 ; ahn8_fs.c:1614      LDI16 RP0,0x0000
.org 0x3448
    ST16 [0x8360],RP0 ; ahn8_fs.c:1615      ST16 [g_mode_554+0],RP0
.org 0x344C
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1616      LDXI16 RP0,[RP3+6]
.org 0x344F
    LDI16 RP1,0x0100 ; ahn8_fs.c:1617      LDI16 RP1,0x0100
.org 0x3453
    CMP16 RP0,RP1 ; ahn8_fs.c:1618      CMP16 RP0,RP1
.org 0x3455
    BEQ +3 ; ahn8_fs.c:1619      BEQ +3
.org 0x3457
    JMP 0x3461 ; ahn8_fs.c:1620      JMP L_203
.org 0x345A
    LDI16 RP0,0x0102 ; ahn8_fs.c:1621      LDI16 RP0,0x0102
.org 0x345E
    JMP 0x3464 ; ahn8_fs.c:1622      JMP L_204
.org 0x3461
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1624      LDXI16 RP0,[RP3+6]
.org 0x3464
    JMP 0x361F ; ahn8_fs.c:1626      JMP L_178
.org 0x3467
    LDI16 RP0,0x0200 ; ahn8_fs.c:1630      LDI16 RP0,0x0200
.org 0x346B
    LD16 RP1,[0x8364] ; ahn8_fs.c:1631      LD16 RP1,[g_offset_558]
.org 0x346F
    SUB16 RP0,RP1 ; ahn8_fs.c:1632      SUB16 RP0,RP1
.org 0x3471
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1633      STXI16 [RP3+8],RP0
.org 0x3474
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1634      LDXI16 RP0,[RP3+8]
.org 0x3477
    LDXI16 RP1,[RP3+2] ; ahn8_fs.c:1635      LDXI16 RP1,[RP3+2]
.org 0x347A
    CMP16 RP0,RP1 ; ahn8_fs.c:1636      CMP16 RP0,RP1
.org 0x347C
    BHI +3 ; ahn8_fs.c:1637      BHI +3
.org 0x347E
    JMP 0x3487 ; ahn8_fs.c:1638      JMP L_205
.org 0x3481
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1639      LDXI16 RP0,[RP3+2]
.org 0x3484
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1640      STXI16 [RP3+8],RP0
.org 0x3487
    LDI16 RP0,0x835A ; ahn8_fs.c:1643      LDI16 RP0,g_remaining_548
.org 0x348B
    LDI16 RP1,0x0002 ; ahn8_fs.c:1644      LDI16 RP1,2
.org 0x348F
    ADD16 RP0,RP1 ; ahn8_fs.c:1645      ADD16 RP0,RP1
.org 0x3491
    LDX16 RP0,[RP0] ; ahn8_fs.c:1646      LDX16 RP0,[RP0]
.org 0x3493
    OR R0,R1 ; ahn8_fs.c:1647      OR R0,R1
.org 0x3495
    LDI16 RP0,0x0000 ; ahn8_fs.c:1648      LDI16 RP0,0
.org 0x3499
    BNE +2 ; ahn8_fs.c:1649      BNE +2
.org 0x349B
    INC16 RP0 ; ahn8_fs.c:1650      INC16 RP0
.org 0x349D
    OR R0,R1 ; ahn8_fs.c:1651      OR R0,R1
.org 0x349F
    BNE +3 ; ahn8_fs.c:1652      BNE +3
.org 0x34A1
    JMP 0x34CC ; ahn8_fs.c:1653      JMP L_209
.org 0x34A4
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1654      LDXI16 RP0,[RP3+8]
.org 0x34A7
    PUSH16 RP0 ; ahn8_fs.c:1655      PUSH16 RP0
.org 0x34A9
    LDI16 RP0,0x835A ; ahn8_fs.c:1656      LDI16 RP0,g_remaining_548
.org 0x34AD
    LDX16 RP0,[RP0] ; ahn8_fs.c:1657      LDX16 RP0,[RP0]
.org 0x34AF
    MOV16 RP1,RP0 ; ahn8_fs.c:1658      MOV16 RP1,RP0
.org 0x34B1
    POP16 RP0 ; ahn8_fs.c:1659      POP16 RP0
.org 0x34B3
    CMP16 RP0,RP1 ; ahn8_fs.c:1660      CMP16 RP0,RP1
.org 0x34B5
    LDI16 RP0,0x0001 ; ahn8_fs.c:1661      LDI16 RP0,1
.org 0x34B9
    BHI +4 ; ahn8_fs.c:1662      BHI +4
.org 0x34BB
    LDI16 RP0,0x0000 ; ahn8_fs.c:1663      LDI16 RP0,0
.org 0x34BF
    OR R0,R1 ; ahn8_fs.c:1664      OR R0,R1
.org 0x34C1
    LDI16 RP0,0x0000 ; ahn8_fs.c:1665      LDI16 RP0,0
.org 0x34C5
    BEQ +2 ; ahn8_fs.c:1666      BEQ +2
.org 0x34C7
    INC16 RP0 ; ahn8_fs.c:1667      INC16 RP0
.org 0x34C9
    JMP 0x34D0 ; ahn8_fs.c:1668      JMP L_210
.org 0x34CC
    LDI16 RP0,0x0000 ; ahn8_fs.c:1670      LDI16 RP0,0
.org 0x34D0
    OR R0,R1 ; ahn8_fs.c:1672      OR R0,R1
.org 0x34D2
    BNE +3 ; ahn8_fs.c:1673      BNE +3
.org 0x34D4
    JMP 0x34E0 ; ahn8_fs.c:1674      JMP L_207
.org 0x34D7
    LDI16 RP0,0x835A ; ahn8_fs.c:1675      LDI16 RP0,g_remaining_548
.org 0x34DB
    LDX16 RP0,[RP0] ; ahn8_fs.c:1676      LDX16 RP0,[RP0]
.org 0x34DD
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1677      STXI16 [RP3+8],RP0
.org 0x34E0
    LDI16 RP0,0x0000 ; ahn8_fs.c:1680      LDI16 RP0,0x0000
.org 0x34E4
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:1681      STXI16 [RP3+10],RP0
.org 0x34E7
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:1683      LDXI16 RP0,[RP3+10]
.org 0x34EA
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1684      LDXI16 RP1,[RP3+8]
.org 0x34ED
    CMP16 RP0,RP1 ; ahn8_fs.c:1685      CMP16 RP0,RP1
.org 0x34EF
    BLO +3 ; ahn8_fs.c:1686      BLO +3
.org 0x34F1
    JMP 0x352E ; ahn8_fs.c:1687      JMP L_214
.org 0x34F4
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1688      LDXI16 RP0,[RP3+0]
.org 0x34F7
    LDXI16 RP1,[RP3+10] ; ahn8_fs.c:1689      LDXI16 RP1,[RP3+10]
.org 0x34FA
    ADD16 RP0,RP1 ; ahn8_fs.c:1690      ADD16 RP0,RP1
.org 0x34FC
    PUSH16 RP0 ; ahn8_fs.c:1691      PUSH16 RP0
.org 0x34FE
    LDI16 RP0,0x8136 ; ahn8_fs.c:1692      LDI16 RP0,g_sector_0
.org 0x3502
    PUSH16 RP0 ; ahn8_fs.c:1693      PUSH16 RP0
.org 0x3504
    LD16 RP0,[0x8364] ; ahn8_fs.c:1694      LD16 RP0,[g_offset_558]
.org 0x3508
    LDXI16 RP1,[RP3+10] ; ahn8_fs.c:1695      LDXI16 RP1,[RP3+10]
.org 0x350B
    ADD16 RP0,RP1 ; ahn8_fs.c:1696      ADD16 RP0,RP1
.org 0x350D
    MOV16 RP1,RP0 ; ahn8_fs.c:1697      MOV16 RP1,RP0
.org 0x350F
    POP16 RP0 ; ahn8_fs.c:1698      POP16 RP0
.org 0x3511
    ADD16 RP0,RP1 ; ahn8_fs.c:1699      ADD16 RP0,RP1
.org 0x3513
    LDX R0,[RP0] ; ahn8_fs.c:1700      LDX R0,[RP0]
.org 0x3515
    LDI R1,0x00 ; ahn8_fs.c:1701      LDI R1,0
.org 0x3518
    LDI R1,0x00 ; ahn8_fs.c:1702      LDI R1,0
.org 0x351B
    POP16 RP1 ; ahn8_fs.c:1703      POP16 RP1
.org 0x351D
    STX [RP1],R0 ; ahn8_fs.c:1704      STX [RP1],R0
.org 0x351F
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:1706      LDXI16 RP0,[RP3+10]
.org 0x3522
    MOV16 RP2,RP0 ; ahn8_fs.c:1707      MOV16 RP2,RP0
.org 0x3524
    INC16 RP0 ; ahn8_fs.c:1708      INC16 RP0
.org 0x3526
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:1709      STXI16 [RP3+10],RP0
.org 0x3529
    MOV16 RP0,RP2 ; ahn8_fs.c:1710      MOV16 RP0,RP2
.org 0x352B
    JMP 0x34E7 ; ahn8_fs.c:1711      JMP L_212
.org 0x352E
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1715      LDXI16 RP0,[RP3+0]
.org 0x3531
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1716      LDXI16 RP1,[RP3+8]
.org 0x3534
    ADD16 RP0,RP1 ; ahn8_fs.c:1717      ADD16 RP0,RP1
.org 0x3536
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1718      STXI16 [RP3+0],RP0
.org 0x3539
    LD16 RP0,[0x8364] ; ahn8_fs.c:1719      LD16 RP0,[g_offset_558]
.org 0x353D
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1720      LDXI16 RP1,[RP3+8]
.org 0x3540
    ADD16 RP0,RP1 ; ahn8_fs.c:1721      ADD16 RP0,RP1
.org 0x3542
    ST16 [0x8364],RP0 ; ahn8_fs.c:1722      ST16 [g_offset_558+0],RP0
.org 0x3546
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1723      LDXI16 RP0,[RP3+2]
.org 0x3549
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1724      LDXI16 RP1,[RP3+8]
.org 0x354C
    SUB16 RP0,RP1 ; ahn8_fs.c:1725      SUB16 RP0,RP1
.org 0x354E
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1726      STXI16 [RP3+2],RP0
.org 0x3551
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1727      LDXI16 RP0,[RP3+4]
.org 0x3554
    PUSH16 RP0 ; ahn8_fs.c:1728      PUSH16 RP0
.org 0x3556
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1729      LDXI16 RP0,[RP3+4]
.org 0x3559
    LDX16 RP0,[RP0] ; ahn8_fs.c:1730      LDX16 RP0,[RP0]
.org 0x355B
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1731      LDXI16 RP1,[RP3+8]
.org 0x355E
    ADD16 RP0,RP1 ; ahn8_fs.c:1732      ADD16 RP0,RP1
.org 0x3560
    POP16 RP1 ; ahn8_fs.c:1733      POP16 RP1
.org 0x3562
    STX16 [RP1],RP0 ; ahn8_fs.c:1734      STX16 [RP1],RP0
.org 0x3564
    LDI16 RP0,0x000C ; ahn8_fs.c:1736      LDI16 RP0,12
.org 0x3568
    ADD16 RP0,RP3 ; ahn8_fs.c:1737      ADD16 RP0,RP3
.org 0x356A
    PUSH16 RP0 ; ahn8_fs.c:1738      PUSH16 RP0
.org 0x356C
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1739      LDXI16 RP0,[RP3+8]
.org 0x356F
    PUSH16 RP0 ; ahn8_fs.c:1740      PUSH16 RP0
.org 0x3571
    LDI16 RP0,0x0000 ; ahn8_fs.c:1741      LDI16 RP0,0x0000
.org 0x3575
    PUSH16 RP0 ; ahn8_fs.c:1742      PUSH16 RP0
.org 0x3577
    CALL 0x3711 ; ahn8_fs.c:1743      CALL fn_set32_40
.org 0x357A
    ADJSP +6 ; ahn8_fs.c:1744      ADJSP +6
.org 0x357C
    LDI16 RP0,0x835A ; ahn8_fs.c:1745      LDI16 RP0,g_remaining_548
.org 0x3580
    PUSH16 RP0 ; ahn8_fs.c:1746      PUSH16 RP0
.org 0x3582
    LDI16 RP0,0x835A ; ahn8_fs.c:1747      LDI16 RP0,g_remaining_548
.org 0x3586
    PUSH16 RP0 ; ahn8_fs.c:1748      PUSH16 RP0
.org 0x3588
    LDI16 RP0,0x000C ; ahn8_fs.c:1749      LDI16 RP0,12
.org 0x358C
    ADD16 RP0,RP3 ; ahn8_fs.c:1750      ADD16 RP0,RP3
.org 0x358E
    PUSH16 RP0 ; ahn8_fs.c:1751      PUSH16 RP0
.org 0x3590
    CALL 0x3A5C ; ahn8_fs.c:1752      CALL fn_sub32_46
.org 0x3593
    ADJSP +6 ; ahn8_fs.c:1753      ADJSP +6
.org 0x3595
    JMP 0x33E8 ; ahn8_fs.c:1757      JMP L_192
.org 0x3598
    LDI16 RP0,0x835A ; ahn8_fs.c:1761      LDI16 RP0,g_remaining_548
.org 0x359C
    LDX16 RP0,[RP0] ; ahn8_fs.c:1762      LDX16 RP0,[RP0]
.org 0x359E
    OR R0,R1 ; ahn8_fs.c:1763      OR R0,R1
.org 0x35A0
    LDI16 RP0,0x0000 ; ahn8_fs.c:1764      LDI16 RP0,0
.org 0x35A4
    BNE +2 ; ahn8_fs.c:1765      BNE +2
.org 0x35A6
    INC16 RP0 ; ahn8_fs.c:1766      INC16 RP0
.org 0x35A8
    OR R0,R1 ; ahn8_fs.c:1767      OR R0,R1
.org 0x35AA
    BNE +3 ; ahn8_fs.c:1768      BNE +3
.org 0x35AC
    JMP 0x35D2 ; ahn8_fs.c:1769      JMP L_217
.org 0x35AF
    LDI16 RP0,0x835A ; ahn8_fs.c:1770      LDI16 RP0,g_remaining_548
.org 0x35B3
    LDI16 RP1,0x0002 ; ahn8_fs.c:1771      LDI16 RP1,2
.org 0x35B7
    ADD16 RP0,RP1 ; ahn8_fs.c:1772      ADD16 RP0,RP1
.org 0x35B9
    LDX16 RP0,[RP0] ; ahn8_fs.c:1773      LDX16 RP0,[RP0]
.org 0x35BB
    OR R0,R1 ; ahn8_fs.c:1774      OR R0,R1
.org 0x35BD
    LDI16 RP0,0x0000 ; ahn8_fs.c:1775      LDI16 RP0,0
.org 0x35C1
    BNE +2 ; ahn8_fs.c:1776      BNE +2
.org 0x35C3
    INC16 RP0 ; ahn8_fs.c:1777      INC16 RP0
.org 0x35C5
    OR R0,R1 ; ahn8_fs.c:1778      OR R0,R1
.org 0x35C7
    LDI16 RP0,0x0000 ; ahn8_fs.c:1779      LDI16 RP0,0
.org 0x35CB
    BEQ +2 ; ahn8_fs.c:1780      BEQ +2
.org 0x35CD
    INC16 RP0 ; ahn8_fs.c:1781      INC16 RP0
.org 0x35CF
    JMP 0x35D6 ; ahn8_fs.c:1782      JMP L_218
.org 0x35D2
    LDI16 RP0,0x0000 ; ahn8_fs.c:1784      LDI16 RP0,0
.org 0x35D6
    OR R0,R1 ; ahn8_fs.c:1786      OR R0,R1
.org 0x35D8
    BNE +3 ; ahn8_fs.c:1787      BNE +3
.org 0x35DA
    JMP 0x3614 ; ahn8_fs.c:1788      JMP L_215
.org 0x35DD
    CALL 0x3EB5 ; ahn8_fs.c:1790      CALL fn_next_cluster_52
.org 0x35E0
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1791      STXI16 [RP3+6],RP0
.org 0x35E3
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1793      LDXI16 RP0,[RP3+6]
.org 0x35E6
    LDI16 RP1,0x0100 ; ahn8_fs.c:1794      LDI16 RP1,0x0100
.org 0x35EA
    CMP16 RP0,RP1 ; ahn8_fs.c:1795      CMP16 RP0,RP1
.org 0x35EC
    BNE +3 ; ahn8_fs.c:1796      BNE +3
.org 0x35EE
    JMP 0x3614 ; ahn8_fs.c:1797      JMP L_220
.org 0x35F1
    LDI16 RP0,0x0000 ; ahn8_fs.c:1798      LDI16 RP0,0x0000
.org 0x35F5
    ST16 [0x8360],RP0 ; ahn8_fs.c:1799      ST16 [g_mode_554+0],RP0
.org 0x35F9
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1800      LDXI16 RP0,[RP3+6]
.org 0x35FC
    LDI16 RP1,0x0000 ; ahn8_fs.c:1801      LDI16 RP1,0x0000
.org 0x3600
    CMP16 RP0,RP1 ; ahn8_fs.c:1802      CMP16 RP0,RP1
.org 0x3602
    BEQ +3 ; ahn8_fs.c:1803      BEQ +3
.org 0x3604
    JMP 0x360E ; ahn8_fs.c:1804      JMP L_223
.org 0x3607
    LDI16 RP0,0x0102 ; ahn8_fs.c:1805      LDI16 RP0,0x0102
.org 0x360B
    JMP 0x3611 ; ahn8_fs.c:1806      JMP L_224
.org 0x360E
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1808      LDXI16 RP0,[RP3+6]
.org 0x3611
    JMP 0x361F ; ahn8_fs.c:1810      JMP L_178
.org 0x3614
    LDI16 RP0,0x0000 ; ahn8_fs.c:1816      LDI16 RP0,0x0000
.org 0x3618
    JMP 0x361F ; ahn8_fs.c:1817      JMP L_178
.org 0x361B
    LDI16 RP0,0x0000 ; ahn8_fs.c:1819      LDI16 RP0,0
.org 0x361F
    LDI16 RP1,0x0010 ; ahn8_fs.c:1821      LDI16 RP1,16
.org 0x3623
    ADD16 RP3,RP1 ; ahn8_fs.c:1822      ADD16 RP3,RP1
.org 0x3625
    RET ; ahn8_fs.c:1823      RET
.org 0x3626
    LDI16 RP1,0x0008 ; ahn8_fs.c:1827      LDI16 RP1,8
.org 0x362A
    SUB16 RP3,RP1 ; ahn8_fs.c:1828      SUB16 RP3,RP1
.org 0x362C
    LDI16 RP1,0xA000 ; ahn8_fs.c:1829      LDI16 RP1,0xA000
.org 0x3630
    CMP16 RP3,RP1 ; ahn8_fs.c:1830      CMP16 RP3,RP1
.org 0x3632
    BHS +3 ; ahn8_fs.c:1831      BHS +3
.org 0x3634
    JMP 0x4218 ; ahn8_fs.c:1832      JMP __frame_fault
.org 0x3637
    LDI16 RP0,0x0000 ; ahn8_fs.c:1835      LDI16 RP0,0x0000
.org 0x363B
    ST16 [0x8360],RP0 ; ahn8_fs.c:1836      ST16 [g_mode_554+0],RP0
.org 0x363F
    LDI16 RP0,0x0000 ; ahn8_fs.c:1837      LDI16 RP0,0x0000
.org 0x3643
    LDI R1,0x00 ; ahn8_fs.c:1838      LDI R1,0
.org 0x3646
    ST [0x8369],R0 ; ahn8_fs.c:1839      ST [g_cache_valid_563+0],R0
.org 0x364A
    LDI16 RP0,0x0000 ; ahn8_fs.c:1841      LDI16 RP0,0
.org 0x364E
    LDI16 RP1,0x0008 ; ahn8_fs.c:1843      LDI16 RP1,8
.org 0x3652
    ADD16 RP3,RP1 ; ahn8_fs.c:1844      ADD16 RP3,RP1
.org 0x3654
    RET ; ahn8_fs.c:1845      RET
.org 0x3655
    LDI16 RP1,0x000A ; ahn8_fs.c:1849      LDI16 RP1,10
.org 0x3659
    SUB16 RP3,RP1 ; ahn8_fs.c:1850      SUB16 RP3,RP1
.org 0x365B
    LDI16 RP1,0xA000 ; ahn8_fs.c:1851      LDI16 RP1,0xA000
.org 0x365F
    CMP16 RP3,RP1 ; ahn8_fs.c:1852      CMP16 RP3,RP1
.org 0x3661
    BHS +3 ; ahn8_fs.c:1853      BHS +3
.org 0x3663
    JMP 0x4218 ; ahn8_fs.c:1854      JMP __frame_fault
.org 0x3666
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1855      LDS16 RP0,[SP+2]
.org 0x3669
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1856      STXI16 [RP3+0],RP0
.org 0x366C
    LDI16 RP0,0x8136 ; ahn8_fs.c:1858      LDI16 RP0,g_sector_0
.org 0x3670
    LDXI16 RP1,[RP3+0] ; ahn8_fs.c:1859      LDXI16 RP1,[RP3+0]
.org 0x3673
    ADD16 RP0,RP1 ; ahn8_fs.c:1860      ADD16 RP0,RP1
.org 0x3675
    LDX R0,[RP0] ; ahn8_fs.c:1861      LDX R0,[RP0]
.org 0x3677
    LDI R1,0x00 ; ahn8_fs.c:1862      LDI R1,0
.org 0x367A
    PUSH16 RP0 ; ahn8_fs.c:1863      PUSH16 RP0
.org 0x367C
    LDI16 RP0,0x8136 ; ahn8_fs.c:1864      LDI16 RP0,g_sector_0
.org 0x3680
    PUSH16 RP0 ; ahn8_fs.c:1865      PUSH16 RP0
.org 0x3682
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1866      LDXI16 RP0,[RP3+0]
.org 0x3685
    INC16 RP0 ; ahn8_fs.c:1867      INC16 RP0
.org 0x3687
    MOV16 RP1,RP0 ; ahn8_fs.c:1868      MOV16 RP1,RP0
.org 0x3689
    POP16 RP0 ; ahn8_fs.c:1869      POP16 RP0
.org 0x368B
    ADD16 RP0,RP1 ; ahn8_fs.c:1870      ADD16 RP0,RP1
.org 0x368D
    LDX R0,[RP0] ; ahn8_fs.c:1871      LDX R0,[RP0]
.org 0x368F
    LDI R1,0x00 ; ahn8_fs.c:1872      LDI R1,0
.org 0x3692
    LDI16 RP1,0x0008 ; ahn8_fs.c:1873      LDI16 RP1,0x0008
.org 0x3696
    ANDI R2,0x0F ; ahn8_fs.c:1874      ANDI R2,15
.org 0x3699
    BEQ +8 ; ahn8_fs.c:1875      BEQ L_232
.org 0x369B
    SHL R0 ; ahn8_fs.c:1877      SHL R0
.org 0x369D
    RCL R1 ; ahn8_fs.c:1878      RCL R1
.org 0x369F
    DEC R2 ; ahn8_fs.c:1879      DEC R2
.org 0x36A1
    BNE -8 ; ahn8_fs.c:1880      BNE L_231
.org 0x36A3
    MOV16 RP1,RP0 ; ahn8_fs.c:1882      MOV16 RP1,RP0
.org 0x36A5
    POP16 RP0 ; ahn8_fs.c:1883      POP16 RP0
.org 0x36A7
    OR R0,R2 ; ahn8_fs.c:1884      OR R0,R2
.org 0x36A9
    OR R1,R3 ; ahn8_fs.c:1885      OR R1,R3
.org 0x36AB
    JMP 0x36B2 ; ahn8_fs.c:1886      JMP L_228
.org 0x36AE
    LDI16 RP0,0x0000 ; ahn8_fs.c:1888      LDI16 RP0,0
.org 0x36B2
    LDI16 RP1,0x000A ; ahn8_fs.c:1890      LDI16 RP1,10
.org 0x36B6
    ADD16 RP3,RP1 ; ahn8_fs.c:1891      ADD16 RP3,RP1
.org 0x36B8
    RET ; ahn8_fs.c:1892      RET
.org 0x36B9
    LDI16 RP1,0x000A ; ahn8_fs.c:1896      LDI16 RP1,10
.org 0x36BD
    SUB16 RP3,RP1 ; ahn8_fs.c:1897      SUB16 RP3,RP1
.org 0x36BF
    LDI16 RP1,0xA000 ; ahn8_fs.c:1898      LDI16 RP1,0xA000
.org 0x36C3
    CMP16 RP3,RP1 ; ahn8_fs.c:1899      CMP16 RP3,RP1
.org 0x36C5
    BHS +3 ; ahn8_fs.c:1900      BHS +3
.org 0x36C7
    JMP 0x4218 ; ahn8_fs.c:1901      JMP __frame_fault
.org 0x36CA
    LDS16 RP0,[SP+4] ; ahn8_fs.c:1902      LDS16 RP0,[SP+4]
.org 0x36CD
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1903      STXI16 [RP3+0],RP0
.org 0x36D0
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1904      LDS16 RP0,[SP+2]
.org 0x36D3
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1905      STXI16 [RP3+2],RP0
.org 0x36D6
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1907      LDXI16 RP0,[RP3+0]
.org 0x36D9
    PUSH16 RP0 ; ahn8_fs.c:1908      PUSH16 RP0
.org 0x36DB
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1909      LDXI16 RP0,[RP3+2]
.org 0x36DE
    PUSH16 RP0 ; ahn8_fs.c:1910      PUSH16 RP0
.org 0x36E0
    CALL 0x3655 ; ahn8_fs.c:1911      CALL fn_word_at_38
.org 0x36E3
    ADJSP +2 ; ahn8_fs.c:1912      ADJSP +2
.org 0x36E5
    POP16 RP1 ; ahn8_fs.c:1913      POP16 RP1
.org 0x36E7
    STX16 [RP1],RP0 ; ahn8_fs.c:1914      STX16 [RP1],RP0
.org 0x36E9
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1915      LDXI16 RP0,[RP3+0]
.org 0x36EC
    LDI16 RP1,0x0002 ; ahn8_fs.c:1916      LDI16 RP1,2
.org 0x36F0
    ADD16 RP0,RP1 ; ahn8_fs.c:1917      ADD16 RP0,RP1
.org 0x36F2
    PUSH16 RP0 ; ahn8_fs.c:1918      PUSH16 RP0
.org 0x36F4
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1919      LDXI16 RP0,[RP3+2]
.org 0x36F7
    INC16 RP0 ; ahn8_fs.c:1920      INC16 RP0
.org 0x36F9
    INC16 RP0 ; ahn8_fs.c:1921      INC16 RP0
.org 0x36FB
    PUSH16 RP0 ; ahn8_fs.c:1922      PUSH16 RP0
.org 0x36FD
    CALL 0x3655 ; ahn8_fs.c:1923      CALL fn_word_at_38
.org 0x3700
    ADJSP +2 ; ahn8_fs.c:1924      ADJSP +2
.org 0x3702
    POP16 RP1 ; ahn8_fs.c:1925      POP16 RP1
.org 0x3704
    STX16 [RP1],RP0 ; ahn8_fs.c:1926      STX16 [RP1],RP0
.org 0x3706
    LDI16 RP0,0x0000 ; ahn8_fs.c:1928      LDI16 RP0,0
.org 0x370A
    LDI16 RP1,0x000A ; ahn8_fs.c:1930      LDI16 RP1,10
.org 0x370E
    ADD16 RP3,RP1 ; ahn8_fs.c:1931      ADD16 RP3,RP1
.org 0x3710
    RET ; ahn8_fs.c:1932      RET
.org 0x3711
    LDI16 RP1,0x0008 ; ahn8_fs.c:1936      LDI16 RP1,8
.org 0x3715
    SUB16 RP3,RP1 ; ahn8_fs.c:1937      SUB16 RP3,RP1
.org 0x3717
    LDI16 RP1,0xA000 ; ahn8_fs.c:1938      LDI16 RP1,0xA000
.org 0x371B
    CMP16 RP3,RP1 ; ahn8_fs.c:1939      CMP16 RP3,RP1
.org 0x371D
    BHS +3 ; ahn8_fs.c:1940      BHS +3
.org 0x371F
    JMP 0x4218 ; ahn8_fs.c:1941      JMP __frame_fault
.org 0x3722
    LDS16 RP0,[SP+6] ; ahn8_fs.c:1942      LDS16 RP0,[SP+6]
.org 0x3725
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1943      STXI16 [RP3+0],RP0
.org 0x3728
    LDS16 RP0,[SP+4] ; ahn8_fs.c:1944      LDS16 RP0,[SP+4]
.org 0x372B
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1945      STXI16 [RP3+2],RP0
.org 0x372E
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1946      LDS16 RP0,[SP+2]
.org 0x3731
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:1947      STXI16 [RP3+4],RP0
.org 0x3734
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1949      LDXI16 RP0,[RP3+0]
.org 0x3737
    PUSH16 RP0 ; ahn8_fs.c:1950      PUSH16 RP0
.org 0x3739
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1951      LDXI16 RP0,[RP3+2]
.org 0x373C
    POP16 RP1 ; ahn8_fs.c:1952      POP16 RP1
.org 0x373E
    STX16 [RP1],RP0 ; ahn8_fs.c:1953      STX16 [RP1],RP0
.org 0x3740
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1954      LDXI16 RP0,[RP3+0]
.org 0x3743
    LDI16 RP1,0x0002 ; ahn8_fs.c:1955      LDI16 RP1,2
.org 0x3747
    ADD16 RP0,RP1 ; ahn8_fs.c:1956      ADD16 RP0,RP1
.org 0x3749
    PUSH16 RP0 ; ahn8_fs.c:1957      PUSH16 RP0
.org 0x374B
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1958      LDXI16 RP0,[RP3+4]
.org 0x374E
    POP16 RP1 ; ahn8_fs.c:1959      POP16 RP1
.org 0x3750
    STX16 [RP1],RP0 ; ahn8_fs.c:1960      STX16 [RP1],RP0
.org 0x3752
    LDI16 RP0,0x0000 ; ahn8_fs.c:1962      LDI16 RP0,0
.org 0x3756
    LDI16 RP1,0x0008 ; ahn8_fs.c:1964      LDI16 RP1,8
.org 0x375A
    ADD16 RP3,RP1 ; ahn8_fs.c:1965      ADD16 RP3,RP1
.org 0x375C
    RET ; ahn8_fs.c:1966      RET
.org 0x375D
    LDI16 RP1,0x0008 ; ahn8_fs.c:1970      LDI16 RP1,8
.org 0x3761
    SUB16 RP3,RP1 ; ahn8_fs.c:1971      SUB16 RP3,RP1
.org 0x3763
    LDI16 RP1,0xA000 ; ahn8_fs.c:1972      LDI16 RP1,0xA000
.org 0x3767
    CMP16 RP3,RP1 ; ahn8_fs.c:1973      CMP16 RP3,RP1
.org 0x3769
    BHS +3 ; ahn8_fs.c:1974      BHS +3
.org 0x376B
    JMP 0x4218 ; ahn8_fs.c:1975      JMP __frame_fault
.org 0x376E
    LDS16 RP0,[SP+4] ; ahn8_fs.c:1976      LDS16 RP0,[SP+4]
.org 0x3771
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1977      STXI16 [RP3+0],RP0
.org 0x3774
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1978      LDS16 RP0,[SP+2]
.org 0x3777
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1979      STXI16 [RP3+2],RP0
.org 0x377A
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1981      LDXI16 RP0,[RP3+0]
.org 0x377D
    PUSH16 RP0 ; ahn8_fs.c:1982      PUSH16 RP0
.org 0x377F
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1983      LDXI16 RP0,[RP3+2]
.org 0x3782
    LDX16 RP0,[RP0] ; ahn8_fs.c:1984      LDX16 RP0,[RP0]
.org 0x3784
    POP16 RP1 ; ahn8_fs.c:1985      POP16 RP1
.org 0x3786
    STX16 [RP1],RP0 ; ahn8_fs.c:1986      STX16 [RP1],RP0
.org 0x3788
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1987      LDXI16 RP0,[RP3+0]
.org 0x378B
    LDI16 RP1,0x0002 ; ahn8_fs.c:1988      LDI16 RP1,2
.org 0x378F
    ADD16 RP0,RP1 ; ahn8_fs.c:1989      ADD16 RP0,RP1
.org 0x3791
    PUSH16 RP0 ; ahn8_fs.c:1990      PUSH16 RP0
.org 0x3793
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1991      LDXI16 RP0,[RP3+2]
.org 0x3796
    LDI16 RP1,0x0002 ; ahn8_fs.c:1992      LDI16 RP1,2
.org 0x379A
    ADD16 RP0,RP1 ; ahn8_fs.c:1993      ADD16 RP0,RP1
.org 0x379C
    LDX16 RP0,[RP0] ; ahn8_fs.c:1994      LDX16 RP0,[RP0]
.org 0x379E
    POP16 RP1 ; ahn8_fs.c:1995      POP16 RP1
.org 0x37A0
    STX16 [RP1],RP0 ; ahn8_fs.c:1996      STX16 [RP1],RP0
.org 0x37A2
    LDI16 RP0,0x0000 ; ahn8_fs.c:1998      LDI16 RP0,0
.org 0x37A6
    LDI16 RP1,0x0008 ; ahn8_fs.c:2000      LDI16 RP1,8
.org 0x37AA
    ADD16 RP3,RP1 ; ahn8_fs.c:2001      ADD16 RP3,RP1
.org 0x37AC
    RET ; ahn8_fs.c:2002      RET
.org 0x37AD
    LDI16 RP1,0x0008 ; ahn8_fs.c:2006      LDI16 RP1,8
.org 0x37B1
    SUB16 RP3,RP1 ; ahn8_fs.c:2007      SUB16 RP3,RP1
.org 0x37B3
    LDI16 RP1,0xA000 ; ahn8_fs.c:2008      LDI16 RP1,0xA000
.org 0x37B7
    CMP16 RP3,RP1 ; ahn8_fs.c:2009      CMP16 RP3,RP1
.org 0x37B9
    BHS +3 ; ahn8_fs.c:2010      BHS +3
.org 0x37BB
    JMP 0x4218 ; ahn8_fs.c:2011      JMP __frame_fault
.org 0x37BE
    LDS16 RP0,[SP+4] ; ahn8_fs.c:2012      LDS16 RP0,[SP+4]
.org 0x37C1
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2013      STXI16 [RP3+0],RP0
.org 0x37C4
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2014      LDS16 RP0,[SP+2]
.org 0x37C7
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:2015      STXI16 [RP3+2],RP0
.org 0x37CA
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2017      LDXI16 RP0,[RP3+0]
.org 0x37CD
    LDX16 RP0,[RP0] ; ahn8_fs.c:2018      LDX16 RP0,[RP0]
.org 0x37CF
    PUSH16 RP0 ; ahn8_fs.c:2019      PUSH16 RP0
.org 0x37D1
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2020      LDXI16 RP0,[RP3+2]
.org 0x37D4
    LDX16 RP0,[RP0] ; ahn8_fs.c:2021      LDX16 RP0,[RP0]
.org 0x37D6
    MOV16 RP1,RP0 ; ahn8_fs.c:2022      MOV16 RP1,RP0
.org 0x37D8
    POP16 RP0 ; ahn8_fs.c:2023      POP16 RP0
.org 0x37DA
    CMP16 RP0,RP1 ; ahn8_fs.c:2024      CMP16 RP0,RP1
.org 0x37DC
    BEQ +3 ; ahn8_fs.c:2025      BEQ +3
.org 0x37DE
    JMP 0x3816 ; ahn8_fs.c:2026      JMP L_245
.org 0x37E1
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2027      LDXI16 RP0,[RP3+0]
.org 0x37E4
    LDI16 RP1,0x0002 ; ahn8_fs.c:2028      LDI16 RP1,2
.org 0x37E8
    ADD16 RP0,RP1 ; ahn8_fs.c:2029      ADD16 RP0,RP1
.org 0x37EA
    LDX16 RP0,[RP0] ; ahn8_fs.c:2030      LDX16 RP0,[RP0]
.org 0x37EC
    PUSH16 RP0 ; ahn8_fs.c:2031      PUSH16 RP0
.org 0x37EE
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2032      LDXI16 RP0,[RP3+2]
.org 0x37F1
    LDI16 RP1,0x0002 ; ahn8_fs.c:2033      LDI16 RP1,2
.org 0x37F5
    ADD16 RP0,RP1 ; ahn8_fs.c:2034      ADD16 RP0,RP1
.org 0x37F7
    LDX16 RP0,[RP0] ; ahn8_fs.c:2035      LDX16 RP0,[RP0]
.org 0x37F9
    MOV16 RP1,RP0 ; ahn8_fs.c:2036      MOV16 RP1,RP0
.org 0x37FB
    POP16 RP0 ; ahn8_fs.c:2037      POP16 RP0
.org 0x37FD
    CMP16 RP0,RP1 ; ahn8_fs.c:2038      CMP16 RP0,RP1
.org 0x37FF
    LDI16 RP0,0x0001 ; ahn8_fs.c:2039      LDI16 RP0,1
.org 0x3803
    BEQ +4 ; ahn8_fs.c:2040      BEQ +4
.org 0x3805
    LDI16 RP0,0x0000 ; ahn8_fs.c:2041      LDI16 RP0,0
.org 0x3809
    OR R0,R1 ; ahn8_fs.c:2042      OR R0,R1
.org 0x380B
    LDI16 RP0,0x0000 ; ahn8_fs.c:2043      LDI16 RP0,0
.org 0x380F
    BEQ +2 ; ahn8_fs.c:2044      BEQ +2
.org 0x3811
    INC16 RP0 ; ahn8_fs.c:2045      INC16 RP0
.org 0x3813
    JMP 0x381A ; ahn8_fs.c:2046      JMP L_246
.org 0x3816
    LDI16 RP0,0x0000 ; ahn8_fs.c:2048      LDI16 RP0,0
.org 0x381A
    JMP 0x3821 ; ahn8_fs.c:2050      JMP L_242
.org 0x381D
    LDI16 RP0,0x0000 ; ahn8_fs.c:2052      LDI16 RP0,0
.org 0x3821
    LDI16 RP1,0x0008 ; ahn8_fs.c:2054      LDI16 RP1,8
.org 0x3825
    ADD16 RP3,RP1 ; ahn8_fs.c:2055      ADD16 RP3,RP1
.org 0x3827
    RET ; ahn8_fs.c:2056      RET
.org 0x3828
    LDI16 RP1,0x0008 ; ahn8_fs.c:2060      LDI16 RP1,8
.org 0x382C
    SUB16 RP3,RP1 ; ahn8_fs.c:2061      SUB16 RP3,RP1
.org 0x382E
    LDI16 RP1,0xA000 ; ahn8_fs.c:2062      LDI16 RP1,0xA000
.org 0x3832
    CMP16 RP3,RP1 ; ahn8_fs.c:2063      CMP16 RP3,RP1
.org 0x3834
    BHS +3 ; ahn8_fs.c:2064      BHS +3
.org 0x3836
    JMP 0x4218 ; ahn8_fs.c:2065      JMP __frame_fault
.org 0x3839
    LDS16 RP0,[SP+4] ; ahn8_fs.c:2066      LDS16 RP0,[SP+4]
.org 0x383C
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2067      STXI16 [RP3+0],RP0
.org 0x383F
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2068      LDS16 RP0,[SP+2]
.org 0x3842
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:2069      STXI16 [RP3+2],RP0
.org 0x3845
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2072      LDXI16 RP0,[RP3+0]
.org 0x3848
    LDI16 RP1,0x0002 ; ahn8_fs.c:2073      LDI16 RP1,2
.org 0x384C
    ADD16 RP0,RP1 ; ahn8_fs.c:2074      ADD16 RP0,RP1
.org 0x384E
    LDX16 RP0,[RP0] ; ahn8_fs.c:2075      LDX16 RP0,[RP0]
.org 0x3850
    PUSH16 RP0 ; ahn8_fs.c:2076      PUSH16 RP0
.org 0x3852
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2077      LDXI16 RP0,[RP3+2]
.org 0x3855
    LDI16 RP1,0x0002 ; ahn8_fs.c:2078      LDI16 RP1,2
.org 0x3859
    ADD16 RP0,RP1 ; ahn8_fs.c:2079      ADD16 RP0,RP1
.org 0x385B
    LDX16 RP0,[RP0] ; ahn8_fs.c:2080      LDX16 RP0,[RP0]
.org 0x385D
    MOV16 RP1,RP0 ; ahn8_fs.c:2081      MOV16 RP1,RP0
.org 0x385F
    POP16 RP0 ; ahn8_fs.c:2082      POP16 RP0
.org 0x3861
    CMP16 RP0,RP1 ; ahn8_fs.c:2083      CMP16 RP0,RP1
.org 0x3863
    BNE +3 ; ahn8_fs.c:2084      BNE +3
.org 0x3865
    JMP 0x3893 ; ahn8_fs.c:2085      JMP L_250
.org 0x3868
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2086      LDXI16 RP0,[RP3+0]
.org 0x386B
    LDI16 RP1,0x0002 ; ahn8_fs.c:2087      LDI16 RP1,2
.org 0x386F
    ADD16 RP0,RP1 ; ahn8_fs.c:2088      ADD16 RP0,RP1
.org 0x3871
    LDX16 RP0,[RP0] ; ahn8_fs.c:2089      LDX16 RP0,[RP0]
.org 0x3873
    PUSH16 RP0 ; ahn8_fs.c:2090      PUSH16 RP0
.org 0x3875
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2091      LDXI16 RP0,[RP3+2]
.org 0x3878
    LDI16 RP1,0x0002 ; ahn8_fs.c:2092      LDI16 RP1,2
.org 0x387C
    ADD16 RP0,RP1 ; ahn8_fs.c:2093      ADD16 RP0,RP1
.org 0x387E
    LDX16 RP0,[RP0] ; ahn8_fs.c:2094      LDX16 RP0,[RP0]
.org 0x3880
    MOV16 RP1,RP0 ; ahn8_fs.c:2095      MOV16 RP1,RP0
.org 0x3882
    POP16 RP0 ; ahn8_fs.c:2096      POP16 RP0
.org 0x3884
    CMP16 RP0,RP1 ; ahn8_fs.c:2097      CMP16 RP0,RP1
.org 0x3886
    LDI16 RP0,0x0001 ; ahn8_fs.c:2098      LDI16 RP0,1
.org 0x388A
    BLO +4 ; ahn8_fs.c:2099      BLO +4
.org 0x388C
    LDI16 RP0,0x0000 ; ahn8_fs.c:2100      LDI16 RP0,0
.org 0x3890
    JMP 0x38B6 ; ahn8_fs.c:2101      JMP L_247
.org 0x3893
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2104      LDXI16 RP0,[RP3+0]
.org 0x3896
    LDX16 RP0,[RP0] ; ahn8_fs.c:2105      LDX16 RP0,[RP0]
.org 0x3898
    PUSH16 RP0 ; ahn8_fs.c:2106      PUSH16 RP0
.org 0x389A
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2107      LDXI16 RP0,[RP3+2]
.org 0x389D
    LDX16 RP0,[RP0] ; ahn8_fs.c:2108      LDX16 RP0,[RP0]
.org 0x389F
    MOV16 RP1,RP0 ; ahn8_fs.c:2109      MOV16 RP1,RP0
.org 0x38A1
    POP16 RP0 ; ahn8_fs.c:2110      POP16 RP0
.org 0x38A3
    CMP16 RP0,RP1 ; ahn8_fs.c:2111      CMP16 RP0,RP1
.org 0x38A5
    LDI16 RP0,0x0001 ; ahn8_fs.c:2112      LDI16 RP0,1
.org 0x38A9
    BLO +4 ; ahn8_fs.c:2113      BLO +4
.org 0x38AB
    LDI16 RP0,0x0000 ; ahn8_fs.c:2114      LDI16 RP0,0
.org 0x38AF
    JMP 0x38B6 ; ahn8_fs.c:2115      JMP L_247
.org 0x38B2
    LDI16 RP0,0x0000 ; ahn8_fs.c:2117      LDI16 RP0,0
.org 0x38B6
    LDI16 RP1,0x0008 ; ahn8_fs.c:2119      LDI16 RP1,8
.org 0x38BA
    ADD16 RP3,RP1 ; ahn8_fs.c:2120      ADD16 RP3,RP1
.org 0x38BC
    RET ; ahn8_fs.c:2121      RET
.org 0x38BD
    LDI16 RP1,0x000E ; ahn8_fs.c:2125      LDI16 RP1,14
.org 0x38C1
    SUB16 RP3,RP1 ; ahn8_fs.c:2126      SUB16 RP3,RP1
.org 0x38C3
    LDI16 RP1,0xA000 ; ahn8_fs.c:2127      LDI16 RP1,0xA000
.org 0x38C7
    CMP16 RP3,RP1 ; ahn8_fs.c:2128      CMP16 RP3,RP1
.org 0x38C9
    BHS +3 ; ahn8_fs.c:2129      BHS +3
.org 0x38CB
    JMP 0x4218 ; ahn8_fs.c:2130      JMP __frame_fault
.org 0x38CE
    LDS16 RP0,[SP+6] ; ahn8_fs.c:2131      LDS16 RP0,[SP+6]
.org 0x38D1
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2132      STXI16 [RP3+0],RP0
.org 0x38D4
    LDS16 RP0,[SP+4] ; ahn8_fs.c:2133      LDS16 RP0,[SP+4]
.org 0x38D7
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:2134      STXI16 [RP3+2],RP0
.org 0x38DA
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2135      LDS16 RP0,[SP+2]
.org 0x38DD
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:2136      STXI16 [RP3+4],RP0
.org 0x38E0
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2143      LDXI16 RP0,[RP3+2]
.org 0x38E3
    LDX16 RP0,[RP0] ; ahn8_fs.c:2144      LDX16 RP0,[RP0]
.org 0x38E5
    PUSH16 RP0 ; ahn8_fs.c:2145      PUSH16 RP0
.org 0x38E7
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2146      LDXI16 RP0,[RP3+4]
.org 0x38EA
    LDX16 RP0,[RP0] ; ahn8_fs.c:2147      LDX16 RP0,[RP0]
.org 0x38EC
    MOV16 RP1,RP0 ; ahn8_fs.c:2148      MOV16 RP1,RP0
.org 0x38EE
    POP16 RP0 ; ahn8_fs.c:2149      POP16 RP0
.org 0x38F0
    ADD16 RP0,RP1 ; ahn8_fs.c:2150      ADD16 RP0,RP1
.org 0x38F2
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:2151      STXI16 [RP3+6],RP0
.org 0x38F5
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:2152      LDXI16 RP0,[RP3+6]
.org 0x38F8
    PUSH16 RP0 ; ahn8_fs.c:2153      PUSH16 RP0
.org 0x38FA
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2154      LDXI16 RP0,[RP3+2]
.org 0x38FD
    LDX16 RP0,[RP0] ; ahn8_fs.c:2155      LDX16 RP0,[RP0]
.org 0x38FF
    MOV16 RP1,RP0 ; ahn8_fs.c:2156      MOV16 RP1,RP0
.org 0x3901
    POP16 RP0 ; ahn8_fs.c:2157      POP16 RP0
.org 0x3903
    CMP16 RP0,RP1 ; ahn8_fs.c:2158      CMP16 RP0,RP1
.org 0x3905
    LDI16 RP0,0x0001 ; ahn8_fs.c:2159      LDI16 RP0,1
.org 0x3909
    BLO +4 ; ahn8_fs.c:2160      BLO +4
.org 0x390B
    LDI16 RP0,0x0000 ; ahn8_fs.c:2161      LDI16 RP0,0
.org 0x390F
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:2162      STXI16 [RP3+10],RP0
.org 0x3912
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2163      LDXI16 RP0,[RP3+2]
.org 0x3915
    LDI16 RP1,0x0002 ; ahn8_fs.c:2164      LDI16 RP1,2
.org 0x3919
    ADD16 RP0,RP1 ; ahn8_fs.c:2165      ADD16 RP0,RP1
.org 0x391B
    LDX16 RP0,[RP0] ; ahn8_fs.c:2166      LDX16 RP0,[RP0]
.org 0x391D
    PUSH16 RP0 ; ahn8_fs.c:2167      PUSH16 RP0
.org 0x391F
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2168      LDXI16 RP0,[RP3+4]
.org 0x3922
    LDI16 RP1,0x0002 ; ahn8_fs.c:2169      LDI16 RP1,2
.org 0x3926
    ADD16 RP0,RP1 ; ahn8_fs.c:2170      ADD16 RP0,RP1
.org 0x3928
    LDX16 RP0,[RP0] ; ahn8_fs.c:2171      LDX16 RP0,[RP0]
.org 0x392A
    MOV16 RP1,RP0 ; ahn8_fs.c:2172      MOV16 RP1,RP0
.org 0x392C
    POP16 RP0 ; ahn8_fs.c:2173      POP16 RP0
.org 0x392E
    ADD16 RP0,RP1 ; ahn8_fs.c:2174      ADD16 RP0,RP1
.org 0x3930
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:2175      STXI16 [RP3+8],RP0
.org 0x3933
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:2176      LDXI16 RP0,[RP3+8]
.org 0x3936
    PUSH16 RP0 ; ahn8_fs.c:2177      PUSH16 RP0
.org 0x3938
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2178      LDXI16 RP0,[RP3+2]
.org 0x393B
    LDI16 RP1,0x0002 ; ahn8_fs.c:2179      LDI16 RP1,2
.org 0x393F
    ADD16 RP0,RP1 ; ahn8_fs.c:2180      ADD16 RP0,RP1
.org 0x3941
    LDX16 RP0,[RP0] ; ahn8_fs.c:2181      LDX16 RP0,[RP0]
.org 0x3943
    MOV16 RP1,RP0 ; ahn8_fs.c:2182      MOV16 RP1,RP0
.org 0x3945
    POP16 RP0 ; ahn8_fs.c:2183      POP16 RP0
.org 0x3947
    CMP16 RP0,RP1 ; ahn8_fs.c:2184      CMP16 RP0,RP1
.org 0x3949
    LDI16 RP0,0x0001 ; ahn8_fs.c:2185      LDI16 RP0,1
.org 0x394D
    BLO +4 ; ahn8_fs.c:2186      BLO +4
.org 0x394F
    LDI16 RP0,0x0000 ; ahn8_fs.c:2187      LDI16 RP0,0
.org 0x3953
    STXI16 [RP3+12],RP0 ; ahn8_fs.c:2188      STXI16 [RP3+12],RP0
.org 0x3956
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2190      LDXI16 RP0,[RP3+10]
.org 0x3959
    OR R0,R1 ; ahn8_fs.c:2191      OR R0,R1
.org 0x395B
    BNE +3 ; ahn8_fs.c:2192      BNE +3
.org 0x395D
    JMP 0x3980 ; ahn8_fs.c:2193      JMP L_261
.org 0x3960
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:2194      LDXI16 RP0,[RP3+8]
.org 0x3963
    LDI16 RP1,0xFFFF ; ahn8_fs.c:2195      LDI16 RP1,0xFFFF
.org 0x3967
    CMP16 RP0,RP1 ; ahn8_fs.c:2196      CMP16 RP0,RP1
.org 0x3969
    LDI16 RP0,0x0001 ; ahn8_fs.c:2197      LDI16 RP0,1
.org 0x396D
    BEQ +4 ; ahn8_fs.c:2198      BEQ +4
.org 0x396F
    LDI16 RP0,0x0000 ; ahn8_fs.c:2199      LDI16 RP0,0
.org 0x3973
    OR R0,R1 ; ahn8_fs.c:2200      OR R0,R1
.org 0x3975
    LDI16 RP0,0x0000 ; ahn8_fs.c:2201      LDI16 RP0,0
.org 0x3979
    BEQ +2 ; ahn8_fs.c:2202      BEQ +2
.org 0x397B
    INC16 RP0 ; ahn8_fs.c:2203      INC16 RP0
.org 0x397D
    JMP 0x3984 ; ahn8_fs.c:2204      JMP L_262
.org 0x3980
    LDI16 RP0,0x0000 ; ahn8_fs.c:2206      LDI16 RP0,0
.org 0x3984
    OR R0,R1 ; ahn8_fs.c:2208      OR R0,R1
.org 0x3986
    BNE +3 ; ahn8_fs.c:2209      BNE +3
.org 0x3988
    JMP 0x3992 ; ahn8_fs.c:2210      JMP L_259
.org 0x398B
    LDI16 RP0,0x0001 ; ahn8_fs.c:2211      LDI16 RP0,0x0001
.org 0x398F
    STXI16 [RP3+12],RP0 ; ahn8_fs.c:2212      STXI16 [RP3+12],RP0
.org 0x3992
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2215      LDXI16 RP0,[RP3+0]
.org 0x3995
    PUSH16 RP0 ; ahn8_fs.c:2216      PUSH16 RP0
.org 0x3997
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:2217      LDXI16 RP0,[RP3+6]
.org 0x399A
    POP16 RP1 ; ahn8_fs.c:2218      POP16 RP1
.org 0x399C
    STX16 [RP1],RP0 ; ahn8_fs.c:2219      STX16 [RP1],RP0
.org 0x399E
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2220      LDXI16 RP0,[RP3+0]
.org 0x39A1
    LDI16 RP1,0x0002 ; ahn8_fs.c:2221      LDI16 RP1,2
.org 0x39A5
    ADD16 RP0,RP1 ; ahn8_fs.c:2222      ADD16 RP0,RP1
.org 0x39A7
    PUSH16 RP0 ; ahn8_fs.c:2223      PUSH16 RP0
.org 0x39A9
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:2224      LDXI16 RP0,[RP3+8]
.org 0x39AC
    LDXI16 RP1,[RP3+10] ; ahn8_fs.c:2225      LDXI16 RP1,[RP3+10]
.org 0x39AF
    ADD16 RP0,RP1 ; ahn8_fs.c:2226      ADD16 RP0,RP1
.org 0x39B1
    POP16 RP1 ; ahn8_fs.c:2227      POP16 RP1
.org 0x39B3
    STX16 [RP1],RP0 ; ahn8_fs.c:2228      STX16 [RP1],RP0
.org 0x39B5
    LDXI16 RP0,[RP3+12] ; ahn8_fs.c:2229      LDXI16 RP0,[RP3+12]
.org 0x39B8
    JMP 0x39BF ; ahn8_fs.c:2230      JMP L_252
.org 0x39BB
    LDI16 RP0,0x0000 ; ahn8_fs.c:2232      LDI16 RP0,0
.org 0x39BF
    LDI16 RP1,0x000E ; ahn8_fs.c:2234      LDI16 RP1,14
.org 0x39C3
    ADD16 RP3,RP1 ; ahn8_fs.c:2235      ADD16 RP3,RP1
.org 0x39C5
    RET ; ahn8_fs.c:2236      RET
.org 0x39C6
    LDI16 RP1,0x0008 ; ahn8_fs.c:2240      LDI16 RP1,8
.org 0x39CA
    SUB16 RP3,RP1 ; ahn8_fs.c:2241      SUB16 RP3,RP1
.org 0x39CC
    LDI16 RP1,0xA000 ; ahn8_fs.c:2242      LDI16 RP1,0xA000
.org 0x39D0
    CMP16 RP3,RP1 ; ahn8_fs.c:2243      CMP16 RP3,RP1
.org 0x39D2
    BHS +3 ; ahn8_fs.c:2244      BHS +3
.org 0x39D4
    JMP 0x4218 ; ahn8_fs.c:2245      JMP __frame_fault
.org 0x39D7
    LDS16 RP0,[SP+4] ; ahn8_fs.c:2246      LDS16 RP0,[SP+4]
.org 0x39DA
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2247      STXI16 [RP3+0],RP0
.org 0x39DD
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2248      LDS16 RP0,[SP+2]
.org 0x39E0
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:2249      STXI16 [RP3+2],RP0
.org 0x39E3
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2252      LDXI16 RP0,[RP3+0]
.org 0x39E6
    LDX16 RP0,[RP0] ; ahn8_fs.c:2253      LDX16 RP0,[RP0]
.org 0x39E8
    LDXI16 RP1,[RP3+2] ; ahn8_fs.c:2254      LDXI16 RP1,[RP3+2]
.org 0x39EB
    ADD16 RP0,RP1 ; ahn8_fs.c:2255      ADD16 RP0,RP1
.org 0x39ED
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:2256      STXI16 [RP3+4],RP0
.org 0x39F0
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2259      LDXI16 RP0,[RP3+4]
.org 0x39F3
    PUSH16 RP0 ; ahn8_fs.c:2260      PUSH16 RP0
.org 0x39F5
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2261      LDXI16 RP0,[RP3+0]
.org 0x39F8
    LDX16 RP0,[RP0] ; ahn8_fs.c:2262      LDX16 RP0,[RP0]
.org 0x39FA
    MOV16 RP1,RP0 ; ahn8_fs.c:2263      MOV16 RP1,RP0
.org 0x39FC
    POP16 RP0 ; ahn8_fs.c:2264      POP16 RP0
.org 0x39FE
    CMP16 RP0,RP1 ; ahn8_fs.c:2265      CMP16 RP0,RP1
.org 0x3A00
    BLO +3 ; ahn8_fs.c:2266      BLO +3
.org 0x3A02
    JMP 0x3A3E ; ahn8_fs.c:2267      JMP L_267
.org 0x3A05
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2268      LDXI16 RP0,[RP3+0]
.org 0x3A08
    LDI16 RP1,0x0002 ; ahn8_fs.c:2269      LDI16 RP1,2
.org 0x3A0C
    ADD16 RP0,RP1 ; ahn8_fs.c:2270      ADD16 RP0,RP1
.org 0x3A0E
    LDX16 RP0,[RP0] ; ahn8_fs.c:2271      LDX16 RP0,[RP0]
.org 0x3A10
    LDI16 RP1,0xFFFF ; ahn8_fs.c:2272      LDI16 RP1,0xFFFF
.org 0x3A14
    CMP16 RP0,RP1 ; ahn8_fs.c:2273      CMP16 RP0,RP1
.org 0x3A16
    BEQ +3 ; ahn8_fs.c:2274      BEQ +3
.org 0x3A18
    JMP 0x3A22 ; ahn8_fs.c:2275      JMP L_270
.org 0x3A1B
    LDI16 RP0,0x0001 ; ahn8_fs.c:2276      LDI16 RP0,0x0001
.org 0x3A1F
    JMP 0x3A55 ; ahn8_fs.c:2277      JMP L_263
.org 0x3A22
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2279      LDXI16 RP0,[RP3+0]
.org 0x3A25
    LDI16 RP1,0x0002 ; ahn8_fs.c:2280      LDI16 RP1,2
.org 0x3A29
    ADD16 RP0,RP1 ; ahn8_fs.c:2281      ADD16 RP0,RP1
.org 0x3A2B
    PUSH16 RP0 ; ahn8_fs.c:2282      PUSH16 RP0
.org 0x3A2D
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2283      LDXI16 RP0,[RP3+0]
.org 0x3A30
    LDI16 RP1,0x0002 ; ahn8_fs.c:2284      LDI16 RP1,2
.org 0x3A34
    ADD16 RP0,RP1 ; ahn8_fs.c:2285      ADD16 RP0,RP1
.org 0x3A36
    LDX16 RP0,[RP0] ; ahn8_fs.c:2286      LDX16 RP0,[RP0]
.org 0x3A38
    INC16 RP0 ; ahn8_fs.c:2287      INC16 RP0
.org 0x3A3A
    POP16 RP1 ; ahn8_fs.c:2288      POP16 RP1
.org 0x3A3C
    STX16 [RP1],RP0 ; ahn8_fs.c:2289      STX16 [RP1],RP0
.org 0x3A3E
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2293      LDXI16 RP0,[RP3+0]
.org 0x3A41
    PUSH16 RP0 ; ahn8_fs.c:2294      PUSH16 RP0
.org 0x3A43
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2295      LDXI16 RP0,[RP3+4]
.org 0x3A46
    POP16 RP1 ; ahn8_fs.c:2296      POP16 RP1
.org 0x3A48
    STX16 [RP1],RP0 ; ahn8_fs.c:2297      STX16 [RP1],RP0
.org 0x3A4A
    LDI16 RP0,0x0000 ; ahn8_fs.c:2298      LDI16 RP0,0x0000
.org 0x3A4E
    JMP 0x3A55 ; ahn8_fs.c:2299      JMP L_263
.org 0x3A51
    LDI16 RP0,0x0000 ; ahn8_fs.c:2301      LDI16 RP0,0
.org 0x3A55
    LDI16 RP1,0x0008 ; ahn8_fs.c:2303      LDI16 RP1,8
.org 0x3A59
    ADD16 RP3,RP1 ; ahn8_fs.c:2304      ADD16 RP3,RP1
.org 0x3A5B
    RET ; ahn8_fs.c:2305      RET
.org 0x3A5C
    LDI16 RP1,0x000C ; ahn8_fs.c:2309      LDI16 RP1,12
.org 0x3A60
    SUB16 RP3,RP1 ; ahn8_fs.c:2310      SUB16 RP3,RP1
.org 0x3A62
    LDI16 RP1,0xA000 ; ahn8_fs.c:2311      LDI16 RP1,0xA000
.org 0x3A66
    CMP16 RP3,RP1 ; ahn8_fs.c:2312      CMP16 RP3,RP1
.org 0x3A68
    BHS +3 ; ahn8_fs.c:2313      BHS +3
.org 0x3A6A
    JMP 0x4218 ; ahn8_fs.c:2314      JMP __frame_fault
.org 0x3A6D
    LDS16 RP0,[SP+6] ; ahn8_fs.c:2315      LDS16 RP0,[SP+6]
.org 0x3A70
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2316      STXI16 [RP3+0],RP0
.org 0x3A73
    LDS16 RP0,[SP+4] ; ahn8_fs.c:2317      LDS16 RP0,[SP+4]
.org 0x3A76
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:2318      STXI16 [RP3+2],RP0
.org 0x3A79
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2319      LDS16 RP0,[SP+2]
.org 0x3A7C
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:2320      STXI16 [RP3+4],RP0
.org 0x3A7F
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2323      LDXI16 RP0,[RP3+2]
.org 0x3A82
    LDX16 RP0,[RP0] ; ahn8_fs.c:2324      LDX16 RP0,[RP0]
.org 0x3A84
    PUSH16 RP0 ; ahn8_fs.c:2325      PUSH16 RP0
.org 0x3A86
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2326      LDXI16 RP0,[RP3+4]
.org 0x3A89
    LDX16 RP0,[RP0] ; ahn8_fs.c:2327      LDX16 RP0,[RP0]
.org 0x3A8B
    MOV16 RP1,RP0 ; ahn8_fs.c:2328      MOV16 RP1,RP0
.org 0x3A8D
    POP16 RP0 ; ahn8_fs.c:2329      POP16 RP0
.org 0x3A8F
    SUB16 RP0,RP1 ; ahn8_fs.c:2330      SUB16 RP0,RP1
.org 0x3A91
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:2331      STXI16 [RP3+6],RP0
.org 0x3A94
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2333      LDXI16 RP0,[RP3+2]
.org 0x3A97
    LDX16 RP0,[RP0] ; ahn8_fs.c:2334      LDX16 RP0,[RP0]
.org 0x3A99
    PUSH16 RP0 ; ahn8_fs.c:2335      PUSH16 RP0
.org 0x3A9B
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2336      LDXI16 RP0,[RP3+4]
.org 0x3A9E
    LDX16 RP0,[RP0] ; ahn8_fs.c:2337      LDX16 RP0,[RP0]
.org 0x3AA0
    MOV16 RP1,RP0 ; ahn8_fs.c:2338      MOV16 RP1,RP0
.org 0x3AA2
    POP16 RP0 ; ahn8_fs.c:2339      POP16 RP0
.org 0x3AA4
    CMP16 RP0,RP1 ; ahn8_fs.c:2340      CMP16 RP0,RP1
.org 0x3AA6
    LDI16 RP0,0x0001 ; ahn8_fs.c:2341      LDI16 RP0,1
.org 0x3AAA
    BLO +4 ; ahn8_fs.c:2342      BLO +4
.org 0x3AAC
    LDI16 RP0,0x0000 ; ahn8_fs.c:2343      LDI16 RP0,0
.org 0x3AB0
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:2344      STXI16 [RP3+8],RP0
.org 0x3AB3
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2346      LDXI16 RP0,[RP3+2]
.org 0x3AB6
    LDI16 RP1,0x0002 ; ahn8_fs.c:2347      LDI16 RP1,2
.org 0x3ABA
    ADD16 RP0,RP1 ; ahn8_fs.c:2348      ADD16 RP0,RP1
.org 0x3ABC
    LDX16 RP0,[RP0] ; ahn8_fs.c:2349      LDX16 RP0,[RP0]
.org 0x3ABE
    PUSH16 RP0 ; ahn8_fs.c:2350      PUSH16 RP0
.org 0x3AC0
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2351      LDXI16 RP0,[RP3+4]
.org 0x3AC3
    LDI16 RP1,0x0002 ; ahn8_fs.c:2352      LDI16 RP1,2
.org 0x3AC7
    ADD16 RP0,RP1 ; ahn8_fs.c:2353      ADD16 RP0,RP1
.org 0x3AC9
    LDX16 RP0,[RP0] ; ahn8_fs.c:2354      LDX16 RP0,[RP0]
.org 0x3ACB
    MOV16 RP1,RP0 ; ahn8_fs.c:2355      MOV16 RP1,RP0
.org 0x3ACD
    POP16 RP0 ; ahn8_fs.c:2356      POP16 RP0
.org 0x3ACF
    SUB16 RP0,RP1 ; ahn8_fs.c:2357      SUB16 RP0,RP1
.org 0x3AD1
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:2358      LDXI16 RP1,[RP3+8]
.org 0x3AD4
    SUB16 RP0,RP1 ; ahn8_fs.c:2359      SUB16 RP0,RP1
.org 0x3AD6
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:2360      STXI16 [RP3+10],RP0
.org 0x3AD9
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2363      LDXI16 RP0,[RP3+0]
.org 0x3ADC
    PUSH16 RP0 ; ahn8_fs.c:2364      PUSH16 RP0
.org 0x3ADE
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:2365      LDXI16 RP0,[RP3+6]
.org 0x3AE1
    POP16 RP1 ; ahn8_fs.c:2366      POP16 RP1
.org 0x3AE3
    STX16 [RP1],RP0 ; ahn8_fs.c:2367      STX16 [RP1],RP0
.org 0x3AE5
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2368      LDXI16 RP0,[RP3+0]
.org 0x3AE8
    LDI16 RP1,0x0002 ; ahn8_fs.c:2369      LDI16 RP1,2
.org 0x3AEC
    ADD16 RP0,RP1 ; ahn8_fs.c:2370      ADD16 RP0,RP1
.org 0x3AEE
    PUSH16 RP0 ; ahn8_fs.c:2371      PUSH16 RP0
.org 0x3AF0
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2372      LDXI16 RP0,[RP3+10]
.org 0x3AF3
    POP16 RP1 ; ahn8_fs.c:2373      POP16 RP1
.org 0x3AF5
    STX16 [RP1],RP0 ; ahn8_fs.c:2374      STX16 [RP1],RP0
.org 0x3AF7
    LDI16 RP0,0x0000 ; ahn8_fs.c:2376      LDI16 RP0,0
.org 0x3AFB
    LDI16 RP1,0x000C ; ahn8_fs.c:2378      LDI16 RP1,12
.org 0x3AFF
    ADD16 RP3,RP1 ; ahn8_fs.c:2379      ADD16 RP3,RP1
.org 0x3B01
    RET ; ahn8_fs.c:2380      RET
.org 0x3B02
    LDI16 RP1,0x000A ; ahn8_fs.c:2384      LDI16 RP1,10
.org 0x3B06
    SUB16 RP3,RP1 ; ahn8_fs.c:2385      SUB16 RP3,RP1
.org 0x3B08
    LDI16 RP1,0xA000 ; ahn8_fs.c:2386      LDI16 RP1,0xA000
.org 0x3B0C
    CMP16 RP3,RP1 ; ahn8_fs.c:2387      CMP16 RP3,RP1
.org 0x3B0E
    BHS +3 ; ahn8_fs.c:2388      BHS +3
.org 0x3B10
    JMP 0x4218 ; ahn8_fs.c:2389      JMP __frame_fault
.org 0x3B13
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2390      LDS16 RP0,[SP+2]
.org 0x3B16
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2391      STXI16 [RP3+0],RP0
.org 0x3B19
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2393      LDXI16 RP0,[RP3+0]
.org 0x3B1C
    PUSH16 RP0 ; ahn8_fs.c:2394      PUSH16 RP0
.org 0x3B1E
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2395      LDXI16 RP0,[RP3+0]
.org 0x3B21
    LDX16 RP0,[RP0] ; ahn8_fs.c:2396      LDX16 RP0,[RP0]
.org 0x3B23
    SHR R1 ; ahn8_fs.c:2397      SHR R1
.org 0x3B25
    RCR R0 ; ahn8_fs.c:2398      RCR R0
.org 0x3B27
    PUSH16 RP0 ; ahn8_fs.c:2399      PUSH16 RP0
.org 0x3B29
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2400      LDXI16 RP0,[RP3+0]
.org 0x3B2C
    LDI16 RP1,0x0002 ; ahn8_fs.c:2401      LDI16 RP1,2
.org 0x3B30
    ADD16 RP0,RP1 ; ahn8_fs.c:2402      ADD16 RP0,RP1
.org 0x3B32
    LDX16 RP0,[RP0] ; ahn8_fs.c:2403      LDX16 RP0,[RP0]
.org 0x3B34
    LDI16 RP1,0x000F ; ahn8_fs.c:2404      LDI16 RP1,0x000F
.org 0x3B38
    ANDI R2,0x0F ; ahn8_fs.c:2405      ANDI R2,15
.org 0x3B3B
    BEQ +8 ; ahn8_fs.c:2406      BEQ L_282
.org 0x3B3D
    SHL R0 ; ahn8_fs.c:2408      SHL R0
.org 0x3B3F
    RCL R1 ; ahn8_fs.c:2409      RCL R1
.org 0x3B41
    DEC R2 ; ahn8_fs.c:2410      DEC R2
.org 0x3B43
    BNE -8 ; ahn8_fs.c:2411      BNE L_281
.org 0x3B45
    MOV16 RP1,RP0 ; ahn8_fs.c:2413      MOV16 RP1,RP0
.org 0x3B47
    POP16 RP0 ; ahn8_fs.c:2414      POP16 RP0
.org 0x3B49
    OR R0,R2 ; ahn8_fs.c:2415      OR R0,R2
.org 0x3B4B
    OR R1,R3 ; ahn8_fs.c:2416      OR R1,R3
.org 0x3B4D
    POP16 RP1 ; ahn8_fs.c:2417      POP16 RP1
.org 0x3B4F
    STX16 [RP1],RP0 ; ahn8_fs.c:2418      STX16 [RP1],RP0
.org 0x3B51
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2419      LDXI16 RP0,[RP3+0]
.org 0x3B54
    LDI16 RP1,0x0002 ; ahn8_fs.c:2420      LDI16 RP1,2
.org 0x3B58
    ADD16 RP0,RP1 ; ahn8_fs.c:2421      ADD16 RP0,RP1
.org 0x3B5A
    PUSH16 RP0 ; ahn8_fs.c:2422      PUSH16 RP0
.org 0x3B5C
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2423      LDXI16 RP0,[RP3+0]
.org 0x3B5F
    LDI16 RP1,0x0002 ; ahn8_fs.c:2424      LDI16 RP1,2
.org 0x3B63
    ADD16 RP0,RP1 ; ahn8_fs.c:2425      ADD16 RP0,RP1
.org 0x3B65
    LDX16 RP0,[RP0] ; ahn8_fs.c:2426      LDX16 RP0,[RP0]
.org 0x3B67
    SHR R1 ; ahn8_fs.c:2427      SHR R1
.org 0x3B69
    RCR R0 ; ahn8_fs.c:2428      RCR R0
.org 0x3B6B
    POP16 RP1 ; ahn8_fs.c:2429      POP16 RP1
.org 0x3B6D
    STX16 [RP1],RP0 ; ahn8_fs.c:2430      STX16 [RP1],RP0
.org 0x3B6F
    LDI16 RP0,0x0000 ; ahn8_fs.c:2432      LDI16 RP0,0
.org 0x3B73
    LDI16 RP1,0x000A ; ahn8_fs.c:2434      LDI16 RP1,10
.org 0x3B77
    ADD16 RP3,RP1 ; ahn8_fs.c:2435      ADD16 RP3,RP1
.org 0x3B79
    RET ; ahn8_fs.c:2436      RET
.org 0x3B7A
    LDI16 RP1,0x000A ; ahn8_fs.c:2440      LDI16 RP1,10
.org 0x3B7E
    SUB16 RP3,RP1 ; ahn8_fs.c:2441      SUB16 RP3,RP1
.org 0x3B80
    LDI16 RP1,0xA000 ; ahn8_fs.c:2442      LDI16 RP1,0xA000
.org 0x3B84
    CMP16 RP3,RP1 ; ahn8_fs.c:2443      CMP16 RP3,RP1
.org 0x3B86
    BHS +3 ; ahn8_fs.c:2444      BHS +3
.org 0x3B88
    JMP 0x4218 ; ahn8_fs.c:2445      JMP __frame_fault
.org 0x3B8B
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2446      LDS16 RP0,[SP+2]
.org 0x3B8E
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2447      STXI16 [RP3+0],RP0
.org 0x3B91
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2450      LDXI16 RP0,[RP3+0]
.org 0x3B94
    LDI16 RP1,0x0002 ; ahn8_fs.c:2451      LDI16 RP1,2
.org 0x3B98
    ADD16 RP0,RP1 ; ahn8_fs.c:2452      ADD16 RP0,RP1
.org 0x3B9A
    LDX16 RP0,[RP0] ; ahn8_fs.c:2453      LDX16 RP0,[RP0]
.org 0x3B9C
    LDI16 RP1,0x8000 ; ahn8_fs.c:2454      LDI16 RP1,0x8000
.org 0x3BA0
    AND R0,R2 ; ahn8_fs.c:2455      AND R0,R2
.org 0x3BA2
    AND R1,R3 ; ahn8_fs.c:2456      AND R1,R3
.org 0x3BA4
    OR R0,R1 ; ahn8_fs.c:2457      OR R0,R1
.org 0x3BA6
    BNE +3 ; ahn8_fs.c:2458      BNE +3
.org 0x3BA8
    JMP 0x3BB2 ; ahn8_fs.c:2459      JMP L_286
.org 0x3BAB
    LDI16 RP0,0x0001 ; ahn8_fs.c:2460      LDI16 RP0,0x0001
.org 0x3BAF
    JMP 0x3C0D ; ahn8_fs.c:2461      JMP L_283
.org 0x3BB2
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2464      LDXI16 RP0,[RP3+0]
.org 0x3BB5
    LDI16 RP1,0x0002 ; ahn8_fs.c:2465      LDI16 RP1,2
.org 0x3BB9
    ADD16 RP0,RP1 ; ahn8_fs.c:2466      ADD16 RP0,RP1
.org 0x3BBB
    PUSH16 RP0 ; ahn8_fs.c:2467      PUSH16 RP0
.org 0x3BBD
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2468      LDXI16 RP0,[RP3+0]
.org 0x3BC0
    LDI16 RP1,0x0002 ; ahn8_fs.c:2469      LDI16 RP1,2
.org 0x3BC4
    ADD16 RP0,RP1 ; ahn8_fs.c:2470      ADD16 RP0,RP1
.org 0x3BC6
    LDX16 RP0,[RP0] ; ahn8_fs.c:2471      LDX16 RP0,[RP0]
.org 0x3BC8
    SHL R0 ; ahn8_fs.c:2472      SHL R0
.org 0x3BCA
    RCL R1 ; ahn8_fs.c:2473      RCL R1
.org 0x3BCC
    PUSH16 RP0 ; ahn8_fs.c:2474      PUSH16 RP0
.org 0x3BCE
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2475      LDXI16 RP0,[RP3+0]
.org 0x3BD1
    LDX16 RP0,[RP0] ; ahn8_fs.c:2476      LDX16 RP0,[RP0]
.org 0x3BD3
    LDI16 RP1,0x000F ; ahn8_fs.c:2477      LDI16 RP1,0x000F
.org 0x3BD7
    ANDI R2,0x0F ; ahn8_fs.c:2478      ANDI R2,15
.org 0x3BDA
    BEQ +8 ; ahn8_fs.c:2479      BEQ L_289
.org 0x3BDC
    SHR R1 ; ahn8_fs.c:2481      SHR R1
.org 0x3BDE
    RCR R0 ; ahn8_fs.c:2482      RCR R0
.org 0x3BE0
    DEC R2 ; ahn8_fs.c:2483      DEC R2
.org 0x3BE2
    BNE -8 ; ahn8_fs.c:2484      BNE L_288
.org 0x3BE4
    MOV16 RP1,RP0 ; ahn8_fs.c:2486      MOV16 RP1,RP0
.org 0x3BE6
    POP16 RP0 ; ahn8_fs.c:2487      POP16 RP0
.org 0x3BE8
    OR R0,R2 ; ahn8_fs.c:2488      OR R0,R2
.org 0x3BEA
    OR R1,R3 ; ahn8_fs.c:2489      OR R1,R3
.org 0x3BEC
    POP16 RP1 ; ahn8_fs.c:2490      POP16 RP1
.org 0x3BEE
    STX16 [RP1],RP0 ; ahn8_fs.c:2491      STX16 [RP1],RP0
.org 0x3BF0
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2492      LDXI16 RP0,[RP3+0]
.org 0x3BF3
    PUSH16 RP0 ; ahn8_fs.c:2493      PUSH16 RP0
.org 0x3BF5
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2494      LDXI16 RP0,[RP3+0]
.org 0x3BF8
    LDX16 RP0,[RP0] ; ahn8_fs.c:2495      LDX16 RP0,[RP0]
.org 0x3BFA
    SHL R0 ; ahn8_fs.c:2496      SHL R0
.org 0x3BFC
    RCL R1 ; ahn8_fs.c:2497      RCL R1
.org 0x3BFE
    POP16 RP1 ; ahn8_fs.c:2498      POP16 RP1
.org 0x3C00
    STX16 [RP1],RP0 ; ahn8_fs.c:2499      STX16 [RP1],RP0
.org 0x3C02
    LDI16 RP0,0x0000 ; ahn8_fs.c:2500      LDI16 RP0,0x0000
.org 0x3C06
    JMP 0x3C0D ; ahn8_fs.c:2501      JMP L_283
.org 0x3C09
    LDI16 RP0,0x0000 ; ahn8_fs.c:2503      LDI16 RP0,0
.org 0x3C0D
    LDI16 RP1,0x000A ; ahn8_fs.c:2505      LDI16 RP1,10
.org 0x3C11
    ADD16 RP3,RP1 ; ahn8_fs.c:2506      ADD16 RP3,RP1
.org 0x3C13
    RET ; ahn8_fs.c:2507      RET
.org 0x3C14
    LDI16 RP1,0x000C ; ahn8_fs.c:2511      LDI16 RP1,12
.org 0x3C18
    SUB16 RP3,RP1 ; ahn8_fs.c:2512      SUB16 RP3,RP1
.org 0x3C1A
    LDI16 RP1,0xA000 ; ahn8_fs.c:2513      LDI16 RP1,0xA000
.org 0x3C1E
    CMP16 RP3,RP1 ; ahn8_fs.c:2514      CMP16 RP3,RP1
.org 0x3C20
    BHS +3 ; ahn8_fs.c:2515      BHS +3
.org 0x3C22
    JMP 0x4218 ; ahn8_fs.c:2516      JMP __frame_fault
.org 0x3C25
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2517      LDS16 RP0,[SP+2]
.org 0x3C28
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2518      STXI16 [RP3+0],RP0
.org 0x3C2B
    LD R0,[0x8369] ; ahn8_fs.c:2522      LD R0,[g_cache_valid_563]
.org 0x3C2F
    LDI R1,0x00 ; ahn8_fs.c:2523      LDI R1,0
.org 0x3C32
    OR R0,R1 ; ahn8_fs.c:2524      OR R0,R1
.org 0x3C34
    BNE +3 ; ahn8_fs.c:2525      BNE +3
.org 0x3C36
    JMP 0x3C56 ; ahn8_fs.c:2526      JMP L_296
.org 0x3C39
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2527      LDXI16 RP0,[RP3+0]
.org 0x3C3C
    PUSH16 RP0 ; ahn8_fs.c:2528      PUSH16 RP0
.org 0x3C3E
    LDI16 RP0,0x8352 ; ahn8_fs.c:2529      LDI16 RP0,g_cache_lba_540
.org 0x3C42
    PUSH16 RP0 ; ahn8_fs.c:2530      PUSH16 RP0
.org 0x3C44
    CALL 0x37AD ; ahn8_fs.c:2531      CALL fn_eq32_42
.org 0x3C47
    ADJSP +4 ; ahn8_fs.c:2532      ADJSP +4
.org 0x3C49
    OR R0,R1 ; ahn8_fs.c:2533      OR R0,R1
.org 0x3C4B
    LDI16 RP0,0x0000 ; ahn8_fs.c:2534      LDI16 RP0,0
.org 0x3C4F
    BEQ +2 ; ahn8_fs.c:2535      BEQ +2
.org 0x3C51
    INC16 RP0 ; ahn8_fs.c:2536      INC16 RP0
.org 0x3C53
    JMP 0x3C5A ; ahn8_fs.c:2537      JMP L_297
.org 0x3C56
    LDI16 RP0,0x0000 ; ahn8_fs.c:2539      LDI16 RP0,0
.org 0x3C5A
    OR R0,R1 ; ahn8_fs.c:2541      OR R0,R1
.org 0x3C5C
    BNE +3 ; ahn8_fs.c:2542      BNE +3
.org 0x3C5E
    JMP 0x3C68 ; ahn8_fs.c:2543      JMP L_294
.org 0x3C61
    LDI16 RP0,0x0000 ; ahn8_fs.c:2544      LDI16 RP0,0x0000
.org 0x3C65
    JMP 0x3CCB ; ahn8_fs.c:2545      JMP L_290
.org 0x3C68
    LDI16 RP0,0x0000 ; ahn8_fs.c:2548      LDI16 RP0,0x0000
.org 0x3C6C
    LDI R1,0x00 ; ahn8_fs.c:2549      LDI R1,0
.org 0x3C6F
    ST [0x8369],R0 ; ahn8_fs.c:2550      ST [g_cache_valid_563+0],R0
.org 0x3C73
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2552      LDXI16 RP0,[RP3+0]
.org 0x3C76
    LDX16 RP0,[RP0] ; ahn8_fs.c:2553      LDX16 RP0,[RP0]
.org 0x3C78
    PUSH16 RP0 ; ahn8_fs.c:2554      PUSH16 RP0
.org 0x3C7A
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2555      LDXI16 RP0,[RP3+0]
.org 0x3C7D
    LDI16 RP1,0x0002 ; ahn8_fs.c:2556      LDI16 RP1,2
.org 0x3C81
    ADD16 RP0,RP1 ; ahn8_fs.c:2557      ADD16 RP0,RP1
.org 0x3C83
    LDX16 RP0,[RP0] ; ahn8_fs.c:2558      LDX16 RP0,[RP0]
.org 0x3C85
    PUSH16 RP0 ; ahn8_fs.c:2559      PUSH16 RP0
.org 0x3C87
    LDI16 RP0,0x8136 ; ahn8_fs.c:2560      LDI16 RP0,g_sector_0
.org 0x3C8B
    PUSH16 RP0 ; ahn8_fs.c:2561      PUSH16 RP0
.org 0x3C8D
    CALL 0x0FA6 ; ahn8_fs.c:2562      CALL c_61686E385F73645F72656164
.org 0x3C90
    ADJSP +6 ; ahn8_fs.c:2563      ADJSP +6
.org 0x3C92
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:2564      STXI16 [RP3+2],RP0
.org 0x3C95
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2566      LDXI16 RP0,[RP3+2]
.org 0x3C98
    OR R0,R1 ; ahn8_fs.c:2567      OR R0,R1
.org 0x3C9A
    BNE +3 ; ahn8_fs.c:2568      BNE +3
.org 0x3C9C
    JMP 0x3CA5 ; ahn8_fs.c:2569      JMP L_298
.org 0x3C9F
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2570      LDXI16 RP0,[RP3+2]
.org 0x3CA2
    JMP 0x3CCB ; ahn8_fs.c:2571      JMP L_290
.org 0x3CA5
    LDI16 RP0,0x8352 ; ahn8_fs.c:2574      LDI16 RP0,g_cache_lba_540
.org 0x3CA9
    PUSH16 RP0 ; ahn8_fs.c:2575      PUSH16 RP0
.org 0x3CAB
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2576      LDXI16 RP0,[RP3+0]
.org 0x3CAE
    PUSH16 RP0 ; ahn8_fs.c:2577      PUSH16 RP0
.org 0x3CB0
    CALL 0x375D ; ahn8_fs.c:2578      CALL fn_copy32_41
.org 0x3CB3
    ADJSP +4 ; ahn8_fs.c:2579      ADJSP +4
.org 0x3CB5
    LDI16 RP0,0x0001 ; ahn8_fs.c:2580      LDI16 RP0,0x0001
.org 0x3CB9
    LDI R1,0x00 ; ahn8_fs.c:2581      LDI R1,0
.org 0x3CBC
    ST [0x8369],R0 ; ahn8_fs.c:2582      ST [g_cache_valid_563+0],R0
.org 0x3CC0
    LDI16 RP0,0x0000 ; ahn8_fs.c:2583      LDI16 RP0,0x0000
.org 0x3CC4
    JMP 0x3CCB ; ahn8_fs.c:2584      JMP L_290
.org 0x3CC7
    LDI16 RP0,0x0000 ; ahn8_fs.c:2586      LDI16 RP0,0
.org 0x3CCB
    LDI16 RP1,0x000C ; ahn8_fs.c:2588      LDI16 RP1,12
.org 0x3CCF
    ADD16 RP3,RP1 ; ahn8_fs.c:2589      ADD16 RP3,RP1
.org 0x3CD1
    RET ; ahn8_fs.c:2590      RET
.org 0x3CD2
    LDI16 RP1,0x000A ; ahn8_fs.c:2594      LDI16 RP1,10
.org 0x3CD6
    SUB16 RP3,RP1 ; ahn8_fs.c:2595      SUB16 RP3,RP1
.org 0x3CD8
    LDI16 RP1,0xA000 ; ahn8_fs.c:2596      LDI16 RP1,0xA000
.org 0x3CDC
    CMP16 RP3,RP1 ; ahn8_fs.c:2597      CMP16 RP3,RP1
.org 0x3CDE
    BHS +3 ; ahn8_fs.c:2598      BHS +3
.org 0x3CE0
    JMP 0x4218 ; ahn8_fs.c:2599      JMP __frame_fault
.org 0x3CE3
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2600      LDS16 RP0,[SP+2]
.org 0x3CE6
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2601      STXI16 [RP3+0],RP0
.org 0x3CE9
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2604      LDXI16 RP0,[RP3+0]
.org 0x3CEC
    LDI16 RP1,0x0002 ; ahn8_fs.c:2605      LDI16 RP1,2
.org 0x3CF0
    ADD16 RP0,RP1 ; ahn8_fs.c:2606      ADD16 RP0,RP1
.org 0x3CF2
    LDX16 RP0,[RP0] ; ahn8_fs.c:2607      LDX16 RP0,[RP0]
.org 0x3CF4
    LDI16 RP1,0x0000 ; ahn8_fs.c:2608      LDI16 RP1,0x0000
.org 0x3CF8
    CMP16 RP0,RP1 ; ahn8_fs.c:2609      CMP16 RP0,RP1
.org 0x3CFA
    BEQ +3 ; ahn8_fs.c:2610      BEQ +3
.org 0x3CFC
    JMP 0x3D21 ; ahn8_fs.c:2611      JMP L_305
.org 0x3CFF
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2612      LDXI16 RP0,[RP3+0]
.org 0x3D02
    LDX16 RP0,[RP0] ; ahn8_fs.c:2613      LDX16 RP0,[RP0]
.org 0x3D04
    LDI16 RP1,0x0002 ; ahn8_fs.c:2614      LDI16 RP1,0x0002
.org 0x3D08
    CMP16 RP0,RP1 ; ahn8_fs.c:2615      CMP16 RP0,RP1
.org 0x3D0A
    LDI16 RP0,0x0001 ; ahn8_fs.c:2616      LDI16 RP0,1
.org 0x3D0E
    BLO +4 ; ahn8_fs.c:2617      BLO +4
.org 0x3D10
    LDI16 RP0,0x0000 ; ahn8_fs.c:2618      LDI16 RP0,0
.org 0x3D14
    OR R0,R1 ; ahn8_fs.c:2619      OR R0,R1
.org 0x3D16
    LDI16 RP0,0x0000 ; ahn8_fs.c:2620      LDI16 RP0,0
.org 0x3D1A
    BEQ +2 ; ahn8_fs.c:2621      BEQ +2
.org 0x3D1C
    INC16 RP0 ; ahn8_fs.c:2622      INC16 RP0
.org 0x3D1E
    JMP 0x3D25 ; ahn8_fs.c:2623      JMP L_306
.org 0x3D21
    LDI16 RP0,0x0000 ; ahn8_fs.c:2625      LDI16 RP0,0
.org 0x3D25
    OR R0,R1 ; ahn8_fs.c:2627      OR R0,R1
.org 0x3D27
    BNE +3 ; ahn8_fs.c:2628      BNE +3
.org 0x3D29
    JMP 0x3D33 ; ahn8_fs.c:2629      JMP L_303
.org 0x3D2C
    LDI16 RP0,0x0000 ; ahn8_fs.c:2630      LDI16 RP0,0x0000
.org 0x3D30
    JMP 0x3D71 ; ahn8_fs.c:2631      JMP L_300
.org 0x3D33
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2634      LDXI16 RP0,[RP3+0]
.org 0x3D36
    LDI16 RP1,0x0002 ; ahn8_fs.c:2635      LDI16 RP1,2
.org 0x3D3A
    ADD16 RP0,RP1 ; ahn8_fs.c:2636      ADD16 RP0,RP1
.org 0x3D3C
    LDX16 RP0,[RP0] ; ahn8_fs.c:2637      LDX16 RP0,[RP0]
.org 0x3D3E
    LDI16 RP1,0x0FF0 ; ahn8_fs.c:2638      LDI16 RP1,0x0FF0
.org 0x3D42
    CMP16 RP0,RP1 ; ahn8_fs.c:2639      CMP16 RP0,RP1
.org 0x3D44
    BHS +3 ; ahn8_fs.c:2640      BHS +3
.org 0x3D46
    JMP 0x3D50 ; ahn8_fs.c:2641      JMP L_307
.org 0x3D49
    LDI16 RP0,0x0000 ; ahn8_fs.c:2642      LDI16 RP0,0x0000
.org 0x3D4D
    JMP 0x3D71 ; ahn8_fs.c:2643      JMP L_300
.org 0x3D50
    LDI16 RP0,0x834A ; ahn8_fs.c:2646      LDI16 RP0,g_last_cluster_532
.org 0x3D54
    PUSH16 RP0 ; ahn8_fs.c:2647      PUSH16 RP0
.org 0x3D56
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2648      LDXI16 RP0,[RP3+0]
.org 0x3D59
    PUSH16 RP0 ; ahn8_fs.c:2649      PUSH16 RP0
.org 0x3D5B
    CALL 0x3828 ; ahn8_fs.c:2650      CALL fn_lt32_43
.org 0x3D5E
    ADJSP +4 ; ahn8_fs.c:2651      ADJSP +4
.org 0x3D60
    OR R0,R1 ; ahn8_fs.c:2652      OR R0,R1
.org 0x3D62
    LDI16 RP0,0x0000 ; ahn8_fs.c:2653      LDI16 RP0,0
.org 0x3D66
    BNE +2 ; ahn8_fs.c:2654      BNE +2
.org 0x3D68
    INC16 RP0 ; ahn8_fs.c:2655      INC16 RP0
.org 0x3D6A
    JMP 0x3D71 ; ahn8_fs.c:2656      JMP L_300
.org 0x3D6D
    LDI16 RP0,0x0000 ; ahn8_fs.c:2658      LDI16 RP0,0
.org 0x3D71
    LDI16 RP1,0x000A ; ahn8_fs.c:2660      LDI16 RP1,10
.org 0x3D75
    ADD16 RP3,RP1 ; ahn8_fs.c:2661      ADD16 RP3,RP1
.org 0x3D77
    RET ; ahn8_fs.c:2662      RET
.org 0x3D78
    LDI16 RP1,0x000C ; ahn8_fs.c:2666      LDI16 RP1,12
.org 0x3D7C
    SUB16 RP3,RP1 ; ahn8_fs.c:2667      SUB16 RP3,RP1
.org 0x3D7E
    LDI16 RP1,0xA000 ; ahn8_fs.c:2668      LDI16 RP1,0xA000
.org 0x3D82
    CMP16 RP3,RP1 ; ahn8_fs.c:2669      CMP16 RP3,RP1
.org 0x3D84
    BHS +3 ; ahn8_fs.c:2670      BHS +3
.org 0x3D86
    JMP 0x4218 ; ahn8_fs.c:2671      JMP __frame_fault
.org 0x3D89
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2672      LDS16 RP0,[SP+2]
.org 0x3D8C
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2673      STXI16 [RP3+0],RP0
.org 0x3D8F
    LDI16 RP0,0x8356 ; ahn8_fs.c:2679      LDI16 RP0,g_current_544
.org 0x3D93
    PUSH16 RP0 ; ahn8_fs.c:2680      PUSH16 RP0
.org 0x3D95
    CALL 0x3CD2 ; ahn8_fs.c:2681      CALL fn_legal_cluster_50
.org 0x3D98
    ADJSP +2 ; ahn8_fs.c:2682      ADJSP +2
.org 0x3D9A
    OR R0,R1 ; ahn8_fs.c:2683      OR R0,R1
.org 0x3D9C
    LDI16 RP0,0x0000 ; ahn8_fs.c:2684      LDI16 RP0,0
.org 0x3DA0
    BNE +2 ; ahn8_fs.c:2685      BNE +2
.org 0x3DA2
    INC16 RP0 ; ahn8_fs.c:2686      INC16 RP0
.org 0x3DA4
    OR R0,R1 ; ahn8_fs.c:2687      OR R0,R1
.org 0x3DA6
    BNE +3 ; ahn8_fs.c:2688      BNE +3
.org 0x3DA8
    JMP 0x3DB2 ; ahn8_fs.c:2689      JMP L_315
.org 0x3DAB
    LDI16 RP0,0x0102 ; ahn8_fs.c:2690      LDI16 RP0,0x0102
.org 0x3DAF
    JMP 0x3EAE ; ahn8_fs.c:2691      JMP L_309
.org 0x3DB2
    LDI16 RP0,0x0006 ; ahn8_fs.c:2694      LDI16 RP0,6
.org 0x3DB6
    ADD16 RP0,RP3 ; ahn8_fs.c:2695      ADD16 RP0,RP3
.org 0x3DB8
    PUSH16 RP0 ; ahn8_fs.c:2696      PUSH16 RP0
.org 0x3DBA
    LDI16 RP0,0x0002 ; ahn8_fs.c:2697      LDI16 RP0,0x0002
.org 0x3DBE
    PUSH16 RP0 ; ahn8_fs.c:2698      PUSH16 RP0
.org 0x3DC0
    LDI16 RP0,0x0000 ; ahn8_fs.c:2699      LDI16 RP0,0x0000
.org 0x3DC4
    PUSH16 RP0 ; ahn8_fs.c:2700      PUSH16 RP0
.org 0x3DC6
    CALL 0x3711 ; ahn8_fs.c:2701      CALL fn_set32_40
.org 0x3DC9
    ADJSP +6 ; ahn8_fs.c:2702      ADJSP +6
.org 0x3DCB
    LDI16 RP0,0x0002 ; ahn8_fs.c:2703      LDI16 RP0,2
.org 0x3DCF
    ADD16 RP0,RP3 ; ahn8_fs.c:2704      ADD16 RP0,RP3
.org 0x3DD1
    PUSH16 RP0 ; ahn8_fs.c:2705      PUSH16 RP0
.org 0x3DD3
    LDI16 RP0,0x8356 ; ahn8_fs.c:2706      LDI16 RP0,g_current_544
.org 0x3DD7
    PUSH16 RP0 ; ahn8_fs.c:2707      PUSH16 RP0
.org 0x3DD9
    LDI16 RP0,0x0006 ; ahn8_fs.c:2708      LDI16 RP0,6
.org 0x3DDD
    ADD16 RP0,RP3 ; ahn8_fs.c:2709      ADD16 RP0,RP3
.org 0x3DDF
    PUSH16 RP0 ; ahn8_fs.c:2710      PUSH16 RP0
.org 0x3DE1
    CALL 0x3A5C ; ahn8_fs.c:2711      CALL fn_sub32_46
.org 0x3DE4
    ADJSP +6 ; ahn8_fs.c:2712      ADJSP +6
.org 0x3DE6
    LD16 RP0,[0x835E] ; ahn8_fs.c:2714      LD16 RP0,[g_spc_552]
.org 0x3DEA
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:2715      STXI16 [RP3+10],RP0
.org 0x3DED
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2717      LDXI16 RP0,[RP3+10]
.org 0x3DF0
    LDI16 RP1,0x0001 ; ahn8_fs.c:2718      LDI16 RP1,0x0001
.org 0x3DF4
    CMP16 RP0,RP1 ; ahn8_fs.c:2719      CMP16 RP0,RP1
.org 0x3DF6
    BHI +3 ; ahn8_fs.c:2720      BHI +3
.org 0x3DF8
    JMP 0x3E23 ; ahn8_fs.c:2721      JMP L_320
.org 0x3DFB
    LDI16 RP0,0x0002 ; ahn8_fs.c:2722      LDI16 RP0,2
.org 0x3DFF
    ADD16 RP0,RP3 ; ahn8_fs.c:2723      ADD16 RP0,RP3
.org 0x3E01
    PUSH16 RP0 ; ahn8_fs.c:2724      PUSH16 RP0
.org 0x3E03
    CALL 0x3B7A ; ahn8_fs.c:2725      CALL fn_shl32_48
.org 0x3E06
    ADJSP +2 ; ahn8_fs.c:2726      ADJSP +2
.org 0x3E08
    OR R0,R1 ; ahn8_fs.c:2727      OR R0,R1
.org 0x3E0A
    BNE +3 ; ahn8_fs.c:2728      BNE +3
.org 0x3E0C
    JMP 0x3E16 ; ahn8_fs.c:2729      JMP L_321
.org 0x3E0F
    LDI16 RP0,0x0102 ; ahn8_fs.c:2730      LDI16 RP0,0x0102
.org 0x3E13
    JMP 0x3EAE ; ahn8_fs.c:2731      JMP L_309
.org 0x3E16
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2734      LDXI16 RP0,[RP3+10]
.org 0x3E19
    SHR R1 ; ahn8_fs.c:2735      SHR R1
.org 0x3E1B
    RCR R0 ; ahn8_fs.c:2736      RCR R0
.org 0x3E1D
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:2737      STXI16 [RP3+10],RP0
.org 0x3E20
    JMP 0x3DED ; ahn8_fs.c:2738      JMP L_318
.org 0x3E23
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2742      LDXI16 RP0,[RP3+0]
.org 0x3E26
    PUSH16 RP0 ; ahn8_fs.c:2743      PUSH16 RP0
.org 0x3E28
    LDI16 RP0,0x8346 ; ahn8_fs.c:2744      LDI16 RP0,g_data_start_528
.org 0x3E2C
    PUSH16 RP0 ; ahn8_fs.c:2745      PUSH16 RP0
.org 0x3E2E
    LDI16 RP0,0x0002 ; ahn8_fs.c:2746      LDI16 RP0,2
.org 0x3E32
    ADD16 RP0,RP3 ; ahn8_fs.c:2747      ADD16 RP0,RP3
.org 0x3E34
    PUSH16 RP0 ; ahn8_fs.c:2748      PUSH16 RP0
.org 0x3E36
    CALL 0x38BD ; ahn8_fs.c:2749      CALL fn_add32_44
.org 0x3E39
    ADJSP +6 ; ahn8_fs.c:2750      ADJSP +6
.org 0x3E3B
    OR R0,R1 ; ahn8_fs.c:2751      OR R0,R1
.org 0x3E3D
    BEQ +3 ; ahn8_fs.c:2752      BEQ +3
.org 0x3E3F
    JMP 0x3E5F ; ahn8_fs.c:2753      JMP L_327
.org 0x3E42
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2754      LDXI16 RP0,[RP3+0]
.org 0x3E45
    PUSH16 RP0 ; ahn8_fs.c:2755      PUSH16 RP0
.org 0x3E47
    LD16 RP0,[0x8362] ; ahn8_fs.c:2756      LD16 RP0,[g_within_556]
.org 0x3E4B
    PUSH16 RP0 ; ahn8_fs.c:2757      PUSH16 RP0
.org 0x3E4D
    CALL 0x39C6 ; ahn8_fs.c:2758      CALL fn_add16_45
.org 0x3E50
    ADJSP +4 ; ahn8_fs.c:2759      ADJSP +4
.org 0x3E52
    OR R0,R1 ; ahn8_fs.c:2760      OR R0,R1
.org 0x3E54
    LDI16 RP0,0x0000 ; ahn8_fs.c:2761      LDI16 RP0,0
.org 0x3E58
    BEQ +2 ; ahn8_fs.c:2762      BEQ +2
.org 0x3E5A
    INC16 RP0 ; ahn8_fs.c:2763      INC16 RP0
.org 0x3E5C
    JMP 0x3E63 ; ahn8_fs.c:2764      JMP L_328
.org 0x3E5F
    LDI16 RP0,0x0001 ; ahn8_fs.c:2766      LDI16 RP0,1
.org 0x3E63
    OR R0,R1 ; ahn8_fs.c:2768      OR R0,R1
.org 0x3E65
    BEQ +3 ; ahn8_fs.c:2769      BEQ +3
.org 0x3E67
    JMP 0x3E91 ; ahn8_fs.c:2770      JMP L_325
.org 0x3E6A
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2771      LDXI16 RP0,[RP3+0]
.org 0x3E6D
    PUSH16 RP0 ; ahn8_fs.c:2772      PUSH16 RP0
.org 0x3E6F
    LDI16 RP0,0x833A ; ahn8_fs.c:2773      LDI16 RP0,g_volume_end_516
.org 0x3E73
    PUSH16 RP0 ; ahn8_fs.c:2774      PUSH16 RP0
.org 0x3E75
    CALL 0x3828 ; ahn8_fs.c:2775      CALL fn_lt32_43
.org 0x3E78
    ADJSP +4 ; ahn8_fs.c:2776      ADJSP +4
.org 0x3E7A
    OR R0,R1 ; ahn8_fs.c:2777      OR R0,R1
.org 0x3E7C
    LDI16 RP0,0x0000 ; ahn8_fs.c:2778      LDI16 RP0,0
.org 0x3E80
    BNE +2 ; ahn8_fs.c:2779      BNE +2
.org 0x3E82
    INC16 RP0 ; ahn8_fs.c:2780      INC16 RP0
.org 0x3E84
    OR R0,R1 ; ahn8_fs.c:2781      OR R0,R1
.org 0x3E86
    LDI16 RP0,0x0000 ; ahn8_fs.c:2782      LDI16 RP0,0
.org 0x3E8A
    BEQ +2 ; ahn8_fs.c:2783      BEQ +2
.org 0x3E8C
    INC16 RP0 ; ahn8_fs.c:2784      INC16 RP0
.org 0x3E8E
    JMP 0x3E95 ; ahn8_fs.c:2785      JMP L_326
.org 0x3E91
    LDI16 RP0,0x0001 ; ahn8_fs.c:2787      LDI16 RP0,1
.org 0x3E95
    OR R0,R1 ; ahn8_fs.c:2789      OR R0,R1
.org 0x3E97
    BNE +3 ; ahn8_fs.c:2790      BNE +3
.org 0x3E99
    JMP 0x3EA3 ; ahn8_fs.c:2791      JMP L_323
.org 0x3E9C
    LDI16 RP0,0x0102 ; ahn8_fs.c:2792      LDI16 RP0,0x0102
.org 0x3EA0
    JMP 0x3EAE ; ahn8_fs.c:2793      JMP L_309
.org 0x3EA3
    LDI16 RP0,0x0000 ; ahn8_fs.c:2796      LDI16 RP0,0x0000
.org 0x3EA7
    JMP 0x3EAE ; ahn8_fs.c:2797      JMP L_309
.org 0x3EAA
    LDI16 RP0,0x0000 ; ahn8_fs.c:2799      LDI16 RP0,0
.org 0x3EAE
    LDI16 RP1,0x000C ; ahn8_fs.c:2801      LDI16 RP1,12
.org 0x3EB2
    ADD16 RP3,RP1 ; ahn8_fs.c:2802      ADD16 RP3,RP1
.org 0x3EB4
    RET ; ahn8_fs.c:2803      RET
.org 0x3EB5
    LDI16 RP1,0x000E ; ahn8_fs.c:2807      LDI16 RP1,14
.org 0x3EB9
    SUB16 RP3,RP1 ; ahn8_fs.c:2808      SUB16 RP3,RP1
.org 0x3EBB
    LDI16 RP1,0xA000 ; ahn8_fs.c:2809      LDI16 RP1,0xA000
.org 0x3EBF
    CMP16 RP3,RP1 ; ahn8_fs.c:2810      CMP16 RP3,RP1
.org 0x3EC1
    BHS +3 ; ahn8_fs.c:2811      BHS +3
.org 0x3EC3
    JMP 0x4218 ; ahn8_fs.c:2812      JMP __frame_fault
.org 0x3EC6
    LDI16 RP0,0x8356 ; ahn8_fs.c:2820      LDI16 RP0,g_current_544
.org 0x3ECA
    PUSH16 RP0 ; ahn8_fs.c:2821      PUSH16 RP0
.org 0x3ECC
    CALL 0x3CD2 ; ahn8_fs.c:2822      CALL fn_legal_cluster_50
.org 0x3ECF
    ADJSP +2 ; ahn8_fs.c:2823      ADJSP +2
.org 0x3ED1
    OR R0,R1 ; ahn8_fs.c:2824      OR R0,R1
.org 0x3ED3
    LDI16 RP0,0x0000 ; ahn8_fs.c:2825      LDI16 RP0,0
.org 0x3ED7
    BNE +2 ; ahn8_fs.c:2826      BNE +2
.org 0x3ED9
    INC16 RP0 ; ahn8_fs.c:2827      INC16 RP0
.org 0x3EDB
    OR R0,R1 ; ahn8_fs.c:2828      OR R0,R1
.org 0x3EDD
    BNE +3 ; ahn8_fs.c:2829      BNE +3
.org 0x3EDF
    JMP 0x3EE9 ; ahn8_fs.c:2830      JMP L_337
.org 0x3EE2
    LDI16 RP0,0x0102 ; ahn8_fs.c:2831      LDI16 RP0,0x0102
.org 0x3EE6
    JMP 0x40D4 ; ahn8_fs.c:2832      JMP L_329
.org 0x3EE9
    LDI16 RP0,0x8356 ; ahn8_fs.c:2835      LDI16 RP0,g_current_544
.org 0x3EED
    LDX16 RP0,[RP0] ; ahn8_fs.c:2836      LDX16 RP0,[RP0]
.org 0x3EEF
    LDI16 RP1,0x007F ; ahn8_fs.c:2837      LDI16 RP1,0x007F
.org 0x3EF3
    AND R0,R2 ; ahn8_fs.c:2838      AND R0,R2
.org 0x3EF5
    AND R1,R3 ; ahn8_fs.c:2839      AND R1,R3
.org 0x3EF7
    SHL R0 ; ahn8_fs.c:2840      SHL R0
.org 0x3EF9
    RCL R1 ; ahn8_fs.c:2841      RCL R1
.org 0x3EFB
    SHL R0 ; ahn8_fs.c:2842      SHL R0
.org 0x3EFD
    RCL R1 ; ahn8_fs.c:2843      RCL R1
.org 0x3EFF
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:2844      STXI16 [RP3+8],RP0
.org 0x3F02
    MOV16 RP0,RP3 ; ahn8_fs.c:2846      MOV16 RP0,RP3
.org 0x3F04
    PUSH16 RP0 ; ahn8_fs.c:2847      PUSH16 RP0
.org 0x3F06
    LDI16 RP0,0x8356 ; ahn8_fs.c:2848      LDI16 RP0,g_current_544
.org 0x3F0A
    PUSH16 RP0 ; ahn8_fs.c:2849      PUSH16 RP0
.org 0x3F0C
    CALL 0x375D ; ahn8_fs.c:2850      CALL fn_copy32_41
.org 0x3F0F
    ADJSP +4 ; ahn8_fs.c:2851      ADJSP +4
.org 0x3F11
    LDI16 RP0,0x0000 ; ahn8_fs.c:2852      LDI16 RP0,0x0000
.org 0x3F15
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:2853      STXI16 [RP3+10],RP0
.org 0x3F18
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2855      LDXI16 RP0,[RP3+10]
.org 0x3F1B
    LDI16 RP1,0x0007 ; ahn8_fs.c:2856      LDI16 RP1,0x0007
.org 0x3F1F
    CMP16 RP0,RP1 ; ahn8_fs.c:2857      CMP16 RP0,RP1
.org 0x3F21
    BLO +3 ; ahn8_fs.c:2858      BLO +3
.org 0x3F23
    JMP 0x3F3E ; ahn8_fs.c:2859      JMP L_342
.org 0x3F26
    MOV16 RP0,RP3 ; ahn8_fs.c:2860      MOV16 RP0,RP3
.org 0x3F28
    PUSH16 RP0 ; ahn8_fs.c:2861      PUSH16 RP0
.org 0x3F2A
    CALL 0x3B02 ; ahn8_fs.c:2862      CALL fn_shr32_47
.org 0x3F2D
    ADJSP +2 ; ahn8_fs.c:2863      ADJSP +2
.org 0x3F2F
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2865      LDXI16 RP0,[RP3+10]
.org 0x3F32
    MOV16 RP2,RP0 ; ahn8_fs.c:2866      MOV16 RP2,RP0
.org 0x3F34
    INC16 RP0 ; ahn8_fs.c:2867      INC16 RP0
.org 0x3F36
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:2868      STXI16 [RP3+10],RP0
.org 0x3F39
    MOV16 RP0,RP2 ; ahn8_fs.c:2869      MOV16 RP0,RP2
.org 0x3F3B
    JMP 0x3F18 ; ahn8_fs.c:2870      JMP L_340
.org 0x3F3E
    MOV16 RP0,RP3 ; ahn8_fs.c:2874      MOV16 RP0,RP3
.org 0x3F40
    PUSH16 RP0 ; ahn8_fs.c:2875      PUSH16 RP0
.org 0x3F42
    LDI16 RP0,0x8342 ; ahn8_fs.c:2876      LDI16 RP0,g_fat_size_524
.org 0x3F46
    PUSH16 RP0 ; ahn8_fs.c:2877      PUSH16 RP0
.org 0x3F48
    CALL 0x3828 ; ahn8_fs.c:2878      CALL fn_lt32_43
.org 0x3F4B
    ADJSP +4 ; ahn8_fs.c:2879      ADJSP +4
.org 0x3F4D
    OR R0,R1 ; ahn8_fs.c:2880      OR R0,R1
.org 0x3F4F
    LDI16 RP0,0x0000 ; ahn8_fs.c:2881      LDI16 RP0,0
.org 0x3F53
    BNE +2 ; ahn8_fs.c:2882      BNE +2
.org 0x3F55
    INC16 RP0 ; ahn8_fs.c:2883      INC16 RP0
.org 0x3F57
    OR R0,R1 ; ahn8_fs.c:2884      OR R0,R1
.org 0x3F59
    BEQ +3 ; ahn8_fs.c:2885      BEQ +3
.org 0x3F5B
    JMP 0x3F7E ; ahn8_fs.c:2886      JMP L_345
.org 0x3F5E
    MOV16 RP0,RP3 ; ahn8_fs.c:2887      MOV16 RP0,RP3
.org 0x3F60
    PUSH16 RP0 ; ahn8_fs.c:2888      PUSH16 RP0
.org 0x3F62
    LDI16 RP0,0x833E ; ahn8_fs.c:2889      LDI16 RP0,g_fat_start_520
.org 0x3F66
    PUSH16 RP0 ; ahn8_fs.c:2890      PUSH16 RP0
.org 0x3F68
    MOV16 RP0,RP3 ; ahn8_fs.c:2891      MOV16 RP0,RP3
.org 0x3F6A
    PUSH16 RP0 ; ahn8_fs.c:2892      PUSH16 RP0
.org 0x3F6C
    CALL 0x38BD ; ahn8_fs.c:2893      CALL fn_add32_44
.org 0x3F6F
    ADJSP +6 ; ahn8_fs.c:2894      ADJSP +6
.org 0x3F71
    OR R0,R1 ; ahn8_fs.c:2895      OR R0,R1
.org 0x3F73
    LDI16 RP0,0x0000 ; ahn8_fs.c:2896      LDI16 RP0,0
.org 0x3F77
    BEQ +2 ; ahn8_fs.c:2897      BEQ +2
.org 0x3F79
    INC16 RP0 ; ahn8_fs.c:2898      INC16 RP0
.org 0x3F7B
    JMP 0x3F82 ; ahn8_fs.c:2899      JMP L_346
.org 0x3F7E
    LDI16 RP0,0x0001 ; ahn8_fs.c:2901      LDI16 RP0,1
.org 0x3F82
    OR R0,R1 ; ahn8_fs.c:2903      OR R0,R1
.org 0x3F84
    BNE +3 ; ahn8_fs.c:2904      BNE +3
.org 0x3F86
    JMP 0x3F90 ; ahn8_fs.c:2905      JMP L_343
.org 0x3F89
    LDI16 RP0,0x0102 ; ahn8_fs.c:2906      LDI16 RP0,0x0102
.org 0x3F8D
    JMP 0x40D4 ; ahn8_fs.c:2907      JMP L_329
.org 0x3F90
    MOV16 RP0,RP3 ; ahn8_fs.c:2910      MOV16 RP0,RP3
.org 0x3F92
    PUSH16 RP0 ; ahn8_fs.c:2911      PUSH16 RP0
.org 0x3F94
    CALL 0x3C14 ; ahn8_fs.c:2912      CALL fn_block_49
.org 0x3F97
    ADJSP +2 ; ahn8_fs.c:2913      ADJSP +2
.org 0x3F99
    STXI16 [RP3+12],RP0 ; ahn8_fs.c:2914      STXI16 [RP3+12],RP0
.org 0x3F9C
    LDXI16 RP0,[RP3+12] ; ahn8_fs.c:2915      LDXI16 RP0,[RP3+12]
.org 0x3F9F
    OR R0,R1 ; ahn8_fs.c:2916      OR R0,R1
.org 0x3FA1
    BNE +3 ; ahn8_fs.c:2917      BNE +3
.org 0x3FA3
    JMP 0x3FAC ; ahn8_fs.c:2918      JMP L_347
.org 0x3FA6
    LDXI16 RP0,[RP3+12] ; ahn8_fs.c:2919      LDXI16 RP0,[RP3+12]
.org 0x3FA9
    JMP 0x40D4 ; ahn8_fs.c:2920      JMP L_329
.org 0x3FAC
    LDI16 RP0,0x0004 ; ahn8_fs.c:2923      LDI16 RP0,4
.org 0x3FB0
    ADD16 RP0,RP3 ; ahn8_fs.c:2924      ADD16 RP0,RP3
.org 0x3FB2
    PUSH16 RP0 ; ahn8_fs.c:2925      PUSH16 RP0
.org 0x3FB4
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:2926      LDXI16 RP0,[RP3+8]
.org 0x3FB7
    PUSH16 RP0 ; ahn8_fs.c:2927      PUSH16 RP0
.org 0x3FB9
    CALL 0x36B9 ; ahn8_fs.c:2928      CALL fn_read32_39
.org 0x3FBC
    ADJSP +4 ; ahn8_fs.c:2929      ADJSP +4
.org 0x3FBE
    LDI16 RP0,0x0004 ; ahn8_fs.c:2930      LDI16 RP0,4
.org 0x3FC2
    ADD16 RP0,RP3 ; ahn8_fs.c:2931      ADD16 RP0,RP3
.org 0x3FC4
    LDI16 RP1,0x0002 ; ahn8_fs.c:2932      LDI16 RP1,2
.org 0x3FC8
    ADD16 RP0,RP1 ; ahn8_fs.c:2933      ADD16 RP0,RP1
.org 0x3FCA
    PUSH16 RP0 ; ahn8_fs.c:2934      PUSH16 RP0
.org 0x3FCC
    LDI16 RP0,0x0004 ; ahn8_fs.c:2935      LDI16 RP0,4
.org 0x3FD0
    ADD16 RP0,RP3 ; ahn8_fs.c:2936      ADD16 RP0,RP3
.org 0x3FD2
    LDI16 RP1,0x0002 ; ahn8_fs.c:2937      LDI16 RP1,2
.org 0x3FD6
    ADD16 RP0,RP1 ; ahn8_fs.c:2938      ADD16 RP0,RP1
.org 0x3FD8
    LDX16 RP0,[RP0] ; ahn8_fs.c:2939      LDX16 RP0,[RP0]
.org 0x3FDA
    LDI16 RP1,0x0FFF ; ahn8_fs.c:2940      LDI16 RP1,0x0FFF
.org 0x3FDE
    AND R0,R2 ; ahn8_fs.c:2941      AND R0,R2
.org 0x3FE0
    AND R1,R3 ; ahn8_fs.c:2942      AND R1,R3
.org 0x3FE2
    POP16 RP1 ; ahn8_fs.c:2943      POP16 RP1
.org 0x3FE4
    STX16 [RP1],RP0 ; ahn8_fs.c:2944      STX16 [RP1],RP0
.org 0x3FE6
    LDI16 RP0,0x0004 ; ahn8_fs.c:2946      LDI16 RP0,4
.org 0x3FEA
    ADD16 RP0,RP3 ; ahn8_fs.c:2947      ADD16 RP0,RP3
.org 0x3FEC
    LDI16 RP1,0x0002 ; ahn8_fs.c:2948      LDI16 RP1,2
.org 0x3FF0
    ADD16 RP0,RP1 ; ahn8_fs.c:2949      ADD16 RP0,RP1
.org 0x3FF2
    LDX16 RP0,[RP0] ; ahn8_fs.c:2950      LDX16 RP0,[RP0]
.org 0x3FF4
    LDI16 RP1,0x0FFF ; ahn8_fs.c:2951      LDI16 RP1,0x0FFF
.org 0x3FF8
    CMP16 RP0,RP1 ; ahn8_fs.c:2952      CMP16 RP0,RP1
.org 0x3FFA
    BEQ +3 ; ahn8_fs.c:2953      BEQ +3
.org 0x3FFC
    JMP 0x4024 ; ahn8_fs.c:2954      JMP L_351
.org 0x3FFF
    LDI16 RP0,0x0004 ; ahn8_fs.c:2955      LDI16 RP0,4
.org 0x4003
    ADD16 RP0,RP3 ; ahn8_fs.c:2956      ADD16 RP0,RP3
.org 0x4005
    LDX16 RP0,[RP0] ; ahn8_fs.c:2957      LDX16 RP0,[RP0]
.org 0x4007
    LDI16 RP1,0xFFF8 ; ahn8_fs.c:2958      LDI16 RP1,0xFFF8
.org 0x400B
    CMP16 RP0,RP1 ; ahn8_fs.c:2959      CMP16 RP0,RP1
.org 0x400D
    LDI16 RP0,0x0001 ; ahn8_fs.c:2960      LDI16 RP0,1
.org 0x4011
    BHS +4 ; ahn8_fs.c:2961      BHS +4
.org 0x4013
    LDI16 RP0,0x0000 ; ahn8_fs.c:2962      LDI16 RP0,0
.org 0x4017
    OR R0,R1 ; ahn8_fs.c:2963      OR R0,R1
.org 0x4019
    LDI16 RP0,0x0000 ; ahn8_fs.c:2964      LDI16 RP0,0
.org 0x401D
    BEQ +2 ; ahn8_fs.c:2965      BEQ +2
.org 0x401F
    INC16 RP0 ; ahn8_fs.c:2966      INC16 RP0
.org 0x4021
    JMP 0x4028 ; ahn8_fs.c:2967      JMP L_352
.org 0x4024
    LDI16 RP0,0x0000 ; ahn8_fs.c:2969      LDI16 RP0,0
.org 0x4028
    OR R0,R1 ; ahn8_fs.c:2971      OR R0,R1
.org 0x402A
    BNE +3 ; ahn8_fs.c:2972      BNE +3
.org 0x402C
    JMP 0x4036 ; ahn8_fs.c:2973      JMP L_349
.org 0x402F
    LDI16 RP0,0x0100 ; ahn8_fs.c:2974      LDI16 RP0,0x0100
.org 0x4033
    JMP 0x40D4 ; ahn8_fs.c:2975      JMP L_329
.org 0x4036
    LDI16 RP0,0x0004 ; ahn8_fs.c:2978      LDI16 RP0,4
.org 0x403A
    ADD16 RP0,RP3 ; ahn8_fs.c:2979      ADD16 RP0,RP3
.org 0x403C
    PUSH16 RP0 ; ahn8_fs.c:2980      PUSH16 RP0
.org 0x403E
    CALL 0x3CD2 ; ahn8_fs.c:2981      CALL fn_legal_cluster_50
.org 0x4041
    ADJSP +2 ; ahn8_fs.c:2982      ADJSP +2
.org 0x4043
    OR R0,R1 ; ahn8_fs.c:2983      OR R0,R1
.org 0x4045
    LDI16 RP0,0x0000 ; ahn8_fs.c:2984      LDI16 RP0,0
.org 0x4049
    BNE +2 ; ahn8_fs.c:2985      BNE +2
.org 0x404B
    INC16 RP0 ; ahn8_fs.c:2986      INC16 RP0
.org 0x404D
    OR R0,R1 ; ahn8_fs.c:2987      OR R0,R1
.org 0x404F
    BEQ +3 ; ahn8_fs.c:2988      BEQ +3
.org 0x4051
    JMP 0x4074 ; ahn8_fs.c:2989      JMP L_355
.org 0x4054
    LDI16 RP0,0x0004 ; ahn8_fs.c:2990      LDI16 RP0,4
.org 0x4058
    ADD16 RP0,RP3 ; ahn8_fs.c:2991      ADD16 RP0,RP3
.org 0x405A
    PUSH16 RP0 ; ahn8_fs.c:2992      PUSH16 RP0
.org 0x405C
    LDI16 RP0,0x8356 ; ahn8_fs.c:2993      LDI16 RP0,g_current_544
.org 0x4060
    PUSH16 RP0 ; ahn8_fs.c:2994      PUSH16 RP0
.org 0x4062
    CALL 0x37AD ; ahn8_fs.c:2995      CALL fn_eq32_42
.org 0x4065
    ADJSP +4 ; ahn8_fs.c:2996      ADJSP +4
.org 0x4067
    OR R0,R1 ; ahn8_fs.c:2997      OR R0,R1
.org 0x4069
    LDI16 RP0,0x0000 ; ahn8_fs.c:2998      LDI16 RP0,0
.org 0x406D
    BEQ +2 ; ahn8_fs.c:2999      BEQ +2
.org 0x406F
    INC16 RP0 ; ahn8_fs.c:3000      INC16 RP0
.org 0x4071
    JMP 0x4078 ; ahn8_fs.c:3001      JMP L_356
.org 0x4074
    LDI16 RP0,0x0001 ; ahn8_fs.c:3003      LDI16 RP0,1
.org 0x4078
    OR R0,R1 ; ahn8_fs.c:3005      OR R0,R1
.org 0x407A
    BNE +3 ; ahn8_fs.c:3006      BNE +3
.org 0x407C
    JMP 0x4086 ; ahn8_fs.c:3007      JMP L_353
.org 0x407F
    LDI16 RP0,0x0102 ; ahn8_fs.c:3008      LDI16 RP0,0x0102
.org 0x4083
    JMP 0x40D4 ; ahn8_fs.c:3009      JMP L_329
.org 0x4086
    LD16 RP0,[0x8366] ; ahn8_fs.c:3012      LD16 RP0,[g_chain_left_560]
.org 0x408A
    LDI16 RP1,0x0000 ; ahn8_fs.c:3013      LDI16 RP1,0x0000
.org 0x408E
    CMP16 RP0,RP1 ; ahn8_fs.c:3014      CMP16 RP0,RP1
.org 0x4090
    BEQ +3 ; ahn8_fs.c:3015      BEQ +3
.org 0x4092
    JMP 0x409C ; ahn8_fs.c:3016      JMP L_357
.org 0x4095
    LDI16 RP0,0x0104 ; ahn8_fs.c:3017      LDI16 RP0,0x0104
.org 0x4099
    JMP 0x40D4 ; ahn8_fs.c:3018      JMP L_329
.org 0x409C
    LD16 RP0,[0x8366] ; ahn8_fs.c:3021      LD16 RP0,[g_chain_left_560]
.org 0x40A0
    DEC16 RP0 ; ahn8_fs.c:3022      DEC16 RP0
.org 0x40A2
    ST16 [0x8366],RP0 ; ahn8_fs.c:3023      ST16 [g_chain_left_560+0],RP0
.org 0x40A6
    LDI16 RP0,0x8356 ; ahn8_fs.c:3025      LDI16 RP0,g_current_544
.org 0x40AA
    PUSH16 RP0 ; ahn8_fs.c:3026      PUSH16 RP0
.org 0x40AC
    LDI16 RP0,0x0004 ; ahn8_fs.c:3027      LDI16 RP0,4
.org 0x40B0
    ADD16 RP0,RP3 ; ahn8_fs.c:3028      ADD16 RP0,RP3
.org 0x40B2
    PUSH16 RP0 ; ahn8_fs.c:3029      PUSH16 RP0
.org 0x40B4
    CALL 0x375D ; ahn8_fs.c:3030      CALL fn_copy32_41
.org 0x40B7
    ADJSP +4 ; ahn8_fs.c:3031      ADJSP +4
.org 0x40B9
    LDI16 RP0,0x0000 ; ahn8_fs.c:3032      LDI16 RP0,0x0000
.org 0x40BD
    ST16 [0x8362],RP0 ; ahn8_fs.c:3033      ST16 [g_within_556+0],RP0
.org 0x40C1
    LDI16 RP0,0x0000 ; ahn8_fs.c:3034      LDI16 RP0,0x0000
.org 0x40C5
    ST16 [0x8364],RP0 ; ahn8_fs.c:3035      ST16 [g_offset_558+0],RP0
.org 0x40C9
    LDI16 RP0,0x0000 ; ahn8_fs.c:3036      LDI16 RP0,0x0000
.org 0x40CD
    JMP 0x40D4 ; ahn8_fs.c:3037      JMP L_329
.org 0x40D0
    LDI16 RP0,0x0000 ; ahn8_fs.c:3039      LDI16 RP0,0
.org 0x40D4
    LDI16 RP1,0x000E ; ahn8_fs.c:3041      LDI16 RP1,14
.org 0x40D8
    ADD16 RP3,RP1 ; ahn8_fs.c:3042      ADD16 RP3,RP1
.org 0x40DA
    RET ; ahn8_fs.c:3043      RET
.org 0x40DB
    LDI16 RP1,0x0008 ; ahn8_fs.c:3047      LDI16 RP1,8
.org 0x40DF
    SUB16 RP3,RP1 ; ahn8_fs.c:3048      SUB16 RP3,RP1
.org 0x40E1
    LDI16 RP1,0xA000 ; ahn8_fs.c:3049      LDI16 RP1,0xA000
.org 0x40E5
    CMP16 RP3,RP1 ; ahn8_fs.c:3050      CMP16 RP3,RP1
.org 0x40E7
    BHS +3 ; ahn8_fs.c:3051      BHS +3
.org 0x40E9
    JMP 0x4218 ; ahn8_fs.c:3052      JMP __frame_fault
.org 0x40EC
    LD16 RP0,[0x8364] ; ahn8_fs.c:3057      LD16 RP0,[g_offset_558]
.org 0x40F0
    LDI16 RP1,0x0200 ; ahn8_fs.c:3058      LDI16 RP1,0x0200
.org 0x40F4
    CMP16 RP0,RP1 ; ahn8_fs.c:3059      CMP16 RP0,RP1
.org 0x40F6
    BEQ +3 ; ahn8_fs.c:3060      BEQ +3
.org 0x40F8
    JMP 0x4132 ; ahn8_fs.c:3061      JMP L_364
.org 0x40FB
    LDI16 RP0,0x0000 ; ahn8_fs.c:3063      LDI16 RP0,0x0000
.org 0x40FF
    ST16 [0x8364],RP0 ; ahn8_fs.c:3064      ST16 [g_offset_558+0],RP0
.org 0x4103
    LD16 RP0,[0x8362] ; ahn8_fs.c:3065      LD16 RP0,[g_within_556]
.org 0x4107
    INC16 RP0 ; ahn8_fs.c:3066      INC16 RP0
.org 0x4109
    ST16 [0x8362],RP0 ; ahn8_fs.c:3067      ST16 [g_within_556+0],RP0
.org 0x410D
    LD16 RP0,[0x8362] ; ahn8_fs.c:3069      LD16 RP0,[g_within_556]
.org 0x4111
    LD16 RP1,[0x835E] ; ahn8_fs.c:3070      LD16 RP1,[g_spc_552]
.org 0x4115
    CMP16 RP0,RP1 ; ahn8_fs.c:3071      CMP16 RP0,RP1
.org 0x4117
    BHS +3 ; ahn8_fs.c:3072      BHS +3
.org 0x4119
    JMP 0x4132 ; ahn8_fs.c:3073      JMP L_367
.org 0x411C
    CALL 0x3EB5 ; ahn8_fs.c:3074      CALL fn_next_cluster_52
.org 0x411F
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:3075      STXI16 [RP3+4],RP0
.org 0x4122
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:3076      LDXI16 RP0,[RP3+4]
.org 0x4125
    OR R0,R1 ; ahn8_fs.c:3077      OR R0,R1
.org 0x4127
    BNE +3 ; ahn8_fs.c:3078      BNE +3
.org 0x4129
    JMP 0x4132 ; ahn8_fs.c:3079      JMP L_370
.org 0x412C
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:3080      LDXI16 RP0,[RP3+4]
.org 0x412F
    JMP 0x415E ; ahn8_fs.c:3081      JMP L_359
.org 0x4132
    MOV16 RP0,RP3 ; ahn8_fs.c:3088      MOV16 RP0,RP3
.org 0x4134
    PUSH16 RP0 ; ahn8_fs.c:3089      PUSH16 RP0
.org 0x4136
    CALL 0x3D78 ; ahn8_fs.c:3090      CALL fn_first_sector_51
.org 0x4139
    ADJSP +2 ; ahn8_fs.c:3091      ADJSP +2
.org 0x413B
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:3092      STXI16 [RP3+4],RP0
.org 0x413E
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:3093      LDXI16 RP0,[RP3+4]
.org 0x4141
    OR R0,R1 ; ahn8_fs.c:3094      OR R0,R1
.org 0x4143
    BNE +3 ; ahn8_fs.c:3095      BNE +3
.org 0x4145
    JMP 0x414E ; ahn8_fs.c:3096      JMP L_372
.org 0x4148
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:3097      LDXI16 RP0,[RP3+4]
.org 0x414B
    JMP 0x415E ; ahn8_fs.c:3098      JMP L_359
.org 0x414E
    MOV16 RP0,RP3 ; ahn8_fs.c:3101      MOV16 RP0,RP3
.org 0x4150
    PUSH16 RP0 ; ahn8_fs.c:3102      PUSH16 RP0
.org 0x4152
    CALL 0x3C14 ; ahn8_fs.c:3103      CALL fn_block_49
.org 0x4155
    ADJSP +2 ; ahn8_fs.c:3104      ADJSP +2
.org 0x4157
    JMP 0x415E ; ahn8_fs.c:3105      JMP L_359
.org 0x415A
    LDI16 RP0,0x0000 ; ahn8_fs.c:3107      LDI16 RP0,0
.org 0x415E
    LDI16 RP1,0x0008 ; ahn8_fs.c:3109      LDI16 RP1,8
.org 0x4162
    ADD16 RP3,RP1 ; ahn8_fs.c:3110      ADD16 RP3,RP1
.org 0x4164
    RET ; ahn8_fs.c:3111      RET
.org 0x4165
    LDI16 RP1,0x000C ; ahn8_fs.c:3115      LDI16 RP1,12
.org 0x4169
    SUB16 RP3,RP1 ; ahn8_fs.c:3116      SUB16 RP3,RP1
.org 0x416B
    LDI16 RP1,0xA000 ; ahn8_fs.c:3117      LDI16 RP1,0xA000
.org 0x416F
    CMP16 RP3,RP1 ; ahn8_fs.c:3118      CMP16 RP3,RP1
.org 0x4171
    BHS +3 ; ahn8_fs.c:3119      BHS +3
.org 0x4173
    JMP 0x4218 ; ahn8_fs.c:3120      JMP __frame_fault
.org 0x4176
    LDS16 RP0,[SP+6] ; ahn8_fs.c:3121      LDS16 RP0,[SP+6]
.org 0x4179
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:3122      STXI16 [RP3+0],RP0
.org 0x417C
    LDS16 RP0,[SP+4] ; ahn8_fs.c:3123      LDS16 RP0,[SP+4]
.org 0x417F
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:3124      STXI16 [RP3+2],RP0
.org 0x4182
    LDS16 RP0,[SP+2] ; ahn8_fs.c:3125      LDS16 RP0,[SP+2]
.org 0x4185
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:3126      STXI16 [RP3+4],RP0
.org 0x4188
    LD R0,[0x8368] ; ahn8_fs.c:3129      LD R0,[g_mounted_562]
.org 0x418C
    LDI R1,0x00 ; ahn8_fs.c:3130      LDI R1,0
.org 0x418F
    OR R0,R1 ; ahn8_fs.c:3131      OR R0,R1
.org 0x4191
    LDI16 RP0,0x0000 ; ahn8_fs.c:3132      LDI16 RP0,0
.org 0x4195
    BNE +2 ; ahn8_fs.c:3133      BNE +2
.org 0x4197
    INC16 RP0 ; ahn8_fs.c:3134      INC16 RP0
.org 0x4199
    OR R0,R1 ; ahn8_fs.c:3135      OR R0,R1
.org 0x419B
    BNE +3 ; ahn8_fs.c:3136      BNE +3
.org 0x419D
    JMP 0x41A7 ; ahn8_fs.c:3137      JMP L_377
.org 0x41A0
    LDI16 RP0,0x0103 ; ahn8_fs.c:3138      LDI16 RP0,0x0103
.org 0x41A4
    JMP 0x4211 ; ahn8_fs.c:3139      JMP L_374
.org 0x41A7
    LDI16 RP0,0x8356 ; ahn8_fs.c:3142      LDI16 RP0,g_current_544
.org 0x41AB
    PUSH16 RP0 ; ahn8_fs.c:3143      PUSH16 RP0
.org 0x41AD
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:3144      LDXI16 RP0,[RP3+0]
.org 0x41B0
    PUSH16 RP0 ; ahn8_fs.c:3145      PUSH16 RP0
.org 0x41B2
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:3146      LDXI16 RP0,[RP3+2]
.org 0x41B5
    PUSH16 RP0 ; ahn8_fs.c:3147      PUSH16 RP0
.org 0x41B7
    CALL 0x3711 ; ahn8_fs.c:3148      CALL fn_set32_40
.org 0x41BA
    ADJSP +6 ; ahn8_fs.c:3149      ADJSP +6
.org 0x41BC
    LDI16 RP0,0x8356 ; ahn8_fs.c:3151      LDI16 RP0,g_current_544
.org 0x41C0
    PUSH16 RP0 ; ahn8_fs.c:3152      PUSH16 RP0
.org 0x41C2
    CALL 0x3CD2 ; ahn8_fs.c:3153      CALL fn_legal_cluster_50
.org 0x41C5
    ADJSP +2 ; ahn8_fs.c:3154      ADJSP +2
.org 0x41C7
    OR R0,R1 ; ahn8_fs.c:3155      OR R0,R1
.org 0x41C9
    LDI16 RP0,0x0000 ; ahn8_fs.c:3156      LDI16 RP0,0
.org 0x41CD
    BNE +2 ; ahn8_fs.c:3157      BNE +2
.org 0x41CF
    INC16 RP0 ; ahn8_fs.c:3158      INC16 RP0
.org 0x41D1
    OR R0,R1 ; ahn8_fs.c:3159      OR R0,R1
.org 0x41D3
    BNE +3 ; ahn8_fs.c:3160      BNE +3
.org 0x41D5
    JMP 0x41E7 ; ahn8_fs.c:3161      JMP L_379
.org 0x41D8
    LDI16 RP0,0x0000 ; ahn8_fs.c:3162      LDI16 RP0,0x0000
.org 0x41DC
    ST16 [0x8360],RP0 ; ahn8_fs.c:3163      ST16 [g_mode_554+0],RP0
.org 0x41E0
    LDI16 RP0,0x0102 ; ahn8_fs.c:3164      LDI16 RP0,0x0102
.org 0x41E4
    JMP 0x4211 ; ahn8_fs.c:3165      JMP L_374
.org 0x41E7
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:3169      LDXI16 RP0,[RP3+4]
.org 0x41EA
    ST16 [0x8360],RP0 ; ahn8_fs.c:3170      ST16 [g_mode_554+0],RP0
.org 0x41EE
    LDI16 RP0,0x0000 ; ahn8_fs.c:3171      LDI16 RP0,0x0000
.org 0x41F2
    ST16 [0x8362],RP0 ; ahn8_fs.c:3172      ST16 [g_within_556+0],RP0
.org 0x41F6
    LDI16 RP0,0x0000 ; ahn8_fs.c:3173      LDI16 RP0,0x0000
.org 0x41FA
    ST16 [0x8364],RP0 ; ahn8_fs.c:3174      ST16 [g_offset_558+0],RP0
.org 0x41FE
    LDI16 RP0,0x0FFF ; ahn8_fs.c:3175      LDI16 RP0,0x0FFF
.org 0x4202
    ST16 [0x8366],RP0 ; ahn8_fs.c:3176      ST16 [g_chain_left_560+0],RP0
.org 0x4206
    LDI16 RP0,0x0000 ; ahn8_fs.c:3177      LDI16 RP0,0x0000
.org 0x420A
    JMP 0x4211 ; ahn8_fs.c:3178      JMP L_374
.org 0x420D
    LDI16 RP0,0x0000 ; ahn8_fs.c:3180      LDI16 RP0,0
.org 0x4211
    LDI16 RP1,0x000C ; ahn8_fs.c:3182      LDI16 RP1,12
.org 0x4215
    ADD16 RP3,RP1 ; ahn8_fs.c:3183      ADD16 RP3,RP1
.org 0x4217
    RET ; ahn8_fs.c:3184      RET
.org 0x4218
    HALT ; ahn8_fs.c:3186      HALT
.org 0x4219
    JR -3 ; ahn8_fs.c:3187      JR __frame_fault
.org 0x421B
    RET ; ahn8_exec.c:16      RET
.org 0x421C
    LDI16 RP1,0x0014 ; ahn8_exec.c:20      LDI16 RP1,20
.org 0x4220
    SUB16 RP3,RP1 ; ahn8_exec.c:21      SUB16 RP3,RP1
.org 0x4222
    LDI16 RP1,0xA000 ; ahn8_exec.c:22      LDI16 RP1,0xA000
.org 0x4226
    CMP16 RP3,RP1 ; ahn8_exec.c:23      CMP16 RP3,RP1
.org 0x4228
    BHS +3 ; ahn8_exec.c:24      BHS +3
.org 0x422A
    JMP 0x47A7 ; ahn8_exec.c:25      JMP __frame_fault
.org 0x422D
    LDS16 RP0,[SP+2] ; ahn8_exec.c:26      LDS16 RP0,[SP+2]
.org 0x4230
    STXI16 [RP3+0],RP0 ; ahn8_exec.c:27      STXI16 [RP3+0],RP0
.org 0x4233
    LDI16 RP0,0x0000 ; ahn8_exec.c:36      LDI16 RP0,0x0000
.org 0x4237
    STXI16 [RP3+14],RP0 ; ahn8_exec.c:37      STXI16 [RP3+14],RP0
.org 0x423A
    CALL 0x0F88 ; ahn8_exec.c:42      CALL c_61686E385F62696F735F76657273696F6E
.org 0x423D
    LDI16 RP1,0x0101 ; ahn8_exec.c:43      LDI16 RP1,0x0101
.org 0x4241
    CMP16 RP0,RP1 ; ahn8_exec.c:44      CMP16 RP0,RP1
.org 0x4243
    BLO +3 ; ahn8_exec.c:45      BLO +3
.org 0x4245
    JMP 0x424F ; ahn8_exec.c:46      JMP L_13
.org 0x4248
    LDI16 RP0,0x0105 ; ahn8_exec.c:47      LDI16 RP0,0x0105
.org 0x424C
    JMP 0x473C ; ahn8_exec.c:48      JMP L_1
.org 0x424F
    LDXI16 RP0,[RP3+0] ; ahn8_exec.c:51      LDXI16 RP0,[RP3+0]
.org 0x4252
    LDI16 RP1,0x0014 ; ahn8_exec.c:52      LDI16 RP1,20
.org 0x4256
    ADD16 RP0,RP1 ; ahn8_exec.c:53      ADD16 RP0,RP1
.org 0x4258
    LDX16 RP0,[RP0] ; ahn8_exec.c:54      LDX16 RP0,[RP0]
.org 0x425A
    OR R0,R1 ; ahn8_exec.c:55      OR R0,R1
.org 0x425C
    BEQ +3 ; ahn8_exec.c:56      BEQ +3
.org 0x425E
    JMP 0x4289 ; ahn8_exec.c:57      JMP L_19
.org 0x4261
    LDXI16 RP0,[RP3+0] ; ahn8_exec.c:58      LDXI16 RP0,[RP3+0]
.org 0x4264
    LDI16 RP1,0x0012 ; ahn8_exec.c:59      LDI16 RP1,18
.org 0x4268
    ADD16 RP0,RP1 ; ahn8_exec.c:60      ADD16 RP0,RP1
.org 0x426A
    LDX16 RP0,[RP0] ; ahn8_exec.c:61      LDX16 RP0,[RP0]
.org 0x426C
    LDI16 RP1,0x0011 ; ahn8_exec.c:62      LDI16 RP1,0x0011
.org 0x4270
    CMP16 RP0,RP1 ; ahn8_exec.c:63      CMP16 RP0,RP1
.org 0x4272
    LDI16 RP0,0x0001 ; ahn8_exec.c:64      LDI16 RP0,1
.org 0x4276
    BLO +4 ; ahn8_exec.c:65      BLO +4
.org 0x4278
    LDI16 RP0,0x0000 ; ahn8_exec.c:66      LDI16 RP0,0
.org 0x427C
    OR R0,R1 ; ahn8_exec.c:67      OR R0,R1
.org 0x427E
    LDI16 RP0,0x0000 ; ahn8_exec.c:68      LDI16 RP0,0
.org 0x4282
    BEQ +2 ; ahn8_exec.c:69      BEQ +2
.org 0x4284
    INC16 RP0 ; ahn8_exec.c:70      INC16 RP0
.org 0x4286
    JMP 0x428D ; ahn8_exec.c:71      JMP L_20
.org 0x4289
    LDI16 RP0,0x0001 ; ahn8_exec.c:73      LDI16 RP0,1
.org 0x428D
    OR R0,R1 ; ahn8_exec.c:75      OR R0,R1
.org 0x428F
    BEQ +3 ; ahn8_exec.c:76      BEQ +3
.org 0x4291
    JMP 0x42BC ; ahn8_exec.c:77      JMP L_17
.org 0x4294
    LDXI16 RP0,[RP3+0] ; ahn8_exec.c:78      LDXI16 RP0,[RP3+0]
.org 0x4297
    LDI16 RP1,0x0012 ; ahn8_exec.c:79      LDI16 RP1,18
.org 0x429B
    ADD16 RP0,RP1 ; ahn8_exec.c:80      ADD16 RP0,RP1
.org 0x429D
    LDX16 RP0,[RP0] ; ahn8_exec.c:81      LDX16 RP0,[RP0]
.org 0x429F
    LDI16 RP1,0x7010 ; ahn8_exec.c:82      LDI16 RP1,0x7010
.org 0x42A3
    CMP16 RP0,RP1 ; ahn8_exec.c:83      CMP16 RP0,RP1
.org 0x42A5
    LDI16 RP0,0x0001 ; ahn8_exec.c:84      LDI16 RP0,1
.org 0x42A9
    BHI +4 ; ahn8_exec.c:85      BHI +4
.org 0x42AB
    LDI16 RP0,0x0000 ; ahn8_exec.c:86      LDI16 RP0,0
.org 0x42AF
    OR R0,R1 ; ahn8_exec.c:87      OR R0,R1
.org 0x42B1
    LDI16 RP0,0x0000 ; ahn8_exec.c:88      LDI16 RP0,0
.org 0x42B5
    BEQ +2 ; ahn8_exec.c:89      BEQ +2
.org 0x42B7
    INC16 RP0 ; ahn8_exec.c:90      INC16 RP0
.org 0x42B9
    JMP 0x42C0 ; ahn8_exec.c:91      JMP L_18
.org 0x42BC
    LDI16 RP0,0x0001 ; ahn8_exec.c:93      LDI16 RP0,1
.org 0x42C0
    OR R0,R1 ; ahn8_exec.c:95      OR R0,R1
.org 0x42C2
    BNE +3 ; ahn8_exec.c:96      BNE +3
.org 0x42C4
    JMP 0x42CE ; ahn8_exec.c:97      JMP L_15
.org 0x42C7
    LDI16 RP0,0x0105 ; ahn8_exec.c:98      LDI16 RP0,0x0105
.org 0x42CB
    JMP 0x473C ; ahn8_exec.c:99      JMP L_1
.org 0x42CE
    LDXI16 RP0,[RP3+0] ; ahn8_exec.c:102      LDXI16 RP0,[RP3+0]
.org 0x42D1
    PUSH16 RP0 ; ahn8_exec.c:103      PUSH16 RP0
.org 0x42D3
    CALL 0x3250 ; ahn8_exec.c:104      CALL c_61686E385F66735F6F70656E
.org 0x42D6
    ADJSP +2 ; ahn8_exec.c:105      ADJSP +2
.org 0x42D8
    STXI16 [RP3+10],RP0 ; ahn8_exec.c:106      STXI16 [RP3+10],RP0
.org 0x42DB
    LDXI16 RP0,[RP3+10] ; ahn8_exec.c:107      LDXI16 RP0,[RP3+10]
.org 0x42DE
    OR R0,R1 ; ahn8_exec.c:108      OR R0,R1
.org 0x42E0
    BNE +3 ; ahn8_exec.c:109      BNE +3
.org 0x42E2
    JMP 0x42EB ; ahn8_exec.c:110      JMP L_21
.org 0x42E5
    LDXI16 RP0,[RP3+10] ; ahn8_exec.c:111      LDXI16 RP0,[RP3+10]
.org 0x42E8
    JMP 0x473C ; ahn8_exec.c:112      JMP L_1
.org 0x42EB
    LDI16 RP0,0x836A ; ahn8_exec.c:115      LDI16 RP0,g_chunk_0
.org 0x42EF
    PUSH16 RP0 ; ahn8_exec.c:116      PUSH16 RP0
.org 0x42F1
    LDI16 RP0,0x0010 ; ahn8_exec.c:117      LDI16 RP0,0x0010
.org 0x42F5
    PUSH16 RP0 ; ahn8_exec.c:118      PUSH16 RP0
.org 0x42F7
    LDI16 RP0,0x0008 ; ahn8_exec.c:119      LDI16 RP0,8
.org 0x42FB
    ADD16 RP0,RP3 ; ahn8_exec.c:120      ADD16 RP0,RP3
.org 0x42FD
    PUSH16 RP0 ; ahn8_exec.c:121      PUSH16 RP0
.org 0x42FF
    CALL 0x3356 ; ahn8_exec.c:122      CALL c_61686E385F66735F72656164
.org 0x4302
    ADJSP +6 ; ahn8_exec.c:123      ADJSP +6
.org 0x4304
    STXI16 [RP3+10],RP0 ; ahn8_exec.c:124      STXI16 [RP3+10],RP0
.org 0x4307
    LDXI16 RP0,[RP3+10] ; ahn8_exec.c:126      LDXI16 RP0,[RP3+10]
.org 0x430A
    OR R0,R1 ; ahn8_exec.c:127      OR R0,R1
.org 0x430C
    BEQ +3 ; ahn8_exec.c:128      BEQ +3
.org 0x430E
    JMP 0x4331 ; ahn8_exec.c:129      JMP L_25
.org 0x4311
    LDXI16 RP0,[RP3+8] ; ahn8_exec.c:130      LDXI16 RP0,[RP3+8]
.org 0x4314
    LDI16 RP1,0x0010 ; ahn8_exec.c:131      LDI16 RP1,0x0010
.org 0x4318
    CMP16 RP0,RP1 ; ahn8_exec.c:132      CMP16 RP0,RP1
.org 0x431A
    LDI16 RP0,0x0001 ; ahn8_exec.c:133      LDI16 RP0,1
.org 0x431E
    BNE +4 ; ahn8_exec.c:134      BNE +4
.org 0x4320
    LDI16 RP0,0x0000 ; ahn8_exec.c:135      LDI16 RP0,0
.org 0x4324
    OR R0,R1 ; ahn8_exec.c:136      OR R0,R1
.org 0x4326
    LDI16 RP0,0x0000 ; ahn8_exec.c:137      LDI16 RP0,0
.org 0x432A
    BEQ +2 ; ahn8_exec.c:138      BEQ +2
.org 0x432C
    INC16 RP0 ; ahn8_exec.c:139      INC16 RP0
.org 0x432E
    JMP 0x4335 ; ahn8_exec.c:140      JMP L_26
.org 0x4331
    LDI16 RP0,0x0001 ; ahn8_exec.c:142      LDI16 RP0,1
.org 0x4335
    OR R0,R1 ; ahn8_exec.c:144      OR R0,R1
.org 0x4337
    BNE +3 ; ahn8_exec.c:145      BNE +3
.org 0x4339
    JMP 0x4356 ; ahn8_exec.c:146      JMP L_23
.org 0x433C
    CALL 0x3626 ; ahn8_exec.c:147      CALL c_61686E385F66735F636C6F7365
.org 0x433F
    LDXI16 RP0,[RP3+10] ; ahn8_exec.c:148      LDXI16 RP0,[RP3+10]
.org 0x4342
    OR R0,R1 ; ahn8_exec.c:149      OR R0,R1
.org 0x4344
    BNE +3 ; ahn8_exec.c:150      BNE +3
.org 0x4346
    JMP 0x434F ; ahn8_exec.c:151      JMP L_28
.org 0x4349
    LDXI16 RP0,[RP3+10] ; ahn8_exec.c:152      LDXI16 RP0,[RP3+10]
.org 0x434C
    JMP 0x4353 ; ahn8_exec.c:153      JMP L_29
.org 0x434F
    LDI16 RP0,0x0105 ; ahn8_exec.c:155      LDI16 RP0,0x0105
.org 0x4353
    JMP 0x473C ; ahn8_exec.c:157      JMP L_1
.org 0x4356
    LDI16 RP0,0x836A ; ahn8_exec.c:161      LDI16 RP0,g_chunk_0
.org 0x435A
    LDX R0,[RP0] ; ahn8_exec.c:162      LDX R0,[RP0]
.org 0x435C
    LDI R1,0x00 ; ahn8_exec.c:163      LDI R1,0
.org 0x435F
    LDI16 RP1,0x0041 ; ahn8_exec.c:164      LDI16 RP1,0x0041
.org 0x4363
    CMP16 RP0,RP1 ; ahn8_exec.c:165      CMP16 RP0,RP1
.org 0x4365
    BEQ +3 ; ahn8_exec.c:166      BEQ +3
.org 0x4367
    JMP 0x4392 ; ahn8_exec.c:167      JMP L_48
.org 0x436A
    LDI16 RP0,0x836A ; ahn8_exec.c:168      LDI16 RP0,g_chunk_0
.org 0x436E
    INC16 RP0 ; ahn8_exec.c:169      INC16 RP0
.org 0x4370
    LDX R0,[RP0] ; ahn8_exec.c:170      LDX R0,[RP0]
.org 0x4372
    LDI R1,0x00 ; ahn8_exec.c:171      LDI R1,0
.org 0x4375
    LDI16 RP1,0x0038 ; ahn8_exec.c:172      LDI16 RP1,0x0038
.org 0x4379
    CMP16 RP0,RP1 ; ahn8_exec.c:173      CMP16 RP0,RP1
.org 0x437B
    LDI16 RP0,0x0001 ; ahn8_exec.c:174      LDI16 RP0,1
.org 0x437F
    BNE +4 ; ahn8_exec.c:175      BNE +4
.org 0x4381
    LDI16 RP0,0x0000 ; ahn8_exec.c:176      LDI16 RP0,0
.org 0x4385
    OR R0,R1 ; ahn8_exec.c:177      OR R0,R1
.org 0x4387
    LDI16 RP0,0x0000 ; ahn8_exec.c:178      LDI16 RP0,0
.org 0x438B
    BEQ +2 ; ahn8_exec.c:179      BEQ +2
.org 0x438D
    INC16 RP0 ; ahn8_exec.c:180      INC16 RP0
.org 0x438F
    JMP 0x4396 ; ahn8_exec.c:181      JMP L_49
.org 0x4392
    LDI16 RP0,0x0001 ; ahn8_exec.c:183      LDI16 RP0,1
.org 0x4396
    OR R0,R1 ; ahn8_exec.c:185      OR R0,R1
.org 0x4398
    BEQ +3 ; ahn8_exec.c:186      BEQ +3
.org 0x439A
    JMP 0x43C7 ; ahn8_exec.c:187      JMP L_46
.org 0x439D
    LDI16 RP0,0x836A ; ahn8_exec.c:188      LDI16 RP0,g_chunk_0
.org 0x43A1
    INC16 RP0 ; ahn8_exec.c:189      INC16 RP0
.org 0x43A3
    INC16 RP0 ; ahn8_exec.c:190      INC16 RP0
.org 0x43A5
    LDX R0,[RP0] ; ahn8_exec.c:191      LDX R0,[RP0]
.org 0x43A7
    LDI R1,0x00 ; ahn8_exec.c:192      LDI R1,0
.org 0x43AA
    LDI16 RP1,0x0058 ; ahn8_exec.c:193      LDI16 RP1,0x0058
.org 0x43AE
    CMP16 RP0,RP1 ; ahn8_exec.c:194      CMP16 RP0,RP1
.org 0x43B0
    LDI16 RP0,0x0001 ; ahn8_exec.c:195      LDI16 RP0,1
.org 0x43B4
    BNE +4 ; ahn8_exec.c:196      BNE +4
.org 0x43B6
    LDI16 RP0,0x0000 ; ahn8_exec.c:197      LDI16 RP0,0
.org 0x43BA
    OR R0,R1 ; ahn8_exec.c:198      OR R0,R1
.org 0x43BC
    LDI16 RP0,0x0000 ; ahn8_exec.c:199      LDI16 RP0,0
.org 0x43C0
    BEQ +2 ; ahn8_exec.c:200      BEQ +2
.org 0x43C2
    INC16 RP0 ; ahn8_exec.c:201      INC16 RP0
.org 0x43C4
    JMP 0x43CB ; ahn8_exec.c:202      JMP L_47
.org 0x43C7
    LDI16 RP0,0x0001 ; ahn8_exec.c:204      LDI16 RP0,1
.org 0x43CB
    OR R0,R1 ; ahn8_exec.c:206      OR R0,R1
.org 0x43CD
    BEQ +3 ; ahn8_exec.c:207      BEQ +3
.org 0x43CF
    JMP 0x43FE ; ahn8_exec.c:208      JMP L_44
.org 0x43D2
    LDI16 RP0,0x836A ; ahn8_exec.c:209      LDI16 RP0,g_chunk_0
.org 0x43D6
    LDI16 RP1,0x0003 ; ahn8_exec.c:210      LDI16 RP1,0x0003
.org 0x43DA
    ADD16 RP0,RP1 ; ahn8_exec.c:211      ADD16 RP0,RP1
.org 0x43DC
    LDX R0,[RP0] ; ahn8_exec.c:212      LDX R0,[RP0]
.org 0x43DE
    LDI R1,0x00 ; ahn8_exec.c:213      LDI R1,0
.org 0x43E1
    LDI16 RP1,0x0031 ; ahn8_exec.c:214      LDI16 RP1,0x0031
.org 0x43E5
    CMP16 RP0,RP1 ; ahn8_exec.c:215      CMP16 RP0,RP1
.org 0x43E7
    LDI16 RP0,0x0001 ; ahn8_exec.c:216      LDI16 RP0,1
.org 0x43EB
    BNE +4 ; ahn8_exec.c:217      BNE +4
.org 0x43ED
    LDI16 RP0,0x0000 ; ahn8_exec.c:218      LDI16 RP0,0
.org 0x43F1
    OR R0,R1 ; ahn8_exec.c:219      OR R0,R1
.org 0x43F3
    LDI16 RP0,0x0000 ; ahn8_exec.c:220      LDI16 RP0,0
.org 0x43F7
    BEQ +2 ; ahn8_exec.c:221      BEQ +2
.org 0x43F9
    INC16 RP0 ; ahn8_exec.c:222      INC16 RP0
.org 0x43FB
    JMP 0x4402 ; ahn8_exec.c:223      JMP L_45
.org 0x43FE
    LDI16 RP0,0x0001 ; ahn8_exec.c:225      LDI16 RP0,1
.org 0x4402
    OR R0,R1 ; ahn8_exec.c:227      OR R0,R1
.org 0x4404
    BEQ +3 ; ahn8_exec.c:228      BEQ +3
.org 0x4406
    JMP 0x4435 ; ahn8_exec.c:229      JMP L_42
.org 0x4409
    LDI16 RP0,0x836A ; ahn8_exec.c:230      LDI16 RP0,g_chunk_0
.org 0x440D
    LDI16 RP1,0x0004 ; ahn8_exec.c:231      LDI16 RP1,0x0004
.org 0x4411
    ADD16 RP0,RP1 ; ahn8_exec.c:232      ADD16 RP0,RP1
.org 0x4413
    LDX R0,[RP0] ; ahn8_exec.c:233      LDX R0,[RP0]
.org 0x4415
    LDI R1,0x00 ; ahn8_exec.c:234      LDI R1,0
.org 0x4418
    LDI16 RP1,0x0001 ; ahn8_exec.c:235      LDI16 RP1,0x0001
.org 0x441C
    CMP16 RP0,RP1 ; ahn8_exec.c:236      CMP16 RP0,RP1
.org 0x441E
    LDI16 RP0,0x0001 ; ahn8_exec.c:237      LDI16 RP0,1
.org 0x4422
    BNE +4 ; ahn8_exec.c:238      BNE +4
.org 0x4424
    LDI16 RP0,0x0000 ; ahn8_exec.c:239      LDI16 RP0,0
.org 0x4428
    OR R0,R1 ; ahn8_exec.c:240      OR R0,R1
.org 0x442A
    LDI16 RP0,0x0000 ; ahn8_exec.c:241      LDI16 RP0,0
.org 0x442E
    BEQ +2 ; ahn8_exec.c:242      BEQ +2
.org 0x4430
    INC16 RP0 ; ahn8_exec.c:243      INC16 RP0
.org 0x4432
    JMP 0x4439 ; ahn8_exec.c:244      JMP L_43
.org 0x4435
    LDI16 RP0,0x0001 ; ahn8_exec.c:246      LDI16 RP0,1
.org 0x4439
    OR R0,R1 ; ahn8_exec.c:248      OR R0,R1
.org 0x443B
    BEQ +3 ; ahn8_exec.c:249      BEQ +3
.org 0x443D
    JMP 0x446C ; ahn8_exec.c:250      JMP L_40
.org 0x4440
    LDI16 RP0,0x836A ; ahn8_exec.c:251      LDI16 RP0,g_chunk_0
.org 0x4444
    LDI16 RP1,0x0005 ; ahn8_exec.c:252      LDI16 RP1,0x0005
.org 0x4448
    ADD16 RP0,RP1 ; ahn8_exec.c:253      ADD16 RP0,RP1
.org 0x444A
    LDX R0,[RP0] ; ahn8_exec.c:254      LDX R0,[RP0]
.org 0x444C
    LDI R1,0x00 ; ahn8_exec.c:255      LDI R1,0
.org 0x444F
    LDI16 RP1,0x0001 ; ahn8_exec.c:256      LDI16 RP1,0x0001
.org 0x4453
    CMP16 RP0,RP1 ; ahn8_exec.c:257      CMP16 RP0,RP1
.org 0x4455
    LDI16 RP0,0x0001 ; ahn8_exec.c:258      LDI16 RP0,1
.org 0x4459
    BNE +4 ; ahn8_exec.c:259      BNE +4
.org 0x445B
    LDI16 RP0,0x0000 ; ahn8_exec.c:260      LDI16 RP0,0
.org 0x445F
    OR R0,R1 ; ahn8_exec.c:261      OR R0,R1
.org 0x4461
    LDI16 RP0,0x0000 ; ahn8_exec.c:262      LDI16 RP0,0
.org 0x4465
    BEQ +2 ; ahn8_exec.c:263      BEQ +2
.org 0x4467
    INC16 RP0 ; ahn8_exec.c:264      INC16 RP0
.org 0x4469
    JMP 0x4470 ; ahn8_exec.c:265      JMP L_41
.org 0x446C
    LDI16 RP0,0x0001 ; ahn8_exec.c:267      LDI16 RP0,1
.org 0x4470
    OR R0,R1 ; ahn8_exec.c:269      OR R0,R1
.org 0x4472
    BEQ +3 ; ahn8_exec.c:270      BEQ +3
.org 0x4474
    JMP 0x44A3 ; ahn8_exec.c:271      JMP L_38
.org 0x4477
    LDI16 RP0,0x836A ; ahn8_exec.c:272      LDI16 RP0,g_chunk_0
.org 0x447B
    LDI16 RP1,0x0006 ; ahn8_exec.c:273      LDI16 RP1,0x0006
.org 0x447F
    ADD16 RP0,RP1 ; ahn8_exec.c:274      ADD16 RP0,RP1
.org 0x4481
    LDX R0,[RP0] ; ahn8_exec.c:275      LDX R0,[RP0]
.org 0x4483
    LDI R1,0x00 ; ahn8_exec.c:276      LDI R1,0
.org 0x4486
    LDI16 RP1,0x0001 ; ahn8_exec.c:277      LDI16 RP1,0x0001
.org 0x448A
    CMP16 RP0,RP1 ; ahn8_exec.c:278      CMP16 RP0,RP1
.org 0x448C
    LDI16 RP0,0x0001 ; ahn8_exec.c:279      LDI16 RP0,1
.org 0x4490
    BGT +4 ; ahn8_exec.c:280      BGT +4
.org 0x4492
    LDI16 RP0,0x0000 ; ahn8_exec.c:281      LDI16 RP0,0
.org 0x4496
    OR R0,R1 ; ahn8_exec.c:282      OR R0,R1
.org 0x4498
    LDI16 RP0,0x0000 ; ahn8_exec.c:283      LDI16 RP0,0
.org 0x449C
    BEQ +2 ; ahn8_exec.c:284      BEQ +2
.org 0x449E
    INC16 RP0 ; ahn8_exec.c:285      INC16 RP0
.org 0x44A0
    JMP 0x44A7 ; ahn8_exec.c:286      JMP L_39
.org 0x44A3
    LDI16 RP0,0x0001 ; ahn8_exec.c:288      LDI16 RP0,1
.org 0x44A7
    OR R0,R1 ; ahn8_exec.c:290      OR R0,R1
.org 0x44A9
    BEQ +3 ; ahn8_exec.c:291      BEQ +3
.org 0x44AB
    JMP 0x44CA ; ahn8_exec.c:292      JMP L_36
.org 0x44AE
    LDI16 RP0,0x836A ; ahn8_exec.c:293      LDI16 RP0,g_chunk_0
.org 0x44B2
    LDI16 RP1,0x0007 ; ahn8_exec.c:294      LDI16 RP1,0x0007
.org 0x44B6
    ADD16 RP0,RP1 ; ahn8_exec.c:295      ADD16 RP0,RP1
.org 0x44B8
    LDX R0,[RP0] ; ahn8_exec.c:296      LDX R0,[RP0]
.org 0x44BA
    LDI R1,0x00 ; ahn8_exec.c:297      LDI R1,0
.org 0x44BD
    OR R0,R1 ; ahn8_exec.c:298      OR R0,R1
.org 0x44BF
    LDI16 RP0,0x0000 ; ahn8_exec.c:299      LDI16 RP0,0
.org 0x44C3
    BEQ +2 ; ahn8_exec.c:300      BEQ +2
.org 0x44C5
    INC16 RP0 ; ahn8_exec.c:301      INC16 RP0
.org 0x44C7
    JMP 0x44CE ; ahn8_exec.c:302      JMP L_37
.org 0x44CA
    LDI16 RP0,0x0001 ; ahn8_exec.c:304      LDI16 RP0,1
.org 0x44CE
    OR R0,R1 ; ahn8_exec.c:306      OR R0,R1
.org 0x44D0
    BEQ +3 ; ahn8_exec.c:307      BEQ +3
.org 0x44D2
    JMP 0x44FD ; ahn8_exec.c:308      JMP L_34
.org 0x44D5
    LDI16 RP0,0x000A ; ahn8_exec.c:309      LDI16 RP0,0x000A
.org 0x44D9
    PUSH16 RP0 ; ahn8_exec.c:310      PUSH16 RP0
.org 0x44DB
    CALL 0x4743 ; ahn8_exec.c:311      CALL fn_hword_38
.org 0x44DE
    ADJSP +2 ; ahn8_exec.c:312      ADJSP +2
.org 0x44E0
    LDI16 RP1,0x1000 ; ahn8_exec.c:313      LDI16 RP1,0x1000
.org 0x44E4
    CMP16 RP0,RP1 ; ahn8_exec.c:314      CMP16 RP0,RP1
.org 0x44E6
    LDI16 RP0,0x0001 ; ahn8_exec.c:315      LDI16 RP0,1
.org 0x44EA
    BNE +4 ; ahn8_exec.c:316      BNE +4
.org 0x44EC
    LDI16 RP0,0x0000 ; ahn8_exec.c:317      LDI16 RP0,0
.org 0x44F0
    OR R0,R1 ; ahn8_exec.c:318      OR R0,R1
.org 0x44F2
    LDI16 RP0,0x0000 ; ahn8_exec.c:319      LDI16 RP0,0
.org 0x44F6
    BEQ +2 ; ahn8_exec.c:320      BEQ +2
.org 0x44F8
    INC16 RP0 ; ahn8_exec.c:321      INC16 RP0
.org 0x44FA
    JMP 0x4501 ; ahn8_exec.c:322      JMP L_35
.org 0x44FD
    LDI16 RP0,0x0001 ; ahn8_exec.c:324      LDI16 RP0,1
.org 0x4501
    OR R0,R1 ; ahn8_exec.c:326      OR R0,R1
.org 0x4503
    BEQ +3 ; ahn8_exec.c:327      BEQ +3
.org 0x4505
    JMP 0x4520 ; ahn8_exec.c:328      JMP L_32
.org 0x4508
    LDI16 RP0,0x000E ; ahn8_exec.c:329      LDI16 RP0,0x000E
.org 0x450C
    PUSH16 RP0 ; ahn8_exec.c:330      PUSH16 RP0
.org 0x450E
    CALL 0x4743 ; ahn8_exec.c:331      CALL fn_hword_38
.org 0x4511
    ADJSP +2 ; ahn8_exec.c:332      ADJSP +2
.org 0x4513
    OR R0,R1 ; ahn8_exec.c:333      OR R0,R1
.org 0x4515
    LDI16 RP0,0x0000 ; ahn8_exec.c:334      LDI16 RP0,0
.org 0x4519
    BEQ +2 ; ahn8_exec.c:335      BEQ +2
.org 0x451B
    INC16 RP0 ; ahn8_exec.c:336      INC16 RP0
.org 0x451D
    JMP 0x4524 ; ahn8_exec.c:337      JMP L_33
.org 0x4520
    LDI16 RP0,0x0001 ; ahn8_exec.c:339      LDI16 RP0,1
.org 0x4524
    OR R0,R1 ; ahn8_exec.c:341      OR R0,R1
.org 0x4526
    BNE +3 ; ahn8_exec.c:342      BNE +3
.org 0x4528
    JMP 0x4535 ; ahn8_exec.c:343      JMP L_30
.org 0x452B
    CALL 0x3626 ; ahn8_exec.c:345      CALL c_61686E385F66735F636C6F7365
.org 0x452E
    LDI16 RP0,0x0105 ; ahn8_exec.c:346      LDI16 RP0,0x0105
.org 0x4532
    JMP 0x473C ; ahn8_exec.c:347      JMP L_1
.org 0x4535
    LDI16 RP0,0x0008 ; ahn8_exec.c:351      LDI16 RP0,0x0008
.org 0x4539
    PUSH16 RP0 ; ahn8_exec.c:352      PUSH16 RP0
.org 0x453B
    CALL 0x4743 ; ahn8_exec.c:353      CALL fn_hword_38
.org 0x453E
    ADJSP +2 ; ahn8_exec.c:354      ADJSP +2
.org 0x4540
    STXI16 [RP3+2],RP0 ; ahn8_exec.c:355      STXI16 [RP3+2],RP0
.org 0x4543
    LDI16 RP0,0x000C ; ahn8_exec.c:356      LDI16 RP0,0x000C
.org 0x4547
    PUSH16 RP0 ; ahn8_exec.c:357      PUSH16 RP0
.org 0x4549
    CALL 0x4743 ; ahn8_exec.c:358      CALL fn_hword_38
.org 0x454C
    ADJSP +2 ; ahn8_exec.c:359      ADJSP +2
.org 0x454E
    STXI16 [RP3+6],RP0 ; ahn8_exec.c:360      STXI16 [RP3+6],RP0
.org 0x4551
    LDXI16 RP0,[RP3+2] ; ahn8_exec.c:362      LDXI16 RP0,[RP3+2]
.org 0x4554
    OR R0,R1 ; ahn8_exec.c:363      OR R0,R1
.org 0x4556
    LDI16 RP0,0x0000 ; ahn8_exec.c:364      LDI16 RP0,0
.org 0x455A
    BNE +2 ; ahn8_exec.c:365      BNE +2
.org 0x455C
    INC16 RP0 ; ahn8_exec.c:366      INC16 RP0
.org 0x455E
    OR R0,R1 ; ahn8_exec.c:367      OR R0,R1
.org 0x4560
    BEQ +3 ; ahn8_exec.c:368      BEQ +3
.org 0x4562
    JMP 0x4585 ; ahn8_exec.c:369      JMP L_55
.org 0x4565
    LDXI16 RP0,[RP3+2] ; ahn8_exec.c:370      LDXI16 RP0,[RP3+2]
.org 0x4568
    LDI16 RP1,0x7000 ; ahn8_exec.c:371      LDI16 RP1,0x7000
.org 0x456C
    CMP16 RP0,RP1 ; ahn8_exec.c:372      CMP16 RP0,RP1
.org 0x456E
    LDI16 RP0,0x0001 ; ahn8_exec.c:373      LDI16 RP0,1
.org 0x4572
    BHI +4 ; ahn8_exec.c:374      BHI +4
.org 0x4574
    LDI16 RP0,0x0000 ; ahn8_exec.c:375      LDI16 RP0,0
.org 0x4578
    OR R0,R1 ; ahn8_exec.c:376      OR R0,R1
.org 0x457A
    LDI16 RP0,0x0000 ; ahn8_exec.c:377      LDI16 RP0,0
.org 0x457E
    BEQ +2 ; ahn8_exec.c:378      BEQ +2
.org 0x4580
    INC16 RP0 ; ahn8_exec.c:379      INC16 RP0
.org 0x4582
    JMP 0x4589 ; ahn8_exec.c:380      JMP L_56
.org 0x4585
    LDI16 RP0,0x0001 ; ahn8_exec.c:382      LDI16 RP0,1
.org 0x4589
    OR R0,R1 ; ahn8_exec.c:384      OR R0,R1
.org 0x458B
    BEQ +3 ; ahn8_exec.c:385      BEQ +3
.org 0x458D
    JMP 0x45C3 ; ahn8_exec.c:386      JMP L_53
.org 0x4590
    LDXI16 RP0,[RP3+0] ; ahn8_exec.c:387      LDXI16 RP0,[RP3+0]
.org 0x4593
    LDI16 RP1,0x0012 ; ahn8_exec.c:388      LDI16 RP1,18
.org 0x4597
    ADD16 RP0,RP1 ; ahn8_exec.c:389      ADD16 RP0,RP1
.org 0x4599
    LDX16 RP0,[RP0] ; ahn8_exec.c:390      LDX16 RP0,[RP0]
.org 0x459B
    PUSH16 RP0 ; ahn8_exec.c:391      PUSH16 RP0
.org 0x459D
    LDXI16 RP0,[RP3+2] ; ahn8_exec.c:392      LDXI16 RP0,[RP3+2]
.org 0x45A0
    LDI16 RP1,0x0010 ; ahn8_exec.c:393      LDI16 RP1,0x0010
.org 0x45A4
    ADD16 RP0,RP1 ; ahn8_exec.c:394      ADD16 RP0,RP1
.org 0x45A6
    MOV16 RP1,RP0 ; ahn8_exec.c:395      MOV16 RP1,RP0
.org 0x45A8
    POP16 RP0 ; ahn8_exec.c:396      POP16 RP0
.org 0x45AA
    CMP16 RP0,RP1 ; ahn8_exec.c:397      CMP16 RP0,RP1
.org 0x45AC
    LDI16 RP0,0x0001 ; ahn8_exec.c:398      LDI16 RP0,1
.org 0x45B0
    BNE +4 ; ahn8_exec.c:399      BNE +4
.org 0x45B2
    LDI16 RP0,0x0000 ; ahn8_exec.c:400      LDI16 RP0,0
.org 0x45B6
    OR R0,R1 ; ahn8_exec.c:401      OR R0,R1
.org 0x45B8
    LDI16 RP0,0x0000 ; ahn8_exec.c:402      LDI16 RP0,0
.org 0x45BC
    BEQ +2 ; ahn8_exec.c:403      BEQ +2
.org 0x45BE
    INC16 RP0 ; ahn8_exec.c:404      INC16 RP0
.org 0x45C0
    JMP 0x45C7 ; ahn8_exec.c:405      JMP L_54
.org 0x45C3
    LDI16 RP0,0x0001 ; ahn8_exec.c:407      LDI16 RP0,1
.org 0x45C7
    OR R0,R1 ; ahn8_exec.c:409      OR R0,R1
.org 0x45C9
    BNE +3 ; ahn8_exec.c:410      BNE +3
.org 0x45CB
    JMP 0x45D8 ; ahn8_exec.c:411      JMP L_51
.org 0x45CE
    CALL 0x3626 ; ahn8_exec.c:412      CALL c_61686E385F66735F636C6F7365
.org 0x45D1
    LDI16 RP0,0x0105 ; ahn8_exec.c:413      LDI16 RP0,0x0105
.org 0x45D5
    JMP 0x473C ; ahn8_exec.c:414      JMP L_1
.org 0x45D8
    CALL 0x0FB2 ; ahn8_exec.c:418      CALL c_61686E385F62616E6B5F63757272656E74
.org 0x45DB
    STXI16 [RP3+16],RP0 ; ahn8_exec.c:419      STXI16 [RP3+16],RP0
.org 0x45DE
    LDI16 RP0,0xFFFF ; ahn8_exec.c:420      LDI16 RP0,0xFFFF
.org 0x45E2
    STXI16 [RP3+4],RP0 ; ahn8_exec.c:421      STXI16 [RP3+4],RP0
.org 0x45E5
    LDXI16 RP0,[RP3+14] ; ahn8_exec.c:424      LDXI16 RP0,[RP3+14]
.org 0x45E8
    LDXI16 RP1,[RP3+2] ; ahn8_exec.c:425      LDXI16 RP1,[RP3+2]
.org 0x45EB
    CMP16 RP0,RP1 ; ahn8_exec.c:426      CMP16 RP0,RP1
.org 0x45ED
    BLO +3 ; ahn8_exec.c:427      BLO +3
.org 0x45EF
    JMP 0x4705 ; ahn8_exec.c:428      JMP L_61
.org 0x45F2
    LDXI16 RP0,[RP3+2] ; ahn8_exec.c:430      LDXI16 RP0,[RP3+2]
.org 0x45F5
    LDXI16 RP1,[RP3+14] ; ahn8_exec.c:431      LDXI16 RP1,[RP3+14]
.org 0x45F8
    SUB16 RP0,RP1 ; ahn8_exec.c:432      SUB16 RP0,RP1
.org 0x45FA
    STXI16 [RP3+12],RP0 ; ahn8_exec.c:433      STXI16 [RP3+12],RP0
.org 0x45FD
    LDXI16 RP0,[RP3+12] ; ahn8_exec.c:434      LDXI16 RP0,[RP3+12]
.org 0x4600
    LDI16 RP1,0x0200 ; ahn8_exec.c:435      LDI16 RP1,0x0200
.org 0x4604
    CMP16 RP0,RP1 ; ahn8_exec.c:436      CMP16 RP0,RP1
.org 0x4606
    BHI +3 ; ahn8_exec.c:437      BHI +3
.org 0x4608
    JMP 0x4612 ; ahn8_exec.c:438      JMP L_63
.org 0x460B
    LDI16 RP0,0x0200 ; ahn8_exec.c:439      LDI16 RP0,0x0200
.org 0x460F
    STXI16 [RP3+12],RP0 ; ahn8_exec.c:440      STXI16 [RP3+12],RP0
.org 0x4612
    LDI16 RP0,0x836A ; ahn8_exec.c:443      LDI16 RP0,g_chunk_0
.org 0x4616
    PUSH16 RP0 ; ahn8_exec.c:444      PUSH16 RP0
.org 0x4618
    LDXI16 RP0,[RP3+12] ; ahn8_exec.c:445      LDXI16 RP0,[RP3+12]
.org 0x461B
    PUSH16 RP0 ; ahn8_exec.c:446      PUSH16 RP0
.org 0x461D
    LDI16 RP0,0x0008 ; ahn8_exec.c:447      LDI16 RP0,8
.org 0x4621
    ADD16 RP0,RP3 ; ahn8_exec.c:448      ADD16 RP0,RP3
.org 0x4623
    PUSH16 RP0 ; ahn8_exec.c:449      PUSH16 RP0
.org 0x4625
    CALL 0x3356 ; ahn8_exec.c:450      CALL c_61686E385F66735F72656164
.org 0x4628
    ADJSP +6 ; ahn8_exec.c:451      ADJSP +6
.org 0x462A
    STXI16 [RP3+10],RP0 ; ahn8_exec.c:452      STXI16 [RP3+10],RP0
.org 0x462D
    LDXI16 RP0,[RP3+10] ; ahn8_exec.c:454      LDXI16 RP0,[RP3+10]
.org 0x4630
    OR R0,R1 ; ahn8_exec.c:455      OR R0,R1
.org 0x4632
    BEQ +3 ; ahn8_exec.c:456      BEQ +3
.org 0x4634
    JMP 0x4656 ; ahn8_exec.c:457      JMP L_67
.org 0x4637
    LDXI16 RP0,[RP3+8] ; ahn8_exec.c:458      LDXI16 RP0,[RP3+8]
.org 0x463A
    LDXI16 RP1,[RP3+12] ; ahn8_exec.c:459      LDXI16 RP1,[RP3+12]
.org 0x463D
    CMP16 RP0,RP1 ; ahn8_exec.c:460      CMP16 RP0,RP1
.org 0x463F
    LDI16 RP0,0x0001 ; ahn8_exec.c:461      LDI16 RP0,1
.org 0x4643
    BNE +4 ; ahn8_exec.c:462      BNE +4
.org 0x4645
    LDI16 RP0,0x0000 ; ahn8_exec.c:463      LDI16 RP0,0
.org 0x4649
    OR R0,R1 ; ahn8_exec.c:464      OR R0,R1
.org 0x464B
    LDI16 RP0,0x0000 ; ahn8_exec.c:465      LDI16 RP0,0
.org 0x464F
    BEQ +2 ; ahn8_exec.c:466      BEQ +2
.org 0x4651
    INC16 RP0 ; ahn8_exec.c:467      INC16 RP0
.org 0x4653
    JMP 0x465A ; ahn8_exec.c:468      JMP L_68
.org 0x4656
    LDI16 RP0,0x0001 ; ahn8_exec.c:470      LDI16 RP0,1
.org 0x465A
    OR R0,R1 ; ahn8_exec.c:472      OR R0,R1
.org 0x465C
    BNE +3 ; ahn8_exec.c:473      BNE +3
.org 0x465E
    JMP 0x4685 ; ahn8_exec.c:474      JMP L_65
.org 0x4661
    LDXI16 RP0,[RP3+16] ; ahn8_exec.c:475      LDXI16 RP0,[RP3+16]
.org 0x4664
    PUSH16 RP0 ; ahn8_exec.c:476      PUSH16 RP0
.org 0x4666
    CALL 0x0F8E ; ahn8_exec.c:477      CALL c_61686E385F62616E6B5F73656C656374
.org 0x4669
    ADJSP +2 ; ahn8_exec.c:478      ADJSP +2
.org 0x466B
    CALL 0x3626 ; ahn8_exec.c:479      CALL c_61686E385F66735F636C6F7365
.org 0x466E
    LDXI16 RP0,[RP3+10] ; ahn8_exec.c:480      LDXI16 RP0,[RP3+10]
.org 0x4671
    OR R0,R1 ; ahn8_exec.c:481      OR R0,R1
.org 0x4673
    BNE +3 ; ahn8_exec.c:482      BNE +3
.org 0x4675
    JMP 0x467E ; ahn8_exec.c:483      JMP L_70
.org 0x4678
    LDXI16 RP0,[RP3+10] ; ahn8_exec.c:484      LDXI16 RP0,[RP3+10]
.org 0x467B
    JMP 0x4682 ; ahn8_exec.c:485      JMP L_71
.org 0x467E
    LDI16 RP0,0x0102 ; ahn8_exec.c:487      LDI16 RP0,0x0102
.org 0x4682
    JMP 0x473C ; ahn8_exec.c:489      JMP L_1
.org 0x4685
    LDXI16 RP0,[RP3+14] ; ahn8_exec.c:493      LDXI16 RP0,[RP3+14]
.org 0x4688
    LDI16 RP1,0x000C ; ahn8_exec.c:494      LDI16 RP1,0x000C
.org 0x468C
    ANDI R2,0x0F ; ahn8_exec.c:495      ANDI R2,15
.org 0x468F
    BEQ +8 ; ahn8_exec.c:496      BEQ L_73
.org 0x4691
    SHR R1 ; ahn8_exec.c:498      SHR R1
.org 0x4693
    RCR R0 ; ahn8_exec.c:499      RCR R0
.org 0x4695
    DEC R2 ; ahn8_exec.c:500      DEC R2
.org 0x4697
    BNE -8 ; ahn8_exec.c:501      BNE L_72
.org 0x4699
    STXI16 [RP3+18],RP0 ; ahn8_exec.c:503      STXI16 [RP3+18],RP0
.org 0x469C
    LDXI16 RP0,[RP3+18] ; ahn8_exec.c:505      LDXI16 RP0,[RP3+18]
.org 0x469F
    PUSH16 RP0 ; ahn8_exec.c:506      PUSH16 RP0
.org 0x46A1
    CALL 0x0F8E ; ahn8_exec.c:507      CALL c_61686E385F62616E6B5F73656C656374
.org 0x46A4
    ADJSP +2 ; ahn8_exec.c:508      ADJSP +2
.org 0x46A6
    STXI16 [RP3+10],RP0 ; ahn8_exec.c:509      STXI16 [RP3+10],RP0
.org 0x46A9
    LDXI16 RP0,[RP3+10] ; ahn8_exec.c:510      LDXI16 RP0,[RP3+10]
.org 0x46AC
    OR R0,R1 ; ahn8_exec.c:511      OR R0,R1
.org 0x46AE
    BNE +3 ; ahn8_exec.c:512      BNE +3
.org 0x46B0
    JMP 0x46C6 ; ahn8_exec.c:513      JMP L_74
.org 0x46B3
    LDXI16 RP0,[RP3+16] ; ahn8_exec.c:514      LDXI16 RP0,[RP3+16]
.org 0x46B6
    PUSH16 RP0 ; ahn8_exec.c:515      PUSH16 RP0
.org 0x46B8
    CALL 0x0F8E ; ahn8_exec.c:516      CALL c_61686E385F62616E6B5F73656C656374
.org 0x46BB
    ADJSP +2 ; ahn8_exec.c:517      ADJSP +2
.org 0x46BD
    CALL 0x3626 ; ahn8_exec.c:518      CALL c_61686E385F66735F636C6F7365
.org 0x46C0
    LDXI16 RP0,[RP3+10] ; ahn8_exec.c:519      LDXI16 RP0,[RP3+10]
.org 0x46C3
    JMP 0x473C ; ahn8_exec.c:520      JMP L_1
.org 0x46C6
    LDI16 RP0,0x836A ; ahn8_exec.c:524      LDI16 RP0,g_chunk_0
.org 0x46CA
    PUSH16 RP0 ; ahn8_exec.c:525      PUSH16 RP0
.org 0x46CC
    LDI16 RP0,0xE000 ; ahn8_exec.c:526      LDI16 RP0,0xE000
.org 0x46D0
    PUSH16 RP0 ; ahn8_exec.c:527      PUSH16 RP0
.org 0x46D2
    LDXI16 RP0,[RP3+14] ; ahn8_exec.c:528      LDXI16 RP0,[RP3+14]
.org 0x46D5
    LDI16 RP1,0x0FFF ; ahn8_exec.c:529      LDI16 RP1,0x0FFF
.org 0x46D9
    AND R0,R2 ; ahn8_exec.c:530      AND R0,R2
.org 0x46DB
    AND R1,R3 ; ahn8_exec.c:531      AND R1,R3
.org 0x46DD
    MOV16 RP1,RP0 ; ahn8_exec.c:532      MOV16 RP1,RP0
.org 0x46DF
    POP16 RP0 ; ahn8_exec.c:533      POP16 RP0
.org 0x46E1
    ADD16 RP0,RP1 ; ahn8_exec.c:534      ADD16 RP0,RP1
.org 0x46E3
    PUSH16 RP0 ; ahn8_exec.c:535      PUSH16 RP0
.org 0x46E5
    LDXI16 RP0,[RP3+12] ; ahn8_exec.c:536      LDXI16 RP0,[RP3+12]
.org 0x46E8
    PUSH16 RP0 ; ahn8_exec.c:537      PUSH16 RP0
.org 0x46EA
    LDXI16 RP0,[RP3+4] ; ahn8_exec.c:538      LDXI16 RP0,[RP3+4]
.org 0x46ED
    PUSH16 RP0 ; ahn8_exec.c:539      PUSH16 RP0
.org 0x46EF
    CALL 0x47AA ; ahn8_exec.c:540      CALL c_61686E385F73746167655F637263
.org 0x46F2
    ADJSP +8 ; ahn8_exec.c:541      ADJSP +8
.org 0x46F4
    STXI16 [RP3+4],RP0 ; ahn8_exec.c:542      STXI16 [RP3+4],RP0
.org 0x46F7
    LDXI16 RP0,[RP3+14] ; ahn8_exec.c:544      LDXI16 RP0,[RP3+14]
.org 0x46FA
    LDXI16 RP1,[RP3+12] ; ahn8_exec.c:545      LDXI16 RP1,[RP3+12]
.org 0x46FD
    ADD16 RP0,RP1 ; ahn8_exec.c:546      ADD16 RP0,RP1
.org 0x46FF
    STXI16 [RP3+14],RP0 ; ahn8_exec.c:547      STXI16 [RP3+14],RP0
.org 0x4702
    JMP 0x45E5 ; ahn8_exec.c:551      JMP L_59
.org 0x4705
    LDXI16 RP0,[RP3+16] ; ahn8_exec.c:555      LDXI16 RP0,[RP3+16]
.org 0x4708
    PUSH16 RP0 ; ahn8_exec.c:556      PUSH16 RP0
.org 0x470A
    CALL 0x0F8E ; ahn8_exec.c:557      CALL c_61686E385F62616E6B5F73656C656374
.org 0x470D
    ADJSP +2 ; ahn8_exec.c:558      ADJSP +2
.org 0x470F
    CALL 0x3626 ; ahn8_exec.c:559      CALL c_61686E385F66735F636C6F7365
.org 0x4712
    LDXI16 RP0,[RP3+4] ; ahn8_exec.c:561      LDXI16 RP0,[RP3+4]
.org 0x4715
    LDXI16 RP1,[RP3+6] ; ahn8_exec.c:562      LDXI16 RP1,[RP3+6]
.org 0x4718
    CMP16 RP0,RP1 ; ahn8_exec.c:563      CMP16 RP0,RP1
.org 0x471A
    BNE +3 ; ahn8_exec.c:564      BNE +3
.org 0x471C
    JMP 0x4726 ; ahn8_exec.c:565      JMP L_77
.org 0x471F
    LDI16 RP0,0x0106 ; ahn8_exec.c:566      LDI16 RP0,0x0106
.org 0x4723
    JMP 0x473C ; ahn8_exec.c:567      JMP L_1
.org 0x4726
    LDXI16 RP0,[RP3+2] ; ahn8_exec.c:570      LDXI16 RP0,[RP3+2]
.org 0x4729
    PUSH16 RP0 ; ahn8_exec.c:571      PUSH16 RP0
.org 0x472B
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:572      LDXI16 RP0,[RP3+6]
.org 0x472E
    PUSH16 RP0 ; ahn8_exec.c:573      PUSH16 RP0
.org 0x4730
    CALL 0x0FB5 ; ahn8_exec.c:574      CALL c_61686E385F6C61756E63685F737461676564
.org 0x4733
    ADJSP +4 ; ahn8_exec.c:575      ADJSP +4
.org 0x4735
    JMP 0x473C ; ahn8_exec.c:576      JMP L_1
.org 0x4738
    LDI16 RP0,0x0000 ; ahn8_exec.c:578      LDI16 RP0,0
.org 0x473C
    LDI16 RP1,0x0014 ; ahn8_exec.c:580      LDI16 RP1,20
.org 0x4740
    ADD16 RP3,RP1 ; ahn8_exec.c:581      ADD16 RP3,RP1
.org 0x4742
    RET ; ahn8_exec.c:582      RET
.org 0x4743
    LDI16 RP1,0x000A ; ahn8_exec.c:586      LDI16 RP1,10
.org 0x4747
    SUB16 RP3,RP1 ; ahn8_exec.c:587      SUB16 RP3,RP1
.org 0x4749
    LDI16 RP1,0xA000 ; ahn8_exec.c:588      LDI16 RP1,0xA000
.org 0x474D
    CMP16 RP3,RP1 ; ahn8_exec.c:589      CMP16 RP3,RP1
.org 0x474F
    BHS +3 ; ahn8_exec.c:590      BHS +3
.org 0x4751
    JMP 0x47A7 ; ahn8_exec.c:591      JMP __frame_fault
.org 0x4754
    LDS16 RP0,[SP+2] ; ahn8_exec.c:592      LDS16 RP0,[SP+2]
.org 0x4757
    STXI16 [RP3+0],RP0 ; ahn8_exec.c:593      STXI16 [RP3+0],RP0
.org 0x475A
    LDI16 RP0,0x836A ; ahn8_exec.c:595      LDI16 RP0,g_chunk_0
.org 0x475E
    LDXI16 RP1,[RP3+0] ; ahn8_exec.c:596      LDXI16 RP1,[RP3+0]
.org 0x4761
    ADD16 RP0,RP1 ; ahn8_exec.c:597      ADD16 RP0,RP1
.org 0x4763
    LDX R0,[RP0] ; ahn8_exec.c:598      LDX R0,[RP0]
.org 0x4765
    LDI R1,0x00 ; ahn8_exec.c:599      LDI R1,0
.org 0x4768
    PUSH16 RP0 ; ahn8_exec.c:600      PUSH16 RP0
.org 0x476A
    LDI16 RP0,0x836A ; ahn8_exec.c:601      LDI16 RP0,g_chunk_0
.org 0x476E
    PUSH16 RP0 ; ahn8_exec.c:602      PUSH16 RP0
.org 0x4770
    LDXI16 RP0,[RP3+0] ; ahn8_exec.c:603      LDXI16 RP0,[RP3+0]
.org 0x4773
    INC16 RP0 ; ahn8_exec.c:604      INC16 RP0
.org 0x4775
    MOV16 RP1,RP0 ; ahn8_exec.c:605      MOV16 RP1,RP0
.org 0x4777
    POP16 RP0 ; ahn8_exec.c:606      POP16 RP0
.org 0x4779
    ADD16 RP0,RP1 ; ahn8_exec.c:607      ADD16 RP0,RP1
.org 0x477B
    LDX R0,[RP0] ; ahn8_exec.c:608      LDX R0,[RP0]
.org 0x477D
    LDI R1,0x00 ; ahn8_exec.c:609      LDI R1,0
.org 0x4780
    LDI16 RP1,0x0008 ; ahn8_exec.c:610      LDI16 RP1,0x0008
.org 0x4784
    ANDI R2,0x0F ; ahn8_exec.c:611      ANDI R2,15
.org 0x4787
    BEQ +8 ; ahn8_exec.c:612      BEQ L_83
.org 0x4789
    SHL R0 ; ahn8_exec.c:614      SHL R0
.org 0x478B
    RCL R1 ; ahn8_exec.c:615      RCL R1
.org 0x478D
    DEC R2 ; ahn8_exec.c:616      DEC R2
.org 0x478F
    BNE -8 ; ahn8_exec.c:617      BNE L_82
.org 0x4791
    MOV16 RP1,RP0 ; ahn8_exec.c:619      MOV16 RP1,RP0
.org 0x4793
    POP16 RP0 ; ahn8_exec.c:620      POP16 RP0
.org 0x4795
    OR R0,R2 ; ahn8_exec.c:621      OR R0,R2
.org 0x4797
    OR R1,R3 ; ahn8_exec.c:622      OR R1,R3
.org 0x4799
    JMP 0x47A0 ; ahn8_exec.c:623      JMP L_79
.org 0x479C
    LDI16 RP0,0x0000 ; ahn8_exec.c:625      LDI16 RP0,0
.org 0x47A0
    LDI16 RP1,0x000A ; ahn8_exec.c:627      LDI16 RP1,10
.org 0x47A4
    ADD16 RP3,RP1 ; ahn8_exec.c:628      ADD16 RP3,RP1
.org 0x47A6
    RET ; ahn8_exec.c:629      RET
.org 0x47A7
    HALT ; ahn8_exec.c:631      HALT
.org 0x47A8
    JR -3 ; ahn8_exec.c:632      JR __frame_fault
.org 0x47AA
    LDS16 RP0,[SP+8] ; ahn8_stage.asm:5      LDS16 RP0,[SP+8]
.org 0x47AD
    LDS16 RP1,[SP+6] ; ahn8_stage.asm:6      LDS16 RP1,[SP+6]
.org 0x47B0
    LDS16 RP2,[SP+4] ; ahn8_stage.asm:7      LDS16 RP2,[SP+4]
.org 0x47B3
    ADD16 RP2,RP0 ; ahn8_stage.asm:8      ADD16 RP2,RP0
.org 0x47B5
    PUSH16 RP3 ; ahn8_stage.asm:9      PUSH16 RP3
.org 0x47B7
    LDS16 RP3,[SP+4] ; ahn8_stage.asm:10      LDS16 RP3,[SP+4]
.org 0x47BA
    PUSH16 RP2 ; ahn8_stage.asm:11      PUSH16 RP2
.org 0x47BC
    LDX R4,[RP0] ; ahn8_stage.asm:13      LDX R4,[RP0]
.org 0x47BE
    STX [RP1],R4 ; ahn8_stage.asm:14      STX [RP1],R4
.org 0x47C0
    LDX R4,[RP1] ; ahn8_stage.asm:15      LDX R4,[RP1]
.org 0x47C2
    XOR R7,R4 ; ahn8_stage.asm:16      XOR R7,R4
.org 0x47C4
    LDI R5,0x08 ; ahn8_stage.asm:17      LDI R5,8
.org 0x47C7
    SHL R6 ; ahn8_stage.asm:19      SHL R6
.org 0x47C9
    RCL R7 ; ahn8_stage.asm:20      RCL R7
.org 0x47CB
    BCC +6 ; ahn8_stage.asm:21      BCC stage_no_xor
.org 0x47CD
    XORI R6,0x21 ; ahn8_stage.asm:22      XORI R6,0x21
.org 0x47D0
    XORI R7,0x10 ; ahn8_stage.asm:23      XORI R7,0x10
.org 0x47D3
    DEC R5 ; ahn8_stage.asm:25      DEC R5
.org 0x47D5
    BNE -16 ; ahn8_stage.asm:26      BNE stage_bit
.org 0x47D7
    INC16 RP0 ; ahn8_stage.asm:27      INC16 RP0
.org 0x47D9
    INC16 RP1 ; ahn8_stage.asm:28      INC16 RP1
.org 0x47DB
    LDS16 RP2,[SP+0] ; ahn8_stage.asm:29      LDS16 RP2,[SP+0]
.org 0x47DE
    CMP16 RP0,RP2 ; ahn8_stage.asm:30      CMP16 RP0,RP2
.org 0x47E0
    BNE -38 ; ahn8_stage.asm:31      BNE stage_byte
.org 0x47E2
    ADJSP +2 ; ahn8_stage.asm:32      ADJSP 2
.org 0x47E4
    MOV R0,R6 ; ahn8_stage.asm:33      MOV R0,R6
.org 0x47E6
    MOV R1,R7 ; ahn8_stage.asm:34      MOV R1,R7
.org 0x47E8
    POP16 RP3 ; ahn8_stage.asm:35      POP16 RP3
.org 0x47EA
    RET ; ahn8_stage.asm:36      RET
