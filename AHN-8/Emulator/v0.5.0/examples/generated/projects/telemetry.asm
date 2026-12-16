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
    LDI16 RP2,0x0019 ; LDI16 RP2,25
.org 0x100F
    STX [RP0],R2 ; STX [RP0],R2
.org 0x1011
    INC16 RP0 ; INC16 RP0
.org 0x1013
    DEC16 RP2 ; DEC16 RP2
.org 0x1015
    BNE -8 ; BNE __clear
.org 0x1017
    CALL 0x1020 ; CALL 4128
.org 0x101A
    CALL 0x1172 ; CALL 4466
.org 0x101D
    HALT ; HALT
.org 0x101E
    JR -3 ; JR __stop
.org 0x1020
    LDI16 RP0,0x0000 ; telemetry.c:17      LDI16 RP0,0x0000
.org 0x1024
    LDI R1,0x00 ; telemetry.c:18      LDI R1,0
.org 0x1027
    ST [0x8000],R0 ; telemetry.c:19      ST [c_73616D706C6573+0],R0
.org 0x102B
    LDI16 RP0,0x000C ; telemetry.c:20      LDI16 RP0,0x000C
.org 0x102F
    ST16 [0x8001],RP0 ; telemetry.c:21      ST16 [c_73616D706C6573+1],RP0
.org 0x1033
    LDI16 RP0,0x0001 ; telemetry.c:22      LDI16 RP0,0x0001
.org 0x1037
    LDI R1,0x00 ; telemetry.c:23      LDI R1,0
.org 0x103A
    ST [0x8003],R0 ; telemetry.c:24      ST [c_73616D706C6573+3],R0
.org 0x103E
    LDI16 RP0,0xFFFD ; telemetry.c:25      LDI16 RP0,0xFFFD
.org 0x1042
    ST16 [0x8004],RP0 ; telemetry.c:26      ST16 [c_73616D706C6573+4],RP0
.org 0x1046
    LDI16 RP0,0x0000 ; telemetry.c:27      LDI16 RP0,0x0000
.org 0x104A
    LDI R1,0x00 ; telemetry.c:28      LDI R1,0
.org 0x104D
    ST [0x8006],R0 ; telemetry.c:29      ST [c_73616D706C6573+6],R0
.org 0x1051
    LDI16 RP0,0x0014 ; telemetry.c:30      LDI16 RP0,0x0014
.org 0x1055
    ST16 [0x8007],RP0 ; telemetry.c:31      ST16 [c_73616D706C6573+7],RP0
.org 0x1059
    LDI16 RP0,0x0001 ; telemetry.c:33      LDI16 RP0,0x0001
.org 0x105D
    ST16 [0x8009],RP0 ; telemetry.c:34      ST16 [c_686973746F7279+0],RP0
.org 0x1061
    LDI16 RP0,0x0002 ; telemetry.c:35      LDI16 RP0,0x0002
.org 0x1065
    ST16 [0x800B],RP0 ; telemetry.c:36      ST16 [c_686973746F7279+2],RP0
.org 0x1069
    LDI16 RP0,0x0003 ; telemetry.c:37      LDI16 RP0,0x0003
.org 0x106D
    ST16 [0x800D],RP0 ; telemetry.c:38      ST16 [c_686973746F7279+4],RP0
.org 0x1071
    LDI16 RP0,0x0004 ; telemetry.c:39      LDI16 RP0,0x0004
.org 0x1075
    ST16 [0x800F],RP0 ; telemetry.c:40      ST16 [c_686973746F7279+6],RP0
.org 0x1079
    LDI16 RP0,0x0005 ; telemetry.c:41      LDI16 RP0,0x0005
.org 0x107D
    ST16 [0x8011],RP0 ; telemetry.c:42      ST16 [c_686973746F7279+8],RP0
.org 0x1081
    LDI16 RP0,0x0006 ; telemetry.c:43      LDI16 RP0,0x0006
.org 0x1085
    ST16 [0x8013],RP0 ; telemetry.c:44      ST16 [c_686973746F7279+10],RP0
.org 0x1089
    RET ; telemetry.c:45      RET
.org 0x108A
    LDI16 RP1,0x000A ; telemetry.c:49      LDI16 RP1,10
.org 0x108E
    SUB16 RP3,RP1 ; telemetry.c:50      SUB16 RP3,RP1
.org 0x1090
    LDI16 RP1,0xA000 ; telemetry.c:51      LDI16 RP1,0xA000
