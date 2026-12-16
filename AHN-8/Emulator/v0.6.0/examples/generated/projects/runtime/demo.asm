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
    LDI16 RP2,0x0817 ; LDI16 RP2,2071
.org 0x100F
    STX [RP0],R2 ; STX [RP0],R2
.org 0x1011
    INC16 RP0 ; INC16 RP0
.org 0x1013
    DEC16 RP2 ; DEC16 RP2
.org 0x1015
    BNE -8 ; BNE __clear
.org 0x1017
    CALL 0x102F ; CALL 4143
.org 0x101A
    CALL 0x1149 ; CALL 4425
.org 0x101D
    CALL 0x1243 ; CALL 4675
.org 0x1020
    CALL 0x1AF6 ; CALL 6902
.org 0x1023
    CALL 0x20CA ; CALL 8394
.org 0x1026
    CALL 0x2351 ; CALL 9041
.org 0x1029
    CALL 0x1072 ; CALL 4210
.org 0x102C
    HALT ; HALT
.org 0x102D
    JR -3 ; JR __stop
.org 0x102F
    RET ; main.c:14      RET
.org 0x1030
    LDI16 RP1,0x000A ; main.c:18      LDI16 RP1,10
.org 0x1034
    SUB16 RP3,RP1 ; main.c:19      SUB16 RP3,RP1
.org 0x1036
    LDI16 RP1,0xA000 ; main.c:20      LDI16 RP1,0xA000
.org 0x103A
    CMP16 RP3,RP1 ; main.c:21      CMP16 RP3,RP1
.org 0x103C
    BHS +3 ; main.c:22      BHS +3
.org 0x103E
    JMP 0x1142 ; main.c:23      JMP __frame_fault
.org 0x1041
    LDS16 RP0,[SP+2] ; main.c:24      LDS16 RP0,[SP+2]
.org 0x1044
    STXI16 [RP3+0],RP0 ; main.c:25      STXI16 [RP3+0],RP0
.org 0x1047
    LDXI16 RP0,[RP3+0] ; main.c:28      LDXI16 RP0,[RP3+0]
.org 0x104A
    LDI16 RP1,0x0010 ; main.c:29      LDI16 RP1,16
.org 0x104E
    ADD16 RP0,RP1 ; main.c:30      ADD16 RP0,RP1
.org 0x1050
    LDX16 RP0,[RP0] ; main.c:31      LDX16 RP0,[RP0]
.org 0x1052
    PUSH16 RP0 ; main.c:32      PUSH16 RP0
.org 0x1054
    LDXI16 RP0,[RP3+0] ; main.c:33      LDXI16 RP0,[RP3+0]
.org 0x1057
    PUSH16 RP0 ; main.c:34      PUSH16 RP0
.org 0x1059
    CALL 0x1539 ; main.c:35      CALL c_7374726C656E
.org 0x105C
    ADJSP +2 ; main.c:36      ADJSP +2
.org 0x105E
    MOV16 RP1,RP0 ; main.c:37      MOV16 RP1,RP0
.org 0x1060
    POP16 RP0 ; main.c:38      POP16 RP0
.org 0x1062
    ADD16 RP0,RP1 ; main.c:39      ADD16 RP0,RP1
.org 0x1064
    JMP 0x106B ; main.c:40      JMP L_1
.org 0x1067
    LDI16 RP0,0x0000 ; main.c:42      LDI16 RP0,0
.org 0x106B
    LDI16 RP1,0x000A ; main.c:44      LDI16 RP1,10
.org 0x106F
    ADD16 RP3,RP1 ; main.c:45      ADD16 RP3,RP1
.org 0x1071
    RET ; main.c:46      RET
.org 0x1072
    LDI16 RP1,0x000A ; main.c:50      LDI16 RP1,10
.org 0x1076
    SUB16 RP3,RP1 ; main.c:51      SUB16 RP3,RP1
.org 0x1078
    LDI16 RP1,0xA000 ; main.c:52      LDI16 RP1,0xA000
.org 0x107C
    CMP16 RP3,RP1 ; main.c:53      CMP16 RP3,RP1
.org 0x107E
    BHS +3 ; main.c:54      BHS +3
.org 0x1080
    JMP 0x1142 ; main.c:55      JMP __frame_fault
.org 0x1083
    LDI16 RP0,0x0001 ; main.c:58      LDI16 RP0,0x0001
.org 0x1087
    PUSH16 RP0 ; main.c:59      PUSH16 RP0
.org 0x1089
    LDI16 RP0,0x0014 ; main.c:60      LDI16 RP0,0x0014
.org 0x108D
    PUSH16 RP0 ; main.c:61      PUSH16 RP0
.org 0x108F
    CALL 0x24F6 ; main.c:62      CALL c_63616C6C6F63
.org 0x1092
    ADJSP +4 ; main.c:63      ADJSP +4
.org 0x1094
    STXI16 [RP3+0],RP0 ; main.c:64      STXI16 [RP3+0],RP0
.org 0x1097
    LDXI16 RP0,[RP3+0] ; main.c:67      LDXI16 RP0,[RP3+0]
.org 0x109A
    OR R0,R1 ; main.c:68      OR R0,R1
.org 0x109C
    LDI16 RP0,0x0000 ; main.c:69      LDI16 RP0,0
.org 0x10A0
    BNE +2 ; main.c:70      BNE +2
.org 0x10A2
    INC16 RP0 ; main.c:71      INC16 RP0
.org 0x10A4
    OR R0,R1 ; main.c:72      OR R0,R1
.org 0x10A6
    BNE +3 ; main.c:73      BNE +3
.org 0x10A8
    JMP 0x10B2 ; main.c:74      JMP L_8
.org 0x10AB
    LDI16 RP0,0xFFFF ; main.c:75      LDI16 RP0,0xFFFF
.org 0x10AF
    JMP 0x113B ; main.c:76      JMP L_4
.org 0x10B2
    LDXI16 RP0,[RP3+0] ; main.c:79      LDXI16 RP0,[RP3+0]
.org 0x10B5
    PUSH16 RP0 ; main.c:80      PUSH16 RP0
.org 0x10B7
    LDI16 RP0,0x1145 ; main.c:81      LDI16 RP0,str_0
.org 0x10BB
    PUSH16 RP0 ; main.c:82      PUSH16 RP0
.org 0x10BD
    CALL 0x114A ; main.c:83      CALL c_66696C6C5F7061636B6574
.org 0x10C0
    ADJSP +4 ; main.c:84      ADJSP +4
.org 0x10C2
    LDXI16 RP0,[RP3+0] ; main.c:86      LDXI16 RP0,[RP3+0]
.org 0x10C5
    PUSH16 RP0 ; main.c:87      PUSH16 RP0
.org 0x10C7
    LDI16 RP0,0x001C ; main.c:88      LDI16 RP0,0x001C
.org 0x10CB
    PUSH16 RP0 ; main.c:89      PUSH16 RP0
.org 0x10CD
    CALL 0x25DF ; main.c:90      CALL c_7265616C6C6F63
.org 0x10D0
    ADJSP +4 ; main.c:91      ADJSP +4
.org 0x10D2
    STXI16 [RP3+2],RP0 ; main.c:92      STXI16 [RP3+2],RP0
.org 0x10D5
    LDXI16 RP0,[RP3+2] ; main.c:95      LDXI16 RP0,[RP3+2]
.org 0x10D8
    OR R0,R1 ; main.c:96      OR R0,R1
.org 0x10DA
    LDI16 RP0,0x0000 ; main.c:97      LDI16 RP0,0
.org 0x10DE
    BNE +2 ; main.c:98      BNE +2
.org 0x10E0
    INC16 RP0 ; main.c:99      INC16 RP0
.org 0x10E2
    OR R0,R1 ; main.c:100      OR R0,R1
.org 0x10E4
    BNE +3 ; main.c:101      BNE +3
.org 0x10E6
    JMP 0x10FA ; main.c:102      JMP L_11
.org 0x10E9
    LDXI16 RP0,[RP3+0] ; main.c:104      LDXI16 RP0,[RP3+0]
.org 0x10EC
    PUSH16 RP0 ; main.c:105      PUSH16 RP0
.org 0x10EE
    CALL 0x2709 ; main.c:106      CALL c_66726565
.org 0x10F1
    ADJSP +2 ; main.c:107      ADJSP +2
.org 0x10F3
    LDI16 RP0,0xFFFE ; main.c:109      LDI16 RP0,0xFFFE
.org 0x10F7
    JMP 0x113B ; main.c:110      JMP L_4
.org 0x10FA
    LDI16 RP0,0x8000 ; main.c:114      LDI16 RP0,c_6C617374
.org 0x10FE
    PUSH16 RP0 ; main.c:115      PUSH16 RP0
.org 0x1100
    LDXI16 RP0,[RP3+2] ; main.c:116      LDXI16 RP0,[RP3+2]
.org 0x1103
    MOV16 RP1,RP0 ; main.c:117      MOV16 RP1,RP0
.org 0x1105
    POP16 RP0 ; main.c:118      POP16 RP0
.org 0x1107
    PUSH16 RP0 ; main.c:119      PUSH16 RP0
.org 0x1109
    PUSH16 RP3 ; main.c:120      PUSH16 RP3
.org 0x110B
    LDI16 RP2,0x0014 ; main.c:121      LDI16 RP2,20
.org 0x110F
    LDX R6,[RP1] ; main.c:123      LDX R6,[RP1]
.org 0x1111
    STX [RP0],R6 ; main.c:124      STX [RP0],R6
.org 0x1113
    INC16 RP0 ; main.c:125      INC16 RP0
.org 0x1115
    INC16 RP1 ; main.c:126      INC16 RP1
.org 0x1117
    DEC16 RP2 ; main.c:127      DEC16 RP2
.org 0x1119
    BNE -12 ; main.c:128      BNE L_14
.org 0x111B
    POP16 RP3 ; main.c:129      POP16 RP3
.org 0x111D
    POP16 RP0 ; main.c:130      POP16 RP0
.org 0x111F
    LDXI16 RP0,[RP3+2] ; main.c:132      LDXI16 RP0,[RP3+2]
.org 0x1122
    PUSH16 RP0 ; main.c:133      PUSH16 RP0
.org 0x1124
    CALL 0x2709 ; main.c:134      CALL c_66726565
.org 0x1127
    ADJSP +2 ; main.c:135      ADJSP +2
.org 0x1129
    LDI16 RP0,0x8000 ; main.c:137      LDI16 RP0,c_6C617374
.org 0x112D
    PUSH16 RP0 ; main.c:138      PUSH16 RP0
.org 0x112F
    CALL 0x1030 ; main.c:139      CALL fn_packet_score_16
.org 0x1132
    ADJSP +2 ; main.c:140      ADJSP +2
.org 0x1134
    JMP 0x113B ; main.c:141      JMP L_4
.org 0x1137
    LDI16 RP0,0x0000 ; main.c:143      LDI16 RP0,0
.org 0x113B
    LDI16 RP1,0x000A ; main.c:145      LDI16 RP1,10
.org 0x113F
    ADD16 RP3,RP1 ; main.c:146      ADD16 RP3,RP1
.org 0x1141
    RET ; main.c:147      RET
.org 0x1142
    HALT ; main.c:149      HALT
.org 0x1143
    JR -3 ; main.c:150      JR __frame_fault
.org 0x1145
    .byte 0x61,0x68,0x6E,0x00
.org 0x1149
    RET ; packet.c:11      RET
.org 0x114A
    LDI16 RP1,0x000A ; packet.c:15      LDI16 RP1,10
.org 0x114E
    SUB16 RP3,RP1 ; packet.c:16      SUB16 RP3,RP1
.org 0x1150
    LDI16 RP1,0xA000 ; packet.c:17      LDI16 RP1,0xA000
.org 0x1154
    CMP16 RP3,RP1 ; packet.c:18      CMP16 RP3,RP1
.org 0x1156
    BHS +3 ; packet.c:19      BHS +3
.org 0x1158
    JMP 0x123B ; packet.c:20      JMP __frame_fault
.org 0x115B
    LDS16 RP0,[SP+4] ; packet.c:21      LDS16 RP0,[SP+4]
.org 0x115E
    STXI16 [RP3+0],RP0 ; packet.c:22      STXI16 [RP3+0],RP0
.org 0x1161
    LDS16 RP0,[SP+2] ; packet.c:23      LDS16 RP0,[SP+2]
.org 0x1164
    STXI16 [RP3+2],RP0 ; packet.c:24      STXI16 [RP3+2],RP0
.org 0x1167
    LDXI16 RP0,[RP3+0] ; packet.c:27      LDXI16 RP0,[RP3+0]
.org 0x116A
    PUSH16 RP0 ; packet.c:28      PUSH16 RP0
.org 0x116C
    LDXI16 RP0,[RP3+2] ; packet.c:29      LDXI16 RP0,[RP3+2]
.org 0x116F
    PUSH16 RP0 ; packet.c:30      PUSH16 RP0
.org 0x1171
    CALL 0x158B ; packet.c:31      CALL c_737472637079
.org 0x1174
    ADJSP +4 ; packet.c:32      ADJSP +4
.org 0x1176
    LDXI16 RP0,[RP3+0] ; packet.c:34      LDXI16 RP0,[RP3+0]
.org 0x1179
    STXI16 [RP3+4],RP0 ; packet.c:35      STXI16 [RP3+4],RP0
.org 0x117C
    LDXI16 RP0,[RP3+4] ; packet.c:38      LDXI16 RP0,[RP3+4]
.org 0x117F
    LDX R0,[RP0] ; packet.c:39      LDX R0,[RP0]
.org 0x1181
    LDI R1,0x00 ; packet.c:40      LDI R1,0
.org 0x1184
    OR R0,R1 ; packet.c:41      OR R0,R1
.org 0x1186
    BNE +3 ; packet.c:42      BNE +3
.org 0x1188
    JMP 0x11B1 ; packet.c:43      JMP L_8
.org 0x118B
    LDXI16 RP0,[RP3+4] ; packet.c:45      LDXI16 RP0,[RP3+4]
.org 0x118E
    PUSH16 RP0 ; packet.c:46      PUSH16 RP0
.org 0x1190
    LDXI16 RP0,[RP3+4] ; packet.c:47      LDXI16 RP0,[RP3+4]
.org 0x1193
    LDX R0,[RP0] ; packet.c:48      LDX R0,[RP0]
.org 0x1195
    LDI R1,0x00 ; packet.c:49      LDI R1,0
.org 0x1198
    PUSH16 RP0 ; packet.c:50      PUSH16 RP0
.org 0x119A
    CALL 0x2082 ; packet.c:51      CALL c_746F7570706572
.org 0x119D
    ADJSP +2 ; packet.c:52      ADJSP +2
.org 0x119F
    LDI R1,0x00 ; packet.c:53      LDI R1,0
.org 0x11A2
    POP16 RP1 ; packet.c:54      POP16 RP1
.org 0x11A4
    STX [RP1],R0 ; packet.c:55      STX [RP1],R0
.org 0x11A6
    LDXI16 RP0,[RP3+4] ; packet.c:59      LDXI16 RP0,[RP3+4]
.org 0x11A9
    INC16 RP0 ; packet.c:60      INC16 RP0
.org 0x11AB
    STXI16 [RP3+4],RP0 ; packet.c:61      STXI16 [RP3+4],RP0
.org 0x11AE
    JMP 0x117C ; packet.c:62      JMP L_6
.org 0x11B1
    LDXI16 RP0,[RP3+0] ; packet.c:66      LDXI16 RP0,[RP3+0]
.org 0x11B4
    PUSH16 RP0 ; packet.c:67      PUSH16 RP0
.org 0x11B6
    LDI16 RP0,0x123E ; packet.c:68      LDI16 RP0,str_0
.org 0x11BA
    PUSH16 RP0 ; packet.c:69      PUSH16 RP0
.org 0x11BC
    CALL 0x16C3 ; packet.c:70      CALL c_737472636174
.org 0x11BF
    ADJSP +4 ; packet.c:71      ADJSP +4
.org 0x11C1
    LDXI16 RP0,[RP3+0] ; packet.c:73      LDXI16 RP0,[RP3+0]
.org 0x11C4
    LDI16 RP1,0x0010 ; packet.c:74      LDI16 RP1,16
.org 0x11C8
    ADD16 RP0,RP1 ; packet.c:75      ADD16 RP0,RP1
.org 0x11CA
    PUSH16 RP0 ; packet.c:76      PUSH16 RP0
.org 0x11CC
    LDI16 RP0,0x1240 ; packet.c:77      LDI16 RP0,str_1
.org 0x11D0
    PUSH16 RP0 ; packet.c:78      PUSH16 RP0
.org 0x11D2
    CALL 0x2121 ; packet.c:79      CALL c_61746F69
.org 0x11D5
    ADJSP +2 ; packet.c:80      ADJSP +2
.org 0x11D7
    POP16 RP1 ; packet.c:81      POP16 RP1
.org 0x11D9
    STX16 [RP1],RP0 ; packet.c:82      STX16 [RP1],RP0
.org 0x11DB
    LDXI16 RP0,[RP3+0] ; packet.c:84      LDXI16 RP0,[RP3+0]
.org 0x11DE
    LDI16 RP1,0x0012 ; packet.c:85      LDI16 RP1,18
.org 0x11E2
    ADD16 RP0,RP1 ; packet.c:86      ADD16 RP0,RP1
.org 0x11E4
    PUSH16 RP0 ; packet.c:87      PUSH16 RP0
.org 0x11E6
    LDI16 RP0,0x0001 ; packet.c:88      LDI16 RP0,0x0001
.org 0x11EA
    POP16 RP1 ; packet.c:89      POP16 RP1
.org 0x11EC
    STX16 [RP1],RP0 ; packet.c:90      STX16 [RP1],RP0
.org 0x11EE
    LDI16 RP0,0x0000 ; packet.c:92      LDI16 RP0,0
.org 0x11F2
    LDI16 RP1,0x000A ; packet.c:94      LDI16 RP1,10
.org 0x11F6
    ADD16 RP3,RP1 ; packet.c:95      ADD16 RP3,RP1
.org 0x11F8
    RET ; packet.c:96      RET
.org 0x11F9
    LDI16 RP1,0x000A ; packet.c:100      LDI16 RP1,10
.org 0x11FD
    SUB16 RP3,RP1 ; packet.c:101      SUB16 RP3,RP1
.org 0x11FF
    LDI16 RP1,0xA000 ; packet.c:102      LDI16 RP1,0xA000
.org 0x1203
    CMP16 RP3,RP1 ; packet.c:103      CMP16 RP3,RP1
.org 0x1205
    BHS +3 ; packet.c:104      BHS +3
.org 0x1207
    JMP 0x123B ; packet.c:105      JMP __frame_fault
.org 0x120A
    LDS16 RP0,[SP+2] ; packet.c:106      LDS16 RP0,[SP+2]
.org 0x120D
    STXI16 [RP3+0],RP0 ; packet.c:107      STXI16 [RP3+0],RP0
.org 0x1210
    LDXI16 RP0,[RP3+0] ; packet.c:110      LDXI16 RP0,[RP3+0]
.org 0x1213
    LDI16 RP1,0x0010 ; packet.c:111      LDI16 RP1,16
.org 0x1217
    ADD16 RP0,RP1 ; packet.c:112      ADD16 RP0,RP1
.org 0x1219
    LDX16 RP0,[RP0] ; packet.c:113      LDX16 RP0,[RP0]
.org 0x121B
    PUSH16 RP0 ; packet.c:114      PUSH16 RP0
.org 0x121D
    LDXI16 RP0,[RP3+0] ; packet.c:115      LDXI16 RP0,[RP3+0]
.org 0x1220
    PUSH16 RP0 ; packet.c:116      PUSH16 RP0
.org 0x1222
    CALL 0x1539 ; packet.c:117      CALL c_7374726C656E
.org 0x1225
    ADJSP +2 ; packet.c:118      ADJSP +2
.org 0x1227
    MOV16 RP1,RP0 ; packet.c:119      MOV16 RP1,RP0
.org 0x1229
    POP16 RP0 ; packet.c:120      POP16 RP0
.org 0x122B
    ADD16 RP0,RP1 ; packet.c:121      ADD16 RP0,RP1
.org 0x122D
    JMP 0x1234 ; packet.c:122      JMP L_10
.org 0x1230
    LDI16 RP0,0x0000 ; packet.c:124      LDI16 RP0,0
.org 0x1234
    LDI16 RP1,0x000A ; packet.c:126      LDI16 RP1,10
.org 0x1238
    ADD16 RP3,RP1 ; packet.c:127      ADD16 RP3,RP1
.org 0x123A
    RET ; packet.c:128      RET
.org 0x123B
    HALT ; packet.c:130      HALT
.org 0x123C
    JR -3 ; packet.c:131      JR __frame_fault
.org 0x123E
    .byte 0x38,0x00
.org 0x1240
    .byte 0x33,0x38,0x00
.org 0x1243
    RET ; ahn8_string.c:20      RET
.org 0x1244
    LDI16 RP1,0x000A ; ahn8_string.c:24      LDI16 RP1,10
.org 0x1248
    SUB16 RP3,RP1 ; ahn8_string.c:25      SUB16 RP3,RP1
.org 0x124A
    LDI16 RP1,0xA000 ; ahn8_string.c:26      LDI16 RP1,0xA000
.org 0x124E
    CMP16 RP3,RP1 ; ahn8_string.c:27      CMP16 RP3,RP1
.org 0x1250
    BHS +3 ; ahn8_string.c:28      BHS +3
.org 0x1252
    JMP 0x1AF3 ; ahn8_string.c:29      JMP __frame_fault
.org 0x1255
    LDS16 RP0,[SP+6] ; ahn8_string.c:30      LDS16 RP0,[SP+6]
.org 0x1258
    STXI16 [RP3+0],RP0 ; ahn8_string.c:31      STXI16 [RP3+0],RP0
.org 0x125B
    LDS16 RP0,[SP+4] ; ahn8_string.c:32      LDS16 RP0,[SP+4]
.org 0x125E
    STXI16 [RP3+2],RP0 ; ahn8_string.c:33      STXI16 [RP3+2],RP0
.org 0x1261
    LDS16 RP0,[SP+2] ; ahn8_string.c:34      LDS16 RP0,[SP+2]
.org 0x1264
    STXI16 [RP3+4],RP0 ; ahn8_string.c:35      STXI16 [RP3+4],RP0
.org 0x1267
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:38      LDXI16 RP0,[RP3+0]
.org 0x126A
    STXI16 [RP3+6],RP0 ; ahn8_string.c:39      STXI16 [RP3+6],RP0
.org 0x126D
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:42      LDXI16 RP0,[RP3+2]
.org 0x1270
    STXI16 [RP3+8],RP0 ; ahn8_string.c:43      STXI16 [RP3+8],RP0
.org 0x1273
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:47      LDXI16 RP0,[RP3+4]
.org 0x1276
    MOV16 RP2,RP0 ; ahn8_string.c:48      MOV16 RP2,RP0
.org 0x1278
    DEC16 RP0 ; ahn8_string.c:49      DEC16 RP0
.org 0x127A
    STXI16 [RP3+4],RP0 ; ahn8_string.c:50      STXI16 [RP3+4],RP0
.org 0x127D
    MOV16 RP0,RP2 ; ahn8_string.c:51      MOV16 RP0,RP2
.org 0x127F
    OR R0,R1 ; ahn8_string.c:52      OR R0,R1
.org 0x1281
    BNE +3 ; ahn8_string.c:53      BNE +3
.org 0x1283
    JMP 0x12AF ; ahn8_string.c:54      JMP L_9
.org 0x1286
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:55      LDXI16 RP0,[RP3+6]
.org 0x1289
    MOV16 RP2,RP0 ; ahn8_string.c:56      MOV16 RP2,RP0
.org 0x128B
    INC16 RP0 ; ahn8_string.c:57      INC16 RP0
.org 0x128D
    STXI16 [RP3+6],RP0 ; ahn8_string.c:58      STXI16 [RP3+6],RP0
.org 0x1290
    MOV16 RP0,RP2 ; ahn8_string.c:59      MOV16 RP0,RP2
.org 0x1292
    PUSH16 RP0 ; ahn8_string.c:60      PUSH16 RP0
.org 0x1294
    LDXI16 RP0,[RP3+8] ; ahn8_string.c:61      LDXI16 RP0,[RP3+8]
.org 0x1297
    MOV16 RP2,RP0 ; ahn8_string.c:62      MOV16 RP2,RP0
.org 0x1299
    INC16 RP0 ; ahn8_string.c:63      INC16 RP0
.org 0x129B
    STXI16 [RP3+8],RP0 ; ahn8_string.c:64      STXI16 [RP3+8],RP0
.org 0x129E
    MOV16 RP0,RP2 ; ahn8_string.c:65      MOV16 RP0,RP2
.org 0x12A0
    LDX R0,[RP0] ; ahn8_string.c:66      LDX R0,[RP0]
.org 0x12A2
    LDI R1,0x00 ; ahn8_string.c:67      LDI R1,0
.org 0x12A5
    LDI R1,0x00 ; ahn8_string.c:68      LDI R1,0
.org 0x12A8
    POP16 RP1 ; ahn8_string.c:69      POP16 RP1
.org 0x12AA
    STX [RP1],R0 ; ahn8_string.c:70      STX [RP1],R0
.org 0x12AC
    JMP 0x1273 ; ahn8_string.c:72      JMP L_7
.org 0x12AF
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:76      LDXI16 RP0,[RP3+0]
.org 0x12B2
    JMP 0x12B9 ; ahn8_string.c:77      JMP L_1
.org 0x12B5
    LDI16 RP0,0x0000 ; ahn8_string.c:79      LDI16 RP0,0
.org 0x12B9
    LDI16 RP1,0x000A ; ahn8_string.c:81      LDI16 RP1,10
.org 0x12BD
    ADD16 RP3,RP1 ; ahn8_string.c:82      ADD16 RP3,RP1
.org 0x12BF
    RET ; ahn8_string.c:83      RET
.org 0x12C0
    LDI16 RP1,0x000A ; ahn8_string.c:87      LDI16 RP1,10
.org 0x12C4
    SUB16 RP3,RP1 ; ahn8_string.c:88      SUB16 RP3,RP1
.org 0x12C6
    LDI16 RP1,0xA000 ; ahn8_string.c:89      LDI16 RP1,0xA000
.org 0x12CA
    CMP16 RP3,RP1 ; ahn8_string.c:90      CMP16 RP3,RP1
.org 0x12CC
    BHS +3 ; ahn8_string.c:91      BHS +3
.org 0x12CE
    JMP 0x1AF3 ; ahn8_string.c:92      JMP __frame_fault
.org 0x12D1
    LDS16 RP0,[SP+6] ; ahn8_string.c:93      LDS16 RP0,[SP+6]
.org 0x12D4
    STXI16 [RP3+0],RP0 ; ahn8_string.c:94      STXI16 [RP3+0],RP0
.org 0x12D7
    LDS16 RP0,[SP+4] ; ahn8_string.c:95      LDS16 RP0,[SP+4]
.org 0x12DA
    STXI16 [RP3+2],RP0 ; ahn8_string.c:96      STXI16 [RP3+2],RP0
.org 0x12DD
    LDS16 RP0,[SP+2] ; ahn8_string.c:97      LDS16 RP0,[SP+2]
.org 0x12E0
    STXI16 [RP3+4],RP0 ; ahn8_string.c:98      STXI16 [RP3+4],RP0
.org 0x12E3
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:101      LDXI16 RP0,[RP3+0]
.org 0x12E6
    STXI16 [RP3+6],RP0 ; ahn8_string.c:102      STXI16 [RP3+6],RP0
.org 0x12E9
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:105      LDXI16 RP0,[RP3+2]
.org 0x12EC
    STXI16 [RP3+8],RP0 ; ahn8_string.c:106      STXI16 [RP3+8],RP0
.org 0x12EF
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:109      LDXI16 RP0,[RP3+6]
.org 0x12F2
    PUSH16 RP0 ; ahn8_string.c:110      PUSH16 RP0
.org 0x12F4
    LDXI16 RP0,[RP3+8] ; ahn8_string.c:111      LDXI16 RP0,[RP3+8]
.org 0x12F7
    MOV16 RP1,RP0 ; ahn8_string.c:112      MOV16 RP1,RP0
.org 0x12F9
    POP16 RP0 ; ahn8_string.c:113      POP16 RP0
.org 0x12FB
    CMP16 RP0,RP1 ; ahn8_string.c:114      CMP16 RP0,RP1
.org 0x12FD
    LDI16 RP0,0x0001 ; ahn8_string.c:115      LDI16 RP0,1
.org 0x1301
    BLO +4 ; ahn8_string.c:116      BLO +4
.org 0x1303
    LDI16 RP0,0x0000 ; ahn8_string.c:117      LDI16 RP0,0
.org 0x1307
    OR R0,R1 ; ahn8_string.c:118      OR R0,R1
.org 0x1309
    BNE +3 ; ahn8_string.c:119      BNE +3
.org 0x130B
    JMP 0x134D ; ahn8_string.c:120      JMP L_15
.org 0x130E
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:123      LDXI16 RP0,[RP3+4]
.org 0x1311
    MOV16 RP2,RP0 ; ahn8_string.c:124      MOV16 RP2,RP0
.org 0x1313
    DEC16 RP0 ; ahn8_string.c:125      DEC16 RP0
.org 0x1315
    STXI16 [RP3+4],RP0 ; ahn8_string.c:126      STXI16 [RP3+4],RP0
.org 0x1318
    MOV16 RP0,RP2 ; ahn8_string.c:127      MOV16 RP0,RP2
.org 0x131A
    OR R0,R1 ; ahn8_string.c:128      OR R0,R1
.org 0x131C
    BNE +3 ; ahn8_string.c:129      BNE +3
.org 0x131E
    JMP 0x134A ; ahn8_string.c:130      JMP L_21
.org 0x1321
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:131      LDXI16 RP0,[RP3+6]
.org 0x1324
    MOV16 RP2,RP0 ; ahn8_string.c:132      MOV16 RP2,RP0
.org 0x1326
    INC16 RP0 ; ahn8_string.c:133      INC16 RP0
.org 0x1328
    STXI16 [RP3+6],RP0 ; ahn8_string.c:134      STXI16 [RP3+6],RP0
.org 0x132B
    MOV16 RP0,RP2 ; ahn8_string.c:135      MOV16 RP0,RP2
.org 0x132D
    PUSH16 RP0 ; ahn8_string.c:136      PUSH16 RP0
.org 0x132F
    LDXI16 RP0,[RP3+8] ; ahn8_string.c:137      LDXI16 RP0,[RP3+8]
.org 0x1332
    MOV16 RP2,RP0 ; ahn8_string.c:138      MOV16 RP2,RP0
.org 0x1334
    INC16 RP0 ; ahn8_string.c:139      INC16 RP0
.org 0x1336
    STXI16 [RP3+8],RP0 ; ahn8_string.c:140      STXI16 [RP3+8],RP0
.org 0x1339
    MOV16 RP0,RP2 ; ahn8_string.c:141      MOV16 RP0,RP2
.org 0x133B
    LDX R0,[RP0] ; ahn8_string.c:142      LDX R0,[RP0]
.org 0x133D
    LDI R1,0x00 ; ahn8_string.c:143      LDI R1,0
.org 0x1340
    LDI R1,0x00 ; ahn8_string.c:144      LDI R1,0
.org 0x1343
    POP16 RP1 ; ahn8_string.c:145      POP16 RP1
.org 0x1345
    STX [RP1],R0 ; ahn8_string.c:146      STX [RP1],R0
.org 0x1347
    JMP 0x130E ; ahn8_string.c:148      JMP L_19
.org 0x134A
    JMP 0x13A3 ; ahn8_string.c:152      JMP L_16
.org 0x134D
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:155      LDXI16 RP0,[RP3+6]
.org 0x1350
    PUSH16 RP0 ; ahn8_string.c:156      PUSH16 RP0
.org 0x1352
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:157      LDXI16 RP0,[RP3+4]
.org 0x1355
    MOV16 RP1,RP0 ; ahn8_string.c:158      MOV16 RP1,RP0
.org 0x1357
    POP16 RP0 ; ahn8_string.c:159      POP16 RP0
.org 0x1359
    ADD16 RP0,RP1 ; ahn8_string.c:160      ADD16 RP0,RP1
.org 0x135B
    STXI16 [RP3+6],RP0 ; ahn8_string.c:161      STXI16 [RP3+6],RP0
.org 0x135E
    LDXI16 RP0,[RP3+8] ; ahn8_string.c:162      LDXI16 RP0,[RP3+8]
.org 0x1361
    PUSH16 RP0 ; ahn8_string.c:163      PUSH16 RP0
.org 0x1363
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:164      LDXI16 RP0,[RP3+4]
.org 0x1366
    MOV16 RP1,RP0 ; ahn8_string.c:165      MOV16 RP1,RP0
