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
    LDI16 RP2,0x0579 ; LDI16 RP2,1401
.org 0x1055
    STX [RP0],R2 ; STX [RP0],R2
.org 0x1057
    INC16 RP0 ; INC16 RP0
.org 0x1059
    DEC16 RP2 ; DEC16 RP2
.org 0x105B
    BNE -8 ; BNE __clear
.org 0x105D
    CALL 0x1066 ; CALL 4198
.org 0x1060
    CALL 0x33E8 ; CALL 13288
.org 0x1063
    JMP 0x0208 ; JMP 0x0208
.org 0x1066
    LDI16 RP0,0x8010 ; blocktris.c:171      LDI16 RP0,c_73686170655F78
.org 0x106A
    LDI16 RP1,0x3BEB ; blocktris.c:172      LDI16 RP1,init_0
.org 0x106E
    LDI16 RP2,0x0070 ; blocktris.c:173      LDI16 RP2,112
.org 0x1072
    PUSH16 RP3 ; blocktris.c:174      PUSH16 RP3
.org 0x1074
    LDX R6,[RP1] ; blocktris.c:176      LDX R6,[RP1]
.org 0x1076
    STX [RP0],R6 ; blocktris.c:177      STX [RP0],R6
.org 0x1078
    INC16 RP0 ; blocktris.c:178      INC16 RP0
.org 0x107A
    INC16 RP1 ; blocktris.c:179      INC16 RP1
.org 0x107C
    DEC16 RP2 ; blocktris.c:180      DEC16 RP2
.org 0x107E
    BNE -12 ; blocktris.c:181      BNE L_1
.org 0x1080
    POP16 RP3 ; blocktris.c:182      POP16 RP3
.org 0x1082
    LDI16 RP0,0x8080 ; blocktris.c:184      LDI16 RP0,c_73686170655F79
.org 0x1086
    LDI16 RP1,0x3C5B ; blocktris.c:185      LDI16 RP1,init_1
.org 0x108A
    LDI16 RP2,0x0070 ; blocktris.c:186      LDI16 RP2,112
.org 0x108E
    PUSH16 RP3 ; blocktris.c:187      PUSH16 RP3
.org 0x1090
    LDX R6,[RP1] ; blocktris.c:189      LDX R6,[RP1]
.org 0x1092
    STX [RP0],R6 ; blocktris.c:190      STX [RP0],R6
.org 0x1094
    INC16 RP0 ; blocktris.c:191      INC16 RP0
.org 0x1096
    INC16 RP1 ; blocktris.c:192      INC16 RP1
.org 0x1098
    DEC16 RP2 ; blocktris.c:193      DEC16 RP2
.org 0x109A
    BNE -12 ; blocktris.c:194      BNE L_2
.org 0x109C
    POP16 RP3 ; blocktris.c:195      POP16 RP3
.org 0x109E
    LDI16 RP0,0x80F0 ; blocktris.c:197      LDI16 RP0,c_666F6E745F726F7773
.org 0x10A2
    LDI16 RP1,0x3CCB ; blocktris.c:198      LDI16 RP1,init_2
.org 0x10A6
    LDI16 RP2,0x00FC ; blocktris.c:199      LDI16 RP2,252
.org 0x10AA
    PUSH16 RP3 ; blocktris.c:200      PUSH16 RP3
.org 0x10AC
    LDX R6,[RP1] ; blocktris.c:202      LDX R6,[RP1]
.org 0x10AE
    STX [RP0],R6 ; blocktris.c:203      STX [RP0],R6
.org 0x10B0
    INC16 RP0 ; blocktris.c:204      INC16 RP0
.org 0x10B2
    INC16 RP1 ; blocktris.c:205      INC16 RP1
.org 0x10B4
    DEC16 RP2 ; blocktris.c:206      DEC16 RP2
.org 0x10B6
    BNE -12 ; blocktris.c:207      BNE L_3
.org 0x10B8
    POP16 RP3 ; blocktris.c:208      POP16 RP3
.org 0x10BA
    LDI16 RP0,0x81EC ; blocktris.c:210      LDI16 RP0,c_7468656D655F7069746368
.org 0x10BE
    LDI16 RP1,0x3DC7 ; blocktris.c:211      LDI16 RP1,init_3
.org 0x10C2
    LDI16 RP2,0x0096 ; blocktris.c:212      LDI16 RP2,150
.org 0x10C6
    PUSH16 RP3 ; blocktris.c:213      PUSH16 RP3
.org 0x10C8
    LDX R6,[RP1] ; blocktris.c:215      LDX R6,[RP1]
.org 0x10CA
    STX [RP0],R6 ; blocktris.c:216      STX [RP0],R6
.org 0x10CC
    INC16 RP0 ; blocktris.c:217      INC16 RP0
.org 0x10CE
    INC16 RP1 ; blocktris.c:218      INC16 RP1
.org 0x10D0
    DEC16 RP2 ; blocktris.c:219      DEC16 RP2
.org 0x10D2
    BNE -12 ; blocktris.c:220      BNE L_4
.org 0x10D4
    POP16 RP3 ; blocktris.c:221      POP16 RP3
.org 0x10D6
    LDI16 RP0,0x8282 ; blocktris.c:223      LDI16 RP0,c_6C656164
.org 0x10DA
    LDI16 RP1,0x3E5D ; blocktris.c:224      LDI16 RP1,init_4
.org 0x10DE
    LDI16 RP2,0x0080 ; blocktris.c:225      LDI16 RP2,128
.org 0x10E2
    PUSH16 RP3 ; blocktris.c:226      PUSH16 RP3
.org 0x10E4
    LDX R6,[RP1] ; blocktris.c:228      LDX R6,[RP1]
.org 0x10E6
    STX [RP0],R6 ; blocktris.c:229      STX [RP0],R6
.org 0x10E8
    INC16 RP0 ; blocktris.c:230      INC16 RP0
.org 0x10EA
    INC16 RP1 ; blocktris.c:231      INC16 RP1
.org 0x10EC
    DEC16 RP2 ; blocktris.c:232      DEC16 RP2
.org 0x10EE
    BNE -12 ; blocktris.c:233      BNE L_5
.org 0x10F0
    POP16 RP3 ; blocktris.c:234      POP16 RP3
.org 0x10F2
    LDI16 RP0,0x8302 ; blocktris.c:236      LDI16 RP0,c_62617373
.org 0x10F6
    LDI16 RP1,0x3EDD ; blocktris.c:237      LDI16 RP1,init_5
.org 0x10FA
    LDI16 RP2,0x0080 ; blocktris.c:238      LDI16 RP2,128
.org 0x10FE
    PUSH16 RP3 ; blocktris.c:239      PUSH16 RP3
.org 0x1100
    LDX R6,[RP1] ; blocktris.c:241      LDX R6,[RP1]
.org 0x1102
    STX [RP0],R6 ; blocktris.c:242      STX [RP0],R6
.org 0x1104
    INC16 RP0 ; blocktris.c:243      INC16 RP0
.org 0x1106
    INC16 RP1 ; blocktris.c:244      INC16 RP1
.org 0x1108
    DEC16 RP2 ; blocktris.c:245      DEC16 RP2
.org 0x110A
    BNE -12 ; blocktris.c:246      BNE L_6
.org 0x110C
    POP16 RP3 ; blocktris.c:247      POP16 RP3
.org 0x110E
    LDI16 RP0,0x8382 ; blocktris.c:249      LDI16 RP0,c_617270
.org 0x1112
    LDI16 RP1,0x3F5D ; blocktris.c:250      LDI16 RP1,init_6
.org 0x1116
    LDI16 RP2,0x0080 ; blocktris.c:251      LDI16 RP2,128
.org 0x111A
    PUSH16 RP3 ; blocktris.c:252      PUSH16 RP3
.org 0x111C
    LDX R6,[RP1] ; blocktris.c:254      LDX R6,[RP1]
.org 0x111E
    STX [RP0],R6 ; blocktris.c:255      STX [RP0],R6
.org 0x1120
    INC16 RP0 ; blocktris.c:256      INC16 RP0
.org 0x1122
    INC16 RP1 ; blocktris.c:257      INC16 RP1
.org 0x1124
    DEC16 RP2 ; blocktris.c:258      DEC16 RP2
.org 0x1126
    BNE -12 ; blocktris.c:259      BNE L_7
.org 0x1128
    POP16 RP3 ; blocktris.c:260      POP16 RP3
.org 0x112A
    LDI16 RP0,0x005B ; blocktris.c:262      LDI16 RP0,0x005B
.org 0x112E
    LDI R1,0x00 ; blocktris.c:263      LDI R1,0
.org 0x1131
    ST [0x8511],R0 ; blocktris.c:264      ST [c_73656564+0],R0
.org 0x1135
    LDI16 RP0,0x851C ; blocktris.c:266      LDI16 RP0,c_636F6C6F7273
.org 0x1139
    LDI16 RP1,0x3FDD ; blocktris.c:267      LDI16 RP1,init_7
.org 0x113D
    LDI16 RP2,0x0020 ; blocktris.c:268      LDI16 RP2,32
.org 0x1141
    PUSH16 RP3 ; blocktris.c:269      PUSH16 RP3
.org 0x1143
    LDX R6,[RP1] ; blocktris.c:271      LDX R6,[RP1]
.org 0x1145
    STX [RP0],R6 ; blocktris.c:272      STX [RP0],R6
.org 0x1147
    INC16 RP0 ; blocktris.c:273      INC16 RP0
.org 0x1149
    INC16 RP1 ; blocktris.c:274      INC16 RP1
.org 0x114B
    DEC16 RP2 ; blocktris.c:275      DEC16 RP2
.org 0x114D
    BNE -12 ; blocktris.c:276      BNE L_8
.org 0x114F
    POP16 RP3 ; blocktris.c:277      POP16 RP3
.org 0x1151
    LDI16 RP0,0x853E ; blocktris.c:279      LDI16 RP0,c_656E645F6C656164
.org 0x1155
    LDI16 RP1,0x3FFD ; blocktris.c:280      LDI16 RP1,init_8
.org 0x1159
    LDI16 RP2,0x0018 ; blocktris.c:281      LDI16 RP2,24
.org 0x115D
    PUSH16 RP3 ; blocktris.c:282      PUSH16 RP3
.org 0x115F
    LDX R6,[RP1] ; blocktris.c:284      LDX R6,[RP1]
.org 0x1161
    STX [RP0],R6 ; blocktris.c:285      STX [RP0],R6
.org 0x1163
    INC16 RP0 ; blocktris.c:286      INC16 RP0
.org 0x1165
    INC16 RP1 ; blocktris.c:287      INC16 RP1
.org 0x1167
    DEC16 RP2 ; blocktris.c:288      DEC16 RP2
.org 0x1169
    BNE -12 ; blocktris.c:289      BNE L_9
.org 0x116B
    POP16 RP3 ; blocktris.c:290      POP16 RP3
.org 0x116D
    LDI16 RP0,0x8556 ; blocktris.c:292      LDI16 RP0,c_656E645F62617373
.org 0x1171
    LDI16 RP1,0x4015 ; blocktris.c:293      LDI16 RP1,init_9
.org 0x1175
    LDI16 RP2,0x0018 ; blocktris.c:294      LDI16 RP2,24
.org 0x1179
    PUSH16 RP3 ; blocktris.c:295      PUSH16 RP3
.org 0x117B
    LDX R6,[RP1] ; blocktris.c:297      LDX R6,[RP1]
.org 0x117D
    STX [RP0],R6 ; blocktris.c:298      STX [RP0],R6
.org 0x117F
    INC16 RP0 ; blocktris.c:299      INC16 RP0
.org 0x1181
    INC16 RP1 ; blocktris.c:300      INC16 RP1
.org 0x1183
    DEC16 RP2 ; blocktris.c:301      DEC16 RP2
.org 0x1185
    BNE -12 ; blocktris.c:302      BNE L_10
.org 0x1187
    POP16 RP3 ; blocktris.c:303      POP16 RP3
.org 0x1189
    LDI16 RP0,0x856E ; blocktris.c:305      LDI16 RP0,c_656E645F617270
.org 0x118D
    LDI16 RP1,0x402D ; blocktris.c:306      LDI16 RP1,init_10
.org 0x1191
    LDI16 RP2,0x0018 ; blocktris.c:307      LDI16 RP2,24
.org 0x1195
    PUSH16 RP3 ; blocktris.c:308      PUSH16 RP3
.org 0x1197
    LDX R6,[RP1] ; blocktris.c:310      LDX R6,[RP1]
.org 0x1199
    STX [RP0],R6 ; blocktris.c:311      STX [RP0],R6
.org 0x119B
    INC16 RP0 ; blocktris.c:312      INC16 RP0
.org 0x119D
    INC16 RP1 ; blocktris.c:313      INC16 RP1
.org 0x119F
    DEC16 RP2 ; blocktris.c:314      DEC16 RP2
.org 0x11A1
    BNE -12 ; blocktris.c:315      BNE L_11
.org 0x11A3
    POP16 RP3 ; blocktris.c:316      POP16 RP3
.org 0x11A5
    RET ; blocktris.c:317      RET
.org 0x11A6
    LDI16 RP1,0x0008 ; blocktris.c:321      LDI16 RP1,8
.org 0x11AA
    SUB16 RP3,RP1 ; blocktris.c:322      SUB16 RP3,RP1
.org 0x11AC
    LDI16 RP1,0xA000 ; blocktris.c:323      LDI16 RP1,0xA000
.org 0x11B0
    CMP16 RP3,RP1 ; blocktris.c:324      CMP16 RP3,RP1
.org 0x11B2
    BHS +3 ; blocktris.c:325      BHS +3
.org 0x11B4
    JMP 0x3AB2 ; blocktris.c:326      JMP __frame_fault
.org 0x11B7
    LDS16 RP0,[SP+2] ; blocktris.c:327      LDS16 RP0,[SP+2]
.org 0x11BA
    STXI16 [RP3+0],RP0 ; blocktris.c:328      STXI16 [RP3+0],RP0
.org 0x11BD
    LDI16 RP0,0xF104 ; blocktris.c:330      LDI16 RP0,0xF104
.org 0x11C1
    PUSH16 RP0 ; blocktris.c:331      PUSH16 RP0
.org 0x11C3
    LDXI16 RP0,[RP3+0] ; blocktris.c:332      LDXI16 RP0,[RP3+0]
.org 0x11C6
    LDI R1,0x00 ; blocktris.c:333      LDI R1,0
.org 0x11C9
    LDI R1,0x00 ; blocktris.c:334      LDI R1,0
.org 0x11CC
    POP16 RP1 ; blocktris.c:335      POP16 RP1
.org 0x11CE
    STX [RP1],R0 ; blocktris.c:336      STX [RP1],R0
.org 0x11D0
    LDI16 RP0,0xF105 ; blocktris.c:337      LDI16 RP0,0xF105
.org 0x11D4
    PUSH16 RP0 ; blocktris.c:338      PUSH16 RP0
.org 0x11D6
    LDXI16 RP0,[RP3+0] ; blocktris.c:339      LDXI16 RP0,[RP3+0]
.org 0x11D9
    MOV R0,R1 ; blocktris.c:340      MOV R0,R1
.org 0x11DB
    LDI R1,0x00 ; blocktris.c:341      LDI R1,0
.org 0x11DE
    LDI R1,0x00 ; blocktris.c:342      LDI R1,0
.org 0x11E1
    LDI R1,0x00 ; blocktris.c:343      LDI R1,0
.org 0x11E4
    POP16 RP1 ; blocktris.c:344      POP16 RP1
.org 0x11E6
    STX [RP1],R0 ; blocktris.c:345      STX [RP1],R0
.org 0x11E8
    LDI16 RP0,0x0000 ; blocktris.c:347      LDI16 RP0,0
.org 0x11EC
    LDI16 RP1,0x0008 ; blocktris.c:349      LDI16 RP1,8
.org 0x11F0
    ADD16 RP3,RP1 ; blocktris.c:350      ADD16 RP3,RP1
.org 0x11F2
    RET ; blocktris.c:351      RET
.org 0x11F3
    LDI16 RP1,0x0008 ; blocktris.c:355      LDI16 RP1,8
.org 0x11F7
    SUB16 RP3,RP1 ; blocktris.c:356      SUB16 RP3,RP1
.org 0x11F9
    LDI16 RP1,0xA000 ; blocktris.c:357      LDI16 RP1,0xA000
.org 0x11FD
    CMP16 RP3,RP1 ; blocktris.c:358      CMP16 RP3,RP1
.org 0x11FF
    BHS +3 ; blocktris.c:359      BHS +3
.org 0x1201
    JMP 0x3AB2 ; blocktris.c:360      JMP __frame_fault
.org 0x1204
    LDS16 RP0,[SP+2] ; blocktris.c:361      LDS16 RP0,[SP+2]
.org 0x1207
    STXI [RP3+0],R0 ; blocktris.c:362      STXI [RP3+0],R0
.org 0x120A
    LDI16 RP0,0xF106 ; blocktris.c:364      LDI16 RP0,0xF106
.org 0x120E
    PUSH16 RP0 ; blocktris.c:365      PUSH16 RP0
.org 0x1210
    LDXI R0,[RP3+0] ; blocktris.c:366      LDXI R0,[RP3+0]
.org 0x1213
    LDI R1,0x00 ; blocktris.c:367      LDI R1,0
.org 0x1216
    LDI R1,0x00 ; blocktris.c:368      LDI R1,0
.org 0x1219
    POP16 RP1 ; blocktris.c:369      POP16 RP1
.org 0x121B
    STX [RP1],R0 ; blocktris.c:370      STX [RP1],R0
.org 0x121D
    LDI16 RP0,0xF106 ; blocktris.c:371      LDI16 RP0,0xF106
.org 0x1221
    PUSH16 RP0 ; blocktris.c:372      PUSH16 RP0
.org 0x1223
    LDI16 RP0,0x0000 ; blocktris.c:373      LDI16 RP0,0x0000
.org 0x1227
    LDI R1,0x00 ; blocktris.c:374      LDI R1,0
.org 0x122A
    POP16 RP1 ; blocktris.c:375      POP16 RP1
.org 0x122C
    STX [RP1],R0 ; blocktris.c:376      STX [RP1],R0
.org 0x122E
    LDI16 RP0,0x0000 ; blocktris.c:378      LDI16 RP0,0
.org 0x1232
    LDI16 RP1,0x0008 ; blocktris.c:380      LDI16 RP1,8
.org 0x1236
    ADD16 RP3,RP1 ; blocktris.c:381      ADD16 RP3,RP1
.org 0x1238
    RET ; blocktris.c:382      RET
.org 0x1239
    LDI16 RP1,0x0008 ; blocktris.c:386      LDI16 RP1,8
.org 0x123D
    SUB16 RP3,RP1 ; blocktris.c:387      SUB16 RP3,RP1
.org 0x123F
    LDI16 RP1,0xA000 ; blocktris.c:388      LDI16 RP1,0xA000
.org 0x1243
    CMP16 RP3,RP1 ; blocktris.c:389      CMP16 RP3,RP1
.org 0x1245
    BHS +3 ; blocktris.c:390      BHS +3
.org 0x1247
    JMP 0x3AB2 ; blocktris.c:391      JMP __frame_fault
.org 0x124A
    LDS16 RP0,[SP+2] ; blocktris.c:392      LDS16 RP0,[SP+2]
.org 0x124D
    STXI [RP3+0],R0 ; blocktris.c:393      STXI [RP3+0],R0
.org 0x1250
    LDXI R0,[RP3+0] ; blocktris.c:395      LDXI R0,[RP3+0]
.org 0x1253
    LDI R1,0x00 ; blocktris.c:396      LDI R1,0
.org 0x1256
    LDI16 RP1,0x0041 ; blocktris.c:397      LDI16 RP1,0x0041
.org 0x125A
    CMP16 RP0,RP1 ; blocktris.c:398      CMP16 RP0,RP1
.org 0x125C
    BLT +34 ; blocktris.c:399      BLT L_23
.org 0x125E
    LDXI R0,[RP3+0] ; blocktris.c:401      LDXI R0,[RP3+0]
.org 0x1261
    LDI R1,0x00 ; blocktris.c:402      LDI R1,0
.org 0x1264
    LDI16 RP1,0x005A ; blocktris.c:403      LDI16 RP1,0x005A
.org 0x1268
    CMP16 RP0,RP1 ; blocktris.c:404      CMP16 RP0,RP1
.org 0x126A
    LDI16 RP0,0x0001 ; blocktris.c:405      LDI16 RP0,1
.org 0x126E
    BLE +4 ; blocktris.c:406      BLE +4
.org 0x1270
    LDI16 RP0,0x0000 ; blocktris.c:407      LDI16 RP0,0
.org 0x1274
    OR R0,R1 ; blocktris.c:408      OR R0,R1
.org 0x1276
    LDI16 RP0,0x0000 ; blocktris.c:409      LDI16 RP0,0
.org 0x127A
    BEQ +2 ; blocktris.c:410      BEQ +2
.org 0x127C
    INC16 RP0 ; blocktris.c:411      INC16 RP0
.org 0x127E
    JR +4 ; blocktris.c:412      JR L_24
.org 0x1280
    LDI16 RP0,0x0000 ; blocktris.c:414      LDI16 RP0,0
.org 0x1284
    OR R0,R1 ; blocktris.c:416      OR R0,R1
.org 0x1286
    BEQ +26 ; blocktris.c:417      BEQ L_21
.org 0x1288
    LDI16 RP0,0x0020 ; blocktris.c:419      LDI16 RP0,0x0020
.org 0x128C
    LDXI R2,[RP3+0] ; blocktris.c:420      LDXI R2,[RP3+0]
.org 0x128F
    LDI R3,0x00 ; blocktris.c:421      LDI R3,0
.org 0x1292
    ADD16 RP0,RP1 ; blocktris.c:422      ADD16 RP0,RP1
.org 0x1294
    LDI16 RP1,0x0041 ; blocktris.c:423      LDI16 RP1,0x0041
.org 0x1298
    SUB16 RP0,RP1 ; blocktris.c:424      SUB16 RP0,RP1
.org 0x129A
    LDI R1,0x00 ; blocktris.c:425      LDI R1,0
.org 0x129D
    LDI R1,0x00 ; blocktris.c:426      LDI R1,0
.org 0x12A0
    JR +95 ; blocktris.c:427      JR L_18
.org 0x12A2
    LDXI R0,[RP3+0] ; blocktris.c:429      LDXI R0,[RP3+0]
.org 0x12A5
    LDI R1,0x00 ; blocktris.c:430      LDI R1,0
.org 0x12A8
    LDI16 RP1,0x0030 ; blocktris.c:431      LDI16 RP1,0x0030
.org 0x12AC
    CMP16 RP0,RP1 ; blocktris.c:432      CMP16 RP0,RP1
.org 0x12AE
    BLT +34 ; blocktris.c:433      BLT L_27
.org 0x12B0
    LDXI R0,[RP3+0] ; blocktris.c:435      LDXI R0,[RP3+0]
.org 0x12B3
    LDI R1,0x00 ; blocktris.c:436      LDI R1,0
.org 0x12B6
    LDI16 RP1,0x0039 ; blocktris.c:437      LDI16 RP1,0x0039
.org 0x12BA
    CMP16 RP0,RP1 ; blocktris.c:438      CMP16 RP0,RP1
.org 0x12BC
    LDI16 RP0,0x0001 ; blocktris.c:439      LDI16 RP0,1
.org 0x12C0
    BLE +4 ; blocktris.c:440      BLE +4
.org 0x12C2
    LDI16 RP0,0x0000 ; blocktris.c:441      LDI16 RP0,0
.org 0x12C6
    OR R0,R1 ; blocktris.c:442      OR R0,R1
.org 0x12C8
    LDI16 RP0,0x0000 ; blocktris.c:443      LDI16 RP0,0
.org 0x12CC
    BEQ +2 ; blocktris.c:444      BEQ +2
.org 0x12CE
    INC16 RP0 ; blocktris.c:445      INC16 RP0
.org 0x12D0
    JR +4 ; blocktris.c:446      JR L_28
.org 0x12D2
    LDI16 RP0,0x0000 ; blocktris.c:448      LDI16 RP0,0
.org 0x12D6
    OR R0,R1 ; blocktris.c:450      OR R0,R1
.org 0x12D8
    BEQ +26 ; blocktris.c:451      BEQ L_25
.org 0x12DA
    LDI16 RP0,0x003A ; blocktris.c:453      LDI16 RP0,0x003A
.org 0x12DE
    LDXI R2,[RP3+0] ; blocktris.c:454      LDXI R2,[RP3+0]
.org 0x12E1
    LDI R3,0x00 ; blocktris.c:455      LDI R3,0
.org 0x12E4
    ADD16 RP0,RP1 ; blocktris.c:456      ADD16 RP0,RP1
.org 0x12E6
    LDI16 RP1,0x0030 ; blocktris.c:457      LDI16 RP1,0x0030
.org 0x12EA
    SUB16 RP0,RP1 ; blocktris.c:458      SUB16 RP0,RP1
.org 0x12EC
    LDI R1,0x00 ; blocktris.c:459      LDI R1,0
.org 0x12EF
    LDI R1,0x00 ; blocktris.c:460      LDI R1,0
.org 0x12F2
    JR +13 ; blocktris.c:461      JR L_18
.org 0x12F4
    LDI16 RP0,0x0000 ; blocktris.c:463      LDI16 RP0,0x0000
.org 0x12F8
    LDI R1,0x00 ; blocktris.c:464      LDI R1,0
.org 0x12FB
    JR +4 ; blocktris.c:465      JR L_18
.org 0x12FD
    LDI16 RP0,0x0000 ; blocktris.c:467      LDI16 RP0,0
.org 0x1301
    LDI16 RP1,0x0008 ; blocktris.c:469      LDI16 RP1,8
.org 0x1305
    ADD16 RP3,RP1 ; blocktris.c:470      ADD16 RP3,RP1
.org 0x1307
    RET ; blocktris.c:471      RET
.org 0x1308
    LDI16 RP1,0x0008 ; blocktris.c:475      LDI16 RP1,8
.org 0x130C
    SUB16 RP3,RP1 ; blocktris.c:476      SUB16 RP3,RP1
.org 0x130E
    LDI16 RP1,0xA000 ; blocktris.c:477      LDI16 RP1,0xA000
.org 0x1312
    CMP16 RP3,RP1 ; blocktris.c:478      CMP16 RP3,RP1
.org 0x1314
    BHS +3 ; blocktris.c:479      BHS +3
.org 0x1316
    JMP 0x3AB2 ; blocktris.c:480      JMP __frame_fault
.org 0x1319
    LDS16 RP0,[SP+6] ; blocktris.c:481      LDS16 RP0,[SP+6]
.org 0x131C
    STXI [RP3+0],R0 ; blocktris.c:482      STXI [RP3+0],R0
.org 0x131F
    LDS16 RP0,[SP+4] ; blocktris.c:483      LDS16 RP0,[SP+4]
.org 0x1322
    STXI [RP3+1],R0 ; blocktris.c:484      STXI [RP3+1],R0
.org 0x1325
    LDS16 RP0,[SP+2] ; blocktris.c:485      LDS16 RP0,[SP+2]
.org 0x1328
    STXI16 [RP3+2],RP0 ; blocktris.c:486      STXI16 [RP3+2],RP0
.org 0x132B
    LDI16 RP0,0xD600 ; blocktris.c:488      LDI16 RP0,0xD600
.org 0x132F
    PUSH16 RP0 ; blocktris.c:489      PUSH16 RP0
.org 0x1331
    LDXI R0,[RP3+1] ; blocktris.c:490      LDXI R0,[RP3+1]
.org 0x1334
    LDI R1,0x00 ; blocktris.c:491      LDI R1,0
.org 0x1337
    SHL R0 ; blocktris.c:492      SHL R0
.org 0x1339
    RCL R1 ; blocktris.c:493      RCL R1
.org 0x133B
    SHL R0 ; blocktris.c:494      SHL R0
.org 0x133D
    RCL R1 ; blocktris.c:495      RCL R1
.org 0x133F
    SHL R0 ; blocktris.c:496      SHL R0
.org 0x1341
    RCL R1 ; blocktris.c:497      RCL R1
.org 0x1343
    SHL R0 ; blocktris.c:498      SHL R0
.org 0x1345
    RCL R1 ; blocktris.c:499      RCL R1
.org 0x1347
    SHL R0 ; blocktris.c:500      SHL R0
.org 0x1349
    RCL R1 ; blocktris.c:501      RCL R1
.org 0x134B
    SHL R0 ; blocktris.c:502      SHL R0
.org 0x134D
    RCL R1 ; blocktris.c:503      RCL R1
.org 0x134F
    SHL R0 ; blocktris.c:504      SHL R0
.org 0x1351
    RCL R1 ; blocktris.c:505      RCL R1
.org 0x1353
    MOV16 RP1,RP0 ; blocktris.c:506      MOV16 RP1,RP0
.org 0x1355
    POP16 RP0 ; blocktris.c:507      POP16 RP0
.org 0x1357
    ADD16 RP0,RP1 ; blocktris.c:508      ADD16 RP0,RP1
.org 0x1359
    PUSH16 RP0 ; blocktris.c:509      PUSH16 RP0
.org 0x135B
    LDXI R0,[RP3+0] ; blocktris.c:510      LDXI R0,[RP3+0]
.org 0x135E
    LDI R1,0x00 ; blocktris.c:511      LDI R1,0
.org 0x1361
    SHL R0 ; blocktris.c:512      SHL R0
.org 0x1363
    RCL R1 ; blocktris.c:513      RCL R1
.org 0x1365
    MOV16 RP1,RP0 ; blocktris.c:514      MOV16 RP1,RP0
.org 0x1367
    POP16 RP0 ; blocktris.c:515      POP16 RP0
.org 0x1369
    ADD16 RP0,RP1 ; blocktris.c:516      ADD16 RP0,RP1
.org 0x136B
    PUSH16 RP0 ; blocktris.c:517      PUSH16 RP0
.org 0x136D
    CALL 0x11A6 ; blocktris.c:518      CALL c_61646472657373
.org 0x1370
    ADJSP +2 ; blocktris.c:519      ADJSP +2
.org 0x1372
    JR +39 ; blocktris.c:520      JR L_36
.org 0x1374
    LDXI16 RP0,[RP3+2] ; blocktris.c:522      LDXI16 RP0,[RP3+2]
.org 0x1377
    LDX R0,[RP0] ; blocktris.c:523      LDX R0,[RP0]
.org 0x1379
    LDI R1,0x00 ; blocktris.c:524      LDI R1,0
.org 0x137C
    LDI R1,0x00 ; blocktris.c:525      LDI R1,0
.org 0x137F
    LDI R1,0x00 ; blocktris.c:526      LDI R1,0
.org 0x1382
    PUSH16 RP0 ; blocktris.c:527      PUSH16 RP0
.org 0x1384
    CALL 0x1239 ; blocktris.c:528      CALL c_676C797068
.org 0x1387
    ADJSP +2 ; blocktris.c:529      ADJSP +2
.org 0x1389
    LDI R1,0x00 ; blocktris.c:530      LDI R1,0
.org 0x138C
    PUSH16 RP0 ; blocktris.c:531      PUSH16 RP0
.org 0x138E
    CALL 0x11F3 ; blocktris.c:532      CALL c_74696C65
.org 0x1391
    ADJSP +2 ; blocktris.c:533      ADJSP +2
.org 0x1393
    LDXI16 RP0,[RP3+2] ; blocktris.c:534      LDXI16 RP0,[RP3+2]
.org 0x1396
    INC16 RP0 ; blocktris.c:535      INC16 RP0
.org 0x1398
    STXI16 [RP3+2],RP0 ; blocktris.c:536      STXI16 [RP3+2],RP0
.org 0x139B
    LDXI16 RP0,[RP3+2] ; blocktris.c:540      LDXI16 RP0,[RP3+2]
.org 0x139E
    LDX R0,[RP0] ; blocktris.c:541      LDX R0,[RP0]
.org 0x13A0
    LDI R1,0x00 ; blocktris.c:542      LDI R1,0
.org 0x13A3
    OR R0,R1 ; blocktris.c:543      OR R0,R1
.org 0x13A5
    BNE -51 ; blocktris.c:544      BNE L_33
.org 0x13A7
    LDI16 RP0,0x0000 ; blocktris.c:549      LDI16 RP0,0
.org 0x13AB
    LDI16 RP1,0x0008 ; blocktris.c:551      LDI16 RP1,8
.org 0x13AF
    ADD16 RP3,RP1 ; blocktris.c:552      ADD16 RP3,RP1
.org 0x13B1
    RET ; blocktris.c:553      RET
.org 0x13B2
    LDI16 RP1,0x0008 ; blocktris.c:557      LDI16 RP1,8
.org 0x13B6
    SUB16 RP3,RP1 ; blocktris.c:558      SUB16 RP3,RP1
.org 0x13B8
    LDI16 RP1,0xA000 ; blocktris.c:559      LDI16 RP1,0xA000
.org 0x13BC
    CMP16 RP3,RP1 ; blocktris.c:560      CMP16 RP3,RP1
.org 0x13BE
    BHS +3 ; blocktris.c:561      BHS +3
.org 0x13C0
    JMP 0x3AB2 ; blocktris.c:562      JMP __frame_fault
.org 0x13C3
    LDS16 RP0,[SP+10] ; blocktris.c:563      LDS16 RP0,[SP+10]
.org 0x13C6
    STXI [RP3+0],R0 ; blocktris.c:564      STXI [RP3+0],R0
.org 0x13C9
    LDS16 RP0,[SP+8] ; blocktris.c:565      LDS16 RP0,[SP+8]
.org 0x13CC
    STXI [RP3+1],R0 ; blocktris.c:566      STXI [RP3+1],R0
.org 0x13CF
    LDS16 RP0,[SP+6] ; blocktris.c:567      LDS16 RP0,[SP+6]
.org 0x13D2
    STXI [RP3+2],R0 ; blocktris.c:568      STXI [RP3+2],R0
.org 0x13D5
    LDS16 RP0,[SP+4] ; blocktris.c:569      LDS16 RP0,[SP+4]
.org 0x13D8
    STXI [RP3+3],R0 ; blocktris.c:570      STXI [RP3+3],R0
.org 0x13DB
    LDS16 RP0,[SP+2] ; blocktris.c:571      LDS16 RP0,[SP+2]
.org 0x13DE
    STXI [RP3+4],R0 ; blocktris.c:572      STXI [RP3+4],R0
.org 0x13E1
    LDI16 RP0,0xF202 ; blocktris.c:575      LDI16 RP0,0xF202
.org 0x13E5
    PUSH16 RP0 ; blocktris.c:576      PUSH16 RP0
.org 0x13E7
    LDXI R0,[RP3+0] ; blocktris.c:577      LDXI R0,[RP3+0]
.org 0x13EA
    LDI R1,0x00 ; blocktris.c:578      LDI R1,0
.org 0x13ED
    LDI R1,0x00 ; blocktris.c:579      LDI R1,0
.org 0x13F0
    POP16 RP1 ; blocktris.c:580      POP16 RP1
.org 0x13F2
    STX [RP1],R0 ; blocktris.c:581      STX [RP1],R0
.org 0x13F4
    LDI16 RP0,0xF214 ; blocktris.c:582      LDI16 RP0,0xF214
.org 0x13F8
    PUSH16 RP0 ; blocktris.c:583      PUSH16 RP0
.org 0x13FA
    LDI16 RP0,0x0000 ; blocktris.c:584      LDI16 RP0,0x0000
.org 0x13FE
    LDI R1,0x00 ; blocktris.c:585      LDI R1,0
.org 0x1401
    POP16 RP1 ; blocktris.c:586      POP16 RP1
.org 0x1403
    STX [RP1],R0 ; blocktris.c:587      STX [RP1],R0
.org 0x1405
    LDI16 RP0,0xF215 ; blocktris.c:588      LDI16 RP0,0xF215
.org 0x1409
    PUSH16 RP0 ; blocktris.c:589      PUSH16 RP0
.org 0x140B
    LDXI R0,[RP3+1] ; blocktris.c:590      LDXI R0,[RP3+1]
.org 0x140E
    LDI R1,0x00 ; blocktris.c:591      LDI R1,0
.org 0x1411
    LDI R1,0x00 ; blocktris.c:592      LDI R1,0
.org 0x1414
    POP16 RP1 ; blocktris.c:593      POP16 RP1
.org 0x1416
    STX [RP1],R0 ; blocktris.c:594      STX [RP1],R0
.org 0x1418
    LDI16 RP0,0xF216 ; blocktris.c:595      LDI16 RP0,0xF216
.org 0x141C
    PUSH16 RP0 ; blocktris.c:596      PUSH16 RP0
.org 0x141E
    LDXI R0,[RP3+2] ; blocktris.c:597      LDXI R0,[RP3+2]
.org 0x1421
    LDI R1,0x00 ; blocktris.c:598      LDI R1,0
.org 0x1424
    LDI R1,0x00 ; blocktris.c:599      LDI R1,0
.org 0x1427
    POP16 RP1 ; blocktris.c:600      POP16 RP1
.org 0x1429
    STX [RP1],R0 ; blocktris.c:601      STX [RP1],R0
.org 0x142B
    LDI16 RP0,0xF217 ; blocktris.c:603      LDI16 RP0,0xF217
.org 0x142F
    PUSH16 RP0 ; blocktris.c:604      PUSH16 RP0
.org 0x1431
    LDXI R0,[RP3+3] ; blocktris.c:605      LDXI R0,[RP3+3]
.org 0x1434
    LDI R1,0x00 ; blocktris.c:606      LDI R1,0
.org 0x1437
    LDI R1,0x00 ; blocktris.c:607      LDI R1,0
.org 0x143A
    POP16 RP1 ; blocktris.c:608      POP16 RP1
.org 0x143C
    STX [RP1],R0 ; blocktris.c:609      STX [RP1],R0
.org 0x143E
    LDI16 RP0,0xF218 ; blocktris.c:610      LDI16 RP0,0xF218
.org 0x1442
    PUSH16 RP0 ; blocktris.c:611      PUSH16 RP0
.org 0x1444
    LDXI R0,[RP3+4] ; blocktris.c:612      LDXI R0,[RP3+4]
.org 0x1447
    LDI R1,0x00 ; blocktris.c:613      LDI R1,0
.org 0x144A
    LDI R1,0x00 ; blocktris.c:614      LDI R1,0
.org 0x144D
    POP16 RP1 ; blocktris.c:615      POP16 RP1
.org 0x144F
    STX [RP1],R0 ; blocktris.c:616      STX [RP1],R0
.org 0x1451
    LDI16 RP0,0xF219 ; blocktris.c:617      LDI16 RP0,0xF219
.org 0x1455
    PUSH16 RP0 ; blocktris.c:618      PUSH16 RP0
.org 0x1457
    LDI16 RP0,0x00A0 ; blocktris.c:619      LDI16 RP0,0x00A0
.org 0x145B
    LDI R1,0x00 ; blocktris.c:620      LDI R1,0
.org 0x145E
    POP16 RP1 ; blocktris.c:621      POP16 RP1
.org 0x1460
    STX [RP1],R0 ; blocktris.c:622      STX [RP1],R0
.org 0x1462
    LDI16 RP0,0xF21A ; blocktris.c:624      LDI16 RP0,0xF21A
.org 0x1466
    PUSH16 RP0 ; blocktris.c:625      PUSH16 RP0
.org 0x1468
    LDI16 RP0,0x0000 ; blocktris.c:626      LDI16 RP0,0x0000
.org 0x146C
    LDI R1,0x00 ; blocktris.c:627      LDI R1,0
.org 0x146F
    POP16 RP1 ; blocktris.c:628      POP16 RP1
.org 0x1471
    STX [RP1],R0 ; blocktris.c:629      STX [RP1],R0
.org 0x1473
    LDI16 RP0,0xF21B ; blocktris.c:630      LDI16 RP0,0xF21B
.org 0x1477
    PUSH16 RP0 ; blocktris.c:631      PUSH16 RP0
.org 0x1479
    LDI16 RP0,0x000C ; blocktris.c:632      LDI16 RP0,0x000C
.org 0x147D
    LDI R1,0x00 ; blocktris.c:633      LDI R1,0
.org 0x1480
    POP16 RP1 ; blocktris.c:634      POP16 RP1
.org 0x1482
    STX [RP1],R0 ; blocktris.c:635      STX [RP1],R0
.org 0x1484
    LDI16 RP0,0xF21C ; blocktris.c:636      LDI16 RP0,0xF21C
.org 0x1488
    PUSH16 RP0 ; blocktris.c:637      PUSH16 RP0
.org 0x148A
    LDI16 RP0,0x001E ; blocktris.c:638      LDI16 RP0,0x001E
.org 0x148E
    LDI R1,0x00 ; blocktris.c:639      LDI R1,0
.org 0x1491
    POP16 RP1 ; blocktris.c:640      POP16 RP1
.org 0x1493
    STX [RP1],R0 ; blocktris.c:641      STX [RP1],R0
.org 0x1495
    LDI16 RP0,0xF21D ; blocktris.c:642      LDI16 RP0,0xF21D
.org 0x1499
    PUSH16 RP0 ; blocktris.c:643      PUSH16 RP0
.org 0x149B
    LDI16 RP0,0x0004 ; blocktris.c:644      LDI16 RP0,0x0004
.org 0x149F
    LDI R1,0x00 ; blocktris.c:645      LDI R1,0
.org 0x14A2
    POP16 RP1 ; blocktris.c:646      POP16 RP1
.org 0x14A4
    STX [RP1],R0 ; blocktris.c:647      STX [RP1],R0
.org 0x14A6
    LDI16 RP0,0xF21E ; blocktris.c:649      LDI16 RP0,0xF21E
.org 0x14AA
    PUSH16 RP0 ; blocktris.c:650      PUSH16 RP0
.org 0x14AC
    LDI16 RP0,0x00FF ; blocktris.c:651      LDI16 RP0,0x00FF
.org 0x14B0
    LDI R1,0x00 ; blocktris.c:652      LDI R1,0
.org 0x14B3
    POP16 RP1 ; blocktris.c:653      POP16 RP1
.org 0x14B5
    STX [RP1],R0 ; blocktris.c:654      STX [RP1],R0
.org 0x14B7
    LDI16 RP0,0xF21F ; blocktris.c:655      LDI16 RP0,0xF21F
.org 0x14BB
    PUSH16 RP0 ; blocktris.c:656      PUSH16 RP0
.org 0x14BD
    LDI16 RP0,0x0001 ; blocktris.c:657      LDI16 RP0,0x0001
.org 0x14C1
    LDI R1,0x00 ; blocktris.c:658      LDI R1,0
.org 0x14C4
    POP16 RP1 ; blocktris.c:659      POP16 RP1
.org 0x14C6
    STX [RP1],R0 ; blocktris.c:660      STX [RP1],R0
.org 0x14C8
    LDI16 RP0,0xF220 ; blocktris.c:661      LDI16 RP0,0xF220
.org 0x14CC
    PUSH16 RP0 ; blocktris.c:662      PUSH16 RP0
.org 0x14CE
    LDI16 RP0,0x0012 ; blocktris.c:663      LDI16 RP0,0x0012
.org 0x14D2
    LDI R1,0x00 ; blocktris.c:664      LDI R1,0
.org 0x14D5
    POP16 RP1 ; blocktris.c:665      POP16 RP1
.org 0x14D7
    STX [RP1],R0 ; blocktris.c:666      STX [RP1],R0
.org 0x14D9
    LDI16 RP0,0xF221 ; blocktris.c:667      LDI16 RP0,0xF221
.org 0x14DD
    PUSH16 RP0 ; blocktris.c:668      PUSH16 RP0
.org 0x14DF
    LDI16 RP0,0x0078 ; blocktris.c:669      LDI16 RP0,0x0078
.org 0x14E3
    LDI R1,0x00 ; blocktris.c:670      LDI R1,0
.org 0x14E6
    POP16 RP1 ; blocktris.c:671      POP16 RP1
.org 0x14E8
    STX [RP1],R0 ; blocktris.c:672      STX [RP1],R0
.org 0x14EA
    LDI16 RP0,0xF222 ; blocktris.c:673      LDI16 RP0,0xF222
.org 0x14EE
    PUSH16 RP0 ; blocktris.c:674      PUSH16 RP0
.org 0x14F0
    LDI16 RP0,0x0005 ; blocktris.c:675      LDI16 RP0,0x0005
.org 0x14F4
    LDI R1,0x00 ; blocktris.c:676      LDI R1,0
.org 0x14F7
    POP16 RP1 ; blocktris.c:677      POP16 RP1
.org 0x14F9
    STX [RP1],R0 ; blocktris.c:678      STX [RP1],R0
.org 0x14FB
    LDI16 RP0,0x0000 ; blocktris.c:680      LDI16 RP0,0
.org 0x14FF
    LDI16 RP1,0x0008 ; blocktris.c:682      LDI16 RP1,8
.org 0x1503
    ADD16 RP3,RP1 ; blocktris.c:683      ADD16 RP3,RP1
.org 0x1505
    RET ; blocktris.c:684      RET
.org 0x1506
    LDI16 RP1,0x0008 ; blocktris.c:688      LDI16 RP1,8
.org 0x150A
    SUB16 RP3,RP1 ; blocktris.c:689      SUB16 RP3,RP1
.org 0x150C
    LDI16 RP1,0xA000 ; blocktris.c:690      LDI16 RP1,0xA000
.org 0x1510
    CMP16 RP3,RP1 ; blocktris.c:691      CMP16 RP3,RP1
.org 0x1512
    BHS +3 ; blocktris.c:692      BHS +3
.org 0x1514
    JMP 0x3AB2 ; blocktris.c:693      JMP __frame_fault
.org 0x1517
    LDS16 RP0,[SP+2] ; blocktris.c:694      LDS16 RP0,[SP+2]
.org 0x151A
    STXI [RP3+0],R0 ; blocktris.c:695      STXI [RP3+0],R0
.org 0x151D
    LDI16 RP0,0xF202 ; blocktris.c:697      LDI16 RP0,0xF202
.org 0x1521
    PUSH16 RP0 ; blocktris.c:698      PUSH16 RP0
.org 0x1523
    LDXI R0,[RP3+0] ; blocktris.c:699      LDXI R0,[RP3+0]
.org 0x1526
    LDI R1,0x00 ; blocktris.c:700      LDI R1,0
.org 0x1529
    LDI R1,0x00 ; blocktris.c:701      LDI R1,0
.org 0x152C
    POP16 RP1 ; blocktris.c:702      POP16 RP1
.org 0x152E
    STX [RP1],R0 ; blocktris.c:703      STX [RP1],R0
.org 0x1530
    LDI16 RP0,0xF213 ; blocktris.c:704      LDI16 RP0,0xF213
.org 0x1534
    PUSH16 RP0 ; blocktris.c:705      PUSH16 RP0
.org 0x1536
    LDI16 RP0,0x0008 ; blocktris.c:706      LDI16 RP0,0x0008
.org 0x153A
    LDI R1,0x00 ; blocktris.c:707      LDI R1,0
.org 0x153D
    POP16 RP1 ; blocktris.c:708      POP16 RP1
.org 0x153F
    STX [RP1],R0 ; blocktris.c:709      STX [RP1],R0
.org 0x1541
    LDI16 RP0,0x0000 ; blocktris.c:711      LDI16 RP0,0
.org 0x1545
    LDI16 RP1,0x0008 ; blocktris.c:713      LDI16 RP1,8
.org 0x1549
    ADD16 RP3,RP1 ; blocktris.c:714      ADD16 RP3,RP1
.org 0x154B
    RET ; blocktris.c:715      RET
.org 0x154C
    LDI16 RP1,0x000A ; blocktris.c:719      LDI16 RP1,10
.org 0x1550
    SUB16 RP3,RP1 ; blocktris.c:720      SUB16 RP3,RP1
.org 0x1552
    LDI16 RP1,0xA000 ; blocktris.c:721      LDI16 RP1,0xA000
.org 0x1556
    CMP16 RP3,RP1 ; blocktris.c:722      CMP16 RP3,RP1
.org 0x1558
    BHS +3 ; blocktris.c:723      BHS +3
.org 0x155A
    JMP 0x3AB2 ; blocktris.c:724      JMP __frame_fault
.org 0x155D
    LDS16 RP0,[SP+4] ; blocktris.c:725      LDS16 RP0,[SP+4]
.org 0x1560
    STXI [RP3+0],R0 ; blocktris.c:726      STXI [RP3+0],R0
.org 0x1563
    LDS16 RP0,[SP+2] ; blocktris.c:727      LDS16 RP0,[SP+2]
.org 0x1566
    STXI [RP3+1],R0 ; blocktris.c:728      STXI [RP3+1],R0
.org 0x1569
    LDXI R0,[RP3+1] ; blocktris.c:731      LDXI R0,[RP3+1]
.org 0x156C
    LDI R1,0x00 ; blocktris.c:732      LDI R1,0
.org 0x156F
    OR R0,R1 ; blocktris.c:733      OR R0,R1
.org 0x1571
    LDI16 RP0,0x0000 ; blocktris.c:734      LDI16 RP0,0
.org 0x1575
    BNE +2 ; blocktris.c:735      BNE +2
.org 0x1577
    INC16 RP0 ; blocktris.c:736      INC16 RP0
.org 0x1579
    OR R0,R1 ; blocktris.c:737      OR R0,R1
.org 0x157B
    BEQ +23 ; blocktris.c:738      BEQ L_48
.org 0x157D
    LDXI R0,[RP3+0] ; blocktris.c:740      LDXI R0,[RP3+0]
.org 0x1580
    LDI R1,0x00 ; blocktris.c:741      LDI R1,0
.org 0x1583
    LDI R1,0x00 ; blocktris.c:742      LDI R1,0
.org 0x1586
    PUSH16 RP0 ; blocktris.c:743      PUSH16 RP0
.org 0x1588
    CALL 0x1506 ; blocktris.c:744      CALL c_6B696C6C5F766F696365
.org 0x158B
    ADJSP +2 ; blocktris.c:745      ADJSP +2
.org 0x158D
    LDI16 RP0,0x0000 ; blocktris.c:746      LDI16 RP0,0
.org 0x1591
    JMP 0x162E ; blocktris.c:747      JMP L_44
.org 0x1594
    LDXI R0,[RP3+1] ; blocktris.c:750      LDXI R0,[RP3+1]
.org 0x1597
    LDI R1,0x00 ; blocktris.c:751      LDI R1,0
.org 0x159A
    MOV16 RP1,RP0 ; blocktris.c:752      MOV16 RP1,RP0
.org 0x159C
    ADD16 RP0,RP0 ; blocktris.c:753      ADD16 RP0,RP0
.org 0x159E
    ADD16 RP0,RP1 ; blocktris.c:754      ADD16 RP0,RP1
.org 0x15A0
    STXI16 [RP3+2],RP0 ; blocktris.c:755      STXI16 [RP3+2],RP0
.org 0x15A3
    LDI16 RP0,0xF202 ; blocktris.c:756      LDI16 RP0,0xF202
.org 0x15A7
    PUSH16 RP0 ; blocktris.c:757      PUSH16 RP0
.org 0x15A9
    LDXI R0,[RP3+0] ; blocktris.c:758      LDXI R0,[RP3+0]
.org 0x15AC
    LDI R1,0x00 ; blocktris.c:759      LDI R1,0
.org 0x15AF
    LDI R1,0x00 ; blocktris.c:760      LDI R1,0
.org 0x15B2
    POP16 RP1 ; blocktris.c:761      POP16 RP1
.org 0x15B4
    STX [RP1],R0 ; blocktris.c:762      STX [RP1],R0
.org 0x15B6
    LDI16 RP0,0xF210 ; blocktris.c:763      LDI16 RP0,0xF210
.org 0x15BA
    PUSH16 RP0 ; blocktris.c:764      PUSH16 RP0
.org 0x15BC
    LDI16 RP0,0x81EC ; blocktris.c:765      LDI16 RP0,c_7468656D655F7069746368
.org 0x15C0
    LDXI16 RP1,[RP3+2] ; blocktris.c:766      LDXI16 RP1,[RP3+2]
.org 0x15C3
    ADD16 RP0,RP1 ; blocktris.c:767      ADD16 RP0,RP1
.org 0x15C5
    LDX R0,[RP0] ; blocktris.c:768      LDX R0,[RP0]
.org 0x15C7
    LDI R1,0x00 ; blocktris.c:769      LDI R1,0
.org 0x15CA
    LDI R1,0x00 ; blocktris.c:770      LDI R1,0
.org 0x15CD
    POP16 RP1 ; blocktris.c:771      POP16 RP1
.org 0x15CF
    STX [RP1],R0 ; blocktris.c:772      STX [RP1],R0
.org 0x15D1
    LDI16 RP0,0xF211 ; blocktris.c:773      LDI16 RP0,0xF211
.org 0x15D5
    PUSH16 RP0 ; blocktris.c:774      PUSH16 RP0
.org 0x15D7
    LDI16 RP0,0x81EC ; blocktris.c:775      LDI16 RP0,c_7468656D655F7069746368
.org 0x15DB
    PUSH16 RP0 ; blocktris.c:776      PUSH16 RP0
.org 0x15DD
    LDXI16 RP0,[RP3+2] ; blocktris.c:777      LDXI16 RP0,[RP3+2]
.org 0x15E0
    INC16 RP0 ; blocktris.c:778      INC16 RP0
.org 0x15E2
    MOV16 RP1,RP0 ; blocktris.c:779      MOV16 RP1,RP0
.org 0x15E4
    POP16 RP0 ; blocktris.c:780      POP16 RP0
.org 0x15E6
    ADD16 RP0,RP1 ; blocktris.c:781      ADD16 RP0,RP1
.org 0x15E8
    LDX R0,[RP0] ; blocktris.c:782      LDX R0,[RP0]
.org 0x15EA
    LDI R1,0x00 ; blocktris.c:783      LDI R1,0
.org 0x15ED
    LDI R1,0x00 ; blocktris.c:784      LDI R1,0
.org 0x15F0
    POP16 RP1 ; blocktris.c:785      POP16 RP1
.org 0x15F2
    STX [RP1],R0 ; blocktris.c:786      STX [RP1],R0
.org 0x15F4
    LDI16 RP0,0xF212 ; blocktris.c:787      LDI16 RP0,0xF212
.org 0x15F8
    PUSH16 RP0 ; blocktris.c:788      PUSH16 RP0
.org 0x15FA
    LDI16 RP0,0x81EC ; blocktris.c:789      LDI16 RP0,c_7468656D655F7069746368
.org 0x15FE
    PUSH16 RP0 ; blocktris.c:790      PUSH16 RP0
.org 0x1600
    LDXI16 RP0,[RP3+2] ; blocktris.c:791      LDXI16 RP0,[RP3+2]
.org 0x1603
    INC16 RP0 ; blocktris.c:792      INC16 RP0
.org 0x1605
    INC16 RP0 ; blocktris.c:793      INC16 RP0
.org 0x1607
    MOV16 RP1,RP0 ; blocktris.c:794      MOV16 RP1,RP0
.org 0x1609
    POP16 RP0 ; blocktris.c:795      POP16 RP0
.org 0x160B
    ADD16 RP0,RP1 ; blocktris.c:796      ADD16 RP0,RP1
.org 0x160D
    LDX R0,[RP0] ; blocktris.c:797      LDX R0,[RP0]
.org 0x160F
    LDI R1,0x00 ; blocktris.c:798      LDI R1,0
.org 0x1612
    LDI R1,0x00 ; blocktris.c:799      LDI R1,0
.org 0x1615
    POP16 RP1 ; blocktris.c:800      POP16 RP1
.org 0x1617
    STX [RP1],R0 ; blocktris.c:801      STX [RP1],R0
.org 0x1619
    LDI16 RP0,0xF213 ; blocktris.c:802      LDI16 RP0,0xF213
.org 0x161D
    PUSH16 RP0 ; blocktris.c:803      PUSH16 RP0
.org 0x161F
    LDI16 RP0,0x0003 ; blocktris.c:804      LDI16 RP0,0x0003
.org 0x1623
    LDI R1,0x00 ; blocktris.c:805      LDI R1,0
.org 0x1626
    POP16 RP1 ; blocktris.c:806      POP16 RP1
.org 0x1628
    STX [RP1],R0 ; blocktris.c:807      STX [RP1],R0
.org 0x162A
    LDI16 RP0,0x0000 ; blocktris.c:809      LDI16 RP0,0
.org 0x162E
    LDI16 RP1,0x000A ; blocktris.c:811      LDI16 RP1,10
.org 0x1632
    ADD16 RP3,RP1 ; blocktris.c:812      ADD16 RP3,RP1
.org 0x1634
    RET ; blocktris.c:813      RET
.org 0x1635
    LDI16 RP1,0x0008 ; blocktris.c:817      LDI16 RP1,8
.org 0x1639
    SUB16 RP3,RP1 ; blocktris.c:818      SUB16 RP3,RP1
.org 0x163B
    LDI16 RP1,0xA000 ; blocktris.c:819      LDI16 RP1,0xA000
.org 0x163F
    CMP16 RP3,RP1 ; blocktris.c:820      CMP16 RP3,RP1
.org 0x1641
    BHS +3 ; blocktris.c:821      BHS +3
.org 0x1643
    JMP 0x3AB2 ; blocktris.c:822      JMP __frame_fault
.org 0x1646
    LDS16 RP0,[SP+6] ; blocktris.c:823      LDS16 RP0,[SP+6]
.org 0x1649
    STXI [RP3+0],R0 ; blocktris.c:824      STXI [RP3+0],R0
.org 0x164C
    LDS16 RP0,[SP+4] ; blocktris.c:825      LDS16 RP0,[SP+4]
.org 0x164F
    STXI [RP3+1],R0 ; blocktris.c:826      STXI [RP3+1],R0
.org 0x1652
    LDS16 RP0,[SP+2] ; blocktris.c:827      LDS16 RP0,[SP+2]
.org 0x1655
    STXI [RP3+2],R0 ; blocktris.c:828      STXI [RP3+2],R0
.org 0x1658
    LDI16 RP0,0xD600 ; blocktris.c:830      LDI16 RP0,0xD600
.org 0x165C
    PUSH16 RP0 ; blocktris.c:831      PUSH16 RP0
.org 0x165E
    LDXI R0,[RP3+1] ; blocktris.c:832      LDXI R0,[RP3+1]
.org 0x1661
    LDI R1,0x00 ; blocktris.c:833      LDI R1,0
.org 0x1664
    SHL R0 ; blocktris.c:834      SHL R0
.org 0x1666
    RCL R1 ; blocktris.c:835      RCL R1
.org 0x1668
    SHL R0 ; blocktris.c:836      SHL R0
.org 0x166A
    RCL R1 ; blocktris.c:837      RCL R1
.org 0x166C
    SHL R0 ; blocktris.c:838      SHL R0
.org 0x166E
    RCL R1 ; blocktris.c:839      RCL R1
.org 0x1670
    SHL R0 ; blocktris.c:840      SHL R0
.org 0x1672
    RCL R1 ; blocktris.c:841      RCL R1
.org 0x1674
    SHL R0 ; blocktris.c:842      SHL R0
.org 0x1676
    RCL R1 ; blocktris.c:843      RCL R1
.org 0x1678
    SHL R0 ; blocktris.c:844      SHL R0
.org 0x167A
    RCL R1 ; blocktris.c:845      RCL R1
.org 0x167C
    SHL R0 ; blocktris.c:846      SHL R0
.org 0x167E
    RCL R1 ; blocktris.c:847      RCL R1
.org 0x1680
    MOV16 RP1,RP0 ; blocktris.c:848      MOV16 RP1,RP0
.org 0x1682
    POP16 RP0 ; blocktris.c:849      POP16 RP0
.org 0x1684
    ADD16 RP0,RP1 ; blocktris.c:850      ADD16 RP0,RP1
.org 0x1686
    PUSH16 RP0 ; blocktris.c:851      PUSH16 RP0
.org 0x1688
    LDXI R0,[RP3+0] ; blocktris.c:852      LDXI R0,[RP3+0]
.org 0x168B
    LDI R1,0x00 ; blocktris.c:853      LDI R1,0
.org 0x168E
    SHL R0 ; blocktris.c:854      SHL R0
.org 0x1690
    RCL R1 ; blocktris.c:855      RCL R1
.org 0x1692
    MOV16 RP1,RP0 ; blocktris.c:856      MOV16 RP1,RP0
.org 0x1694
    POP16 RP0 ; blocktris.c:857      POP16 RP0
.org 0x1696
    ADD16 RP0,RP1 ; blocktris.c:858      ADD16 RP0,RP1
.org 0x1698
    PUSH16 RP0 ; blocktris.c:859      PUSH16 RP0
.org 0x169A
    CALL 0x11A6 ; blocktris.c:860      CALL c_61646472657373
.org 0x169D
    ADJSP +2 ; blocktris.c:861      ADJSP +2
.org 0x169F
    LDXI R0,[RP3+2] ; blocktris.c:862      LDXI R0,[RP3+2]
.org 0x16A2
    LDI R1,0x00 ; blocktris.c:863      LDI R1,0
.org 0x16A5
    LDI R1,0x00 ; blocktris.c:864      LDI R1,0
.org 0x16A8
    PUSH16 RP0 ; blocktris.c:865      PUSH16 RP0
.org 0x16AA
    CALL 0x11F3 ; blocktris.c:866      CALL c_74696C65
.org 0x16AD
    ADJSP +2 ; blocktris.c:867      ADJSP +2
.org 0x16AF
    LDI16 RP0,0x0000 ; blocktris.c:869      LDI16 RP0,0
.org 0x16B3
    LDI16 RP1,0x0008 ; blocktris.c:871      LDI16 RP1,8
.org 0x16B7
    ADD16 RP3,RP1 ; blocktris.c:872      ADD16 RP3,RP1
.org 0x16B9
    RET ; blocktris.c:873      RET
.org 0x16BA
    LDI16 RP1,0x0008 ; blocktris.c:877      LDI16 RP1,8
.org 0x16BE
    SUB16 RP3,RP1 ; blocktris.c:878      SUB16 RP3,RP1
.org 0x16C0
    LDI16 RP1,0xA000 ; blocktris.c:879      LDI16 RP1,0xA000
.org 0x16C4
    CMP16 RP3,RP1 ; blocktris.c:880      CMP16 RP3,RP1
.org 0x16C6
    BHS +3 ; blocktris.c:881      BHS +3
.org 0x16C8
    JMP 0x3AB2 ; blocktris.c:882      JMP __frame_fault
.org 0x16CB
    LDI16 RP0,0xF100 ; blocktris.c:885      LDI16 RP0,0xF100
.org 0x16CF
    PUSH16 RP0 ; blocktris.c:886      PUSH16 RP0
.org 0x16D1
    LDI16 RP0,0x0000 ; blocktris.c:887      LDI16 RP0,0x0000
.org 0x16D5
    LDI R1,0x00 ; blocktris.c:888      LDI R1,0
.org 0x16D8
    POP16 RP1 ; blocktris.c:889      POP16 RP1
.org 0x16DA
    STX [RP1],R0 ; blocktris.c:890      STX [RP1],R0
.org 0x16DC
    LDI16 RP0,0xD600 ; blocktris.c:891      LDI16 RP0,0xD600
.org 0x16E0
    PUSH16 RP0 ; blocktris.c:892      PUSH16 RP0
.org 0x16E2
    CALL 0x11A6 ; blocktris.c:893      CALL c_61646472657373
.org 0x16E5
    ADJSP +2 ; blocktris.c:894      ADJSP +2
.org 0x16E7
    LDI16 RP0,0x0000 ; blocktris.c:895      LDI16 RP0,0x0000
.org 0x16EB
    STXI16 [RP3+0],RP0 ; blocktris.c:896      STXI16 [RP3+0],RP0
.org 0x16EE
    JR +22 ; blocktris.c:897      JR L_62
.org 0x16F0
    LDI16 RP0,0x0000 ; blocktris.c:899      LDI16 RP0,0x0000
.org 0x16F4
    LDI R1,0x00 ; blocktris.c:900      LDI R1,0
.org 0x16F7
    PUSH16 RP0 ; blocktris.c:901      PUSH16 RP0
.org 0x16F9
    CALL 0x11F3 ; blocktris.c:902      CALL c_74696C65
.org 0x16FC
    ADJSP +2 ; blocktris.c:903      ADJSP +2
.org 0x16FE
    LDXI16 RP0,[RP3+0] ; blocktris.c:905      LDXI16 RP0,[RP3+0]
.org 0x1701
    INC16 RP0 ; blocktris.c:906      INC16 RP0
.org 0x1703
    STXI16 [RP3+0],RP0 ; blocktris.c:907      STXI16 [RP3+0],RP0
.org 0x1706
    LDXI16 RP0,[RP3+0] ; blocktris.c:909      LDXI16 RP0,[RP3+0]
.org 0x1709
    LDI16 RP1,0x0780 ; blocktris.c:910      LDI16 RP1,0x0780
.org 0x170D
    CMP16 RP0,RP1 ; blocktris.c:911      CMP16 RP0,RP1
.org 0x170F
    BLO -33 ; blocktris.c:912      BLO L_59
.org 0x1711
    LDI16 RP0,0x0000 ; blocktris.c:917      LDI16 RP0,0
.org 0x1715
    LDI16 RP1,0x0008 ; blocktris.c:919      LDI16 RP1,8
.org 0x1719
    ADD16 RP3,RP1 ; blocktris.c:920      ADD16 RP3,RP1
.org 0x171B
    RET ; blocktris.c:921      RET
.org 0x171C
    LDI16 RP1,0x0009 ; blocktris.c:925      LDI16 RP1,9
.org 0x1720
    SUB16 RP3,RP1 ; blocktris.c:926      SUB16 RP3,RP1
.org 0x1722
    LDI16 RP1,0xA000 ; blocktris.c:927      LDI16 RP1,0xA000
.org 0x1726
    CMP16 RP3,RP1 ; blocktris.c:928      CMP16 RP3,RP1
.org 0x1728
    BHS +3 ; blocktris.c:929      BHS +3
.org 0x172A
    JMP 0x3AB2 ; blocktris.c:930      JMP __frame_fault
.org 0x172D
    LDI16 RP0,0x9600 ; blocktris.c:940      LDI16 RP0,0x9600
.org 0x1731
    PUSH16 RP0 ; blocktris.c:941      PUSH16 RP0
.org 0x1733
    CALL 0x11A6 ; blocktris.c:942      CALL c_61646472657373
.org 0x1736
    ADJSP +2 ; blocktris.c:943      ADJSP +2
.org 0x1738
    LDI16 RP0,0x0000 ; blocktris.c:944      LDI16 RP0,0x0000
.org 0x173C
    LDI R1,0x00 ; blocktris.c:945      LDI R1,0
.org 0x173F
    STXI [RP3+0],R0 ; blocktris.c:946      STXI [RP3+0],R0
.org 0x1742
    JMP 0x1884 ; blocktris.c:947      JMP L_78
.org 0x1745
    LDI16 RP0,0x0000 ; blocktris.c:949      LDI16 RP0,0x0000
.org 0x1749
    LDI R1,0x00 ; blocktris.c:950      LDI R1,0
.org 0x174C
    STXI [RP3+2],R0 ; blocktris.c:951      STXI [RP3+2],R0
.org 0x174F
    JMP 0x1865 ; blocktris.c:952      JMP L_83
.org 0x1752
    LDI16 RP0,0x0000 ; blocktris.c:954      LDI16 RP0,0x0000
.org 0x1756
    LDI R1,0x00 ; blocktris.c:955      LDI R1,0
.org 0x1759
    STXI [RP3+1],R0 ; blocktris.c:956      STXI [RP3+1],R0
.org 0x175C
    JMP 0x1846 ; blocktris.c:957      JMP L_88
.org 0x175F
    LDI16 RP0,0x0000 ; blocktris.c:959      LDI16 RP0,0x0000
.org 0x1763
    LDI R1,0x00 ; blocktris.c:960      LDI R1,0
.org 0x1766
    STXI [RP3+5],R0 ; blocktris.c:961      STXI [RP3+5],R0
.org 0x1769
    LDI16 RP0,0x0000 ; blocktris.c:962      LDI16 RP0,0x0000
.org 0x176D
    LDI R1,0x00 ; blocktris.c:963      LDI R1,0
.org 0x1770
    STXI [RP3+6],R0 ; blocktris.c:964      STXI [RP3+6],R0
.org 0x1773
    LDXI R0,[RP3+0] ; blocktris.c:965      LDXI R0,[RP3+0]
.org 0x1776
    LDI R1,0x00 ; blocktris.c:966      LDI R1,0
.org 0x1779
    OR R0,R1 ; blocktris.c:967      OR R0,R1
.org 0x177B
    BNE +3 ; blocktris.c:968      BNE +3
.org 0x177D
    JMP 0x1808 ; blocktris.c:969      JMP L_90
.org 0x1780
    LDXI R0,[RP3+0] ; blocktris.c:970      LDXI R0,[RP3+0]
.org 0x1783
    LDI R1,0x00 ; blocktris.c:971      LDI R1,0
.org 0x1786
    LDI R1,0x00 ; blocktris.c:972      LDI R1,0
.org 0x1789
    STXI [RP3+5],R0 ; blocktris.c:973      STXI [RP3+5],R0
.org 0x178C
    LDXI R0,[RP3+0] ; blocktris.c:974      LDXI R0,[RP3+0]
.org 0x178F
    LDI R1,0x00 ; blocktris.c:975      LDI R1,0
.org 0x1792
    LDI R1,0x00 ; blocktris.c:976      LDI R1,0
.org 0x1795
    STXI [RP3+6],R0 ; blocktris.c:977      STXI [RP3+6],R0
.org 0x1798
    LDXI R0,[RP3+2] ; blocktris.c:978      LDXI R0,[RP3+2]
.org 0x179B
    LDI R1,0x00 ; blocktris.c:979      LDI R1,0
.org 0x179E
    OR R0,R1 ; blocktris.c:980      OR R0,R1
.org 0x17A0
    BNE +22 ; blocktris.c:981      BNE L_93
.org 0x17A2
    LDI16 RP0,0x000F ; blocktris.c:983      LDI16 RP0,0x000F
.org 0x17A6
    LDI R1,0x00 ; blocktris.c:984      LDI R1,0
.org 0x17A9
    STXI [RP3+5],R0 ; blocktris.c:985      STXI [RP3+5],R0
.org 0x17AC
    LDI16 RP0,0x000F ; blocktris.c:986      LDI16 RP0,0x000F
.org 0x17B0
    LDI R1,0x00 ; blocktris.c:987      LDI R1,0
.org 0x17B3
    STXI [RP3+6],R0 ; blocktris.c:988      STXI [RP3+6],R0
.org 0x17B6
    JR +80 ; blocktris.c:990      JR L_94
.org 0x17B8
    LDXI R0,[RP3+2] ; blocktris.c:992      LDXI R0,[RP3+2]
.org 0x17BB
    LDI R1,0x00 ; blocktris.c:993      LDI R1,0
.org 0x17BE
    LDI16 RP1,0x0007 ; blocktris.c:994      LDI16 RP1,0x0007
.org 0x17C2
    CMP16 RP0,RP1 ; blocktris.c:995      CMP16 RP0,RP1
.org 0x17C4
    BNE +22 ; blocktris.c:996      BNE L_96
.org 0x17C6
    LDI16 RP0,0x0001 ; blocktris.c:998      LDI16 RP0,0x0001
.org 0x17CA
    LDI R1,0x00 ; blocktris.c:999      LDI R1,0
.org 0x17CD
    STXI [RP3+5],R0 ; blocktris.c:1000      STXI [RP3+5],R0
.org 0x17D0
    LDI16 RP0,0x0001 ; blocktris.c:1001      LDI16 RP0,0x0001
.org 0x17D4
    LDI R1,0x00 ; blocktris.c:1002      LDI R1,0
.org 0x17D7
    STXI [RP3+6],R0 ; blocktris.c:1003      STXI [RP3+6],R0
.org 0x17DA
    JR +44 ; blocktris.c:1005      JR L_97
.org 0x17DC
    LDXI R0,[RP3+1] ; blocktris.c:1007      LDXI R0,[RP3+1]
.org 0x17DF
    LDI R1,0x00 ; blocktris.c:1008      LDI R1,0
.org 0x17E2
    OR R0,R1 ; blocktris.c:1009      OR R0,R1
.org 0x17E4
    BNE +10 ; blocktris.c:1010      BNE L_100
.org 0x17E6
    LDI16 RP0,0x000F ; blocktris.c:1012      LDI16 RP0,0x000F
.org 0x17EA
    LDI R1,0x00 ; blocktris.c:1013      LDI R1,0
.org 0x17ED
    STXI [RP3+5],R0 ; blocktris.c:1014      STXI [RP3+5],R0
.org 0x17F0
    LDXI R0,[RP3+1] ; blocktris.c:1016      LDXI R0,[RP3+1]
.org 0x17F3
    LDI R1,0x00 ; blocktris.c:1017      LDI R1,0
.org 0x17F6
    LDI16 RP1,0x0003 ; blocktris.c:1018      LDI16 RP1,0x0003
.org 0x17FA
    CMP16 RP0,RP1 ; blocktris.c:1019      CMP16 RP0,RP1
.org 0x17FC
    BNE +10 ; blocktris.c:1020      BNE L_102
.org 0x17FE
    LDI16 RP0,0x0001 ; blocktris.c:1022      LDI16 RP0,0x0001
.org 0x1802
    LDI R1,0x00 ; blocktris.c:1023      LDI R1,0
.org 0x1805
    STXI [RP3+6],R0 ; blocktris.c:1024      STXI [RP3+6],R0
.org 0x1808
    LDI16 RP0,0xF106 ; blocktris.c:1031      LDI16 RP0,0xF106
.org 0x180C
    PUSH16 RP0 ; blocktris.c:1032      PUSH16 RP0
.org 0x180E
    LDXI R0,[RP3+5] ; blocktris.c:1033      LDXI R0,[RP3+5]
.org 0x1811
    LDI R1,0x00 ; blocktris.c:1034      LDI R1,0
.org 0x1814
    SHL R0 ; blocktris.c:1035      SHL R0
.org 0x1816
    RCL R1 ; blocktris.c:1036      RCL R1
.org 0x1818
    SHL R0 ; blocktris.c:1037      SHL R0
.org 0x181A
    RCL R1 ; blocktris.c:1038      RCL R1
.org 0x181C
    SHL R0 ; blocktris.c:1039      SHL R0
.org 0x181E
    RCL R1 ; blocktris.c:1040      RCL R1
.org 0x1820
    SHL R0 ; blocktris.c:1041      SHL R0
.org 0x1822
    RCL R1 ; blocktris.c:1042      RCL R1
.org 0x1824
    LDXI R2,[RP3+6] ; blocktris.c:1043      LDXI R2,[RP3+6]
.org 0x1827
    LDI R3,0x00 ; blocktris.c:1044      LDI R3,0
.org 0x182A
    OR R0,R2 ; blocktris.c:1045      OR R0,R2
.org 0x182C
    OR R1,R3 ; blocktris.c:1046      OR R1,R3
.org 0x182E
    LDI R1,0x00 ; blocktris.c:1047      LDI R1,0
.org 0x1831
    LDI R1,0x00 ; blocktris.c:1048      LDI R1,0
.org 0x1834
    POP16 RP1 ; blocktris.c:1049      POP16 RP1
.org 0x1836
    STX [RP1],R0 ; blocktris.c:1050      STX [RP1],R0
.org 0x1838
    LDXI R0,[RP3+1] ; blocktris.c:1053      LDXI R0,[RP3+1]
.org 0x183B
    LDI R1,0x00 ; blocktris.c:1054      LDI R1,0
.org 0x183E
    INC16 RP0 ; blocktris.c:1055      INC16 RP0
.org 0x1840
    LDI R1,0x00 ; blocktris.c:1056      LDI R1,0
.org 0x1843
    STXI [RP3+1],R0 ; blocktris.c:1057      STXI [RP3+1],R0
.org 0x1846
    LDXI R0,[RP3+1] ; blocktris.c:1059      LDXI R0,[RP3+1]
.org 0x1849
    LDI R1,0x00 ; blocktris.c:1060      LDI R1,0
.org 0x184C
    LDI16 RP1,0x0004 ; blocktris.c:1061      LDI16 RP1,0x0004
.org 0x1850
    CMP16 RP0,RP1 ; blocktris.c:1062      CMP16 RP0,RP1
.org 0x1852
    BGE +3 ; blocktris.c:1063      BGE +3
.org 0x1854
    JMP 0x175F ; blocktris.c:1064      JMP L_85
.org 0x1857
    LDXI R0,[RP3+2] ; blocktris.c:1068      LDXI R0,[RP3+2]
.org 0x185A
    LDI R1,0x00 ; blocktris.c:1069      LDI R1,0
.org 0x185D
    INC16 RP0 ; blocktris.c:1070      INC16 RP0
.org 0x185F
    LDI R1,0x00 ; blocktris.c:1071      LDI R1,0
.org 0x1862
    STXI [RP3+2],R0 ; blocktris.c:1072      STXI [RP3+2],R0
.org 0x1865
    LDXI R0,[RP3+2] ; blocktris.c:1074      LDXI R0,[RP3+2]
.org 0x1868
    LDI R1,0x00 ; blocktris.c:1075      LDI R1,0
.org 0x186B
    LDI16 RP1,0x0008 ; blocktris.c:1076      LDI16 RP1,0x0008
.org 0x186F
    CMP16 RP0,RP1 ; blocktris.c:1077      CMP16 RP0,RP1
.org 0x1871
    BGE +3 ; blocktris.c:1078      BGE +3
.org 0x1873
    JMP 0x1752 ; blocktris.c:1079      JMP L_80
.org 0x1876
    LDXI R0,[RP3+0] ; blocktris.c:1083      LDXI R0,[RP3+0]
.org 0x1879
    LDI R1,0x00 ; blocktris.c:1084      LDI R1,0
.org 0x187C
    INC16 RP0 ; blocktris.c:1085      INC16 RP0
.org 0x187E
    LDI R1,0x00 ; blocktris.c:1086      LDI R1,0
.org 0x1881
    STXI [RP3+0],R0 ; blocktris.c:1087      STXI [RP3+0],R0
.org 0x1884
    LDXI R0,[RP3+0] ; blocktris.c:1089      LDXI R0,[RP3+0]
.org 0x1887
    LDI R1,0x00 ; blocktris.c:1090      LDI R1,0
.org 0x188A
    LDI16 RP1,0x000A ; blocktris.c:1091      LDI16 RP1,0x000A
.org 0x188E
    CMP16 RP0,RP1 ; blocktris.c:1092      CMP16 RP0,RP1
.org 0x1890
    BGE +3 ; blocktris.c:1093      BGE +3
.org 0x1892
    JMP 0x1745 ; blocktris.c:1094      JMP L_75
.org 0x1895
    LDI16 RP0,0x9A00 ; blocktris.c:1097      LDI16 RP0,0x9A00
.org 0x1899
    PUSH16 RP0 ; blocktris.c:1098      PUSH16 RP0
.org 0x189B
    CALL 0x11A6 ; blocktris.c:1099      CALL c_61646472657373
.org 0x189E
    ADJSP +2 ; blocktris.c:1100      ADJSP +2
.org 0x18A0
    LDI16 RP0,0x0000 ; blocktris.c:1101      LDI16 RP0,0x0000
.org 0x18A4
    STXI16 [RP3+7],RP0 ; blocktris.c:1102      STXI16 [RP3+7],RP0
.org 0x18A7
    LDI16 RP0,0x0000 ; blocktris.c:1103      LDI16 RP0,0x0000
.org 0x18AB
    LDI R1,0x00 ; blocktris.c:1104      LDI R1,0
.org 0x18AE
    STXI [RP3+0],R0 ; blocktris.c:1105      STXI [RP3+0],R0
.org 0x18B1
    JMP 0x19D9 ; blocktris.c:1106      JMP L_108
.org 0x18B4
    LDI16 RP0,0x0000 ; blocktris.c:1108      LDI16 RP0,0x0000
.org 0x18B8
    LDI R1,0x00 ; blocktris.c:1109      LDI R1,0
.org 0x18BB
    STXI [RP3+2],R0 ; blocktris.c:1110      STXI [RP3+2],R0
.org 0x18BE
    JMP 0x19BA ; blocktris.c:1111      JMP L_113
.org 0x18C1
    LDI16 RP0,0x0000 ; blocktris.c:1113      LDI16 RP0,0x0000
.org 0x18C5
    LDI R1,0x00 ; blocktris.c:1114      LDI R1,0
.org 0x18C8
    STXI [RP3+4],R0 ; blocktris.c:1115      STXI [RP3+4],R0
.org 0x18CB
    LDXI R0,[RP3+2] ; blocktris.c:1116      LDXI R0,[RP3+2]
.org 0x18CE
    LDI R1,0x00 ; blocktris.c:1117      LDI R1,0
.org 0x18D1
    LDI16 RP1,0x0007 ; blocktris.c:1118      LDI16 RP1,0x0007
.org 0x18D5
    CMP16 RP0,RP1 ; blocktris.c:1119      CMP16 RP0,RP1
.org 0x18D7
    BGE +35 ; blocktris.c:1120      BGE L_115
.org 0x18D9
    LDI16 RP0,0x80F0 ; blocktris.c:1122      LDI16 RP0,c_666F6E745F726F7773
.org 0x18DD
    PUSH16 RP0 ; blocktris.c:1123      PUSH16 RP0
.org 0x18DF
    LDXI16 RP0,[RP3+7] ; blocktris.c:1124      LDXI16 RP0,[RP3+7]
.org 0x18E2
    MOV16 RP2,RP0 ; blocktris.c:1125      MOV16 RP2,RP0
.org 0x18E4
    INC16 RP0 ; blocktris.c:1126      INC16 RP0
.org 0x18E6
    STXI16 [RP3+7],RP0 ; blocktris.c:1127      STXI16 [RP3+7],RP0
.org 0x18E9
    MOV16 RP0,RP2 ; blocktris.c:1128      MOV16 RP0,RP2
.org 0x18EB
    MOV16 RP1,RP0 ; blocktris.c:1129      MOV16 RP1,RP0
.org 0x18ED
    POP16 RP0 ; blocktris.c:1130      POP16 RP0
.org 0x18EF
    ADD16 RP0,RP1 ; blocktris.c:1131      ADD16 RP0,RP1
.org 0x18F1
    LDX R0,[RP0] ; blocktris.c:1132      LDX R0,[RP0]
.org 0x18F3
    LDI R1,0x00 ; blocktris.c:1133      LDI R1,0
.org 0x18F6
    LDI R1,0x00 ; blocktris.c:1134      LDI R1,0
.org 0x18F9
    STXI [RP3+4],R0 ; blocktris.c:1135      STXI [RP3+4],R0
.org 0x18FC
    LDXI R0,[RP3+4] ; blocktris.c:1137      LDXI R0,[RP3+4]
.org 0x18FF
    LDI R1,0x00 ; blocktris.c:1138      LDI R1,0
.org 0x1902
    SHL R0 ; blocktris.c:1139      SHL R0
.org 0x1904
    RCL R1 ; blocktris.c:1140      RCL R1
.org 0x1906
    SHL R0 ; blocktris.c:1141      SHL R0
.org 0x1908
    RCL R1 ; blocktris.c:1142      RCL R1
.org 0x190A
    LDI R1,0x00 ; blocktris.c:1143      LDI R1,0
.org 0x190D
    LDI R1,0x00 ; blocktris.c:1144      LDI R1,0
.org 0x1910
    STXI [RP3+4],R0 ; blocktris.c:1145      STXI [RP3+4],R0
.org 0x1913
    LDI16 RP0,0x0000 ; blocktris.c:1146      LDI16 RP0,0x0000
.org 0x1917
    LDI R1,0x00 ; blocktris.c:1147      LDI R1,0
.org 0x191A
    STXI [RP3+3],R0 ; blocktris.c:1148      STXI [RP3+3],R0
.org 0x191D
    JMP 0x199B ; blocktris.c:1149      JMP L_121
.org 0x1920
    LDI16 RP0,0x0000 ; blocktris.c:1151      LDI16 RP0,0x0000
.org 0x1924
    LDI R1,0x00 ; blocktris.c:1152      LDI R1,0
.org 0x1927
    STXI [RP3+5],R0 ; blocktris.c:1153      STXI [RP3+5],R0
.org 0x192A
    LDXI R0,[RP3+4] ; blocktris.c:1154      LDXI R0,[RP3+4]
.org 0x192D
    LDI R1,0x00 ; blocktris.c:1155      LDI R1,0
.org 0x1930
    ANDI R0,0x80 ; blocktris.c:1156      ANDI R0,128
.org 0x1933
    LDI R1,0x00 ; blocktris.c:1157      LDI R1,0
.org 0x1936
    OR R0,R1 ; blocktris.c:1158      OR R0,R1
.org 0x1938
    BEQ +10 ; blocktris.c:1159      BEQ L_123
.org 0x193A
    LDI16 RP0,0x00F0 ; blocktris.c:1161      LDI16 RP0,0x00F0
.org 0x193E
    LDI R1,0x00 ; blocktris.c:1162      LDI R1,0
.org 0x1941
    STXI [RP3+5],R0 ; blocktris.c:1163      STXI [RP3+5],R0
.org 0x1944
    LDXI R0,[RP3+4] ; blocktris.c:1165      LDXI R0,[RP3+4]
.org 0x1947
    LDI R1,0x00 ; blocktris.c:1166      LDI R1,0
.org 0x194A
    ANDI R0,0x40 ; blocktris.c:1167      ANDI R0,64
.org 0x194D
    LDI R1,0x00 ; blocktris.c:1168      LDI R1,0
.org 0x1950
    OR R0,R1 ; blocktris.c:1169      OR R0,R1
.org 0x1952
    BEQ +15 ; blocktris.c:1170      BEQ L_125
.org 0x1954
    LDXI R0,[RP3+5] ; blocktris.c:1172      LDXI R0,[RP3+5]
.org 0x1957
    LDI R1,0x00 ; blocktris.c:1173      LDI R1,0
.org 0x195A
    ORI R0,0x0F ; blocktris.c:1174      ORI R0,15
.org 0x195D
    LDI R1,0x00 ; blocktris.c:1175      LDI R1,0
.org 0x1960
    STXI [RP3+5],R0 ; blocktris.c:1176      STXI [RP3+5],R0
.org 0x1963
    LDI16 RP0,0xF106 ; blocktris.c:1178      LDI16 RP0,0xF106
.org 0x1967
    PUSH16 RP0 ; blocktris.c:1179      PUSH16 RP0
.org 0x1969
    LDXI R0,[RP3+5] ; blocktris.c:1180      LDXI R0,[RP3+5]
.org 0x196C
    LDI R1,0x00 ; blocktris.c:1181      LDI R1,0
.org 0x196F
    LDI R1,0x00 ; blocktris.c:1182      LDI R1,0
.org 0x1972
    POP16 RP1 ; blocktris.c:1183      POP16 RP1
.org 0x1974
    STX [RP1],R0 ; blocktris.c:1184      STX [RP1],R0
.org 0x1976
    LDXI R0,[RP3+4] ; blocktris.c:1185      LDXI R0,[RP3+4]
.org 0x1979
    LDI R1,0x00 ; blocktris.c:1186      LDI R1,0
.org 0x197C
    SHL R0 ; blocktris.c:1187      SHL R0
.org 0x197E
    RCL R1 ; blocktris.c:1188      RCL R1
.org 0x1980
    SHL R0 ; blocktris.c:1189      SHL R0
.org 0x1982
    RCL R1 ; blocktris.c:1190      RCL R1
.org 0x1984
    LDI R1,0x00 ; blocktris.c:1191      LDI R1,0
.org 0x1987
    LDI R1,0x00 ; blocktris.c:1192      LDI R1,0
.org 0x198A
    STXI [RP3+4],R0 ; blocktris.c:1193      STXI [RP3+4],R0
.org 0x198D
    LDXI R0,[RP3+3] ; blocktris.c:1196      LDXI R0,[RP3+3]
.org 0x1990
    LDI R1,0x00 ; blocktris.c:1197      LDI R1,0
.org 0x1993
    INC16 RP0 ; blocktris.c:1198      INC16 RP0
.org 0x1995
    LDI R1,0x00 ; blocktris.c:1199      LDI R1,0
.org 0x1998
    STXI [RP3+3],R0 ; blocktris.c:1200      STXI [RP3+3],R0
.org 0x199B
    LDXI R0,[RP3+3] ; blocktris.c:1202      LDXI R0,[RP3+3]
.org 0x199E
    LDI R1,0x00 ; blocktris.c:1203      LDI R1,0
.org 0x19A1
    LDI16 RP1,0x0004 ; blocktris.c:1204      LDI16 RP1,0x0004
.org 0x19A5
    CMP16 RP0,RP1 ; blocktris.c:1205      CMP16 RP0,RP1
.org 0x19A7
    BGE +3 ; blocktris.c:1206      BGE +3
.org 0x19A9
    JMP 0x1920 ; blocktris.c:1207      JMP L_118
.org 0x19AC
    LDXI R0,[RP3+2] ; blocktris.c:1212      LDXI R0,[RP3+2]
.org 0x19AF
    LDI R1,0x00 ; blocktris.c:1213      LDI R1,0
.org 0x19B2
    INC16 RP0 ; blocktris.c:1214      INC16 RP0
.org 0x19B4
    LDI R1,0x00 ; blocktris.c:1215      LDI R1,0
.org 0x19B7
    STXI [RP3+2],R0 ; blocktris.c:1216      STXI [RP3+2],R0
.org 0x19BA
    LDXI R0,[RP3+2] ; blocktris.c:1218      LDXI R0,[RP3+2]
.org 0x19BD
    LDI R1,0x00 ; blocktris.c:1219      LDI R1,0
.org 0x19C0
    LDI16 RP1,0x0008 ; blocktris.c:1220      LDI16 RP1,0x0008
.org 0x19C4
    CMP16 RP0,RP1 ; blocktris.c:1221      CMP16 RP0,RP1
.org 0x19C6
    BGE +3 ; blocktris.c:1222      BGE +3
.org 0x19C8
    JMP 0x18C1 ; blocktris.c:1223      JMP L_110
.org 0x19CB
    LDXI R0,[RP3+0] ; blocktris.c:1227      LDXI R0,[RP3+0]
.org 0x19CE
    LDI R1,0x00 ; blocktris.c:1228      LDI R1,0
.org 0x19D1
    INC16 RP0 ; blocktris.c:1229      INC16 RP0
.org 0x19D3
    LDI R1,0x00 ; blocktris.c:1230      LDI R1,0
.org 0x19D6
    STXI [RP3+0],R0 ; blocktris.c:1231      STXI [RP3+0],R0
.org 0x19D9
    LDXI R0,[RP3+0] ; blocktris.c:1233      LDXI R0,[RP3+0]
.org 0x19DC
    LDI R1,0x00 ; blocktris.c:1234      LDI R1,0
.org 0x19DF
    LDI16 RP1,0x0024 ; blocktris.c:1235      LDI16 RP1,0x0024
.org 0x19E3
    CMP16 RP0,RP1 ; blocktris.c:1236      CMP16 RP0,RP1
.org 0x19E5
    BGE +3 ; blocktris.c:1237      BGE +3
.org 0x19E7
    JMP 0x18B4 ; blocktris.c:1238      JMP L_105
.org 0x19EA
    LDI16 RP0,0x0000 ; blocktris.c:1242      LDI16 RP0,0
.org 0x19EE
    LDI16 RP1,0x0009 ; blocktris.c:1244      LDI16 RP1,9
.org 0x19F2
    ADD16 RP3,RP1 ; blocktris.c:1245      ADD16 RP3,RP1
.org 0x19F4
    RET ; blocktris.c:1246      RET
.org 0x19F5
    LDI16 RP1,0x000C ; blocktris.c:1250      LDI16 RP1,12
.org 0x19F9
    SUB16 RP3,RP1 ; blocktris.c:1251      SUB16 RP3,RP1
.org 0x19FB
    LDI16 RP1,0xA000 ; blocktris.c:1252      LDI16 RP1,0xA000
.org 0x19FF
    CMP16 RP3,RP1 ; blocktris.c:1253      CMP16 RP3,RP1
.org 0x1A01
    BHS +3 ; blocktris.c:1254      BHS +3
.org 0x1A03
    JMP 0x3AB2 ; blocktris.c:1255      JMP __frame_fault
.org 0x1A06
    LDS16 RP0,[SP+6] ; blocktris.c:1256      LDS16 RP0,[SP+6]
.org 0x1A09
    STXI [RP3+0],R0 ; blocktris.c:1257      STXI [RP3+0],R0
.org 0x1A0C
    LDS16 RP0,[SP+4] ; blocktris.c:1258      LDS16 RP0,[SP+4]
.org 0x1A0F
    STXI [RP3+1],R0 ; blocktris.c:1259      STXI [RP3+1],R0
.org 0x1A12
    LDS16 RP0,[SP+2] ; blocktris.c:1260      LDS16 RP0,[SP+2]
.org 0x1A15
    STXI16 [RP3+2],RP0 ; blocktris.c:1261      STXI16 [RP3+2],RP0
.org 0x1A18
    LDI16 RP0,0x0000 ; blocktris.c:1264      LDI16 RP0,0x0000
.org 0x1A1C
    LDI R1,0x00 ; blocktris.c:1265      LDI R1,0
.org 0x1A1F
    STXI [RP3+4],R0 ; blocktris.c:1266      STXI [RP3+4],R0
.org 0x1A22
    JR +103 ; blocktris.c:1267      JR L_135
.org 0x1A24
    LDXI R0,[RP3+0] ; blocktris.c:1269      LDXI R0,[RP3+0]
.org 0x1A27
    LDI R1,0x00 ; blocktris.c:1270      LDI R1,0
.org 0x1A2A
    LDI16 RP1,0x0004 ; blocktris.c:1271      LDI16 RP1,0x0004
.org 0x1A2E
    ADD16 RP0,RP1 ; blocktris.c:1272      ADD16 RP0,RP1
.org 0x1A30
    LDXI R2,[RP3+4] ; blocktris.c:1273      LDXI R2,[RP3+4]
.org 0x1A33
    LDI R3,0x00 ; blocktris.c:1274      LDI R3,0
.org 0x1A36
    SUB16 RP0,RP1 ; blocktris.c:1275      SUB16 RP0,RP1
.org 0x1A38
    LDI R1,0x00 ; blocktris.c:1276      LDI R1,0
.org 0x1A3B
    LDI R1,0x00 ; blocktris.c:1277      LDI R1,0
.org 0x1A3E
    PUSH16 RP0 ; blocktris.c:1278      PUSH16 RP0
.org 0x1A40
    LDXI R0,[RP3+1] ; blocktris.c:1279      LDXI R0,[RP3+1]
.org 0x1A43
    LDI R1,0x00 ; blocktris.c:1280      LDI R1,0
.org 0x1A46
    LDI R1,0x00 ; blocktris.c:1281      LDI R1,0
.org 0x1A49
    PUSH16 RP0 ; blocktris.c:1282      PUSH16 RP0
.org 0x1A4B
    LDI16 RP0,0x003A ; blocktris.c:1283      LDI16 RP0,0x003A
.org 0x1A4F
    PUSH16 RP0 ; blocktris.c:1284      PUSH16 RP0
.org 0x1A51
    LDXI16 RP0,[RP3+2] ; blocktris.c:1285      LDXI16 RP0,[RP3+2]
.org 0x1A54
    LDI16 RP1,0x000A ; blocktris.c:1286      LDI16 RP1,0x000A
.org 0x1A58
    CALL 0x3AEF ; blocktris.c:1287      CALL __udiv
.org 0x1A5B
    MOV16 RP0,RP2 ; blocktris.c:1288      MOV16 RP0,RP2
.org 0x1A5D
    MOV16 RP1,RP0 ; blocktris.c:1289      MOV16 RP1,RP0
.org 0x1A5F
    POP16 RP0 ; blocktris.c:1290      POP16 RP0
.org 0x1A61
    ADD16 RP0,RP1 ; blocktris.c:1291      ADD16 RP0,RP1
.org 0x1A63
    LDI R1,0x00 ; blocktris.c:1292      LDI R1,0
.org 0x1A66
    LDI R1,0x00 ; blocktris.c:1293      LDI R1,0
.org 0x1A69
    PUSH16 RP0 ; blocktris.c:1294      PUSH16 RP0
.org 0x1A6B
    CALL 0x1635 ; blocktris.c:1295      CALL c_707574
.org 0x1A6E
    ADJSP +6 ; blocktris.c:1296      ADJSP +6
.org 0x1A70
    LDXI16 RP0,[RP3+2] ; blocktris.c:1297      LDXI16 RP0,[RP3+2]
.org 0x1A73
    LDI16 RP1,0x000A ; blocktris.c:1298      LDI16 RP1,0x000A
.org 0x1A77
    CALL 0x3AEF ; blocktris.c:1299      CALL __udiv
.org 0x1A7A
    STXI16 [RP3+2],RP0 ; blocktris.c:1300      STXI16 [RP3+2],RP0
.org 0x1A7D
    LDXI R0,[RP3+4] ; blocktris.c:1303      LDXI R0,[RP3+4]
.org 0x1A80
    LDI R1,0x00 ; blocktris.c:1304      LDI R1,0
.org 0x1A83
    INC16 RP0 ; blocktris.c:1305      INC16 RP0
.org 0x1A85
    LDI R1,0x00 ; blocktris.c:1306      LDI R1,0
.org 0x1A88
    STXI [RP3+4],R0 ; blocktris.c:1307      STXI [RP3+4],R0
.org 0x1A8B
    LDXI R0,[RP3+4] ; blocktris.c:1309      LDXI R0,[RP3+4]
.org 0x1A8E
    LDI R1,0x00 ; blocktris.c:1310      LDI R1,0
.org 0x1A91
    LDI16 RP1,0x0005 ; blocktris.c:1311      LDI16 RP1,0x0005
.org 0x1A95
    CMP16 RP0,RP1 ; blocktris.c:1312      CMP16 RP0,RP1
.org 0x1A97
    BLT -117 ; blocktris.c:1313      BLT L_132
.org 0x1A99
    LDI16 RP0,0x0000 ; blocktris.c:1318      LDI16 RP0,0
.org 0x1A9D
    LDI16 RP1,0x000C ; blocktris.c:1320      LDI16 RP1,12
.org 0x1AA1
    ADD16 RP3,RP1 ; blocktris.c:1321      ADD16 RP3,RP1
.org 0x1AA3
    RET ; blocktris.c:1322      RET
.org 0x1AA4
    LDI16 RP1,0x0008 ; blocktris.c:1326      LDI16 RP1,8
.org 0x1AA8
    SUB16 RP3,RP1 ; blocktris.c:1327      SUB16 RP3,RP1
.org 0x1AAA
    LDI16 RP1,0xA000 ; blocktris.c:1328      LDI16 RP1,0xA000
.org 0x1AAE
    CMP16 RP3,RP1 ; blocktris.c:1329      CMP16 RP3,RP1
.org 0x1AB0
    BHS +3 ; blocktris.c:1330      BHS +3
.org 0x1AB2
    JMP 0x3AB2 ; blocktris.c:1331      JMP __frame_fault
.org 0x1AB5
    LDI16 RP0,0x0000 ; blocktris.c:1334      LDI16 RP0,0x0000
.org 0x1AB9
    LDI R1,0x00 ; blocktris.c:1335      LDI R1,0
.org 0x1ABC
    STXI [RP3+0],R0 ; blocktris.c:1336      STXI [RP3+0],R0
.org 0x1ABF
    JR +30 ; blocktris.c:1337      JR L_145
.org 0x1AC1
    LDXI R0,[RP3+0] ; blocktris.c:1339      LDXI R0,[RP3+0]
.org 0x1AC4
    LDI R1,0x00 ; blocktris.c:1340      LDI R1,0
.org 0x1AC7
    LDI R1,0x00 ; blocktris.c:1341      LDI R1,0
.org 0x1ACA
    PUSH16 RP0 ; blocktris.c:1342      PUSH16 RP0
.org 0x1ACC
    CALL 0x1506 ; blocktris.c:1343      CALL c_6B696C6C5F766F696365
.org 0x1ACF
    ADJSP +2 ; blocktris.c:1344      ADJSP +2
.org 0x1AD1
    LDXI R0,[RP3+0] ; blocktris.c:1346      LDXI R0,[RP3+0]
.org 0x1AD4
    LDI R1,0x00 ; blocktris.c:1347      LDI R1,0
.org 0x1AD7
    INC16 RP0 ; blocktris.c:1348      INC16 RP0
.org 0x1AD9
    LDI R1,0x00 ; blocktris.c:1349      LDI R1,0
.org 0x1ADC
    STXI [RP3+0],R0 ; blocktris.c:1350      STXI [RP3+0],R0
.org 0x1ADF
    LDXI R0,[RP3+0] ; blocktris.c:1352      LDXI R0,[RP3+0]
.org 0x1AE2
    LDI R1,0x00 ; blocktris.c:1353      LDI R1,0
.org 0x1AE5
    LDI16 RP1,0x0008 ; blocktris.c:1354      LDI16 RP1,0x0008
.org 0x1AE9
    CMP16 RP0,RP1 ; blocktris.c:1355      CMP16 RP0,RP1
.org 0x1AEB
    BLT -44 ; blocktris.c:1356      BLT L_142
.org 0x1AED
    LDI16 RP0,0x0000 ; blocktris.c:1360      LDI16 RP0,0x0000
.org 0x1AF1
    LDI R1,0x00 ; blocktris.c:1361      LDI R1,0
.org 0x1AF4
    ST [0x850D],R0 ; blocktris.c:1362      ST [c_6678+0],R0
.org 0x1AF8
    LDI16 RP0,0x0000 ; blocktris.c:1364      LDI16 RP0,0
.org 0x1AFC
    LDI16 RP1,0x0008 ; blocktris.c:1366      LDI16 RP1,8
.org 0x1B00
    ADD16 RP3,RP1 ; blocktris.c:1367      ADD16 RP3,RP1
.org 0x1B02
    RET ; blocktris.c:1368      RET
.org 0x1B03
    LDI16 RP1,0x000A ; blocktris.c:1372      LDI16 RP1,10
.org 0x1B07
    SUB16 RP3,RP1 ; blocktris.c:1373      SUB16 RP3,RP1
.org 0x1B09
    LDI16 RP1,0xA000 ; blocktris.c:1374      LDI16 RP1,0xA000
.org 0x1B0D
    CMP16 RP3,RP1 ; blocktris.c:1375      CMP16 RP3,RP1
.org 0x1B0F
    BHS +3 ; blocktris.c:1376      BHS +3
.org 0x1B11
    JMP 0x3AB2 ; blocktris.c:1377      JMP __frame_fault
.org 0x1B14
    LDS16 RP0,[SP+2] ; blocktris.c:1378      LDS16 RP0,[SP+2]
.org 0x1B17
    STXI [RP3+0],R0 ; blocktris.c:1379      STXI [RP3+0],R0
.org 0x1B1A
    LDXI R0,[RP3+0] ; blocktris.c:1381      LDXI R0,[RP3+0]
.org 0x1B1D
    LDI R1,0x00 ; blocktris.c:1382      LDI R1,0
.org 0x1B20
    LDI R1,0x00 ; blocktris.c:1383      LDI R1,0
.org 0x1B23
    ST [0x850E],R0 ; blocktris.c:1384      ST [c_66785F6B696E64+0],R0
.org 0x1B27
    LDI16 RP0,0x0005 ; blocktris.c:1385      LDI16 RP0,0x0005
.org 0x1B2B
    LDI R1,0x00 ; blocktris.c:1386      LDI R1,0
.org 0x1B2E
    ST [0x850D],R0 ; blocktris.c:1387      ST [c_6678+0],R0
.org 0x1B32
    LDI16 RP0,0x0003 ; blocktris.c:1388      LDI16 RP0,0x0003
.org 0x1B36
    LDI R1,0x00 ; blocktris.c:1389      LDI R1,0
.org 0x1B39
    PUSH16 RP0 ; blocktris.c:1390      PUSH16 RP0
.org 0x1B3B
    CALL 0x1506 ; blocktris.c:1391      CALL c_6B696C6C5F766F696365
.org 0x1B3E
    ADJSP +2 ; blocktris.c:1392      ADJSP +2
.org 0x1B40
    LDI16 RP0,0x0003 ; blocktris.c:1393      LDI16 RP0,0x0003
.org 0x1B44
    LDI R1,0x00 ; blocktris.c:1394      LDI R1,0
.org 0x1B47
    PUSH16 RP0 ; blocktris.c:1395      PUSH16 RP0
.org 0x1B49
    LDXI R0,[RP3+0] ; blocktris.c:1396      LDXI R0,[RP3+0]
.org 0x1B4C
    LDI R1,0x00 ; blocktris.c:1397      LDI R1,0
.org 0x1B4F
    LDI16 RP1,0x0003 ; blocktris.c:1398      LDI16 RP1,0x0003
.org 0x1B53
    CMP16 RP0,RP1 ; blocktris.c:1399      CMP16 RP0,RP1
.org 0x1B55
    BNE +6 ; blocktris.c:1400      BNE L_149
.org 0x1B57
    LDI16 RP0,0x002B ; blocktris.c:1402      LDI16 RP0,0x002B
.org 0x1B5B
    JR +44 ; blocktris.c:1403      JR L_150
.org 0x1B5D
    LDXI R0,[RP3+0] ; blocktris.c:1405      LDXI R0,[RP3+0]
.org 0x1B60
    LDI R1,0x00 ; blocktris.c:1406      LDI R1,0
.org 0x1B63
    LDI16 RP1,0x0002 ; blocktris.c:1407      LDI16 RP1,0x0002
.org 0x1B67
    CMP16 RP0,RP1 ; blocktris.c:1408      CMP16 RP0,RP1
.org 0x1B69
    BNE +6 ; blocktris.c:1409      BNE L_151
.org 0x1B6B
    LDI16 RP0,0x0019 ; blocktris.c:1411      LDI16 RP0,0x0019
.org 0x1B6F
    JR +24 ; blocktris.c:1412      JR L_152
.org 0x1B71
    LDXI R0,[RP3+0] ; blocktris.c:1414      LDXI R0,[RP3+0]
.org 0x1B74
    LDI R1,0x00 ; blocktris.c:1415      LDI R1,0
.org 0x1B77
    LDI16 RP1,0x0001 ; blocktris.c:1416      LDI16 RP1,0x0001
.org 0x1B7B
    CMP16 RP0,RP1 ; blocktris.c:1417      CMP16 RP0,RP1
.org 0x1B7D
    BNE +6 ; blocktris.c:1418      BNE L_153
.org 0x1B7F
    LDI16 RP0,0x0023 ; blocktris.c:1420      LDI16 RP0,0x0023
.org 0x1B83
    JR +4 ; blocktris.c:1421      JR L_154
.org 0x1B85
    LDI16 RP0,0x0012 ; blocktris.c:1423      LDI16 RP0,0x0012
.org 0x1B89
    LDI R1,0x00 ; blocktris.c:1427      LDI R1,0
.org 0x1B8C
    LDI R1,0x00 ; blocktris.c:1428      LDI R1,0
.org 0x1B8F
    PUSH16 RP0 ; blocktris.c:1429      PUSH16 RP0
.org 0x1B91
    CALL 0x154C ; blocktris.c:1430      CALL c_7468656D655F6E6F7465
.org 0x1B94
    ADJSP +4 ; blocktris.c:1431      ADJSP +4
.org 0x1B96
    LDI16 RP0,0x0000 ; blocktris.c:1433      LDI16 RP0,0
.org 0x1B9A
    LDI16 RP1,0x000A ; blocktris.c:1435      LDI16 RP1,10
.org 0x1B9E
    ADD16 RP3,RP1 ; blocktris.c:1436      ADD16 RP3,RP1
.org 0x1BA0
    RET ; blocktris.c:1437      RET
.org 0x1BA1
    LDI16 RP1,0x000C ; blocktris.c:1441      LDI16 RP1,12
.org 0x1BA5
    SUB16 RP3,RP1 ; blocktris.c:1442      SUB16 RP3,RP1
.org 0x1BA7
    LDI16 RP1,0xA000 ; blocktris.c:1443      LDI16 RP1,0xA000
.org 0x1BAB
    CMP16 RP3,RP1 ; blocktris.c:1444      CMP16 RP3,RP1
.org 0x1BAD
    BHS +3 ; blocktris.c:1445      BHS +3
.org 0x1BAF
    JMP 0x3AB2 ; blocktris.c:1446      JMP __frame_fault
.org 0x1BB2
    LDI16 RP0,0x0002 ; blocktris.c:1448      LDI16 RP0,0x0002
.org 0x1BB6
    LDI R1,0x00 ; blocktris.c:1449      LDI R1,0
.org 0x1BB9
    ST [0x8508],R0 ; blocktris.c:1450      ST [c_7374617465+0],R0
.org 0x1BBD
    CALL 0x1AA4 ; blocktris.c:1451      CALL c_73696C656E6365
.org 0x1BC0
    LDI16 RP0,0x0000 ; blocktris.c:1452      LDI16 RP0,0x0000
.org 0x1BC4
    LDI R1,0x00 ; blocktris.c:1453      LDI R1,0
.org 0x1BC7
    ST [0x853C],R0 ; blocktris.c:1454      ST [c_656E645F73746570+0],R0
.org 0x1BCB
    LDI16 RP0,0x0000 ; blocktris.c:1455      LDI16 RP0,0x0000
.org 0x1BCF
    LDI R1,0x00 ; blocktris.c:1456      LDI R1,0
.org 0x1BD2
    ST [0x853D],R0 ; blocktris.c:1457      ST [c_656E645F636C6F636B+0],R0
.org 0x1BD6
    LDI16 RP0,0x0017 ; blocktris.c:1458      LDI16 RP0,0x0017
.org 0x1BDA
    LDI R1,0x00 ; blocktris.c:1459      LDI R1,0
.org 0x1BDD
    PUSH16 RP0 ; blocktris.c:1460      PUSH16 RP0
.org 0x1BDF
    LDI16 RP0,0x001B ; blocktris.c:1461      LDI16 RP0,0x001B
.org 0x1BE3
    LDI R1,0x00 ; blocktris.c:1462      LDI R1,0
.org 0x1BE6
    PUSH16 RP0 ; blocktris.c:1463      PUSH16 RP0
.org 0x1BE8
    LDI16 RP0,0x3B2B ; blocktris.c:1464      LDI16 RP0,str_0
.org 0x1BEC
    PUSH16 RP0 ; blocktris.c:1465      PUSH16 RP0
.org 0x1BEE
    CALL 0x1308 ; blocktris.c:1466      CALL c_746578745F6174
.org 0x1BF1
    ADJSP +6 ; blocktris.c:1467      ADJSP +6
.org 0x1BF3
    LDI16 RP0,0x0005 ; blocktris.c:1468      LDI16 RP0,0x0005
.org 0x1BF7
    LDI R1,0x00 ; blocktris.c:1469      LDI R1,0
.org 0x1BFA
    PUSH16 RP0 ; blocktris.c:1470      PUSH16 RP0
.org 0x1BFC
    LDI16 RP0,0x001C ; blocktris.c:1471      LDI16 RP0,0x001C
.org 0x1C00
    LDI R1,0x00 ; blocktris.c:1472      LDI R1,0
.org 0x1C03
    PUSH16 RP0 ; blocktris.c:1473      PUSH16 RP0
.org 0x1C05
    LDI16 RP0,0x3B35 ; blocktris.c:1474      LDI16 RP0,str_1
.org 0x1C09
    PUSH16 RP0 ; blocktris.c:1475      PUSH16 RP0
.org 0x1C0B
    CALL 0x1308 ; blocktris.c:1476      CALL c_746578745F6174
.org 0x1C0E
    ADJSP +6 ; blocktris.c:1477      ADJSP +6
.org 0x1C10
    LDI16 RP0,0x0000 ; blocktris.c:1479      LDI16 RP0,0
.org 0x1C14
    LDI16 RP1,0x000C ; blocktris.c:1481      LDI16 RP1,12
.org 0x1C18
    ADD16 RP3,RP1 ; blocktris.c:1482      ADD16 RP3,RP1
.org 0x1C1A
    RET ; blocktris.c:1483      RET
.org 0x1C1B
    LDI16 RP1,0x000A ; blocktris.c:1487      LDI16 RP1,10
.org 0x1C1F
    SUB16 RP3,RP1 ; blocktris.c:1488      SUB16 RP3,RP1
.org 0x1C21
    LDI16 RP1,0xA000 ; blocktris.c:1489      LDI16 RP1,0xA000
.org 0x1C25
    CMP16 RP3,RP1 ; blocktris.c:1490      CMP16 RP3,RP1
.org 0x1C27
    BHS +3 ; blocktris.c:1491      BHS +3
.org 0x1C29
    JMP 0x3AB2 ; blocktris.c:1492      JMP __frame_fault
.org 0x1C2C
    LD R0,[0x853C] ; blocktris.c:1494      LD R0,[c_656E645F73746570]
.org 0x1C30
    LDI R1,0x00 ; blocktris.c:1495      LDI R1,0
.org 0x1C33
    LDI16 RP1,0x0018 ; blocktris.c:1496      LDI16 RP1,0x0018
.org 0x1C37
    CMP16 RP0,RP1 ; blocktris.c:1497      CMP16 RP0,RP1
.org 0x1C39
    BLT +7 ; blocktris.c:1498      BLT L_161
.org 0x1C3B
    LDI16 RP0,0x0000 ; blocktris.c:1500      LDI16 RP0,0
.org 0x1C3F
    JMP 0x1D04 ; blocktris.c:1501      JMP L_158
.org 0x1C42
    LD R0,[0x853D] ; blocktris.c:1503      LD R0,[c_656E645F636C6F636B]
.org 0x1C46
    LDI R1,0x00 ; blocktris.c:1504      LDI R1,0
.org 0x1C49
    OR R0,R1 ; blocktris.c:1505      OR R0,R1
.org 0x1C4B
    BEQ +23 ; blocktris.c:1506      BEQ L_163
.org 0x1C4D
    LD R0,[0x853D] ; blocktris.c:1508      LD R0,[c_656E645F636C6F636B]
.org 0x1C51
    LDI R1,0x00 ; blocktris.c:1509      LDI R1,0
.org 0x1C54
    DEC16 RP0 ; blocktris.c:1510      DEC16 RP0
.org 0x1C56
    LDI R1,0x00 ; blocktris.c:1511      LDI R1,0
.org 0x1C59
    ST [0x853D],R0 ; blocktris.c:1512      ST [c_656E645F636C6F636B+0],R0
.org 0x1C5D
    LDI16 RP0,0x0000 ; blocktris.c:1513      LDI16 RP0,0
.org 0x1C61
    JMP 0x1D04 ; blocktris.c:1514      JMP L_158
.org 0x1C64
    LDI16 RP0,0x0008 ; blocktris.c:1517      LDI16 RP0,0x0008
.org 0x1C68
    LDI R1,0x00 ; blocktris.c:1518      LDI R1,0
.org 0x1C6B
    ST [0x853D],R0 ; blocktris.c:1519      ST [c_656E645F636C6F636B+0],R0
.org 0x1C6F
    LDI16 RP0,0x0000 ; blocktris.c:1520      LDI16 RP0,0x0000
.org 0x1C73
    LDI R1,0x00 ; blocktris.c:1521      LDI R1,0
.org 0x1C76
    PUSH16 RP0 ; blocktris.c:1522      PUSH16 RP0
.org 0x1C78
    LDI16 RP0,0x853E ; blocktris.c:1523      LDI16 RP0,c_656E645F6C656164
.org 0x1C7C
    LD R2,[0x853C] ; blocktris.c:1524      LD R2,[c_656E645F73746570]
.org 0x1C80
    LDI R3,0x00 ; blocktris.c:1525      LDI R3,0
.org 0x1C83
    ADD16 RP0,RP1 ; blocktris.c:1526      ADD16 RP0,RP1
.org 0x1C85
    LDX R0,[RP0] ; blocktris.c:1527      LDX R0,[RP0]
.org 0x1C87
    LDI R1,0x00 ; blocktris.c:1528      LDI R1,0
.org 0x1C8A
    LDI R1,0x00 ; blocktris.c:1529      LDI R1,0
.org 0x1C8D
    PUSH16 RP0 ; blocktris.c:1530      PUSH16 RP0
.org 0x1C8F
    CALL 0x154C ; blocktris.c:1531      CALL c_7468656D655F6E6F7465
.org 0x1C92
    ADJSP +4 ; blocktris.c:1532      ADJSP +4
.org 0x1C94
    LDI16 RP0,0x0001 ; blocktris.c:1533      LDI16 RP0,0x0001
.org 0x1C98
    LDI R1,0x00 ; blocktris.c:1534      LDI R1,0
.org 0x1C9B
    PUSH16 RP0 ; blocktris.c:1535      PUSH16 RP0
.org 0x1C9D
    LDI16 RP0,0x8556 ; blocktris.c:1536      LDI16 RP0,c_656E645F62617373
.org 0x1CA1
    LD R2,[0x853C] ; blocktris.c:1537      LD R2,[c_656E645F73746570]
.org 0x1CA5
    LDI R3,0x00 ; blocktris.c:1538      LDI R3,0
.org 0x1CA8
    ADD16 RP0,RP1 ; blocktris.c:1539      ADD16 RP0,RP1
.org 0x1CAA
    LDX R0,[RP0] ; blocktris.c:1540      LDX R0,[RP0]
.org 0x1CAC
    LDI R1,0x00 ; blocktris.c:1541      LDI R1,0
.org 0x1CAF
    LDI R1,0x00 ; blocktris.c:1542      LDI R1,0
.org 0x1CB2
    PUSH16 RP0 ; blocktris.c:1543      PUSH16 RP0
.org 0x1CB4
    CALL 0x154C ; blocktris.c:1544      CALL c_7468656D655F6E6F7465
.org 0x1CB7
    ADJSP +4 ; blocktris.c:1545      ADJSP +4
.org 0x1CB9
    LDI16 RP0,0x0002 ; blocktris.c:1546      LDI16 RP0,0x0002
.org 0x1CBD
    LDI R1,0x00 ; blocktris.c:1547      LDI R1,0
.org 0x1CC0
    PUSH16 RP0 ; blocktris.c:1548      PUSH16 RP0
.org 0x1CC2
    LDI16 RP0,0x856E ; blocktris.c:1549      LDI16 RP0,c_656E645F617270
.org 0x1CC6
    LD R2,[0x853C] ; blocktris.c:1550      LD R2,[c_656E645F73746570]
.org 0x1CCA
    LDI R3,0x00 ; blocktris.c:1551      LDI R3,0
.org 0x1CCD
    ADD16 RP0,RP1 ; blocktris.c:1552      ADD16 RP0,RP1
.org 0x1CCF
    LDX R0,[RP0] ; blocktris.c:1553      LDX R0,[RP0]
.org 0x1CD1
    LDI R1,0x00 ; blocktris.c:1554      LDI R1,0
.org 0x1CD4
    LDI R1,0x00 ; blocktris.c:1555      LDI R1,0
.org 0x1CD7
    PUSH16 RP0 ; blocktris.c:1556      PUSH16 RP0
.org 0x1CD9
    CALL 0x154C ; blocktris.c:1557      CALL c_7468656D655F6E6F7465
.org 0x1CDC
    ADJSP +4 ; blocktris.c:1558      ADJSP +4
.org 0x1CDE
    LD R0,[0x853C] ; blocktris.c:1559      LD R0,[c_656E645F73746570]
.org 0x1CE2
    LDI R1,0x00 ; blocktris.c:1560      LDI R1,0
.org 0x1CE5
    INC16 RP0 ; blocktris.c:1561      INC16 RP0
.org 0x1CE7
    LDI R1,0x00 ; blocktris.c:1562      LDI R1,0
.org 0x1CEA
    ST [0x853C],R0 ; blocktris.c:1563      ST [c_656E645F73746570+0],R0
.org 0x1CEE
    LD R0,[0x853C] ; blocktris.c:1564      LD R0,[c_656E645F73746570]
.org 0x1CF2
    LDI R1,0x00 ; blocktris.c:1565      LDI R1,0
.org 0x1CF5
    LDI16 RP1,0x0018 ; blocktris.c:1566      LDI16 RP1,0x0018
.org 0x1CF9
    CMP16 RP0,RP1 ; blocktris.c:1567      CMP16 RP0,RP1
.org 0x1CFB
    BNE +3 ; blocktris.c:1568      BNE L_166
.org 0x1CFD
    CALL 0x1AA4 ; blocktris.c:1570      CALL c_73696C656E6365
.org 0x1D00
    LDI16 RP0,0x0000 ; blocktris.c:1573      LDI16 RP0,0
.org 0x1D04
    LDI16 RP1,0x000A ; blocktris.c:1575      LDI16 RP1,10
.org 0x1D08
    ADD16 RP3,RP1 ; blocktris.c:1576      ADD16 RP3,RP1
.org 0x1D0A
    RET ; blocktris.c:1577      RET
.org 0x1D0B
    LDI16 RP1,0x000A ; blocktris.c:1581      LDI16 RP1,10
.org 0x1D0F
    SUB16 RP3,RP1 ; blocktris.c:1582      SUB16 RP3,RP1
.org 0x1D11
    LDI16 RP1,0xA000 ; blocktris.c:1583      LDI16 RP1,0xA000
.org 0x1D15
    CMP16 RP3,RP1 ; blocktris.c:1584      CMP16 RP3,RP1
.org 0x1D17
    BHS +3 ; blocktris.c:1585      BHS +3
.org 0x1D19
    JMP 0x3AB2 ; blocktris.c:1586      JMP __frame_fault
.org 0x1D1C
    LD R0,[0x850D] ; blocktris.c:1588      LD R0,[c_6678]
.org 0x1D20
    LDI R1,0x00 ; blocktris.c:1589      LDI R1,0
.org 0x1D23
    OR R0,R1 ; blocktris.c:1590      OR R0,R1
.org 0x1D25
    BEQ +103 ; blocktris.c:1591      BEQ L_171
.org 0x1D27
    LD R0,[0x850D] ; blocktris.c:1593      LD R0,[c_6678]
.org 0x1D2B
    LDI R1,0x00 ; blocktris.c:1594      LDI R1,0
.org 0x1D2E
    DEC16 RP0 ; blocktris.c:1595      DEC16 RP0
.org 0x1D30
    LDI R1,0x00 ; blocktris.c:1596      LDI R1,0
.org 0x1D33
    ST [0x850D],R0 ; blocktris.c:1597      ST [c_6678+0],R0
.org 0x1D37
    LD R0,[0x850D] ; blocktris.c:1598      LD R0,[c_6678]
.org 0x1D3B
    LDI R1,0x00 ; blocktris.c:1599      LDI R1,0
.org 0x1D3E
    OR R0,R1 ; blocktris.c:1600      OR R0,R1
.org 0x1D40
    LDI16 RP0,0x0000 ; blocktris.c:1601      LDI16 RP0,0
.org 0x1D44
    BNE +2 ; blocktris.c:1602      BNE +2
.org 0x1D46
    INC16 RP0 ; blocktris.c:1603      INC16 RP0
.org 0x1D48
    OR R0,R1 ; blocktris.c:1604      OR R0,R1
.org 0x1D4A
    BEQ +16 ; blocktris.c:1605      BEQ L_174
.org 0x1D4C
    LDI16 RP0,0x0003 ; blocktris.c:1607      LDI16 RP0,0x0003
.org 0x1D50
    LDI R1,0x00 ; blocktris.c:1608      LDI R1,0
.org 0x1D53
    PUSH16 RP0 ; blocktris.c:1609      PUSH16 RP0
.org 0x1D55
    CALL 0x1506 ; blocktris.c:1610      CALL c_6B696C6C5F766F696365
.org 0x1D58
    ADJSP +2 ; blocktris.c:1611      ADJSP +2
.org 0x1D5A
    JR +50 ; blocktris.c:1612      JR L_175
.org 0x1D5C
    LD R0,[0x850E] ; blocktris.c:1614      LD R0,[c_66785F6B696E64]
.org 0x1D60
    LDI R1,0x00 ; blocktris.c:1615      LDI R1,0
.org 0x1D63
    LDI16 RP1,0x0003 ; blocktris.c:1616      LDI16 RP1,0x0003
.org 0x1D67
    CMP16 RP0,RP1 ; blocktris.c:1617      CMP16 RP0,RP1
.org 0x1D69
    BNE +35 ; blocktris.c:1618      BNE L_176
.org 0x1D6B
    LDI16 RP0,0x0003 ; blocktris.c:1620      LDI16 RP0,0x0003
.org 0x1D6F
    LDI R1,0x00 ; blocktris.c:1621      LDI R1,0
.org 0x1D72
    PUSH16 RP0 ; blocktris.c:1622      PUSH16 RP0
.org 0x1D74
    LDI16 RP0,0x002B ; blocktris.c:1623      LDI16 RP0,0x002B
.org 0x1D78
    LD R2,[0x850D] ; blocktris.c:1624      LD R2,[c_6678]
.org 0x1D7C
    LDI R3,0x00 ; blocktris.c:1625      LDI R3,0
.org 0x1D7F
    SUB16 RP0,RP1 ; blocktris.c:1626      SUB16 RP0,RP1
.org 0x1D81
    LDI R1,0x00 ; blocktris.c:1627      LDI R1,0
.org 0x1D84
    LDI R1,0x00 ; blocktris.c:1628      LDI R1,0
.org 0x1D87
    PUSH16 RP0 ; blocktris.c:1629      PUSH16 RP0
.org 0x1D89
    CALL 0x154C ; blocktris.c:1630      CALL c_7468656D655F6E6F7465
.org 0x1D8C
    ADJSP +4 ; blocktris.c:1631      ADJSP +4
.org 0x1D8E
    LD R0,[0x8508] ; blocktris.c:1636      LD R0,[c_7374617465]
.org 0x1D92
    LDI R1,0x00 ; blocktris.c:1637      LDI R1,0
.org 0x1D95
    LDI16 RP1,0x0002 ; blocktris.c:1638      LDI16 RP1,0x0002
.org 0x1D99
    CMP16 RP0,RP1 ; blocktris.c:1639      CMP16 RP0,RP1
.org 0x1D9B
    BNE +10 ; blocktris.c:1640      BNE L_178
.org 0x1D9D
    CALL 0x1C1B ; blocktris.c:1642      CALL c_656E645F6D75736963
.org 0x1DA0
    LDI16 RP0,0x0000 ; blocktris.c:1643      LDI16 RP0,0
.org 0x1DA4
    JMP 0x1E76 ; blocktris.c:1644      JMP L_168
.org 0x1DA7
    LD R0,[0x8508] ; blocktris.c:1647      LD R0,[c_7374617465]
.org 0x1DAB
    LDI R1,0x00 ; blocktris.c:1648      LDI R1,0
.org 0x1DAE
    LDI16 RP1,0x0003 ; blocktris.c:1649      LDI16 RP1,0x0003
.org 0x1DB2
    CMP16 RP0,RP1 ; blocktris.c:1650      CMP16 RP0,RP1
.org 0x1DB4
    BNE +7 ; blocktris.c:1651      BNE L_181
.org 0x1DB6
    LDI16 RP0,0x0000 ; blocktris.c:1653      LDI16 RP0,0
.org 0x1DBA
    JMP 0x1E76 ; blocktris.c:1654      JMP L_168
.org 0x1DBD
    LD R0,[0x8510] ; blocktris.c:1656      LD R0,[c_6D636C6F636B]
.org 0x1DC1
    LDI R1,0x00 ; blocktris.c:1657      LDI R1,0
.org 0x1DC4
    OR R0,R1 ; blocktris.c:1658      OR R0,R1
.org 0x1DC6
    BEQ +23 ; blocktris.c:1659      BEQ L_183
.org 0x1DC8
    LD R0,[0x8510] ; blocktris.c:1661      LD R0,[c_6D636C6F636B]
.org 0x1DCC
    LDI R1,0x00 ; blocktris.c:1662      LDI R1,0
.org 0x1DCF
    DEC16 RP0 ; blocktris.c:1663      DEC16 RP0
.org 0x1DD1
    LDI R1,0x00 ; blocktris.c:1664      LDI R1,0
.org 0x1DD4
    ST [0x8510],R0 ; blocktris.c:1665      ST [c_6D636C6F636B+0],R0
.org 0x1DD8
    LDI16 RP0,0x0000 ; blocktris.c:1666      LDI16 RP0,0
.org 0x1DDC
    JMP 0x1E76 ; blocktris.c:1667      JMP L_168
.org 0x1DDF
    LDI16 RP0,0x0006 ; blocktris.c:1670      LDI16 RP0,0x0006
.org 0x1DE3
    LDI R1,0x00 ; blocktris.c:1671      LDI R1,0
.org 0x1DE6
    ST [0x8510],R0 ; blocktris.c:1672      ST [c_6D636C6F636B+0],R0
.org 0x1DEA
    LDI16 RP0,0x0000 ; blocktris.c:1673      LDI16 RP0,0x0000
.org 0x1DEE
    LDI R1,0x00 ; blocktris.c:1674      LDI R1,0
.org 0x1DF1
    PUSH16 RP0 ; blocktris.c:1675      PUSH16 RP0
.org 0x1DF3
    LDI16 RP0,0x8282 ; blocktris.c:1676      LDI16 RP0,c_6C656164
.org 0x1DF7
    LD R2,[0x850F] ; blocktris.c:1677      LD R2,[c_73746570]
.org 0x1DFB
    LDI R3,0x00 ; blocktris.c:1678      LDI R3,0
.org 0x1DFE
    ADD16 RP0,RP1 ; blocktris.c:1679      ADD16 RP0,RP1
.org 0x1E00
    LDX R0,[RP0] ; blocktris.c:1680      LDX R0,[RP0]
.org 0x1E02
    LDI R1,0x00 ; blocktris.c:1681      LDI R1,0
.org 0x1E05
    LDI R1,0x00 ; blocktris.c:1682      LDI R1,0
.org 0x1E08
    PUSH16 RP0 ; blocktris.c:1683      PUSH16 RP0
.org 0x1E0A
    CALL 0x154C ; blocktris.c:1684      CALL c_7468656D655F6E6F7465
.org 0x1E0D
    ADJSP +4 ; blocktris.c:1685      ADJSP +4
.org 0x1E0F
    LDI16 RP0,0x0001 ; blocktris.c:1686      LDI16 RP0,0x0001
.org 0x1E13
    LDI R1,0x00 ; blocktris.c:1687      LDI R1,0
.org 0x1E16
    PUSH16 RP0 ; blocktris.c:1688      PUSH16 RP0
.org 0x1E18
    LDI16 RP0,0x8302 ; blocktris.c:1689      LDI16 RP0,c_62617373
.org 0x1E1C
    LD R2,[0x850F] ; blocktris.c:1690      LD R2,[c_73746570]
.org 0x1E20
    LDI R3,0x00 ; blocktris.c:1691      LDI R3,0
.org 0x1E23
    ADD16 RP0,RP1 ; blocktris.c:1692      ADD16 RP0,RP1
.org 0x1E25
    LDX R0,[RP0] ; blocktris.c:1693      LDX R0,[RP0]
.org 0x1E27
    LDI R1,0x00 ; blocktris.c:1694      LDI R1,0
.org 0x1E2A
    LDI R1,0x00 ; blocktris.c:1695      LDI R1,0
.org 0x1E2D
    PUSH16 RP0 ; blocktris.c:1696      PUSH16 RP0
.org 0x1E2F
    CALL 0x154C ; blocktris.c:1697      CALL c_7468656D655F6E6F7465
.org 0x1E32
    ADJSP +4 ; blocktris.c:1698      ADJSP +4
.org 0x1E34
    LDI16 RP0,0x0002 ; blocktris.c:1699      LDI16 RP0,0x0002
.org 0x1E38
    LDI R1,0x00 ; blocktris.c:1700      LDI R1,0
.org 0x1E3B
    PUSH16 RP0 ; blocktris.c:1701      PUSH16 RP0
.org 0x1E3D
    LDI16 RP0,0x8382 ; blocktris.c:1702      LDI16 RP0,c_617270
.org 0x1E41
    LD R2,[0x850F] ; blocktris.c:1703      LD R2,[c_73746570]
.org 0x1E45
    LDI R3,0x00 ; blocktris.c:1704      LDI R3,0
.org 0x1E48
    ADD16 RP0,RP1 ; blocktris.c:1705      ADD16 RP0,RP1
.org 0x1E4A
    LDX R0,[RP0] ; blocktris.c:1706      LDX R0,[RP0]
.org 0x1E4C
    LDI R1,0x00 ; blocktris.c:1707      LDI R1,0
.org 0x1E4F
    LDI R1,0x00 ; blocktris.c:1708      LDI R1,0
.org 0x1E52
    PUSH16 RP0 ; blocktris.c:1709      PUSH16 RP0
.org 0x1E54
    CALL 0x154C ; blocktris.c:1710      CALL c_7468656D655F6E6F7465
.org 0x1E57
    ADJSP +4 ; blocktris.c:1711      ADJSP +4
.org 0x1E59
    LD R0,[0x850F] ; blocktris.c:1712      LD R0,[c_73746570]
.org 0x1E5D
    LDI R1,0x00 ; blocktris.c:1713      LDI R1,0
.org 0x1E60
    INC16 RP0 ; blocktris.c:1714      INC16 RP0
.org 0x1E62
    ANDI R0,0x7F ; blocktris.c:1715      ANDI R0,127
.org 0x1E65
    LDI R1,0x00 ; blocktris.c:1716      LDI R1,0
.org 0x1E68
    LDI R1,0x00 ; blocktris.c:1717      LDI R1,0
.org 0x1E6B
    LDI R1,0x00 ; blocktris.c:1718      LDI R1,0
.org 0x1E6E
    ST [0x850F],R0 ; blocktris.c:1719      ST [c_73746570+0],R0
.org 0x1E72
    LDI16 RP0,0x0000 ; blocktris.c:1721      LDI16 RP0,0
.org 0x1E76
    LDI16 RP1,0x000A ; blocktris.c:1723      LDI16 RP1,10
.org 0x1E7A
    ADD16 RP3,RP1 ; blocktris.c:1724      ADD16 RP3,RP1
.org 0x1E7C
    RET ; blocktris.c:1725      RET
.org 0x1E7D
    LDI16 RP1,0x0008 ; blocktris.c:1729      LDI16 RP1,8
.org 0x1E81
    SUB16 RP3,RP1 ; blocktris.c:1730      SUB16 RP3,RP1
.org 0x1E83
    LDI16 RP1,0xA000 ; blocktris.c:1731      LDI16 RP1,0xA000
.org 0x1E87
    CMP16 RP3,RP1 ; blocktris.c:1732      CMP16 RP3,RP1
.org 0x1E89
    BHS +3 ; blocktris.c:1733      BHS +3
.org 0x1E8B
    JMP 0x3AB2 ; blocktris.c:1734      JMP __frame_fault
.org 0x1E8E
    LD R0,[0x8511] ; blocktris.c:1736      LD R0,[c_73656564]
.org 0x1E92
    LDI R1,0x00 ; blocktris.c:1737      LDI R1,0
.org 0x1E95
    SAR R1 ; blocktris.c:1738      SAR R1
.org 0x1E97
    RCR R0 ; blocktris.c:1739      RCR R0
.org 0x1E99
    PUSH16 RP0 ; blocktris.c:1740      PUSH16 RP0
.org 0x1E9B
    LD R0,[0x8511] ; blocktris.c:1741      LD R0,[c_73656564]
.org 0x1E9F
    LDI R1,0x00 ; blocktris.c:1742      LDI R1,0
.org 0x1EA2
    ANDI R0,0x01 ; blocktris.c:1743      ANDI R0,1
.org 0x1EA5
    LDI R1,0x00 ; blocktris.c:1744      LDI R1,0
.org 0x1EA8
    OR R0,R1 ; blocktris.c:1745      OR R0,R1
.org 0x1EAA
    BEQ +6 ; blocktris.c:1746      BEQ L_189
.org 0x1EAC
    LDI16 RP0,0x00B8 ; blocktris.c:1748      LDI16 RP0,0x00B8
.org 0x1EB0
    JR +4 ; blocktris.c:1749      JR L_190
.org 0x1EB2
    LDI16 RP0,0x0000 ; blocktris.c:1751      LDI16 RP0,0x0000
.org 0x1EB6
    MOV16 RP1,RP0 ; blocktris.c:1753      MOV16 RP1,RP0
.org 0x1EB8
    POP16 RP0 ; blocktris.c:1754      POP16 RP0
.org 0x1EBA
    XOR R0,R2 ; blocktris.c:1755      XOR R0,R2
.org 0x1EBC
    XOR R1,R3 ; blocktris.c:1756      XOR R1,R3
.org 0x1EBE
    LDI R1,0x00 ; blocktris.c:1757      LDI R1,0
.org 0x1EC1
    LDI R1,0x00 ; blocktris.c:1758      LDI R1,0
.org 0x1EC4
    ST [0x8511],R0 ; blocktris.c:1759      ST [c_73656564+0],R0
.org 0x1EC8
    LD R0,[0x8511] ; blocktris.c:1760      LD R0,[c_73656564]
.org 0x1ECC
    LDI R1,0x00 ; blocktris.c:1761      LDI R1,0
.org 0x1ECF
    LDI R1,0x00 ; blocktris.c:1762      LDI R1,0
.org 0x1ED2
    JR +4 ; blocktris.c:1763      JR L_186
.org 0x1ED4
    LDI16 RP0,0x0000 ; blocktris.c:1765      LDI16 RP0,0
.org 0x1ED8
    LDI16 RP1,0x0008 ; blocktris.c:1767      LDI16 RP1,8
.org 0x1EDC
    ADD16 RP3,RP1 ; blocktris.c:1768      ADD16 RP3,RP1
.org 0x1EDE
    RET ; blocktris.c:1769      RET
.org 0x1EDF
    LDI16 RP1,0x0008 ; blocktris.c:1773      LDI16 RP1,8
.org 0x1EE3
    SUB16 RP3,RP1 ; blocktris.c:1774      SUB16 RP3,RP1
.org 0x1EE5
    LDI16 RP1,0xA000 ; blocktris.c:1775      LDI16 RP1,0xA000
.org 0x1EE9
    CMP16 RP3,RP1 ; blocktris.c:1776      CMP16 RP3,RP1
.org 0x1EEB
    BHS +3 ; blocktris.c:1777      BHS +3
.org 0x1EED
    JMP 0x3AB2 ; blocktris.c:1778      JMP __frame_fault
.org 0x1EF0
    LD R0,[0x8507] ; blocktris.c:1783      LD R0,[c_6261675F706F73]
.org 0x1EF4
    LDI R1,0x00 ; blocktris.c:1784      LDI R1,0
.org 0x1EF7
    LDI16 RP1,0x0007 ; blocktris.c:1785      LDI16 RP1,0x0007
.org 0x1EFB
    CMP16 RP0,RP1 ; blocktris.c:1786      CMP16 RP0,RP1
.org 0x1EFD
    BGE +3 ; blocktris.c:1787      BGE +3
.org 0x1EFF
    JMP 0x1FF3 ; blocktris.c:1788      JMP L_197
.org 0x1F02
    LDI16 RP0,0x0000 ; blocktris.c:1789      LDI16 RP0,0x0000
.org 0x1F06
    LDI R1,0x00 ; blocktris.c:1790      LDI R1,0
.org 0x1F09
    STXI [RP3+0],R0 ; blocktris.c:1791      STXI [RP3+0],R0
.org 0x1F0C
    JR +41 ; blocktris.c:1792      JR L_204
.org 0x1F0E
    LDI16 RP0,0x84CA ; blocktris.c:1794      LDI16 RP0,c_626167
.org 0x1F12
    LDXI R2,[RP3+0] ; blocktris.c:1795      LDXI R2,[RP3+0]
.org 0x1F15
    LDI R3,0x00 ; blocktris.c:1796      LDI R3,0
.org 0x1F18
    ADD16 RP0,RP1 ; blocktris.c:1797      ADD16 RP0,RP1
.org 0x1F1A
    PUSH16 RP0 ; blocktris.c:1798      PUSH16 RP0
.org 0x1F1C
    LDXI R0,[RP3+0] ; blocktris.c:1799      LDXI R0,[RP3+0]
.org 0x1F1F
    LDI R1,0x00 ; blocktris.c:1800      LDI R1,0
.org 0x1F22
    LDI R1,0x00 ; blocktris.c:1801      LDI R1,0
.org 0x1F25
    POP16 RP1 ; blocktris.c:1802      POP16 RP1
.org 0x1F27
    STX [RP1],R0 ; blocktris.c:1803      STX [RP1],R0
.org 0x1F29
    LDXI R0,[RP3+0] ; blocktris.c:1805      LDXI R0,[RP3+0]
.org 0x1F2C
    LDI R1,0x00 ; blocktris.c:1806      LDI R1,0
.org 0x1F2F
    INC16 RP0 ; blocktris.c:1807      INC16 RP0
.org 0x1F31
    LDI R1,0x00 ; blocktris.c:1808      LDI R1,0
.org 0x1F34
    STXI [RP3+0],R0 ; blocktris.c:1809      STXI [RP3+0],R0
.org 0x1F37
    LDXI R0,[RP3+0] ; blocktris.c:1811      LDXI R0,[RP3+0]
.org 0x1F3A
    LDI R1,0x00 ; blocktris.c:1812      LDI R1,0
.org 0x1F3D
    LDI16 RP1,0x0007 ; blocktris.c:1813      LDI16 RP1,0x0007
.org 0x1F41
    CMP16 RP0,RP1 ; blocktris.c:1814      CMP16 RP0,RP1
.org 0x1F43
    BLT -55 ; blocktris.c:1815      BLT L_201
.org 0x1F45
    LDI16 RP0,0x0006 ; blocktris.c:1819      LDI16 RP0,0x0006
.org 0x1F49
    LDI R1,0x00 ; blocktris.c:1820      LDI R1,0
.org 0x1F4C
    STXI [RP3+0],R0 ; blocktris.c:1821      STXI [RP3+0],R0
.org 0x1F4F
    JMP 0x1FD7 ; blocktris.c:1822      JMP L_209
.org 0x1F52
    CALL 0x1E7D ; blocktris.c:1824      CALL c_72616E646F6D5F62797465
.org 0x1F55
    PUSH16 RP0 ; blocktris.c:1825      PUSH16 RP0
.org 0x1F57
    LDXI R0,[RP3+0] ; blocktris.c:1826      LDXI R0,[RP3+0]
.org 0x1F5A
    LDI R1,0x00 ; blocktris.c:1827      LDI R1,0
.org 0x1F5D
    INC16 RP0 ; blocktris.c:1828      INC16 RP0
.org 0x1F5F
    MOV16 RP1,RP0 ; blocktris.c:1829      MOV16 RP1,RP0
.org 0x1F61
    POP16 RP0 ; blocktris.c:1830      POP16 RP0
.org 0x1F63
    CALL 0x3ACE ; blocktris.c:1831      CALL __sdiv
.org 0x1F66
    MOV16 RP0,RP2 ; blocktris.c:1832      MOV16 RP0,RP2
.org 0x1F68
    LDI R1,0x00 ; blocktris.c:1833      LDI R1,0
.org 0x1F6B
    LDI R1,0x00 ; blocktris.c:1834      LDI R1,0
.org 0x1F6E
    STXI [RP3+1],R0 ; blocktris.c:1835      STXI [RP3+1],R0
.org 0x1F71
    LDI16 RP0,0x84CA ; blocktris.c:1836      LDI16 RP0,c_626167
.org 0x1F75
    LDXI R2,[RP3+0] ; blocktris.c:1837      LDXI R2,[RP3+0]
.org 0x1F78
    LDI R3,0x00 ; blocktris.c:1838      LDI R3,0
.org 0x1F7B
    ADD16 RP0,RP1 ; blocktris.c:1839      ADD16 RP0,RP1
.org 0x1F7D
    LDX R0,[RP0] ; blocktris.c:1840      LDX R0,[RP0]
.org 0x1F7F
    LDI R1,0x00 ; blocktris.c:1841      LDI R1,0
.org 0x1F82
    LDI R1,0x00 ; blocktris.c:1842      LDI R1,0
.org 0x1F85
    STXI [RP3+2],R0 ; blocktris.c:1843      STXI [RP3+2],R0
.org 0x1F88
    LDI16 RP0,0x84CA ; blocktris.c:1844      LDI16 RP0,c_626167
.org 0x1F8C
    LDXI R2,[RP3+0] ; blocktris.c:1845      LDXI R2,[RP3+0]
.org 0x1F8F
    LDI R3,0x00 ; blocktris.c:1846      LDI R3,0
.org 0x1F92
    ADD16 RP0,RP1 ; blocktris.c:1847      ADD16 RP0,RP1
.org 0x1F94
    PUSH16 RP0 ; blocktris.c:1848      PUSH16 RP0
.org 0x1F96
    LDI16 RP0,0x84CA ; blocktris.c:1849      LDI16 RP0,c_626167
.org 0x1F9A
    LDXI R2,[RP3+1] ; blocktris.c:1850      LDXI R2,[RP3+1]
.org 0x1F9D
    LDI R3,0x00 ; blocktris.c:1851      LDI R3,0
.org 0x1FA0
    ADD16 RP0,RP1 ; blocktris.c:1852      ADD16 RP0,RP1
.org 0x1FA2
    LDX R0,[RP0] ; blocktris.c:1853      LDX R0,[RP0]
.org 0x1FA4
    LDI R1,0x00 ; blocktris.c:1854      LDI R1,0
.org 0x1FA7
    LDI R1,0x00 ; blocktris.c:1855      LDI R1,0
.org 0x1FAA
    POP16 RP1 ; blocktris.c:1856      POP16 RP1
.org 0x1FAC
    STX [RP1],R0 ; blocktris.c:1857      STX [RP1],R0
.org 0x1FAE
    LDI16 RP0,0x84CA ; blocktris.c:1858      LDI16 RP0,c_626167
.org 0x1FB2
    LDXI R2,[RP3+1] ; blocktris.c:1859      LDXI R2,[RP3+1]
.org 0x1FB5
    LDI R3,0x00 ; blocktris.c:1860      LDI R3,0
.org 0x1FB8
    ADD16 RP0,RP1 ; blocktris.c:1861      ADD16 RP0,RP1
.org 0x1FBA
    PUSH16 RP0 ; blocktris.c:1862      PUSH16 RP0
.org 0x1FBC
    LDXI R0,[RP3+2] ; blocktris.c:1863      LDXI R0,[RP3+2]
.org 0x1FBF
    LDI R1,0x00 ; blocktris.c:1864      LDI R1,0
.org 0x1FC2
    LDI R1,0x00 ; blocktris.c:1865      LDI R1,0
.org 0x1FC5
    POP16 RP1 ; blocktris.c:1866      POP16 RP1
.org 0x1FC7
    STX [RP1],R0 ; blocktris.c:1867      STX [RP1],R0
.org 0x1FC9
    LDXI R0,[RP3+0] ; blocktris.c:1870      LDXI R0,[RP3+0]
.org 0x1FCC
    LDI R1,0x00 ; blocktris.c:1871      LDI R1,0
.org 0x1FCF
    DEC16 RP0 ; blocktris.c:1872      DEC16 RP0
.org 0x1FD1
    LDI R1,0x00 ; blocktris.c:1873      LDI R1,0
.org 0x1FD4
    STXI [RP3+0],R0 ; blocktris.c:1874      STXI [RP3+0],R0
.org 0x1FD7
    LDXI R0,[RP3+0] ; blocktris.c:1876      LDXI R0,[RP3+0]
.org 0x1FDA
    LDI R1,0x00 ; blocktris.c:1877      LDI R1,0
.org 0x1FDD
    LDI16 RP1,0x0000 ; blocktris.c:1878      LDI16 RP1,0x0000
.org 0x1FE1
    CMP16 RP0,RP1 ; blocktris.c:1879      CMP16 RP0,RP1
.org 0x1FE3
    BLE +3 ; blocktris.c:1880      BLE +3
.org 0x1FE5
    JMP 0x1F52 ; blocktris.c:1881      JMP L_206
.org 0x1FE8
    LDI16 RP0,0x0000 ; blocktris.c:1884      LDI16 RP0,0x0000
.org 0x1FEC
    LDI R1,0x00 ; blocktris.c:1885      LDI R1,0
.org 0x1FEF
    ST [0x8507],R0 ; blocktris.c:1886      ST [c_6261675F706F73+0],R0
.org 0x1FF3
    LDI16 RP0,0x84CA ; blocktris.c:1889      LDI16 RP0,c_626167
.org 0x1FF7
    PUSH16 RP0 ; blocktris.c:1890      PUSH16 RP0
.org 0x1FF9
    LD R0,[0x8507] ; blocktris.c:1891      LD R0,[c_6261675F706F73]
.org 0x1FFD
    LDI R1,0x00 ; blocktris.c:1892      LDI R1,0
.org 0x2000
    MOV16 RP2,RP0 ; blocktris.c:1893      MOV16 RP2,RP0
.org 0x2002
    INC16 RP0 ; blocktris.c:1894      INC16 RP0
.org 0x2004
    LDI R1,0x00 ; blocktris.c:1895      LDI R1,0
.org 0x2007
    ST [0x8507],R0 ; blocktris.c:1896      ST [c_6261675F706F73+0],R0
.org 0x200B
    MOV16 RP0,RP2 ; blocktris.c:1897      MOV16 RP0,RP2
.org 0x200D
    MOV16 RP1,RP0 ; blocktris.c:1898      MOV16 RP1,RP0
.org 0x200F
    POP16 RP0 ; blocktris.c:1899      POP16 RP0
.org 0x2011
    ADD16 RP0,RP1 ; blocktris.c:1900      ADD16 RP0,RP1
.org 0x2013
    LDX R0,[RP0] ; blocktris.c:1901      LDX R0,[RP0]
.org 0x2015
    LDI R1,0x00 ; blocktris.c:1902      LDI R1,0
.org 0x2018
    LDI R1,0x00 ; blocktris.c:1903      LDI R1,0
.org 0x201B
    JR +4 ; blocktris.c:1904      JR L_191
.org 0x201D
    LDI16 RP0,0x0000 ; blocktris.c:1906      LDI16 RP0,0
.org 0x2021
    LDI16 RP1,0x0008 ; blocktris.c:1908      LDI16 RP1,8
.org 0x2025
    ADD16 RP3,RP1 ; blocktris.c:1909      ADD16 RP3,RP1
.org 0x2027
    RET ; blocktris.c:1910      RET
.org 0x2028
    LDI16 RP1,0x0008 ; blocktris.c:1914      LDI16 RP1,8
.org 0x202C
    SUB16 RP3,RP1 ; blocktris.c:1915      SUB16 RP3,RP1
.org 0x202E
    LDI16 RP1,0xA000 ; blocktris.c:1916      LDI16 RP1,0xA000
.org 0x2032
    CMP16 RP3,RP1 ; blocktris.c:1917      CMP16 RP3,RP1
.org 0x2034
    BHS +3 ; blocktris.c:1918      BHS +3
.org 0x2036
    JMP 0x3AB2 ; blocktris.c:1919      JMP __frame_fault
.org 0x2039
    LDS16 RP0,[SP+4] ; blocktris.c:1920      LDS16 RP0,[SP+4]
.org 0x203C
    STXI [RP3+0],R0 ; blocktris.c:1921      STXI [RP3+0],R0
.org 0x203F
    LDS16 RP0,[SP+2] ; blocktris.c:1922      LDS16 RP0,[SP+2]
.org 0x2042
    STXI [RP3+1],R0 ; blocktris.c:1923      STXI [RP3+1],R0
.org 0x2045
    LDXI R0,[RP3+0] ; blocktris.c:1925      LDXI R0,[RP3+0]
.org 0x2048
    LDI R1,0x00 ; blocktris.c:1926      LDI R1,0
.org 0x204B
    SHL R0 ; blocktris.c:1927      SHL R0
.org 0x204D
    RCL R1 ; blocktris.c:1928      RCL R1
.org 0x204F
    SHL R0 ; blocktris.c:1929      SHL R0
.org 0x2051
    RCL R1 ; blocktris.c:1930      RCL R1
.org 0x2053
    SHL R0 ; blocktris.c:1931      SHL R0
.org 0x2055
    RCL R1 ; blocktris.c:1932      RCL R1
.org 0x2057
    SHL R0 ; blocktris.c:1933      SHL R0
.org 0x2059
    RCL R1 ; blocktris.c:1934      RCL R1
.org 0x205B
    PUSH16 RP0 ; blocktris.c:1935      PUSH16 RP0
.org 0x205D
    LDXI R0,[RP3+1] ; blocktris.c:1936      LDXI R0,[RP3+1]
.org 0x2060
    LDI R1,0x00 ; blocktris.c:1937      LDI R1,0
.org 0x2063
    SHL R0 ; blocktris.c:1938      SHL R0
.org 0x2065
    RCL R1 ; blocktris.c:1939      RCL R1
.org 0x2067
    SHL R0 ; blocktris.c:1940      SHL R0
.org 0x2069
    RCL R1 ; blocktris.c:1941      RCL R1
.org 0x206B
    MOV16 RP1,RP0 ; blocktris.c:1942      MOV16 RP1,RP0
.org 0x206D
    POP16 RP0 ; blocktris.c:1943      POP16 RP0
.org 0x206F
    ADD16 RP0,RP1 ; blocktris.c:1944      ADD16 RP0,RP1
.org 0x2071
    LDI R1,0x00 ; blocktris.c:1945      LDI R1,0
.org 0x2074
    LDI R1,0x00 ; blocktris.c:1946      LDI R1,0
.org 0x2077
    JR +4 ; blocktris.c:1947      JR L_211
.org 0x2079
    LDI16 RP0,0x0000 ; blocktris.c:1949      LDI16 RP0,0
.org 0x207D
    LDI16 RP1,0x0008 ; blocktris.c:1951      LDI16 RP1,8
.org 0x2081
    ADD16 RP3,RP1 ; blocktris.c:1952      ADD16 RP3,RP1
.org 0x2083
    RET ; blocktris.c:1953      RET
.org 0x2084
    LDI16 RP1,0x000B ; blocktris.c:1957      LDI16 RP1,11
.org 0x2088
    SUB16 RP3,RP1 ; blocktris.c:1958      SUB16 RP3,RP1
.org 0x208A
    LDI16 RP1,0xA000 ; blocktris.c:1959      LDI16 RP1,0xA000
.org 0x208E
    CMP16 RP3,RP1 ; blocktris.c:1960      CMP16 RP3,RP1
.org 0x2090
    BHS +3 ; blocktris.c:1961      BHS +3
.org 0x2092
    JMP 0x3AB2 ; blocktris.c:1962      JMP __frame_fault
.org 0x2095
    LDS16 RP0,[SP+6] ; blocktris.c:1963      LDS16 RP0,[SP+6]
.org 0x2098
    STXI16 [RP3+0],RP0 ; blocktris.c:1964      STXI16 [RP3+0],RP0
.org 0x209B
    LDS16 RP0,[SP+4] ; blocktris.c:1965      LDS16 RP0,[SP+4]
.org 0x209E
    STXI16 [RP3+2],RP0 ; blocktris.c:1966      STXI16 [RP3+2],RP0
.org 0x20A1
    LDS16 RP0,[SP+2] ; blocktris.c:1967      LDS16 RP0,[SP+2]
.org 0x20A4
    STXI [RP3+4],R0 ; blocktris.c:1968      STXI [RP3+4],R0
.org 0x20A7
    LD R0,[0x8504] ; blocktris.c:1974      LD R0,[c_6B696E64]
.org 0x20AB
    LDI R1,0x00 ; blocktris.c:1975      LDI R1,0
.org 0x20AE
    LDI R1,0x00 ; blocktris.c:1976      LDI R1,0
.org 0x20B1
    PUSH16 RP0 ; blocktris.c:1977      PUSH16 RP0
.org 0x20B3
    LDXI R0,[RP3+4] ; blocktris.c:1978      LDXI R0,[RP3+4]
.org 0x20B6
    LDI R1,0x00 ; blocktris.c:1979      LDI R1,0
.org 0x20B9
    LDI R1,0x00 ; blocktris.c:1980      LDI R1,0
.org 0x20BC
    PUSH16 RP0 ; blocktris.c:1981      PUSH16 RP0
.org 0x20BE
    CALL 0x2028 ; blocktris.c:1982      CALL c_73686170655F62617365
.org 0x20C1
    ADJSP +4 ; blocktris.c:1983      ADJSP +4
.org 0x20C3
    LDI R1,0x00 ; blocktris.c:1984      LDI R1,0
.org 0x20C6
    STXI [RP3+6],R0 ; blocktris.c:1985      STXI [RP3+6],R0
.org 0x20C9
    LDI16 RP0,0x0000 ; blocktris.c:1986      LDI16 RP0,0x0000
.org 0x20CD
    LDI R1,0x00 ; blocktris.c:1987      LDI R1,0
.org 0x20D0
    STXI [RP3+5],R0 ; blocktris.c:1988      STXI [RP3+5],R0
.org 0x20D3
    JMP 0x21DF ; blocktris.c:1989      JMP L_225
.org 0x20D6
    LDXI16 RP0,[RP3+0] ; blocktris.c:1991      LDXI16 RP0,[RP3+0]
.org 0x20D9
    PUSH16 RP0 ; blocktris.c:1992      PUSH16 RP0
.org 0x20DB
    LDI16 RP0,0x8010 ; blocktris.c:1993      LDI16 RP0,c_73686170655F78
.org 0x20DF
    LDXI R2,[RP3+6] ; blocktris.c:1994      LDXI R2,[RP3+6]
.org 0x20E2
    LDI R3,0x00 ; blocktris.c:1995      LDI R3,0
.org 0x20E5
    ADD16 RP0,RP1 ; blocktris.c:1996      ADD16 RP0,RP1
.org 0x20E7
    LDX R0,[RP0] ; blocktris.c:1997      LDX R0,[RP0]
.org 0x20E9
    LDI R1,0x00 ; blocktris.c:1998      LDI R1,0
.org 0x20EC
    MOV16 RP1,RP0 ; blocktris.c:1999      MOV16 RP1,RP0
.org 0x20EE
    POP16 RP0 ; blocktris.c:2000      POP16 RP0
.org 0x20F0
    ADD16 RP0,RP1 ; blocktris.c:2001      ADD16 RP0,RP1
.org 0x20F2
    STXI16 [RP3+7],RP0 ; blocktris.c:2002      STXI16 [RP3+7],RP0
.org 0x20F5
    LDXI16 RP0,[RP3+2] ; blocktris.c:2003      LDXI16 RP0,[RP3+2]
.org 0x20F8
    PUSH16 RP0 ; blocktris.c:2004      PUSH16 RP0
.org 0x20FA
    LDI16 RP0,0x8080 ; blocktris.c:2005      LDI16 RP0,c_73686170655F79
.org 0x20FE
    LDXI R2,[RP3+6] ; blocktris.c:2006      LDXI R2,[RP3+6]
.org 0x2101
    LDI R3,0x00 ; blocktris.c:2007      LDI R3,0
.org 0x2104
    ADD16 RP0,RP1 ; blocktris.c:2008      ADD16 RP0,RP1
.org 0x2106
    LDX R0,[RP0] ; blocktris.c:2009      LDX R0,[RP0]
.org 0x2108
    LDI R1,0x00 ; blocktris.c:2010      LDI R1,0
.org 0x210B
    MOV16 RP1,RP0 ; blocktris.c:2011      MOV16 RP1,RP0
.org 0x210D
    POP16 RP0 ; blocktris.c:2012      POP16 RP0
.org 0x210F
    ADD16 RP0,RP1 ; blocktris.c:2013      ADD16 RP0,RP1
.org 0x2111
    STXI16 [RP3+9],RP0 ; blocktris.c:2014      STXI16 [RP3+9],RP0
.org 0x2114
    LDXI R0,[RP3+6] ; blocktris.c:2015      LDXI R0,[RP3+6]
.org 0x2117
    LDI R1,0x00 ; blocktris.c:2016      LDI R1,0
.org 0x211A
    INC16 RP0 ; blocktris.c:2017      INC16 RP0
.org 0x211C
    LDI R1,0x00 ; blocktris.c:2018      LDI R1,0
.org 0x211F
    STXI [RP3+6],R0 ; blocktris.c:2019      STXI [RP3+6],R0
.org 0x2122
    LDXI16 RP0,[RP3+7] ; blocktris.c:2020      LDXI16 RP0,[RP3+7]
.org 0x2125
    LDI16 RP1,0x0000 ; blocktris.c:2021      LDI16 RP1,0x0000
.org 0x2129
    CMP16 RP0,RP1 ; blocktris.c:2022      CMP16 RP0,RP1
.org 0x212B
    BLT +31 ; blocktris.c:2023      BLT L_231
.org 0x212D
    LDXI16 RP0,[RP3+7] ; blocktris.c:2025      LDXI16 RP0,[RP3+7]
.org 0x2130
    LDI16 RP1,0x000A ; blocktris.c:2026      LDI16 RP1,0x000A
.org 0x2134
    CMP16 RP0,RP1 ; blocktris.c:2027      CMP16 RP0,RP1
.org 0x2136
    LDI16 RP0,0x0001 ; blocktris.c:2028      LDI16 RP0,1
.org 0x213A
    BGE +4 ; blocktris.c:2029      BGE +4
.org 0x213C
    LDI16 RP0,0x0000 ; blocktris.c:2030      LDI16 RP0,0
.org 0x2140
    OR R0,R1 ; blocktris.c:2031      OR R0,R1
.org 0x2142
    LDI16 RP0,0x0000 ; blocktris.c:2032      LDI16 RP0,0
.org 0x2146
    BEQ +2 ; blocktris.c:2033      BEQ +2
.org 0x2148
    INC16 RP0 ; blocktris.c:2034      INC16 RP0
.org 0x214A
    JR +4 ; blocktris.c:2035      JR L_232
.org 0x214C
    LDI16 RP0,0x0001 ; blocktris.c:2037      LDI16 RP0,1
.org 0x2150
    OR R0,R1 ; blocktris.c:2039      OR R0,R1
.org 0x2152
    BNE +31 ; blocktris.c:2040      BNE L_229
.org 0x2154
    LDXI16 RP0,[RP3+9] ; blocktris.c:2042      LDXI16 RP0,[RP3+9]
.org 0x2157
    LDI16 RP1,0x0014 ; blocktris.c:2043      LDI16 RP1,0x0014
.org 0x215B
    CMP16 RP0,RP1 ; blocktris.c:2044      CMP16 RP0,RP1
.org 0x215D
    LDI16 RP0,0x0001 ; blocktris.c:2045      LDI16 RP0,1
.org 0x2161
    BGE +4 ; blocktris.c:2046      BGE +4
.org 0x2163
    LDI16 RP0,0x0000 ; blocktris.c:2047      LDI16 RP0,0
.org 0x2167
    OR R0,R1 ; blocktris.c:2048      OR R0,R1
.org 0x2169
    LDI16 RP0,0x0000 ; blocktris.c:2049      LDI16 RP0,0
.org 0x216D
    BEQ +2 ; blocktris.c:2050      BEQ +2
.org 0x216F
    INC16 RP0 ; blocktris.c:2051      INC16 RP0
.org 0x2171
    JR +4 ; blocktris.c:2052      JR L_230
.org 0x2173
    LDI16 RP0,0x0001 ; blocktris.c:2054      LDI16 RP0,1
.org 0x2177
    OR R0,R1 ; blocktris.c:2056      OR R0,R1
.org 0x2179
    BEQ +10 ; blocktris.c:2057      BEQ L_227
.org 0x217B
    LDI16 RP0,0x0000 ; blocktris.c:2059      LDI16 RP0,0x0000
.org 0x217F
    LDI R1,0x00 ; blocktris.c:2060      LDI R1,0
.org 0x2182
    JMP 0x21FD ; blocktris.c:2061      JMP L_214
.org 0x2185
    LDXI16 RP0,[RP3+9] ; blocktris.c:2063      LDXI16 RP0,[RP3+9]
.org 0x2188
    LDI16 RP1,0x0000 ; blocktris.c:2064      LDI16 RP1,0x0000
.org 0x218C
    CMP16 RP0,RP1 ; blocktris.c:2065      CMP16 RP0,RP1
.org 0x218E
    BLT +48 ; blocktris.c:2066      BLT L_235
.org 0x2190
    LDI16 RP0,0x8402 ; blocktris.c:2068      LDI16 RP0,c_626F617264
.org 0x2194
    PUSH16 RP0 ; blocktris.c:2069      PUSH16 RP0
.org 0x2196
    LDI16 RP0,0x84E5 ; blocktris.c:2070      LDI16 RP0,c_726F775F62617365
.org 0x219A
    LDXI16 RP1,[RP3+9] ; blocktris.c:2071      LDXI16 RP1,[RP3+9]
.org 0x219D
    ADD16 RP0,RP1 ; blocktris.c:2072      ADD16 RP0,RP1
.org 0x219F
    LDX R0,[RP0] ; blocktris.c:2073      LDX R0,[RP0]
.org 0x21A1
    LDI R1,0x00 ; blocktris.c:2074      LDI R1,0
.org 0x21A4
    LDXI16 RP1,[RP3+7] ; blocktris.c:2075      LDXI16 RP1,[RP3+7]
.org 0x21A7
    ADD16 RP0,RP1 ; blocktris.c:2076      ADD16 RP0,RP1
.org 0x21A9
    MOV16 RP1,RP0 ; blocktris.c:2077      MOV16 RP1,RP0
.org 0x21AB
    POP16 RP0 ; blocktris.c:2078      POP16 RP0
.org 0x21AD
    ADD16 RP0,RP1 ; blocktris.c:2079      ADD16 RP0,RP1
.org 0x21AF
    LDX R0,[RP0] ; blocktris.c:2080      LDX R0,[RP0]
.org 0x21B1
    LDI R1,0x00 ; blocktris.c:2081      LDI R1,0
.org 0x21B4
    OR R0,R1 ; blocktris.c:2082      OR R0,R1
.org 0x21B6
    LDI16 RP0,0x0000 ; blocktris.c:2083      LDI16 RP0,0
.org 0x21BA
    BEQ +2 ; blocktris.c:2084      BEQ +2
.org 0x21BC
    INC16 RP0 ; blocktris.c:2085      INC16 RP0
.org 0x21BE
    JR +4 ; blocktris.c:2086      JR L_236
.org 0x21C0
    LDI16 RP0,0x0000 ; blocktris.c:2088      LDI16 RP0,0
.org 0x21C4
    OR R0,R1 ; blocktris.c:2090      OR R0,R1
.org 0x21C6
    BEQ +9 ; blocktris.c:2091      BEQ L_233
.org 0x21C8
    LDI16 RP0,0x0000 ; blocktris.c:2093      LDI16 RP0,0x0000
.org 0x21CC
    LDI R1,0x00 ; blocktris.c:2094      LDI R1,0
.org 0x21CF
    JR +44 ; blocktris.c:2095      JR L_214
.org 0x21D1
    LDXI R0,[RP3+5] ; blocktris.c:2099      LDXI R0,[RP3+5]
.org 0x21D4
    LDI R1,0x00 ; blocktris.c:2100      LDI R1,0
.org 0x21D7
    INC16 RP0 ; blocktris.c:2101      INC16 RP0
.org 0x21D9
    LDI R1,0x00 ; blocktris.c:2102      LDI R1,0
.org 0x21DC
    STXI [RP3+5],R0 ; blocktris.c:2103      STXI [RP3+5],R0
.org 0x21DF
    LDXI R0,[RP3+5] ; blocktris.c:2105      LDXI R0,[RP3+5]
.org 0x21E2
    LDI R1,0x00 ; blocktris.c:2106      LDI R1,0
.org 0x21E5
    LDI16 RP1,0x0004 ; blocktris.c:2107      LDI16 RP1,0x0004
.org 0x21E9
    CMP16 RP0,RP1 ; blocktris.c:2108      CMP16 RP0,RP1
.org 0x21EB
    BGE +3 ; blocktris.c:2109      BGE +3
.org 0x21ED
    JMP 0x20D6 ; blocktris.c:2110      JMP L_222
.org 0x21F0
    LDI16 RP0,0x0001 ; blocktris.c:2113      LDI16 RP0,0x0001
.org 0x21F4
    LDI R1,0x00 ; blocktris.c:2114      LDI R1,0
.org 0x21F7
    JR +4 ; blocktris.c:2115      JR L_214
.org 0x21F9
    LDI16 RP0,0x0000 ; blocktris.c:2117      LDI16 RP0,0
.org 0x21FD
    LDI16 RP1,0x000B ; blocktris.c:2119      LDI16 RP1,11
.org 0x2201
    ADD16 RP3,RP1 ; blocktris.c:2120      ADD16 RP3,RP1
.org 0x2203
    RET ; blocktris.c:2121      RET
.org 0x2204
    LDI16 RP1,0x000C ; blocktris.c:2125      LDI16 RP1,12
.org 0x2208
    SUB16 RP3,RP1 ; blocktris.c:2126      SUB16 RP3,RP1
.org 0x220A
    LDI16 RP1,0xA000 ; blocktris.c:2127      LDI16 RP1,0xA000
.org 0x220E
    CMP16 RP3,RP1 ; blocktris.c:2128      CMP16 RP3,RP1
.org 0x2210
    BHS +3 ; blocktris.c:2129      BHS +3
.org 0x2212
    JMP 0x3AB2 ; blocktris.c:2130      JMP __frame_fault
.org 0x2215
    LDI16 RP0,0x0017 ; blocktris.c:2132      LDI16 RP0,0x0017
.org 0x2219
    LDI R1,0x00 ; blocktris.c:2133      LDI R1,0
.org 0x221C
    PUSH16 RP0 ; blocktris.c:2134      PUSH16 RP0
.org 0x221E
    LDI16 RP0,0x0005 ; blocktris.c:2135      LDI16 RP0,0x0005
.org 0x2222
    LDI R1,0x00 ; blocktris.c:2136      LDI R1,0
.org 0x2225
    PUSH16 RP0 ; blocktris.c:2137      PUSH16 RP0
.org 0x2227
    LD16 RP0,[0x8512] ; blocktris.c:2138      LD16 RP0,[c_73636F7265]
.org 0x222B
    PUSH16 RP0 ; blocktris.c:2139      PUSH16 RP0
.org 0x222D
    CALL 0x19F5 ; blocktris.c:2140      CALL c_6E756D626572
.org 0x2230
    ADJSP +6 ; blocktris.c:2141      ADJSP +6
.org 0x2232
    LDI16 RP0,0x0017 ; blocktris.c:2142      LDI16 RP0,0x0017
.org 0x2236
    LDI R1,0x00 ; blocktris.c:2143      LDI R1,0
.org 0x2239
    PUSH16 RP0 ; blocktris.c:2144      PUSH16 RP0
.org 0x223B
    LDI16 RP0,0x0009 ; blocktris.c:2145      LDI16 RP0,0x0009
.org 0x223F
    LDI R1,0x00 ; blocktris.c:2146      LDI R1,0
.org 0x2242
    PUSH16 RP0 ; blocktris.c:2147      PUSH16 RP0
.org 0x2244
    LD16 RP0,[0x8514] ; blocktris.c:2148      LD16 RP0,[c_6C696E6573]
.org 0x2248
    PUSH16 RP0 ; blocktris.c:2149      PUSH16 RP0
.org 0x224A
    CALL 0x19F5 ; blocktris.c:2150      CALL c_6E756D626572
.org 0x224D
    ADJSP +6 ; blocktris.c:2151      ADJSP +6
.org 0x224F
    LDI16 RP0,0x0017 ; blocktris.c:2152      LDI16 RP0,0x0017
.org 0x2253
    LDI R1,0x00 ; blocktris.c:2153      LDI R1,0
.org 0x2256
    PUSH16 RP0 ; blocktris.c:2154      PUSH16 RP0
.org 0x2258
    LDI16 RP0,0x000D ; blocktris.c:2155      LDI16 RP0,0x000D
.org 0x225C
    LDI R1,0x00 ; blocktris.c:2156      LDI R1,0
.org 0x225F
    PUSH16 RP0 ; blocktris.c:2157      PUSH16 RP0
.org 0x2261
    LD R0,[0x8509] ; blocktris.c:2158      LD R0,[c_6C6576656C]
.org 0x2265
    LDI R1,0x00 ; blocktris.c:2159      LDI R1,0
.org 0x2268
    PUSH16 RP0 ; blocktris.c:2160      PUSH16 RP0
.org 0x226A
    CALL 0x19F5 ; blocktris.c:2161      CALL c_6E756D626572
.org 0x226D
    ADJSP +6 ; blocktris.c:2162      ADJSP +6
.org 0x226F
    LDI16 RP0,0x0017 ; blocktris.c:2163      LDI16 RP0,0x0017
.org 0x2273
    LDI R1,0x00 ; blocktris.c:2164      LDI R1,0
.org 0x2276
    PUSH16 RP0 ; blocktris.c:2165      PUSH16 RP0
.org 0x2278
    LDI16 RP0,0x0011 ; blocktris.c:2166      LDI16 RP0,0x0011
.org 0x227C
    LDI R1,0x00 ; blocktris.c:2167      LDI R1,0
.org 0x227F
    PUSH16 RP0 ; blocktris.c:2168      PUSH16 RP0
.org 0x2281
    LD16 RP0,[0x8516] ; blocktris.c:2169      LD16 RP0,[c_62657374]
.org 0x2285
    PUSH16 RP0 ; blocktris.c:2170      PUSH16 RP0
.org 0x2287
    CALL 0x19F5 ; blocktris.c:2171      CALL c_6E756D626572
.org 0x228A
    ADJSP +6 ; blocktris.c:2172      ADJSP +6
.org 0x228C
    LDI16 RP0,0x0000 ; blocktris.c:2174      LDI16 RP0,0
.org 0x2290
    LDI16 RP1,0x000C ; blocktris.c:2176      LDI16 RP1,12
.org 0x2294
    ADD16 RP3,RP1 ; blocktris.c:2177      ADD16 RP3,RP1
.org 0x2296
    RET ; blocktris.c:2178      RET
.org 0x2297
    LDI16 RP1,0x000C ; blocktris.c:2182      LDI16 RP1,12
.org 0x229B
    SUB16 RP3,RP1 ; blocktris.c:2183      SUB16 RP3,RP1
.org 0x229D
    LDI16 RP1,0xA000 ; blocktris.c:2184      LDI16 RP1,0xA000
.org 0x22A1
    CMP16 RP3,RP1 ; blocktris.c:2185      CMP16 RP3,RP1
.org 0x22A3
    BHS +3 ; blocktris.c:2186      BHS +3
.org 0x22A5
    JMP 0x3AB2 ; blocktris.c:2187      JMP __frame_fault
.org 0x22A8
    LDI16 RP0,0x0000 ; blocktris.c:2192      LDI16 RP0,0x0000
.org 0x22AC
    LDI R1,0x00 ; blocktris.c:2193      LDI R1,0
.org 0x22AF
    STXI [RP3+1],R0 ; blocktris.c:2194      STXI [RP3+1],R0
.org 0x22B2
    JMP 0x233A ; blocktris.c:2195      JMP L_250
.org 0x22B5
    LDI16 RP0,0xD600 ; blocktris.c:2197      LDI16 RP0,0xD600
.org 0x22B9
    PUSH16 RP0 ; blocktris.c:2198      PUSH16 RP0
.org 0x22BB
    LDI16 RP0,0x0016 ; blocktris.c:2199      LDI16 RP0,0x0016
.org 0x22BF
    LDXI R2,[RP3+1] ; blocktris.c:2200      LDXI R2,[RP3+1]
.org 0x22C2
    LDI R3,0x00 ; blocktris.c:2201      LDI R3,0
.org 0x22C5
    ADD16 RP0,RP1 ; blocktris.c:2202      ADD16 RP0,RP1
.org 0x22C7
    SHL R0 ; blocktris.c:2203      SHL R0
.org 0x22C9
    RCL R1 ; blocktris.c:2204      RCL R1
.org 0x22CB
    SHL R0 ; blocktris.c:2205      SHL R0
.org 0x22CD
    RCL R1 ; blocktris.c:2206      RCL R1
.org 0x22CF
    SHL R0 ; blocktris.c:2207      SHL R0
.org 0x22D1
    RCL R1 ; blocktris.c:2208      RCL R1
.org 0x22D3
    SHL R0 ; blocktris.c:2209      SHL R0
.org 0x22D5
    RCL R1 ; blocktris.c:2210      RCL R1
.org 0x22D7
    SHL R0 ; blocktris.c:2211      SHL R0
.org 0x22D9
    RCL R1 ; blocktris.c:2212      RCL R1
.org 0x22DB
    SHL R0 ; blocktris.c:2213      SHL R0
.org 0x22DD
    RCL R1 ; blocktris.c:2214      RCL R1
.org 0x22DF
    SHL R0 ; blocktris.c:2215      SHL R0
.org 0x22E1
    RCL R1 ; blocktris.c:2216      RCL R1
.org 0x22E3
    MOV16 RP1,RP0 ; blocktris.c:2217      MOV16 RP1,RP0
.org 0x22E5
    POP16 RP0 ; blocktris.c:2218      POP16 RP0
.org 0x22E7
    ADD16 RP0,RP1 ; blocktris.c:2219      ADD16 RP0,RP1
.org 0x22E9
    LDI16 RP1,0x0032 ; blocktris.c:2220      LDI16 RP1,0x0032
.org 0x22ED
    ADD16 RP0,RP1 ; blocktris.c:2221      ADD16 RP0,RP1
.org 0x22EF
    PUSH16 RP0 ; blocktris.c:2222      PUSH16 RP0
.org 0x22F1
    CALL 0x11A6 ; blocktris.c:2223      CALL c_61646472657373
.org 0x22F4
    ADJSP +2 ; blocktris.c:2224      ADJSP +2
.org 0x22F6
    LDI16 RP0,0x0000 ; blocktris.c:2225      LDI16 RP0,0x0000
.org 0x22FA
    LDI R1,0x00 ; blocktris.c:2226      LDI R1,0
.org 0x22FD
    STXI [RP3+0],R0 ; blocktris.c:2227      STXI [RP3+0],R0
.org 0x2300
    JR +28 ; blocktris.c:2228      JR L_256
.org 0x2302
    LDI16 RP0,0x0000 ; blocktris.c:2230      LDI16 RP0,0x0000
.org 0x2306
    LDI R1,0x00 ; blocktris.c:2231      LDI R1,0
.org 0x2309
    PUSH16 RP0 ; blocktris.c:2232      PUSH16 RP0
.org 0x230B
    CALL 0x11F3 ; blocktris.c:2233      CALL c_74696C65
.org 0x230E
    ADJSP +2 ; blocktris.c:2234      ADJSP +2
.org 0x2310
    LDXI R0,[RP3+0] ; blocktris.c:2236      LDXI R0,[RP3+0]
.org 0x2313
    LDI R1,0x00 ; blocktris.c:2237      LDI R1,0
.org 0x2316
    INC16 RP0 ; blocktris.c:2238      INC16 RP0
.org 0x2318
    LDI R1,0x00 ; blocktris.c:2239      LDI R1,0
.org 0x231B
    STXI [RP3+0],R0 ; blocktris.c:2240      STXI [RP3+0],R0
.org 0x231E
    LDXI R0,[RP3+0] ; blocktris.c:2242      LDXI R0,[RP3+0]
.org 0x2321
    LDI R1,0x00 ; blocktris.c:2243      LDI R1,0
.org 0x2324
    LDI16 RP1,0x0004 ; blocktris.c:2244      LDI16 RP1,0x0004
.org 0x2328
    CMP16 RP0,RP1 ; blocktris.c:2245      CMP16 RP0,RP1
.org 0x232A
    BLT -42 ; blocktris.c:2246      BLT L_253
.org 0x232C
    LDXI R0,[RP3+1] ; blocktris.c:2252      LDXI R0,[RP3+1]
.org 0x232F
    LDI R1,0x00 ; blocktris.c:2253      LDI R1,0
.org 0x2332
    INC16 RP0 ; blocktris.c:2254      INC16 RP0
.org 0x2334
    LDI R1,0x00 ; blocktris.c:2255      LDI R1,0
.org 0x2337
    STXI [RP3+1],R0 ; blocktris.c:2256      STXI [RP3+1],R0
.org 0x233A
    LDXI R0,[RP3+1] ; blocktris.c:2258      LDXI R0,[RP3+1]
.org 0x233D
    LDI R1,0x00 ; blocktris.c:2259      LDI R1,0
.org 0x2340
    LDI16 RP1,0x0004 ; blocktris.c:2260      LDI16 RP1,0x0004
.org 0x2344
    CMP16 RP0,RP1 ; blocktris.c:2261      CMP16 RP0,RP1
.org 0x2346
    BGE +3 ; blocktris.c:2262      BGE +3
.org 0x2348
    JMP 0x22B5 ; blocktris.c:2263      JMP L_247
.org 0x234B
    LD R0,[0x8506] ; blocktris.c:2266      LD R0,[c_6E6578745F7069656365]
.org 0x234F
    LDI R1,0x00 ; blocktris.c:2267      LDI R1,0
.org 0x2352
    LDI R1,0x00 ; blocktris.c:2268      LDI R1,0
.org 0x2355
    PUSH16 RP0 ; blocktris.c:2269      PUSH16 RP0
.org 0x2357
    LDI16 RP0,0x0000 ; blocktris.c:2270      LDI16 RP0,0x0000
.org 0x235B
    LDI R1,0x00 ; blocktris.c:2271      LDI R1,0
.org 0x235E
    PUSH16 RP0 ; blocktris.c:2272      PUSH16 RP0
.org 0x2360
    CALL 0x2028 ; blocktris.c:2273      CALL c_73686170655F62617365
.org 0x2363
    ADJSP +4 ; blocktris.c:2274      ADJSP +4
.org 0x2365
    LDI R1,0x00 ; blocktris.c:2275      LDI R1,0
.org 0x2368
    STXI [RP3+2],R0 ; blocktris.c:2276      STXI [RP3+2],R0
.org 0x236B
    LDI16 RP0,0x0000 ; blocktris.c:2277      LDI16 RP0,0x0000
.org 0x236F
    LDI R1,0x00 ; blocktris.c:2278      LDI R1,0
.org 0x2372
    STXI [RP3+0],R0 ; blocktris.c:2279      STXI [RP3+0],R0
.org 0x2375
    JR +126 ; blocktris.c:2280      JR L_261
.org 0x2377
    LDI16 RP0,0x0019 ; blocktris.c:2282      LDI16 RP0,0x0019
.org 0x237B
    PUSH16 RP0 ; blocktris.c:2283      PUSH16 RP0
.org 0x237D
    LDI16 RP0,0x8010 ; blocktris.c:2284      LDI16 RP0,c_73686170655F78
.org 0x2381
    LDXI R2,[RP3+2] ; blocktris.c:2285      LDXI R2,[RP3+2]
.org 0x2384
    LDI R3,0x00 ; blocktris.c:2286      LDI R3,0
.org 0x2387
    ADD16 RP0,RP1 ; blocktris.c:2287      ADD16 RP0,RP1
.org 0x2389
    LDX R0,[RP0] ; blocktris.c:2288      LDX R0,[RP0]
.org 0x238B
    LDI R1,0x00 ; blocktris.c:2289      LDI R1,0
.org 0x238E
    MOV16 RP1,RP0 ; blocktris.c:2290      MOV16 RP1,RP0
.org 0x2390
    POP16 RP0 ; blocktris.c:2291      POP16 RP0
.org 0x2392
    ADD16 RP0,RP1 ; blocktris.c:2292      ADD16 RP0,RP1
.org 0x2394
    LDI R1,0x00 ; blocktris.c:2293      LDI R1,0
.org 0x2397
    LDI R1,0x00 ; blocktris.c:2294      LDI R1,0
.org 0x239A
    PUSH16 RP0 ; blocktris.c:2295      PUSH16 RP0
.org 0x239C
    LDI16 RP0,0x0016 ; blocktris.c:2296      LDI16 RP0,0x0016
.org 0x23A0
    PUSH16 RP0 ; blocktris.c:2297      PUSH16 RP0
.org 0x23A2
    LDI16 RP0,0x8080 ; blocktris.c:2298      LDI16 RP0,c_73686170655F79
.org 0x23A6
    LDXI R2,[RP3+2] ; blocktris.c:2299      LDXI R2,[RP3+2]
.org 0x23A9
    LDI R3,0x00 ; blocktris.c:2300      LDI R3,0
.org 0x23AC
    ADD16 RP0,RP1 ; blocktris.c:2301      ADD16 RP0,RP1
.org 0x23AE
    LDX R0,[RP0] ; blocktris.c:2302      LDX R0,[RP0]
.org 0x23B0
    LDI R1,0x00 ; blocktris.c:2303      LDI R1,0
.org 0x23B3
    MOV16 RP1,RP0 ; blocktris.c:2304      MOV16 RP1,RP0
.org 0x23B5
    POP16 RP0 ; blocktris.c:2305      POP16 RP0
.org 0x23B7
    ADD16 RP0,RP1 ; blocktris.c:2306      ADD16 RP0,RP1
.org 0x23B9
    LDI R1,0x00 ; blocktris.c:2307      LDI R1,0
.org 0x23BC
    LDI R1,0x00 ; blocktris.c:2308      LDI R1,0
.org 0x23BF
    PUSH16 RP0 ; blocktris.c:2309      PUSH16 RP0
.org 0x23C1
    LD R0,[0x8506] ; blocktris.c:2310      LD R0,[c_6E6578745F7069656365]
.org 0x23C5
    LDI R1,0x00 ; blocktris.c:2311      LDI R1,0
.org 0x23C8
    INC16 RP0 ; blocktris.c:2312      INC16 RP0
.org 0x23CA
    INC16 RP0 ; blocktris.c:2313      INC16 RP0
.org 0x23CC
    LDI R1,0x00 ; blocktris.c:2314      LDI R1,0
.org 0x23CF
    LDI R1,0x00 ; blocktris.c:2315      LDI R1,0
.org 0x23D2
    PUSH16 RP0 ; blocktris.c:2316      PUSH16 RP0
.org 0x23D4
    CALL 0x1635 ; blocktris.c:2317      CALL c_707574
.org 0x23D7
    ADJSP +6 ; blocktris.c:2318      ADJSP +6
.org 0x23D9
    LDXI R0,[RP3+2] ; blocktris.c:2319      LDXI R0,[RP3+2]
.org 0x23DC
    LDI R1,0x00 ; blocktris.c:2320      LDI R1,0
.org 0x23DF
    INC16 RP0 ; blocktris.c:2321      INC16 RP0
.org 0x23E1
    LDI R1,0x00 ; blocktris.c:2322      LDI R1,0
.org 0x23E4
    STXI [RP3+2],R0 ; blocktris.c:2323      STXI [RP3+2],R0
.org 0x23E7
    LDXI R0,[RP3+0] ; blocktris.c:2326      LDXI R0,[RP3+0]
.org 0x23EA
    LDI R1,0x00 ; blocktris.c:2327      LDI R1,0
.org 0x23ED
    INC16 RP0 ; blocktris.c:2328      INC16 RP0
.org 0x23EF
    LDI R1,0x00 ; blocktris.c:2329      LDI R1,0
.org 0x23F2
    STXI [RP3+0],R0 ; blocktris.c:2330      STXI [RP3+0],R0
.org 0x23F5
    LDXI R0,[RP3+0] ; blocktris.c:2332      LDXI R0,[RP3+0]
.org 0x23F8
    LDI R1,0x00 ; blocktris.c:2333      LDI R1,0
.org 0x23FB
    LDI16 RP1,0x0004 ; blocktris.c:2334      LDI16 RP1,0x0004
.org 0x23FF
    CMP16 RP0,RP1 ; blocktris.c:2335      CMP16 RP0,RP1
.org 0x2401
    BGE +3 ; blocktris.c:2336      BGE +3
.org 0x2403
    JMP 0x2377 ; blocktris.c:2337      JMP L_258
.org 0x2406
    LDI16 RP0,0x0000 ; blocktris.c:2341      LDI16 RP0,0
.org 0x240A
    LDI16 RP1,0x000C ; blocktris.c:2343      LDI16 RP1,12
.org 0x240E
    ADD16 RP3,RP1 ; blocktris.c:2344      ADD16 RP3,RP1
.org 0x2410
    RET ; blocktris.c:2345      RET
.org 0x2411
    LDI16 RP1,0x000C ; blocktris.c:2349      LDI16 RP1,12
.org 0x2415
    SUB16 RP3,RP1 ; blocktris.c:2350      SUB16 RP3,RP1
.org 0x2417
    LDI16 RP1,0xA000 ; blocktris.c:2351      LDI16 RP1,0xA000
.org 0x241B
    CMP16 RP3,RP1 ; blocktris.c:2352      CMP16 RP3,RP1
.org 0x241D
    BHS +3 ; blocktris.c:2353      BHS +3
.org 0x241F
    JMP 0x3AB2 ; blocktris.c:2354      JMP __frame_fault
.org 0x2422
    LD R0,[0x8502] ; blocktris.c:2362      LD R0,[c_64697274795F626F617264]
.org 0x2426
    LDI R1,0x00 ; blocktris.c:2363      LDI R1,0
.org 0x2429
    OR R0,R1 ; blocktris.c:2364      OR R0,R1
.org 0x242B
    BNE +3 ; blocktris.c:2365      BNE +3
.org 0x242D
    JMP 0x251F ; blocktris.c:2366      JMP L_272
.org 0x2430
    LDI16 RP0,0x0000 ; blocktris.c:2367      LDI16 RP0,0x0000
.org 0x2434
    LDI R1,0x00 ; blocktris.c:2368      LDI R1,0
.org 0x2437
    STXI [RP3+3],R0 ; blocktris.c:2369      STXI [RP3+3],R0
.org 0x243A
    JMP 0x24F8 ; blocktris.c:2370      JMP L_279
.org 0x243D
    LDI16 RP0,0xD600 ; blocktris.c:2372      LDI16 RP0,0xD600
.org 0x2441
    PUSH16 RP0 ; blocktris.c:2373      PUSH16 RP0
.org 0x2443
    LDI16 RP0,0x0005 ; blocktris.c:2374      LDI16 RP0,0x0005
.org 0x2447
    LDXI R2,[RP3+3] ; blocktris.c:2375      LDXI R2,[RP3+3]
.org 0x244A
    LDI R3,0x00 ; blocktris.c:2376      LDI R3,0
.org 0x244D
    ADD16 RP0,RP1 ; blocktris.c:2377      ADD16 RP0,RP1
.org 0x244F
    SHL R0 ; blocktris.c:2378      SHL R0
.org 0x2451
    RCL R1 ; blocktris.c:2379      RCL R1
.org 0x2453
    SHL R0 ; blocktris.c:2380      SHL R0
.org 0x2455
    RCL R1 ; blocktris.c:2381      RCL R1
.org 0x2457
    SHL R0 ; blocktris.c:2382      SHL R0
.org 0x2459
    RCL R1 ; blocktris.c:2383      RCL R1
.org 0x245B
    SHL R0 ; blocktris.c:2384      SHL R0
.org 0x245D
    RCL R1 ; blocktris.c:2385      RCL R1
.org 0x245F
    SHL R0 ; blocktris.c:2386      SHL R0
.org 0x2461
    RCL R1 ; blocktris.c:2387      RCL R1
.org 0x2463
    SHL R0 ; blocktris.c:2388      SHL R0
.org 0x2465
    RCL R1 ; blocktris.c:2389      RCL R1
.org 0x2467
    SHL R0 ; blocktris.c:2390      SHL R0
.org 0x2469
    RCL R1 ; blocktris.c:2391      RCL R1
.org 0x246B
    MOV16 RP1,RP0 ; blocktris.c:2392      MOV16 RP1,RP0
.org 0x246D
    POP16 RP0 ; blocktris.c:2393      POP16 RP0
.org 0x246F
    ADD16 RP0,RP1 ; blocktris.c:2394      ADD16 RP0,RP1
.org 0x2471
    LDI16 RP1,0x0014 ; blocktris.c:2395      LDI16 RP1,0x0014
.org 0x2475
    ADD16 RP0,RP1 ; blocktris.c:2396      ADD16 RP0,RP1
.org 0x2477
    PUSH16 RP0 ; blocktris.c:2397      PUSH16 RP0
.org 0x2479
    CALL 0x11A6 ; blocktris.c:2398      CALL c_61646472657373
.org 0x247C
    ADJSP +2 ; blocktris.c:2399      ADJSP +2
.org 0x247E
    LDI16 RP0,0x84E5 ; blocktris.c:2400      LDI16 RP0,c_726F775F62617365
.org 0x2482
    LDXI R2,[RP3+3] ; blocktris.c:2401      LDXI R2,[RP3+3]
.org 0x2485
    LDI R3,0x00 ; blocktris.c:2402      LDI R3,0
.org 0x2488
    ADD16 RP0,RP1 ; blocktris.c:2403      ADD16 RP0,RP1
.org 0x248A
    LDX R0,[RP0] ; blocktris.c:2404      LDX R0,[RP0]
.org 0x248C
    LDI R1,0x00 ; blocktris.c:2405      LDI R1,0
.org 0x248F
    LDI R1,0x00 ; blocktris.c:2406      LDI R1,0
.org 0x2492
    STXI [RP3+1],R0 ; blocktris.c:2407      STXI [RP3+1],R0
.org 0x2495
    LDI16 RP0,0x0000 ; blocktris.c:2408      LDI16 RP0,0x0000
.org 0x2499
    LDI R1,0x00 ; blocktris.c:2409      LDI R1,0
.org 0x249C
    STXI [RP3+2],R0 ; blocktris.c:2410      STXI [RP3+2],R0
.org 0x249F
    JR +59 ; blocktris.c:2411      JR L_285
.org 0x24A1
    LDI16 RP0,0x8402 ; blocktris.c:2413      LDI16 RP0,c_626F617264
.org 0x24A5
    PUSH16 RP0 ; blocktris.c:2414      PUSH16 RP0
.org 0x24A7
    LDXI R0,[RP3+1] ; blocktris.c:2415      LDXI R0,[RP3+1]
.org 0x24AA
    LDI R1,0x00 ; blocktris.c:2416      LDI R1,0
.org 0x24AD
    MOV16 RP2,RP0 ; blocktris.c:2417      MOV16 RP2,RP0
.org 0x24AF
    INC16 RP0 ; blocktris.c:2418      INC16 RP0
.org 0x24B1
    LDI R1,0x00 ; blocktris.c:2419      LDI R1,0
.org 0x24B4
    STXI [RP3+1],R0 ; blocktris.c:2420      STXI [RP3+1],R0
.org 0x24B7
    MOV16 RP0,RP2 ; blocktris.c:2421      MOV16 RP0,RP2
.org 0x24B9
    MOV16 RP1,RP0 ; blocktris.c:2422      MOV16 RP1,RP0
.org 0x24BB
    POP16 RP0 ; blocktris.c:2423      POP16 RP0
.org 0x24BD
    ADD16 RP0,RP1 ; blocktris.c:2424      ADD16 RP0,RP1
.org 0x24BF
    LDX R0,[RP0] ; blocktris.c:2425      LDX R0,[RP0]
.org 0x24C1
    LDI R1,0x00 ; blocktris.c:2426      LDI R1,0
.org 0x24C4
    LDI R1,0x00 ; blocktris.c:2427      LDI R1,0
.org 0x24C7
    PUSH16 RP0 ; blocktris.c:2428      PUSH16 RP0
.org 0x24C9
    CALL 0x11F3 ; blocktris.c:2429      CALL c_74696C65
.org 0x24CC
    ADJSP +2 ; blocktris.c:2430      ADJSP +2
.org 0x24CE
    LDXI R0,[RP3+2] ; blocktris.c:2432      LDXI R0,[RP3+2]
.org 0x24D1
    LDI R1,0x00 ; blocktris.c:2433      LDI R1,0
.org 0x24D4
    INC16 RP0 ; blocktris.c:2434      INC16 RP0
.org 0x24D6
    LDI R1,0x00 ; blocktris.c:2435      LDI R1,0
.org 0x24D9
    STXI [RP3+2],R0 ; blocktris.c:2436      STXI [RP3+2],R0
.org 0x24DC
    LDXI R0,[RP3+2] ; blocktris.c:2438      LDXI R0,[RP3+2]
.org 0x24DF
    LDI R1,0x00 ; blocktris.c:2439      LDI R1,0
.org 0x24E2
    LDI16 RP1,0x000A ; blocktris.c:2440      LDI16 RP1,0x000A
.org 0x24E6
    CMP16 RP0,RP1 ; blocktris.c:2441      CMP16 RP0,RP1
.org 0x24E8
    BLT -73 ; blocktris.c:2442      BLT L_282
.org 0x24EA
    LDXI R0,[RP3+3] ; blocktris.c:2448      LDXI R0,[RP3+3]
.org 0x24ED
    LDI R1,0x00 ; blocktris.c:2449      LDI R1,0
.org 0x24F0
    INC16 RP0 ; blocktris.c:2450      INC16 RP0
.org 0x24F2
    LDI R1,0x00 ; blocktris.c:2451      LDI R1,0
.org 0x24F5
    STXI [RP3+3],R0 ; blocktris.c:2452      STXI [RP3+3],R0
.org 0x24F8
    LDXI R0,[RP3+3] ; blocktris.c:2454      LDXI R0,[RP3+3]
.org 0x24FB
    LDI R1,0x00 ; blocktris.c:2455      LDI R1,0
.org 0x24FE
    LDI16 RP1,0x0014 ; blocktris.c:2456      LDI16 RP1,0x0014
.org 0x2502
    CMP16 RP0,RP1 ; blocktris.c:2457      CMP16 RP0,RP1
.org 0x2504
    BGE +3 ; blocktris.c:2458      BGE +3
.org 0x2506
    JMP 0x243D ; blocktris.c:2459      JMP L_276
.org 0x2509
    LDI16 RP0,0x0000 ; blocktris.c:2462      LDI16 RP0,0x0000
.org 0x250D
    LDI R1,0x00 ; blocktris.c:2463      LDI R1,0
.org 0x2510
    ST [0x8502],R0 ; blocktris.c:2464      ST [c_64697274795F626F617264+0],R0
.org 0x2514
    LDI16 RP0,0x0000 ; blocktris.c:2465      LDI16 RP0,0x0000
.org 0x2518
    LDI R1,0x00 ; blocktris.c:2466      LDI R1,0
.org 0x251B
    ST [0x8501],R0 ; blocktris.c:2467      ST [c_6F6C645F76616C6964+0],R0
.org 0x251F
    LD R0,[0x8501] ; blocktris.c:2470      LD R0,[c_6F6C645F76616C6964]
.org 0x2523
    LDI R1,0x00 ; blocktris.c:2471      LDI R1,0
.org 0x2526
    OR R0,R1 ; blocktris.c:2472      OR R0,R1
.org 0x2528
    BNE +3 ; blocktris.c:2473      BNE +3
.org 0x252A
    JMP 0x25F1 ; blocktris.c:2474      JMP L_286
.org 0x252D
    LDI16 RP0,0x0000 ; blocktris.c:2475      LDI16 RP0,0x0000
.org 0x2531
    LDI R1,0x00 ; blocktris.c:2476      LDI R1,0
.org 0x2534
    STXI [RP3+0],R0 ; blocktris.c:2477      STXI [RP3+0],R0
.org 0x2537
    JMP 0x25E0 ; blocktris.c:2478      JMP L_293
.org 0x253A
    LDI16 RP0,0x84F9 ; blocktris.c:2480      LDI16 RP0,c_6F6C645F78
.org 0x253E
    LDXI R2,[RP3+0] ; blocktris.c:2481      LDXI R2,[RP3+0]
.org 0x2541
    LDI R3,0x00 ; blocktris.c:2482      LDI R3,0
.org 0x2544
    ADD16 RP0,RP1 ; blocktris.c:2483      ADD16 RP0,RP1
.org 0x2546
    LDX R0,[RP0] ; blocktris.c:2484      LDX R0,[RP0]
.org 0x2548
    LDI R1,0x00 ; blocktris.c:2485      LDI R1,0
.org 0x254B
    LDI R1,0x00 ; blocktris.c:2486      LDI R1,0
.org 0x254E
    STXI [RP3+2],R0 ; blocktris.c:2487      STXI [RP3+2],R0
.org 0x2551
    LDI16 RP0,0x84FD ; blocktris.c:2488      LDI16 RP0,c_6F6C645F79
.org 0x2555
    LDXI R2,[RP3+0] ; blocktris.c:2489      LDXI R2,[RP3+0]
.org 0x2558
    LDI R3,0x00 ; blocktris.c:2490      LDI R3,0
.org 0x255B
    ADD16 RP0,RP1 ; blocktris.c:2491      ADD16 RP0,RP1
.org 0x255D
    LDX R0,[RP0] ; blocktris.c:2492      LDX R0,[RP0]
.org 0x255F
    LDI R1,0x00 ; blocktris.c:2493      LDI R1,0
.org 0x2562
    LDI R1,0x00 ; blocktris.c:2494      LDI R1,0
.org 0x2565
    STXI [RP3+3],R0 ; blocktris.c:2495      STXI [RP3+3],R0
.org 0x2568
    LDXI R0,[RP3+3] ; blocktris.c:2496      LDXI R0,[RP3+3]
.org 0x256B
    LDI R1,0x00 ; blocktris.c:2497      LDI R1,0
.org 0x256E
    LDI16 RP1,0x0014 ; blocktris.c:2498      LDI16 RP1,0x0014
.org 0x2572
    CMP16 RP0,RP1 ; blocktris.c:2499      CMP16 RP0,RP1
.org 0x2574
    BGE +92 ; blocktris.c:2500      BGE L_295
.org 0x2576
    LDI16 RP0,0x000A ; blocktris.c:2502      LDI16 RP0,0x000A
.org 0x257A
    LDXI R2,[RP3+2] ; blocktris.c:2503      LDXI R2,[RP3+2]
.org 0x257D
    LDI R3,0x00 ; blocktris.c:2504      LDI R3,0
.org 0x2580
    ADD16 RP0,RP1 ; blocktris.c:2505      ADD16 RP0,RP1
.org 0x2582
    LDI R1,0x00 ; blocktris.c:2506      LDI R1,0
.org 0x2585
    LDI R1,0x00 ; blocktris.c:2507      LDI R1,0
.org 0x2588
    PUSH16 RP0 ; blocktris.c:2508      PUSH16 RP0
.org 0x258A
    LDI16 RP0,0x0005 ; blocktris.c:2509      LDI16 RP0,0x0005
.org 0x258E
    LDXI R2,[RP3+3] ; blocktris.c:2510      LDXI R2,[RP3+3]
.org 0x2591
    LDI R3,0x00 ; blocktris.c:2511      LDI R3,0
.org 0x2594
    ADD16 RP0,RP1 ; blocktris.c:2512      ADD16 RP0,RP1
.org 0x2596
    LDI R1,0x00 ; blocktris.c:2513      LDI R1,0
.org 0x2599
    LDI R1,0x00 ; blocktris.c:2514      LDI R1,0
.org 0x259C
    PUSH16 RP0 ; blocktris.c:2515      PUSH16 RP0
.org 0x259E
    LDI16 RP0,0x8402 ; blocktris.c:2516      LDI16 RP0,c_626F617264
.org 0x25A2
    PUSH16 RP0 ; blocktris.c:2517      PUSH16 RP0
.org 0x25A4
    LDI16 RP0,0x84E5 ; blocktris.c:2518      LDI16 RP0,c_726F775F62617365
.org 0x25A8
    LDXI R2,[RP3+3] ; blocktris.c:2519      LDXI R2,[RP3+3]
.org 0x25AB
    LDI R3,0x00 ; blocktris.c:2520      LDI R3,0
.org 0x25AE
    ADD16 RP0,RP1 ; blocktris.c:2521      ADD16 RP0,RP1
.org 0x25B0
    LDX R0,[RP0] ; blocktris.c:2522      LDX R0,[RP0]
.org 0x25B2
    LDI R1,0x00 ; blocktris.c:2523      LDI R1,0
.org 0x25B5
    LDXI R2,[RP3+2] ; blocktris.c:2524      LDXI R2,[RP3+2]
.org 0x25B8
    LDI R3,0x00 ; blocktris.c:2525      LDI R3,0
.org 0x25BB
    ADD16 RP0,RP1 ; blocktris.c:2526      ADD16 RP0,RP1
.org 0x25BD
    MOV16 RP1,RP0 ; blocktris.c:2527      MOV16 RP1,RP0
.org 0x25BF
    POP16 RP0 ; blocktris.c:2528      POP16 RP0
.org 0x25C1
    ADD16 RP0,RP1 ; blocktris.c:2529      ADD16 RP0,RP1
.org 0x25C3
    LDX R0,[RP0] ; blocktris.c:2530      LDX R0,[RP0]
.org 0x25C5
    LDI R1,0x00 ; blocktris.c:2531      LDI R1,0
.org 0x25C8
    LDI R1,0x00 ; blocktris.c:2532      LDI R1,0
.org 0x25CB
    PUSH16 RP0 ; blocktris.c:2533      PUSH16 RP0
.org 0x25CD
    CALL 0x1635 ; blocktris.c:2534      CALL c_707574
.org 0x25D0
    ADJSP +6 ; blocktris.c:2535      ADJSP +6
.org 0x25D2
    LDXI R0,[RP3+0] ; blocktris.c:2539      LDXI R0,[RP3+0]
.org 0x25D5
    LDI R1,0x00 ; blocktris.c:2540      LDI R1,0
.org 0x25D8
    INC16 RP0 ; blocktris.c:2541      INC16 RP0
.org 0x25DA
    LDI R1,0x00 ; blocktris.c:2542      LDI R1,0
.org 0x25DD
    STXI [RP3+0],R0 ; blocktris.c:2543      STXI [RP3+0],R0
.org 0x25E0
    LDXI R0,[RP3+0] ; blocktris.c:2545      LDXI R0,[RP3+0]
.org 0x25E3
    LDI R1,0x00 ; blocktris.c:2546      LDI R1,0
.org 0x25E6
    LDI16 RP1,0x0004 ; blocktris.c:2547      LDI16 RP1,0x0004
.org 0x25EA
    CMP16 RP0,RP1 ; blocktris.c:2548      CMP16 RP0,RP1
.org 0x25EC
    BGE +3 ; blocktris.c:2549      BGE +3
.org 0x25EE
    JMP 0x253A ; blocktris.c:2550      JMP L_290
.org 0x25F1
    LD R0,[0x8504] ; blocktris.c:2555      LD R0,[c_6B696E64]
.org 0x25F5
    LDI R1,0x00 ; blocktris.c:2556      LDI R1,0
.org 0x25F8
    LDI R1,0x00 ; blocktris.c:2557      LDI R1,0
.org 0x25FB
    PUSH16 RP0 ; blocktris.c:2558      PUSH16 RP0
.org 0x25FD
    LD R0,[0x8505] ; blocktris.c:2559      LD R0,[c_726F74]
.org 0x2601
    LDI R1,0x00 ; blocktris.c:2560      LDI R1,0
.org 0x2604
    LDI R1,0x00 ; blocktris.c:2561      LDI R1,0
.org 0x2607
    PUSH16 RP0 ; blocktris.c:2562      PUSH16 RP0
.org 0x2609
    CALL 0x2028 ; blocktris.c:2563      CALL c_73686170655F62617365
.org 0x260C
    ADJSP +4 ; blocktris.c:2564      ADJSP +4
.org 0x260E
    LDI R1,0x00 ; blocktris.c:2565      LDI R1,0
.org 0x2611
    STXI [RP3+1],R0 ; blocktris.c:2566      STXI [RP3+1],R0
.org 0x2614
    LDI16 RP0,0x0000 ; blocktris.c:2567      LDI16 RP0,0x0000
.org 0x2618
    LDI R1,0x00 ; blocktris.c:2568      LDI R1,0
.org 0x261B
    STXI [RP3+0],R0 ; blocktris.c:2569      STXI [RP3+0],R0
.org 0x261E
    JMP 0x2738 ; blocktris.c:2570      JMP L_301
.org 0x2621
    LD16 RP0,[0x8518] ; blocktris.c:2572      LD16 RP0,[c_7078]
.org 0x2625
    PUSH16 RP0 ; blocktris.c:2573      PUSH16 RP0
.org 0x2627
    LDI16 RP0,0x8010 ; blocktris.c:2574      LDI16 RP0,c_73686170655F78
.org 0x262B
    LDXI R2,[RP3+1] ; blocktris.c:2575      LDXI R2,[RP3+1]
.org 0x262E
    LDI R3,0x00 ; blocktris.c:2576      LDI R3,0
.org 0x2631
    ADD16 RP0,RP1 ; blocktris.c:2577      ADD16 RP0,RP1
.org 0x2633
    LDX R0,[RP0] ; blocktris.c:2578      LDX R0,[RP0]
.org 0x2635
    LDI R1,0x00 ; blocktris.c:2579      LDI R1,0
.org 0x2638
    MOV16 RP1,RP0 ; blocktris.c:2580      MOV16 RP1,RP0
.org 0x263A
    POP16 RP0 ; blocktris.c:2581      POP16 RP0
.org 0x263C
    ADD16 RP0,RP1 ; blocktris.c:2582      ADD16 RP0,RP1
.org 0x263E
    STXI16 [RP3+4],RP0 ; blocktris.c:2583      STXI16 [RP3+4],RP0
.org 0x2641
    LD16 RP0,[0x851A] ; blocktris.c:2584      LD16 RP0,[c_7079]
.org 0x2645
    PUSH16 RP0 ; blocktris.c:2585      PUSH16 RP0
.org 0x2647
    LDI16 RP0,0x8080 ; blocktris.c:2586      LDI16 RP0,c_73686170655F79
.org 0x264B
    LDXI R2,[RP3+1] ; blocktris.c:2587      LDXI R2,[RP3+1]
.org 0x264E
    LDI R3,0x00 ; blocktris.c:2588      LDI R3,0
.org 0x2651
    ADD16 RP0,RP1 ; blocktris.c:2589      ADD16 RP0,RP1
.org 0x2653
    LDX R0,[RP0] ; blocktris.c:2590      LDX R0,[RP0]
.org 0x2655
    LDI R1,0x00 ; blocktris.c:2591      LDI R1,0
.org 0x2658
    MOV16 RP1,RP0 ; blocktris.c:2592      MOV16 RP1,RP0
.org 0x265A
    POP16 RP0 ; blocktris.c:2593      POP16 RP0
.org 0x265C
    ADD16 RP0,RP1 ; blocktris.c:2594      ADD16 RP0,RP1
.org 0x265E
    STXI16 [RP3+6],RP0 ; blocktris.c:2595      STXI16 [RP3+6],RP0
.org 0x2661
    LDXI R0,[RP3+1] ; blocktris.c:2596      LDXI R0,[RP3+1]
.org 0x2664
    LDI R1,0x00 ; blocktris.c:2597      LDI R1,0
.org 0x2667
    INC16 RP0 ; blocktris.c:2598      INC16 RP0
.org 0x2669
    LDI R1,0x00 ; blocktris.c:2599      LDI R1,0
.org 0x266C
    STXI [RP3+1],R0 ; blocktris.c:2600      STXI [RP3+1],R0
.org 0x266F
    LDI16 RP0,0x84F9 ; blocktris.c:2601      LDI16 RP0,c_6F6C645F78
.org 0x2673
    LDXI R2,[RP3+0] ; blocktris.c:2602      LDXI R2,[RP3+0]
.org 0x2676
    LDI R3,0x00 ; blocktris.c:2603      LDI R3,0
.org 0x2679
    ADD16 RP0,RP1 ; blocktris.c:2604      ADD16 RP0,RP1
.org 0x267B
    PUSH16 RP0 ; blocktris.c:2605      PUSH16 RP0
.org 0x267D
    LDXI16 RP0,[RP3+4] ; blocktris.c:2606      LDXI16 RP0,[RP3+4]
.org 0x2680
    LDI R1,0x00 ; blocktris.c:2607      LDI R1,0
.org 0x2683
    LDI R1,0x00 ; blocktris.c:2608      LDI R1,0
.org 0x2686
    POP16 RP1 ; blocktris.c:2609      POP16 RP1
.org 0x2688
    STX [RP1],R0 ; blocktris.c:2610      STX [RP1],R0
.org 0x268A
    LDI16 RP0,0x84FD ; blocktris.c:2611      LDI16 RP0,c_6F6C645F79
.org 0x268E
    LDXI R2,[RP3+0] ; blocktris.c:2612      LDXI R2,[RP3+0]
.org 0x2691
    LDI R3,0x00 ; blocktris.c:2613      LDI R3,0
.org 0x2694
    ADD16 RP0,RP1 ; blocktris.c:2614      ADD16 RP0,RP1
.org 0x2696
    PUSH16 RP0 ; blocktris.c:2615      PUSH16 RP0
.org 0x2698
    LDI16 RP0,0x00FF ; blocktris.c:2616      LDI16 RP0,0x00FF
.org 0x269C
    LDI R1,0x00 ; blocktris.c:2617      LDI R1,0
.org 0x269F
    POP16 RP1 ; blocktris.c:2618      POP16 RP1
.org 0x26A1
    STX [RP1],R0 ; blocktris.c:2619      STX [RP1],R0
.org 0x26A3
    LDXI16 RP0,[RP3+6] ; blocktris.c:2620      LDXI16 RP0,[RP3+6]
.org 0x26A6
    LDI16 RP1,0x0000 ; blocktris.c:2621      LDI16 RP1,0x0000
.org 0x26AA
    CMP16 RP0,RP1 ; blocktris.c:2622      CMP16 RP0,RP1
.org 0x26AC
    BLT +31 ; blocktris.c:2623      BLT L_305
.org 0x26AE
    LDXI16 RP0,[RP3+6] ; blocktris.c:2625      LDXI16 RP0,[RP3+6]
.org 0x26B1
    LDI16 RP1,0x0014 ; blocktris.c:2626      LDI16 RP1,0x0014
.org 0x26B5
    CMP16 RP0,RP1 ; blocktris.c:2627      CMP16 RP0,RP1
.org 0x26B7
    LDI16 RP0,0x0001 ; blocktris.c:2628      LDI16 RP0,1
.org 0x26BB
    BLT +4 ; blocktris.c:2629      BLT +4
.org 0x26BD
    LDI16 RP0,0x0000 ; blocktris.c:2630      LDI16 RP0,0
.org 0x26C1
    OR R0,R1 ; blocktris.c:2631      OR R0,R1
.org 0x26C3
    LDI16 RP0,0x0000 ; blocktris.c:2632      LDI16 RP0,0
.org 0x26C7
    BEQ +2 ; blocktris.c:2633      BEQ +2
.org 0x26C9
    INC16 RP0 ; blocktris.c:2634      INC16 RP0
.org 0x26CB
    JR +4 ; blocktris.c:2635      JR L_306
.org 0x26CD
    LDI16 RP0,0x0000 ; blocktris.c:2637      LDI16 RP0,0
.org 0x26D1
    OR R0,R1 ; blocktris.c:2639      OR R0,R1
.org 0x26D3
    BEQ +85 ; blocktris.c:2640      BEQ L_303
.org 0x26D5
    LDI16 RP0,0x84FD ; blocktris.c:2642      LDI16 RP0,c_6F6C645F79
.org 0x26D9
    LDXI R2,[RP3+0] ; blocktris.c:2643      LDXI R2,[RP3+0]
.org 0x26DC
    LDI R3,0x00 ; blocktris.c:2644      LDI R3,0
.org 0x26DF
    ADD16 RP0,RP1 ; blocktris.c:2645      ADD16 RP0,RP1
.org 0x26E1
    PUSH16 RP0 ; blocktris.c:2646      PUSH16 RP0
.org 0x26E3
    LDXI16 RP0,[RP3+6] ; blocktris.c:2647      LDXI16 RP0,[RP3+6]
.org 0x26E6
    LDI R1,0x00 ; blocktris.c:2648      LDI R1,0
.org 0x26E9
    LDI R1,0x00 ; blocktris.c:2649      LDI R1,0
.org 0x26EC
    POP16 RP1 ; blocktris.c:2650      POP16 RP1
.org 0x26EE
    STX [RP1],R0 ; blocktris.c:2651      STX [RP1],R0
.org 0x26F0
    LDI16 RP0,0x000A ; blocktris.c:2652      LDI16 RP0,0x000A
.org 0x26F4
    LDXI16 RP1,[RP3+4] ; blocktris.c:2653      LDXI16 RP1,[RP3+4]
.org 0x26F7
    ADD16 RP0,RP1 ; blocktris.c:2654      ADD16 RP0,RP1
.org 0x26F9
    LDI R1,0x00 ; blocktris.c:2655      LDI R1,0
.org 0x26FC
    LDI R1,0x00 ; blocktris.c:2656      LDI R1,0
.org 0x26FF
    PUSH16 RP0 ; blocktris.c:2657      PUSH16 RP0
.org 0x2701
    LDI16 RP0,0x0005 ; blocktris.c:2658      LDI16 RP0,0x0005
.org 0x2705
    LDXI16 RP1,[RP3+6] ; blocktris.c:2659      LDXI16 RP1,[RP3+6]
.org 0x2708
    ADD16 RP0,RP1 ; blocktris.c:2660      ADD16 RP0,RP1
.org 0x270A
    LDI R1,0x00 ; blocktris.c:2661      LDI R1,0
.org 0x270D
    LDI R1,0x00 ; blocktris.c:2662      LDI R1,0
.org 0x2710
    PUSH16 RP0 ; blocktris.c:2663      PUSH16 RP0
.org 0x2712
    LD R0,[0x8504] ; blocktris.c:2664      LD R0,[c_6B696E64]
.org 0x2716
    LDI R1,0x00 ; blocktris.c:2665      LDI R1,0
.org 0x2719
    INC16 RP0 ; blocktris.c:2666      INC16 RP0
.org 0x271B
    INC16 RP0 ; blocktris.c:2667      INC16 RP0
.org 0x271D
    LDI R1,0x00 ; blocktris.c:2668      LDI R1,0
.org 0x2720
    LDI R1,0x00 ; blocktris.c:2669      LDI R1,0
.org 0x2723
    PUSH16 RP0 ; blocktris.c:2670      PUSH16 RP0
.org 0x2725
    CALL 0x1635 ; blocktris.c:2671      CALL c_707574
.org 0x2728
    ADJSP +6 ; blocktris.c:2672      ADJSP +6
.org 0x272A
    LDXI R0,[RP3+0] ; blocktris.c:2677      LDXI R0,[RP3+0]
.org 0x272D
    LDI R1,0x00 ; blocktris.c:2678      LDI R1,0
.org 0x2730
    INC16 RP0 ; blocktris.c:2679      INC16 RP0
.org 0x2732
    LDI R1,0x00 ; blocktris.c:2680      LDI R1,0
.org 0x2735
    STXI [RP3+0],R0 ; blocktris.c:2681      STXI [RP3+0],R0
.org 0x2738
    LDXI R0,[RP3+0] ; blocktris.c:2683      LDXI R0,[RP3+0]
.org 0x273B
    LDI R1,0x00 ; blocktris.c:2684      LDI R1,0
.org 0x273E
    LDI16 RP1,0x0004 ; blocktris.c:2685      LDI16 RP1,0x0004
.org 0x2742
    CMP16 RP0,RP1 ; blocktris.c:2686      CMP16 RP0,RP1
.org 0x2744
    BGE +3 ; blocktris.c:2687      BGE +3
.org 0x2746
    JMP 0x2621 ; blocktris.c:2688      JMP L_298
.org 0x2749
    LDI16 RP0,0x0001 ; blocktris.c:2691      LDI16 RP0,0x0001
.org 0x274D
    LDI R1,0x00 ; blocktris.c:2692      LDI R1,0
.org 0x2750
    ST [0x8501],R0 ; blocktris.c:2693      ST [c_6F6C645F76616C6964+0],R0
.org 0x2754
    LDI16 RP0,0x0000 ; blocktris.c:2695      LDI16 RP0,0
.org 0x2758
    LDI16 RP1,0x000C ; blocktris.c:2697      LDI16 RP1,12
.org 0x275C
    ADD16 RP3,RP1 ; blocktris.c:2698      ADD16 RP3,RP1
.org 0x275E
    RET ; blocktris.c:2699      RET
.org 0x275F
    LDI16 RP1,0x000C ; blocktris.c:2703      LDI16 RP1,12
.org 0x2763
    SUB16 RP3,RP1 ; blocktris.c:2704      SUB16 RP3,RP1
.org 0x2765
    LDI16 RP1,0xA000 ; blocktris.c:2705      LDI16 RP1,0xA000
.org 0x2769
    CMP16 RP3,RP1 ; blocktris.c:2706      CMP16 RP3,RP1
.org 0x276B
    BHS +3 ; blocktris.c:2707      BHS +3
.org 0x276D
    JMP 0x3AB2 ; blocktris.c:2708      JMP __frame_fault
.org 0x2770
    LDI16 RP0,0x0001 ; blocktris.c:2710      LDI16 RP0,0x0001
.org 0x2774
    LDI R1,0x00 ; blocktris.c:2711      LDI R1,0
.org 0x2777
    ST [0x8503],R0 ; blocktris.c:2712      ST [c_6368616E676564+0],R0
.org 0x277B
    LD R0,[0x8506] ; blocktris.c:2713      LD R0,[c_6E6578745F7069656365]
.org 0x277F
    LDI R1,0x00 ; blocktris.c:2714      LDI R1,0
.org 0x2782
    LDI R1,0x00 ; blocktris.c:2715      LDI R1,0
.org 0x2785
    ST [0x8504],R0 ; blocktris.c:2716      ST [c_6B696E64+0],R0
.org 0x2789
    CALL 0x1EDF ; blocktris.c:2717      CALL c_74616B65
.org 0x278C
    LDI R1,0x00 ; blocktris.c:2718      LDI R1,0
.org 0x278F
    ST [0x8506],R0 ; blocktris.c:2719      ST [c_6E6578745F7069656365+0],R0
.org 0x2793
    LDI16 RP0,0x0000 ; blocktris.c:2720      LDI16 RP0,0x0000
.org 0x2797
    LDI R1,0x00 ; blocktris.c:2721      LDI R1,0
.org 0x279A
    ST [0x8505],R0 ; blocktris.c:2722      ST [c_726F74+0],R0
.org 0x279E
    LDI16 RP0,0x0003 ; blocktris.c:2723      LDI16 RP0,0x0003
.org 0x27A2
    ST16 [0x8518],RP0 ; blocktris.c:2724      ST16 [c_7078+0],RP0
.org 0x27A6
    LDI16 RP0,0x0000 ; blocktris.c:2725      LDI16 RP0,0x0000
.org 0x27AA
    ST16 [0x851A],RP0 ; blocktris.c:2726      ST16 [c_7079+0],RP0
.org 0x27AE
    LDI16 RP0,0x0000 ; blocktris.c:2727      LDI16 RP0,0x0000
.org 0x27B2
    LDI R1,0x00 ; blocktris.c:2728      LDI R1,0
.org 0x27B5
    ST [0x850A],R0 ; blocktris.c:2729      ST [c_636C6F636B+0],R0
.org 0x27B9
    CALL 0x2297 ; blocktris.c:2730      CALL c_70726576696577
.org 0x27BC
    LD16 RP0,[0x8518] ; blocktris.c:2731      LD16 RP0,[c_7078]
.org 0x27C0
    PUSH16 RP0 ; blocktris.c:2732      PUSH16 RP0
.org 0x27C2
    LD16 RP0,[0x851A] ; blocktris.c:2733      LD16 RP0,[c_7079]
.org 0x27C6
    PUSH16 RP0 ; blocktris.c:2734      PUSH16 RP0
.org 0x27C8
    LD R0,[0x8505] ; blocktris.c:2735      LD R0,[c_726F74]
.org 0x27CC
    LDI R1,0x00 ; blocktris.c:2736      LDI R1,0
.org 0x27CF
    LDI R1,0x00 ; blocktris.c:2737      LDI R1,0
.org 0x27D2
    PUSH16 RP0 ; blocktris.c:2738      PUSH16 RP0
.org 0x27D4
    CALL 0x2084 ; blocktris.c:2739      CALL c_66697473
.org 0x27D7
    ADJSP +6 ; blocktris.c:2740      ADJSP +6
.org 0x27D9
    OR R0,R1 ; blocktris.c:2741      OR R0,R1
.org 0x27DB
    LDI16 RP0,0x0000 ; blocktris.c:2742      LDI16 RP0,0
.org 0x27DF
    BNE +2 ; blocktris.c:2743      BNE +2
.org 0x27E1
    INC16 RP0 ; blocktris.c:2744      INC16 RP0
.org 0x27E3
    OR R0,R1 ; blocktris.c:2745      OR R0,R1
.org 0x27E5
    BEQ +3 ; blocktris.c:2746      BEQ L_311
.org 0x27E7
    CALL 0x1BA1 ; blocktris.c:2748      CALL c_67616D655F6F766572
.org 0x27EA
    LDI16 RP0,0x0000 ; blocktris.c:2752      LDI16 RP0,0
.org 0x27EE
    LDI16 RP1,0x000C ; blocktris.c:2754      LDI16 RP1,12
.org 0x27F2
    ADD16 RP3,RP1 ; blocktris.c:2755      ADD16 RP3,RP1
.org 0x27F4
    RET ; blocktris.c:2756      RET
.org 0x27F5
    LDI16 RP1,0x0008 ; blocktris.c:2760      LDI16 RP1,8
.org 0x27F9
    SUB16 RP3,RP1 ; blocktris.c:2761      SUB16 RP3,RP1
.org 0x27FB
    LDI16 RP1,0xA000 ; blocktris.c:2762      LDI16 RP1,0xA000
.org 0x27FF
    CMP16 RP3,RP1 ; blocktris.c:2763      CMP16 RP3,RP1
.org 0x2801
    BHS +3 ; blocktris.c:2764      BHS +3
.org 0x2803
    JMP 0x3AB2 ; blocktris.c:2765      JMP __frame_fault
.org 0x2806
    LDS16 RP0,[SP+2] ; blocktris.c:2766      LDS16 RP0,[SP+2]
.org 0x2809
    STXI16 [RP3+0],RP0 ; blocktris.c:2767      STXI16 [RP3+0],RP0
.org 0x280C
    LD16 RP0,[0x8512] ; blocktris.c:2769      LD16 RP0,[c_73636F7265]
.org 0x2810
    PUSH16 RP0 ; blocktris.c:2770      PUSH16 RP0
.org 0x2812
    LDI16 RP0,0xFFFF ; blocktris.c:2771      LDI16 RP0,0xFFFF
.org 0x2816
    LDXI16 RP1,[RP3+0] ; blocktris.c:2772      LDXI16 RP1,[RP3+0]
.org 0x2819
    SUB16 RP0,RP1 ; blocktris.c:2773      SUB16 RP0,RP1
.org 0x281B
    MOV16 RP1,RP0 ; blocktris.c:2774      MOV16 RP1,RP0
.org 0x281D
    POP16 RP0 ; blocktris.c:2775      POP16 RP0
.org 0x281F
    CMP16 RP0,RP1 ; blocktris.c:2776      CMP16 RP0,RP1
.org 0x2821
    BLS +10 ; blocktris.c:2777      BLS L_317
.org 0x2823
    LDI16 RP0,0xFFFF ; blocktris.c:2779      LDI16 RP0,0xFFFF
.org 0x2827
    ST16 [0x8512],RP0 ; blocktris.c:2780      ST16 [c_73636F7265+0],RP0
.org 0x282B
    JR +13 ; blocktris.c:2781      JR L_318
.org 0x282D
    LD16 RP0,[0x8512] ; blocktris.c:2783      LD16 RP0,[c_73636F7265]
.org 0x2831
    LDXI16 RP1,[RP3+0] ; blocktris.c:2784      LDXI16 RP1,[RP3+0]
.org 0x2834
    ADD16 RP0,RP1 ; blocktris.c:2785      ADD16 RP0,RP1
.org 0x2836
    ST16 [0x8512],RP0 ; blocktris.c:2786      ST16 [c_73636F7265+0],RP0
.org 0x283A
    LD16 RP0,[0x8512] ; blocktris.c:2788      LD16 RP0,[c_73636F7265]
.org 0x283E
    LD16 RP1,[0x8516] ; blocktris.c:2789      LD16 RP1,[c_62657374]
.org 0x2842
    CMP16 RP0,RP1 ; blocktris.c:2790      CMP16 RP0,RP1
.org 0x2844
    BLS +8 ; blocktris.c:2791      BLS L_319
.org 0x2846
    LD16 RP0,[0x8512] ; blocktris.c:2793      LD16 RP0,[c_73636F7265]
.org 0x284A
    ST16 [0x8516],RP0 ; blocktris.c:2794      ST16 [c_62657374+0],RP0
.org 0x284E
    LDI16 RP0,0x0000 ; blocktris.c:2797      LDI16 RP0,0
.org 0x2852
    LDI16 RP1,0x0008 ; blocktris.c:2799      LDI16 RP1,8
.org 0x2856
    ADD16 RP3,RP1 ; blocktris.c:2800      ADD16 RP3,RP1
.org 0x2858
    RET ; blocktris.c:2801      RET
.org 0x2859
    LDI16 RP1,0x000C ; blocktris.c:2805      LDI16 RP1,12
.org 0x285D
    SUB16 RP3,RP1 ; blocktris.c:2806      SUB16 RP3,RP1
.org 0x285F
    LDI16 RP1,0xA000 ; blocktris.c:2807      LDI16 RP1,0xA000
.org 0x2863
    CMP16 RP3,RP1 ; blocktris.c:2808      CMP16 RP3,RP1
.org 0x2865
    BHS +3 ; blocktris.c:2809      BHS +3
.org 0x2867
    JMP 0x3AB2 ; blocktris.c:2810      JMP __frame_fault
.org 0x286A
    LD R0,[0x8501] ; blocktris.c:2819      LD R0,[c_6F6C645F76616C6964]
.org 0x286E
    LDI R1,0x00 ; blocktris.c:2820      LDI R1,0
.org 0x2871
    OR R0,R1 ; blocktris.c:2821      OR R0,R1
.org 0x2873
    BNE +3 ; blocktris.c:2822      BNE +3
.org 0x2875
    JMP 0x2947 ; blocktris.c:2823      JMP L_331
.org 0x2878
    LDI16 RP0,0x0000 ; blocktris.c:2824      LDI16 RP0,0x0000
.org 0x287C
    LDI R1,0x00 ; blocktris.c:2825      LDI R1,0
.org 0x287F
    STXI [RP3+0],R0 ; blocktris.c:2826      STXI [RP3+0],R0
.org 0x2882
    JMP 0x292B ; blocktris.c:2827      JMP L_338
.org 0x2885
    LDI16 RP0,0x84F9 ; blocktris.c:2829      LDI16 RP0,c_6F6C645F78
.org 0x2889
    LDXI R2,[RP3+0] ; blocktris.c:2830      LDXI R2,[RP3+0]
.org 0x288C
    LDI R3,0x00 ; blocktris.c:2831      LDI R3,0
.org 0x288F
    ADD16 RP0,RP1 ; blocktris.c:2832      ADD16 RP0,RP1
.org 0x2891
    LDX R0,[RP0] ; blocktris.c:2833      LDX R0,[RP0]
.org 0x2893
    LDI R1,0x00 ; blocktris.c:2834      LDI R1,0
.org 0x2896
    LDI R1,0x00 ; blocktris.c:2835      LDI R1,0
.org 0x2899
    STXI [RP3+2],R0 ; blocktris.c:2836      STXI [RP3+2],R0
.org 0x289C
    LDI16 RP0,0x84FD ; blocktris.c:2837      LDI16 RP0,c_6F6C645F79
.org 0x28A0
    LDXI R2,[RP3+0] ; blocktris.c:2838      LDXI R2,[RP3+0]
.org 0x28A3
    LDI R3,0x00 ; blocktris.c:2839      LDI R3,0
.org 0x28A6
    ADD16 RP0,RP1 ; blocktris.c:2840      ADD16 RP0,RP1
.org 0x28A8
    LDX R0,[RP0] ; blocktris.c:2841      LDX R0,[RP0]
.org 0x28AA
    LDI R1,0x00 ; blocktris.c:2842      LDI R1,0
.org 0x28AD
    LDI R1,0x00 ; blocktris.c:2843      LDI R1,0
.org 0x28B0
    STXI [RP3+1],R0 ; blocktris.c:2844      STXI [RP3+1],R0
.org 0x28B3
    LDXI R0,[RP3+1] ; blocktris.c:2845      LDXI R0,[RP3+1]
.org 0x28B6
    LDI R1,0x00 ; blocktris.c:2846      LDI R1,0
.org 0x28B9
    LDI16 RP1,0x0014 ; blocktris.c:2847      LDI16 RP1,0x0014
.org 0x28BD
    CMP16 RP0,RP1 ; blocktris.c:2848      CMP16 RP0,RP1
.org 0x28BF
    BGE +92 ; blocktris.c:2849      BGE L_340
.org 0x28C1
    LDI16 RP0,0x000A ; blocktris.c:2851      LDI16 RP0,0x000A
.org 0x28C5
    LDXI R2,[RP3+2] ; blocktris.c:2852      LDXI R2,[RP3+2]
.org 0x28C8
    LDI R3,0x00 ; blocktris.c:2853      LDI R3,0
.org 0x28CB
    ADD16 RP0,RP1 ; blocktris.c:2854      ADD16 RP0,RP1
.org 0x28CD
    LDI R1,0x00 ; blocktris.c:2855      LDI R1,0
.org 0x28D0
    LDI R1,0x00 ; blocktris.c:2856      LDI R1,0
.org 0x28D3
    PUSH16 RP0 ; blocktris.c:2857      PUSH16 RP0
.org 0x28D5
    LDI16 RP0,0x0005 ; blocktris.c:2858      LDI16 RP0,0x0005
.org 0x28D9
    LDXI R2,[RP3+1] ; blocktris.c:2859      LDXI R2,[RP3+1]
.org 0x28DC
    LDI R3,0x00 ; blocktris.c:2860      LDI R3,0
.org 0x28DF
    ADD16 RP0,RP1 ; blocktris.c:2861      ADD16 RP0,RP1
.org 0x28E1
    LDI R1,0x00 ; blocktris.c:2862      LDI R1,0
.org 0x28E4
    LDI R1,0x00 ; blocktris.c:2863      LDI R1,0
.org 0x28E7
    PUSH16 RP0 ; blocktris.c:2864      PUSH16 RP0
.org 0x28E9
    LDI16 RP0,0x8402 ; blocktris.c:2865      LDI16 RP0,c_626F617264
.org 0x28ED
    PUSH16 RP0 ; blocktris.c:2866      PUSH16 RP0
.org 0x28EF
    LDI16 RP0,0x84E5 ; blocktris.c:2867      LDI16 RP0,c_726F775F62617365
.org 0x28F3
    LDXI R2,[RP3+1] ; blocktris.c:2868      LDXI R2,[RP3+1]
.org 0x28F6
    LDI R3,0x00 ; blocktris.c:2869      LDI R3,0
.org 0x28F9
    ADD16 RP0,RP1 ; blocktris.c:2870      ADD16 RP0,RP1
.org 0x28FB
    LDX R0,[RP0] ; blocktris.c:2871      LDX R0,[RP0]
.org 0x28FD
    LDI R1,0x00 ; blocktris.c:2872      LDI R1,0
.org 0x2900
    LDXI R2,[RP3+2] ; blocktris.c:2873      LDXI R2,[RP3+2]
.org 0x2903
    LDI R3,0x00 ; blocktris.c:2874      LDI R3,0
.org 0x2906
    ADD16 RP0,RP1 ; blocktris.c:2875      ADD16 RP0,RP1
.org 0x2908
    MOV16 RP1,RP0 ; blocktris.c:2876      MOV16 RP1,RP0
.org 0x290A
    POP16 RP0 ; blocktris.c:2877      POP16 RP0
.org 0x290C
    ADD16 RP0,RP1 ; blocktris.c:2878      ADD16 RP0,RP1
.org 0x290E
    LDX R0,[RP0] ; blocktris.c:2879      LDX R0,[RP0]
.org 0x2910
    LDI R1,0x00 ; blocktris.c:2880      LDI R1,0
.org 0x2913
    LDI R1,0x00 ; blocktris.c:2881      LDI R1,0
.org 0x2916
    PUSH16 RP0 ; blocktris.c:2882      PUSH16 RP0
.org 0x2918
    CALL 0x1635 ; blocktris.c:2883      CALL c_707574
.org 0x291B
    ADJSP +6 ; blocktris.c:2884      ADJSP +6
.org 0x291D
    LDXI R0,[RP3+0] ; blocktris.c:2888      LDXI R0,[RP3+0]
.org 0x2920
    LDI R1,0x00 ; blocktris.c:2889      LDI R1,0
.org 0x2923
    INC16 RP0 ; blocktris.c:2890      INC16 RP0
.org 0x2925
    LDI R1,0x00 ; blocktris.c:2891      LDI R1,0
.org 0x2928
    STXI [RP3+0],R0 ; blocktris.c:2892      STXI [RP3+0],R0
.org 0x292B
    LDXI R0,[RP3+0] ; blocktris.c:2894      LDXI R0,[RP3+0]
.org 0x292E
    LDI R1,0x00 ; blocktris.c:2895      LDI R1,0
.org 0x2931
    LDI16 RP1,0x0004 ; blocktris.c:2896      LDI16 RP1,0x0004
.org 0x2935
    CMP16 RP0,RP1 ; blocktris.c:2897      CMP16 RP0,RP1
.org 0x2937
    BGE +3 ; blocktris.c:2898      BGE +3
.org 0x2939
    JMP 0x2885 ; blocktris.c:2899      JMP L_335
.org 0x293C
    LDI16 RP0,0x0000 ; blocktris.c:2902      LDI16 RP0,0x0000
.org 0x2940
    LDI R1,0x00 ; blocktris.c:2903      LDI R1,0
.org 0x2943
    ST [0x8501],R0 ; blocktris.c:2904      ST [c_6F6C645F76616C6964+0],R0
.org 0x2947
    LD R0,[0x8504] ; blocktris.c:2907      LD R0,[c_6B696E64]
.org 0x294B
    LDI R1,0x00 ; blocktris.c:2908      LDI R1,0
.org 0x294E
    LDI R1,0x00 ; blocktris.c:2909      LDI R1,0
.org 0x2951
    PUSH16 RP0 ; blocktris.c:2910      PUSH16 RP0
.org 0x2953
    LD R0,[0x8505] ; blocktris.c:2911      LD R0,[c_726F74]
.org 0x2957
    LDI R1,0x00 ; blocktris.c:2912      LDI R1,0
.org 0x295A
    LDI R1,0x00 ; blocktris.c:2913      LDI R1,0
.org 0x295D
    PUSH16 RP0 ; blocktris.c:2914      PUSH16 RP0
.org 0x295F
    CALL 0x2028 ; blocktris.c:2915      CALL c_73686170655F62617365
.org 0x2962
    ADJSP +4 ; blocktris.c:2916      ADJSP +4
.org 0x2964
    LDI R1,0x00 ; blocktris.c:2917      LDI R1,0
.org 0x2967
    STXI [RP3+1],R0 ; blocktris.c:2918      STXI [RP3+1],R0
.org 0x296A
    LDI16 RP0,0x0000 ; blocktris.c:2919      LDI16 RP0,0x0000
.org 0x296E
    LDI R1,0x00 ; blocktris.c:2920      LDI R1,0
.org 0x2971
    STXI [RP3+0],R0 ; blocktris.c:2921      STXI [RP3+0],R0
.org 0x2974
    JR +75 ; blocktris.c:2922      JR L_346
.org 0x2976
    LD16 RP0,[0x851A] ; blocktris.c:2924      LD16 RP0,[c_7079]
.org 0x297A
    PUSH16 RP0 ; blocktris.c:2925      PUSH16 RP0
.org 0x297C
    LDI16 RP0,0x8080 ; blocktris.c:2926      LDI16 RP0,c_73686170655F79
.org 0x2980
    PUSH16 RP0 ; blocktris.c:2927      PUSH16 RP0
.org 0x2982
    LDXI R0,[RP3+1] ; blocktris.c:2928      LDXI R0,[RP3+1]
.org 0x2985
    LDI R1,0x00 ; blocktris.c:2929      LDI R1,0
.org 0x2988
    LDXI R2,[RP3+0] ; blocktris.c:2930      LDXI R2,[RP3+0]
.org 0x298B
    LDI R3,0x00 ; blocktris.c:2931      LDI R3,0
.org 0x298E
    ADD16 RP0,RP1 ; blocktris.c:2932      ADD16 RP0,RP1
.org 0x2990
    MOV16 RP1,RP0 ; blocktris.c:2933      MOV16 RP1,RP0
.org 0x2992
    POP16 RP0 ; blocktris.c:2934      POP16 RP0
.org 0x2994
    ADD16 RP0,RP1 ; blocktris.c:2935      ADD16 RP0,RP1
.org 0x2996
    LDX R0,[RP0] ; blocktris.c:2936      LDX R0,[RP0]
.org 0x2998
    LDI R1,0x00 ; blocktris.c:2937      LDI R1,0
.org 0x299B
    MOV16 RP1,RP0 ; blocktris.c:2938      MOV16 RP1,RP0
.org 0x299D
    POP16 RP0 ; blocktris.c:2939      POP16 RP0
.org 0x299F
    ADD16 RP0,RP1 ; blocktris.c:2940      ADD16 RP0,RP1
.org 0x29A1
    LDI16 RP1,0x0000 ; blocktris.c:2941      LDI16 RP1,0x0000
.org 0x29A5
    CMP16 RP0,RP1 ; blocktris.c:2942      CMP16 RP0,RP1
.org 0x29A7
    BGE +10 ; blocktris.c:2943      BGE L_348
.org 0x29A9
    CALL 0x1BA1 ; blocktris.c:2945      CALL c_67616D655F6F766572
.org 0x29AC
    LDI16 RP0,0x0000 ; blocktris.c:2946      LDI16 RP0,0
.org 0x29B0
    JMP 0x2D5C ; blocktris.c:2947      JMP L_321
.org 0x29B3
    LDXI R0,[RP3+0] ; blocktris.c:2952      LDXI R0,[RP3+0]
.org 0x29B6
    LDI R1,0x00 ; blocktris.c:2953      LDI R1,0
.org 0x29B9
    INC16 RP0 ; blocktris.c:2954      INC16 RP0
.org 0x29BB
    LDI R1,0x00 ; blocktris.c:2955      LDI R1,0
.org 0x29BE
    STXI [RP3+0],R0 ; blocktris.c:2956      STXI [RP3+0],R0
.org 0x29C1
    LDXI R0,[RP3+0] ; blocktris.c:2958      LDXI R0,[RP3+0]
.org 0x29C4
    LDI R1,0x00 ; blocktris.c:2959      LDI R1,0
.org 0x29C7
    LDI16 RP1,0x0004 ; blocktris.c:2960      LDI16 RP1,0x0004
.org 0x29CB
    CMP16 RP0,RP1 ; blocktris.c:2961      CMP16 RP0,RP1
.org 0x29CD
    BLT -89 ; blocktris.c:2962      BLT L_343
.org 0x29CF
    LDI16 RP0,0x0000 ; blocktris.c:2966      LDI16 RP0,0x0000
.org 0x29D3
    LDI R1,0x00 ; blocktris.c:2967      LDI R1,0
.org 0x29D6
    STXI [RP3+0],R0 ; blocktris.c:2968      STXI [RP3+0],R0
.org 0x29D9
    JMP 0x2AC1 ; blocktris.c:2969      JMP L_355
.org 0x29DC
    LD16 RP0,[0x851A] ; blocktris.c:2971      LD16 RP0,[c_7079]
.org 0x29E0
    PUSH16 RP0 ; blocktris.c:2972      PUSH16 RP0
.org 0x29E2
    LDI16 RP0,0x8080 ; blocktris.c:2973      LDI16 RP0,c_73686170655F79
.org 0x29E6
    LDXI R2,[RP3+1] ; blocktris.c:2974      LDXI R2,[RP3+1]
.org 0x29E9
    LDI R3,0x00 ; blocktris.c:2975      LDI R3,0
.org 0x29EC
    ADD16 RP0,RP1 ; blocktris.c:2976      ADD16 RP0,RP1
.org 0x29EE
    LDX R0,[RP0] ; blocktris.c:2977      LDX R0,[RP0]
.org 0x29F0
    LDI R1,0x00 ; blocktris.c:2978      LDI R1,0
.org 0x29F3
    MOV16 RP1,RP0 ; blocktris.c:2979      MOV16 RP1,RP0
.org 0x29F5
    POP16 RP0 ; blocktris.c:2980      POP16 RP0
.org 0x29F7
    ADD16 RP0,RP1 ; blocktris.c:2981      ADD16 RP0,RP1
.org 0x29F9
    STXI16 [RP3+6],RP0 ; blocktris.c:2982      STXI16 [RP3+6],RP0
.org 0x29FC
    LD16 RP0,[0x8518] ; blocktris.c:2983      LD16 RP0,[c_7078]
.org 0x2A00
    PUSH16 RP0 ; blocktris.c:2984      PUSH16 RP0
.org 0x2A02
    LDI16 RP0,0x8010 ; blocktris.c:2985      LDI16 RP0,c_73686170655F78
.org 0x2A06
    LDXI R2,[RP3+1] ; blocktris.c:2986      LDXI R2,[RP3+1]
.org 0x2A09
    LDI R3,0x00 ; blocktris.c:2987      LDI R3,0
.org 0x2A0C
    ADD16 RP0,RP1 ; blocktris.c:2988      ADD16 RP0,RP1
.org 0x2A0E
    LDX R0,[RP0] ; blocktris.c:2989      LDX R0,[RP0]
.org 0x2A10
    LDI R1,0x00 ; blocktris.c:2990      LDI R1,0
.org 0x2A13
    MOV16 RP1,RP0 ; blocktris.c:2991      MOV16 RP1,RP0
.org 0x2A15
    POP16 RP0 ; blocktris.c:2992      POP16 RP0
.org 0x2A17
    ADD16 RP0,RP1 ; blocktris.c:2993      ADD16 RP0,RP1
.org 0x2A19
    STXI16 [RP3+8],RP0 ; blocktris.c:2994      STXI16 [RP3+8],RP0
.org 0x2A1C
    LDXI R0,[RP3+1] ; blocktris.c:2995      LDXI R0,[RP3+1]
.org 0x2A1F
    LDI R1,0x00 ; blocktris.c:2996      LDI R1,0
.org 0x2A22
    INC16 RP0 ; blocktris.c:2997      INC16 RP0
.org 0x2A24
    LDI R1,0x00 ; blocktris.c:2998      LDI R1,0
.org 0x2A27
    STXI [RP3+1],R0 ; blocktris.c:2999      STXI [RP3+1],R0
.org 0x2A2A
    LDI16 RP0,0x8402 ; blocktris.c:3000      LDI16 RP0,c_626F617264
.org 0x2A2E
    PUSH16 RP0 ; blocktris.c:3001      PUSH16 RP0
.org 0x2A30
    LDI16 RP0,0x84E5 ; blocktris.c:3002      LDI16 RP0,c_726F775F62617365
.org 0x2A34
    LDXI16 RP1,[RP3+6] ; blocktris.c:3003      LDXI16 RP1,[RP3+6]
.org 0x2A37
    ADD16 RP0,RP1 ; blocktris.c:3004      ADD16 RP0,RP1
.org 0x2A39
    LDX R0,[RP0] ; blocktris.c:3005      LDX R0,[RP0]
.org 0x2A3B
    LDI R1,0x00 ; blocktris.c:3006      LDI R1,0
.org 0x2A3E
    LDXI16 RP1,[RP3+8] ; blocktris.c:3007      LDXI16 RP1,[RP3+8]
.org 0x2A41
    ADD16 RP0,RP1 ; blocktris.c:3008      ADD16 RP0,RP1
.org 0x2A43
    MOV16 RP1,RP0 ; blocktris.c:3009      MOV16 RP1,RP0
.org 0x2A45
    POP16 RP0 ; blocktris.c:3010      POP16 RP0
.org 0x2A47
    ADD16 RP0,RP1 ; blocktris.c:3011      ADD16 RP0,RP1
.org 0x2A49
    PUSH16 RP0 ; blocktris.c:3012      PUSH16 RP0
.org 0x2A4B
    LD R0,[0x8504] ; blocktris.c:3013      LD R0,[c_6B696E64]
.org 0x2A4F
    LDI R1,0x00 ; blocktris.c:3014      LDI R1,0
.org 0x2A52
    INC16 RP0 ; blocktris.c:3015      INC16 RP0
.org 0x2A54
    INC16 RP0 ; blocktris.c:3016      INC16 RP0
.org 0x2A56
    LDI R1,0x00 ; blocktris.c:3017      LDI R1,0
.org 0x2A59
    LDI R1,0x00 ; blocktris.c:3018      LDI R1,0
.org 0x2A5C
    POP16 RP1 ; blocktris.c:3019      POP16 RP1
.org 0x2A5E
    STX [RP1],R0 ; blocktris.c:3020      STX [RP1],R0
.org 0x2A60
    LDI16 RP0,0x84D1 ; blocktris.c:3021      LDI16 RP0,c_726F775F636F756E74
.org 0x2A64
    LDXI16 RP1,[RP3+6] ; blocktris.c:3022      LDXI16 RP1,[RP3+6]
.org 0x2A67
    ADD16 RP0,RP1 ; blocktris.c:3023      ADD16 RP0,RP1
.org 0x2A69
    PUSH16 RP0 ; blocktris.c:3024      PUSH16 RP0
.org 0x2A6B
    LDX R0,[RP0] ; blocktris.c:3025      LDX R0,[RP0]
.org 0x2A6D
    LDI R1,0x00 ; blocktris.c:3026      LDI R1,0
.org 0x2A70
    INC16 RP0 ; blocktris.c:3027      INC16 RP0
.org 0x2A72
    LDI R1,0x00 ; blocktris.c:3028      LDI R1,0
.org 0x2A75
    POP16 RP1 ; blocktris.c:3029      POP16 RP1
.org 0x2A77
    STX [RP1],R0 ; blocktris.c:3030      STX [RP1],R0
.org 0x2A79
    LDI16 RP0,0x000A ; blocktris.c:3031      LDI16 RP0,0x000A
.org 0x2A7D
    LDXI16 RP1,[RP3+8] ; blocktris.c:3032      LDXI16 RP1,[RP3+8]
.org 0x2A80
    ADD16 RP0,RP1 ; blocktris.c:3033      ADD16 RP0,RP1
.org 0x2A82
    LDI R1,0x00 ; blocktris.c:3034      LDI R1,0
.org 0x2A85
    LDI R1,0x00 ; blocktris.c:3035      LDI R1,0
.org 0x2A88
    PUSH16 RP0 ; blocktris.c:3036      PUSH16 RP0
.org 0x2A8A
    LDI16 RP0,0x0005 ; blocktris.c:3037      LDI16 RP0,0x0005
.org 0x2A8E
    LDXI16 RP1,[RP3+6] ; blocktris.c:3038      LDXI16 RP1,[RP3+6]
.org 0x2A91
    ADD16 RP0,RP1 ; blocktris.c:3039      ADD16 RP0,RP1
.org 0x2A93
    LDI R1,0x00 ; blocktris.c:3040      LDI R1,0
.org 0x2A96
    LDI R1,0x00 ; blocktris.c:3041      LDI R1,0
.org 0x2A99
    PUSH16 RP0 ; blocktris.c:3042      PUSH16 RP0
.org 0x2A9B
    LD R0,[0x8504] ; blocktris.c:3043      LD R0,[c_6B696E64]
.org 0x2A9F
    LDI R1,0x00 ; blocktris.c:3044      LDI R1,0
.org 0x2AA2
    INC16 RP0 ; blocktris.c:3045      INC16 RP0
.org 0x2AA4
    INC16 RP0 ; blocktris.c:3046      INC16 RP0
.org 0x2AA6
    LDI R1,0x00 ; blocktris.c:3047      LDI R1,0
.org 0x2AA9
    LDI R1,0x00 ; blocktris.c:3048      LDI R1,0
.org 0x2AAC
    PUSH16 RP0 ; blocktris.c:3049      PUSH16 RP0
.org 0x2AAE
    CALL 0x1635 ; blocktris.c:3050      CALL c_707574
.org 0x2AB1
    ADJSP +6 ; blocktris.c:3051      ADJSP +6
.org 0x2AB3
    LDXI R0,[RP3+0] ; blocktris.c:3054      LDXI R0,[RP3+0]
.org 0x2AB6
    LDI R1,0x00 ; blocktris.c:3055      LDI R1,0
.org 0x2AB9
    INC16 RP0 ; blocktris.c:3056      INC16 RP0
.org 0x2ABB
    LDI R1,0x00 ; blocktris.c:3057      LDI R1,0
.org 0x2ABE
    STXI [RP3+0],R0 ; blocktris.c:3058      STXI [RP3+0],R0
.org 0x2AC1
    LDXI R0,[RP3+0] ; blocktris.c:3060      LDXI R0,[RP3+0]
.org 0x2AC4
    LDI R1,0x00 ; blocktris.c:3061      LDI R1,0
.org 0x2AC7
    LDI16 RP1,0x0004 ; blocktris.c:3062      LDI16 RP1,0x0004
.org 0x2ACB
    CMP16 RP0,RP1 ; blocktris.c:3063      CMP16 RP0,RP1
.org 0x2ACD
    BGE +3 ; blocktris.c:3064      BGE +3
.org 0x2ACF
    JMP 0x29DC ; blocktris.c:3065      JMP L_352
.org 0x2AD2
    LDI16 RP0,0x0000 ; blocktris.c:3068      LDI16 RP0,0x0000
.org 0x2AD6
    LDI R1,0x00 ; blocktris.c:3069      LDI R1,0
.org 0x2AD9
    STXI [RP3+3],R0 ; blocktris.c:3070      STXI [RP3+3],R0
.org 0x2ADC
    LDI16 RP0,0x0013 ; blocktris.c:3071      LDI16 RP0,0x0013
.org 0x2AE0
    STXI16 [RP3+4],RP0 ; blocktris.c:3072      STXI16 [RP3+4],RP0
.org 0x2AE3
    JMP 0x2C32 ; blocktris.c:3073      JMP L_361
.org 0x2AE6
    LDI16 RP0,0x84D1 ; blocktris.c:3075      LDI16 RP0,c_726F775F636F756E74
.org 0x2AEA
    LDXI16 RP1,[RP3+4] ; blocktris.c:3076      LDXI16 RP1,[RP3+4]
.org 0x2AED
    ADD16 RP0,RP1 ; blocktris.c:3077      ADD16 RP0,RP1
.org 0x2AEF
    LDX R0,[RP0] ; blocktris.c:3078      LDX R0,[RP0]
.org 0x2AF1
    LDI R1,0x00 ; blocktris.c:3079      LDI R1,0
.org 0x2AF4
    LDI16 RP1,0x000A ; blocktris.c:3080      LDI16 RP1,0x000A
.org 0x2AF8
    CMP16 RP0,RP1 ; blocktris.c:3081      CMP16 RP0,RP1
.org 0x2AFA
    BEQ +3 ; blocktris.c:3082      BEQ +3
.org 0x2AFC
    JMP 0x2C2A ; blocktris.c:3083      JMP L_363
.org 0x2AFF
    LDXI R0,[RP3+3] ; blocktris.c:3084      LDXI R0,[RP3+3]
.org 0x2B02
    LDI R1,0x00 ; blocktris.c:3085      LDI R1,0
.org 0x2B05
    INC16 RP0 ; blocktris.c:3086      INC16 RP0
.org 0x2B07
    LDI R1,0x00 ; blocktris.c:3087      LDI R1,0
.org 0x2B0A
    STXI [RP3+3],R0 ; blocktris.c:3088      STXI [RP3+3],R0
.org 0x2B0D
    LDXI16 RP0,[RP3+4] ; blocktris.c:3089      LDXI16 RP0,[RP3+4]
.org 0x2B10
    STXI16 [RP3+6],RP0 ; blocktris.c:3090      STXI16 [RP3+6],RP0
.org 0x2B13
    JMP 0x2BC8 ; blocktris.c:3091      JMP L_370
.org 0x2B16
    LDI16 RP0,0x84D1 ; blocktris.c:3093      LDI16 RP0,c_726F775F636F756E74
.org 0x2B1A
    LDXI16 RP1,[RP3+6] ; blocktris.c:3094      LDXI16 RP1,[RP3+6]
.org 0x2B1D
    ADD16 RP0,RP1 ; blocktris.c:3095      ADD16 RP0,RP1
.org 0x2B1F
    PUSH16 RP0 ; blocktris.c:3096      PUSH16 RP0
.org 0x2B21
    LDI16 RP0,0x84D1 ; blocktris.c:3097      LDI16 RP0,c_726F775F636F756E74
.org 0x2B25
    PUSH16 RP0 ; blocktris.c:3098      PUSH16 RP0
.org 0x2B27
    LDXI16 RP0,[RP3+6] ; blocktris.c:3099      LDXI16 RP0,[RP3+6]
.org 0x2B2A
    DEC16 RP0 ; blocktris.c:3100      DEC16 RP0
.org 0x2B2C
    MOV16 RP1,RP0 ; blocktris.c:3101      MOV16 RP1,RP0
.org 0x2B2E
    POP16 RP0 ; blocktris.c:3102      POP16 RP0
.org 0x2B30
    ADD16 RP0,RP1 ; blocktris.c:3103      ADD16 RP0,RP1
.org 0x2B32
    LDX R0,[RP0] ; blocktris.c:3104      LDX R0,[RP0]
.org 0x2B34
    LDI R1,0x00 ; blocktris.c:3105      LDI R1,0
.org 0x2B37
    LDI R1,0x00 ; blocktris.c:3106      LDI R1,0
.org 0x2B3A
    POP16 RP1 ; blocktris.c:3107      POP16 RP1
.org 0x2B3C
    STX [RP1],R0 ; blocktris.c:3108      STX [RP1],R0
.org 0x2B3E
    LDI16 RP0,0x0000 ; blocktris.c:3109      LDI16 RP0,0x0000
.org 0x2B42
    LDI R1,0x00 ; blocktris.c:3110      LDI R1,0
.org 0x2B45
    STXI [RP3+2],R0 ; blocktris.c:3111      STXI [RP3+2],R0
.org 0x2B48
    JR +104 ; blocktris.c:3112      JR L_376
.org 0x2B4A
    LDI16 RP0,0x8402 ; blocktris.c:3114      LDI16 RP0,c_626F617264
.org 0x2B4E
    PUSH16 RP0 ; blocktris.c:3115      PUSH16 RP0
.org 0x2B50
    LDI16 RP0,0x84E5 ; blocktris.c:3116      LDI16 RP0,c_726F775F62617365
.org 0x2B54
    LDXI16 RP1,[RP3+6] ; blocktris.c:3117      LDXI16 RP1,[RP3+6]
.org 0x2B57
    ADD16 RP0,RP1 ; blocktris.c:3118      ADD16 RP0,RP1
.org 0x2B59
    LDX R0,[RP0] ; blocktris.c:3119      LDX R0,[RP0]
.org 0x2B5B
    LDI R1,0x00 ; blocktris.c:3120      LDI R1,0
.org 0x2B5E
    LDXI R2,[RP3+2] ; blocktris.c:3121      LDXI R2,[RP3+2]
.org 0x2B61
    LDI R3,0x00 ; blocktris.c:3122      LDI R3,0
.org 0x2B64
    ADD16 RP0,RP1 ; blocktris.c:3123      ADD16 RP0,RP1
.org 0x2B66
    MOV16 RP1,RP0 ; blocktris.c:3124      MOV16 RP1,RP0
.org 0x2B68
    POP16 RP0 ; blocktris.c:3125      POP16 RP0
.org 0x2B6A
    ADD16 RP0,RP1 ; blocktris.c:3126      ADD16 RP0,RP1
.org 0x2B6C
    PUSH16 RP0 ; blocktris.c:3127      PUSH16 RP0
.org 0x2B6E
    LDI16 RP0,0x8402 ; blocktris.c:3128      LDI16 RP0,c_626F617264
.org 0x2B72
    PUSH16 RP0 ; blocktris.c:3129      PUSH16 RP0
.org 0x2B74
    LDI16 RP0,0x84E5 ; blocktris.c:3130      LDI16 RP0,c_726F775F62617365
.org 0x2B78
    PUSH16 RP0 ; blocktris.c:3131      PUSH16 RP0
.org 0x2B7A
    LDXI16 RP0,[RP3+6] ; blocktris.c:3132      LDXI16 RP0,[RP3+6]
.org 0x2B7D
    DEC16 RP0 ; blocktris.c:3133      DEC16 RP0
.org 0x2B7F
    MOV16 RP1,RP0 ; blocktris.c:3134      MOV16 RP1,RP0
.org 0x2B81
    POP16 RP0 ; blocktris.c:3135      POP16 RP0
.org 0x2B83
    ADD16 RP0,RP1 ; blocktris.c:3136      ADD16 RP0,RP1
.org 0x2B85
    LDX R0,[RP0] ; blocktris.c:3137      LDX R0,[RP0]
.org 0x2B87
    LDI R1,0x00 ; blocktris.c:3138      LDI R1,0
.org 0x2B8A
    LDXI R2,[RP3+2] ; blocktris.c:3139      LDXI R2,[RP3+2]
.org 0x2B8D
    LDI R3,0x00 ; blocktris.c:3140      LDI R3,0
.org 0x2B90
    ADD16 RP0,RP1 ; blocktris.c:3141      ADD16 RP0,RP1
.org 0x2B92
    MOV16 RP1,RP0 ; blocktris.c:3142      MOV16 RP1,RP0
.org 0x2B94
    POP16 RP0 ; blocktris.c:3143      POP16 RP0
.org 0x2B96
    ADD16 RP0,RP1 ; blocktris.c:3144      ADD16 RP0,RP1
.org 0x2B98
    LDX R0,[RP0] ; blocktris.c:3145      LDX R0,[RP0]
.org 0x2B9A
    LDI R1,0x00 ; blocktris.c:3146      LDI R1,0
.org 0x2B9D
    LDI R1,0x00 ; blocktris.c:3147      LDI R1,0
.org 0x2BA0
    POP16 RP1 ; blocktris.c:3148      POP16 RP1
.org 0x2BA2
    STX [RP1],R0 ; blocktris.c:3149      STX [RP1],R0
.org 0x2BA4
    LDXI R0,[RP3+2] ; blocktris.c:3151      LDXI R0,[RP3+2]
.org 0x2BA7
    LDI R1,0x00 ; blocktris.c:3152      LDI R1,0
.org 0x2BAA
    INC16 RP0 ; blocktris.c:3153      INC16 RP0
.org 0x2BAC
    LDI R1,0x00 ; blocktris.c:3154      LDI R1,0
.org 0x2BAF
    STXI [RP3+2],R0 ; blocktris.c:3155      STXI [RP3+2],R0
.org 0x2BB2
    LDXI R0,[RP3+2] ; blocktris.c:3157      LDXI R0,[RP3+2]
.org 0x2BB5
    LDI R1,0x00 ; blocktris.c:3158      LDI R1,0
.org 0x2BB8
    LDI16 RP1,0x000A ; blocktris.c:3159      LDI16 RP1,0x000A
.org 0x2BBC
    CMP16 RP0,RP1 ; blocktris.c:3160      CMP16 RP0,RP1
.org 0x2BBE
    BLT -118 ; blocktris.c:3161      BLT L_373
.org 0x2BC0
    LDXI16 RP0,[RP3+6] ; blocktris.c:3167      LDXI16 RP0,[RP3+6]
.org 0x2BC3
    DEC16 RP0 ; blocktris.c:3168      DEC16 RP0
.org 0x2BC5
    STXI16 [RP3+6],RP0 ; blocktris.c:3169      STXI16 [RP3+6],RP0
.org 0x2BC8
    LDXI16 RP0,[RP3+6] ; blocktris.c:3171      LDXI16 RP0,[RP3+6]
.org 0x2BCB
    LDI16 RP1,0x0000 ; blocktris.c:3172      LDI16 RP1,0x0000
.org 0x2BCF
    CMP16 RP0,RP1 ; blocktris.c:3173      CMP16 RP0,RP1
.org 0x2BD1
    BLE +3 ; blocktris.c:3174      BLE +3
.org 0x2BD3
    JMP 0x2B16 ; blocktris.c:3175      JMP L_367
.org 0x2BD6
    LDI16 RP0,0x84D1 ; blocktris.c:3178      LDI16 RP0,c_726F775F636F756E74
.org 0x2BDA
    PUSH16 RP0 ; blocktris.c:3179      PUSH16 RP0
.org 0x2BDC
    LDI16 RP0,0x0000 ; blocktris.c:3180      LDI16 RP0,0x0000
.org 0x2BE0
    LDI R1,0x00 ; blocktris.c:3181      LDI R1,0
.org 0x2BE3
    POP16 RP1 ; blocktris.c:3182      POP16 RP1
.org 0x2BE5
    STX [RP1],R0 ; blocktris.c:3183      STX [RP1],R0
.org 0x2BE7
    LDI16 RP0,0x0000 ; blocktris.c:3184      LDI16 RP0,0x0000
.org 0x2BEB
    LDI R1,0x00 ; blocktris.c:3185      LDI R1,0
.org 0x2BEE
    STXI [RP3+2],R0 ; blocktris.c:3186      STXI [RP3+2],R0
.org 0x2BF1
    JR +39 ; blocktris.c:3187      JR L_381
.org 0x2BF3
    LDI16 RP0,0x8402 ; blocktris.c:3189      LDI16 RP0,c_626F617264
.org 0x2BF7
    LDXI R2,[RP3+2] ; blocktris.c:3190      LDXI R2,[RP3+2]
.org 0x2BFA
    LDI R3,0x00 ; blocktris.c:3191      LDI R3,0
.org 0x2BFD
    ADD16 RP0,RP1 ; blocktris.c:3192      ADD16 RP0,RP1
.org 0x2BFF
    PUSH16 RP0 ; blocktris.c:3193      PUSH16 RP0
.org 0x2C01
    LDI16 RP0,0x0000 ; blocktris.c:3194      LDI16 RP0,0x0000
.org 0x2C05
    LDI R1,0x00 ; blocktris.c:3195      LDI R1,0
.org 0x2C08
    POP16 RP1 ; blocktris.c:3196      POP16 RP1
.org 0x2C0A
    STX [RP1],R0 ; blocktris.c:3197      STX [RP1],R0
.org 0x2C0C
    LDXI R0,[RP3+2] ; blocktris.c:3199      LDXI R0,[RP3+2]
.org 0x2C0F
    LDI R1,0x00 ; blocktris.c:3200      LDI R1,0
.org 0x2C12
    INC16 RP0 ; blocktris.c:3201      INC16 RP0
.org 0x2C14
    LDI R1,0x00 ; blocktris.c:3202      LDI R1,0
.org 0x2C17
    STXI [RP3+2],R0 ; blocktris.c:3203      STXI [RP3+2],R0
.org 0x2C1A
    LDXI R0,[RP3+2] ; blocktris.c:3205      LDXI R0,[RP3+2]
.org 0x2C1D
    LDI R1,0x00 ; blocktris.c:3206      LDI R1,0
.org 0x2C20
    LDI16 RP1,0x000A ; blocktris.c:3207      LDI16 RP1,0x000A
.org 0x2C24
    CMP16 RP0,RP1 ; blocktris.c:3208      CMP16 RP0,RP1
.org 0x2C26
    BLT -53 ; blocktris.c:3209      BLT L_378
.org 0x2C28
    JR +8 ; blocktris.c:3214      JR L_364
.org 0x2C2A
    LDXI16 RP0,[RP3+4] ; blocktris.c:3216      LDXI16 RP0,[RP3+4]
.org 0x2C2D
    DEC16 RP0 ; blocktris.c:3217      DEC16 RP0
.org 0x2C2F
    STXI16 [RP3+4],RP0 ; blocktris.c:3218      STXI16 [RP3+4],RP0
.org 0x2C32
    LDXI16 RP0,[RP3+4] ; blocktris.c:3223      LDXI16 RP0,[RP3+4]
.org 0x2C35
    LDI16 RP1,0x0000 ; blocktris.c:3224      LDI16 RP1,0x0000
.org 0x2C39
    CMP16 RP0,RP1 ; blocktris.c:3225      CMP16 RP0,RP1
.org 0x2C3B
    BLT +3 ; blocktris.c:3226      BLT +3
.org 0x2C3D
    JMP 0x2AE6 ; blocktris.c:3227      JMP L_358
.org 0x2C40
    LDXI R0,[RP3+3] ; blocktris.c:3230      LDXI R0,[RP3+3]
.org 0x2C43
    LDI R1,0x00 ; blocktris.c:3231      LDI R1,0
.org 0x2C46
    OR R0,R1 ; blocktris.c:3232      OR R0,R1
.org 0x2C48
    BNE +3 ; blocktris.c:3233      BNE +3
.org 0x2C4A
    JMP 0x2D44 ; blocktris.c:3234      JMP L_382
.org 0x2C4D
    LDI16 RP0,0x0001 ; blocktris.c:3235      LDI16 RP0,0x0001
.org 0x2C51
    LDI R1,0x00 ; blocktris.c:3236      LDI R1,0
.org 0x2C54
    ST [0x8502],R0 ; blocktris.c:3237      ST [c_64697274795F626F617264+0],R0
.org 0x2C58
    LD16 RP0,[0x8514] ; blocktris.c:3238      LD16 RP0,[c_6C696E6573]
.org 0x2C5C
    LDXI R2,[RP3+3] ; blocktris.c:3239      LDXI R2,[RP3+3]
.org 0x2C5F
    LDI R3,0x00 ; blocktris.c:3240      LDI R3,0
.org 0x2C62
    ADD16 RP0,RP1 ; blocktris.c:3241      ADD16 RP0,RP1
.org 0x2C64
    ST16 [0x8514],RP0 ; blocktris.c:3242      ST16 [c_6C696E6573+0],RP0
.org 0x2C68
    LDXI R0,[RP3+3] ; blocktris.c:3243      LDXI R0,[RP3+3]
.org 0x2C6B
    LDI R1,0x00 ; blocktris.c:3244      LDI R1,0
.org 0x2C6E
    LDI16 RP1,0x0001 ; blocktris.c:3245      LDI16 RP1,0x0001
.org 0x2C72
    CMP16 RP0,RP1 ; blocktris.c:3246      CMP16 RP0,RP1
.org 0x2C74
    BNE +23 ; blocktris.c:3247      BNE L_385
.org 0x2C76
    LDI16 RP0,0x0028 ; blocktris.c:3249      LDI16 RP0,0x0028
.org 0x2C7A
    LD R2,[0x8509] ; blocktris.c:3250      LD R2,[c_6C6576656C]
.org 0x2C7E
    LDI R3,0x00 ; blocktris.c:3251      LDI R3,0
.org 0x2C81
    CALL 0x3AB5 ; blocktris.c:3252      CALL __mul
.org 0x2C84
    PUSH16 RP0 ; blocktris.c:3253      PUSH16 RP0
.org 0x2C86
    CALL 0x27F5 ; blocktris.c:3254      CALL c_6164645F73636F7265
.org 0x2C89
    ADJSP +2 ; blocktris.c:3255      ADJSP +2
.org 0x2C8B
    JR +95 ; blocktris.c:3256      JR L_386
.org 0x2C8D
    LDXI R0,[RP3+3] ; blocktris.c:3258      LDXI R0,[RP3+3]
.org 0x2C90
    LDI R1,0x00 ; blocktris.c:3259      LDI R1,0
.org 0x2C93
    LDI16 RP1,0x0002 ; blocktris.c:3260      LDI16 RP1,0x0002
.org 0x2C97
    CMP16 RP0,RP1 ; blocktris.c:3261      CMP16 RP0,RP1
.org 0x2C99
    BNE +23 ; blocktris.c:3262      BNE L_387
.org 0x2C9B
    LDI16 RP0,0x0064 ; blocktris.c:3264      LDI16 RP0,0x0064
.org 0x2C9F
    LD R2,[0x8509] ; blocktris.c:3265      LD R2,[c_6C6576656C]
.org 0x2CA3
    LDI R3,0x00 ; blocktris.c:3266      LDI R3,0
.org 0x2CA6
    CALL 0x3AB5 ; blocktris.c:3267      CALL __mul
.org 0x2CA9
    PUSH16 RP0 ; blocktris.c:3268      PUSH16 RP0
.org 0x2CAB
    CALL 0x27F5 ; blocktris.c:3269      CALL c_6164645F73636F7265
.org 0x2CAE
    ADJSP +2 ; blocktris.c:3270      ADJSP +2
.org 0x2CB0
    JR +58 ; blocktris.c:3271      JR L_388
.org 0x2CB2
    LDXI R0,[RP3+3] ; blocktris.c:3273      LDXI R0,[RP3+3]
.org 0x2CB5
    LDI R1,0x00 ; blocktris.c:3274      LDI R1,0
.org 0x2CB8
    LDI16 RP1,0x0003 ; blocktris.c:3275      LDI16 RP1,0x0003
.org 0x2CBC
    CMP16 RP0,RP1 ; blocktris.c:3276      CMP16 RP0,RP1
.org 0x2CBE
    BNE +23 ; blocktris.c:3277      BNE L_389
.org 0x2CC0
    LDI16 RP0,0x012C ; blocktris.c:3279      LDI16 RP0,0x012C
.org 0x2CC4
    LD R2,[0x8509] ; blocktris.c:3280      LD R2,[c_6C6576656C]
.org 0x2CC8
    LDI R3,0x00 ; blocktris.c:3281      LDI R3,0
.org 0x2CCB
    CALL 0x3AB5 ; blocktris.c:3282      CALL __mul
.org 0x2CCE
    PUSH16 RP0 ; blocktris.c:3283      PUSH16 RP0
.org 0x2CD0
    CALL 0x27F5 ; blocktris.c:3284      CALL c_6164645F73636F7265
.org 0x2CD3
    ADJSP +2 ; blocktris.c:3285      ADJSP +2
.org 0x2CD5
    JR +21 ; blocktris.c:3286      JR L_390
.org 0x2CD7
    LDI16 RP0,0x04B0 ; blocktris.c:3288      LDI16 RP0,0x04B0
.org 0x2CDB
    LD R2,[0x8509] ; blocktris.c:3289      LD R2,[c_6C6576656C]
.org 0x2CDF
    LDI R3,0x00 ; blocktris.c:3290      LDI R3,0
.org 0x2CE2
    CALL 0x3AB5 ; blocktris.c:3291      CALL __mul
.org 0x2CE5
    PUSH16 RP0 ; blocktris.c:3292      PUSH16 RP0
.org 0x2CE7
    CALL 0x27F5 ; blocktris.c:3293      CALL c_6164645F73636F7265
.org 0x2CEA
    ADJSP +2 ; blocktris.c:3294      ADJSP +2
.org 0x2CEC
    LD R0,[0x8509] ; blocktris.c:3298      LD R0,[c_6C6576656C]
.org 0x2CF0
    LDI R1,0x00 ; blocktris.c:3299      LDI R1,0
.org 0x2CF3
    LDI16 RP1,0x0014 ; blocktris.c:3300      LDI16 RP1,0x0014
.org 0x2CF7
    CMP16 RP0,RP1 ; blocktris.c:3301      CMP16 RP0,RP1
.org 0x2CF9
    BGE +57 ; blocktris.c:3302      BGE L_391
.org 0x2CFB
    LD16 RP0,[0x8514] ; blocktris.c:3304      LD16 RP0,[c_6C696E6573]
.org 0x2CFF
    LDI16 RP1,0x000A ; blocktris.c:3305      LDI16 RP1,0x000A
.org 0x2D03
    CALL 0x3AEF ; blocktris.c:3306      CALL __udiv
.org 0x2D06
    INC16 RP0 ; blocktris.c:3307      INC16 RP0
.org 0x2D08
    LDI16 RP1,0x0014 ; blocktris.c:3308      LDI16 RP1,0x0014
.org 0x2D0C
    CMP16 RP0,RP1 ; blocktris.c:3309      CMP16 RP0,RP1
.org 0x2D0E
    BLS +13 ; blocktris.c:3310      BLS L_394
.org 0x2D10
    LDI16 RP0,0x0014 ; blocktris.c:3312      LDI16 RP0,0x0014
.org 0x2D14
    LDI R1,0x00 ; blocktris.c:3313      LDI R1,0
.org 0x2D17
    ST [0x8509],R0 ; blocktris.c:3314      ST [c_6C6576656C+0],R0
.org 0x2D1B
    JR +23 ; blocktris.c:3315      JR L_395
.org 0x2D1D
    LD16 RP0,[0x8514] ; blocktris.c:3317      LD16 RP0,[c_6C696E6573]
.org 0x2D21
    LDI16 RP1,0x000A ; blocktris.c:3318      LDI16 RP1,0x000A
.org 0x2D25
    CALL 0x3AEF ; blocktris.c:3319      CALL __udiv
.org 0x2D28
    INC16 RP0 ; blocktris.c:3320      INC16 RP0
.org 0x2D2A
    LDI R1,0x00 ; blocktris.c:3321      LDI R1,0
.org 0x2D2D
    LDI R1,0x00 ; blocktris.c:3322      LDI R1,0
.org 0x2D30
    ST [0x8509],R0 ; blocktris.c:3323      ST [c_6C6576656C+0],R0
.org 0x2D34
    LDI16 RP0,0x0003 ; blocktris.c:3327      LDI16 RP0,0x0003
.org 0x2D38
    LDI R1,0x00 ; blocktris.c:3328      LDI R1,0
.org 0x2D3B
    PUSH16 RP0 ; blocktris.c:3329      PUSH16 RP0
.org 0x2D3D
    CALL 0x1B03 ; blocktris.c:3330      CALL c_656666656374
.org 0x2D40
    ADJSP +2 ; blocktris.c:3331      ADJSP +2
.org 0x2D42
    JR +14 ; blocktris.c:3333      JR L_383
.org 0x2D44
    LDI16 RP0,0x0002 ; blocktris.c:3335      LDI16 RP0,0x0002
.org 0x2D48
    LDI R1,0x00 ; blocktris.c:3336      LDI R1,0
.org 0x2D4B
    PUSH16 RP0 ; blocktris.c:3337      PUSH16 RP0
.org 0x2D4D
    CALL 0x1B03 ; blocktris.c:3338      CALL c_656666656374
.org 0x2D50
    ADJSP +2 ; blocktris.c:3339      ADJSP +2
.org 0x2D52
    CALL 0x2204 ; blocktris.c:3341      CALL c_687564
.org 0x2D55
    CALL 0x275F ; blocktris.c:3342      CALL c_737061776E
.org 0x2D58
    LDI16 RP0,0x0000 ; blocktris.c:3344      LDI16 RP0,0
.org 0x2D5C
    LDI16 RP1,0x000C ; blocktris.c:3346      LDI16 RP1,12
.org 0x2D60
    ADD16 RP3,RP1 ; blocktris.c:3347      ADD16 RP3,RP1
.org 0x2D62
    RET ; blocktris.c:3348      RET
.org 0x2D63
    LDI16 RP1,0x000C ; blocktris.c:3352      LDI16 RP1,12
.org 0x2D67
    SUB16 RP3,RP1 ; blocktris.c:3353      SUB16 RP3,RP1
.org 0x2D69
    LDI16 RP1,0xA000 ; blocktris.c:3354      LDI16 RP1,0xA000
.org 0x2D6D
    CMP16 RP3,RP1 ; blocktris.c:3355      CMP16 RP3,RP1
.org 0x2D6F
    BHS +3 ; blocktris.c:3356      BHS +3
.org 0x2D71
    JMP 0x3AB2 ; blocktris.c:3357      JMP __frame_fault
.org 0x2D74
    LD16 RP0,[0x8518] ; blocktris.c:3359      LD16 RP0,[c_7078]
.org 0x2D78
    PUSH16 RP0 ; blocktris.c:3360      PUSH16 RP0
.org 0x2D7A
    LD16 RP0,[0x851A] ; blocktris.c:3361      LD16 RP0,[c_7079]
.org 0x2D7E
    INC16 RP0 ; blocktris.c:3362      INC16 RP0
.org 0x2D80
    PUSH16 RP0 ; blocktris.c:3363      PUSH16 RP0
.org 0x2D82
    LD R0,[0x8505] ; blocktris.c:3364      LD R0,[c_726F74]
.org 0x2D86
    LDI R1,0x00 ; blocktris.c:3365      LDI R1,0
.org 0x2D89
    LDI R1,0x00 ; blocktris.c:3366      LDI R1,0
.org 0x2D8C
    PUSH16 RP0 ; blocktris.c:3367      PUSH16 RP0
.org 0x2D8E
    CALL 0x2084 ; blocktris.c:3368      CALL c_66697473
.org 0x2D91
    ADJSP +6 ; blocktris.c:3369      ADJSP +6
.org 0x2D93
    OR R0,R1 ; blocktris.c:3370      OR R0,R1
.org 0x2D95
    BEQ +23 ; blocktris.c:3371      BEQ L_399
.org 0x2D97
    LD16 RP0,[0x851A] ; blocktris.c:3373      LD16 RP0,[c_7079]
.org 0x2D9B
    INC16 RP0 ; blocktris.c:3374      INC16 RP0
.org 0x2D9D
    ST16 [0x851A],RP0 ; blocktris.c:3375      ST16 [c_7079+0],RP0
.org 0x2DA1
    LDI16 RP0,0x0001 ; blocktris.c:3376      LDI16 RP0,0x0001
.org 0x2DA5
    LDI R1,0x00 ; blocktris.c:3377      LDI R1,0
.org 0x2DA8
    ST [0x8503],R0 ; blocktris.c:3378      ST [c_6368616E676564+0],R0
.org 0x2DAC
    JR +3 ; blocktris.c:3380      JR L_400
.org 0x2DAE
    CALL 0x2859 ; blocktris.c:3382      CALL c_6C6F636B
.org 0x2DB1
    LDI16 RP0,0x0000 ; blocktris.c:3385      LDI16 RP0,0
.org 0x2DB5
    LDI16 RP1,0x000C ; blocktris.c:3387      LDI16 RP1,12
.org 0x2DB9
    ADD16 RP3,RP1 ; blocktris.c:3388      ADD16 RP3,RP1
.org 0x2DBB
    RET ; blocktris.c:3389      RET
.org 0x2DBC
    LDI16 RP1,0x000C ; blocktris.c:3393      LDI16 RP1,12
.org 0x2DC0
    SUB16 RP3,RP1 ; blocktris.c:3394      SUB16 RP3,RP1
.org 0x2DC2
    LDI16 RP1,0xA000 ; blocktris.c:3395      LDI16 RP1,0xA000
.org 0x2DC6
    CMP16 RP3,RP1 ; blocktris.c:3396      CMP16 RP3,RP1
.org 0x2DC8
    BHS +3 ; blocktris.c:3397      BHS +3
.org 0x2DCA
    JMP 0x3AB2 ; blocktris.c:3398      JMP __frame_fault
.org 0x2DCD
    LD R0,[0x8505] ; blocktris.c:3401      LD R0,[c_726F74]
.org 0x2DD1
    LDI R1,0x00 ; blocktris.c:3402      LDI R1,0
.org 0x2DD4
    INC16 RP0 ; blocktris.c:3403      INC16 RP0
.org 0x2DD6
    ANDI R0,0x03 ; blocktris.c:3404      ANDI R0,3
.org 0x2DD9
    LDI R1,0x00 ; blocktris.c:3405      LDI R1,0
.org 0x2DDC
    LDI R1,0x00 ; blocktris.c:3406      LDI R1,0
.org 0x2DDF
    LDI R1,0x00 ; blocktris.c:3407      LDI R1,0
.org 0x2DE2
    STXI [RP3+0],R0 ; blocktris.c:3408      STXI [RP3+0],R0
.org 0x2DE5
    LD16 RP0,[0x8518] ; blocktris.c:3409      LD16 RP0,[c_7078]
.org 0x2DE9
    PUSH16 RP0 ; blocktris.c:3410      PUSH16 RP0
.org 0x2DEB
    LD16 RP0,[0x851A] ; blocktris.c:3411      LD16 RP0,[c_7079]
.org 0x2DEF
    PUSH16 RP0 ; blocktris.c:3412      PUSH16 RP0
.org 0x2DF1
    LDXI R0,[RP3+0] ; blocktris.c:3413      LDXI R0,[RP3+0]
.org 0x2DF4
    LDI R1,0x00 ; blocktris.c:3414      LDI R1,0
.org 0x2DF7
    LDI R1,0x00 ; blocktris.c:3415      LDI R1,0
.org 0x2DFA
    PUSH16 RP0 ; blocktris.c:3416      PUSH16 RP0
.org 0x2DFC
    CALL 0x2084 ; blocktris.c:3417      CALL c_66697473
.org 0x2DFF
    ADJSP +6 ; blocktris.c:3418      ADJSP +6
.org 0x2E01
    OR R0,R1 ; blocktris.c:3419      OR R0,R1
.org 0x2E03
    BEQ +16 ; blocktris.c:3420      BEQ L_406
.org 0x2E05
    LDXI R0,[RP3+0] ; blocktris.c:3422      LDXI R0,[RP3+0]
.org 0x2E08
    LDI R1,0x00 ; blocktris.c:3423      LDI R1,0
.org 0x2E0B
    LDI R1,0x00 ; blocktris.c:3424      LDI R1,0
.org 0x2E0E
    ST [0x8505],R0 ; blocktris.c:3425      ST [c_726F74+0],R0
.org 0x2E12
    JMP 0x2F11 ; blocktris.c:3426      JMP L_407
.org 0x2E15
    LD16 RP0,[0x8518] ; blocktris.c:3428      LD16 RP0,[c_7078]
.org 0x2E19
    DEC16 RP0 ; blocktris.c:3429      DEC16 RP0
.org 0x2E1B
    PUSH16 RP0 ; blocktris.c:3430      PUSH16 RP0
.org 0x2E1D
    LD16 RP0,[0x851A] ; blocktris.c:3431      LD16 RP0,[c_7079]
.org 0x2E21
    PUSH16 RP0 ; blocktris.c:3432      PUSH16 RP0
.org 0x2E23
    LDXI R0,[RP3+0] ; blocktris.c:3433      LDXI R0,[RP3+0]
.org 0x2E26
    LDI R1,0x00 ; blocktris.c:3434      LDI R1,0
.org 0x2E29
    LDI R1,0x00 ; blocktris.c:3435      LDI R1,0
.org 0x2E2C
    PUSH16 RP0 ; blocktris.c:3436      PUSH16 RP0
.org 0x2E2E
    CALL 0x2084 ; blocktris.c:3437      CALL c_66697473
.org 0x2E31
    ADJSP +6 ; blocktris.c:3438      ADJSP +6
.org 0x2E33
    OR R0,R1 ; blocktris.c:3439      OR R0,R1
.org 0x2E35
    BEQ +26 ; blocktris.c:3440      BEQ L_408
.org 0x2E37
    LD16 RP0,[0x8518] ; blocktris.c:3442      LD16 RP0,[c_7078]
.org 0x2E3B
    DEC16 RP0 ; blocktris.c:3443      DEC16 RP0
.org 0x2E3D
    ST16 [0x8518],RP0 ; blocktris.c:3444      ST16 [c_7078+0],RP0
.org 0x2E41
    LDXI R0,[RP3+0] ; blocktris.c:3445      LDXI R0,[RP3+0]
.org 0x2E44
    LDI R1,0x00 ; blocktris.c:3446      LDI R1,0
.org 0x2E47
    LDI R1,0x00 ; blocktris.c:3447      LDI R1,0
.org 0x2E4A
    ST [0x8505],R0 ; blocktris.c:3448      ST [c_726F74+0],R0
.org 0x2E4E
    JMP 0x2F11 ; blocktris.c:3450      JMP L_409
.org 0x2E51
    LD16 RP0,[0x8518] ; blocktris.c:3452      LD16 RP0,[c_7078]
.org 0x2E55
    INC16 RP0 ; blocktris.c:3453      INC16 RP0
.org 0x2E57
    PUSH16 RP0 ; blocktris.c:3454      PUSH16 RP0
.org 0x2E59
    LD16 RP0,[0x851A] ; blocktris.c:3455      LD16 RP0,[c_7079]
.org 0x2E5D
    PUSH16 RP0 ; blocktris.c:3456      PUSH16 RP0
.org 0x2E5F
    LDXI R0,[RP3+0] ; blocktris.c:3457      LDXI R0,[RP3+0]
.org 0x2E62
    LDI R1,0x00 ; blocktris.c:3458      LDI R1,0
.org 0x2E65
    LDI R1,0x00 ; blocktris.c:3459      LDI R1,0
.org 0x2E68
    PUSH16 RP0 ; blocktris.c:3460      PUSH16 RP0
.org 0x2E6A
    CALL 0x2084 ; blocktris.c:3461      CALL c_66697473
.org 0x2E6D
    ADJSP +6 ; blocktris.c:3462      ADJSP +6
.org 0x2E6F
    OR R0,R1 ; blocktris.c:3463      OR R0,R1
.org 0x2E71
    BEQ +26 ; blocktris.c:3464      BEQ L_411
.org 0x2E73
    LD16 RP0,[0x8518] ; blocktris.c:3466      LD16 RP0,[c_7078]
.org 0x2E77
    INC16 RP0 ; blocktris.c:3467      INC16 RP0
.org 0x2E79
    ST16 [0x8518],RP0 ; blocktris.c:3468      ST16 [c_7078+0],RP0
.org 0x2E7D
    LDXI R0,[RP3+0] ; blocktris.c:3469      LDXI R0,[RP3+0]
.org 0x2E80
    LDI R1,0x00 ; blocktris.c:3470      LDI R1,0
.org 0x2E83
    LDI R1,0x00 ; blocktris.c:3471      LDI R1,0
.org 0x2E86
    ST [0x8505],R0 ; blocktris.c:3472      ST [c_726F74+0],R0
.org 0x2E8A
    JMP 0x2F11 ; blocktris.c:3474      JMP L_412
.org 0x2E8D
    LD16 RP0,[0x8518] ; blocktris.c:3476      LD16 RP0,[c_7078]
.org 0x2E91
    DEC16 RP0 ; blocktris.c:3477      DEC16 RP0
.org 0x2E93
    DEC16 RP0 ; blocktris.c:3478      DEC16 RP0
.org 0x2E95
    PUSH16 RP0 ; blocktris.c:3479      PUSH16 RP0
.org 0x2E97
    LD16 RP0,[0x851A] ; blocktris.c:3480      LD16 RP0,[c_7079]
.org 0x2E9B
    PUSH16 RP0 ; blocktris.c:3481      PUSH16 RP0
.org 0x2E9D
    LDXI R0,[RP3+0] ; blocktris.c:3482      LDXI R0,[RP3+0]
.org 0x2EA0
    LDI R1,0x00 ; blocktris.c:3483      LDI R1,0
.org 0x2EA3
    LDI R1,0x00 ; blocktris.c:3484      LDI R1,0
.org 0x2EA6
    PUSH16 RP0 ; blocktris.c:3485      PUSH16 RP0
.org 0x2EA8
    CALL 0x2084 ; blocktris.c:3486      CALL c_66697473
.org 0x2EAB
    ADJSP +6 ; blocktris.c:3487      ADJSP +6
.org 0x2EAD
    OR R0,R1 ; blocktris.c:3488      OR R0,R1
.org 0x2EAF
    BEQ +27 ; blocktris.c:3489      BEQ L_414
.org 0x2EB1
    LD16 RP0,[0x8518] ; blocktris.c:3491      LD16 RP0,[c_7078]
.org 0x2EB5
    DEC16 RP0 ; blocktris.c:3492      DEC16 RP0
.org 0x2EB7
    DEC16 RP0 ; blocktris.c:3493      DEC16 RP0
.org 0x2EB9
    ST16 [0x8518],RP0 ; blocktris.c:3494      ST16 [c_7078+0],RP0
.org 0x2EBD
    LDXI R0,[RP3+0] ; blocktris.c:3495      LDXI R0,[RP3+0]
.org 0x2EC0
    LDI R1,0x00 ; blocktris.c:3496      LDI R1,0
.org 0x2EC3
    LDI R1,0x00 ; blocktris.c:3497      LDI R1,0
.org 0x2EC6
    ST [0x8505],R0 ; blocktris.c:3498      ST [c_726F74+0],R0
.org 0x2ECA
    JR +69 ; blocktris.c:3500      JR L_415
.org 0x2ECC
    LD16 RP0,[0x8518] ; blocktris.c:3502      LD16 RP0,[c_7078]
.org 0x2ED0
    INC16 RP0 ; blocktris.c:3503      INC16 RP0
.org 0x2ED2
    INC16 RP0 ; blocktris.c:3504      INC16 RP0
.org 0x2ED4
    PUSH16 RP0 ; blocktris.c:3505      PUSH16 RP0
.org 0x2ED6
    LD16 RP0,[0x851A] ; blocktris.c:3506      LD16 RP0,[c_7079]
.org 0x2EDA
    PUSH16 RP0 ; blocktris.c:3507      PUSH16 RP0
.org 0x2EDC
    LDXI R0,[RP3+0] ; blocktris.c:3508      LDXI R0,[RP3+0]
.org 0x2EDF
    LDI R1,0x00 ; blocktris.c:3509      LDI R1,0
.org 0x2EE2
    LDI R1,0x00 ; blocktris.c:3510      LDI R1,0
.org 0x2EE5
    PUSH16 RP0 ; blocktris.c:3511      PUSH16 RP0
.org 0x2EE7
    CALL 0x2084 ; blocktris.c:3512      CALL c_66697473
.org 0x2EEA
    ADJSP +6 ; blocktris.c:3513      ADJSP +6
.org 0x2EEC
    OR R0,R1 ; blocktris.c:3514      OR R0,R1
.org 0x2EEE
    BEQ +27 ; blocktris.c:3515      BEQ L_417
.org 0x2EF0
    LD16 RP0,[0x8518] ; blocktris.c:3517      LD16 RP0,[c_7078]
.org 0x2EF4
    INC16 RP0 ; blocktris.c:3518      INC16 RP0
.org 0x2EF6
    INC16 RP0 ; blocktris.c:3519      INC16 RP0
.org 0x2EF8
    ST16 [0x8518],RP0 ; blocktris.c:3520      ST16 [c_7078+0],RP0
.org 0x2EFC
    LDXI R0,[RP3+0] ; blocktris.c:3521      LDXI R0,[RP3+0]
.org 0x2EFF
    LDI R1,0x00 ; blocktris.c:3522      LDI R1,0
.org 0x2F02
    LDI R1,0x00 ; blocktris.c:3523      LDI R1,0
.org 0x2F05
    ST [0x8505],R0 ; blocktris.c:3524      ST [c_726F74+0],R0
.org 0x2F09
    JR +6 ; blocktris.c:3526      JR L_418
.org 0x2F0B
    LDI16 RP0,0x0000 ; blocktris.c:3528      LDI16 RP0,0
.org 0x2F0F
    JR +29 ; blocktris.c:3529      JR L_402
.org 0x2F11
    LDI16 RP0,0x0001 ; blocktris.c:3535      LDI16 RP0,0x0001
.org 0x2F15
    LDI R1,0x00 ; blocktris.c:3536      LDI R1,0
.org 0x2F18
    ST [0x8503],R0 ; blocktris.c:3537      ST [c_6368616E676564+0],R0
.org 0x2F1C
    LDI16 RP0,0x0001 ; blocktris.c:3538      LDI16 RP0,0x0001
.org 0x2F20
    LDI R1,0x00 ; blocktris.c:3539      LDI R1,0
.org 0x2F23
    PUSH16 RP0 ; blocktris.c:3540      PUSH16 RP0
.org 0x2F25
    CALL 0x1B03 ; blocktris.c:3541      CALL c_656666656374
.org 0x2F28
    ADJSP +2 ; blocktris.c:3542      ADJSP +2
.org 0x2F2A
    LDI16 RP0,0x0000 ; blocktris.c:3544      LDI16 RP0,0
.org 0x2F2E
    LDI16 RP1,0x000C ; blocktris.c:3546      LDI16 RP1,12
.org 0x2F32
    ADD16 RP3,RP1 ; blocktris.c:3547      ADD16 RP3,RP1
.org 0x2F34
    RET ; blocktris.c:3548      RET
.org 0x2F35
    LDI16 RP1,0x000C ; blocktris.c:3552      LDI16 RP1,12
.org 0x2F39
    SUB16 RP3,RP1 ; blocktris.c:3553      SUB16 RP3,RP1
.org 0x2F3B
    LDI16 RP1,0xA000 ; blocktris.c:3554      LDI16 RP1,0xA000
.org 0x2F3F
    CMP16 RP3,RP1 ; blocktris.c:3555      CMP16 RP3,RP1
.org 0x2F41
    BHS +3 ; blocktris.c:3556      BHS +3
.org 0x2F43
    JMP 0x3AB2 ; blocktris.c:3557      JMP __frame_fault
.org 0x2F46
    CALL 0x1AA4 ; blocktris.c:3561      CALL c_73696C656E6365
.org 0x2F49
    CALL 0x16BA ; blocktris.c:3562      CALL c_626C616E6B
.org 0x2F4C
    LDI16 RP0,0x0000 ; blocktris.c:3563      LDI16 RP0,0x0000
.org 0x2F50
    STXI16 [RP3+0],RP0 ; blocktris.c:3564      STXI16 [RP3+0],RP0
.org 0x2F53
    JR +30 ; blocktris.c:3565      JR L_429
.org 0x2F55
    LDI16 RP0,0x8402 ; blocktris.c:3567      LDI16 RP0,c_626F617264
.org 0x2F59
    LDXI16 RP1,[RP3+0] ; blocktris.c:3568      LDXI16 RP1,[RP3+0]
.org 0x2F5C
    ADD16 RP0,RP1 ; blocktris.c:3569      ADD16 RP0,RP1
.org 0x2F5E
    PUSH16 RP0 ; blocktris.c:3570      PUSH16 RP0
.org 0x2F60
    LDI16 RP0,0x0000 ; blocktris.c:3571      LDI16 RP0,0x0000
.org 0x2F64
    LDI R1,0x00 ; blocktris.c:3572      LDI R1,0
.org 0x2F67
    POP16 RP1 ; blocktris.c:3573      POP16 RP1
.org 0x2F69
    STX [RP1],R0 ; blocktris.c:3574      STX [RP1],R0
.org 0x2F6B
    LDXI16 RP0,[RP3+0] ; blocktris.c:3577      LDXI16 RP0,[RP3+0]
.org 0x2F6E
    INC16 RP0 ; blocktris.c:3578      INC16 RP0
.org 0x2F70
    STXI16 [RP3+0],RP0 ; blocktris.c:3579      STXI16 [RP3+0],RP0
.org 0x2F73
    LDXI16 RP0,[RP3+0] ; blocktris.c:3581      LDXI16 RP0,[RP3+0]
.org 0x2F76
    LDI16 RP1,0x00C8 ; blocktris.c:3582      LDI16 RP1,0x00C8
.org 0x2F7A
    CMP16 RP0,RP1 ; blocktris.c:3583      CMP16 RP0,RP1
.org 0x2F7C
    BLO -41 ; blocktris.c:3584      BLO L_426
.org 0x2F7E
    LDI16 RP0,0x0000 ; blocktris.c:3588      LDI16 RP0,0x0000
.org 0x2F82
    LDI R1,0x00 ; blocktris.c:3589      LDI R1,0
.org 0x2F85
    STXI [RP3+2],R0 ; blocktris.c:3590      STXI [RP3+2],R0
.org 0x2F88
    JR +76 ; blocktris.c:3591      JR L_435
.org 0x2F8A
    LDI16 RP0,0x84E5 ; blocktris.c:3593      LDI16 RP0,c_726F775F62617365
.org 0x2F8E
    LDXI R2,[RP3+2] ; blocktris.c:3594      LDXI R2,[RP3+2]
.org 0x2F91
    LDI R3,0x00 ; blocktris.c:3595      LDI R3,0
.org 0x2F94
    ADD16 RP0,RP1 ; blocktris.c:3596      ADD16 RP0,RP1
.org 0x2F96
    PUSH16 RP0 ; blocktris.c:3597      PUSH16 RP0
.org 0x2F98
    LDXI R0,[RP3+2] ; blocktris.c:3598      LDXI R0,[RP3+2]
.org 0x2F9B
    LDI R1,0x00 ; blocktris.c:3599      LDI R1,0
.org 0x2F9E
    LDI16 RP1,0x000A ; blocktris.c:3600      LDI16 RP1,0x000A
.org 0x2FA2
    CALL 0x3AB5 ; blocktris.c:3601      CALL __mul
.org 0x2FA5
    LDI R1,0x00 ; blocktris.c:3602      LDI R1,0
.org 0x2FA8
    LDI R1,0x00 ; blocktris.c:3603      LDI R1,0
.org 0x2FAB
    POP16 RP1 ; blocktris.c:3604      POP16 RP1
.org 0x2FAD
    STX [RP1],R0 ; blocktris.c:3605      STX [RP1],R0
.org 0x2FAF
    LDI16 RP0,0x84D1 ; blocktris.c:3606      LDI16 RP0,c_726F775F636F756E74
.org 0x2FB3
    LDXI R2,[RP3+2] ; blocktris.c:3607      LDXI R2,[RP3+2]
.org 0x2FB6
    LDI R3,0x00 ; blocktris.c:3608      LDI R3,0
.org 0x2FB9
    ADD16 RP0,RP1 ; blocktris.c:3609      ADD16 RP0,RP1
.org 0x2FBB
    PUSH16 RP0 ; blocktris.c:3610      PUSH16 RP0
.org 0x2FBD
    LDI16 RP0,0x0000 ; blocktris.c:3611      LDI16 RP0,0x0000
.org 0x2FC1
    LDI R1,0x00 ; blocktris.c:3612      LDI R1,0
.org 0x2FC4
    POP16 RP1 ; blocktris.c:3613      POP16 RP1
.org 0x2FC6
    STX [RP1],R0 ; blocktris.c:3614      STX [RP1],R0
.org 0x2FC8
    LDXI R0,[RP3+2] ; blocktris.c:3617      LDXI R0,[RP3+2]
.org 0x2FCB
    LDI R1,0x00 ; blocktris.c:3618      LDI R1,0
.org 0x2FCE
    INC16 RP0 ; blocktris.c:3619      INC16 RP0
.org 0x2FD0
    LDI R1,0x00 ; blocktris.c:3620      LDI R1,0
.org 0x2FD3
    STXI [RP3+2],R0 ; blocktris.c:3621      STXI [RP3+2],R0
.org 0x2FD6
    LDXI R0,[RP3+2] ; blocktris.c:3623      LDXI R0,[RP3+2]
.org 0x2FD9
    LDI R1,0x00 ; blocktris.c:3624      LDI R1,0
.org 0x2FDC
    LDI16 RP1,0x0014 ; blocktris.c:3625      LDI16 RP1,0x0014
.org 0x2FE0
    CMP16 RP0,RP1 ; blocktris.c:3626      CMP16 RP0,RP1
.org 0x2FE2
    BLT -90 ; blocktris.c:3627      BLT L_432
.org 0x2FE4
    LDI16 RP0,0x0000 ; blocktris.c:3631      LDI16 RP0,0x0000
.org 0x2FE8
    LDI R1,0x00 ; blocktris.c:3632      LDI R1,0
.org 0x2FEB
    ST [0x8501],R0 ; blocktris.c:3633      ST [c_6F6C645F76616C6964+0],R0
.org 0x2FEF
    LDI16 RP0,0x0000 ; blocktris.c:3634      LDI16 RP0,0x0000
.org 0x2FF3
    LDI R1,0x00 ; blocktris.c:3635      LDI R1,0
.org 0x2FF6
    ST [0x8502],R0 ; blocktris.c:3636      ST [c_64697274795F626F617264+0],R0
.org 0x2FFA
    LDI16 RP0,0x0000 ; blocktris.c:3637      LDI16 RP0,0x0000
.org 0x2FFE
    ST16 [0x8512],RP0 ; blocktris.c:3638      ST16 [c_73636F7265+0],RP0
.org 0x3002
    LDI16 RP0,0x0000 ; blocktris.c:3639      LDI16 RP0,0x0000
.org 0x3006
    ST16 [0x8514],RP0 ; blocktris.c:3640      ST16 [c_6C696E6573+0],RP0
.org 0x300A
    LDI16 RP0,0x0001 ; blocktris.c:3641      LDI16 RP0,0x0001
.org 0x300E
    LDI R1,0x00 ; blocktris.c:3642      LDI R1,0
.org 0x3011
    ST [0x8509],R0 ; blocktris.c:3643      ST [c_6C6576656C+0],R0
.org 0x3015
    LDI16 RP0,0x0007 ; blocktris.c:3644      LDI16 RP0,0x0007
.org 0x3019
    LDI R1,0x00 ; blocktris.c:3645      LDI R1,0
.org 0x301C
    ST [0x8507],R0 ; blocktris.c:3646      ST [c_6261675F706F73+0],R0
.org 0x3020
    CALL 0x1EDF ; blocktris.c:3647      CALL c_74616B65
.org 0x3023
    LDI R1,0x00 ; blocktris.c:3648      LDI R1,0
.org 0x3026
    ST [0x8506],R0 ; blocktris.c:3649      ST [c_6E6578745F7069656365+0],R0
.org 0x302A
    LDI16 RP0,0x0001 ; blocktris.c:3650      LDI16 RP0,0x0001
.org 0x302E
    LDI R1,0x00 ; blocktris.c:3651      LDI R1,0
.org 0x3031
    ST [0x8508],R0 ; blocktris.c:3652      ST [c_7374617465+0],R0
.org 0x3035
    LDI16 RP0,0x0000 ; blocktris.c:3653      LDI16 RP0,0x0000
.org 0x3039
    LDI R1,0x00 ; blocktris.c:3654      LDI R1,0
.org 0x303C
    ST [0x850F],R0 ; blocktris.c:3655      ST [c_73746570+0],R0
.org 0x3040
    LDI16 RP0,0x0000 ; blocktris.c:3656      LDI16 RP0,0x0000
.org 0x3044
    LDI R1,0x00 ; blocktris.c:3657      LDI R1,0
.org 0x3047
    ST [0x8510],R0 ; blocktris.c:3658      ST [c_6D636C6F636B+0],R0
.org 0x304B
    LDI16 RP0,0x000A ; blocktris.c:3659      LDI16 RP0,0x000A
.org 0x304F
    LDI R1,0x00 ; blocktris.c:3660      LDI R1,0
.org 0x3052
    PUSH16 RP0 ; blocktris.c:3661      PUSH16 RP0
.org 0x3054
    LDI16 RP0,0x0002 ; blocktris.c:3662      LDI16 RP0,0x0002
.org 0x3058
    LDI R1,0x00 ; blocktris.c:3663      LDI R1,0
.org 0x305B
    PUSH16 RP0 ; blocktris.c:3664      PUSH16 RP0
.org 0x305D
    LDI16 RP0,0x3B44 ; blocktris.c:3665      LDI16 RP0,str_2
.org 0x3061
    PUSH16 RP0 ; blocktris.c:3666      PUSH16 RP0
.org 0x3063
    CALL 0x1308 ; blocktris.c:3667      CALL c_746578745F6174
.org 0x3066
    ADJSP +6 ; blocktris.c:3668      ADJSP +6
.org 0x3068
    LDI16 RP0,0x0017 ; blocktris.c:3669      LDI16 RP0,0x0017
.org 0x306C
    LDI R1,0x00 ; blocktris.c:3670      LDI R1,0
.org 0x306F
    PUSH16 RP0 ; blocktris.c:3671      PUSH16 RP0
.org 0x3071
    LDI16 RP0,0x0004 ; blocktris.c:3672      LDI16 RP0,0x0004
.org 0x3075
    LDI R1,0x00 ; blocktris.c:3673      LDI R1,0
.org 0x3078
    PUSH16 RP0 ; blocktris.c:3674      PUSH16 RP0
.org 0x307A
    LDI16 RP0,0x3B4F ; blocktris.c:3675      LDI16 RP0,str_3
.org 0x307E
    PUSH16 RP0 ; blocktris.c:3676      PUSH16 RP0
.org 0x3080
    CALL 0x1308 ; blocktris.c:3677      CALL c_746578745F6174
.org 0x3083
    ADJSP +6 ; blocktris.c:3678      ADJSP +6
.org 0x3085
    LDI16 RP0,0x0017 ; blocktris.c:3679      LDI16 RP0,0x0017
.org 0x3089
    LDI R1,0x00 ; blocktris.c:3680      LDI R1,0
.org 0x308C
    PUSH16 RP0 ; blocktris.c:3681      PUSH16 RP0
.org 0x308E
    LDI16 RP0,0x0008 ; blocktris.c:3682      LDI16 RP0,0x0008
.org 0x3092
    LDI R1,0x00 ; blocktris.c:3683      LDI R1,0
.org 0x3095
    PUSH16 RP0 ; blocktris.c:3684      PUSH16 RP0
.org 0x3097
    LDI16 RP0,0x3B55 ; blocktris.c:3685      LDI16 RP0,str_4
.org 0x309B
    PUSH16 RP0 ; blocktris.c:3686      PUSH16 RP0
.org 0x309D
    CALL 0x1308 ; blocktris.c:3687      CALL c_746578745F6174
.org 0x30A0
    ADJSP +6 ; blocktris.c:3688      ADJSP +6
.org 0x30A2
    LDI16 RP0,0x0017 ; blocktris.c:3689      LDI16 RP0,0x0017
.org 0x30A6
    LDI R1,0x00 ; blocktris.c:3690      LDI R1,0
.org 0x30A9
    PUSH16 RP0 ; blocktris.c:3691      PUSH16 RP0
.org 0x30AB
    LDI16 RP0,0x000C ; blocktris.c:3692      LDI16 RP0,0x000C
.org 0x30AF
    LDI R1,0x00 ; blocktris.c:3693      LDI R1,0
.org 0x30B2
    PUSH16 RP0 ; blocktris.c:3694      PUSH16 RP0
.org 0x30B4
    LDI16 RP0,0x3B5B ; blocktris.c:3695      LDI16 RP0,str_5
.org 0x30B8
    PUSH16 RP0 ; blocktris.c:3696      PUSH16 RP0
.org 0x30BA
    CALL 0x1308 ; blocktris.c:3697      CALL c_746578745F6174
.org 0x30BD
    ADJSP +6 ; blocktris.c:3698      ADJSP +6
.org 0x30BF
    LDI16 RP0,0x0017 ; blocktris.c:3699      LDI16 RP0,0x0017
.org 0x30C3
    LDI R1,0x00 ; blocktris.c:3700      LDI R1,0
.org 0x30C6
    PUSH16 RP0 ; blocktris.c:3701      PUSH16 RP0
.org 0x30C8
    LDI16 RP0,0x0010 ; blocktris.c:3702      LDI16 RP0,0x0010
.org 0x30CC
    LDI R1,0x00 ; blocktris.c:3703      LDI R1,0
.org 0x30CF
    PUSH16 RP0 ; blocktris.c:3704      PUSH16 RP0
.org 0x30D1
    LDI16 RP0,0x3B61 ; blocktris.c:3705      LDI16 RP0,str_6
.org 0x30D5
    PUSH16 RP0 ; blocktris.c:3706      PUSH16 RP0
.org 0x30D7
    CALL 0x1308 ; blocktris.c:3707      CALL c_746578745F6174
.org 0x30DA
    ADJSP +6 ; blocktris.c:3708      ADJSP +6
.org 0x30DC
    LDI16 RP0,0x0017 ; blocktris.c:3709      LDI16 RP0,0x0017
.org 0x30E0
    LDI R1,0x00 ; blocktris.c:3710      LDI R1,0
.org 0x30E3
    PUSH16 RP0 ; blocktris.c:3711      PUSH16 RP0
.org 0x30E5
    LDI16 RP0,0x0015 ; blocktris.c:3712      LDI16 RP0,0x0015
.org 0x30E9
    LDI R1,0x00 ; blocktris.c:3713      LDI R1,0
.org 0x30EC
    PUSH16 RP0 ; blocktris.c:3714      PUSH16 RP0
.org 0x30EE
    LDI16 RP0,0x3B66 ; blocktris.c:3715      LDI16 RP0,str_7
.org 0x30F2
    PUSH16 RP0 ; blocktris.c:3716      PUSH16 RP0
.org 0x30F4
    CALL 0x1308 ; blocktris.c:3717      CALL c_746578745F6174
.org 0x30F7
    ADJSP +6 ; blocktris.c:3718      ADJSP +6
.org 0x30F9
    LDI16 RP0,0x0003 ; blocktris.c:3719      LDI16 RP0,0x0003
.org 0x30FD
    LDI R1,0x00 ; blocktris.c:3720      LDI R1,0
.org 0x3100
    PUSH16 RP0 ; blocktris.c:3721      PUSH16 RP0
.org 0x3102
    LDI16 RP0,0x001B ; blocktris.c:3722      LDI16 RP0,0x001B
.org 0x3106
    LDI R1,0x00 ; blocktris.c:3723      LDI R1,0
.org 0x3109
    PUSH16 RP0 ; blocktris.c:3724      PUSH16 RP0
.org 0x310B
    LDI16 RP0,0x3B6B ; blocktris.c:3725      LDI16 RP0,str_8
.org 0x310F
    PUSH16 RP0 ; blocktris.c:3726      PUSH16 RP0
.org 0x3111
    CALL 0x1308 ; blocktris.c:3727      CALL c_746578745F6174
.org 0x3114
    ADJSP +6 ; blocktris.c:3728      ADJSP +6
.org 0x3116
    LDI16 RP0,0x0003 ; blocktris.c:3729      LDI16 RP0,0x0003
.org 0x311A
    LDI R1,0x00 ; blocktris.c:3730      LDI R1,0
.org 0x311D
    PUSH16 RP0 ; blocktris.c:3731      PUSH16 RP0
.org 0x311F
    LDI16 RP0,0x001C ; blocktris.c:3732      LDI16 RP0,0x001C
.org 0x3123
    LDI R1,0x00 ; blocktris.c:3733      LDI R1,0
.org 0x3126
    PUSH16 RP0 ; blocktris.c:3734      PUSH16 RP0
.org 0x3128
    LDI16 RP0,0x3B82 ; blocktris.c:3735      LDI16 RP0,str_9
.org 0x312C
    PUSH16 RP0 ; blocktris.c:3736      PUSH16 RP0
.org 0x312E
    CALL 0x1308 ; blocktris.c:3737      CALL c_746578745F6174
.org 0x3131
    ADJSP +6 ; blocktris.c:3738      ADJSP +6
.org 0x3133
    LDI16 RP0,0x0004 ; blocktris.c:3739      LDI16 RP0,0x0004
.org 0x3137
    LDI R1,0x00 ; blocktris.c:3740      LDI R1,0
.org 0x313A
    STXI [RP3+2],R0 ; blocktris.c:3741      STXI [RP3+2],R0
.org 0x313D
    JR +82 ; blocktris.c:3742      JR L_441
.org 0x313F
    LDI16 RP0,0x0009 ; blocktris.c:3744      LDI16 RP0,0x0009
.org 0x3143
    LDI R1,0x00 ; blocktris.c:3745      LDI R1,0
.org 0x3146
    PUSH16 RP0 ; blocktris.c:3746      PUSH16 RP0
.org 0x3148
    LDXI R0,[RP3+2] ; blocktris.c:3747      LDXI R0,[RP3+2]
.org 0x314B
    LDI R1,0x00 ; blocktris.c:3748      LDI R1,0
.org 0x314E
    LDI R1,0x00 ; blocktris.c:3749      LDI R1,0
.org 0x3151
    PUSH16 RP0 ; blocktris.c:3750      PUSH16 RP0
.org 0x3153
    LDI16 RP0,0x0009 ; blocktris.c:3751      LDI16 RP0,0x0009
.org 0x3157
    LDI R1,0x00 ; blocktris.c:3752      LDI R1,0
.org 0x315A
    PUSH16 RP0 ; blocktris.c:3753      PUSH16 RP0
.org 0x315C
    CALL 0x1635 ; blocktris.c:3754      CALL c_707574
.org 0x315F
    ADJSP +6 ; blocktris.c:3755      ADJSP +6
.org 0x3161
    LDI16 RP0,0x0014 ; blocktris.c:3756      LDI16 RP0,0x0014
.org 0x3165
    LDI R1,0x00 ; blocktris.c:3757      LDI R1,0
.org 0x3168
    PUSH16 RP0 ; blocktris.c:3758      PUSH16 RP0
.org 0x316A
    LDXI R0,[RP3+2] ; blocktris.c:3759      LDXI R0,[RP3+2]
.org 0x316D
    LDI R1,0x00 ; blocktris.c:3760      LDI R1,0
.org 0x3170
    LDI R1,0x00 ; blocktris.c:3761      LDI R1,0
.org 0x3173
    PUSH16 RP0 ; blocktris.c:3762      PUSH16 RP0
.org 0x3175
    LDI16 RP0,0x0009 ; blocktris.c:3763      LDI16 RP0,0x0009
.org 0x3179
    LDI R1,0x00 ; blocktris.c:3764      LDI R1,0
.org 0x317C
    PUSH16 RP0 ; blocktris.c:3765      PUSH16 RP0
.org 0x317E
    CALL 0x1635 ; blocktris.c:3766      CALL c_707574
.org 0x3181
    ADJSP +6 ; blocktris.c:3767      ADJSP +6
.org 0x3183
    LDXI R0,[RP3+2] ; blocktris.c:3770      LDXI R0,[RP3+2]
.org 0x3186
    LDI R1,0x00 ; blocktris.c:3771      LDI R1,0
.org 0x3189
    INC16 RP0 ; blocktris.c:3772      INC16 RP0
.org 0x318B
    LDI R1,0x00 ; blocktris.c:3773      LDI R1,0
.org 0x318E
    STXI [RP3+2],R0 ; blocktris.c:3774      STXI [RP3+2],R0
.org 0x3191
    LDXI R0,[RP3+2] ; blocktris.c:3776      LDXI R0,[RP3+2]
.org 0x3194
    LDI R1,0x00 ; blocktris.c:3777      LDI R1,0
.org 0x3197
    LDI16 RP1,0x001A ; blocktris.c:3778      LDI16 RP1,0x001A
.org 0x319B
    CMP16 RP0,RP1 ; blocktris.c:3779      CMP16 RP0,RP1
.org 0x319D
    BLT -96 ; blocktris.c:3780      BLT L_438
.org 0x319F
    LDI16 RP0,0x000A ; blocktris.c:3784      LDI16 RP0,0x000A
.org 0x31A3
    LDI R1,0x00 ; blocktris.c:3785      LDI R1,0
.org 0x31A6
    STXI [RP3+2],R0 ; blocktris.c:3786      STXI [RP3+2],R0
.org 0x31A9
    JR +48 ; blocktris.c:3787      JR L_447
.org 0x31AB
    LDXI R0,[RP3+2] ; blocktris.c:3789      LDXI R0,[RP3+2]
.org 0x31AE
    LDI R1,0x00 ; blocktris.c:3790      LDI R1,0
.org 0x31B1
    LDI R1,0x00 ; blocktris.c:3791      LDI R1,0
.org 0x31B4
    PUSH16 RP0 ; blocktris.c:3792      PUSH16 RP0
.org 0x31B6
    LDI16 RP0,0x0019 ; blocktris.c:3793      LDI16 RP0,0x0019
.org 0x31BA
    LDI R1,0x00 ; blocktris.c:3794      LDI R1,0
.org 0x31BD
    PUSH16 RP0 ; blocktris.c:3795      PUSH16 RP0
.org 0x31BF
    LDI16 RP0,0x0009 ; blocktris.c:3796      LDI16 RP0,0x0009
.org 0x31C3
    LDI R1,0x00 ; blocktris.c:3797      LDI R1,0
.org 0x31C6
    PUSH16 RP0 ; blocktris.c:3798      PUSH16 RP0
.org 0x31C8
    CALL 0x1635 ; blocktris.c:3799      CALL c_707574
.org 0x31CB
    ADJSP +6 ; blocktris.c:3800      ADJSP +6
.org 0x31CD
    LDXI R0,[RP3+2] ; blocktris.c:3802      LDXI R0,[RP3+2]
.org 0x31D0
    LDI R1,0x00 ; blocktris.c:3803      LDI R1,0
.org 0x31D3
    INC16 RP0 ; blocktris.c:3804      INC16 RP0
.org 0x31D5
    LDI R1,0x00 ; blocktris.c:3805      LDI R1,0
.org 0x31D8
    STXI [RP3+2],R0 ; blocktris.c:3806      STXI [RP3+2],R0
.org 0x31DB
    LDXI R0,[RP3+2] ; blocktris.c:3808      LDXI R0,[RP3+2]
.org 0x31DE
    LDI R1,0x00 ; blocktris.c:3809      LDI R1,0
.org 0x31E1
    LDI16 RP1,0x0014 ; blocktris.c:3810      LDI16 RP1,0x0014
.org 0x31E5
    CMP16 RP0,RP1 ; blocktris.c:3811      CMP16 RP0,RP1
.org 0x31E7
    BLT -62 ; blocktris.c:3812      BLT L_444
.org 0x31E9
    CALL 0x2204 ; blocktris.c:3816      CALL c_687564
.org 0x31EC
    CALL 0x275F ; blocktris.c:3817      CALL c_737061776E
.org 0x31EF
    CALL 0x2411 ; blocktris.c:3818      CALL c_72656E646572
.org 0x31F2
    LDI16 RP0,0xF100 ; blocktris.c:3819      LDI16 RP0,0xF100
.org 0x31F6
    PUSH16 RP0 ; blocktris.c:3820      PUSH16 RP0
.org 0x31F8
    LDI16 RP0,0x0005 ; blocktris.c:3821      LDI16 RP0,0x0005
.org 0x31FC
    LDI R1,0x00 ; blocktris.c:3822      LDI R1,0
.org 0x31FF
    POP16 RP1 ; blocktris.c:3823      POP16 RP1
.org 0x3201
    STX [RP1],R0 ; blocktris.c:3824      STX [RP1],R0
.org 0x3203
    LDI16 RP0,0x0000 ; blocktris.c:3826      LDI16 RP0,0
.org 0x3207
    LDI16 RP1,0x000C ; blocktris.c:3828      LDI16 RP1,12
.org 0x320B
    ADD16 RP3,RP1 ; blocktris.c:3829      ADD16 RP3,RP1
.org 0x320D
    RET ; blocktris.c:3830      RET
.org 0x320E
    LDI16 RP1,0x000C ; blocktris.c:3834      LDI16 RP1,12
.org 0x3212
    SUB16 RP3,RP1 ; blocktris.c:3835      SUB16 RP3,RP1
.org 0x3214
    LDI16 RP1,0xA000 ; blocktris.c:3836      LDI16 RP1,0xA000
.org 0x3218
    CMP16 RP3,RP1 ; blocktris.c:3837      CMP16 RP3,RP1
.org 0x321A
    BHS +3 ; blocktris.c:3838      BHS +3
.org 0x321C
    JMP 0x3AB2 ; blocktris.c:3839      JMP __frame_fault
.org 0x321F
    CALL 0x16BA ; blocktris.c:3841      CALL c_626C616E6B
.org 0x3222
    LDI16 RP0,0x000E ; blocktris.c:3842      LDI16 RP0,0x000E
.org 0x3226
    LDI R1,0x00 ; blocktris.c:3843      LDI R1,0
.org 0x3229
    PUSH16 RP0 ; blocktris.c:3844      PUSH16 RP0
.org 0x322B
    LDI16 RP0,0x0005 ; blocktris.c:3845      LDI16 RP0,0x0005
.org 0x322F
    LDI R1,0x00 ; blocktris.c:3846      LDI R1,0
.org 0x3232
    PUSH16 RP0 ; blocktris.c:3847      PUSH16 RP0
.org 0x3234
    LDI16 RP0,0x3B9A ; blocktris.c:3848      LDI16 RP0,str_10
.org 0x3238
    PUSH16 RP0 ; blocktris.c:3849      PUSH16 RP0
.org 0x323A
    CALL 0x1308 ; blocktris.c:3850      CALL c_746578745F6174
.org 0x323D
    ADJSP +6 ; blocktris.c:3851      ADJSP +6
.org 0x323F
    LDI16 RP0,0x0009 ; blocktris.c:3852      LDI16 RP0,0x0009
.org 0x3243
    LDI R1,0x00 ; blocktris.c:3853      LDI R1,0
.org 0x3246
    PUSH16 RP0 ; blocktris.c:3854      PUSH16 RP0
.org 0x3248
    LDI16 RP0,0x0009 ; blocktris.c:3855      LDI16 RP0,0x0009
.org 0x324C
    LDI R1,0x00 ; blocktris.c:3856      LDI R1,0
.org 0x324F
    PUSH16 RP0 ; blocktris.c:3857      PUSH16 RP0
.org 0x3251
    LDI16 RP0,0x3BA5 ; blocktris.c:3858      LDI16 RP0,str_11
.org 0x3255
    PUSH16 RP0 ; blocktris.c:3859      PUSH16 RP0
.org 0x3257
    CALL 0x1308 ; blocktris.c:3860      CALL c_746578745F6174
.org 0x325A
    ADJSP +6 ; blocktris.c:3861      ADJSP +6
.org 0x325C
    LDI16 RP0,0x0008 ; blocktris.c:3862      LDI16 RP0,0x0008
.org 0x3260
    LDI R1,0x00 ; blocktris.c:3863      LDI R1,0
.org 0x3263
    PUSH16 RP0 ; blocktris.c:3864      PUSH16 RP0
.org 0x3265
    LDI16 RP0,0x0015 ; blocktris.c:3865      LDI16 RP0,0x0015
.org 0x3269
    LDI R1,0x00 ; blocktris.c:3866      LDI R1,0
.org 0x326C
    PUSH16 RP0 ; blocktris.c:3867      PUSH16 RP0
.org 0x326E
    LDI16 RP0,0x3BBC ; blocktris.c:3868      LDI16 RP0,str_12
.org 0x3272
    PUSH16 RP0 ; blocktris.c:3869      PUSH16 RP0
.org 0x3274
    CALL 0x1308 ; blocktris.c:3870      CALL c_746578745F6174
.org 0x3277
    ADJSP +6 ; blocktris.c:3871      ADJSP +6
.org 0x3279
    LDI16 RP0,0x000A ; blocktris.c:3872      LDI16 RP0,0x000A
.org 0x327D
    LDI R1,0x00 ; blocktris.c:3873      LDI R1,0
.org 0x3280
    PUSH16 RP0 ; blocktris.c:3874      PUSH16 RP0
.org 0x3282
    LDI16 RP0,0x0018 ; blocktris.c:3875      LDI16 RP0,0x0018
.org 0x3286
    LDI R1,0x00 ; blocktris.c:3876      LDI R1,0
.org 0x3289
    PUSH16 RP0 ; blocktris.c:3877      PUSH16 RP0
.org 0x328B
    LDI16 RP0,0x3BD1 ; blocktris.c:3878      LDI16 RP0,str_13
.org 0x328F
    PUSH16 RP0 ; blocktris.c:3879      PUSH16 RP0
.org 0x3291
    CALL 0x1308 ; blocktris.c:3880      CALL c_746578745F6174
.org 0x3294
    ADJSP +6 ; blocktris.c:3881      ADJSP +6
.org 0x3296
    LDI16 RP0,0x0000 ; blocktris.c:3882      LDI16 RP0,0x0000
.org 0x329A
    LDI R1,0x00 ; blocktris.c:3883      LDI R1,0
.org 0x329D
    ST [0x8508],R0 ; blocktris.c:3884      ST [c_7374617465+0],R0
.org 0x32A1
    LDI16 RP0,0xF100 ; blocktris.c:3885      LDI16 RP0,0xF100
.org 0x32A5
    PUSH16 RP0 ; blocktris.c:3886      PUSH16 RP0
.org 0x32A7
    LDI16 RP0,0x0005 ; blocktris.c:3887      LDI16 RP0,0x0005
.org 0x32AB
    LDI R1,0x00 ; blocktris.c:3888      LDI R1,0
.org 0x32AE
    POP16 RP1 ; blocktris.c:3889      POP16 RP1
.org 0x32B0
    STX [RP1],R0 ; blocktris.c:3890      STX [RP1],R0
.org 0x32B2
    LDI16 RP0,0x0000 ; blocktris.c:3892      LDI16 RP0,0
.org 0x32B6
    LDI16 RP1,0x000C ; blocktris.c:3894      LDI16 RP1,12
.org 0x32BA
    ADD16 RP3,RP1 ; blocktris.c:3895      ADD16 RP3,RP1
.org 0x32BC
    RET ; blocktris.c:3896      RET
.org 0x32BD
    LDI16 RP1,0x0008 ; blocktris.c:3900      LDI16 RP1,8
.org 0x32C1
    SUB16 RP3,RP1 ; blocktris.c:3901      SUB16 RP3,RP1
.org 0x32C3
    LDI16 RP1,0xA000 ; blocktris.c:3902      LDI16 RP1,0xA000
.org 0x32C7
    CMP16 RP3,RP1 ; blocktris.c:3903      CMP16 RP3,RP1
.org 0x32C9
    BHS +3 ; blocktris.c:3904      BHS +3
.org 0x32CB
    JMP 0x3AB2 ; blocktris.c:3905      JMP __frame_fault
.org 0x32CE
    LDI16 RP0,0x0000 ; blocktris.c:3910      LDI16 RP0,0x0000
.org 0x32D2
    LDI R1,0x00 ; blocktris.c:3911      LDI R1,0
.org 0x32D5
    STXI [RP3+3],R0 ; blocktris.c:3912      STXI [RP3+3],R0
.org 0x32D8
    LDI16 RP0,0x0000 ; blocktris.c:3913      LDI16 RP0,0x0000
.org 0x32DC
    LDI R1,0x00 ; blocktris.c:3914      LDI R1,0
.org 0x32DF
    STXI [RP3+2],R0 ; blocktris.c:3915      STXI [RP3+2],R0
.org 0x32E2
    JMP 0x33C1 ; blocktris.c:3916      JMP L_461
.org 0x32E5
    CALL 0x0F9A ; blocktris.c:3918      CALL c_61686E385F6B6579
.org 0x32E8
    STXI16 [RP3+0],RP0 ; blocktris.c:3919      STXI16 [RP3+0],RP0
.org 0x32EB
    LDXI16 RP0,[RP3+0] ; blocktris.c:3920      LDXI16 RP0,[RP3+0]
.org 0x32EE
    LDI16 RP1,0xFFFF ; blocktris.c:3921      LDI16 RP1,0xFFFF
.org 0x32F2
    CMP16 RP0,RP1 ; blocktris.c:3922      CMP16 RP0,RP1
.org 0x32F4
    BNE +3 ; blocktris.c:3923      BNE L_463
.org 0x32F6
    JMP 0x33D2 ; blocktris.c:3925      JMP L_460
.org 0x32F9
    LDXI16 RP0,[RP3+0] ; blocktris.c:3927      LDXI16 RP0,[RP3+0]
.org 0x32FC
    LDI16 RP1,0x00F0 ; blocktris.c:3928      LDI16 RP1,0x00F0
.org 0x3300
    CMP16 RP0,RP1 ; blocktris.c:3929      CMP16 RP0,RP1
.org 0x3302
    BNE +14 ; blocktris.c:3930      BNE L_465
.org 0x3304
    LDI16 RP0,0x0001 ; blocktris.c:3932      LDI16 RP0,0x0001
.org 0x3308
    LDI R1,0x00 ; blocktris.c:3933      LDI R1,0
.org 0x330B
    ST [0x8586],R0 ; blocktris.c:3934      ST [c_6272+0],R0
.org 0x330F
    JMP 0x33B3 ; blocktris.c:3935      JMP L_466
.org 0x3312
    LDXI16 RP0,[RP3+0] ; blocktris.c:3937      LDXI16 RP0,[RP3+0]
.org 0x3315
    LDI16 RP1,0x00E0 ; blocktris.c:3938      LDI16 RP1,0x00E0
.org 0x3319
    CMP16 RP0,RP1 ; blocktris.c:3939      CMP16 RP0,RP1
.org 0x331B
    BNE +14 ; blocktris.c:3940      BNE L_467
.org 0x331D
    LDI16 RP0,0x0001 ; blocktris.c:3942      LDI16 RP0,0x0001
.org 0x3321
    LDI R1,0x00 ; blocktris.c:3943      LDI R1,0
.org 0x3324
    ST [0x8587],R0 ; blocktris.c:3944      ST [c_657874+0],R0
.org 0x3328
    JMP 0x33B3 ; blocktris.c:3945      JMP L_468
.org 0x332B
    LDXI16 RP0,[RP3+0] ; blocktris.c:3947      LDXI16 RP0,[RP3+0]
.org 0x332E
    LDI16 RP1,0x0029 ; blocktris.c:3948      LDI16 RP1,0x0029
.org 0x3332
    CMP16 RP0,RP1 ; blocktris.c:3949      CMP16 RP0,RP1
.org 0x3334
    BNE +29 ; blocktris.c:3950      BNE L_472
.org 0x3336
    LD R0,[0x8587] ; blocktris.c:3952      LD R0,[c_657874]
.org 0x333A
    LDI R1,0x00 ; blocktris.c:3953      LDI R1,0
.org 0x333D
    OR R0,R1 ; blocktris.c:3954      OR R0,R1
.org 0x333F
    LDI16 RP0,0x0000 ; blocktris.c:3955      LDI16 RP0,0
.org 0x3343
    BNE +2 ; blocktris.c:3956      BNE +2
.org 0x3345
    INC16 RP0 ; blocktris.c:3957      INC16 RP0
.org 0x3347
    OR R0,R1 ; blocktris.c:3958      OR R0,R1
.org 0x3349
    LDI16 RP0,0x0000 ; blocktris.c:3959      LDI16 RP0,0
.org 0x334D
    BEQ +2 ; blocktris.c:3960      BEQ +2
.org 0x334F
    INC16 RP0 ; blocktris.c:3961      INC16 RP0
.org 0x3351
    JR +4 ; blocktris.c:3962      JR L_473
.org 0x3353
    LDI16 RP0,0x0000 ; blocktris.c:3964      LDI16 RP0,0
.org 0x3357
    OR R0,R1 ; blocktris.c:3966      OR R0,R1
.org 0x3359
    BEQ +66 ; blocktris.c:3967      BEQ L_470
.org 0x335B
    LD R0,[0x8586] ; blocktris.c:3969      LD R0,[c_6272]
.org 0x335F
    LDI R1,0x00 ; blocktris.c:3970      LDI R1,0
.org 0x3362
    OR R0,R1 ; blocktris.c:3971      OR R0,R1
.org 0x3364
    BEQ +13 ; blocktris.c:3972      BEQ L_475
.org 0x3366
    LDI16 RP0,0x0000 ; blocktris.c:3974      LDI16 RP0,0x0000
.org 0x336A
    LDI R1,0x00 ; blocktris.c:3975      LDI R1,0
.org 0x336D
    ST [0x8588],R0 ; blocktris.c:3976      ST [c_68656C64+0],R0
.org 0x3371
    JR +42 ; blocktris.c:3977      JR L_476
.org 0x3373
    LD R0,[0x8588] ; blocktris.c:3979      LD R0,[c_68656C64]
.org 0x3377
    LDI R1,0x00 ; blocktris.c:3980      LDI R1,0
.org 0x337A
    OR R0,R1 ; blocktris.c:3981      OR R0,R1
.org 0x337C
    LDI16 RP0,0x0000 ; blocktris.c:3982      LDI16 RP0,0
.org 0x3380
    BNE +2 ; blocktris.c:3983      BNE +2
.org 0x3382
    INC16 RP0 ; blocktris.c:3984      INC16 RP0
.org 0x3384
    OR R0,R1 ; blocktris.c:3985      OR R0,R1
.org 0x3386
    BEQ +21 ; blocktris.c:3986      BEQ L_477
.org 0x3388
    LDI16 RP0,0x0001 ; blocktris.c:3988      LDI16 RP0,0x0001
.org 0x338C
    LDI R1,0x00 ; blocktris.c:3989      LDI R1,0
.org 0x338F
    ST [0x8588],R0 ; blocktris.c:3990      ST [c_68656C64+0],R0
.org 0x3393
    LDI16 RP0,0x0001 ; blocktris.c:3991      LDI16 RP0,0x0001
.org 0x3397
    LDI R1,0x00 ; blocktris.c:3992      LDI R1,0
.org 0x339A
    STXI [RP3+3],R0 ; blocktris.c:3993      STXI [RP3+3],R0
.org 0x339D
    LDI16 RP0,0x0000 ; blocktris.c:3999      LDI16 RP0,0x0000
.org 0x33A1
    LDI R1,0x00 ; blocktris.c:4000      LDI R1,0
.org 0x33A4
    ST [0x8586],R0 ; blocktris.c:4001      ST [c_6272+0],R0
.org 0x33A8
    LDI16 RP0,0x0000 ; blocktris.c:4002      LDI16 RP0,0x0000
.org 0x33AC
    LDI R1,0x00 ; blocktris.c:4003      LDI R1,0
.org 0x33AF
    ST [0x8587],R0 ; blocktris.c:4004      ST [c_657874+0],R0
.org 0x33B3
    LDXI R0,[RP3+2] ; blocktris.c:4010      LDXI R0,[RP3+2]
.org 0x33B6
    LDI R1,0x00 ; blocktris.c:4011      LDI R1,0
.org 0x33B9
    INC16 RP0 ; blocktris.c:4012      INC16 RP0
.org 0x33BB
    LDI R1,0x00 ; blocktris.c:4013      LDI R1,0
.org 0x33BE
    STXI [RP3+2],R0 ; blocktris.c:4014      STXI [RP3+2],R0
.org 0x33C1
    LDXI R0,[RP3+2] ; blocktris.c:4016      LDXI R0,[RP3+2]
.org 0x33C4
    LDI R1,0x00 ; blocktris.c:4017      LDI R1,0
.org 0x33C7
    LDI16 RP1,0x0008 ; blocktris.c:4018      LDI16 RP1,0x0008
.org 0x33CB
    CMP16 RP0,RP1 ; blocktris.c:4019      CMP16 RP0,RP1
.org 0x33CD
    BGE +3 ; blocktris.c:4020      BGE +3
.org 0x33CF
    JMP 0x32E5 ; blocktris.c:4021      JMP L_458
.org 0x33D2
    LDXI R0,[RP3+3] ; blocktris.c:4024      LDXI R0,[RP3+3]
.org 0x33D5
    LDI R1,0x00 ; blocktris.c:4025      LDI R1,0
.org 0x33D8
    LDI R1,0x00 ; blocktris.c:4026      LDI R1,0
.org 0x33DB
    JR +4 ; blocktris.c:4027      JR L_451
.org 0x33DD
    LDI16 RP0,0x0000 ; blocktris.c:4029      LDI16 RP0,0
.org 0x33E1
    LDI16 RP1,0x0008 ; blocktris.c:4031      LDI16 RP1,8
.org 0x33E5
    ADD16 RP3,RP1 ; blocktris.c:4032      ADD16 RP3,RP1
.org 0x33E7
    RET ; blocktris.c:4033      RET
.org 0x33E8
    LDI16 RP1,0x0010 ; blocktris.c:4037      LDI16 RP1,16
.org 0x33EC
    SUB16 RP3,RP1 ; blocktris.c:4038      SUB16 RP3,RP1
.org 0x33EE
    LDI16 RP1,0xA000 ; blocktris.c:4039      LDI16 RP1,0xA000
.org 0x33F2
    CMP16 RP3,RP1 ; blocktris.c:4040      CMP16 RP3,RP1
.org 0x33F4
    BHS +3 ; blocktris.c:4041      BHS +3
.org 0x33F6
    JMP 0x3AB2 ; blocktris.c:4042      JMP __frame_fault
.org 0x33F9
    LDI16 RP0,0xF100 ; blocktris.c:4050      LDI16 RP0,0xF100
.org 0x33FD
    PUSH16 RP0 ; blocktris.c:4051      PUSH16 RP0
.org 0x33FF
    LDI16 RP0,0x0000 ; blocktris.c:4052      LDI16 RP0,0x0000
.org 0x3403
    LDI R1,0x00 ; blocktris.c:4053      LDI R1,0
.org 0x3406
    POP16 RP1 ; blocktris.c:4054      POP16 RP1
.org 0x3408
    STX [RP1],R0 ; blocktris.c:4055      STX [RP1],R0
.org 0x340A
    LDI16 RP0,0xF107 ; blocktris.c:4056      LDI16 RP0,0xF107
.org 0x340E
    PUSH16 RP0 ; blocktris.c:4057      PUSH16 RP0
.org 0x3410
    LDI16 RP0,0x0001 ; blocktris.c:4058      LDI16 RP0,0x0001
.org 0x3414
    LDI R1,0x00 ; blocktris.c:4059      LDI R1,0
.org 0x3417
    POP16 RP1 ; blocktris.c:4060      POP16 RP1
.org 0x3419
    STX [RP1],R0 ; blocktris.c:4061      STX [RP1],R0
.org 0x341B
    LDI16 RP0,0xF108 ; blocktris.c:4062      LDI16 RP0,0xF108
.org 0x341F
    PUSH16 RP0 ; blocktris.c:4063      PUSH16 RP0
.org 0x3421
    LDI16 RP0,0x0000 ; blocktris.c:4064      LDI16 RP0,0x0000
.org 0x3425
    LDI R1,0x00 ; blocktris.c:4065      LDI R1,0
.org 0x3428
    POP16 RP1 ; blocktris.c:4066      POP16 RP1
.org 0x342A
    STX [RP1],R0 ; blocktris.c:4067      STX [RP1],R0
.org 0x342C
    LDI16 RP0,0xF109 ; blocktris.c:4068      LDI16 RP0,0xF109
.org 0x3430
    PUSH16 RP0 ; blocktris.c:4069      PUSH16 RP0
.org 0x3432
    LDI16 RP0,0x0000 ; blocktris.c:4070      LDI16 RP0,0x0000
.org 0x3436
    LDI R1,0x00 ; blocktris.c:4071      LDI R1,0
.org 0x3439
    POP16 RP1 ; blocktris.c:4072      POP16 RP1
.org 0x343B
    STX [RP1],R0 ; blocktris.c:4073      STX [RP1],R0
.org 0x343D
    LDI16 RP0,0xF600 ; blocktris.c:4074      LDI16 RP0,0xF600
.org 0x3441
    PUSH16 RP0 ; blocktris.c:4075      PUSH16 RP0
.org 0x3443
    CALL 0x11A6 ; blocktris.c:4076      CALL c_61646472657373
.org 0x3446
    ADJSP +2 ; blocktris.c:4077      ADJSP +2
.org 0x3448
    LDI16 RP0,0x0000 ; blocktris.c:4078      LDI16 RP0,0x0000
.org 0x344C
    STXI16 [RP3+0],RP0 ; blocktris.c:4079      STXI16 [RP3+0],RP0
.org 0x344F
    JR +25 ; blocktris.c:4080      JR L_493
.org 0x3451
    LDI16 RP0,0xF106 ; blocktris.c:4082      LDI16 RP0,0xF106
.org 0x3455
    PUSH16 RP0 ; blocktris.c:4083      PUSH16 RP0
.org 0x3457
    LDI16 RP0,0x0000 ; blocktris.c:4084      LDI16 RP0,0x0000
.org 0x345B
    LDI R1,0x00 ; blocktris.c:4085      LDI R1,0
.org 0x345E
    POP16 RP1 ; blocktris.c:4086      POP16 RP1
.org 0x3460
    STX [RP1],R0 ; blocktris.c:4087      STX [RP1],R0
.org 0x3462
    LDXI16 RP0,[RP3+0] ; blocktris.c:4089      LDXI16 RP0,[RP3+0]
.org 0x3465
    INC16 RP0 ; blocktris.c:4090      INC16 RP0
.org 0x3467
    STXI16 [RP3+0],RP0 ; blocktris.c:4091      STXI16 [RP3+0],RP0
.org 0x346A
    LDXI16 RP0,[RP3+0] ; blocktris.c:4093      LDXI16 RP0,[RP3+0]
.org 0x346D
    LDI16 RP1,0x0200 ; blocktris.c:4094      LDI16 RP1,0x0200
.org 0x3471
    CMP16 RP0,RP1 ; blocktris.c:4095      CMP16 RP0,RP1
.org 0x3473
    BLO -36 ; blocktris.c:4096      BLO L_490
.org 0x3475
    CALL 0x171C ; blocktris.c:4100      CALL c_617274
.org 0x3478
    LDI16 RP0,0xF110 ; blocktris.c:4101      LDI16 RP0,0xF110
.org 0x347C
    PUSH16 RP0 ; blocktris.c:4102      PUSH16 RP0
.org 0x347E
    LDI16 RP0,0x0000 ; blocktris.c:4103      LDI16 RP0,0x0000
.org 0x3482
    LDI R1,0x00 ; blocktris.c:4104      LDI R1,0
.org 0x3485
    POP16 RP1 ; blocktris.c:4105      POP16 RP1
.org 0x3487
    STX [RP1],R0 ; blocktris.c:4106      STX [RP1],R0
.org 0x3489
    LDI16 RP0,0xF111 ; blocktris.c:4107      LDI16 RP0,0xF111
.org 0x348D
    PUSH16 RP0 ; blocktris.c:4108      PUSH16 RP0
.org 0x348F
    LDI16 RP0,0x0000 ; blocktris.c:4109      LDI16 RP0,0x0000
.org 0x3493
    LDI R1,0x00 ; blocktris.c:4110      LDI R1,0
.org 0x3496
    POP16 RP1 ; blocktris.c:4111      POP16 RP1
.org 0x3498
    STX [RP1],R0 ; blocktris.c:4112      STX [RP1],R0
.org 0x349A
    LDI16 RP0,0x0000 ; blocktris.c:4113      LDI16 RP0,0x0000
.org 0x349E
    STXI16 [RP3+0],RP0 ; blocktris.c:4114      STXI16 [RP3+0],RP0
.org 0x34A1
    JR +35 ; blocktris.c:4115      JR L_498
.org 0x34A3
    LDI16 RP0,0xF112 ; blocktris.c:4117      LDI16 RP0,0xF112
.org 0x34A7
    PUSH16 RP0 ; blocktris.c:4118      PUSH16 RP0
.org 0x34A9
    LDI16 RP0,0x851C ; blocktris.c:4119      LDI16 RP0,c_636F6C6F7273
.org 0x34AD
    LDXI16 RP1,[RP3+0] ; blocktris.c:4120      LDXI16 RP1,[RP3+0]
.org 0x34B0
    ADD16 RP0,RP1 ; blocktris.c:4121      ADD16 RP0,RP1
.org 0x34B2
    LDX R0,[RP0] ; blocktris.c:4122      LDX R0,[RP0]
.org 0x34B4
    LDI R1,0x00 ; blocktris.c:4123      LDI R1,0
.org 0x34B7
    LDI R1,0x00 ; blocktris.c:4124      LDI R1,0
.org 0x34BA
    POP16 RP1 ; blocktris.c:4125      POP16 RP1
.org 0x34BC
    STX [RP1],R0 ; blocktris.c:4126      STX [RP1],R0
.org 0x34BE
    LDXI16 RP0,[RP3+0] ; blocktris.c:4128      LDXI16 RP0,[RP3+0]
.org 0x34C1
    INC16 RP0 ; blocktris.c:4129      INC16 RP0
.org 0x34C3
    STXI16 [RP3+0],RP0 ; blocktris.c:4130      STXI16 [RP3+0],RP0
.org 0x34C6
    LDXI16 RP0,[RP3+0] ; blocktris.c:4132      LDXI16 RP0,[RP3+0]
.org 0x34C9
    LDI16 RP1,0x0020 ; blocktris.c:4133      LDI16 RP1,0x0020
.org 0x34CD
    CMP16 RP0,RP1 ; blocktris.c:4134      CMP16 RP0,RP1
.org 0x34CF
    BLO -46 ; blocktris.c:4135      BLO L_495
.org 0x34D1
    LDI16 RP0,0xF200 ; blocktris.c:4139      LDI16 RP0,0xF200
.org 0x34D5
    PUSH16 RP0 ; blocktris.c:4140      PUSH16 RP0
.org 0x34D7
    LDI16 RP0,0x0001 ; blocktris.c:4141      LDI16 RP0,0x0001
.org 0x34DB
    LDI R1,0x00 ; blocktris.c:4142      LDI R1,0
.org 0x34DE
    POP16 RP1 ; blocktris.c:4143      POP16 RP1
.org 0x34E0
    STX [RP1],R0 ; blocktris.c:4144      STX [RP1],R0
.org 0x34E2
    LDI16 RP0,0xF201 ; blocktris.c:4145      LDI16 RP0,0xF201
.org 0x34E6
    PUSH16 RP0 ; blocktris.c:4146      PUSH16 RP0
.org 0x34E8
    LDI16 RP0,0x00B4 ; blocktris.c:4147      LDI16 RP0,0x00B4
.org 0x34EC
    LDI R1,0x00 ; blocktris.c:4148      LDI R1,0
.org 0x34EF
    POP16 RP1 ; blocktris.c:4149      POP16 RP1
.org 0x34F1
    STX [RP1],R0 ; blocktris.c:4150      STX [RP1],R0
.org 0x34F3
    LDI16 RP0,0x0000 ; blocktris.c:4151      LDI16 RP0,0x0000
.org 0x34F7
    LDI R1,0x00 ; blocktris.c:4152      LDI R1,0
.org 0x34FA
    PUSH16 RP0 ; blocktris.c:4153      PUSH16 RP0
.org 0x34FC
    LDI16 RP0,0x006E ; blocktris.c:4154      LDI16 RP0,0x006E
.org 0x3500
    LDI R1,0x00 ; blocktris.c:4155      LDI R1,0
.org 0x3503
    PUSH16 RP0 ; blocktris.c:4156      PUSH16 RP0
.org 0x3505
    LDI16 RP0,0x0064 ; blocktris.c:4157      LDI16 RP0,0x0064
.org 0x3509
    LDI R1,0x00 ; blocktris.c:4158      LDI R1,0
.org 0x350C
    PUSH16 RP0 ; blocktris.c:4159      PUSH16 RP0
.org 0x350E
    LDI16 RP0,0x0010 ; blocktris.c:4160      LDI16 RP0,0x0010
.org 0x3512
    LDI R1,0x00 ; blocktris.c:4161      LDI R1,0
.org 0x3515
    PUSH16 RP0 ; blocktris.c:4162      PUSH16 RP0
.org 0x3517
    LDI16 RP0,0x0055 ; blocktris.c:4163      LDI16 RP0,0x0055
.org 0x351B
    LDI R1,0x00 ; blocktris.c:4164      LDI R1,0
.org 0x351E
    PUSH16 RP0 ; blocktris.c:4165      PUSH16 RP0
.org 0x3520
    CALL 0x13B2 ; blocktris.c:4166      CALL c_766F696365
.org 0x3523
    ADJSP +10 ; blocktris.c:4167      ADJSP +10
.org 0x3525
    LDI16 RP0,0x0001 ; blocktris.c:4168      LDI16 RP0,0x0001
.org 0x3529
    LDI R1,0x00 ; blocktris.c:4169      LDI R1,0
.org 0x352C
    PUSH16 RP0 ; blocktris.c:4170      PUSH16 RP0
.org 0x352E
    LDI16 RP0,0x0064 ; blocktris.c:4171      LDI16 RP0,0x0064
.org 0x3532
    LDI R1,0x00 ; blocktris.c:4172      LDI R1,0
.org 0x3535
    PUSH16 RP0 ; blocktris.c:4173      PUSH16 RP0
.org 0x3537
    LDI16 RP0,0x00A0 ; blocktris.c:4174      LDI16 RP0,0x00A0
.org 0x353B
    LDI R1,0x00 ; blocktris.c:4175      LDI R1,0
.org 0x353E
    PUSH16 RP0 ; blocktris.c:4176      PUSH16 RP0
.org 0x3540
    LDI16 RP0,0x0020 ; blocktris.c:4177      LDI16 RP0,0x0020
.org 0x3544
    LDI R1,0x00 ; blocktris.c:4178      LDI R1,0
.org 0x3547
    PUSH16 RP0 ; blocktris.c:4179      PUSH16 RP0
.org 0x3549
    LDI16 RP0,0x0073 ; blocktris.c:4180      LDI16 RP0,0x0073
.org 0x354D
    LDI R1,0x00 ; blocktris.c:4181      LDI R1,0
.org 0x3550
    PUSH16 RP0 ; blocktris.c:4182      PUSH16 RP0
.org 0x3552
    CALL 0x13B2 ; blocktris.c:4183      CALL c_766F696365
.org 0x3555
    ADJSP +10 ; blocktris.c:4184      ADJSP +10
.org 0x3557
    LDI16 RP0,0x0002 ; blocktris.c:4185      LDI16 RP0,0x0002
.org 0x355B
    LDI R1,0x00 ; blocktris.c:4186      LDI R1,0
.org 0x355E
    PUSH16 RP0 ; blocktris.c:4187      PUSH16 RP0
.org 0x3560
    LDI16 RP0,0x003C ; blocktris.c:4188      LDI16 RP0,0x003C
.org 0x3564
    LDI R1,0x00 ; blocktris.c:4189      LDI R1,0
.org 0x3567
    PUSH16 RP0 ; blocktris.c:4190      PUSH16 RP0
.org 0x3569
    LDI16 RP0,0x00CD ; blocktris.c:4191      LDI16 RP0,0x00CD
.org 0x356D
    LDI R1,0x00 ; blocktris.c:4192      LDI R1,0
.org 0x3570
    PUSH16 RP0 ; blocktris.c:4193      PUSH16 RP0
.org 0x3572
    LDI16 RP0,0x0030 ; blocktris.c:4194      LDI16 RP0,0x0030
.org 0x3576
    LDI R1,0x00 ; blocktris.c:4195      LDI R1,0
.org 0x3579
    PUSH16 RP0 ; blocktris.c:4196      PUSH16 RP0
.org 0x357B
    LDI16 RP0,0x0046 ; blocktris.c:4197      LDI16 RP0,0x0046
.org 0x357F
    LDI R1,0x00 ; blocktris.c:4198      LDI R1,0
.org 0x3582
    PUSH16 RP0 ; blocktris.c:4199      PUSH16 RP0
.org 0x3584
    CALL 0x13B2 ; blocktris.c:4200      CALL c_766F696365
.org 0x3587
    ADJSP +10 ; blocktris.c:4201      ADJSP +10
.org 0x3589
    LDI16 RP0,0x0003 ; blocktris.c:4202      LDI16 RP0,0x0003
.org 0x358D
    LDI R1,0x00 ; blocktris.c:4203      LDI R1,0
.org 0x3590
    PUSH16 RP0 ; blocktris.c:4204      PUSH16 RP0
.org 0x3592
    LDI16 RP0,0x0096 ; blocktris.c:4205      LDI16 RP0,0x0096
.org 0x3596
    LDI R1,0x00 ; blocktris.c:4206      LDI R1,0
.org 0x3599
    PUSH16 RP0 ; blocktris.c:4207      PUSH16 RP0
.org 0x359B
    LDI16 RP0,0x0080 ; blocktris.c:4208      LDI16 RP0,0x0080
.org 0x359F
    LDI R1,0x00 ; blocktris.c:4209      LDI R1,0
.org 0x35A2
    PUSH16 RP0 ; blocktris.c:4210      PUSH16 RP0
.org 0x35A4
    LDI16 RP0,0x0040 ; blocktris.c:4211      LDI16 RP0,0x0040
.org 0x35A8
    LDI R1,0x00 ; blocktris.c:4212      LDI R1,0
.org 0x35AB
    PUSH16 RP0 ; blocktris.c:4213      PUSH16 RP0
.org 0x35AD
    LDI16 RP0,0x0091 ; blocktris.c:4214      LDI16 RP0,0x0091
.org 0x35B1
    LDI R1,0x00 ; blocktris.c:4215      LDI R1,0
.org 0x35B4
    PUSH16 RP0 ; blocktris.c:4216      PUSH16 RP0
.org 0x35B6
    CALL 0x13B2 ; blocktris.c:4217      CALL c_766F696365
.org 0x35B9
    ADJSP +10 ; blocktris.c:4218      ADJSP +10
.org 0x35BB
    CALL 0x320E ; blocktris.c:4219      CALL c_7469746C65
.org 0x35BE
    LDI16 RP0,0x0000 ; blocktris.c:4220      LDI16 RP0,0x0000
.org 0x35C2
    LDI R1,0x00 ; blocktris.c:4221      LDI R1,0
.org 0x35C5
    STXI [RP3+6],R0 ; blocktris.c:4222      STXI [RP3+6],R0
.org 0x35C8
    JMP 0x3A96 ; blocktris.c:4223      JMP L_503
.org 0x35CB
    JR +0 ; blocktris.c:4225      JR L_509
.org 0x35CD
    LDI16 RP0,0xF101 ; blocktris.c:4230      LDI16 RP0,0xF101
.org 0x35D1
    LDX R0,[RP0] ; blocktris.c:4231      LDX R0,[RP0]
.org 0x35D3
    LDI R1,0x00 ; blocktris.c:4232      LDI R1,0
.org 0x35D6
    ANDI R0,0x01 ; blocktris.c:4233      ANDI R0,1
.org 0x35D9
    LDI R1,0x00 ; blocktris.c:4234      LDI R1,0
.org 0x35DC
    OR R0,R1 ; blocktris.c:4235      OR R0,R1
.org 0x35DE
    BNE -19 ; blocktris.c:4236      BNE L_506
.org 0x35E0
    JR +0 ; blocktris.c:4240      JR L_515
.org 0x35E2
    LDI16 RP0,0xF101 ; blocktris.c:4245      LDI16 RP0,0xF101
.org 0x35E6
    LDX R0,[RP0] ; blocktris.c:4246      LDX R0,[RP0]
.org 0x35E8
    LDI R1,0x00 ; blocktris.c:4247      LDI R1,0
.org 0x35EB
    ANDI R0,0x01 ; blocktris.c:4248      ANDI R0,1
.org 0x35EE
    LDI R1,0x00 ; blocktris.c:4249      LDI R1,0
.org 0x35F1
    OR R0,R1 ; blocktris.c:4250      OR R0,R1
.org 0x35F3
    LDI16 RP0,0x0000 ; blocktris.c:4251      LDI16 RP0,0
.org 0x35F7
    BNE +2 ; blocktris.c:4252      BNE +2
.org 0x35F9
    INC16 RP0 ; blocktris.c:4253      INC16 RP0
.org 0x35FB
    OR R0,R1 ; blocktris.c:4254      OR R0,R1
.org 0x35FD
    BNE -29 ; blocktris.c:4255      BNE L_512
.org 0x35FF
    CALL 0x1D0B ; blocktris.c:4259      CALL c_6D75736963
.org 0x3602
    CALL 0x32BD ; blocktris.c:4260      CALL c_73706163655F6576656E74
.org 0x3605
    LDI R1,0x00 ; blocktris.c:4261      LDI R1,0
.org 0x3608
    STXI [RP3+4],R0 ; blocktris.c:4262      STXI [RP3+4],R0
.org 0x360B
    LDI16 RP0,0xF410 ; blocktris.c:4263      LDI16 RP0,0xF410
.org 0x360F
    LDX R0,[RP0] ; blocktris.c:4264      LDX R0,[RP0]
.org 0x3611
    LDI R1,0x00 ; blocktris.c:4265      LDI R1,0
.org 0x3614
    LDI R1,0x00 ; blocktris.c:4266      LDI R1,0
.org 0x3617
    STXI [RP3+2],R0 ; blocktris.c:4267      STXI [RP3+2],R0
.org 0x361A
    LDXI R0,[RP3+2] ; blocktris.c:4268      LDXI R0,[RP3+2]
.org 0x361D
    LDI R1,0x00 ; blocktris.c:4269      LDI R1,0
.org 0x3620
    PUSH16 RP0 ; blocktris.c:4270      PUSH16 RP0
.org 0x3622
    LD R0,[0x850C] ; blocktris.c:4271      LD R0,[c_70726576696F7573]
.org 0x3626
    LDI R1,0x00 ; blocktris.c:4272      LDI R1,0
.org 0x3629
    NOT R0 ; blocktris.c:4273      NOT R0
.org 0x362B
    NOT R1 ; blocktris.c:4274      NOT R1
.org 0x362D
    MOV16 RP1,RP0 ; blocktris.c:4275      MOV16 RP1,RP0
.org 0x362F
    POP16 RP0 ; blocktris.c:4276      POP16 RP0
.org 0x3631
    AND R0,R2 ; blocktris.c:4277      AND R0,R2
.org 0x3633
    AND R1,R3 ; blocktris.c:4278      AND R1,R3
.org 0x3635
    LDI R1,0x00 ; blocktris.c:4279      LDI R1,0
.org 0x3638
    LDI R1,0x00 ; blocktris.c:4280      LDI R1,0
.org 0x363B
    STXI [RP3+3],R0 ; blocktris.c:4281      STXI [RP3+3],R0
.org 0x363E
    LDXI R0,[RP3+2] ; blocktris.c:4282      LDXI R0,[RP3+2]
.org 0x3641
    LDI R1,0x00 ; blocktris.c:4283      LDI R1,0
.org 0x3644
    LDI R1,0x00 ; blocktris.c:4284      LDI R1,0
.org 0x3647
    ST [0x850C],R0 ; blocktris.c:4285      ST [c_70726576696F7573+0],R0
.org 0x364B
    LDXI R0,[RP3+2] ; blocktris.c:4286      LDXI R0,[RP3+2]
.org 0x364E
    LDI R1,0x00 ; blocktris.c:4287      LDI R1,0
.org 0x3651
    ANDI R0,0x04 ; blocktris.c:4288      ANDI R0,4
.org 0x3654
    LDI R1,0x00 ; blocktris.c:4289      LDI R1,0
.org 0x3657
    OR R0,R1 ; blocktris.c:4290      OR R0,R1
.org 0x3659
    BEQ +27 ; blocktris.c:4291      BEQ L_517
.org 0x365B
    CALL 0x1AA4 ; blocktris.c:4293      CALL c_73696C656E6365
.org 0x365E
    LDI16 RP0,0xF200 ; blocktris.c:4294      LDI16 RP0,0xF200
.org 0x3662
    PUSH16 RP0 ; blocktris.c:4295      PUSH16 RP0
.org 0x3664
    LDI16 RP0,0x0000 ; blocktris.c:4296      LDI16 RP0,0x0000
.org 0x3668
    LDI R1,0x00 ; blocktris.c:4297      LDI R1,0
.org 0x366B
    POP16 RP1 ; blocktris.c:4298      POP16 RP1
.org 0x366D
    STX [RP1],R0 ; blocktris.c:4299      STX [RP1],R0
.org 0x366F
    LDI16 RP0,0x0000 ; blocktris.c:4300      LDI16 RP0,0x0000
.org 0x3673
    JMP 0x3AAB ; blocktris.c:4301      JMP L_480
.org 0x3676
    LD R0,[0x8508] ; blocktris.c:4304      LD R0,[c_7374617465]
.org 0x367A
    LDI R1,0x00 ; blocktris.c:4305      LDI R1,0
.org 0x367D
    OR R0,R1 ; blocktris.c:4306      OR R0,R1
.org 0x367F
    BEQ +3 ; blocktris.c:4307      BEQ +3
.org 0x3681
    JMP 0x3764 ; blocktris.c:4308      JMP L_520
.org 0x3684
    LDXI R0,[RP3+6] ; blocktris.c:4309      LDXI R0,[RP3+6]
.org 0x3687
    LDI R1,0x00 ; blocktris.c:4310      LDI R1,0
.org 0x368A
    INC16 RP0 ; blocktris.c:4311      INC16 RP0
.org 0x368C
    LDI R1,0x00 ; blocktris.c:4312      LDI R1,0
.org 0x368F
    STXI [RP3+6],R0 ; blocktris.c:4313      STXI [RP3+6],R0
.org 0x3692
    CALL 0x1E7D ; blocktris.c:4314      CALL c_72616E646F6D5F62797465
.org 0x3695
    LDXI R0,[RP3+6] ; blocktris.c:4315      LDXI R0,[RP3+6]
.org 0x3698
    LDI R1,0x00 ; blocktris.c:4316      LDI R1,0
.org 0x369B
    ANDI R0,0x07 ; blocktris.c:4317      ANDI R0,7
.org 0x369E
    LDI R1,0x00 ; blocktris.c:4318      LDI R1,0
.org 0x36A1
    OR R0,R1 ; blocktris.c:4319      OR R0,R1
.org 0x36A3
    LDI16 RP0,0x0000 ; blocktris.c:4320      LDI16 RP0,0
.org 0x36A7
    BNE +2 ; blocktris.c:4321      BNE +2
.org 0x36A9
    INC16 RP0 ; blocktris.c:4322      INC16 RP0
.org 0x36AB
    OR R0,R1 ; blocktris.c:4323      OR R0,R1
.org 0x36AD
    BNE +3 ; blocktris.c:4324      BNE +3
.org 0x36AF
    JMP 0x3764 ; blocktris.c:4325      JMP L_523
.org 0x36B2
    LDI16 RP0,0x000A ; blocktris.c:4326      LDI16 RP0,0x000A
.org 0x36B6
    PUSH16 RP0 ; blocktris.c:4327      PUSH16 RP0
.org 0x36B8
    LDXI R0,[RP3+6] ; blocktris.c:4328      LDXI R0,[RP3+6]
.org 0x36BB
    LDI R1,0x00 ; blocktris.c:4329      LDI R1,0
.org 0x36BE
    SAR R1 ; blocktris.c:4330      SAR R1
.org 0x36C0
    RCR R0 ; blocktris.c:4331      RCR R0
.org 0x36C2
    SAR R1 ; blocktris.c:4332      SAR R1
.org 0x36C4
    RCR R0 ; blocktris.c:4333      RCR R0
.org 0x36C6
    SAR R1 ; blocktris.c:4334      SAR R1
.org 0x36C8
    RCR R0 ; blocktris.c:4335      RCR R0
.org 0x36CA
    ANDI R0,0x0F ; blocktris.c:4336      ANDI R0,15
.org 0x36CD
    LDI R1,0x00 ; blocktris.c:4337      LDI R1,0
.org 0x36D0
    MOV16 RP1,RP0 ; blocktris.c:4338      MOV16 RP1,RP0
.org 0x36D2
    POP16 RP0 ; blocktris.c:4339      POP16 RP0
.org 0x36D4
    ADD16 RP0,RP1 ; blocktris.c:4340      ADD16 RP0,RP1
.org 0x36D6
    LDI R1,0x00 ; blocktris.c:4341      LDI R1,0
.org 0x36D9
    LDI R1,0x00 ; blocktris.c:4342      LDI R1,0
.org 0x36DC
    PUSH16 RP0 ; blocktris.c:4343      PUSH16 RP0
.org 0x36DE
    LDI16 RP0,0x000F ; blocktris.c:4344      LDI16 RP0,0x000F
.org 0x36E2
    LDI R1,0x00 ; blocktris.c:4345      LDI R1,0
.org 0x36E5
    PUSH16 RP0 ; blocktris.c:4346      PUSH16 RP0
.org 0x36E7
    LDI16 RP0,0x0002 ; blocktris.c:4347      LDI16 RP0,0x0002
.org 0x36EB
    PUSH16 RP0 ; blocktris.c:4348      PUSH16 RP0
.org 0x36ED
    LDXI R0,[RP3+6] ; blocktris.c:4349      LDXI R0,[RP3+6]
.org 0x36F0
    LDI R1,0x00 ; blocktris.c:4350      LDI R1,0
.org 0x36F3
    SAR R1 ; blocktris.c:4351      SAR R1
.org 0x36F5
    RCR R0 ; blocktris.c:4352      RCR R0
.org 0x36F7
    SAR R1 ; blocktris.c:4353      SAR R1
.org 0x36F9
    RCR R0 ; blocktris.c:4354      RCR R0
.org 0x36FB
    SAR R1 ; blocktris.c:4355      SAR R1
.org 0x36FD
    RCR R0 ; blocktris.c:4356      RCR R0
.org 0x36FF
    LDI16 RP1,0x0007 ; blocktris.c:4357      LDI16 RP1,0x0007
.org 0x3703
    CALL 0x3ACE ; blocktris.c:4358      CALL __sdiv
.org 0x3706
    MOV16 RP0,RP2 ; blocktris.c:4359      MOV16 RP0,RP2
.org 0x3708
    MOV16 RP1,RP0 ; blocktris.c:4360      MOV16 RP1,RP0
.org 0x370A
    POP16 RP0 ; blocktris.c:4361      POP16 RP0
.org 0x370C
    ADD16 RP0,RP1 ; blocktris.c:4362      ADD16 RP0,RP1
.org 0x370E
    LDI R1,0x00 ; blocktris.c:4363      LDI R1,0
.org 0x3711
    LDI R1,0x00 ; blocktris.c:4364      LDI R1,0
.org 0x3714
    PUSH16 RP0 ; blocktris.c:4365      PUSH16 RP0
.org 0x3716
    CALL 0x1635 ; blocktris.c:4366      CALL c_707574
.org 0x3719
    ADJSP +6 ; blocktris.c:4367      ADJSP +6
.org 0x371B
    LDI16 RP0,0x000A ; blocktris.c:4368      LDI16 RP0,0x000A
.org 0x371F
    PUSH16 RP0 ; blocktris.c:4369      PUSH16 RP0
.org 0x3721
    LDXI R0,[RP3+6] ; blocktris.c:4370      LDXI R0,[RP3+6]
.org 0x3724
    LDI R1,0x00 ; blocktris.c:4371      LDI R1,0
.org 0x3727
    SAR R1 ; blocktris.c:4372      SAR R1
.org 0x3729
    RCR R0 ; blocktris.c:4373      RCR R0
.org 0x372B
    SAR R1 ; blocktris.c:4374      SAR R1
.org 0x372D
    RCR R0 ; blocktris.c:4375      RCR R0
.org 0x372F
    SAR R1 ; blocktris.c:4376      SAR R1
.org 0x3731
    RCR R0 ; blocktris.c:4377      RCR R0
.org 0x3733
    LDI16 RP1,0x000F ; blocktris.c:4378      LDI16 RP1,0x000F
.org 0x3737
    ADD16 RP0,RP1 ; blocktris.c:4379      ADD16 RP0,RP1
.org 0x3739
    ANDI R0,0x0F ; blocktris.c:4380      ANDI R0,15
.org 0x373C
    LDI R1,0x00 ; blocktris.c:4381      LDI R1,0
.org 0x373F
    MOV16 RP1,RP0 ; blocktris.c:4382      MOV16 RP1,RP0
.org 0x3741
    POP16 RP0 ; blocktris.c:4383      POP16 RP0
.org 0x3743
    ADD16 RP0,RP1 ; blocktris.c:4384      ADD16 RP0,RP1
.org 0x3745
    LDI R1,0x00 ; blocktris.c:4385      LDI R1,0
.org 0x3748
    LDI R1,0x00 ; blocktris.c:4386      LDI R1,0
.org 0x374B
    PUSH16 RP0 ; blocktris.c:4387      PUSH16 RP0
.org 0x374D
    LDI16 RP0,0x000F ; blocktris.c:4388      LDI16 RP0,0x000F
.org 0x3751
    LDI R1,0x00 ; blocktris.c:4389      LDI R1,0
.org 0x3754
    PUSH16 RP0 ; blocktris.c:4390      PUSH16 RP0
.org 0x3756
    LDI16 RP0,0x0000 ; blocktris.c:4391      LDI16 RP0,0x0000
.org 0x375A
    LDI R1,0x00 ; blocktris.c:4392      LDI R1,0
.org 0x375D
    PUSH16 RP0 ; blocktris.c:4393      PUSH16 RP0
.org 0x375F
    CALL 0x1635 ; blocktris.c:4394      CALL c_707574
.org 0x3762
    ADJSP +6 ; blocktris.c:4395      ADJSP +6
.org 0x3764
    LDXI R0,[RP3+3] ; blocktris.c:4400      LDXI R0,[RP3+3]
.org 0x3767
    LDI R1,0x00 ; blocktris.c:4401      LDI R1,0
.org 0x376A
    ANDI R0,0x08 ; blocktris.c:4402      ANDI R0,8
.org 0x376D
    LDI R1,0x00 ; blocktris.c:4403      LDI R1,0
.org 0x3770
    OR R0,R1 ; blocktris.c:4404      OR R0,R1
.org 0x3772
    BNE +3 ; blocktris.c:4405      BNE +3
.org 0x3774
    JMP 0x37F2 ; blocktris.c:4406      JMP L_526
.org 0x3777
    LD R0,[0x8508] ; blocktris.c:4407      LD R0,[c_7374617465]
.org 0x377B
    LDI R1,0x00 ; blocktris.c:4408      LDI R1,0
.org 0x377E
    LDI16 RP1,0x0001 ; blocktris.c:4409      LDI16 RP1,0x0001
.org 0x3782
    CMP16 RP0,RP1 ; blocktris.c:4410      CMP16 RP0,RP1
.org 0x3784
    BNE +45 ; blocktris.c:4411      BNE L_529
.org 0x3786
    LDI16 RP0,0x0003 ; blocktris.c:4413      LDI16 RP0,0x0003
.org 0x378A
    LDI R1,0x00 ; blocktris.c:4414      LDI R1,0
.org 0x378D
    ST [0x8508],R0 ; blocktris.c:4415      ST [c_7374617465+0],R0
.org 0x3791
    CALL 0x1AA4 ; blocktris.c:4416      CALL c_73696C656E6365
.org 0x3794
    LDI16 RP0,0x0017 ; blocktris.c:4417      LDI16 RP0,0x0017
.org 0x3798
    LDI R1,0x00 ; blocktris.c:4418      LDI R1,0
.org 0x379B
    PUSH16 RP0 ; blocktris.c:4419      PUSH16 RP0
.org 0x379D
    LDI16 RP0,0x001B ; blocktris.c:4420      LDI16 RP0,0x001B
.org 0x37A1
    LDI R1,0x00 ; blocktris.c:4421      LDI R1,0
.org 0x37A4
    PUSH16 RP0 ; blocktris.c:4422      PUSH16 RP0
.org 0x37A6
    LDI16 RP0,0x3BDD ; blocktris.c:4423      LDI16 RP0,str_14
.org 0x37AA
    PUSH16 RP0 ; blocktris.c:4424      PUSH16 RP0
.org 0x37AC
    CALL 0x1308 ; blocktris.c:4425      CALL c_746578745F6174
.org 0x37AF
    ADJSP +6 ; blocktris.c:4426      ADJSP +6
.org 0x37B1
    JR +60 ; blocktris.c:4428      JR L_530
.org 0x37B3
    LD R0,[0x8508] ; blocktris.c:4430      LD R0,[c_7374617465]
.org 0x37B7
    LDI R1,0x00 ; blocktris.c:4431      LDI R1,0
.org 0x37BA
    LDI16 RP1,0x0003 ; blocktris.c:4432      LDI16 RP1,0x0003
.org 0x37BE
    CMP16 RP0,RP1 ; blocktris.c:4433      CMP16 RP0,RP1
.org 0x37C0
    BNE +42 ; blocktris.c:4434      BNE L_532
.org 0x37C2
    LDI16 RP0,0x0001 ; blocktris.c:4436      LDI16 RP0,0x0001
.org 0x37C6
    LDI R1,0x00 ; blocktris.c:4437      LDI R1,0
.org 0x37C9
    ST [0x8508],R0 ; blocktris.c:4438      ST [c_7374617465+0],R0
.org 0x37CD
    LDI16 RP0,0x0017 ; blocktris.c:4439      LDI16 RP0,0x0017
.org 0x37D1
    LDI R1,0x00 ; blocktris.c:4440      LDI R1,0
.org 0x37D4
    PUSH16 RP0 ; blocktris.c:4441      PUSH16 RP0
.org 0x37D6
    LDI16 RP0,0x001B ; blocktris.c:4442      LDI16 RP0,0x001B
.org 0x37DA
    LDI R1,0x00 ; blocktris.c:4443      LDI R1,0
.org 0x37DD
    PUSH16 RP0 ; blocktris.c:4444      PUSH16 RP0
.org 0x37DF
    LDI16 RP0,0x3BE4 ; blocktris.c:4445      LDI16 RP0,str_15
.org 0x37E3
    PUSH16 RP0 ; blocktris.c:4446      PUSH16 RP0
.org 0x37E5
    CALL 0x1308 ; blocktris.c:4447      CALL c_746578745F6174
.org 0x37E8
    ADJSP +6 ; blocktris.c:4448      ADJSP +6
.org 0x37EA
    JR +3 ; blocktris.c:4450      JR L_533
.org 0x37EC
    CALL 0x2F35 ; blocktris.c:4452      CALL c_73746172745F67616D65
.org 0x37EF
    JMP 0x3A96 ; blocktris.c:4455      JMP L_501
.org 0x37F2
    LD R0,[0x8508] ; blocktris.c:4458      LD R0,[c_7374617465]
.org 0x37F6
    LDI R1,0x00 ; blocktris.c:4459      LDI R1,0
.org 0x37F9
    LDI16 RP1,0x0001 ; blocktris.c:4460      LDI16 RP1,0x0001
.org 0x37FD
    CMP16 RP0,RP1 ; blocktris.c:4461      CMP16 RP0,RP1
.org 0x37FF
    BEQ +3 ; blocktris.c:4462      BEQ L_535
.org 0x3801
    JMP 0x3A96 ; blocktris.c:4464      JMP L_501
.org 0x3804
    LDI16 RP0,0x0000 ; blocktris.c:4466      LDI16 RP0,0x0000
.org 0x3808
    LDI R1,0x00 ; blocktris.c:4467      LDI R1,0
.org 0x380B
    ST [0x8503],R0 ; blocktris.c:4468      ST [c_6368616E676564+0],R0
.org 0x380F
    LDXI R0,[RP3+4] ; blocktris.c:4470      LDXI R0,[RP3+4]
.org 0x3812
    LDI R1,0x00 ; blocktris.c:4471      LDI R1,0
.org 0x3815
    OR R0,R1 ; blocktris.c:4472      OR R0,R1
.org 0x3817
    BNE +24 ; blocktris.c:4473      BNE L_539
.org 0x3819
    LDXI R0,[RP3+3] ; blocktris.c:4475      LDXI R0,[RP3+3]
.org 0x381C
    LDI R1,0x00 ; blocktris.c:4476      LDI R1,0
.org 0x381F
    ANDI R0,0x03 ; blocktris.c:4477      ANDI R0,3
.org 0x3822
    LDI R1,0x00 ; blocktris.c:4478      LDI R1,0
.org 0x3825
    OR R0,R1 ; blocktris.c:4479      OR R0,R1
.org 0x3827
    LDI16 RP0,0x0000 ; blocktris.c:4480      LDI16 RP0,0
.org 0x382B
    BEQ +2 ; blocktris.c:4481      BEQ +2
.org 0x382D
    INC16 RP0 ; blocktris.c:4482      INC16 RP0
.org 0x382F
    JR +4 ; blocktris.c:4483      JR L_540
.org 0x3831
    LDI16 RP0,0x0001 ; blocktris.c:4485      LDI16 RP0,1
.org 0x3835
    OR R0,R1 ; blocktris.c:4487      OR R0,R1
.org 0x3837
    BEQ +109 ; blocktris.c:4488      BEQ L_537
.org 0x3839
    JR +21 ; blocktris.c:4490      JR L_546
.org 0x383B
    LD16 RP0,[0x851A] ; blocktris.c:4492      LD16 RP0,[c_7079]
.org 0x383F
    INC16 RP0 ; blocktris.c:4493      INC16 RP0
.org 0x3841
    ST16 [0x851A],RP0 ; blocktris.c:4494      ST16 [c_7079+0],RP0
.org 0x3845
    LDI16 RP0,0x0002 ; blocktris.c:4495      LDI16 RP0,0x0002
.org 0x3849
    PUSH16 RP0 ; blocktris.c:4496      PUSH16 RP0
.org 0x384B
    CALL 0x27F5 ; blocktris.c:4497      CALL c_6164645F73636F7265
.org 0x384E
    ADJSP +2 ; blocktris.c:4498      ADJSP +2
.org 0x3850
    LD16 RP0,[0x8518] ; blocktris.c:4502      LD16 RP0,[c_7078]
.org 0x3854
    PUSH16 RP0 ; blocktris.c:4503      PUSH16 RP0
.org 0x3856
    LD16 RP0,[0x851A] ; blocktris.c:4504      LD16 RP0,[c_7079]
.org 0x385A
    INC16 RP0 ; blocktris.c:4505      INC16 RP0
.org 0x385C
    PUSH16 RP0 ; blocktris.c:4506      PUSH16 RP0
.org 0x385E
    LD R0,[0x8505] ; blocktris.c:4507      LD R0,[c_726F74]
.org 0x3862
    LDI R1,0x00 ; blocktris.c:4508      LDI R1,0
.org 0x3865
    LDI R1,0x00 ; blocktris.c:4509      LDI R1,0
.org 0x3868
    PUSH16 RP0 ; blocktris.c:4510      PUSH16 RP0
.org 0x386A
    CALL 0x2084 ; blocktris.c:4511      CALL c_66697473
.org 0x386D
    ADJSP +6 ; blocktris.c:4512      ADJSP +6
.org 0x386F
    OR R0,R1 ; blocktris.c:4513      OR R0,R1
.org 0x3871
    BNE -56 ; blocktris.c:4514      BNE L_543
.org 0x3873
    CALL 0x2859 ; blocktris.c:4518      CALL c_6C6F636B
.org 0x3876
    LD R0,[0x8508] ; blocktris.c:4519      LD R0,[c_7374617465]
.org 0x387A
    LDI R1,0x00 ; blocktris.c:4520      LDI R1,0
.org 0x387D
    LDI16 RP1,0x0001 ; blocktris.c:4521      LDI16 RP1,0x0001
.org 0x3881
    CMP16 RP0,RP1 ; blocktris.c:4522      CMP16 RP0,RP1
.org 0x3883
    BNE +19 ; blocktris.c:4523      BNE L_550
.org 0x3885
    LD R0,[0x8503] ; blocktris.c:4525      LD R0,[c_6368616E676564]
.org 0x3889
    LDI R1,0x00 ; blocktris.c:4526      LDI R1,0
.org 0x388C
    OR R0,R1 ; blocktris.c:4527      OR R0,R1
.org 0x388E
    LDI16 RP0,0x0000 ; blocktris.c:4528      LDI16 RP0,0
.org 0x3892
    BEQ +2 ; blocktris.c:4529      BEQ +2
.org 0x3894
    INC16 RP0 ; blocktris.c:4530      INC16 RP0
.org 0x3896
    JR +4 ; blocktris.c:4531      JR L_551
.org 0x3898
    LDI16 RP0,0x0000 ; blocktris.c:4533      LDI16 RP0,0
.org 0x389C
    OR R0,R1 ; blocktris.c:4535      OR R0,R1
.org 0x389E
    BEQ +3 ; blocktris.c:4536      BEQ L_548
.org 0x38A0
    CALL 0x2411 ; blocktris.c:4538      CALL c_72656E646572
.org 0x38A3
    JMP 0x3A96 ; blocktris.c:4540      JMP L_501
.org 0x38A6
    LDXI R0,[RP3+3] ; blocktris.c:4543      LDXI R0,[RP3+3]
.org 0x38A9
    LDI R1,0x00 ; blocktris.c:4544      LDI R1,0
.org 0x38AC
    ANDI R0,0x10 ; blocktris.c:4545      ANDI R0,16
.org 0x38AF
    LDI R1,0x00 ; blocktris.c:4546      LDI R1,0
.org 0x38B2
    OR R0,R1 ; blocktris.c:4547      OR R0,R1
.org 0x38B4
    BEQ +3 ; blocktris.c:4548      BEQ L_552
.org 0x38B6
    CALL 0x2DBC ; blocktris.c:4550      CALL c_726F74617465
.org 0x38B9
    LD R0,[0x850B] ; blocktris.c:4552      LD R0,[c_726570656174]
.org 0x38BD
    LDI R1,0x00 ; blocktris.c:4553      LDI R1,0
.org 0x38C0
    OR R0,R1 ; blocktris.c:4554      OR R0,R1
.org 0x38C2
    BEQ +16 ; blocktris.c:4555      BEQ L_554
.org 0x38C4
    LD R0,[0x850B] ; blocktris.c:4557      LD R0,[c_726570656174]
.org 0x38C8
    LDI R1,0x00 ; blocktris.c:4558      LDI R1,0
.org 0x38CB
    DEC16 RP0 ; blocktris.c:4559      DEC16 RP0
.org 0x38CD
    LDI R1,0x00 ; blocktris.c:4560      LDI R1,0
.org 0x38D0
    ST [0x850B],R0 ; blocktris.c:4561      ST [c_726570656174+0],R0
.org 0x38D4
    LDXI R0,[RP3+2] ; blocktris.c:4563      LDXI R0,[RP3+2]
.org 0x38D7
    LDI R1,0x00 ; blocktris.c:4564      LDI R1,0
.org 0x38DA
    ANDI R0,0xC0 ; blocktris.c:4565      ANDI R0,192
.org 0x38DD
    LDI R1,0x00 ; blocktris.c:4566      LDI R1,0
.org 0x38E0
    OR R0,R1 ; blocktris.c:4567      OR R0,R1
.org 0x38E2
    BEQ +61 ; blocktris.c:4568      BEQ L_558
.org 0x38E4
    LD R0,[0x850B] ; blocktris.c:4570      LD R0,[c_726570656174]
.org 0x38E8
    LDI R1,0x00 ; blocktris.c:4571      LDI R1,0
.org 0x38EB
    OR R0,R1 ; blocktris.c:4572      OR R0,R1
.org 0x38ED
    LDI16 RP0,0x0000 ; blocktris.c:4573      LDI16 RP0,0
.org 0x38F1
    BNE +2 ; blocktris.c:4574      BNE +2
.org 0x38F3
    INC16 RP0 ; blocktris.c:4575      INC16 RP0
.org 0x38F5
    OR R0,R1 ; blocktris.c:4576      OR R0,R1
.org 0x38F7
    BNE +24 ; blocktris.c:4577      BNE L_560
.org 0x38F9
    LDXI R0,[RP3+3] ; blocktris.c:4579      LDXI R0,[RP3+3]
.org 0x38FC
    LDI R1,0x00 ; blocktris.c:4580      LDI R1,0
.org 0x38FF
    ANDI R0,0xC0 ; blocktris.c:4581      ANDI R0,192
.org 0x3902
    LDI R1,0x00 ; blocktris.c:4582      LDI R1,0
.org 0x3905
    OR R0,R1 ; blocktris.c:4583      OR R0,R1
.org 0x3907
    LDI16 RP0,0x0000 ; blocktris.c:4584      LDI16 RP0,0
.org 0x390B
    BEQ +2 ; blocktris.c:4585      BEQ +2
.org 0x390D
    INC16 RP0 ; blocktris.c:4586      INC16 RP0
.org 0x390F
    JR +4 ; blocktris.c:4587      JR L_561
.org 0x3911
    LDI16 RP0,0x0001 ; blocktris.c:4589      LDI16 RP0,1
.org 0x3915
    OR R0,R1 ; blocktris.c:4591      OR R0,R1
.org 0x3917
    LDI16 RP0,0x0000 ; blocktris.c:4592      LDI16 RP0,0
.org 0x391B
    BEQ +2 ; blocktris.c:4593      BEQ +2
.org 0x391D
    INC16 RP0 ; blocktris.c:4594      INC16 RP0
.org 0x391F
    JR +4 ; blocktris.c:4595      JR L_559
.org 0x3921
    LDI16 RP0,0x0000 ; blocktris.c:4597      LDI16 RP0,0
.org 0x3925
    OR R0,R1 ; blocktris.c:4599      OR R0,R1
.org 0x3927
    BNE +3 ; blocktris.c:4600      BNE +3
.org 0x3929
    JMP 0x3A05 ; blocktris.c:4601      JMP L_556
.org 0x392C
    LDI16 RP0,0x0005 ; blocktris.c:4602      LDI16 RP0,0x0005
.org 0x3930
    LDI R1,0x00 ; blocktris.c:4603      LDI R1,0
.org 0x3933
    ST [0x850B],R0 ; blocktris.c:4604      ST [c_726570656174+0],R0
.org 0x3937
    LDXI R0,[RP3+2] ; blocktris.c:4605      LDXI R0,[RP3+2]
.org 0x393A
    LDI R1,0x00 ; blocktris.c:4606      LDI R1,0
.org 0x393D
    ANDI R0,0x40 ; blocktris.c:4607      ANDI R0,64
.org 0x3940
    LDI R1,0x00 ; blocktris.c:4608      LDI R1,0
.org 0x3943
    OR R0,R1 ; blocktris.c:4609      OR R0,R1
.org 0x3945
    BEQ +43 ; blocktris.c:4610      BEQ L_565
.org 0x3947
    LD16 RP0,[0x8518] ; blocktris.c:4612      LD16 RP0,[c_7078]
.org 0x394B
    DEC16 RP0 ; blocktris.c:4613      DEC16 RP0
.org 0x394D
    PUSH16 RP0 ; blocktris.c:4614      PUSH16 RP0
.org 0x394F
    LD16 RP0,[0x851A] ; blocktris.c:4615      LD16 RP0,[c_7079]
.org 0x3953
    PUSH16 RP0 ; blocktris.c:4616      PUSH16 RP0
.org 0x3955
    LD R0,[0x8505] ; blocktris.c:4617      LD R0,[c_726F74]
.org 0x3959
    LDI R1,0x00 ; blocktris.c:4618      LDI R1,0
.org 0x395C
    LDI R1,0x00 ; blocktris.c:4619      LDI R1,0
.org 0x395F
    PUSH16 RP0 ; blocktris.c:4620      PUSH16 RP0
.org 0x3961
    CALL 0x2084 ; blocktris.c:4621      CALL c_66697473
.org 0x3964
    ADJSP +6 ; blocktris.c:4622      ADJSP +6
.org 0x3966
    OR R0,R1 ; blocktris.c:4623      OR R0,R1
.org 0x3968
    LDI16 RP0,0x0000 ; blocktris.c:4624      LDI16 RP0,0
.org 0x396C
    BEQ +2 ; blocktris.c:4625      BEQ +2
.org 0x396E
    INC16 RP0 ; blocktris.c:4626      INC16 RP0
.org 0x3970
    JR +4 ; blocktris.c:4627      JR L_566
.org 0x3972
    LDI16 RP0,0x0000 ; blocktris.c:4629      LDI16 RP0,0
.org 0x3976
    OR R0,R1 ; blocktris.c:4631      OR R0,R1
.org 0x3978
    BEQ +37 ; blocktris.c:4632      BEQ L_563
.org 0x397A
    LD16 RP0,[0x8518] ; blocktris.c:4634      LD16 RP0,[c_7078]
.org 0x397E
    DEC16 RP0 ; blocktris.c:4635      DEC16 RP0
.org 0x3980
    ST16 [0x8518],RP0 ; blocktris.c:4636      ST16 [c_7078+0],RP0
.org 0x3984
    LDI16 RP0,0x0001 ; blocktris.c:4637      LDI16 RP0,0x0001
.org 0x3988
    LDI R1,0x00 ; blocktris.c:4638      LDI R1,0
.org 0x398B
    ST [0x8503],R0 ; blocktris.c:4639      ST [c_6368616E676564+0],R0
.org 0x398F
    LDI16 RP0,0x0000 ; blocktris.c:4640      LDI16 RP0,0x0000
.org 0x3993
    LDI R1,0x00 ; blocktris.c:4641      LDI R1,0
.org 0x3996
    PUSH16 RP0 ; blocktris.c:4642      PUSH16 RP0
.org 0x3998
    CALL 0x1B03 ; blocktris.c:4643      CALL c_656666656374
.org 0x399B
    ADJSP +2 ; blocktris.c:4644      ADJSP +2
.org 0x399D
    JR +102 ; blocktris.c:4646      JR L_564
.org 0x399F
    LDXI R0,[RP3+2] ; blocktris.c:4648      LDXI R0,[RP3+2]
.org 0x39A2
    LDI R1,0x00 ; blocktris.c:4649      LDI R1,0
.org 0x39A5
    ANDI R0,0x80 ; blocktris.c:4650      ANDI R0,128
.org 0x39A8
    LDI R1,0x00 ; blocktris.c:4651      LDI R1,0
.org 0x39AB
    OR R0,R1 ; blocktris.c:4652      OR R0,R1
.org 0x39AD
    BEQ +43 ; blocktris.c:4653      BEQ L_570
.org 0x39AF
    LD16 RP0,[0x8518] ; blocktris.c:4655      LD16 RP0,[c_7078]
.org 0x39B3
    INC16 RP0 ; blocktris.c:4656      INC16 RP0
.org 0x39B5
    PUSH16 RP0 ; blocktris.c:4657      PUSH16 RP0
.org 0x39B7
    LD16 RP0,[0x851A] ; blocktris.c:4658      LD16 RP0,[c_7079]
.org 0x39BB
    PUSH16 RP0 ; blocktris.c:4659      PUSH16 RP0
.org 0x39BD
    LD R0,[0x8505] ; blocktris.c:4660      LD R0,[c_726F74]
.org 0x39C1
    LDI R1,0x00 ; blocktris.c:4661      LDI R1,0
.org 0x39C4
    LDI R1,0x00 ; blocktris.c:4662      LDI R1,0
.org 0x39C7
    PUSH16 RP0 ; blocktris.c:4663      PUSH16 RP0
.org 0x39C9
    CALL 0x2084 ; blocktris.c:4664      CALL c_66697473
.org 0x39CC
    ADJSP +6 ; blocktris.c:4665      ADJSP +6
.org 0x39CE
    OR R0,R1 ; blocktris.c:4666      OR R0,R1
.org 0x39D0
    LDI16 RP0,0x0000 ; blocktris.c:4667      LDI16 RP0,0
.org 0x39D4
    BEQ +2 ; blocktris.c:4668      BEQ +2
.org 0x39D6
    INC16 RP0 ; blocktris.c:4669      INC16 RP0
.org 0x39D8
    JR +4 ; blocktris.c:4670      JR L_571
.org 0x39DA
    LDI16 RP0,0x0000 ; blocktris.c:4672      LDI16 RP0,0
.org 0x39DE
    OR R0,R1 ; blocktris.c:4674      OR R0,R1
.org 0x39E0
    BEQ +35 ; blocktris.c:4675      BEQ L_568
.org 0x39E2
    LD16 RP0,[0x8518] ; blocktris.c:4677      LD16 RP0,[c_7078]
.org 0x39E6
    INC16 RP0 ; blocktris.c:4678      INC16 RP0
.org 0x39E8
    ST16 [0x8518],RP0 ; blocktris.c:4679      ST16 [c_7078+0],RP0
.org 0x39EC
    LDI16 RP0,0x0001 ; blocktris.c:4680      LDI16 RP0,0x0001
.org 0x39F0
    LDI R1,0x00 ; blocktris.c:4681      LDI R1,0
.org 0x39F3
    ST [0x8503],R0 ; blocktris.c:4682      ST [c_6368616E676564+0],R0
.org 0x39F7
    LDI16 RP0,0x0000 ; blocktris.c:4683      LDI16 RP0,0x0000
.org 0x39FB
    LDI R1,0x00 ; blocktris.c:4684      LDI R1,0
.org 0x39FE
    PUSH16 RP0 ; blocktris.c:4685      PUSH16 RP0
.org 0x3A00
    CALL 0x1B03 ; blocktris.c:4686      CALL c_656666656374
.org 0x3A03
    ADJSP +2 ; blocktris.c:4687      ADJSP +2
.org 0x3A05
    LDI16 RP0,0x0030 ; blocktris.c:4693      LDI16 RP0,0x0030
.org 0x3A09
    PUSH16 RP0 ; blocktris.c:4694      PUSH16 RP0
.org 0x3A0B
    LD R0,[0x8509] ; blocktris.c:4695      LD R0,[c_6C6576656C]
.org 0x3A0F
    LDI R1,0x00 ; blocktris.c:4696      LDI R1,0
.org 0x3A12
    DEC16 RP0 ; blocktris.c:4697      DEC16 RP0
.org 0x3A14
    SHL R0 ; blocktris.c:4698      SHL R0
.org 0x3A16
    RCL R1 ; blocktris.c:4699      RCL R1
.org 0x3A18
    MOV16 RP1,RP0 ; blocktris.c:4700      MOV16 RP1,RP0
.org 0x3A1A
    POP16 RP0 ; blocktris.c:4701      POP16 RP0
.org 0x3A1C
    SUB16 RP0,RP1 ; blocktris.c:4702      SUB16 RP0,RP1
.org 0x3A1E
    LDI R1,0x00 ; blocktris.c:4703      LDI R1,0
.org 0x3A21
    LDI R1,0x00 ; blocktris.c:4704      LDI R1,0
.org 0x3A24
    STXI [RP3+5],R0 ; blocktris.c:4705      STXI [RP3+5],R0
.org 0x3A27
    LDXI R0,[RP3+2] ; blocktris.c:4706      LDXI R0,[RP3+2]
.org 0x3A2A
    LDI R1,0x00 ; blocktris.c:4707      LDI R1,0
.org 0x3A2D
    ANDI R0,0x20 ; blocktris.c:4708      ANDI R0,32
.org 0x3A30
    LDI R1,0x00 ; blocktris.c:4709      LDI R1,0
.org 0x3A33
    OR R0,R1 ; blocktris.c:4710      OR R0,R1
.org 0x3A35
    BEQ +10 ; blocktris.c:4711      BEQ L_574
.org 0x3A37
    LDI16 RP0,0x0003 ; blocktris.c:4713      LDI16 RP0,0x0003
.org 0x3A3B
    LDI R1,0x00 ; blocktris.c:4714      LDI R1,0
.org 0x3A3E
    STXI [RP3+5],R0 ; blocktris.c:4715      STXI [RP3+5],R0
.org 0x3A41
    LD R0,[0x850A] ; blocktris.c:4717      LD R0,[c_636C6F636B]
.org 0x3A45
    LDI R1,0x00 ; blocktris.c:4718      LDI R1,0
.org 0x3A48
    INC16 RP0 ; blocktris.c:4719      INC16 RP0
.org 0x3A4A
    LDI R1,0x00 ; blocktris.c:4720      LDI R1,0
.org 0x3A4D
    ST [0x850A],R0 ; blocktris.c:4721      ST [c_636C6F636B+0],R0
.org 0x3A51
    LDXI R2,[RP3+5] ; blocktris.c:4722      LDXI R2,[RP3+5]
.org 0x3A54
    LDI R3,0x00 ; blocktris.c:4723      LDI R3,0
.org 0x3A57
    CMP16 RP0,RP1 ; blocktris.c:4724      CMP16 RP0,RP1
.org 0x3A59
    BLT +14 ; blocktris.c:4725      BLT L_576
.org 0x3A5B
    LDI16 RP0,0x0000 ; blocktris.c:4727      LDI16 RP0,0x0000
.org 0x3A5F
    LDI R1,0x00 ; blocktris.c:4728      LDI R1,0
.org 0x3A62
    ST [0x850A],R0 ; blocktris.c:4729      ST [c_636C6F636B+0],R0
.org 0x3A66
    CALL 0x2D63 ; blocktris.c:4730      CALL c_646F776E
.org 0x3A69
    LD R0,[0x8508] ; blocktris.c:4734      LD R0,[c_7374617465]
.org 0x3A6D
    LDI R1,0x00 ; blocktris.c:4735      LDI R1,0
.org 0x3A70
    LDI16 RP1,0x0001 ; blocktris.c:4736      LDI16 RP1,0x0001
.org 0x3A74
    CMP16 RP0,RP1 ; blocktris.c:4737      CMP16 RP0,RP1
.org 0x3A76
    BNE +19 ; blocktris.c:4738      BNE L_581
.org 0x3A78
    LD R0,[0x8503] ; blocktris.c:4740      LD R0,[c_6368616E676564]
.org 0x3A7C
    LDI R1,0x00 ; blocktris.c:4741      LDI R1,0
.org 0x3A7F
    OR R0,R1 ; blocktris.c:4742      OR R0,R1
.org 0x3A81
    LDI16 RP0,0x0000 ; blocktris.c:4743      LDI16 RP0,0
.org 0x3A85
    BEQ +2 ; blocktris.c:4744      BEQ +2
.org 0x3A87
    INC16 RP0 ; blocktris.c:4745      INC16 RP0
.org 0x3A89
    JR +4 ; blocktris.c:4746      JR L_582
.org 0x3A8B
    LDI16 RP0,0x0000 ; blocktris.c:4748      LDI16 RP0,0
.org 0x3A8F
    OR R0,R1 ; blocktris.c:4750      OR R0,R1
.org 0x3A91
    BEQ +3 ; blocktris.c:4751      BEQ L_579
.org 0x3A93
    CALL 0x2411 ; blocktris.c:4753      CALL c_72656E646572
.org 0x3A96
    LDI16 RP0,0x0001 ; blocktris.c:4759      LDI16 RP0,0x0001
.org 0x3A9A
    OR R0,R1 ; blocktris.c:4760      OR R0,R1
.org 0x3A9C
    BEQ +3 ; blocktris.c:4761      BEQ +3
.org 0x3A9E
    JMP 0x35CB ; blocktris.c:4762      JMP L_500
.org 0x3AA1
    LDI16 RP0,0x0000 ; blocktris.c:4766      LDI16 RP0,0x0000
.org 0x3AA5
    JR +4 ; blocktris.c:4767      JR L_480
.org 0x3AA7
    LDI16 RP0,0x0000 ; blocktris.c:4769      LDI16 RP0,0
.org 0x3AAB
    LDI16 RP1,0x0010 ; blocktris.c:4771      LDI16 RP1,16
.org 0x3AAF
    ADD16 RP3,RP1 ; blocktris.c:4772      ADD16 RP3,RP1
.org 0x3AB1
    RET ; blocktris.c:4773      RET
.org 0x3AB2
    HALT ; blocktris.c:4775      HALT
.org 0x3AB3
    JR -3 ; blocktris.c:4776      JR __frame_fault
.org 0x3AB5
    LDI16 RP2,0x0000 ; blocktris.c:4779      LDI16 RP2,0
.org 0x3AB9
    SHR R3 ; blocktris.c:4781      SHR R3
.org 0x3ABB
    RCR R2 ; blocktris.c:4782      RCR R2
.org 0x3ABD
    BCC +2 ; blocktris.c:4783      BCC __mul_next
.org 0x3ABF
    ADD16 RP2,RP0 ; blocktris.c:4784      ADD16 RP2,RP0
.org 0x3AC1
    ADD16 RP0,RP0 ; blocktris.c:4786      ADD16 RP0,RP0
.org 0x3AC3
    TEST R3,R3 ; blocktris.c:4787      TEST R3,R3
.org 0x3AC5
    BNE -14 ; blocktris.c:4788      BNE __mul_loop
.org 0x3AC7
    TEST R2,R2 ; blocktris.c:4789      TEST R2,R2
.org 0x3AC9
    BNE -18 ; blocktris.c:4790      BNE __mul_loop
.org 0x3ACB
    MOV16 RP0,RP2 ; blocktris.c:4791      MOV16 RP0,RP2
.org 0x3ACD
    RET ; blocktris.c:4792      RET
.org 0x3ACE
    PUSH16 RP3 ; blocktris.c:4797      PUSH16 RP3
.org 0x3AD0
    LDI R7,0x00 ; blocktris.c:4798      LDI R7,0
.org 0x3AD3
    TEST R1,R1 ; blocktris.c:4799      TEST R1,R1
.org 0x3AD5
    BPL +9 ; blocktris.c:4800      BPL __div_rhs
.org 0x3AD7
    NOT R0 ; blocktris.c:4801      NOT R0
.org 0x3AD9
    NOT R1 ; blocktris.c:4802      NOT R1
.org 0x3ADB
    INC16 RP0 ; blocktris.c:4803      INC16 RP0
.org 0x3ADD
    LDI R7,0x03 ; blocktris.c:4804      LDI R7,3
.org 0x3AE0
    TEST R3,R3 ; blocktris.c:4806      TEST R3,R3
.org 0x3AE2
    BPL +16 ; blocktris.c:4807      BPL __div_run
.org 0x3AE4
    NOT R2 ; blocktris.c:4808      NOT R2
.org 0x3AE6
    NOT R3 ; blocktris.c:4809      NOT R3
.org 0x3AE8
    INC16 RP1 ; blocktris.c:4810      INC16 RP1
.org 0x3AEA
    XORI R7,0x01 ; blocktris.c:4811      XORI R7,1
.org 0x3AED
    JR +5 ; blocktris.c:4812      JR __div_run
.org 0x3AEF
    PUSH16 RP3 ; blocktris.c:4814      PUSH16 RP3
.org 0x3AF1
    LDI R7,0x00 ; blocktris.c:4815      LDI R7,0
.org 0x3AF4
    MOV R6,R2 ; blocktris.c:4817      MOV R6,R2
.org 0x3AF6
    OR R6,R3 ; blocktris.c:4818      OR R6,R3
.org 0x3AF8
    BEQ +46 ; blocktris.c:4819      BEQ __div_zero
.org 0x3AFA
    LDI R6,0x10 ; blocktris.c:4820      LDI R6,16
.org 0x3AFD
    LDI16 RP2,0x0000 ; blocktris.c:4821      LDI16 RP2,0
.org 0x3B01
    ADD16 RP0,RP0 ; blocktris.c:4823      ADD16 RP0,RP0
.org 0x3B03
    ADC16 RP2,RP2 ; blocktris.c:4824      ADC16 RP2,RP2
.org 0x3B05
    CMP16 RP2,RP1 ; blocktris.c:4825      CMP16 RP2,RP1
.org 0x3B07
    BLO +4 ; blocktris.c:4826      BLO __div_next
.org 0x3B09
    SUB16 RP2,RP1 ; blocktris.c:4827      SUB16 RP2,RP1
.org 0x3B0B
    INC16 RP0 ; blocktris.c:4828      INC16 RP0
.org 0x3B0D
    DEC R6 ; blocktris.c:4830      DEC R6
.org 0x3B0F
    BNE -16 ; blocktris.c:4831      BNE __div_loop
.org 0x3B11
    SHR R7 ; blocktris.c:4832      SHR R7
.org 0x3B13
    BCC +6 ; blocktris.c:4833      BCC __div_sign_r
.org 0x3B15
    NOT R0 ; blocktris.c:4834      NOT R0
.org 0x3B17
    NOT R1 ; blocktris.c:4835      NOT R1
.org 0x3B19
    INC16 RP0 ; blocktris.c:4836      INC16 RP0
.org 0x3B1B
    SHR R7 ; blocktris.c:4838      SHR R7
.org 0x3B1D
    BCC +6 ; blocktris.c:4839      BCC __div_done
.org 0x3B1F
    NOT R4 ; blocktris.c:4840      NOT R4
.org 0x3B21
    NOT R5 ; blocktris.c:4841      NOT R5
.org 0x3B23
    INC16 RP2 ; blocktris.c:4842      INC16 RP2
.org 0x3B25
    POP16 RP3 ; blocktris.c:4844      POP16 RP3
.org 0x3B27
    RET ; blocktris.c:4845      RET
.org 0x3B28
    HALT ; blocktris.c:4847      HALT
.org 0x3B29
    JR -3 ; blocktris.c:4848      JR __div_zero
.org 0x3B2B
    .byte 0x47,0x41,0x4D,0x45,0x20,0x4F,0x56,0x45,0x52,0x00
.org 0x3B35
    .byte 0x45,0x4E,0x54,0x45,0x52,0x20,0x54,0x4F,0x20,0x52,0x45,0x54,0x52,0x59,0x00
.org 0x3B44
    .byte 0x42,0x4C,0x4F,0x43,0x4B,0x20,0x54,0x52,0x49,0x53,0x00
.org 0x3B4F
    .byte 0x53,0x43,0x4F,0x52,0x45,0x00
.org 0x3B55
    .byte 0x4C,0x49,0x4E,0x45,0x53,0x00
.org 0x3B5B
    .byte 0x4C,0x45,0x56,0x45,0x4C,0x00
.org 0x3B61
    .byte 0x42,0x45,0x53,0x54,0x00
.org 0x3B66
    .byte 0x4E,0x45,0x58,0x54,0x00
.org 0x3B6B
    .byte 0x41,0x52,0x52,0x4F,0x57,0x53,0x20,0x4D,0x4F,0x56,0x45,0x20,0x20,0x55,0x50,0x20
.org 0x3B7B
    .byte 0x52,0x4F,0x54,0x41,0x54,0x45,0x00
.org 0x3B82
    .byte 0x53,0x50,0x41,0x43,0x45,0x20,0x44,0x52,0x4F,0x50,0x20,0x20,0x53,0x54,0x41,0x52
.org 0x3B92
    .byte 0x54,0x20,0x50,0x41,0x55,0x53,0x45,0x00
.org 0x3B9A
    .byte 0x42,0x4C,0x4F,0x43,0x4B,0x20,0x54,0x52,0x49,0x53,0x00
.org 0x3BA5
    .byte 0x41,0x48,0x4E,0x20,0x38,0x20,0x43,0x48,0x49,0x50,0x54,0x55,0x4E,0x45,0x20,0x45
.org 0x3BB5
    .byte 0x44,0x49,0x54,0x49,0x4F,0x4E,0x00
.org 0x3BBC
    .byte 0x50,0x52,0x45,0x53,0x53,0x20,0x45,0x4E,0x54,0x45,0x52,0x20,0x54,0x4F,0x20,0x53
.org 0x3BCC
    .byte 0x54,0x41,0x52,0x54,0x00
.org 0x3BD1
    .byte 0x54,0x41,0x42,0x20,0x54,0x4F,0x20,0x45,0x58,0x49,0x54,0x00
.org 0x3BDD
    .byte 0x50,0x41,0x55,0x53,0x45,0x44,0x00
.org 0x3BE4
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x3BEB
    .byte 0x00,0x01,0x02,0x03,0x02,0x02,0x02,0x02,0x00,0x01,0x02,0x03,0x01,0x01,0x01,0x01
.org 0x3BFB
    .byte 0x01,0x02,0x01,0x02,0x01,0x02,0x01,0x02,0x01,0x02,0x01,0x02,0x01,0x02,0x01,0x02
.org 0x3C0B
    .byte 0x01,0x00,0x01,0x02,0x01,0x01,0x02,0x01,0x00,0x01,0x02,0x01,0x01,0x00,0x01,0x01
.org 0x3C1B
    .byte 0x01,0x02,0x00,0x01,0x01,0x01,0x02,0x02,0x01,0x02,0x00,0x01,0x00,0x00,0x01,0x01
.org 0x3C2B
    .byte 0x00,0x01,0x01,0x02,0x02,0x01,0x02,0x01,0x00,0x01,0x01,0x02,0x01,0x00,0x01,0x00
.org 0x3C3B
    .byte 0x00,0x00,0x01,0x02,0x01,0x02,0x01,0x01,0x00,0x01,0x02,0x02,0x01,0x01,0x00,0x01
.org 0x3C4B
    .byte 0x02,0x00,0x01,0x02,0x01,0x01,0x01,0x02,0x00,0x01,0x02,0x00,0x00,0x01,0x01,0x01
.org 0x3C5B
    .byte 0x01,0x01,0x01,0x01,0x00,0x01,0x02,0x03,0x02,0x02,0x02,0x02,0x00,0x01,0x02,0x03
.org 0x3C6B
    .byte 0x00,0x00,0x01,0x01,0x00,0x00,0x01,0x01,0x00,0x00,0x01,0x01,0x00,0x00,0x01,0x01
.org 0x3C7B
    .byte 0x00,0x01,0x01,0x01,0x00,0x01,0x01,0x02,0x01,0x01,0x01,0x02,0x00,0x01,0x01,0x02
.org 0x3C8B
    .byte 0x00,0x00,0x01,0x01,0x00,0x01,0x01,0x02,0x01,0x01,0x02,0x02,0x00,0x01,0x01,0x02
.org 0x3C9B
    .byte 0x00,0x00,0x01,0x01,0x00,0x01,0x01,0x02,0x01,0x01,0x02,0x02,0x00,0x01,0x01,0x02
.org 0x3CAB
    .byte 0x00,0x01,0x01,0x01,0x00,0x00,0x01,0x02,0x01,0x01,0x01,0x02,0x00,0x01,0x02,0x02
.org 0x3CBB
    .byte 0x00,0x01,0x01,0x01,0x00,0x01,0x02,0x02,0x01,0x01,0x01,0x02,0x00,0x00,0x01,0x02
.org 0x3CCB
    .byte 0x0E,0x11,0x11,0x1F,0x11,0x11,0x11,0x1E,0x11,0x11,0x1E,0x11,0x11,0x1E,0x0E,0x11
.org 0x3CDB
    .byte 0x10,0x10,0x10,0x11,0x0E,0x1E,0x11,0x11,0x11,0x11,0x11,0x1E,0x1F,0x10,0x10,0x1E
.org 0x3CEB
    .byte 0x10,0x10,0x1F,0x1F,0x10,0x10,0x1E,0x10,0x10,0x10,0x0E,0x11,0x10,0x17,0x11,0x11
.org 0x3CFB
    .byte 0x0F,0x11,0x11,0x11,0x1F,0x11,0x11,0x11,0x0E,0x04,0x04,0x04,0x04,0x04,0x0E,0x07
.org 0x3D0B
    .byte 0x02,0x02,0x02,0x12,0x12,0x0C,0x11,0x12,0x14,0x18,0x14,0x12,0x11,0x10,0x10,0x10
.org 0x3D1B
    .byte 0x10,0x10,0x10,0x1F,0x11,0x1B,0x15,0x15,0x11,0x11,0x11,0x11,0x19,0x15,0x13,0x11
.org 0x3D2B
    .byte 0x11,0x11,0x0E,0x11,0x11,0x11,0x11,0x11,0x0E,0x1E,0x11,0x11,0x1E,0x10,0x10,0x10
.org 0x3D3B
    .byte 0x0E,0x11,0x11,0x11,0x15,0x12,0x0D,0x1E,0x11,0x11,0x1E,0x14,0x12,0x11,0x0F,0x10
.org 0x3D4B
    .byte 0x10,0x0E,0x01,0x01,0x1E,0x1F,0x04,0x04,0x04,0x04,0x04,0x04,0x11,0x11,0x11,0x11
.org 0x3D5B
    .byte 0x11,0x11,0x0E,0x11,0x11,0x11,0x11,0x11,0x0A,0x04,0x11,0x11,0x11,0x15,0x15,0x1B
.org 0x3D6B
    .byte 0x11,0x11,0x11,0x0A,0x04,0x0A,0x11,0x11,0x11,0x11,0x0A,0x04,0x04,0x04,0x04,0x1F
.org 0x3D7B
    .byte 0x01,0x02,0x04,0x08,0x10,0x1F,0x0E,0x11,0x13,0x15,0x19,0x11,0x0E,0x04,0x0C,0x04
.org 0x3D8B
    .byte 0x04,0x04,0x04,0x0E,0x0E,0x11,0x01,0x02,0x04,0x08,0x1F,0x1E,0x01,0x01,0x0E,0x01
.org 0x3D9B
    .byte 0x01,0x1E,0x02,0x06,0x0A,0x12,0x1F,0x02,0x02,0x1F,0x10,0x10,0x1E,0x01,0x01,0x1E
.org 0x3DAB
    .byte 0x0E,0x10,0x10,0x1E,0x11,0x11,0x0E,0x1F,0x01,0x02,0x04,0x08,0x08,0x08,0x0E,0x11
.org 0x3DBB
    .byte 0x11,0x0E,0x11,0x11,0x0E,0x0E,0x11,0x11,0x0F,0x01,0x01,0x0E
.org 0x3DC7
    .byte 0x00,0x00,0x00,0x4D,0x59,0x00,0x9D,0x5E,0x00,0x3D,0x64,0x00,0x33,0x6A,0x00,0x83
.org 0x3DD7
    .byte 0x70,0x00,0x34,0x77,0x00,0x4B,0x7E,0x00,0xCD,0x85,0x00,0xC2,0x8D,0x00,0x30,0x96
.org 0x3DE7
    .byte 0x00,0x1E,0x9F,0x00,0x94,0xA8,0x00,0x9A,0xB2,0x00,0x39,0xBD,0x00,0x7A,0xC8,0x00
.org 0x3DF7
    .byte 0x65,0xD4,0x00,0x07,0xE1,0x00,0x68,0xEE,0x00,0x95,0xFC,0x00,0x9A,0x0B,0x01,0x84
.org 0x3E07
    .byte 0x1B,0x01,0x60,0x2C,0x01,0x3C,0x3E,0x01,0x28,0x51,0x01,0x35,0x65,0x01,0x72,0x7A
.org 0x3E17
    .byte 0x01,0xF3,0x90,0x01,0xCB,0xA8,0x01,0x0D,0xC2,0x01,0xD0,0xDC,0x01,0x2A,0xF9,0x01
.org 0x3E27
    .byte 0x34,0x17,0x02,0x08,0x37,0x02,0xBF,0x58,0x02,0x78,0x7C,0x02,0x51,0xA2,0x02,0x6A
.org 0x3E37
    .byte 0xCA,0x02,0xE5,0xF4,0x02,0xE7,0x21,0x03,0x96,0x51,0x03,0x1A,0x84,0x03,0xA0,0xB9
.org 0x3E47
    .byte 0x03,0x55,0xF2,0x03,0x69,0x2E,0x04,0x0F,0x6E,0x04,0x7E,0xB1,0x04,0xF0,0xF8,0x04
.org 0x3E57
    .byte 0xA1,0x44,0x05,0xD3,0x94,0x05
.org 0x3E5D
    .byte 0x1B,0x00,0x22,0x1E,0x22,0x00,0x27,0x22,0x1E,0x22,0x1B,0x00,0x16,0x1B,0x22,0x00
.org 0x3E6D
    .byte 0x1E,0x1C,0x1B,0x00,0x17,0x1B,0x1E,0x00,0x23,0x1E,0x1C,0x1B,0x17,0x00,0x12,0x00
.org 0x3E7D
    .byte 0x1E,0x00,0x25,0x22,0x25,0x00,0x2A,0x25,0x22,0x25,0x1E,0x00,0x19,0x1E,0x25,0x00
.org 0x3E8D
    .byte 0x20,0x1E,0x1D,0x00,0x19,0x1D,0x20,0x00,0x25,0x20,0x1E,0x1D,0x19,0x00,0x14,0x00
.org 0x3E9D
    .byte 0x1B,0x00,0x22,0x1E,0x22,0x00,0x27,0x22,0x1E,0x22,0x1B,0x00,0x16,0x1B,0x22,0x00
.org 0x3EAD
    .byte 0x27,0x25,0x23,0x00,0x20,0x23,0x27,0x00,0x2C,0x27,0x25,0x23,0x20,0x00,0x1B,0x00
.org 0x3EBD
    .byte 0x16,0x00,0x1D,0x1A,0x1D,0x00,0x22,0x1D,0x1A,0x1D,0x16,0x00,0x11,0x16,0x1D,0x00
.org 0x3ECD
    .byte 0x22,0x20,0x1E,0x00,0x1B,0x1E,0x22,0x00,0x27,0x22,0x20,0x1E,0x1B,0x00,0x16,0x00
.org 0x3EDD
    .byte 0x0F,0x00,0x0F,0x00,0x1B,0x00,0x0F,0x00,0x16,0x00,0x0F,0x00,0x1B,0x00,0x16,0x00
.org 0x3EED
    .byte 0x0B,0x00,0x0B,0x00,0x17,0x00,0x0B,0x00,0x12,0x00,0x0B,0x00,0x17,0x00,0x12,0x00
.org 0x3EFD
    .byte 0x12,0x00,0x12,0x00,0x1E,0x00,0x12,0x00,0x19,0x00,0x12,0x00,0x1E,0x00,0x19,0x00
.org 0x3F0D
    .byte 0x0D,0x00,0x0D,0x00,0x19,0x00,0x0D,0x00,0x14,0x00,0x0D,0x00,0x19,0x00,0x14,0x00
.org 0x3F1D
    .byte 0x0F,0x00,0x0F,0x00,0x1B,0x00,0x0F,0x00,0x16,0x00,0x0F,0x00,0x1B,0x00,0x16,0x00
.org 0x3F2D
    .byte 0x14,0x00,0x14,0x00,0x20,0x00,0x14,0x00,0x1B,0x00,0x14,0x00,0x20,0x00,0x1B,0x00
.org 0x3F3D
    .byte 0x0A,0x00,0x0A,0x00,0x16,0x00,0x0A,0x00,0x11,0x00,0x0A,0x00,0x16,0x00,0x11,0x00
.org 0x3F4D
    .byte 0x0F,0x00,0x0F,0x00,0x1B,0x00,0x0F,0x00,0x16,0x00,0x0F,0x00,0x1B,0x00,0x16,0x00
.org 0x3F5D
    .byte 0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27
.org 0x3F6D
    .byte 0x17,0x1B,0x1E,0x23,0x17,0x1B,0x1E,0x23,0x17,0x1B,0x1E,0x23,0x17,0x1B,0x1E,0x23
.org 0x3F7D
    .byte 0x1E,0x22,0x25,0x2A,0x1E,0x22,0x25,0x2A,0x1E,0x22,0x25,0x2A,0x1E,0x22,0x25,0x2A
.org 0x3F8D
    .byte 0x19,0x1D,0x20,0x25,0x19,0x1D,0x20,0x25,0x19,0x1D,0x20,0x25,0x19,0x1D,0x20,0x25
.org 0x3F9D
    .byte 0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27
.org 0x3FAD
    .byte 0x20,0x23,0x27,0x2C,0x20,0x23,0x27,0x2C,0x20,0x23,0x27,0x2C,0x20,0x23,0x27,0x2C
.org 0x3FBD
    .byte 0x16,0x1A,0x1D,0x22,0x16,0x1A,0x1D,0x22,0x16,0x1A,0x1D,0x22,0x16,0x1A,0x1D,0x22
.org 0x3FCD
    .byte 0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27
.org 0x3FDD
    .byte 0x00,0x00,0x12,0x01,0xFF,0x05,0xFF,0x0E,0xCF,0x08,0x5F,0x02,0x3F,0x0F,0x9F,0x04
.org 0x3FED
    .byte 0xF0,0x0F,0xFF,0x0F,0x44,0x04,0x77,0x07,0xAA,0x0A,0xCC,0x0C,0xEE,0x0E,0xFF,0x0F
.org 0x3FFD
    .byte 0x27,0x00,0x25,0x00,0x23,0x00,0x22,0x00,0x1E,0x00,0x1B,0x00,0x1D,0x1E,0x1D,0x1A
.org 0x400D
    .byte 0x16,0x00,0x1B,0x1B,0x1B,0x00,0x00,0x00
.org 0x4015
    .byte 0x0F,0x00,0x0F,0x00,0x0B,0x00,0x0B,0x00,0x0D,0x00,0x0D,0x00,0x0A,0x00,0x0A,0x00
.org 0x4025
    .byte 0x0A,0x00,0x0F,0x0F,0x0F,0x00,0x00,0x00
.org 0x402D
    .byte 0x1B,0x1E,0x22,0x27,0x17,0x1B,0x1E,0x23,0x19,0x1D,0x20,0x25,0x16,0x1A,0x1D,0x22
.org 0x403D
    .byte 0x16,0x1A,0x1B,0x1E,0x22,0x00,0x00,0x00