.org 0x1094
    CMP16 RP3,RP1 ; telemetry.c:52      CMP16 RP3,RP1
.org 0x1096
    BHS +3 ; telemetry.c:53      BHS +3
.org 0x1098
    JMP 0x128A ; telemetry.c:54      JMP __frame_fault
.org 0x109B
    LDS16 RP0,[SP+4] ; telemetry.c:55      LDS16 RP0,[SP+4]
.org 0x109E
    STXI16 [RP3+0],RP0 ; telemetry.c:56      STXI16 [RP3+0],RP0
.org 0x10A1
    LDS16 RP0,[SP+2] ; telemetry.c:57      LDS16 RP0,[SP+2]
.org 0x10A4
    STXI16 [RP3+2],RP0 ; telemetry.c:58      STXI16 [RP3+2],RP0
.org 0x10A7
    LDXI16 RP0,[RP3+0] ; telemetry.c:61      LDXI16 RP0,[RP3+0]
.org 0x10AA
    LDI16 RP1,0x0001 ; telemetry.c:62      LDI16 RP1,0x0001
.org 0x10AE
    CMP16 RP0,RP1 ; telemetry.c:63      CMP16 RP0,RP1
.org 0x10B0
    BNE +3 ; telemetry.c:64      BNE +3
.org 0x10B2
    JMP 0x10CE ; telemetry.c:65      JMP L_5
.org 0x10B5
    LDI16 RP1,0x0002 ; telemetry.c:66      LDI16 RP1,0x0002
.org 0x10B9
    CMP16 RP0,RP1 ; telemetry.c:67      CMP16 RP0,RP1
.org 0x10BB
    BNE +3 ; telemetry.c:68      BNE +3
.org 0x10BD
    JMP 0x110D ; telemetry.c:69      JMP L_6
.org 0x10C0
    LDI16 RP1,0x0003 ; telemetry.c:70      LDI16 RP1,0x0003
.org 0x10C4
    CMP16 RP0,RP1 ; telemetry.c:71      CMP16 RP0,RP1
.org 0x10C6
    BNE +3 ; telemetry.c:72      BNE +3
.org 0x10C8
    JMP 0x1141 ; telemetry.c:73      JMP L_7
.org 0x10CB
    JMP 0x1164 ; telemetry.c:74      JMP L_8
.org 0x10CE
    LDI16 RP0,0x8009 ; telemetry.c:77      LDI16 RP0,c_686973746F7279
.org 0x10D2
    PUSH16 RP0 ; telemetry.c:78      PUSH16 RP0
.org 0x10D4
    LDXI16 RP0,[RP3+2] ; telemetry.c:79      LDXI16 RP0,[RP3+2]
.org 0x10D7
    LDX R0,[RP0] ; telemetry.c:80      LDX R0,[RP0]
.org 0x10D9
    LDI R1,0x00 ; telemetry.c:81      LDI R1,0
.org 0x10DC
    MOV16 RP1,RP0 ; telemetry.c:82      MOV16 RP1,RP0
.org 0x10DE
    POP16 RP0 ; telemetry.c:83      POP16 RP0
.org 0x10E0
    PUSH16 RP0 ; telemetry.c:84      PUSH16 RP0
.org 0x10E2
    MOV16 RP0,RP1 ; telemetry.c:85      MOV16 RP0,RP1
.org 0x10E4
    LDI16 RP1,0x0006 ; telemetry.c:86      LDI16 RP1,6
.org 0x10E8
    CALL 0x128D ; telemetry.c:87      CALL __mul
.org 0x10EB
    MOV16 RP1,RP0 ; telemetry.c:88      MOV16 RP1,RP0
.org 0x10ED
    POP16 RP0 ; telemetry.c:89      POP16 RP0
.org 0x10EF
    ADD16 RP0,RP1 ; telemetry.c:90      ADD16 RP0,RP1
.org 0x10F1
    LDI16 RP1,0x0000 ; telemetry.c:91      LDI16 RP1,0x0000
.org 0x10F5
    ADD16 RP1,RP1 ; telemetry.c:92      ADD16 RP1,RP1
.org 0x10F7
    ADD16 RP0,RP1 ; telemetry.c:93      ADD16 RP0,RP1
.org 0x10F9
    PUSH16 RP0 ; telemetry.c:94      PUSH16 RP0
.org 0x10FB
    LDXI16 RP0,[RP3+2] ; telemetry.c:95      LDXI16 RP0,[RP3+2]
.org 0x10FE
    LDI16 RP1,0x0001 ; telemetry.c:96      LDI16 RP1,1