.org 0x1368
    POP16 RP0 ; ahn8_string.c:166      POP16 RP0
.org 0x136A
    ADD16 RP0,RP1 ; ahn8_string.c:167      ADD16 RP0,RP1
.org 0x136C
    STXI16 [RP3+8],RP0 ; ahn8_string.c:168      STXI16 [RP3+8],RP0
.org 0x136F
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:171      LDXI16 RP0,[RP3+4]
.org 0x1372
    MOV16 RP2,RP0 ; ahn8_string.c:172      MOV16 RP2,RP0
.org 0x1374
    DEC16 RP0 ; ahn8_string.c:173      DEC16 RP0
.org 0x1376
    STXI16 [RP3+4],RP0 ; ahn8_string.c:174      STXI16 [RP3+4],RP0
.org 0x1379
    MOV16 RP0,RP2 ; ahn8_string.c:175      MOV16 RP0,RP2
.org 0x137B
    OR R0,R1 ; ahn8_string.c:176      OR R0,R1
.org 0x137D
    BNE +3 ; ahn8_string.c:177      BNE +3
.org 0x137F
    JMP 0x13A3 ; ahn8_string.c:178      JMP L_26
.org 0x1382
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:179      LDXI16 RP0,[RP3+6]
.org 0x1385
    DEC16 RP0 ; ahn8_string.c:180      DEC16 RP0
.org 0x1387
    STXI16 [RP3+6],RP0 ; ahn8_string.c:181      STXI16 [RP3+6],RP0
.org 0x138A
    PUSH16 RP0 ; ahn8_string.c:182      PUSH16 RP0
.org 0x138C
    LDXI16 RP0,[RP3+8] ; ahn8_string.c:183      LDXI16 RP0,[RP3+8]
.org 0x138F
    DEC16 RP0 ; ahn8_string.c:184      DEC16 RP0
.org 0x1391
    STXI16 [RP3+8],RP0 ; ahn8_string.c:185      STXI16 [RP3+8],RP0
.org 0x1394
    LDX R0,[RP0] ; ahn8_string.c:186      LDX R0,[RP0]
.org 0x1396
    LDI R1,0x00 ; ahn8_string.c:187      LDI R1,0
.org 0x1399
    LDI R1,0x00 ; ahn8_string.c:188      LDI R1,0
.org 0x139C
    POP16 RP1 ; ahn8_string.c:189      POP16 RP1
.org 0x139E
    STX [RP1],R0 ; ahn8_string.c:190      STX [RP1],R0
.org 0x13A0
    JMP 0x136F ; ahn8_string.c:192      JMP L_24
.org 0x13A3
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:198      LDXI16 RP0,[RP3+0]
.org 0x13A6
    JMP 0x13AD ; ahn8_string.c:199      JMP L_10
.org 0x13A9
    LDI16 RP0,0x0000 ; ahn8_string.c:201      LDI16 RP0,0
.org 0x13AD
    LDI16 RP1,0x000A ; ahn8_string.c:203      LDI16 RP1,10
.org 0x13B1
    ADD16 RP3,RP1 ; ahn8_string.c:204      ADD16 RP3,RP1
.org 0x13B3
    RET ; ahn8_string.c:205      RET
.org 0x13B4
    LDI16 RP1,0x0008 ; ahn8_string.c:209      LDI16 RP1,8
.org 0x13B8
    SUB16 RP3,RP1 ; ahn8_string.c:210      SUB16 RP3,RP1
.org 0x13BA
    LDI16 RP1,0xA000 ; ahn8_string.c:211      LDI16 RP1,0xA000
.org 0x13BE
    CMP16 RP3,RP1 ; ahn8_string.c:212      CMP16 RP3,RP1
.org 0x13C0
    BHS +3 ; ahn8_string.c:213      BHS +3
.org 0x13C2
    JMP 0x1AF3 ; ahn8_string.c:214      JMP __frame_fault
.org 0x13C5
    LDS16 RP0,[SP+6] ; ahn8_string.c:215      LDS16 RP0,[SP+6]
.org 0x13C8
    STXI16 [RP3+0],RP0 ; ahn8_string.c:216      STXI16 [RP3+0],RP0
.org 0x13CB
    LDS16 RP0,[SP+4] ; ahn8_string.c:217      LDS16 RP0,[SP+4]
.org 0x13CE
    STXI16 [RP3+2],RP0 ; ahn8_string.c:218      STXI16 [RP3+2],RP0
.org 0x13D1
    LDS16 RP0,[SP+2] ; ahn8_string.c:219      LDS16 RP0,[SP+2]
.org 0x13D4
    STXI16 [RP3+4],RP0 ; ahn8_string.c:220      STXI16 [RP3+4],RP0
.org 0x13D7
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:223      LDXI16 RP0,[RP3+0]
.org 0x13DA
    STXI16 [RP3+6],RP0 ; ahn8_string.c:224      STXI16 [RP3+6],RP0
.org 0x13DD
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:228      LDXI16 RP0,[RP3+4]
.org 0x13E0
    MOV16 RP2,RP0 ; ahn8_string.c:229      MOV16 RP2,RP0
.org 0x13E2
    DEC16 RP0 ; ahn8_string.c:230      DEC16 RP0
.org 0x13E4
    STXI16 [RP3+4],RP0 ; ahn8_string.c:231      STXI16 [RP3+4],RP0
.org 0x13E7
    MOV16 RP0,RP2 ; ahn8_string.c:232      MOV16 RP0,RP2
.org 0x13E9
    OR R0,R1 ; ahn8_string.c:233      OR R0,R1
.org 0x13EB
    BNE +3 ; ahn8_string.c:234      BNE +3
.org 0x13ED
    JMP 0x140E ; ahn8_string.c:235      JMP L_34
.org 0x13F0
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:236      LDXI16 RP0,[RP3+6]
.org 0x13F3
    MOV16 RP2,RP0 ; ahn8_string.c:237      MOV16 RP2,RP0
.org 0x13F5
    INC16 RP0 ; ahn8_string.c:238      INC16 RP0
.org 0x13F7
    STXI16 [RP3+6],RP0 ; ahn8_string.c:239      STXI16 [RP3+6],RP0
.org 0x13FA
    MOV16 RP0,RP2 ; ahn8_string.c:240      MOV16 RP0,RP2
.org 0x13FC
    PUSH16 RP0 ; ahn8_string.c:241      PUSH16 RP0
.org 0x13FE
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:242      LDXI16 RP0,[RP3+2]
.org 0x1401
    LDI R1,0x00 ; ahn8_string.c:243      LDI R1,0
.org 0x1404
    LDI R1,0x00 ; ahn8_string.c:244      LDI R1,0
.org 0x1407
    POP16 RP1 ; ahn8_string.c:245      POP16 RP1
.org 0x1409
    STX [RP1],R0 ; ahn8_string.c:246      STX [RP1],R0
.org 0x140B
    JMP 0x13DD ; ahn8_string.c:248      JMP L_32
.org 0x140E
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:252      LDXI16 RP0,[RP3+0]
.org 0x1411
    JMP 0x1418 ; ahn8_string.c:253      JMP L_27
.org 0x1414
    LDI16 RP0,0x0000 ; ahn8_string.c:255      LDI16 RP0,0
.org 0x1418
    LDI16 RP1,0x0008 ; ahn8_string.c:257      LDI16 RP1,8
.org 0x141C
    ADD16 RP3,RP1 ; ahn8_string.c:258      ADD16 RP3,RP1
.org 0x141E
    RET ; ahn8_string.c:259      RET
.org 0x141F
    LDI16 RP1,0x000C ; ahn8_string.c:263      LDI16 RP1,12
.org 0x1423
    SUB16 RP3,RP1 ; ahn8_string.c:264      SUB16 RP3,RP1
.org 0x1425
    LDI16 RP1,0xA000 ; ahn8_string.c:265      LDI16 RP1,0xA000
.org 0x1429
    CMP16 RP3,RP1 ; ahn8_string.c:266      CMP16 RP3,RP1
.org 0x142B
    BHS +3 ; ahn8_string.c:267      BHS +3
.org 0x142D
    JMP 0x1AF3 ; ahn8_string.c:268      JMP __frame_fault
.org 0x1430
    LDS16 RP0,[SP+6] ; ahn8_string.c:269      LDS16 RP0,[SP+6]
.org 0x1433
    STXI16 [RP3+0],RP0 ; ahn8_string.c:270      STXI16 [RP3+0],RP0
.org 0x1436
    LDS16 RP0,[SP+4] ; ahn8_string.c:271      LDS16 RP0,[SP+4]
.org 0x1439
    STXI16 [RP3+2],RP0 ; ahn8_string.c:272      STXI16 [RP3+2],RP0
.org 0x143C
    LDS16 RP0,[SP+2] ; ahn8_string.c:273      LDS16 RP0,[SP+2]
.org 0x143F
    STXI16 [RP3+4],RP0 ; ahn8_string.c:274      STXI16 [RP3+4],RP0
.org 0x1442
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:277      LDXI16 RP0,[RP3+0]
.org 0x1445
    STXI16 [RP3+6],RP0 ; ahn8_string.c:278      STXI16 [RP3+6],RP0
.org 0x1448
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:280      LDXI16 RP0,[RP3+2]
.org 0x144B
    STXI16 [RP3+8],RP0 ; ahn8_string.c:281      STXI16 [RP3+8],RP0
.org 0x144E
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:285      LDXI16 RP0,[RP3+4]
.org 0x1451
    MOV16 RP2,RP0 ; ahn8_string.c:286      MOV16 RP2,RP0
.org 0x1453
    DEC16 RP0 ; ahn8_string.c:287      DEC16 RP0
.org 0x1455
    STXI16 [RP3+4],RP0 ; ahn8_string.c:288      STXI16 [RP3+4],RP0
.org 0x1458
    MOV16 RP0,RP2 ; ahn8_string.c:289      MOV16 RP0,RP2
.org 0x145A
    OR R0,R1 ; ahn8_string.c:290      OR R0,R1
.org 0x145C
    BNE +3 ; ahn8_string.c:291      BNE +3
.org 0x145E
    JMP 0x14A1 ; ahn8_string.c:292      JMP L_43
.org 0x1461
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:294      LDXI16 RP0,[RP3+6]
.org 0x1464
    MOV16 RP2,RP0 ; ahn8_string.c:295      MOV16 RP2,RP0
.org 0x1466
    INC16 RP0 ; ahn8_string.c:296      INC16 RP0
.org 0x1468
    STXI16 [RP3+6],RP0 ; ahn8_string.c:297      STXI16 [RP3+6],RP0
.org 0x146B
    MOV16 RP0,RP2 ; ahn8_string.c:298      MOV16 RP0,RP2
.org 0x146D
    LDX R0,[RP0] ; ahn8_string.c:299      LDX R0,[RP0]
.org 0x146F
    LDI R1,0x00 ; ahn8_string.c:300      LDI R1,0
.org 0x1472
    PUSH16 RP0 ; ahn8_string.c:301      PUSH16 RP0
.org 0x1474
    LDXI16 RP0,[RP3+8] ; ahn8_string.c:302      LDXI16 RP0,[RP3+8]
.org 0x1477
    MOV16 RP2,RP0 ; ahn8_string.c:303      MOV16 RP2,RP0
.org 0x1479
    INC16 RP0 ; ahn8_string.c:304      INC16 RP0
.org 0x147B
    STXI16 [RP3+8],RP0 ; ahn8_string.c:305      STXI16 [RP3+8],RP0
.org 0x147E
    MOV16 RP0,RP2 ; ahn8_string.c:306      MOV16 RP0,RP2
.org 0x1480
    LDX R0,[RP0] ; ahn8_string.c:307      LDX R0,[RP0]
.org 0x1482
    LDI R1,0x00 ; ahn8_string.c:308      LDI R1,0
.org 0x1485
    MOV16 RP1,RP0 ; ahn8_string.c:309      MOV16 RP1,RP0
.org 0x1487
    POP16 RP0 ; ahn8_string.c:310      POP16 RP0
.org 0x1489
    SUB16 RP0,RP1 ; ahn8_string.c:311      SUB16 RP0,RP1
.org 0x148B
    STXI16 [RP3+10],RP0 ; ahn8_string.c:312      STXI16 [RP3+10],RP0
.org 0x148E
    LDXI16 RP0,[RP3+10] ; ahn8_string.c:315      LDXI16 RP0,[RP3+10]
.org 0x1491
    OR R0,R1 ; ahn8_string.c:316      OR R0,R1
.org 0x1493
    BNE +3 ; ahn8_string.c:317      BNE +3
.org 0x1495
    JMP 0x149E ; ahn8_string.c:318      JMP L_46
.org 0x1498
    LDXI16 RP0,[RP3+10] ; ahn8_string.c:319      LDXI16 RP0,[RP3+10]
.org 0x149B
    JMP 0x14AC ; ahn8_string.c:320      JMP L_35
.org 0x149E
    JMP 0x144E ; ahn8_string.c:325      JMP L_41
.org 0x14A1
    LDI16 RP0,0x0000 ; ahn8_string.c:329      LDI16 RP0,0x0000
.org 0x14A5
    JMP 0x14AC ; ahn8_string.c:330      JMP L_35
.org 0x14A8
    LDI16 RP0,0x0000 ; ahn8_string.c:332      LDI16 RP0,0
.org 0x14AC
    LDI16 RP1,0x000C ; ahn8_string.c:334      LDI16 RP1,12
.org 0x14B0
    ADD16 RP3,RP1 ; ahn8_string.c:335      ADD16 RP3,RP1
.org 0x14B2
    RET ; ahn8_string.c:336      RET
.org 0x14B3
    LDI16 RP1,0x0008 ; ahn8_string.c:340      LDI16 RP1,8
.org 0x14B7
    SUB16 RP3,RP1 ; ahn8_string.c:341      SUB16 RP3,RP1
.org 0x14B9
    LDI16 RP1,0xA000 ; ahn8_string.c:342      LDI16 RP1,0xA000
.org 0x14BD
    CMP16 RP3,RP1 ; ahn8_string.c:343      CMP16 RP3,RP1
.org 0x14BF
    BHS +3 ; ahn8_string.c:344      BHS +3
.org 0x14C1
    JMP 0x1AF3 ; ahn8_string.c:345      JMP __frame_fault
.org 0x14C4
    LDS16 RP0,[SP+6] ; ahn8_string.c:346      LDS16 RP0,[SP+6]
.org 0x14C7
    STXI16 [RP3+0],RP0 ; ahn8_string.c:347      STXI16 [RP3+0],RP0
.org 0x14CA
    LDS16 RP0,[SP+4] ; ahn8_string.c:348      LDS16 RP0,[SP+4]
.org 0x14CD
    STXI16 [RP3+2],RP0 ; ahn8_string.c:349      STXI16 [RP3+2],RP0
.org 0x14D0
    LDS16 RP0,[SP+2] ; ahn8_string.c:350      LDS16 RP0,[SP+2]
.org 0x14D3
    STXI16 [RP3+4],RP0 ; ahn8_string.c:351      STXI16 [RP3+4],RP0
.org 0x14D6
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:354      LDXI16 RP0,[RP3+0]
.org 0x14D9
    STXI16 [RP3+6],RP0 ; ahn8_string.c:355      STXI16 [RP3+6],RP0
.org 0x14DC
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:359      LDXI16 RP0,[RP3+4]
.org 0x14DF
    MOV16 RP2,RP0 ; ahn8_string.c:360      MOV16 RP2,RP0
.org 0x14E1
    DEC16 RP0 ; ahn8_string.c:361      DEC16 RP0
.org 0x14E3
    STXI16 [RP3+4],RP0 ; ahn8_string.c:362      STXI16 [RP3+4],RP0
.org 0x14E6
    MOV16 RP0,RP2 ; ahn8_string.c:363      MOV16 RP0,RP2
.org 0x14E8
    OR R0,R1 ; ahn8_string.c:364      OR R0,R1
.org 0x14EA
    BNE +3 ; ahn8_string.c:365      BNE +3
.org 0x14EC
    JMP 0x1527 ; ahn8_string.c:366      JMP L_55
.org 0x14EF
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:368      LDXI16 RP0,[RP3+6]
.org 0x14F2
    LDX R0,[RP0] ; ahn8_string.c:369      LDX R0,[RP0]
.org 0x14F4
    LDI R1,0x00 ; ahn8_string.c:370      LDI R1,0
.org 0x14F7
    PUSH16 RP0 ; ahn8_string.c:371      PUSH16 RP0
.org 0x14F9
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:372      LDXI16 RP0,[RP3+2]
.org 0x14FC
    LDI R1,0x00 ; ahn8_string.c:373      LDI R1,0
.org 0x14FF
    MOV16 RP1,RP0 ; ahn8_string.c:374      MOV16 RP1,RP0
.org 0x1501
    POP16 RP0 ; ahn8_string.c:375      POP16 RP0
.org 0x1503
    CMP16 RP0,RP1 ; ahn8_string.c:376      CMP16 RP0,RP1
.org 0x1505
    LDI16 RP0,0x0001 ; ahn8_string.c:377      LDI16 RP0,1
.org 0x1509
    BEQ +4 ; ahn8_string.c:378      BEQ +4
.org 0x150B
    LDI16 RP0,0x0000 ; ahn8_string.c:379      LDI16 RP0,0
.org 0x150F
    OR R0,R1 ; ahn8_string.c:380      OR R0,R1
.org 0x1511
    BNE +3 ; ahn8_string.c:381      BNE +3
.org 0x1513
    JMP 0x151C ; ahn8_string.c:382      JMP L_57
.org 0x1516
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:383      LDXI16 RP0,[RP3+6]
.org 0x1519
    JMP 0x1532 ; ahn8_string.c:384      JMP L_48
.org 0x151C
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:387      LDXI16 RP0,[RP3+6]
.org 0x151F
    INC16 RP0 ; ahn8_string.c:388      INC16 RP0
.org 0x1521
    STXI16 [RP3+6],RP0 ; ahn8_string.c:389      STXI16 [RP3+6],RP0
.org 0x1524
    JMP 0x14DC ; ahn8_string.c:393      JMP L_53
.org 0x1527
    LDI16 RP0,0x0000 ; ahn8_string.c:397      LDI16 RP0,0x0000
.org 0x152B
    JMP 0x1532 ; ahn8_string.c:398      JMP L_48
.org 0x152E
    LDI16 RP0,0x0000 ; ahn8_string.c:400      LDI16 RP0,0
.org 0x1532
    LDI16 RP1,0x0008 ; ahn8_string.c:402      LDI16 RP1,8
.org 0x1536
    ADD16 RP3,RP1 ; ahn8_string.c:403      ADD16 RP3,RP1
.org 0x1538
    RET ; ahn8_string.c:404      RET
.org 0x1539
    LDI16 RP1,0x0008 ; ahn8_string.c:408      LDI16 RP1,8
.org 0x153D
    SUB16 RP3,RP1 ; ahn8_string.c:409      SUB16 RP3,RP1
.org 0x153F
    LDI16 RP1,0xA000 ; ahn8_string.c:410      LDI16 RP1,0xA000
.org 0x1543
    CMP16 RP3,RP1 ; ahn8_string.c:411      CMP16 RP3,RP1
.org 0x1545
    BHS +3 ; ahn8_string.c:412      BHS +3
.org 0x1547
    JMP 0x1AF3 ; ahn8_string.c:413      JMP __frame_fault
.org 0x154A
    LDS16 RP0,[SP+2] ; ahn8_string.c:414      LDS16 RP0,[SP+2]
.org 0x154D
    STXI16 [RP3+0],RP0 ; ahn8_string.c:415      STXI16 [RP3+0],RP0
.org 0x1550
    LDI16 RP0,0x0000 ; ahn8_string.c:418      LDI16 RP0,0x0000
.org 0x1554
    STXI16 [RP3+2],RP0 ; ahn8_string.c:419      STXI16 [RP3+2],RP0
.org 0x1557
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:423      LDXI16 RP0,[RP3+0]
.org 0x155A
    MOV16 RP2,RP0 ; ahn8_string.c:424      MOV16 RP2,RP0
.org 0x155C
    INC16 RP0 ; ahn8_string.c:425      INC16 RP0
.org 0x155E
    STXI16 [RP3+0],RP0 ; ahn8_string.c:426      STXI16 [RP3+0],RP0
.org 0x1561
    MOV16 RP0,RP2 ; ahn8_string.c:427      MOV16 RP0,RP2
.org 0x1563
    LDX R0,[RP0] ; ahn8_string.c:428      LDX R0,[RP0]
.org 0x1565
    LDI R1,0x00 ; ahn8_string.c:429      LDI R1,0
.org 0x1568
    OR R0,R1 ; ahn8_string.c:430      OR R0,R1
.org 0x156A
    BNE +3 ; ahn8_string.c:431      BNE +3
.org 0x156C
    JMP 0x157A ; ahn8_string.c:432      JMP L_66
.org 0x156F
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:433      LDXI16 RP0,[RP3+2]
.org 0x1572
    INC16 RP0 ; ahn8_string.c:434      INC16 RP0
.org 0x1574
    STXI16 [RP3+2],RP0 ; ahn8_string.c:435      STXI16 [RP3+2],RP0
.org 0x1577
    JMP 0x1557 ; ahn8_string.c:437      JMP L_64
.org 0x157A
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:441      LDXI16 RP0,[RP3+2]
.org 0x157D
    JMP 0x1584 ; ahn8_string.c:442      JMP L_59
.org 0x1580
    LDI16 RP0,0x0000 ; ahn8_string.c:444      LDI16 RP0,0
.org 0x1584
    LDI16 RP1,0x0008 ; ahn8_string.c:446      LDI16 RP1,8
.org 0x1588
    ADD16 RP3,RP1 ; ahn8_string.c:447      ADD16 RP3,RP1
.org 0x158A
    RET ; ahn8_string.c:448      RET
.org 0x158B
    LDI16 RP1,0x0008 ; ahn8_string.c:452      LDI16 RP1,8
.org 0x158F
    SUB16 RP3,RP1 ; ahn8_string.c:453      SUB16 RP3,RP1
.org 0x1591
    LDI16 RP1,0xA000 ; ahn8_string.c:454      LDI16 RP1,0xA000
.org 0x1595
    CMP16 RP3,RP1 ; ahn8_string.c:455      CMP16 RP3,RP1
.org 0x1597
    BHS +3 ; ahn8_string.c:456      BHS +3
.org 0x1599
    JMP 0x1AF3 ; ahn8_string.c:457      JMP __frame_fault
.org 0x159C
    LDS16 RP0,[SP+4] ; ahn8_string.c:458      LDS16 RP0,[SP+4]
.org 0x159F
    STXI16 [RP3+0],RP0 ; ahn8_string.c:459      STXI16 [RP3+0],RP0
.org 0x15A2
    LDS16 RP0,[SP+2] ; ahn8_string.c:460      LDS16 RP0,[SP+2]
.org 0x15A5
    STXI16 [RP3+2],RP0 ; ahn8_string.c:461      STXI16 [RP3+2],RP0
.org 0x15A8
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:464      LDXI16 RP0,[RP3+0]
.org 0x15AB
    STXI16 [RP3+4],RP0 ; ahn8_string.c:465      STXI16 [RP3+4],RP0
.org 0x15AE
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:469      LDXI16 RP0,[RP3+0]
.org 0x15B1
    MOV16 RP2,RP0 ; ahn8_string.c:470      MOV16 RP2,RP0
.org 0x15B3
    INC16 RP0 ; ahn8_string.c:471      INC16 RP0
.org 0x15B5
    STXI16 [RP3+0],RP0 ; ahn8_string.c:472      STXI16 [RP3+0],RP0
.org 0x15B8
    MOV16 RP0,RP2 ; ahn8_string.c:473      MOV16 RP0,RP2
.org 0x15BA
    PUSH16 RP0 ; ahn8_string.c:474      PUSH16 RP0
.org 0x15BC
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:475      LDXI16 RP0,[RP3+2]
.org 0x15BF
    MOV16 RP2,RP0 ; ahn8_string.c:476      MOV16 RP2,RP0
.org 0x15C1
    INC16 RP0 ; ahn8_string.c:477      INC16 RP0
.org 0x15C3
    STXI16 [RP3+2],RP0 ; ahn8_string.c:478      STXI16 [RP3+2],RP0
.org 0x15C6
    MOV16 RP0,RP2 ; ahn8_string.c:479      MOV16 RP0,RP2
.org 0x15C8
    LDX R0,[RP0] ; ahn8_string.c:480      LDX R0,[RP0]
.org 0x15CA
    LDI R1,0x00 ; ahn8_string.c:481      LDI R1,0
.org 0x15CD
    LDI R1,0x00 ; ahn8_string.c:482      LDI R1,0
.org 0x15D0
    POP16 RP1 ; ahn8_string.c:483      POP16 RP1
.org 0x15D2
    STX [RP1],R0 ; ahn8_string.c:484      STX [RP1],R0
.org 0x15D4
    LDI16 RP1,0x0000 ; ahn8_string.c:485      LDI16 RP1,0x0000
.org 0x15D8
    CMP16 RP0,RP1 ; ahn8_string.c:486      CMP16 RP0,RP1
.org 0x15DA
    LDI16 RP0,0x0001 ; ahn8_string.c:487      LDI16 RP0,1
.org 0x15DE
    BNE +4 ; ahn8_string.c:488      BNE +4
.org 0x15E0
    LDI16 RP0,0x0000 ; ahn8_string.c:489      LDI16 RP0,0
.org 0x15E4
    OR R0,R1 ; ahn8_string.c:490      OR R0,R1
.org 0x15E6
    BNE +3 ; ahn8_string.c:491      BNE +3
.org 0x15E8
    JMP 0x15EE ; ahn8_string.c:492      JMP L_74
.org 0x15EB
    JMP 0x15AE ; ahn8_string.c:495      JMP L_72
.org 0x15EE
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:499      LDXI16 RP0,[RP3+4]
.org 0x15F1
    JMP 0x15F8 ; ahn8_string.c:500      JMP L_67
.org 0x15F4
    LDI16 RP0,0x0000 ; ahn8_string.c:502      LDI16 RP0,0
.org 0x15F8
    LDI16 RP1,0x0008 ; ahn8_string.c:504      LDI16 RP1,8
.org 0x15FC
    ADD16 RP3,RP1 ; ahn8_string.c:505      ADD16 RP3,RP1
.org 0x15FE
    RET ; ahn8_string.c:506      RET
.org 0x15FF
    LDI16 RP1,0x0008 ; ahn8_string.c:510      LDI16 RP1,8
.org 0x1603
    SUB16 RP3,RP1 ; ahn8_string.c:511      SUB16 RP3,RP1
.org 0x1605
    LDI16 RP1,0xA000 ; ahn8_string.c:512      LDI16 RP1,0xA000
.org 0x1609
    CMP16 RP3,RP1 ; ahn8_string.c:513      CMP16 RP3,RP1
.org 0x160B
    BHS +3 ; ahn8_string.c:514      BHS +3
.org 0x160D
    JMP 0x1AF3 ; ahn8_string.c:515      JMP __frame_fault
.org 0x1610
    LDS16 RP0,[SP+6] ; ahn8_string.c:516      LDS16 RP0,[SP+6]
.org 0x1613
    STXI16 [RP3+0],RP0 ; ahn8_string.c:517      STXI16 [RP3+0],RP0
.org 0x1616
    LDS16 RP0,[SP+4] ; ahn8_string.c:518      LDS16 RP0,[SP+4]
.org 0x1619
    STXI16 [RP3+2],RP0 ; ahn8_string.c:519      STXI16 [RP3+2],RP0
.org 0x161C
    LDS16 RP0,[SP+2] ; ahn8_string.c:520      LDS16 RP0,[SP+2]
.org 0x161F
    STXI16 [RP3+4],RP0 ; ahn8_string.c:521      STXI16 [RP3+4],RP0
.org 0x1622
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:524      LDXI16 RP0,[RP3+0]
.org 0x1625
    STXI16 [RP3+6],RP0 ; ahn8_string.c:525      STXI16 [RP3+6],RP0
.org 0x1628
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:529      LDXI16 RP0,[RP3+4]
.org 0x162B
    OR R0,R1 ; ahn8_string.c:530      OR R0,R1
.org 0x162D
    BNE +3 ; ahn8_string.c:531      BNE +3
.org 0x162F
    JMP 0x1647 ; ahn8_string.c:532      JMP L_84
.org 0x1632
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:533      LDXI16 RP0,[RP3+2]
.org 0x1635
    LDX R0,[RP0] ; ahn8_string.c:534      LDX R0,[RP0]
.org 0x1637
    LDI R1,0x00 ; ahn8_string.c:535      LDI R1,0
.org 0x163A
    OR R0,R1 ; ahn8_string.c:536      OR R0,R1
.org 0x163C
    LDI16 RP0,0x0000 ; ahn8_string.c:537      LDI16 RP0,0
.org 0x1640
    BEQ +2 ; ahn8_string.c:538      BEQ +2
.org 0x1642
    INC16 RP0 ; ahn8_string.c:539      INC16 RP0
.org 0x1644
    JMP 0x164B ; ahn8_string.c:540      JMP L_85
.org 0x1647
    LDI16 RP0,0x0000 ; ahn8_string.c:542      LDI16 RP0,0
.org 0x164B
    OR R0,R1 ; ahn8_string.c:544      OR R0,R1
.org 0x164D
    BNE +3 ; ahn8_string.c:545      BNE +3
.org 0x164F
    JMP 0x1683 ; ahn8_string.c:546      JMP L_83
.org 0x1652
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:547      LDXI16 RP0,[RP3+0]
.org 0x1655
    MOV16 RP2,RP0 ; ahn8_string.c:548      MOV16 RP2,RP0
.org 0x1657
    INC16 RP0 ; ahn8_string.c:549      INC16 RP0
.org 0x1659
    STXI16 [RP3+0],RP0 ; ahn8_string.c:550      STXI16 [RP3+0],RP0
.org 0x165C
    MOV16 RP0,RP2 ; ahn8_string.c:551      MOV16 RP0,RP2
.org 0x165E
    PUSH16 RP0 ; ahn8_string.c:552      PUSH16 RP0
.org 0x1660
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:553      LDXI16 RP0,[RP3+2]
.org 0x1663
    MOV16 RP2,RP0 ; ahn8_string.c:554      MOV16 RP2,RP0
.org 0x1665
    INC16 RP0 ; ahn8_string.c:555      INC16 RP0
.org 0x1667
    STXI16 [RP3+2],RP0 ; ahn8_string.c:556      STXI16 [RP3+2],RP0
.org 0x166A
    MOV16 RP0,RP2 ; ahn8_string.c:557      MOV16 RP0,RP2
.org 0x166C
    LDX R0,[RP0] ; ahn8_string.c:558      LDX R0,[RP0]
.org 0x166E
    LDI R1,0x00 ; ahn8_string.c:559      LDI R1,0
.org 0x1671
    LDI R1,0x00 ; ahn8_string.c:560      LDI R1,0
.org 0x1674
    POP16 RP1 ; ahn8_string.c:561      POP16 RP1
.org 0x1676
    STX [RP1],R0 ; ahn8_string.c:562      STX [RP1],R0
.org 0x1678
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:563      LDXI16 RP0,[RP3+4]
.org 0x167B
    DEC16 RP0 ; ahn8_string.c:564      DEC16 RP0
.org 0x167D
    STXI16 [RP3+4],RP0 ; ahn8_string.c:565      STXI16 [RP3+4],RP0
.org 0x1680
    JMP 0x1628 ; ahn8_string.c:568      JMP L_81
.org 0x1683
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:573      LDXI16 RP0,[RP3+4]
.org 0x1686
    MOV16 RP2,RP0 ; ahn8_string.c:574      MOV16 RP2,RP0
.org 0x1688
    DEC16 RP0 ; ahn8_string.c:575      DEC16 RP0
.org 0x168A
    STXI16 [RP3+4],RP0 ; ahn8_string.c:576      STXI16 [RP3+4],RP0
.org 0x168D
    MOV16 RP0,RP2 ; ahn8_string.c:577      MOV16 RP0,RP2
.org 0x168F
    OR R0,R1 ; ahn8_string.c:578      OR R0,R1
.org 0x1691
    BNE +3 ; ahn8_string.c:579      BNE +3
.org 0x1693
    JMP 0x16B2 ; ahn8_string.c:580      JMP L_90
.org 0x1696
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:581      LDXI16 RP0,[RP3+0]
.org 0x1699
    MOV16 RP2,RP0 ; ahn8_string.c:582      MOV16 RP2,RP0
.org 0x169B
    INC16 RP0 ; ahn8_string.c:583      INC16 RP0
.org 0x169D
    STXI16 [RP3+0],RP0 ; ahn8_string.c:584      STXI16 [RP3+0],RP0
.org 0x16A0
    MOV16 RP0,RP2 ; ahn8_string.c:585      MOV16 RP0,RP2
