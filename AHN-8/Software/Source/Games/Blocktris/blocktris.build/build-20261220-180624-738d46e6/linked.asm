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
    CALL 0x3398 ; CALL 13208
.org 0x1063
    JMP 0x0208 ; JMP 0x0208
.org 0x1066
    LDI16 RP0,0x8010 ; blocktris.c:171      LDI16 RP0,c_73686170655F78
.org 0x106A
    LDI16 RP1,0x3B9B ; blocktris.c:172      LDI16 RP1,init_0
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
    LDI16 RP1,0x3C0B ; blocktris.c:185      LDI16 RP1,init_1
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
    LDI16 RP1,0x3C7B ; blocktris.c:198      LDI16 RP1,init_2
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
    LDI16 RP1,0x3D77 ; blocktris.c:211      LDI16 RP1,init_3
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
    LDI16 RP1,0x3E0D ; blocktris.c:224      LDI16 RP1,init_4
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
    LDI16 RP1,0x3E8D ; blocktris.c:237      LDI16 RP1,init_5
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
    LDI16 RP1,0x3F0D ; blocktris.c:250      LDI16 RP1,init_6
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
    LDI16 RP1,0x3F8D ; blocktris.c:267      LDI16 RP1,init_7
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
    LDI16 RP1,0x3FAD ; blocktris.c:280      LDI16 RP1,init_8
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
    LDI16 RP1,0x3FC5 ; blocktris.c:293      LDI16 RP1,init_9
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
    LDI16 RP1,0x3FDD ; blocktris.c:306      LDI16 RP1,init_10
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
    JMP 0x3A62 ; blocktris.c:326      JMP __frame_fault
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
    JMP 0x3A62 ; blocktris.c:360      JMP __frame_fault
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
    JMP 0x3A62 ; blocktris.c:391      JMP __frame_fault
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
    JMP 0x3A62 ; blocktris.c:480      JMP __frame_fault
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
    LDI R2,0x07 ; blocktris.c:492      LDI R2,7
.org 0x133A
    SHL R0 ; blocktris.c:494      SHL R0
.org 0x133C
    RCL R1 ; blocktris.c:495      RCL R1
.org 0x133E
    DEC R2 ; blocktris.c:496      DEC R2
.org 0x1340
    BNE -8 ; blocktris.c:497      BNE L_32
.org 0x1342
    MOV16 RP1,RP0 ; blocktris.c:498      MOV16 RP1,RP0
.org 0x1344
    POP16 RP0 ; blocktris.c:499      POP16 RP0
.org 0x1346
    ADD16 RP0,RP1 ; blocktris.c:500      ADD16 RP0,RP1
.org 0x1348
    PUSH16 RP0 ; blocktris.c:501      PUSH16 RP0
.org 0x134A
    LDXI R0,[RP3+0] ; blocktris.c:502      LDXI R0,[RP3+0]
.org 0x134D
    LDI R1,0x00 ; blocktris.c:503      LDI R1,0
.org 0x1350
    SHL R0 ; blocktris.c:504      SHL R0
.org 0x1352
    RCL R1 ; blocktris.c:505      RCL R1
.org 0x1354
    MOV16 RP1,RP0 ; blocktris.c:506      MOV16 RP1,RP0
.org 0x1356
    POP16 RP0 ; blocktris.c:507      POP16 RP0
.org 0x1358
    ADD16 RP0,RP1 ; blocktris.c:508      ADD16 RP0,RP1
.org 0x135A
    PUSH16 RP0 ; blocktris.c:509      PUSH16 RP0
.org 0x135C
    CALL 0x11A6 ; blocktris.c:510      CALL c_61646472657373
.org 0x135F
    ADJSP +2 ; blocktris.c:511      ADJSP +2
.org 0x1361
    LDXI16 RP0,[RP3+2] ; blocktris.c:513      LDXI16 RP0,[RP3+2]
.org 0x1364
    LDX R0,[RP0] ; blocktris.c:514      LDX R0,[RP0]
.org 0x1366
    LDI R1,0x00 ; blocktris.c:515      LDI R1,0
.org 0x1369
    OR R0,R1 ; blocktris.c:516      OR R0,R1
.org 0x136B
    BEQ +41 ; blocktris.c:517      BEQ L_36
.org 0x136D
    LDXI16 RP0,[RP3+2] ; blocktris.c:519      LDXI16 RP0,[RP3+2]
.org 0x1370
    LDX R0,[RP0] ; blocktris.c:520      LDX R0,[RP0]
.org 0x1372
    LDI R1,0x00 ; blocktris.c:521      LDI R1,0
.org 0x1375
    LDI R1,0x00 ; blocktris.c:522      LDI R1,0
.org 0x1378
    LDI R1,0x00 ; blocktris.c:523      LDI R1,0
.org 0x137B
    PUSH16 RP0 ; blocktris.c:524      PUSH16 RP0
.org 0x137D
    CALL 0x1239 ; blocktris.c:525      CALL c_676C797068
.org 0x1380
    ADJSP +2 ; blocktris.c:526      ADJSP +2
.org 0x1382
    LDI R1,0x00 ; blocktris.c:527      LDI R1,0
.org 0x1385
    PUSH16 RP0 ; blocktris.c:528      PUSH16 RP0
.org 0x1387
    CALL 0x11F3 ; blocktris.c:529      CALL c_74696C65
.org 0x138A
    ADJSP +2 ; blocktris.c:530      ADJSP +2
.org 0x138C
    LDXI16 RP0,[RP3+2] ; blocktris.c:531      LDXI16 RP0,[RP3+2]
.org 0x138F
    INC16 RP0 ; blocktris.c:532      INC16 RP0
.org 0x1391
    STXI16 [RP3+2],RP0 ; blocktris.c:533      STXI16 [RP3+2],RP0
.org 0x1394
    JR -53 ; blocktris.c:536      JR L_34
.org 0x1396
    LDI16 RP0,0x0000 ; blocktris.c:540      LDI16 RP0,0
.org 0x139A
    LDI16 RP1,0x0008 ; blocktris.c:542      LDI16 RP1,8
.org 0x139E
    ADD16 RP3,RP1 ; blocktris.c:543      ADD16 RP3,RP1
.org 0x13A0
    RET ; blocktris.c:544      RET
.org 0x13A1
    LDI16 RP1,0x0008 ; blocktris.c:548      LDI16 RP1,8
.org 0x13A5
    SUB16 RP3,RP1 ; blocktris.c:549      SUB16 RP3,RP1
.org 0x13A7
    LDI16 RP1,0xA000 ; blocktris.c:550      LDI16 RP1,0xA000
.org 0x13AB
    CMP16 RP3,RP1 ; blocktris.c:551      CMP16 RP3,RP1
.org 0x13AD
    BHS +3 ; blocktris.c:552      BHS +3
.org 0x13AF
    JMP 0x3A62 ; blocktris.c:553      JMP __frame_fault
.org 0x13B2
    LDS16 RP0,[SP+10] ; blocktris.c:554      LDS16 RP0,[SP+10]
.org 0x13B5
    STXI [RP3+0],R0 ; blocktris.c:555      STXI [RP3+0],R0
.org 0x13B8
    LDS16 RP0,[SP+8] ; blocktris.c:556      LDS16 RP0,[SP+8]
.org 0x13BB
    STXI [RP3+1],R0 ; blocktris.c:557      STXI [RP3+1],R0
.org 0x13BE
    LDS16 RP0,[SP+6] ; blocktris.c:558      LDS16 RP0,[SP+6]
.org 0x13C1
    STXI [RP3+2],R0 ; blocktris.c:559      STXI [RP3+2],R0
.org 0x13C4
    LDS16 RP0,[SP+4] ; blocktris.c:560      LDS16 RP0,[SP+4]
.org 0x13C7
    STXI [RP3+3],R0 ; blocktris.c:561      STXI [RP3+3],R0
.org 0x13CA
    LDS16 RP0,[SP+2] ; blocktris.c:562      LDS16 RP0,[SP+2]
.org 0x13CD
    STXI [RP3+4],R0 ; blocktris.c:563      STXI [RP3+4],R0
.org 0x13D0
    LDI16 RP0,0xF202 ; blocktris.c:566      LDI16 RP0,0xF202
.org 0x13D4
    PUSH16 RP0 ; blocktris.c:567      PUSH16 RP0
.org 0x13D6
    LDXI R0,[RP3+0] ; blocktris.c:568      LDXI R0,[RP3+0]
.org 0x13D9
    LDI R1,0x00 ; blocktris.c:569      LDI R1,0
.org 0x13DC
    LDI R1,0x00 ; blocktris.c:570      LDI R1,0
.org 0x13DF
    POP16 RP1 ; blocktris.c:571      POP16 RP1
.org 0x13E1
    STX [RP1],R0 ; blocktris.c:572      STX [RP1],R0
.org 0x13E3
    LDI16 RP0,0xF214 ; blocktris.c:573      LDI16 RP0,0xF214
.org 0x13E7
    PUSH16 RP0 ; blocktris.c:574      PUSH16 RP0
.org 0x13E9
    LDI16 RP0,0x0000 ; blocktris.c:575      LDI16 RP0,0x0000
.org 0x13ED
    LDI R1,0x00 ; blocktris.c:576      LDI R1,0
.org 0x13F0
    POP16 RP1 ; blocktris.c:577      POP16 RP1
.org 0x13F2
    STX [RP1],R0 ; blocktris.c:578      STX [RP1],R0
.org 0x13F4
    LDI16 RP0,0xF215 ; blocktris.c:579      LDI16 RP0,0xF215
.org 0x13F8
    PUSH16 RP0 ; blocktris.c:580      PUSH16 RP0
.org 0x13FA
    LDXI R0,[RP3+1] ; blocktris.c:581      LDXI R0,[RP3+1]
.org 0x13FD
    LDI R1,0x00 ; blocktris.c:582      LDI R1,0
.org 0x1400
    LDI R1,0x00 ; blocktris.c:583      LDI R1,0
.org 0x1403
    POP16 RP1 ; blocktris.c:584      POP16 RP1
.org 0x1405
    STX [RP1],R0 ; blocktris.c:585      STX [RP1],R0
.org 0x1407
    LDI16 RP0,0xF216 ; blocktris.c:586      LDI16 RP0,0xF216
.org 0x140B
    PUSH16 RP0 ; blocktris.c:587      PUSH16 RP0
.org 0x140D
    LDXI R0,[RP3+2] ; blocktris.c:588      LDXI R0,[RP3+2]
.org 0x1410
    LDI R1,0x00 ; blocktris.c:589      LDI R1,0
.org 0x1413
    LDI R1,0x00 ; blocktris.c:590      LDI R1,0
.org 0x1416
    POP16 RP1 ; blocktris.c:591      POP16 RP1
.org 0x1418
    STX [RP1],R0 ; blocktris.c:592      STX [RP1],R0
.org 0x141A
    LDI16 RP0,0xF217 ; blocktris.c:594      LDI16 RP0,0xF217
.org 0x141E
    PUSH16 RP0 ; blocktris.c:595      PUSH16 RP0
.org 0x1420
    LDXI R0,[RP3+3] ; blocktris.c:596      LDXI R0,[RP3+3]
.org 0x1423
    LDI R1,0x00 ; blocktris.c:597      LDI R1,0
.org 0x1426
    LDI R1,0x00 ; blocktris.c:598      LDI R1,0
.org 0x1429
    POP16 RP1 ; blocktris.c:599      POP16 RP1
.org 0x142B
    STX [RP1],R0 ; blocktris.c:600      STX [RP1],R0
.org 0x142D
    LDI16 RP0,0xF218 ; blocktris.c:601      LDI16 RP0,0xF218
.org 0x1431
    PUSH16 RP0 ; blocktris.c:602      PUSH16 RP0
.org 0x1433
    LDXI R0,[RP3+4] ; blocktris.c:603      LDXI R0,[RP3+4]
.org 0x1436
    LDI R1,0x00 ; blocktris.c:604      LDI R1,0
.org 0x1439
    LDI R1,0x00 ; blocktris.c:605      LDI R1,0
.org 0x143C
    POP16 RP1 ; blocktris.c:606      POP16 RP1
.org 0x143E
    STX [RP1],R0 ; blocktris.c:607      STX [RP1],R0
.org 0x1440
    LDI16 RP0,0xF219 ; blocktris.c:608      LDI16 RP0,0xF219
.org 0x1444
    PUSH16 RP0 ; blocktris.c:609      PUSH16 RP0
.org 0x1446
    LDI16 RP0,0x00A0 ; blocktris.c:610      LDI16 RP0,0x00A0
.org 0x144A
    LDI R1,0x00 ; blocktris.c:611      LDI R1,0
.org 0x144D
    POP16 RP1 ; blocktris.c:612      POP16 RP1
.org 0x144F
    STX [RP1],R0 ; blocktris.c:613      STX [RP1],R0
.org 0x1451
    LDI16 RP0,0xF21A ; blocktris.c:615      LDI16 RP0,0xF21A
.org 0x1455
    PUSH16 RP0 ; blocktris.c:616      PUSH16 RP0
.org 0x1457
    LDI16 RP0,0x0000 ; blocktris.c:617      LDI16 RP0,0x0000
.org 0x145B
    LDI R1,0x00 ; blocktris.c:618      LDI R1,0
.org 0x145E
    POP16 RP1 ; blocktris.c:619      POP16 RP1
.org 0x1460
    STX [RP1],R0 ; blocktris.c:620      STX [RP1],R0
.org 0x1462
    LDI16 RP0,0xF21B ; blocktris.c:621      LDI16 RP0,0xF21B
.org 0x1466
    PUSH16 RP0 ; blocktris.c:622      PUSH16 RP0
.org 0x1468
    LDI16 RP0,0x000C ; blocktris.c:623      LDI16 RP0,0x000C
.org 0x146C
    LDI R1,0x00 ; blocktris.c:624      LDI R1,0
.org 0x146F
    POP16 RP1 ; blocktris.c:625      POP16 RP1
.org 0x1471
    STX [RP1],R0 ; blocktris.c:626      STX [RP1],R0
.org 0x1473
    LDI16 RP0,0xF21C ; blocktris.c:627      LDI16 RP0,0xF21C
.org 0x1477
    PUSH16 RP0 ; blocktris.c:628      PUSH16 RP0
.org 0x1479
    LDI16 RP0,0x001E ; blocktris.c:629      LDI16 RP0,0x001E
.org 0x147D
    LDI R1,0x00 ; blocktris.c:630      LDI R1,0
.org 0x1480
    POP16 RP1 ; blocktris.c:631      POP16 RP1
.org 0x1482
    STX [RP1],R0 ; blocktris.c:632      STX [RP1],R0
.org 0x1484
    LDI16 RP0,0xF21D ; blocktris.c:633      LDI16 RP0,0xF21D
.org 0x1488
    PUSH16 RP0 ; blocktris.c:634      PUSH16 RP0
.org 0x148A
    LDI16 RP0,0x0004 ; blocktris.c:635      LDI16 RP0,0x0004
.org 0x148E
    LDI R1,0x00 ; blocktris.c:636      LDI R1,0
.org 0x1491
    POP16 RP1 ; blocktris.c:637      POP16 RP1
.org 0x1493
    STX [RP1],R0 ; blocktris.c:638      STX [RP1],R0
.org 0x1495
    LDI16 RP0,0xF21E ; blocktris.c:640      LDI16 RP0,0xF21E
.org 0x1499
    PUSH16 RP0 ; blocktris.c:641      PUSH16 RP0
.org 0x149B
    LDI16 RP0,0x00FF ; blocktris.c:642      LDI16 RP0,0x00FF
.org 0x149F
    LDI R1,0x00 ; blocktris.c:643      LDI R1,0
.org 0x14A2
    POP16 RP1 ; blocktris.c:644      POP16 RP1
.org 0x14A4
    STX [RP1],R0 ; blocktris.c:645      STX [RP1],R0
.org 0x14A6
    LDI16 RP0,0xF21F ; blocktris.c:646      LDI16 RP0,0xF21F
.org 0x14AA
    PUSH16 RP0 ; blocktris.c:647      PUSH16 RP0
.org 0x14AC
    LDI16 RP0,0x0001 ; blocktris.c:648      LDI16 RP0,0x0001
.org 0x14B0
    LDI R1,0x00 ; blocktris.c:649      LDI R1,0
.org 0x14B3
    POP16 RP1 ; blocktris.c:650      POP16 RP1
.org 0x14B5
    STX [RP1],R0 ; blocktris.c:651      STX [RP1],R0
.org 0x14B7
    LDI16 RP0,0xF220 ; blocktris.c:652      LDI16 RP0,0xF220
.org 0x14BB
    PUSH16 RP0 ; blocktris.c:653      PUSH16 RP0
.org 0x14BD
    LDI16 RP0,0x0012 ; blocktris.c:654      LDI16 RP0,0x0012
.org 0x14C1
    LDI R1,0x00 ; blocktris.c:655      LDI R1,0
.org 0x14C4
    POP16 RP1 ; blocktris.c:656      POP16 RP1
.org 0x14C6
    STX [RP1],R0 ; blocktris.c:657      STX [RP1],R0
.org 0x14C8
    LDI16 RP0,0xF221 ; blocktris.c:658      LDI16 RP0,0xF221
.org 0x14CC
    PUSH16 RP0 ; blocktris.c:659      PUSH16 RP0
.org 0x14CE
    LDI16 RP0,0x0078 ; blocktris.c:660      LDI16 RP0,0x0078
.org 0x14D2
    LDI R1,0x00 ; blocktris.c:661      LDI R1,0
.org 0x14D5
    POP16 RP1 ; blocktris.c:662      POP16 RP1
.org 0x14D7
    STX [RP1],R0 ; blocktris.c:663      STX [RP1],R0
.org 0x14D9
    LDI16 RP0,0xF222 ; blocktris.c:664      LDI16 RP0,0xF222
.org 0x14DD
    PUSH16 RP0 ; blocktris.c:665      PUSH16 RP0
.org 0x14DF
    LDI16 RP0,0x0005 ; blocktris.c:666      LDI16 RP0,0x0005
.org 0x14E3
    LDI R1,0x00 ; blocktris.c:667      LDI R1,0
.org 0x14E6
    POP16 RP1 ; blocktris.c:668      POP16 RP1
.org 0x14E8
    STX [RP1],R0 ; blocktris.c:669      STX [RP1],R0
.org 0x14EA
    LDI16 RP0,0x0000 ; blocktris.c:671      LDI16 RP0,0
.org 0x14EE
    LDI16 RP1,0x0008 ; blocktris.c:673      LDI16 RP1,8
.org 0x14F2
    ADD16 RP3,RP1 ; blocktris.c:674      ADD16 RP3,RP1
.org 0x14F4
    RET ; blocktris.c:675      RET
.org 0x14F5
    LDI16 RP1,0x0008 ; blocktris.c:679      LDI16 RP1,8
.org 0x14F9
    SUB16 RP3,RP1 ; blocktris.c:680      SUB16 RP3,RP1
.org 0x14FB
    LDI16 RP1,0xA000 ; blocktris.c:681      LDI16 RP1,0xA000
.org 0x14FF
    CMP16 RP3,RP1 ; blocktris.c:682      CMP16 RP3,RP1
.org 0x1501
    BHS +3 ; blocktris.c:683      BHS +3
.org 0x1503
    JMP 0x3A62 ; blocktris.c:684      JMP __frame_fault
.org 0x1506
    LDS16 RP0,[SP+2] ; blocktris.c:685      LDS16 RP0,[SP+2]
.org 0x1509
    STXI [RP3+0],R0 ; blocktris.c:686      STXI [RP3+0],R0
.org 0x150C
    LDI16 RP0,0xF202 ; blocktris.c:688      LDI16 RP0,0xF202
.org 0x1510
    PUSH16 RP0 ; blocktris.c:689      PUSH16 RP0
.org 0x1512
    LDXI R0,[RP3+0] ; blocktris.c:690      LDXI R0,[RP3+0]
.org 0x1515
    LDI R1,0x00 ; blocktris.c:691      LDI R1,0
.org 0x1518
    LDI R1,0x00 ; blocktris.c:692      LDI R1,0
.org 0x151B
    POP16 RP1 ; blocktris.c:693      POP16 RP1
.org 0x151D
    STX [RP1],R0 ; blocktris.c:694      STX [RP1],R0
.org 0x151F
    LDI16 RP0,0xF213 ; blocktris.c:695      LDI16 RP0,0xF213
.org 0x1523
    PUSH16 RP0 ; blocktris.c:696      PUSH16 RP0
.org 0x1525
    LDI16 RP0,0x0008 ; blocktris.c:697      LDI16 RP0,0x0008
.org 0x1529
    LDI R1,0x00 ; blocktris.c:698      LDI R1,0
.org 0x152C
    POP16 RP1 ; blocktris.c:699      POP16 RP1
.org 0x152E
    STX [RP1],R0 ; blocktris.c:700      STX [RP1],R0
.org 0x1530
    LDI16 RP0,0x0000 ; blocktris.c:702      LDI16 RP0,0
.org 0x1534
    LDI16 RP1,0x0008 ; blocktris.c:704      LDI16 RP1,8
.org 0x1538
    ADD16 RP3,RP1 ; blocktris.c:705      ADD16 RP3,RP1
.org 0x153A
    RET ; blocktris.c:706      RET
.org 0x153B
    LDI16 RP1,0x000A ; blocktris.c:710      LDI16 RP1,10
.org 0x153F
    SUB16 RP3,RP1 ; blocktris.c:711      SUB16 RP3,RP1
.org 0x1541
    LDI16 RP1,0xA000 ; blocktris.c:712      LDI16 RP1,0xA000
.org 0x1545
    CMP16 RP3,RP1 ; blocktris.c:713      CMP16 RP3,RP1
.org 0x1547
    BHS +3 ; blocktris.c:714      BHS +3
.org 0x1549
    JMP 0x3A62 ; blocktris.c:715      JMP __frame_fault
.org 0x154C
    LDS16 RP0,[SP+4] ; blocktris.c:716      LDS16 RP0,[SP+4]
.org 0x154F
    STXI [RP3+0],R0 ; blocktris.c:717      STXI [RP3+0],R0
.org 0x1552
    LDS16 RP0,[SP+2] ; blocktris.c:718      LDS16 RP0,[SP+2]
.org 0x1555
    STXI [RP3+1],R0 ; blocktris.c:719      STXI [RP3+1],R0
.org 0x1558
    LDXI R0,[RP3+1] ; blocktris.c:722      LDXI R0,[RP3+1]
.org 0x155B
    LDI R1,0x00 ; blocktris.c:723      LDI R1,0
.org 0x155E
    OR R0,R1 ; blocktris.c:724      OR R0,R1
.org 0x1560
    LDI16 RP0,0x0000 ; blocktris.c:725      LDI16 RP0,0
.org 0x1564
    BNE +2 ; blocktris.c:726      BNE +2
.org 0x1566
    INC16 RP0 ; blocktris.c:727      INC16 RP0
.org 0x1568
    OR R0,R1 ; blocktris.c:728      OR R0,R1
.org 0x156A
    BEQ +23 ; blocktris.c:729      BEQ L_48
.org 0x156C
    LDXI R0,[RP3+0] ; blocktris.c:731      LDXI R0,[RP3+0]
.org 0x156F
    LDI R1,0x00 ; blocktris.c:732      LDI R1,0
.org 0x1572
    LDI R1,0x00 ; blocktris.c:733      LDI R1,0
.org 0x1575
    PUSH16 RP0 ; blocktris.c:734      PUSH16 RP0
.org 0x1577
    CALL 0x14F5 ; blocktris.c:735      CALL c_6B696C6C5F766F696365
.org 0x157A
    ADJSP +2 ; blocktris.c:736      ADJSP +2
.org 0x157C
    LDI16 RP0,0x0000 ; blocktris.c:737      LDI16 RP0,0
.org 0x1580
    JMP 0x161E ; blocktris.c:738      JMP L_44
.org 0x1583
    LDXI R0,[RP3+1] ; blocktris.c:741      LDXI R0,[RP3+1]
.org 0x1586
    LDI R1,0x00 ; blocktris.c:742      LDI R1,0
.org 0x1589
    LDI16 RP1,0x0003 ; blocktris.c:743      LDI16 RP1,0x0003
.org 0x158D
    CALL 0x3A65 ; blocktris.c:744      CALL __mul
.org 0x1590
    STXI16 [RP3+2],RP0 ; blocktris.c:745      STXI16 [RP3+2],RP0
.org 0x1593
    LDI16 RP0,0xF202 ; blocktris.c:746      LDI16 RP0,0xF202
.org 0x1597
    PUSH16 RP0 ; blocktris.c:747      PUSH16 RP0
.org 0x1599
    LDXI R0,[RP3+0] ; blocktris.c:748      LDXI R0,[RP3+0]
.org 0x159C
    LDI R1,0x00 ; blocktris.c:749      LDI R1,0
.org 0x159F
    LDI R1,0x00 ; blocktris.c:750      LDI R1,0
.org 0x15A2
    POP16 RP1 ; blocktris.c:751      POP16 RP1
.org 0x15A4
    STX [RP1],R0 ; blocktris.c:752      STX [RP1],R0
.org 0x15A6
    LDI16 RP0,0xF210 ; blocktris.c:753      LDI16 RP0,0xF210
.org 0x15AA
    PUSH16 RP0 ; blocktris.c:754      PUSH16 RP0
.org 0x15AC
    LDI16 RP0,0x81EC ; blocktris.c:755      LDI16 RP0,c_7468656D655F7069746368
.org 0x15B0
    LDXI16 RP1,[RP3+2] ; blocktris.c:756      LDXI16 RP1,[RP3+2]
.org 0x15B3
    ADD16 RP0,RP1 ; blocktris.c:757      ADD16 RP0,RP1
.org 0x15B5
    LDX R0,[RP0] ; blocktris.c:758      LDX R0,[RP0]
.org 0x15B7
    LDI R1,0x00 ; blocktris.c:759      LDI R1,0
.org 0x15BA
    LDI R1,0x00 ; blocktris.c:760      LDI R1,0
.org 0x15BD
    POP16 RP1 ; blocktris.c:761      POP16 RP1
.org 0x15BF
    STX [RP1],R0 ; blocktris.c:762      STX [RP1],R0
.org 0x15C1
    LDI16 RP0,0xF211 ; blocktris.c:763      LDI16 RP0,0xF211
.org 0x15C5
    PUSH16 RP0 ; blocktris.c:764      PUSH16 RP0
.org 0x15C7
    LDI16 RP0,0x81EC ; blocktris.c:765      LDI16 RP0,c_7468656D655F7069746368
.org 0x15CB
    PUSH16 RP0 ; blocktris.c:766      PUSH16 RP0
.org 0x15CD
    LDXI16 RP0,[RP3+2] ; blocktris.c:767      LDXI16 RP0,[RP3+2]
.org 0x15D0
    INC16 RP0 ; blocktris.c:768      INC16 RP0
.org 0x15D2
    MOV16 RP1,RP0 ; blocktris.c:769      MOV16 RP1,RP0
.org 0x15D4
    POP16 RP0 ; blocktris.c:770      POP16 RP0
.org 0x15D6
    ADD16 RP0,RP1 ; blocktris.c:771      ADD16 RP0,RP1
.org 0x15D8
    LDX R0,[RP0] ; blocktris.c:772      LDX R0,[RP0]
.org 0x15DA
    LDI R1,0x00 ; blocktris.c:773      LDI R1,0
.org 0x15DD
    LDI R1,0x00 ; blocktris.c:774      LDI R1,0
.org 0x15E0
    POP16 RP1 ; blocktris.c:775      POP16 RP1
.org 0x15E2
    STX [RP1],R0 ; blocktris.c:776      STX [RP1],R0
.org 0x15E4
    LDI16 RP0,0xF212 ; blocktris.c:777      LDI16 RP0,0xF212
.org 0x15E8
    PUSH16 RP0 ; blocktris.c:778      PUSH16 RP0
.org 0x15EA
    LDI16 RP0,0x81EC ; blocktris.c:779      LDI16 RP0,c_7468656D655F7069746368
.org 0x15EE
    PUSH16 RP0 ; blocktris.c:780      PUSH16 RP0
.org 0x15F0
    LDXI16 RP0,[RP3+2] ; blocktris.c:781      LDXI16 RP0,[RP3+2]
.org 0x15F3
    INC16 RP0 ; blocktris.c:782      INC16 RP0
.org 0x15F5
    INC16 RP0 ; blocktris.c:783      INC16 RP0
.org 0x15F7
    MOV16 RP1,RP0 ; blocktris.c:784      MOV16 RP1,RP0
.org 0x15F9
    POP16 RP0 ; blocktris.c:785      POP16 RP0
.org 0x15FB
    ADD16 RP0,RP1 ; blocktris.c:786      ADD16 RP0,RP1
.org 0x15FD
    LDX R0,[RP0] ; blocktris.c:787      LDX R0,[RP0]
.org 0x15FF
    LDI R1,0x00 ; blocktris.c:788      LDI R1,0
.org 0x1602
    LDI R1,0x00 ; blocktris.c:789      LDI R1,0
.org 0x1605
    POP16 RP1 ; blocktris.c:790      POP16 RP1
.org 0x1607
    STX [RP1],R0 ; blocktris.c:791      STX [RP1],R0
.org 0x1609
    LDI16 RP0,0xF213 ; blocktris.c:792      LDI16 RP0,0xF213
.org 0x160D
    PUSH16 RP0 ; blocktris.c:793      PUSH16 RP0
.org 0x160F
    LDI16 RP0,0x0003 ; blocktris.c:794      LDI16 RP0,0x0003
.org 0x1613
    LDI R1,0x00 ; blocktris.c:795      LDI R1,0
.org 0x1616
    POP16 RP1 ; blocktris.c:796      POP16 RP1
.org 0x1618
    STX [RP1],R0 ; blocktris.c:797      STX [RP1],R0
.org 0x161A
    LDI16 RP0,0x0000 ; blocktris.c:799      LDI16 RP0,0
.org 0x161E
    LDI16 RP1,0x000A ; blocktris.c:801      LDI16 RP1,10
.org 0x1622
    ADD16 RP3,RP1 ; blocktris.c:802      ADD16 RP3,RP1
.org 0x1624
    RET ; blocktris.c:803      RET
.org 0x1625
    LDI16 RP1,0x0008 ; blocktris.c:807      LDI16 RP1,8
.org 0x1629
    SUB16 RP3,RP1 ; blocktris.c:808      SUB16 RP3,RP1
.org 0x162B
    LDI16 RP1,0xA000 ; blocktris.c:809      LDI16 RP1,0xA000
.org 0x162F
    CMP16 RP3,RP1 ; blocktris.c:810      CMP16 RP3,RP1
.org 0x1631
    BHS +3 ; blocktris.c:811      BHS +3
.org 0x1633
    JMP 0x3A62 ; blocktris.c:812      JMP __frame_fault
.org 0x1636
    LDS16 RP0,[SP+6] ; blocktris.c:813      LDS16 RP0,[SP+6]
.org 0x1639
    STXI [RP3+0],R0 ; blocktris.c:814      STXI [RP3+0],R0
.org 0x163C
    LDS16 RP0,[SP+4] ; blocktris.c:815      LDS16 RP0,[SP+4]
.org 0x163F
    STXI [RP3+1],R0 ; blocktris.c:816      STXI [RP3+1],R0
.org 0x1642
    LDS16 RP0,[SP+2] ; blocktris.c:817      LDS16 RP0,[SP+2]
.org 0x1645
    STXI [RP3+2],R0 ; blocktris.c:818      STXI [RP3+2],R0
.org 0x1648
    LDI16 RP0,0xD600 ; blocktris.c:820      LDI16 RP0,0xD600
.org 0x164C
    PUSH16 RP0 ; blocktris.c:821      PUSH16 RP0
.org 0x164E
    LDXI R0,[RP3+1] ; blocktris.c:822      LDXI R0,[RP3+1]
.org 0x1651
    LDI R1,0x00 ; blocktris.c:823      LDI R1,0
.org 0x1654
    LDI R2,0x07 ; blocktris.c:824      LDI R2,7
.org 0x1657
    SHL R0 ; blocktris.c:826      SHL R0
.org 0x1659
    RCL R1 ; blocktris.c:827      RCL R1
.org 0x165B
    DEC R2 ; blocktris.c:828      DEC R2
.org 0x165D
    BNE -8 ; blocktris.c:829      BNE L_54
.org 0x165F
    MOV16 RP1,RP0 ; blocktris.c:830      MOV16 RP1,RP0
.org 0x1661
    POP16 RP0 ; blocktris.c:831      POP16 RP0
.org 0x1663
    ADD16 RP0,RP1 ; blocktris.c:832      ADD16 RP0,RP1
.org 0x1665
    PUSH16 RP0 ; blocktris.c:833      PUSH16 RP0
.org 0x1667
    LDXI R0,[RP3+0] ; blocktris.c:834      LDXI R0,[RP3+0]
.org 0x166A
    LDI R1,0x00 ; blocktris.c:835      LDI R1,0
.org 0x166D
    SHL R0 ; blocktris.c:836      SHL R0
.org 0x166F
    RCL R1 ; blocktris.c:837      RCL R1
.org 0x1671
    MOV16 RP1,RP0 ; blocktris.c:838      MOV16 RP1,RP0
.org 0x1673
    POP16 RP0 ; blocktris.c:839      POP16 RP0
.org 0x1675
    ADD16 RP0,RP1 ; blocktris.c:840      ADD16 RP0,RP1
.org 0x1677
    PUSH16 RP0 ; blocktris.c:841      PUSH16 RP0
.org 0x1679
    CALL 0x11A6 ; blocktris.c:842      CALL c_61646472657373
.org 0x167C
    ADJSP +2 ; blocktris.c:843      ADJSP +2
.org 0x167E
    LDXI R0,[RP3+2] ; blocktris.c:844      LDXI R0,[RP3+2]
.org 0x1681
    LDI R1,0x00 ; blocktris.c:845      LDI R1,0
.org 0x1684
    LDI R1,0x00 ; blocktris.c:846      LDI R1,0
.org 0x1687
    PUSH16 RP0 ; blocktris.c:847      PUSH16 RP0
.org 0x1689
    CALL 0x11F3 ; blocktris.c:848      CALL c_74696C65
.org 0x168C
    ADJSP +2 ; blocktris.c:849      ADJSP +2
.org 0x168E
    LDI16 RP0,0x0000 ; blocktris.c:851      LDI16 RP0,0
.org 0x1692
    LDI16 RP1,0x0008 ; blocktris.c:853      LDI16 RP1,8
.org 0x1696
    ADD16 RP3,RP1 ; blocktris.c:854      ADD16 RP3,RP1
.org 0x1698
    RET ; blocktris.c:855      RET
.org 0x1699
    LDI16 RP1,0x0008 ; blocktris.c:859      LDI16 RP1,8
.org 0x169D
    SUB16 RP3,RP1 ; blocktris.c:860      SUB16 RP3,RP1
.org 0x169F
    LDI16 RP1,0xA000 ; blocktris.c:861      LDI16 RP1,0xA000
.org 0x16A3
    CMP16 RP3,RP1 ; blocktris.c:862      CMP16 RP3,RP1
.org 0x16A5
    BHS +3 ; blocktris.c:863      BHS +3
.org 0x16A7
    JMP 0x3A62 ; blocktris.c:864      JMP __frame_fault
.org 0x16AA
    LDI16 RP0,0xF100 ; blocktris.c:867      LDI16 RP0,0xF100
.org 0x16AE
    PUSH16 RP0 ; blocktris.c:868      PUSH16 RP0
.org 0x16B0
    LDI16 RP0,0x0000 ; blocktris.c:869      LDI16 RP0,0x0000
.org 0x16B4
    LDI R1,0x00 ; blocktris.c:870      LDI R1,0
.org 0x16B7
    POP16 RP1 ; blocktris.c:871      POP16 RP1
.org 0x16B9
    STX [RP1],R0 ; blocktris.c:872      STX [RP1],R0
.org 0x16BB
    LDI16 RP0,0xD600 ; blocktris.c:873      LDI16 RP0,0xD600
.org 0x16BF
    PUSH16 RP0 ; blocktris.c:874      PUSH16 RP0
.org 0x16C1
    CALL 0x11A6 ; blocktris.c:875      CALL c_61646472657373
.org 0x16C4
    ADJSP +2 ; blocktris.c:876      ADJSP +2
.org 0x16C6
    LDI16 RP0,0x0000 ; blocktris.c:877      LDI16 RP0,0x0000
.org 0x16CA
    STXI16 [RP3+0],RP0 ; blocktris.c:878      STXI16 [RP3+0],RP0
.org 0x16CD
    LDXI16 RP0,[RP3+0] ; blocktris.c:880      LDXI16 RP0,[RP3+0]
.org 0x16D0
    LDI16 RP1,0x0780 ; blocktris.c:881      LDI16 RP1,0x0780
.org 0x16D4
    CMP16 RP0,RP1 ; blocktris.c:882      CMP16 RP0,RP1
.org 0x16D6
    BHS +24 ; blocktris.c:883      BHS L_62
.org 0x16D8
    LDI16 RP0,0x0000 ; blocktris.c:885      LDI16 RP0,0x0000
.org 0x16DC
    LDI R1,0x00 ; blocktris.c:886      LDI R1,0
.org 0x16DF
    PUSH16 RP0 ; blocktris.c:887      PUSH16 RP0
.org 0x16E1
    CALL 0x11F3 ; blocktris.c:888      CALL c_74696C65
.org 0x16E4
    ADJSP +2 ; blocktris.c:889      ADJSP +2
.org 0x16E6
    LDXI16 RP0,[RP3+0] ; blocktris.c:891      LDXI16 RP0,[RP3+0]
.org 0x16E9
    INC16 RP0 ; blocktris.c:892      INC16 RP0
.org 0x16EB
    STXI16 [RP3+0],RP0 ; blocktris.c:893      STXI16 [RP3+0],RP0
.org 0x16EE
    JR -35 ; blocktris.c:894      JR L_60
.org 0x16F0
    LDI16 RP0,0x0000 ; blocktris.c:898      LDI16 RP0,0
.org 0x16F4
    LDI16 RP1,0x0008 ; blocktris.c:900      LDI16 RP1,8
.org 0x16F8
    ADD16 RP3,RP1 ; blocktris.c:901      ADD16 RP3,RP1
.org 0x16FA
    RET ; blocktris.c:902      RET
.org 0x16FB
    LDI16 RP1,0x0009 ; blocktris.c:906      LDI16 RP1,9
.org 0x16FF
    SUB16 RP3,RP1 ; blocktris.c:907      SUB16 RP3,RP1
.org 0x1701
    LDI16 RP1,0xA000 ; blocktris.c:908      LDI16 RP1,0xA000
.org 0x1705
    CMP16 RP3,RP1 ; blocktris.c:909      CMP16 RP3,RP1
.org 0x1707
    BHS +3 ; blocktris.c:910      BHS +3
.org 0x1709
    JMP 0x3A62 ; blocktris.c:911      JMP __frame_fault
.org 0x170C
    LDI16 RP0,0x9600 ; blocktris.c:921      LDI16 RP0,0x9600
.org 0x1710
    PUSH16 RP0 ; blocktris.c:922      PUSH16 RP0
.org 0x1712
    CALL 0x11A6 ; blocktris.c:923      CALL c_61646472657373
.org 0x1715
    ADJSP +2 ; blocktris.c:924      ADJSP +2
.org 0x1717
    LDI16 RP0,0x0000 ; blocktris.c:925      LDI16 RP0,0x0000
.org 0x171B
    LDI R1,0x00 ; blocktris.c:926      LDI R1,0
.org 0x171E
    STXI [RP3+0],R0 ; blocktris.c:927      STXI [RP3+0],R0
.org 0x1721
    LDXI R0,[RP3+0] ; blocktris.c:929      LDXI R0,[RP3+0]
.org 0x1724
    LDI R1,0x00 ; blocktris.c:930      LDI R1,0
.org 0x1727
    LDI16 RP1,0x000A ; blocktris.c:931      LDI16 RP1,0x000A
.org 0x172B
    CMP16 RP0,RP1 ; blocktris.c:932      CMP16 RP0,RP1
.org 0x172D
    BLT +3 ; blocktris.c:933      BLT +3
.org 0x172F
    JMP 0x186F ; blocktris.c:934      JMP L_77
.org 0x1732
    LDI16 RP0,0x0000 ; blocktris.c:935      LDI16 RP0,0x0000
.org 0x1736
    LDI R1,0x00 ; blocktris.c:936      LDI R1,0
.org 0x1739
    STXI [RP3+2],R0 ; blocktris.c:937      STXI [RP3+2],R0
.org 0x173C
    LDXI R0,[RP3+2] ; blocktris.c:939      LDXI R0,[RP3+2]
.org 0x173F
    LDI R1,0x00 ; blocktris.c:940      LDI R1,0
.org 0x1742
    LDI16 RP1,0x0008 ; blocktris.c:941      LDI16 RP1,0x0008
.org 0x1746
    CMP16 RP0,RP1 ; blocktris.c:942      CMP16 RP0,RP1
.org 0x1748
    BLT +3 ; blocktris.c:943      BLT +3
.org 0x174A
    JMP 0x185E ; blocktris.c:944      JMP L_81
.org 0x174D
    LDI16 RP0,0x0000 ; blocktris.c:945      LDI16 RP0,0x0000
.org 0x1751
    LDI R1,0x00 ; blocktris.c:946      LDI R1,0
.org 0x1754
    STXI [RP3+1],R0 ; blocktris.c:947      STXI [RP3+1],R0
.org 0x1757
    LDXI R0,[RP3+1] ; blocktris.c:949      LDXI R0,[RP3+1]
.org 0x175A
    LDI R1,0x00 ; blocktris.c:950      LDI R1,0
.org 0x175D
    LDI16 RP1,0x0004 ; blocktris.c:951      LDI16 RP1,0x0004
.org 0x1761
    CMP16 RP0,RP1 ; blocktris.c:952      CMP16 RP0,RP1
.org 0x1763
    BLT +3 ; blocktris.c:953      BLT +3
.org 0x1765
    JMP 0x184D ; blocktris.c:954      JMP L_85
.org 0x1768
    LDI16 RP0,0x0000 ; blocktris.c:955      LDI16 RP0,0x0000
.org 0x176C
    LDI R1,0x00 ; blocktris.c:956      LDI R1,0
.org 0x176F
    STXI [RP3+5],R0 ; blocktris.c:957      STXI [RP3+5],R0
.org 0x1772
    LDI16 RP0,0x0000 ; blocktris.c:958      LDI16 RP0,0x0000
.org 0x1776
    LDI R1,0x00 ; blocktris.c:959      LDI R1,0
.org 0x1779
    STXI [RP3+6],R0 ; blocktris.c:960      STXI [RP3+6],R0
.org 0x177C
    LDXI R0,[RP3+0] ; blocktris.c:961      LDXI R0,[RP3+0]
.org 0x177F
    LDI R1,0x00 ; blocktris.c:962      LDI R1,0
.org 0x1782
    OR R0,R1 ; blocktris.c:963      OR R0,R1
.org 0x1784
    BNE +3 ; blocktris.c:964      BNE +3
.org 0x1786
    JMP 0x1811 ; blocktris.c:965      JMP L_87
.org 0x1789
    LDXI R0,[RP3+0] ; blocktris.c:966      LDXI R0,[RP3+0]
.org 0x178C
    LDI R1,0x00 ; blocktris.c:967      LDI R1,0
.org 0x178F
    LDI R1,0x00 ; blocktris.c:968      LDI R1,0
.org 0x1792
    STXI [RP3+5],R0 ; blocktris.c:969      STXI [RP3+5],R0
.org 0x1795
    LDXI R0,[RP3+0] ; blocktris.c:970      LDXI R0,[RP3+0]
.org 0x1798
    LDI R1,0x00 ; blocktris.c:971      LDI R1,0
.org 0x179B
    LDI R1,0x00 ; blocktris.c:972      LDI R1,0
.org 0x179E
    STXI [RP3+6],R0 ; blocktris.c:973      STXI [RP3+6],R0
.org 0x17A1
    LDXI R0,[RP3+2] ; blocktris.c:974      LDXI R0,[RP3+2]
.org 0x17A4
    LDI R1,0x00 ; blocktris.c:975      LDI R1,0
.org 0x17A7
    OR R0,R1 ; blocktris.c:976      OR R0,R1
.org 0x17A9
    BNE +22 ; blocktris.c:977      BNE L_90
.org 0x17AB
    LDI16 RP0,0x000F ; blocktris.c:979      LDI16 RP0,0x000F
.org 0x17AF
    LDI R1,0x00 ; blocktris.c:980      LDI R1,0
.org 0x17B2
    STXI [RP3+5],R0 ; blocktris.c:981      STXI [RP3+5],R0
.org 0x17B5
    LDI16 RP0,0x000F ; blocktris.c:982      LDI16 RP0,0x000F
.org 0x17B9
    LDI R1,0x00 ; blocktris.c:983      LDI R1,0
.org 0x17BC
    STXI [RP3+6],R0 ; blocktris.c:984      STXI [RP3+6],R0
.org 0x17BF
    JR +80 ; blocktris.c:986      JR L_91
.org 0x17C1
    LDXI R0,[RP3+2] ; blocktris.c:988      LDXI R0,[RP3+2]
.org 0x17C4
    LDI R1,0x00 ; blocktris.c:989      LDI R1,0
.org 0x17C7
    LDI16 RP1,0x0007 ; blocktris.c:990      LDI16 RP1,0x0007
.org 0x17CB
    CMP16 RP0,RP1 ; blocktris.c:991      CMP16 RP0,RP1
.org 0x17CD
    BNE +22 ; blocktris.c:992      BNE L_93
.org 0x17CF
    LDI16 RP0,0x0001 ; blocktris.c:994      LDI16 RP0,0x0001
.org 0x17D3
    LDI R1,0x00 ; blocktris.c:995      LDI R1,0
.org 0x17D6
    STXI [RP3+5],R0 ; blocktris.c:996      STXI [RP3+5],R0
.org 0x17D9
    LDI16 RP0,0x0001 ; blocktris.c:997      LDI16 RP0,0x0001
.org 0x17DD
    LDI R1,0x00 ; blocktris.c:998      LDI R1,0
.org 0x17E0
    STXI [RP3+6],R0 ; blocktris.c:999      STXI [RP3+6],R0
.org 0x17E3
    JR +44 ; blocktris.c:1001      JR L_94
.org 0x17E5
    LDXI R0,[RP3+1] ; blocktris.c:1003      LDXI R0,[RP3+1]
.org 0x17E8
    LDI R1,0x00 ; blocktris.c:1004      LDI R1,0
.org 0x17EB
    OR R0,R1 ; blocktris.c:1005      OR R0,R1
.org 0x17ED
    BNE +10 ; blocktris.c:1006      BNE L_97
.org 0x17EF
    LDI16 RP0,0x000F ; blocktris.c:1008      LDI16 RP0,0x000F
.org 0x17F3
    LDI R1,0x00 ; blocktris.c:1009      LDI R1,0
.org 0x17F6
    STXI [RP3+5],R0 ; blocktris.c:1010      STXI [RP3+5],R0
.org 0x17F9
    LDXI R0,[RP3+1] ; blocktris.c:1012      LDXI R0,[RP3+1]
.org 0x17FC
    LDI R1,0x00 ; blocktris.c:1013      LDI R1,0
.org 0x17FF
    LDI16 RP1,0x0003 ; blocktris.c:1014      LDI16 RP1,0x0003
.org 0x1803
    CMP16 RP0,RP1 ; blocktris.c:1015      CMP16 RP0,RP1
.org 0x1805
    BNE +10 ; blocktris.c:1016      BNE L_99
.org 0x1807
    LDI16 RP0,0x0001 ; blocktris.c:1018      LDI16 RP0,0x0001
.org 0x180B
    LDI R1,0x00 ; blocktris.c:1019      LDI R1,0
.org 0x180E
    STXI [RP3+6],R0 ; blocktris.c:1020      STXI [RP3+6],R0
.org 0x1811
    LDI16 RP0,0xF106 ; blocktris.c:1027      LDI16 RP0,0xF106
.org 0x1815
    PUSH16 RP0 ; blocktris.c:1028      PUSH16 RP0
.org 0x1817
    LDXI R0,[RP3+5] ; blocktris.c:1029      LDXI R0,[RP3+5]
.org 0x181A
    LDI R1,0x00 ; blocktris.c:1030      LDI R1,0
.org 0x181D
    LDI R2,0x04 ; blocktris.c:1031      LDI R2,4
.org 0x1820
    SHL R0 ; blocktris.c:1033      SHL R0
.org 0x1822
    RCL R1 ; blocktris.c:1034      RCL R1
.org 0x1824
    DEC R2 ; blocktris.c:1035      DEC R2
.org 0x1826
    BNE -8 ; blocktris.c:1036      BNE L_101
.org 0x1828
    LDXI R2,[RP3+6] ; blocktris.c:1037      LDXI R2,[RP3+6]
.org 0x182B
    LDI R3,0x00 ; blocktris.c:1038      LDI R3,0
.org 0x182E
    OR R0,R2 ; blocktris.c:1039      OR R0,R2
.org 0x1830
    OR R1,R3 ; blocktris.c:1040      OR R1,R3
.org 0x1832
    LDI R1,0x00 ; blocktris.c:1041      LDI R1,0
.org 0x1835
    LDI R1,0x00 ; blocktris.c:1042      LDI R1,0
.org 0x1838
    POP16 RP1 ; blocktris.c:1043      POP16 RP1
.org 0x183A
    STX [RP1],R0 ; blocktris.c:1044      STX [RP1],R0
.org 0x183C
    LDXI R0,[RP3+1] ; blocktris.c:1047      LDXI R0,[RP3+1]
.org 0x183F
    LDI R1,0x00 ; blocktris.c:1048      LDI R1,0
.org 0x1842
    INC16 RP0 ; blocktris.c:1049      INC16 RP0
.org 0x1844
    LDI R1,0x00 ; blocktris.c:1050      LDI R1,0
.org 0x1847
    STXI [RP3+1],R0 ; blocktris.c:1051      STXI [RP3+1],R0
.org 0x184A
    JMP 0x1757 ; blocktris.c:1052      JMP L_83
.org 0x184D
    LDXI R0,[RP3+2] ; blocktris.c:1056      LDXI R0,[RP3+2]
.org 0x1850
    LDI R1,0x00 ; blocktris.c:1057      LDI R1,0
.org 0x1853
    INC16 RP0 ; blocktris.c:1058      INC16 RP0
.org 0x1855
    LDI R1,0x00 ; blocktris.c:1059      LDI R1,0
.org 0x1858
    STXI [RP3+2],R0 ; blocktris.c:1060      STXI [RP3+2],R0
.org 0x185B
    JMP 0x173C ; blocktris.c:1061      JMP L_79
.org 0x185E
    LDXI R0,[RP3+0] ; blocktris.c:1065      LDXI R0,[RP3+0]
.org 0x1861
    LDI R1,0x00 ; blocktris.c:1066      LDI R1,0
.org 0x1864
    INC16 RP0 ; blocktris.c:1067      INC16 RP0
.org 0x1866
    LDI R1,0x00 ; blocktris.c:1068      LDI R1,0
.org 0x1869
    STXI [RP3+0],R0 ; blocktris.c:1069      STXI [RP3+0],R0
.org 0x186C
    JMP 0x1721 ; blocktris.c:1070      JMP L_75
.org 0x186F
    LDI16 RP0,0x9A00 ; blocktris.c:1073      LDI16 RP0,0x9A00
.org 0x1873
    PUSH16 RP0 ; blocktris.c:1074      PUSH16 RP0
.org 0x1875
    CALL 0x11A6 ; blocktris.c:1075      CALL c_61646472657373
.org 0x1878
    ADJSP +2 ; blocktris.c:1076      ADJSP +2
.org 0x187A
    LDI16 RP0,0x0000 ; blocktris.c:1077      LDI16 RP0,0x0000
.org 0x187E
    STXI16 [RP3+7],RP0 ; blocktris.c:1078      STXI16 [RP3+7],RP0
.org 0x1881
    LDI16 RP0,0x0000 ; blocktris.c:1079      LDI16 RP0,0x0000
.org 0x1885
    LDI R1,0x00 ; blocktris.c:1080      LDI R1,0
.org 0x1888
    STXI [RP3+0],R0 ; blocktris.c:1081      STXI [RP3+0],R0
.org 0x188B
    LDXI R0,[RP3+0] ; blocktris.c:1083      LDXI R0,[RP3+0]
.org 0x188E
    LDI R1,0x00 ; blocktris.c:1084      LDI R1,0
.org 0x1891
    LDI16 RP1,0x0024 ; blocktris.c:1085      LDI16 RP1,0x0024
.org 0x1895
    CMP16 RP0,RP1 ; blocktris.c:1086      CMP16 RP0,RP1
.org 0x1897
    BLT +3 ; blocktris.c:1087      BLT +3
.org 0x1899
    JMP 0x19C4 ; blocktris.c:1088      JMP L_105
.org 0x189C
    LDI16 RP0,0x0000 ; blocktris.c:1089      LDI16 RP0,0x0000
.org 0x18A0
    LDI R1,0x00 ; blocktris.c:1090      LDI R1,0
.org 0x18A3
    STXI [RP3+2],R0 ; blocktris.c:1091      STXI [RP3+2],R0
.org 0x18A6
    LDXI R0,[RP3+2] ; blocktris.c:1093      LDXI R0,[RP3+2]
.org 0x18A9
    LDI R1,0x00 ; blocktris.c:1094      LDI R1,0
.org 0x18AC
    LDI16 RP1,0x0008 ; blocktris.c:1095      LDI16 RP1,0x0008
.org 0x18B0
    CMP16 RP0,RP1 ; blocktris.c:1096      CMP16 RP0,RP1
.org 0x18B2
    BLT +3 ; blocktris.c:1097      BLT +3
.org 0x18B4
    JMP 0x19B3 ; blocktris.c:1098      JMP L_109
.org 0x18B7
    LDI16 RP0,0x0000 ; blocktris.c:1099      LDI16 RP0,0x0000
.org 0x18BB
    LDI R1,0x00 ; blocktris.c:1100      LDI R1,0
.org 0x18BE
    STXI [RP3+4],R0 ; blocktris.c:1101      STXI [RP3+4],R0
.org 0x18C1
    LDXI R0,[RP3+2] ; blocktris.c:1102      LDXI R0,[RP3+2]
.org 0x18C4
    LDI R1,0x00 ; blocktris.c:1103      LDI R1,0
.org 0x18C7
    LDI16 RP1,0x0007 ; blocktris.c:1104      LDI16 RP1,0x0007
.org 0x18CB
    CMP16 RP0,RP1 ; blocktris.c:1105      CMP16 RP0,RP1
.org 0x18CD
    BGE +35 ; blocktris.c:1106      BGE L_111
.org 0x18CF
    LDI16 RP0,0x80F0 ; blocktris.c:1108      LDI16 RP0,c_666F6E745F726F7773
.org 0x18D3
    PUSH16 RP0 ; blocktris.c:1109      PUSH16 RP0
.org 0x18D5
    LDXI16 RP0,[RP3+7] ; blocktris.c:1110      LDXI16 RP0,[RP3+7]
.org 0x18D8
    MOV16 RP2,RP0 ; blocktris.c:1111      MOV16 RP2,RP0
.org 0x18DA
    INC16 RP0 ; blocktris.c:1112      INC16 RP0
.org 0x18DC
    STXI16 [RP3+7],RP0 ; blocktris.c:1113      STXI16 [RP3+7],RP0
.org 0x18DF
    MOV16 RP0,RP2 ; blocktris.c:1114      MOV16 RP0,RP2
.org 0x18E1
    MOV16 RP1,RP0 ; blocktris.c:1115      MOV16 RP1,RP0
.org 0x18E3
    POP16 RP0 ; blocktris.c:1116      POP16 RP0
.org 0x18E5
    ADD16 RP0,RP1 ; blocktris.c:1117      ADD16 RP0,RP1
.org 0x18E7
    LDX R0,[RP0] ; blocktris.c:1118      LDX R0,[RP0]
.org 0x18E9
    LDI R1,0x00 ; blocktris.c:1119      LDI R1,0
.org 0x18EC
    LDI R1,0x00 ; blocktris.c:1120      LDI R1,0
.org 0x18EF
    STXI [RP3+4],R0 ; blocktris.c:1121      STXI [RP3+4],R0
.org 0x18F2
    LDXI R0,[RP3+4] ; blocktris.c:1123      LDXI R0,[RP3+4]
.org 0x18F5
    LDI R1,0x00 ; blocktris.c:1124      LDI R1,0
.org 0x18F8
    SHL R0 ; blocktris.c:1125      SHL R0
.org 0x18FA
    RCL R1 ; blocktris.c:1126      RCL R1
.org 0x18FC
    SHL R0 ; blocktris.c:1127      SHL R0
.org 0x18FE
    RCL R1 ; blocktris.c:1128      RCL R1
.org 0x1900
    LDI R1,0x00 ; blocktris.c:1129      LDI R1,0
.org 0x1903
    LDI R1,0x00 ; blocktris.c:1130      LDI R1,0
.org 0x1906
    STXI [RP3+4],R0 ; blocktris.c:1131      STXI [RP3+4],R0
.org 0x1909
    LDI16 RP0,0x0000 ; blocktris.c:1132      LDI16 RP0,0x0000
.org 0x190D
    LDI R1,0x00 ; blocktris.c:1133      LDI R1,0
.org 0x1910
    STXI [RP3+3],R0 ; blocktris.c:1134      STXI [RP3+3],R0
.org 0x1913
    LDXI R0,[RP3+3] ; blocktris.c:1136      LDXI R0,[RP3+3]
.org 0x1916
    LDI R1,0x00 ; blocktris.c:1137      LDI R1,0
.org 0x1919
    LDI16 RP1,0x0004 ; blocktris.c:1138      LDI16 RP1,0x0004
.org 0x191D
    CMP16 RP0,RP1 ; blocktris.c:1139      CMP16 RP0,RP1
.org 0x191F
    BLT +3 ; blocktris.c:1140      BLT +3
.org 0x1921
    JMP 0x19A2 ; blocktris.c:1141      JMP L_116
.org 0x1924
    LDI16 RP0,0x0000 ; blocktris.c:1142      LDI16 RP0,0x0000
.org 0x1928
    LDI R1,0x00 ; blocktris.c:1143      LDI R1,0
.org 0x192B
    STXI [RP3+5],R0 ; blocktris.c:1144      STXI [RP3+5],R0
.org 0x192E
    LDXI R0,[RP3+4] ; blocktris.c:1145      LDXI R0,[RP3+4]
.org 0x1931
    LDI R1,0x00 ; blocktris.c:1146      LDI R1,0
.org 0x1934
    ANDI R0,0x80 ; blocktris.c:1147      ANDI R0,128
.org 0x1937
    LDI R1,0x00 ; blocktris.c:1148      LDI R1,0
.org 0x193A
    OR R0,R1 ; blocktris.c:1149      OR R0,R1
.org 0x193C
    BEQ +10 ; blocktris.c:1150      BEQ L_118
.org 0x193E
    LDI16 RP0,0x00F0 ; blocktris.c:1152      LDI16 RP0,0x00F0
.org 0x1942
    LDI R1,0x00 ; blocktris.c:1153      LDI R1,0
.org 0x1945
    STXI [RP3+5],R0 ; blocktris.c:1154      STXI [RP3+5],R0
.org 0x1948
    LDXI R0,[RP3+4] ; blocktris.c:1156      LDXI R0,[RP3+4]
.org 0x194B
    LDI R1,0x00 ; blocktris.c:1157      LDI R1,0
.org 0x194E
    ANDI R0,0x40 ; blocktris.c:1158      ANDI R0,64
.org 0x1951
    LDI R1,0x00 ; blocktris.c:1159      LDI R1,0
.org 0x1954
    OR R0,R1 ; blocktris.c:1160      OR R0,R1
.org 0x1956
    BEQ +15 ; blocktris.c:1161      BEQ L_120
.org 0x1958
    LDXI R0,[RP3+5] ; blocktris.c:1163      LDXI R0,[RP3+5]
.org 0x195B
    LDI R1,0x00 ; blocktris.c:1164      LDI R1,0
.org 0x195E
    ORI R0,0x0F ; blocktris.c:1165      ORI R0,15
.org 0x1961
    LDI R1,0x00 ; blocktris.c:1166      LDI R1,0
.org 0x1964
    STXI [RP3+5],R0 ; blocktris.c:1167      STXI [RP3+5],R0
.org 0x1967
    LDI16 RP0,0xF106 ; blocktris.c:1169      LDI16 RP0,0xF106
.org 0x196B
    PUSH16 RP0 ; blocktris.c:1170      PUSH16 RP0
.org 0x196D
    LDXI R0,[RP3+5] ; blocktris.c:1171      LDXI R0,[RP3+5]
.org 0x1970
    LDI R1,0x00 ; blocktris.c:1172      LDI R1,0
.org 0x1973
    LDI R1,0x00 ; blocktris.c:1173      LDI R1,0
.org 0x1976
    POP16 RP1 ; blocktris.c:1174      POP16 RP1
.org 0x1978
    STX [RP1],R0 ; blocktris.c:1175      STX [RP1],R0
.org 0x197A
    LDXI R0,[RP3+4] ; blocktris.c:1176      LDXI R0,[RP3+4]
.org 0x197D
    LDI R1,0x00 ; blocktris.c:1177      LDI R1,0
.org 0x1980
    SHL R0 ; blocktris.c:1178      SHL R0
.org 0x1982
    RCL R1 ; blocktris.c:1179      RCL R1
.org 0x1984
    SHL R0 ; blocktris.c:1180      SHL R0
.org 0x1986
    RCL R1 ; blocktris.c:1181      RCL R1
.org 0x1988
    LDI R1,0x00 ; blocktris.c:1182      LDI R1,0
.org 0x198B
    LDI R1,0x00 ; blocktris.c:1183      LDI R1,0
.org 0x198E
    STXI [RP3+4],R0 ; blocktris.c:1184      STXI [RP3+4],R0
.org 0x1991
    LDXI R0,[RP3+3] ; blocktris.c:1187      LDXI R0,[RP3+3]
.org 0x1994
    LDI R1,0x00 ; blocktris.c:1188      LDI R1,0
.org 0x1997
    INC16 RP0 ; blocktris.c:1189      INC16 RP0
.org 0x1999
    LDI R1,0x00 ; blocktris.c:1190      LDI R1,0
.org 0x199C
    STXI [RP3+3],R0 ; blocktris.c:1191      STXI [RP3+3],R0
.org 0x199F
    JMP 0x1913 ; blocktris.c:1192      JMP L_114
.org 0x19A2
    LDXI R0,[RP3+2] ; blocktris.c:1197      LDXI R0,[RP3+2]
.org 0x19A5
    LDI R1,0x00 ; blocktris.c:1198      LDI R1,0
.org 0x19A8
    INC16 RP0 ; blocktris.c:1199      INC16 RP0
.org 0x19AA
    LDI R1,0x00 ; blocktris.c:1200      LDI R1,0
.org 0x19AD
    STXI [RP3+2],R0 ; blocktris.c:1201      STXI [RP3+2],R0
.org 0x19B0
    JMP 0x18A6 ; blocktris.c:1202      JMP L_107
.org 0x19B3
    LDXI R0,[RP3+0] ; blocktris.c:1206      LDXI R0,[RP3+0]
.org 0x19B6
    LDI R1,0x00 ; blocktris.c:1207      LDI R1,0
.org 0x19B9
    INC16 RP0 ; blocktris.c:1208      INC16 RP0
.org 0x19BB
    LDI R1,0x00 ; blocktris.c:1209      LDI R1,0
.org 0x19BE
    STXI [RP3+0],R0 ; blocktris.c:1210      STXI [RP3+0],R0
.org 0x19C1
    JMP 0x188B ; blocktris.c:1211      JMP L_103
.org 0x19C4
    LDI16 RP0,0x0000 ; blocktris.c:1215      LDI16 RP0,0
.org 0x19C8
    LDI16 RP1,0x0009 ; blocktris.c:1217      LDI16 RP1,9
.org 0x19CC
    ADD16 RP3,RP1 ; blocktris.c:1218      ADD16 RP3,RP1
.org 0x19CE
    RET ; blocktris.c:1219      RET
.org 0x19CF
    LDI16 RP1,0x000C ; blocktris.c:1223      LDI16 RP1,12
.org 0x19D3
    SUB16 RP3,RP1 ; blocktris.c:1224      SUB16 RP3,RP1
.org 0x19D5
    LDI16 RP1,0xA000 ; blocktris.c:1225      LDI16 RP1,0xA000
.org 0x19D9
    CMP16 RP3,RP1 ; blocktris.c:1226      CMP16 RP3,RP1
.org 0x19DB
    BHS +3 ; blocktris.c:1227      BHS +3
.org 0x19DD
    JMP 0x3A62 ; blocktris.c:1228      JMP __frame_fault
.org 0x19E0
    LDS16 RP0,[SP+6] ; blocktris.c:1229      LDS16 RP0,[SP+6]
.org 0x19E3
    STXI [RP3+0],R0 ; blocktris.c:1230      STXI [RP3+0],R0
.org 0x19E6
    LDS16 RP0,[SP+4] ; blocktris.c:1231      LDS16 RP0,[SP+4]
.org 0x19E9
    STXI [RP3+1],R0 ; blocktris.c:1232      STXI [RP3+1],R0
.org 0x19EC
    LDS16 RP0,[SP+2] ; blocktris.c:1233      LDS16 RP0,[SP+2]
.org 0x19EF
    STXI16 [RP3+2],RP0 ; blocktris.c:1234      STXI16 [RP3+2],RP0
.org 0x19F2
    LDI16 RP0,0x0000 ; blocktris.c:1237      LDI16 RP0,0x0000
.org 0x19F6
    LDI R1,0x00 ; blocktris.c:1238      LDI R1,0
.org 0x19F9
    STXI [RP3+4],R0 ; blocktris.c:1239      STXI [RP3+4],R0
.org 0x19FC
    LDXI R0,[RP3+4] ; blocktris.c:1241      LDXI R0,[RP3+4]
.org 0x19FF
    LDI R1,0x00 ; blocktris.c:1242      LDI R1,0
.org 0x1A02
    LDI16 RP1,0x0005 ; blocktris.c:1243      LDI16 RP1,0x0005
.org 0x1A06
    CMP16 RP0,RP1 ; blocktris.c:1244      CMP16 RP0,RP1
.org 0x1A08
    BGE +105 ; blocktris.c:1245      BGE L_129
.org 0x1A0A
    LDXI R0,[RP3+0] ; blocktris.c:1247      LDXI R0,[RP3+0]
.org 0x1A0D
    LDI R1,0x00 ; blocktris.c:1248      LDI R1,0
.org 0x1A10
    LDI16 RP1,0x0004 ; blocktris.c:1249      LDI16 RP1,0x0004
.org 0x1A14
    ADD16 RP0,RP1 ; blocktris.c:1250      ADD16 RP0,RP1
.org 0x1A16
    LDXI R2,[RP3+4] ; blocktris.c:1251      LDXI R2,[RP3+4]
.org 0x1A19
    LDI R3,0x00 ; blocktris.c:1252      LDI R3,0
.org 0x1A1C
    SUB16 RP0,RP1 ; blocktris.c:1253      SUB16 RP0,RP1
.org 0x1A1E
    LDI R1,0x00 ; blocktris.c:1254      LDI R1,0
.org 0x1A21
    LDI R1,0x00 ; blocktris.c:1255      LDI R1,0
.org 0x1A24
    PUSH16 RP0 ; blocktris.c:1256      PUSH16 RP0
.org 0x1A26
    LDXI R0,[RP3+1] ; blocktris.c:1257      LDXI R0,[RP3+1]
.org 0x1A29
    LDI R1,0x00 ; blocktris.c:1258      LDI R1,0
.org 0x1A2C
    LDI R1,0x00 ; blocktris.c:1259      LDI R1,0
.org 0x1A2F
    PUSH16 RP0 ; blocktris.c:1260      PUSH16 RP0
.org 0x1A31
    LDI16 RP0,0x003A ; blocktris.c:1261      LDI16 RP0,0x003A
.org 0x1A35
    PUSH16 RP0 ; blocktris.c:1262      PUSH16 RP0
.org 0x1A37
    LDXI16 RP0,[RP3+2] ; blocktris.c:1263      LDXI16 RP0,[RP3+2]
.org 0x1A3A
    LDI16 RP1,0x000A ; blocktris.c:1264      LDI16 RP1,0x000A
.org 0x1A3E
    CALL 0x3A9F ; blocktris.c:1265      CALL __udiv
.org 0x1A41
    MOV16 RP0,RP2 ; blocktris.c:1266      MOV16 RP0,RP2
.org 0x1A43
    MOV16 RP1,RP0 ; blocktris.c:1267      MOV16 RP1,RP0
.org 0x1A45
    POP16 RP0 ; blocktris.c:1268      POP16 RP0
.org 0x1A47
    ADD16 RP0,RP1 ; blocktris.c:1269      ADD16 RP0,RP1
.org 0x1A49
    LDI R1,0x00 ; blocktris.c:1270      LDI R1,0
.org 0x1A4C
    LDI R1,0x00 ; blocktris.c:1271      LDI R1,0
.org 0x1A4F
    PUSH16 RP0 ; blocktris.c:1272      PUSH16 RP0
.org 0x1A51
    CALL 0x1625 ; blocktris.c:1273      CALL c_707574
.org 0x1A54
    ADJSP +6 ; blocktris.c:1274      ADJSP +6
.org 0x1A56
    LDXI16 RP0,[RP3+2] ; blocktris.c:1275      LDXI16 RP0,[RP3+2]
.org 0x1A59
    LDI16 RP1,0x000A ; blocktris.c:1276      LDI16 RP1,0x000A
.org 0x1A5D
    CALL 0x3A9F ; blocktris.c:1277      CALL __udiv
.org 0x1A60
    STXI16 [RP3+2],RP0 ; blocktris.c:1278      STXI16 [RP3+2],RP0
.org 0x1A63
    LDXI R0,[RP3+4] ; blocktris.c:1281      LDXI R0,[RP3+4]
.org 0x1A66
    LDI R1,0x00 ; blocktris.c:1282      LDI R1,0
.org 0x1A69
    INC16 RP0 ; blocktris.c:1283      INC16 RP0
.org 0x1A6B
    LDI R1,0x00 ; blocktris.c:1284      LDI R1,0
.org 0x1A6E
    STXI [RP3+4],R0 ; blocktris.c:1285      STXI [RP3+4],R0
.org 0x1A71
    JR -119 ; blocktris.c:1286      JR L_127
.org 0x1A73
    LDI16 RP0,0x0000 ; blocktris.c:1290      LDI16 RP0,0
.org 0x1A77
    LDI16 RP1,0x000C ; blocktris.c:1292      LDI16 RP1,12
.org 0x1A7B
    ADD16 RP3,RP1 ; blocktris.c:1293      ADD16 RP3,RP1
.org 0x1A7D
    RET ; blocktris.c:1294      RET
.org 0x1A7E
    LDI16 RP1,0x0008 ; blocktris.c:1298      LDI16 RP1,8
.org 0x1A82
    SUB16 RP3,RP1 ; blocktris.c:1299      SUB16 RP3,RP1
.org 0x1A84
    LDI16 RP1,0xA000 ; blocktris.c:1300      LDI16 RP1,0xA000
.org 0x1A88
    CMP16 RP3,RP1 ; blocktris.c:1301      CMP16 RP3,RP1
.org 0x1A8A
    BHS +3 ; blocktris.c:1302      BHS +3
.org 0x1A8C
    JMP 0x3A62 ; blocktris.c:1303      JMP __frame_fault
.org 0x1A8F
    LDI16 RP0,0x0000 ; blocktris.c:1306      LDI16 RP0,0x0000
.org 0x1A93
    LDI R1,0x00 ; blocktris.c:1307      LDI R1,0
.org 0x1A96
    STXI [RP3+0],R0 ; blocktris.c:1308      STXI [RP3+0],R0
.org 0x1A99
    LDXI R0,[RP3+0] ; blocktris.c:1310      LDXI R0,[RP3+0]
.org 0x1A9C
    LDI R1,0x00 ; blocktris.c:1311      LDI R1,0
.org 0x1A9F
    LDI16 RP1,0x0008 ; blocktris.c:1312      LDI16 RP1,0x0008
.org 0x1AA3
    CMP16 RP0,RP1 ; blocktris.c:1313      CMP16 RP0,RP1
.org 0x1AA5
    BGE +32 ; blocktris.c:1314      BGE L_138
.org 0x1AA7
    LDXI R0,[RP3+0] ; blocktris.c:1316      LDXI R0,[RP3+0]
.org 0x1AAA
    LDI R1,0x00 ; blocktris.c:1317      LDI R1,0
.org 0x1AAD
    LDI R1,0x00 ; blocktris.c:1318      LDI R1,0
.org 0x1AB0
    PUSH16 RP0 ; blocktris.c:1319      PUSH16 RP0
.org 0x1AB2
    CALL 0x14F5 ; blocktris.c:1320      CALL c_6B696C6C5F766F696365
.org 0x1AB5
    ADJSP +2 ; blocktris.c:1321      ADJSP +2
.org 0x1AB7
    LDXI R0,[RP3+0] ; blocktris.c:1323      LDXI R0,[RP3+0]
.org 0x1ABA
    LDI R1,0x00 ; blocktris.c:1324      LDI R1,0
.org 0x1ABD
    INC16 RP0 ; blocktris.c:1325      INC16 RP0
.org 0x1ABF
    LDI R1,0x00 ; blocktris.c:1326      LDI R1,0
.org 0x1AC2
    STXI [RP3+0],R0 ; blocktris.c:1327      STXI [RP3+0],R0
.org 0x1AC5
    JR -46 ; blocktris.c:1328      JR L_136
.org 0x1AC7
    LDI16 RP0,0x0000 ; blocktris.c:1331      LDI16 RP0,0x0000
.org 0x1ACB
    LDI R1,0x00 ; blocktris.c:1332      LDI R1,0
.org 0x1ACE
    ST [0x850D],R0 ; blocktris.c:1333      ST [c_6678+0],R0
.org 0x1AD2
    LDI16 RP0,0x0000 ; blocktris.c:1335      LDI16 RP0,0
.org 0x1AD6
    LDI16 RP1,0x0008 ; blocktris.c:1337      LDI16 RP1,8
.org 0x1ADA
    ADD16 RP3,RP1 ; blocktris.c:1338      ADD16 RP3,RP1
.org 0x1ADC
    RET ; blocktris.c:1339      RET
.org 0x1ADD
    LDI16 RP1,0x000A ; blocktris.c:1343      LDI16 RP1,10
.org 0x1AE1
    SUB16 RP3,RP1 ; blocktris.c:1344      SUB16 RP3,RP1
.org 0x1AE3
    LDI16 RP1,0xA000 ; blocktris.c:1345      LDI16 RP1,0xA000
.org 0x1AE7
    CMP16 RP3,RP1 ; blocktris.c:1346      CMP16 RP3,RP1
.org 0x1AE9
    BHS +3 ; blocktris.c:1347      BHS +3
.org 0x1AEB
    JMP 0x3A62 ; blocktris.c:1348      JMP __frame_fault
.org 0x1AEE
    LDS16 RP0,[SP+2] ; blocktris.c:1349      LDS16 RP0,[SP+2]
.org 0x1AF1
    STXI [RP3+0],R0 ; blocktris.c:1350      STXI [RP3+0],R0
.org 0x1AF4
    LDXI R0,[RP3+0] ; blocktris.c:1352      LDXI R0,[RP3+0]
.org 0x1AF7
    LDI R1,0x00 ; blocktris.c:1353      LDI R1,0
.org 0x1AFA
    LDI R1,0x00 ; blocktris.c:1354      LDI R1,0
.org 0x1AFD
    ST [0x850E],R0 ; blocktris.c:1355      ST [c_66785F6B696E64+0],R0
.org 0x1B01
    LDI16 RP0,0x0005 ; blocktris.c:1356      LDI16 RP0,0x0005
.org 0x1B05
    LDI R1,0x00 ; blocktris.c:1357      LDI R1,0
.org 0x1B08
    ST [0x850D],R0 ; blocktris.c:1358      ST [c_6678+0],R0
.org 0x1B0C
    LDI16 RP0,0x0003 ; blocktris.c:1359      LDI16 RP0,0x0003
.org 0x1B10
    LDI R1,0x00 ; blocktris.c:1360      LDI R1,0
.org 0x1B13
    PUSH16 RP0 ; blocktris.c:1361      PUSH16 RP0
.org 0x1B15
    CALL 0x14F5 ; blocktris.c:1362      CALL c_6B696C6C5F766F696365
.org 0x1B18
    ADJSP +2 ; blocktris.c:1363      ADJSP +2
.org 0x1B1A
    LDI16 RP0,0x0003 ; blocktris.c:1364      LDI16 RP0,0x0003
.org 0x1B1E
    LDI R1,0x00 ; blocktris.c:1365      LDI R1,0
.org 0x1B21
    PUSH16 RP0 ; blocktris.c:1366      PUSH16 RP0
.org 0x1B23
    LDXI R0,[RP3+0] ; blocktris.c:1367      LDXI R0,[RP3+0]
.org 0x1B26
    LDI R1,0x00 ; blocktris.c:1368      LDI R1,0
.org 0x1B29
    LDI16 RP1,0x0003 ; blocktris.c:1369      LDI16 RP1,0x0003
.org 0x1B2D
    CMP16 RP0,RP1 ; blocktris.c:1370      CMP16 RP0,RP1
.org 0x1B2F
    BNE +6 ; blocktris.c:1371      BNE L_142
.org 0x1B31
    LDI16 RP0,0x002B ; blocktris.c:1373      LDI16 RP0,0x002B
.org 0x1B35
    JR +44 ; blocktris.c:1374      JR L_143
.org 0x1B37
    LDXI R0,[RP3+0] ; blocktris.c:1376      LDXI R0,[RP3+0]
.org 0x1B3A
    LDI R1,0x00 ; blocktris.c:1377      LDI R1,0
.org 0x1B3D
    LDI16 RP1,0x0002 ; blocktris.c:1378      LDI16 RP1,0x0002
.org 0x1B41
    CMP16 RP0,RP1 ; blocktris.c:1379      CMP16 RP0,RP1
.org 0x1B43
    BNE +6 ; blocktris.c:1380      BNE L_144
.org 0x1B45
    LDI16 RP0,0x0019 ; blocktris.c:1382      LDI16 RP0,0x0019
.org 0x1B49
    JR +24 ; blocktris.c:1383      JR L_145
.org 0x1B4B
    LDXI R0,[RP3+0] ; blocktris.c:1385      LDXI R0,[RP3+0]
.org 0x1B4E
    LDI R1,0x00 ; blocktris.c:1386      LDI R1,0
.org 0x1B51
    LDI16 RP1,0x0001 ; blocktris.c:1387      LDI16 RP1,0x0001
.org 0x1B55
    CMP16 RP0,RP1 ; blocktris.c:1388      CMP16 RP0,RP1
.org 0x1B57
    BNE +6 ; blocktris.c:1389      BNE L_146
.org 0x1B59
    LDI16 RP0,0x0023 ; blocktris.c:1391      LDI16 RP0,0x0023
.org 0x1B5D
    JR +4 ; blocktris.c:1392      JR L_147
.org 0x1B5F
    LDI16 RP0,0x0012 ; blocktris.c:1394      LDI16 RP0,0x0012
.org 0x1B63
    LDI R1,0x00 ; blocktris.c:1398      LDI R1,0
.org 0x1B66
    LDI R1,0x00 ; blocktris.c:1399      LDI R1,0
.org 0x1B69
    PUSH16 RP0 ; blocktris.c:1400      PUSH16 RP0
.org 0x1B6B
    CALL 0x153B ; blocktris.c:1401      CALL c_7468656D655F6E6F7465
.org 0x1B6E
    ADJSP +4 ; blocktris.c:1402      ADJSP +4
.org 0x1B70
    LDI16 RP0,0x0000 ; blocktris.c:1404      LDI16 RP0,0
.org 0x1B74
    LDI16 RP1,0x000A ; blocktris.c:1406      LDI16 RP1,10
.org 0x1B78
    ADD16 RP3,RP1 ; blocktris.c:1407      ADD16 RP3,RP1
.org 0x1B7A
    RET ; blocktris.c:1408      RET
.org 0x1B7B
    LDI16 RP1,0x000C ; blocktris.c:1412      LDI16 RP1,12
.org 0x1B7F
    SUB16 RP3,RP1 ; blocktris.c:1413      SUB16 RP3,RP1
.org 0x1B81
    LDI16 RP1,0xA000 ; blocktris.c:1414      LDI16 RP1,0xA000
.org 0x1B85
    CMP16 RP3,RP1 ; blocktris.c:1415      CMP16 RP3,RP1
.org 0x1B87
    BHS +3 ; blocktris.c:1416      BHS +3
.org 0x1B89
    JMP 0x3A62 ; blocktris.c:1417      JMP __frame_fault
.org 0x1B8C
    LDI16 RP0,0x0002 ; blocktris.c:1419      LDI16 RP0,0x0002
.org 0x1B90
    LDI R1,0x00 ; blocktris.c:1420      LDI R1,0
.org 0x1B93
    ST [0x8508],R0 ; blocktris.c:1421      ST [c_7374617465+0],R0
.org 0x1B97
    CALL 0x1A7E ; blocktris.c:1422      CALL c_73696C656E6365
.org 0x1B9A
    LDI16 RP0,0x0000 ; blocktris.c:1423      LDI16 RP0,0x0000
.org 0x1B9E
    LDI R1,0x00 ; blocktris.c:1424      LDI R1,0
.org 0x1BA1
    ST [0x853C],R0 ; blocktris.c:1425      ST [c_656E645F73746570+0],R0
.org 0x1BA5
    LDI16 RP0,0x0000 ; blocktris.c:1426      LDI16 RP0,0x0000
.org 0x1BA9
    LDI R1,0x00 ; blocktris.c:1427      LDI R1,0
.org 0x1BAC
    ST [0x853D],R0 ; blocktris.c:1428      ST [c_656E645F636C6F636B+0],R0
.org 0x1BB0
    LDI16 RP0,0x0017 ; blocktris.c:1429      LDI16 RP0,0x0017
.org 0x1BB4
    LDI R1,0x00 ; blocktris.c:1430      LDI R1,0
.org 0x1BB7
    PUSH16 RP0 ; blocktris.c:1431      PUSH16 RP0
.org 0x1BB9
    LDI16 RP0,0x001B ; blocktris.c:1432      LDI16 RP0,0x001B
.org 0x1BBD
    LDI R1,0x00 ; blocktris.c:1433      LDI R1,0
.org 0x1BC0
    PUSH16 RP0 ; blocktris.c:1434      PUSH16 RP0
.org 0x1BC2
    LDI16 RP0,0x3ADB ; blocktris.c:1435      LDI16 RP0,str_0
.org 0x1BC6
    PUSH16 RP0 ; blocktris.c:1436      PUSH16 RP0
.org 0x1BC8
    CALL 0x1308 ; blocktris.c:1437      CALL c_746578745F6174
.org 0x1BCB
    ADJSP +6 ; blocktris.c:1438      ADJSP +6
.org 0x1BCD
    LDI16 RP0,0x0005 ; blocktris.c:1439      LDI16 RP0,0x0005
.org 0x1BD1
    LDI R1,0x00 ; blocktris.c:1440      LDI R1,0
.org 0x1BD4
    PUSH16 RP0 ; blocktris.c:1441      PUSH16 RP0
.org 0x1BD6
    LDI16 RP0,0x001C ; blocktris.c:1442      LDI16 RP0,0x001C
.org 0x1BDA
    LDI R1,0x00 ; blocktris.c:1443      LDI R1,0
.org 0x1BDD
    PUSH16 RP0 ; blocktris.c:1444      PUSH16 RP0
.org 0x1BDF
    LDI16 RP0,0x3AE5 ; blocktris.c:1445      LDI16 RP0,str_1
.org 0x1BE3
    PUSH16 RP0 ; blocktris.c:1446      PUSH16 RP0
.org 0x1BE5
    CALL 0x1308 ; blocktris.c:1447      CALL c_746578745F6174
.org 0x1BE8
    ADJSP +6 ; blocktris.c:1448      ADJSP +6
.org 0x1BEA
    LDI16 RP0,0x0000 ; blocktris.c:1450      LDI16 RP0,0
.org 0x1BEE
    LDI16 RP1,0x000C ; blocktris.c:1452      LDI16 RP1,12
.org 0x1BF2
    ADD16 RP3,RP1 ; blocktris.c:1453      ADD16 RP3,RP1
.org 0x1BF4
    RET ; blocktris.c:1454      RET
.org 0x1BF5
    LDI16 RP1,0x000A ; blocktris.c:1458      LDI16 RP1,10
.org 0x1BF9
    SUB16 RP3,RP1 ; blocktris.c:1459      SUB16 RP3,RP1
.org 0x1BFB
    LDI16 RP1,0xA000 ; blocktris.c:1460      LDI16 RP1,0xA000
.org 0x1BFF
    CMP16 RP3,RP1 ; blocktris.c:1461      CMP16 RP3,RP1
.org 0x1C01
    BHS +3 ; blocktris.c:1462      BHS +3
.org 0x1C03
    JMP 0x3A62 ; blocktris.c:1463      JMP __frame_fault
.org 0x1C06
    LD R0,[0x853C] ; blocktris.c:1465      LD R0,[c_656E645F73746570]
.org 0x1C0A
    LDI R1,0x00 ; blocktris.c:1466      LDI R1,0
.org 0x1C0D
    LDI16 RP1,0x0018 ; blocktris.c:1467      LDI16 RP1,0x0018
.org 0x1C11
    CMP16 RP0,RP1 ; blocktris.c:1468      CMP16 RP0,RP1
.org 0x1C13
    BLT +7 ; blocktris.c:1469      BLT L_154
.org 0x1C15
    LDI16 RP0,0x0000 ; blocktris.c:1471      LDI16 RP0,0
.org 0x1C19
    JMP 0x1CDE ; blocktris.c:1472      JMP L_151
.org 0x1C1C
    LD R0,[0x853D] ; blocktris.c:1474      LD R0,[c_656E645F636C6F636B]
.org 0x1C20
    LDI R1,0x00 ; blocktris.c:1475      LDI R1,0
.org 0x1C23
    OR R0,R1 ; blocktris.c:1476      OR R0,R1
.org 0x1C25
    BEQ +23 ; blocktris.c:1477      BEQ L_156
.org 0x1C27
    LD R0,[0x853D] ; blocktris.c:1479      LD R0,[c_656E645F636C6F636B]
.org 0x1C2B
    LDI R1,0x00 ; blocktris.c:1480      LDI R1,0
.org 0x1C2E
    DEC16 RP0 ; blocktris.c:1481      DEC16 RP0
.org 0x1C30
    LDI R1,0x00 ; blocktris.c:1482      LDI R1,0
.org 0x1C33
    ST [0x853D],R0 ; blocktris.c:1483      ST [c_656E645F636C6F636B+0],R0
.org 0x1C37
    LDI16 RP0,0x0000 ; blocktris.c:1484      LDI16 RP0,0
.org 0x1C3B
    JMP 0x1CDE ; blocktris.c:1485      JMP L_151
.org 0x1C3E
    LDI16 RP0,0x0008 ; blocktris.c:1488      LDI16 RP0,0x0008
.org 0x1C42
    LDI R1,0x00 ; blocktris.c:1489      LDI R1,0
.org 0x1C45
    ST [0x853D],R0 ; blocktris.c:1490      ST [c_656E645F636C6F636B+0],R0
.org 0x1C49
    LDI16 RP0,0x0000 ; blocktris.c:1491      LDI16 RP0,0x0000
.org 0x1C4D
    LDI R1,0x00 ; blocktris.c:1492      LDI R1,0
.org 0x1C50
    PUSH16 RP0 ; blocktris.c:1493      PUSH16 RP0
.org 0x1C52
    LDI16 RP0,0x853E ; blocktris.c:1494      LDI16 RP0,c_656E645F6C656164
.org 0x1C56
    LD R2,[0x853C] ; blocktris.c:1495      LD R2,[c_656E645F73746570]
.org 0x1C5A
    LDI R3,0x00 ; blocktris.c:1496      LDI R3,0
.org 0x1C5D
    ADD16 RP0,RP1 ; blocktris.c:1497      ADD16 RP0,RP1
.org 0x1C5F
    LDX R0,[RP0] ; blocktris.c:1498      LDX R0,[RP0]
.org 0x1C61
    LDI R1,0x00 ; blocktris.c:1499      LDI R1,0
.org 0x1C64
    LDI R1,0x00 ; blocktris.c:1500      LDI R1,0
.org 0x1C67
    PUSH16 RP0 ; blocktris.c:1501      PUSH16 RP0
.org 0x1C69
    CALL 0x153B ; blocktris.c:1502      CALL c_7468656D655F6E6F7465
.org 0x1C6C
    ADJSP +4 ; blocktris.c:1503      ADJSP +4
.org 0x1C6E
    LDI16 RP0,0x0001 ; blocktris.c:1504      LDI16 RP0,0x0001
.org 0x1C72
    LDI R1,0x00 ; blocktris.c:1505      LDI R1,0
.org 0x1C75
    PUSH16 RP0 ; blocktris.c:1506      PUSH16 RP0
.org 0x1C77
    LDI16 RP0,0x8556 ; blocktris.c:1507      LDI16 RP0,c_656E645F62617373
.org 0x1C7B
    LD R2,[0x853C] ; blocktris.c:1508      LD R2,[c_656E645F73746570]
.org 0x1C7F
    LDI R3,0x00 ; blocktris.c:1509      LDI R3,0
.org 0x1C82
    ADD16 RP0,RP1 ; blocktris.c:1510      ADD16 RP0,RP1
.org 0x1C84
    LDX R0,[RP0] ; blocktris.c:1511      LDX R0,[RP0]
.org 0x1C86
    LDI R1,0x00 ; blocktris.c:1512      LDI R1,0
.org 0x1C89
    LDI R1,0x00 ; blocktris.c:1513      LDI R1,0
.org 0x1C8C
    PUSH16 RP0 ; blocktris.c:1514      PUSH16 RP0
.org 0x1C8E
    CALL 0x153B ; blocktris.c:1515      CALL c_7468656D655F6E6F7465
.org 0x1C91
    ADJSP +4 ; blocktris.c:1516      ADJSP +4
.org 0x1C93
    LDI16 RP0,0x0002 ; blocktris.c:1517      LDI16 RP0,0x0002
.org 0x1C97
    LDI R1,0x00 ; blocktris.c:1518      LDI R1,0
.org 0x1C9A
    PUSH16 RP0 ; blocktris.c:1519      PUSH16 RP0
.org 0x1C9C
    LDI16 RP0,0x856E ; blocktris.c:1520      LDI16 RP0,c_656E645F617270
.org 0x1CA0
    LD R2,[0x853C] ; blocktris.c:1521      LD R2,[c_656E645F73746570]
.org 0x1CA4
    LDI R3,0x00 ; blocktris.c:1522      LDI R3,0
.org 0x1CA7
    ADD16 RP0,RP1 ; blocktris.c:1523      ADD16 RP0,RP1
.org 0x1CA9
    LDX R0,[RP0] ; blocktris.c:1524      LDX R0,[RP0]
.org 0x1CAB
    LDI R1,0x00 ; blocktris.c:1525      LDI R1,0
.org 0x1CAE
    LDI R1,0x00 ; blocktris.c:1526      LDI R1,0
.org 0x1CB1
    PUSH16 RP0 ; blocktris.c:1527      PUSH16 RP0
.org 0x1CB3
    CALL 0x153B ; blocktris.c:1528      CALL c_7468656D655F6E6F7465
.org 0x1CB6
    ADJSP +4 ; blocktris.c:1529      ADJSP +4
.org 0x1CB8
    LD R0,[0x853C] ; blocktris.c:1530      LD R0,[c_656E645F73746570]
.org 0x1CBC
    LDI R1,0x00 ; blocktris.c:1531      LDI R1,0
.org 0x1CBF
    INC16 RP0 ; blocktris.c:1532      INC16 RP0
.org 0x1CC1
    LDI R1,0x00 ; blocktris.c:1533      LDI R1,0
.org 0x1CC4
    ST [0x853C],R0 ; blocktris.c:1534      ST [c_656E645F73746570+0],R0
.org 0x1CC8
    LD R0,[0x853C] ; blocktris.c:1535      LD R0,[c_656E645F73746570]
.org 0x1CCC
    LDI R1,0x00 ; blocktris.c:1536      LDI R1,0
.org 0x1CCF
    LDI16 RP1,0x0018 ; blocktris.c:1537      LDI16 RP1,0x0018
.org 0x1CD3
    CMP16 RP0,RP1 ; blocktris.c:1538      CMP16 RP0,RP1
.org 0x1CD5
    BNE +3 ; blocktris.c:1539      BNE L_159
.org 0x1CD7
    CALL 0x1A7E ; blocktris.c:1541      CALL c_73696C656E6365
.org 0x1CDA
    LDI16 RP0,0x0000 ; blocktris.c:1544      LDI16 RP0,0
.org 0x1CDE
    LDI16 RP1,0x000A ; blocktris.c:1546      LDI16 RP1,10
.org 0x1CE2
    ADD16 RP3,RP1 ; blocktris.c:1547      ADD16 RP3,RP1
.org 0x1CE4
    RET ; blocktris.c:1548      RET
.org 0x1CE5
    LDI16 RP1,0x000A ; blocktris.c:1552      LDI16 RP1,10
.org 0x1CE9
    SUB16 RP3,RP1 ; blocktris.c:1553      SUB16 RP3,RP1
.org 0x1CEB
    LDI16 RP1,0xA000 ; blocktris.c:1554      LDI16 RP1,0xA000
.org 0x1CEF
    CMP16 RP3,RP1 ; blocktris.c:1555      CMP16 RP3,RP1
.org 0x1CF1
    BHS +3 ; blocktris.c:1556      BHS +3
.org 0x1CF3
    JMP 0x3A62 ; blocktris.c:1557      JMP __frame_fault
.org 0x1CF6
    LD R0,[0x850D] ; blocktris.c:1559      LD R0,[c_6678]
.org 0x1CFA
    LDI R1,0x00 ; blocktris.c:1560      LDI R1,0
.org 0x1CFD
    OR R0,R1 ; blocktris.c:1561      OR R0,R1
.org 0x1CFF
    BEQ +103 ; blocktris.c:1562      BEQ L_164
.org 0x1D01
    LD R0,[0x850D] ; blocktris.c:1564      LD R0,[c_6678]
.org 0x1D05
    LDI R1,0x00 ; blocktris.c:1565      LDI R1,0
.org 0x1D08
    DEC16 RP0 ; blocktris.c:1566      DEC16 RP0
.org 0x1D0A
    LDI R1,0x00 ; blocktris.c:1567      LDI R1,0
.org 0x1D0D
    ST [0x850D],R0 ; blocktris.c:1568      ST [c_6678+0],R0
.org 0x1D11
    LD R0,[0x850D] ; blocktris.c:1569      LD R0,[c_6678]
.org 0x1D15
    LDI R1,0x00 ; blocktris.c:1570      LDI R1,0
.org 0x1D18
    OR R0,R1 ; blocktris.c:1571      OR R0,R1
.org 0x1D1A
    LDI16 RP0,0x0000 ; blocktris.c:1572      LDI16 RP0,0
.org 0x1D1E
    BNE +2 ; blocktris.c:1573      BNE +2
.org 0x1D20
    INC16 RP0 ; blocktris.c:1574      INC16 RP0
.org 0x1D22
    OR R0,R1 ; blocktris.c:1575      OR R0,R1
.org 0x1D24
    BEQ +16 ; blocktris.c:1576      BEQ L_167
.org 0x1D26
    LDI16 RP0,0x0003 ; blocktris.c:1578      LDI16 RP0,0x0003
.org 0x1D2A
    LDI R1,0x00 ; blocktris.c:1579      LDI R1,0
.org 0x1D2D
    PUSH16 RP0 ; blocktris.c:1580      PUSH16 RP0
.org 0x1D2F
    CALL 0x14F5 ; blocktris.c:1581      CALL c_6B696C6C5F766F696365
.org 0x1D32
    ADJSP +2 ; blocktris.c:1582      ADJSP +2
.org 0x1D34
    JR +50 ; blocktris.c:1583      JR L_168
.org 0x1D36
    LD R0,[0x850E] ; blocktris.c:1585      LD R0,[c_66785F6B696E64]
.org 0x1D3A
    LDI R1,0x00 ; blocktris.c:1586      LDI R1,0
.org 0x1D3D
    LDI16 RP1,0x0003 ; blocktris.c:1587      LDI16 RP1,0x0003
.org 0x1D41
    CMP16 RP0,RP1 ; blocktris.c:1588      CMP16 RP0,RP1
.org 0x1D43
    BNE +35 ; blocktris.c:1589      BNE L_169
.org 0x1D45
    LDI16 RP0,0x0003 ; blocktris.c:1591      LDI16 RP0,0x0003
.org 0x1D49
    LDI R1,0x00 ; blocktris.c:1592      LDI R1,0
.org 0x1D4C
    PUSH16 RP0 ; blocktris.c:1593      PUSH16 RP0
.org 0x1D4E
    LDI16 RP0,0x002B ; blocktris.c:1594      LDI16 RP0,0x002B
.org 0x1D52
    LD R2,[0x850D] ; blocktris.c:1595      LD R2,[c_6678]
.org 0x1D56
    LDI R3,0x00 ; blocktris.c:1596      LDI R3,0
.org 0x1D59
    SUB16 RP0,RP1 ; blocktris.c:1597      SUB16 RP0,RP1
.org 0x1D5B
    LDI R1,0x00 ; blocktris.c:1598      LDI R1,0
.org 0x1D5E
    LDI R1,0x00 ; blocktris.c:1599      LDI R1,0
.org 0x1D61
    PUSH16 RP0 ; blocktris.c:1600      PUSH16 RP0
.org 0x1D63
    CALL 0x153B ; blocktris.c:1601      CALL c_7468656D655F6E6F7465
.org 0x1D66
    ADJSP +4 ; blocktris.c:1602      ADJSP +4
.org 0x1D68
    LD R0,[0x8508] ; blocktris.c:1607      LD R0,[c_7374617465]
.org 0x1D6C
    LDI R1,0x00 ; blocktris.c:1608      LDI R1,0
.org 0x1D6F
    LDI16 RP1,0x0002 ; blocktris.c:1609      LDI16 RP1,0x0002
.org 0x1D73
    CMP16 RP0,RP1 ; blocktris.c:1610      CMP16 RP0,RP1
.org 0x1D75
    BNE +10 ; blocktris.c:1611      BNE L_171
.org 0x1D77
    CALL 0x1BF5 ; blocktris.c:1613      CALL c_656E645F6D75736963
.org 0x1D7A
    LDI16 RP0,0x0000 ; blocktris.c:1614      LDI16 RP0,0
.org 0x1D7E
    JMP 0x1E50 ; blocktris.c:1615      JMP L_161
.org 0x1D81
    LD R0,[0x8508] ; blocktris.c:1618      LD R0,[c_7374617465]
.org 0x1D85
    LDI R1,0x00 ; blocktris.c:1619      LDI R1,0
.org 0x1D88
    LDI16 RP1,0x0003 ; blocktris.c:1620      LDI16 RP1,0x0003
.org 0x1D8C
    CMP16 RP0,RP1 ; blocktris.c:1621      CMP16 RP0,RP1
.org 0x1D8E
    BNE +7 ; blocktris.c:1622      BNE L_174
.org 0x1D90
    LDI16 RP0,0x0000 ; blocktris.c:1624      LDI16 RP0,0
.org 0x1D94
    JMP 0x1E50 ; blocktris.c:1625      JMP L_161
.org 0x1D97
    LD R0,[0x8510] ; blocktris.c:1627      LD R0,[c_6D636C6F636B]
.org 0x1D9B
    LDI R1,0x00 ; blocktris.c:1628      LDI R1,0
.org 0x1D9E
    OR R0,R1 ; blocktris.c:1629      OR R0,R1
.org 0x1DA0
    BEQ +23 ; blocktris.c:1630      BEQ L_176
.org 0x1DA2
    LD R0,[0x8510] ; blocktris.c:1632      LD R0,[c_6D636C6F636B]
.org 0x1DA6
    LDI R1,0x00 ; blocktris.c:1633      LDI R1,0
.org 0x1DA9
    DEC16 RP0 ; blocktris.c:1634      DEC16 RP0
.org 0x1DAB
    LDI R1,0x00 ; blocktris.c:1635      LDI R1,0
.org 0x1DAE
    ST [0x8510],R0 ; blocktris.c:1636      ST [c_6D636C6F636B+0],R0
.org 0x1DB2
    LDI16 RP0,0x0000 ; blocktris.c:1637      LDI16 RP0,0
.org 0x1DB6
    JMP 0x1E50 ; blocktris.c:1638      JMP L_161
.org 0x1DB9
    LDI16 RP0,0x0006 ; blocktris.c:1641      LDI16 RP0,0x0006
.org 0x1DBD
    LDI R1,0x00 ; blocktris.c:1642      LDI R1,0
.org 0x1DC0
    ST [0x8510],R0 ; blocktris.c:1643      ST [c_6D636C6F636B+0],R0
.org 0x1DC4
    LDI16 RP0,0x0000 ; blocktris.c:1644      LDI16 RP0,0x0000
.org 0x1DC8
    LDI R1,0x00 ; blocktris.c:1645      LDI R1,0
.org 0x1DCB
    PUSH16 RP0 ; blocktris.c:1646      PUSH16 RP0
.org 0x1DCD
    LDI16 RP0,0x8282 ; blocktris.c:1647      LDI16 RP0,c_6C656164
.org 0x1DD1
    LD R2,[0x850F] ; blocktris.c:1648      LD R2,[c_73746570]
.org 0x1DD5
    LDI R3,0x00 ; blocktris.c:1649      LDI R3,0
.org 0x1DD8
    ADD16 RP0,RP1 ; blocktris.c:1650      ADD16 RP0,RP1
.org 0x1DDA
    LDX R0,[RP0] ; blocktris.c:1651      LDX R0,[RP0]
.org 0x1DDC
    LDI R1,0x00 ; blocktris.c:1652      LDI R1,0
.org 0x1DDF
    LDI R1,0x00 ; blocktris.c:1653      LDI R1,0
.org 0x1DE2
    PUSH16 RP0 ; blocktris.c:1654      PUSH16 RP0
.org 0x1DE4
    CALL 0x153B ; blocktris.c:1655      CALL c_7468656D655F6E6F7465
.org 0x1DE7
    ADJSP +4 ; blocktris.c:1656      ADJSP +4
.org 0x1DE9
    LDI16 RP0,0x0001 ; blocktris.c:1657      LDI16 RP0,0x0001
.org 0x1DED
    LDI R1,0x00 ; blocktris.c:1658      LDI R1,0
.org 0x1DF0
    PUSH16 RP0 ; blocktris.c:1659      PUSH16 RP0
.org 0x1DF2
    LDI16 RP0,0x8302 ; blocktris.c:1660      LDI16 RP0,c_62617373
.org 0x1DF6
    LD R2,[0x850F] ; blocktris.c:1661      LD R2,[c_73746570]
.org 0x1DFA
    LDI R3,0x00 ; blocktris.c:1662      LDI R3,0
.org 0x1DFD
    ADD16 RP0,RP1 ; blocktris.c:1663      ADD16 RP0,RP1
.org 0x1DFF
    LDX R0,[RP0] ; blocktris.c:1664      LDX R0,[RP0]
.org 0x1E01
    LDI R1,0x00 ; blocktris.c:1665      LDI R1,0
.org 0x1E04
    LDI R1,0x00 ; blocktris.c:1666      LDI R1,0
.org 0x1E07
    PUSH16 RP0 ; blocktris.c:1667      PUSH16 RP0
.org 0x1E09
    CALL 0x153B ; blocktris.c:1668      CALL c_7468656D655F6E6F7465
.org 0x1E0C
    ADJSP +4 ; blocktris.c:1669      ADJSP +4
.org 0x1E0E
    LDI16 RP0,0x0002 ; blocktris.c:1670      LDI16 RP0,0x0002
.org 0x1E12
    LDI R1,0x00 ; blocktris.c:1671      LDI R1,0
.org 0x1E15
    PUSH16 RP0 ; blocktris.c:1672      PUSH16 RP0
.org 0x1E17
    LDI16 RP0,0x8382 ; blocktris.c:1673      LDI16 RP0,c_617270
.org 0x1E1B
    LD R2,[0x850F] ; blocktris.c:1674      LD R2,[c_73746570]
.org 0x1E1F
    LDI R3,0x00 ; blocktris.c:1675      LDI R3,0
.org 0x1E22
    ADD16 RP0,RP1 ; blocktris.c:1676      ADD16 RP0,RP1
.org 0x1E24
    LDX R0,[RP0] ; blocktris.c:1677      LDX R0,[RP0]
.org 0x1E26
    LDI R1,0x00 ; blocktris.c:1678      LDI R1,0
.org 0x1E29
    LDI R1,0x00 ; blocktris.c:1679      LDI R1,0
.org 0x1E2C
    PUSH16 RP0 ; blocktris.c:1680      PUSH16 RP0
.org 0x1E2E
    CALL 0x153B ; blocktris.c:1681      CALL c_7468656D655F6E6F7465
.org 0x1E31
    ADJSP +4 ; blocktris.c:1682      ADJSP +4
.org 0x1E33
    LD R0,[0x850F] ; blocktris.c:1683      LD R0,[c_73746570]
.org 0x1E37
    LDI R1,0x00 ; blocktris.c:1684      LDI R1,0
.org 0x1E3A
    INC16 RP0 ; blocktris.c:1685      INC16 RP0
.org 0x1E3C
    ANDI R0,0x7F ; blocktris.c:1686      ANDI R0,127
.org 0x1E3F
    LDI R1,0x00 ; blocktris.c:1687      LDI R1,0
.org 0x1E42
    LDI R1,0x00 ; blocktris.c:1688      LDI R1,0
.org 0x1E45
    LDI R1,0x00 ; blocktris.c:1689      LDI R1,0
.org 0x1E48
    ST [0x850F],R0 ; blocktris.c:1690      ST [c_73746570+0],R0
.org 0x1E4C
    LDI16 RP0,0x0000 ; blocktris.c:1692      LDI16 RP0,0
.org 0x1E50
    LDI16 RP1,0x000A ; blocktris.c:1694      LDI16 RP1,10
.org 0x1E54
    ADD16 RP3,RP1 ; blocktris.c:1695      ADD16 RP3,RP1
.org 0x1E56
    RET ; blocktris.c:1696      RET
.org 0x1E57
    LDI16 RP1,0x0008 ; blocktris.c:1700      LDI16 RP1,8
.org 0x1E5B
    SUB16 RP3,RP1 ; blocktris.c:1701      SUB16 RP3,RP1
.org 0x1E5D
    LDI16 RP1,0xA000 ; blocktris.c:1702      LDI16 RP1,0xA000
.org 0x1E61
    CMP16 RP3,RP1 ; blocktris.c:1703      CMP16 RP3,RP1
.org 0x1E63
    BHS +3 ; blocktris.c:1704      BHS +3
.org 0x1E65
    JMP 0x3A62 ; blocktris.c:1705      JMP __frame_fault
.org 0x1E68
    LD R0,[0x8511] ; blocktris.c:1707      LD R0,[c_73656564]
.org 0x1E6C
    LDI R1,0x00 ; blocktris.c:1708      LDI R1,0
.org 0x1E6F
    SAR R1 ; blocktris.c:1709      SAR R1
.org 0x1E71
    RCR R0 ; blocktris.c:1710      RCR R0
.org 0x1E73
    PUSH16 RP0 ; blocktris.c:1711      PUSH16 RP0
.org 0x1E75
    LD R0,[0x8511] ; blocktris.c:1712      LD R0,[c_73656564]
.org 0x1E79
    LDI R1,0x00 ; blocktris.c:1713      LDI R1,0
.org 0x1E7C
    ANDI R0,0x01 ; blocktris.c:1714      ANDI R0,1
.org 0x1E7F
    LDI R1,0x00 ; blocktris.c:1715      LDI R1,0
.org 0x1E82
    OR R0,R1 ; blocktris.c:1716      OR R0,R1
.org 0x1E84
    BEQ +6 ; blocktris.c:1717      BEQ L_182
.org 0x1E86
    LDI16 RP0,0x00B8 ; blocktris.c:1719      LDI16 RP0,0x00B8
.org 0x1E8A
    JR +4 ; blocktris.c:1720      JR L_183
.org 0x1E8C
    LDI16 RP0,0x0000 ; blocktris.c:1722      LDI16 RP0,0x0000
.org 0x1E90
    MOV16 RP1,RP0 ; blocktris.c:1724      MOV16 RP1,RP0
.org 0x1E92
    POP16 RP0 ; blocktris.c:1725      POP16 RP0
.org 0x1E94
    XOR R0,R2 ; blocktris.c:1726      XOR R0,R2
.org 0x1E96
    XOR R1,R3 ; blocktris.c:1727      XOR R1,R3
.org 0x1E98
    LDI R1,0x00 ; blocktris.c:1728      LDI R1,0
.org 0x1E9B
    LDI R1,0x00 ; blocktris.c:1729      LDI R1,0
.org 0x1E9E
    ST [0x8511],R0 ; blocktris.c:1730      ST [c_73656564+0],R0
.org 0x1EA2
    LD R0,[0x8511] ; blocktris.c:1731      LD R0,[c_73656564]
.org 0x1EA6
    LDI R1,0x00 ; blocktris.c:1732      LDI R1,0
.org 0x1EA9
    LDI R1,0x00 ; blocktris.c:1733      LDI R1,0
.org 0x1EAC
    JR +4 ; blocktris.c:1734      JR L_179
.org 0x1EAE
    LDI16 RP0,0x0000 ; blocktris.c:1736      LDI16 RP0,0
.org 0x1EB2
    LDI16 RP1,0x0008 ; blocktris.c:1738      LDI16 RP1,8
.org 0x1EB6
    ADD16 RP3,RP1 ; blocktris.c:1739      ADD16 RP3,RP1
.org 0x1EB8
    RET ; blocktris.c:1740      RET
.org 0x1EB9
    LDI16 RP1,0x0008 ; blocktris.c:1744      LDI16 RP1,8
.org 0x1EBD
    SUB16 RP3,RP1 ; blocktris.c:1745      SUB16 RP3,RP1
.org 0x1EBF
    LDI16 RP1,0xA000 ; blocktris.c:1746      LDI16 RP1,0xA000
.org 0x1EC3
    CMP16 RP3,RP1 ; blocktris.c:1747      CMP16 RP3,RP1
.org 0x1EC5
    BHS +3 ; blocktris.c:1748      BHS +3
.org 0x1EC7
    JMP 0x3A62 ; blocktris.c:1749      JMP __frame_fault
.org 0x1ECA
    LD R0,[0x8507] ; blocktris.c:1754      LD R0,[c_6261675F706F73]
.org 0x1ECE
    LDI R1,0x00 ; blocktris.c:1755      LDI R1,0
.org 0x1ED1
    LDI16 RP1,0x0007 ; blocktris.c:1756      LDI16 RP1,0x0007
.org 0x1ED5
    CMP16 RP0,RP1 ; blocktris.c:1757      CMP16 RP0,RP1
.org 0x1ED7
    BGE +3 ; blocktris.c:1758      BGE +3
.org 0x1ED9
    JMP 0x1FCD ; blocktris.c:1759      JMP L_190
.org 0x1EDC
    LDI16 RP0,0x0000 ; blocktris.c:1760      LDI16 RP0,0x0000
.org 0x1EE0
    LDI R1,0x00 ; blocktris.c:1761      LDI R1,0
.org 0x1EE3
    STXI [RP3+0],R0 ; blocktris.c:1762      STXI [RP3+0],R0
.org 0x1EE6
    LDXI R0,[RP3+0] ; blocktris.c:1764      LDXI R0,[RP3+0]
.org 0x1EE9
    LDI R1,0x00 ; blocktris.c:1765      LDI R1,0
.org 0x1EEC
    LDI16 RP1,0x0007 ; blocktris.c:1766      LDI16 RP1,0x0007
.org 0x1EF0
    CMP16 RP0,RP1 ; blocktris.c:1767      CMP16 RP0,RP1
.org 0x1EF2
    BGE +43 ; blocktris.c:1768      BGE L_196
.org 0x1EF4
    LDI16 RP0,0x84CA ; blocktris.c:1770      LDI16 RP0,c_626167
.org 0x1EF8
    LDXI R2,[RP3+0] ; blocktris.c:1771      LDXI R2,[RP3+0]
.org 0x1EFB
    LDI R3,0x00 ; blocktris.c:1772      LDI R3,0
.org 0x1EFE
    ADD16 RP0,RP1 ; blocktris.c:1773      ADD16 RP0,RP1
.org 0x1F00
    PUSH16 RP0 ; blocktris.c:1774      PUSH16 RP0
.org 0x1F02
    LDXI R0,[RP3+0] ; blocktris.c:1775      LDXI R0,[RP3+0]
.org 0x1F05
    LDI R1,0x00 ; blocktris.c:1776      LDI R1,0
.org 0x1F08
    LDI R1,0x00 ; blocktris.c:1777      LDI R1,0
.org 0x1F0B
    POP16 RP1 ; blocktris.c:1778      POP16 RP1
.org 0x1F0D
    STX [RP1],R0 ; blocktris.c:1779      STX [RP1],R0
.org 0x1F0F
    LDXI R0,[RP3+0] ; blocktris.c:1781      LDXI R0,[RP3+0]
.org 0x1F12
    LDI R1,0x00 ; blocktris.c:1782      LDI R1,0
.org 0x1F15
    INC16 RP0 ; blocktris.c:1783      INC16 RP0
.org 0x1F17
    LDI R1,0x00 ; blocktris.c:1784      LDI R1,0
.org 0x1F1A
    STXI [RP3+0],R0 ; blocktris.c:1785      STXI [RP3+0],R0
.org 0x1F1D
    JR -57 ; blocktris.c:1786      JR L_194
.org 0x1F1F
    LDI16 RP0,0x0006 ; blocktris.c:1789      LDI16 RP0,0x0006
.org 0x1F23
    LDI R1,0x00 ; blocktris.c:1790      LDI R1,0
.org 0x1F26
    STXI [RP3+0],R0 ; blocktris.c:1791      STXI [RP3+0],R0
.org 0x1F29
    LDXI R0,[RP3+0] ; blocktris.c:1793      LDXI R0,[RP3+0]
.org 0x1F2C
    LDI R1,0x00 ; blocktris.c:1794      LDI R1,0
.org 0x1F2F
    LDI16 RP1,0x0000 ; blocktris.c:1795      LDI16 RP1,0x0000
.org 0x1F33
    CMP16 RP0,RP1 ; blocktris.c:1796      CMP16 RP0,RP1
.org 0x1F35
    BGT +3 ; blocktris.c:1797      BGT +3
.org 0x1F37
    JMP 0x1FC2 ; blocktris.c:1798      JMP L_200
.org 0x1F3A
    CALL 0x1E57 ; blocktris.c:1799      CALL c_72616E646F6D5F62797465
.org 0x1F3D
    PUSH16 RP0 ; blocktris.c:1800      PUSH16 RP0
.org 0x1F3F
    LDXI R0,[RP3+0] ; blocktris.c:1801      LDXI R0,[RP3+0]
.org 0x1F42
    LDI R1,0x00 ; blocktris.c:1802      LDI R1,0
.org 0x1F45
    INC16 RP0 ; blocktris.c:1803      INC16 RP0
.org 0x1F47
    MOV16 RP1,RP0 ; blocktris.c:1804      MOV16 RP1,RP0
.org 0x1F49
    POP16 RP0 ; blocktris.c:1805      POP16 RP0
.org 0x1F4B
    CALL 0x3A7E ; blocktris.c:1806      CALL __sdiv
.org 0x1F4E
    MOV16 RP0,RP2 ; blocktris.c:1807      MOV16 RP0,RP2
.org 0x1F50
    LDI R1,0x00 ; blocktris.c:1808      LDI R1,0
.org 0x1F53
    LDI R1,0x00 ; blocktris.c:1809      LDI R1,0
.org 0x1F56
    STXI [RP3+1],R0 ; blocktris.c:1810      STXI [RP3+1],R0
.org 0x1F59
    LDI16 RP0,0x84CA ; blocktris.c:1811      LDI16 RP0,c_626167
.org 0x1F5D
    LDXI R2,[RP3+0] ; blocktris.c:1812      LDXI R2,[RP3+0]
.org 0x1F60
    LDI R3,0x00 ; blocktris.c:1813      LDI R3,0
.org 0x1F63
    ADD16 RP0,RP1 ; blocktris.c:1814      ADD16 RP0,RP1
.org 0x1F65
    LDX R0,[RP0] ; blocktris.c:1815      LDX R0,[RP0]
.org 0x1F67
    LDI R1,0x00 ; blocktris.c:1816      LDI R1,0
.org 0x1F6A
    LDI R1,0x00 ; blocktris.c:1817      LDI R1,0
.org 0x1F6D
    STXI [RP3+2],R0 ; blocktris.c:1818      STXI [RP3+2],R0
.org 0x1F70
    LDI16 RP0,0x84CA ; blocktris.c:1819      LDI16 RP0,c_626167
.org 0x1F74
    LDXI R2,[RP3+0] ; blocktris.c:1820      LDXI R2,[RP3+0]
.org 0x1F77
    LDI R3,0x00 ; blocktris.c:1821      LDI R3,0
.org 0x1F7A
    ADD16 RP0,RP1 ; blocktris.c:1822      ADD16 RP0,RP1
.org 0x1F7C
    PUSH16 RP0 ; blocktris.c:1823      PUSH16 RP0
.org 0x1F7E
    LDI16 RP0,0x84CA ; blocktris.c:1824      LDI16 RP0,c_626167
.org 0x1F82
    LDXI R2,[RP3+1] ; blocktris.c:1825      LDXI R2,[RP3+1]
.org 0x1F85
    LDI R3,0x00 ; blocktris.c:1826      LDI R3,0
.org 0x1F88
    ADD16 RP0,RP1 ; blocktris.c:1827      ADD16 RP0,RP1
.org 0x1F8A
    LDX R0,[RP0] ; blocktris.c:1828      LDX R0,[RP0]
.org 0x1F8C
    LDI R1,0x00 ; blocktris.c:1829      LDI R1,0
.org 0x1F8F
    LDI R1,0x00 ; blocktris.c:1830      LDI R1,0
.org 0x1F92
    POP16 RP1 ; blocktris.c:1831      POP16 RP1
.org 0x1F94
    STX [RP1],R0 ; blocktris.c:1832      STX [RP1],R0
.org 0x1F96
    LDI16 RP0,0x84CA ; blocktris.c:1833      LDI16 RP0,c_626167
.org 0x1F9A
    LDXI R2,[RP3+1] ; blocktris.c:1834      LDXI R2,[RP3+1]
.org 0x1F9D
    LDI R3,0x00 ; blocktris.c:1835      LDI R3,0
.org 0x1FA0
    ADD16 RP0,RP1 ; blocktris.c:1836      ADD16 RP0,RP1
.org 0x1FA2
    PUSH16 RP0 ; blocktris.c:1837      PUSH16 RP0
.org 0x1FA4
    LDXI R0,[RP3+2] ; blocktris.c:1838      LDXI R0,[RP3+2]
.org 0x1FA7
    LDI R1,0x00 ; blocktris.c:1839      LDI R1,0
.org 0x1FAA
    LDI R1,0x00 ; blocktris.c:1840      LDI R1,0
.org 0x1FAD
    POP16 RP1 ; blocktris.c:1841      POP16 RP1
.org 0x1FAF
    STX [RP1],R0 ; blocktris.c:1842      STX [RP1],R0
.org 0x1FB1
    LDXI R0,[RP3+0] ; blocktris.c:1845      LDXI R0,[RP3+0]
.org 0x1FB4
    LDI R1,0x00 ; blocktris.c:1846      LDI R1,0
.org 0x1FB7
    DEC16 RP0 ; blocktris.c:1847      DEC16 RP0
.org 0x1FB9
    LDI R1,0x00 ; blocktris.c:1848      LDI R1,0
.org 0x1FBC
    STXI [RP3+0],R0 ; blocktris.c:1849      STXI [RP3+0],R0
.org 0x1FBF
    JMP 0x1F29 ; blocktris.c:1850      JMP L_198
.org 0x1FC2
    LDI16 RP0,0x0000 ; blocktris.c:1853      LDI16 RP0,0x0000
.org 0x1FC6
    LDI R1,0x00 ; blocktris.c:1854      LDI R1,0
.org 0x1FC9
    ST [0x8507],R0 ; blocktris.c:1855      ST [c_6261675F706F73+0],R0
.org 0x1FCD
    LDI16 RP0,0x84CA ; blocktris.c:1858      LDI16 RP0,c_626167
.org 0x1FD1
    PUSH16 RP0 ; blocktris.c:1859      PUSH16 RP0
.org 0x1FD3
    LD R0,[0x8507] ; blocktris.c:1860      LD R0,[c_6261675F706F73]
.org 0x1FD7
    LDI R1,0x00 ; blocktris.c:1861      LDI R1,0
.org 0x1FDA
    MOV16 RP2,RP0 ; blocktris.c:1862      MOV16 RP2,RP0
.org 0x1FDC
    INC16 RP0 ; blocktris.c:1863      INC16 RP0
.org 0x1FDE
    LDI R1,0x00 ; blocktris.c:1864      LDI R1,0
.org 0x1FE1
    ST [0x8507],R0 ; blocktris.c:1865      ST [c_6261675F706F73+0],R0
.org 0x1FE5
    MOV16 RP0,RP2 ; blocktris.c:1866      MOV16 RP0,RP2
.org 0x1FE7
    MOV16 RP1,RP0 ; blocktris.c:1867      MOV16 RP1,RP0
.org 0x1FE9
    POP16 RP0 ; blocktris.c:1868      POP16 RP0
.org 0x1FEB
    ADD16 RP0,RP1 ; blocktris.c:1869      ADD16 RP0,RP1
.org 0x1FED
    LDX R0,[RP0] ; blocktris.c:1870      LDX R0,[RP0]
.org 0x1FEF
    LDI R1,0x00 ; blocktris.c:1871      LDI R1,0
.org 0x1FF2
    LDI R1,0x00 ; blocktris.c:1872      LDI R1,0
.org 0x1FF5
    JR +4 ; blocktris.c:1873      JR L_184
.org 0x1FF7
    LDI16 RP0,0x0000 ; blocktris.c:1875      LDI16 RP0,0
.org 0x1FFB
    LDI16 RP1,0x0008 ; blocktris.c:1877      LDI16 RP1,8
.org 0x1FFF
    ADD16 RP3,RP1 ; blocktris.c:1878      ADD16 RP3,RP1
.org 0x2001
    RET ; blocktris.c:1879      RET
.org 0x2002
    LDI16 RP1,0x0008 ; blocktris.c:1883      LDI16 RP1,8
.org 0x2006
    SUB16 RP3,RP1 ; blocktris.c:1884      SUB16 RP3,RP1
.org 0x2008
    LDI16 RP1,0xA000 ; blocktris.c:1885      LDI16 RP1,0xA000
.org 0x200C
    CMP16 RP3,RP1 ; blocktris.c:1886      CMP16 RP3,RP1
.org 0x200E
    BHS +3 ; blocktris.c:1887      BHS +3
.org 0x2010
    JMP 0x3A62 ; blocktris.c:1888      JMP __frame_fault
.org 0x2013
    LDS16 RP0,[SP+4] ; blocktris.c:1889      LDS16 RP0,[SP+4]
.org 0x2016
    STXI [RP3+0],R0 ; blocktris.c:1890      STXI [RP3+0],R0
.org 0x2019
    LDS16 RP0,[SP+2] ; blocktris.c:1891      LDS16 RP0,[SP+2]
.org 0x201C
    STXI [RP3+1],R0 ; blocktris.c:1892      STXI [RP3+1],R0
.org 0x201F
    LDXI R0,[RP3+0] ; blocktris.c:1894      LDXI R0,[RP3+0]
.org 0x2022
    LDI R1,0x00 ; blocktris.c:1895      LDI R1,0
.org 0x2025
    LDI R2,0x04 ; blocktris.c:1896      LDI R2,4
.org 0x2028
    SHL R0 ; blocktris.c:1898      SHL R0
.org 0x202A
    RCL R1 ; blocktris.c:1899      RCL R1
.org 0x202C
    DEC R2 ; blocktris.c:1900      DEC R2
.org 0x202E
    BNE -8 ; blocktris.c:1901      BNE L_205
.org 0x2030
    PUSH16 RP0 ; blocktris.c:1902      PUSH16 RP0
.org 0x2032
    LDXI R0,[RP3+1] ; blocktris.c:1903      LDXI R0,[RP3+1]
.org 0x2035
    LDI R1,0x00 ; blocktris.c:1904      LDI R1,0
.org 0x2038
    SHL R0 ; blocktris.c:1905      SHL R0
.org 0x203A
    RCL R1 ; blocktris.c:1906      RCL R1
.org 0x203C
    SHL R0 ; blocktris.c:1907      SHL R0
.org 0x203E
    RCL R1 ; blocktris.c:1908      RCL R1
.org 0x2040
    MOV16 RP1,RP0 ; blocktris.c:1909      MOV16 RP1,RP0
.org 0x2042
    POP16 RP0 ; blocktris.c:1910      POP16 RP0
.org 0x2044
    ADD16 RP0,RP1 ; blocktris.c:1911      ADD16 RP0,RP1
.org 0x2046
    LDI R1,0x00 ; blocktris.c:1912      LDI R1,0
.org 0x2049
    LDI R1,0x00 ; blocktris.c:1913      LDI R1,0
.org 0x204C
    JR +4 ; blocktris.c:1914      JR L_202
.org 0x204E
    LDI16 RP0,0x0000 ; blocktris.c:1916      LDI16 RP0,0
.org 0x2052
    LDI16 RP1,0x0008 ; blocktris.c:1918      LDI16 RP1,8
.org 0x2056
    ADD16 RP3,RP1 ; blocktris.c:1919      ADD16 RP3,RP1
.org 0x2058
    RET ; blocktris.c:1920      RET
.org 0x2059
    LDI16 RP1,0x000B ; blocktris.c:1924      LDI16 RP1,11
.org 0x205D
    SUB16 RP3,RP1 ; blocktris.c:1925      SUB16 RP3,RP1
.org 0x205F
    LDI16 RP1,0xA000 ; blocktris.c:1926      LDI16 RP1,0xA000
.org 0x2063
    CMP16 RP3,RP1 ; blocktris.c:1927      CMP16 RP3,RP1
.org 0x2065
    BHS +3 ; blocktris.c:1928      BHS +3
.org 0x2067
    JMP 0x3A62 ; blocktris.c:1929      JMP __frame_fault
.org 0x206A
    LDS16 RP0,[SP+6] ; blocktris.c:1930      LDS16 RP0,[SP+6]
.org 0x206D
    STXI16 [RP3+0],RP0 ; blocktris.c:1931      STXI16 [RP3+0],RP0
.org 0x2070
    LDS16 RP0,[SP+4] ; blocktris.c:1932      LDS16 RP0,[SP+4]
.org 0x2073
    STXI16 [RP3+2],RP0 ; blocktris.c:1933      STXI16 [RP3+2],RP0
.org 0x2076
    LDS16 RP0,[SP+2] ; blocktris.c:1934      LDS16 RP0,[SP+2]
.org 0x2079
    STXI [RP3+4],R0 ; blocktris.c:1935      STXI [RP3+4],R0
.org 0x207C
    LD R0,[0x8504] ; blocktris.c:1941      LD R0,[c_6B696E64]
.org 0x2080
    LDI R1,0x00 ; blocktris.c:1942      LDI R1,0
.org 0x2083
    LDI R1,0x00 ; blocktris.c:1943      LDI R1,0
.org 0x2086
    PUSH16 RP0 ; blocktris.c:1944      PUSH16 RP0
.org 0x2088
    LDXI R0,[RP3+4] ; blocktris.c:1945      LDXI R0,[RP3+4]
.org 0x208B
    LDI R1,0x00 ; blocktris.c:1946      LDI R1,0
.org 0x208E
    LDI R1,0x00 ; blocktris.c:1947      LDI R1,0
.org 0x2091
    PUSH16 RP0 ; blocktris.c:1948      PUSH16 RP0
.org 0x2093
    CALL 0x2002 ; blocktris.c:1949      CALL c_73686170655F62617365
.org 0x2096
    ADJSP +4 ; blocktris.c:1950      ADJSP +4
.org 0x2098
    LDI R1,0x00 ; blocktris.c:1951      LDI R1,0
.org 0x209B
    STXI [RP3+6],R0 ; blocktris.c:1952      STXI [RP3+6],R0
.org 0x209E
    LDI16 RP0,0x0000 ; blocktris.c:1953      LDI16 RP0,0x0000
.org 0x20A2
    LDI R1,0x00 ; blocktris.c:1954      LDI R1,0
.org 0x20A5
    STXI [RP3+5],R0 ; blocktris.c:1955      STXI [RP3+5],R0
.org 0x20A8
    LDXI R0,[RP3+5] ; blocktris.c:1957      LDXI R0,[RP3+5]
.org 0x20AB
    LDI R1,0x00 ; blocktris.c:1958      LDI R1,0
.org 0x20AE
    LDI16 RP1,0x0004 ; blocktris.c:1959      LDI16 RP1,0x0004
.org 0x20B2
    CMP16 RP0,RP1 ; blocktris.c:1960      CMP16 RP0,RP1
.org 0x20B4
    BLT +3 ; blocktris.c:1961      BLT +3
.org 0x20B6
    JMP 0x21C4 ; blocktris.c:1962      JMP L_216
.org 0x20B9
    LDXI16 RP0,[RP3+0] ; blocktris.c:1963      LDXI16 RP0,[RP3+0]
.org 0x20BC
    PUSH16 RP0 ; blocktris.c:1964      PUSH16 RP0
.org 0x20BE
    LDI16 RP0,0x8010 ; blocktris.c:1965      LDI16 RP0,c_73686170655F78
.org 0x20C2
    LDXI R2,[RP3+6] ; blocktris.c:1966      LDXI R2,[RP3+6]
.org 0x20C5
    LDI R3,0x00 ; blocktris.c:1967      LDI R3,0
.org 0x20C8
    ADD16 RP0,RP1 ; blocktris.c:1968      ADD16 RP0,RP1
.org 0x20CA
    LDX R0,[RP0] ; blocktris.c:1969      LDX R0,[RP0]
.org 0x20CC
    LDI R1,0x00 ; blocktris.c:1970      LDI R1,0
.org 0x20CF
    MOV16 RP1,RP0 ; blocktris.c:1971      MOV16 RP1,RP0
.org 0x20D1
    POP16 RP0 ; blocktris.c:1972      POP16 RP0
.org 0x20D3
    ADD16 RP0,RP1 ; blocktris.c:1973      ADD16 RP0,RP1
.org 0x20D5
    STXI16 [RP3+7],RP0 ; blocktris.c:1974      STXI16 [RP3+7],RP0
.org 0x20D8
    LDXI16 RP0,[RP3+2] ; blocktris.c:1975      LDXI16 RP0,[RP3+2]
.org 0x20DB
    PUSH16 RP0 ; blocktris.c:1976      PUSH16 RP0
.org 0x20DD
    LDI16 RP0,0x8080 ; blocktris.c:1977      LDI16 RP0,c_73686170655F79
.org 0x20E1
    LDXI R2,[RP3+6] ; blocktris.c:1978      LDXI R2,[RP3+6]
.org 0x20E4
    LDI R3,0x00 ; blocktris.c:1979      LDI R3,0
.org 0x20E7
    ADD16 RP0,RP1 ; blocktris.c:1980      ADD16 RP0,RP1
.org 0x20E9
    LDX R0,[RP0] ; blocktris.c:1981      LDX R0,[RP0]
.org 0x20EB
    LDI R1,0x00 ; blocktris.c:1982      LDI R1,0
.org 0x20EE
    MOV16 RP1,RP0 ; blocktris.c:1983      MOV16 RP1,RP0
.org 0x20F0
    POP16 RP0 ; blocktris.c:1984      POP16 RP0
.org 0x20F2
    ADD16 RP0,RP1 ; blocktris.c:1985      ADD16 RP0,RP1
.org 0x20F4
    STXI16 [RP3+9],RP0 ; blocktris.c:1986      STXI16 [RP3+9],RP0
.org 0x20F7
    LDXI R0,[RP3+6] ; blocktris.c:1987      LDXI R0,[RP3+6]
.org 0x20FA
    LDI R1,0x00 ; blocktris.c:1988      LDI R1,0
.org 0x20FD
    INC16 RP0 ; blocktris.c:1989      INC16 RP0
.org 0x20FF
    LDI R1,0x00 ; blocktris.c:1990      LDI R1,0
.org 0x2102
    STXI [RP3+6],R0 ; blocktris.c:1991      STXI [RP3+6],R0
.org 0x2105
    LDXI16 RP0,[RP3+7] ; blocktris.c:1992      LDXI16 RP0,[RP3+7]
.org 0x2108
    LDI16 RP1,0x0000 ; blocktris.c:1993      LDI16 RP1,0x0000
.org 0x210C
    CMP16 RP0,RP1 ; blocktris.c:1994      CMP16 RP0,RP1
.org 0x210E
    BLT +31 ; blocktris.c:1995      BLT L_222
.org 0x2110
    LDXI16 RP0,[RP3+7] ; blocktris.c:1997      LDXI16 RP0,[RP3+7]
.org 0x2113
    LDI16 RP1,0x000A ; blocktris.c:1998      LDI16 RP1,0x000A
.org 0x2117
    CMP16 RP0,RP1 ; blocktris.c:1999      CMP16 RP0,RP1
.org 0x2119
    LDI16 RP0,0x0001 ; blocktris.c:2000      LDI16 RP0,1
.org 0x211D
    BGE +4 ; blocktris.c:2001      BGE +4
.org 0x211F
    LDI16 RP0,0x0000 ; blocktris.c:2002      LDI16 RP0,0
.org 0x2123
    OR R0,R1 ; blocktris.c:2003      OR R0,R1
.org 0x2125
    LDI16 RP0,0x0000 ; blocktris.c:2004      LDI16 RP0,0
.org 0x2129
    BEQ +2 ; blocktris.c:2005      BEQ +2
.org 0x212B
    INC16 RP0 ; blocktris.c:2006      INC16 RP0
.org 0x212D
    JR +4 ; blocktris.c:2007      JR L_223
.org 0x212F
    LDI16 RP0,0x0001 ; blocktris.c:2009      LDI16 RP0,1
.org 0x2133
    OR R0,R1 ; blocktris.c:2011      OR R0,R1
.org 0x2135
    BNE +31 ; blocktris.c:2012      BNE L_220
.org 0x2137
    LDXI16 RP0,[RP3+9] ; blocktris.c:2014      LDXI16 RP0,[RP3+9]
.org 0x213A
    LDI16 RP1,0x0014 ; blocktris.c:2015      LDI16 RP1,0x0014
.org 0x213E
    CMP16 RP0,RP1 ; blocktris.c:2016      CMP16 RP0,RP1
.org 0x2140
    LDI16 RP0,0x0001 ; blocktris.c:2017      LDI16 RP0,1
.org 0x2144
    BGE +4 ; blocktris.c:2018      BGE +4
.org 0x2146
    LDI16 RP0,0x0000 ; blocktris.c:2019      LDI16 RP0,0
.org 0x214A
    OR R0,R1 ; blocktris.c:2020      OR R0,R1
.org 0x214C
    LDI16 RP0,0x0000 ; blocktris.c:2021      LDI16 RP0,0
.org 0x2150
    BEQ +2 ; blocktris.c:2022      BEQ +2
.org 0x2152
    INC16 RP0 ; blocktris.c:2023      INC16 RP0
.org 0x2154
    JR +4 ; blocktris.c:2024      JR L_221
.org 0x2156
    LDI16 RP0,0x0001 ; blocktris.c:2026      LDI16 RP0,1
.org 0x215A
    OR R0,R1 ; blocktris.c:2028      OR R0,R1
.org 0x215C
    BEQ +9 ; blocktris.c:2029      BEQ L_218
.org 0x215E
    LDI16 RP0,0x0000 ; blocktris.c:2031      LDI16 RP0,0x0000
.org 0x2162
    LDI R1,0x00 ; blocktris.c:2032      LDI R1,0
.org 0x2165
    JR +106 ; blocktris.c:2033      JR L_206
.org 0x2167
    LDXI16 RP0,[RP3+9] ; blocktris.c:2035      LDXI16 RP0,[RP3+9]
.org 0x216A
    LDI16 RP1,0x0000 ; blocktris.c:2036      LDI16 RP1,0x0000
.org 0x216E
    CMP16 RP0,RP1 ; blocktris.c:2037      CMP16 RP0,RP1
.org 0x2170
    BLT +48 ; blocktris.c:2038      BLT L_226
.org 0x2172
    LDI16 RP0,0x8402 ; blocktris.c:2040      LDI16 RP0,c_626F617264
.org 0x2176
    PUSH16 RP0 ; blocktris.c:2041      PUSH16 RP0
.org 0x2178
    LDI16 RP0,0x84E5 ; blocktris.c:2042      LDI16 RP0,c_726F775F62617365
.org 0x217C
    LDXI16 RP1,[RP3+9] ; blocktris.c:2043      LDXI16 RP1,[RP3+9]
.org 0x217F
    ADD16 RP0,RP1 ; blocktris.c:2044      ADD16 RP0,RP1
.org 0x2181
    LDX R0,[RP0] ; blocktris.c:2045      LDX R0,[RP0]
.org 0x2183
    LDI R1,0x00 ; blocktris.c:2046      LDI R1,0
.org 0x2186
    LDXI16 RP1,[RP3+7] ; blocktris.c:2047      LDXI16 RP1,[RP3+7]
.org 0x2189
    ADD16 RP0,RP1 ; blocktris.c:2048      ADD16 RP0,RP1
.org 0x218B
    MOV16 RP1,RP0 ; blocktris.c:2049      MOV16 RP1,RP0
.org 0x218D
    POP16 RP0 ; blocktris.c:2050      POP16 RP0
.org 0x218F
    ADD16 RP0,RP1 ; blocktris.c:2051      ADD16 RP0,RP1
.org 0x2191
    LDX R0,[RP0] ; blocktris.c:2052      LDX R0,[RP0]
.org 0x2193
    LDI R1,0x00 ; blocktris.c:2053      LDI R1,0
.org 0x2196
    OR R0,R1 ; blocktris.c:2054      OR R0,R1
.org 0x2198
    LDI16 RP0,0x0000 ; blocktris.c:2055      LDI16 RP0,0
.org 0x219C
    BEQ +2 ; blocktris.c:2056      BEQ +2
.org 0x219E
    INC16 RP0 ; blocktris.c:2057      INC16 RP0
.org 0x21A0
    JR +4 ; blocktris.c:2058      JR L_227
.org 0x21A2
    LDI16 RP0,0x0000 ; blocktris.c:2060      LDI16 RP0,0
.org 0x21A6
    OR R0,R1 ; blocktris.c:2062      OR R0,R1
.org 0x21A8
    BEQ +9 ; blocktris.c:2063      BEQ L_224
.org 0x21AA
    LDI16 RP0,0x0000 ; blocktris.c:2065      LDI16 RP0,0x0000
.org 0x21AE
    LDI R1,0x00 ; blocktris.c:2066      LDI R1,0
.org 0x21B1
    JR +30 ; blocktris.c:2067      JR L_206
.org 0x21B3
    LDXI R0,[RP3+5] ; blocktris.c:2071      LDXI R0,[RP3+5]
.org 0x21B6
    LDI R1,0x00 ; blocktris.c:2072      LDI R1,0
.org 0x21B9
    INC16 RP0 ; blocktris.c:2073      INC16 RP0
.org 0x21BB
    LDI R1,0x00 ; blocktris.c:2074      LDI R1,0
.org 0x21BE
    STXI [RP3+5],R0 ; blocktris.c:2075      STXI [RP3+5],R0
.org 0x21C1
    JMP 0x20A8 ; blocktris.c:2076      JMP L_214
.org 0x21C4
    LDI16 RP0,0x0001 ; blocktris.c:2079      LDI16 RP0,0x0001
.org 0x21C8
    LDI R1,0x00 ; blocktris.c:2080      LDI R1,0
.org 0x21CB
    JR +4 ; blocktris.c:2081      JR L_206
.org 0x21CD
    LDI16 RP0,0x0000 ; blocktris.c:2083      LDI16 RP0,0
.org 0x21D1
    LDI16 RP1,0x000B ; blocktris.c:2085      LDI16 RP1,11
.org 0x21D5
    ADD16 RP3,RP1 ; blocktris.c:2086      ADD16 RP3,RP1
.org 0x21D7
    RET ; blocktris.c:2087      RET
.org 0x21D8
    LDI16 RP1,0x000C ; blocktris.c:2091      LDI16 RP1,12
.org 0x21DC
    SUB16 RP3,RP1 ; blocktris.c:2092      SUB16 RP3,RP1
.org 0x21DE
    LDI16 RP1,0xA000 ; blocktris.c:2093      LDI16 RP1,0xA000
.org 0x21E2
    CMP16 RP3,RP1 ; blocktris.c:2094      CMP16 RP3,RP1
.org 0x21E4
    BHS +3 ; blocktris.c:2095      BHS +3
.org 0x21E6
    JMP 0x3A62 ; blocktris.c:2096      JMP __frame_fault
.org 0x21E9
    LDI16 RP0,0x0017 ; blocktris.c:2098      LDI16 RP0,0x0017
.org 0x21ED
    LDI R1,0x00 ; blocktris.c:2099      LDI R1,0
.org 0x21F0
    PUSH16 RP0 ; blocktris.c:2100      PUSH16 RP0
.org 0x21F2
    LDI16 RP0,0x0005 ; blocktris.c:2101      LDI16 RP0,0x0005
.org 0x21F6
    LDI R1,0x00 ; blocktris.c:2102      LDI R1,0
.org 0x21F9
    PUSH16 RP0 ; blocktris.c:2103      PUSH16 RP0
.org 0x21FB
    LD16 RP0,[0x8512] ; blocktris.c:2104      LD16 RP0,[c_73636F7265]
.org 0x21FF
    PUSH16 RP0 ; blocktris.c:2105      PUSH16 RP0
.org 0x2201
    CALL 0x19CF ; blocktris.c:2106      CALL c_6E756D626572
.org 0x2204
    ADJSP +6 ; blocktris.c:2107      ADJSP +6
.org 0x2206
    LDI16 RP0,0x0017 ; blocktris.c:2108      LDI16 RP0,0x0017
.org 0x220A
    LDI R1,0x00 ; blocktris.c:2109      LDI R1,0
.org 0x220D
    PUSH16 RP0 ; blocktris.c:2110      PUSH16 RP0
.org 0x220F
    LDI16 RP0,0x0009 ; blocktris.c:2111      LDI16 RP0,0x0009
.org 0x2213
    LDI R1,0x00 ; blocktris.c:2112      LDI R1,0
.org 0x2216
    PUSH16 RP0 ; blocktris.c:2113      PUSH16 RP0
.org 0x2218
    LD16 RP0,[0x8514] ; blocktris.c:2114      LD16 RP0,[c_6C696E6573]
.org 0x221C
    PUSH16 RP0 ; blocktris.c:2115      PUSH16 RP0
.org 0x221E
    CALL 0x19CF ; blocktris.c:2116      CALL c_6E756D626572
.org 0x2221
    ADJSP +6 ; blocktris.c:2117      ADJSP +6
.org 0x2223
    LDI16 RP0,0x0017 ; blocktris.c:2118      LDI16 RP0,0x0017
.org 0x2227
    LDI R1,0x00 ; blocktris.c:2119      LDI R1,0
.org 0x222A
    PUSH16 RP0 ; blocktris.c:2120      PUSH16 RP0
.org 0x222C
    LDI16 RP0,0x000D ; blocktris.c:2121      LDI16 RP0,0x000D
.org 0x2230
    LDI R1,0x00 ; blocktris.c:2122      LDI R1,0
.org 0x2233
    PUSH16 RP0 ; blocktris.c:2123      PUSH16 RP0
.org 0x2235
    LD R0,[0x8509] ; blocktris.c:2124      LD R0,[c_6C6576656C]
.org 0x2239
    LDI R1,0x00 ; blocktris.c:2125      LDI R1,0
.org 0x223C
    PUSH16 RP0 ; blocktris.c:2126      PUSH16 RP0
.org 0x223E
    CALL 0x19CF ; blocktris.c:2127      CALL c_6E756D626572
.org 0x2241
    ADJSP +6 ; blocktris.c:2128      ADJSP +6
.org 0x2243
    LDI16 RP0,0x0017 ; blocktris.c:2129      LDI16 RP0,0x0017
.org 0x2247
    LDI R1,0x00 ; blocktris.c:2130      LDI R1,0
.org 0x224A
    PUSH16 RP0 ; blocktris.c:2131      PUSH16 RP0
.org 0x224C
    LDI16 RP0,0x0011 ; blocktris.c:2132      LDI16 RP0,0x0011
.org 0x2250
    LDI R1,0x00 ; blocktris.c:2133      LDI R1,0
.org 0x2253
    PUSH16 RP0 ; blocktris.c:2134      PUSH16 RP0
.org 0x2255
    LD16 RP0,[0x8516] ; blocktris.c:2135      LD16 RP0,[c_62657374]
.org 0x2259
    PUSH16 RP0 ; blocktris.c:2136      PUSH16 RP0
.org 0x225B
    CALL 0x19CF ; blocktris.c:2137      CALL c_6E756D626572
.org 0x225E
    ADJSP +6 ; blocktris.c:2138      ADJSP +6
.org 0x2260
    LDI16 RP0,0x0000 ; blocktris.c:2140      LDI16 RP0,0
.org 0x2264
    LDI16 RP1,0x000C ; blocktris.c:2142      LDI16 RP1,12
.org 0x2268
    ADD16 RP3,RP1 ; blocktris.c:2143      ADD16 RP3,RP1
.org 0x226A
    RET ; blocktris.c:2144      RET
.org 0x226B
    LDI16 RP1,0x000C ; blocktris.c:2148      LDI16 RP1,12
.org 0x226F
    SUB16 RP3,RP1 ; blocktris.c:2149      SUB16 RP3,RP1
.org 0x2271
    LDI16 RP1,0xA000 ; blocktris.c:2150      LDI16 RP1,0xA000
.org 0x2275
    CMP16 RP3,RP1 ; blocktris.c:2151      CMP16 RP3,RP1
.org 0x2277
    BHS +3 ; blocktris.c:2152      BHS +3
.org 0x2279
    JMP 0x3A62 ; blocktris.c:2153      JMP __frame_fault
.org 0x227C
    LDI16 RP0,0x0000 ; blocktris.c:2158      LDI16 RP0,0x0000
.org 0x2280
    LDI R1,0x00 ; blocktris.c:2159      LDI R1,0
.org 0x2283
    STXI [RP3+1],R0 ; blocktris.c:2160      STXI [RP3+1],R0
.org 0x2286
    LDXI R0,[RP3+1] ; blocktris.c:2162      LDXI R0,[RP3+1]
.org 0x2289
    LDI R1,0x00 ; blocktris.c:2163      LDI R1,0
.org 0x228C
    LDI16 RP1,0x0004 ; blocktris.c:2164      LDI16 RP1,0x0004
.org 0x2290
    CMP16 RP0,RP1 ; blocktris.c:2165      CMP16 RP0,RP1
.org 0x2292
    BGE +119 ; blocktris.c:2166      BGE L_240
.org 0x2294
    LDI16 RP0,0xD600 ; blocktris.c:2168      LDI16 RP0,0xD600
.org 0x2298
    PUSH16 RP0 ; blocktris.c:2169      PUSH16 RP0
.org 0x229A
    LDI16 RP0,0x0016 ; blocktris.c:2170      LDI16 RP0,0x0016
.org 0x229E
    LDXI R2,[RP3+1] ; blocktris.c:2171      LDXI R2,[RP3+1]
.org 0x22A1
    LDI R3,0x00 ; blocktris.c:2172      LDI R3,0
.org 0x22A4
    ADD16 RP0,RP1 ; blocktris.c:2173      ADD16 RP0,RP1
.org 0x22A6
    LDI R2,0x07 ; blocktris.c:2174      LDI R2,7
.org 0x22A9
    SHL R0 ; blocktris.c:2176      SHL R0
.org 0x22AB
    RCL R1 ; blocktris.c:2177      RCL R1
.org 0x22AD
    DEC R2 ; blocktris.c:2178      DEC R2
.org 0x22AF
    BNE -8 ; blocktris.c:2179      BNE L_242
.org 0x22B1
    MOV16 RP1,RP0 ; blocktris.c:2180      MOV16 RP1,RP0
.org 0x22B3
    POP16 RP0 ; blocktris.c:2181      POP16 RP0
.org 0x22B5
    ADD16 RP0,RP1 ; blocktris.c:2182      ADD16 RP0,RP1
.org 0x22B7
    LDI16 RP1,0x0032 ; blocktris.c:2183      LDI16 RP1,0x0032
.org 0x22BB
    ADD16 RP0,RP1 ; blocktris.c:2184      ADD16 RP0,RP1
.org 0x22BD
    PUSH16 RP0 ; blocktris.c:2185      PUSH16 RP0
.org 0x22BF
    CALL 0x11A6 ; blocktris.c:2186      CALL c_61646472657373
.org 0x22C2
    ADJSP +2 ; blocktris.c:2187      ADJSP +2
.org 0x22C4
    LDI16 RP0,0x0000 ; blocktris.c:2188      LDI16 RP0,0x0000
.org 0x22C8
    LDI R1,0x00 ; blocktris.c:2189      LDI R1,0
.org 0x22CB
    STXI [RP3+0],R0 ; blocktris.c:2190      STXI [RP3+0],R0
.org 0x22CE
    LDXI R0,[RP3+0] ; blocktris.c:2192      LDXI R0,[RP3+0]
.org 0x22D1
    LDI R1,0x00 ; blocktris.c:2193      LDI R1,0
.org 0x22D4
    LDI16 RP1,0x0004 ; blocktris.c:2194      LDI16 RP1,0x0004
.org 0x22D8
    CMP16 RP0,RP1 ; blocktris.c:2195      CMP16 RP0,RP1
.org 0x22DA
    BGE +30 ; blocktris.c:2196      BGE L_246
.org 0x22DC
    LDI16 RP0,0x0000 ; blocktris.c:2198      LDI16 RP0,0x0000
.org 0x22E0
    LDI R1,0x00 ; blocktris.c:2199      LDI R1,0
.org 0x22E3
    PUSH16 RP0 ; blocktris.c:2200      PUSH16 RP0
.org 0x22E5
    CALL 0x11F3 ; blocktris.c:2201      CALL c_74696C65
.org 0x22E8
    ADJSP +2 ; blocktris.c:2202      ADJSP +2
.org 0x22EA
    LDXI R0,[RP3+0] ; blocktris.c:2204      LDXI R0,[RP3+0]
.org 0x22ED
    LDI R1,0x00 ; blocktris.c:2205      LDI R1,0
.org 0x22F0
    INC16 RP0 ; blocktris.c:2206      INC16 RP0
.org 0x22F2
    LDI R1,0x00 ; blocktris.c:2207      LDI R1,0
.org 0x22F5
    STXI [RP3+0],R0 ; blocktris.c:2208      STXI [RP3+0],R0
.org 0x22F8
    JR -44 ; blocktris.c:2209      JR L_244
.org 0x22FA
    LDXI R0,[RP3+1] ; blocktris.c:2214      LDXI R0,[RP3+1]
.org 0x22FD
    LDI R1,0x00 ; blocktris.c:2215      LDI R1,0
.org 0x2300
    INC16 RP0 ; blocktris.c:2216      INC16 RP0
.org 0x2302
    LDI R1,0x00 ; blocktris.c:2217      LDI R1,0
.org 0x2305
    STXI [RP3+1],R0 ; blocktris.c:2218      STXI [RP3+1],R0
.org 0x2308
    JMP 0x2286 ; blocktris.c:2219      JMP L_238
.org 0x230B
    LD R0,[0x8506] ; blocktris.c:2222      LD R0,[c_6E6578745F7069656365]
.org 0x230F
    LDI R1,0x00 ; blocktris.c:2223      LDI R1,0
.org 0x2312
    LDI R1,0x00 ; blocktris.c:2224      LDI R1,0
.org 0x2315
    PUSH16 RP0 ; blocktris.c:2225      PUSH16 RP0
.org 0x2317
    LDI16 RP0,0x0000 ; blocktris.c:2226      LDI16 RP0,0x0000
.org 0x231B
    LDI R1,0x00 ; blocktris.c:2227      LDI R1,0
.org 0x231E
    PUSH16 RP0 ; blocktris.c:2228      PUSH16 RP0
.org 0x2320
    CALL 0x2002 ; blocktris.c:2229      CALL c_73686170655F62617365
.org 0x2323
    ADJSP +4 ; blocktris.c:2230      ADJSP +4
.org 0x2325
    LDI R1,0x00 ; blocktris.c:2231      LDI R1,0
.org 0x2328
    STXI [RP3+2],R0 ; blocktris.c:2232      STXI [RP3+2],R0
.org 0x232B
    LDI16 RP0,0x0000 ; blocktris.c:2233      LDI16 RP0,0x0000
.org 0x232F
    LDI R1,0x00 ; blocktris.c:2234      LDI R1,0
.org 0x2332
    STXI [RP3+0],R0 ; blocktris.c:2235      STXI [RP3+0],R0
.org 0x2335
    LDXI R0,[RP3+0] ; blocktris.c:2237      LDXI R0,[RP3+0]
.org 0x2338
    LDI R1,0x00 ; blocktris.c:2238      LDI R1,0
.org 0x233B
    LDI16 RP1,0x0004 ; blocktris.c:2239      LDI16 RP1,0x0004
.org 0x233F
    CMP16 RP0,RP1 ; blocktris.c:2240      CMP16 RP0,RP1
.org 0x2341
    BLT +3 ; blocktris.c:2241      BLT +3
.org 0x2343
    JMP 0x23C7 ; blocktris.c:2242      JMP L_250
.org 0x2346
    LDI16 RP0,0x0019 ; blocktris.c:2243      LDI16 RP0,0x0019
.org 0x234A
    PUSH16 RP0 ; blocktris.c:2244      PUSH16 RP0
.org 0x234C
    LDI16 RP0,0x8010 ; blocktris.c:2245      LDI16 RP0,c_73686170655F78
.org 0x2350
    LDXI R2,[RP3+2] ; blocktris.c:2246      LDXI R2,[RP3+2]
.org 0x2353
    LDI R3,0x00 ; blocktris.c:2247      LDI R3,0
.org 0x2356
    ADD16 RP0,RP1 ; blocktris.c:2248      ADD16 RP0,RP1
.org 0x2358
    LDX R0,[RP0] ; blocktris.c:2249      LDX R0,[RP0]
.org 0x235A
    LDI R1,0x00 ; blocktris.c:2250      LDI R1,0
.org 0x235D
    MOV16 RP1,RP0 ; blocktris.c:2251      MOV16 RP1,RP0
.org 0x235F
    POP16 RP0 ; blocktris.c:2252      POP16 RP0
.org 0x2361
    ADD16 RP0,RP1 ; blocktris.c:2253      ADD16 RP0,RP1
.org 0x2363
    LDI R1,0x00 ; blocktris.c:2254      LDI R1,0
.org 0x2366
    LDI R1,0x00 ; blocktris.c:2255      LDI R1,0
.org 0x2369
    PUSH16 RP0 ; blocktris.c:2256      PUSH16 RP0
.org 0x236B
    LDI16 RP0,0x0016 ; blocktris.c:2257      LDI16 RP0,0x0016
.org 0x236F
    PUSH16 RP0 ; blocktris.c:2258      PUSH16 RP0
.org 0x2371
    LDI16 RP0,0x8080 ; blocktris.c:2259      LDI16 RP0,c_73686170655F79
.org 0x2375
    LDXI R2,[RP3+2] ; blocktris.c:2260      LDXI R2,[RP3+2]
.org 0x2378
    LDI R3,0x00 ; blocktris.c:2261      LDI R3,0
.org 0x237B
    ADD16 RP0,RP1 ; blocktris.c:2262      ADD16 RP0,RP1
.org 0x237D
    LDX R0,[RP0] ; blocktris.c:2263      LDX R0,[RP0]
.org 0x237F
    LDI R1,0x00 ; blocktris.c:2264      LDI R1,0
.org 0x2382
    MOV16 RP1,RP0 ; blocktris.c:2265      MOV16 RP1,RP0
.org 0x2384
    POP16 RP0 ; blocktris.c:2266      POP16 RP0
.org 0x2386
    ADD16 RP0,RP1 ; blocktris.c:2267      ADD16 RP0,RP1
.org 0x2388
    LDI R1,0x00 ; blocktris.c:2268      LDI R1,0
.org 0x238B
    LDI R1,0x00 ; blocktris.c:2269      LDI R1,0
.org 0x238E
    PUSH16 RP0 ; blocktris.c:2270      PUSH16 RP0
.org 0x2390
    LD R0,[0x8506] ; blocktris.c:2271      LD R0,[c_6E6578745F7069656365]
.org 0x2394
    LDI R1,0x00 ; blocktris.c:2272      LDI R1,0
.org 0x2397
    INC16 RP0 ; blocktris.c:2273      INC16 RP0
.org 0x2399
    INC16 RP0 ; blocktris.c:2274      INC16 RP0
.org 0x239B
    LDI R1,0x00 ; blocktris.c:2275      LDI R1,0
.org 0x239E
    LDI R1,0x00 ; blocktris.c:2276      LDI R1,0
.org 0x23A1
    PUSH16 RP0 ; blocktris.c:2277      PUSH16 RP0
.org 0x23A3
    CALL 0x1625 ; blocktris.c:2278      CALL c_707574
.org 0x23A6
    ADJSP +6 ; blocktris.c:2279      ADJSP +6
.org 0x23A8
    LDXI R0,[RP3+2] ; blocktris.c:2280      LDXI R0,[RP3+2]
.org 0x23AB
    LDI R1,0x00 ; blocktris.c:2281      LDI R1,0
.org 0x23AE
    INC16 RP0 ; blocktris.c:2282      INC16 RP0
.org 0x23B0
    LDI R1,0x00 ; blocktris.c:2283      LDI R1,0
.org 0x23B3
    STXI [RP3+2],R0 ; blocktris.c:2284      STXI [RP3+2],R0
.org 0x23B6
    LDXI R0,[RP3+0] ; blocktris.c:2287      LDXI R0,[RP3+0]
.org 0x23B9
    LDI R1,0x00 ; blocktris.c:2288      LDI R1,0
.org 0x23BC
    INC16 RP0 ; blocktris.c:2289      INC16 RP0
.org 0x23BE
    LDI R1,0x00 ; blocktris.c:2290      LDI R1,0
.org 0x23C1
    STXI [RP3+0],R0 ; blocktris.c:2291      STXI [RP3+0],R0
.org 0x23C4
    JMP 0x2335 ; blocktris.c:2292      JMP L_248
.org 0x23C7
    LDI16 RP0,0x0000 ; blocktris.c:2296      LDI16 RP0,0
.org 0x23CB
    LDI16 RP1,0x000C ; blocktris.c:2298      LDI16 RP1,12
.org 0x23CF
    ADD16 RP3,RP1 ; blocktris.c:2299      ADD16 RP3,RP1
.org 0x23D1
    RET ; blocktris.c:2300      RET
.org 0x23D2
    LDI16 RP1,0x000C ; blocktris.c:2304      LDI16 RP1,12
.org 0x23D6
    SUB16 RP3,RP1 ; blocktris.c:2305      SUB16 RP3,RP1
.org 0x23D8
    LDI16 RP1,0xA000 ; blocktris.c:2306      LDI16 RP1,0xA000
.org 0x23DC
    CMP16 RP3,RP1 ; blocktris.c:2307      CMP16 RP3,RP1
.org 0x23DE
    BHS +3 ; blocktris.c:2308      BHS +3
.org 0x23E0
    JMP 0x3A62 ; blocktris.c:2309      JMP __frame_fault
.org 0x23E3
    LD R0,[0x8502] ; blocktris.c:2317      LD R0,[c_64697274795F626F617264]
.org 0x23E7
    LDI R1,0x00 ; blocktris.c:2318      LDI R1,0
.org 0x23EA
    OR R0,R1 ; blocktris.c:2319      OR R0,R1
.org 0x23EC
    BNE +3 ; blocktris.c:2320      BNE +3
.org 0x23EE
    JMP 0x24CF ; blocktris.c:2321      JMP L_261
.org 0x23F1
    LDI16 RP0,0x0000 ; blocktris.c:2322      LDI16 RP0,0x0000
.org 0x23F5
    LDI R1,0x00 ; blocktris.c:2323      LDI R1,0
.org 0x23F8
    STXI [RP3+3],R0 ; blocktris.c:2324      STXI [RP3+3],R0
.org 0x23FB
    LDXI R0,[RP3+3] ; blocktris.c:2326      LDXI R0,[RP3+3]
.org 0x23FE
    LDI R1,0x00 ; blocktris.c:2327      LDI R1,0
.org 0x2401
    LDI16 RP1,0x0014 ; blocktris.c:2328      LDI16 RP1,0x0014
.org 0x2405
    CMP16 RP0,RP1 ; blocktris.c:2329      CMP16 RP0,RP1
.org 0x2407
    BLT +3 ; blocktris.c:2330      BLT +3
.org 0x2409
    JMP 0x24B9 ; blocktris.c:2331      JMP L_267
.org 0x240C
    LDI16 RP0,0xD600 ; blocktris.c:2332      LDI16 RP0,0xD600
.org 0x2410
    PUSH16 RP0 ; blocktris.c:2333      PUSH16 RP0
.org 0x2412
    LDI16 RP0,0x0005 ; blocktris.c:2334      LDI16 RP0,0x0005
.org 0x2416
    LDXI R2,[RP3+3] ; blocktris.c:2335      LDXI R2,[RP3+3]
.org 0x2419
    LDI R3,0x00 ; blocktris.c:2336      LDI R3,0
.org 0x241C
    ADD16 RP0,RP1 ; blocktris.c:2337      ADD16 RP0,RP1
.org 0x241E
    LDI R2,0x07 ; blocktris.c:2338      LDI R2,7
.org 0x2421
    SHL R0 ; blocktris.c:2340      SHL R0
.org 0x2423
    RCL R1 ; blocktris.c:2341      RCL R1
.org 0x2425
    DEC R2 ; blocktris.c:2342      DEC R2
.org 0x2427
    BNE -8 ; blocktris.c:2343      BNE L_269
.org 0x2429
    MOV16 RP1,RP0 ; blocktris.c:2344      MOV16 RP1,RP0
.org 0x242B
    POP16 RP0 ; blocktris.c:2345      POP16 RP0
.org 0x242D
    ADD16 RP0,RP1 ; blocktris.c:2346      ADD16 RP0,RP1
.org 0x242F
    LDI16 RP1,0x0014 ; blocktris.c:2347      LDI16 RP1,0x0014
.org 0x2433
    ADD16 RP0,RP1 ; blocktris.c:2348      ADD16 RP0,RP1
.org 0x2435
    PUSH16 RP0 ; blocktris.c:2349      PUSH16 RP0
.org 0x2437
    CALL 0x11A6 ; blocktris.c:2350      CALL c_61646472657373
.org 0x243A
    ADJSP +2 ; blocktris.c:2351      ADJSP +2
.org 0x243C
    LDI16 RP0,0x84E5 ; blocktris.c:2352      LDI16 RP0,c_726F775F62617365
.org 0x2440
    LDXI R2,[RP3+3] ; blocktris.c:2353      LDXI R2,[RP3+3]
.org 0x2443
    LDI R3,0x00 ; blocktris.c:2354      LDI R3,0
.org 0x2446
    ADD16 RP0,RP1 ; blocktris.c:2355      ADD16 RP0,RP1
.org 0x2448
    LDX R0,[RP0] ; blocktris.c:2356      LDX R0,[RP0]
.org 0x244A
    LDI R1,0x00 ; blocktris.c:2357      LDI R1,0
.org 0x244D
    LDI R1,0x00 ; blocktris.c:2358      LDI R1,0
.org 0x2450
    STXI [RP3+1],R0 ; blocktris.c:2359      STXI [RP3+1],R0
.org 0x2453
    LDI16 RP0,0x0000 ; blocktris.c:2360      LDI16 RP0,0x0000
.org 0x2457
    LDI R1,0x00 ; blocktris.c:2361      LDI R1,0
.org 0x245A
    STXI [RP3+2],R0 ; blocktris.c:2362      STXI [RP3+2],R0
.org 0x245D
    LDXI R0,[RP3+2] ; blocktris.c:2364      LDXI R0,[RP3+2]
.org 0x2460
    LDI R1,0x00 ; blocktris.c:2365      LDI R1,0
.org 0x2463
    LDI16 RP1,0x000A ; blocktris.c:2366      LDI16 RP1,0x000A
.org 0x2467
    CMP16 RP0,RP1 ; blocktris.c:2367      CMP16 RP0,RP1
.org 0x2469
    BGE +61 ; blocktris.c:2368      BGE L_273
.org 0x246B
    LDI16 RP0,0x8402 ; blocktris.c:2370      LDI16 RP0,c_626F617264
.org 0x246F
    PUSH16 RP0 ; blocktris.c:2371      PUSH16 RP0
.org 0x2471
    LDXI R0,[RP3+1] ; blocktris.c:2372      LDXI R0,[RP3+1]
.org 0x2474
    LDI R1,0x00 ; blocktris.c:2373      LDI R1,0
.org 0x2477
    MOV16 RP2,RP0 ; blocktris.c:2374      MOV16 RP2,RP0
.org 0x2479
    INC16 RP0 ; blocktris.c:2375      INC16 RP0
.org 0x247B
    LDI R1,0x00 ; blocktris.c:2376      LDI R1,0
.org 0x247E
    STXI [RP3+1],R0 ; blocktris.c:2377      STXI [RP3+1],R0
.org 0x2481
    MOV16 RP0,RP2 ; blocktris.c:2378      MOV16 RP0,RP2
.org 0x2483
    MOV16 RP1,RP0 ; blocktris.c:2379      MOV16 RP1,RP0
.org 0x2485
    POP16 RP0 ; blocktris.c:2380      POP16 RP0
.org 0x2487
    ADD16 RP0,RP1 ; blocktris.c:2381      ADD16 RP0,RP1
.org 0x2489
    LDX R0,[RP0] ; blocktris.c:2382      LDX R0,[RP0]
.org 0x248B
    LDI R1,0x00 ; blocktris.c:2383      LDI R1,0
.org 0x248E
    LDI R1,0x00 ; blocktris.c:2384      LDI R1,0
.org 0x2491
    PUSH16 RP0 ; blocktris.c:2385      PUSH16 RP0
.org 0x2493
    CALL 0x11F3 ; blocktris.c:2386      CALL c_74696C65
.org 0x2496
    ADJSP +2 ; blocktris.c:2387      ADJSP +2
.org 0x2498
    LDXI R0,[RP3+2] ; blocktris.c:2389      LDXI R0,[RP3+2]
.org 0x249B
    LDI R1,0x00 ; blocktris.c:2390      LDI R1,0
.org 0x249E
    INC16 RP0 ; blocktris.c:2391      INC16 RP0
.org 0x24A0
    LDI R1,0x00 ; blocktris.c:2392      LDI R1,0
.org 0x24A3
    STXI [RP3+2],R0 ; blocktris.c:2393      STXI [RP3+2],R0
.org 0x24A6
    JR -75 ; blocktris.c:2394      JR L_271
.org 0x24A8
    LDXI R0,[RP3+3] ; blocktris.c:2399      LDXI R0,[RP3+3]
.org 0x24AB
    LDI R1,0x00 ; blocktris.c:2400      LDI R1,0
.org 0x24AE
    INC16 RP0 ; blocktris.c:2401      INC16 RP0
.org 0x24B0
    LDI R1,0x00 ; blocktris.c:2402      LDI R1,0
.org 0x24B3
    STXI [RP3+3],R0 ; blocktris.c:2403      STXI [RP3+3],R0
.org 0x24B6
    JMP 0x23FB ; blocktris.c:2404      JMP L_265
.org 0x24B9
    LDI16 RP0,0x0000 ; blocktris.c:2407      LDI16 RP0,0x0000
.org 0x24BD
    LDI R1,0x00 ; blocktris.c:2408      LDI R1,0
.org 0x24C0
    ST [0x8502],R0 ; blocktris.c:2409      ST [c_64697274795F626F617264+0],R0
.org 0x24C4
    LDI16 RP0,0x0000 ; blocktris.c:2410      LDI16 RP0,0x0000
.org 0x24C8
    LDI R1,0x00 ; blocktris.c:2411      LDI R1,0
.org 0x24CB
    ST [0x8501],R0 ; blocktris.c:2412      ST [c_6F6C645F76616C6964+0],R0
.org 0x24CF
    LD R0,[0x8501] ; blocktris.c:2415      LD R0,[c_6F6C645F76616C6964]
.org 0x24D3
    LDI R1,0x00 ; blocktris.c:2416      LDI R1,0
.org 0x24D6
    OR R0,R1 ; blocktris.c:2417      OR R0,R1
.org 0x24D8
    BNE +3 ; blocktris.c:2418      BNE +3
.org 0x24DA
    JMP 0x25A1 ; blocktris.c:2419      JMP L_274
.org 0x24DD
    LDI16 RP0,0x0000 ; blocktris.c:2420      LDI16 RP0,0x0000
.org 0x24E1
    LDI R1,0x00 ; blocktris.c:2421      LDI R1,0
.org 0x24E4
    STXI [RP3+0],R0 ; blocktris.c:2422      STXI [RP3+0],R0
.org 0x24E7
    LDXI R0,[RP3+0] ; blocktris.c:2424      LDXI R0,[RP3+0]
.org 0x24EA
    LDI R1,0x00 ; blocktris.c:2425      LDI R1,0
.org 0x24ED
    LDI16 RP1,0x0004 ; blocktris.c:2426      LDI16 RP1,0x0004
.org 0x24F1
    CMP16 RP0,RP1 ; blocktris.c:2427      CMP16 RP0,RP1
.org 0x24F3
    BLT +3 ; blocktris.c:2428      BLT +3
.org 0x24F5
    JMP 0x25A1 ; blocktris.c:2429      JMP L_280
.org 0x24F8
    LDI16 RP0,0x84F9 ; blocktris.c:2430      LDI16 RP0,c_6F6C645F78
.org 0x24FC
    LDXI R2,[RP3+0] ; blocktris.c:2431      LDXI R2,[RP3+0]
.org 0x24FF
    LDI R3,0x00 ; blocktris.c:2432      LDI R3,0
.org 0x2502
    ADD16 RP0,RP1 ; blocktris.c:2433      ADD16 RP0,RP1
.org 0x2504
    LDX R0,[RP0] ; blocktris.c:2434      LDX R0,[RP0]
.org 0x2506
    LDI R1,0x00 ; blocktris.c:2435      LDI R1,0
.org 0x2509
    LDI R1,0x00 ; blocktris.c:2436      LDI R1,0
.org 0x250C
    STXI [RP3+2],R0 ; blocktris.c:2437      STXI [RP3+2],R0
.org 0x250F
    LDI16 RP0,0x84FD ; blocktris.c:2438      LDI16 RP0,c_6F6C645F79
.org 0x2513
    LDXI R2,[RP3+0] ; blocktris.c:2439      LDXI R2,[RP3+0]
.org 0x2516
    LDI R3,0x00 ; blocktris.c:2440      LDI R3,0
.org 0x2519
    ADD16 RP0,RP1 ; blocktris.c:2441      ADD16 RP0,RP1
.org 0x251B
    LDX R0,[RP0] ; blocktris.c:2442      LDX R0,[RP0]
.org 0x251D
    LDI R1,0x00 ; blocktris.c:2443      LDI R1,0
.org 0x2520
    LDI R1,0x00 ; blocktris.c:2444      LDI R1,0
.org 0x2523
    STXI [RP3+3],R0 ; blocktris.c:2445      STXI [RP3+3],R0
.org 0x2526
    LDXI R0,[RP3+3] ; blocktris.c:2446      LDXI R0,[RP3+3]
.org 0x2529
    LDI R1,0x00 ; blocktris.c:2447      LDI R1,0
.org 0x252C
    LDI16 RP1,0x0014 ; blocktris.c:2448      LDI16 RP1,0x0014
.org 0x2530
    CMP16 RP0,RP1 ; blocktris.c:2449      CMP16 RP0,RP1
.org 0x2532
    BGE +92 ; blocktris.c:2450      BGE L_282
.org 0x2534
    LDI16 RP0,0x000A ; blocktris.c:2452      LDI16 RP0,0x000A
.org 0x2538
    LDXI R2,[RP3+2] ; blocktris.c:2453      LDXI R2,[RP3+2]
.org 0x253B
    LDI R3,0x00 ; blocktris.c:2454      LDI R3,0
.org 0x253E
    ADD16 RP0,RP1 ; blocktris.c:2455      ADD16 RP0,RP1
.org 0x2540
    LDI R1,0x00 ; blocktris.c:2456      LDI R1,0
.org 0x2543
    LDI R1,0x00 ; blocktris.c:2457      LDI R1,0
.org 0x2546
    PUSH16 RP0 ; blocktris.c:2458      PUSH16 RP0
.org 0x2548
    LDI16 RP0,0x0005 ; blocktris.c:2459      LDI16 RP0,0x0005
.org 0x254C
    LDXI R2,[RP3+3] ; blocktris.c:2460      LDXI R2,[RP3+3]
.org 0x254F
    LDI R3,0x00 ; blocktris.c:2461      LDI R3,0
.org 0x2552
    ADD16 RP0,RP1 ; blocktris.c:2462      ADD16 RP0,RP1
.org 0x2554
    LDI R1,0x00 ; blocktris.c:2463      LDI R1,0
.org 0x2557
    LDI R1,0x00 ; blocktris.c:2464      LDI R1,0
.org 0x255A
    PUSH16 RP0 ; blocktris.c:2465      PUSH16 RP0
.org 0x255C
    LDI16 RP0,0x8402 ; blocktris.c:2466      LDI16 RP0,c_626F617264
.org 0x2560
    PUSH16 RP0 ; blocktris.c:2467      PUSH16 RP0
.org 0x2562
    LDI16 RP0,0x84E5 ; blocktris.c:2468      LDI16 RP0,c_726F775F62617365
.org 0x2566
    LDXI R2,[RP3+3] ; blocktris.c:2469      LDXI R2,[RP3+3]
.org 0x2569
    LDI R3,0x00 ; blocktris.c:2470      LDI R3,0
.org 0x256C
    ADD16 RP0,RP1 ; blocktris.c:2471      ADD16 RP0,RP1
.org 0x256E
    LDX R0,[RP0] ; blocktris.c:2472      LDX R0,[RP0]
.org 0x2570
    LDI R1,0x00 ; blocktris.c:2473      LDI R1,0
.org 0x2573
    LDXI R2,[RP3+2] ; blocktris.c:2474      LDXI R2,[RP3+2]
.org 0x2576
    LDI R3,0x00 ; blocktris.c:2475      LDI R3,0
.org 0x2579
    ADD16 RP0,RP1 ; blocktris.c:2476      ADD16 RP0,RP1
.org 0x257B
    MOV16 RP1,RP0 ; blocktris.c:2477      MOV16 RP1,RP0
.org 0x257D
    POP16 RP0 ; blocktris.c:2478      POP16 RP0
.org 0x257F
    ADD16 RP0,RP1 ; blocktris.c:2479      ADD16 RP0,RP1
.org 0x2581
    LDX R0,[RP0] ; blocktris.c:2480      LDX R0,[RP0]
.org 0x2583
    LDI R1,0x00 ; blocktris.c:2481      LDI R1,0
.org 0x2586
    LDI R1,0x00 ; blocktris.c:2482      LDI R1,0
.org 0x2589
    PUSH16 RP0 ; blocktris.c:2483      PUSH16 RP0
.org 0x258B
    CALL 0x1625 ; blocktris.c:2484      CALL c_707574
.org 0x258E
    ADJSP +6 ; blocktris.c:2485      ADJSP +6
.org 0x2590
    LDXI R0,[RP3+0] ; blocktris.c:2489      LDXI R0,[RP3+0]
.org 0x2593
    LDI R1,0x00 ; blocktris.c:2490      LDI R1,0
.org 0x2596
    INC16 RP0 ; blocktris.c:2491      INC16 RP0
.org 0x2598
    LDI R1,0x00 ; blocktris.c:2492      LDI R1,0
.org 0x259B
    STXI [RP3+0],R0 ; blocktris.c:2493      STXI [RP3+0],R0
.org 0x259E
    JMP 0x24E7 ; blocktris.c:2494      JMP L_278
.org 0x25A1
    LD R0,[0x8504] ; blocktris.c:2499      LD R0,[c_6B696E64]
.org 0x25A5
    LDI R1,0x00 ; blocktris.c:2500      LDI R1,0
.org 0x25A8
    LDI R1,0x00 ; blocktris.c:2501      LDI R1,0
.org 0x25AB
    PUSH16 RP0 ; blocktris.c:2502      PUSH16 RP0
.org 0x25AD
    LD R0,[0x8505] ; blocktris.c:2503      LD R0,[c_726F74]
.org 0x25B1
    LDI R1,0x00 ; blocktris.c:2504      LDI R1,0
.org 0x25B4
    LDI R1,0x00 ; blocktris.c:2505      LDI R1,0
.org 0x25B7
    PUSH16 RP0 ; blocktris.c:2506      PUSH16 RP0
.org 0x25B9
    CALL 0x2002 ; blocktris.c:2507      CALL c_73686170655F62617365
.org 0x25BC
    ADJSP +4 ; blocktris.c:2508      ADJSP +4
.org 0x25BE
    LDI R1,0x00 ; blocktris.c:2509      LDI R1,0
.org 0x25C1
    STXI [RP3+1],R0 ; blocktris.c:2510      STXI [RP3+1],R0
.org 0x25C4
    LDI16 RP0,0x0000 ; blocktris.c:2511      LDI16 RP0,0x0000
.org 0x25C8
    LDI R1,0x00 ; blocktris.c:2512      LDI R1,0
.org 0x25CB
    STXI [RP3+0],R0 ; blocktris.c:2513      STXI [RP3+0],R0
.org 0x25CE
    LDXI R0,[RP3+0] ; blocktris.c:2515      LDXI R0,[RP3+0]
.org 0x25D1
    LDI R1,0x00 ; blocktris.c:2516      LDI R1,0
.org 0x25D4
    LDI16 RP1,0x0004 ; blocktris.c:2517      LDI16 RP1,0x0004
.org 0x25D8
    CMP16 RP0,RP1 ; blocktris.c:2518      CMP16 RP0,RP1
.org 0x25DA
    BLT +3 ; blocktris.c:2519      BLT +3
.org 0x25DC
    JMP 0x26F9 ; blocktris.c:2520      JMP L_287
.org 0x25DF
    LD16 RP0,[0x8518] ; blocktris.c:2521      LD16 RP0,[c_7078]
.org 0x25E3
    PUSH16 RP0 ; blocktris.c:2522      PUSH16 RP0
.org 0x25E5
    LDI16 RP0,0x8010 ; blocktris.c:2523      LDI16 RP0,c_73686170655F78
.org 0x25E9
    LDXI R2,[RP3+1] ; blocktris.c:2524      LDXI R2,[RP3+1]
.org 0x25EC
    LDI R3,0x00 ; blocktris.c:2525      LDI R3,0
.org 0x25EF
    ADD16 RP0,RP1 ; blocktris.c:2526      ADD16 RP0,RP1
.org 0x25F1
    LDX R0,[RP0] ; blocktris.c:2527      LDX R0,[RP0]
.org 0x25F3
    LDI R1,0x00 ; blocktris.c:2528      LDI R1,0
.org 0x25F6
    MOV16 RP1,RP0 ; blocktris.c:2529      MOV16 RP1,RP0
.org 0x25F8
    POP16 RP0 ; blocktris.c:2530      POP16 RP0
.org 0x25FA
    ADD16 RP0,RP1 ; blocktris.c:2531      ADD16 RP0,RP1
.org 0x25FC
    STXI16 [RP3+4],RP0 ; blocktris.c:2532      STXI16 [RP3+4],RP0
.org 0x25FF
    LD16 RP0,[0x851A] ; blocktris.c:2533      LD16 RP0,[c_7079]
.org 0x2603
    PUSH16 RP0 ; blocktris.c:2534      PUSH16 RP0
.org 0x2605
    LDI16 RP0,0x8080 ; blocktris.c:2535      LDI16 RP0,c_73686170655F79
.org 0x2609
    LDXI R2,[RP3+1] ; blocktris.c:2536      LDXI R2,[RP3+1]
.org 0x260C
    LDI R3,0x00 ; blocktris.c:2537      LDI R3,0
.org 0x260F
    ADD16 RP0,RP1 ; blocktris.c:2538      ADD16 RP0,RP1
.org 0x2611
    LDX R0,[RP0] ; blocktris.c:2539      LDX R0,[RP0]
.org 0x2613
    LDI R1,0x00 ; blocktris.c:2540      LDI R1,0
.org 0x2616
    MOV16 RP1,RP0 ; blocktris.c:2541      MOV16 RP1,RP0
.org 0x2618
    POP16 RP0 ; blocktris.c:2542      POP16 RP0
.org 0x261A
    ADD16 RP0,RP1 ; blocktris.c:2543      ADD16 RP0,RP1
.org 0x261C
    STXI16 [RP3+6],RP0 ; blocktris.c:2544      STXI16 [RP3+6],RP0
.org 0x261F
    LDXI R0,[RP3+1] ; blocktris.c:2545      LDXI R0,[RP3+1]
.org 0x2622
    LDI R1,0x00 ; blocktris.c:2546      LDI R1,0
.org 0x2625
    INC16 RP0 ; blocktris.c:2547      INC16 RP0
.org 0x2627
    LDI R1,0x00 ; blocktris.c:2548      LDI R1,0
.org 0x262A
    STXI [RP3+1],R0 ; blocktris.c:2549      STXI [RP3+1],R0
.org 0x262D
    LDI16 RP0,0x84F9 ; blocktris.c:2550      LDI16 RP0,c_6F6C645F78
.org 0x2631
    LDXI R2,[RP3+0] ; blocktris.c:2551      LDXI R2,[RP3+0]
.org 0x2634
    LDI R3,0x00 ; blocktris.c:2552      LDI R3,0
.org 0x2637
    ADD16 RP0,RP1 ; blocktris.c:2553      ADD16 RP0,RP1
.org 0x2639
    PUSH16 RP0 ; blocktris.c:2554      PUSH16 RP0
.org 0x263B
    LDXI16 RP0,[RP3+4] ; blocktris.c:2555      LDXI16 RP0,[RP3+4]
.org 0x263E
    LDI R1,0x00 ; blocktris.c:2556      LDI R1,0
.org 0x2641
    LDI R1,0x00 ; blocktris.c:2557      LDI R1,0
.org 0x2644
    POP16 RP1 ; blocktris.c:2558      POP16 RP1
.org 0x2646
    STX [RP1],R0 ; blocktris.c:2559      STX [RP1],R0
.org 0x2648
    LDI16 RP0,0x84FD ; blocktris.c:2560      LDI16 RP0,c_6F6C645F79
.org 0x264C
    LDXI R2,[RP3+0] ; blocktris.c:2561      LDXI R2,[RP3+0]
.org 0x264F
    LDI R3,0x00 ; blocktris.c:2562      LDI R3,0
.org 0x2652
    ADD16 RP0,RP1 ; blocktris.c:2563      ADD16 RP0,RP1
.org 0x2654
    PUSH16 RP0 ; blocktris.c:2564      PUSH16 RP0
.org 0x2656
    LDI16 RP0,0x00FF ; blocktris.c:2565      LDI16 RP0,0x00FF
.org 0x265A
    LDI R1,0x00 ; blocktris.c:2566      LDI R1,0
.org 0x265D
    POP16 RP1 ; blocktris.c:2567      POP16 RP1
.org 0x265F
    STX [RP1],R0 ; blocktris.c:2568      STX [RP1],R0
.org 0x2661
    LDXI16 RP0,[RP3+6] ; blocktris.c:2569      LDXI16 RP0,[RP3+6]
.org 0x2664
    LDI16 RP1,0x0000 ; blocktris.c:2570      LDI16 RP1,0x0000
.org 0x2668
    CMP16 RP0,RP1 ; blocktris.c:2571      CMP16 RP0,RP1
.org 0x266A
    BLT +31 ; blocktris.c:2572      BLT L_291
.org 0x266C
    LDXI16 RP0,[RP3+6] ; blocktris.c:2574      LDXI16 RP0,[RP3+6]
.org 0x266F
    LDI16 RP1,0x0014 ; blocktris.c:2575      LDI16 RP1,0x0014
.org 0x2673
    CMP16 RP0,RP1 ; blocktris.c:2576      CMP16 RP0,RP1
.org 0x2675
    LDI16 RP0,0x0001 ; blocktris.c:2577      LDI16 RP0,1
.org 0x2679
    BLT +4 ; blocktris.c:2578      BLT +4
.org 0x267B
    LDI16 RP0,0x0000 ; blocktris.c:2579      LDI16 RP0,0
.org 0x267F
    OR R0,R1 ; blocktris.c:2580      OR R0,R1
.org 0x2681
    LDI16 RP0,0x0000 ; blocktris.c:2581      LDI16 RP0,0
.org 0x2685
    BEQ +2 ; blocktris.c:2582      BEQ +2
.org 0x2687
    INC16 RP0 ; blocktris.c:2583      INC16 RP0
.org 0x2689
    JR +4 ; blocktris.c:2584      JR L_292
.org 0x268B
    LDI16 RP0,0x0000 ; blocktris.c:2586      LDI16 RP0,0
.org 0x268F
    OR R0,R1 ; blocktris.c:2588      OR R0,R1
.org 0x2691
    BEQ +85 ; blocktris.c:2589      BEQ L_289
.org 0x2693
    LDI16 RP0,0x84FD ; blocktris.c:2591      LDI16 RP0,c_6F6C645F79
.org 0x2697
    LDXI R2,[RP3+0] ; blocktris.c:2592      LDXI R2,[RP3+0]
.org 0x269A
    LDI R3,0x00 ; blocktris.c:2593      LDI R3,0
.org 0x269D
    ADD16 RP0,RP1 ; blocktris.c:2594      ADD16 RP0,RP1
.org 0x269F
    PUSH16 RP0 ; blocktris.c:2595      PUSH16 RP0
.org 0x26A1
    LDXI16 RP0,[RP3+6] ; blocktris.c:2596      LDXI16 RP0,[RP3+6]
.org 0x26A4
    LDI R1,0x00 ; blocktris.c:2597      LDI R1,0
.org 0x26A7
    LDI R1,0x00 ; blocktris.c:2598      LDI R1,0
.org 0x26AA
    POP16 RP1 ; blocktris.c:2599      POP16 RP1
.org 0x26AC
    STX [RP1],R0 ; blocktris.c:2600      STX [RP1],R0
.org 0x26AE
    LDI16 RP0,0x000A ; blocktris.c:2601      LDI16 RP0,0x000A
.org 0x26B2
    LDXI16 RP1,[RP3+4] ; blocktris.c:2602      LDXI16 RP1,[RP3+4]
.org 0x26B5
    ADD16 RP0,RP1 ; blocktris.c:2603      ADD16 RP0,RP1
.org 0x26B7
    LDI R1,0x00 ; blocktris.c:2604      LDI R1,0
.org 0x26BA
    LDI R1,0x00 ; blocktris.c:2605      LDI R1,0
.org 0x26BD
    PUSH16 RP0 ; blocktris.c:2606      PUSH16 RP0
.org 0x26BF
    LDI16 RP0,0x0005 ; blocktris.c:2607      LDI16 RP0,0x0005
.org 0x26C3
    LDXI16 RP1,[RP3+6] ; blocktris.c:2608      LDXI16 RP1,[RP3+6]
.org 0x26C6
    ADD16 RP0,RP1 ; blocktris.c:2609      ADD16 RP0,RP1
.org 0x26C8
    LDI R1,0x00 ; blocktris.c:2610      LDI R1,0
.org 0x26CB
    LDI R1,0x00 ; blocktris.c:2611      LDI R1,0
.org 0x26CE
    PUSH16 RP0 ; blocktris.c:2612      PUSH16 RP0
.org 0x26D0
    LD R0,[0x8504] ; blocktris.c:2613      LD R0,[c_6B696E64]
.org 0x26D4
    LDI R1,0x00 ; blocktris.c:2614      LDI R1,0
.org 0x26D7
    INC16 RP0 ; blocktris.c:2615      INC16 RP0
.org 0x26D9
    INC16 RP0 ; blocktris.c:2616      INC16 RP0
.org 0x26DB
    LDI R1,0x00 ; blocktris.c:2617      LDI R1,0
.org 0x26DE
    LDI R1,0x00 ; blocktris.c:2618      LDI R1,0
.org 0x26E1
    PUSH16 RP0 ; blocktris.c:2619      PUSH16 RP0
.org 0x26E3
    CALL 0x1625 ; blocktris.c:2620      CALL c_707574
.org 0x26E6
    ADJSP +6 ; blocktris.c:2621      ADJSP +6
.org 0x26E8
    LDXI R0,[RP3+0] ; blocktris.c:2626      LDXI R0,[RP3+0]
.org 0x26EB
    LDI R1,0x00 ; blocktris.c:2627      LDI R1,0
.org 0x26EE
    INC16 RP0 ; blocktris.c:2628      INC16 RP0
.org 0x26F0
    LDI R1,0x00 ; blocktris.c:2629      LDI R1,0
.org 0x26F3
    STXI [RP3+0],R0 ; blocktris.c:2630      STXI [RP3+0],R0
.org 0x26F6
    JMP 0x25CE ; blocktris.c:2631      JMP L_285
.org 0x26F9
    LDI16 RP0,0x0001 ; blocktris.c:2634      LDI16 RP0,0x0001
.org 0x26FD
    LDI R1,0x00 ; blocktris.c:2635      LDI R1,0
.org 0x2700
    ST [0x8501],R0 ; blocktris.c:2636      ST [c_6F6C645F76616C6964+0],R0
.org 0x2704
    LDI16 RP0,0x0000 ; blocktris.c:2638      LDI16 RP0,0
.org 0x2708
    LDI16 RP1,0x000C ; blocktris.c:2640      LDI16 RP1,12
.org 0x270C
    ADD16 RP3,RP1 ; blocktris.c:2641      ADD16 RP3,RP1
.org 0x270E
    RET ; blocktris.c:2642      RET
.org 0x270F
    LDI16 RP1,0x000C ; blocktris.c:2646      LDI16 RP1,12
.org 0x2713
    SUB16 RP3,RP1 ; blocktris.c:2647      SUB16 RP3,RP1
.org 0x2715
    LDI16 RP1,0xA000 ; blocktris.c:2648      LDI16 RP1,0xA000
.org 0x2719
    CMP16 RP3,RP1 ; blocktris.c:2649      CMP16 RP3,RP1
.org 0x271B
    BHS +3 ; blocktris.c:2650      BHS +3
.org 0x271D
    JMP 0x3A62 ; blocktris.c:2651      JMP __frame_fault
.org 0x2720
    LDI16 RP0,0x0001 ; blocktris.c:2653      LDI16 RP0,0x0001
.org 0x2724
    LDI R1,0x00 ; blocktris.c:2654      LDI R1,0
.org 0x2727
    ST [0x8503],R0 ; blocktris.c:2655      ST [c_6368616E676564+0],R0
.org 0x272B
    LD R0,[0x8506] ; blocktris.c:2656      LD R0,[c_6E6578745F7069656365]
.org 0x272F
    LDI R1,0x00 ; blocktris.c:2657      LDI R1,0
.org 0x2732
    LDI R1,0x00 ; blocktris.c:2658      LDI R1,0
.org 0x2735
    ST [0x8504],R0 ; blocktris.c:2659      ST [c_6B696E64+0],R0
.org 0x2739
    CALL 0x1EB9 ; blocktris.c:2660      CALL c_74616B65
.org 0x273C
    LDI R1,0x00 ; blocktris.c:2661      LDI R1,0
.org 0x273F
    ST [0x8506],R0 ; blocktris.c:2662      ST [c_6E6578745F7069656365+0],R0
.org 0x2743
    LDI16 RP0,0x0000 ; blocktris.c:2663      LDI16 RP0,0x0000
.org 0x2747
    LDI R1,0x00 ; blocktris.c:2664      LDI R1,0
.org 0x274A
    ST [0x8505],R0 ; blocktris.c:2665      ST [c_726F74+0],R0
.org 0x274E
    LDI16 RP0,0x0003 ; blocktris.c:2666      LDI16 RP0,0x0003
.org 0x2752
    ST16 [0x8518],RP0 ; blocktris.c:2667      ST16 [c_7078+0],RP0
.org 0x2756
    LDI16 RP0,0x0000 ; blocktris.c:2668      LDI16 RP0,0x0000
.org 0x275A
    ST16 [0x851A],RP0 ; blocktris.c:2669      ST16 [c_7079+0],RP0
.org 0x275E
    LDI16 RP0,0x0000 ; blocktris.c:2670      LDI16 RP0,0x0000
.org 0x2762
    LDI R1,0x00 ; blocktris.c:2671      LDI R1,0
.org 0x2765
    ST [0x850A],R0 ; blocktris.c:2672      ST [c_636C6F636B+0],R0
.org 0x2769
    CALL 0x226B ; blocktris.c:2673      CALL c_70726576696577
.org 0x276C
    LD16 RP0,[0x8518] ; blocktris.c:2674      LD16 RP0,[c_7078]
.org 0x2770
    PUSH16 RP0 ; blocktris.c:2675      PUSH16 RP0
.org 0x2772
    LD16 RP0,[0x851A] ; blocktris.c:2676      LD16 RP0,[c_7079]
.org 0x2776
    PUSH16 RP0 ; blocktris.c:2677      PUSH16 RP0
.org 0x2778
    LD R0,[0x8505] ; blocktris.c:2678      LD R0,[c_726F74]
.org 0x277C
    LDI R1,0x00 ; blocktris.c:2679      LDI R1,0
.org 0x277F
    LDI R1,0x00 ; blocktris.c:2680      LDI R1,0
.org 0x2782
    PUSH16 RP0 ; blocktris.c:2681      PUSH16 RP0
.org 0x2784
    CALL 0x2059 ; blocktris.c:2682      CALL c_66697473
.org 0x2787
    ADJSP +6 ; blocktris.c:2683      ADJSP +6
.org 0x2789
    OR R0,R1 ; blocktris.c:2684      OR R0,R1
.org 0x278B
    LDI16 RP0,0x0000 ; blocktris.c:2685      LDI16 RP0,0
.org 0x278F
    BNE +2 ; blocktris.c:2686      BNE +2
.org 0x2791
    INC16 RP0 ; blocktris.c:2687      INC16 RP0
.org 0x2793
    OR R0,R1 ; blocktris.c:2688      OR R0,R1
.org 0x2795
    BEQ +3 ; blocktris.c:2689      BEQ L_297
.org 0x2797
    CALL 0x1B7B ; blocktris.c:2691      CALL c_67616D655F6F766572
.org 0x279A
    LDI16 RP0,0x0000 ; blocktris.c:2695      LDI16 RP0,0
.org 0x279E
    LDI16 RP1,0x000C ; blocktris.c:2697      LDI16 RP1,12
.org 0x27A2
    ADD16 RP3,RP1 ; blocktris.c:2698      ADD16 RP3,RP1
.org 0x27A4
    RET ; blocktris.c:2699      RET
.org 0x27A5
    LDI16 RP1,0x0008 ; blocktris.c:2703      LDI16 RP1,8
.org 0x27A9
    SUB16 RP3,RP1 ; blocktris.c:2704      SUB16 RP3,RP1
.org 0x27AB
    LDI16 RP1,0xA000 ; blocktris.c:2705      LDI16 RP1,0xA000
.org 0x27AF
    CMP16 RP3,RP1 ; blocktris.c:2706      CMP16 RP3,RP1
.org 0x27B1
    BHS +3 ; blocktris.c:2707      BHS +3
.org 0x27B3
    JMP 0x3A62 ; blocktris.c:2708      JMP __frame_fault
.org 0x27B6
    LDS16 RP0,[SP+2] ; blocktris.c:2709      LDS16 RP0,[SP+2]
.org 0x27B9
    STXI16 [RP3+0],RP0 ; blocktris.c:2710      STXI16 [RP3+0],RP0
.org 0x27BC
    LD16 RP0,[0x8512] ; blocktris.c:2712      LD16 RP0,[c_73636F7265]
.org 0x27C0
    PUSH16 RP0 ; blocktris.c:2713      PUSH16 RP0
.org 0x27C2
    LDI16 RP0,0xFFFF ; blocktris.c:2714      LDI16 RP0,0xFFFF
.org 0x27C6
    LDXI16 RP1,[RP3+0] ; blocktris.c:2715      LDXI16 RP1,[RP3+0]
.org 0x27C9
    SUB16 RP0,RP1 ; blocktris.c:2716      SUB16 RP0,RP1
.org 0x27CB
    MOV16 RP1,RP0 ; blocktris.c:2717      MOV16 RP1,RP0
.org 0x27CD
    POP16 RP0 ; blocktris.c:2718      POP16 RP0
.org 0x27CF
    CMP16 RP0,RP1 ; blocktris.c:2719      CMP16 RP0,RP1
.org 0x27D1
    BLS +10 ; blocktris.c:2720      BLS L_303
.org 0x27D3
    LDI16 RP0,0xFFFF ; blocktris.c:2722      LDI16 RP0,0xFFFF
.org 0x27D7
    ST16 [0x8512],RP0 ; blocktris.c:2723      ST16 [c_73636F7265+0],RP0
.org 0x27DB
    JR +13 ; blocktris.c:2724      JR L_304
.org 0x27DD
    LD16 RP0,[0x8512] ; blocktris.c:2726      LD16 RP0,[c_73636F7265]
.org 0x27E1
    LDXI16 RP1,[RP3+0] ; blocktris.c:2727      LDXI16 RP1,[RP3+0]
.org 0x27E4
    ADD16 RP0,RP1 ; blocktris.c:2728      ADD16 RP0,RP1
.org 0x27E6
    ST16 [0x8512],RP0 ; blocktris.c:2729      ST16 [c_73636F7265+0],RP0
.org 0x27EA
    LD16 RP0,[0x8512] ; blocktris.c:2731      LD16 RP0,[c_73636F7265]
.org 0x27EE
    LD16 RP1,[0x8516] ; blocktris.c:2732      LD16 RP1,[c_62657374]
.org 0x27F2
    CMP16 RP0,RP1 ; blocktris.c:2733      CMP16 RP0,RP1
.org 0x27F4
    BLS +8 ; blocktris.c:2734      BLS L_305
.org 0x27F6
    LD16 RP0,[0x8512] ; blocktris.c:2736      LD16 RP0,[c_73636F7265]
.org 0x27FA
    ST16 [0x8516],RP0 ; blocktris.c:2737      ST16 [c_62657374+0],RP0
.org 0x27FE
    LDI16 RP0,0x0000 ; blocktris.c:2740      LDI16 RP0,0
.org 0x2802
    LDI16 RP1,0x0008 ; blocktris.c:2742      LDI16 RP1,8
.org 0x2806
    ADD16 RP3,RP1 ; blocktris.c:2743      ADD16 RP3,RP1
.org 0x2808
    RET ; blocktris.c:2744      RET
.org 0x2809
    LDI16 RP1,0x000C ; blocktris.c:2748      LDI16 RP1,12
.org 0x280D
    SUB16 RP3,RP1 ; blocktris.c:2749      SUB16 RP3,RP1
.org 0x280F
    LDI16 RP1,0xA000 ; blocktris.c:2750      LDI16 RP1,0xA000
.org 0x2813
    CMP16 RP3,RP1 ; blocktris.c:2751      CMP16 RP3,RP1
.org 0x2815
    BHS +3 ; blocktris.c:2752      BHS +3
.org 0x2817
    JMP 0x3A62 ; blocktris.c:2753      JMP __frame_fault
.org 0x281A
    LD R0,[0x8501] ; blocktris.c:2762      LD R0,[c_6F6C645F76616C6964]
.org 0x281E
    LDI R1,0x00 ; blocktris.c:2763      LDI R1,0
.org 0x2821
    OR R0,R1 ; blocktris.c:2764      OR R0,R1
.org 0x2823
    BNE +3 ; blocktris.c:2765      BNE +3
.org 0x2825
    JMP 0x28F7 ; blocktris.c:2766      JMP L_317
.org 0x2828
    LDI16 RP0,0x0000 ; blocktris.c:2767      LDI16 RP0,0x0000
.org 0x282C
    LDI R1,0x00 ; blocktris.c:2768      LDI R1,0
.org 0x282F
    STXI [RP3+0],R0 ; blocktris.c:2769      STXI [RP3+0],R0
.org 0x2832
    LDXI R0,[RP3+0] ; blocktris.c:2771      LDXI R0,[RP3+0]
.org 0x2835
    LDI R1,0x00 ; blocktris.c:2772      LDI R1,0
.org 0x2838
    LDI16 RP1,0x0004 ; blocktris.c:2773      LDI16 RP1,0x0004
.org 0x283C
    CMP16 RP0,RP1 ; blocktris.c:2774      CMP16 RP0,RP1
.org 0x283E
    BLT +3 ; blocktris.c:2775      BLT +3
.org 0x2840
    JMP 0x28EC ; blocktris.c:2776      JMP L_323
.org 0x2843
    LDI16 RP0,0x84F9 ; blocktris.c:2777      LDI16 RP0,c_6F6C645F78
.org 0x2847
    LDXI R2,[RP3+0] ; blocktris.c:2778      LDXI R2,[RP3+0]
.org 0x284A
    LDI R3,0x00 ; blocktris.c:2779      LDI R3,0
.org 0x284D
    ADD16 RP0,RP1 ; blocktris.c:2780      ADD16 RP0,RP1
.org 0x284F
    LDX R0,[RP0] ; blocktris.c:2781      LDX R0,[RP0]
.org 0x2851
    LDI R1,0x00 ; blocktris.c:2782      LDI R1,0
.org 0x2854
    LDI R1,0x00 ; blocktris.c:2783      LDI R1,0
.org 0x2857
    STXI [RP3+2],R0 ; blocktris.c:2784      STXI [RP3+2],R0
.org 0x285A
    LDI16 RP0,0x84FD ; blocktris.c:2785      LDI16 RP0,c_6F6C645F79
.org 0x285E
    LDXI R2,[RP3+0] ; blocktris.c:2786      LDXI R2,[RP3+0]
.org 0x2861
    LDI R3,0x00 ; blocktris.c:2787      LDI R3,0
.org 0x2864
    ADD16 RP0,RP1 ; blocktris.c:2788      ADD16 RP0,RP1
.org 0x2866
    LDX R0,[RP0] ; blocktris.c:2789      LDX R0,[RP0]
.org 0x2868
    LDI R1,0x00 ; blocktris.c:2790      LDI R1,0
.org 0x286B
    LDI R1,0x00 ; blocktris.c:2791      LDI R1,0
.org 0x286E
    STXI [RP3+1],R0 ; blocktris.c:2792      STXI [RP3+1],R0
.org 0x2871
    LDXI R0,[RP3+1] ; blocktris.c:2793      LDXI R0,[RP3+1]
.org 0x2874
    LDI R1,0x00 ; blocktris.c:2794      LDI R1,0
.org 0x2877
    LDI16 RP1,0x0014 ; blocktris.c:2795      LDI16 RP1,0x0014
.org 0x287B
    CMP16 RP0,RP1 ; blocktris.c:2796      CMP16 RP0,RP1
.org 0x287D
    BGE +92 ; blocktris.c:2797      BGE L_325
.org 0x287F
    LDI16 RP0,0x000A ; blocktris.c:2799      LDI16 RP0,0x000A
.org 0x2883
    LDXI R2,[RP3+2] ; blocktris.c:2800      LDXI R2,[RP3+2]
.org 0x2886
    LDI R3,0x00 ; blocktris.c:2801      LDI R3,0
.org 0x2889
    ADD16 RP0,RP1 ; blocktris.c:2802      ADD16 RP0,RP1
.org 0x288B
    LDI R1,0x00 ; blocktris.c:2803      LDI R1,0
.org 0x288E
    LDI R1,0x00 ; blocktris.c:2804      LDI R1,0
.org 0x2891
    PUSH16 RP0 ; blocktris.c:2805      PUSH16 RP0
.org 0x2893
    LDI16 RP0,0x0005 ; blocktris.c:2806      LDI16 RP0,0x0005
.org 0x2897
    LDXI R2,[RP3+1] ; blocktris.c:2807      LDXI R2,[RP3+1]
.org 0x289A
    LDI R3,0x00 ; blocktris.c:2808      LDI R3,0
.org 0x289D
    ADD16 RP0,RP1 ; blocktris.c:2809      ADD16 RP0,RP1
.org 0x289F
    LDI R1,0x00 ; blocktris.c:2810      LDI R1,0
.org 0x28A2
    LDI R1,0x00 ; blocktris.c:2811      LDI R1,0
.org 0x28A5
    PUSH16 RP0 ; blocktris.c:2812      PUSH16 RP0
.org 0x28A7
    LDI16 RP0,0x8402 ; blocktris.c:2813      LDI16 RP0,c_626F617264
.org 0x28AB
    PUSH16 RP0 ; blocktris.c:2814      PUSH16 RP0
.org 0x28AD
    LDI16 RP0,0x84E5 ; blocktris.c:2815      LDI16 RP0,c_726F775F62617365
.org 0x28B1
    LDXI R2,[RP3+1] ; blocktris.c:2816      LDXI R2,[RP3+1]
.org 0x28B4
    LDI R3,0x00 ; blocktris.c:2817      LDI R3,0
.org 0x28B7
    ADD16 RP0,RP1 ; blocktris.c:2818      ADD16 RP0,RP1
.org 0x28B9
    LDX R0,[RP0] ; blocktris.c:2819      LDX R0,[RP0]
.org 0x28BB
    LDI R1,0x00 ; blocktris.c:2820      LDI R1,0
.org 0x28BE
    LDXI R2,[RP3+2] ; blocktris.c:2821      LDXI R2,[RP3+2]
.org 0x28C1
    LDI R3,0x00 ; blocktris.c:2822      LDI R3,0
.org 0x28C4
    ADD16 RP0,RP1 ; blocktris.c:2823      ADD16 RP0,RP1
.org 0x28C6
    MOV16 RP1,RP0 ; blocktris.c:2824      MOV16 RP1,RP0
.org 0x28C8
    POP16 RP0 ; blocktris.c:2825      POP16 RP0
.org 0x28CA
    ADD16 RP0,RP1 ; blocktris.c:2826      ADD16 RP0,RP1
.org 0x28CC
    LDX R0,[RP0] ; blocktris.c:2827      LDX R0,[RP0]
.org 0x28CE
    LDI R1,0x00 ; blocktris.c:2828      LDI R1,0
.org 0x28D1
    LDI R1,0x00 ; blocktris.c:2829      LDI R1,0
.org 0x28D4
    PUSH16 RP0 ; blocktris.c:2830      PUSH16 RP0
.org 0x28D6
    CALL 0x1625 ; blocktris.c:2831      CALL c_707574
.org 0x28D9
    ADJSP +6 ; blocktris.c:2832      ADJSP +6
.org 0x28DB
    LDXI R0,[RP3+0] ; blocktris.c:2836      LDXI R0,[RP3+0]
.org 0x28DE
    LDI R1,0x00 ; blocktris.c:2837      LDI R1,0
.org 0x28E1
    INC16 RP0 ; blocktris.c:2838      INC16 RP0
.org 0x28E3
    LDI R1,0x00 ; blocktris.c:2839      LDI R1,0
.org 0x28E6
    STXI [RP3+0],R0 ; blocktris.c:2840      STXI [RP3+0],R0
.org 0x28E9
    JMP 0x2832 ; blocktris.c:2841      JMP L_321
.org 0x28EC
    LDI16 RP0,0x0000 ; blocktris.c:2844      LDI16 RP0,0x0000
.org 0x28F0
    LDI R1,0x00 ; blocktris.c:2845      LDI R1,0
.org 0x28F3
    ST [0x8501],R0 ; blocktris.c:2846      ST [c_6F6C645F76616C6964+0],R0
.org 0x28F7
    LD R0,[0x8504] ; blocktris.c:2849      LD R0,[c_6B696E64]
.org 0x28FB
    LDI R1,0x00 ; blocktris.c:2850      LDI R1,0
.org 0x28FE
    LDI R1,0x00 ; blocktris.c:2851      LDI R1,0
.org 0x2901
    PUSH16 RP0 ; blocktris.c:2852      PUSH16 RP0
.org 0x2903
    LD R0,[0x8505] ; blocktris.c:2853      LD R0,[c_726F74]
.org 0x2907
    LDI R1,0x00 ; blocktris.c:2854      LDI R1,0
.org 0x290A
    LDI R1,0x00 ; blocktris.c:2855      LDI R1,0
.org 0x290D
    PUSH16 RP0 ; blocktris.c:2856      PUSH16 RP0
.org 0x290F
    CALL 0x2002 ; blocktris.c:2857      CALL c_73686170655F62617365
.org 0x2912
    ADJSP +4 ; blocktris.c:2858      ADJSP +4
.org 0x2914
    LDI R1,0x00 ; blocktris.c:2859      LDI R1,0
.org 0x2917
    STXI [RP3+1],R0 ; blocktris.c:2860      STXI [RP3+1],R0
.org 0x291A
    LDI16 RP0,0x0000 ; blocktris.c:2861      LDI16 RP0,0x0000
.org 0x291E
    LDI R1,0x00 ; blocktris.c:2862      LDI R1,0
.org 0x2921
    STXI [RP3+0],R0 ; blocktris.c:2863      STXI [RP3+0],R0
.org 0x2924
    LDXI R0,[RP3+0] ; blocktris.c:2865      LDXI R0,[RP3+0]
.org 0x2927
    LDI R1,0x00 ; blocktris.c:2866      LDI R1,0
.org 0x292A
    LDI16 RP1,0x0004 ; blocktris.c:2867      LDI16 RP1,0x0004
.org 0x292E
    CMP16 RP0,RP1 ; blocktris.c:2868      CMP16 RP0,RP1
.org 0x2930
    BGE +77 ; blocktris.c:2869      BGE L_330
.org 0x2932
    LD16 RP0,[0x851A] ; blocktris.c:2871      LD16 RP0,[c_7079]
.org 0x2936
    PUSH16 RP0 ; blocktris.c:2872      PUSH16 RP0
.org 0x2938
    LDI16 RP0,0x8080 ; blocktris.c:2873      LDI16 RP0,c_73686170655F79
.org 0x293C
    PUSH16 RP0 ; blocktris.c:2874      PUSH16 RP0
.org 0x293E
    LDXI R0,[RP3+1] ; blocktris.c:2875      LDXI R0,[RP3+1]
.org 0x2941
    LDI R1,0x00 ; blocktris.c:2876      LDI R1,0
.org 0x2944
    LDXI R2,[RP3+0] ; blocktris.c:2877      LDXI R2,[RP3+0]
.org 0x2947
    LDI R3,0x00 ; blocktris.c:2878      LDI R3,0
.org 0x294A
    ADD16 RP0,RP1 ; blocktris.c:2879      ADD16 RP0,RP1
.org 0x294C
    MOV16 RP1,RP0 ; blocktris.c:2880      MOV16 RP1,RP0
.org 0x294E
    POP16 RP0 ; blocktris.c:2881      POP16 RP0
.org 0x2950
    ADD16 RP0,RP1 ; blocktris.c:2882      ADD16 RP0,RP1
.org 0x2952
    LDX R0,[RP0] ; blocktris.c:2883      LDX R0,[RP0]
.org 0x2954
    LDI R1,0x00 ; blocktris.c:2884      LDI R1,0
.org 0x2957
    MOV16 RP1,RP0 ; blocktris.c:2885      MOV16 RP1,RP0
.org 0x2959
    POP16 RP0 ; blocktris.c:2886      POP16 RP0
.org 0x295B
    ADD16 RP0,RP1 ; blocktris.c:2887      ADD16 RP0,RP1
.org 0x295D
    LDI16 RP1,0x0000 ; blocktris.c:2888      LDI16 RP1,0x0000
.org 0x2961
    CMP16 RP0,RP1 ; blocktris.c:2889      CMP16 RP0,RP1
.org 0x2963
    BGE +10 ; blocktris.c:2890      BGE L_332
.org 0x2965
    CALL 0x1B7B ; blocktris.c:2892      CALL c_67616D655F6F766572
.org 0x2968
    LDI16 RP0,0x0000 ; blocktris.c:2893      LDI16 RP0,0
.org 0x296C
    JMP 0x2D0C ; blocktris.c:2894      JMP L_307
.org 0x296F
    LDXI R0,[RP3+0] ; blocktris.c:2899      LDXI R0,[RP3+0]
.org 0x2972
    LDI R1,0x00 ; blocktris.c:2900      LDI R1,0
.org 0x2975
    INC16 RP0 ; blocktris.c:2901      INC16 RP0
.org 0x2977
    LDI R1,0x00 ; blocktris.c:2902      LDI R1,0
.org 0x297A
    STXI [RP3+0],R0 ; blocktris.c:2903      STXI [RP3+0],R0
.org 0x297D
    JR -91 ; blocktris.c:2904      JR L_328
.org 0x297F
    LDI16 RP0,0x0000 ; blocktris.c:2907      LDI16 RP0,0x0000
.org 0x2983
    LDI R1,0x00 ; blocktris.c:2908      LDI R1,0
.org 0x2986
    STXI [RP3+0],R0 ; blocktris.c:2909      STXI [RP3+0],R0
.org 0x2989
    LDXI R0,[RP3+0] ; blocktris.c:2911      LDXI R0,[RP3+0]
.org 0x298C
    LDI R1,0x00 ; blocktris.c:2912      LDI R1,0
.org 0x298F
    LDI16 RP1,0x0004 ; blocktris.c:2913      LDI16 RP1,0x0004
.org 0x2993
    CMP16 RP0,RP1 ; blocktris.c:2914      CMP16 RP0,RP1
.org 0x2995
    BLT +3 ; blocktris.c:2915      BLT +3
.org 0x2997
    JMP 0x2A82 ; blocktris.c:2916      JMP L_338
.org 0x299A
    LD16 RP0,[0x851A] ; blocktris.c:2917      LD16 RP0,[c_7079]
.org 0x299E
    PUSH16 RP0 ; blocktris.c:2918      PUSH16 RP0
.org 0x29A0
    LDI16 RP0,0x8080 ; blocktris.c:2919      LDI16 RP0,c_73686170655F79
.org 0x29A4
    LDXI R2,[RP3+1] ; blocktris.c:2920      LDXI R2,[RP3+1]
.org 0x29A7
    LDI R3,0x00 ; blocktris.c:2921      LDI R3,0
.org 0x29AA
    ADD16 RP0,RP1 ; blocktris.c:2922      ADD16 RP0,RP1
.org 0x29AC
    LDX R0,[RP0] ; blocktris.c:2923      LDX R0,[RP0]
.org 0x29AE
    LDI R1,0x00 ; blocktris.c:2924      LDI R1,0
.org 0x29B1
    MOV16 RP1,RP0 ; blocktris.c:2925      MOV16 RP1,RP0
.org 0x29B3
    POP16 RP0 ; blocktris.c:2926      POP16 RP0
.org 0x29B5
    ADD16 RP0,RP1 ; blocktris.c:2927      ADD16 RP0,RP1
.org 0x29B7
    STXI16 [RP3+6],RP0 ; blocktris.c:2928      STXI16 [RP3+6],RP0
.org 0x29BA
    LD16 RP0,[0x8518] ; blocktris.c:2929      LD16 RP0,[c_7078]
.org 0x29BE
    PUSH16 RP0 ; blocktris.c:2930      PUSH16 RP0
.org 0x29C0
    LDI16 RP0,0x8010 ; blocktris.c:2931      LDI16 RP0,c_73686170655F78
.org 0x29C4
    LDXI R2,[RP3+1] ; blocktris.c:2932      LDXI R2,[RP3+1]
.org 0x29C7
    LDI R3,0x00 ; blocktris.c:2933      LDI R3,0
.org 0x29CA
    ADD16 RP0,RP1 ; blocktris.c:2934      ADD16 RP0,RP1
.org 0x29CC
    LDX R0,[RP0] ; blocktris.c:2935      LDX R0,[RP0]
.org 0x29CE
    LDI R1,0x00 ; blocktris.c:2936      LDI R1,0
.org 0x29D1
    MOV16 RP1,RP0 ; blocktris.c:2937      MOV16 RP1,RP0
.org 0x29D3
    POP16 RP0 ; blocktris.c:2938      POP16 RP0
.org 0x29D5
    ADD16 RP0,RP1 ; blocktris.c:2939      ADD16 RP0,RP1
.org 0x29D7
    STXI16 [RP3+8],RP0 ; blocktris.c:2940      STXI16 [RP3+8],RP0
.org 0x29DA
    LDXI R0,[RP3+1] ; blocktris.c:2941      LDXI R0,[RP3+1]
.org 0x29DD
    LDI R1,0x00 ; blocktris.c:2942      LDI R1,0
.org 0x29E0
    INC16 RP0 ; blocktris.c:2943      INC16 RP0
.org 0x29E2
    LDI R1,0x00 ; blocktris.c:2944      LDI R1,0
.org 0x29E5
    STXI [RP3+1],R0 ; blocktris.c:2945      STXI [RP3+1],R0
.org 0x29E8
    LDI16 RP0,0x8402 ; blocktris.c:2946      LDI16 RP0,c_626F617264
.org 0x29EC
    PUSH16 RP0 ; blocktris.c:2947      PUSH16 RP0
.org 0x29EE
    LDI16 RP0,0x84E5 ; blocktris.c:2948      LDI16 RP0,c_726F775F62617365
.org 0x29F2
    LDXI16 RP1,[RP3+6] ; blocktris.c:2949      LDXI16 RP1,[RP3+6]
.org 0x29F5
    ADD16 RP0,RP1 ; blocktris.c:2950      ADD16 RP0,RP1
.org 0x29F7
    LDX R0,[RP0] ; blocktris.c:2951      LDX R0,[RP0]
.org 0x29F9
    LDI R1,0x00 ; blocktris.c:2952      LDI R1,0
.org 0x29FC
    LDXI16 RP1,[RP3+8] ; blocktris.c:2953      LDXI16 RP1,[RP3+8]
.org 0x29FF
    ADD16 RP0,RP1 ; blocktris.c:2954      ADD16 RP0,RP1
.org 0x2A01
    MOV16 RP1,RP0 ; blocktris.c:2955      MOV16 RP1,RP0
.org 0x2A03
    POP16 RP0 ; blocktris.c:2956      POP16 RP0
.org 0x2A05
    ADD16 RP0,RP1 ; blocktris.c:2957      ADD16 RP0,RP1
.org 0x2A07
    PUSH16 RP0 ; blocktris.c:2958      PUSH16 RP0
.org 0x2A09
    LD R0,[0x8504] ; blocktris.c:2959      LD R0,[c_6B696E64]
.org 0x2A0D
    LDI R1,0x00 ; blocktris.c:2960      LDI R1,0
.org 0x2A10
    INC16 RP0 ; blocktris.c:2961      INC16 RP0
.org 0x2A12
    INC16 RP0 ; blocktris.c:2962      INC16 RP0
.org 0x2A14
    LDI R1,0x00 ; blocktris.c:2963      LDI R1,0
.org 0x2A17
    LDI R1,0x00 ; blocktris.c:2964      LDI R1,0
.org 0x2A1A
    POP16 RP1 ; blocktris.c:2965      POP16 RP1
.org 0x2A1C
    STX [RP1],R0 ; blocktris.c:2966      STX [RP1],R0
.org 0x2A1E
    LDI16 RP0,0x84D1 ; blocktris.c:2967      LDI16 RP0,c_726F775F636F756E74
.org 0x2A22
    LDXI16 RP1,[RP3+6] ; blocktris.c:2968      LDXI16 RP1,[RP3+6]
.org 0x2A25
    ADD16 RP0,RP1 ; blocktris.c:2969      ADD16 RP0,RP1
.org 0x2A27
    PUSH16 RP0 ; blocktris.c:2970      PUSH16 RP0
.org 0x2A29
    LDX R0,[RP0] ; blocktris.c:2971      LDX R0,[RP0]
.org 0x2A2B
    LDI R1,0x00 ; blocktris.c:2972      LDI R1,0
.org 0x2A2E
    INC16 RP0 ; blocktris.c:2973      INC16 RP0
.org 0x2A30
    LDI R1,0x00 ; blocktris.c:2974      LDI R1,0
.org 0x2A33
    POP16 RP1 ; blocktris.c:2975      POP16 RP1
.org 0x2A35
    STX [RP1],R0 ; blocktris.c:2976      STX [RP1],R0
.org 0x2A37
    LDI16 RP0,0x000A ; blocktris.c:2977      LDI16 RP0,0x000A
.org 0x2A3B
    LDXI16 RP1,[RP3+8] ; blocktris.c:2978      LDXI16 RP1,[RP3+8]
.org 0x2A3E
    ADD16 RP0,RP1 ; blocktris.c:2979      ADD16 RP0,RP1
.org 0x2A40
    LDI R1,0x00 ; blocktris.c:2980      LDI R1,0
.org 0x2A43
    LDI R1,0x00 ; blocktris.c:2981      LDI R1,0
.org 0x2A46
    PUSH16 RP0 ; blocktris.c:2982      PUSH16 RP0
.org 0x2A48
    LDI16 RP0,0x0005 ; blocktris.c:2983      LDI16 RP0,0x0005
.org 0x2A4C
    LDXI16 RP1,[RP3+6] ; blocktris.c:2984      LDXI16 RP1,[RP3+6]
.org 0x2A4F
    ADD16 RP0,RP1 ; blocktris.c:2985      ADD16 RP0,RP1
.org 0x2A51
    LDI R1,0x00 ; blocktris.c:2986      LDI R1,0
.org 0x2A54
    LDI R1,0x00 ; blocktris.c:2987      LDI R1,0
.org 0x2A57
    PUSH16 RP0 ; blocktris.c:2988      PUSH16 RP0
.org 0x2A59
    LD R0,[0x8504] ; blocktris.c:2989      LD R0,[c_6B696E64]
.org 0x2A5D
    LDI R1,0x00 ; blocktris.c:2990      LDI R1,0
.org 0x2A60
    INC16 RP0 ; blocktris.c:2991      INC16 RP0
.org 0x2A62
    INC16 RP0 ; blocktris.c:2992      INC16 RP0
.org 0x2A64
    LDI R1,0x00 ; blocktris.c:2993      LDI R1,0
.org 0x2A67
    LDI R1,0x00 ; blocktris.c:2994      LDI R1,0
.org 0x2A6A
    PUSH16 RP0 ; blocktris.c:2995      PUSH16 RP0
.org 0x2A6C
    CALL 0x1625 ; blocktris.c:2996      CALL c_707574
.org 0x2A6F
    ADJSP +6 ; blocktris.c:2997      ADJSP +6
.org 0x2A71
    LDXI R0,[RP3+0] ; blocktris.c:3000      LDXI R0,[RP3+0]
.org 0x2A74
    LDI R1,0x00 ; blocktris.c:3001      LDI R1,0
.org 0x2A77
    INC16 RP0 ; blocktris.c:3002      INC16 RP0
.org 0x2A79
    LDI R1,0x00 ; blocktris.c:3003      LDI R1,0
.org 0x2A7C
    STXI [RP3+0],R0 ; blocktris.c:3004      STXI [RP3+0],R0
.org 0x2A7F
    JMP 0x2989 ; blocktris.c:3005      JMP L_336
.org 0x2A82
    LDI16 RP0,0x0000 ; blocktris.c:3008      LDI16 RP0,0x0000
.org 0x2A86
    LDI R1,0x00 ; blocktris.c:3009      LDI R1,0
.org 0x2A89
    STXI [RP3+3],R0 ; blocktris.c:3010      STXI [RP3+3],R0
.org 0x2A8C
    LDI16 RP0,0x0013 ; blocktris.c:3011      LDI16 RP0,0x0013
.org 0x2A90
    STXI16 [RP3+4],RP0 ; blocktris.c:3012      STXI16 [RP3+4],RP0
.org 0x2A93
    LDXI16 RP0,[RP3+4] ; blocktris.c:3014      LDXI16 RP0,[RP3+4]
.org 0x2A96
    LDI16 RP1,0x0000 ; blocktris.c:3015      LDI16 RP1,0x0000
.org 0x2A9A
    CMP16 RP0,RP1 ; blocktris.c:3016      CMP16 RP0,RP1
.org 0x2A9C
    BGE +3 ; blocktris.c:3017      BGE +3
.org 0x2A9E
    JMP 0x2BF0 ; blocktris.c:3018      JMP L_343
.org 0x2AA1
    LDI16 RP0,0x84D1 ; blocktris.c:3019      LDI16 RP0,c_726F775F636F756E74
.org 0x2AA5
    LDXI16 RP1,[RP3+4] ; blocktris.c:3020      LDXI16 RP1,[RP3+4]
.org 0x2AA8
    ADD16 RP0,RP1 ; blocktris.c:3021      ADD16 RP0,RP1
.org 0x2AAA
    LDX R0,[RP0] ; blocktris.c:3022      LDX R0,[RP0]
.org 0x2AAC
    LDI R1,0x00 ; blocktris.c:3023      LDI R1,0
.org 0x2AAF
    LDI16 RP1,0x000A ; blocktris.c:3024      LDI16 RP1,0x000A
.org 0x2AB3
    CMP16 RP0,RP1 ; blocktris.c:3025      CMP16 RP0,RP1
.org 0x2AB5
    BEQ +3 ; blocktris.c:3026      BEQ +3
.org 0x2AB7
    JMP 0x2BE5 ; blocktris.c:3027      JMP L_345
.org 0x2ABA
    LDXI R0,[RP3+3] ; blocktris.c:3028      LDXI R0,[RP3+3]
.org 0x2ABD
    LDI R1,0x00 ; blocktris.c:3029      LDI R1,0
.org 0x2AC0
    INC16 RP0 ; blocktris.c:3030      INC16 RP0
.org 0x2AC2
    LDI R1,0x00 ; blocktris.c:3031      LDI R1,0
.org 0x2AC5
    STXI [RP3+3],R0 ; blocktris.c:3032      STXI [RP3+3],R0
.org 0x2AC8
    LDXI16 RP0,[RP3+4] ; blocktris.c:3033      LDXI16 RP0,[RP3+4]
.org 0x2ACB
    STXI16 [RP3+6],RP0 ; blocktris.c:3034      STXI16 [RP3+6],RP0
.org 0x2ACE
    LDXI16 RP0,[RP3+6] ; blocktris.c:3036      LDXI16 RP0,[RP3+6]
.org 0x2AD1
    LDI16 RP1,0x0000 ; blocktris.c:3037      LDI16 RP1,0x0000
.org 0x2AD5
    CMP16 RP0,RP1 ; blocktris.c:3038      CMP16 RP0,RP1
.org 0x2AD7
    BGT +3 ; blocktris.c:3039      BGT +3
.org 0x2AD9
    JMP 0x2B91 ; blocktris.c:3040      JMP L_351
.org 0x2ADC
    LDI16 RP0,0x84D1 ; blocktris.c:3041      LDI16 RP0,c_726F775F636F756E74
.org 0x2AE0
    LDXI16 RP1,[RP3+6] ; blocktris.c:3042      LDXI16 RP1,[RP3+6]
.org 0x2AE3
    ADD16 RP0,RP1 ; blocktris.c:3043      ADD16 RP0,RP1
.org 0x2AE5
    PUSH16 RP0 ; blocktris.c:3044      PUSH16 RP0
.org 0x2AE7
    LDI16 RP0,0x84D1 ; blocktris.c:3045      LDI16 RP0,c_726F775F636F756E74
.org 0x2AEB
    PUSH16 RP0 ; blocktris.c:3046      PUSH16 RP0
.org 0x2AED
    LDXI16 RP0,[RP3+6] ; blocktris.c:3047      LDXI16 RP0,[RP3+6]
.org 0x2AF0
    DEC16 RP0 ; blocktris.c:3048      DEC16 RP0
.org 0x2AF2
    MOV16 RP1,RP0 ; blocktris.c:3049      MOV16 RP1,RP0
.org 0x2AF4
    POP16 RP0 ; blocktris.c:3050      POP16 RP0
.org 0x2AF6
    ADD16 RP0,RP1 ; blocktris.c:3051      ADD16 RP0,RP1
.org 0x2AF8
    LDX R0,[RP0] ; blocktris.c:3052      LDX R0,[RP0]
.org 0x2AFA
    LDI R1,0x00 ; blocktris.c:3053      LDI R1,0
.org 0x2AFD
    LDI R1,0x00 ; blocktris.c:3054      LDI R1,0
.org 0x2B00
    POP16 RP1 ; blocktris.c:3055      POP16 RP1
.org 0x2B02
    STX [RP1],R0 ; blocktris.c:3056      STX [RP1],R0
.org 0x2B04
    LDI16 RP0,0x0000 ; blocktris.c:3057      LDI16 RP0,0x0000
.org 0x2B08
    LDI R1,0x00 ; blocktris.c:3058      LDI R1,0
.org 0x2B0B
    STXI [RP3+2],R0 ; blocktris.c:3059      STXI [RP3+2],R0
.org 0x2B0E
    LDXI R0,[RP3+2] ; blocktris.c:3061      LDXI R0,[RP3+2]
.org 0x2B11
    LDI R1,0x00 ; blocktris.c:3062      LDI R1,0
.org 0x2B14
    LDI16 RP1,0x000A ; blocktris.c:3063      LDI16 RP1,0x000A
.org 0x2B18
    CMP16 RP0,RP1 ; blocktris.c:3064      CMP16 RP0,RP1
.org 0x2B1A
    BGE +106 ; blocktris.c:3065      BGE L_356
.org 0x2B1C
    LDI16 RP0,0x8402 ; blocktris.c:3067      LDI16 RP0,c_626F617264
.org 0x2B20
    PUSH16 RP0 ; blocktris.c:3068      PUSH16 RP0
.org 0x2B22
    LDI16 RP0,0x84E5 ; blocktris.c:3069      LDI16 RP0,c_726F775F62617365
.org 0x2B26
    LDXI16 RP1,[RP3+6] ; blocktris.c:3070      LDXI16 RP1,[RP3+6]
.org 0x2B29
    ADD16 RP0,RP1 ; blocktris.c:3071      ADD16 RP0,RP1
.org 0x2B2B
    LDX R0,[RP0] ; blocktris.c:3072      LDX R0,[RP0]
.org 0x2B2D
    LDI R1,0x00 ; blocktris.c:3073      LDI R1,0
.org 0x2B30
    LDXI R2,[RP3+2] ; blocktris.c:3074      LDXI R2,[RP3+2]
.org 0x2B33
    LDI R3,0x00 ; blocktris.c:3075      LDI R3,0
.org 0x2B36
    ADD16 RP0,RP1 ; blocktris.c:3076      ADD16 RP0,RP1
.org 0x2B38
    MOV16 RP1,RP0 ; blocktris.c:3077      MOV16 RP1,RP0
.org 0x2B3A
    POP16 RP0 ; blocktris.c:3078      POP16 RP0
.org 0x2B3C
    ADD16 RP0,RP1 ; blocktris.c:3079      ADD16 RP0,RP1
.org 0x2B3E
    PUSH16 RP0 ; blocktris.c:3080      PUSH16 RP0
.org 0x2B40
    LDI16 RP0,0x8402 ; blocktris.c:3081      LDI16 RP0,c_626F617264
.org 0x2B44
    PUSH16 RP0 ; blocktris.c:3082      PUSH16 RP0
.org 0x2B46
    LDI16 RP0,0x84E5 ; blocktris.c:3083      LDI16 RP0,c_726F775F62617365
.org 0x2B4A
    PUSH16 RP0 ; blocktris.c:3084      PUSH16 RP0
.org 0x2B4C
    LDXI16 RP0,[RP3+6] ; blocktris.c:3085      LDXI16 RP0,[RP3+6]
.org 0x2B4F
    DEC16 RP0 ; blocktris.c:3086      DEC16 RP0
.org 0x2B51
    MOV16 RP1,RP0 ; blocktris.c:3087      MOV16 RP1,RP0
.org 0x2B53
    POP16 RP0 ; blocktris.c:3088      POP16 RP0
.org 0x2B55
    ADD16 RP0,RP1 ; blocktris.c:3089      ADD16 RP0,RP1
.org 0x2B57
    LDX R0,[RP0] ; blocktris.c:3090      LDX R0,[RP0]
.org 0x2B59
    LDI R1,0x00 ; blocktris.c:3091      LDI R1,0
.org 0x2B5C
    LDXI R2,[RP3+2] ; blocktris.c:3092      LDXI R2,[RP3+2]
.org 0x2B5F
    LDI R3,0x00 ; blocktris.c:3093      LDI R3,0
.org 0x2B62
    ADD16 RP0,RP1 ; blocktris.c:3094      ADD16 RP0,RP1
.org 0x2B64
    MOV16 RP1,RP0 ; blocktris.c:3095      MOV16 RP1,RP0
.org 0x2B66
    POP16 RP0 ; blocktris.c:3096      POP16 RP0
.org 0x2B68
    ADD16 RP0,RP1 ; blocktris.c:3097      ADD16 RP0,RP1
.org 0x2B6A
    LDX R0,[RP0] ; blocktris.c:3098      LDX R0,[RP0]
.org 0x2B6C
    LDI R1,0x00 ; blocktris.c:3099      LDI R1,0
.org 0x2B6F
    LDI R1,0x00 ; blocktris.c:3100      LDI R1,0
.org 0x2B72
    POP16 RP1 ; blocktris.c:3101      POP16 RP1
.org 0x2B74
    STX [RP1],R0 ; blocktris.c:3102      STX [RP1],R0
.org 0x2B76
    LDXI R0,[RP3+2] ; blocktris.c:3104      LDXI R0,[RP3+2]
.org 0x2B79
    LDI R1,0x00 ; blocktris.c:3105      LDI R1,0
.org 0x2B7C
    INC16 RP0 ; blocktris.c:3106      INC16 RP0
.org 0x2B7E
    LDI R1,0x00 ; blocktris.c:3107      LDI R1,0
.org 0x2B81
    STXI [RP3+2],R0 ; blocktris.c:3108      STXI [RP3+2],R0
.org 0x2B84
    JR -120 ; blocktris.c:3109      JR L_354
.org 0x2B86
    LDXI16 RP0,[RP3+6] ; blocktris.c:3114      LDXI16 RP0,[RP3+6]
.org 0x2B89
    DEC16 RP0 ; blocktris.c:3115      DEC16 RP0
.org 0x2B8B
    STXI16 [RP3+6],RP0 ; blocktris.c:3116      STXI16 [RP3+6],RP0
.org 0x2B8E
    JMP 0x2ACE ; blocktris.c:3117      JMP L_349
.org 0x2B91
    LDI16 RP0,0x84D1 ; blocktris.c:3120      LDI16 RP0,c_726F775F636F756E74
.org 0x2B95
    PUSH16 RP0 ; blocktris.c:3121      PUSH16 RP0
.org 0x2B97
    LDI16 RP0,0x0000 ; blocktris.c:3122      LDI16 RP0,0x0000
.org 0x2B9B
    LDI R1,0x00 ; blocktris.c:3123      LDI R1,0
.org 0x2B9E
    POP16 RP1 ; blocktris.c:3124      POP16 RP1
.org 0x2BA0
    STX [RP1],R0 ; blocktris.c:3125      STX [RP1],R0
.org 0x2BA2
    LDI16 RP0,0x0000 ; blocktris.c:3126      LDI16 RP0,0x0000
.org 0x2BA6
    LDI R1,0x00 ; blocktris.c:3127      LDI R1,0
.org 0x2BA9
    STXI [RP3+2],R0 ; blocktris.c:3128      STXI [RP3+2],R0
.org 0x2BAC
    LDXI R0,[RP3+2] ; blocktris.c:3130      LDXI R0,[RP3+2]
.org 0x2BAF
    LDI R1,0x00 ; blocktris.c:3131      LDI R1,0
.org 0x2BB2
    LDI16 RP1,0x000A ; blocktris.c:3132      LDI16 RP1,0x000A
.org 0x2BB6
    CMP16 RP0,RP1 ; blocktris.c:3133      CMP16 RP0,RP1
.org 0x2BB8
    BGE +41 ; blocktris.c:3134      BGE L_360
.org 0x2BBA
    LDI16 RP0,0x8402 ; blocktris.c:3136      LDI16 RP0,c_626F617264
.org 0x2BBE
    LDXI R2,[RP3+2] ; blocktris.c:3137      LDXI R2,[RP3+2]
.org 0x2BC1
    LDI R3,0x00 ; blocktris.c:3138      LDI R3,0
.org 0x2BC4
    ADD16 RP0,RP1 ; blocktris.c:3139      ADD16 RP0,RP1
.org 0x2BC6
    PUSH16 RP0 ; blocktris.c:3140      PUSH16 RP0
.org 0x2BC8
    LDI16 RP0,0x0000 ; blocktris.c:3141      LDI16 RP0,0x0000
.org 0x2BCC
    LDI R1,0x00 ; blocktris.c:3142      LDI R1,0
.org 0x2BCF
    POP16 RP1 ; blocktris.c:3143      POP16 RP1
.org 0x2BD1
    STX [RP1],R0 ; blocktris.c:3144      STX [RP1],R0
.org 0x2BD3
    LDXI R0,[RP3+2] ; blocktris.c:3146      LDXI R0,[RP3+2]
.org 0x2BD6
    LDI R1,0x00 ; blocktris.c:3147      LDI R1,0
.org 0x2BD9
    INC16 RP0 ; blocktris.c:3148      INC16 RP0
.org 0x2BDB
    LDI R1,0x00 ; blocktris.c:3149      LDI R1,0
.org 0x2BDE
    STXI [RP3+2],R0 ; blocktris.c:3150      STXI [RP3+2],R0
.org 0x2BE1
    JR -55 ; blocktris.c:3151      JR L_358
.org 0x2BE3
    JR +8 ; blocktris.c:3155      JR L_346
.org 0x2BE5
    LDXI16 RP0,[RP3+4] ; blocktris.c:3157      LDXI16 RP0,[RP3+4]
.org 0x2BE8
    DEC16 RP0 ; blocktris.c:3158      DEC16 RP0
.org 0x2BEA
    STXI16 [RP3+4],RP0 ; blocktris.c:3159      STXI16 [RP3+4],RP0
.org 0x2BED
    JMP 0x2A93 ; blocktris.c:3163      JMP L_341
.org 0x2BF0
    LDXI R0,[RP3+3] ; blocktris.c:3166      LDXI R0,[RP3+3]
.org 0x2BF3
    LDI R1,0x00 ; blocktris.c:3167      LDI R1,0
.org 0x2BF6
    OR R0,R1 ; blocktris.c:3168      OR R0,R1
.org 0x2BF8
    BNE +3 ; blocktris.c:3169      BNE +3
.org 0x2BFA
    JMP 0x2CF4 ; blocktris.c:3170      JMP L_361
.org 0x2BFD
    LDI16 RP0,0x0001 ; blocktris.c:3171      LDI16 RP0,0x0001
.org 0x2C01
    LDI R1,0x00 ; blocktris.c:3172      LDI R1,0
.org 0x2C04
    ST [0x8502],R0 ; blocktris.c:3173      ST [c_64697274795F626F617264+0],R0
.org 0x2C08
    LD16 RP0,[0x8514] ; blocktris.c:3174      LD16 RP0,[c_6C696E6573]
.org 0x2C0C
    LDXI R2,[RP3+3] ; blocktris.c:3175      LDXI R2,[RP3+3]
.org 0x2C0F
    LDI R3,0x00 ; blocktris.c:3176      LDI R3,0
.org 0x2C12
    ADD16 RP0,RP1 ; blocktris.c:3177      ADD16 RP0,RP1
.org 0x2C14
    ST16 [0x8514],RP0 ; blocktris.c:3178      ST16 [c_6C696E6573+0],RP0
.org 0x2C18
    LDXI R0,[RP3+3] ; blocktris.c:3179      LDXI R0,[RP3+3]
.org 0x2C1B
    LDI R1,0x00 ; blocktris.c:3180      LDI R1,0
.org 0x2C1E
    LDI16 RP1,0x0001 ; blocktris.c:3181      LDI16 RP1,0x0001
.org 0x2C22
    CMP16 RP0,RP1 ; blocktris.c:3182      CMP16 RP0,RP1
.org 0x2C24
    BNE +23 ; blocktris.c:3183      BNE L_364
.org 0x2C26
    LDI16 RP0,0x0028 ; blocktris.c:3185      LDI16 RP0,0x0028
.org 0x2C2A
    LD R2,[0x8509] ; blocktris.c:3186      LD R2,[c_6C6576656C]
.org 0x2C2E
    LDI R3,0x00 ; blocktris.c:3187      LDI R3,0
.org 0x2C31
    CALL 0x3A65 ; blocktris.c:3188      CALL __mul
.org 0x2C34
    PUSH16 RP0 ; blocktris.c:3189      PUSH16 RP0
.org 0x2C36
    CALL 0x27A5 ; blocktris.c:3190      CALL c_6164645F73636F7265
.org 0x2C39
    ADJSP +2 ; blocktris.c:3191      ADJSP +2
.org 0x2C3B
    JR +95 ; blocktris.c:3192      JR L_365
.org 0x2C3D
    LDXI R0,[RP3+3] ; blocktris.c:3194      LDXI R0,[RP3+3]
.org 0x2C40
    LDI R1,0x00 ; blocktris.c:3195      LDI R1,0
.org 0x2C43
    LDI16 RP1,0x0002 ; blocktris.c:3196      LDI16 RP1,0x0002
.org 0x2C47
    CMP16 RP0,RP1 ; blocktris.c:3197      CMP16 RP0,RP1
.org 0x2C49
    BNE +23 ; blocktris.c:3198      BNE L_366
.org 0x2C4B
    LDI16 RP0,0x0064 ; blocktris.c:3200      LDI16 RP0,0x0064
.org 0x2C4F
    LD R2,[0x8509] ; blocktris.c:3201      LD R2,[c_6C6576656C]
.org 0x2C53
    LDI R3,0x00 ; blocktris.c:3202      LDI R3,0
.org 0x2C56
    CALL 0x3A65 ; blocktris.c:3203      CALL __mul
.org 0x2C59
    PUSH16 RP0 ; blocktris.c:3204      PUSH16 RP0
.org 0x2C5B
    CALL 0x27A5 ; blocktris.c:3205      CALL c_6164645F73636F7265
.org 0x2C5E
    ADJSP +2 ; blocktris.c:3206      ADJSP +2
.org 0x2C60
    JR +58 ; blocktris.c:3207      JR L_367
.org 0x2C62
    LDXI R0,[RP3+3] ; blocktris.c:3209      LDXI R0,[RP3+3]
.org 0x2C65
    LDI R1,0x00 ; blocktris.c:3210      LDI R1,0
.org 0x2C68
    LDI16 RP1,0x0003 ; blocktris.c:3211      LDI16 RP1,0x0003
.org 0x2C6C
    CMP16 RP0,RP1 ; blocktris.c:3212      CMP16 RP0,RP1
.org 0x2C6E
    BNE +23 ; blocktris.c:3213      BNE L_368
.org 0x2C70
    LDI16 RP0,0x012C ; blocktris.c:3215      LDI16 RP0,0x012C
.org 0x2C74
    LD R2,[0x8509] ; blocktris.c:3216      LD R2,[c_6C6576656C]
.org 0x2C78
    LDI R3,0x00 ; blocktris.c:3217      LDI R3,0
.org 0x2C7B
    CALL 0x3A65 ; blocktris.c:3218      CALL __mul
.org 0x2C7E
    PUSH16 RP0 ; blocktris.c:3219      PUSH16 RP0
.org 0x2C80
    CALL 0x27A5 ; blocktris.c:3220      CALL c_6164645F73636F7265
.org 0x2C83
    ADJSP +2 ; blocktris.c:3221      ADJSP +2
.org 0x2C85
    JR +21 ; blocktris.c:3222      JR L_369
.org 0x2C87
    LDI16 RP0,0x04B0 ; blocktris.c:3224      LDI16 RP0,0x04B0
.org 0x2C8B
    LD R2,[0x8509] ; blocktris.c:3225      LD R2,[c_6C6576656C]
.org 0x2C8F
    LDI R3,0x00 ; blocktris.c:3226      LDI R3,0
.org 0x2C92
    CALL 0x3A65 ; blocktris.c:3227      CALL __mul
.org 0x2C95
    PUSH16 RP0 ; blocktris.c:3228      PUSH16 RP0
.org 0x2C97
    CALL 0x27A5 ; blocktris.c:3229      CALL c_6164645F73636F7265
.org 0x2C9A
    ADJSP +2 ; blocktris.c:3230      ADJSP +2
.org 0x2C9C
    LD R0,[0x8509] ; blocktris.c:3234      LD R0,[c_6C6576656C]
.org 0x2CA0
    LDI R1,0x00 ; blocktris.c:3235      LDI R1,0
.org 0x2CA3
    LDI16 RP1,0x0014 ; blocktris.c:3236      LDI16 RP1,0x0014
.org 0x2CA7
    CMP16 RP0,RP1 ; blocktris.c:3237      CMP16 RP0,RP1
.org 0x2CA9
    BGE +57 ; blocktris.c:3238      BGE L_370
.org 0x2CAB
    LD16 RP0,[0x8514] ; blocktris.c:3240      LD16 RP0,[c_6C696E6573]
.org 0x2CAF
    LDI16 RP1,0x000A ; blocktris.c:3241      LDI16 RP1,0x000A
.org 0x2CB3
    CALL 0x3A9F ; blocktris.c:3242      CALL __udiv
.org 0x2CB6
    INC16 RP0 ; blocktris.c:3243      INC16 RP0
.org 0x2CB8
    LDI16 RP1,0x0014 ; blocktris.c:3244      LDI16 RP1,0x0014
.org 0x2CBC
    CMP16 RP0,RP1 ; blocktris.c:3245      CMP16 RP0,RP1
.org 0x2CBE
    BLS +13 ; blocktris.c:3246      BLS L_373
.org 0x2CC0
    LDI16 RP0,0x0014 ; blocktris.c:3248      LDI16 RP0,0x0014
.org 0x2CC4
    LDI R1,0x00 ; blocktris.c:3249      LDI R1,0
.org 0x2CC7
    ST [0x8509],R0 ; blocktris.c:3250      ST [c_6C6576656C+0],R0
.org 0x2CCB
    JR +23 ; blocktris.c:3251      JR L_374
.org 0x2CCD
    LD16 RP0,[0x8514] ; blocktris.c:3253      LD16 RP0,[c_6C696E6573]
.org 0x2CD1
    LDI16 RP1,0x000A ; blocktris.c:3254      LDI16 RP1,0x000A
.org 0x2CD5
    CALL 0x3A9F ; blocktris.c:3255      CALL __udiv
.org 0x2CD8
    INC16 RP0 ; blocktris.c:3256      INC16 RP0
.org 0x2CDA
    LDI R1,0x00 ; blocktris.c:3257      LDI R1,0
.org 0x2CDD
    LDI R1,0x00 ; blocktris.c:3258      LDI R1,0
.org 0x2CE0
    ST [0x8509],R0 ; blocktris.c:3259      ST [c_6C6576656C+0],R0
.org 0x2CE4
    LDI16 RP0,0x0003 ; blocktris.c:3263      LDI16 RP0,0x0003
.org 0x2CE8
    LDI R1,0x00 ; blocktris.c:3264      LDI R1,0
.org 0x2CEB
    PUSH16 RP0 ; blocktris.c:3265      PUSH16 RP0
.org 0x2CED
    CALL 0x1ADD ; blocktris.c:3266      CALL c_656666656374
.org 0x2CF0
    ADJSP +2 ; blocktris.c:3267      ADJSP +2
.org 0x2CF2
    JR +14 ; blocktris.c:3269      JR L_362
.org 0x2CF4
    LDI16 RP0,0x0002 ; blocktris.c:3271      LDI16 RP0,0x0002
.org 0x2CF8
    LDI R1,0x00 ; blocktris.c:3272      LDI R1,0
.org 0x2CFB
    PUSH16 RP0 ; blocktris.c:3273      PUSH16 RP0
.org 0x2CFD
    CALL 0x1ADD ; blocktris.c:3274      CALL c_656666656374
.org 0x2D00
    ADJSP +2 ; blocktris.c:3275      ADJSP +2
.org 0x2D02
    CALL 0x21D8 ; blocktris.c:3277      CALL c_687564
.org 0x2D05
    CALL 0x270F ; blocktris.c:3278      CALL c_737061776E
.org 0x2D08
    LDI16 RP0,0x0000 ; blocktris.c:3280      LDI16 RP0,0
.org 0x2D0C
    LDI16 RP1,0x000C ; blocktris.c:3282      LDI16 RP1,12
.org 0x2D10
    ADD16 RP3,RP1 ; blocktris.c:3283      ADD16 RP3,RP1
.org 0x2D12
    RET ; blocktris.c:3284      RET
.org 0x2D13
    LDI16 RP1,0x000C ; blocktris.c:3288      LDI16 RP1,12
.org 0x2D17
    SUB16 RP3,RP1 ; blocktris.c:3289      SUB16 RP3,RP1
.org 0x2D19
    LDI16 RP1,0xA000 ; blocktris.c:3290      LDI16 RP1,0xA000
.org 0x2D1D
    CMP16 RP3,RP1 ; blocktris.c:3291      CMP16 RP3,RP1
.org 0x2D1F
    BHS +3 ; blocktris.c:3292      BHS +3
.org 0x2D21
    JMP 0x3A62 ; blocktris.c:3293      JMP __frame_fault
.org 0x2D24
    LD16 RP0,[0x8518] ; blocktris.c:3295      LD16 RP0,[c_7078]
.org 0x2D28
    PUSH16 RP0 ; blocktris.c:3296      PUSH16 RP0
.org 0x2D2A
    LD16 RP0,[0x851A] ; blocktris.c:3297      LD16 RP0,[c_7079]
.org 0x2D2E
    INC16 RP0 ; blocktris.c:3298      INC16 RP0
.org 0x2D30
    PUSH16 RP0 ; blocktris.c:3299      PUSH16 RP0
.org 0x2D32
    LD R0,[0x8505] ; blocktris.c:3300      LD R0,[c_726F74]
.org 0x2D36
    LDI R1,0x00 ; blocktris.c:3301      LDI R1,0
.org 0x2D39
    LDI R1,0x00 ; blocktris.c:3302      LDI R1,0
.org 0x2D3C
    PUSH16 RP0 ; blocktris.c:3303      PUSH16 RP0
.org 0x2D3E
    CALL 0x2059 ; blocktris.c:3304      CALL c_66697473
.org 0x2D41
    ADJSP +6 ; blocktris.c:3305      ADJSP +6
.org 0x2D43
    OR R0,R1 ; blocktris.c:3306      OR R0,R1
.org 0x2D45
    BEQ +23 ; blocktris.c:3307      BEQ L_378
.org 0x2D47
    LD16 RP0,[0x851A] ; blocktris.c:3309      LD16 RP0,[c_7079]
.org 0x2D4B
    INC16 RP0 ; blocktris.c:3310      INC16 RP0
.org 0x2D4D
    ST16 [0x851A],RP0 ; blocktris.c:3311      ST16 [c_7079+0],RP0
.org 0x2D51
    LDI16 RP0,0x0001 ; blocktris.c:3312      LDI16 RP0,0x0001
.org 0x2D55
    LDI R1,0x00 ; blocktris.c:3313      LDI R1,0
.org 0x2D58
    ST [0x8503],R0 ; blocktris.c:3314      ST [c_6368616E676564+0],R0
.org 0x2D5C
    JR +3 ; blocktris.c:3316      JR L_379
.org 0x2D5E
    CALL 0x2809 ; blocktris.c:3318      CALL c_6C6F636B
.org 0x2D61
    LDI16 RP0,0x0000 ; blocktris.c:3321      LDI16 RP0,0
.org 0x2D65
    LDI16 RP1,0x000C ; blocktris.c:3323      LDI16 RP1,12
.org 0x2D69
    ADD16 RP3,RP1 ; blocktris.c:3324      ADD16 RP3,RP1
.org 0x2D6B
    RET ; blocktris.c:3325      RET
.org 0x2D6C
    LDI16 RP1,0x000C ; blocktris.c:3329      LDI16 RP1,12
.org 0x2D70
    SUB16 RP3,RP1 ; blocktris.c:3330      SUB16 RP3,RP1
.org 0x2D72
    LDI16 RP1,0xA000 ; blocktris.c:3331      LDI16 RP1,0xA000
.org 0x2D76
    CMP16 RP3,RP1 ; blocktris.c:3332      CMP16 RP3,RP1
.org 0x2D78
    BHS +3 ; blocktris.c:3333      BHS +3
.org 0x2D7A
    JMP 0x3A62 ; blocktris.c:3334      JMP __frame_fault
.org 0x2D7D
    LD R0,[0x8505] ; blocktris.c:3337      LD R0,[c_726F74]
.org 0x2D81
    LDI R1,0x00 ; blocktris.c:3338      LDI R1,0
.org 0x2D84
    INC16 RP0 ; blocktris.c:3339      INC16 RP0
.org 0x2D86
    ANDI R0,0x03 ; blocktris.c:3340      ANDI R0,3
.org 0x2D89
    LDI R1,0x00 ; blocktris.c:3341      LDI R1,0
.org 0x2D8C
    LDI R1,0x00 ; blocktris.c:3342      LDI R1,0
.org 0x2D8F
    LDI R1,0x00 ; blocktris.c:3343      LDI R1,0
.org 0x2D92
    STXI [RP3+0],R0 ; blocktris.c:3344      STXI [RP3+0],R0
.org 0x2D95
    LD16 RP0,[0x8518] ; blocktris.c:3345      LD16 RP0,[c_7078]
.org 0x2D99
    PUSH16 RP0 ; blocktris.c:3346      PUSH16 RP0
.org 0x2D9B
    LD16 RP0,[0x851A] ; blocktris.c:3347      LD16 RP0,[c_7079]
.org 0x2D9F
    PUSH16 RP0 ; blocktris.c:3348      PUSH16 RP0
.org 0x2DA1
    LDXI R0,[RP3+0] ; blocktris.c:3349      LDXI R0,[RP3+0]
.org 0x2DA4
    LDI R1,0x00 ; blocktris.c:3350      LDI R1,0
.org 0x2DA7
    LDI R1,0x00 ; blocktris.c:3351      LDI R1,0
.org 0x2DAA
    PUSH16 RP0 ; blocktris.c:3352      PUSH16 RP0
.org 0x2DAC
    CALL 0x2059 ; blocktris.c:3353      CALL c_66697473
.org 0x2DAF
    ADJSP +6 ; blocktris.c:3354      ADJSP +6
.org 0x2DB1
    OR R0,R1 ; blocktris.c:3355      OR R0,R1
.org 0x2DB3
    BEQ +16 ; blocktris.c:3356      BEQ L_385
.org 0x2DB5
    LDXI R0,[RP3+0] ; blocktris.c:3358      LDXI R0,[RP3+0]
.org 0x2DB8
    LDI R1,0x00 ; blocktris.c:3359      LDI R1,0
.org 0x2DBB
    LDI R1,0x00 ; blocktris.c:3360      LDI R1,0
.org 0x2DBE
    ST [0x8505],R0 ; blocktris.c:3361      ST [c_726F74+0],R0
.org 0x2DC2
    JMP 0x2EC1 ; blocktris.c:3362      JMP L_386
.org 0x2DC5
    LD16 RP0,[0x8518] ; blocktris.c:3364      LD16 RP0,[c_7078]
.org 0x2DC9
    DEC16 RP0 ; blocktris.c:3365      DEC16 RP0
.org 0x2DCB
    PUSH16 RP0 ; blocktris.c:3366      PUSH16 RP0
.org 0x2DCD
    LD16 RP0,[0x851A] ; blocktris.c:3367      LD16 RP0,[c_7079]
.org 0x2DD1
    PUSH16 RP0 ; blocktris.c:3368      PUSH16 RP0
.org 0x2DD3
    LDXI R0,[RP3+0] ; blocktris.c:3369      LDXI R0,[RP3+0]
.org 0x2DD6
    LDI R1,0x00 ; blocktris.c:3370      LDI R1,0
.org 0x2DD9
    LDI R1,0x00 ; blocktris.c:3371      LDI R1,0
.org 0x2DDC
    PUSH16 RP0 ; blocktris.c:3372      PUSH16 RP0
.org 0x2DDE
    CALL 0x2059 ; blocktris.c:3373      CALL c_66697473
.org 0x2DE1
    ADJSP +6 ; blocktris.c:3374      ADJSP +6
.org 0x2DE3
    OR R0,R1 ; blocktris.c:3375      OR R0,R1
.org 0x2DE5
    BEQ +26 ; blocktris.c:3376      BEQ L_387
.org 0x2DE7
    LD16 RP0,[0x8518] ; blocktris.c:3378      LD16 RP0,[c_7078]
.org 0x2DEB
    DEC16 RP0 ; blocktris.c:3379      DEC16 RP0
.org 0x2DED
    ST16 [0x8518],RP0 ; blocktris.c:3380      ST16 [c_7078+0],RP0
.org 0x2DF1
    LDXI R0,[RP3+0] ; blocktris.c:3381      LDXI R0,[RP3+0]
.org 0x2DF4
    LDI R1,0x00 ; blocktris.c:3382      LDI R1,0
.org 0x2DF7
    LDI R1,0x00 ; blocktris.c:3383      LDI R1,0
.org 0x2DFA
    ST [0x8505],R0 ; blocktris.c:3384      ST [c_726F74+0],R0
.org 0x2DFE
    JMP 0x2EC1 ; blocktris.c:3386      JMP L_388
.org 0x2E01
    LD16 RP0,[0x8518] ; blocktris.c:3388      LD16 RP0,[c_7078]
.org 0x2E05
    INC16 RP0 ; blocktris.c:3389      INC16 RP0
.org 0x2E07
    PUSH16 RP0 ; blocktris.c:3390      PUSH16 RP0
.org 0x2E09
    LD16 RP0,[0x851A] ; blocktris.c:3391      LD16 RP0,[c_7079]
.org 0x2E0D
    PUSH16 RP0 ; blocktris.c:3392      PUSH16 RP0
.org 0x2E0F
    LDXI R0,[RP3+0] ; blocktris.c:3393      LDXI R0,[RP3+0]
.org 0x2E12
    LDI R1,0x00 ; blocktris.c:3394      LDI R1,0
.org 0x2E15
    LDI R1,0x00 ; blocktris.c:3395      LDI R1,0
.org 0x2E18
    PUSH16 RP0 ; blocktris.c:3396      PUSH16 RP0
.org 0x2E1A
    CALL 0x2059 ; blocktris.c:3397      CALL c_66697473
.org 0x2E1D
    ADJSP +6 ; blocktris.c:3398      ADJSP +6
.org 0x2E1F
    OR R0,R1 ; blocktris.c:3399      OR R0,R1
.org 0x2E21
    BEQ +26 ; blocktris.c:3400      BEQ L_390
.org 0x2E23
    LD16 RP0,[0x8518] ; blocktris.c:3402      LD16 RP0,[c_7078]
.org 0x2E27
    INC16 RP0 ; blocktris.c:3403      INC16 RP0
.org 0x2E29
    ST16 [0x8518],RP0 ; blocktris.c:3404      ST16 [c_7078+0],RP0
.org 0x2E2D
    LDXI R0,[RP3+0] ; blocktris.c:3405      LDXI R0,[RP3+0]
.org 0x2E30
    LDI R1,0x00 ; blocktris.c:3406      LDI R1,0
.org 0x2E33
    LDI R1,0x00 ; blocktris.c:3407      LDI R1,0
.org 0x2E36
    ST [0x8505],R0 ; blocktris.c:3408      ST [c_726F74+0],R0
.org 0x2E3A
    JMP 0x2EC1 ; blocktris.c:3410      JMP L_391
.org 0x2E3D
    LD16 RP0,[0x8518] ; blocktris.c:3412      LD16 RP0,[c_7078]
.org 0x2E41
    DEC16 RP0 ; blocktris.c:3413      DEC16 RP0
.org 0x2E43
    DEC16 RP0 ; blocktris.c:3414      DEC16 RP0
.org 0x2E45
    PUSH16 RP0 ; blocktris.c:3415      PUSH16 RP0
.org 0x2E47
    LD16 RP0,[0x851A] ; blocktris.c:3416      LD16 RP0,[c_7079]
.org 0x2E4B
    PUSH16 RP0 ; blocktris.c:3417      PUSH16 RP0
.org 0x2E4D
    LDXI R0,[RP3+0] ; blocktris.c:3418      LDXI R0,[RP3+0]
.org 0x2E50
    LDI R1,0x00 ; blocktris.c:3419      LDI R1,0
.org 0x2E53
    LDI R1,0x00 ; blocktris.c:3420      LDI R1,0
.org 0x2E56
    PUSH16 RP0 ; blocktris.c:3421      PUSH16 RP0
.org 0x2E58
    CALL 0x2059 ; blocktris.c:3422      CALL c_66697473
.org 0x2E5B
    ADJSP +6 ; blocktris.c:3423      ADJSP +6
.org 0x2E5D
    OR R0,R1 ; blocktris.c:3424      OR R0,R1
.org 0x2E5F
    BEQ +27 ; blocktris.c:3425      BEQ L_393
.org 0x2E61
    LD16 RP0,[0x8518] ; blocktris.c:3427      LD16 RP0,[c_7078]
.org 0x2E65
    DEC16 RP0 ; blocktris.c:3428      DEC16 RP0
.org 0x2E67
    DEC16 RP0 ; blocktris.c:3429      DEC16 RP0
.org 0x2E69
    ST16 [0x8518],RP0 ; blocktris.c:3430      ST16 [c_7078+0],RP0
.org 0x2E6D
    LDXI R0,[RP3+0] ; blocktris.c:3431      LDXI R0,[RP3+0]
.org 0x2E70
    LDI R1,0x00 ; blocktris.c:3432      LDI R1,0
.org 0x2E73
    LDI R1,0x00 ; blocktris.c:3433      LDI R1,0
.org 0x2E76
    ST [0x8505],R0 ; blocktris.c:3434      ST [c_726F74+0],R0
.org 0x2E7A
    JR +69 ; blocktris.c:3436      JR L_394
.org 0x2E7C
    LD16 RP0,[0x8518] ; blocktris.c:3438      LD16 RP0,[c_7078]
.org 0x2E80
    INC16 RP0 ; blocktris.c:3439      INC16 RP0
.org 0x2E82
    INC16 RP0 ; blocktris.c:3440      INC16 RP0
.org 0x2E84
    PUSH16 RP0 ; blocktris.c:3441      PUSH16 RP0
.org 0x2E86
    LD16 RP0,[0x851A] ; blocktris.c:3442      LD16 RP0,[c_7079]
.org 0x2E8A
    PUSH16 RP0 ; blocktris.c:3443      PUSH16 RP0
.org 0x2E8C
    LDXI R0,[RP3+0] ; blocktris.c:3444      LDXI R0,[RP3+0]
.org 0x2E8F
    LDI R1,0x00 ; blocktris.c:3445      LDI R1,0
.org 0x2E92
    LDI R1,0x00 ; blocktris.c:3446      LDI R1,0
.org 0x2E95
    PUSH16 RP0 ; blocktris.c:3447      PUSH16 RP0
.org 0x2E97
    CALL 0x2059 ; blocktris.c:3448      CALL c_66697473
.org 0x2E9A
    ADJSP +6 ; blocktris.c:3449      ADJSP +6
.org 0x2E9C
    OR R0,R1 ; blocktris.c:3450      OR R0,R1
.org 0x2E9E
    BEQ +27 ; blocktris.c:3451      BEQ L_396
.org 0x2EA0
    LD16 RP0,[0x8518] ; blocktris.c:3453      LD16 RP0,[c_7078]
.org 0x2EA4
    INC16 RP0 ; blocktris.c:3454      INC16 RP0
.org 0x2EA6
    INC16 RP0 ; blocktris.c:3455      INC16 RP0
.org 0x2EA8
    ST16 [0x8518],RP0 ; blocktris.c:3456      ST16 [c_7078+0],RP0
.org 0x2EAC
    LDXI R0,[RP3+0] ; blocktris.c:3457      LDXI R0,[RP3+0]
.org 0x2EAF
    LDI R1,0x00 ; blocktris.c:3458      LDI R1,0
.org 0x2EB2
    LDI R1,0x00 ; blocktris.c:3459      LDI R1,0
.org 0x2EB5
    ST [0x8505],R0 ; blocktris.c:3460      ST [c_726F74+0],R0
.org 0x2EB9
    JR +6 ; blocktris.c:3462      JR L_397
.org 0x2EBB
    LDI16 RP0,0x0000 ; blocktris.c:3464      LDI16 RP0,0
.org 0x2EBF
    JR +29 ; blocktris.c:3465      JR L_381
.org 0x2EC1
    LDI16 RP0,0x0001 ; blocktris.c:3471      LDI16 RP0,0x0001
.org 0x2EC5
    LDI R1,0x00 ; blocktris.c:3472      LDI R1,0
.org 0x2EC8
    ST [0x8503],R0 ; blocktris.c:3473      ST [c_6368616E676564+0],R0
.org 0x2ECC
    LDI16 RP0,0x0001 ; blocktris.c:3474      LDI16 RP0,0x0001
.org 0x2ED0
    LDI R1,0x00 ; blocktris.c:3475      LDI R1,0
.org 0x2ED3
    PUSH16 RP0 ; blocktris.c:3476      PUSH16 RP0
.org 0x2ED5
    CALL 0x1ADD ; blocktris.c:3477      CALL c_656666656374
.org 0x2ED8
    ADJSP +2 ; blocktris.c:3478      ADJSP +2
.org 0x2EDA
    LDI16 RP0,0x0000 ; blocktris.c:3480      LDI16 RP0,0
.org 0x2EDE
    LDI16 RP1,0x000C ; blocktris.c:3482      LDI16 RP1,12
.org 0x2EE2
    ADD16 RP3,RP1 ; blocktris.c:3483      ADD16 RP3,RP1
.org 0x2EE4
    RET ; blocktris.c:3484      RET
.org 0x2EE5
    LDI16 RP1,0x000C ; blocktris.c:3488      LDI16 RP1,12
.org 0x2EE9
    SUB16 RP3,RP1 ; blocktris.c:3489      SUB16 RP3,RP1
.org 0x2EEB
    LDI16 RP1,0xA000 ; blocktris.c:3490      LDI16 RP1,0xA000
.org 0x2EEF
    CMP16 RP3,RP1 ; blocktris.c:3491      CMP16 RP3,RP1
.org 0x2EF1
    BHS +3 ; blocktris.c:3492      BHS +3
.org 0x2EF3
    JMP 0x3A62 ; blocktris.c:3493      JMP __frame_fault
.org 0x2EF6
    CALL 0x1A7E ; blocktris.c:3497      CALL c_73696C656E6365
.org 0x2EF9
    CALL 0x1699 ; blocktris.c:3498      CALL c_626C616E6B
.org 0x2EFC
    LDI16 RP0,0x0000 ; blocktris.c:3499      LDI16 RP0,0x0000
.org 0x2F00
    STXI16 [RP3+0],RP0 ; blocktris.c:3500      STXI16 [RP3+0],RP0
.org 0x2F03
    LDXI16 RP0,[RP3+0] ; blocktris.c:3502      LDXI16 RP0,[RP3+0]
.org 0x2F06
    LDI16 RP1,0x00C8 ; blocktris.c:3503      LDI16 RP1,0x00C8
.org 0x2F0A
    CMP16 RP0,RP1 ; blocktris.c:3504      CMP16 RP0,RP1
.org 0x2F0C
    BHS +32 ; blocktris.c:3505      BHS L_407
.org 0x2F0E
    LDI16 RP0,0x8402 ; blocktris.c:3507      LDI16 RP0,c_626F617264
.org 0x2F12
    LDXI16 RP1,[RP3+0] ; blocktris.c:3508      LDXI16 RP1,[RP3+0]
.org 0x2F15
    ADD16 RP0,RP1 ; blocktris.c:3509      ADD16 RP0,RP1
.org 0x2F17
    PUSH16 RP0 ; blocktris.c:3510      PUSH16 RP0
.org 0x2F19
    LDI16 RP0,0x0000 ; blocktris.c:3511      LDI16 RP0,0x0000
.org 0x2F1D
    LDI R1,0x00 ; blocktris.c:3512      LDI R1,0
.org 0x2F20
    POP16 RP1 ; blocktris.c:3513      POP16 RP1
.org 0x2F22
    STX [RP1],R0 ; blocktris.c:3514      STX [RP1],R0
.org 0x2F24
    LDXI16 RP0,[RP3+0] ; blocktris.c:3517      LDXI16 RP0,[RP3+0]
.org 0x2F27
    INC16 RP0 ; blocktris.c:3518      INC16 RP0
.org 0x2F29
    STXI16 [RP3+0],RP0 ; blocktris.c:3519      STXI16 [RP3+0],RP0
.org 0x2F2C
    JR -43 ; blocktris.c:3520      JR L_405
.org 0x2F2E
    LDI16 RP0,0x0000 ; blocktris.c:3523      LDI16 RP0,0x0000
.org 0x2F32
    LDI R1,0x00 ; blocktris.c:3524      LDI R1,0
.org 0x2F35
    STXI [RP3+2],R0 ; blocktris.c:3525      STXI [RP3+2],R0
.org 0x2F38
    LDXI R0,[RP3+2] ; blocktris.c:3527      LDXI R0,[RP3+2]
.org 0x2F3B
    LDI R1,0x00 ; blocktris.c:3528      LDI R1,0
.org 0x2F3E
    LDI16 RP1,0x0014 ; blocktris.c:3529      LDI16 RP1,0x0014
.org 0x2F42
    CMP16 RP0,RP1 ; blocktris.c:3530      CMP16 RP0,RP1
.org 0x2F44
    BGE +78 ; blocktris.c:3531      BGE L_412
.org 0x2F46
    LDI16 RP0,0x84E5 ; blocktris.c:3533      LDI16 RP0,c_726F775F62617365
.org 0x2F4A
    LDXI R2,[RP3+2] ; blocktris.c:3534      LDXI R2,[RP3+2]
.org 0x2F4D
    LDI R3,0x00 ; blocktris.c:3535      LDI R3,0
.org 0x2F50
    ADD16 RP0,RP1 ; blocktris.c:3536      ADD16 RP0,RP1
.org 0x2F52
    PUSH16 RP0 ; blocktris.c:3537      PUSH16 RP0
.org 0x2F54
    LDXI R0,[RP3+2] ; blocktris.c:3538      LDXI R0,[RP3+2]
.org 0x2F57
    LDI R1,0x00 ; blocktris.c:3539      LDI R1,0
.org 0x2F5A
    LDI16 RP1,0x000A ; blocktris.c:3540      LDI16 RP1,0x000A
.org 0x2F5E
    CALL 0x3A65 ; blocktris.c:3541      CALL __mul
.org 0x2F61
    LDI R1,0x00 ; blocktris.c:3542      LDI R1,0
.org 0x2F64
    LDI R1,0x00 ; blocktris.c:3543      LDI R1,0
.org 0x2F67
    POP16 RP1 ; blocktris.c:3544      POP16 RP1
.org 0x2F69
    STX [RP1],R0 ; blocktris.c:3545      STX [RP1],R0
.org 0x2F6B
    LDI16 RP0,0x84D1 ; blocktris.c:3546      LDI16 RP0,c_726F775F636F756E74
.org 0x2F6F
    LDXI R2,[RP3+2] ; blocktris.c:3547      LDXI R2,[RP3+2]
.org 0x2F72
    LDI R3,0x00 ; blocktris.c:3548      LDI R3,0
.org 0x2F75
    ADD16 RP0,RP1 ; blocktris.c:3549      ADD16 RP0,RP1
.org 0x2F77
    PUSH16 RP0 ; blocktris.c:3550      PUSH16 RP0
.org 0x2F79
    LDI16 RP0,0x0000 ; blocktris.c:3551      LDI16 RP0,0x0000
.org 0x2F7D
    LDI R1,0x00 ; blocktris.c:3552      LDI R1,0
.org 0x2F80
    POP16 RP1 ; blocktris.c:3553      POP16 RP1
.org 0x2F82
    STX [RP1],R0 ; blocktris.c:3554      STX [RP1],R0
.org 0x2F84
    LDXI R0,[RP3+2] ; blocktris.c:3557      LDXI R0,[RP3+2]
.org 0x2F87
    LDI R1,0x00 ; blocktris.c:3558      LDI R1,0
.org 0x2F8A
    INC16 RP0 ; blocktris.c:3559      INC16 RP0
.org 0x2F8C
    LDI R1,0x00 ; blocktris.c:3560      LDI R1,0
.org 0x2F8F
    STXI [RP3+2],R0 ; blocktris.c:3561      STXI [RP3+2],R0
.org 0x2F92
    JR -92 ; blocktris.c:3562      JR L_410
.org 0x2F94
    LDI16 RP0,0x0000 ; blocktris.c:3565      LDI16 RP0,0x0000
.org 0x2F98
    LDI R1,0x00 ; blocktris.c:3566      LDI R1,0
.org 0x2F9B
    ST [0x8501],R0 ; blocktris.c:3567      ST [c_6F6C645F76616C6964+0],R0
.org 0x2F9F
    LDI16 RP0,0x0000 ; blocktris.c:3568      LDI16 RP0,0x0000
.org 0x2FA3
    LDI R1,0x00 ; blocktris.c:3569      LDI R1,0
.org 0x2FA6
    ST [0x8502],R0 ; blocktris.c:3570      ST [c_64697274795F626F617264+0],R0
.org 0x2FAA
    LDI16 RP0,0x0000 ; blocktris.c:3571      LDI16 RP0,0x0000
.org 0x2FAE
    ST16 [0x8512],RP0 ; blocktris.c:3572      ST16 [c_73636F7265+0],RP0
.org 0x2FB2
    LDI16 RP0,0x0000 ; blocktris.c:3573      LDI16 RP0,0x0000
.org 0x2FB6
    ST16 [0x8514],RP0 ; blocktris.c:3574      ST16 [c_6C696E6573+0],RP0
.org 0x2FBA
    LDI16 RP0,0x0001 ; blocktris.c:3575      LDI16 RP0,0x0001
.org 0x2FBE
    LDI R1,0x00 ; blocktris.c:3576      LDI R1,0
.org 0x2FC1
    ST [0x8509],R0 ; blocktris.c:3577      ST [c_6C6576656C+0],R0
.org 0x2FC5
    LDI16 RP0,0x0007 ; blocktris.c:3578      LDI16 RP0,0x0007
.org 0x2FC9
    LDI R1,0x00 ; blocktris.c:3579      LDI R1,0
.org 0x2FCC
    ST [0x8507],R0 ; blocktris.c:3580      ST [c_6261675F706F73+0],R0
.org 0x2FD0
    CALL 0x1EB9 ; blocktris.c:3581      CALL c_74616B65
.org 0x2FD3
    LDI R1,0x00 ; blocktris.c:3582      LDI R1,0
.org 0x2FD6
    ST [0x8506],R0 ; blocktris.c:3583      ST [c_6E6578745F7069656365+0],R0
.org 0x2FDA
    LDI16 RP0,0x0001 ; blocktris.c:3584      LDI16 RP0,0x0001
.org 0x2FDE
    LDI R1,0x00 ; blocktris.c:3585      LDI R1,0
.org 0x2FE1
    ST [0x8508],R0 ; blocktris.c:3586      ST [c_7374617465+0],R0
.org 0x2FE5
    LDI16 RP0,0x0000 ; blocktris.c:3587      LDI16 RP0,0x0000
.org 0x2FE9
    LDI R1,0x00 ; blocktris.c:3588      LDI R1,0
.org 0x2FEC
    ST [0x850F],R0 ; blocktris.c:3589      ST [c_73746570+0],R0
.org 0x2FF0
    LDI16 RP0,0x0000 ; blocktris.c:3590      LDI16 RP0,0x0000
.org 0x2FF4
    LDI R1,0x00 ; blocktris.c:3591      LDI R1,0
.org 0x2FF7
    ST [0x8510],R0 ; blocktris.c:3592      ST [c_6D636C6F636B+0],R0
.org 0x2FFB
    LDI16 RP0,0x000A ; blocktris.c:3593      LDI16 RP0,0x000A
.org 0x2FFF
    LDI R1,0x00 ; blocktris.c:3594      LDI R1,0
.org 0x3002
    PUSH16 RP0 ; blocktris.c:3595      PUSH16 RP0
.org 0x3004
    LDI16 RP0,0x0002 ; blocktris.c:3596      LDI16 RP0,0x0002
.org 0x3008
    LDI R1,0x00 ; blocktris.c:3597      LDI R1,0
.org 0x300B
    PUSH16 RP0 ; blocktris.c:3598      PUSH16 RP0
.org 0x300D
    LDI16 RP0,0x3AF4 ; blocktris.c:3599      LDI16 RP0,str_2
.org 0x3011
    PUSH16 RP0 ; blocktris.c:3600      PUSH16 RP0
.org 0x3013
    CALL 0x1308 ; blocktris.c:3601      CALL c_746578745F6174
.org 0x3016
    ADJSP +6 ; blocktris.c:3602      ADJSP +6
.org 0x3018
    LDI16 RP0,0x0017 ; blocktris.c:3603      LDI16 RP0,0x0017
.org 0x301C
    LDI R1,0x00 ; blocktris.c:3604      LDI R1,0
.org 0x301F
    PUSH16 RP0 ; blocktris.c:3605      PUSH16 RP0
.org 0x3021
    LDI16 RP0,0x0004 ; blocktris.c:3606      LDI16 RP0,0x0004
.org 0x3025
    LDI R1,0x00 ; blocktris.c:3607      LDI R1,0
.org 0x3028
    PUSH16 RP0 ; blocktris.c:3608      PUSH16 RP0
.org 0x302A
    LDI16 RP0,0x3AFF ; blocktris.c:3609      LDI16 RP0,str_3
.org 0x302E
    PUSH16 RP0 ; blocktris.c:3610      PUSH16 RP0
.org 0x3030
    CALL 0x1308 ; blocktris.c:3611      CALL c_746578745F6174
.org 0x3033
    ADJSP +6 ; blocktris.c:3612      ADJSP +6
.org 0x3035
    LDI16 RP0,0x0017 ; blocktris.c:3613      LDI16 RP0,0x0017
.org 0x3039
    LDI R1,0x00 ; blocktris.c:3614      LDI R1,0
.org 0x303C
    PUSH16 RP0 ; blocktris.c:3615      PUSH16 RP0
.org 0x303E
    LDI16 RP0,0x0008 ; blocktris.c:3616      LDI16 RP0,0x0008
.org 0x3042
    LDI R1,0x00 ; blocktris.c:3617      LDI R1,0
.org 0x3045
    PUSH16 RP0 ; blocktris.c:3618      PUSH16 RP0
.org 0x3047
    LDI16 RP0,0x3B05 ; blocktris.c:3619      LDI16 RP0,str_4
.org 0x304B
    PUSH16 RP0 ; blocktris.c:3620      PUSH16 RP0
.org 0x304D
    CALL 0x1308 ; blocktris.c:3621      CALL c_746578745F6174
.org 0x3050
    ADJSP +6 ; blocktris.c:3622      ADJSP +6
.org 0x3052
    LDI16 RP0,0x0017 ; blocktris.c:3623      LDI16 RP0,0x0017
.org 0x3056
    LDI R1,0x00 ; blocktris.c:3624      LDI R1,0
.org 0x3059
    PUSH16 RP0 ; blocktris.c:3625      PUSH16 RP0
.org 0x305B
    LDI16 RP0,0x000C ; blocktris.c:3626      LDI16 RP0,0x000C
.org 0x305F
    LDI R1,0x00 ; blocktris.c:3627      LDI R1,0
.org 0x3062
    PUSH16 RP0 ; blocktris.c:3628      PUSH16 RP0
.org 0x3064
    LDI16 RP0,0x3B0B ; blocktris.c:3629      LDI16 RP0,str_5
.org 0x3068
    PUSH16 RP0 ; blocktris.c:3630      PUSH16 RP0
.org 0x306A
    CALL 0x1308 ; blocktris.c:3631      CALL c_746578745F6174
.org 0x306D
    ADJSP +6 ; blocktris.c:3632      ADJSP +6
.org 0x306F
    LDI16 RP0,0x0017 ; blocktris.c:3633      LDI16 RP0,0x0017
.org 0x3073
    LDI R1,0x00 ; blocktris.c:3634      LDI R1,0
.org 0x3076
    PUSH16 RP0 ; blocktris.c:3635      PUSH16 RP0
.org 0x3078
    LDI16 RP0,0x0010 ; blocktris.c:3636      LDI16 RP0,0x0010
.org 0x307C
    LDI R1,0x00 ; blocktris.c:3637      LDI R1,0
.org 0x307F
    PUSH16 RP0 ; blocktris.c:3638      PUSH16 RP0
.org 0x3081
    LDI16 RP0,0x3B11 ; blocktris.c:3639      LDI16 RP0,str_6
.org 0x3085
    PUSH16 RP0 ; blocktris.c:3640      PUSH16 RP0
.org 0x3087
    CALL 0x1308 ; blocktris.c:3641      CALL c_746578745F6174
.org 0x308A
    ADJSP +6 ; blocktris.c:3642      ADJSP +6
.org 0x308C
    LDI16 RP0,0x0017 ; blocktris.c:3643      LDI16 RP0,0x0017
.org 0x3090
    LDI R1,0x00 ; blocktris.c:3644      LDI R1,0
.org 0x3093
    PUSH16 RP0 ; blocktris.c:3645      PUSH16 RP0
.org 0x3095
    LDI16 RP0,0x0015 ; blocktris.c:3646      LDI16 RP0,0x0015
.org 0x3099
    LDI R1,0x00 ; blocktris.c:3647      LDI R1,0
.org 0x309C
    PUSH16 RP0 ; blocktris.c:3648      PUSH16 RP0
.org 0x309E
    LDI16 RP0,0x3B16 ; blocktris.c:3649      LDI16 RP0,str_7
.org 0x30A2
    PUSH16 RP0 ; blocktris.c:3650      PUSH16 RP0
.org 0x30A4
    CALL 0x1308 ; blocktris.c:3651      CALL c_746578745F6174
.org 0x30A7
    ADJSP +6 ; blocktris.c:3652      ADJSP +6
.org 0x30A9
    LDI16 RP0,0x0003 ; blocktris.c:3653      LDI16 RP0,0x0003
.org 0x30AD
    LDI R1,0x00 ; blocktris.c:3654      LDI R1,0
.org 0x30B0
    PUSH16 RP0 ; blocktris.c:3655      PUSH16 RP0
.org 0x30B2
    LDI16 RP0,0x001B ; blocktris.c:3656      LDI16 RP0,0x001B
.org 0x30B6
    LDI R1,0x00 ; blocktris.c:3657      LDI R1,0
.org 0x30B9
    PUSH16 RP0 ; blocktris.c:3658      PUSH16 RP0
.org 0x30BB
    LDI16 RP0,0x3B1B ; blocktris.c:3659      LDI16 RP0,str_8
.org 0x30BF
    PUSH16 RP0 ; blocktris.c:3660      PUSH16 RP0
.org 0x30C1
    CALL 0x1308 ; blocktris.c:3661      CALL c_746578745F6174
.org 0x30C4
    ADJSP +6 ; blocktris.c:3662      ADJSP +6
.org 0x30C6
    LDI16 RP0,0x0003 ; blocktris.c:3663      LDI16 RP0,0x0003
.org 0x30CA
    LDI R1,0x00 ; blocktris.c:3664      LDI R1,0
.org 0x30CD
    PUSH16 RP0 ; blocktris.c:3665      PUSH16 RP0
.org 0x30CF
    LDI16 RP0,0x001C ; blocktris.c:3666      LDI16 RP0,0x001C
.org 0x30D3
    LDI R1,0x00 ; blocktris.c:3667      LDI R1,0
.org 0x30D6
    PUSH16 RP0 ; blocktris.c:3668      PUSH16 RP0
.org 0x30D8
    LDI16 RP0,0x3B32 ; blocktris.c:3669      LDI16 RP0,str_9
.org 0x30DC
    PUSH16 RP0 ; blocktris.c:3670      PUSH16 RP0
.org 0x30DE
    CALL 0x1308 ; blocktris.c:3671      CALL c_746578745F6174
.org 0x30E1
    ADJSP +6 ; blocktris.c:3672      ADJSP +6
.org 0x30E3
    LDI16 RP0,0x0004 ; blocktris.c:3673      LDI16 RP0,0x0004
.org 0x30E7
    LDI R1,0x00 ; blocktris.c:3674      LDI R1,0
.org 0x30EA
    STXI [RP3+2],R0 ; blocktris.c:3675      STXI [RP3+2],R0
.org 0x30ED
    LDXI R0,[RP3+2] ; blocktris.c:3677      LDXI R0,[RP3+2]
.org 0x30F0
    LDI R1,0x00 ; blocktris.c:3678      LDI R1,0
.org 0x30F3
    LDI16 RP1,0x001A ; blocktris.c:3679      LDI16 RP1,0x001A
.org 0x30F7
    CMP16 RP0,RP1 ; blocktris.c:3680      CMP16 RP0,RP1
.org 0x30F9
    BGE +84 ; blocktris.c:3681      BGE L_417
.org 0x30FB
    LDI16 RP0,0x0009 ; blocktris.c:3683      LDI16 RP0,0x0009
.org 0x30FF
    LDI R1,0x00 ; blocktris.c:3684      LDI R1,0
.org 0x3102
    PUSH16 RP0 ; blocktris.c:3685      PUSH16 RP0
.org 0x3104
    LDXI R0,[RP3+2] ; blocktris.c:3686      LDXI R0,[RP3+2]
.org 0x3107
    LDI R1,0x00 ; blocktris.c:3687      LDI R1,0
.org 0x310A
    LDI R1,0x00 ; blocktris.c:3688      LDI R1,0
.org 0x310D
    PUSH16 RP0 ; blocktris.c:3689      PUSH16 RP0
.org 0x310F
    LDI16 RP0,0x0009 ; blocktris.c:3690      LDI16 RP0,0x0009
.org 0x3113
    LDI R1,0x00 ; blocktris.c:3691      LDI R1,0
.org 0x3116
    PUSH16 RP0 ; blocktris.c:3692      PUSH16 RP0
.org 0x3118
    CALL 0x1625 ; blocktris.c:3693      CALL c_707574
.org 0x311B
    ADJSP +6 ; blocktris.c:3694      ADJSP +6
.org 0x311D
    LDI16 RP0,0x0014 ; blocktris.c:3695      LDI16 RP0,0x0014
.org 0x3121
    LDI R1,0x00 ; blocktris.c:3696      LDI R1,0
.org 0x3124
    PUSH16 RP0 ; blocktris.c:3697      PUSH16 RP0
.org 0x3126
    LDXI R0,[RP3+2] ; blocktris.c:3698      LDXI R0,[RP3+2]
.org 0x3129
    LDI R1,0x00 ; blocktris.c:3699      LDI R1,0
.org 0x312C
    LDI R1,0x00 ; blocktris.c:3700      LDI R1,0
.org 0x312F
    PUSH16 RP0 ; blocktris.c:3701      PUSH16 RP0
.org 0x3131
    LDI16 RP0,0x0009 ; blocktris.c:3702      LDI16 RP0,0x0009
.org 0x3135
    LDI R1,0x00 ; blocktris.c:3703      LDI R1,0
.org 0x3138
    PUSH16 RP0 ; blocktris.c:3704      PUSH16 RP0
.org 0x313A
    CALL 0x1625 ; blocktris.c:3705      CALL c_707574
.org 0x313D
    ADJSP +6 ; blocktris.c:3706      ADJSP +6
.org 0x313F
    LDXI R0,[RP3+2] ; blocktris.c:3709      LDXI R0,[RP3+2]
.org 0x3142
    LDI R1,0x00 ; blocktris.c:3710      LDI R1,0
.org 0x3145
    INC16 RP0 ; blocktris.c:3711      INC16 RP0
.org 0x3147
    LDI R1,0x00 ; blocktris.c:3712      LDI R1,0
.org 0x314A
    STXI [RP3+2],R0 ; blocktris.c:3713      STXI [RP3+2],R0
.org 0x314D
    JR -98 ; blocktris.c:3714      JR L_415
.org 0x314F
    LDI16 RP0,0x000A ; blocktris.c:3717      LDI16 RP0,0x000A
.org 0x3153
    LDI R1,0x00 ; blocktris.c:3718      LDI R1,0
.org 0x3156
    STXI [RP3+2],R0 ; blocktris.c:3719      STXI [RP3+2],R0
.org 0x3159
    LDXI R0,[RP3+2] ; blocktris.c:3721      LDXI R0,[RP3+2]
.org 0x315C
    LDI R1,0x00 ; blocktris.c:3722      LDI R1,0
.org 0x315F
    LDI16 RP1,0x0014 ; blocktris.c:3723      LDI16 RP1,0x0014
.org 0x3163
    CMP16 RP0,RP1 ; blocktris.c:3724      CMP16 RP0,RP1
.org 0x3165
    BGE +50 ; blocktris.c:3725      BGE L_422
.org 0x3167
    LDXI R0,[RP3+2] ; blocktris.c:3727      LDXI R0,[RP3+2]
.org 0x316A
    LDI R1,0x00 ; blocktris.c:3728      LDI R1,0
.org 0x316D
    LDI R1,0x00 ; blocktris.c:3729      LDI R1,0
.org 0x3170
    PUSH16 RP0 ; blocktris.c:3730      PUSH16 RP0
.org 0x3172
    LDI16 RP0,0x0019 ; blocktris.c:3731      LDI16 RP0,0x0019
.org 0x3176
    LDI R1,0x00 ; blocktris.c:3732      LDI R1,0
.org 0x3179
    PUSH16 RP0 ; blocktris.c:3733      PUSH16 RP0
.org 0x317B
    LDI16 RP0,0x0009 ; blocktris.c:3734      LDI16 RP0,0x0009
.org 0x317F
    LDI R1,0x00 ; blocktris.c:3735      LDI R1,0
.org 0x3182
    PUSH16 RP0 ; blocktris.c:3736      PUSH16 RP0
.org 0x3184
    CALL 0x1625 ; blocktris.c:3737      CALL c_707574
.org 0x3187
    ADJSP +6 ; blocktris.c:3738      ADJSP +6
.org 0x3189
    LDXI R0,[RP3+2] ; blocktris.c:3740      LDXI R0,[RP3+2]
.org 0x318C
    LDI R1,0x00 ; blocktris.c:3741      LDI R1,0
.org 0x318F
    INC16 RP0 ; blocktris.c:3742      INC16 RP0
.org 0x3191
    LDI R1,0x00 ; blocktris.c:3743      LDI R1,0
.org 0x3194
    STXI [RP3+2],R0 ; blocktris.c:3744      STXI [RP3+2],R0
.org 0x3197
    JR -64 ; blocktris.c:3745      JR L_420
.org 0x3199
    CALL 0x21D8 ; blocktris.c:3748      CALL c_687564
.org 0x319C
    CALL 0x270F ; blocktris.c:3749      CALL c_737061776E
.org 0x319F
    CALL 0x23D2 ; blocktris.c:3750      CALL c_72656E646572
.org 0x31A2
    LDI16 RP0,0xF100 ; blocktris.c:3751      LDI16 RP0,0xF100
.org 0x31A6
    PUSH16 RP0 ; blocktris.c:3752      PUSH16 RP0
.org 0x31A8
    LDI16 RP0,0x0005 ; blocktris.c:3753      LDI16 RP0,0x0005
.org 0x31AC
    LDI R1,0x00 ; blocktris.c:3754      LDI R1,0
.org 0x31AF
    POP16 RP1 ; blocktris.c:3755      POP16 RP1
.org 0x31B1
    STX [RP1],R0 ; blocktris.c:3756      STX [RP1],R0
.org 0x31B3
    LDI16 RP0,0x0000 ; blocktris.c:3758      LDI16 RP0,0
.org 0x31B7
    LDI16 RP1,0x000C ; blocktris.c:3760      LDI16 RP1,12
.org 0x31BB
    ADD16 RP3,RP1 ; blocktris.c:3761      ADD16 RP3,RP1
.org 0x31BD
    RET ; blocktris.c:3762      RET
.org 0x31BE
    LDI16 RP1,0x000C ; blocktris.c:3766      LDI16 RP1,12
.org 0x31C2
    SUB16 RP3,RP1 ; blocktris.c:3767      SUB16 RP3,RP1
.org 0x31C4
    LDI16 RP1,0xA000 ; blocktris.c:3768      LDI16 RP1,0xA000
.org 0x31C8
    CMP16 RP3,RP1 ; blocktris.c:3769      CMP16 RP3,RP1
.org 0x31CA
    BHS +3 ; blocktris.c:3770      BHS +3
.org 0x31CC
    JMP 0x3A62 ; blocktris.c:3771      JMP __frame_fault
.org 0x31CF
    CALL 0x1699 ; blocktris.c:3773      CALL c_626C616E6B
.org 0x31D2
    LDI16 RP0,0x000E ; blocktris.c:3774      LDI16 RP0,0x000E
.org 0x31D6
    LDI R1,0x00 ; blocktris.c:3775      LDI R1,0
.org 0x31D9
    PUSH16 RP0 ; blocktris.c:3776      PUSH16 RP0
.org 0x31DB
    LDI16 RP0,0x0005 ; blocktris.c:3777      LDI16 RP0,0x0005
.org 0x31DF
    LDI R1,0x00 ; blocktris.c:3778      LDI R1,0
.org 0x31E2
    PUSH16 RP0 ; blocktris.c:3779      PUSH16 RP0
.org 0x31E4
    LDI16 RP0,0x3B4A ; blocktris.c:3780      LDI16 RP0,str_10
.org 0x31E8
    PUSH16 RP0 ; blocktris.c:3781      PUSH16 RP0
.org 0x31EA
    CALL 0x1308 ; blocktris.c:3782      CALL c_746578745F6174
.org 0x31ED
    ADJSP +6 ; blocktris.c:3783      ADJSP +6
.org 0x31EF
    LDI16 RP0,0x0009 ; blocktris.c:3784      LDI16 RP0,0x0009
.org 0x31F3
    LDI R1,0x00 ; blocktris.c:3785      LDI R1,0
.org 0x31F6
    PUSH16 RP0 ; blocktris.c:3786      PUSH16 RP0
.org 0x31F8
    LDI16 RP0,0x0009 ; blocktris.c:3787      LDI16 RP0,0x0009
.org 0x31FC
    LDI R1,0x00 ; blocktris.c:3788      LDI R1,0
.org 0x31FF
    PUSH16 RP0 ; blocktris.c:3789      PUSH16 RP0
.org 0x3201
    LDI16 RP0,0x3B55 ; blocktris.c:3790      LDI16 RP0,str_11
.org 0x3205
    PUSH16 RP0 ; blocktris.c:3791      PUSH16 RP0
.org 0x3207
    CALL 0x1308 ; blocktris.c:3792      CALL c_746578745F6174
.org 0x320A
    ADJSP +6 ; blocktris.c:3793      ADJSP +6
.org 0x320C
    LDI16 RP0,0x0008 ; blocktris.c:3794      LDI16 RP0,0x0008
.org 0x3210
    LDI R1,0x00 ; blocktris.c:3795      LDI R1,0
.org 0x3213
    PUSH16 RP0 ; blocktris.c:3796      PUSH16 RP0
.org 0x3215
    LDI16 RP0,0x0015 ; blocktris.c:3797      LDI16 RP0,0x0015
.org 0x3219
    LDI R1,0x00 ; blocktris.c:3798      LDI R1,0
.org 0x321C
    PUSH16 RP0 ; blocktris.c:3799      PUSH16 RP0
.org 0x321E
    LDI16 RP0,0x3B6C ; blocktris.c:3800      LDI16 RP0,str_12
.org 0x3222
    PUSH16 RP0 ; blocktris.c:3801      PUSH16 RP0
.org 0x3224
    CALL 0x1308 ; blocktris.c:3802      CALL c_746578745F6174
.org 0x3227
    ADJSP +6 ; blocktris.c:3803      ADJSP +6
.org 0x3229
    LDI16 RP0,0x000A ; blocktris.c:3804      LDI16 RP0,0x000A
.org 0x322D
    LDI R1,0x00 ; blocktris.c:3805      LDI R1,0
.org 0x3230
    PUSH16 RP0 ; blocktris.c:3806      PUSH16 RP0
.org 0x3232
    LDI16 RP0,0x0018 ; blocktris.c:3807      LDI16 RP0,0x0018
.org 0x3236
    LDI R1,0x00 ; blocktris.c:3808      LDI R1,0
.org 0x3239
    PUSH16 RP0 ; blocktris.c:3809      PUSH16 RP0
.org 0x323B
    LDI16 RP0,0x3B81 ; blocktris.c:3810      LDI16 RP0,str_13
.org 0x323F
    PUSH16 RP0 ; blocktris.c:3811      PUSH16 RP0
.org 0x3241
    CALL 0x1308 ; blocktris.c:3812      CALL c_746578745F6174
.org 0x3244
    ADJSP +6 ; blocktris.c:3813      ADJSP +6
.org 0x3246
    LDI16 RP0,0x0000 ; blocktris.c:3814      LDI16 RP0,0x0000
.org 0x324A
    LDI R1,0x00 ; blocktris.c:3815      LDI R1,0
.org 0x324D
    ST [0x8508],R0 ; blocktris.c:3816      ST [c_7374617465+0],R0
.org 0x3251
    LDI16 RP0,0xF100 ; blocktris.c:3817      LDI16 RP0,0xF100
.org 0x3255
    PUSH16 RP0 ; blocktris.c:3818      PUSH16 RP0
.org 0x3257
    LDI16 RP0,0x0005 ; blocktris.c:3819      LDI16 RP0,0x0005
.org 0x325B
    LDI R1,0x00 ; blocktris.c:3820      LDI R1,0
.org 0x325E
    POP16 RP1 ; blocktris.c:3821      POP16 RP1
.org 0x3260
    STX [RP1],R0 ; blocktris.c:3822      STX [RP1],R0
.org 0x3262
    LDI16 RP0,0x0000 ; blocktris.c:3824      LDI16 RP0,0
.org 0x3266
    LDI16 RP1,0x000C ; blocktris.c:3826      LDI16 RP1,12
.org 0x326A
    ADD16 RP3,RP1 ; blocktris.c:3827      ADD16 RP3,RP1
.org 0x326C
    RET ; blocktris.c:3828      RET
.org 0x326D
    LDI16 RP1,0x0008 ; blocktris.c:3832      LDI16 RP1,8
.org 0x3271
    SUB16 RP3,RP1 ; blocktris.c:3833      SUB16 RP3,RP1
.org 0x3273
    LDI16 RP1,0xA000 ; blocktris.c:3834      LDI16 RP1,0xA000
.org 0x3277
    CMP16 RP3,RP1 ; blocktris.c:3835      CMP16 RP3,RP1
.org 0x3279
    BHS +3 ; blocktris.c:3836      BHS +3
.org 0x327B
    JMP 0x3A62 ; blocktris.c:3837      JMP __frame_fault
.org 0x327E
    LDI16 RP0,0x0000 ; blocktris.c:3842      LDI16 RP0,0x0000
.org 0x3282
    LDI R1,0x00 ; blocktris.c:3843      LDI R1,0
.org 0x3285
    STXI [RP3+3],R0 ; blocktris.c:3844      STXI [RP3+3],R0
.org 0x3288
    LDI16 RP0,0x0000 ; blocktris.c:3845      LDI16 RP0,0x0000
.org 0x328C
    LDI R1,0x00 ; blocktris.c:3846      LDI R1,0
.org 0x328F
    STXI [RP3+2],R0 ; blocktris.c:3847      STXI [RP3+2],R0
.org 0x3292
    LDXI R0,[RP3+2] ; blocktris.c:3849      LDXI R0,[RP3+2]
.org 0x3295
    LDI R1,0x00 ; blocktris.c:3850      LDI R1,0
.org 0x3298
    LDI16 RP1,0x0008 ; blocktris.c:3851      LDI16 RP1,0x0008
.org 0x329C
    CMP16 RP0,RP1 ; blocktris.c:3852      CMP16 RP0,RP1
.org 0x329E
    BLT +3 ; blocktris.c:3853      BLT +3
.org 0x32A0
    JMP 0x3382 ; blocktris.c:3854      JMP L_435
.org 0x32A3
    CALL 0x0F9A ; blocktris.c:3855      CALL c_61686E385F6B6579
.org 0x32A6
    STXI16 [RP3+0],RP0 ; blocktris.c:3856      STXI16 [RP3+0],RP0
.org 0x32A9
    LDXI16 RP0,[RP3+0] ; blocktris.c:3857      LDXI16 RP0,[RP3+0]
.org 0x32AC
    LDI16 RP1,0xFFFF ; blocktris.c:3858      LDI16 RP1,0xFFFF
.org 0x32B0
    CMP16 RP0,RP1 ; blocktris.c:3859      CMP16 RP0,RP1
.org 0x32B2
    BNE +3 ; blocktris.c:3860      BNE L_437
.org 0x32B4
    JMP 0x3382 ; blocktris.c:3862      JMP L_435
.org 0x32B7
    LDXI16 RP0,[RP3+0] ; blocktris.c:3864      LDXI16 RP0,[RP3+0]
.org 0x32BA
    LDI16 RP1,0x00F0 ; blocktris.c:3865      LDI16 RP1,0x00F0
.org 0x32BE
    CMP16 RP0,RP1 ; blocktris.c:3866      CMP16 RP0,RP1
.org 0x32C0
    BNE +14 ; blocktris.c:3867      BNE L_439
.org 0x32C2
    LDI16 RP0,0x0001 ; blocktris.c:3869      LDI16 RP0,0x0001
.org 0x32C6
    LDI R1,0x00 ; blocktris.c:3870      LDI R1,0
.org 0x32C9
    ST [0x8586],R0 ; blocktris.c:3871      ST [c_6272+0],R0
.org 0x32CD
    JMP 0x3371 ; blocktris.c:3872      JMP L_440
.org 0x32D0
    LDXI16 RP0,[RP3+0] ; blocktris.c:3874      LDXI16 RP0,[RP3+0]
.org 0x32D3
    LDI16 RP1,0x00E0 ; blocktris.c:3875      LDI16 RP1,0x00E0
.org 0x32D7
    CMP16 RP0,RP1 ; blocktris.c:3876      CMP16 RP0,RP1
.org 0x32D9
    BNE +14 ; blocktris.c:3877      BNE L_441
.org 0x32DB
    LDI16 RP0,0x0001 ; blocktris.c:3879      LDI16 RP0,0x0001
.org 0x32DF
    LDI R1,0x00 ; blocktris.c:3880      LDI R1,0
.org 0x32E2
    ST [0x8587],R0 ; blocktris.c:3881      ST [c_657874+0],R0
.org 0x32E6
    JMP 0x3371 ; blocktris.c:3882      JMP L_442
.org 0x32E9
    LDXI16 RP0,[RP3+0] ; blocktris.c:3884      LDXI16 RP0,[RP3+0]
.org 0x32EC
    LDI16 RP1,0x0029 ; blocktris.c:3885      LDI16 RP1,0x0029
.org 0x32F0
    CMP16 RP0,RP1 ; blocktris.c:3886      CMP16 RP0,RP1
.org 0x32F2
    BNE +29 ; blocktris.c:3887      BNE L_446
.org 0x32F4
    LD R0,[0x8587] ; blocktris.c:3889      LD R0,[c_657874]
.org 0x32F8
    LDI R1,0x00 ; blocktris.c:3890      LDI R1,0
.org 0x32FB
    OR R0,R1 ; blocktris.c:3891      OR R0,R1
.org 0x32FD
    LDI16 RP0,0x0000 ; blocktris.c:3892      LDI16 RP0,0
.org 0x3301
    BNE +2 ; blocktris.c:3893      BNE +2
.org 0x3303
    INC16 RP0 ; blocktris.c:3894      INC16 RP0
.org 0x3305
    OR R0,R1 ; blocktris.c:3895      OR R0,R1
.org 0x3307
    LDI16 RP0,0x0000 ; blocktris.c:3896      LDI16 RP0,0
.org 0x330B
    BEQ +2 ; blocktris.c:3897      BEQ +2
.org 0x330D
    INC16 RP0 ; blocktris.c:3898      INC16 RP0
.org 0x330F
    JR +4 ; blocktris.c:3899      JR L_447
.org 0x3311
    LDI16 RP0,0x0000 ; blocktris.c:3901      LDI16 RP0,0
.org 0x3315
    OR R0,R1 ; blocktris.c:3903      OR R0,R1
.org 0x3317
    BEQ +66 ; blocktris.c:3904      BEQ L_444
.org 0x3319
    LD R0,[0x8586] ; blocktris.c:3906      LD R0,[c_6272]
.org 0x331D
    LDI R1,0x00 ; blocktris.c:3907      LDI R1,0
.org 0x3320
    OR R0,R1 ; blocktris.c:3908      OR R0,R1
.org 0x3322
    BEQ +13 ; blocktris.c:3909      BEQ L_449
.org 0x3324
    LDI16 RP0,0x0000 ; blocktris.c:3911      LDI16 RP0,0x0000
.org 0x3328
    LDI R1,0x00 ; blocktris.c:3912      LDI R1,0
.org 0x332B
    ST [0x8588],R0 ; blocktris.c:3913      ST [c_68656C64+0],R0
.org 0x332F
    JR +42 ; blocktris.c:3914      JR L_450
.org 0x3331
    LD R0,[0x8588] ; blocktris.c:3916      LD R0,[c_68656C64]
.org 0x3335
    LDI R1,0x00 ; blocktris.c:3917      LDI R1,0
.org 0x3338
    OR R0,R1 ; blocktris.c:3918      OR R0,R1
.org 0x333A
    LDI16 RP0,0x0000 ; blocktris.c:3919      LDI16 RP0,0
.org 0x333E
    BNE +2 ; blocktris.c:3920      BNE +2
.org 0x3340
    INC16 RP0 ; blocktris.c:3921      INC16 RP0
.org 0x3342
    OR R0,R1 ; blocktris.c:3922      OR R0,R1
.org 0x3344
    BEQ +21 ; blocktris.c:3923      BEQ L_451
.org 0x3346
    LDI16 RP0,0x0001 ; blocktris.c:3925      LDI16 RP0,0x0001
.org 0x334A
    LDI R1,0x00 ; blocktris.c:3926      LDI R1,0
.org 0x334D
    ST [0x8588],R0 ; blocktris.c:3927      ST [c_68656C64+0],R0
.org 0x3351
    LDI16 RP0,0x0001 ; blocktris.c:3928      LDI16 RP0,0x0001
.org 0x3355
    LDI R1,0x00 ; blocktris.c:3929      LDI R1,0
.org 0x3358
    STXI [RP3+3],R0 ; blocktris.c:3930      STXI [RP3+3],R0
.org 0x335B
    LDI16 RP0,0x0000 ; blocktris.c:3936      LDI16 RP0,0x0000
.org 0x335F
    LDI R1,0x00 ; blocktris.c:3937      LDI R1,0
.org 0x3362
    ST [0x8586],R0 ; blocktris.c:3938      ST [c_6272+0],R0
.org 0x3366
    LDI16 RP0,0x0000 ; blocktris.c:3939      LDI16 RP0,0x0000
.org 0x336A
    LDI R1,0x00 ; blocktris.c:3940      LDI R1,0
.org 0x336D
    ST [0x8587],R0 ; blocktris.c:3941      ST [c_657874+0],R0
.org 0x3371
    LDXI R0,[RP3+2] ; blocktris.c:3947      LDXI R0,[RP3+2]
.org 0x3374
    LDI R1,0x00 ; blocktris.c:3948      LDI R1,0
.org 0x3377
    INC16 RP0 ; blocktris.c:3949      INC16 RP0
.org 0x3379
    LDI R1,0x00 ; blocktris.c:3950      LDI R1,0
.org 0x337C
    STXI [RP3+2],R0 ; blocktris.c:3951      STXI [RP3+2],R0
.org 0x337F
    JMP 0x3292 ; blocktris.c:3952      JMP L_433
.org 0x3382
    LDXI R0,[RP3+3] ; blocktris.c:3955      LDXI R0,[RP3+3]
.org 0x3385
    LDI R1,0x00 ; blocktris.c:3956      LDI R1,0
.org 0x3388
    LDI R1,0x00 ; blocktris.c:3957      LDI R1,0
.org 0x338B
    JR +4 ; blocktris.c:3958      JR L_426
.org 0x338D
    LDI16 RP0,0x0000 ; blocktris.c:3960      LDI16 RP0,0
.org 0x3391
    LDI16 RP1,0x0008 ; blocktris.c:3962      LDI16 RP1,8
.org 0x3395
    ADD16 RP3,RP1 ; blocktris.c:3963      ADD16 RP3,RP1
.org 0x3397
    RET ; blocktris.c:3964      RET
.org 0x3398
    LDI16 RP1,0x0010 ; blocktris.c:3968      LDI16 RP1,16
.org 0x339C
    SUB16 RP3,RP1 ; blocktris.c:3969      SUB16 RP3,RP1
.org 0x339E
    LDI16 RP1,0xA000 ; blocktris.c:3970      LDI16 RP1,0xA000
.org 0x33A2
    CMP16 RP3,RP1 ; blocktris.c:3971      CMP16 RP3,RP1
.org 0x33A4
    BHS +3 ; blocktris.c:3972      BHS +3
.org 0x33A6
    JMP 0x3A62 ; blocktris.c:3973      JMP __frame_fault
.org 0x33A9
    LDI16 RP0,0xF100 ; blocktris.c:3981      LDI16 RP0,0xF100
.org 0x33AD
    PUSH16 RP0 ; blocktris.c:3982      PUSH16 RP0
.org 0x33AF
    LDI16 RP0,0x0000 ; blocktris.c:3983      LDI16 RP0,0x0000
.org 0x33B3
    LDI R1,0x00 ; blocktris.c:3984      LDI R1,0
.org 0x33B6
    POP16 RP1 ; blocktris.c:3985      POP16 RP1
.org 0x33B8
    STX [RP1],R0 ; blocktris.c:3986      STX [RP1],R0
.org 0x33BA
    LDI16 RP0,0xF107 ; blocktris.c:3987      LDI16 RP0,0xF107
.org 0x33BE
    PUSH16 RP0 ; blocktris.c:3988      PUSH16 RP0
.org 0x33C0
    LDI16 RP0,0x0001 ; blocktris.c:3989      LDI16 RP0,0x0001
.org 0x33C4
    LDI R1,0x00 ; blocktris.c:3990      LDI R1,0
.org 0x33C7
    POP16 RP1 ; blocktris.c:3991      POP16 RP1
.org 0x33C9
    STX [RP1],R0 ; blocktris.c:3992      STX [RP1],R0
.org 0x33CB
    LDI16 RP0,0xF108 ; blocktris.c:3993      LDI16 RP0,0xF108
.org 0x33CF
    PUSH16 RP0 ; blocktris.c:3994      PUSH16 RP0
.org 0x33D1
    LDI16 RP0,0x0000 ; blocktris.c:3995      LDI16 RP0,0x0000
.org 0x33D5
    LDI R1,0x00 ; blocktris.c:3996      LDI R1,0
.org 0x33D8
    POP16 RP1 ; blocktris.c:3997      POP16 RP1
.org 0x33DA
    STX [RP1],R0 ; blocktris.c:3998      STX [RP1],R0
.org 0x33DC
    LDI16 RP0,0xF109 ; blocktris.c:3999      LDI16 RP0,0xF109
.org 0x33E0
    PUSH16 RP0 ; blocktris.c:4000      PUSH16 RP0
.org 0x33E2
    LDI16 RP0,0x0000 ; blocktris.c:4001      LDI16 RP0,0x0000
.org 0x33E6
    LDI R1,0x00 ; blocktris.c:4002      LDI R1,0
.org 0x33E9
    POP16 RP1 ; blocktris.c:4003      POP16 RP1
.org 0x33EB
    STX [RP1],R0 ; blocktris.c:4004      STX [RP1],R0
.org 0x33ED
    LDI16 RP0,0xF600 ; blocktris.c:4005      LDI16 RP0,0xF600
.org 0x33F1
    PUSH16 RP0 ; blocktris.c:4006      PUSH16 RP0
.org 0x33F3
    CALL 0x11A6 ; blocktris.c:4007      CALL c_61646472657373
.org 0x33F6
    ADJSP +2 ; blocktris.c:4008      ADJSP +2
.org 0x33F8
    LDI16 RP0,0x0000 ; blocktris.c:4009      LDI16 RP0,0x0000
.org 0x33FC
    STXI16 [RP3+0],RP0 ; blocktris.c:4010      STXI16 [RP3+0],RP0
.org 0x33FF
    LDXI16 RP0,[RP3+0] ; blocktris.c:4012      LDXI16 RP0,[RP3+0]
.org 0x3402
    LDI16 RP1,0x0200 ; blocktris.c:4013      LDI16 RP1,0x0200
.org 0x3406
    CMP16 RP0,RP1 ; blocktris.c:4014      CMP16 RP0,RP1
.org 0x3408
    BHS +27 ; blocktris.c:4015      BHS L_466
.org 0x340A
    LDI16 RP0,0xF106 ; blocktris.c:4017      LDI16 RP0,0xF106
.org 0x340E
    PUSH16 RP0 ; blocktris.c:4018      PUSH16 RP0
.org 0x3410
    LDI16 RP0,0x0000 ; blocktris.c:4019      LDI16 RP0,0x0000
.org 0x3414
    LDI R1,0x00 ; blocktris.c:4020      LDI R1,0
.org 0x3417
    POP16 RP1 ; blocktris.c:4021      POP16 RP1
.org 0x3419
    STX [RP1],R0 ; blocktris.c:4022      STX [RP1],R0
.org 0x341B
    LDXI16 RP0,[RP3+0] ; blocktris.c:4024      LDXI16 RP0,[RP3+0]
.org 0x341E
    INC16 RP0 ; blocktris.c:4025      INC16 RP0
.org 0x3420
    STXI16 [RP3+0],RP0 ; blocktris.c:4026      STXI16 [RP3+0],RP0
.org 0x3423
    JR -38 ; blocktris.c:4027      JR L_464
.org 0x3425
    CALL 0x16FB ; blocktris.c:4030      CALL c_617274
.org 0x3428
    LDI16 RP0,0xF110 ; blocktris.c:4031      LDI16 RP0,0xF110
.org 0x342C
    PUSH16 RP0 ; blocktris.c:4032      PUSH16 RP0
.org 0x342E
    LDI16 RP0,0x0000 ; blocktris.c:4033      LDI16 RP0,0x0000
.org 0x3432
    LDI R1,0x00 ; blocktris.c:4034      LDI R1,0
.org 0x3435
    POP16 RP1 ; blocktris.c:4035      POP16 RP1
.org 0x3437
    STX [RP1],R0 ; blocktris.c:4036      STX [RP1],R0
.org 0x3439
    LDI16 RP0,0xF111 ; blocktris.c:4037      LDI16 RP0,0xF111
.org 0x343D
    PUSH16 RP0 ; blocktris.c:4038      PUSH16 RP0
.org 0x343F
    LDI16 RP0,0x0000 ; blocktris.c:4039      LDI16 RP0,0x0000
.org 0x3443
    LDI R1,0x00 ; blocktris.c:4040      LDI R1,0
.org 0x3446
    POP16 RP1 ; blocktris.c:4041      POP16 RP1
.org 0x3448
    STX [RP1],R0 ; blocktris.c:4042      STX [RP1],R0
.org 0x344A
    LDI16 RP0,0x0000 ; blocktris.c:4043      LDI16 RP0,0x0000
.org 0x344E
    STXI16 [RP3+0],RP0 ; blocktris.c:4044      STXI16 [RP3+0],RP0
.org 0x3451
    LDXI16 RP0,[RP3+0] ; blocktris.c:4046      LDXI16 RP0,[RP3+0]
.org 0x3454
    LDI16 RP1,0x0020 ; blocktris.c:4047      LDI16 RP1,0x0020
.org 0x3458
    CMP16 RP0,RP1 ; blocktris.c:4048      CMP16 RP0,RP1
.org 0x345A
    BHS +37 ; blocktris.c:4049      BHS L_470
.org 0x345C
    LDI16 RP0,0xF112 ; blocktris.c:4051      LDI16 RP0,0xF112
.org 0x3460
    PUSH16 RP0 ; blocktris.c:4052      PUSH16 RP0
.org 0x3462
    LDI16 RP0,0x851C ; blocktris.c:4053      LDI16 RP0,c_636F6C6F7273
.org 0x3466
    LDXI16 RP1,[RP3+0] ; blocktris.c:4054      LDXI16 RP1,[RP3+0]
.org 0x3469
    ADD16 RP0,RP1 ; blocktris.c:4055      ADD16 RP0,RP1
.org 0x346B
    LDX R0,[RP0] ; blocktris.c:4056      LDX R0,[RP0]
.org 0x346D
    LDI R1,0x00 ; blocktris.c:4057      LDI R1,0
.org 0x3470
    LDI R1,0x00 ; blocktris.c:4058      LDI R1,0
.org 0x3473
    POP16 RP1 ; blocktris.c:4059      POP16 RP1
.org 0x3475
    STX [RP1],R0 ; blocktris.c:4060      STX [RP1],R0
.org 0x3477
    LDXI16 RP0,[RP3+0] ; blocktris.c:4062      LDXI16 RP0,[RP3+0]
.org 0x347A
    INC16 RP0 ; blocktris.c:4063      INC16 RP0
.org 0x347C
    STXI16 [RP3+0],RP0 ; blocktris.c:4064      STXI16 [RP3+0],RP0
.org 0x347F
    JR -48 ; blocktris.c:4065      JR L_468
.org 0x3481
    LDI16 RP0,0xF200 ; blocktris.c:4068      LDI16 RP0,0xF200
.org 0x3485
    PUSH16 RP0 ; blocktris.c:4069      PUSH16 RP0
.org 0x3487
    LDI16 RP0,0x0001 ; blocktris.c:4070      LDI16 RP0,0x0001
.org 0x348B
    LDI R1,0x00 ; blocktris.c:4071      LDI R1,0
.org 0x348E
    POP16 RP1 ; blocktris.c:4072      POP16 RP1
.org 0x3490
    STX [RP1],R0 ; blocktris.c:4073      STX [RP1],R0
.org 0x3492
    LDI16 RP0,0xF201 ; blocktris.c:4074      LDI16 RP0,0xF201
.org 0x3496
    PUSH16 RP0 ; blocktris.c:4075      PUSH16 RP0
.org 0x3498
    LDI16 RP0,0x00B4 ; blocktris.c:4076      LDI16 RP0,0x00B4
.org 0x349C
    LDI R1,0x00 ; blocktris.c:4077      LDI R1,0
.org 0x349F
    POP16 RP1 ; blocktris.c:4078      POP16 RP1
.org 0x34A1
    STX [RP1],R0 ; blocktris.c:4079      STX [RP1],R0
.org 0x34A3
    LDI16 RP0,0x0000 ; blocktris.c:4080      LDI16 RP0,0x0000
.org 0x34A7
    LDI R1,0x00 ; blocktris.c:4081      LDI R1,0
.org 0x34AA
    PUSH16 RP0 ; blocktris.c:4082      PUSH16 RP0
.org 0x34AC
    LDI16 RP0,0x006E ; blocktris.c:4083      LDI16 RP0,0x006E
.org 0x34B0
    LDI R1,0x00 ; blocktris.c:4084      LDI R1,0
.org 0x34B3
    PUSH16 RP0 ; blocktris.c:4085      PUSH16 RP0
.org 0x34B5
    LDI16 RP0,0x0064 ; blocktris.c:4086      LDI16 RP0,0x0064
.org 0x34B9
    LDI R1,0x00 ; blocktris.c:4087      LDI R1,0
.org 0x34BC
    PUSH16 RP0 ; blocktris.c:4088      PUSH16 RP0
.org 0x34BE
    LDI16 RP0,0x0010 ; blocktris.c:4089      LDI16 RP0,0x0010
.org 0x34C2
    LDI R1,0x00 ; blocktris.c:4090      LDI R1,0
.org 0x34C5
    PUSH16 RP0 ; blocktris.c:4091      PUSH16 RP0
.org 0x34C7
    LDI16 RP0,0x0055 ; blocktris.c:4092      LDI16 RP0,0x0055
.org 0x34CB
    LDI R1,0x00 ; blocktris.c:4093      LDI R1,0
.org 0x34CE
    PUSH16 RP0 ; blocktris.c:4094      PUSH16 RP0
.org 0x34D0
    CALL 0x13A1 ; blocktris.c:4095      CALL c_766F696365
.org 0x34D3
    ADJSP +10 ; blocktris.c:4096      ADJSP +10
.org 0x34D5
    LDI16 RP0,0x0001 ; blocktris.c:4097      LDI16 RP0,0x0001
.org 0x34D9
    LDI R1,0x00 ; blocktris.c:4098      LDI R1,0
.org 0x34DC
    PUSH16 RP0 ; blocktris.c:4099      PUSH16 RP0
.org 0x34DE
    LDI16 RP0,0x0064 ; blocktris.c:4100      LDI16 RP0,0x0064
.org 0x34E2
    LDI R1,0x00 ; blocktris.c:4101      LDI R1,0
.org 0x34E5
    PUSH16 RP0 ; blocktris.c:4102      PUSH16 RP0
.org 0x34E7
    LDI16 RP0,0x00A0 ; blocktris.c:4103      LDI16 RP0,0x00A0
.org 0x34EB
    LDI R1,0x00 ; blocktris.c:4104      LDI R1,0
.org 0x34EE
    PUSH16 RP0 ; blocktris.c:4105      PUSH16 RP0
.org 0x34F0
    LDI16 RP0,0x0020 ; blocktris.c:4106      LDI16 RP0,0x0020
.org 0x34F4
    LDI R1,0x00 ; blocktris.c:4107      LDI R1,0
.org 0x34F7
    PUSH16 RP0 ; blocktris.c:4108      PUSH16 RP0
.org 0x34F9
    LDI16 RP0,0x0073 ; blocktris.c:4109      LDI16 RP0,0x0073
.org 0x34FD
    LDI R1,0x00 ; blocktris.c:4110      LDI R1,0
.org 0x3500
    PUSH16 RP0 ; blocktris.c:4111      PUSH16 RP0
.org 0x3502
    CALL 0x13A1 ; blocktris.c:4112      CALL c_766F696365
.org 0x3505
    ADJSP +10 ; blocktris.c:4113      ADJSP +10
.org 0x3507
    LDI16 RP0,0x0002 ; blocktris.c:4114      LDI16 RP0,0x0002
.org 0x350B
    LDI R1,0x00 ; blocktris.c:4115      LDI R1,0
.org 0x350E
    PUSH16 RP0 ; blocktris.c:4116      PUSH16 RP0
.org 0x3510
    LDI16 RP0,0x003C ; blocktris.c:4117      LDI16 RP0,0x003C
.org 0x3514
    LDI R1,0x00 ; blocktris.c:4118      LDI R1,0
.org 0x3517
    PUSH16 RP0 ; blocktris.c:4119      PUSH16 RP0
.org 0x3519
    LDI16 RP0,0x00CD ; blocktris.c:4120      LDI16 RP0,0x00CD
.org 0x351D
    LDI R1,0x00 ; blocktris.c:4121      LDI R1,0
.org 0x3520
    PUSH16 RP0 ; blocktris.c:4122      PUSH16 RP0
.org 0x3522
    LDI16 RP0,0x0030 ; blocktris.c:4123      LDI16 RP0,0x0030
.org 0x3526
    LDI R1,0x00 ; blocktris.c:4124      LDI R1,0
.org 0x3529
    PUSH16 RP0 ; blocktris.c:4125      PUSH16 RP0
.org 0x352B
    LDI16 RP0,0x0046 ; blocktris.c:4126      LDI16 RP0,0x0046
.org 0x352F
    LDI R1,0x00 ; blocktris.c:4127      LDI R1,0
.org 0x3532
    PUSH16 RP0 ; blocktris.c:4128      PUSH16 RP0
.org 0x3534
    CALL 0x13A1 ; blocktris.c:4129      CALL c_766F696365
.org 0x3537
    ADJSP +10 ; blocktris.c:4130      ADJSP +10
.org 0x3539
    LDI16 RP0,0x0003 ; blocktris.c:4131      LDI16 RP0,0x0003
.org 0x353D
    LDI R1,0x00 ; blocktris.c:4132      LDI R1,0
.org 0x3540
    PUSH16 RP0 ; blocktris.c:4133      PUSH16 RP0
.org 0x3542
    LDI16 RP0,0x0096 ; blocktris.c:4134      LDI16 RP0,0x0096
.org 0x3546
    LDI R1,0x00 ; blocktris.c:4135      LDI R1,0
.org 0x3549
    PUSH16 RP0 ; blocktris.c:4136      PUSH16 RP0
.org 0x354B
    LDI16 RP0,0x0080 ; blocktris.c:4137      LDI16 RP0,0x0080
.org 0x354F
    LDI R1,0x00 ; blocktris.c:4138      LDI R1,0
.org 0x3552
    PUSH16 RP0 ; blocktris.c:4139      PUSH16 RP0
.org 0x3554
    LDI16 RP0,0x0040 ; blocktris.c:4140      LDI16 RP0,0x0040
.org 0x3558
    LDI R1,0x00 ; blocktris.c:4141      LDI R1,0
.org 0x355B
    PUSH16 RP0 ; blocktris.c:4142      PUSH16 RP0
.org 0x355D
    LDI16 RP0,0x0091 ; blocktris.c:4143      LDI16 RP0,0x0091
.org 0x3561
    LDI R1,0x00 ; blocktris.c:4144      LDI R1,0
.org 0x3564
    PUSH16 RP0 ; blocktris.c:4145      PUSH16 RP0
.org 0x3566
    CALL 0x13A1 ; blocktris.c:4146      CALL c_766F696365
.org 0x3569
    ADJSP +10 ; blocktris.c:4147      ADJSP +10
.org 0x356B
    CALL 0x31BE ; blocktris.c:4148      CALL c_7469746C65
.org 0x356E
    LDI16 RP0,0x0000 ; blocktris.c:4149      LDI16 RP0,0x0000
.org 0x3572
    LDI R1,0x00 ; blocktris.c:4150      LDI R1,0
.org 0x3575
    STXI [RP3+6],R0 ; blocktris.c:4151      STXI [RP3+6],R0
.org 0x3578
    LDI16 RP0,0x0001 ; blocktris.c:4153      LDI16 RP0,0x0001
.org 0x357C
    OR R0,R1 ; blocktris.c:4154      OR R0,R1
.org 0x357E
    BNE +3 ; blocktris.c:4155      BNE +3
.org 0x3580
    JMP 0x3A51 ; blocktris.c:4156      JMP L_474
.org 0x3583
    LDI16 RP0,0xF101 ; blocktris.c:4158      LDI16 RP0,0xF101
.org 0x3587
    LDX R0,[RP0] ; blocktris.c:4159      LDX R0,[RP0]
.org 0x3589
    LDI R1,0x00 ; blocktris.c:4160      LDI R1,0
.org 0x358C
    ANDI R0,0x01 ; blocktris.c:4161      ANDI R0,1
.org 0x358F
    LDI R1,0x00 ; blocktris.c:4162      LDI R1,0
.org 0x3592
    OR R0,R1 ; blocktris.c:4163      OR R0,R1
.org 0x3594
    BEQ +2 ; blocktris.c:4164      BEQ L_479
.org 0x3596
    JR -21 ; blocktris.c:4168      JR L_477
.org 0x3598
    LDI16 RP0,0xF101 ; blocktris.c:4172      LDI16 RP0,0xF101
.org 0x359C
    LDX R0,[RP0] ; blocktris.c:4173      LDX R0,[RP0]
.org 0x359E
    LDI R1,0x00 ; blocktris.c:4174      LDI R1,0
.org 0x35A1
    ANDI R0,0x01 ; blocktris.c:4175      ANDI R0,1
.org 0x35A4
    LDI R1,0x00 ; blocktris.c:4176      LDI R1,0
.org 0x35A7
    OR R0,R1 ; blocktris.c:4177      OR R0,R1
.org 0x35A9
    LDI16 RP0,0x0000 ; blocktris.c:4178      LDI16 RP0,0
.org 0x35AD
    BNE +2 ; blocktris.c:4179      BNE +2
.org 0x35AF
    INC16 RP0 ; blocktris.c:4180      INC16 RP0
.org 0x35B1
    OR R0,R1 ; blocktris.c:4181      OR R0,R1
.org 0x35B3
    BEQ +2 ; blocktris.c:4182      BEQ L_484
.org 0x35B5
    JR -31 ; blocktris.c:4186      JR L_482
.org 0x35B7
    CALL 0x1CE5 ; blocktris.c:4189      CALL c_6D75736963
.org 0x35BA
    CALL 0x326D ; blocktris.c:4190      CALL c_73706163655F6576656E74
.org 0x35BD
    LDI R1,0x00 ; blocktris.c:4191      LDI R1,0
.org 0x35C0
    STXI [RP3+4],R0 ; blocktris.c:4192      STXI [RP3+4],R0
.org 0x35C3
    LDI16 RP0,0xF410 ; blocktris.c:4193      LDI16 RP0,0xF410
.org 0x35C7
    LDX R0,[RP0] ; blocktris.c:4194      LDX R0,[RP0]
.org 0x35C9
    LDI R1,0x00 ; blocktris.c:4195      LDI R1,0
.org 0x35CC
    LDI R1,0x00 ; blocktris.c:4196      LDI R1,0
.org 0x35CF
    STXI [RP3+2],R0 ; blocktris.c:4197      STXI [RP3+2],R0
.org 0x35D2
    LDXI R0,[RP3+2] ; blocktris.c:4198      LDXI R0,[RP3+2]
.org 0x35D5
    LDI R1,0x00 ; blocktris.c:4199      LDI R1,0
.org 0x35D8
    PUSH16 RP0 ; blocktris.c:4200      PUSH16 RP0
.org 0x35DA
    LD R0,[0x850C] ; blocktris.c:4201      LD R0,[c_70726576696F7573]
.org 0x35DE
    LDI R1,0x00 ; blocktris.c:4202      LDI R1,0
.org 0x35E1
    NOT R0 ; blocktris.c:4203      NOT R0
.org 0x35E3
    NOT R1 ; blocktris.c:4204      NOT R1
.org 0x35E5
    MOV16 RP1,RP0 ; blocktris.c:4205      MOV16 RP1,RP0
.org 0x35E7
    POP16 RP0 ; blocktris.c:4206      POP16 RP0
.org 0x35E9
    AND R0,R2 ; blocktris.c:4207      AND R0,R2
.org 0x35EB
    AND R1,R3 ; blocktris.c:4208      AND R1,R3
.org 0x35ED
    LDI R1,0x00 ; blocktris.c:4209      LDI R1,0
.org 0x35F0
    LDI R1,0x00 ; blocktris.c:4210      LDI R1,0
.org 0x35F3
    STXI [RP3+3],R0 ; blocktris.c:4211      STXI [RP3+3],R0
.org 0x35F6
    LDXI R0,[RP3+2] ; blocktris.c:4212      LDXI R0,[RP3+2]
.org 0x35F9
    LDI R1,0x00 ; blocktris.c:4213      LDI R1,0
.org 0x35FC
    LDI R1,0x00 ; blocktris.c:4214      LDI R1,0
.org 0x35FF
    ST [0x850C],R0 ; blocktris.c:4215      ST [c_70726576696F7573+0],R0
.org 0x3603
    LDXI R0,[RP3+2] ; blocktris.c:4216      LDXI R0,[RP3+2]
.org 0x3606
    LDI R1,0x00 ; blocktris.c:4217      LDI R1,0
.org 0x3609
    ANDI R0,0x04 ; blocktris.c:4218      ANDI R0,4
.org 0x360C
    LDI R1,0x00 ; blocktris.c:4219      LDI R1,0
.org 0x360F
    OR R0,R1 ; blocktris.c:4220      OR R0,R1
.org 0x3611
    BEQ +27 ; blocktris.c:4221      BEQ L_486
.org 0x3613
    CALL 0x1A7E ; blocktris.c:4223      CALL c_73696C656E6365
.org 0x3616
    LDI16 RP0,0xF200 ; blocktris.c:4224      LDI16 RP0,0xF200
.org 0x361A
    PUSH16 RP0 ; blocktris.c:4225      PUSH16 RP0
.org 0x361C
    LDI16 RP0,0x0000 ; blocktris.c:4226      LDI16 RP0,0x0000
.org 0x3620
    LDI R1,0x00 ; blocktris.c:4227      LDI R1,0
.org 0x3623
    POP16 RP1 ; blocktris.c:4228      POP16 RP1
.org 0x3625
    STX [RP1],R0 ; blocktris.c:4229      STX [RP1],R0
.org 0x3627
    LDI16 RP0,0x0000 ; blocktris.c:4230      LDI16 RP0,0x0000
.org 0x362B
    JMP 0x3A5B ; blocktris.c:4231      JMP L_454
.org 0x362E
    LD R0,[0x8508] ; blocktris.c:4234      LD R0,[c_7374617465]
.org 0x3632
    LDI R1,0x00 ; blocktris.c:4235      LDI R1,0
.org 0x3635
    OR R0,R1 ; blocktris.c:4236      OR R0,R1
.org 0x3637
    BEQ +3 ; blocktris.c:4237      BEQ +3
.org 0x3639
    JMP 0x371C ; blocktris.c:4238      JMP L_489
.org 0x363C
    LDXI R0,[RP3+6] ; blocktris.c:4239      LDXI R0,[RP3+6]
.org 0x363F
    LDI R1,0x00 ; blocktris.c:4240      LDI R1,0
.org 0x3642
    INC16 RP0 ; blocktris.c:4241      INC16 RP0
.org 0x3644
    LDI R1,0x00 ; blocktris.c:4242      LDI R1,0
.org 0x3647
    STXI [RP3+6],R0 ; blocktris.c:4243      STXI [RP3+6],R0
.org 0x364A
    CALL 0x1E57 ; blocktris.c:4244      CALL c_72616E646F6D5F62797465
.org 0x364D
    LDXI R0,[RP3+6] ; blocktris.c:4245      LDXI R0,[RP3+6]
.org 0x3650
    LDI R1,0x00 ; blocktris.c:4246      LDI R1,0
.org 0x3653
    ANDI R0,0x07 ; blocktris.c:4247      ANDI R0,7
.org 0x3656
    LDI R1,0x00 ; blocktris.c:4248      LDI R1,0
.org 0x3659
    OR R0,R1 ; blocktris.c:4249      OR R0,R1
.org 0x365B
    LDI16 RP0,0x0000 ; blocktris.c:4250      LDI16 RP0,0
.org 0x365F
    BNE +2 ; blocktris.c:4251      BNE +2
.org 0x3661
    INC16 RP0 ; blocktris.c:4252      INC16 RP0
.org 0x3663
    OR R0,R1 ; blocktris.c:4253      OR R0,R1
.org 0x3665
    BNE +3 ; blocktris.c:4254      BNE +3
.org 0x3667
    JMP 0x371C ; blocktris.c:4255      JMP L_492
.org 0x366A
    LDI16 RP0,0x000A ; blocktris.c:4256      LDI16 RP0,0x000A
.org 0x366E
    PUSH16 RP0 ; blocktris.c:4257      PUSH16 RP0
.org 0x3670
    LDXI R0,[RP3+6] ; blocktris.c:4258      LDXI R0,[RP3+6]
.org 0x3673
    LDI R1,0x00 ; blocktris.c:4259      LDI R1,0
.org 0x3676
    SAR R1 ; blocktris.c:4260      SAR R1
.org 0x3678
    RCR R0 ; blocktris.c:4261      RCR R0
.org 0x367A
    SAR R1 ; blocktris.c:4262      SAR R1
.org 0x367C
    RCR R0 ; blocktris.c:4263      RCR R0
.org 0x367E
    SAR R1 ; blocktris.c:4264      SAR R1
.org 0x3680
    RCR R0 ; blocktris.c:4265      RCR R0
.org 0x3682
    ANDI R0,0x0F ; blocktris.c:4266      ANDI R0,15
.org 0x3685
    LDI R1,0x00 ; blocktris.c:4267      LDI R1,0
.org 0x3688
    MOV16 RP1,RP0 ; blocktris.c:4268      MOV16 RP1,RP0
.org 0x368A
    POP16 RP0 ; blocktris.c:4269      POP16 RP0
.org 0x368C
    ADD16 RP0,RP1 ; blocktris.c:4270      ADD16 RP0,RP1
.org 0x368E
    LDI R1,0x00 ; blocktris.c:4271      LDI R1,0
.org 0x3691
    LDI R1,0x00 ; blocktris.c:4272      LDI R1,0
.org 0x3694
    PUSH16 RP0 ; blocktris.c:4273      PUSH16 RP0
.org 0x3696
    LDI16 RP0,0x000F ; blocktris.c:4274      LDI16 RP0,0x000F
.org 0x369A
    LDI R1,0x00 ; blocktris.c:4275      LDI R1,0
.org 0x369D
    PUSH16 RP0 ; blocktris.c:4276      PUSH16 RP0
.org 0x369F
    LDI16 RP0,0x0002 ; blocktris.c:4277      LDI16 RP0,0x0002
.org 0x36A3
    PUSH16 RP0 ; blocktris.c:4278      PUSH16 RP0
.org 0x36A5
    LDXI R0,[RP3+6] ; blocktris.c:4279      LDXI R0,[RP3+6]
.org 0x36A8
    LDI R1,0x00 ; blocktris.c:4280      LDI R1,0
.org 0x36AB
    SAR R1 ; blocktris.c:4281      SAR R1
.org 0x36AD
    RCR R0 ; blocktris.c:4282      RCR R0
.org 0x36AF
    SAR R1 ; blocktris.c:4283      SAR R1
.org 0x36B1
    RCR R0 ; blocktris.c:4284      RCR R0
.org 0x36B3
    SAR R1 ; blocktris.c:4285      SAR R1
.org 0x36B5
    RCR R0 ; blocktris.c:4286      RCR R0
.org 0x36B7
    LDI16 RP1,0x0007 ; blocktris.c:4287      LDI16 RP1,0x0007
.org 0x36BB
    CALL 0x3A7E ; blocktris.c:4288      CALL __sdiv
.org 0x36BE
    MOV16 RP0,RP2 ; blocktris.c:4289      MOV16 RP0,RP2
.org 0x36C0
    MOV16 RP1,RP0 ; blocktris.c:4290      MOV16 RP1,RP0
.org 0x36C2
    POP16 RP0 ; blocktris.c:4291      POP16 RP0
.org 0x36C4
    ADD16 RP0,RP1 ; blocktris.c:4292      ADD16 RP0,RP1
.org 0x36C6
    LDI R1,0x00 ; blocktris.c:4293      LDI R1,0
.org 0x36C9
    LDI R1,0x00 ; blocktris.c:4294      LDI R1,0
.org 0x36CC
    PUSH16 RP0 ; blocktris.c:4295      PUSH16 RP0
.org 0x36CE
    CALL 0x1625 ; blocktris.c:4296      CALL c_707574
.org 0x36D1
    ADJSP +6 ; blocktris.c:4297      ADJSP +6
.org 0x36D3
    LDI16 RP0,0x000A ; blocktris.c:4298      LDI16 RP0,0x000A
.org 0x36D7
    PUSH16 RP0 ; blocktris.c:4299      PUSH16 RP0
.org 0x36D9
    LDXI R0,[RP3+6] ; blocktris.c:4300      LDXI R0,[RP3+6]
.org 0x36DC
    LDI R1,0x00 ; blocktris.c:4301      LDI R1,0
.org 0x36DF
    SAR R1 ; blocktris.c:4302      SAR R1
.org 0x36E1
    RCR R0 ; blocktris.c:4303      RCR R0
.org 0x36E3
    SAR R1 ; blocktris.c:4304      SAR R1
.org 0x36E5
    RCR R0 ; blocktris.c:4305      RCR R0
.org 0x36E7
    SAR R1 ; blocktris.c:4306      SAR R1
.org 0x36E9
    RCR R0 ; blocktris.c:4307      RCR R0
.org 0x36EB
    LDI16 RP1,0x000F ; blocktris.c:4308      LDI16 RP1,0x000F
.org 0x36EF
    ADD16 RP0,RP1 ; blocktris.c:4309      ADD16 RP0,RP1
.org 0x36F1
    ANDI R0,0x0F ; blocktris.c:4310      ANDI R0,15
.org 0x36F4
    LDI R1,0x00 ; blocktris.c:4311      LDI R1,0
.org 0x36F7
    MOV16 RP1,RP0 ; blocktris.c:4312      MOV16 RP1,RP0
.org 0x36F9
    POP16 RP0 ; blocktris.c:4313      POP16 RP0
.org 0x36FB
    ADD16 RP0,RP1 ; blocktris.c:4314      ADD16 RP0,RP1
.org 0x36FD
    LDI R1,0x00 ; blocktris.c:4315      LDI R1,0
.org 0x3700
    LDI R1,0x00 ; blocktris.c:4316      LDI R1,0
.org 0x3703
    PUSH16 RP0 ; blocktris.c:4317      PUSH16 RP0
.org 0x3705
    LDI16 RP0,0x000F ; blocktris.c:4318      LDI16 RP0,0x000F
.org 0x3709
    LDI R1,0x00 ; blocktris.c:4319      LDI R1,0
.org 0x370C
    PUSH16 RP0 ; blocktris.c:4320      PUSH16 RP0
.org 0x370E
    LDI16 RP0,0x0000 ; blocktris.c:4321      LDI16 RP0,0x0000
.org 0x3712
    LDI R1,0x00 ; blocktris.c:4322      LDI R1,0
.org 0x3715
    PUSH16 RP0 ; blocktris.c:4323      PUSH16 RP0
.org 0x3717
    CALL 0x1625 ; blocktris.c:4324      CALL c_707574
.org 0x371A
    ADJSP +6 ; blocktris.c:4325      ADJSP +6
.org 0x371C
    LDXI R0,[RP3+3] ; blocktris.c:4330      LDXI R0,[RP3+3]
.org 0x371F
    LDI R1,0x00 ; blocktris.c:4331      LDI R1,0
.org 0x3722
    ANDI R0,0x08 ; blocktris.c:4332      ANDI R0,8
.org 0x3725
    LDI R1,0x00 ; blocktris.c:4333      LDI R1,0
.org 0x3728
    OR R0,R1 ; blocktris.c:4334      OR R0,R1
.org 0x372A
    BNE +3 ; blocktris.c:4335      BNE +3
.org 0x372C
    JMP 0x37AA ; blocktris.c:4336      JMP L_495
.org 0x372F
    LD R0,[0x8508] ; blocktris.c:4337      LD R0,[c_7374617465]
.org 0x3733
    LDI R1,0x00 ; blocktris.c:4338      LDI R1,0
.org 0x3736
    LDI16 RP1,0x0001 ; blocktris.c:4339      LDI16 RP1,0x0001
.org 0x373A
    CMP16 RP0,RP1 ; blocktris.c:4340      CMP16 RP0,RP1
.org 0x373C
    BNE +45 ; blocktris.c:4341      BNE L_498
.org 0x373E
    LDI16 RP0,0x0003 ; blocktris.c:4343      LDI16 RP0,0x0003
.org 0x3742
    LDI R1,0x00 ; blocktris.c:4344      LDI R1,0
.org 0x3745
    ST [0x8508],R0 ; blocktris.c:4345      ST [c_7374617465+0],R0
.org 0x3749
    CALL 0x1A7E ; blocktris.c:4346      CALL c_73696C656E6365
.org 0x374C
    LDI16 RP0,0x0017 ; blocktris.c:4347      LDI16 RP0,0x0017
.org 0x3750
    LDI R1,0x00 ; blocktris.c:4348      LDI R1,0
.org 0x3753
    PUSH16 RP0 ; blocktris.c:4349      PUSH16 RP0
.org 0x3755
    LDI16 RP0,0x001B ; blocktris.c:4350      LDI16 RP0,0x001B
.org 0x3759
    LDI R1,0x00 ; blocktris.c:4351      LDI R1,0
.org 0x375C
    PUSH16 RP0 ; blocktris.c:4352      PUSH16 RP0
.org 0x375E
    LDI16 RP0,0x3B8D ; blocktris.c:4353      LDI16 RP0,str_14
.org 0x3762
    PUSH16 RP0 ; blocktris.c:4354      PUSH16 RP0
.org 0x3764
    CALL 0x1308 ; blocktris.c:4355      CALL c_746578745F6174
.org 0x3767
    ADJSP +6 ; blocktris.c:4356      ADJSP +6
.org 0x3769
    JR +60 ; blocktris.c:4358      JR L_499
.org 0x376B
    LD R0,[0x8508] ; blocktris.c:4360      LD R0,[c_7374617465]
.org 0x376F
    LDI R1,0x00 ; blocktris.c:4361      LDI R1,0
.org 0x3772
    LDI16 RP1,0x0003 ; blocktris.c:4362      LDI16 RP1,0x0003
.org 0x3776
    CMP16 RP0,RP1 ; blocktris.c:4363      CMP16 RP0,RP1
.org 0x3778
    BNE +42 ; blocktris.c:4364      BNE L_501
.org 0x377A
    LDI16 RP0,0x0001 ; blocktris.c:4366      LDI16 RP0,0x0001
.org 0x377E
    LDI R1,0x00 ; blocktris.c:4367      LDI R1,0
.org 0x3781
    ST [0x8508],R0 ; blocktris.c:4368      ST [c_7374617465+0],R0
.org 0x3785
    LDI16 RP0,0x0017 ; blocktris.c:4369      LDI16 RP0,0x0017
.org 0x3789
    LDI R1,0x00 ; blocktris.c:4370      LDI R1,0
.org 0x378C
    PUSH16 RP0 ; blocktris.c:4371      PUSH16 RP0
.org 0x378E
    LDI16 RP0,0x001B ; blocktris.c:4372      LDI16 RP0,0x001B
.org 0x3792
    LDI R1,0x00 ; blocktris.c:4373      LDI R1,0
.org 0x3795
    PUSH16 RP0 ; blocktris.c:4374      PUSH16 RP0
.org 0x3797
    LDI16 RP0,0x3B94 ; blocktris.c:4375      LDI16 RP0,str_15
.org 0x379B
    PUSH16 RP0 ; blocktris.c:4376      PUSH16 RP0
.org 0x379D
    CALL 0x1308 ; blocktris.c:4377      CALL c_746578745F6174
.org 0x37A0
    ADJSP +6 ; blocktris.c:4378      ADJSP +6
.org 0x37A2
    JR +3 ; blocktris.c:4380      JR L_502
.org 0x37A4
    CALL 0x2EE5 ; blocktris.c:4382      CALL c_73746172745F67616D65
.org 0x37A7
    JMP 0x3A4E ; blocktris.c:4385      JMP L_473
.org 0x37AA
    LD R0,[0x8508] ; blocktris.c:4388      LD R0,[c_7374617465]
.org 0x37AE
    LDI R1,0x00 ; blocktris.c:4389      LDI R1,0
.org 0x37B1
    LDI16 RP1,0x0001 ; blocktris.c:4390      LDI16 RP1,0x0001
.org 0x37B5
    CMP16 RP0,RP1 ; blocktris.c:4391      CMP16 RP0,RP1
.org 0x37B7
    BEQ +3 ; blocktris.c:4392      BEQ L_504
.org 0x37B9
    JMP 0x3A4E ; blocktris.c:4394      JMP L_473
.org 0x37BC
    LDI16 RP0,0x0000 ; blocktris.c:4396      LDI16 RP0,0x0000
.org 0x37C0
    LDI R1,0x00 ; blocktris.c:4397      LDI R1,0
.org 0x37C3
    ST [0x8503],R0 ; blocktris.c:4398      ST [c_6368616E676564+0],R0
.org 0x37C7
    LDXI R0,[RP3+4] ; blocktris.c:4400      LDXI R0,[RP3+4]
.org 0x37CA
    LDI R1,0x00 ; blocktris.c:4401      LDI R1,0
.org 0x37CD
    OR R0,R1 ; blocktris.c:4402      OR R0,R1
.org 0x37CF
    BNE +24 ; blocktris.c:4403      BNE L_508
.org 0x37D1
    LDXI R0,[RP3+3] ; blocktris.c:4405      LDXI R0,[RP3+3]
.org 0x37D4
    LDI R1,0x00 ; blocktris.c:4406      LDI R1,0
.org 0x37D7
    ANDI R0,0x03 ; blocktris.c:4407      ANDI R0,3
.org 0x37DA
    LDI R1,0x00 ; blocktris.c:4408      LDI R1,0
.org 0x37DD
    OR R0,R1 ; blocktris.c:4409      OR R0,R1
.org 0x37DF
    LDI16 RP0,0x0000 ; blocktris.c:4410      LDI16 RP0,0
.org 0x37E3
    BEQ +2 ; blocktris.c:4411      BEQ +2
.org 0x37E5
    INC16 RP0 ; blocktris.c:4412      INC16 RP0
.org 0x37E7
    JR +4 ; blocktris.c:4413      JR L_509
.org 0x37E9
    LDI16 RP0,0x0001 ; blocktris.c:4415      LDI16 RP0,1
.org 0x37ED
    OR R0,R1 ; blocktris.c:4417      OR R0,R1
.org 0x37EF
    BEQ +109 ; blocktris.c:4418      BEQ L_506
.org 0x37F1
    LD16 RP0,[0x8518] ; blocktris.c:4421      LD16 RP0,[c_7078]
.org 0x37F5
    PUSH16 RP0 ; blocktris.c:4422      PUSH16 RP0
.org 0x37F7
    LD16 RP0,[0x851A] ; blocktris.c:4423      LD16 RP0,[c_7079]
.org 0x37FB
    INC16 RP0 ; blocktris.c:4424      INC16 RP0
.org 0x37FD
    PUSH16 RP0 ; blocktris.c:4425      PUSH16 RP0
.org 0x37FF
    LD R0,[0x8505] ; blocktris.c:4426      LD R0,[c_726F74]
.org 0x3803
    LDI R1,0x00 ; blocktris.c:4427      LDI R1,0
.org 0x3806
    LDI R1,0x00 ; blocktris.c:4428      LDI R1,0
.org 0x3809
    PUSH16 RP0 ; blocktris.c:4429      PUSH16 RP0
.org 0x380B
    CALL 0x2059 ; blocktris.c:4430      CALL c_66697473
.org 0x380E
    ADJSP +6 ; blocktris.c:4431      ADJSP +6
.org 0x3810
    OR R0,R1 ; blocktris.c:4432      OR R0,R1
.org 0x3812
    BEQ +23 ; blocktris.c:4433      BEQ L_514
.org 0x3814
    LD16 RP0,[0x851A] ; blocktris.c:4435      LD16 RP0,[c_7079]
.org 0x3818
    INC16 RP0 ; blocktris.c:4436      INC16 RP0
.org 0x381A
    ST16 [0x851A],RP0 ; blocktris.c:4437      ST16 [c_7079+0],RP0
.org 0x381E
    LDI16 RP0,0x0002 ; blocktris.c:4438      LDI16 RP0,0x0002
.org 0x3822
    PUSH16 RP0 ; blocktris.c:4439      PUSH16 RP0
.org 0x3824
    CALL 0x27A5 ; blocktris.c:4440      CALL c_6164645F73636F7265
.org 0x3827
    ADJSP +2 ; blocktris.c:4441      ADJSP +2
.org 0x3829
    JR -58 ; blocktris.c:4444      JR L_512
.org 0x382B
    CALL 0x2809 ; blocktris.c:4447      CALL c_6C6F636B
.org 0x382E
    LD R0,[0x8508] ; blocktris.c:4448      LD R0,[c_7374617465]
.org 0x3832
    LDI R1,0x00 ; blocktris.c:4449      LDI R1,0
.org 0x3835
    LDI16 RP1,0x0001 ; blocktris.c:4450      LDI16 RP1,0x0001
.org 0x3839
    CMP16 RP0,RP1 ; blocktris.c:4451      CMP16 RP0,RP1
.org 0x383B
    BNE +19 ; blocktris.c:4452      BNE L_518
.org 0x383D
    LD R0,[0x8503] ; blocktris.c:4454      LD R0,[c_6368616E676564]
.org 0x3841
    LDI R1,0x00 ; blocktris.c:4455      LDI R1,0
.org 0x3844
    OR R0,R1 ; blocktris.c:4456      OR R0,R1
.org 0x3846
    LDI16 RP0,0x0000 ; blocktris.c:4457      LDI16 RP0,0
.org 0x384A
    BEQ +2 ; blocktris.c:4458      BEQ +2
.org 0x384C
    INC16 RP0 ; blocktris.c:4459      INC16 RP0
.org 0x384E
    JR +4 ; blocktris.c:4460      JR L_519
.org 0x3850
    LDI16 RP0,0x0000 ; blocktris.c:4462      LDI16 RP0,0
.org 0x3854
    OR R0,R1 ; blocktris.c:4464      OR R0,R1
.org 0x3856
    BEQ +3 ; blocktris.c:4465      BEQ L_516
.org 0x3858
    CALL 0x23D2 ; blocktris.c:4467      CALL c_72656E646572
.org 0x385B
    JMP 0x3A4E ; blocktris.c:4469      JMP L_473
.org 0x385E
    LDXI R0,[RP3+3] ; blocktris.c:4472      LDXI R0,[RP3+3]
.org 0x3861
    LDI R1,0x00 ; blocktris.c:4473      LDI R1,0
.org 0x3864
    ANDI R0,0x10 ; blocktris.c:4474      ANDI R0,16
.org 0x3867
    LDI R1,0x00 ; blocktris.c:4475      LDI R1,0
.org 0x386A
    OR R0,R1 ; blocktris.c:4476      OR R0,R1
.org 0x386C
    BEQ +3 ; blocktris.c:4477      BEQ L_520
.org 0x386E
    CALL 0x2D6C ; blocktris.c:4479      CALL c_726F74617465
.org 0x3871
    LD R0,[0x850B] ; blocktris.c:4481      LD R0,[c_726570656174]
.org 0x3875
    LDI R1,0x00 ; blocktris.c:4482      LDI R1,0
.org 0x3878
    OR R0,R1 ; blocktris.c:4483      OR R0,R1
.org 0x387A
    BEQ +16 ; blocktris.c:4484      BEQ L_522
.org 0x387C
    LD R0,[0x850B] ; blocktris.c:4486      LD R0,[c_726570656174]
.org 0x3880
    LDI R1,0x00 ; blocktris.c:4487      LDI R1,0
.org 0x3883
    DEC16 RP0 ; blocktris.c:4488      DEC16 RP0
.org 0x3885
    LDI R1,0x00 ; blocktris.c:4489      LDI R1,0
.org 0x3888
    ST [0x850B],R0 ; blocktris.c:4490      ST [c_726570656174+0],R0
.org 0x388C
    LDXI R0,[RP3+2] ; blocktris.c:4492      LDXI R0,[RP3+2]
.org 0x388F
    LDI R1,0x00 ; blocktris.c:4493      LDI R1,0
.org 0x3892
    ANDI R0,0xC0 ; blocktris.c:4494      ANDI R0,192
.org 0x3895
    LDI R1,0x00 ; blocktris.c:4495      LDI R1,0
.org 0x3898
    OR R0,R1 ; blocktris.c:4496      OR R0,R1
.org 0x389A
    BEQ +61 ; blocktris.c:4497      BEQ L_526
.org 0x389C
    LD R0,[0x850B] ; blocktris.c:4499      LD R0,[c_726570656174]
.org 0x38A0
    LDI R1,0x00 ; blocktris.c:4500      LDI R1,0
.org 0x38A3
    OR R0,R1 ; blocktris.c:4501      OR R0,R1
.org 0x38A5
    LDI16 RP0,0x0000 ; blocktris.c:4502      LDI16 RP0,0
.org 0x38A9
    BNE +2 ; blocktris.c:4503      BNE +2
.org 0x38AB
    INC16 RP0 ; blocktris.c:4504      INC16 RP0
.org 0x38AD
    OR R0,R1 ; blocktris.c:4505      OR R0,R1
.org 0x38AF
    BNE +24 ; blocktris.c:4506      BNE L_528
.org 0x38B1
    LDXI R0,[RP3+3] ; blocktris.c:4508      LDXI R0,[RP3+3]
.org 0x38B4
    LDI R1,0x00 ; blocktris.c:4509      LDI R1,0
.org 0x38B7
    ANDI R0,0xC0 ; blocktris.c:4510      ANDI R0,192
.org 0x38BA
    LDI R1,0x00 ; blocktris.c:4511      LDI R1,0
.org 0x38BD
    OR R0,R1 ; blocktris.c:4512      OR R0,R1
.org 0x38BF
    LDI16 RP0,0x0000 ; blocktris.c:4513      LDI16 RP0,0
.org 0x38C3
    BEQ +2 ; blocktris.c:4514      BEQ +2
.org 0x38C5
    INC16 RP0 ; blocktris.c:4515      INC16 RP0
.org 0x38C7
    JR +4 ; blocktris.c:4516      JR L_529
.org 0x38C9
    LDI16 RP0,0x0001 ; blocktris.c:4518      LDI16 RP0,1
.org 0x38CD
    OR R0,R1 ; blocktris.c:4520      OR R0,R1
.org 0x38CF
    LDI16 RP0,0x0000 ; blocktris.c:4521      LDI16 RP0,0
.org 0x38D3
    BEQ +2 ; blocktris.c:4522      BEQ +2
.org 0x38D5
    INC16 RP0 ; blocktris.c:4523      INC16 RP0
.org 0x38D7
    JR +4 ; blocktris.c:4524      JR L_527
.org 0x38D9
    LDI16 RP0,0x0000 ; blocktris.c:4526      LDI16 RP0,0
.org 0x38DD
    OR R0,R1 ; blocktris.c:4528      OR R0,R1
.org 0x38DF
    BNE +3 ; blocktris.c:4529      BNE +3
.org 0x38E1
    JMP 0x39BD ; blocktris.c:4530      JMP L_524
.org 0x38E4
    LDI16 RP0,0x0005 ; blocktris.c:4531      LDI16 RP0,0x0005
.org 0x38E8
    LDI R1,0x00 ; blocktris.c:4532      LDI R1,0
.org 0x38EB
    ST [0x850B],R0 ; blocktris.c:4533      ST [c_726570656174+0],R0
.org 0x38EF
    LDXI R0,[RP3+2] ; blocktris.c:4534      LDXI R0,[RP3+2]
.org 0x38F2
    LDI R1,0x00 ; blocktris.c:4535      LDI R1,0
.org 0x38F5
    ANDI R0,0x40 ; blocktris.c:4536      ANDI R0,64
.org 0x38F8
    LDI R1,0x00 ; blocktris.c:4537      LDI R1,0
.org 0x38FB
    OR R0,R1 ; blocktris.c:4538      OR R0,R1
.org 0x38FD
    BEQ +43 ; blocktris.c:4539      BEQ L_533
.org 0x38FF
    LD16 RP0,[0x8518] ; blocktris.c:4541      LD16 RP0,[c_7078]
.org 0x3903
    DEC16 RP0 ; blocktris.c:4542      DEC16 RP0
.org 0x3905
    PUSH16 RP0 ; blocktris.c:4543      PUSH16 RP0
.org 0x3907
    LD16 RP0,[0x851A] ; blocktris.c:4544      LD16 RP0,[c_7079]
.org 0x390B
    PUSH16 RP0 ; blocktris.c:4545      PUSH16 RP0
.org 0x390D
    LD R0,[0x8505] ; blocktris.c:4546      LD R0,[c_726F74]
.org 0x3911
    LDI R1,0x00 ; blocktris.c:4547      LDI R1,0
.org 0x3914
    LDI R1,0x00 ; blocktris.c:4548      LDI R1,0
.org 0x3917
    PUSH16 RP0 ; blocktris.c:4549      PUSH16 RP0
.org 0x3919
    CALL 0x2059 ; blocktris.c:4550      CALL c_66697473
.org 0x391C
    ADJSP +6 ; blocktris.c:4551      ADJSP +6
.org 0x391E
    OR R0,R1 ; blocktris.c:4552      OR R0,R1
.org 0x3920
    LDI16 RP0,0x0000 ; blocktris.c:4553      LDI16 RP0,0
.org 0x3924
    BEQ +2 ; blocktris.c:4554      BEQ +2
.org 0x3926
    INC16 RP0 ; blocktris.c:4555      INC16 RP0
.org 0x3928
    JR +4 ; blocktris.c:4556      JR L_534
.org 0x392A
    LDI16 RP0,0x0000 ; blocktris.c:4558      LDI16 RP0,0
.org 0x392E
    OR R0,R1 ; blocktris.c:4560      OR R0,R1
.org 0x3930
    BEQ +37 ; blocktris.c:4561      BEQ L_531
.org 0x3932
    LD16 RP0,[0x8518] ; blocktris.c:4563      LD16 RP0,[c_7078]
.org 0x3936
    DEC16 RP0 ; blocktris.c:4564      DEC16 RP0
.org 0x3938
    ST16 [0x8518],RP0 ; blocktris.c:4565      ST16 [c_7078+0],RP0
.org 0x393C
    LDI16 RP0,0x0001 ; blocktris.c:4566      LDI16 RP0,0x0001
.org 0x3940
    LDI R1,0x00 ; blocktris.c:4567      LDI R1,0
.org 0x3943
    ST [0x8503],R0 ; blocktris.c:4568      ST [c_6368616E676564+0],R0
.org 0x3947
    LDI16 RP0,0x0000 ; blocktris.c:4569      LDI16 RP0,0x0000
.org 0x394B
    LDI R1,0x00 ; blocktris.c:4570      LDI R1,0
.org 0x394E
    PUSH16 RP0 ; blocktris.c:4571      PUSH16 RP0
.org 0x3950
    CALL 0x1ADD ; blocktris.c:4572      CALL c_656666656374
.org 0x3953
    ADJSP +2 ; blocktris.c:4573      ADJSP +2
.org 0x3955
    JR +102 ; blocktris.c:4575      JR L_532
.org 0x3957
    LDXI R0,[RP3+2] ; blocktris.c:4577      LDXI R0,[RP3+2]
.org 0x395A
    LDI R1,0x00 ; blocktris.c:4578      LDI R1,0
.org 0x395D
    ANDI R0,0x80 ; blocktris.c:4579      ANDI R0,128
.org 0x3960
    LDI R1,0x00 ; blocktris.c:4580      LDI R1,0
.org 0x3963
    OR R0,R1 ; blocktris.c:4581      OR R0,R1
.org 0x3965
    BEQ +43 ; blocktris.c:4582      BEQ L_538
.org 0x3967
    LD16 RP0,[0x8518] ; blocktris.c:4584      LD16 RP0,[c_7078]
.org 0x396B
    INC16 RP0 ; blocktris.c:4585      INC16 RP0
.org 0x396D
    PUSH16 RP0 ; blocktris.c:4586      PUSH16 RP0
.org 0x396F
    LD16 RP0,[0x851A] ; blocktris.c:4587      LD16 RP0,[c_7079]
.org 0x3973
    PUSH16 RP0 ; blocktris.c:4588      PUSH16 RP0
.org 0x3975
    LD R0,[0x8505] ; blocktris.c:4589      LD R0,[c_726F74]
.org 0x3979
    LDI R1,0x00 ; blocktris.c:4590      LDI R1,0
.org 0x397C
    LDI R1,0x00 ; blocktris.c:4591      LDI R1,0
.org 0x397F
    PUSH16 RP0 ; blocktris.c:4592      PUSH16 RP0
.org 0x3981
    CALL 0x2059 ; blocktris.c:4593      CALL c_66697473
.org 0x3984
    ADJSP +6 ; blocktris.c:4594      ADJSP +6
.org 0x3986
    OR R0,R1 ; blocktris.c:4595      OR R0,R1
.org 0x3988
    LDI16 RP0,0x0000 ; blocktris.c:4596      LDI16 RP0,0
.org 0x398C
    BEQ +2 ; blocktris.c:4597      BEQ +2
.org 0x398E
    INC16 RP0 ; blocktris.c:4598      INC16 RP0
.org 0x3990
    JR +4 ; blocktris.c:4599      JR L_539
.org 0x3992
    LDI16 RP0,0x0000 ; blocktris.c:4601      LDI16 RP0,0
.org 0x3996
    OR R0,R1 ; blocktris.c:4603      OR R0,R1
.org 0x3998
    BEQ +35 ; blocktris.c:4604      BEQ L_536
.org 0x399A
    LD16 RP0,[0x8518] ; blocktris.c:4606      LD16 RP0,[c_7078]
.org 0x399E
    INC16 RP0 ; blocktris.c:4607      INC16 RP0
.org 0x39A0
    ST16 [0x8518],RP0 ; blocktris.c:4608      ST16 [c_7078+0],RP0
.org 0x39A4
    LDI16 RP0,0x0001 ; blocktris.c:4609      LDI16 RP0,0x0001
.org 0x39A8
    LDI R1,0x00 ; blocktris.c:4610      LDI R1,0
.org 0x39AB
    ST [0x8503],R0 ; blocktris.c:4611      ST [c_6368616E676564+0],R0
.org 0x39AF
    LDI16 RP0,0x0000 ; blocktris.c:4612      LDI16 RP0,0x0000
.org 0x39B3
    LDI R1,0x00 ; blocktris.c:4613      LDI R1,0
.org 0x39B6
    PUSH16 RP0 ; blocktris.c:4614      PUSH16 RP0
.org 0x39B8
    CALL 0x1ADD ; blocktris.c:4615      CALL c_656666656374
.org 0x39BB
    ADJSP +2 ; blocktris.c:4616      ADJSP +2
.org 0x39BD
    LDI16 RP0,0x0030 ; blocktris.c:4622      LDI16 RP0,0x0030
.org 0x39C1
    PUSH16 RP0 ; blocktris.c:4623      PUSH16 RP0
.org 0x39C3
    LD R0,[0x8509] ; blocktris.c:4624      LD R0,[c_6C6576656C]
.org 0x39C7
    LDI R1,0x00 ; blocktris.c:4625      LDI R1,0
.org 0x39CA
    DEC16 RP0 ; blocktris.c:4626      DEC16 RP0
.org 0x39CC
    SHL R0 ; blocktris.c:4627      SHL R0
.org 0x39CE
    RCL R1 ; blocktris.c:4628      RCL R1
.org 0x39D0
    MOV16 RP1,RP0 ; blocktris.c:4629      MOV16 RP1,RP0
.org 0x39D2
    POP16 RP0 ; blocktris.c:4630      POP16 RP0
.org 0x39D4
    SUB16 RP0,RP1 ; blocktris.c:4631      SUB16 RP0,RP1
.org 0x39D6
    LDI R1,0x00 ; blocktris.c:4632      LDI R1,0
.org 0x39D9
    LDI R1,0x00 ; blocktris.c:4633      LDI R1,0
.org 0x39DC
    STXI [RP3+5],R0 ; blocktris.c:4634      STXI [RP3+5],R0
.org 0x39DF
    LDXI R0,[RP3+2] ; blocktris.c:4635      LDXI R0,[RP3+2]
.org 0x39E2
    LDI R1,0x00 ; blocktris.c:4636      LDI R1,0
.org 0x39E5
    ANDI R0,0x20 ; blocktris.c:4637      ANDI R0,32
.org 0x39E8
    LDI R1,0x00 ; blocktris.c:4638      LDI R1,0
.org 0x39EB
    OR R0,R1 ; blocktris.c:4639      OR R0,R1
.org 0x39ED
    BEQ +10 ; blocktris.c:4640      BEQ L_542
.org 0x39EF
    LDI16 RP0,0x0003 ; blocktris.c:4642      LDI16 RP0,0x0003
.org 0x39F3
    LDI R1,0x00 ; blocktris.c:4643      LDI R1,0
.org 0x39F6
    STXI [RP3+5],R0 ; blocktris.c:4644      STXI [RP3+5],R0
.org 0x39F9
    LD R0,[0x850A] ; blocktris.c:4646      LD R0,[c_636C6F636B]
.org 0x39FD
    LDI R1,0x00 ; blocktris.c:4647      LDI R1,0
.org 0x3A00
    INC16 RP0 ; blocktris.c:4648      INC16 RP0
.org 0x3A02
    LDI R1,0x00 ; blocktris.c:4649      LDI R1,0
.org 0x3A05
    ST [0x850A],R0 ; blocktris.c:4650      ST [c_636C6F636B+0],R0
.org 0x3A09
    LDXI R2,[RP3+5] ; blocktris.c:4651      LDXI R2,[RP3+5]
.org 0x3A0C
    LDI R3,0x00 ; blocktris.c:4652      LDI R3,0
.org 0x3A0F
    CMP16 RP0,RP1 ; blocktris.c:4653      CMP16 RP0,RP1
.org 0x3A11
    BLT +14 ; blocktris.c:4654      BLT L_544
.org 0x3A13
    LDI16 RP0,0x0000 ; blocktris.c:4656      LDI16 RP0,0x0000
.org 0x3A17
    LDI R1,0x00 ; blocktris.c:4657      LDI R1,0
.org 0x3A1A
    ST [0x850A],R0 ; blocktris.c:4658      ST [c_636C6F636B+0],R0
.org 0x3A1E
    CALL 0x2D13 ; blocktris.c:4659      CALL c_646F776E
.org 0x3A21
    LD R0,[0x8508] ; blocktris.c:4663      LD R0,[c_7374617465]
.org 0x3A25
    LDI R1,0x00 ; blocktris.c:4664      LDI R1,0
.org 0x3A28
    LDI16 RP1,0x0001 ; blocktris.c:4665      LDI16 RP1,0x0001
.org 0x3A2C
    CMP16 RP0,RP1 ; blocktris.c:4666      CMP16 RP0,RP1
.org 0x3A2E
    BNE +19 ; blocktris.c:4667      BNE L_549
.org 0x3A30
    LD R0,[0x8503] ; blocktris.c:4669      LD R0,[c_6368616E676564]
.org 0x3A34
    LDI R1,0x00 ; blocktris.c:4670      LDI R1,0
.org 0x3A37
    OR R0,R1 ; blocktris.c:4671      OR R0,R1
.org 0x3A39
    LDI16 RP0,0x0000 ; blocktris.c:4672      LDI16 RP0,0
.org 0x3A3D
    BEQ +2 ; blocktris.c:4673      BEQ +2
.org 0x3A3F
    INC16 RP0 ; blocktris.c:4674      INC16 RP0
.org 0x3A41
    JR +4 ; blocktris.c:4675      JR L_550
.org 0x3A43
    LDI16 RP0,0x0000 ; blocktris.c:4677      LDI16 RP0,0
.org 0x3A47
    OR R0,R1 ; blocktris.c:4679      OR R0,R1
.org 0x3A49
    BEQ +3 ; blocktris.c:4680      BEQ L_547
.org 0x3A4B
    CALL 0x23D2 ; blocktris.c:4682      CALL c_72656E646572
.org 0x3A4E
    JMP 0x3578 ; blocktris.c:4687      JMP L_472
.org 0x3A51
    LDI16 RP0,0x0000 ; blocktris.c:4691      LDI16 RP0,0x0000
.org 0x3A55
    JR +4 ; blocktris.c:4692      JR L_454
.org 0x3A57
    LDI16 RP0,0x0000 ; blocktris.c:4694      LDI16 RP0,0
.org 0x3A5B
    LDI16 RP1,0x0010 ; blocktris.c:4696      LDI16 RP1,16
.org 0x3A5F
    ADD16 RP3,RP1 ; blocktris.c:4697      ADD16 RP3,RP1
.org 0x3A61
    RET ; blocktris.c:4698      RET
.org 0x3A62
    HALT ; blocktris.c:4700      HALT
.org 0x3A63
    JR -3 ; blocktris.c:4701      JR __frame_fault
.org 0x3A65
    LDI16 RP2,0x0000 ; blocktris.c:4704      LDI16 RP2,0
.org 0x3A69
    SHR R3 ; blocktris.c:4706      SHR R3
.org 0x3A6B
    RCR R2 ; blocktris.c:4707      RCR R2
.org 0x3A6D
    BCC +2 ; blocktris.c:4708      BCC __mul_next
.org 0x3A6F
    ADD16 RP2,RP0 ; blocktris.c:4709      ADD16 RP2,RP0
.org 0x3A71
    ADD16 RP0,RP0 ; blocktris.c:4711      ADD16 RP0,RP0
.org 0x3A73
    TEST R3,R3 ; blocktris.c:4712      TEST R3,R3
.org 0x3A75
    BNE -14 ; blocktris.c:4713      BNE __mul_loop
.org 0x3A77
    TEST R2,R2 ; blocktris.c:4714      TEST R2,R2
.org 0x3A79
    BNE -18 ; blocktris.c:4715      BNE __mul_loop
.org 0x3A7B
    MOV16 RP0,RP2 ; blocktris.c:4716      MOV16 RP0,RP2
.org 0x3A7D
    RET ; blocktris.c:4717      RET
.org 0x3A7E
    PUSH16 RP3 ; blocktris.c:4722      PUSH16 RP3
.org 0x3A80
    LDI R7,0x00 ; blocktris.c:4723      LDI R7,0
.org 0x3A83
    TEST R1,R1 ; blocktris.c:4724      TEST R1,R1
.org 0x3A85
    BPL +9 ; blocktris.c:4725      BPL __div_rhs
.org 0x3A87
    NOT R0 ; blocktris.c:4726      NOT R0
.org 0x3A89
    NOT R1 ; blocktris.c:4727      NOT R1
.org 0x3A8B
    INC16 RP0 ; blocktris.c:4728      INC16 RP0
.org 0x3A8D
    LDI R7,0x03 ; blocktris.c:4729      LDI R7,3
.org 0x3A90
    TEST R3,R3 ; blocktris.c:4731      TEST R3,R3
.org 0x3A92
    BPL +16 ; blocktris.c:4732      BPL __div_run
.org 0x3A94
    NOT R2 ; blocktris.c:4733      NOT R2
.org 0x3A96
    NOT R3 ; blocktris.c:4734      NOT R3
.org 0x3A98
    INC16 RP1 ; blocktris.c:4735      INC16 RP1
.org 0x3A9A
    XORI R7,0x01 ; blocktris.c:4736      XORI R7,1
.org 0x3A9D
    JR +5 ; blocktris.c:4737      JR __div_run
.org 0x3A9F
    PUSH16 RP3 ; blocktris.c:4739      PUSH16 RP3
.org 0x3AA1
    LDI R7,0x00 ; blocktris.c:4740      LDI R7,0
.org 0x3AA4
    MOV R6,R2 ; blocktris.c:4742      MOV R6,R2
.org 0x3AA6
    OR R6,R3 ; blocktris.c:4743      OR R6,R3
.org 0x3AA8
    BEQ +46 ; blocktris.c:4744      BEQ __div_zero
.org 0x3AAA
    LDI R6,0x10 ; blocktris.c:4745      LDI R6,16
.org 0x3AAD
    LDI16 RP2,0x0000 ; blocktris.c:4746      LDI16 RP2,0
.org 0x3AB1
    ADD16 RP0,RP0 ; blocktris.c:4748      ADD16 RP0,RP0
.org 0x3AB3
    ADC16 RP2,RP2 ; blocktris.c:4749      ADC16 RP2,RP2
.org 0x3AB5
    CMP16 RP2,RP1 ; blocktris.c:4750      CMP16 RP2,RP1
.org 0x3AB7
    BLO +4 ; blocktris.c:4751      BLO __div_next
.org 0x3AB9
    SUB16 RP2,RP1 ; blocktris.c:4752      SUB16 RP2,RP1
.org 0x3ABB
    INC16 RP0 ; blocktris.c:4753      INC16 RP0
.org 0x3ABD
    DEC R6 ; blocktris.c:4755      DEC R6
.org 0x3ABF
    BNE -16 ; blocktris.c:4756      BNE __div_loop
.org 0x3AC1
    SHR R7 ; blocktris.c:4757      SHR R7
.org 0x3AC3
    BCC +6 ; blocktris.c:4758      BCC __div_sign_r
.org 0x3AC5
    NOT R0 ; blocktris.c:4759      NOT R0
.org 0x3AC7
    NOT R1 ; blocktris.c:4760      NOT R1
.org 0x3AC9
    INC16 RP0 ; blocktris.c:4761      INC16 RP0
.org 0x3ACB
    SHR R7 ; blocktris.c:4763      SHR R7
.org 0x3ACD
    BCC +6 ; blocktris.c:4764      BCC __div_done
.org 0x3ACF
    NOT R4 ; blocktris.c:4765      NOT R4
.org 0x3AD1
    NOT R5 ; blocktris.c:4766      NOT R5
.org 0x3AD3
    INC16 RP2 ; blocktris.c:4767      INC16 RP2
.org 0x3AD5
    POP16 RP3 ; blocktris.c:4769      POP16 RP3
.org 0x3AD7
    RET ; blocktris.c:4770      RET
.org 0x3AD8
    HALT ; blocktris.c:4772      HALT
.org 0x3AD9
    JR -3 ; blocktris.c:4773      JR __div_zero
.org 0x3ADB
    .byte 0x47,0x41,0x4D,0x45,0x20,0x4F,0x56,0x45,0x52,0x00
.org 0x3AE5
    .byte 0x45,0x4E,0x54,0x45,0x52,0x20,0x54,0x4F,0x20,0x52,0x45,0x54,0x52,0x59,0x00
.org 0x3AF4
    .byte 0x42,0x4C,0x4F,0x43,0x4B,0x20,0x54,0x52,0x49,0x53,0x00
.org 0x3AFF
    .byte 0x53,0x43,0x4F,0x52,0x45,0x00
.org 0x3B05
    .byte 0x4C,0x49,0x4E,0x45,0x53,0x00
.org 0x3B0B
    .byte 0x4C,0x45,0x56,0x45,0x4C,0x00
.org 0x3B11
    .byte 0x42,0x45,0x53,0x54,0x00
.org 0x3B16
    .byte 0x4E,0x45,0x58,0x54,0x00
.org 0x3B1B
    .byte 0x41,0x52,0x52,0x4F,0x57,0x53,0x20,0x4D,0x4F,0x56,0x45,0x20,0x20,0x55,0x50,0x20
.org 0x3B2B
    .byte 0x52,0x4F,0x54,0x41,0x54,0x45,0x00
.org 0x3B32
    .byte 0x53,0x50,0x41,0x43,0x45,0x20,0x44,0x52,0x4F,0x50,0x20,0x20,0x53,0x54,0x41,0x52
.org 0x3B42
    .byte 0x54,0x20,0x50,0x41,0x55,0x53,0x45,0x00
.org 0x3B4A
    .byte 0x42,0x4C,0x4F,0x43,0x4B,0x20,0x54,0x52,0x49,0x53,0x00
.org 0x3B55
    .byte 0x41,0x48,0x4E,0x20,0x38,0x20,0x43,0x48,0x49,0x50,0x54,0x55,0x4E,0x45,0x20,0x45
.org 0x3B65
    .byte 0x44,0x49,0x54,0x49,0x4F,0x4E,0x00
.org 0x3B6C
    .byte 0x50,0x52,0x45,0x53,0x53,0x20,0x45,0x4E,0x54,0x45,0x52,0x20,0x54,0x4F,0x20,0x53
.org 0x3B7C
    .byte 0x54,0x41,0x52,0x54,0x00
.org 0x3B81
    .byte 0x54,0x41,0x42,0x20,0x54,0x4F,0x20,0x45,0x58,0x49,0x54,0x00
.org 0x3B8D
    .byte 0x50,0x41,0x55,0x53,0x45,0x44,0x00
.org 0x3B94
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x3B9B
    .byte 0x00,0x01,0x02,0x03,0x02,0x02,0x02,0x02,0x00,0x01,0x02,0x03,0x01,0x01,0x01,0x01
.org 0x3BAB
    .byte 0x01,0x02,0x01,0x02,0x01,0x02,0x01,0x02,0x01,0x02,0x01,0x02,0x01,0x02,0x01,0x02
.org 0x3BBB
    .byte 0x01,0x00,0x01,0x02,0x01,0x01,0x02,0x01,0x00,0x01,0x02,0x01,0x01,0x00,0x01,0x01
.org 0x3BCB
    .byte 0x01,0x02,0x00,0x01,0x01,0x01,0x02,0x02,0x01,0x02,0x00,0x01,0x00,0x00,0x01,0x01
.org 0x3BDB
    .byte 0x00,0x01,0x01,0x02,0x02,0x01,0x02,0x01,0x00,0x01,0x01,0x02,0x01,0x00,0x01,0x00
.org 0x3BEB
    .byte 0x00,0x00,0x01,0x02,0x01,0x02,0x01,0x01,0x00,0x01,0x02,0x02,0x01,0x01,0x00,0x01
.org 0x3BFB
    .byte 0x02,0x00,0x01,0x02,0x01,0x01,0x01,0x02,0x00,0x01,0x02,0x00,0x00,0x01,0x01,0x01
.org 0x3C0B
    .byte 0x01,0x01,0x01,0x01,0x00,0x01,0x02,0x03,0x02,0x02,0x02,0x02,0x00,0x01,0x02,0x03
.org 0x3C1B
    .byte 0x00,0x00,0x01,0x01,0x00,0x00,0x01,0x01,0x00,0x00,0x01,0x01,0x00,0x00,0x01,0x01
.org 0x3C2B
    .byte 0x00,0x01,0x01,0x01,0x00,0x01,0x01,0x02,0x01,0x01,0x01,0x02,0x00,0x01,0x01,0x02
.org 0x3C3B
    .byte 0x00,0x00,0x01,0x01,0x00,0x01,0x01,0x02,0x01,0x01,0x02,0x02,0x00,0x01,0x01,0x02
.org 0x3C4B
    .byte 0x00,0x00,0x01,0x01,0x00,0x01,0x01,0x02,0x01,0x01,0x02,0x02,0x00,0x01,0x01,0x02
.org 0x3C5B
    .byte 0x00,0x01,0x01,0x01,0x00,0x00,0x01,0x02,0x01,0x01,0x01,0x02,0x00,0x01,0x02,0x02
.org 0x3C6B
    .byte 0x00,0x01,0x01,0x01,0x00,0x01,0x02,0x02,0x01,0x01,0x01,0x02,0x00,0x00,0x01,0x02
.org 0x3C7B
    .byte 0x0E,0x11,0x11,0x1F,0x11,0x11,0x11,0x1E,0x11,0x11,0x1E,0x11,0x11,0x1E,0x0E,0x11
.org 0x3C8B
    .byte 0x10,0x10,0x10,0x11,0x0E,0x1E,0x11,0x11,0x11,0x11,0x11,0x1E,0x1F,0x10,0x10,0x1E
.org 0x3C9B
    .byte 0x10,0x10,0x1F,0x1F,0x10,0x10,0x1E,0x10,0x10,0x10,0x0E,0x11,0x10,0x17,0x11,0x11
.org 0x3CAB
    .byte 0x0F,0x11,0x11,0x11,0x1F,0x11,0x11,0x11,0x0E,0x04,0x04,0x04,0x04,0x04,0x0E,0x07
.org 0x3CBB
    .byte 0x02,0x02,0x02,0x12,0x12,0x0C,0x11,0x12,0x14,0x18,0x14,0x12,0x11,0x10,0x10,0x10
.org 0x3CCB
    .byte 0x10,0x10,0x10,0x1F,0x11,0x1B,0x15,0x15,0x11,0x11,0x11,0x11,0x19,0x15,0x13,0x11
.org 0x3CDB
    .byte 0x11,0x11,0x0E,0x11,0x11,0x11,0x11,0x11,0x0E,0x1E,0x11,0x11,0x1E,0x10,0x10,0x10
.org 0x3CEB
    .byte 0x0E,0x11,0x11,0x11,0x15,0x12,0x0D,0x1E,0x11,0x11,0x1E,0x14,0x12,0x11,0x0F,0x10
.org 0x3CFB
    .byte 0x10,0x0E,0x01,0x01,0x1E,0x1F,0x04,0x04,0x04,0x04,0x04,0x04,0x11,0x11,0x11,0x11
.org 0x3D0B
    .byte 0x11,0x11,0x0E,0x11,0x11,0x11,0x11,0x11,0x0A,0x04,0x11,0x11,0x11,0x15,0x15,0x1B
.org 0x3D1B
    .byte 0x11,0x11,0x11,0x0A,0x04,0x0A,0x11,0x11,0x11,0x11,0x0A,0x04,0x04,0x04,0x04,0x1F
.org 0x3D2B
    .byte 0x01,0x02,0x04,0x08,0x10,0x1F,0x0E,0x11,0x13,0x15,0x19,0x11,0x0E,0x04,0x0C,0x04
.org 0x3D3B
    .byte 0x04,0x04,0x04,0x0E,0x0E,0x11,0x01,0x02,0x04,0x08,0x1F,0x1E,0x01,0x01,0x0E,0x01
.org 0x3D4B
    .byte 0x01,0x1E,0x02,0x06,0x0A,0x12,0x1F,0x02,0x02,0x1F,0x10,0x10,0x1E,0x01,0x01,0x1E
.org 0x3D5B
    .byte 0x0E,0x10,0x10,0x1E,0x11,0x11,0x0E,0x1F,0x01,0x02,0x04,0x08,0x08,0x08,0x0E,0x11
.org 0x3D6B
    .byte 0x11,0x0E,0x11,0x11,0x0E,0x0E,0x11,0x11,0x0F,0x01,0x01,0x0E
.org 0x3D77
    .byte 0x00,0x00,0x00,0x4D,0x59,0x00,0x9D,0x5E,0x00,0x3D,0x64,0x00,0x33,0x6A,0x00,0x83
.org 0x3D87
    .byte 0x70,0x00,0x34,0x77,0x00,0x4B,0x7E,0x00,0xCD,0x85,0x00,0xC2,0x8D,0x00,0x30,0x96
.org 0x3D97
    .byte 0x00,0x1E,0x9F,0x00,0x94,0xA8,0x00,0x9A,0xB2,0x00,0x39,0xBD,0x00,0x7A,0xC8,0x00
.org 0x3DA7
    .byte 0x65,0xD4,0x00,0x07,0xE1,0x00,0x68,0xEE,0x00,0x95,0xFC,0x00,0x9A,0x0B,0x01,0x84
.org 0x3DB7
    .byte 0x1B,0x01,0x60,0x2C,0x01,0x3C,0x3E,0x01,0x28,0x51,0x01,0x35,0x65,0x01,0x72,0x7A
.org 0x3DC7
    .byte 0x01,0xF3,0x90,0x01,0xCB,0xA8,0x01,0x0D,0xC2,0x01,0xD0,0xDC,0x01,0x2A,0xF9,0x01
.org 0x3DD7
    .byte 0x34,0x17,0x02,0x08,0x37,0x02,0xBF,0x58,0x02,0x78,0x7C,0x02,0x51,0xA2,0x02,0x6A
.org 0x3DE7
    .byte 0xCA,0x02,0xE5,0xF4,0x02,0xE7,0x21,0x03,0x96,0x51,0x03,0x1A,0x84,0x03,0xA0,0xB9
.org 0x3DF7
    .byte 0x03,0x55,0xF2,0x03,0x69,0x2E,0x04,0x0F,0x6E,0x04,0x7E,0xB1,0x04,0xF0,0xF8,0x04
.org 0x3E07
    .byte 0xA1,0x44,0x05,0xD3,0x94,0x05
.org 0x3E0D
    .byte 0x1B,0x00,0x22,0x1E,0x22,0x00,0x27,0x22,0x1E,0x22,0x1B,0x00,0x16,0x1B,0x22,0x00
.org 0x3E1D
    .byte 0x1E,0x1C,0x1B,0x00,0x17,0x1B,0x1E,0x00,0x23,0x1E,0x1C,0x1B,0x17,0x00,0x12,0x00
.org 0x3E2D
    .byte 0x1E,0x00,0x25,0x22,0x25,0x00,0x2A,0x25,0x22,0x25,0x1E,0x00,0x19,0x1E,0x25,0x00
.org 0x3E3D
    .byte 0x20,0x1E,0x1D,0x00,0x19,0x1D,0x20,0x00,0x25,0x20,0x1E,0x1D,0x19,0x00,0x14,0x00
.org 0x3E4D
    .byte 0x1B,0x00,0x22,0x1E,0x22,0x00,0x27,0x22,0x1E,0x22,0x1B,0x00,0x16,0x1B,0x22,0x00
.org 0x3E5D
    .byte 0x27,0x25,0x23,0x00,0x20,0x23,0x27,0x00,0x2C,0x27,0x25,0x23,0x20,0x00,0x1B,0x00
.org 0x3E6D
    .byte 0x16,0x00,0x1D,0x1A,0x1D,0x00,0x22,0x1D,0x1A,0x1D,0x16,0x00,0x11,0x16,0x1D,0x00
.org 0x3E7D
    .byte 0x22,0x20,0x1E,0x00,0x1B,0x1E,0x22,0x00,0x27,0x22,0x20,0x1E,0x1B,0x00,0x16,0x00
.org 0x3E8D
    .byte 0x0F,0x00,0x0F,0x00,0x1B,0x00,0x0F,0x00,0x16,0x00,0x0F,0x00,0x1B,0x00,0x16,0x00
.org 0x3E9D
    .byte 0x0B,0x00,0x0B,0x00,0x17,0x00,0x0B,0x00,0x12,0x00,0x0B,0x00,0x17,0x00,0x12,0x00
.org 0x3EAD
    .byte 0x12,0x00,0x12,0x00,0x1E,0x00,0x12,0x00,0x19,0x00,0x12,0x00,0x1E,0x00,0x19,0x00
.org 0x3EBD
    .byte 0x0D,0x00,0x0D,0x00,0x19,0x00,0x0D,0x00,0x14,0x00,0x0D,0x00,0x19,0x00,0x14,0x00
.org 0x3ECD
    .byte 0x0F,0x00,0x0F,0x00,0x1B,0x00,0x0F,0x00,0x16,0x00,0x0F,0x00,0x1B,0x00,0x16,0x00
.org 0x3EDD
    .byte 0x14,0x00,0x14,0x00,0x20,0x00,0x14,0x00,0x1B,0x00,0x14,0x00,0x20,0x00,0x1B,0x00
.org 0x3EED
    .byte 0x0A,0x00,0x0A,0x00,0x16,0x00,0x0A,0x00,0x11,0x00,0x0A,0x00,0x16,0x00,0x11,0x00
.org 0x3EFD
    .byte 0x0F,0x00,0x0F,0x00,0x1B,0x00,0x0F,0x00,0x16,0x00,0x0F,0x00,0x1B,0x00,0x16,0x00
.org 0x3F0D
    .byte 0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27
.org 0x3F1D
    .byte 0x17,0x1B,0x1E,0x23,0x17,0x1B,0x1E,0x23,0x17,0x1B,0x1E,0x23,0x17,0x1B,0x1E,0x23
.org 0x3F2D
    .byte 0x1E,0x22,0x25,0x2A,0x1E,0x22,0x25,0x2A,0x1E,0x22,0x25,0x2A,0x1E,0x22,0x25,0x2A
.org 0x3F3D
    .byte 0x19,0x1D,0x20,0x25,0x19,0x1D,0x20,0x25,0x19,0x1D,0x20,0x25,0x19,0x1D,0x20,0x25
.org 0x3F4D
    .byte 0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27
.org 0x3F5D
    .byte 0x20,0x23,0x27,0x2C,0x20,0x23,0x27,0x2C,0x20,0x23,0x27,0x2C,0x20,0x23,0x27,0x2C
.org 0x3F6D
    .byte 0x16,0x1A,0x1D,0x22,0x16,0x1A,0x1D,0x22,0x16,0x1A,0x1D,0x22,0x16,0x1A,0x1D,0x22
.org 0x3F7D
    .byte 0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27,0x1B,0x1E,0x22,0x27
.org 0x3F8D
    .byte 0x00,0x00,0x12,0x01,0xFF,0x05,0xFF,0x0E,0xCF,0x08,0x5F,0x02,0x3F,0x0F,0x9F,0x04
.org 0x3F9D
    .byte 0xF0,0x0F,0xFF,0x0F,0x44,0x04,0x77,0x07,0xAA,0x0A,0xCC,0x0C,0xEE,0x0E,0xFF,0x0F
.org 0x3FAD
    .byte 0x27,0x00,0x25,0x00,0x23,0x00,0x22,0x00,0x1E,0x00,0x1B,0x00,0x1D,0x1E,0x1D,0x1A
.org 0x3FBD
    .byte 0x16,0x00,0x1B,0x1B,0x1B,0x00,0x00,0x00
.org 0x3FC5
    .byte 0x0F,0x00,0x0F,0x00,0x0B,0x00,0x0B,0x00,0x0D,0x00,0x0D,0x00,0x0A,0x00,0x0A,0x00
.org 0x3FD5
    .byte 0x0A,0x00,0x0F,0x0F,0x0F,0x00,0x00,0x00
.org 0x3FDD
    .byte 0x1B,0x1E,0x22,0x27,0x17,0x1B,0x1E,0x23,0x19,0x1D,0x20,0x25,0x16,0x1A,0x1D,0x22
.org 0x3FED
    .byte 0x16,0x1A,0x1B,0x1E,0x22,0x00,0x00,0x00