.org 0x1102
    ADD16 RP0,RP1 ; telemetry.c:97      ADD16 RP0,RP1
.org 0x1104
    LDX16 RP0,[RP0] ; telemetry.c:98      LDX16 RP0,[RP0]
.org 0x1106
    POP16 RP1 ; telemetry.c:99      POP16 RP1
.org 0x1108
    STX16 [RP1],RP0 ; telemetry.c:100      STX16 [RP1],RP0
.org 0x110A
    JMP 0x1167 ; telemetry.c:102      JMP L_4
.org 0x110D
    LDI16 RP0,0x8015 ; telemetry.c:105      LDI16 RP0,c_746F74616C73
.org 0x1111
    PUSH16 RP0 ; telemetry.c:106      PUSH16 RP0
.org 0x1113
    LDXI16 RP0,[RP3+2] ; telemetry.c:107      LDXI16 RP0,[RP3+2]
.org 0x1116
    LDX R0,[RP0] ; telemetry.c:108      LDX R0,[RP0]
.org 0x1118
    LDI R1,0x00 ; telemetry.c:109      LDI R1,0
.org 0x111B
    MOV16 RP1,RP0 ; telemetry.c:110      MOV16 RP1,RP0
.org 0x111D
    POP16 RP0 ; telemetry.c:111      POP16 RP0
.org 0x111F
    ADD16 RP1,RP1 ; telemetry.c:112      ADD16 RP1,RP1
.org 0x1121
    ADD16 RP0,RP1 ; telemetry.c:113      ADD16 RP0,RP1
.org 0x1123
    PUSH16 RP0 ; telemetry.c:114      PUSH16 RP0
.org 0x1125
    LDX16 RP0,[RP0] ; telemetry.c:115      LDX16 RP0,[RP0]
.org 0x1127
    PUSH16 RP0 ; telemetry.c:116      PUSH16 RP0
.org 0x1129
    LDXI16 RP0,[RP3+2] ; telemetry.c:117      LDXI16 RP0,[RP3+2]
.org 0x112C
    LDI16 RP1,0x0001 ; telemetry.c:118      LDI16 RP1,1
.org 0x1130
    ADD16 RP0,RP1 ; telemetry.c:119      ADD16 RP0,RP1
.org 0x1132
    LDX16 RP0,[RP0] ; telemetry.c:120      LDX16 RP0,[RP0]
.org 0x1134
    MOV16 RP1,RP0 ; telemetry.c:121      MOV16 RP1,RP0
.org 0x1136
    POP16 RP0 ; telemetry.c:122      POP16 RP0
.org 0x1138
    ADD16 RP0,RP1 ; telemetry.c:123      ADD16 RP0,RP1
.org 0x113A
    POP16 RP1 ; telemetry.c:124      POP16 RP1
.org 0x113C
    STX16 [RP1],RP0 ; telemetry.c:125      STX16 [RP1],RP0
.org 0x113E
    JMP 0x1167 ; telemetry.c:127      JMP L_4
.org 0x1141
    LDI16 RP0,0x8015 ; telemetry.c:130      LDI16 RP0,c_746F74616C73
.org 0x1145
    PUSH16 RP0 ; telemetry.c:131      PUSH16 RP0
.org 0x1147
    LDXI16 RP0,[RP3+2] ; telemetry.c:132      LDXI16 RP0,[RP3+2]
.org 0x114A
    LDX R0,[RP0] ; telemetry.c:133      LDX R0,[RP0]
.org 0x114C
    LDI R1,0x00 ; telemetry.c:134      LDI R1,0
.org 0x114F
    MOV16 RP1,RP0 ; telemetry.c:135      MOV16 RP1,RP0
.org 0x1151
    POP16 RP0 ; telemetry.c:136      POP16 RP0
.org 0x1153
    ADD16 RP1,RP1 ; telemetry.c:137      ADD16 RP1,RP1
.org 0x1155
    ADD16 RP0,RP1 ; telemetry.c:138      ADD16 RP0,RP1
.org 0x1157
    PUSH16 RP0 ; telemetry.c:139      PUSH16 RP0
.org 0x1159
    LDI16 RP0,0x0000 ; telemetry.c:140      LDI16 RP0,0x0000
.org 0x115D
    POP16 RP1 ; telemetry.c:141      POP16 RP1
.org 0x115F
    STX16 [RP1],RP0 ; telemetry.c:142      STX16 [RP1],RP0