.org 0x16A2
    PUSH16 RP0 ; ahn8_string.c:586      PUSH16 RP0
.org 0x16A4
    LDI16 RP0,0x0000 ; ahn8_string.c:587      LDI16 RP0,0x0000
.org 0x16A8
    LDI R1,0x00 ; ahn8_string.c:588      LDI R1,0
.org 0x16AB
    POP16 RP1 ; ahn8_string.c:589      POP16 RP1
.org 0x16AD
    STX [RP1],R0 ; ahn8_string.c:590      STX [RP1],R0
.org 0x16AF
    JMP 0x1683 ; ahn8_string.c:592      JMP L_88
.org 0x16B2
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:596      LDXI16 RP0,[RP3+6]
.org 0x16B5
    JMP 0x16BC ; ahn8_string.c:597      JMP L_76
.org 0x16B8
    LDI16 RP0,0x0000 ; ahn8_string.c:599      LDI16 RP0,0
.org 0x16BC
    LDI16 RP1,0x0008 ; ahn8_string.c:601      LDI16 RP1,8
.org 0x16C0
    ADD16 RP3,RP1 ; ahn8_string.c:602      ADD16 RP3,RP1
.org 0x16C2
    RET ; ahn8_string.c:603      RET
.org 0x16C3
    LDI16 RP1,0x000A ; ahn8_string.c:607      LDI16 RP1,10
.org 0x16C7
    SUB16 RP3,RP1 ; ahn8_string.c:608      SUB16 RP3,RP1
.org 0x16C9
    LDI16 RP1,0xA000 ; ahn8_string.c:609      LDI16 RP1,0xA000
.org 0x16CD
    CMP16 RP3,RP1 ; ahn8_string.c:610      CMP16 RP3,RP1
.org 0x16CF
    BHS +3 ; ahn8_string.c:611      BHS +3
.org 0x16D1
    JMP 0x1AF3 ; ahn8_string.c:612      JMP __frame_fault
.org 0x16D4
    LDS16 RP0,[SP+4] ; ahn8_string.c:613      LDS16 RP0,[SP+4]
.org 0x16D7
    STXI16 [RP3+0],RP0 ; ahn8_string.c:614      STXI16 [RP3+0],RP0
.org 0x16DA
    LDS16 RP0,[SP+2] ; ahn8_string.c:615      LDS16 RP0,[SP+2]
.org 0x16DD
    STXI16 [RP3+2],RP0 ; ahn8_string.c:616      STXI16 [RP3+2],RP0
.org 0x16E0
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:619      LDXI16 RP0,[RP3+0]
.org 0x16E3
    STXI16 [RP3+4],RP0 ; ahn8_string.c:620      STXI16 [RP3+4],RP0
.org 0x16E6
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:624      LDXI16 RP0,[RP3+0]
.org 0x16E9
    LDX R0,[RP0] ; ahn8_string.c:625      LDX R0,[RP0]
.org 0x16EB
    LDI R1,0x00 ; ahn8_string.c:626      LDI R1,0
.org 0x16EE
    OR R0,R1 ; ahn8_string.c:627      OR R0,R1
.org 0x16F0
    BNE +3 ; ahn8_string.c:628      BNE +3
.org 0x16F2
    JMP 0x1700 ; ahn8_string.c:629      JMP L_98
.org 0x16F5
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:630      LDXI16 RP0,[RP3+0]
.org 0x16F8
    INC16 RP0 ; ahn8_string.c:631      INC16 RP0
.org 0x16FA
    STXI16 [RP3+0],RP0 ; ahn8_string.c:632      STXI16 [RP3+0],RP0
.org 0x16FD
    JMP 0x16E6 ; ahn8_string.c:634      JMP L_96
.org 0x1700
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:638      LDXI16 RP0,[RP3+0]
.org 0x1703
    PUSH16 RP0 ; ahn8_string.c:639      PUSH16 RP0
.org 0x1705
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:640      LDXI16 RP0,[RP3+2]
.org 0x1708
    PUSH16 RP0 ; ahn8_string.c:641      PUSH16 RP0
.org 0x170A
    CALL 0x158B ; ahn8_string.c:642      CALL c_737472637079
.org 0x170D
    ADJSP +4 ; ahn8_string.c:643      ADJSP +4
.org 0x170F
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:645      LDXI16 RP0,[RP3+4]
.org 0x1712
    JMP 0x1719 ; ahn8_string.c:646      JMP L_91
.org 0x1715
    LDI16 RP0,0x0000 ; ahn8_string.c:648      LDI16 RP0,0
.org 0x1719
    LDI16 RP1,0x000A ; ahn8_string.c:650      LDI16 RP1,10
.org 0x171D
    ADD16 RP3,RP1 ; ahn8_string.c:651      ADD16 RP3,RP1
.org 0x171F
    RET ; ahn8_string.c:652      RET
.org 0x1720
    LDI16 RP1,0x0008 ; ahn8_string.c:656      LDI16 RP1,8
.org 0x1724
    SUB16 RP3,RP1 ; ahn8_string.c:657      SUB16 RP3,RP1
.org 0x1726
    LDI16 RP1,0xA000 ; ahn8_string.c:658      LDI16 RP1,0xA000
.org 0x172A
    CMP16 RP3,RP1 ; ahn8_string.c:659      CMP16 RP3,RP1
.org 0x172C
    BHS +3 ; ahn8_string.c:660      BHS +3
.org 0x172E
    JMP 0x1AF3 ; ahn8_string.c:661      JMP __frame_fault
.org 0x1731
    LDS16 RP0,[SP+6] ; ahn8_string.c:662      LDS16 RP0,[SP+6]
.org 0x1734
    STXI16 [RP3+0],RP0 ; ahn8_string.c:663      STXI16 [RP3+0],RP0
.org 0x1737
    LDS16 RP0,[SP+4] ; ahn8_string.c:664      LDS16 RP0,[SP+4]
.org 0x173A
    STXI16 [RP3+2],RP0 ; ahn8_string.c:665      STXI16 [RP3+2],RP0
.org 0x173D
    LDS16 RP0,[SP+2] ; ahn8_string.c:666      LDS16 RP0,[SP+2]
.org 0x1740
    STXI16 [RP3+4],RP0 ; ahn8_string.c:667      STXI16 [RP3+4],RP0
.org 0x1743
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:670      LDXI16 RP0,[RP3+0]
.org 0x1746
    STXI16 [RP3+6],RP0 ; ahn8_string.c:671      STXI16 [RP3+6],RP0
.org 0x1749
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:675      LDXI16 RP0,[RP3+0]
.org 0x174C
    LDX R0,[RP0] ; ahn8_string.c:676      LDX R0,[RP0]
.org 0x174E
    LDI R1,0x00 ; ahn8_string.c:677      LDI R1,0
.org 0x1751
    OR R0,R1 ; ahn8_string.c:678      OR R0,R1
.org 0x1753
    BNE +3 ; ahn8_string.c:679      BNE +3
.org 0x1755
    JMP 0x1763 ; ahn8_string.c:680      JMP L_106
.org 0x1758
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:681      LDXI16 RP0,[RP3+0]
.org 0x175B
    INC16 RP0 ; ahn8_string.c:682      INC16 RP0
.org 0x175D
    STXI16 [RP3+0],RP0 ; ahn8_string.c:683      STXI16 [RP3+0],RP0
.org 0x1760
    JMP 0x1749 ; ahn8_string.c:685      JMP L_104
.org 0x1763
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:690      LDXI16 RP0,[RP3+4]
.org 0x1766
    OR R0,R1 ; ahn8_string.c:691      OR R0,R1
.org 0x1768
    BNE +3 ; ahn8_string.c:692      BNE +3
.org 0x176A
    JMP 0x1782 ; ahn8_string.c:693      JMP L_111
.org 0x176D
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:694      LDXI16 RP0,[RP3+2]
.org 0x1770
    LDX R0,[RP0] ; ahn8_string.c:695      LDX R0,[RP0]
.org 0x1772
    LDI R1,0x00 ; ahn8_string.c:696      LDI R1,0
.org 0x1775
    OR R0,R1 ; ahn8_string.c:697      OR R0,R1
.org 0x1777
    LDI16 RP0,0x0000 ; ahn8_string.c:698      LDI16 RP0,0
.org 0x177B
    BEQ +2 ; ahn8_string.c:699      BEQ +2
.org 0x177D
    INC16 RP0 ; ahn8_string.c:700      INC16 RP0
.org 0x177F
    JMP 0x1786 ; ahn8_string.c:701      JMP L_112
.org 0x1782
    LDI16 RP0,0x0000 ; ahn8_string.c:703      LDI16 RP0,0
.org 0x1786
    OR R0,R1 ; ahn8_string.c:705      OR R0,R1
.org 0x1788
    BNE +3 ; ahn8_string.c:706      BNE +3
.org 0x178A
    JMP 0x17BE ; ahn8_string.c:707      JMP L_110
.org 0x178D
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:708      LDXI16 RP0,[RP3+0]
.org 0x1790
    MOV16 RP2,RP0 ; ahn8_string.c:709      MOV16 RP2,RP0
.org 0x1792
    INC16 RP0 ; ahn8_string.c:710      INC16 RP0
.org 0x1794
    STXI16 [RP3+0],RP0 ; ahn8_string.c:711      STXI16 [RP3+0],RP0
.org 0x1797
    MOV16 RP0,RP2 ; ahn8_string.c:712      MOV16 RP0,RP2
.org 0x1799
    PUSH16 RP0 ; ahn8_string.c:713      PUSH16 RP0
.org 0x179B
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:714      LDXI16 RP0,[RP3+2]
.org 0x179E
    MOV16 RP2,RP0 ; ahn8_string.c:715      MOV16 RP2,RP0
.org 0x17A0
    INC16 RP0 ; ahn8_string.c:716      INC16 RP0
.org 0x17A2
    STXI16 [RP3+2],RP0 ; ahn8_string.c:717      STXI16 [RP3+2],RP0
.org 0x17A5
    MOV16 RP0,RP2 ; ahn8_string.c:718      MOV16 RP0,RP2
.org 0x17A7
    LDX R0,[RP0] ; ahn8_string.c:719      LDX R0,[RP0]
.org 0x17A9
    LDI R1,0x00 ; ahn8_string.c:720      LDI R1,0
.org 0x17AC
    LDI R1,0x00 ; ahn8_string.c:721      LDI R1,0
.org 0x17AF
    POP16 RP1 ; ahn8_string.c:722      POP16 RP1
.org 0x17B1
    STX [RP1],R0 ; ahn8_string.c:723      STX [RP1],R0
.org 0x17B3
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:724      LDXI16 RP0,[RP3+4]
.org 0x17B6
    DEC16 RP0 ; ahn8_string.c:725      DEC16 RP0
.org 0x17B8
    STXI16 [RP3+4],RP0 ; ahn8_string.c:726      STXI16 [RP3+4],RP0
.org 0x17BB
    JMP 0x1763 ; ahn8_string.c:729      JMP L_108
.org 0x17BE
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:733      LDXI16 RP0,[RP3+0]
.org 0x17C1
    PUSH16 RP0 ; ahn8_string.c:734      PUSH16 RP0
.org 0x17C3
    LDI16 RP0,0x0000 ; ahn8_string.c:735      LDI16 RP0,0x0000
.org 0x17C7
    LDI R1,0x00 ; ahn8_string.c:736      LDI R1,0
.org 0x17CA
    POP16 RP1 ; ahn8_string.c:737      POP16 RP1
.org 0x17CC
    STX [RP1],R0 ; ahn8_string.c:738      STX [RP1],R0
.org 0x17CE
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:740      LDXI16 RP0,[RP3+6]
.org 0x17D1
    JMP 0x17D8 ; ahn8_string.c:741      JMP L_99
.org 0x17D4
    LDI16 RP0,0x0000 ; ahn8_string.c:743      LDI16 RP0,0
.org 0x17D8
    LDI16 RP1,0x0008 ; ahn8_string.c:745      LDI16 RP1,8
.org 0x17DC
    ADD16 RP3,RP1 ; ahn8_string.c:746      ADD16 RP3,RP1
.org 0x17DE
    RET ; ahn8_string.c:747      RET
.org 0x17DF
    LDI16 RP1,0x0008 ; ahn8_string.c:751      LDI16 RP1,8
.org 0x17E3
    SUB16 RP3,RP1 ; ahn8_string.c:752      SUB16 RP3,RP1
.org 0x17E5
    LDI16 RP1,0xA000 ; ahn8_string.c:753      LDI16 RP1,0xA000
.org 0x17E9
    CMP16 RP3,RP1 ; ahn8_string.c:754      CMP16 RP3,RP1
.org 0x17EB
    BHS +3 ; ahn8_string.c:755      BHS +3
.org 0x17ED
    JMP 0x1AF3 ; ahn8_string.c:756      JMP __frame_fault
.org 0x17F0
    LDS16 RP0,[SP+4] ; ahn8_string.c:757      LDS16 RP0,[SP+4]
.org 0x17F3
    STXI16 [RP3+0],RP0 ; ahn8_string.c:758      STXI16 [RP3+0],RP0
.org 0x17F6
    LDS16 RP0,[SP+2] ; ahn8_string.c:759      LDS16 RP0,[SP+2]
.org 0x17F9
    STXI16 [RP3+2],RP0 ; ahn8_string.c:760      STXI16 [RP3+2],RP0
.org 0x17FC
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:764      LDXI16 RP0,[RP3+0]
.org 0x17FF
    LDX R0,[RP0] ; ahn8_string.c:765      LDX R0,[RP0]
.org 0x1801
    LDI R1,0x00 ; ahn8_string.c:766      LDI R1,0
.org 0x1804
    OR R0,R1 ; ahn8_string.c:767      OR R0,R1
.org 0x1806
    BNE +3 ; ahn8_string.c:768      BNE +3
.org 0x1808
    JMP 0x183A ; ahn8_string.c:769      JMP L_121
.org 0x180B
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:770      LDXI16 RP0,[RP3+0]
.org 0x180E
    LDX R0,[RP0] ; ahn8_string.c:771      LDX R0,[RP0]
.org 0x1810
    LDI R1,0x00 ; ahn8_string.c:772      LDI R1,0
.org 0x1813
    PUSH16 RP0 ; ahn8_string.c:773      PUSH16 RP0
.org 0x1815
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:774      LDXI16 RP0,[RP3+2]
.org 0x1818
    LDX R0,[RP0] ; ahn8_string.c:775      LDX R0,[RP0]
.org 0x181A
    LDI R1,0x00 ; ahn8_string.c:776      LDI R1,0
.org 0x181D
    MOV16 RP1,RP0 ; ahn8_string.c:777      MOV16 RP1,RP0
.org 0x181F
    POP16 RP0 ; ahn8_string.c:778      POP16 RP0
.org 0x1821
    CMP16 RP0,RP1 ; ahn8_string.c:779      CMP16 RP0,RP1
.org 0x1823
    LDI16 RP0,0x0001 ; ahn8_string.c:780      LDI16 RP0,1
.org 0x1827
    BEQ +4 ; ahn8_string.c:781      BEQ +4
.org 0x1829
    LDI16 RP0,0x0000 ; ahn8_string.c:782      LDI16 RP0,0
.org 0x182D
    OR R0,R1 ; ahn8_string.c:783      OR R0,R1
.org 0x182F
    LDI16 RP0,0x0000 ; ahn8_string.c:784      LDI16 RP0,0
.org 0x1833
    BEQ +2 ; ahn8_string.c:785      BEQ +2
.org 0x1835
    INC16 RP0 ; ahn8_string.c:786      INC16 RP0
.org 0x1837
    JMP 0x183E ; ahn8_string.c:787      JMP L_122
.org 0x183A
    LDI16 RP0,0x0000 ; ahn8_string.c:789      LDI16 RP0,0
.org 0x183E
    OR R0,R1 ; ahn8_string.c:791      OR R0,R1
.org 0x1840
    BNE +3 ; ahn8_string.c:792      BNE +3
.org 0x1842
    JMP 0x1858 ; ahn8_string.c:793      JMP L_120
.org 0x1845
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:794      LDXI16 RP0,[RP3+0]
.org 0x1848
    INC16 RP0 ; ahn8_string.c:795      INC16 RP0
.org 0x184A
    STXI16 [RP3+0],RP0 ; ahn8_string.c:796      STXI16 [RP3+0],RP0
.org 0x184D
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:797      LDXI16 RP0,[RP3+2]
.org 0x1850
    INC16 RP0 ; ahn8_string.c:798      INC16 RP0
.org 0x1852
    STXI16 [RP3+2],RP0 ; ahn8_string.c:799      STXI16 [RP3+2],RP0
.org 0x1855
    JMP 0x17FC ; ahn8_string.c:802      JMP L_118
.org 0x1858
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:806      LDXI16 RP0,[RP3+0]
.org 0x185B
    LDX R0,[RP0] ; ahn8_string.c:807      LDX R0,[RP0]
.org 0x185D
    LDI R1,0x00 ; ahn8_string.c:808      LDI R1,0
.org 0x1860
    PUSH16 RP0 ; ahn8_string.c:809      PUSH16 RP0
.org 0x1862
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:810      LDXI16 RP0,[RP3+2]
.org 0x1865
    LDX R0,[RP0] ; ahn8_string.c:811      LDX R0,[RP0]
.org 0x1867
    LDI R1,0x00 ; ahn8_string.c:812      LDI R1,0
.org 0x186A
    MOV16 RP1,RP0 ; ahn8_string.c:813      MOV16 RP1,RP0
.org 0x186C
    POP16 RP0 ; ahn8_string.c:814      POP16 RP0
.org 0x186E
    SUB16 RP0,RP1 ; ahn8_string.c:815      SUB16 RP0,RP1
.org 0x1870
    JMP 0x1877 ; ahn8_string.c:816      JMP L_114
.org 0x1873
    LDI16 RP0,0x0000 ; ahn8_string.c:818      LDI16 RP0,0
.org 0x1877
    LDI16 RP1,0x0008 ; ahn8_string.c:820      LDI16 RP1,8
.org 0x187B
    ADD16 RP3,RP1 ; ahn8_string.c:821      ADD16 RP3,RP1
.org 0x187D
    RET ; ahn8_string.c:822      RET
.org 0x187E
    LDI16 RP1,0x0008 ; ahn8_string.c:826      LDI16 RP1,8
.org 0x1882
    SUB16 RP3,RP1 ; ahn8_string.c:827      SUB16 RP3,RP1
.org 0x1884
    LDI16 RP1,0xA000 ; ahn8_string.c:828      LDI16 RP1,0xA000
.org 0x1888
    CMP16 RP3,RP1 ; ahn8_string.c:829      CMP16 RP3,RP1
.org 0x188A
    BHS +3 ; ahn8_string.c:830      BHS +3
.org 0x188C
    JMP 0x1AF3 ; ahn8_string.c:831      JMP __frame_fault
.org 0x188F
    LDS16 RP0,[SP+6] ; ahn8_string.c:832      LDS16 RP0,[SP+6]
.org 0x1892
    STXI16 [RP3+0],RP0 ; ahn8_string.c:833      STXI16 [RP3+0],RP0
.org 0x1895
    LDS16 RP0,[SP+4] ; ahn8_string.c:834      LDS16 RP0,[SP+4]
.org 0x1898
    STXI16 [RP3+2],RP0 ; ahn8_string.c:835      STXI16 [RP3+2],RP0
.org 0x189B
    LDS16 RP0,[SP+2] ; ahn8_string.c:836      LDS16 RP0,[SP+2]
.org 0x189E
    STXI16 [RP3+4],RP0 ; ahn8_string.c:837      STXI16 [RP3+4],RP0
.org 0x18A1
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:841      LDXI16 RP0,[RP3+4]
.org 0x18A4
    MOV16 RP2,RP0 ; ahn8_string.c:842      MOV16 RP2,RP0
.org 0x18A6
    DEC16 RP0 ; ahn8_string.c:843      DEC16 RP0
.org 0x18A8
    STXI16 [RP3+4],RP0 ; ahn8_string.c:844      STXI16 [RP3+4],RP0
.org 0x18AB
    MOV16 RP0,RP2 ; ahn8_string.c:845      MOV16 RP0,RP2
.org 0x18AD
    OR R0,R1 ; ahn8_string.c:846      OR R0,R1
.org 0x18AF
    BNE +3 ; ahn8_string.c:847      BNE +3
.org 0x18B1
    JMP 0x191C ; ahn8_string.c:848      JMP L_130
.org 0x18B4
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:850      LDXI16 RP0,[RP3+0]
.org 0x18B7
    LDX R0,[RP0] ; ahn8_string.c:851      LDX R0,[RP0]
.org 0x18B9
    LDI R1,0x00 ; ahn8_string.c:852      LDI R1,0
.org 0x18BC
    PUSH16 RP0 ; ahn8_string.c:853      PUSH16 RP0
.org 0x18BE
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:854      LDXI16 RP0,[RP3+2]
.org 0x18C1
    LDX R0,[RP0] ; ahn8_string.c:855      LDX R0,[RP0]
.org 0x18C3
    LDI R1,0x00 ; ahn8_string.c:856      LDI R1,0
.org 0x18C6
    MOV16 RP1,RP0 ; ahn8_string.c:857      MOV16 RP1,RP0
.org 0x18C8
    POP16 RP0 ; ahn8_string.c:858      POP16 RP0
.org 0x18CA
    SUB16 RP0,RP1 ; ahn8_string.c:859      SUB16 RP0,RP1
.org 0x18CC
    STXI16 [RP3+6],RP0 ; ahn8_string.c:860      STXI16 [RP3+6],RP0
.org 0x18CF
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:863      LDXI16 RP0,[RP3+6]
.org 0x18D2
    OR R0,R1 ; ahn8_string.c:864      OR R0,R1
.org 0x18D4
    BEQ +3 ; ahn8_string.c:865      BEQ +3
.org 0x18D6
    JMP 0x18F8 ; ahn8_string.c:866      JMP L_135
.org 0x18D9
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:867      LDXI16 RP0,[RP3+0]
.org 0x18DC
    LDX R0,[RP0] ; ahn8_string.c:868      LDX R0,[RP0]
.org 0x18DE
    LDI R1,0x00 ; ahn8_string.c:869      LDI R1,0
.org 0x18E1
    OR R0,R1 ; ahn8_string.c:870      OR R0,R1
.org 0x18E3
    LDI16 RP0,0x0000 ; ahn8_string.c:871      LDI16 RP0,0
.org 0x18E7
    BNE +2 ; ahn8_string.c:872      BNE +2
.org 0x18E9
    INC16 RP0 ; ahn8_string.c:873      INC16 RP0
.org 0x18EB
    OR R0,R1 ; ahn8_string.c:874      OR R0,R1
.org 0x18ED
    LDI16 RP0,0x0000 ; ahn8_string.c:875      LDI16 RP0,0
.org 0x18F1
    BEQ +2 ; ahn8_string.c:876      BEQ +2
.org 0x18F3
    INC16 RP0 ; ahn8_string.c:877      INC16 RP0
.org 0x18F5
    JMP 0x18FC ; ahn8_string.c:878      JMP L_136
.org 0x18F8
    LDI16 RP0,0x0001 ; ahn8_string.c:880      LDI16 RP0,1
.org 0x18FC
    OR R0,R1 ; ahn8_string.c:882      OR R0,R1
.org 0x18FE
    BNE +3 ; ahn8_string.c:883      BNE +3
.org 0x1900
    JMP 0x1909 ; ahn8_string.c:884      JMP L_133
.org 0x1903
    LDXI16 RP0,[RP3+6] ; ahn8_string.c:885      LDXI16 RP0,[RP3+6]
.org 0x1906
    JMP 0x1927 ; ahn8_string.c:886      JMP L_124
.org 0x1909
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:889      LDXI16 RP0,[RP3+0]
.org 0x190C
    INC16 RP0 ; ahn8_string.c:890      INC16 RP0
.org 0x190E
    STXI16 [RP3+0],RP0 ; ahn8_string.c:891      STXI16 [RP3+0],RP0
.org 0x1911
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:892      LDXI16 RP0,[RP3+2]
.org 0x1914
    INC16 RP0 ; ahn8_string.c:893      INC16 RP0
.org 0x1916
    STXI16 [RP3+2],RP0 ; ahn8_string.c:894      STXI16 [RP3+2],RP0
.org 0x1919
    JMP 0x18A1 ; ahn8_string.c:898      JMP L_128
.org 0x191C
    LDI16 RP0,0x0000 ; ahn8_string.c:902      LDI16 RP0,0x0000
.org 0x1920
    JMP 0x1927 ; ahn8_string.c:903      JMP L_124
.org 0x1923
    LDI16 RP0,0x0000 ; ahn8_string.c:905      LDI16 RP0,0
.org 0x1927
    LDI16 RP1,0x0008 ; ahn8_string.c:907      LDI16 RP1,8
.org 0x192B
    ADD16 RP3,RP1 ; ahn8_string.c:908      ADD16 RP3,RP1
.org 0x192D
    RET ; ahn8_string.c:909      RET
.org 0x192E
    LDI16 RP1,0x0008 ; ahn8_string.c:913      LDI16 RP1,8
.org 0x1932
    SUB16 RP3,RP1 ; ahn8_string.c:914      SUB16 RP3,RP1
.org 0x1934
    LDI16 RP1,0xA000 ; ahn8_string.c:915      LDI16 RP1,0xA000
.org 0x1938
    CMP16 RP3,RP1 ; ahn8_string.c:916      CMP16 RP3,RP1
.org 0x193A
    BHS +3 ; ahn8_string.c:917      BHS +3
.org 0x193C
    JMP 0x1AF3 ; ahn8_string.c:918      JMP __frame_fault
.org 0x193F
    LDS16 RP0,[SP+4] ; ahn8_string.c:919      LDS16 RP0,[SP+4]
.org 0x1942
    STXI16 [RP3+0],RP0 ; ahn8_string.c:920      STXI16 [RP3+0],RP0
.org 0x1945
    LDS16 RP0,[SP+2] ; ahn8_string.c:921      LDS16 RP0,[SP+2]
.org 0x1948
    STXI16 [RP3+2],RP0 ; ahn8_string.c:922      STXI16 [RP3+2],RP0
.org 0x194B
    LDI16 RP0,0x0001 ; ahn8_string.c:926      LDI16 RP0,0x0001
.org 0x194F
    OR R0,R1 ; ahn8_string.c:927      OR R0,R1
.org 0x1951
    BNE +3 ; ahn8_string.c:928      BNE +3
.org 0x1953
    JMP 0x19AE ; ahn8_string.c:929      JMP L_143
.org 0x1956
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:931      LDXI16 RP0,[RP3+0]
.org 0x1959
    LDX R0,[RP0] ; ahn8_string.c:932      LDX R0,[RP0]
.org 0x195B
    LDI R1,0x00 ; ahn8_string.c:933      LDI R1,0
.org 0x195E
    PUSH16 RP0 ; ahn8_string.c:934      PUSH16 RP0
.org 0x1960
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:935      LDXI16 RP0,[RP3+2]
.org 0x1963
    LDI R1,0x00 ; ahn8_string.c:936      LDI R1,0
.org 0x1966
    MOV16 RP1,RP0 ; ahn8_string.c:937      MOV16 RP1,RP0
.org 0x1968
    POP16 RP0 ; ahn8_string.c:938      POP16 RP0
.org 0x196A
    CMP16 RP0,RP1 ; ahn8_string.c:939      CMP16 RP0,RP1
.org 0x196C
    LDI16 RP0,0x0001 ; ahn8_string.c:940      LDI16 RP0,1
.org 0x1970
    BEQ +4 ; ahn8_string.c:941      BEQ +4
.org 0x1972
    LDI16 RP0,0x0000 ; ahn8_string.c:942      LDI16 RP0,0
.org 0x1976
    OR R0,R1 ; ahn8_string.c:943      OR R0,R1
.org 0x1978
    BNE +3 ; ahn8_string.c:944      BNE +3
.org 0x197A
    JMP 0x1983 ; ahn8_string.c:945      JMP L_145
.org 0x197D
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:946      LDXI16 RP0,[RP3+0]
.org 0x1980
    JMP 0x19B9 ; ahn8_string.c:947      JMP L_137
.org 0x1983
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:950      LDXI16 RP0,[RP3+0]
.org 0x1986
    LDX R0,[RP0] ; ahn8_string.c:951      LDX R0,[RP0]
.org 0x1988
    LDI R1,0x00 ; ahn8_string.c:952      LDI R1,0
.org 0x198B
    OR R0,R1 ; ahn8_string.c:953      OR R0,R1
.org 0x198D
    LDI16 RP0,0x0000 ; ahn8_string.c:954      LDI16 RP0,0
.org 0x1991
    BNE +2 ; ahn8_string.c:955      BNE +2
.org 0x1993
    INC16 RP0 ; ahn8_string.c:956      INC16 RP0
.org 0x1995
    OR R0,R1 ; ahn8_string.c:957      OR R0,R1
.org 0x1997
    BNE +3 ; ahn8_string.c:958      BNE +3
.org 0x1999
    JMP 0x19A3 ; ahn8_string.c:959      JMP L_147
.org 0x199C
    LDI16 RP0,0x0000 ; ahn8_string.c:960      LDI16 RP0,0x0000
.org 0x19A0
    JMP 0x19B9 ; ahn8_string.c:961      JMP L_137
.org 0x19A3
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:964      LDXI16 RP0,[RP3+0]
.org 0x19A6
    INC16 RP0 ; ahn8_string.c:965      INC16 RP0
.org 0x19A8
    STXI16 [RP3+0],RP0 ; ahn8_string.c:966      STXI16 [RP3+0],RP0
.org 0x19AB
    JMP 0x194B ; ahn8_string.c:970      JMP L_141
.org 0x19AE
    LDI16 RP0,0x0000 ; ahn8_string.c:974      LDI16 RP0,0x0000
.org 0x19B2
    JMP 0x19B9 ; ahn8_string.c:975      JMP L_137
.org 0x19B5
    LDI16 RP0,0x0000 ; ahn8_string.c:977      LDI16 RP0,0
.org 0x19B9
    LDI16 RP1,0x0008 ; ahn8_string.c:979      LDI16 RP1,8
.org 0x19BD
    ADD16 RP3,RP1 ; ahn8_string.c:980      ADD16 RP3,RP1
.org 0x19BF
    RET ; ahn8_string.c:981      RET
.org 0x19C0
    LDI16 RP1,0x0008 ; ahn8_string.c:985      LDI16 RP1,8
.org 0x19C4
    SUB16 RP3,RP1 ; ahn8_string.c:986      SUB16 RP3,RP1
.org 0x19C6
    LDI16 RP1,0xA000 ; ahn8_string.c:987      LDI16 RP1,0xA000
.org 0x19CA
    CMP16 RP3,RP1 ; ahn8_string.c:988      CMP16 RP3,RP1
.org 0x19CC
    BHS +3 ; ahn8_string.c:989      BHS +3
.org 0x19CE
    JMP 0x1AF3 ; ahn8_string.c:990      JMP __frame_fault
.org 0x19D1
    LDS16 RP0,[SP+4] ; ahn8_string.c:991      LDS16 RP0,[SP+4]
.org 0x19D4
    STXI16 [RP3+0],RP0 ; ahn8_string.c:992      STXI16 [RP3+0],RP0
.org 0x19D7
    LDS16 RP0,[SP+2] ; ahn8_string.c:993      LDS16 RP0,[SP+2]
.org 0x19DA
    STXI16 [RP3+2],RP0 ; ahn8_string.c:994      STXI16 [RP3+2],RP0
.org 0x19DD
    LDI16 RP0,0x0000 ; ahn8_string.c:997      LDI16 RP0,0x0000
.org 0x19E1
    STXI16 [RP3+4],RP0 ; ahn8_string.c:998      STXI16 [RP3+4],RP0
.org 0x19E4
    LDI16 RP0,0x0001 ; ahn8_string.c:1002      LDI16 RP0,0x0001
.org 0x19E8
    OR R0,R1 ; ahn8_string.c:1003      OR R0,R1
.org 0x19EA
    BNE +3 ; ahn8_string.c:1004      BNE +3
.org 0x19EC
    JMP 0x1A46 ; ahn8_string.c:1005      JMP L_156
.org 0x19EF
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:1007      LDXI16 RP0,[RP3+0]
.org 0x19F2
    LDX R0,[RP0] ; ahn8_string.c:1008      LDX R0,[RP0]
.org 0x19F4
    LDI R1,0x00 ; ahn8_string.c:1009      LDI R1,0
.org 0x19F7
    PUSH16 RP0 ; ahn8_string.c:1010      PUSH16 RP0
.org 0x19F9
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:1011      LDXI16 RP0,[RP3+2]
.org 0x19FC
    LDI R1,0x00 ; ahn8_string.c:1012      LDI R1,0
.org 0x19FF
    MOV16 RP1,RP0 ; ahn8_string.c:1013      MOV16 RP1,RP0
.org 0x1A01
    POP16 RP0 ; ahn8_string.c:1014      POP16 RP0
.org 0x1A03
    CMP16 RP0,RP1 ; ahn8_string.c:1015      CMP16 RP0,RP1
.org 0x1A05
    LDI16 RP0,0x0001 ; ahn8_string.c:1016      LDI16 RP0,1
.org 0x1A09
    BEQ +4 ; ahn8_string.c:1017      BEQ +4
.org 0x1A0B
    LDI16 RP0,0x0000 ; ahn8_string.c:1018      LDI16 RP0,0
.org 0x1A0F
    OR R0,R1 ; ahn8_string.c:1019      OR R0,R1
.org 0x1A11
    BNE +3 ; ahn8_string.c:1020      BNE +3
.org 0x1A13
    JMP 0x1A1C ; ahn8_string.c:1021      JMP L_158
.org 0x1A16
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:1022      LDXI16 RP0,[RP3+0]
.org 0x1A19
    STXI16 [RP3+4],RP0 ; ahn8_string.c:1023      STXI16 [RP3+4],RP0
.org 0x1A1C
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:1026      LDXI16 RP0,[RP3+0]
.org 0x1A1F
    LDX R0,[RP0] ; ahn8_string.c:1027      LDX R0,[RP0]
.org 0x1A21
    LDI R1,0x00 ; ahn8_string.c:1028      LDI R1,0
.org 0x1A24
    OR R0,R1 ; ahn8_string.c:1029      OR R0,R1
.org 0x1A26
    LDI16 RP0,0x0000 ; ahn8_string.c:1030      LDI16 RP0,0
.org 0x1A2A
    BNE +2 ; ahn8_string.c:1031      BNE +2
.org 0x1A2C
    INC16 RP0 ; ahn8_string.c:1032      INC16 RP0
.org 0x1A2E
    OR R0,R1 ; ahn8_string.c:1033      OR R0,R1
.org 0x1A30
    BNE +3 ; ahn8_string.c:1034      BNE +3
.org 0x1A32
    JMP 0x1A3B ; ahn8_string.c:1035      JMP L_160
.org 0x1A35
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:1036      LDXI16 RP0,[RP3+4]
.org 0x1A38
    JMP 0x1A51 ; ahn8_string.c:1037      JMP L_149
.org 0x1A3B
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:1040      LDXI16 RP0,[RP3+0]
.org 0x1A3E
    INC16 RP0 ; ahn8_string.c:1041      INC16 RP0
.org 0x1A40
    STXI16 [RP3+0],RP0 ; ahn8_string.c:1042      STXI16 [RP3+0],RP0
.org 0x1A43
    JMP 0x19E4 ; ahn8_string.c:1046      JMP L_154
.org 0x1A46
    LDI16 RP0,0x0000 ; ahn8_string.c:1050      LDI16 RP0,0x0000
.org 0x1A4A
    JMP 0x1A51 ; ahn8_string.c:1051      JMP L_149
.org 0x1A4D
    LDI16 RP0,0x0000 ; ahn8_string.c:1053      LDI16 RP0,0
.org 0x1A51
    LDI16 RP1,0x0008 ; ahn8_string.c:1055      LDI16 RP1,8
.org 0x1A55
    ADD16 RP3,RP1 ; ahn8_string.c:1056      ADD16 RP3,RP1
.org 0x1A57
    RET ; ahn8_string.c:1057      RET
.org 0x1A58
    LDI16 RP1,0x000C ; ahn8_string.c:1061      LDI16 RP1,12
.org 0x1A5C
    SUB16 RP3,RP1 ; ahn8_string.c:1062      SUB16 RP3,RP1
.org 0x1A5E
    LDI16 RP1,0xA000 ; ahn8_string.c:1063      LDI16 RP1,0xA000
.org 0x1A62
    CMP16 RP3,RP1 ; ahn8_string.c:1064      CMP16 RP3,RP1
.org 0x1A64
    BHS +3 ; ahn8_string.c:1065      BHS +3
.org 0x1A66
    JMP 0x1AF3 ; ahn8_string.c:1066      JMP __frame_fault
.org 0x1A69
    LDS16 RP0,[SP+4] ; ahn8_string.c:1067      LDS16 RP0,[SP+4]
.org 0x1A6C
    STXI16 [RP3+0],RP0 ; ahn8_string.c:1068      STXI16 [RP3+0],RP0
.org 0x1A6F
    LDS16 RP0,[SP+2] ; ahn8_string.c:1069      LDS16 RP0,[SP+2]
.org 0x1A72
    STXI16 [RP3+2],RP0 ; ahn8_string.c:1070      STXI16 [RP3+2],RP0
.org 0x1A75
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:1073      LDXI16 RP0,[RP3+2]
.org 0x1A78
    PUSH16 RP0 ; ahn8_string.c:1074      PUSH16 RP0
.org 0x1A7A
    CALL 0x1539 ; ahn8_string.c:1075      CALL c_7374726C656E
.org 0x1A7D
    ADJSP +2 ; ahn8_string.c:1076      ADJSP +2
.org 0x1A7F
    STXI16 [RP3+4],RP0 ; ahn8_string.c:1077      STXI16 [RP3+4],RP0
.org 0x1A82
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:1080      LDXI16 RP0,[RP3+4]
.org 0x1A85
    OR R0,R1 ; ahn8_string.c:1081      OR R0,R1
.org 0x1A87
    LDI16 RP0,0x0000 ; ahn8_string.c:1082      LDI16 RP0,0
.org 0x1A8B
    BNE +2 ; ahn8_string.c:1083      BNE +2
.org 0x1A8D
    INC16 RP0 ; ahn8_string.c:1084      INC16 RP0
.org 0x1A8F
    OR R0,R1 ; ahn8_string.c:1085      OR R0,R1
.org 0x1A91
    BNE +3 ; ahn8_string.c:1086      BNE +3
.org 0x1A93
    JMP 0x1A9C ; ahn8_string.c:1087      JMP L_166
.org 0x1A96
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:1088      LDXI16 RP0,[RP3+0]
.org 0x1A99
    JMP 0x1AEC ; ahn8_string.c:1089      JMP L_162
.org 0x1A9C
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:1093      LDXI16 RP0,[RP3+0]
.org 0x1A9F
    LDX R0,[RP0] ; ahn8_string.c:1094      LDX R0,[RP0]
.org 0x1AA1
    LDI R1,0x00 ; ahn8_string.c:1095      LDI R1,0
.org 0x1AA4
    OR R0,R1 ; ahn8_string.c:1096      OR R0,R1
.org 0x1AA6
    BNE +3 ; ahn8_string.c:1097      BNE +3
.org 0x1AA8
    JMP 0x1AE1 ; ahn8_string.c:1098      JMP L_171
.org 0x1AAB
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:1100      LDXI16 RP0,[RP3+0]
.org 0x1AAE
    PUSH16 RP0 ; ahn8_string.c:1101      PUSH16 RP0
.org 0x1AB0
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:1102      LDXI16 RP0,[RP3+2]
.org 0x1AB3
    PUSH16 RP0 ; ahn8_string.c:1103      PUSH16 RP0
.org 0x1AB5
    LDXI16 RP0,[RP3+4] ; ahn8_string.c:1104      LDXI16 RP0,[RP3+4]
.org 0x1AB8
    PUSH16 RP0 ; ahn8_string.c:1105      PUSH16 RP0
.org 0x1ABA
    CALL 0x187E ; ahn8_string.c:1106      CALL c_7374726E636D70
.org 0x1ABD
    ADJSP +6 ; ahn8_string.c:1107      ADJSP +6
.org 0x1ABF
    OR R0,R1 ; ahn8_string.c:1108      OR R0,R1
.org 0x1AC1
    LDI16 RP0,0x0000 ; ahn8_string.c:1109      LDI16 RP0,0
.org 0x1AC5
    BNE +2 ; ahn8_string.c:1110      BNE +2
.org 0x1AC7
    INC16 RP0 ; ahn8_string.c:1111      INC16 RP0
.org 0x1AC9
    OR R0,R1 ; ahn8_string.c:1112      OR R0,R1
.org 0x1ACB
    BNE +3 ; ahn8_string.c:1113      BNE +3
.org 0x1ACD
    JMP 0x1AD6 ; ahn8_string.c:1114      JMP L_173
.org 0x1AD0
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:1115      LDXI16 RP0,[RP3+0]
.org 0x1AD3
    JMP 0x1AEC ; ahn8_string.c:1116      JMP L_162
.org 0x1AD6
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:1119      LDXI16 RP0,[RP3+0]
.org 0x1AD9
    INC16 RP0 ; ahn8_string.c:1120      INC16 RP0
.org 0x1ADB
    STXI16 [RP3+0],RP0 ; ahn8_string.c:1121      STXI16 [RP3+0],RP0
.org 0x1ADE
    JMP 0x1A9C ; ahn8_string.c:1125      JMP L_169
.org 0x1AE1
    LDI16 RP0,0x0000 ; ahn8_string.c:1129      LDI16 RP0,0x0000
.org 0x1AE5
    JMP 0x1AEC ; ahn8_string.c:1130      JMP L_162
.org 0x1AE8
    LDI16 RP0,0x0000 ; ahn8_string.c:1132      LDI16 RP0,0
.org 0x1AEC
    LDI16 RP1,0x000C ; ahn8_string.c:1134      LDI16 RP1,12
.org 0x1AF0
    ADD16 RP3,RP1 ; ahn8_string.c:1135      ADD16 RP3,RP1
.org 0x1AF2
    RET ; ahn8_string.c:1136      RET
.org 0x1AF3
    HALT ; ahn8_string.c:1138      HALT
.org 0x1AF4
    JR -3 ; ahn8_string.c:1139      JR __frame_fault
.org 0x1AF6
    RET ; ahn8_ctype.c:19      RET
.org 0x1AF7
    LDI16 RP1,0x0008 ; ahn8_ctype.c:23      LDI16 RP1,8
.org 0x1AFB
    SUB16 RP3,RP1 ; ahn8_ctype.c:24      SUB16 RP3,RP1
.org 0x1AFD
    LDI16 RP1,0xA000 ; ahn8_ctype.c:25      LDI16 RP1,0xA000
.org 0x1B01
    CMP16 RP3,RP1 ; ahn8_ctype.c:26      CMP16 RP3,RP1
.org 0x1B03
    BHS +3 ; ahn8_ctype.c:27      BHS +3
.org 0x1B05
    JMP 0x20C7 ; ahn8_ctype.c:28      JMP __frame_fault
.org 0x1B08
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:29      LDS16 RP0,[SP+2]
.org 0x1B0B
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:30      STXI16 [RP3+0],RP0
.org 0x1B0E
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:33      LDXI16 RP0,[RP3+0]
.org 0x1B11
    PUSH16 RP0 ; ahn8_ctype.c:34      PUSH16 RP0
.org 0x1B13
    CALL 0x1B48 ; ahn8_ctype.c:35      CALL c_6973616C706861
.org 0x1B16
    ADJSP +2 ; ahn8_ctype.c:36      ADJSP +2
.org 0x1B18
    OR R0,R1 ; ahn8_ctype.c:37      OR R0,R1
.org 0x1B1A
    BEQ +3 ; ahn8_ctype.c:38      BEQ +3
.org 0x1B1C
    JMP 0x1B36 ; ahn8_ctype.c:39      JMP L_4
.org 0x1B1F
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:40      LDXI16 RP0,[RP3+0]
.org 0x1B22
    PUSH16 RP0 ; ahn8_ctype.c:41      PUSH16 RP0
.org 0x1B24
    CALL 0x1C8A ; ahn8_ctype.c:42      CALL c_69736469676974
.org 0x1B27
    ADJSP +2 ; ahn8_ctype.c:43      ADJSP +2
.org 0x1B29
    OR R0,R1 ; ahn8_ctype.c:44      OR R0,R1
.org 0x1B2B
    LDI16 RP0,0x0000 ; ahn8_ctype.c:45      LDI16 RP0,0
.org 0x1B2F
    BEQ +2 ; ahn8_ctype.c:46      BEQ +2
.org 0x1B31
    INC16 RP0 ; ahn8_ctype.c:47      INC16 RP0
.org 0x1B33
    JMP 0x1B3A ; ahn8_ctype.c:48      JMP L_5
.org 0x1B36
    LDI16 RP0,0x0001 ; ahn8_ctype.c:50      LDI16 RP0,1
.org 0x1B3A
    JMP 0x1B41 ; ahn8_ctype.c:52      JMP L_1
.org 0x1B3D
    LDI16 RP0,0x0000 ; ahn8_ctype.c:54      LDI16 RP0,0
.org 0x1B41
    LDI16 RP1,0x0008 ; ahn8_ctype.c:56      LDI16 RP1,8
.org 0x1B45
    ADD16 RP3,RP1 ; ahn8_ctype.c:57      ADD16 RP3,RP1
.org 0x1B47
    RET ; ahn8_ctype.c:58      RET
.org 0x1B48
    LDI16 RP1,0x0008 ; ahn8_ctype.c:62      LDI16 RP1,8
.org 0x1B4C
    SUB16 RP3,RP1 ; ahn8_ctype.c:63      SUB16 RP3,RP1
.org 0x1B4E
    LDI16 RP1,0xA000 ; ahn8_ctype.c:64      LDI16 RP1,0xA000
.org 0x1B52
    CMP16 RP3,RP1 ; ahn8_ctype.c:65      CMP16 RP3,RP1
.org 0x1B54
    BHS +3 ; ahn8_ctype.c:66      BHS +3
.org 0x1B56
    JMP 0x20C7 ; ahn8_ctype.c:67      JMP __frame_fault
.org 0x1B59
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:68      LDS16 RP0,[SP+2]
.org 0x1B5C
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:69      STXI16 [RP3+0],RP0
.org 0x1B5F
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:72      LDXI16 RP0,[RP3+0]
.org 0x1B62
    PUSH16 RP0 ; ahn8_ctype.c:73      PUSH16 RP0
.org 0x1B64
    CALL 0x1D50 ; ahn8_ctype.c:74      CALL c_69736C6F776572
.org 0x1B67
    ADJSP +2 ; ahn8_ctype.c:75      ADJSP +2
.org 0x1B69
    OR R0,R1 ; ahn8_ctype.c:76      OR R0,R1
.org 0x1B6B
    BEQ +3 ; ahn8_ctype.c:77      BEQ +3
.org 0x1B6D
    JMP 0x1B87 ; ahn8_ctype.c:78      JMP L_9
.org 0x1B70
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:79      LDXI16 RP0,[RP3+0]
.org 0x1B73
    PUSH16 RP0 ; ahn8_ctype.c:80      PUSH16 RP0
.org 0x1B75
    CALL 0x1EFF ; ahn8_ctype.c:81      CALL c_69737570706572
.org 0x1B78
    ADJSP +2 ; ahn8_ctype.c:82      ADJSP +2
.org 0x1B7A
    OR R0,R1 ; ahn8_ctype.c:83      OR R0,R1
.org 0x1B7C
    LDI16 RP0,0x0000 ; ahn8_ctype.c:84      LDI16 RP0,0
.org 0x1B80
    BEQ +2 ; ahn8_ctype.c:85      BEQ +2
.org 0x1B82
    INC16 RP0 ; ahn8_ctype.c:86      INC16 RP0
.org 0x1B84
    JMP 0x1B8B ; ahn8_ctype.c:87      JMP L_10
.org 0x1B87
    LDI16 RP0,0x0001 ; ahn8_ctype.c:89      LDI16 RP0,1
.org 0x1B8B
    JMP 0x1B92 ; ahn8_ctype.c:91      JMP L_6
.org 0x1B8E
    LDI16 RP0,0x0000 ; ahn8_ctype.c:93      LDI16 RP0,0
.org 0x1B92
    LDI16 RP1,0x0008 ; ahn8_ctype.c:95      LDI16 RP1,8
.org 0x1B96
    ADD16 RP3,RP1 ; ahn8_ctype.c:96      ADD16 RP3,RP1
.org 0x1B98
    RET ; ahn8_ctype.c:97      RET
.org 0x1B99
    LDI16 RP1,0x0008 ; ahn8_ctype.c:101      LDI16 RP1,8
.org 0x1B9D
    SUB16 RP3,RP1 ; ahn8_ctype.c:102      SUB16 RP3,RP1
.org 0x1B9F
    LDI16 RP1,0xA000 ; ahn8_ctype.c:103      LDI16 RP1,0xA000
.org 0x1BA3
    CMP16 RP3,RP1 ; ahn8_ctype.c:104      CMP16 RP3,RP1
.org 0x1BA5
    BHS +3 ; ahn8_ctype.c:105      BHS +3
.org 0x1BA7
    JMP 0x20C7 ; ahn8_ctype.c:106      JMP __frame_fault
.org 0x1BAA
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:107      LDS16 RP0,[SP+2]
.org 0x1BAD
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:108      STXI16 [RP3+0],RP0
.org 0x1BB0
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:111      LDXI16 RP0,[RP3+0]
.org 0x1BB3
    LDI16 RP1,0x0020 ; ahn8_ctype.c:112      LDI16 RP1,0x0020
.org 0x1BB7
    CMP16 RP0,RP1 ; ahn8_ctype.c:113      CMP16 RP0,RP1
.org 0x1BB9
    LDI16 RP0,0x0001 ; ahn8_ctype.c:114      LDI16 RP0,1
.org 0x1BBD
    BEQ +4 ; ahn8_ctype.c:115      BEQ +4
.org 0x1BBF
    LDI16 RP0,0x0000 ; ahn8_ctype.c:116      LDI16 RP0,0
.org 0x1BC3
    OR R0,R1 ; ahn8_ctype.c:117      OR R0,R1
.org 0x1BC5
    BEQ +3 ; ahn8_ctype.c:118      BEQ +3
.org 0x1BC7
    JMP 0x1BEA ; ahn8_ctype.c:119      JMP L_14
.org 0x1BCA
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:120      LDXI16 RP0,[RP3+0]
.org 0x1BCD
    LDI16 RP1,0x0009 ; ahn8_ctype.c:121      LDI16 RP1,0x0009
.org 0x1BD1
    CMP16 RP0,RP1 ; ahn8_ctype.c:122      CMP16 RP0,RP1
.org 0x1BD3
    LDI16 RP0,0x0001 ; ahn8_ctype.c:123      LDI16 RP0,1
.org 0x1BD7
    BEQ +4 ; ahn8_ctype.c:124      BEQ +4
.org 0x1BD9
    LDI16 RP0,0x0000 ; ahn8_ctype.c:125      LDI16 RP0,0
.org 0x1BDD
    OR R0,R1 ; ahn8_ctype.c:126      OR R0,R1
.org 0x1BDF
    LDI16 RP0,0x0000 ; ahn8_ctype.c:127      LDI16 RP0,0
.org 0x1BE3
    BEQ +2 ; ahn8_ctype.c:128      BEQ +2
.org 0x1BE5
    INC16 RP0 ; ahn8_ctype.c:129      INC16 RP0
.org 0x1BE7
    JMP 0x1BEE ; ahn8_ctype.c:130      JMP L_15
.org 0x1BEA
    LDI16 RP0,0x0001 ; ahn8_ctype.c:132      LDI16 RP0,1
.org 0x1BEE
    JMP 0x1BF5 ; ahn8_ctype.c:134      JMP L_11
.org 0x1BF1
    LDI16 RP0,0x0000 ; ahn8_ctype.c:136      LDI16 RP0,0
.org 0x1BF5
    LDI16 RP1,0x0008 ; ahn8_ctype.c:138      LDI16 RP1,8
.org 0x1BF9
    ADD16 RP3,RP1 ; ahn8_ctype.c:139      ADD16 RP3,RP1
.org 0x1BFB
    RET ; ahn8_ctype.c:140      RET
.org 0x1BFC
    LDI16 RP1,0x0008 ; ahn8_ctype.c:144      LDI16 RP1,8
.org 0x1C00
    SUB16 RP3,RP1 ; ahn8_ctype.c:145      SUB16 RP3,RP1
.org 0x1C02
    LDI16 RP1,0xA000 ; ahn8_ctype.c:146      LDI16 RP1,0xA000
.org 0x1C06
    CMP16 RP3,RP1 ; ahn8_ctype.c:147      CMP16 RP3,RP1
.org 0x1C08
    BHS +3 ; ahn8_ctype.c:148      BHS +3
.org 0x1C0A
    JMP 0x20C7 ; ahn8_ctype.c:149      JMP __frame_fault
.org 0x1C0D
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:150      LDS16 RP0,[SP+2]
.org 0x1C10
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:151      STXI16 [RP3+0],RP0
.org 0x1C13
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:154      LDXI16 RP0,[RP3+0]
.org 0x1C16
    LDI16 RP1,0x0000 ; ahn8_ctype.c:155      LDI16 RP1,0x0000
.org 0x1C1A
    CMP16 RP0,RP1 ; ahn8_ctype.c:156      CMP16 RP0,RP1
.org 0x1C1C
    LDI16 RP0,0x0001 ; ahn8_ctype.c:157      LDI16 RP0,1
.org 0x1C20
    BGE +4 ; ahn8_ctype.c:158      BGE +4
.org 0x1C22
    LDI16 RP0,0x0000 ; ahn8_ctype.c:159      LDI16 RP0,0
.org 0x1C26
    OR R0,R1 ; ahn8_ctype.c:160      OR R0,R1
.org 0x1C28
    BNE +3 ; ahn8_ctype.c:161      BNE +3
.org 0x1C2A
    JMP 0x1C4D ; ahn8_ctype.c:162      JMP L_21
.org 0x1C2D
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:163      LDXI16 RP0,[RP3+0]
.org 0x1C30
    LDI16 RP1,0x0020 ; ahn8_ctype.c:164      LDI16 RP1,0x0020
.org 0x1C34
    CMP16 RP0,RP1 ; ahn8_ctype.c:165      CMP16 RP0,RP1
.org 0x1C36
    LDI16 RP0,0x0001 ; ahn8_ctype.c:166      LDI16 RP0,1
.org 0x1C3A
    BLT +4 ; ahn8_ctype.c:167      BLT +4
.org 0x1C3C
    LDI16 RP0,0x0000 ; ahn8_ctype.c:168      LDI16 RP0,0
.org 0x1C40
    OR R0,R1 ; ahn8_ctype.c:169      OR R0,R1
.org 0x1C42
    LDI16 RP0,0x0000 ; ahn8_ctype.c:170      LDI16 RP0,0
.org 0x1C46
    BEQ +2 ; ahn8_ctype.c:171      BEQ +2
.org 0x1C48
    INC16 RP0 ; ahn8_ctype.c:172      INC16 RP0
.org 0x1C4A
    JMP 0x1C51 ; ahn8_ctype.c:173      JMP L_22
.org 0x1C4D
    LDI16 RP0,0x0000 ; ahn8_ctype.c:175      LDI16 RP0,0
.org 0x1C51
    OR R0,R1 ; ahn8_ctype.c:177      OR R0,R1
.org 0x1C53
    BEQ +3 ; ahn8_ctype.c:178      BEQ +3
.org 0x1C55
    JMP 0x1C78 ; ahn8_ctype.c:179      JMP L_19
.org 0x1C58
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:180      LDXI16 RP0,[RP3+0]
.org 0x1C5B
    LDI16 RP1,0x007F ; ahn8_ctype.c:181      LDI16 RP1,0x007F
.org 0x1C5F
    CMP16 RP0,RP1 ; ahn8_ctype.c:182      CMP16 RP0,RP1
.org 0x1C61
    LDI16 RP0,0x0001 ; ahn8_ctype.c:183      LDI16 RP0,1
.org 0x1C65
    BEQ +4 ; ahn8_ctype.c:184      BEQ +4
.org 0x1C67
    LDI16 RP0,0x0000 ; ahn8_ctype.c:185      LDI16 RP0,0
.org 0x1C6B
    OR R0,R1 ; ahn8_ctype.c:186      OR R0,R1
.org 0x1C6D
    LDI16 RP0,0x0000 ; ahn8_ctype.c:187      LDI16 RP0,0
.org 0x1C71
    BEQ +2 ; ahn8_ctype.c:188      BEQ +2
.org 0x1C73
    INC16 RP0 ; ahn8_ctype.c:189      INC16 RP0
.org 0x1C75
    JMP 0x1C7C ; ahn8_ctype.c:190      JMP L_20
.org 0x1C78
    LDI16 RP0,0x0001 ; ahn8_ctype.c:192      LDI16 RP0,1
.org 0x1C7C
    JMP 0x1C83 ; ahn8_ctype.c:194      JMP L_16
.org 0x1C7F
    LDI16 RP0,0x0000 ; ahn8_ctype.c:196      LDI16 RP0,0
.org 0x1C83
    LDI16 RP1,0x0008 ; ahn8_ctype.c:198      LDI16 RP1,8
.org 0x1C87
    ADD16 RP3,RP1 ; ahn8_ctype.c:199      ADD16 RP3,RP1
.org 0x1C89
    RET ; ahn8_ctype.c:200      RET
.org 0x1C8A
    LDI16 RP1,0x0008 ; ahn8_ctype.c:204      LDI16 RP1,8
.org 0x1C8E
    SUB16 RP3,RP1 ; ahn8_ctype.c:205      SUB16 RP3,RP1
.org 0x1C90
    LDI16 RP1,0xA000 ; ahn8_ctype.c:206      LDI16 RP1,0xA000
.org 0x1C94
    CMP16 RP3,RP1 ; ahn8_ctype.c:207      CMP16 RP3,RP1
.org 0x1C96
    BHS +3 ; ahn8_ctype.c:208      BHS +3
.org 0x1C98
    JMP 0x20C7 ; ahn8_ctype.c:209      JMP __frame_fault
.org 0x1C9B
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:210      LDS16 RP0,[SP+2]
.org 0x1C9E
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:211      STXI16 [RP3+0],RP0
.org 0x1CA1
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:214      LDXI16 RP0,[RP3+0]
.org 0x1CA4
    LDI16 RP1,0x0030 ; ahn8_ctype.c:215      LDI16 RP1,0x0030
.org 0x1CA8
    CMP16 RP0,RP1 ; ahn8_ctype.c:216      CMP16 RP0,RP1
.org 0x1CAA
    LDI16 RP0,0x0001 ; ahn8_ctype.c:217      LDI16 RP0,1
.org 0x1CAE
    BGE +4 ; ahn8_ctype.c:218      BGE +4
.org 0x1CB0
    LDI16 RP0,0x0000 ; ahn8_ctype.c:219      LDI16 RP0,0
.org 0x1CB4
    OR R0,R1 ; ahn8_ctype.c:220      OR R0,R1
.org 0x1CB6
    BNE +3 ; ahn8_ctype.c:221      BNE +3
.org 0x1CB8
    JMP 0x1CDB ; ahn8_ctype.c:222      JMP L_26
.org 0x1CBB
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:223      LDXI16 RP0,[RP3+0]
.org 0x1CBE
    LDI16 RP1,0x0039 ; ahn8_ctype.c:224      LDI16 RP1,0x0039
.org 0x1CC2
    CMP16 RP0,RP1 ; ahn8_ctype.c:225      CMP16 RP0,RP1
.org 0x1CC4
    LDI16 RP0,0x0001 ; ahn8_ctype.c:226      LDI16 RP0,1
.org 0x1CC8
    BLE +4 ; ahn8_ctype.c:227      BLE +4
.org 0x1CCA
    LDI16 RP0,0x0000 ; ahn8_ctype.c:228      LDI16 RP0,0
.org 0x1CCE
    OR R0,R1 ; ahn8_ctype.c:229      OR R0,R1
.org 0x1CD0
    LDI16 RP0,0x0000 ; ahn8_ctype.c:230      LDI16 RP0,0
.org 0x1CD4
    BEQ +2 ; ahn8_ctype.c:231      BEQ +2
.org 0x1CD6
    INC16 RP0 ; ahn8_ctype.c:232      INC16 RP0
.org 0x1CD8
    JMP 0x1CDF ; ahn8_ctype.c:233      JMP L_27
.org 0x1CDB
    LDI16 RP0,0x0000 ; ahn8_ctype.c:235      LDI16 RP0,0
.org 0x1CDF
    JMP 0x1CE6 ; ahn8_ctype.c:237      JMP L_23
.org 0x1CE2
    LDI16 RP0,0x0000 ; ahn8_ctype.c:239      LDI16 RP0,0
.org 0x1CE6
    LDI16 RP1,0x0008 ; ahn8_ctype.c:241      LDI16 RP1,8
.org 0x1CEA
    ADD16 RP3,RP1 ; ahn8_ctype.c:242      ADD16 RP3,RP1
.org 0x1CEC
    RET ; ahn8_ctype.c:243      RET
.org 0x1CED
    LDI16 RP1,0x0008 ; ahn8_ctype.c:247      LDI16 RP1,8
.org 0x1CF1
    SUB16 RP3,RP1 ; ahn8_ctype.c:248      SUB16 RP3,RP1
.org 0x1CF3
    LDI16 RP1,0xA000 ; ahn8_ctype.c:249      LDI16 RP1,0xA000
.org 0x1CF7
    CMP16 RP3,RP1 ; ahn8_ctype.c:250      CMP16 RP3,RP1
.org 0x1CF9
    BHS +3 ; ahn8_ctype.c:251      BHS +3
.org 0x1CFB
    JMP 0x20C7 ; ahn8_ctype.c:252      JMP __frame_fault
.org 0x1CFE
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:253      LDS16 RP0,[SP+2]
.org 0x1D01
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:254      STXI16 [RP3+0],RP0
.org 0x1D04
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:257      LDXI16 RP0,[RP3+0]
.org 0x1D07
    LDI16 RP1,0x0021 ; ahn8_ctype.c:258      LDI16 RP1,0x0021
.org 0x1D0B
    CMP16 RP0,RP1 ; ahn8_ctype.c:259      CMP16 RP0,RP1
.org 0x1D0D
    LDI16 RP0,0x0001 ; ahn8_ctype.c:260      LDI16 RP0,1
.org 0x1D11
    BGE +4 ; ahn8_ctype.c:261      BGE +4
.org 0x1D13
    LDI16 RP0,0x0000 ; ahn8_ctype.c:262      LDI16 RP0,0
.org 0x1D17
    OR R0,R1 ; ahn8_ctype.c:263      OR R0,R1
.org 0x1D19
    BNE +3 ; ahn8_ctype.c:264      BNE +3
.org 0x1D1B
    JMP 0x1D3E ; ahn8_ctype.c:265      JMP L_31
.org 0x1D1E
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:266      LDXI16 RP0,[RP3+0]
.org 0x1D21
    LDI16 RP1,0x007E ; ahn8_ctype.c:267      LDI16 RP1,0x007E
.org 0x1D25
    CMP16 RP0,RP1 ; ahn8_ctype.c:268      CMP16 RP0,RP1
.org 0x1D27
    LDI16 RP0,0x0001 ; ahn8_ctype.c:269      LDI16 RP0,1
.org 0x1D2B
    BLE +4 ; ahn8_ctype.c:270      BLE +4
.org 0x1D2D
    LDI16 RP0,0x0000 ; ahn8_ctype.c:271      LDI16 RP0,0
.org 0x1D31
    OR R0,R1 ; ahn8_ctype.c:272      OR R0,R1
.org 0x1D33
    LDI16 RP0,0x0000 ; ahn8_ctype.c:273      LDI16 RP0,0
.org 0x1D37
    BEQ +2 ; ahn8_ctype.c:274      BEQ +2
.org 0x1D39
    INC16 RP0 ; ahn8_ctype.c:275      INC16 RP0
.org 0x1D3B
    JMP 0x1D42 ; ahn8_ctype.c:276      JMP L_32
.org 0x1D3E
    LDI16 RP0,0x0000 ; ahn8_ctype.c:278      LDI16 RP0,0
.org 0x1D42
    JMP 0x1D49 ; ahn8_ctype.c:280      JMP L_28
.org 0x1D45
    LDI16 RP0,0x0000 ; ahn8_ctype.c:282      LDI16 RP0,0
.org 0x1D49
    LDI16 RP1,0x0008 ; ahn8_ctype.c:284      LDI16 RP1,8
.org 0x1D4D
    ADD16 RP3,RP1 ; ahn8_ctype.c:285      ADD16 RP3,RP1
.org 0x1D4F
    RET ; ahn8_ctype.c:286      RET
.org 0x1D50
    LDI16 RP1,0x0008 ; ahn8_ctype.c:290      LDI16 RP1,8
.org 0x1D54
    SUB16 RP3,RP1 ; ahn8_ctype.c:291      SUB16 RP3,RP1
.org 0x1D56
    LDI16 RP1,0xA000 ; ahn8_ctype.c:292      LDI16 RP1,0xA000
.org 0x1D5A
    CMP16 RP3,RP1 ; ahn8_ctype.c:293      CMP16 RP3,RP1
.org 0x1D5C
    BHS +3 ; ahn8_ctype.c:294      BHS +3