.org 0x1161
    JMP 0x1167 ; telemetry.c:144      JMP L_4
.org 0x1164
    JMP 0x1167 ; telemetry.c:147      JMP L_4
.org 0x1167
    LDI16 RP0,0x0000 ; telemetry.c:150      LDI16 RP0,0
.org 0x116B
    LDI16 RP1,0x000A ; telemetry.c:152      LDI16 RP1,10
.org 0x116F
    ADD16 RP3,RP1 ; telemetry.c:153      ADD16 RP3,RP1
.org 0x1171
    RET ; telemetry.c:154      RET
.org 0x1172
    LDI16 RP1,0x000A ; telemetry.c:158      LDI16 RP1,10
.org 0x1176
    SUB16 RP3,RP1 ; telemetry.c:159      SUB16 RP3,RP1
.org 0x1178
    LDI16 RP1,0xA000 ; telemetry.c:160      LDI16 RP1,0xA000
.org 0x117C
    CMP16 RP3,RP1 ; telemetry.c:161      CMP16 RP3,RP1
.org 0x117E
    BHS +3 ; telemetry.c:162      BHS +3
.org 0x1180
    JMP 0x128A ; telemetry.c:163      JMP __frame_fault
.org 0x1183
    LDI16 RP0,0x8000 ; telemetry.c:166      LDI16 RP0,c_73616D706C6573
.org 0x1187
    STXI16 [RP3+0],RP0 ; telemetry.c:167      STXI16 [RP3+0],RP0
.org 0x118A
    LDXI16 RP0,[RP3+0] ; telemetry.c:170      LDXI16 RP0,[RP3+0]
.org 0x118D
    PUSH16 RP0 ; telemetry.c:171      PUSH16 RP0
.org 0x118F
    LDI16 RP0,0x8000 ; telemetry.c:172      LDI16 RP0,c_73616D706C6573
.org 0x1193
    LDI16 RP1,0x0003 ; telemetry.c:173      LDI16 RP1,0x0003
.org 0x1197
    PUSH16 RP0 ; telemetry.c:174      PUSH16 RP0
.org 0x1199
    MOV16 RP0,RP1 ; telemetry.c:175      MOV16 RP0,RP1
.org 0x119B
    LDI16 RP1,0x0003 ; telemetry.c:176      LDI16 RP1,3
.org 0x119F
    CALL 0x128D ; telemetry.c:177      CALL __mul
.org 0x11A2
    MOV16 RP1,RP0 ; telemetry.c:178      MOV16 RP1,RP0
.org 0x11A4
    POP16 RP0 ; telemetry.c:179      POP16 RP0
.org 0x11A6
    ADD16 RP0,RP1 ; telemetry.c:180      ADD16 RP0,RP1
.org 0x11A8
    MOV16 RP1,RP0 ; telemetry.c:181      MOV16 RP1,RP0
.org 0x11AA
    POP16 RP0 ; telemetry.c:182      POP16 RP0
.org 0x11AC
    CMP16 RP0,RP1 ; telemetry.c:183      CMP16 RP0,RP1
.org 0x11AE
    LDI16 RP0,0x0001 ; telemetry.c:184      LDI16 RP0,1
.org 0x11B2
    BNE +4 ; telemetry.c:185      BNE +4
.org 0x11B4
    LDI16 RP0,0x0000 ; telemetry.c:186      LDI16 RP0,0
.org 0x11B8
    OR R0,R1 ; telemetry.c:187      OR R0,R1
.org 0x11BA
    BNE +3 ; telemetry.c:188      BNE +3
.org 0x11BC
    JMP 0x11F0 ; telemetry.c:189      JMP L_16
.org 0x11BF
    LDI16 RP0,0x0001 ; telemetry.c:191      LDI16 RP0,0x0001
.org 0x11C3
    PUSH16 RP0 ; telemetry.c:192      PUSH16 RP0
.org 0x11C5
    LDXI16 RP0,[RP3+0] ; telemetry.c:193      LDXI16 RP0,[RP3+0]
.org 0x11C8
    PUSH16 RP0 ; telemetry.c:194      PUSH16 RP0
.org 0x11CA
    CALL 0x108A ; telemetry.c:195      CALL c_6469737061746368
.org 0x11CD
    ADJSP +4 ; telemetry.c:196      ADJSP +4
.org 0x11CF
    LDI16 RP0,0x0002 ; telemetry.c:198      LDI16 RP0,0x0002
.org 0x11D3
    PUSH16 RP0 ; telemetry.c:199      PUSH16 RP0