.org 0x1D5E
    JMP 0x20C7 ; ahn8_ctype.c:295      JMP __frame_fault
.org 0x1D61
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:296      LDS16 RP0,[SP+2]
.org 0x1D64
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:297      STXI16 [RP3+0],RP0
.org 0x1D67
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:300      LDXI16 RP0,[RP3+0]
.org 0x1D6A
    LDI16 RP1,0x0061 ; ahn8_ctype.c:301      LDI16 RP1,0x0061
.org 0x1D6E
    CMP16 RP0,RP1 ; ahn8_ctype.c:302      CMP16 RP0,RP1
.org 0x1D70
    LDI16 RP0,0x0001 ; ahn8_ctype.c:303      LDI16 RP0,1
.org 0x1D74
    BGE +4 ; ahn8_ctype.c:304      BGE +4
.org 0x1D76
    LDI16 RP0,0x0000 ; ahn8_ctype.c:305      LDI16 RP0,0
.org 0x1D7A
    OR R0,R1 ; ahn8_ctype.c:306      OR R0,R1
.org 0x1D7C
    BNE +3 ; ahn8_ctype.c:307      BNE +3
.org 0x1D7E
    JMP 0x1DA1 ; ahn8_ctype.c:308      JMP L_36
.org 0x1D81
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:309      LDXI16 RP0,[RP3+0]
.org 0x1D84
    LDI16 RP1,0x007A ; ahn8_ctype.c:310      LDI16 RP1,0x007A
.org 0x1D88
    CMP16 RP0,RP1 ; ahn8_ctype.c:311      CMP16 RP0,RP1
.org 0x1D8A
    LDI16 RP0,0x0001 ; ahn8_ctype.c:312      LDI16 RP0,1
.org 0x1D8E
    BLE +4 ; ahn8_ctype.c:313      BLE +4
.org 0x1D90
    LDI16 RP0,0x0000 ; ahn8_ctype.c:314      LDI16 RP0,0
.org 0x1D94
    OR R0,R1 ; ahn8_ctype.c:315      OR R0,R1
.org 0x1D96
    LDI16 RP0,0x0000 ; ahn8_ctype.c:316      LDI16 RP0,0
.org 0x1D9A
    BEQ +2 ; ahn8_ctype.c:317      BEQ +2
.org 0x1D9C
    INC16 RP0 ; ahn8_ctype.c:318      INC16 RP0
.org 0x1D9E
    JMP 0x1DA5 ; ahn8_ctype.c:319      JMP L_37
.org 0x1DA1
    LDI16 RP0,0x0000 ; ahn8_ctype.c:321      LDI16 RP0,0
.org 0x1DA5
    JMP 0x1DAC ; ahn8_ctype.c:323      JMP L_33
.org 0x1DA8
    LDI16 RP0,0x0000 ; ahn8_ctype.c:325      LDI16 RP0,0
.org 0x1DAC
    LDI16 RP1,0x0008 ; ahn8_ctype.c:327      LDI16 RP1,8
.org 0x1DB0
    ADD16 RP3,RP1 ; ahn8_ctype.c:328      ADD16 RP3,RP1
.org 0x1DB2
    RET ; ahn8_ctype.c:329      RET
.org 0x1DB3
    LDI16 RP1,0x0008 ; ahn8_ctype.c:333      LDI16 RP1,8
.org 0x1DB7
    SUB16 RP3,RP1 ; ahn8_ctype.c:334      SUB16 RP3,RP1
.org 0x1DB9
    LDI16 RP1,0xA000 ; ahn8_ctype.c:335      LDI16 RP1,0xA000
.org 0x1DBD
    CMP16 RP3,RP1 ; ahn8_ctype.c:336      CMP16 RP3,RP1
.org 0x1DBF
    BHS +3 ; ahn8_ctype.c:337      BHS +3
.org 0x1DC1
    JMP 0x20C7 ; ahn8_ctype.c:338      JMP __frame_fault
.org 0x1DC4
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:339      LDS16 RP0,[SP+2]
.org 0x1DC7
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:340      STXI16 [RP3+0],RP0
.org 0x1DCA
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:343      LDXI16 RP0,[RP3+0]
.org 0x1DCD
    LDI16 RP1,0x0020 ; ahn8_ctype.c:344      LDI16 RP1,0x0020
.org 0x1DD1
    CMP16 RP0,RP1 ; ahn8_ctype.c:345      CMP16 RP0,RP1
.org 0x1DD3
    LDI16 RP0,0x0001 ; ahn8_ctype.c:346      LDI16 RP0,1
.org 0x1DD7
    BGE +4 ; ahn8_ctype.c:347      BGE +4
.org 0x1DD9
    LDI16 RP0,0x0000 ; ahn8_ctype.c:348      LDI16 RP0,0
.org 0x1DDD
    OR R0,R1 ; ahn8_ctype.c:349      OR R0,R1
.org 0x1DDF
    BNE +3 ; ahn8_ctype.c:350      BNE +3
.org 0x1DE1
    JMP 0x1E04 ; ahn8_ctype.c:351      JMP L_41
.org 0x1DE4
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:352      LDXI16 RP0,[RP3+0]
.org 0x1DE7
    LDI16 RP1,0x007E ; ahn8_ctype.c:353      LDI16 RP1,0x007E
.org 0x1DEB
    CMP16 RP0,RP1 ; ahn8_ctype.c:354      CMP16 RP0,RP1
.org 0x1DED
    LDI16 RP0,0x0001 ; ahn8_ctype.c:355      LDI16 RP0,1
.org 0x1DF1
    BLE +4 ; ahn8_ctype.c:356      BLE +4
.org 0x1DF3
    LDI16 RP0,0x0000 ; ahn8_ctype.c:357      LDI16 RP0,0
.org 0x1DF7
    OR R0,R1 ; ahn8_ctype.c:358      OR R0,R1
.org 0x1DF9
    LDI16 RP0,0x0000 ; ahn8_ctype.c:359      LDI16 RP0,0
.org 0x1DFD
    BEQ +2 ; ahn8_ctype.c:360      BEQ +2
.org 0x1DFF
    INC16 RP0 ; ahn8_ctype.c:361      INC16 RP0
.org 0x1E01
    JMP 0x1E08 ; ahn8_ctype.c:362      JMP L_42
.org 0x1E04
    LDI16 RP0,0x0000 ; ahn8_ctype.c:364      LDI16 RP0,0
.org 0x1E08
    JMP 0x1E0F ; ahn8_ctype.c:366      JMP L_38
.org 0x1E0B
    LDI16 RP0,0x0000 ; ahn8_ctype.c:368      LDI16 RP0,0
.org 0x1E0F
    LDI16 RP1,0x0008 ; ahn8_ctype.c:370      LDI16 RP1,8
.org 0x1E13
    ADD16 RP3,RP1 ; ahn8_ctype.c:371      ADD16 RP3,RP1
.org 0x1E15
    RET ; ahn8_ctype.c:372      RET
.org 0x1E16
    LDI16 RP1,0x0008 ; ahn8_ctype.c:376      LDI16 RP1,8
.org 0x1E1A
    SUB16 RP3,RP1 ; ahn8_ctype.c:377      SUB16 RP3,RP1
.org 0x1E1C
    LDI16 RP1,0xA000 ; ahn8_ctype.c:378      LDI16 RP1,0xA000
.org 0x1E20
    CMP16 RP3,RP1 ; ahn8_ctype.c:379      CMP16 RP3,RP1
.org 0x1E22
    BHS +3 ; ahn8_ctype.c:380      BHS +3
.org 0x1E24
    JMP 0x20C7 ; ahn8_ctype.c:381      JMP __frame_fault
.org 0x1E27
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:382      LDS16 RP0,[SP+2]
.org 0x1E2A
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:383      STXI16 [RP3+0],RP0
.org 0x1E2D
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:386      LDXI16 RP0,[RP3+0]
.org 0x1E30
    PUSH16 RP0 ; ahn8_ctype.c:387      PUSH16 RP0
.org 0x1E32
    CALL 0x1CED ; ahn8_ctype.c:388      CALL c_69736772617068
.org 0x1E35
    ADJSP +2 ; ahn8_ctype.c:389      ADJSP +2
.org 0x1E37
    OR R0,R1 ; ahn8_ctype.c:390      OR R0,R1
.org 0x1E39
    BNE +3 ; ahn8_ctype.c:391      BNE +3
.org 0x1E3B
    JMP 0x1E5F ; ahn8_ctype.c:392      JMP L_46
.org 0x1E3E
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:393      LDXI16 RP0,[RP3+0]
.org 0x1E41
    PUSH16 RP0 ; ahn8_ctype.c:394      PUSH16 RP0
.org 0x1E43
    CALL 0x1AF7 ; ahn8_ctype.c:395      CALL c_6973616C6E756D
.org 0x1E46
    ADJSP +2 ; ahn8_ctype.c:396      ADJSP +2
.org 0x1E48
    OR R0,R1 ; ahn8_ctype.c:397      OR R0,R1
.org 0x1E4A
    LDI16 RP0,0x0000 ; ahn8_ctype.c:398      LDI16 RP0,0
.org 0x1E4E
    BNE +2 ; ahn8_ctype.c:399      BNE +2
.org 0x1E50
    INC16 RP0 ; ahn8_ctype.c:400      INC16 RP0
.org 0x1E52
    OR R0,R1 ; ahn8_ctype.c:401      OR R0,R1
.org 0x1E54
    LDI16 RP0,0x0000 ; ahn8_ctype.c:402      LDI16 RP0,0
.org 0x1E58
    BEQ +2 ; ahn8_ctype.c:403      BEQ +2
.org 0x1E5A
    INC16 RP0 ; ahn8_ctype.c:404      INC16 RP0
.org 0x1E5C
    JMP 0x1E63 ; ahn8_ctype.c:405      JMP L_47
.org 0x1E5F
    LDI16 RP0,0x0000 ; ahn8_ctype.c:407      LDI16 RP0,0
.org 0x1E63
    JMP 0x1E6A ; ahn8_ctype.c:409      JMP L_43
.org 0x1E66
    LDI16 RP0,0x0000 ; ahn8_ctype.c:411      LDI16 RP0,0
.org 0x1E6A
    LDI16 RP1,0x0008 ; ahn8_ctype.c:413      LDI16 RP1,8
.org 0x1E6E
    ADD16 RP3,RP1 ; ahn8_ctype.c:414      ADD16 RP3,RP1
.org 0x1E70
    RET ; ahn8_ctype.c:415      RET
.org 0x1E71
    LDI16 RP1,0x0008 ; ahn8_ctype.c:419      LDI16 RP1,8
.org 0x1E75
    SUB16 RP3,RP1 ; ahn8_ctype.c:420      SUB16 RP3,RP1
.org 0x1E77
    LDI16 RP1,0xA000 ; ahn8_ctype.c:421      LDI16 RP1,0xA000
.org 0x1E7B
    CMP16 RP3,RP1 ; ahn8_ctype.c:422      CMP16 RP3,RP1
.org 0x1E7D
    BHS +3 ; ahn8_ctype.c:423      BHS +3
.org 0x1E7F
    JMP 0x20C7 ; ahn8_ctype.c:424      JMP __frame_fault
.org 0x1E82
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:425      LDS16 RP0,[SP+2]
.org 0x1E85
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:426      STXI16 [RP3+0],RP0
.org 0x1E88
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:429      LDXI16 RP0,[RP3+0]
.org 0x1E8B
    LDI16 RP1,0x0020 ; ahn8_ctype.c:430      LDI16 RP1,0x0020
.org 0x1E8F
    CMP16 RP0,RP1 ; ahn8_ctype.c:431      CMP16 RP0,RP1
.org 0x1E91
    LDI16 RP0,0x0001 ; ahn8_ctype.c:432      LDI16 RP0,1
.org 0x1E95
    BEQ +4 ; ahn8_ctype.c:433      BEQ +4
.org 0x1E97
    LDI16 RP0,0x0000 ; ahn8_ctype.c:434      LDI16 RP0,0
.org 0x1E9B
    OR R0,R1 ; ahn8_ctype.c:435      OR R0,R1
.org 0x1E9D
    BEQ +3 ; ahn8_ctype.c:436      BEQ +3
.org 0x1E9F
    JMP 0x1EED ; ahn8_ctype.c:437      JMP L_51
.org 0x1EA2
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:438      LDXI16 RP0,[RP3+0]
.org 0x1EA5
    LDI16 RP1,0x0009 ; ahn8_ctype.c:439      LDI16 RP1,0x0009
.org 0x1EA9
    CMP16 RP0,RP1 ; ahn8_ctype.c:440      CMP16 RP0,RP1
.org 0x1EAB
    LDI16 RP0,0x0001 ; ahn8_ctype.c:441      LDI16 RP0,1
.org 0x1EAF
    BGE +4 ; ahn8_ctype.c:442      BGE +4
.org 0x1EB1
    LDI16 RP0,0x0000 ; ahn8_ctype.c:443      LDI16 RP0,0
.org 0x1EB5
    OR R0,R1 ; ahn8_ctype.c:444      OR R0,R1
.org 0x1EB7
    BNE +3 ; ahn8_ctype.c:445      BNE +3
.org 0x1EB9
    JMP 0x1EDC ; ahn8_ctype.c:446      JMP L_53
.org 0x1EBC
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:447      LDXI16 RP0,[RP3+0]
.org 0x1EBF
    LDI16 RP1,0x000D ; ahn8_ctype.c:448      LDI16 RP1,0x000D
.org 0x1EC3
    CMP16 RP0,RP1 ; ahn8_ctype.c:449      CMP16 RP0,RP1
.org 0x1EC5
    LDI16 RP0,0x0001 ; ahn8_ctype.c:450      LDI16 RP0,1
.org 0x1EC9
    BLE +4 ; ahn8_ctype.c:451      BLE +4
.org 0x1ECB
    LDI16 RP0,0x0000 ; ahn8_ctype.c:452      LDI16 RP0,0
.org 0x1ECF
    OR R0,R1 ; ahn8_ctype.c:453      OR R0,R1
.org 0x1ED1
    LDI16 RP0,0x0000 ; ahn8_ctype.c:454      LDI16 RP0,0
.org 0x1ED5
    BEQ +2 ; ahn8_ctype.c:455      BEQ +2
.org 0x1ED7
    INC16 RP0 ; ahn8_ctype.c:456      INC16 RP0
.org 0x1ED9
    JMP 0x1EE0 ; ahn8_ctype.c:457      JMP L_54
.org 0x1EDC
    LDI16 RP0,0x0000 ; ahn8_ctype.c:459      LDI16 RP0,0
.org 0x1EE0
    OR R0,R1 ; ahn8_ctype.c:461      OR R0,R1
.org 0x1EE2
    LDI16 RP0,0x0000 ; ahn8_ctype.c:462      LDI16 RP0,0
.org 0x1EE6
    BEQ +2 ; ahn8_ctype.c:463      BEQ +2
.org 0x1EE8
    INC16 RP0 ; ahn8_ctype.c:464      INC16 RP0
.org 0x1EEA
    JMP 0x1EF1 ; ahn8_ctype.c:465      JMP L_52
.org 0x1EED
    LDI16 RP0,0x0001 ; ahn8_ctype.c:467      LDI16 RP0,1
.org 0x1EF1
    JMP 0x1EF8 ; ahn8_ctype.c:469      JMP L_48
.org 0x1EF4
    LDI16 RP0,0x0000 ; ahn8_ctype.c:471      LDI16 RP0,0
.org 0x1EF8
    LDI16 RP1,0x0008 ; ahn8_ctype.c:473      LDI16 RP1,8
.org 0x1EFC
    ADD16 RP3,RP1 ; ahn8_ctype.c:474      ADD16 RP3,RP1
.org 0x1EFE
    RET ; ahn8_ctype.c:475      RET
.org 0x1EFF
    LDI16 RP1,0x0008 ; ahn8_ctype.c:479      LDI16 RP1,8
.org 0x1F03
    SUB16 RP3,RP1 ; ahn8_ctype.c:480      SUB16 RP3,RP1
.org 0x1F05
    LDI16 RP1,0xA000 ; ahn8_ctype.c:481      LDI16 RP1,0xA000
.org 0x1F09
    CMP16 RP3,RP1 ; ahn8_ctype.c:482      CMP16 RP3,RP1
.org 0x1F0B
    BHS +3 ; ahn8_ctype.c:483      BHS +3
.org 0x1F0D
    JMP 0x20C7 ; ahn8_ctype.c:484      JMP __frame_fault
.org 0x1F10
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:485      LDS16 RP0,[SP+2]
.org 0x1F13
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:486      STXI16 [RP3+0],RP0
.org 0x1F16
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:489      LDXI16 RP0,[RP3+0]
.org 0x1F19
    LDI16 RP1,0x0041 ; ahn8_ctype.c:490      LDI16 RP1,0x0041
.org 0x1F1D
    CMP16 RP0,RP1 ; ahn8_ctype.c:491      CMP16 RP0,RP1
.org 0x1F1F
    LDI16 RP0,0x0001 ; ahn8_ctype.c:492      LDI16 RP0,1
.org 0x1F23
    BGE +4 ; ahn8_ctype.c:493      BGE +4
.org 0x1F25
    LDI16 RP0,0x0000 ; ahn8_ctype.c:494      LDI16 RP0,0
.org 0x1F29
    OR R0,R1 ; ahn8_ctype.c:495      OR R0,R1
.org 0x1F2B
    BNE +3 ; ahn8_ctype.c:496      BNE +3
.org 0x1F2D
    JMP 0x1F50 ; ahn8_ctype.c:497      JMP L_58
.org 0x1F30
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:498      LDXI16 RP0,[RP3+0]
.org 0x1F33
    LDI16 RP1,0x005A ; ahn8_ctype.c:499      LDI16 RP1,0x005A
.org 0x1F37
    CMP16 RP0,RP1 ; ahn8_ctype.c:500      CMP16 RP0,RP1
.org 0x1F39
    LDI16 RP0,0x0001 ; ahn8_ctype.c:501      LDI16 RP0,1
.org 0x1F3D
    BLE +4 ; ahn8_ctype.c:502      BLE +4
.org 0x1F3F
    LDI16 RP0,0x0000 ; ahn8_ctype.c:503      LDI16 RP0,0
.org 0x1F43
    OR R0,R1 ; ahn8_ctype.c:504      OR R0,R1
.org 0x1F45
    LDI16 RP0,0x0000 ; ahn8_ctype.c:505      LDI16 RP0,0
.org 0x1F49
    BEQ +2 ; ahn8_ctype.c:506      BEQ +2
.org 0x1F4B
    INC16 RP0 ; ahn8_ctype.c:507      INC16 RP0
.org 0x1F4D
    JMP 0x1F54 ; ahn8_ctype.c:508      JMP L_59
.org 0x1F50
    LDI16 RP0,0x0000 ; ahn8_ctype.c:510      LDI16 RP0,0
.org 0x1F54
    JMP 0x1F5B ; ahn8_ctype.c:512      JMP L_55
.org 0x1F57
    LDI16 RP0,0x0000 ; ahn8_ctype.c:514      LDI16 RP0,0
.org 0x1F5B
    LDI16 RP1,0x0008 ; ahn8_ctype.c:516      LDI16 RP1,8
.org 0x1F5F
    ADD16 RP3,RP1 ; ahn8_ctype.c:517      ADD16 RP3,RP1
.org 0x1F61
    RET ; ahn8_ctype.c:518      RET
.org 0x1F62
    LDI16 RP1,0x0008 ; ahn8_ctype.c:522      LDI16 RP1,8
.org 0x1F66
    SUB16 RP3,RP1 ; ahn8_ctype.c:523      SUB16 RP3,RP1
.org 0x1F68
    LDI16 RP1,0xA000 ; ahn8_ctype.c:524      LDI16 RP1,0xA000
.org 0x1F6C
    CMP16 RP3,RP1 ; ahn8_ctype.c:525      CMP16 RP3,RP1
.org 0x1F6E
    BHS +3 ; ahn8_ctype.c:526      BHS +3
.org 0x1F70
    JMP 0x20C7 ; ahn8_ctype.c:527      JMP __frame_fault
.org 0x1F73
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:528      LDS16 RP0,[SP+2]
.org 0x1F76
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:529      STXI16 [RP3+0],RP0
.org 0x1F79
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:532      LDXI16 RP0,[RP3+0]
.org 0x1F7C
    PUSH16 RP0 ; ahn8_ctype.c:533      PUSH16 RP0
.org 0x1F7E
    CALL 0x1C8A ; ahn8_ctype.c:534      CALL c_69736469676974
.org 0x1F81
    ADJSP +2 ; ahn8_ctype.c:535      ADJSP +2
.org 0x1F83
    OR R0,R1 ; ahn8_ctype.c:536      OR R0,R1
.org 0x1F85
    BEQ +3 ; ahn8_ctype.c:537      BEQ +3
.org 0x1F87
    JMP 0x1FD5 ; ahn8_ctype.c:538      JMP L_65
.org 0x1F8A
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:539      LDXI16 RP0,[RP3+0]
.org 0x1F8D
    LDI16 RP1,0x0061 ; ahn8_ctype.c:540      LDI16 RP1,0x0061
.org 0x1F91
    CMP16 RP0,RP1 ; ahn8_ctype.c:541      CMP16 RP0,RP1
.org 0x1F93
    LDI16 RP0,0x0001 ; ahn8_ctype.c:542      LDI16 RP0,1
.org 0x1F97
    BGE +4 ; ahn8_ctype.c:543      BGE +4
.org 0x1F99
    LDI16 RP0,0x0000 ; ahn8_ctype.c:544      LDI16 RP0,0
.org 0x1F9D
    OR R0,R1 ; ahn8_ctype.c:545      OR R0,R1
.org 0x1F9F
    BNE +3 ; ahn8_ctype.c:546      BNE +3
.org 0x1FA1
    JMP 0x1FC4 ; ahn8_ctype.c:547      JMP L_67
.org 0x1FA4
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:548      LDXI16 RP0,[RP3+0]
.org 0x1FA7
    LDI16 RP1,0x0066 ; ahn8_ctype.c:549      LDI16 RP1,0x0066
.org 0x1FAB
    CMP16 RP0,RP1 ; ahn8_ctype.c:550      CMP16 RP0,RP1
.org 0x1FAD
    LDI16 RP0,0x0001 ; ahn8_ctype.c:551      LDI16 RP0,1
.org 0x1FB1
    BLE +4 ; ahn8_ctype.c:552      BLE +4
.org 0x1FB3
    LDI16 RP0,0x0000 ; ahn8_ctype.c:553      LDI16 RP0,0
.org 0x1FB7
    OR R0,R1 ; ahn8_ctype.c:554      OR R0,R1
.org 0x1FB9
    LDI16 RP0,0x0000 ; ahn8_ctype.c:555      LDI16 RP0,0
.org 0x1FBD
    BEQ +2 ; ahn8_ctype.c:556      BEQ +2
.org 0x1FBF
    INC16 RP0 ; ahn8_ctype.c:557      INC16 RP0
.org 0x1FC1
    JMP 0x1FC8 ; ahn8_ctype.c:558      JMP L_68
.org 0x1FC4
    LDI16 RP0,0x0000 ; ahn8_ctype.c:560      LDI16 RP0,0
.org 0x1FC8
    OR R0,R1 ; ahn8_ctype.c:562      OR R0,R1
.org 0x1FCA
    LDI16 RP0,0x0000 ; ahn8_ctype.c:563      LDI16 RP0,0
.org 0x1FCE
    BEQ +2 ; ahn8_ctype.c:564      BEQ +2
.org 0x1FD0
    INC16 RP0 ; ahn8_ctype.c:565      INC16 RP0
.org 0x1FD2
    JMP 0x1FD9 ; ahn8_ctype.c:566      JMP L_66
.org 0x1FD5
    LDI16 RP0,0x0001 ; ahn8_ctype.c:568      LDI16 RP0,1
.org 0x1FD9
    OR R0,R1 ; ahn8_ctype.c:570      OR R0,R1
.org 0x1FDB
    BEQ +3 ; ahn8_ctype.c:571      BEQ +3
.org 0x1FDD
    JMP 0x202B ; ahn8_ctype.c:572      JMP L_63
.org 0x1FE0
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:573      LDXI16 RP0,[RP3+0]
.org 0x1FE3
    LDI16 RP1,0x0041 ; ahn8_ctype.c:574      LDI16 RP1,0x0041
.org 0x1FE7
    CMP16 RP0,RP1 ; ahn8_ctype.c:575      CMP16 RP0,RP1
.org 0x1FE9
    LDI16 RP0,0x0001 ; ahn8_ctype.c:576      LDI16 RP0,1
.org 0x1FED
    BGE +4 ; ahn8_ctype.c:577      BGE +4
.org 0x1FEF
    LDI16 RP0,0x0000 ; ahn8_ctype.c:578      LDI16 RP0,0
.org 0x1FF3
    OR R0,R1 ; ahn8_ctype.c:579      OR R0,R1
.org 0x1FF5
    BNE +3 ; ahn8_ctype.c:580      BNE +3
.org 0x1FF7
    JMP 0x201A ; ahn8_ctype.c:581      JMP L_69
.org 0x1FFA
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:582      LDXI16 RP0,[RP3+0]
.org 0x1FFD
    LDI16 RP1,0x0046 ; ahn8_ctype.c:583      LDI16 RP1,0x0046
.org 0x2001
    CMP16 RP0,RP1 ; ahn8_ctype.c:584      CMP16 RP0,RP1
.org 0x2003
    LDI16 RP0,0x0001 ; ahn8_ctype.c:585      LDI16 RP0,1
.org 0x2007
    BLE +4 ; ahn8_ctype.c:586      BLE +4
.org 0x2009
    LDI16 RP0,0x0000 ; ahn8_ctype.c:587      LDI16 RP0,0
.org 0x200D
    OR R0,R1 ; ahn8_ctype.c:588      OR R0,R1
.org 0x200F
    LDI16 RP0,0x0000 ; ahn8_ctype.c:589      LDI16 RP0,0
.org 0x2013
    BEQ +2 ; ahn8_ctype.c:590      BEQ +2
.org 0x2015
    INC16 RP0 ; ahn8_ctype.c:591      INC16 RP0
.org 0x2017
    JMP 0x201E ; ahn8_ctype.c:592      JMP L_70
.org 0x201A
    LDI16 RP0,0x0000 ; ahn8_ctype.c:594      LDI16 RP0,0
.org 0x201E
    OR R0,R1 ; ahn8_ctype.c:596      OR R0,R1
.org 0x2020
    LDI16 RP0,0x0000 ; ahn8_ctype.c:597      LDI16 RP0,0
.org 0x2024
    BEQ +2 ; ahn8_ctype.c:598      BEQ +2
.org 0x2026
    INC16 RP0 ; ahn8_ctype.c:599      INC16 RP0
.org 0x2028
    JMP 0x202F ; ahn8_ctype.c:600      JMP L_64
.org 0x202B
    LDI16 RP0,0x0001 ; ahn8_ctype.c:602      LDI16 RP0,1
.org 0x202F
    JMP 0x2036 ; ahn8_ctype.c:604      JMP L_60
.org 0x2032
    LDI16 RP0,0x0000 ; ahn8_ctype.c:606      LDI16 RP0,0
.org 0x2036
    LDI16 RP1,0x0008 ; ahn8_ctype.c:608      LDI16 RP1,8
.org 0x203A
    ADD16 RP3,RP1 ; ahn8_ctype.c:609      ADD16 RP3,RP1
.org 0x203C
    RET ; ahn8_ctype.c:610      RET
.org 0x203D
    LDI16 RP1,0x0008 ; ahn8_ctype.c:614      LDI16 RP1,8
.org 0x2041
    SUB16 RP3,RP1 ; ahn8_ctype.c:615      SUB16 RP3,RP1
.org 0x2043
    LDI16 RP1,0xA000 ; ahn8_ctype.c:616      LDI16 RP1,0xA000
.org 0x2047
    CMP16 RP3,RP1 ; ahn8_ctype.c:617      CMP16 RP3,RP1
.org 0x2049
    BHS +3 ; ahn8_ctype.c:618      BHS +3
.org 0x204B
    JMP 0x20C7 ; ahn8_ctype.c:619      JMP __frame_fault
.org 0x204E
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:620      LDS16 RP0,[SP+2]
.org 0x2051
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:621      STXI16 [RP3+0],RP0
.org 0x2054
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:624      LDXI16 RP0,[RP3+0]
.org 0x2057
    PUSH16 RP0 ; ahn8_ctype.c:625      PUSH16 RP0
.org 0x2059
    CALL 0x1EFF ; ahn8_ctype.c:626      CALL c_69737570706572
.org 0x205C
    ADJSP +2 ; ahn8_ctype.c:627      ADJSP +2
.org 0x205E
    OR R0,R1 ; ahn8_ctype.c:628      OR R0,R1
.org 0x2060
    BNE +3 ; ahn8_ctype.c:629      BNE +3
.org 0x2062
    JMP 0x2071 ; ahn8_ctype.c:630      JMP L_74
.org 0x2065
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:631      LDXI16 RP0,[RP3+0]
.org 0x2068
    LDI16 RP1,0x0020 ; ahn8_ctype.c:632      LDI16 RP1,0x0020
.org 0x206C
    ADD16 RP0,RP1 ; ahn8_ctype.c:633      ADD16 RP0,RP1
.org 0x206E
    JMP 0x2074 ; ahn8_ctype.c:634      JMP L_75
.org 0x2071
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:636      LDXI16 RP0,[RP3+0]
.org 0x2074
    JMP 0x207B ; ahn8_ctype.c:638      JMP L_71
.org 0x2077
    LDI16 RP0,0x0000 ; ahn8_ctype.c:640      LDI16 RP0,0
.org 0x207B
    LDI16 RP1,0x0008 ; ahn8_ctype.c:642      LDI16 RP1,8
.org 0x207F
    ADD16 RP3,RP1 ; ahn8_ctype.c:643      ADD16 RP3,RP1
.org 0x2081
    RET ; ahn8_ctype.c:644      RET
.org 0x2082
    LDI16 RP1,0x0008 ; ahn8_ctype.c:648      LDI16 RP1,8
.org 0x2086
    SUB16 RP3,RP1 ; ahn8_ctype.c:649      SUB16 RP3,RP1
.org 0x2088
    LDI16 RP1,0xA000 ; ahn8_ctype.c:650      LDI16 RP1,0xA000
.org 0x208C
    CMP16 RP3,RP1 ; ahn8_ctype.c:651      CMP16 RP3,RP1
.org 0x208E
    BHS +3 ; ahn8_ctype.c:652      BHS +3
.org 0x2090
    JMP 0x20C7 ; ahn8_ctype.c:653      JMP __frame_fault
.org 0x2093
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:654      LDS16 RP0,[SP+2]
.org 0x2096
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:655      STXI16 [RP3+0],RP0
.org 0x2099
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:658      LDXI16 RP0,[RP3+0]
.org 0x209C
    PUSH16 RP0 ; ahn8_ctype.c:659      PUSH16 RP0
.org 0x209E
    CALL 0x1D50 ; ahn8_ctype.c:660      CALL c_69736C6F776572
.org 0x20A1
    ADJSP +2 ; ahn8_ctype.c:661      ADJSP +2
.org 0x20A3
    OR R0,R1 ; ahn8_ctype.c:662      OR R0,R1
.org 0x20A5
    BNE +3 ; ahn8_ctype.c:663      BNE +3
.org 0x20A7
    JMP 0x20B6 ; ahn8_ctype.c:664      JMP L_79
.org 0x20AA
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:665      LDXI16 RP0,[RP3+0]
.org 0x20AD
    LDI16 RP1,0x0020 ; ahn8_ctype.c:666      LDI16 RP1,0x0020
.org 0x20B1
    SUB16 RP0,RP1 ; ahn8_ctype.c:667      SUB16 RP0,RP1
.org 0x20B3
    JMP 0x20B9 ; ahn8_ctype.c:668      JMP L_80
.org 0x20B6
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:670      LDXI16 RP0,[RP3+0]
.org 0x20B9
    JMP 0x20C0 ; ahn8_ctype.c:672      JMP L_76
.org 0x20BC
    LDI16 RP0,0x0000 ; ahn8_ctype.c:674      LDI16 RP0,0
.org 0x20C0
    LDI16 RP1,0x0008 ; ahn8_ctype.c:676      LDI16 RP1,8
.org 0x20C4
    ADD16 RP3,RP1 ; ahn8_ctype.c:677      ADD16 RP3,RP1
.org 0x20C6
    RET ; ahn8_ctype.c:678      RET
.org 0x20C7
    HALT ; ahn8_ctype.c:680      HALT
.org 0x20C8
    JR -3 ; ahn8_ctype.c:681      JR __frame_fault
.org 0x20CA
    LDI16 RP0,0x0001 ; ahn8_stdlib.c:12      LDI16 RP0,0x0001
.org 0x20CE
    ST16 [0x8014],RP0 ; ahn8_stdlib.c:13      ST16 [g_random_state_0+0],RP0
.org 0x20D2
    RET ; ahn8_stdlib.c:14      RET
.org 0x20D3
    LDI16 RP1,0x0008 ; ahn8_stdlib.c:18      LDI16 RP1,8
.org 0x20D7
    SUB16 RP3,RP1 ; ahn8_stdlib.c:19      SUB16 RP3,RP1
.org 0x20D9
    LDI16 RP1,0xA000 ; ahn8_stdlib.c:20      LDI16 RP1,0xA000
.org 0x20DD
    CMP16 RP3,RP1 ; ahn8_stdlib.c:21      CMP16 RP3,RP1
.org 0x20DF
    BHS +3 ; ahn8_stdlib.c:22      BHS +3
.org 0x20E1
    JMP 0x2335 ; ahn8_stdlib.c:23      JMP __frame_fault
.org 0x20E4
    LDS16 RP0,[SP+2] ; ahn8_stdlib.c:24      LDS16 RP0,[SP+2]
.org 0x20E7
    STXI16 [RP3+0],RP0 ; ahn8_stdlib.c:25      STXI16 [RP3+0],RP0
.org 0x20EA
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:28      LDXI16 RP0,[RP3+0]
.org 0x20ED
    LDI16 RP1,0x0000 ; ahn8_stdlib.c:29      LDI16 RP1,0x0000
.org 0x20F1
    CMP16 RP0,RP1 ; ahn8_stdlib.c:30      CMP16 RP0,RP1
.org 0x20F3
    LDI16 RP0,0x0001 ; ahn8_stdlib.c:31      LDI16 RP0,1
.org 0x20F7
    BLT +4 ; ahn8_stdlib.c:32      BLT +4
.org 0x20F9
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:33      LDI16 RP0,0
.org 0x20FD
    OR R0,R1 ; ahn8_stdlib.c:34      OR R0,R1
.org 0x20FF
    BNE +3 ; ahn8_stdlib.c:35      BNE +3
.org 0x2101
    JMP 0x2110 ; ahn8_stdlib.c:36      JMP L_4
.org 0x2104
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:37      LDXI16 RP0,[RP3+0]
.org 0x2107
    NOT R0 ; ahn8_stdlib.c:38      NOT R0
.org 0x2109
    NOT R1 ; ahn8_stdlib.c:39      NOT R1
.org 0x210B
    INC16 RP0 ; ahn8_stdlib.c:40      INC16 RP0
.org 0x210D
    JMP 0x2113 ; ahn8_stdlib.c:41      JMP L_5
.org 0x2110
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:43      LDXI16 RP0,[RP3+0]
.org 0x2113
    JMP 0x211A ; ahn8_stdlib.c:45      JMP L_1
.org 0x2116
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:47      LDI16 RP0,0
.org 0x211A
    LDI16 RP1,0x0008 ; ahn8_stdlib.c:49      LDI16 RP1,8
.org 0x211E
    ADD16 RP3,RP1 ; ahn8_stdlib.c:50      ADD16 RP3,RP1
.org 0x2120
    RET ; ahn8_stdlib.c:51      RET
.org 0x2121
    LDI16 RP1,0x0008 ; ahn8_stdlib.c:55      LDI16 RP1,8
.org 0x2125
    SUB16 RP3,RP1 ; ahn8_stdlib.c:56      SUB16 RP3,RP1
.org 0x2127
    LDI16 RP1,0xA000 ; ahn8_stdlib.c:57      LDI16 RP1,0xA000
.org 0x212B
    CMP16 RP3,RP1 ; ahn8_stdlib.c:58      CMP16 RP3,RP1
.org 0x212D
    BHS +3 ; ahn8_stdlib.c:59      BHS +3
.org 0x212F
    JMP 0x2335 ; ahn8_stdlib.c:60      JMP __frame_fault
.org 0x2132
    LDS16 RP0,[SP+2] ; ahn8_stdlib.c:61      LDS16 RP0,[SP+2]
.org 0x2135
    STXI16 [RP3+0],RP0 ; ahn8_stdlib.c:62      STXI16 [RP3+0],RP0
.org 0x2138
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:66      LDXI16 RP0,[RP3+0]
.org 0x213B
    LDX R0,[RP0] ; ahn8_stdlib.c:67      LDX R0,[RP0]
.org 0x213D
    LDI R1,0x00 ; ahn8_stdlib.c:68      LDI R1,0
.org 0x2140
    LDI16 RP1,0x0020 ; ahn8_stdlib.c:69      LDI16 RP1,0x0020
.org 0x2144
    CMP16 RP0,RP1 ; ahn8_stdlib.c:70      CMP16 RP0,RP1
.org 0x2146
    LDI16 RP0,0x0001 ; ahn8_stdlib.c:71      LDI16 RP0,1
.org 0x214A
    BEQ +4 ; ahn8_stdlib.c:72      BEQ +4
.org 0x214C
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:73      LDI16 RP0,0
.org 0x2150
    OR R0,R1 ; ahn8_stdlib.c:74      OR R0,R1
.org 0x2152
    BEQ +3 ; ahn8_stdlib.c:75      BEQ +3
.org 0x2154
    JMP 0x21AC ; ahn8_stdlib.c:76      JMP L_13
.org 0x2157
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:77      LDXI16 RP0,[RP3+0]
.org 0x215A
    LDX R0,[RP0] ; ahn8_stdlib.c:78      LDX R0,[RP0]
.org 0x215C
    LDI R1,0x00 ; ahn8_stdlib.c:79      LDI R1,0
.org 0x215F
    LDI16 RP1,0x0009 ; ahn8_stdlib.c:80      LDI16 RP1,0x0009
.org 0x2163
    CMP16 RP0,RP1 ; ahn8_stdlib.c:81      CMP16 RP0,RP1
.org 0x2165
    LDI16 RP0,0x0001 ; ahn8_stdlib.c:82      LDI16 RP0,1
.org 0x2169
    BGE +4 ; ahn8_stdlib.c:83      BGE +4
.org 0x216B
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:84      LDI16 RP0,0
.org 0x216F
    OR R0,R1 ; ahn8_stdlib.c:85      OR R0,R1
.org 0x2171
    BNE +3 ; ahn8_stdlib.c:86      BNE +3
.org 0x2173
    JMP 0x219B ; ahn8_stdlib.c:87      JMP L_15
.org 0x2176
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:88      LDXI16 RP0,[RP3+0]
.org 0x2179
    LDX R0,[RP0] ; ahn8_stdlib.c:89      LDX R0,[RP0]
.org 0x217B
    LDI R1,0x00 ; ahn8_stdlib.c:90      LDI R1,0
.org 0x217E
    LDI16 RP1,0x000D ; ahn8_stdlib.c:91      LDI16 RP1,0x000D
.org 0x2182
    CMP16 RP0,RP1 ; ahn8_stdlib.c:92      CMP16 RP0,RP1
.org 0x2184
    LDI16 RP0,0x0001 ; ahn8_stdlib.c:93      LDI16 RP0,1
.org 0x2188
    BLE +4 ; ahn8_stdlib.c:94      BLE +4
.org 0x218A
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:95      LDI16 RP0,0
.org 0x218E
    OR R0,R1 ; ahn8_stdlib.c:96      OR R0,R1
.org 0x2190
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:97      LDI16 RP0,0
.org 0x2194
    BEQ +2 ; ahn8_stdlib.c:98      BEQ +2
.org 0x2196
    INC16 RP0 ; ahn8_stdlib.c:99      INC16 RP0
.org 0x2198
    JMP 0x219F ; ahn8_stdlib.c:100      JMP L_16
.org 0x219B
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:102      LDI16 RP0,0
.org 0x219F
    OR R0,R1 ; ahn8_stdlib.c:104      OR R0,R1
.org 0x21A1
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:105      LDI16 RP0,0
.org 0x21A5
    BEQ +2 ; ahn8_stdlib.c:106      BEQ +2
.org 0x21A7
    INC16 RP0 ; ahn8_stdlib.c:107      INC16 RP0
.org 0x21A9
    JMP 0x21B0 ; ahn8_stdlib.c:108      JMP L_14
.org 0x21AC
    LDI16 RP0,0x0001 ; ahn8_stdlib.c:110      LDI16 RP0,1
.org 0x21B0
    OR R0,R1 ; ahn8_stdlib.c:112      OR R0,R1
.org 0x21B2
    BNE +3 ; ahn8_stdlib.c:113      BNE +3
.org 0x21B4
    JMP 0x21C2 ; ahn8_stdlib.c:114      JMP L_12
.org 0x21B7
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:115      LDXI16 RP0,[RP3+0]
.org 0x21BA
    INC16 RP0 ; ahn8_stdlib.c:116      INC16 RP0
.org 0x21BC
    STXI16 [RP3+0],RP0 ; ahn8_stdlib.c:117      STXI16 [RP3+0],RP0
.org 0x21BF
    JMP 0x2138 ; ahn8_stdlib.c:119      JMP L_10
.org 0x21C2
    LDI16 RP0,0x0001 ; ahn8_stdlib.c:123      LDI16 RP0,0x0001
.org 0x21C6
    STXI16 [RP3+2],RP0 ; ahn8_stdlib.c:124      STXI16 [RP3+2],RP0
.org 0x21C9
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:127      LDXI16 RP0,[RP3+0]
.org 0x21CC
    LDX R0,[RP0] ; ahn8_stdlib.c:128      LDX R0,[RP0]
.org 0x21CE
    LDI R1,0x00 ; ahn8_stdlib.c:129      LDI R1,0
.org 0x21D1
    LDI16 RP1,0x002D ; ahn8_stdlib.c:130      LDI16 RP1,0x002D
.org 0x21D5
    CMP16 RP0,RP1 ; ahn8_stdlib.c:131      CMP16 RP0,RP1
.org 0x21D7
    LDI16 RP0,0x0001 ; ahn8_stdlib.c:132      LDI16 RP0,1
.org 0x21DB
    BEQ +4 ; ahn8_stdlib.c:133      BEQ +4
.org 0x21DD
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:134      LDI16 RP0,0
.org 0x21E1
    OR R0,R1 ; ahn8_stdlib.c:135      OR R0,R1
.org 0x21E3
    BNE +3 ; ahn8_stdlib.c:136      BNE +3
.org 0x21E5
    JMP 0x21FA ; ahn8_stdlib.c:137      JMP L_18
.org 0x21E8
    LDI16 RP0,0xFFFF ; ahn8_stdlib.c:138      LDI16 RP0,0xFFFF
.org 0x21EC
    STXI16 [RP3+2],RP0 ; ahn8_stdlib.c:139      STXI16 [RP3+2],RP0
.org 0x21EF
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:140      LDXI16 RP0,[RP3+0]
.org 0x21F2
    INC16 RP0 ; ahn8_stdlib.c:141      INC16 RP0
.org 0x21F4
    STXI16 [RP3+0],RP0 ; ahn8_stdlib.c:142      STXI16 [RP3+0],RP0
.org 0x21F7
    JMP 0x2221 ; ahn8_stdlib.c:144      JMP L_19
.org 0x21FA
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:147      LDXI16 RP0,[RP3+0]
.org 0x21FD
    LDX R0,[RP0] ; ahn8_stdlib.c:148      LDX R0,[RP0]
.org 0x21FF
    LDI R1,0x00 ; ahn8_stdlib.c:149      LDI R1,0
.org 0x2202
    LDI16 RP1,0x002B ; ahn8_stdlib.c:150      LDI16 RP1,0x002B
.org 0x2206
    CMP16 RP0,RP1 ; ahn8_stdlib.c:151      CMP16 RP0,RP1
.org 0x2208
    LDI16 RP0,0x0001 ; ahn8_stdlib.c:152      LDI16 RP0,1
.org 0x220C
    BEQ +4 ; ahn8_stdlib.c:153      BEQ +4
.org 0x220E
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:154      LDI16 RP0,0
.org 0x2212
    OR R0,R1 ; ahn8_stdlib.c:155      OR R0,R1
.org 0x2214
    BNE +3 ; ahn8_stdlib.c:156      BNE +3
.org 0x2216
    JMP 0x2221 ; ahn8_stdlib.c:157      JMP L_21
.org 0x2219
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:158      LDXI16 RP0,[RP3+0]
.org 0x221C
    INC16 RP0 ; ahn8_stdlib.c:159      INC16 RP0
.org 0x221E
    STXI16 [RP3+0],RP0 ; ahn8_stdlib.c:160      STXI16 [RP3+0],RP0
.org 0x2221
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:164      LDI16 RP0,0x0000
.org 0x2225
    STXI16 [RP3+4],RP0 ; ahn8_stdlib.c:165      STXI16 [RP3+4],RP0
.org 0x2228
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:169      LDXI16 RP0,[RP3+0]
.org 0x222B
    LDX R0,[RP0] ; ahn8_stdlib.c:170      LDX R0,[RP0]
.org 0x222D
    LDI R1,0x00 ; ahn8_stdlib.c:171      LDI R1,0
.org 0x2230
    LDI16 RP1,0x0030 ; ahn8_stdlib.c:172      LDI16 RP1,0x0030
.org 0x2234
    CMP16 RP0,RP1 ; ahn8_stdlib.c:173      CMP16 RP0,RP1
.org 0x2236
    LDI16 RP0,0x0001 ; ahn8_stdlib.c:174      LDI16 RP0,1
.org 0x223A
    BGE +4 ; ahn8_stdlib.c:175      BGE +4
.org 0x223C
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:176      LDI16 RP0,0
.org 0x2240
    OR R0,R1 ; ahn8_stdlib.c:177      OR R0,R1
.org 0x2242
    BNE +3 ; ahn8_stdlib.c:178      BNE +3
.org 0x2244
    JMP 0x226C ; ahn8_stdlib.c:179      JMP L_28
.org 0x2247
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:180      LDXI16 RP0,[RP3+0]
.org 0x224A
    LDX R0,[RP0] ; ahn8_stdlib.c:181      LDX R0,[RP0]
.org 0x224C
    LDI R1,0x00 ; ahn8_stdlib.c:182      LDI R1,0
.org 0x224F
    LDI16 RP1,0x0039 ; ahn8_stdlib.c:183      LDI16 RP1,0x0039
.org 0x2253
    CMP16 RP0,RP1 ; ahn8_stdlib.c:184      CMP16 RP0,RP1
.org 0x2255
    LDI16 RP0,0x0001 ; ahn8_stdlib.c:185      LDI16 RP0,1
.org 0x2259
    BLE +4 ; ahn8_stdlib.c:186      BLE +4
.org 0x225B
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:187      LDI16 RP0,0
.org 0x225F
    OR R0,R1 ; ahn8_stdlib.c:188      OR R0,R1
.org 0x2261
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:189      LDI16 RP0,0
.org 0x2265
    BEQ +2 ; ahn8_stdlib.c:190      BEQ +2
.org 0x2267
    INC16 RP0 ; ahn8_stdlib.c:191      INC16 RP0
.org 0x2269
    JMP 0x2270 ; ahn8_stdlib.c:192      JMP L_29
.org 0x226C
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:194      LDI16 RP0,0
.org 0x2270
    OR R0,R1 ; ahn8_stdlib.c:196      OR R0,R1
.org 0x2272
    BNE +3 ; ahn8_stdlib.c:197      BNE +3
.org 0x2274
    JMP 0x22A6 ; ahn8_stdlib.c:198      JMP L_27
.org 0x2277
    LDXI16 RP0,[RP3+4] ; ahn8_stdlib.c:199      LDXI16 RP0,[RP3+4]
.org 0x227A
    LDI16 RP1,0x000A ; ahn8_stdlib.c:200      LDI16 RP1,0x000A
.org 0x227E
    CALL 0x2338 ; ahn8_stdlib.c:201      CALL __mul
.org 0x2281
    PUSH16 RP0 ; ahn8_stdlib.c:202      PUSH16 RP0
.org 0x2283
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:203      LDXI16 RP0,[RP3+0]
.org 0x2286
    MOV16 RP2,RP0 ; ahn8_stdlib.c:204      MOV16 RP2,RP0
.org 0x2288
    INC16 RP0 ; ahn8_stdlib.c:205      INC16 RP0
.org 0x228A
    STXI16 [RP3+0],RP0 ; ahn8_stdlib.c:206      STXI16 [RP3+0],RP0
.org 0x228D
    MOV16 RP0,RP2 ; ahn8_stdlib.c:207      MOV16 RP0,RP2
.org 0x228F
    LDX R0,[RP0] ; ahn8_stdlib.c:208      LDX R0,[RP0]
.org 0x2291
    LDI R1,0x00 ; ahn8_stdlib.c:209      LDI R1,0
.org 0x2294
    LDI16 RP1,0x0030 ; ahn8_stdlib.c:210      LDI16 RP1,0x0030
.org 0x2298
    SUB16 RP0,RP1 ; ahn8_stdlib.c:211      SUB16 RP0,RP1
.org 0x229A
    MOV16 RP1,RP0 ; ahn8_stdlib.c:212      MOV16 RP1,RP0
.org 0x229C
    POP16 RP0 ; ahn8_stdlib.c:213      POP16 RP0
.org 0x229E
    ADD16 RP0,RP1 ; ahn8_stdlib.c:214      ADD16 RP0,RP1
.org 0x22A0
    STXI16 [RP3+4],RP0 ; ahn8_stdlib.c:215      STXI16 [RP3+4],RP0
.org 0x22A3
    JMP 0x2228 ; ahn8_stdlib.c:217      JMP L_25
.org 0x22A6
    LDXI16 RP0,[RP3+2] ; ahn8_stdlib.c:221      LDXI16 RP0,[RP3+2]
.org 0x22A9
    PUSH16 RP0 ; ahn8_stdlib.c:222      PUSH16 RP0
.org 0x22AB
    LDXI16 RP0,[RP3+4] ; ahn8_stdlib.c:223      LDXI16 RP0,[RP3+4]
.org 0x22AE
    MOV16 RP1,RP0 ; ahn8_stdlib.c:224      MOV16 RP1,RP0
.org 0x22B0
    POP16 RP0 ; ahn8_stdlib.c:225      POP16 RP0
.org 0x22B2
    CALL 0x2338 ; ahn8_stdlib.c:226      CALL __mul
.org 0x22B5
    JMP 0x22BC ; ahn8_stdlib.c:227      JMP L_6
.org 0x22B8
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:229      LDI16 RP0,0
.org 0x22BC
    LDI16 RP1,0x0008 ; ahn8_stdlib.c:231      LDI16 RP1,8
.org 0x22C0
    ADD16 RP3,RP1 ; ahn8_stdlib.c:232      ADD16 RP3,RP1
.org 0x22C2
    RET ; ahn8_stdlib.c:233      RET
.org 0x22C3
    LDI16 RP1,0x0008 ; ahn8_stdlib.c:237      LDI16 RP1,8
.org 0x22C7
    SUB16 RP3,RP1 ; ahn8_stdlib.c:238      SUB16 RP3,RP1
.org 0x22C9
    LDI16 RP1,0xA000 ; ahn8_stdlib.c:239      LDI16 RP1,0xA000
.org 0x22CD
    CMP16 RP3,RP1 ; ahn8_stdlib.c:240      CMP16 RP3,RP1
.org 0x22CF
    BHS +3 ; ahn8_stdlib.c:241      BHS +3
.org 0x22D1
    JMP 0x2335 ; ahn8_stdlib.c:242      JMP __frame_fault
.org 0x22D4
    LD16 RP0,[0x8014] ; ahn8_stdlib.c:245      LD16 RP0,[g_random_state_0]
.org 0x22D8
    LDI16 RP1,0x6255 ; ahn8_stdlib.c:246      LDI16 RP1,0x6255
.org 0x22DC
    CALL 0x2338 ; ahn8_stdlib.c:247      CALL __mul
.org 0x22DF
    LDI16 RP1,0x3619 ; ahn8_stdlib.c:248      LDI16 RP1,0x3619
.org 0x22E3
    ADD16 RP0,RP1 ; ahn8_stdlib.c:249      ADD16 RP0,RP1
.org 0x22E5
    ST16 [0x8014],RP0 ; ahn8_stdlib.c:250      ST16 [g_random_state_0+0],RP0
.org 0x22E9
    LD16 RP0,[0x8014] ; ahn8_stdlib.c:251      LD16 RP0,[g_random_state_0]
.org 0x22ED
    LDI16 RP1,0x0001 ; ahn8_stdlib.c:252      LDI16 RP1,0x0001
.org 0x22F1
    ANDI R2,0x0F ; ahn8_stdlib.c:253      ANDI R2,15
.org 0x22F4
    BEQ +8 ; ahn8_stdlib.c:254      BEQ L_34
.org 0x22F6
    SHR R1 ; ahn8_stdlib.c:256      SHR R1
.org 0x22F8
    RCR R0 ; ahn8_stdlib.c:257      RCR R0
.org 0x22FA
    DEC R2 ; ahn8_stdlib.c:258      DEC R2
.org 0x22FC
    BNE -8 ; ahn8_stdlib.c:259      BNE L_33
.org 0x22FE
    JMP 0x2305 ; ahn8_stdlib.c:261      JMP L_30
.org 0x2301
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:263      LDI16 RP0,0
.org 0x2305
    LDI16 RP1,0x0008 ; ahn8_stdlib.c:265      LDI16 RP1,8
.org 0x2309
    ADD16 RP3,RP1 ; ahn8_stdlib.c:266      ADD16 RP3,RP1
.org 0x230B
    RET ; ahn8_stdlib.c:267      RET
.org 0x230C
    LDI16 RP1,0x0008 ; ahn8_stdlib.c:271      LDI16 RP1,8
.org 0x2310
    SUB16 RP3,RP1 ; ahn8_stdlib.c:272      SUB16 RP3,RP1
.org 0x2312
    LDI16 RP1,0xA000 ; ahn8_stdlib.c:273      LDI16 RP1,0xA000
.org 0x2316
    CMP16 RP3,RP1 ; ahn8_stdlib.c:274      CMP16 RP3,RP1
.org 0x2318
    BHS +3 ; ahn8_stdlib.c:275      BHS +3
.org 0x231A
    JMP 0x2335 ; ahn8_stdlib.c:276      JMP __frame_fault
.org 0x231D
    LDS16 RP0,[SP+2] ; ahn8_stdlib.c:277      LDS16 RP0,[SP+2]
.org 0x2320
    STXI16 [RP3+0],RP0 ; ahn8_stdlib.c:278      STXI16 [RP3+0],RP0
.org 0x2323
    LDXI16 RP0,[RP3+0] ; ahn8_stdlib.c:281      LDXI16 RP0,[RP3+0]
.org 0x2326
    ST16 [0x8014],RP0 ; ahn8_stdlib.c:282      ST16 [g_random_state_0+0],RP0
.org 0x232A
    LDI16 RP0,0x0000 ; ahn8_stdlib.c:284      LDI16 RP0,0
.org 0x232E
    LDI16 RP1,0x0008 ; ahn8_stdlib.c:286      LDI16 RP1,8
.org 0x2332
    ADD16 RP3,RP1 ; ahn8_stdlib.c:287      ADD16 RP3,RP1
.org 0x2334
    RET ; ahn8_stdlib.c:288      RET
.org 0x2335
    HALT ; ahn8_stdlib.c:290      HALT
.org 0x2336
    JR -3 ; ahn8_stdlib.c:291      JR __frame_fault
.org 0x2338
    LDI16 RP2,0x0000 ; ahn8_stdlib.c:294      LDI16 RP2,0
.org 0x233C
    SHR R3 ; ahn8_stdlib.c:296      SHR R3
.org 0x233E
    RCR R2 ; ahn8_stdlib.c:297      RCR R2
.org 0x2340
    BCC +2 ; ahn8_stdlib.c:298      BCC __mul_next
.org 0x2342
    ADD16 RP2,RP0 ; ahn8_stdlib.c:299      ADD16 RP2,RP0
.org 0x2344
    ADD16 RP0,RP0 ; ahn8_stdlib.c:301      ADD16 RP0,RP0
.org 0x2346
    TEST R3,R3 ; ahn8_stdlib.c:302      TEST R3,R3
.org 0x2348
    BNE -14 ; ahn8_stdlib.c:303      BNE __mul_loop
.org 0x234A
    TEST R2,R2 ; ahn8_stdlib.c:304      TEST R2,R2
.org 0x234C
    BNE -18 ; ahn8_stdlib.c:305      BNE __mul_loop
.org 0x234E
    MOV16 RP0,RP2 ; ahn8_stdlib.c:306      MOV16 RP0,RP2
.org 0x2350
    RET ; ahn8_stdlib.c:307      RET
.org 0x2351
    RET ; ahn8_heap.c:15      RET
.org 0x2352
    LDI16 RP1,0x000A ; ahn8_heap.c:19      LDI16 RP1,10
.org 0x2356
    SUB16 RP3,RP1 ; ahn8_heap.c:20      SUB16 RP3,RP1
.org 0x2358
    LDI16 RP1,0xA000 ; ahn8_heap.c:21      LDI16 RP1,0xA000
.org 0x235C
    CMP16 RP3,RP1 ; ahn8_heap.c:22      CMP16 RP3,RP1
.org 0x235E
    BHS +3 ; ahn8_heap.c:23      BHS +3
.org 0x2360
    JMP 0x2A1C ; ahn8_heap.c:24      JMP __frame_fault
.org 0x2363
    LDS16 RP0,[SP+2] ; ahn8_heap.c:25      LDS16 RP0,[SP+2]
.org 0x2366
    STXI16 [RP3+0],RP0 ; ahn8_heap.c:26      STXI16 [RP3+0],RP0
.org 0x2369
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:29      LDXI16 RP0,[RP3+0]
.org 0x236C
    OR R0,R1 ; ahn8_heap.c:30      OR R0,R1
.org 0x236E
    LDI16 RP0,0x0000 ; ahn8_heap.c:31      LDI16 RP0,0
.org 0x2372
    BNE +2 ; ahn8_heap.c:32      BNE +2
.org 0x2374
    INC16 RP0 ; ahn8_heap.c:33      INC16 RP0
.org 0x2376
    OR R0,R1 ; ahn8_heap.c:34      OR R0,R1
.org 0x2378
    BEQ +3 ; ahn8_heap.c:35      BEQ +3
.org 0x237A
    JMP 0x239D ; ahn8_heap.c:36      JMP L_6
.org 0x237D
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:37      LDXI16 RP0,[RP3+0]
.org 0x2380
    LDI16 RP1,0x07FC ; ahn8_heap.c:38      LDI16 RP1,0x07FC
.org 0x2384
    CMP16 RP0,RP1 ; ahn8_heap.c:39      CMP16 RP0,RP1
.org 0x2386
    LDI16 RP0,0x0001 ; ahn8_heap.c:40      LDI16 RP0,1
.org 0x238A
    BHI +4 ; ahn8_heap.c:41      BHI +4
.org 0x238C
    LDI16 RP0,0x0000 ; ahn8_heap.c:42      LDI16 RP0,0
.org 0x2390
    OR R0,R1 ; ahn8_heap.c:43      OR R0,R1
.org 0x2392
    LDI16 RP0,0x0000 ; ahn8_heap.c:44      LDI16 RP0,0
.org 0x2396
    BEQ +2 ; ahn8_heap.c:45      BEQ +2
.org 0x2398
    INC16 RP0 ; ahn8_heap.c:46      INC16 RP0
.org 0x239A
    JMP 0x23A1 ; ahn8_heap.c:47      JMP L_7
.org 0x239D
    LDI16 RP0,0x0001 ; ahn8_heap.c:49      LDI16 RP0,1
.org 0x23A1
    OR R0,R1 ; ahn8_heap.c:51      OR R0,R1
.org 0x23A3
    BNE +3 ; ahn8_heap.c:52      BNE +3
.org 0x23A5
    JMP 0x23AF ; ahn8_heap.c:53      JMP L_4
.org 0x23A8
    LDI16 RP0,0x0000 ; ahn8_heap.c:54      LDI16 RP0,0x0000
.org 0x23AC
    JMP 0x24EF ; ahn8_heap.c:55      JMP L_1
.org 0x23AF
    CALL 0x290B ; ahn8_heap.c:58      CALL fn_init_26
.org 0x23B2
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:60      LDXI16 RP0,[RP3+0]
.org 0x23B5
    LDI16 RP1,0x0001 ; ahn8_heap.c:61      LDI16 RP1,0x0001
.org 0x23B9
    ADD16 RP0,RP1 ; ahn8_heap.c:62      ADD16 RP0,RP1
.org 0x23BB
    LDI16 RP1,0xFFFE ; ahn8_heap.c:63      LDI16 RP1,0xFFFE
.org 0x23BF
    AND R0,R2 ; ahn8_heap.c:64      AND R0,R2
.org 0x23C1
    AND R1,R3 ; ahn8_heap.c:65      AND R1,R3
.org 0x23C3
    STXI16 [RP3+0],RP0 ; ahn8_heap.c:66      STXI16 [RP3+0],RP0
.org 0x23C6
    CALL 0x2885 ; ahn8_heap.c:68      CALL fn_base_23
.org 0x23C9
    STXI16 [RP3+2],RP0 ; ahn8_heap.c:69      STXI16 [RP3+2],RP0
.org 0x23CC
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:73      LDXI16 RP0,[RP3+2]
.org 0x23CF
    PUSH16 RP0 ; ahn8_heap.c:74      PUSH16 RP0
.org 0x23D1
    CALL 0x28A8 ; ahn8_heap.c:75      CALL fn_end_24
.org 0x23D4
    MOV16 RP1,RP0 ; ahn8_heap.c:76      MOV16 RP1,RP0
.org 0x23D6
    POP16 RP0 ; ahn8_heap.c:77      POP16 RP0
.org 0x23D8
    CMP16 RP0,RP1 ; ahn8_heap.c:78      CMP16 RP0,RP1
.org 0x23DA
    LDI16 RP0,0x0001 ; ahn8_heap.c:79      LDI16 RP0,1
.org 0x23DE
    BLO +4 ; ahn8_heap.c:80      BLO +4
.org 0x23E0
    LDI16 RP0,0x0000 ; ahn8_heap.c:81      LDI16 RP0,0
.org 0x23E4
    OR R0,R1 ; ahn8_heap.c:82      OR R0,R1
.org 0x23E6
    BNE +3 ; ahn8_heap.c:83      BNE +3
.org 0x23E8
    JMP 0x24E4 ; ahn8_heap.c:84      JMP L_12
.org 0x23EB
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:86      LDXI16 RP0,[RP3+2]
.org 0x23EE
    LDI16 RP1,0x0002 ; ahn8_heap.c:87      LDI16 RP1,2
.org 0x23F2
    ADD16 RP0,RP1 ; ahn8_heap.c:88      ADD16 RP0,RP1
.org 0x23F4
    LDX16 RP0,[RP0] ; ahn8_heap.c:89      LDX16 RP0,[RP0]
.org 0x23F6
    OR R0,R1 ; ahn8_heap.c:90      OR R0,R1
.org 0x23F8
    LDI16 RP0,0x0000 ; ahn8_heap.c:91      LDI16 RP0,0
.org 0x23FC
    BNE +2 ; ahn8_heap.c:92      BNE +2
.org 0x23FE
    INC16 RP0 ; ahn8_heap.c:93      INC16 RP0
.org 0x2400
    OR R0,R1 ; ahn8_heap.c:94      OR R0,R1
.org 0x2402
    BNE +3 ; ahn8_heap.c:95      BNE +3
.org 0x2404
    JMP 0x242E ; ahn8_heap.c:96      JMP L_16
.org 0x2407
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:97      LDXI16 RP0,[RP3+2]
.org 0x240A
    LDX16 RP0,[RP0] ; ahn8_heap.c:98      LDX16 RP0,[RP0]
.org 0x240C
    PUSH16 RP0 ; ahn8_heap.c:99      PUSH16 RP0
.org 0x240E
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:100      LDXI16 RP0,[RP3+0]
.org 0x2411
    MOV16 RP1,RP0 ; ahn8_heap.c:101      MOV16 RP1,RP0
.org 0x2413
    POP16 RP0 ; ahn8_heap.c:102      POP16 RP0
.org 0x2415
    CMP16 RP0,RP1 ; ahn8_heap.c:103      CMP16 RP0,RP1
.org 0x2417
    LDI16 RP0,0x0001 ; ahn8_heap.c:104      LDI16 RP0,1
.org 0x241B
    BHS +4 ; ahn8_heap.c:105      BHS +4
.org 0x241D
    LDI16 RP0,0x0000 ; ahn8_heap.c:106      LDI16 RP0,0
.org 0x2421
    OR R0,R1 ; ahn8_heap.c:107      OR R0,R1
.org 0x2423
    LDI16 RP0,0x0000 ; ahn8_heap.c:108      LDI16 RP0,0
.org 0x2427
    BEQ +2 ; ahn8_heap.c:109      BEQ +2