.org 0x11D5
    LDXI16 RP0,[RP3+0] ; telemetry.c:200      LDXI16 RP0,[RP3+0]
.org 0x11D8
    PUSH16 RP0 ; telemetry.c:201      PUSH16 RP0
.org 0x11DA
    CALL 0x108A ; telemetry.c:202      CALL c_6469737061746368
.org 0x11DD
    ADJSP +4 ; telemetry.c:203      ADJSP +4
.org 0x11DF
    LDXI16 RP0,[RP3+0] ; telemetry.c:207      LDXI16 RP0,[RP3+0]
.org 0x11E2
    INC16 RP0 ; telemetry.c:208      INC16 RP0
.org 0x11E4
    LDI16 RP1,0x0002 ; telemetry.c:209      LDI16 RP1,2
.org 0x11E8
    ADD16 RP0,RP1 ; telemetry.c:210      ADD16 RP0,RP1
.org 0x11EA
    STXI16 [RP3+0],RP0 ; telemetry.c:211      STXI16 [RP3+0],RP0
.org 0x11ED
    JMP 0x118A ; telemetry.c:212      JMP L_14
.org 0x11F0
    LDI16 RP0,0x0002 ; telemetry.c:216      LDI16 RP0,2
.org 0x11F4
    ADD16 RP0,RP3 ; telemetry.c:217      ADD16 RP0,RP3
.org 0x11F6
    LDI R2,0x00 ; telemetry.c:218      LDI R2,0
.org 0x11F9
    LDI16 RP2,0x0003 ; telemetry.c:219      LDI16 RP2,3
.org 0x11FD
    STX [RP0],R2 ; telemetry.c:221      STX [RP0],R2
.org 0x11FF
    INC16 RP0 ; telemetry.c:222      INC16 RP0
.org 0x1201
    DEC16 RP2 ; telemetry.c:223      DEC16 RP2
.org 0x1203
    BNE -8 ; telemetry.c:224      BNE L_18
.org 0x1205
    LDI16 RP0,0x0002 ; telemetry.c:225      LDI16 RP0,2
.org 0x1209
    ADD16 RP0,RP3 ; telemetry.c:226      ADD16 RP0,RP3
.org 0x120B
    PUSH16 RP0 ; telemetry.c:227      PUSH16 RP0
.org 0x120D
    LDI16 RP0,0x8000 ; telemetry.c:228      LDI16 RP0,c_73616D706C6573
.org 0x1211
    LDI16 RP1,0x0002 ; telemetry.c:229      LDI16 RP1,0x0002
.org 0x1215
    PUSH16 RP0 ; telemetry.c:230      PUSH16 RP0
.org 0x1217
    MOV16 RP0,RP1 ; telemetry.c:231      MOV16 RP0,RP1
.org 0x1219
    LDI16 RP1,0x0003 ; telemetry.c:232      LDI16 RP1,3
.org 0x121D
    CALL 0x128D ; telemetry.c:233      CALL __mul
.org 0x1220
    MOV16 RP1,RP0 ; telemetry.c:234      MOV16 RP1,RP0
.org 0x1222
    POP16 RP0 ; telemetry.c:235      POP16 RP0
.org 0x1224
    ADD16 RP0,RP1 ; telemetry.c:236      ADD16 RP0,RP1
.org 0x1226
    MOV16 RP1,RP0 ; telemetry.c:237      MOV16 RP1,RP0
.org 0x1228
    POP16 RP0 ; telemetry.c:238      POP16 RP0
.org 0x122A
    PUSH16 RP0 ; telemetry.c:239      PUSH16 RP0
.org 0x122C
    PUSH16 RP3 ; telemetry.c:240      PUSH16 RP3
.org 0x122E
    LDI16 RP2,0x0003 ; telemetry.c:241      LDI16 RP2,3
.org 0x1232
    LDX R6,[RP1] ; telemetry.c:243      LDX R6,[RP1]
.org 0x1234
    STX [RP0],R6 ; telemetry.c:244      STX [RP0],R6
.org 0x1236
    INC16 RP0 ; telemetry.c:245      INC16 RP0
.org 0x1238
    INC16 RP1 ; telemetry.c:246      INC16 RP1
.org 0x123A
    DEC16 RP2 ; telemetry.c:247      DEC16 RP2
.org 0x123C
    BNE -12 ; telemetry.c:248      BNE L_19
.org 0x123E
    POP16 RP3 ; telemetry.c:249      POP16 RP3