.org 0x2429
    INC16 RP0 ; ahn8_heap.c:110      INC16 RP0
.org 0x242B
    JMP 0x2432 ; ahn8_heap.c:111      JMP L_17
.org 0x242E
    LDI16 RP0,0x0000 ; ahn8_heap.c:113      LDI16 RP0,0
.org 0x2432
    OR R0,R1 ; ahn8_heap.c:115      OR R0,R1
.org 0x2434
    BNE +3 ; ahn8_heap.c:116      BNE +3
.org 0x2436
    JMP 0x24D4 ; ahn8_heap.c:117      JMP L_14
.org 0x2439
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:119      LDXI16 RP0,[RP3+2]
.org 0x243C
    LDX16 RP0,[RP0] ; ahn8_heap.c:120      LDX16 RP0,[RP0]
.org 0x243E
    PUSH16 RP0 ; ahn8_heap.c:121      PUSH16 RP0
.org 0x2440
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:122      LDXI16 RP0,[RP3+0]
.org 0x2443
    MOV16 RP1,RP0 ; ahn8_heap.c:123      MOV16 RP1,RP0
.org 0x2445
    POP16 RP0 ; ahn8_heap.c:124      POP16 RP0
.org 0x2447
    SUB16 RP0,RP1 ; ahn8_heap.c:125      SUB16 RP0,RP1
.org 0x2449
    LDI16 RP1,0x0006 ; ahn8_heap.c:126      LDI16 RP1,0x0006
.org 0x244D
    CMP16 RP0,RP1 ; ahn8_heap.c:127      CMP16 RP0,RP1
.org 0x244F
    LDI16 RP0,0x0001 ; ahn8_heap.c:128      LDI16 RP0,1
.org 0x2453
    BHS +4 ; ahn8_heap.c:129      BHS +4
.org 0x2455
    LDI16 RP0,0x0000 ; ahn8_heap.c:130      LDI16 RP0,0
.org 0x2459
    OR R0,R1 ; ahn8_heap.c:131      OR R0,R1
.org 0x245B
    BNE +3 ; ahn8_heap.c:132      BNE +3
.org 0x245D
    JMP 0x24B5 ; ahn8_heap.c:133      JMP L_19
.org 0x2460
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:135      LDXI16 RP0,[RP3+2]
.org 0x2463
    LDI16 RP1,0x0004 ; ahn8_heap.c:136      LDI16 RP1,0x0004
.org 0x2467
    ADD16 RP0,RP1 ; ahn8_heap.c:137      ADD16 RP0,RP1
.org 0x2469
    PUSH16 RP0 ; ahn8_heap.c:138      PUSH16 RP0
.org 0x246B
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:139      LDXI16 RP0,[RP3+0]
.org 0x246E
    MOV16 RP1,RP0 ; ahn8_heap.c:140      MOV16 RP1,RP0
.org 0x2470
    POP16 RP0 ; ahn8_heap.c:141      POP16 RP0
.org 0x2472
    ADD16 RP0,RP1 ; ahn8_heap.c:142      ADD16 RP0,RP1
.org 0x2474
    STXI16 [RP3+4],RP0 ; ahn8_heap.c:143      STXI16 [RP3+4],RP0
.org 0x2477
    LDXI16 RP0,[RP3+4] ; ahn8_heap.c:146      LDXI16 RP0,[RP3+4]
.org 0x247A
    PUSH16 RP0 ; ahn8_heap.c:147      PUSH16 RP0
.org 0x247C
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:148      LDXI16 RP0,[RP3+2]
.org 0x247F
    LDX16 RP0,[RP0] ; ahn8_heap.c:149      LDX16 RP0,[RP0]
.org 0x2481
    PUSH16 RP0 ; ahn8_heap.c:150      PUSH16 RP0
.org 0x2483
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:151      LDXI16 RP0,[RP3+0]
.org 0x2486
    MOV16 RP1,RP0 ; ahn8_heap.c:152      MOV16 RP1,RP0
.org 0x2488
    POP16 RP0 ; ahn8_heap.c:153      POP16 RP0
.org 0x248A
    SUB16 RP0,RP1 ; ahn8_heap.c:154      SUB16 RP0,RP1
.org 0x248C
    LDI16 RP1,0x0004 ; ahn8_heap.c:155      LDI16 RP1,0x0004
.org 0x2490
    SUB16 RP0,RP1 ; ahn8_heap.c:156      SUB16 RP0,RP1
.org 0x2492
    POP16 RP1 ; ahn8_heap.c:157      POP16 RP1
.org 0x2494
    STX16 [RP1],RP0 ; ahn8_heap.c:158      STX16 [RP1],RP0
.org 0x2496
    LDXI16 RP0,[RP3+4] ; ahn8_heap.c:159      LDXI16 RP0,[RP3+4]
.org 0x2499
    LDI16 RP1,0x0002 ; ahn8_heap.c:160      LDI16 RP1,2
.org 0x249D
    ADD16 RP0,RP1 ; ahn8_heap.c:161      ADD16 RP0,RP1
.org 0x249F
    PUSH16 RP0 ; ahn8_heap.c:162      PUSH16 RP0
.org 0x24A1
    LDI16 RP0,0x0000 ; ahn8_heap.c:163      LDI16 RP0,0x0000
.org 0x24A5
    POP16 RP1 ; ahn8_heap.c:164      POP16 RP1
.org 0x24A7
    STX16 [RP1],RP0 ; ahn8_heap.c:165      STX16 [RP1],RP0
.org 0x24A9
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:167      LDXI16 RP0,[RP3+2]
.org 0x24AC
    PUSH16 RP0 ; ahn8_heap.c:168      PUSH16 RP0
.org 0x24AE
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:169      LDXI16 RP0,[RP3+0]
.org 0x24B1
    POP16 RP1 ; ahn8_heap.c:170      POP16 RP1
.org 0x24B3
    STX16 [RP1],RP0 ; ahn8_heap.c:171      STX16 [RP1],RP0
.org 0x24B5
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:175      LDXI16 RP0,[RP3+2]
.org 0x24B8
    LDI16 RP1,0x0002 ; ahn8_heap.c:176      LDI16 RP1,2
.org 0x24BC
    ADD16 RP0,RP1 ; ahn8_heap.c:177      ADD16 RP0,RP1
.org 0x24BE
    PUSH16 RP0 ; ahn8_heap.c:178      PUSH16 RP0
.org 0x24C0
    LDI16 RP0,0x0001 ; ahn8_heap.c:179      LDI16 RP0,0x0001
.org 0x24C4
    POP16 RP1 ; ahn8_heap.c:180      POP16 RP1
.org 0x24C6
    STX16 [RP1],RP0 ; ahn8_heap.c:181      STX16 [RP1],RP0
.org 0x24C8
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:183      LDXI16 RP0,[RP3+2]
.org 0x24CB
    LDI16 RP1,0x0004 ; ahn8_heap.c:184      LDI16 RP1,0x0004
.org 0x24CF
    ADD16 RP0,RP1 ; ahn8_heap.c:185      ADD16 RP0,RP1
.org 0x24D1
    JMP 0x24EF ; ahn8_heap.c:186      JMP L_1
.org 0x24D4
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:190      LDXI16 RP0,[RP3+2]
.org 0x24D7
    PUSH16 RP0 ; ahn8_heap.c:191      PUSH16 RP0
.org 0x24D9
    CALL 0x28D0 ; ahn8_heap.c:192      CALL fn_next_25
.org 0x24DC
    ADJSP +2 ; ahn8_heap.c:193      ADJSP +2
.org 0x24DE
    STXI16 [RP3+2],RP0 ; ahn8_heap.c:194      STXI16 [RP3+2],RP0
.org 0x24E1
    JMP 0x23CC ; ahn8_heap.c:198      JMP L_10
.org 0x24E4
    LDI16 RP0,0x0000 ; ahn8_heap.c:202      LDI16 RP0,0x0000
.org 0x24E8
    JMP 0x24EF ; ahn8_heap.c:203      JMP L_1
.org 0x24EB
    LDI16 RP0,0x0000 ; ahn8_heap.c:205      LDI16 RP0,0
.org 0x24EF
    LDI16 RP1,0x000A ; ahn8_heap.c:207      LDI16 RP1,10
.org 0x24F3
    ADD16 RP3,RP1 ; ahn8_heap.c:208      ADD16 RP3,RP1
.org 0x24F5
    RET ; ahn8_heap.c:209      RET
.org 0x24F6
    LDI16 RP1,0x000C ; ahn8_heap.c:213      LDI16 RP1,12
.org 0x24FA
    SUB16 RP3,RP1 ; ahn8_heap.c:214      SUB16 RP3,RP1
.org 0x24FC
    LDI16 RP1,0xA000 ; ahn8_heap.c:215      LDI16 RP1,0xA000
.org 0x2500
    CMP16 RP3,RP1 ; ahn8_heap.c:216      CMP16 RP3,RP1
.org 0x2502
    BHS +3 ; ahn8_heap.c:217      BHS +3
.org 0x2504
    JMP 0x2A1C ; ahn8_heap.c:218      JMP __frame_fault
.org 0x2507
    LDS16 RP0,[SP+4] ; ahn8_heap.c:219      LDS16 RP0,[SP+4]
.org 0x250A
    STXI16 [RP3+0],RP0 ; ahn8_heap.c:220      STXI16 [RP3+0],RP0
.org 0x250D
    LDS16 RP0,[SP+2] ; ahn8_heap.c:221      LDS16 RP0,[SP+2]
.org 0x2510
    STXI16 [RP3+2],RP0 ; ahn8_heap.c:222      STXI16 [RP3+2],RP0
.org 0x2513
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:225      LDXI16 RP0,[RP3+0]
.org 0x2516
    OR R0,R1 ; ahn8_heap.c:226      OR R0,R1
.org 0x2518
    LDI16 RP0,0x0000 ; ahn8_heap.c:227      LDI16 RP0,0
.org 0x251C
    BNE +2 ; ahn8_heap.c:228      BNE +2
.org 0x251E
    INC16 RP0 ; ahn8_heap.c:229      INC16 RP0
.org 0x2520
    OR R0,R1 ; ahn8_heap.c:230      OR R0,R1
.org 0x2522
    BEQ +3 ; ahn8_heap.c:231      BEQ +3
.org 0x2524
    JMP 0x2541 ; ahn8_heap.c:232      JMP L_30
.org 0x2527
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:233      LDXI16 RP0,[RP3+2]
.org 0x252A
    OR R0,R1 ; ahn8_heap.c:234      OR R0,R1
.org 0x252C
    LDI16 RP0,0x0000 ; ahn8_heap.c:235      LDI16 RP0,0
.org 0x2530
    BNE +2 ; ahn8_heap.c:236      BNE +2
.org 0x2532
    INC16 RP0 ; ahn8_heap.c:237      INC16 RP0
.org 0x2534
    OR R0,R1 ; ahn8_heap.c:238      OR R0,R1
.org 0x2536
    LDI16 RP0,0x0000 ; ahn8_heap.c:239      LDI16 RP0,0
.org 0x253A
    BEQ +2 ; ahn8_heap.c:240      BEQ +2
.org 0x253C
    INC16 RP0 ; ahn8_heap.c:241      INC16 RP0
.org 0x253E
    JMP 0x2545 ; ahn8_heap.c:242      JMP L_31
.org 0x2541
    LDI16 RP0,0x0001 ; ahn8_heap.c:244      LDI16 RP0,1
.org 0x2545
    OR R0,R1 ; ahn8_heap.c:246      OR R0,R1
.org 0x2547
    BEQ +3 ; ahn8_heap.c:247      BEQ +3
.org 0x2549
    JMP 0x257E ; ahn8_heap.c:248      JMP L_28
.org 0x254C
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:249      LDXI16 RP0,[RP3+2]
.org 0x254F
    PUSH16 RP0 ; ahn8_heap.c:250      PUSH16 RP0
.org 0x2551
    LDI16 RP0,0x07FC ; ahn8_heap.c:251      LDI16 RP0,0x07FC
.org 0x2555
    PUSH16 RP0 ; ahn8_heap.c:252      PUSH16 RP0
.org 0x2557
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:253      LDXI16 RP0,[RP3+0]
.org 0x255A
    MOV16 RP1,RP0 ; ahn8_heap.c:254      MOV16 RP1,RP0
.org 0x255C
    POP16 RP0 ; ahn8_heap.c:255      POP16 RP0
.org 0x255E
    CALL 0x2A59 ; ahn8_heap.c:256      CALL __udiv
.org 0x2561
    MOV16 RP1,RP0 ; ahn8_heap.c:257      MOV16 RP1,RP0
.org 0x2563
    POP16 RP0 ; ahn8_heap.c:258      POP16 RP0
.org 0x2565
    CMP16 RP0,RP1 ; ahn8_heap.c:259      CMP16 RP0,RP1
.org 0x2567
    LDI16 RP0,0x0001 ; ahn8_heap.c:260      LDI16 RP0,1
.org 0x256B
    BHI +4 ; ahn8_heap.c:261      BHI +4
.org 0x256D
    LDI16 RP0,0x0000 ; ahn8_heap.c:262      LDI16 RP0,0
.org 0x2571
    OR R0,R1 ; ahn8_heap.c:263      OR R0,R1
.org 0x2573
    LDI16 RP0,0x0000 ; ahn8_heap.c:264      LDI16 RP0,0
.org 0x2577
    BEQ +2 ; ahn8_heap.c:265      BEQ +2
.org 0x2579
    INC16 RP0 ; ahn8_heap.c:266      INC16 RP0
.org 0x257B
    JMP 0x2582 ; ahn8_heap.c:267      JMP L_29
.org 0x257E
    LDI16 RP0,0x0001 ; ahn8_heap.c:269      LDI16 RP0,1
.org 0x2582
    OR R0,R1 ; ahn8_heap.c:271      OR R0,R1
.org 0x2584
    BNE +3 ; ahn8_heap.c:272      BNE +3
.org 0x2586
    JMP 0x2590 ; ahn8_heap.c:273      JMP L_26
.org 0x2589
    LDI16 RP0,0x0000 ; ahn8_heap.c:274      LDI16 RP0,0x0000
.org 0x258D
    JMP 0x25D8 ; ahn8_heap.c:275      JMP L_23
.org 0x2590
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:278      LDXI16 RP0,[RP3+0]
.org 0x2593
    PUSH16 RP0 ; ahn8_heap.c:279      PUSH16 RP0
.org 0x2595
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:280      LDXI16 RP0,[RP3+2]
.org 0x2598
    MOV16 RP1,RP0 ; ahn8_heap.c:281      MOV16 RP1,RP0
.org 0x259A
    POP16 RP0 ; ahn8_heap.c:282      POP16 RP0
.org 0x259C
    CALL 0x2A1F ; ahn8_heap.c:283      CALL __mul
.org 0x259F
    STXI16 [RP3+4],RP0 ; ahn8_heap.c:284      STXI16 [RP3+4],RP0
.org 0x25A2
    LDXI16 RP0,[RP3+4] ; ahn8_heap.c:287      LDXI16 RP0,[RP3+4]
.org 0x25A5
    PUSH16 RP0 ; ahn8_heap.c:288      PUSH16 RP0
.org 0x25A7
    CALL 0x2352 ; ahn8_heap.c:289      CALL c_6D616C6C6F63
.org 0x25AA
    ADJSP +2 ; ahn8_heap.c:290      ADJSP +2
.org 0x25AC
    STXI16 [RP3+6],RP0 ; ahn8_heap.c:291      STXI16 [RP3+6],RP0
.org 0x25AF
    LDXI16 RP0,[RP3+6] ; ahn8_heap.c:294      LDXI16 RP0,[RP3+6]
.org 0x25B2
    OR R0,R1 ; ahn8_heap.c:295      OR R0,R1
.org 0x25B4
    BNE +3 ; ahn8_heap.c:296      BNE +3
.org 0x25B6
    JMP 0x25CE ; ahn8_heap.c:297      JMP L_34
.org 0x25B9
    LDXI16 RP0,[RP3+6] ; ahn8_heap.c:298      LDXI16 RP0,[RP3+6]
.org 0x25BC
    PUSH16 RP0 ; ahn8_heap.c:299      PUSH16 RP0
.org 0x25BE
    LDI16 RP0,0x0000 ; ahn8_heap.c:300      LDI16 RP0,0x0000
.org 0x25C2
    PUSH16 RP0 ; ahn8_heap.c:301      PUSH16 RP0
.org 0x25C4
    LDXI16 RP0,[RP3+4] ; ahn8_heap.c:302      LDXI16 RP0,[RP3+4]
.org 0x25C7
    PUSH16 RP0 ; ahn8_heap.c:303      PUSH16 RP0
.org 0x25C9
    CALL 0x13B4 ; ahn8_heap.c:304      CALL c_6D656D736574
.org 0x25CC
    ADJSP +6 ; ahn8_heap.c:305      ADJSP +6
.org 0x25CE
    LDXI16 RP0,[RP3+6] ; ahn8_heap.c:308      LDXI16 RP0,[RP3+6]
.org 0x25D1
    JMP 0x25D8 ; ahn8_heap.c:309      JMP L_23
.org 0x25D4
    LDI16 RP0,0x0000 ; ahn8_heap.c:311      LDI16 RP0,0
.org 0x25D8
    LDI16 RP1,0x000C ; ahn8_heap.c:313      LDI16 RP1,12
.org 0x25DC
    ADD16 RP3,RP1 ; ahn8_heap.c:314      ADD16 RP3,RP1
.org 0x25DE
    RET ; ahn8_heap.c:315      RET
.org 0x25DF
    LDI16 RP1,0x000C ; ahn8_heap.c:319      LDI16 RP1,12
.org 0x25E3
    SUB16 RP3,RP1 ; ahn8_heap.c:320      SUB16 RP3,RP1
.org 0x25E5
    LDI16 RP1,0xA000 ; ahn8_heap.c:321      LDI16 RP1,0xA000
.org 0x25E9
    CMP16 RP3,RP1 ; ahn8_heap.c:322      CMP16 RP3,RP1
.org 0x25EB
    BHS +3 ; ahn8_heap.c:323      BHS +3
.org 0x25ED
    JMP 0x2A1C ; ahn8_heap.c:324      JMP __frame_fault
.org 0x25F0
    LDS16 RP0,[SP+4] ; ahn8_heap.c:325      LDS16 RP0,[SP+4]
.org 0x25F3
    STXI16 [RP3+0],RP0 ; ahn8_heap.c:326      STXI16 [RP3+0],RP0
.org 0x25F6
    LDS16 RP0,[SP+2] ; ahn8_heap.c:327      LDS16 RP0,[SP+2]
.org 0x25F9
    STXI16 [RP3+2],RP0 ; ahn8_heap.c:328      STXI16 [RP3+2],RP0
.org 0x25FC
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:331      LDXI16 RP0,[RP3+0]
.org 0x25FF
    OR R0,R1 ; ahn8_heap.c:332      OR R0,R1
.org 0x2601
    LDI16 RP0,0x0000 ; ahn8_heap.c:333      LDI16 RP0,0
.org 0x2605
    BNE +2 ; ahn8_heap.c:334      BNE +2
.org 0x2607
    INC16 RP0 ; ahn8_heap.c:335      INC16 RP0
.org 0x2609
    OR R0,R1 ; ahn8_heap.c:336      OR R0,R1
.org 0x260B
    BNE +3 ; ahn8_heap.c:337      BNE +3
.org 0x260D
    JMP 0x261D ; ahn8_heap.c:338      JMP L_39
.org 0x2610
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:339      LDXI16 RP0,[RP3+2]
.org 0x2613
    PUSH16 RP0 ; ahn8_heap.c:340      PUSH16 RP0
.org 0x2615
    CALL 0x2352 ; ahn8_heap.c:341      CALL c_6D616C6C6F63
.org 0x2618
    ADJSP +2 ; ahn8_heap.c:342      ADJSP +2
.org 0x261A
    JMP 0x2702 ; ahn8_heap.c:343      JMP L_36
.org 0x261D
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:346      LDXI16 RP0,[RP3+2]
.org 0x2620
    OR R0,R1 ; ahn8_heap.c:347      OR R0,R1
.org 0x2622
    LDI16 RP0,0x0000 ; ahn8_heap.c:348      LDI16 RP0,0
.org 0x2626
    BNE +2 ; ahn8_heap.c:349      BNE +2
.org 0x2628
    INC16 RP0 ; ahn8_heap.c:350      INC16 RP0
.org 0x262A
    OR R0,R1 ; ahn8_heap.c:351      OR R0,R1
.org 0x262C
    BNE +3 ; ahn8_heap.c:352      BNE +3
.org 0x262E
    JMP 0x2642 ; ahn8_heap.c:353      JMP L_41
.org 0x2631
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:354      LDXI16 RP0,[RP3+0]
.org 0x2634
    PUSH16 RP0 ; ahn8_heap.c:355      PUSH16 RP0
.org 0x2636
    CALL 0x2709 ; ahn8_heap.c:356      CALL c_66726565
.org 0x2639
    ADJSP +2 ; ahn8_heap.c:357      ADJSP +2
.org 0x263B
    LDI16 RP0,0x0000 ; ahn8_heap.c:358      LDI16 RP0,0x0000
.org 0x263F
    JMP 0x2702 ; ahn8_heap.c:359      JMP L_36
.org 0x2642
    LD R0,[0x8816] ; ahn8_heap.c:363      LD R0,[g_ready_2048]
.org 0x2646
    LDI R1,0x00 ; ahn8_heap.c:364      LDI R1,0
.org 0x2649
    OR R0,R1 ; ahn8_heap.c:365      OR R0,R1
.org 0x264B
    LDI16 RP0,0x0000 ; ahn8_heap.c:366      LDI16 RP0,0
.org 0x264F
    BNE +2 ; ahn8_heap.c:367      BNE +2
.org 0x2651
    INC16 RP0 ; ahn8_heap.c:368      INC16 RP0
.org 0x2653
    OR R0,R1 ; ahn8_heap.c:369      OR R0,R1
.org 0x2655
    BNE +3 ; ahn8_heap.c:370      BNE +3
.org 0x2657
    JMP 0x2661 ; ahn8_heap.c:371      JMP L_44
.org 0x265A
    LDI16 RP0,0x0000 ; ahn8_heap.c:372      LDI16 RP0,0x0000
.org 0x265E
    JMP 0x2702 ; ahn8_heap.c:373      JMP L_36
.org 0x2661
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:376      LDXI16 RP0,[RP3+0]
.org 0x2664
    PUSH16 RP0 ; ahn8_heap.c:377      PUSH16 RP0
.org 0x2666
    CALL 0x2970 ; ahn8_heap.c:378      CALL fn_find_27
.org 0x2669
    ADJSP +2 ; ahn8_heap.c:379      ADJSP +2
.org 0x266B
    STXI16 [RP3+4],RP0 ; ahn8_heap.c:380      STXI16 [RP3+4],RP0
.org 0x266E
    LDXI16 RP0,[RP3+4] ; ahn8_heap.c:383      LDXI16 RP0,[RP3+4]
.org 0x2671
    OR R0,R1 ; ahn8_heap.c:384      OR R0,R1
.org 0x2673
    LDI16 RP0,0x0000 ; ahn8_heap.c:385      LDI16 RP0,0
.org 0x2677
    BNE +2 ; ahn8_heap.c:386      BNE +2
.org 0x2679
    INC16 RP0 ; ahn8_heap.c:387      INC16 RP0
.org 0x267B
    OR R0,R1 ; ahn8_heap.c:388      OR R0,R1
.org 0x267D
    BNE +3 ; ahn8_heap.c:389      BNE +3
.org 0x267F
    JMP 0x2689 ; ahn8_heap.c:390      JMP L_47
.org 0x2682
    LDI16 RP0,0x0000 ; ahn8_heap.c:391      LDI16 RP0,0x0000
.org 0x2686
    JMP 0x2702 ; ahn8_heap.c:392      JMP L_36
.org 0x2689
    LDXI16 RP0,[RP3+4] ; ahn8_heap.c:395      LDXI16 RP0,[RP3+4]
.org 0x268C
    LDX16 RP0,[RP0] ; ahn8_heap.c:396      LDX16 RP0,[RP0]
.org 0x268E
    PUSH16 RP0 ; ahn8_heap.c:397      PUSH16 RP0
.org 0x2690
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:398      LDXI16 RP0,[RP3+2]
.org 0x2693
    MOV16 RP1,RP0 ; ahn8_heap.c:399      MOV16 RP1,RP0
.org 0x2695
    POP16 RP0 ; ahn8_heap.c:400      POP16 RP0
.org 0x2697
    CMP16 RP0,RP1 ; ahn8_heap.c:401      CMP16 RP0,RP1
.org 0x2699
    LDI16 RP0,0x0001 ; ahn8_heap.c:402      LDI16 RP0,1
.org 0x269D
    BHS +4 ; ahn8_heap.c:403      BHS +4
.org 0x269F
    LDI16 RP0,0x0000 ; ahn8_heap.c:404      LDI16 RP0,0
.org 0x26A3
    OR R0,R1 ; ahn8_heap.c:405      OR R0,R1
.org 0x26A5
    BNE +3 ; ahn8_heap.c:406      BNE +3
.org 0x26A7
    JMP 0x26B0 ; ahn8_heap.c:407      JMP L_49
.org 0x26AA
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:408      LDXI16 RP0,[RP3+0]
.org 0x26AD
    JMP 0x2702 ; ahn8_heap.c:409      JMP L_36
.org 0x26B0
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:412      LDXI16 RP0,[RP3+2]
.org 0x26B3
    PUSH16 RP0 ; ahn8_heap.c:413      PUSH16 RP0
.org 0x26B5
    CALL 0x2352 ; ahn8_heap.c:414      CALL c_6D616C6C6F63
.org 0x26B8
    ADJSP +2 ; ahn8_heap.c:415      ADJSP +2
.org 0x26BA
    STXI16 [RP3+6],RP0 ; ahn8_heap.c:416      STXI16 [RP3+6],RP0
.org 0x26BD
    LDXI16 RP0,[RP3+6] ; ahn8_heap.c:419      LDXI16 RP0,[RP3+6]
.org 0x26C0
    OR R0,R1 ; ahn8_heap.c:420      OR R0,R1
.org 0x26C2
    LDI16 RP0,0x0000 ; ahn8_heap.c:421      LDI16 RP0,0
.org 0x26C6
    BNE +2 ; ahn8_heap.c:422      BNE +2
.org 0x26C8
    INC16 RP0 ; ahn8_heap.c:423      INC16 RP0
.org 0x26CA
    OR R0,R1 ; ahn8_heap.c:424      OR R0,R1
.org 0x26CC
    BNE +3 ; ahn8_heap.c:425      BNE +3
.org 0x26CE
    JMP 0x26D8 ; ahn8_heap.c:426      JMP L_52
.org 0x26D1
    LDI16 RP0,0x0000 ; ahn8_heap.c:427      LDI16 RP0,0x0000
.org 0x26D5
    JMP 0x2702 ; ahn8_heap.c:428      JMP L_36
.org 0x26D8
    LDXI16 RP0,[RP3+6] ; ahn8_heap.c:431      LDXI16 RP0,[RP3+6]
.org 0x26DB
    PUSH16 RP0 ; ahn8_heap.c:432      PUSH16 RP0
.org 0x26DD
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:433      LDXI16 RP0,[RP3+0]
.org 0x26E0
    PUSH16 RP0 ; ahn8_heap.c:434      PUSH16 RP0
.org 0x26E2
    LDXI16 RP0,[RP3+4] ; ahn8_heap.c:435      LDXI16 RP0,[RP3+4]
.org 0x26E5
    LDX16 RP0,[RP0] ; ahn8_heap.c:436      LDX16 RP0,[RP0]
.org 0x26E7
    PUSH16 RP0 ; ahn8_heap.c:437      PUSH16 RP0
.org 0x26E9
    CALL 0x1244 ; ahn8_heap.c:438      CALL c_6D656D637079
.org 0x26EC
    ADJSP +6 ; ahn8_heap.c:439      ADJSP +6
.org 0x26EE
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:441      LDXI16 RP0,[RP3+0]
.org 0x26F1
    PUSH16 RP0 ; ahn8_heap.c:442      PUSH16 RP0
.org 0x26F3
    CALL 0x2709 ; ahn8_heap.c:443      CALL c_66726565
.org 0x26F6
    ADJSP +2 ; ahn8_heap.c:444      ADJSP +2
.org 0x26F8
    LDXI16 RP0,[RP3+6] ; ahn8_heap.c:446      LDXI16 RP0,[RP3+6]
.org 0x26FB
    JMP 0x2702 ; ahn8_heap.c:447      JMP L_36
.org 0x26FE
    LDI16 RP0,0x0000 ; ahn8_heap.c:449      LDI16 RP0,0
.org 0x2702
    LDI16 RP1,0x000C ; ahn8_heap.c:451      LDI16 RP1,12
.org 0x2706
    ADD16 RP3,RP1 ; ahn8_heap.c:452      ADD16 RP3,RP1
.org 0x2708
    RET ; ahn8_heap.c:453      RET
.org 0x2709
    LDI16 RP1,0x000C ; ahn8_heap.c:457      LDI16 RP1,12
.org 0x270D
    SUB16 RP3,RP1 ; ahn8_heap.c:458      SUB16 RP3,RP1
.org 0x270F
    LDI16 RP1,0xA000 ; ahn8_heap.c:459      LDI16 RP1,0xA000
.org 0x2713
    CMP16 RP3,RP1 ; ahn8_heap.c:460      CMP16 RP3,RP1
.org 0x2715
    BHS +3 ; ahn8_heap.c:461      BHS +3
.org 0x2717
    JMP 0x2A1C ; ahn8_heap.c:462      JMP __frame_fault
.org 0x271A
    LDS16 RP0,[SP+2] ; ahn8_heap.c:463      LDS16 RP0,[SP+2]
.org 0x271D
    STXI16 [RP3+0],RP0 ; ahn8_heap.c:464      STXI16 [RP3+0],RP0
.org 0x2720
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:467      LDXI16 RP0,[RP3+0]
.org 0x2723
    OR R0,R1 ; ahn8_heap.c:468      OR R0,R1
.org 0x2725
    LDI16 RP0,0x0000 ; ahn8_heap.c:469      LDI16 RP0,0
.org 0x2729
    BNE +2 ; ahn8_heap.c:470      BNE +2
.org 0x272B
    INC16 RP0 ; ahn8_heap.c:471      INC16 RP0
.org 0x272D
    OR R0,R1 ; ahn8_heap.c:472      OR R0,R1
.org 0x272F
    BEQ +3 ; ahn8_heap.c:473      BEQ +3
.org 0x2731
    JMP 0x2752 ; ahn8_heap.c:474      JMP L_59
.org 0x2734
    LD R0,[0x8816] ; ahn8_heap.c:475      LD R0,[g_ready_2048]
.org 0x2738
    LDI R1,0x00 ; ahn8_heap.c:476      LDI R1,0
.org 0x273B
    OR R0,R1 ; ahn8_heap.c:477      OR R0,R1
.org 0x273D
    LDI16 RP0,0x0000 ; ahn8_heap.c:478      LDI16 RP0,0
.org 0x2741
    BNE +2 ; ahn8_heap.c:479      BNE +2
.org 0x2743
    INC16 RP0 ; ahn8_heap.c:480      INC16 RP0
.org 0x2745
    OR R0,R1 ; ahn8_heap.c:481      OR R0,R1
.org 0x2747
    LDI16 RP0,0x0000 ; ahn8_heap.c:482      LDI16 RP0,0
.org 0x274B
    BEQ +2 ; ahn8_heap.c:483      BEQ +2
.org 0x274D
    INC16 RP0 ; ahn8_heap.c:484      INC16 RP0
.org 0x274F
    JMP 0x2756 ; ahn8_heap.c:485      JMP L_60
.org 0x2752
    LDI16 RP0,0x0001 ; ahn8_heap.c:487      LDI16 RP0,1
.org 0x2756
    OR R0,R1 ; ahn8_heap.c:489      OR R0,R1
.org 0x2758
    BNE +3 ; ahn8_heap.c:490      BNE +3
.org 0x275A
    JMP 0x2764 ; ahn8_heap.c:491      JMP L_57
.org 0x275D
    LDI16 RP0,0x0000 ; ahn8_heap.c:492      LDI16 RP0,0
.org 0x2761
    JMP 0x287E ; ahn8_heap.c:493      JMP L_54
.org 0x2764
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:496      LDXI16 RP0,[RP3+0]
.org 0x2767
    PUSH16 RP0 ; ahn8_heap.c:497      PUSH16 RP0
.org 0x2769
    CALL 0x2970 ; ahn8_heap.c:498      CALL fn_find_27
.org 0x276C
    ADJSP +2 ; ahn8_heap.c:499      ADJSP +2
.org 0x276E
    STXI16 [RP3+2],RP0 ; ahn8_heap.c:500      STXI16 [RP3+2],RP0
.org 0x2771
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:503      LDXI16 RP0,[RP3+2]
.org 0x2774
    OR R0,R1 ; ahn8_heap.c:504      OR R0,R1
.org 0x2776
    LDI16 RP0,0x0000 ; ahn8_heap.c:505      LDI16 RP0,0
.org 0x277A
    BNE +2 ; ahn8_heap.c:506      BNE +2
.org 0x277C
    INC16 RP0 ; ahn8_heap.c:507      INC16 RP0
.org 0x277E
    OR R0,R1 ; ahn8_heap.c:508      OR R0,R1
.org 0x2780
    BNE +3 ; ahn8_heap.c:509      BNE +3
.org 0x2782
    JMP 0x278C ; ahn8_heap.c:510      JMP L_62
.org 0x2785
    LDI16 RP0,0x0000 ; ahn8_heap.c:511      LDI16 RP0,0
.org 0x2789
    JMP 0x287E ; ahn8_heap.c:512      JMP L_54
.org 0x278C
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:515      LDXI16 RP0,[RP3+2]
.org 0x278F
    LDI16 RP1,0x0002 ; ahn8_heap.c:516      LDI16 RP1,2
.org 0x2793
    ADD16 RP0,RP1 ; ahn8_heap.c:517      ADD16 RP0,RP1
.org 0x2795
    PUSH16 RP0 ; ahn8_heap.c:518      PUSH16 RP0
.org 0x2797
    LDI16 RP0,0x0000 ; ahn8_heap.c:519      LDI16 RP0,0x0000
.org 0x279B
    POP16 RP1 ; ahn8_heap.c:520      POP16 RP1
.org 0x279D
    STX16 [RP1],RP0 ; ahn8_heap.c:521      STX16 [RP1],RP0
.org 0x279F
    CALL 0x2885 ; ahn8_heap.c:523      CALL fn_base_23
.org 0x27A2
    STXI16 [RP3+2],RP0 ; ahn8_heap.c:524      STXI16 [RP3+2],RP0
.org 0x27A5
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:527      LDXI16 RP0,[RP3+2]
.org 0x27A8
    PUSH16 RP0 ; ahn8_heap.c:528      PUSH16 RP0
.org 0x27AA
    CALL 0x28A8 ; ahn8_heap.c:529      CALL fn_end_24
.org 0x27AD
    MOV16 RP1,RP0 ; ahn8_heap.c:530      MOV16 RP1,RP0
.org 0x27AF
    POP16 RP0 ; ahn8_heap.c:531      POP16 RP0
.org 0x27B1
    CMP16 RP0,RP1 ; ahn8_heap.c:532      CMP16 RP0,RP1
.org 0x27B3
    LDI16 RP0,0x0001 ; ahn8_heap.c:533      LDI16 RP0,1
.org 0x27B7
    BLO +4 ; ahn8_heap.c:534      BLO +4
.org 0x27B9
    LDI16 RP0,0x0000 ; ahn8_heap.c:535      LDI16 RP0,0
.org 0x27BD
    OR R0,R1 ; ahn8_heap.c:536      OR R0,R1
.org 0x27BF
    BNE +3 ; ahn8_heap.c:537      BNE +3
.org 0x27C1
    JMP 0x287A ; ahn8_heap.c:538      JMP L_67
.org 0x27C4
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:540      LDXI16 RP0,[RP3+2]
.org 0x27C7
    PUSH16 RP0 ; ahn8_heap.c:541      PUSH16 RP0
.org 0x27C9
    CALL 0x28D0 ; ahn8_heap.c:542      CALL fn_next_25
.org 0x27CC
    ADJSP +2 ; ahn8_heap.c:543      ADJSP +2
.org 0x27CE
    STXI16 [RP3+4],RP0 ; ahn8_heap.c:544      STXI16 [RP3+4],RP0
.org 0x27D1
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:547      LDXI16 RP0,[RP3+2]
.org 0x27D4
    LDI16 RP1,0x0002 ; ahn8_heap.c:548      LDI16 RP1,2
.org 0x27D8
    ADD16 RP0,RP1 ; ahn8_heap.c:549      ADD16 RP0,RP1
.org 0x27DA
    LDX16 RP0,[RP0] ; ahn8_heap.c:550      LDX16 RP0,[RP0]
.org 0x27DC
    OR R0,R1 ; ahn8_heap.c:551      OR R0,R1
.org 0x27DE
    LDI16 RP0,0x0000 ; ahn8_heap.c:552      LDI16 RP0,0
.org 0x27E2
    BNE +2 ; ahn8_heap.c:553      BNE +2
.org 0x27E4
    INC16 RP0 ; ahn8_heap.c:554      INC16 RP0
.org 0x27E6
    OR R0,R1 ; ahn8_heap.c:555      OR R0,R1
.org 0x27E8
    BNE +3 ; ahn8_heap.c:556      BNE +3
.org 0x27EA
    JMP 0x2812 ; ahn8_heap.c:557      JMP L_74
.org 0x27ED
    LDXI16 RP0,[RP3+4] ; ahn8_heap.c:558      LDXI16 RP0,[RP3+4]
.org 0x27F0
    PUSH16 RP0 ; ahn8_heap.c:559      PUSH16 RP0
.org 0x27F2
    CALL 0x28A8 ; ahn8_heap.c:560      CALL fn_end_24
.org 0x27F5
    MOV16 RP1,RP0 ; ahn8_heap.c:561      MOV16 RP1,RP0
.org 0x27F7
    POP16 RP0 ; ahn8_heap.c:562      POP16 RP0
.org 0x27F9
    CMP16 RP0,RP1 ; ahn8_heap.c:563      CMP16 RP0,RP1
.org 0x27FB
    LDI16 RP0,0x0001 ; ahn8_heap.c:564      LDI16 RP0,1
.org 0x27FF
    BLO +4 ; ahn8_heap.c:565      BLO +4
.org 0x2801
    LDI16 RP0,0x0000 ; ahn8_heap.c:566      LDI16 RP0,0
.org 0x2805
    OR R0,R1 ; ahn8_heap.c:567      OR R0,R1
.org 0x2807
    LDI16 RP0,0x0000 ; ahn8_heap.c:568      LDI16 RP0,0
.org 0x280B
    BEQ +2 ; ahn8_heap.c:569      BEQ +2
.org 0x280D
    INC16 RP0 ; ahn8_heap.c:570      INC16 RP0
.org 0x280F
    JMP 0x2816 ; ahn8_heap.c:571      JMP L_75
.org 0x2812
    LDI16 RP0,0x0000 ; ahn8_heap.c:573      LDI16 RP0,0
.org 0x2816
    OR R0,R1 ; ahn8_heap.c:575      OR R0,R1
.org 0x2818
    BNE +3 ; ahn8_heap.c:576      BNE +3
.org 0x281A
    JMP 0x283F ; ahn8_heap.c:577      JMP L_72
.org 0x281D
    LDXI16 RP0,[RP3+4] ; ahn8_heap.c:578      LDXI16 RP0,[RP3+4]
.org 0x2820
    LDI16 RP1,0x0002 ; ahn8_heap.c:579      LDI16 RP1,2
.org 0x2824
    ADD16 RP0,RP1 ; ahn8_heap.c:580      ADD16 RP0,RP1
.org 0x2826
    LDX16 RP0,[RP0] ; ahn8_heap.c:581      LDX16 RP0,[RP0]
.org 0x2828
    OR R0,R1 ; ahn8_heap.c:582      OR R0,R1
.org 0x282A
    LDI16 RP0,0x0000 ; ahn8_heap.c:583      LDI16 RP0,0
.org 0x282E
    BNE +2 ; ahn8_heap.c:584      BNE +2
.org 0x2830
    INC16 RP0 ; ahn8_heap.c:585      INC16 RP0
.org 0x2832
    OR R0,R1 ; ahn8_heap.c:586      OR R0,R1
.org 0x2834
    LDI16 RP0,0x0000 ; ahn8_heap.c:587      LDI16 RP0,0
.org 0x2838
    BEQ +2 ; ahn8_heap.c:588      BEQ +2
.org 0x283A
    INC16 RP0 ; ahn8_heap.c:589      INC16 RP0
.org 0x283C
    JMP 0x2843 ; ahn8_heap.c:590      JMP L_73
.org 0x283F
    LDI16 RP0,0x0000 ; ahn8_heap.c:592      LDI16 RP0,0
.org 0x2843
    OR R0,R1 ; ahn8_heap.c:594      OR R0,R1
.org 0x2845
    BNE +3 ; ahn8_heap.c:595      BNE +3
.org 0x2847
    JMP 0x2871 ; ahn8_heap.c:596      JMP L_70
.org 0x284A
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:598      LDXI16 RP0,[RP3+2]
.org 0x284D
    PUSH16 RP0 ; ahn8_heap.c:599      PUSH16 RP0
.org 0x284F
    LDX16 RP0,[RP0] ; ahn8_heap.c:600      LDX16 RP0,[RP0]
.org 0x2851
    PUSH16 RP0 ; ahn8_heap.c:601      PUSH16 RP0
.org 0x2853
    LDI16 RP0,0x0004 ; ahn8_heap.c:602      LDI16 RP0,0x0004
.org 0x2857
    PUSH16 RP0 ; ahn8_heap.c:603      PUSH16 RP0
.org 0x2859
    LDXI16 RP0,[RP3+4] ; ahn8_heap.c:604      LDXI16 RP0,[RP3+4]
.org 0x285C
    LDX16 RP0,[RP0] ; ahn8_heap.c:605      LDX16 RP0,[RP0]
.org 0x285E
    MOV16 RP1,RP0 ; ahn8_heap.c:606      MOV16 RP1,RP0
.org 0x2860
    POP16 RP0 ; ahn8_heap.c:607      POP16 RP0
.org 0x2862
    ADD16 RP0,RP1 ; ahn8_heap.c:608      ADD16 RP0,RP1
.org 0x2864
    MOV16 RP1,RP0 ; ahn8_heap.c:609      MOV16 RP1,RP0
.org 0x2866
    POP16 RP0 ; ahn8_heap.c:610      POP16 RP0
.org 0x2868
    ADD16 RP0,RP1 ; ahn8_heap.c:611      ADD16 RP0,RP1
.org 0x286A
    POP16 RP1 ; ahn8_heap.c:612      POP16 RP1
.org 0x286C
    STX16 [RP1],RP0 ; ahn8_heap.c:613      STX16 [RP1],RP0
.org 0x286E
    JMP 0x2877 ; ahn8_heap.c:614      JMP L_71
.org 0x2871
    LDXI16 RP0,[RP3+4] ; ahn8_heap.c:617      LDXI16 RP0,[RP3+4]
.org 0x2874
    STXI16 [RP3+2],RP0 ; ahn8_heap.c:618      STXI16 [RP3+2],RP0
.org 0x2877
    JMP 0x27A5 ; ahn8_heap.c:623      JMP L_65
.org 0x287A
    LDI16 RP0,0x0000 ; ahn8_heap.c:627      LDI16 RP0,0
.org 0x287E
    LDI16 RP1,0x000C ; ahn8_heap.c:629      LDI16 RP1,12
.org 0x2882
    ADD16 RP3,RP1 ; ahn8_heap.c:630      ADD16 RP3,RP1
.org 0x2884
    RET ; ahn8_heap.c:631      RET
.org 0x2885
    LDI16 RP1,0x0008 ; ahn8_heap.c:635      LDI16 RP1,8
.org 0x2889
    SUB16 RP3,RP1 ; ahn8_heap.c:636      SUB16 RP3,RP1
.org 0x288B
    LDI16 RP1,0xA000 ; ahn8_heap.c:637      LDI16 RP1,0xA000
.org 0x288F
    CMP16 RP3,RP1 ; ahn8_heap.c:638      CMP16 RP3,RP1
.org 0x2891
    BHS +3 ; ahn8_heap.c:639      BHS +3
.org 0x2893
    JMP 0x2A1C ; ahn8_heap.c:640      JMP __frame_fault
.org 0x2896
    LDI16 RP0,0x8016 ; ahn8_heap.c:642      LDI16 RP0,g_arena_0
.org 0x289A
    JMP 0x28A1 ; ahn8_heap.c:643      JMP L_76
.org 0x289D
    LDI16 RP0,0x0000 ; ahn8_heap.c:645      LDI16 RP0,0
.org 0x28A1
    LDI16 RP1,0x0008 ; ahn8_heap.c:647      LDI16 RP1,8
.org 0x28A5
    ADD16 RP3,RP1 ; ahn8_heap.c:648      ADD16 RP3,RP1
.org 0x28A7
    RET ; ahn8_heap.c:649      RET
.org 0x28A8
    LDI16 RP1,0x0008 ; ahn8_heap.c:653      LDI16 RP1,8
.org 0x28AC
    SUB16 RP3,RP1 ; ahn8_heap.c:654      SUB16 RP3,RP1
.org 0x28AE
    LDI16 RP1,0xA000 ; ahn8_heap.c:655      LDI16 RP1,0xA000
.org 0x28B2
    CMP16 RP3,RP1 ; ahn8_heap.c:656      CMP16 RP3,RP1
.org 0x28B4
    BHS +3 ; ahn8_heap.c:657      BHS +3
.org 0x28B6
    JMP 0x2A1C ; ahn8_heap.c:658      JMP __frame_fault
.org 0x28B9
    CALL 0x2885 ; ahn8_heap.c:660      CALL fn_base_23
.org 0x28BC
    LDI16 RP1,0x0800 ; ahn8_heap.c:661      LDI16 RP1,0x0800
.org 0x28C0
    ADD16 RP0,RP1 ; ahn8_heap.c:662      ADD16 RP0,RP1
.org 0x28C2
    JMP 0x28C9 ; ahn8_heap.c:663      JMP L_79
.org 0x28C5
    LDI16 RP0,0x0000 ; ahn8_heap.c:665      LDI16 RP0,0
.org 0x28C9
    LDI16 RP1,0x0008 ; ahn8_heap.c:667      LDI16 RP1,8
.org 0x28CD
    ADD16 RP3,RP1 ; ahn8_heap.c:668      ADD16 RP3,RP1
.org 0x28CF
    RET ; ahn8_heap.c:669      RET
.org 0x28D0
    LDI16 RP1,0x0008 ; ahn8_heap.c:673      LDI16 RP1,8
.org 0x28D4
    SUB16 RP3,RP1 ; ahn8_heap.c:674      SUB16 RP3,RP1
.org 0x28D6
    LDI16 RP1,0xA000 ; ahn8_heap.c:675      LDI16 RP1,0xA000
.org 0x28DA
    CMP16 RP3,RP1 ; ahn8_heap.c:676      CMP16 RP3,RP1
.org 0x28DC
    BHS +3 ; ahn8_heap.c:677      BHS +3
.org 0x28DE
    JMP 0x2A1C ; ahn8_heap.c:678      JMP __frame_fault
.org 0x28E1
    LDS16 RP0,[SP+2] ; ahn8_heap.c:679      LDS16 RP0,[SP+2]
.org 0x28E4
    STXI16 [RP3+0],RP0 ; ahn8_heap.c:680      STXI16 [RP3+0],RP0
.org 0x28E7
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:682      LDXI16 RP0,[RP3+0]
.org 0x28EA
    LDI16 RP1,0x0004 ; ahn8_heap.c:683      LDI16 RP1,0x0004
.org 0x28EE
    ADD16 RP0,RP1 ; ahn8_heap.c:684      ADD16 RP0,RP1
.org 0x28F0
    PUSH16 RP0 ; ahn8_heap.c:685      PUSH16 RP0
.org 0x28F2
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:686      LDXI16 RP0,[RP3+0]
.org 0x28F5
    LDX16 RP0,[RP0] ; ahn8_heap.c:687      LDX16 RP0,[RP0]
.org 0x28F7
    MOV16 RP1,RP0 ; ahn8_heap.c:688      MOV16 RP1,RP0
.org 0x28F9
    POP16 RP0 ; ahn8_heap.c:689      POP16 RP0
.org 0x28FB
    ADD16 RP0,RP1 ; ahn8_heap.c:690      ADD16 RP0,RP1
.org 0x28FD
    JMP 0x2904 ; ahn8_heap.c:691      JMP L_82
.org 0x2900
    LDI16 RP0,0x0000 ; ahn8_heap.c:693      LDI16 RP0,0
.org 0x2904
    LDI16 RP1,0x0008 ; ahn8_heap.c:695      LDI16 RP1,8
.org 0x2908
    ADD16 RP3,RP1 ; ahn8_heap.c:696      ADD16 RP3,RP1
.org 0x290A
    RET ; ahn8_heap.c:697      RET
.org 0x290B
    LDI16 RP1,0x0008 ; ahn8_heap.c:701      LDI16 RP1,8
.org 0x290F
    SUB16 RP3,RP1 ; ahn8_heap.c:702      SUB16 RP3,RP1
.org 0x2911
    LDI16 RP1,0xA000 ; ahn8_heap.c:703      LDI16 RP1,0xA000
.org 0x2915
    CMP16 RP3,RP1 ; ahn8_heap.c:704      CMP16 RP3,RP1
.org 0x2917
    BHS +3 ; ahn8_heap.c:705      BHS +3
.org 0x2919
    JMP 0x2A1C ; ahn8_heap.c:706      JMP __frame_fault
.org 0x291C
    LD R0,[0x8816] ; ahn8_heap.c:709      LD R0,[g_ready_2048]
.org 0x2920
    LDI R1,0x00 ; ahn8_heap.c:710      LDI R1,0
.org 0x2923
    OR R0,R1 ; ahn8_heap.c:711      OR R0,R1
.org 0x2925
    LDI16 RP0,0x0000 ; ahn8_heap.c:712      LDI16 RP0,0
.org 0x2929
    BNE +2 ; ahn8_heap.c:713      BNE +2
.org 0x292B
    INC16 RP0 ; ahn8_heap.c:714      INC16 RP0
.org 0x292D
    OR R0,R1 ; ahn8_heap.c:715      OR R0,R1
.org 0x292F
    BNE +3 ; ahn8_heap.c:716      BNE +3
.org 0x2931
    JMP 0x2965 ; ahn8_heap.c:717      JMP L_88
.org 0x2934
    CALL 0x2885 ; ahn8_heap.c:719      CALL fn_base_23
.org 0x2937
    STXI16 [RP3+0],RP0 ; ahn8_heap.c:720      STXI16 [RP3+0],RP0
.org 0x293A
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:723      LDXI16 RP0,[RP3+0]
.org 0x293D
    PUSH16 RP0 ; ahn8_heap.c:724      PUSH16 RP0
.org 0x293F
    LDI16 RP0,0x07FC ; ahn8_heap.c:725      LDI16 RP0,0x07FC
.org 0x2943
    POP16 RP1 ; ahn8_heap.c:726      POP16 RP1
.org 0x2945
    STX16 [RP1],RP0 ; ahn8_heap.c:727      STX16 [RP1],RP0
.org 0x2947
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:728      LDXI16 RP0,[RP3+0]
.org 0x294A
    LDI16 RP1,0x0002 ; ahn8_heap.c:729      LDI16 RP1,2
.org 0x294E
    ADD16 RP0,RP1 ; ahn8_heap.c:730      ADD16 RP0,RP1
.org 0x2950
    PUSH16 RP0 ; ahn8_heap.c:731      PUSH16 RP0
.org 0x2952
    LDI16 RP0,0x0000 ; ahn8_heap.c:732      LDI16 RP0,0x0000
.org 0x2956
    POP16 RP1 ; ahn8_heap.c:733      POP16 RP1
.org 0x2958
    STX16 [RP1],RP0 ; ahn8_heap.c:734      STX16 [RP1],RP0
.org 0x295A
    LDI16 RP0,0x0001 ; ahn8_heap.c:735      LDI16 RP0,0x0001
.org 0x295E
    LDI R1,0x00 ; ahn8_heap.c:736      LDI R1,0
.org 0x2961
    ST [0x8816],R0 ; ahn8_heap.c:737      ST [g_ready_2048+0],R0
.org 0x2965
    LDI16 RP0,0x0000 ; ahn8_heap.c:741      LDI16 RP0,0
.org 0x2969
    LDI16 RP1,0x0008 ; ahn8_heap.c:743      LDI16 RP1,8
.org 0x296D
    ADD16 RP3,RP1 ; ahn8_heap.c:744      ADD16 RP3,RP1
.org 0x296F
    RET ; ahn8_heap.c:745      RET
.org 0x2970
    LDI16 RP1,0x0008 ; ahn8_heap.c:749      LDI16 RP1,8
.org 0x2974
    SUB16 RP3,RP1 ; ahn8_heap.c:750      SUB16 RP3,RP1
.org 0x2976
    LDI16 RP1,0xA000 ; ahn8_heap.c:751      LDI16 RP1,0xA000
.org 0x297A
    CMP16 RP3,RP1 ; ahn8_heap.c:752      CMP16 RP3,RP1
.org 0x297C
    BHS +3 ; ahn8_heap.c:753      BHS +3
.org 0x297E
    JMP 0x2A1C ; ahn8_heap.c:754      JMP __frame_fault
.org 0x2981
    LDS16 RP0,[SP+2] ; ahn8_heap.c:755      LDS16 RP0,[SP+2]
.org 0x2984
    STXI16 [RP3+0],RP0 ; ahn8_heap.c:756      STXI16 [RP3+0],RP0
.org 0x2987
    CALL 0x2885 ; ahn8_heap.c:759      CALL fn_base_23
.org 0x298A
    STXI16 [RP3+2],RP0 ; ahn8_heap.c:760      STXI16 [RP3+2],RP0
.org 0x298D
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:764      LDXI16 RP0,[RP3+2]
.org 0x2990
    PUSH16 RP0 ; ahn8_heap.c:765      PUSH16 RP0
.org 0x2992
    CALL 0x28A8 ; ahn8_heap.c:766      CALL fn_end_24
.org 0x2995
    MOV16 RP1,RP0 ; ahn8_heap.c:767      MOV16 RP1,RP0
.org 0x2997
    POP16 RP0 ; ahn8_heap.c:768      POP16 RP0
.org 0x2999
    CMP16 RP0,RP1 ; ahn8_heap.c:769      CMP16 RP0,RP1
.org 0x299B
    LDI16 RP0,0x0001 ; ahn8_heap.c:770      LDI16 RP0,1
.org 0x299F
    BLO +4 ; ahn8_heap.c:771      BLO +4
.org 0x29A1
    LDI16 RP0,0x0000 ; ahn8_heap.c:772      LDI16 RP0,0
.org 0x29A5
    OR R0,R1 ; ahn8_heap.c:773      OR R0,R1
.org 0x29A7
    BNE +3 ; ahn8_heap.c:774      BNE +3
.org 0x29A9
    JMP 0x2A0A ; ahn8_heap.c:775      JMP L_99
.org 0x29AC
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:777      LDXI16 RP0,[RP3+2]
.org 0x29AF
    LDI16 RP1,0x0002 ; ahn8_heap.c:778      LDI16 RP1,2
.org 0x29B3
    ADD16 RP0,RP1 ; ahn8_heap.c:779      ADD16 RP0,RP1
.org 0x29B5
    LDX16 RP0,[RP0] ; ahn8_heap.c:780      LDX16 RP0,[RP0]
.org 0x29B7
    OR R0,R1 ; ahn8_heap.c:781      OR R0,R1
.org 0x29B9
    BNE +3 ; ahn8_heap.c:782      BNE +3
.org 0x29BB
    JMP 0x29E9 ; ahn8_heap.c:783      JMP L_103
.org 0x29BE
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:784      LDXI16 RP0,[RP3+2]
.org 0x29C1
    LDI16 RP1,0x0004 ; ahn8_heap.c:785      LDI16 RP1,0x0004
.org 0x29C5
    ADD16 RP0,RP1 ; ahn8_heap.c:786      ADD16 RP0,RP1
.org 0x29C7
    PUSH16 RP0 ; ahn8_heap.c:787      PUSH16 RP0
.org 0x29C9
    LDXI16 RP0,[RP3+0] ; ahn8_heap.c:788      LDXI16 RP0,[RP3+0]
.org 0x29CC
    MOV16 RP1,RP0 ; ahn8_heap.c:789      MOV16 RP1,RP0
.org 0x29CE
    POP16 RP0 ; ahn8_heap.c:790      POP16 RP0
.org 0x29D0
    CMP16 RP0,RP1 ; ahn8_heap.c:791      CMP16 RP0,RP1
.org 0x29D2
    LDI16 RP0,0x0001 ; ahn8_heap.c:792      LDI16 RP0,1
.org 0x29D6
    BEQ +4 ; ahn8_heap.c:793      BEQ +4
.org 0x29D8
    LDI16 RP0,0x0000 ; ahn8_heap.c:794      LDI16 RP0,0
.org 0x29DC
    OR R0,R1 ; ahn8_heap.c:795      OR R0,R1
.org 0x29DE
    LDI16 RP0,0x0000 ; ahn8_heap.c:796      LDI16 RP0,0
.org 0x29E2
    BEQ +2 ; ahn8_heap.c:797      BEQ +2
.org 0x29E4
    INC16 RP0 ; ahn8_heap.c:798      INC16 RP0
.org 0x29E6
    JMP 0x29ED ; ahn8_heap.c:799      JMP L_104
.org 0x29E9
    LDI16 RP0,0x0000 ; ahn8_heap.c:801      LDI16 RP0,0
.org 0x29ED
    OR R0,R1 ; ahn8_heap.c:803      OR R0,R1
.org 0x29EF
    BNE +3 ; ahn8_heap.c:804      BNE +3
.org 0x29F1
    JMP 0x29FA ; ahn8_heap.c:805      JMP L_101
.org 0x29F4
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:806      LDXI16 RP0,[RP3+2]
.org 0x29F7
    JMP 0x2A15 ; ahn8_heap.c:807      JMP L_92
.org 0x29FA
    LDXI16 RP0,[RP3+2] ; ahn8_heap.c:810      LDXI16 RP0,[RP3+2]
.org 0x29FD
    PUSH16 RP0 ; ahn8_heap.c:811      PUSH16 RP0
.org 0x29FF
    CALL 0x28D0 ; ahn8_heap.c:812      CALL fn_next_25
.org 0x2A02
    ADJSP +2 ; ahn8_heap.c:813      ADJSP +2
.org 0x2A04
    STXI16 [RP3+2],RP0 ; ahn8_heap.c:814      STXI16 [RP3+2],RP0
.org 0x2A07
    JMP 0x298D ; ahn8_heap.c:818      JMP L_97
.org 0x2A0A
    LDI16 RP0,0x0000 ; ahn8_heap.c:822      LDI16 RP0,0x0000
.org 0x2A0E
    JMP 0x2A15 ; ahn8_heap.c:823      JMP L_92
.org 0x2A11
    LDI16 RP0,0x0000 ; ahn8_heap.c:825      LDI16 RP0,0
.org 0x2A15
    LDI16 RP1,0x0008 ; ahn8_heap.c:827      LDI16 RP1,8
.org 0x2A19
    ADD16 RP3,RP1 ; ahn8_heap.c:828      ADD16 RP3,RP1
.org 0x2A1B
    RET ; ahn8_heap.c:829      RET
.org 0x2A1C
    HALT ; ahn8_heap.c:831      HALT
.org 0x2A1D
    JR -3 ; ahn8_heap.c:832      JR __frame_fault
.org 0x2A1F
    LDI16 RP2,0x0000 ; ahn8_heap.c:835      LDI16 RP2,0
.org 0x2A23
    SHR R3 ; ahn8_heap.c:837      SHR R3
.org 0x2A25
    RCR R2 ; ahn8_heap.c:838      RCR R2
.org 0x2A27
    BCC +2 ; ahn8_heap.c:839      BCC __mul_next
.org 0x2A29
    ADD16 RP2,RP0 ; ahn8_heap.c:840      ADD16 RP2,RP0
.org 0x2A2B
    ADD16 RP0,RP0 ; ahn8_heap.c:842      ADD16 RP0,RP0
.org 0x2A2D
    TEST R3,R3 ; ahn8_heap.c:843      TEST R3,R3
.org 0x2A2F
    BNE -14 ; ahn8_heap.c:844      BNE __mul_loop
.org 0x2A31
    TEST R2,R2 ; ahn8_heap.c:845      TEST R2,R2
.org 0x2A33
    BNE -18 ; ahn8_heap.c:846      BNE __mul_loop
.org 0x2A35
    MOV16 RP0,RP2 ; ahn8_heap.c:847      MOV16 RP0,RP2
.org 0x2A37
    RET ; ahn8_heap.c:848      RET
.org 0x2A38
    PUSH16 RP3 ; ahn8_heap.c:853      PUSH16 RP3
.org 0x2A3A
    LDI R7,0x00 ; ahn8_heap.c:854      LDI R7,0
.org 0x2A3D
    TEST R1,R1 ; ahn8_heap.c:855      TEST R1,R1
.org 0x2A3F
    BPL +9 ; ahn8_heap.c:856      BPL __div_rhs
.org 0x2A41
    NOT R0 ; ahn8_heap.c:857      NOT R0
.org 0x2A43
    NOT R1 ; ahn8_heap.c:858      NOT R1
.org 0x2A45
    INC16 RP0 ; ahn8_heap.c:859      INC16 RP0
.org 0x2A47
    LDI R7,0x03 ; ahn8_heap.c:860      LDI R7,3
.org 0x2A4A
    TEST R3,R3 ; ahn8_heap.c:862      TEST R3,R3
.org 0x2A4C
    BPL +16 ; ahn8_heap.c:863      BPL __div_run
.org 0x2A4E
    NOT R2 ; ahn8_heap.c:864      NOT R2
.org 0x2A50
    NOT R3 ; ahn8_heap.c:865      NOT R3
.org 0x2A52
    INC16 RP1 ; ahn8_heap.c:866      INC16 RP1
.org 0x2A54
    XORI R7,0x01 ; ahn8_heap.c:867      XORI R7,1
.org 0x2A57
    JR +5 ; ahn8_heap.c:868      JR __div_run
.org 0x2A59
    PUSH16 RP3 ; ahn8_heap.c:870      PUSH16 RP3
.org 0x2A5B
    LDI R7,0x00 ; ahn8_heap.c:871      LDI R7,0
.org 0x2A5E
    MOV R6,R2 ; ahn8_heap.c:873      MOV R6,R2
.org 0x2A60
    OR R6,R3 ; ahn8_heap.c:874      OR R6,R3
.org 0x2A62
    BEQ +46 ; ahn8_heap.c:875      BEQ __div_zero
.org 0x2A64
    LDI R6,0x10 ; ahn8_heap.c:876      LDI R6,16
.org 0x2A67
    LDI16 RP2,0x0000 ; ahn8_heap.c:877      LDI16 RP2,0
.org 0x2A6B
    ADD16 RP0,RP0 ; ahn8_heap.c:879      ADD16 RP0,RP0
.org 0x2A6D
    ADC16 RP2,RP2 ; ahn8_heap.c:880      ADC16 RP2,RP2
.org 0x2A6F
    CMP16 RP2,RP1 ; ahn8_heap.c:881      CMP16 RP2,RP1
.org 0x2A71
    BLO +4 ; ahn8_heap.c:882      BLO __div_next
.org 0x2A73
    SUB16 RP2,RP1 ; ahn8_heap.c:883      SUB16 RP2,RP1
.org 0x2A75
    INC16 RP0 ; ahn8_heap.c:884      INC16 RP0
.org 0x2A77
    DEC R6 ; ahn8_heap.c:886      DEC R6
.org 0x2A79
    BNE -16 ; ahn8_heap.c:887      BNE __div_loop
.org 0x2A7B
    SHR R7 ; ahn8_heap.c:888      SHR R7
.org 0x2A7D
    BCC +6 ; ahn8_heap.c:889      BCC __div_sign_r
.org 0x2A7F
    NOT R0 ; ahn8_heap.c:890      NOT R0
.org 0x2A81
    NOT R1 ; ahn8_heap.c:891      NOT R1
.org 0x2A83
    INC16 RP0 ; ahn8_heap.c:892      INC16 RP0
.org 0x2A85
    SHR R7 ; ahn8_heap.c:894      SHR R7
.org 0x2A87
    BCC +6 ; ahn8_heap.c:895      BCC __div_done
.org 0x2A89
    NOT R4 ; ahn8_heap.c:896      NOT R4
.org 0x2A8B
    NOT R5 ; ahn8_heap.c:897      NOT R5
.org 0x2A8D
    INC16 RP2 ; ahn8_heap.c:898      INC16 RP2
.org 0x2A8F
    POP16 RP3 ; ahn8_heap.c:900      POP16 RP3
.org 0x2A91
    RET ; ahn8_heap.c:901      RET
.org 0x2A92
    HALT ; ahn8_heap.c:903      HALT
.org 0x2A93
    JR -3 ; ahn8_heap.c:904      JR __div_zero