.org 0x1240
    POP16 RP0 ; telemetry.c:250      POP16 RP0
.org 0x1242
    LDI16 RP0,0x8015 ; telemetry.c:253      LDI16 RP0,c_746F74616C73
.org 0x1246
    LDI16 RP1,0x0000 ; telemetry.c:254      LDI16 RP1,0x0000
.org 0x124A
    ADD16 RP1,RP1 ; telemetry.c:255      ADD16 RP1,RP1
.org 0x124C
    ADD16 RP0,RP1 ; telemetry.c:256      ADD16 RP0,RP1
.org 0x124E
    LDX16 RP0,[RP0] ; telemetry.c:257      LDX16 RP0,[RP0]
.org 0x1250
    PUSH16 RP0 ; telemetry.c:258      PUSH16 RP0
.org 0x1252
    LDI16 RP0,0x8015 ; telemetry.c:259      LDI16 RP0,c_746F74616C73
.org 0x1256
    LDI16 RP1,0x0001 ; telemetry.c:260      LDI16 RP1,0x0001
.org 0x125A
    ADD16 RP1,RP1 ; telemetry.c:261      ADD16 RP1,RP1
.org 0x125C
    ADD16 RP0,RP1 ; telemetry.c:262      ADD16 RP0,RP1
.org 0x125E
    LDX16 RP0,[RP0] ; telemetry.c:263      LDX16 RP0,[RP0]
.org 0x1260
    MOV16 RP1,RP0 ; telemetry.c:264      MOV16 RP1,RP0
.org 0x1262
    POP16 RP0 ; telemetry.c:265      POP16 RP0
.org 0x1264
    ADD16 RP0,RP1 ; telemetry.c:266      ADD16 RP0,RP1
.org 0x1266
    PUSH16 RP0 ; telemetry.c:267      PUSH16 RP0
.org 0x1268
    LDI16 RP0,0x0002 ; telemetry.c:268      LDI16 RP0,2
.org 0x126C
    ADD16 RP0,RP3 ; telemetry.c:269      ADD16 RP0,RP3
.org 0x126E
    LDI16 RP1,0x0001 ; telemetry.c:270      LDI16 RP1,1
.org 0x1272
    ADD16 RP0,RP1 ; telemetry.c:271      ADD16 RP0,RP1
.org 0x1274
    LDX16 RP0,[RP0] ; telemetry.c:272      LDX16 RP0,[RP0]
.org 0x1276
    MOV16 RP1,RP0 ; telemetry.c:273      MOV16 RP1,RP0
.org 0x1278
    POP16 RP0 ; telemetry.c:274      POP16 RP0
.org 0x127A
    ADD16 RP0,RP1 ; telemetry.c:275      ADD16 RP0,RP1
.org 0x127C
    JMP 0x1283 ; telemetry.c:276      JMP L_9
.org 0x127F
    LDI16 RP0,0x0000 ; telemetry.c:278      LDI16 RP0,0
.org 0x1283
    LDI16 RP1,0x000A ; telemetry.c:280      LDI16 RP1,10
.org 0x1287
    ADD16 RP3,RP1 ; telemetry.c:281      ADD16 RP3,RP1
.org 0x1289
    RET ; telemetry.c:282      RET
.org 0x128A
    HALT ; telemetry.c:284      HALT
.org 0x128B
    JR -3 ; telemetry.c:285      JR __frame_fault
.org 0x128D
    LDI16 RP2,0x0000 ; telemetry.c:288      LDI16 RP2,0
.org 0x1291
    SHR R3 ; telemetry.c:290      SHR R3
.org 0x1293
    RCR R2 ; telemetry.c:291      RCR R2
.org 0x1295
    BCC +2 ; telemetry.c:292      BCC __mul_next
.org 0x1297
    ADD16 RP2,RP0 ; telemetry.c:293      ADD16 RP2,RP0
.org 0x1299
    ADD16 RP0,RP0 ; telemetry.c:295      ADD16 RP0,RP0
.org 0x129B
    TEST R3,R3 ; telemetry.c:296      TEST R3,R3
.org 0x129D
    BNE -14 ; telemetry.c:297      BNE __mul_loop
.org 0x129F
    TEST R2,R2 ; telemetry.c:298      TEST R2,R2
.org 0x12A1
    BNE -18 ; telemetry.c:299      BNE __mul_loop
.org 0x12A3
    MOV16 RP0,RP2 ; telemetry.c:300      MOV16 RP0,RP2
.org 0x12A5
    RET ; telemetry.c:301      RET
