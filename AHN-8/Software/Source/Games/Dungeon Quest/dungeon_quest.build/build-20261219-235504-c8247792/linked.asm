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
    LDI16 RP2,0x1170 ; LDI16 RP2,4464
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
    CALL 0x415B ; CALL 16731
.org 0x1063
    JMP 0x0208 ; JMP 0x0208
.org 0x1066
    LDI16 RP0,0x8010 ; dungeon_quest.c:191      LDI16 RP0,c_617274
.org 0x106A
    LDI16 RP1,0x488E ; dungeon_quest.c:192      LDI16 RP1,init_0
.org 0x106E
    LDI16 RP2,0x0120 ; dungeon_quest.c:193      LDI16 RP2,288
.org 0x1072
    PUSH16 RP3 ; dungeon_quest.c:194      PUSH16 RP3
.org 0x1074
    LDX R6,[RP1] ; dungeon_quest.c:196      LDX R6,[RP1]
.org 0x1076
    STX [RP0],R6 ; dungeon_quest.c:197      STX [RP0],R6
.org 0x1078
    INC16 RP0 ; dungeon_quest.c:198      INC16 RP0
.org 0x107A
    INC16 RP1 ; dungeon_quest.c:199      INC16 RP1
.org 0x107C
    DEC16 RP2 ; dungeon_quest.c:200      DEC16 RP2
.org 0x107E
    BNE -12 ; dungeon_quest.c:201      BNE L_1
.org 0x1080
    POP16 RP3 ; dungeon_quest.c:202      POP16 RP3
.org 0x1082
    LDI16 RP0,0x8130 ; dungeon_quest.c:204      LDI16 RP0,c_666F6E745F726F7773
.org 0x1086
    LDI16 RP1,0x49AE ; dungeon_quest.c:205      LDI16 RP1,init_1
.org 0x108A
    LDI16 RP2,0x00FC ; dungeon_quest.c:206      LDI16 RP2,252
.org 0x108E
    PUSH16 RP3 ; dungeon_quest.c:207      PUSH16 RP3
.org 0x1090
    LDX R6,[RP1] ; dungeon_quest.c:209      LDX R6,[RP1]
.org 0x1092
    STX [RP0],R6 ; dungeon_quest.c:210      STX [RP0],R6
.org 0x1094
    INC16 RP0 ; dungeon_quest.c:211      INC16 RP0
.org 0x1096
    INC16 RP1 ; dungeon_quest.c:212      INC16 RP1
.org 0x1098
    DEC16 RP2 ; dungeon_quest.c:213      DEC16 RP2
.org 0x109A
    BNE -12 ; dungeon_quest.c:214      BNE L_2
.org 0x109C
    POP16 RP3 ; dungeon_quest.c:215      POP16 RP3
.org 0x109E
    LDI16 RP0,0x822C ; dungeon_quest.c:217      LDI16 RP0,c_6E6F746573
.org 0x10A2
    LDI16 RP1,0x4AAA ; dungeon_quest.c:218      LDI16 RP1,init_2
.org 0x10A6
    LDI16 RP2,0x0030 ; dungeon_quest.c:219      LDI16 RP2,48
.org 0x10AA
    PUSH16 RP3 ; dungeon_quest.c:220      PUSH16 RP3
.org 0x10AC
    LDX R6,[RP1] ; dungeon_quest.c:222      LDX R6,[RP1]
.org 0x10AE
    STX [RP0],R6 ; dungeon_quest.c:223      STX [RP0],R6
.org 0x10B0
    INC16 RP0 ; dungeon_quest.c:224      INC16 RP0
.org 0x10B2
    INC16 RP1 ; dungeon_quest.c:225      INC16 RP1
.org 0x10B4
    DEC16 RP2 ; dungeon_quest.c:226      DEC16 RP2
.org 0x10B6
    BNE -12 ; dungeon_quest.c:227      BNE L_3
.org 0x10B8
    POP16 RP3 ; dungeon_quest.c:228      POP16 RP3
.org 0x10BA
    LDI16 RP0,0x825C ; dungeon_quest.c:230      LDI16 RP0,c_636F6C6F7273
.org 0x10BE
    LDI16 RP1,0x4ADA ; dungeon_quest.c:231      LDI16 RP1,init_3
.org 0x10C2
    LDI16 RP2,0x0020 ; dungeon_quest.c:232      LDI16 RP2,32
.org 0x10C6
    PUSH16 RP3 ; dungeon_quest.c:233      PUSH16 RP3
.org 0x10C8
    LDX R6,[RP1] ; dungeon_quest.c:235      LDX R6,[RP1]
.org 0x10CA
    STX [RP0],R6 ; dungeon_quest.c:236      STX [RP0],R6
.org 0x10CC
    INC16 RP0 ; dungeon_quest.c:237      INC16 RP0
.org 0x10CE
    INC16 RP1 ; dungeon_quest.c:238      INC16 RP1
.org 0x10D0
    DEC16 RP2 ; dungeon_quest.c:239      DEC16 RP2
.org 0x10D2
    BNE -12 ; dungeon_quest.c:240      BNE L_4
.org 0x10D4
    POP16 RP3 ; dungeon_quest.c:241      POP16 RP3
.org 0x10D6
    LDI16 RP0,0x827C ; dungeon_quest.c:243      LDI16 RP0,c_6D656C6F6479
.org 0x10DA
    LDI16 RP1,0x4AFA ; dungeon_quest.c:244      LDI16 RP1,init_4
.org 0x10DE
    LDI16 RP2,0x0010 ; dungeon_quest.c:245      LDI16 RP2,16
.org 0x10E2
    PUSH16 RP3 ; dungeon_quest.c:246      PUSH16 RP3
.org 0x10E4
    LDX R6,[RP1] ; dungeon_quest.c:248      LDX R6,[RP1]
.org 0x10E6
    STX [RP0],R6 ; dungeon_quest.c:249      STX [RP0],R6
.org 0x10E8
    INC16 RP0 ; dungeon_quest.c:250      INC16 RP0
.org 0x10EA
    INC16 RP1 ; dungeon_quest.c:251      INC16 RP1
.org 0x10EC
    DEC16 RP2 ; dungeon_quest.c:252      DEC16 RP2
.org 0x10EE
    BNE -12 ; dungeon_quest.c:253      BNE L_5
.org 0x10F0
    POP16 RP3 ; dungeon_quest.c:254      POP16 RP3
.org 0x10F2
    LDI16 RP0,0x828C ; dungeon_quest.c:256      LDI16 RP0,c_666C6F6F7230
.org 0x10F6
    LDI16 RP1,0x4B0A ; dungeon_quest.c:257      LDI16 RP1,init_5
.org 0x10FA
    LDI16 RP2,0x0326 ; dungeon_quest.c:258      LDI16 RP2,806
.org 0x10FE
    PUSH16 RP3 ; dungeon_quest.c:259      PUSH16 RP3
.org 0x1100
    LDX R6,[RP1] ; dungeon_quest.c:261      LDX R6,[RP1]
.org 0x1102
    STX [RP0],R6 ; dungeon_quest.c:262      STX [RP0],R6
.org 0x1104
    INC16 RP0 ; dungeon_quest.c:263      INC16 RP0
.org 0x1106
    INC16 RP1 ; dungeon_quest.c:264      INC16 RP1
.org 0x1108
    DEC16 RP2 ; dungeon_quest.c:265      DEC16 RP2
.org 0x110A
    BNE -12 ; dungeon_quest.c:266      BNE L_6
.org 0x110C
    POP16 RP3 ; dungeon_quest.c:267      POP16 RP3
.org 0x110E
    LDI16 RP0,0x85B2 ; dungeon_quest.c:269      LDI16 RP0,c_666C6F6F7231
.org 0x1112
    LDI16 RP1,0x4E30 ; dungeon_quest.c:270      LDI16 RP1,init_6
.org 0x1116
    LDI16 RP2,0x0326 ; dungeon_quest.c:271      LDI16 RP2,806
.org 0x111A
    PUSH16 RP3 ; dungeon_quest.c:272      PUSH16 RP3
.org 0x111C
    LDX R6,[RP1] ; dungeon_quest.c:274      LDX R6,[RP1]
.org 0x111E
    STX [RP0],R6 ; dungeon_quest.c:275      STX [RP0],R6
.org 0x1120
    INC16 RP0 ; dungeon_quest.c:276      INC16 RP0
.org 0x1122
    INC16 RP1 ; dungeon_quest.c:277      INC16 RP1
.org 0x1124
    DEC16 RP2 ; dungeon_quest.c:278      DEC16 RP2
.org 0x1126
    BNE -12 ; dungeon_quest.c:279      BNE L_7
.org 0x1128
    POP16 RP3 ; dungeon_quest.c:280      POP16 RP3
.org 0x112A
    LDI16 RP0,0x88D8 ; dungeon_quest.c:282      LDI16 RP0,c_666C6F6F7232
.org 0x112E
    LDI16 RP1,0x5156 ; dungeon_quest.c:283      LDI16 RP1,init_7
.org 0x1132
    LDI16 RP2,0x0326 ; dungeon_quest.c:284      LDI16 RP2,806
.org 0x1136
    PUSH16 RP3 ; dungeon_quest.c:285      PUSH16 RP3
.org 0x1138
    LDX R6,[RP1] ; dungeon_quest.c:287      LDX R6,[RP1]
.org 0x113A
    STX [RP0],R6 ; dungeon_quest.c:288      STX [RP0],R6
.org 0x113C
    INC16 RP0 ; dungeon_quest.c:289      INC16 RP0
.org 0x113E
    INC16 RP1 ; dungeon_quest.c:290      INC16 RP1
.org 0x1140
    DEC16 RP2 ; dungeon_quest.c:291      DEC16 RP2
.org 0x1142
    BNE -12 ; dungeon_quest.c:292      BNE L_8
.org 0x1144
    POP16 RP3 ; dungeon_quest.c:293      POP16 RP3
.org 0x1146
    LDI16 RP0,0x8F68 ; dungeon_quest.c:295      LDI16 RP0,c_73686F745F7069746368
.org 0x114A
    LDI16 RP1,0x547C ; dungeon_quest.c:296      LDI16 RP1,init_8
.org 0x114E
    LDI16 RP2,0x0012 ; dungeon_quest.c:297      LDI16 RP2,18
.org 0x1152
    PUSH16 RP3 ; dungeon_quest.c:298      PUSH16 RP3
.org 0x1154
    LDX R6,[RP1] ; dungeon_quest.c:300      LDX R6,[RP1]
.org 0x1156
    STX [RP0],R6 ; dungeon_quest.c:301      STX [RP0],R6
.org 0x1158
    INC16 RP0 ; dungeon_quest.c:302      INC16 RP0
.org 0x115A
    INC16 RP1 ; dungeon_quest.c:303      INC16 RP1
.org 0x115C
    DEC16 RP2 ; dungeon_quest.c:304      DEC16 RP2
.org 0x115E
    BNE -12 ; dungeon_quest.c:305      BNE L_9
.org 0x1160
    POP16 RP3 ; dungeon_quest.c:306      POP16 RP3
.org 0x1162
    LDI16 RP0,0x8F7A ; dungeon_quest.c:308      LDI16 RP0,c_7468656D655F7069746368
.org 0x1166
    LDI16 RP1,0x548E ; dungeon_quest.c:309      LDI16 RP1,init_9
.org 0x116A
    LDI16 RP2,0x0096 ; dungeon_quest.c:310      LDI16 RP2,150
.org 0x116E
    PUSH16 RP3 ; dungeon_quest.c:311      PUSH16 RP3
.org 0x1170
    LDX R6,[RP1] ; dungeon_quest.c:313      LDX R6,[RP1]
.org 0x1172
    STX [RP0],R6 ; dungeon_quest.c:314      STX [RP0],R6
.org 0x1174
    INC16 RP0 ; dungeon_quest.c:315      INC16 RP0
.org 0x1176
    INC16 RP1 ; dungeon_quest.c:316      INC16 RP1
.org 0x1178
    DEC16 RP2 ; dungeon_quest.c:317      DEC16 RP2
.org 0x117A
    BNE -12 ; dungeon_quest.c:318      BNE L_10
.org 0x117C
    POP16 RP3 ; dungeon_quest.c:319      POP16 RP3
.org 0x117E
    LDI16 RP0,0x9010 ; dungeon_quest.c:321      LDI16 RP0,c_7468656D655F73636F7265
.org 0x1182
    LDI16 RP1,0x5524 ; dungeon_quest.c:322      LDI16 RP1,init_10
.org 0x1186
    LDI16 RP2,0x0140 ; dungeon_quest.c:323      LDI16 RP2,320
.org 0x118A
    PUSH16 RP3 ; dungeon_quest.c:324      PUSH16 RP3
.org 0x118C
    LDX R6,[RP1] ; dungeon_quest.c:326      LDX R6,[RP1]
.org 0x118E
    STX [RP0],R6 ; dungeon_quest.c:327      STX [RP0],R6
.org 0x1190
    INC16 RP0 ; dungeon_quest.c:328      INC16 RP0
.org 0x1192
    INC16 RP1 ; dungeon_quest.c:329      INC16 RP1
.org 0x1194
    DEC16 RP2 ; dungeon_quest.c:330      DEC16 RP2
.org 0x1196
    BNE -12 ; dungeon_quest.c:331      BNE L_11
.org 0x1198
    POP16 RP3 ; dungeon_quest.c:332      POP16 RP3
.org 0x119A
    LDI16 RP0,0x9150 ; dungeon_quest.c:334      LDI16 RP0,c_66616E66617265
.org 0x119E
    LDI16 RP1,0x5664 ; dungeon_quest.c:335      LDI16 RP1,init_11
.org 0x11A2
    LDI16 RP2,0x0030 ; dungeon_quest.c:336      LDI16 RP2,48
.org 0x11A6
    PUSH16 RP3 ; dungeon_quest.c:337      PUSH16 RP3
.org 0x11A8
    LDX R6,[RP1] ; dungeon_quest.c:339      LDX R6,[RP1]
.org 0x11AA
    STX [RP0],R6 ; dungeon_quest.c:340      STX [RP0],R6
.org 0x11AC
    INC16 RP0 ; dungeon_quest.c:341      INC16 RP0
.org 0x11AE
    INC16 RP1 ; dungeon_quest.c:342      INC16 RP1
.org 0x11B0
    DEC16 RP2 ; dungeon_quest.c:343      DEC16 RP2
.org 0x11B2
    BNE -12 ; dungeon_quest.c:344      BNE L_12
.org 0x11B4
    POP16 RP3 ; dungeon_quest.c:345      POP16 RP3
.org 0x11B6
    RET ; dungeon_quest.c:346      RET
.org 0x11B7
    LDI16 RP1,0x0008 ; dungeon_quest.c:350      LDI16 RP1,8
.org 0x11BB
    SUB16 RP3,RP1 ; dungeon_quest.c:351      SUB16 RP3,RP1
.org 0x11BD
    LDI16 RP1,0xA000 ; dungeon_quest.c:352      LDI16 RP1,0xA000
.org 0x11C1
    CMP16 RP3,RP1 ; dungeon_quest.c:353      CMP16 RP3,RP1
.org 0x11C3
    BHS +3 ; dungeon_quest.c:354      BHS +3
.org 0x11C5
    JMP 0x46FA ; dungeon_quest.c:355      JMP __frame_fault
.org 0x11C8
    LDS16 RP0,[SP+2] ; dungeon_quest.c:356      LDS16 RP0,[SP+2]
.org 0x11CB
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:357      STXI16 [RP3+0],RP0
.org 0x11CE
    LDI16 RP0,0xF104 ; dungeon_quest.c:359      LDI16 RP0,0xF104
.org 0x11D2
    PUSH16 RP0 ; dungeon_quest.c:360      PUSH16 RP0
.org 0x11D4
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:361      LDXI16 RP0,[RP3+0]
.org 0x11D7
    LDI R1,0x00 ; dungeon_quest.c:362      LDI R1,0
.org 0x11DA
    LDI R1,0x00 ; dungeon_quest.c:363      LDI R1,0
.org 0x11DD
    POP16 RP1 ; dungeon_quest.c:364      POP16 RP1
.org 0x11DF
    STX [RP1],R0 ; dungeon_quest.c:365      STX [RP1],R0
.org 0x11E1
    LDI16 RP0,0xF105 ; dungeon_quest.c:366      LDI16 RP0,0xF105
.org 0x11E5
    PUSH16 RP0 ; dungeon_quest.c:367      PUSH16 RP0
.org 0x11E7
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:368      LDXI16 RP0,[RP3+0]
.org 0x11EA
    MOV R0,R1 ; dungeon_quest.c:369      MOV R0,R1
.org 0x11EC
    LDI R1,0x00 ; dungeon_quest.c:370      LDI R1,0
.org 0x11EF
    LDI R1,0x00 ; dungeon_quest.c:371      LDI R1,0
.org 0x11F2
    LDI R1,0x00 ; dungeon_quest.c:372      LDI R1,0
.org 0x11F5
    POP16 RP1 ; dungeon_quest.c:373      POP16 RP1
.org 0x11F7
    STX [RP1],R0 ; dungeon_quest.c:374      STX [RP1],R0
.org 0x11F9
    LDI16 RP0,0x0000 ; dungeon_quest.c:376      LDI16 RP0,0
.org 0x11FD
    LDI16 RP1,0x0008 ; dungeon_quest.c:378      LDI16 RP1,8
.org 0x1201
    ADD16 RP3,RP1 ; dungeon_quest.c:379      ADD16 RP3,RP1
.org 0x1203
    RET ; dungeon_quest.c:380      RET
.org 0x1204
    LDI16 RP1,0x0008 ; dungeon_quest.c:384      LDI16 RP1,8
.org 0x1208
    SUB16 RP3,RP1 ; dungeon_quest.c:385      SUB16 RP3,RP1
.org 0x120A
    LDI16 RP1,0xA000 ; dungeon_quest.c:386      LDI16 RP1,0xA000
.org 0x120E
    CMP16 RP3,RP1 ; dungeon_quest.c:387      CMP16 RP3,RP1
.org 0x1210
    BHS +3 ; dungeon_quest.c:388      BHS +3
.org 0x1212
    JMP 0x46FA ; dungeon_quest.c:389      JMP __frame_fault
.org 0x1215
    LDS16 RP0,[SP+2] ; dungeon_quest.c:390      LDS16 RP0,[SP+2]
.org 0x1218
    STXI [RP3+0],R0 ; dungeon_quest.c:391      STXI [RP3+0],R0
.org 0x121B
    LDI16 RP0,0xF106 ; dungeon_quest.c:393      LDI16 RP0,0xF106
.org 0x121F
    PUSH16 RP0 ; dungeon_quest.c:394      PUSH16 RP0
.org 0x1221
    LDXI R0,[RP3+0] ; dungeon_quest.c:395      LDXI R0,[RP3+0]
.org 0x1224
    LDI R1,0x00 ; dungeon_quest.c:396      LDI R1,0
.org 0x1227
    LDI R1,0x00 ; dungeon_quest.c:397      LDI R1,0
.org 0x122A
    POP16 RP1 ; dungeon_quest.c:398      POP16 RP1
.org 0x122C
    STX [RP1],R0 ; dungeon_quest.c:399      STX [RP1],R0
.org 0x122E
    LDI16 RP0,0xF106 ; dungeon_quest.c:400      LDI16 RP0,0xF106
.org 0x1232
    PUSH16 RP0 ; dungeon_quest.c:401      PUSH16 RP0
.org 0x1234
    LDI16 RP0,0x0000 ; dungeon_quest.c:402      LDI16 RP0,0x0000
.org 0x1238
    LDI R1,0x00 ; dungeon_quest.c:403      LDI R1,0
.org 0x123B
    POP16 RP1 ; dungeon_quest.c:404      POP16 RP1
.org 0x123D
    STX [RP1],R0 ; dungeon_quest.c:405      STX [RP1],R0
.org 0x123F
    LDI16 RP0,0x0000 ; dungeon_quest.c:407      LDI16 RP0,0
.org 0x1243
    LDI16 RP1,0x0008 ; dungeon_quest.c:409      LDI16 RP1,8
.org 0x1247
    ADD16 RP3,RP1 ; dungeon_quest.c:410      ADD16 RP3,RP1
.org 0x1249
    RET ; dungeon_quest.c:411      RET
.org 0x124A
    LDI16 RP1,0x0008 ; dungeon_quest.c:415      LDI16 RP1,8
.org 0x124E
    SUB16 RP3,RP1 ; dungeon_quest.c:416      SUB16 RP3,RP1
.org 0x1250
    LDI16 RP1,0xA000 ; dungeon_quest.c:417      LDI16 RP1,0xA000
.org 0x1254
    CMP16 RP3,RP1 ; dungeon_quest.c:418      CMP16 RP3,RP1
.org 0x1256
    BHS +3 ; dungeon_quest.c:419      BHS +3
.org 0x1258
    JMP 0x46FA ; dungeon_quest.c:420      JMP __frame_fault
.org 0x125B
    LDS16 RP0,[SP+2] ; dungeon_quest.c:421      LDS16 RP0,[SP+2]
.org 0x125E
    STXI [RP3+0],R0 ; dungeon_quest.c:422      STXI [RP3+0],R0
.org 0x1261
    LDXI R0,[RP3+0] ; dungeon_quest.c:424      LDXI R0,[RP3+0]
.org 0x1264
    LDI R1,0x00 ; dungeon_quest.c:425      LDI R1,0
.org 0x1267
    LDI16 RP1,0x0041 ; dungeon_quest.c:426      LDI16 RP1,0x0041
.org 0x126B
    CMP16 RP0,RP1 ; dungeon_quest.c:427      CMP16 RP0,RP1
.org 0x126D
    BLT +34 ; dungeon_quest.c:428      BLT L_24
.org 0x126F
    LDXI R0,[RP3+0] ; dungeon_quest.c:430      LDXI R0,[RP3+0]
.org 0x1272
    LDI R1,0x00 ; dungeon_quest.c:431      LDI R1,0
.org 0x1275
    LDI16 RP1,0x005A ; dungeon_quest.c:432      LDI16 RP1,0x005A
.org 0x1279
    CMP16 RP0,RP1 ; dungeon_quest.c:433      CMP16 RP0,RP1
.org 0x127B
    LDI16 RP0,0x0001 ; dungeon_quest.c:434      LDI16 RP0,1
.org 0x127F
    BLE +4 ; dungeon_quest.c:435      BLE +4
.org 0x1281
    LDI16 RP0,0x0000 ; dungeon_quest.c:436      LDI16 RP0,0
.org 0x1285
    OR R0,R1 ; dungeon_quest.c:437      OR R0,R1
.org 0x1287
    LDI16 RP0,0x0000 ; dungeon_quest.c:438      LDI16 RP0,0
.org 0x128B
    BEQ +2 ; dungeon_quest.c:439      BEQ +2
.org 0x128D
    INC16 RP0 ; dungeon_quest.c:440      INC16 RP0
.org 0x128F
    JR +4 ; dungeon_quest.c:441      JR L_25
.org 0x1291
    LDI16 RP0,0x0000 ; dungeon_quest.c:443      LDI16 RP0,0
.org 0x1295
    OR R0,R1 ; dungeon_quest.c:445      OR R0,R1
.org 0x1297
    BEQ +26 ; dungeon_quest.c:446      BEQ L_22
.org 0x1299
    LDI16 RP0,0x0020 ; dungeon_quest.c:448      LDI16 RP0,0x0020
.org 0x129D
    LDXI R2,[RP3+0] ; dungeon_quest.c:449      LDXI R2,[RP3+0]
.org 0x12A0
    LDI R3,0x00 ; dungeon_quest.c:450      LDI R3,0
.org 0x12A3
    ADD16 RP0,RP1 ; dungeon_quest.c:451      ADD16 RP0,RP1
.org 0x12A5
    LDI16 RP1,0x0041 ; dungeon_quest.c:452      LDI16 RP1,0x0041
.org 0x12A9
    SUB16 RP0,RP1 ; dungeon_quest.c:453      SUB16 RP0,RP1
.org 0x12AB
    LDI R1,0x00 ; dungeon_quest.c:454      LDI R1,0
.org 0x12AE
    LDI R1,0x00 ; dungeon_quest.c:455      LDI R1,0
.org 0x12B1
    JR +95 ; dungeon_quest.c:456      JR L_19
.org 0x12B3
    LDXI R0,[RP3+0] ; dungeon_quest.c:458      LDXI R0,[RP3+0]
.org 0x12B6
    LDI R1,0x00 ; dungeon_quest.c:459      LDI R1,0
.org 0x12B9
    LDI16 RP1,0x0030 ; dungeon_quest.c:460      LDI16 RP1,0x0030
.org 0x12BD
    CMP16 RP0,RP1 ; dungeon_quest.c:461      CMP16 RP0,RP1
.org 0x12BF
    BLT +34 ; dungeon_quest.c:462      BLT L_28
.org 0x12C1
    LDXI R0,[RP3+0] ; dungeon_quest.c:464      LDXI R0,[RP3+0]
.org 0x12C4
    LDI R1,0x00 ; dungeon_quest.c:465      LDI R1,0
.org 0x12C7
    LDI16 RP1,0x0039 ; dungeon_quest.c:466      LDI16 RP1,0x0039
.org 0x12CB
    CMP16 RP0,RP1 ; dungeon_quest.c:467      CMP16 RP0,RP1
.org 0x12CD
    LDI16 RP0,0x0001 ; dungeon_quest.c:468      LDI16 RP0,1
.org 0x12D1
    BLE +4 ; dungeon_quest.c:469      BLE +4
.org 0x12D3
    LDI16 RP0,0x0000 ; dungeon_quest.c:470      LDI16 RP0,0
.org 0x12D7
    OR R0,R1 ; dungeon_quest.c:471      OR R0,R1
.org 0x12D9
    LDI16 RP0,0x0000 ; dungeon_quest.c:472      LDI16 RP0,0
.org 0x12DD
    BEQ +2 ; dungeon_quest.c:473      BEQ +2
.org 0x12DF
    INC16 RP0 ; dungeon_quest.c:474      INC16 RP0
.org 0x12E1
    JR +4 ; dungeon_quest.c:475      JR L_29
.org 0x12E3
    LDI16 RP0,0x0000 ; dungeon_quest.c:477      LDI16 RP0,0
.org 0x12E7
    OR R0,R1 ; dungeon_quest.c:479      OR R0,R1
.org 0x12E9
    BEQ +26 ; dungeon_quest.c:480      BEQ L_26
.org 0x12EB
    LDI16 RP0,0x003A ; dungeon_quest.c:482      LDI16 RP0,0x003A
.org 0x12EF
    LDXI R2,[RP3+0] ; dungeon_quest.c:483      LDXI R2,[RP3+0]
.org 0x12F2
    LDI R3,0x00 ; dungeon_quest.c:484      LDI R3,0
.org 0x12F5
    ADD16 RP0,RP1 ; dungeon_quest.c:485      ADD16 RP0,RP1
.org 0x12F7
    LDI16 RP1,0x0030 ; dungeon_quest.c:486      LDI16 RP1,0x0030
.org 0x12FB
    SUB16 RP0,RP1 ; dungeon_quest.c:487      SUB16 RP0,RP1
.org 0x12FD
    LDI R1,0x00 ; dungeon_quest.c:488      LDI R1,0
.org 0x1300
    LDI R1,0x00 ; dungeon_quest.c:489      LDI R1,0
.org 0x1303
    JR +13 ; dungeon_quest.c:490      JR L_19
.org 0x1305
    LDI16 RP0,0x0000 ; dungeon_quest.c:492      LDI16 RP0,0x0000
.org 0x1309
    LDI R1,0x00 ; dungeon_quest.c:493      LDI R1,0
.org 0x130C
    JR +4 ; dungeon_quest.c:494      JR L_19
.org 0x130E
    LDI16 RP0,0x0000 ; dungeon_quest.c:496      LDI16 RP0,0
.org 0x1312
    LDI16 RP1,0x0008 ; dungeon_quest.c:498      LDI16 RP1,8
.org 0x1316
    ADD16 RP3,RP1 ; dungeon_quest.c:499      ADD16 RP3,RP1
.org 0x1318
    RET ; dungeon_quest.c:500      RET
.org 0x1319
    LDI16 RP1,0x0008 ; dungeon_quest.c:504      LDI16 RP1,8
.org 0x131D
    SUB16 RP3,RP1 ; dungeon_quest.c:505      SUB16 RP3,RP1
.org 0x131F
    LDI16 RP1,0xA000 ; dungeon_quest.c:506      LDI16 RP1,0xA000
.org 0x1323
    CMP16 RP3,RP1 ; dungeon_quest.c:507      CMP16 RP3,RP1
.org 0x1325
    BHS +3 ; dungeon_quest.c:508      BHS +3
.org 0x1327
    JMP 0x46FA ; dungeon_quest.c:509      JMP __frame_fault
.org 0x132A
    LDS16 RP0,[SP+6] ; dungeon_quest.c:510      LDS16 RP0,[SP+6]
.org 0x132D
    STXI [RP3+0],R0 ; dungeon_quest.c:511      STXI [RP3+0],R0
.org 0x1330
    LDS16 RP0,[SP+4] ; dungeon_quest.c:512      LDS16 RP0,[SP+4]
.org 0x1333
    STXI [RP3+1],R0 ; dungeon_quest.c:513      STXI [RP3+1],R0
.org 0x1336
    LDS16 RP0,[SP+2] ; dungeon_quest.c:514      LDS16 RP0,[SP+2]
.org 0x1339
    STXI16 [RP3+2],RP0 ; dungeon_quest.c:515      STXI16 [RP3+2],RP0
.org 0x133C
    LDI16 RP0,0xD600 ; dungeon_quest.c:517      LDI16 RP0,0xD600
.org 0x1340
    PUSH16 RP0 ; dungeon_quest.c:518      PUSH16 RP0
.org 0x1342
    LDXI R0,[RP3+1] ; dungeon_quest.c:519      LDXI R0,[RP3+1]
.org 0x1345
    LDI R1,0x00 ; dungeon_quest.c:520      LDI R1,0
.org 0x1348
    SHL R0 ; dungeon_quest.c:521      SHL R0
.org 0x134A
    RCL R1 ; dungeon_quest.c:522      RCL R1
.org 0x134C
    SHL R0 ; dungeon_quest.c:523      SHL R0
.org 0x134E
    RCL R1 ; dungeon_quest.c:524      RCL R1
.org 0x1350
    SHL R0 ; dungeon_quest.c:525      SHL R0
.org 0x1352
    RCL R1 ; dungeon_quest.c:526      RCL R1
.org 0x1354
    SHL R0 ; dungeon_quest.c:527      SHL R0
.org 0x1356
    RCL R1 ; dungeon_quest.c:528      RCL R1
.org 0x1358
    SHL R0 ; dungeon_quest.c:529      SHL R0
.org 0x135A
    RCL R1 ; dungeon_quest.c:530      RCL R1
.org 0x135C
    SHL R0 ; dungeon_quest.c:531      SHL R0
.org 0x135E
    RCL R1 ; dungeon_quest.c:532      RCL R1
.org 0x1360
    SHL R0 ; dungeon_quest.c:533      SHL R0
.org 0x1362
    RCL R1 ; dungeon_quest.c:534      RCL R1
.org 0x1364
    MOV16 RP1,RP0 ; dungeon_quest.c:535      MOV16 RP1,RP0
.org 0x1366
    POP16 RP0 ; dungeon_quest.c:536      POP16 RP0
.org 0x1368
    ADD16 RP0,RP1 ; dungeon_quest.c:537      ADD16 RP0,RP1
.org 0x136A
    PUSH16 RP0 ; dungeon_quest.c:538      PUSH16 RP0
.org 0x136C
    LDXI R0,[RP3+0] ; dungeon_quest.c:539      LDXI R0,[RP3+0]
.org 0x136F
    LDI R1,0x00 ; dungeon_quest.c:540      LDI R1,0
.org 0x1372
    SHL R0 ; dungeon_quest.c:541      SHL R0
.org 0x1374
    RCL R1 ; dungeon_quest.c:542      RCL R1
.org 0x1376
    MOV16 RP1,RP0 ; dungeon_quest.c:543      MOV16 RP1,RP0
.org 0x1378
    POP16 RP0 ; dungeon_quest.c:544      POP16 RP0
.org 0x137A
    ADD16 RP0,RP1 ; dungeon_quest.c:545      ADD16 RP0,RP1
.org 0x137C
    PUSH16 RP0 ; dungeon_quest.c:546      PUSH16 RP0
.org 0x137E
    CALL 0x11B7 ; dungeon_quest.c:547      CALL c_61646472657373
.org 0x1381
    ADJSP +2 ; dungeon_quest.c:548      ADJSP +2
.org 0x1383
    JR +39 ; dungeon_quest.c:549      JR L_37
.org 0x1385
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:551      LDXI16 RP0,[RP3+2]
.org 0x1388
    LDX R0,[RP0] ; dungeon_quest.c:552      LDX R0,[RP0]
.org 0x138A
    LDI R1,0x00 ; dungeon_quest.c:553      LDI R1,0
.org 0x138D
    LDI R1,0x00 ; dungeon_quest.c:554      LDI R1,0
.org 0x1390
    LDI R1,0x00 ; dungeon_quest.c:555      LDI R1,0
.org 0x1393
    PUSH16 RP0 ; dungeon_quest.c:556      PUSH16 RP0
.org 0x1395
    CALL 0x124A ; dungeon_quest.c:557      CALL c_676C797068
.org 0x1398
    ADJSP +2 ; dungeon_quest.c:558      ADJSP +2
.org 0x139A
    LDI R1,0x00 ; dungeon_quest.c:559      LDI R1,0
.org 0x139D
    PUSH16 RP0 ; dungeon_quest.c:560      PUSH16 RP0
.org 0x139F
    CALL 0x1204 ; dungeon_quest.c:561      CALL c_74696C65
.org 0x13A2
    ADJSP +2 ; dungeon_quest.c:562      ADJSP +2
.org 0x13A4
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:563      LDXI16 RP0,[RP3+2]
.org 0x13A7
    INC16 RP0 ; dungeon_quest.c:564      INC16 RP0
.org 0x13A9
    STXI16 [RP3+2],RP0 ; dungeon_quest.c:565      STXI16 [RP3+2],RP0
.org 0x13AC
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:569      LDXI16 RP0,[RP3+2]
.org 0x13AF
    LDX R0,[RP0] ; dungeon_quest.c:570      LDX R0,[RP0]
.org 0x13B1
    LDI R1,0x00 ; dungeon_quest.c:571      LDI R1,0
.org 0x13B4
    OR R0,R1 ; dungeon_quest.c:572      OR R0,R1
.org 0x13B6
    BNE -51 ; dungeon_quest.c:573      BNE L_34
.org 0x13B8
    LDI16 RP0,0x0000 ; dungeon_quest.c:578      LDI16 RP0,0
.org 0x13BC
    LDI16 RP1,0x0008 ; dungeon_quest.c:580      LDI16 RP1,8
.org 0x13C0
    ADD16 RP3,RP1 ; dungeon_quest.c:581      ADD16 RP3,RP1
.org 0x13C2
    RET ; dungeon_quest.c:582      RET
.org 0x13C3
    LDI16 RP1,0x0008 ; dungeon_quest.c:586      LDI16 RP1,8
.org 0x13C7
    SUB16 RP3,RP1 ; dungeon_quest.c:587      SUB16 RP3,RP1
.org 0x13C9
    LDI16 RP1,0xA000 ; dungeon_quest.c:588      LDI16 RP1,0xA000
.org 0x13CD
    CMP16 RP3,RP1 ; dungeon_quest.c:589      CMP16 RP3,RP1
.org 0x13CF
    BHS +3 ; dungeon_quest.c:590      BHS +3
.org 0x13D1
    JMP 0x46FA ; dungeon_quest.c:591      JMP __frame_fault
.org 0x13D4
    LDS16 RP0,[SP+6] ; dungeon_quest.c:592      LDS16 RP0,[SP+6]
.org 0x13D7
    STXI [RP3+0],R0 ; dungeon_quest.c:593      STXI [RP3+0],R0
.org 0x13DA
    LDS16 RP0,[SP+4] ; dungeon_quest.c:594      LDS16 RP0,[SP+4]
.org 0x13DD
    STXI [RP3+1],R0 ; dungeon_quest.c:595      STXI [RP3+1],R0
.org 0x13E0
    LDS16 RP0,[SP+2] ; dungeon_quest.c:596      LDS16 RP0,[SP+2]
.org 0x13E3
    STXI [RP3+2],R0 ; dungeon_quest.c:597      STXI [RP3+2],R0
.org 0x13E6
    LDI16 RP0,0xD600 ; dungeon_quest.c:599      LDI16 RP0,0xD600
.org 0x13EA
    PUSH16 RP0 ; dungeon_quest.c:600      PUSH16 RP0
.org 0x13EC
    LDXI R0,[RP3+1] ; dungeon_quest.c:601      LDXI R0,[RP3+1]
.org 0x13EF
    LDI R1,0x00 ; dungeon_quest.c:602      LDI R1,0
.org 0x13F2
    SHL R0 ; dungeon_quest.c:603      SHL R0
.org 0x13F4
    RCL R1 ; dungeon_quest.c:604      RCL R1
.org 0x13F6
    SHL R0 ; dungeon_quest.c:605      SHL R0
.org 0x13F8
    RCL R1 ; dungeon_quest.c:606      RCL R1
.org 0x13FA
    SHL R0 ; dungeon_quest.c:607      SHL R0
.org 0x13FC
    RCL R1 ; dungeon_quest.c:608      RCL R1
.org 0x13FE
    SHL R0 ; dungeon_quest.c:609      SHL R0
.org 0x1400
    RCL R1 ; dungeon_quest.c:610      RCL R1
.org 0x1402
    SHL R0 ; dungeon_quest.c:611      SHL R0
.org 0x1404
    RCL R1 ; dungeon_quest.c:612      RCL R1
.org 0x1406
    SHL R0 ; dungeon_quest.c:613      SHL R0
.org 0x1408
    RCL R1 ; dungeon_quest.c:614      RCL R1
.org 0x140A
    SHL R0 ; dungeon_quest.c:615      SHL R0
.org 0x140C
    RCL R1 ; dungeon_quest.c:616      RCL R1
.org 0x140E
    MOV16 RP1,RP0 ; dungeon_quest.c:617      MOV16 RP1,RP0
.org 0x1410
    POP16 RP0 ; dungeon_quest.c:618      POP16 RP0
.org 0x1412
    ADD16 RP0,RP1 ; dungeon_quest.c:619      ADD16 RP0,RP1
.org 0x1414
    PUSH16 RP0 ; dungeon_quest.c:620      PUSH16 RP0
.org 0x1416
    LDXI R0,[RP3+0] ; dungeon_quest.c:621      LDXI R0,[RP3+0]
.org 0x1419
    LDI R1,0x00 ; dungeon_quest.c:622      LDI R1,0
.org 0x141C
    SHL R0 ; dungeon_quest.c:623      SHL R0
.org 0x141E
    RCL R1 ; dungeon_quest.c:624      RCL R1
.org 0x1420
    MOV16 RP1,RP0 ; dungeon_quest.c:625      MOV16 RP1,RP0
.org 0x1422
    POP16 RP0 ; dungeon_quest.c:626      POP16 RP0
.org 0x1424
    ADD16 RP0,RP1 ; dungeon_quest.c:627      ADD16 RP0,RP1
.org 0x1426
    PUSH16 RP0 ; dungeon_quest.c:628      PUSH16 RP0
.org 0x1428
    CALL 0x11B7 ; dungeon_quest.c:629      CALL c_61646472657373
.org 0x142B
    ADJSP +2 ; dungeon_quest.c:630      ADJSP +2
.org 0x142D
    LDI16 RP0,0x003A ; dungeon_quest.c:631      LDI16 RP0,0x003A
.org 0x1431
    PUSH16 RP0 ; dungeon_quest.c:632      PUSH16 RP0
.org 0x1433
    LDXI R0,[RP3+2] ; dungeon_quest.c:633      LDXI R0,[RP3+2]
.org 0x1436
    LDI R1,0x00 ; dungeon_quest.c:634      LDI R1,0
.org 0x1439
    LDI16 RP1,0x000A ; dungeon_quest.c:635      LDI16 RP1,0x000A
.org 0x143D
    CALL 0x4716 ; dungeon_quest.c:636      CALL __sdiv
.org 0x1440
    MOV16 RP1,RP0 ; dungeon_quest.c:637      MOV16 RP1,RP0
.org 0x1442
    POP16 RP0 ; dungeon_quest.c:638      POP16 RP0
.org 0x1444
    ADD16 RP0,RP1 ; dungeon_quest.c:639      ADD16 RP0,RP1
.org 0x1446
    LDI R1,0x00 ; dungeon_quest.c:640      LDI R1,0
.org 0x1449
    LDI R1,0x00 ; dungeon_quest.c:641      LDI R1,0
.org 0x144C
    PUSH16 RP0 ; dungeon_quest.c:642      PUSH16 RP0
.org 0x144E
    CALL 0x1204 ; dungeon_quest.c:643      CALL c_74696C65
.org 0x1451
    ADJSP +2 ; dungeon_quest.c:644      ADJSP +2
.org 0x1453
    LDI16 RP0,0x003A ; dungeon_quest.c:645      LDI16 RP0,0x003A
.org 0x1457
    PUSH16 RP0 ; dungeon_quest.c:646      PUSH16 RP0
.org 0x1459
    LDXI R0,[RP3+2] ; dungeon_quest.c:647      LDXI R0,[RP3+2]
.org 0x145C
    LDI R1,0x00 ; dungeon_quest.c:648      LDI R1,0
.org 0x145F
    LDI16 RP1,0x000A ; dungeon_quest.c:649      LDI16 RP1,0x000A
.org 0x1463
    CALL 0x4716 ; dungeon_quest.c:650      CALL __sdiv
.org 0x1466
    MOV16 RP0,RP2 ; dungeon_quest.c:651      MOV16 RP0,RP2
.org 0x1468
    MOV16 RP1,RP0 ; dungeon_quest.c:652      MOV16 RP1,RP0
.org 0x146A
    POP16 RP0 ; dungeon_quest.c:653      POP16 RP0
.org 0x146C
    ADD16 RP0,RP1 ; dungeon_quest.c:654      ADD16 RP0,RP1
.org 0x146E
    LDI R1,0x00 ; dungeon_quest.c:655      LDI R1,0
.org 0x1471
    LDI R1,0x00 ; dungeon_quest.c:656      LDI R1,0
.org 0x1474
    PUSH16 RP0 ; dungeon_quest.c:657      PUSH16 RP0
.org 0x1476
    CALL 0x1204 ; dungeon_quest.c:658      CALL c_74696C65
.org 0x1479
    ADJSP +2 ; dungeon_quest.c:659      ADJSP +2
.org 0x147B
    LDI16 RP0,0x0000 ; dungeon_quest.c:661      LDI16 RP0,0
.org 0x147F
    LDI16 RP1,0x0008 ; dungeon_quest.c:663      LDI16 RP1,8
.org 0x1483
    ADD16 RP3,RP1 ; dungeon_quest.c:664      ADD16 RP3,RP1
.org 0x1485
    RET ; dungeon_quest.c:665      RET
.org 0x1486
    LDI16 RP1,0x0008 ; dungeon_quest.c:669      LDI16 RP1,8
.org 0x148A
    SUB16 RP3,RP1 ; dungeon_quest.c:670      SUB16 RP3,RP1
.org 0x148C
    LDI16 RP1,0xA000 ; dungeon_quest.c:671      LDI16 RP1,0xA000
.org 0x1490
    CMP16 RP3,RP1 ; dungeon_quest.c:672      CMP16 RP3,RP1
.org 0x1492
    BHS +3 ; dungeon_quest.c:673      BHS +3
.org 0x1494
    JMP 0x46FA ; dungeon_quest.c:674      JMP __frame_fault
.org 0x1497
    LDS16 RP0,[SP+6] ; dungeon_quest.c:675      LDS16 RP0,[SP+6]
.org 0x149A
    STXI [RP3+0],R0 ; dungeon_quest.c:676      STXI [RP3+0],R0
.org 0x149D
    LDS16 RP0,[SP+4] ; dungeon_quest.c:677      LDS16 RP0,[SP+4]
.org 0x14A0
    STXI [RP3+1],R0 ; dungeon_quest.c:678      STXI [RP3+1],R0
.org 0x14A3
    LDS16 RP0,[SP+2] ; dungeon_quest.c:679      LDS16 RP0,[SP+2]
.org 0x14A6
    STXI [RP3+2],R0 ; dungeon_quest.c:680      STXI [RP3+2],R0
.org 0x14A9
    LDI16 RP0,0xD600 ; dungeon_quest.c:682      LDI16 RP0,0xD600
.org 0x14AD
    PUSH16 RP0 ; dungeon_quest.c:683      PUSH16 RP0
.org 0x14AF
    LDXI R0,[RP3+1] ; dungeon_quest.c:684      LDXI R0,[RP3+1]
.org 0x14B2
    LDI R1,0x00 ; dungeon_quest.c:685      LDI R1,0
.org 0x14B5
    LDI16 RP1,0x0004 ; dungeon_quest.c:686      LDI16 RP1,0x0004
.org 0x14B9
    ADD16 RP0,RP1 ; dungeon_quest.c:687      ADD16 RP0,RP1
.org 0x14BB
    SHL R0 ; dungeon_quest.c:688      SHL R0
.org 0x14BD
    RCL R1 ; dungeon_quest.c:689      RCL R1
.org 0x14BF
    SHL R0 ; dungeon_quest.c:690      SHL R0
.org 0x14C1
    RCL R1 ; dungeon_quest.c:691      RCL R1
.org 0x14C3
    SHL R0 ; dungeon_quest.c:692      SHL R0
.org 0x14C5
    RCL R1 ; dungeon_quest.c:693      RCL R1
.org 0x14C7
    SHL R0 ; dungeon_quest.c:694      SHL R0
.org 0x14C9
    RCL R1 ; dungeon_quest.c:695      RCL R1
.org 0x14CB
    SHL R0 ; dungeon_quest.c:696      SHL R0
.org 0x14CD
    RCL R1 ; dungeon_quest.c:697      RCL R1
.org 0x14CF
    SHL R0 ; dungeon_quest.c:698      SHL R0
.org 0x14D1
    RCL R1 ; dungeon_quest.c:699      RCL R1
.org 0x14D3
    SHL R0 ; dungeon_quest.c:700      SHL R0
.org 0x14D5
    RCL R1 ; dungeon_quest.c:701      RCL R1
.org 0x14D7
    MOV16 RP1,RP0 ; dungeon_quest.c:702      MOV16 RP1,RP0
.org 0x14D9
    POP16 RP0 ; dungeon_quest.c:703      POP16 RP0
.org 0x14DB
    ADD16 RP0,RP1 ; dungeon_quest.c:704      ADD16 RP0,RP1
.org 0x14DD
    PUSH16 RP0 ; dungeon_quest.c:705      PUSH16 RP0
.org 0x14DF
    LDXI R0,[RP3+0] ; dungeon_quest.c:706      LDXI R0,[RP3+0]
.org 0x14E2
    LDI R1,0x00 ; dungeon_quest.c:707      LDI R1,0
.org 0x14E5
    INC16 RP0 ; dungeon_quest.c:708      INC16 RP0
.org 0x14E7
    INC16 RP0 ; dungeon_quest.c:709      INC16 RP0
.org 0x14E9
    SHL R0 ; dungeon_quest.c:710      SHL R0
.org 0x14EB
    RCL R1 ; dungeon_quest.c:711      RCL R1
.org 0x14ED
    MOV16 RP1,RP0 ; dungeon_quest.c:712      MOV16 RP1,RP0
.org 0x14EF
    POP16 RP0 ; dungeon_quest.c:713      POP16 RP0
.org 0x14F1
    ADD16 RP0,RP1 ; dungeon_quest.c:714      ADD16 RP0,RP1
.org 0x14F3
    PUSH16 RP0 ; dungeon_quest.c:715      PUSH16 RP0
.org 0x14F5
    CALL 0x11B7 ; dungeon_quest.c:716      CALL c_61646472657373
.org 0x14F8
    ADJSP +2 ; dungeon_quest.c:717      ADJSP +2
.org 0x14FA
    LDXI R0,[RP3+2] ; dungeon_quest.c:718      LDXI R0,[RP3+2]
.org 0x14FD
    LDI R1,0x00 ; dungeon_quest.c:719      LDI R1,0
.org 0x1500
    LDI R1,0x00 ; dungeon_quest.c:720      LDI R1,0
.org 0x1503
    PUSH16 RP0 ; dungeon_quest.c:721      PUSH16 RP0
.org 0x1505
    CALL 0x1204 ; dungeon_quest.c:722      CALL c_74696C65
.org 0x1508
    ADJSP +2 ; dungeon_quest.c:723      ADJSP +2
.org 0x150A
    LDI16 RP0,0x0000 ; dungeon_quest.c:725      LDI16 RP0,0
.org 0x150E
    LDI16 RP1,0x0008 ; dungeon_quest.c:727      LDI16 RP1,8
.org 0x1512
    ADD16 RP3,RP1 ; dungeon_quest.c:728      ADD16 RP3,RP1
.org 0x1514
    RET ; dungeon_quest.c:729      RET
.org 0x1515
    LDI16 RP1,0x0008 ; dungeon_quest.c:733      LDI16 RP1,8
.org 0x1519
    SUB16 RP3,RP1 ; dungeon_quest.c:734      SUB16 RP3,RP1
.org 0x151B
    LDI16 RP1,0xA000 ; dungeon_quest.c:735      LDI16 RP1,0xA000
.org 0x151F
    CMP16 RP3,RP1 ; dungeon_quest.c:736      CMP16 RP3,RP1
.org 0x1521
    BHS +3 ; dungeon_quest.c:737      BHS +3
.org 0x1523
    JMP 0x46FA ; dungeon_quest.c:738      JMP __frame_fault
.org 0x1526
    LDS16 RP0,[SP+4] ; dungeon_quest.c:739      LDS16 RP0,[SP+4]
.org 0x1529
    STXI [RP3+0],R0 ; dungeon_quest.c:740      STXI [RP3+0],R0
.org 0x152C
    LDS16 RP0,[SP+2] ; dungeon_quest.c:741      LDS16 RP0,[SP+2]
.org 0x152F
    STXI [RP3+1],R0 ; dungeon_quest.c:742      STXI [RP3+1],R0
.org 0x1532
    LDXI R0,[RP3+1] ; dungeon_quest.c:744      LDXI R0,[RP3+1]
.org 0x1535
    LDI R1,0x00 ; dungeon_quest.c:745      LDI R1,0
.org 0x1538
    LDI16 RP1,0x0023 ; dungeon_quest.c:746      LDI16 RP1,0x0023
.org 0x153C
    CALL 0x46FD ; dungeon_quest.c:747      CALL __mul
.org 0x153F
    LDXI R2,[RP3+0] ; dungeon_quest.c:748      LDXI R2,[RP3+0]
.org 0x1542
    LDI R3,0x00 ; dungeon_quest.c:749      LDI R3,0
.org 0x1545
    ADD16 RP0,RP1 ; dungeon_quest.c:750      ADD16 RP0,RP1
.org 0x1547
    JR +4 ; dungeon_quest.c:751      JR L_45
.org 0x1549
    LDI16 RP0,0x0000 ; dungeon_quest.c:753      LDI16 RP0,0
.org 0x154D
    LDI16 RP1,0x0008 ; dungeon_quest.c:755      LDI16 RP1,8
.org 0x1551
    ADD16 RP3,RP1 ; dungeon_quest.c:756      ADD16 RP3,RP1
.org 0x1553
    RET ; dungeon_quest.c:757      RET
.org 0x1554
    LDI16 RP1,0x000C ; dungeon_quest.c:761      LDI16 RP1,12
.org 0x1558
    SUB16 RP3,RP1 ; dungeon_quest.c:762      SUB16 RP3,RP1
.org 0x155A
    LDI16 RP1,0xA000 ; dungeon_quest.c:763      LDI16 RP1,0xA000
.org 0x155E
    CMP16 RP3,RP1 ; dungeon_quest.c:764      CMP16 RP3,RP1
.org 0x1560
    BHS +3 ; dungeon_quest.c:765      BHS +3
.org 0x1562
    JMP 0x46FA ; dungeon_quest.c:766      JMP __frame_fault
.org 0x1565
    LDS16 RP0,[SP+4] ; dungeon_quest.c:767      LDS16 RP0,[SP+4]
.org 0x1568
    STXI [RP3+0],R0 ; dungeon_quest.c:768      STXI [RP3+0],R0
.org 0x156B
    LDS16 RP0,[SP+2] ; dungeon_quest.c:769      LDS16 RP0,[SP+2]
.org 0x156E
    STXI [RP3+1],R0 ; dungeon_quest.c:770      STXI [RP3+1],R0
.org 0x1571
    LDI16 RP0,0x8BFE ; dungeon_quest.c:772      LDI16 RP0,c_776F726C64
.org 0x1575
    PUSH16 RP0 ; dungeon_quest.c:773      PUSH16 RP0
.org 0x1577
    LDXI R0,[RP3+0] ; dungeon_quest.c:774      LDXI R0,[RP3+0]
.org 0x157A
    LDI R1,0x00 ; dungeon_quest.c:775      LDI R1,0
.org 0x157D
    LDI R1,0x00 ; dungeon_quest.c:776      LDI R1,0
.org 0x1580
    PUSH16 RP0 ; dungeon_quest.c:777      PUSH16 RP0
.org 0x1582
    LDXI R0,[RP3+1] ; dungeon_quest.c:778      LDXI R0,[RP3+1]
.org 0x1585
    LDI R1,0x00 ; dungeon_quest.c:779      LDI R1,0
.org 0x1588
    LDI R1,0x00 ; dungeon_quest.c:780      LDI R1,0
.org 0x158B
    PUSH16 RP0 ; dungeon_quest.c:781      PUSH16 RP0
.org 0x158D
    CALL 0x1515 ; dungeon_quest.c:782      CALL c_706F73
.org 0x1590
    ADJSP +4 ; dungeon_quest.c:783      ADJSP +4
.org 0x1592
    MOV16 RP1,RP0 ; dungeon_quest.c:784      MOV16 RP1,RP0
.org 0x1594
    POP16 RP0 ; dungeon_quest.c:785      POP16 RP0
.org 0x1596
    ADD16 RP0,RP1 ; dungeon_quest.c:786      ADD16 RP0,RP1
.org 0x1598
    LDX R0,[RP0] ; dungeon_quest.c:787      LDX R0,[RP0]
.org 0x159A
    LDI R1,0x00 ; dungeon_quest.c:788      LDI R1,0
.org 0x159D
    LDI R1,0x00 ; dungeon_quest.c:789      LDI R1,0
.org 0x15A0
    STXI [RP3+2],R0 ; dungeon_quest.c:790      STXI [RP3+2],R0
.org 0x15A3
    LDXI R0,[RP3+2] ; dungeon_quest.c:792      LDXI R0,[RP3+2]
.org 0x15A6
    LDI R1,0x00 ; dungeon_quest.c:793      LDI R1,0
.org 0x15A9
    LDI16 RP1,0x0023 ; dungeon_quest.c:794      LDI16 RP1,0x0023
.org 0x15AD
    CMP16 RP0,RP1 ; dungeon_quest.c:795      CMP16 RP0,RP1
.org 0x15AF
    BNE +9 ; dungeon_quest.c:796      BNE L_52
.org 0x15B1
    LDI16 RP0,0x0001 ; dungeon_quest.c:798      LDI16 RP0,0x0001
.org 0x15B5
    LDI R1,0x00 ; dungeon_quest.c:799      LDI R1,0
.org 0x15B8
    JR +105 ; dungeon_quest.c:800      JR L_48
.org 0x15BA
    LDXI R0,[RP3+2] ; dungeon_quest.c:802      LDXI R0,[RP3+2]
.org 0x15BD
    LDI R1,0x00 ; dungeon_quest.c:803      LDI R1,0
.org 0x15C0
    LDI16 RP1,0x0045 ; dungeon_quest.c:804      LDI16 RP1,0x0045
.org 0x15C4
    CMP16 RP0,RP1 ; dungeon_quest.c:805      CMP16 RP0,RP1
.org 0x15C6
    BNE +9 ; dungeon_quest.c:806      BNE L_54
.org 0x15C8
    LDI16 RP0,0x0002 ; dungeon_quest.c:808      LDI16 RP0,0x0002
.org 0x15CC
    LDI R1,0x00 ; dungeon_quest.c:809      LDI R1,0
.org 0x15CF
    JR +82 ; dungeon_quest.c:810      JR L_48
.org 0x15D1
    LDXI R0,[RP3+2] ; dungeon_quest.c:812      LDXI R0,[RP3+2]
.org 0x15D4
    LDI R1,0x00 ; dungeon_quest.c:813      LDI R1,0
.org 0x15D7
    LDI16 RP1,0x0047 ; dungeon_quest.c:814      LDI16 RP1,0x0047
.org 0x15DB
    CMP16 RP0,RP1 ; dungeon_quest.c:815      CMP16 RP0,RP1
.org 0x15DD
    BNE +9 ; dungeon_quest.c:816      BNE L_56
.org 0x15DF
    LDI16 RP0,0x0003 ; dungeon_quest.c:818      LDI16 RP0,0x0003
.org 0x15E3
    LDI R1,0x00 ; dungeon_quest.c:819      LDI R1,0
.org 0x15E6
    JR +59 ; dungeon_quest.c:820      JR L_48
.org 0x15E8
    LDXI R0,[RP3+2] ; dungeon_quest.c:822      LDXI R0,[RP3+2]
.org 0x15EB
    LDI R1,0x00 ; dungeon_quest.c:823      LDI R1,0
.org 0x15EE
    LDI16 RP1,0x004B ; dungeon_quest.c:824      LDI16 RP1,0x004B
.org 0x15F2
    CMP16 RP0,RP1 ; dungeon_quest.c:825      CMP16 RP0,RP1
.org 0x15F4
    BNE +9 ; dungeon_quest.c:826      BNE L_58
.org 0x15F6
    LDI16 RP0,0x0004 ; dungeon_quest.c:828      LDI16 RP0,0x0004
.org 0x15FA
    LDI R1,0x00 ; dungeon_quest.c:829      LDI R1,0
.org 0x15FD
    JR +36 ; dungeon_quest.c:830      JR L_48
.org 0x15FF
    LDXI R0,[RP3+2] ; dungeon_quest.c:832      LDXI R0,[RP3+2]
.org 0x1602
    LDI R1,0x00 ; dungeon_quest.c:833      LDI R1,0
.org 0x1605
    LDI16 RP1,0x0048 ; dungeon_quest.c:834      LDI16 RP1,0x0048
.org 0x1609
    CMP16 RP0,RP1 ; dungeon_quest.c:835      CMP16 RP0,RP1
.org 0x160B
    BNE +9 ; dungeon_quest.c:836      BNE L_60
.org 0x160D
    LDI16 RP0,0x0005 ; dungeon_quest.c:838      LDI16 RP0,0x0005
.org 0x1611
    LDI R1,0x00 ; dungeon_quest.c:839      LDI R1,0
.org 0x1614
    JR +13 ; dungeon_quest.c:840      JR L_48
.org 0x1616
    LDI16 RP0,0x0000 ; dungeon_quest.c:842      LDI16 RP0,0x0000
.org 0x161A
    LDI R1,0x00 ; dungeon_quest.c:843      LDI R1,0
.org 0x161D
    JR +4 ; dungeon_quest.c:844      JR L_48
.org 0x161F
    LDI16 RP0,0x0000 ; dungeon_quest.c:846      LDI16 RP0,0
.org 0x1623
    LDI16 RP1,0x000C ; dungeon_quest.c:848      LDI16 RP1,12
.org 0x1627
    ADD16 RP3,RP1 ; dungeon_quest.c:849      ADD16 RP3,RP1
.org 0x1629
    RET ; dungeon_quest.c:850      RET
.org 0x162A
    LDI16 RP1,0x000E ; dungeon_quest.c:854      LDI16 RP1,14
.org 0x162E
    SUB16 RP3,RP1 ; dungeon_quest.c:855      SUB16 RP3,RP1
.org 0x1630
    LDI16 RP1,0xA000 ; dungeon_quest.c:856      LDI16 RP1,0xA000
.org 0x1634
    CMP16 RP3,RP1 ; dungeon_quest.c:857      CMP16 RP3,RP1
.org 0x1636
    BHS +3 ; dungeon_quest.c:858      BHS +3
.org 0x1638
    JMP 0x46FA ; dungeon_quest.c:859      JMP __frame_fault
.org 0x163B
    LDS16 RP0,[SP+4] ; dungeon_quest.c:860      LDS16 RP0,[SP+4]
.org 0x163E
    STXI [RP3+0],R0 ; dungeon_quest.c:861      STXI [RP3+0],R0
.org 0x1641
    LDS16 RP0,[SP+2] ; dungeon_quest.c:862      LDS16 RP0,[SP+2]
.org 0x1644
    STXI [RP3+1],R0 ; dungeon_quest.c:863      STXI [RP3+1],R0
.org 0x1647
    LDXI R0,[RP3+0] ; dungeon_quest.c:866      LDXI R0,[RP3+0]
.org 0x164A
    LDI R1,0x00 ; dungeon_quest.c:867      LDI R1,0
.org 0x164D
    LD R2,[0x8F28] ; dungeon_quest.c:868      LD R2,[c_7078]
.org 0x1651
    LDI R3,0x00 ; dungeon_quest.c:869      LDI R3,0
.org 0x1654
    CMP16 RP0,RP1 ; dungeon_quest.c:870      CMP16 RP0,RP1
.org 0x1656
    BNE +37 ; dungeon_quest.c:871      BNE L_68
.org 0x1658
    LDXI R0,[RP3+1] ; dungeon_quest.c:873      LDXI R0,[RP3+1]
.org 0x165B
    LDI R1,0x00 ; dungeon_quest.c:874      LDI R1,0
.org 0x165E
    LD R2,[0x8F29] ; dungeon_quest.c:875      LD R2,[c_7079]
.org 0x1662
    LDI R3,0x00 ; dungeon_quest.c:876      LDI R3,0
.org 0x1665
    CMP16 RP0,RP1 ; dungeon_quest.c:877      CMP16 RP0,RP1
.org 0x1667
    LDI16 RP0,0x0001 ; dungeon_quest.c:878      LDI16 RP0,1
.org 0x166B
    BEQ +4 ; dungeon_quest.c:879      BEQ +4
.org 0x166D
    LDI16 RP0,0x0000 ; dungeon_quest.c:880      LDI16 RP0,0
.org 0x1671
    OR R0,R1 ; dungeon_quest.c:881      OR R0,R1
.org 0x1673
    LDI16 RP0,0x0000 ; dungeon_quest.c:882      LDI16 RP0,0
.org 0x1677
    BEQ +2 ; dungeon_quest.c:883      BEQ +2
.org 0x1679
    INC16 RP0 ; dungeon_quest.c:884      INC16 RP0
.org 0x167B
    JR +4 ; dungeon_quest.c:885      JR L_69
.org 0x167D
    LDI16 RP0,0x0000 ; dungeon_quest.c:887      LDI16 RP0,0
.org 0x1681
    OR R0,R1 ; dungeon_quest.c:889      OR R0,R1
.org 0x1683
    BEQ +43 ; dungeon_quest.c:890      BEQ L_66
.org 0x1685
    LDXI R0,[RP3+0] ; dungeon_quest.c:892      LDXI R0,[RP3+0]
.org 0x1688
    LDI R1,0x00 ; dungeon_quest.c:893      LDI R1,0
.org 0x168B
    LDI R1,0x00 ; dungeon_quest.c:894      LDI R1,0
.org 0x168E
    PUSH16 RP0 ; dungeon_quest.c:895      PUSH16 RP0
.org 0x1690
    LDXI R0,[RP3+1] ; dungeon_quest.c:896      LDXI R0,[RP3+1]
.org 0x1693
    LDI R1,0x00 ; dungeon_quest.c:897      LDI R1,0
.org 0x1696
    LDI R1,0x00 ; dungeon_quest.c:898      LDI R1,0
.org 0x1699
    PUSH16 RP0 ; dungeon_quest.c:899      PUSH16 RP0
.org 0x169B
    LDI16 RP0,0x0006 ; dungeon_quest.c:900      LDI16 RP0,0x0006
.org 0x169F
    LDI R1,0x00 ; dungeon_quest.c:901      LDI R1,0
.org 0x16A2
    PUSH16 RP0 ; dungeon_quest.c:902      PUSH16 RP0
.org 0x16A4
    CALL 0x1486 ; dungeon_quest.c:903      CALL c_707574
.org 0x16A7
    ADJSP +6 ; dungeon_quest.c:904      ADJSP +6
.org 0x16A9
    LDI16 RP0,0x0000 ; dungeon_quest.c:905      LDI16 RP0,0
.org 0x16AD
    JMP 0x18A2 ; dungeon_quest.c:906      JMP L_62
.org 0x16B0
    LDI16 RP0,0x0000 ; dungeon_quest.c:909      LDI16 RP0,0x0000
.org 0x16B4
    LDI R1,0x00 ; dungeon_quest.c:910      LDI R1,0
.org 0x16B7
    STXI [RP3+2],R0 ; dungeon_quest.c:911      STXI [RP3+2],R0
.org 0x16BA
    JMP 0x1779 ; dungeon_quest.c:912      JMP L_75
.org 0x16BD
    LDI16 RP0,0x8F3C ; dungeon_quest.c:914      LDI16 RP0,c_6568
.org 0x16C1
    LDXI R2,[RP3+2] ; dungeon_quest.c:915      LDXI R2,[RP3+2]
.org 0x16C4
    LDI R3,0x00 ; dungeon_quest.c:916      LDI R3,0
.org 0x16C7
    ADD16 RP0,RP1 ; dungeon_quest.c:917      ADD16 RP0,RP1
.org 0x16C9
    LDX R0,[RP0] ; dungeon_quest.c:918      LDX R0,[RP0]
.org 0x16CB
    LDI R1,0x00 ; dungeon_quest.c:919      LDI R1,0
.org 0x16CE
    OR R0,R1 ; dungeon_quest.c:920      OR R0,R1
.org 0x16D0
    BEQ +47 ; dungeon_quest.c:921      BEQ L_80
.org 0x16D2
    LDI16 RP0,0x8F2E ; dungeon_quest.c:923      LDI16 RP0,c_6578
.org 0x16D6
    LDXI R2,[RP3+2] ; dungeon_quest.c:924      LDXI R2,[RP3+2]
.org 0x16D9
    LDI R3,0x00 ; dungeon_quest.c:925      LDI R3,0
.org 0x16DC
    ADD16 RP0,RP1 ; dungeon_quest.c:926      ADD16 RP0,RP1
.org 0x16DE
    LDX R0,[RP0] ; dungeon_quest.c:927      LDX R0,[RP0]
.org 0x16E0
    LDI R1,0x00 ; dungeon_quest.c:928      LDI R1,0
.org 0x16E3
    LDXI R2,[RP3+0] ; dungeon_quest.c:929      LDXI R2,[RP3+0]
.org 0x16E6
    LDI R3,0x00 ; dungeon_quest.c:930      LDI R3,0
.org 0x16E9
    CMP16 RP0,RP1 ; dungeon_quest.c:931      CMP16 RP0,RP1
.org 0x16EB
    LDI16 RP0,0x0001 ; dungeon_quest.c:932      LDI16 RP0,1
.org 0x16EF
    BEQ +4 ; dungeon_quest.c:933      BEQ +4
.org 0x16F1
    LDI16 RP0,0x0000 ; dungeon_quest.c:934      LDI16 RP0,0
.org 0x16F5
    OR R0,R1 ; dungeon_quest.c:935      OR R0,R1
.org 0x16F7
    LDI16 RP0,0x0000 ; dungeon_quest.c:936      LDI16 RP0,0
.org 0x16FB
    BEQ +2 ; dungeon_quest.c:937      BEQ +2
.org 0x16FD
    INC16 RP0 ; dungeon_quest.c:938      INC16 RP0
.org 0x16FF
    JR +4 ; dungeon_quest.c:939      JR L_81
.org 0x1701
    LDI16 RP0,0x0000 ; dungeon_quest.c:941      LDI16 RP0,0
.org 0x1705
    OR R0,R1 ; dungeon_quest.c:943      OR R0,R1
.org 0x1707
    BEQ +47 ; dungeon_quest.c:944      BEQ L_78
.org 0x1709
    LDI16 RP0,0x8F35 ; dungeon_quest.c:946      LDI16 RP0,c_6579
.org 0x170D
    LDXI R2,[RP3+2] ; dungeon_quest.c:947      LDXI R2,[RP3+2]
.org 0x1710
    LDI R3,0x00 ; dungeon_quest.c:948      LDI R3,0
.org 0x1713
    ADD16 RP0,RP1 ; dungeon_quest.c:949      ADD16 RP0,RP1
.org 0x1715
    LDX R0,[RP0] ; dungeon_quest.c:950      LDX R0,[RP0]
.org 0x1717
    LDI R1,0x00 ; dungeon_quest.c:951      LDI R1,0
.org 0x171A
    LDXI R2,[RP3+1] ; dungeon_quest.c:952      LDXI R2,[RP3+1]
.org 0x171D
    LDI R3,0x00 ; dungeon_quest.c:953      LDI R3,0
.org 0x1720
    CMP16 RP0,RP1 ; dungeon_quest.c:954      CMP16 RP0,RP1
.org 0x1722
    LDI16 RP0,0x0001 ; dungeon_quest.c:955      LDI16 RP0,1
.org 0x1726
    BEQ +4 ; dungeon_quest.c:956      BEQ +4
.org 0x1728
    LDI16 RP0,0x0000 ; dungeon_quest.c:957      LDI16 RP0,0
.org 0x172C
    OR R0,R1 ; dungeon_quest.c:958      OR R0,R1
.org 0x172E
    LDI16 RP0,0x0000 ; dungeon_quest.c:959      LDI16 RP0,0
.org 0x1732
    BEQ +2 ; dungeon_quest.c:960      BEQ +2
.org 0x1734
    INC16 RP0 ; dungeon_quest.c:961      INC16 RP0
.org 0x1736
    JR +4 ; dungeon_quest.c:962      JR L_79
.org 0x1738
    LDI16 RP0,0x0000 ; dungeon_quest.c:964      LDI16 RP0,0
.org 0x173C
    OR R0,R1 ; dungeon_quest.c:966      OR R0,R1
.org 0x173E
    BEQ +43 ; dungeon_quest.c:967      BEQ L_76
.org 0x1740
    LDXI R0,[RP3+0] ; dungeon_quest.c:969      LDXI R0,[RP3+0]
.org 0x1743
    LDI R1,0x00 ; dungeon_quest.c:970      LDI R1,0
.org 0x1746
    LDI R1,0x00 ; dungeon_quest.c:971      LDI R1,0
.org 0x1749
    PUSH16 RP0 ; dungeon_quest.c:972      PUSH16 RP0
.org 0x174B
    LDXI R0,[RP3+1] ; dungeon_quest.c:973      LDXI R0,[RP3+1]
.org 0x174E
    LDI R1,0x00 ; dungeon_quest.c:974      LDI R1,0
.org 0x1751
    LDI R1,0x00 ; dungeon_quest.c:975      LDI R1,0
.org 0x1754
    PUSH16 RP0 ; dungeon_quest.c:976      PUSH16 RP0
.org 0x1756
    LDI16 RP0,0x0007 ; dungeon_quest.c:977      LDI16 RP0,0x0007
.org 0x175A
    LDI R1,0x00 ; dungeon_quest.c:978      LDI R1,0
.org 0x175D
    PUSH16 RP0 ; dungeon_quest.c:979      PUSH16 RP0
.org 0x175F
    CALL 0x1486 ; dungeon_quest.c:980      CALL c_707574
.org 0x1762
    ADJSP +6 ; dungeon_quest.c:981      ADJSP +6
.org 0x1764
    LDI16 RP0,0x0000 ; dungeon_quest.c:982      LDI16 RP0,0
.org 0x1768
    JMP 0x18A2 ; dungeon_quest.c:983      JMP L_62
.org 0x176B
    LDXI R0,[RP3+2] ; dungeon_quest.c:987      LDXI R0,[RP3+2]
.org 0x176E
    LDI R1,0x00 ; dungeon_quest.c:988      LDI R1,0
.org 0x1771
    INC16 RP0 ; dungeon_quest.c:989      INC16 RP0
.org 0x1773
    LDI R1,0x00 ; dungeon_quest.c:990      LDI R1,0
.org 0x1776
    STXI [RP3+2],R0 ; dungeon_quest.c:991      STXI [RP3+2],R0
.org 0x1779
    LDXI R0,[RP3+2] ; dungeon_quest.c:993      LDXI R0,[RP3+2]
.org 0x177C
    LDI R1,0x00 ; dungeon_quest.c:994      LDI R1,0
.org 0x177F
    LDI16 RP1,0x0007 ; dungeon_quest.c:995      LDI16 RP1,0x0007
.org 0x1783
    CMP16 RP0,RP1 ; dungeon_quest.c:996      CMP16 RP0,RP1
.org 0x1785
    BGE +3 ; dungeon_quest.c:997      BGE +3
.org 0x1787
    JMP 0x16BD ; dungeon_quest.c:998      JMP L_72
.org 0x178A
    LDI16 RP0,0x0000 ; dungeon_quest.c:1001      LDI16 RP0,0x0000
.org 0x178E
    LDI R1,0x00 ; dungeon_quest.c:1002      LDI R1,0
.org 0x1791
    STXI [RP3+2],R0 ; dungeon_quest.c:1003      STXI [RP3+2],R0
.org 0x1794
    JMP 0x1852 ; dungeon_quest.c:1004      JMP L_87
.org 0x1797
    LDI16 RP0,0x8F50 ; dungeon_quest.c:1006      LDI16 RP0,c_616374697665
.org 0x179B
    LDXI R2,[RP3+2] ; dungeon_quest.c:1007      LDXI R2,[RP3+2]
.org 0x179E
    LDI R3,0x00 ; dungeon_quest.c:1008      LDI R3,0
.org 0x17A1
    ADD16 RP0,RP1 ; dungeon_quest.c:1009      ADD16 RP0,RP1
.org 0x17A3
    LDX R0,[RP0] ; dungeon_quest.c:1010      LDX R0,[RP0]
.org 0x17A5
    LDI R1,0x00 ; dungeon_quest.c:1011      LDI R1,0
.org 0x17A8
    OR R0,R1 ; dungeon_quest.c:1012      OR R0,R1
.org 0x17AA
    BEQ +47 ; dungeon_quest.c:1013      BEQ L_92
.org 0x17AC
    LDI16 RP0,0x8F44 ; dungeon_quest.c:1015      LDI16 RP0,c_6278
.org 0x17B0
    LDXI R2,[RP3+2] ; dungeon_quest.c:1016      LDXI R2,[RP3+2]
.org 0x17B3
    LDI R3,0x00 ; dungeon_quest.c:1017      LDI R3,0
.org 0x17B6
    ADD16 RP0,RP1 ; dungeon_quest.c:1018      ADD16 RP0,RP1
.org 0x17B8
    LDX R0,[RP0] ; dungeon_quest.c:1019      LDX R0,[RP0]
.org 0x17BA
    LDI R1,0x00 ; dungeon_quest.c:1020      LDI R1,0
.org 0x17BD
    LDXI R2,[RP3+0] ; dungeon_quest.c:1021      LDXI R2,[RP3+0]
.org 0x17C0
    LDI R3,0x00 ; dungeon_quest.c:1022      LDI R3,0
.org 0x17C3
    CMP16 RP0,RP1 ; dungeon_quest.c:1023      CMP16 RP0,RP1
.org 0x17C5
    LDI16 RP0,0x0001 ; dungeon_quest.c:1024      LDI16 RP0,1
.org 0x17C9
    BEQ +4 ; dungeon_quest.c:1025      BEQ +4
.org 0x17CB
    LDI16 RP0,0x0000 ; dungeon_quest.c:1026      LDI16 RP0,0
.org 0x17CF
    OR R0,R1 ; dungeon_quest.c:1027      OR R0,R1
.org 0x17D1
    LDI16 RP0,0x0000 ; dungeon_quest.c:1028      LDI16 RP0,0
.org 0x17D5
    BEQ +2 ; dungeon_quest.c:1029      BEQ +2
.org 0x17D7
    INC16 RP0 ; dungeon_quest.c:1030      INC16 RP0
.org 0x17D9
    JR +4 ; dungeon_quest.c:1031      JR L_93
.org 0x17DB
    LDI16 RP0,0x0000 ; dungeon_quest.c:1033      LDI16 RP0,0
.org 0x17DF
    OR R0,R1 ; dungeon_quest.c:1035      OR R0,R1
.org 0x17E1
    BEQ +47 ; dungeon_quest.c:1036      BEQ L_90
.org 0x17E3
    LDI16 RP0,0x8F48 ; dungeon_quest.c:1038      LDI16 RP0,c_6279
.org 0x17E7
    LDXI R2,[RP3+2] ; dungeon_quest.c:1039      LDXI R2,[RP3+2]
.org 0x17EA
    LDI R3,0x00 ; dungeon_quest.c:1040      LDI R3,0
.org 0x17ED
    ADD16 RP0,RP1 ; dungeon_quest.c:1041      ADD16 RP0,RP1
.org 0x17EF
    LDX R0,[RP0] ; dungeon_quest.c:1042      LDX R0,[RP0]
.org 0x17F1
    LDI R1,0x00 ; dungeon_quest.c:1043      LDI R1,0
.org 0x17F4
    LDXI R2,[RP3+1] ; dungeon_quest.c:1044      LDXI R2,[RP3+1]
.org 0x17F7
    LDI R3,0x00 ; dungeon_quest.c:1045      LDI R3,0
.org 0x17FA
    CMP16 RP0,RP1 ; dungeon_quest.c:1046      CMP16 RP0,RP1
.org 0x17FC
    LDI16 RP0,0x0001 ; dungeon_quest.c:1047      LDI16 RP0,1
.org 0x1800
    BEQ +4 ; dungeon_quest.c:1048      BEQ +4
.org 0x1802
    LDI16 RP0,0x0000 ; dungeon_quest.c:1049      LDI16 RP0,0
.org 0x1806
    OR R0,R1 ; dungeon_quest.c:1050      OR R0,R1
.org 0x1808
    LDI16 RP0,0x0000 ; dungeon_quest.c:1051      LDI16 RP0,0
.org 0x180C
    BEQ +2 ; dungeon_quest.c:1052      BEQ +2
.org 0x180E
    INC16 RP0 ; dungeon_quest.c:1053      INC16 RP0
.org 0x1810
    JR +4 ; dungeon_quest.c:1054      JR L_91
.org 0x1812
    LDI16 RP0,0x0000 ; dungeon_quest.c:1056      LDI16 RP0,0
.org 0x1816
    OR R0,R1 ; dungeon_quest.c:1058      OR R0,R1
.org 0x1818
    BEQ +42 ; dungeon_quest.c:1059      BEQ L_88
.org 0x181A
    LDXI R0,[RP3+0] ; dungeon_quest.c:1061      LDXI R0,[RP3+0]
.org 0x181D
    LDI R1,0x00 ; dungeon_quest.c:1062      LDI R1,0
.org 0x1820
    LDI R1,0x00 ; dungeon_quest.c:1063      LDI R1,0
.org 0x1823
    PUSH16 RP0 ; dungeon_quest.c:1064      PUSH16 RP0
.org 0x1825
    LDXI R0,[RP3+1] ; dungeon_quest.c:1065      LDXI R0,[RP3+1]
.org 0x1828
    LDI R1,0x00 ; dungeon_quest.c:1066      LDI R1,0
.org 0x182B
    LDI R1,0x00 ; dungeon_quest.c:1067      LDI R1,0
.org 0x182E
    PUSH16 RP0 ; dungeon_quest.c:1068      PUSH16 RP0
.org 0x1830
    LDI16 RP0,0x0008 ; dungeon_quest.c:1069      LDI16 RP0,0x0008
.org 0x1834
    LDI R1,0x00 ; dungeon_quest.c:1070      LDI R1,0
.org 0x1837
    PUSH16 RP0 ; dungeon_quest.c:1071      PUSH16 RP0
.org 0x1839
    CALL 0x1486 ; dungeon_quest.c:1072      CALL c_707574
.org 0x183C
    ADJSP +6 ; dungeon_quest.c:1073      ADJSP +6
.org 0x183E
    LDI16 RP0,0x0000 ; dungeon_quest.c:1074      LDI16 RP0,0
.org 0x1842
    JR +94 ; dungeon_quest.c:1075      JR L_62
.org 0x1844
    LDXI R0,[RP3+2] ; dungeon_quest.c:1079      LDXI R0,[RP3+2]
.org 0x1847
    LDI R1,0x00 ; dungeon_quest.c:1080      LDI R1,0
.org 0x184A
    INC16 RP0 ; dungeon_quest.c:1081      INC16 RP0
.org 0x184C
    LDI R1,0x00 ; dungeon_quest.c:1082      LDI R1,0
.org 0x184F
    STXI [RP3+2],R0 ; dungeon_quest.c:1083      STXI [RP3+2],R0
.org 0x1852
    LDXI R0,[RP3+2] ; dungeon_quest.c:1085      LDXI R0,[RP3+2]
.org 0x1855
    LDI R1,0x00 ; dungeon_quest.c:1086      LDI R1,0
.org 0x1858
    LDI16 RP1,0x0004 ; dungeon_quest.c:1087      LDI16 RP1,0x0004
.org 0x185C
    CMP16 RP0,RP1 ; dungeon_quest.c:1088      CMP16 RP0,RP1
.org 0x185E
    BGE +3 ; dungeon_quest.c:1089      BGE +3
.org 0x1860
    JMP 0x1797 ; dungeon_quest.c:1090      JMP L_84
.org 0x1863
    LDXI R0,[RP3+0] ; dungeon_quest.c:1093      LDXI R0,[RP3+0]
.org 0x1866
    LDI R1,0x00 ; dungeon_quest.c:1094      LDI R1,0
.org 0x1869
    LDI R1,0x00 ; dungeon_quest.c:1095      LDI R1,0
.org 0x186C
    PUSH16 RP0 ; dungeon_quest.c:1096      PUSH16 RP0
.org 0x186E
    LDXI R0,[RP3+1] ; dungeon_quest.c:1097      LDXI R0,[RP3+1]
.org 0x1871
    LDI R1,0x00 ; dungeon_quest.c:1098      LDI R1,0
.org 0x1874
    LDI R1,0x00 ; dungeon_quest.c:1099      LDI R1,0
.org 0x1877
    PUSH16 RP0 ; dungeon_quest.c:1100      PUSH16 RP0
.org 0x1879
    LDXI R0,[RP3+0] ; dungeon_quest.c:1101      LDXI R0,[RP3+0]
.org 0x187C
    LDI R1,0x00 ; dungeon_quest.c:1102      LDI R1,0
.org 0x187F
    LDI R1,0x00 ; dungeon_quest.c:1103      LDI R1,0
.org 0x1882
    PUSH16 RP0 ; dungeon_quest.c:1104      PUSH16 RP0
.org 0x1884
    LDXI R0,[RP3+1] ; dungeon_quest.c:1105      LDXI R0,[RP3+1]
.org 0x1887
    LDI R1,0x00 ; dungeon_quest.c:1106      LDI R1,0
.org 0x188A
    LDI R1,0x00 ; dungeon_quest.c:1107      LDI R1,0
.org 0x188D
    PUSH16 RP0 ; dungeon_quest.c:1108      PUSH16 RP0
.org 0x188F
    CALL 0x1554 ; dungeon_quest.c:1109      CALL c_7465727261696E
.org 0x1892
    ADJSP +4 ; dungeon_quest.c:1110      ADJSP +4
.org 0x1894
    LDI R1,0x00 ; dungeon_quest.c:1111      LDI R1,0
.org 0x1897
    PUSH16 RP0 ; dungeon_quest.c:1112      PUSH16 RP0
.org 0x1899
    CALL 0x1486 ; dungeon_quest.c:1113      CALL c_707574
.org 0x189C
    ADJSP +6 ; dungeon_quest.c:1114      ADJSP +6
.org 0x189E
    LDI16 RP0,0x0000 ; dungeon_quest.c:1116      LDI16 RP0,0
.org 0x18A2
    LDI16 RP1,0x000E ; dungeon_quest.c:1118      LDI16 RP1,14
.org 0x18A6
    ADD16 RP3,RP1 ; dungeon_quest.c:1119      ADD16 RP3,RP1
.org 0x18A8
    RET ; dungeon_quest.c:1120      RET
.org 0x18A9
    LDI16 RP1,0x0008 ; dungeon_quest.c:1124      LDI16 RP1,8
.org 0x18AD
    SUB16 RP3,RP1 ; dungeon_quest.c:1125      SUB16 RP3,RP1
.org 0x18AF
    LDI16 RP1,0xA000 ; dungeon_quest.c:1126      LDI16 RP1,0xA000
.org 0x18B3
    CMP16 RP3,RP1 ; dungeon_quest.c:1127      CMP16 RP3,RP1
.org 0x18B5
    BHS +3 ; dungeon_quest.c:1128      BHS +3
.org 0x18B7
    JMP 0x46FA ; dungeon_quest.c:1129      JMP __frame_fault
.org 0x18BA
    LDI16 RP0,0xF100 ; dungeon_quest.c:1132      LDI16 RP0,0xF100
.org 0x18BE
    PUSH16 RP0 ; dungeon_quest.c:1133      PUSH16 RP0
.org 0x18C0
    LDI16 RP0,0x0000 ; dungeon_quest.c:1134      LDI16 RP0,0x0000
.org 0x18C4
    LDI R1,0x00 ; dungeon_quest.c:1135      LDI R1,0
.org 0x18C7
    POP16 RP1 ; dungeon_quest.c:1136      POP16 RP1
.org 0x18C9
    STX [RP1],R0 ; dungeon_quest.c:1137      STX [RP1],R0
.org 0x18CB
    LDI16 RP0,0xD600 ; dungeon_quest.c:1138      LDI16 RP0,0xD600
.org 0x18CF
    PUSH16 RP0 ; dungeon_quest.c:1139      PUSH16 RP0
.org 0x18D1
    CALL 0x11B7 ; dungeon_quest.c:1140      CALL c_61646472657373
.org 0x18D4
    ADJSP +2 ; dungeon_quest.c:1141      ADJSP +2
.org 0x18D6
    LDI16 RP0,0x0000 ; dungeon_quest.c:1142      LDI16 RP0,0x0000
.org 0x18DA
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:1143      STXI16 [RP3+0],RP0
.org 0x18DD
    JR +22 ; dungeon_quest.c:1144      JR L_103
.org 0x18DF
    LDI16 RP0,0x0000 ; dungeon_quest.c:1146      LDI16 RP0,0x0000
.org 0x18E3
    LDI R1,0x00 ; dungeon_quest.c:1147      LDI R1,0
.org 0x18E6
    PUSH16 RP0 ; dungeon_quest.c:1148      PUSH16 RP0
.org 0x18E8
    CALL 0x1204 ; dungeon_quest.c:1149      CALL c_74696C65
.org 0x18EB
    ADJSP +2 ; dungeon_quest.c:1150      ADJSP +2
.org 0x18ED
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:1152      LDXI16 RP0,[RP3+0]
.org 0x18F0
    INC16 RP0 ; dungeon_quest.c:1153      INC16 RP0
.org 0x18F2
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:1154      STXI16 [RP3+0],RP0
.org 0x18F5
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:1156      LDXI16 RP0,[RP3+0]
.org 0x18F8
    LDI16 RP1,0x0780 ; dungeon_quest.c:1157      LDI16 RP1,0x0780
.org 0x18FC
    CMP16 RP0,RP1 ; dungeon_quest.c:1158      CMP16 RP0,RP1
.org 0x18FE
    BLO -33 ; dungeon_quest.c:1159      BLO L_100
.org 0x1900
    LDI16 RP0,0x0000 ; dungeon_quest.c:1164      LDI16 RP0,0
.org 0x1904
    LDI16 RP1,0x0008 ; dungeon_quest.c:1166      LDI16 RP1,8
.org 0x1908
    ADD16 RP3,RP1 ; dungeon_quest.c:1167      ADD16 RP3,RP1
.org 0x190A
    RET ; dungeon_quest.c:1168      RET
.org 0x190B
    LDI16 RP1,0x0008 ; dungeon_quest.c:1172      LDI16 RP1,8
.org 0x190F
    SUB16 RP3,RP1 ; dungeon_quest.c:1173      SUB16 RP3,RP1
.org 0x1911
    LDI16 RP1,0xA000 ; dungeon_quest.c:1174      LDI16 RP1,0xA000
.org 0x1915
    CMP16 RP3,RP1 ; dungeon_quest.c:1175      CMP16 RP3,RP1
.org 0x1917
    BHS +3 ; dungeon_quest.c:1176      BHS +3
.org 0x1919
    JMP 0x46FA ; dungeon_quest.c:1177      JMP __frame_fault
.org 0x191C
    LDI16 RP0,0x9600 ; dungeon_quest.c:1185      LDI16 RP0,0x9600
.org 0x1920
    PUSH16 RP0 ; dungeon_quest.c:1186      PUSH16 RP0
.org 0x1922
    CALL 0x11B7 ; dungeon_quest.c:1187      CALL c_61646472657373
.org 0x1925
    ADJSP +2 ; dungeon_quest.c:1188      ADJSP +2
.org 0x1927
    LDI16 RP0,0x0000 ; dungeon_quest.c:1189      LDI16 RP0,0x0000
.org 0x192B
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:1190      STXI16 [RP3+0],RP0
.org 0x192E
    JR +35 ; dungeon_quest.c:1191      JR L_117
.org 0x1930
    LDI16 RP0,0xF106 ; dungeon_quest.c:1193      LDI16 RP0,0xF106
.org 0x1934
    PUSH16 RP0 ; dungeon_quest.c:1194      PUSH16 RP0
.org 0x1936
    LDI16 RP0,0x8010 ; dungeon_quest.c:1195      LDI16 RP0,c_617274
.org 0x193A
    LDXI16 RP1,[RP3+0] ; dungeon_quest.c:1196      LDXI16 RP1,[RP3+0]
.org 0x193D
    ADD16 RP0,RP1 ; dungeon_quest.c:1197      ADD16 RP0,RP1
.org 0x193F
    LDX R0,[RP0] ; dungeon_quest.c:1198      LDX R0,[RP0]
.org 0x1941
    LDI R1,0x00 ; dungeon_quest.c:1199      LDI R1,0
.org 0x1944
    LDI R1,0x00 ; dungeon_quest.c:1200      LDI R1,0
.org 0x1947
    POP16 RP1 ; dungeon_quest.c:1201      POP16 RP1
.org 0x1949
    STX [RP1],R0 ; dungeon_quest.c:1202      STX [RP1],R0
.org 0x194B
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:1204      LDXI16 RP0,[RP3+0]
.org 0x194E
    INC16 RP0 ; dungeon_quest.c:1205      INC16 RP0
.org 0x1950
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:1206      STXI16 [RP3+0],RP0
.org 0x1953
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:1208      LDXI16 RP0,[RP3+0]
.org 0x1956
    LDI16 RP1,0x0120 ; dungeon_quest.c:1209      LDI16 RP1,0x0120
.org 0x195A
    CMP16 RP0,RP1 ; dungeon_quest.c:1210      CMP16 RP0,RP1
.org 0x195C
    BLO -46 ; dungeon_quest.c:1211      BLO L_114
.org 0x195E
    LDI16 RP0,0x9A00 ; dungeon_quest.c:1215      LDI16 RP0,0x9A00
.org 0x1962
    PUSH16 RP0 ; dungeon_quest.c:1216      PUSH16 RP0
.org 0x1964
    CALL 0x11B7 ; dungeon_quest.c:1217      CALL c_61646472657373
.org 0x1967
    ADJSP +2 ; dungeon_quest.c:1218      ADJSP +2
.org 0x1969
    LDI16 RP0,0x0000 ; dungeon_quest.c:1219      LDI16 RP0,0x0000
.org 0x196D
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:1220      STXI16 [RP3+0],RP0
.org 0x1970
    LDI16 RP0,0x0000 ; dungeon_quest.c:1221      LDI16 RP0,0x0000
.org 0x1974
    LDI R1,0x00 ; dungeon_quest.c:1222      LDI R1,0
.org 0x1977
    STXI [RP3+2],R0 ; dungeon_quest.c:1223      STXI [RP3+2],R0
.org 0x197A
    JMP 0x1AA5 ; dungeon_quest.c:1224      JMP L_122
.org 0x197D
    LDI16 RP0,0x0000 ; dungeon_quest.c:1226      LDI16 RP0,0x0000
.org 0x1981
    LDI R1,0x00 ; dungeon_quest.c:1227      LDI R1,0
.org 0x1984
    STXI [RP3+3],R0 ; dungeon_quest.c:1228      STXI [RP3+3],R0
.org 0x1987
    JMP 0x1A86 ; dungeon_quest.c:1229      JMP L_128
.org 0x198A
    LDI16 RP0,0x0000 ; dungeon_quest.c:1231      LDI16 RP0,0x0000
.org 0x198E
    LDI R1,0x00 ; dungeon_quest.c:1232      LDI R1,0
.org 0x1991
    STXI [RP3+4],R0 ; dungeon_quest.c:1233      STXI [RP3+4],R0
.org 0x1994
    LDXI R0,[RP3+3] ; dungeon_quest.c:1234      LDXI R0,[RP3+3]
.org 0x1997
    LDI R1,0x00 ; dungeon_quest.c:1235      LDI R1,0
.org 0x199A
    LDI16 RP1,0x0007 ; dungeon_quest.c:1236      LDI16 RP1,0x0007
.org 0x199E
    CMP16 RP0,RP1 ; dungeon_quest.c:1237      CMP16 RP0,RP1
.org 0x19A0
    BGE +35 ; dungeon_quest.c:1238      BGE L_130
.org 0x19A2
    LDI16 RP0,0x8130 ; dungeon_quest.c:1240      LDI16 RP0,c_666F6E745F726F7773
.org 0x19A6
    PUSH16 RP0 ; dungeon_quest.c:1241      PUSH16 RP0
.org 0x19A8
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:1242      LDXI16 RP0,[RP3+0]
.org 0x19AB
    MOV16 RP2,RP0 ; dungeon_quest.c:1243      MOV16 RP2,RP0
.org 0x19AD
    INC16 RP0 ; dungeon_quest.c:1244      INC16 RP0
.org 0x19AF
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:1245      STXI16 [RP3+0],RP0
.org 0x19B2
    MOV16 RP0,RP2 ; dungeon_quest.c:1246      MOV16 RP0,RP2
.org 0x19B4
    MOV16 RP1,RP0 ; dungeon_quest.c:1247      MOV16 RP1,RP0
.org 0x19B6
    POP16 RP0 ; dungeon_quest.c:1248      POP16 RP0
.org 0x19B8
    ADD16 RP0,RP1 ; dungeon_quest.c:1249      ADD16 RP0,RP1
.org 0x19BA
    LDX R0,[RP0] ; dungeon_quest.c:1250      LDX R0,[RP0]
.org 0x19BC
    LDI R1,0x00 ; dungeon_quest.c:1251      LDI R1,0
.org 0x19BF
    LDI R1,0x00 ; dungeon_quest.c:1252      LDI R1,0
.org 0x19C2
    STXI [RP3+4],R0 ; dungeon_quest.c:1253      STXI [RP3+4],R0
.org 0x19C5
    LDXI R0,[RP3+4] ; dungeon_quest.c:1255      LDXI R0,[RP3+4]
.org 0x19C8
    LDI R1,0x00 ; dungeon_quest.c:1256      LDI R1,0
.org 0x19CB
    SHL R0 ; dungeon_quest.c:1257      SHL R0
.org 0x19CD
    RCL R1 ; dungeon_quest.c:1258      RCL R1
.org 0x19CF
    SHL R0 ; dungeon_quest.c:1259      SHL R0
.org 0x19D1
    RCL R1 ; dungeon_quest.c:1260      RCL R1
.org 0x19D3
    LDI R1,0x00 ; dungeon_quest.c:1261      LDI R1,0
.org 0x19D6
    LDI R1,0x00 ; dungeon_quest.c:1262      LDI R1,0
.org 0x19D9
    STXI [RP3+4],R0 ; dungeon_quest.c:1263      STXI [RP3+4],R0
.org 0x19DC
    LDI16 RP0,0x0000 ; dungeon_quest.c:1264      LDI16 RP0,0x0000
.org 0x19E0
    LDI R1,0x00 ; dungeon_quest.c:1265      LDI R1,0
.org 0x19E3
    STXI [RP3+5],R0 ; dungeon_quest.c:1266      STXI [RP3+5],R0
.org 0x19E6
    JMP 0x1A67 ; dungeon_quest.c:1267      JMP L_136
.org 0x19E9
    LDI16 RP0,0x0000 ; dungeon_quest.c:1269      LDI16 RP0,0x0000
.org 0x19ED
    LDI R1,0x00 ; dungeon_quest.c:1270      LDI R1,0
.org 0x19F0
    STXI [RP3+6],R0 ; dungeon_quest.c:1271      STXI [RP3+6],R0
.org 0x19F3
    LDXI R0,[RP3+4] ; dungeon_quest.c:1272      LDXI R0,[RP3+4]
.org 0x19F6
    LDI R1,0x00 ; dungeon_quest.c:1273      LDI R1,0
.org 0x19F9
    ANDI R0,0x80 ; dungeon_quest.c:1274      ANDI R0,128
.org 0x19FC
    LDI R1,0x00 ; dungeon_quest.c:1275      LDI R1,0
.org 0x19FF
    OR R0,R1 ; dungeon_quest.c:1276      OR R0,R1
.org 0x1A01
    BEQ +10 ; dungeon_quest.c:1277      BEQ L_138
.org 0x1A03
    LDI16 RP0,0x00F0 ; dungeon_quest.c:1279      LDI16 RP0,0x00F0
.org 0x1A07
    LDI R1,0x00 ; dungeon_quest.c:1280      LDI R1,0
.org 0x1A0A
    STXI [RP3+6],R0 ; dungeon_quest.c:1281      STXI [RP3+6],R0
.org 0x1A0D
    LDXI R0,[RP3+4] ; dungeon_quest.c:1283      LDXI R0,[RP3+4]
.org 0x1A10
    LDI R1,0x00 ; dungeon_quest.c:1284      LDI R1,0
.org 0x1A13
    ANDI R0,0x40 ; dungeon_quest.c:1285      ANDI R0,64
.org 0x1A16
    LDI R1,0x00 ; dungeon_quest.c:1286      LDI R1,0
.org 0x1A19
    OR R0,R1 ; dungeon_quest.c:1287      OR R0,R1
.org 0x1A1B
    BEQ +18 ; dungeon_quest.c:1288      BEQ L_140
.org 0x1A1D
    LDXI R0,[RP3+6] ; dungeon_quest.c:1290      LDXI R0,[RP3+6]
.org 0x1A20
    LDI R1,0x00 ; dungeon_quest.c:1291      LDI R1,0
.org 0x1A23
    ORI R0,0x0F ; dungeon_quest.c:1292      ORI R0,15
.org 0x1A26
    LDI R1,0x00 ; dungeon_quest.c:1293      LDI R1,0
.org 0x1A29
    LDI R1,0x00 ; dungeon_quest.c:1294      LDI R1,0
.org 0x1A2C
    STXI [RP3+6],R0 ; dungeon_quest.c:1295      STXI [RP3+6],R0
.org 0x1A2F
    LDI16 RP0,0xF106 ; dungeon_quest.c:1297      LDI16 RP0,0xF106
.org 0x1A33
    PUSH16 RP0 ; dungeon_quest.c:1298      PUSH16 RP0
.org 0x1A35
    LDXI R0,[RP3+6] ; dungeon_quest.c:1299      LDXI R0,[RP3+6]
.org 0x1A38
    LDI R1,0x00 ; dungeon_quest.c:1300      LDI R1,0
.org 0x1A3B
    LDI R1,0x00 ; dungeon_quest.c:1301      LDI R1,0
.org 0x1A3E
    POP16 RP1 ; dungeon_quest.c:1302      POP16 RP1
.org 0x1A40
    STX [RP1],R0 ; dungeon_quest.c:1303      STX [RP1],R0
.org 0x1A42
    LDXI R0,[RP3+4] ; dungeon_quest.c:1304      LDXI R0,[RP3+4]
.org 0x1A45
    LDI R1,0x00 ; dungeon_quest.c:1305      LDI R1,0
.org 0x1A48
    SHL R0 ; dungeon_quest.c:1306      SHL R0
.org 0x1A4A
    RCL R1 ; dungeon_quest.c:1307      RCL R1
.org 0x1A4C
    SHL R0 ; dungeon_quest.c:1308      SHL R0
.org 0x1A4E
    RCL R1 ; dungeon_quest.c:1309      RCL R1
.org 0x1A50
    LDI R1,0x00 ; dungeon_quest.c:1310      LDI R1,0
.org 0x1A53
    LDI R1,0x00 ; dungeon_quest.c:1311      LDI R1,0
.org 0x1A56
    STXI [RP3+4],R0 ; dungeon_quest.c:1312      STXI [RP3+4],R0
.org 0x1A59
    LDXI R0,[RP3+5] ; dungeon_quest.c:1315      LDXI R0,[RP3+5]
.org 0x1A5C
    LDI R1,0x00 ; dungeon_quest.c:1316      LDI R1,0
.org 0x1A5F
    INC16 RP0 ; dungeon_quest.c:1317      INC16 RP0
.org 0x1A61
    LDI R1,0x00 ; dungeon_quest.c:1318      LDI R1,0
.org 0x1A64
    STXI [RP3+5],R0 ; dungeon_quest.c:1319      STXI [RP3+5],R0
.org 0x1A67
    LDXI R0,[RP3+5] ; dungeon_quest.c:1321      LDXI R0,[RP3+5]
.org 0x1A6A
    LDI R1,0x00 ; dungeon_quest.c:1322      LDI R1,0
.org 0x1A6D
    LDI16 RP1,0x0004 ; dungeon_quest.c:1323      LDI16 RP1,0x0004
.org 0x1A71
    CMP16 RP0,RP1 ; dungeon_quest.c:1324      CMP16 RP0,RP1
.org 0x1A73
    BGE +3 ; dungeon_quest.c:1325      BGE +3
.org 0x1A75
    JMP 0x19E9 ; dungeon_quest.c:1326      JMP L_133
.org 0x1A78
    LDXI R0,[RP3+3] ; dungeon_quest.c:1331      LDXI R0,[RP3+3]
.org 0x1A7B
    LDI R1,0x00 ; dungeon_quest.c:1332      LDI R1,0
.org 0x1A7E
    INC16 RP0 ; dungeon_quest.c:1333      INC16 RP0
.org 0x1A80
    LDI R1,0x00 ; dungeon_quest.c:1334      LDI R1,0
.org 0x1A83
    STXI [RP3+3],R0 ; dungeon_quest.c:1335      STXI [RP3+3],R0
.org 0x1A86
    LDXI R0,[RP3+3] ; dungeon_quest.c:1337      LDXI R0,[RP3+3]
.org 0x1A89
    LDI R1,0x00 ; dungeon_quest.c:1338      LDI R1,0
.org 0x1A8C
    LDI16 RP1,0x0008 ; dungeon_quest.c:1339      LDI16 RP1,0x0008
.org 0x1A90
    CMP16 RP0,RP1 ; dungeon_quest.c:1340      CMP16 RP0,RP1
.org 0x1A92
    BGE +3 ; dungeon_quest.c:1341      BGE +3
.org 0x1A94
    JMP 0x198A ; dungeon_quest.c:1342      JMP L_125
.org 0x1A97
    LDXI R0,[RP3+2] ; dungeon_quest.c:1347      LDXI R0,[RP3+2]
.org 0x1A9A
    LDI R1,0x00 ; dungeon_quest.c:1348      LDI R1,0
.org 0x1A9D
    INC16 RP0 ; dungeon_quest.c:1349      INC16 RP0
.org 0x1A9F
    LDI R1,0x00 ; dungeon_quest.c:1350      LDI R1,0
.org 0x1AA2
    STXI [RP3+2],R0 ; dungeon_quest.c:1351      STXI [RP3+2],R0
.org 0x1AA5
    LDXI R0,[RP3+2] ; dungeon_quest.c:1353      LDXI R0,[RP3+2]
.org 0x1AA8
    LDI R1,0x00 ; dungeon_quest.c:1354      LDI R1,0
.org 0x1AAB
    LDI16 RP1,0x0024 ; dungeon_quest.c:1355      LDI16 RP1,0x0024
.org 0x1AAF
    CMP16 RP0,RP1 ; dungeon_quest.c:1356      CMP16 RP0,RP1
.org 0x1AB1
    BGE +3 ; dungeon_quest.c:1357      BGE +3
.org 0x1AB3
    JMP 0x197D ; dungeon_quest.c:1358      JMP L_119
.org 0x1AB6
    LDI16 RP0,0x0000 ; dungeon_quest.c:1362      LDI16 RP0,0
.org 0x1ABA
    LDI16 RP1,0x0008 ; dungeon_quest.c:1364      LDI16 RP1,8
.org 0x1ABE
    ADD16 RP3,RP1 ; dungeon_quest.c:1365      ADD16 RP3,RP1
.org 0x1AC0
    RET ; dungeon_quest.c:1366      RET
.org 0x1AC1
    LDI16 RP1,0x0008 ; dungeon_quest.c:1370      LDI16 RP1,8
.org 0x1AC5
    SUB16 RP3,RP1 ; dungeon_quest.c:1371      SUB16 RP3,RP1
.org 0x1AC7
    LDI16 RP1,0xA000 ; dungeon_quest.c:1372      LDI16 RP1,0xA000
.org 0x1ACB
    CMP16 RP3,RP1 ; dungeon_quest.c:1373      CMP16 RP3,RP1
.org 0x1ACD
    BHS +3 ; dungeon_quest.c:1374      BHS +3
.org 0x1ACF
    JMP 0x46FA ; dungeon_quest.c:1375      JMP __frame_fault
.org 0x1AD2
    LDS16 RP0,[SP+10] ; dungeon_quest.c:1376      LDS16 RP0,[SP+10]
.org 0x1AD5
    STXI [RP3+0],R0 ; dungeon_quest.c:1377      STXI [RP3+0],R0
.org 0x1AD8
    LDS16 RP0,[SP+8] ; dungeon_quest.c:1378      LDS16 RP0,[SP+8]
.org 0x1ADB
    STXI [RP3+1],R0 ; dungeon_quest.c:1379      STXI [RP3+1],R0
.org 0x1ADE
    LDS16 RP0,[SP+6] ; dungeon_quest.c:1380      LDS16 RP0,[SP+6]
.org 0x1AE1
    STXI [RP3+2],R0 ; dungeon_quest.c:1381      STXI [RP3+2],R0
.org 0x1AE4
    LDS16 RP0,[SP+4] ; dungeon_quest.c:1382      LDS16 RP0,[SP+4]
.org 0x1AE7
    STXI [RP3+3],R0 ; dungeon_quest.c:1383      STXI [RP3+3],R0
.org 0x1AEA
    LDS16 RP0,[SP+2] ; dungeon_quest.c:1384      LDS16 RP0,[SP+2]
.org 0x1AED
    STXI [RP3+4],R0 ; dungeon_quest.c:1385      STXI [RP3+4],R0
.org 0x1AF0
    LDI16 RP0,0xF202 ; dungeon_quest.c:1388      LDI16 RP0,0xF202
.org 0x1AF4
    PUSH16 RP0 ; dungeon_quest.c:1389      PUSH16 RP0
.org 0x1AF6
    LDXI R0,[RP3+0] ; dungeon_quest.c:1390      LDXI R0,[RP3+0]
.org 0x1AF9
    LDI R1,0x00 ; dungeon_quest.c:1391      LDI R1,0
.org 0x1AFC
    LDI R1,0x00 ; dungeon_quest.c:1392      LDI R1,0
.org 0x1AFF
    POP16 RP1 ; dungeon_quest.c:1393      POP16 RP1
.org 0x1B01
    STX [RP1],R0 ; dungeon_quest.c:1394      STX [RP1],R0
.org 0x1B03
    LDI16 RP0,0xF214 ; dungeon_quest.c:1395      LDI16 RP0,0xF214
.org 0x1B07
    PUSH16 RP0 ; dungeon_quest.c:1396      PUSH16 RP0
.org 0x1B09
    LDI16 RP0,0x0000 ; dungeon_quest.c:1397      LDI16 RP0,0x0000
.org 0x1B0D
    LDI R1,0x00 ; dungeon_quest.c:1398      LDI R1,0
.org 0x1B10
    POP16 RP1 ; dungeon_quest.c:1399      POP16 RP1
.org 0x1B12
    STX [RP1],R0 ; dungeon_quest.c:1400      STX [RP1],R0
.org 0x1B14
    LDI16 RP0,0xF215 ; dungeon_quest.c:1401      LDI16 RP0,0xF215
.org 0x1B18
    PUSH16 RP0 ; dungeon_quest.c:1402      PUSH16 RP0
.org 0x1B1A
    LDXI R0,[RP3+1] ; dungeon_quest.c:1403      LDXI R0,[RP3+1]
.org 0x1B1D
    LDI R1,0x00 ; dungeon_quest.c:1404      LDI R1,0
.org 0x1B20
    LDI R1,0x00 ; dungeon_quest.c:1405      LDI R1,0
.org 0x1B23
    POP16 RP1 ; dungeon_quest.c:1406      POP16 RP1
.org 0x1B25
    STX [RP1],R0 ; dungeon_quest.c:1407      STX [RP1],R0
.org 0x1B27
    LDI16 RP0,0xF216 ; dungeon_quest.c:1408      LDI16 RP0,0xF216
.org 0x1B2B
    PUSH16 RP0 ; dungeon_quest.c:1409      PUSH16 RP0
.org 0x1B2D
    LDXI R0,[RP3+2] ; dungeon_quest.c:1410      LDXI R0,[RP3+2]
.org 0x1B30
    LDI R1,0x00 ; dungeon_quest.c:1411      LDI R1,0
.org 0x1B33
    LDI R1,0x00 ; dungeon_quest.c:1412      LDI R1,0
.org 0x1B36
    POP16 RP1 ; dungeon_quest.c:1413      POP16 RP1
.org 0x1B38
    STX [RP1],R0 ; dungeon_quest.c:1414      STX [RP1],R0
.org 0x1B3A
    LDI16 RP0,0xF217 ; dungeon_quest.c:1416      LDI16 RP0,0xF217
.org 0x1B3E
    PUSH16 RP0 ; dungeon_quest.c:1417      PUSH16 RP0
.org 0x1B40
    LDXI R0,[RP3+3] ; dungeon_quest.c:1418      LDXI R0,[RP3+3]
.org 0x1B43
    LDI R1,0x00 ; dungeon_quest.c:1419      LDI R1,0
.org 0x1B46
    LDI R1,0x00 ; dungeon_quest.c:1420      LDI R1,0
.org 0x1B49
    POP16 RP1 ; dungeon_quest.c:1421      POP16 RP1
.org 0x1B4B
    STX [RP1],R0 ; dungeon_quest.c:1422      STX [RP1],R0
.org 0x1B4D
    LDI16 RP0,0xF218 ; dungeon_quest.c:1423      LDI16 RP0,0xF218
.org 0x1B51
    PUSH16 RP0 ; dungeon_quest.c:1424      PUSH16 RP0
.org 0x1B53
    LDXI R0,[RP3+4] ; dungeon_quest.c:1425      LDXI R0,[RP3+4]
.org 0x1B56
    LDI R1,0x00 ; dungeon_quest.c:1426      LDI R1,0
.org 0x1B59
    LDI R1,0x00 ; dungeon_quest.c:1427      LDI R1,0
.org 0x1B5C
    POP16 RP1 ; dungeon_quest.c:1428      POP16 RP1
.org 0x1B5E
    STX [RP1],R0 ; dungeon_quest.c:1429      STX [RP1],R0
.org 0x1B60
    LDI16 RP0,0xF219 ; dungeon_quest.c:1430      LDI16 RP0,0xF219
.org 0x1B64
    PUSH16 RP0 ; dungeon_quest.c:1431      PUSH16 RP0
.org 0x1B66
    LDI16 RP0,0x00A0 ; dungeon_quest.c:1432      LDI16 RP0,0x00A0
.org 0x1B6A
    LDI R1,0x00 ; dungeon_quest.c:1433      LDI R1,0
.org 0x1B6D
    POP16 RP1 ; dungeon_quest.c:1434      POP16 RP1
.org 0x1B6F
    STX [RP1],R0 ; dungeon_quest.c:1435      STX [RP1],R0
.org 0x1B71
    LDI16 RP0,0xF21A ; dungeon_quest.c:1437      LDI16 RP0,0xF21A
.org 0x1B75
    PUSH16 RP0 ; dungeon_quest.c:1438      PUSH16 RP0
.org 0x1B77
    LDI16 RP0,0x0000 ; dungeon_quest.c:1439      LDI16 RP0,0x0000
.org 0x1B7B
    LDI R1,0x00 ; dungeon_quest.c:1440      LDI R1,0
.org 0x1B7E
    POP16 RP1 ; dungeon_quest.c:1441      POP16 RP1
.org 0x1B80
    STX [RP1],R0 ; dungeon_quest.c:1442      STX [RP1],R0
.org 0x1B82
    LDI16 RP0,0xF21B ; dungeon_quest.c:1443      LDI16 RP0,0xF21B
.org 0x1B86
    PUSH16 RP0 ; dungeon_quest.c:1444      PUSH16 RP0
.org 0x1B88
    LDI16 RP0,0x000C ; dungeon_quest.c:1445      LDI16 RP0,0x000C
.org 0x1B8C
    LDI R1,0x00 ; dungeon_quest.c:1446      LDI R1,0
.org 0x1B8F
    POP16 RP1 ; dungeon_quest.c:1447      POP16 RP1
.org 0x1B91
    STX [RP1],R0 ; dungeon_quest.c:1448      STX [RP1],R0
.org 0x1B93
    LDI16 RP0,0xF21C ; dungeon_quest.c:1449      LDI16 RP0,0xF21C
.org 0x1B97
    PUSH16 RP0 ; dungeon_quest.c:1450      PUSH16 RP0
.org 0x1B99
    LDI16 RP0,0x001E ; dungeon_quest.c:1451      LDI16 RP0,0x001E
.org 0x1B9D
    LDI R1,0x00 ; dungeon_quest.c:1452      LDI R1,0
.org 0x1BA0
    POP16 RP1 ; dungeon_quest.c:1453      POP16 RP1
.org 0x1BA2
    STX [RP1],R0 ; dungeon_quest.c:1454      STX [RP1],R0
.org 0x1BA4
    LDI16 RP0,0xF21D ; dungeon_quest.c:1455      LDI16 RP0,0xF21D
.org 0x1BA8
    PUSH16 RP0 ; dungeon_quest.c:1456      PUSH16 RP0
.org 0x1BAA
    LDI16 RP0,0x0004 ; dungeon_quest.c:1457      LDI16 RP0,0x0004
.org 0x1BAE
    LDI R1,0x00 ; dungeon_quest.c:1458      LDI R1,0
.org 0x1BB1
    POP16 RP1 ; dungeon_quest.c:1459      POP16 RP1
.org 0x1BB3
    STX [RP1],R0 ; dungeon_quest.c:1460      STX [RP1],R0
.org 0x1BB5
    LDI16 RP0,0xF21E ; dungeon_quest.c:1462      LDI16 RP0,0xF21E
.org 0x1BB9
    PUSH16 RP0 ; dungeon_quest.c:1463      PUSH16 RP0
.org 0x1BBB
    LDI16 RP0,0x00FF ; dungeon_quest.c:1464      LDI16 RP0,0x00FF
.org 0x1BBF
    LDI R1,0x00 ; dungeon_quest.c:1465      LDI R1,0
.org 0x1BC2
    POP16 RP1 ; dungeon_quest.c:1466      POP16 RP1
.org 0x1BC4
    STX [RP1],R0 ; dungeon_quest.c:1467      STX [RP1],R0
.org 0x1BC6
    LDI16 RP0,0xF21F ; dungeon_quest.c:1468      LDI16 RP0,0xF21F
.org 0x1BCA
    PUSH16 RP0 ; dungeon_quest.c:1469      PUSH16 RP0
.org 0x1BCC
    LDI16 RP0,0x0001 ; dungeon_quest.c:1470      LDI16 RP0,0x0001
.org 0x1BD0
    LDI R1,0x00 ; dungeon_quest.c:1471      LDI R1,0
.org 0x1BD3
    POP16 RP1 ; dungeon_quest.c:1472      POP16 RP1
.org 0x1BD5
    STX [RP1],R0 ; dungeon_quest.c:1473      STX [RP1],R0
.org 0x1BD7
    LDI16 RP0,0xF220 ; dungeon_quest.c:1474      LDI16 RP0,0xF220
.org 0x1BDB
    PUSH16 RP0 ; dungeon_quest.c:1475      PUSH16 RP0
.org 0x1BDD
    LDI16 RP0,0x0012 ; dungeon_quest.c:1476      LDI16 RP0,0x0012
.org 0x1BE1
    LDI R1,0x00 ; dungeon_quest.c:1477      LDI R1,0
.org 0x1BE4
    POP16 RP1 ; dungeon_quest.c:1478      POP16 RP1
.org 0x1BE6
    STX [RP1],R0 ; dungeon_quest.c:1479      STX [RP1],R0
.org 0x1BE8
    LDI16 RP0,0xF221 ; dungeon_quest.c:1480      LDI16 RP0,0xF221
.org 0x1BEC
    PUSH16 RP0 ; dungeon_quest.c:1481      PUSH16 RP0
.org 0x1BEE
    LDI16 RP0,0x0078 ; dungeon_quest.c:1482      LDI16 RP0,0x0078
.org 0x1BF2
    LDI R1,0x00 ; dungeon_quest.c:1483      LDI R1,0
.org 0x1BF5
    POP16 RP1 ; dungeon_quest.c:1484      POP16 RP1
.org 0x1BF7
    STX [RP1],R0 ; dungeon_quest.c:1485      STX [RP1],R0
.org 0x1BF9
    LDI16 RP0,0xF222 ; dungeon_quest.c:1486      LDI16 RP0,0xF222
.org 0x1BFD
    PUSH16 RP0 ; dungeon_quest.c:1487      PUSH16 RP0
.org 0x1BFF
    LDI16 RP0,0x0005 ; dungeon_quest.c:1488      LDI16 RP0,0x0005
.org 0x1C03
    LDI R1,0x00 ; dungeon_quest.c:1489      LDI R1,0
.org 0x1C06
    POP16 RP1 ; dungeon_quest.c:1490      POP16 RP1
.org 0x1C08
    STX [RP1],R0 ; dungeon_quest.c:1491      STX [RP1],R0
.org 0x1C0A
    LDI16 RP0,0x0000 ; dungeon_quest.c:1493      LDI16 RP0,0
.org 0x1C0E
    LDI16 RP1,0x0008 ; dungeon_quest.c:1495      LDI16 RP1,8
.org 0x1C12
    ADD16 RP3,RP1 ; dungeon_quest.c:1496      ADD16 RP3,RP1
.org 0x1C14
    RET ; dungeon_quest.c:1497      RET
.org 0x1C15
    LDI16 RP1,0x000A ; dungeon_quest.c:1501      LDI16 RP1,10
.org 0x1C19
    SUB16 RP3,RP1 ; dungeon_quest.c:1502      SUB16 RP3,RP1
.org 0x1C1B
    LDI16 RP1,0xA000 ; dungeon_quest.c:1503      LDI16 RP1,0xA000
.org 0x1C1F
    CMP16 RP3,RP1 ; dungeon_quest.c:1504      CMP16 RP3,RP1
.org 0x1C21
    BHS +3 ; dungeon_quest.c:1505      BHS +3
.org 0x1C23
    JMP 0x46FA ; dungeon_quest.c:1506      JMP __frame_fault
.org 0x1C26
    LDS16 RP0,[SP+4] ; dungeon_quest.c:1507      LDS16 RP0,[SP+4]
.org 0x1C29
    STXI [RP3+0],R0 ; dungeon_quest.c:1508      STXI [RP3+0],R0
.org 0x1C2C
    LDS16 RP0,[SP+2] ; dungeon_quest.c:1509      LDS16 RP0,[SP+2]
.org 0x1C2F
    STXI [RP3+1],R0 ; dungeon_quest.c:1510      STXI [RP3+1],R0
.org 0x1C32
    LDXI R0,[RP3+1] ; dungeon_quest.c:1513      LDXI R0,[RP3+1]
.org 0x1C35
    LDI R1,0x00 ; dungeon_quest.c:1514      LDI R1,0
.org 0x1C38
    MOV16 RP1,RP0 ; dungeon_quest.c:1515      MOV16 RP1,RP0
.org 0x1C3A
    ADD16 RP0,RP0 ; dungeon_quest.c:1516      ADD16 RP0,RP0
.org 0x1C3C
    ADD16 RP0,RP1 ; dungeon_quest.c:1517      ADD16 RP0,RP1
.org 0x1C3E
    LDI R1,0x00 ; dungeon_quest.c:1518      LDI R1,0
.org 0x1C41
    LDI R1,0x00 ; dungeon_quest.c:1519      LDI R1,0
.org 0x1C44
    STXI [RP3+2],R0 ; dungeon_quest.c:1520      STXI [RP3+2],R0
.org 0x1C47
    LDI16 RP0,0xF202 ; dungeon_quest.c:1522      LDI16 RP0,0xF202
.org 0x1C4B
    PUSH16 RP0 ; dungeon_quest.c:1523      PUSH16 RP0
.org 0x1C4D
    LDXI R0,[RP3+0] ; dungeon_quest.c:1524      LDXI R0,[RP3+0]
.org 0x1C50
    LDI R1,0x00 ; dungeon_quest.c:1525      LDI R1,0
.org 0x1C53
    LDI R1,0x00 ; dungeon_quest.c:1526      LDI R1,0
.org 0x1C56
    POP16 RP1 ; dungeon_quest.c:1527      POP16 RP1
.org 0x1C58
    STX [RP1],R0 ; dungeon_quest.c:1528      STX [RP1],R0
.org 0x1C5A
    LDXI R0,[RP3+1] ; dungeon_quest.c:1530      LDXI R0,[RP3+1]
.org 0x1C5D
    LDI R1,0x00 ; dungeon_quest.c:1531      LDI R1,0
.org 0x1C60
    OR R0,R1 ; dungeon_quest.c:1532      OR R0,R1
.org 0x1C62
    LDI16 RP0,0x0000 ; dungeon_quest.c:1533      LDI16 RP0,0
.org 0x1C66
    BNE +2 ; dungeon_quest.c:1534      BNE +2
.org 0x1C68
    INC16 RP0 ; dungeon_quest.c:1535      INC16 RP0
.org 0x1C6A
    OR R0,R1 ; dungeon_quest.c:1536      OR R0,R1
.org 0x1C6C
    BEQ +24 ; dungeon_quest.c:1537      BEQ L_149
.org 0x1C6E
    LDI16 RP0,0xF213 ; dungeon_quest.c:1539      LDI16 RP0,0xF213
.org 0x1C72
    PUSH16 RP0 ; dungeon_quest.c:1540      PUSH16 RP0
.org 0x1C74
    LDI16 RP0,0x0004 ; dungeon_quest.c:1541      LDI16 RP0,0x0004
.org 0x1C78
    LDI R1,0x00 ; dungeon_quest.c:1542      LDI R1,0
.org 0x1C7B
    POP16 RP1 ; dungeon_quest.c:1543      POP16 RP1
.org 0x1C7D
    STX [RP1],R0 ; dungeon_quest.c:1544      STX [RP1],R0
.org 0x1C7F
    LDI16 RP0,0x0000 ; dungeon_quest.c:1545      LDI16 RP0,0
.org 0x1C83
    JMP 0x1D07 ; dungeon_quest.c:1546      JMP L_145
.org 0x1C86
    LDI16 RP0,0xF210 ; dungeon_quest.c:1550      LDI16 RP0,0xF210
.org 0x1C8A
    PUSH16 RP0 ; dungeon_quest.c:1551      PUSH16 RP0
.org 0x1C8C
    LDI16 RP0,0x822C ; dungeon_quest.c:1552      LDI16 RP0,c_6E6F746573
.org 0x1C90
    LDXI R2,[RP3+2] ; dungeon_quest.c:1553      LDXI R2,[RP3+2]
.org 0x1C93
    LDI R3,0x00 ; dungeon_quest.c:1554      LDI R3,0
.org 0x1C96
    ADD16 RP0,RP1 ; dungeon_quest.c:1555      ADD16 RP0,RP1
.org 0x1C98
    LDX R0,[RP0] ; dungeon_quest.c:1556      LDX R0,[RP0]
.org 0x1C9A
    LDI R1,0x00 ; dungeon_quest.c:1557      LDI R1,0
.org 0x1C9D
    LDI R1,0x00 ; dungeon_quest.c:1558      LDI R1,0
.org 0x1CA0
    POP16 RP1 ; dungeon_quest.c:1559      POP16 RP1
.org 0x1CA2
    STX [RP1],R0 ; dungeon_quest.c:1560      STX [RP1],R0
.org 0x1CA4
    LDI16 RP0,0xF211 ; dungeon_quest.c:1561      LDI16 RP0,0xF211
.org 0x1CA8
    PUSH16 RP0 ; dungeon_quest.c:1562      PUSH16 RP0
.org 0x1CAA
    LDI16 RP0,0x822C ; dungeon_quest.c:1563      LDI16 RP0,c_6E6F746573
.org 0x1CAE
    PUSH16 RP0 ; dungeon_quest.c:1564      PUSH16 RP0
.org 0x1CB0
    LDXI R0,[RP3+2] ; dungeon_quest.c:1565      LDXI R0,[RP3+2]
.org 0x1CB3
    LDI R1,0x00 ; dungeon_quest.c:1566      LDI R1,0
.org 0x1CB6
    INC16 RP0 ; dungeon_quest.c:1567      INC16 RP0
.org 0x1CB8
    MOV16 RP1,RP0 ; dungeon_quest.c:1568      MOV16 RP1,RP0
.org 0x1CBA
    POP16 RP0 ; dungeon_quest.c:1569      POP16 RP0
.org 0x1CBC
    ADD16 RP0,RP1 ; dungeon_quest.c:1570      ADD16 RP0,RP1
.org 0x1CBE
    LDX R0,[RP0] ; dungeon_quest.c:1571      LDX R0,[RP0]
.org 0x1CC0
    LDI R1,0x00 ; dungeon_quest.c:1572      LDI R1,0
.org 0x1CC3
    LDI R1,0x00 ; dungeon_quest.c:1573      LDI R1,0
.org 0x1CC6
    POP16 RP1 ; dungeon_quest.c:1574      POP16 RP1
.org 0x1CC8
    STX [RP1],R0 ; dungeon_quest.c:1575      STX [RP1],R0
.org 0x1CCA
    LDI16 RP0,0xF212 ; dungeon_quest.c:1576      LDI16 RP0,0xF212
.org 0x1CCE
    PUSH16 RP0 ; dungeon_quest.c:1577      PUSH16 RP0
.org 0x1CD0
    LDI16 RP0,0x822C ; dungeon_quest.c:1578      LDI16 RP0,c_6E6F746573
.org 0x1CD4
    PUSH16 RP0 ; dungeon_quest.c:1579      PUSH16 RP0
.org 0x1CD6
    LDXI R0,[RP3+2] ; dungeon_quest.c:1580      LDXI R0,[RP3+2]
.org 0x1CD9
    LDI R1,0x00 ; dungeon_quest.c:1581      LDI R1,0
.org 0x1CDC
    INC16 RP0 ; dungeon_quest.c:1582      INC16 RP0
.org 0x1CDE
    INC16 RP0 ; dungeon_quest.c:1583      INC16 RP0
.org 0x1CE0
    MOV16 RP1,RP0 ; dungeon_quest.c:1584      MOV16 RP1,RP0
.org 0x1CE2
    POP16 RP0 ; dungeon_quest.c:1585      POP16 RP0
.org 0x1CE4
    ADD16 RP0,RP1 ; dungeon_quest.c:1586      ADD16 RP0,RP1
.org 0x1CE6
    LDX R0,[RP0] ; dungeon_quest.c:1587      LDX R0,[RP0]
.org 0x1CE8
    LDI R1,0x00 ; dungeon_quest.c:1588      LDI R1,0
.org 0x1CEB
    LDI R1,0x00 ; dungeon_quest.c:1589      LDI R1,0
.org 0x1CEE
    POP16 RP1 ; dungeon_quest.c:1590      POP16 RP1
.org 0x1CF0
    STX [RP1],R0 ; dungeon_quest.c:1591      STX [RP1],R0
.org 0x1CF2
    LDI16 RP0,0xF213 ; dungeon_quest.c:1592      LDI16 RP0,0xF213
.org 0x1CF6
    PUSH16 RP0 ; dungeon_quest.c:1593      PUSH16 RP0
.org 0x1CF8
    LDI16 RP0,0x0003 ; dungeon_quest.c:1594      LDI16 RP0,0x0003
.org 0x1CFC
    LDI R1,0x00 ; dungeon_quest.c:1595      LDI R1,0
.org 0x1CFF
    POP16 RP1 ; dungeon_quest.c:1596      POP16 RP1
.org 0x1D01
    STX [RP1],R0 ; dungeon_quest.c:1597      STX [RP1],R0
.org 0x1D03
    LDI16 RP0,0x0000 ; dungeon_quest.c:1599      LDI16 RP0,0
.org 0x1D07
    LDI16 RP1,0x000A ; dungeon_quest.c:1601      LDI16 RP1,10
.org 0x1D0B
    ADD16 RP3,RP1 ; dungeon_quest.c:1602      ADD16 RP3,RP1
.org 0x1D0D
    RET ; dungeon_quest.c:1603      RET
.org 0x1D0E
    LDI16 RP1,0x000A ; dungeon_quest.c:1607      LDI16 RP1,10
.org 0x1D12
    SUB16 RP3,RP1 ; dungeon_quest.c:1608      SUB16 RP3,RP1
.org 0x1D14
    LDI16 RP1,0xA000 ; dungeon_quest.c:1609      LDI16 RP1,0xA000
.org 0x1D18
    CMP16 RP3,RP1 ; dungeon_quest.c:1610      CMP16 RP3,RP1
.org 0x1D1A
    BHS +3 ; dungeon_quest.c:1611      BHS +3
.org 0x1D1C
    JMP 0x46FA ; dungeon_quest.c:1612      JMP __frame_fault
.org 0x1D1F
    LD R0,[0x8F2A] ; dungeon_quest.c:1614      LD R0,[c_62656174]
.org 0x1D23
    LDI R1,0x00 ; dungeon_quest.c:1615      LDI R1,0
.org 0x1D26
    OR R0,R1 ; dungeon_quest.c:1616      OR R0,R1
.org 0x1D28
    BEQ +23 ; dungeon_quest.c:1617      BEQ L_155
.org 0x1D2A
    LD R0,[0x8F2A] ; dungeon_quest.c:1619      LD R0,[c_62656174]
.org 0x1D2E
    LDI R1,0x00 ; dungeon_quest.c:1620      LDI R1,0
.org 0x1D31
    DEC16 RP0 ; dungeon_quest.c:1621      DEC16 RP0
.org 0x1D33
    LDI R1,0x00 ; dungeon_quest.c:1622      LDI R1,0
.org 0x1D36
    ST [0x8F2A],R0 ; dungeon_quest.c:1623      ST [c_62656174+0],R0
.org 0x1D3A
    LDI16 RP0,0x0000 ; dungeon_quest.c:1624      LDI16 RP0,0
.org 0x1D3E
    JMP 0x1DDA ; dungeon_quest.c:1625      JMP L_152
.org 0x1D41
    LDI16 RP0,0x000D ; dungeon_quest.c:1628      LDI16 RP0,0x000D
.org 0x1D45
    LDI R1,0x00 ; dungeon_quest.c:1629      LDI R1,0
.org 0x1D48
    ST [0x8F2A],R0 ; dungeon_quest.c:1630      ST [c_62656174+0],R0
.org 0x1D4C
    LDI16 RP0,0x0000 ; dungeon_quest.c:1631      LDI16 RP0,0x0000
.org 0x1D50
    LDI R1,0x00 ; dungeon_quest.c:1632      LDI R1,0
.org 0x1D53
    PUSH16 RP0 ; dungeon_quest.c:1633      PUSH16 RP0
.org 0x1D55
    LDI16 RP0,0x827C ; dungeon_quest.c:1634      LDI16 RP0,c_6D656C6F6479
.org 0x1D59
    LD R2,[0x8F2B] ; dungeon_quest.c:1635      LD R2,[c_6D69]
.org 0x1D5D
    LDI R3,0x00 ; dungeon_quest.c:1636      LDI R3,0
.org 0x1D60
    ADD16 RP0,RP1 ; dungeon_quest.c:1637      ADD16 RP0,RP1
.org 0x1D62
    LDX R0,[RP0] ; dungeon_quest.c:1638      LDX R0,[RP0]
.org 0x1D64
    LDI R1,0x00 ; dungeon_quest.c:1639      LDI R1,0
.org 0x1D67
    LDI R1,0x00 ; dungeon_quest.c:1640      LDI R1,0
.org 0x1D6A
    PUSH16 RP0 ; dungeon_quest.c:1641      PUSH16 RP0
.org 0x1D6C
    CALL 0x1C15 ; dungeon_quest.c:1642      CALL c_736F756E64
.org 0x1D6F
    ADJSP +4 ; dungeon_quest.c:1643      ADJSP +4
.org 0x1D71
    LD R0,[0x8F2B] ; dungeon_quest.c:1644      LD R0,[c_6D69]
.org 0x1D75
    LDI R1,0x00 ; dungeon_quest.c:1645      LDI R1,0
.org 0x1D78
    ANDI R0,0x03 ; dungeon_quest.c:1646      ANDI R0,3
.org 0x1D7B
    LDI R1,0x00 ; dungeon_quest.c:1647      LDI R1,0
.org 0x1D7E
    OR R0,R1 ; dungeon_quest.c:1648      OR R0,R1
.org 0x1D80
    LDI16 RP0,0x0000 ; dungeon_quest.c:1649      LDI16 RP0,0
.org 0x1D84
    BNE +2 ; dungeon_quest.c:1650      BNE +2
.org 0x1D86
    INC16 RP0 ; dungeon_quest.c:1651      INC16 RP0
.org 0x1D88
    OR R0,R1 ; dungeon_quest.c:1652      OR R0,R1
.org 0x1D8A
    BEQ +49 ; dungeon_quest.c:1653      BEQ L_158
.org 0x1D8C
    LDI16 RP0,0x0001 ; dungeon_quest.c:1655      LDI16 RP0,0x0001
.org 0x1D90
    LDI R1,0x00 ; dungeon_quest.c:1656      LDI R1,0
.org 0x1D93
    PUSH16 RP0 ; dungeon_quest.c:1657      PUSH16 RP0
.org 0x1D95
    LDI16 RP0,0x0001 ; dungeon_quest.c:1658      LDI16 RP0,0x0001
.org 0x1D99
    PUSH16 RP0 ; dungeon_quest.c:1659      PUSH16 RP0
.org 0x1D9B
    LD R0,[0x8F2B] ; dungeon_quest.c:1660      LD R0,[c_6D69]
.org 0x1D9F
    LDI R1,0x00 ; dungeon_quest.c:1661      LDI R1,0
.org 0x1DA2
    SAR R1 ; dungeon_quest.c:1662      SAR R1
.org 0x1DA4
    RCR R0 ; dungeon_quest.c:1663      RCR R0
.org 0x1DA6
    SAR R1 ; dungeon_quest.c:1664      SAR R1
.org 0x1DA8
    RCR R0 ; dungeon_quest.c:1665      RCR R0
.org 0x1DAA
    MOV16 RP1,RP0 ; dungeon_quest.c:1666      MOV16 RP1,RP0
.org 0x1DAC
    POP16 RP0 ; dungeon_quest.c:1667      POP16 RP0
.org 0x1DAE
    ADD16 RP0,RP1 ; dungeon_quest.c:1668      ADD16 RP0,RP1
.org 0x1DB0
    LDI R1,0x00 ; dungeon_quest.c:1669      LDI R1,0
.org 0x1DB3
    LDI R1,0x00 ; dungeon_quest.c:1670      LDI R1,0
.org 0x1DB6
    PUSH16 RP0 ; dungeon_quest.c:1671      PUSH16 RP0
.org 0x1DB8
    CALL 0x1C15 ; dungeon_quest.c:1672      CALL c_736F756E64
.org 0x1DBB
    ADJSP +4 ; dungeon_quest.c:1673      ADJSP +4
.org 0x1DBD
    LD R0,[0x8F2B] ; dungeon_quest.c:1675      LD R0,[c_6D69]
.org 0x1DC1
    LDI R1,0x00 ; dungeon_quest.c:1676      LDI R1,0
.org 0x1DC4
    INC16 RP0 ; dungeon_quest.c:1677      INC16 RP0
.org 0x1DC6
    ANDI R0,0x0F ; dungeon_quest.c:1678      ANDI R0,15
.org 0x1DC9
    LDI R1,0x00 ; dungeon_quest.c:1679      LDI R1,0
.org 0x1DCC
    LDI R1,0x00 ; dungeon_quest.c:1680      LDI R1,0
.org 0x1DCF
    LDI R1,0x00 ; dungeon_quest.c:1681      LDI R1,0
.org 0x1DD2
    ST [0x8F2B],R0 ; dungeon_quest.c:1682      ST [c_6D69+0],R0
.org 0x1DD6
    LDI16 RP0,0x0000 ; dungeon_quest.c:1684      LDI16 RP0,0
.org 0x1DDA
    LDI16 RP1,0x000A ; dungeon_quest.c:1686      LDI16 RP1,10
.org 0x1DDE
    ADD16 RP3,RP1 ; dungeon_quest.c:1687      ADD16 RP3,RP1
.org 0x1DE0
    RET ; dungeon_quest.c:1688      RET
.org 0x1DE1
    LDI16 RP1,0x0008 ; dungeon_quest.c:1692      LDI16 RP1,8
.org 0x1DE5
    SUB16 RP3,RP1 ; dungeon_quest.c:1693      SUB16 RP3,RP1
.org 0x1DE7
    LDI16 RP1,0xA000 ; dungeon_quest.c:1694      LDI16 RP1,0xA000
.org 0x1DEB
    CMP16 RP3,RP1 ; dungeon_quest.c:1695      CMP16 RP3,RP1
.org 0x1DED
    BHS +3 ; dungeon_quest.c:1696      BHS +3
.org 0x1DEF
    JMP 0x46FA ; dungeon_quest.c:1697      JMP __frame_fault
.org 0x1DF2
    LDS16 RP0,[SP+2] ; dungeon_quest.c:1698      LDS16 RP0,[SP+2]
.org 0x1DF5
    STXI [RP3+0],R0 ; dungeon_quest.c:1699      STXI [RP3+0],R0
.org 0x1DF8
    LDI16 RP0,0xF202 ; dungeon_quest.c:1701      LDI16 RP0,0xF202
.org 0x1DFC
    PUSH16 RP0 ; dungeon_quest.c:1702      PUSH16 RP0
.org 0x1DFE
    LDXI R0,[RP3+0] ; dungeon_quest.c:1703      LDXI R0,[RP3+0]
.org 0x1E01
    LDI R1,0x00 ; dungeon_quest.c:1704      LDI R1,0
.org 0x1E04
    LDI R1,0x00 ; dungeon_quest.c:1705      LDI R1,0
.org 0x1E07
    POP16 RP1 ; dungeon_quest.c:1706      POP16 RP1
.org 0x1E09
    STX [RP1],R0 ; dungeon_quest.c:1707      STX [RP1],R0
.org 0x1E0B
    LDI16 RP0,0xF213 ; dungeon_quest.c:1708      LDI16 RP0,0xF213
.org 0x1E0F
    PUSH16 RP0 ; dungeon_quest.c:1709      PUSH16 RP0
.org 0x1E11
    LDI16 RP0,0x0008 ; dungeon_quest.c:1710      LDI16 RP0,0x0008
.org 0x1E15
    LDI R1,0x00 ; dungeon_quest.c:1711      LDI R1,0
.org 0x1E18
    POP16 RP1 ; dungeon_quest.c:1712      POP16 RP1
.org 0x1E1A
    STX [RP1],R0 ; dungeon_quest.c:1713      STX [RP1],R0
.org 0x1E1C
    LDI16 RP0,0x0000 ; dungeon_quest.c:1715      LDI16 RP0,0
.org 0x1E20
    LDI16 RP1,0x0008 ; dungeon_quest.c:1717      LDI16 RP1,8
.org 0x1E24
    ADD16 RP3,RP1 ; dungeon_quest.c:1718      ADD16 RP3,RP1
.org 0x1E26
    RET ; dungeon_quest.c:1719      RET
.org 0x1E27
    LDI16 RP1,0x000A ; dungeon_quest.c:1723      LDI16 RP1,10
.org 0x1E2B
    SUB16 RP3,RP1 ; dungeon_quest.c:1724      SUB16 RP3,RP1
.org 0x1E2D
    LDI16 RP1,0xA000 ; dungeon_quest.c:1725      LDI16 RP1,0xA000
.org 0x1E31
    CMP16 RP3,RP1 ; dungeon_quest.c:1726      CMP16 RP3,RP1
.org 0x1E33
    BHS +3 ; dungeon_quest.c:1727      BHS +3
.org 0x1E35
    JMP 0x46FA ; dungeon_quest.c:1728      JMP __frame_fault
.org 0x1E38
    LDS16 RP0,[SP+2] ; dungeon_quest.c:1729      LDS16 RP0,[SP+2]
.org 0x1E3B
    STXI [RP3+0],R0 ; dungeon_quest.c:1730      STXI [RP3+0],R0
.org 0x1E3E
    LDI16 RP0,0x0002 ; dungeon_quest.c:1732      LDI16 RP0,0x0002
.org 0x1E42
    LDI R1,0x00 ; dungeon_quest.c:1733      LDI R1,0
.org 0x1E45
    PUSH16 RP0 ; dungeon_quest.c:1734      PUSH16 RP0
.org 0x1E47
    CALL 0x1DE1 ; dungeon_quest.c:1735      CALL c_6B696C6C5F766F696365
.org 0x1E4A
    ADJSP +2 ; dungeon_quest.c:1736      ADJSP +2
.org 0x1E4C
    LDI16 RP0,0x0002 ; dungeon_quest.c:1737      LDI16 RP0,0x0002
.org 0x1E50
    LDI R1,0x00 ; dungeon_quest.c:1738      LDI R1,0
.org 0x1E53
    PUSH16 RP0 ; dungeon_quest.c:1739      PUSH16 RP0
.org 0x1E55
    LDXI R0,[RP3+0] ; dungeon_quest.c:1740      LDXI R0,[RP3+0]
.org 0x1E58
    LDI R1,0x00 ; dungeon_quest.c:1741      LDI R1,0
.org 0x1E5B
    LDI R1,0x00 ; dungeon_quest.c:1742      LDI R1,0
.org 0x1E5E
    PUSH16 RP0 ; dungeon_quest.c:1743      PUSH16 RP0
.org 0x1E60
    CALL 0x1C15 ; dungeon_quest.c:1744      CALL c_736F756E64
.org 0x1E63
    ADJSP +4 ; dungeon_quest.c:1745      ADJSP +4
.org 0x1E65
    LDI16 RP0,0x0006 ; dungeon_quest.c:1746      LDI16 RP0,0x0006
.org 0x1E69
    LDI R1,0x00 ; dungeon_quest.c:1747      LDI R1,0
.org 0x1E6C
    ST [0x8F5A],R0 ; dungeon_quest.c:1748      ST [c_66785F6C656674+0],R0
.org 0x1E70
    LDI16 RP0,0x0000 ; dungeon_quest.c:1750      LDI16 RP0,0
.org 0x1E74
    LDI16 RP1,0x000A ; dungeon_quest.c:1752      LDI16 RP1,10
.org 0x1E78
    ADD16 RP3,RP1 ; dungeon_quest.c:1753      ADD16 RP3,RP1
.org 0x1E7A
    RET ; dungeon_quest.c:1754      RET
.org 0x1E7B
    LDI16 RP1,0x000A ; dungeon_quest.c:1758      LDI16 RP1,10
.org 0x1E7F
    SUB16 RP3,RP1 ; dungeon_quest.c:1759      SUB16 RP3,RP1
.org 0x1E81
    LDI16 RP1,0xA000 ; dungeon_quest.c:1760      LDI16 RP1,0xA000
.org 0x1E85
    CMP16 RP3,RP1 ; dungeon_quest.c:1761      CMP16 RP3,RP1
.org 0x1E87
    BHS +3 ; dungeon_quest.c:1762      BHS +3
.org 0x1E89
    JMP 0x46FA ; dungeon_quest.c:1763      JMP __frame_fault
.org 0x1E8C
    LD R0,[0x8F65] ; dungeon_quest.c:1767      LD R0,[c_73686F745F6C656674]
.org 0x1E90
    LDI R1,0x00 ; dungeon_quest.c:1768      LDI R1,0
.org 0x1E93
    OR R0,R1 ; dungeon_quest.c:1769      OR R0,R1
.org 0x1E95
    LDI16 RP0,0x0000 ; dungeon_quest.c:1770      LDI16 RP0,0
.org 0x1E99
    BNE +2 ; dungeon_quest.c:1771      BNE +2
.org 0x1E9B
    INC16 RP0 ; dungeon_quest.c:1772      INC16 RP0
.org 0x1E9D
    OR R0,R1 ; dungeon_quest.c:1773      OR R0,R1
.org 0x1E9F
    BEQ +7 ; dungeon_quest.c:1774      BEQ L_170
.org 0x1EA1
    LDI16 RP0,0x0000 ; dungeon_quest.c:1776      LDI16 RP0,0
.org 0x1EA5
    JMP 0x1FB1 ; dungeon_quest.c:1777      JMP L_166
.org 0x1EA8
    LDI16 RP0,0x0006 ; dungeon_quest.c:1780      LDI16 RP0,0x0006
.org 0x1EAC
    LD R2,[0x8F65] ; dungeon_quest.c:1781      LD R2,[c_73686F745F6C656674]
.org 0x1EB0
    LDI R3,0x00 ; dungeon_quest.c:1782      LDI R3,0
.org 0x1EB3
    SUB16 RP0,RP1 ; dungeon_quest.c:1783      SUB16 RP0,RP1
.org 0x1EB5
    MOV16 RP1,RP0 ; dungeon_quest.c:1784      MOV16 RP1,RP0
.org 0x1EB7
    ADD16 RP0,RP0 ; dungeon_quest.c:1785      ADD16 RP0,RP0
.org 0x1EB9
    ADD16 RP0,RP1 ; dungeon_quest.c:1786      ADD16 RP0,RP1
.org 0x1EBB
    LDI R1,0x00 ; dungeon_quest.c:1787      LDI R1,0
.org 0x1EBE
    LDI R1,0x00 ; dungeon_quest.c:1788      LDI R1,0
.org 0x1EC1
    STXI [RP3+0],R0 ; dungeon_quest.c:1789      STXI [RP3+0],R0
.org 0x1EC4
    LDI16 RP0,0xF202 ; dungeon_quest.c:1791      LDI16 RP0,0xF202
.org 0x1EC8
    PUSH16 RP0 ; dungeon_quest.c:1792      PUSH16 RP0
.org 0x1ECA
    LDI16 RP0,0x0006 ; dungeon_quest.c:1793      LDI16 RP0,0x0006
.org 0x1ECE
    LDI R1,0x00 ; dungeon_quest.c:1794      LDI R1,0
.org 0x1ED1
    POP16 RP1 ; dungeon_quest.c:1795      POP16 RP1
.org 0x1ED3
    STX [RP1],R0 ; dungeon_quest.c:1796      STX [RP1],R0
.org 0x1ED5
    LDI16 RP0,0xF210 ; dungeon_quest.c:1798      LDI16 RP0,0xF210
.org 0x1ED9
    PUSH16 RP0 ; dungeon_quest.c:1799      PUSH16 RP0
.org 0x1EDB
    LDI16 RP0,0x8F68 ; dungeon_quest.c:1800      LDI16 RP0,c_73686F745F7069746368
.org 0x1EDF
    LDXI R2,[RP3+0] ; dungeon_quest.c:1801      LDXI R2,[RP3+0]
.org 0x1EE2
    LDI R3,0x00 ; dungeon_quest.c:1802      LDI R3,0
.org 0x1EE5
    ADD16 RP0,RP1 ; dungeon_quest.c:1803      ADD16 RP0,RP1
.org 0x1EE7
    LDX R0,[RP0] ; dungeon_quest.c:1804      LDX R0,[RP0]
.org 0x1EE9
    LDI R1,0x00 ; dungeon_quest.c:1805      LDI R1,0
.org 0x1EEC
    LDI R1,0x00 ; dungeon_quest.c:1806      LDI R1,0
.org 0x1EEF
    POP16 RP1 ; dungeon_quest.c:1807      POP16 RP1
.org 0x1EF1
    STX [RP1],R0 ; dungeon_quest.c:1808      STX [RP1],R0
.org 0x1EF3
    LDI16 RP0,0xF211 ; dungeon_quest.c:1810      LDI16 RP0,0xF211
.org 0x1EF7
    PUSH16 RP0 ; dungeon_quest.c:1811      PUSH16 RP0
.org 0x1EF9
    LDI16 RP0,0x8F68 ; dungeon_quest.c:1812      LDI16 RP0,c_73686F745F7069746368
.org 0x1EFD
    PUSH16 RP0 ; dungeon_quest.c:1813      PUSH16 RP0
.org 0x1EFF
    LDXI R0,[RP3+0] ; dungeon_quest.c:1814      LDXI R0,[RP3+0]
.org 0x1F02
    LDI R1,0x00 ; dungeon_quest.c:1815      LDI R1,0
.org 0x1F05
    INC16 RP0 ; dungeon_quest.c:1816      INC16 RP0
.org 0x1F07
    MOV16 RP1,RP0 ; dungeon_quest.c:1817      MOV16 RP1,RP0
.org 0x1F09
    POP16 RP0 ; dungeon_quest.c:1818      POP16 RP0
.org 0x1F0B
    ADD16 RP0,RP1 ; dungeon_quest.c:1819      ADD16 RP0,RP1
.org 0x1F0D
    LDX R0,[RP0] ; dungeon_quest.c:1820      LDX R0,[RP0]
.org 0x1F0F
    LDI R1,0x00 ; dungeon_quest.c:1821      LDI R1,0
.org 0x1F12
    LDI R1,0x00 ; dungeon_quest.c:1822      LDI R1,0
.org 0x1F15
    POP16 RP1 ; dungeon_quest.c:1823      POP16 RP1
.org 0x1F17
    STX [RP1],R0 ; dungeon_quest.c:1824      STX [RP1],R0
.org 0x1F19
    LDI16 RP0,0xF212 ; dungeon_quest.c:1826      LDI16 RP0,0xF212
.org 0x1F1D
    PUSH16 RP0 ; dungeon_quest.c:1827      PUSH16 RP0
.org 0x1F1F
    LDI16 RP0,0x8F68 ; dungeon_quest.c:1828      LDI16 RP0,c_73686F745F7069746368
.org 0x1F23
    PUSH16 RP0 ; dungeon_quest.c:1829      PUSH16 RP0
.org 0x1F25
    LDXI R0,[RP3+0] ; dungeon_quest.c:1830      LDXI R0,[RP3+0]
.org 0x1F28
    LDI R1,0x00 ; dungeon_quest.c:1831      LDI R1,0
.org 0x1F2B
    INC16 RP0 ; dungeon_quest.c:1832      INC16 RP0
.org 0x1F2D
    INC16 RP0 ; dungeon_quest.c:1833      INC16 RP0
.org 0x1F2F
    MOV16 RP1,RP0 ; dungeon_quest.c:1834      MOV16 RP1,RP0
.org 0x1F31
    POP16 RP0 ; dungeon_quest.c:1835      POP16 RP0
.org 0x1F33
    ADD16 RP0,RP1 ; dungeon_quest.c:1836      ADD16 RP0,RP1
.org 0x1F35
    LDX R0,[RP0] ; dungeon_quest.c:1837      LDX R0,[RP0]
.org 0x1F37
    LDI R1,0x00 ; dungeon_quest.c:1838      LDI R1,0
.org 0x1F3A
    LDI R1,0x00 ; dungeon_quest.c:1839      LDI R1,0
.org 0x1F3D
    POP16 RP1 ; dungeon_quest.c:1840      POP16 RP1
.org 0x1F3F
    STX [RP1],R0 ; dungeon_quest.c:1841      STX [RP1],R0
.org 0x1F41
    LDI16 RP0,0xF215 ; dungeon_quest.c:1843      LDI16 RP0,0xF215
.org 0x1F45
    PUSH16 RP0 ; dungeon_quest.c:1844      PUSH16 RP0
.org 0x1F47
    LD R0,[0x8F65] ; dungeon_quest.c:1845      LD R0,[c_73686F745F6C656674]
.org 0x1F4B
    LDI R1,0x00 ; dungeon_quest.c:1846      LDI R1,0
.org 0x1F4E
    LDI16 RP1,0x0019 ; dungeon_quest.c:1847      LDI16 RP1,0x0019
.org 0x1F52
    CALL 0x46FD ; dungeon_quest.c:1848      CALL __mul
.org 0x1F55
    LDI R1,0x00 ; dungeon_quest.c:1849      LDI R1,0
.org 0x1F58
    LDI R1,0x00 ; dungeon_quest.c:1850      LDI R1,0
.org 0x1F5B
    POP16 RP1 ; dungeon_quest.c:1851      POP16 RP1
.org 0x1F5D
    STX [RP1],R0 ; dungeon_quest.c:1852      STX [RP1],R0
.org 0x1F5F
    LDI16 RP0,0xF218 ; dungeon_quest.c:1854      LDI16 RP0,0xF218
.org 0x1F63
    PUSH16 RP0 ; dungeon_quest.c:1855      PUSH16 RP0
.org 0x1F65
    LD R0,[0x8F65] ; dungeon_quest.c:1856      LD R0,[c_73686F745F6C656674]
.org 0x1F69
    LDI R1,0x00 ; dungeon_quest.c:1857      LDI R1,0
.org 0x1F6C
    LDI16 RP1,0x0018 ; dungeon_quest.c:1858      LDI16 RP1,0x0018
.org 0x1F70
    CALL 0x46FD ; dungeon_quest.c:1859      CALL __mul
.org 0x1F73
    LDI R1,0x00 ; dungeon_quest.c:1860      LDI R1,0
.org 0x1F76
    LDI R1,0x00 ; dungeon_quest.c:1861      LDI R1,0
.org 0x1F79
    POP16 RP1 ; dungeon_quest.c:1862      POP16 RP1
.org 0x1F7B
    STX [RP1],R0 ; dungeon_quest.c:1863      STX [RP1],R0
.org 0x1F7D
    LD R0,[0x8F65] ; dungeon_quest.c:1865      LD R0,[c_73686F745F6C656674]
.org 0x1F81
    LDI R1,0x00 ; dungeon_quest.c:1866      LDI R1,0
.org 0x1F84
    LDI16 RP1,0x0006 ; dungeon_quest.c:1867      LDI16 RP1,0x0006
.org 0x1F88
    CMP16 RP0,RP1 ; dungeon_quest.c:1868      CMP16 RP0,RP1
.org 0x1F8A
    BNE +17 ; dungeon_quest.c:1869      BNE L_172
.org 0x1F8C
    LDI16 RP0,0xF213 ; dungeon_quest.c:1871      LDI16 RP0,0xF213
.org 0x1F90
    PUSH16 RP0 ; dungeon_quest.c:1872      PUSH16 RP0
.org 0x1F92
    LDI16 RP0,0x0003 ; dungeon_quest.c:1873      LDI16 RP0,0x0003
.org 0x1F96
    LDI R1,0x00 ; dungeon_quest.c:1874      LDI R1,0
.org 0x1F99
    POP16 RP1 ; dungeon_quest.c:1875      POP16 RP1
.org 0x1F9B
    STX [RP1],R0 ; dungeon_quest.c:1876      STX [RP1],R0
.org 0x1F9D
    LD R0,[0x8F65] ; dungeon_quest.c:1879      LD R0,[c_73686F745F6C656674]
.org 0x1FA1
    LDI R1,0x00 ; dungeon_quest.c:1880      LDI R1,0
.org 0x1FA4
    DEC16 RP0 ; dungeon_quest.c:1881      DEC16 RP0
.org 0x1FA6
    LDI R1,0x00 ; dungeon_quest.c:1882      LDI R1,0
.org 0x1FA9
    ST [0x8F65],R0 ; dungeon_quest.c:1883      ST [c_73686F745F6C656674+0],R0
.org 0x1FAD
    LDI16 RP0,0x0000 ; dungeon_quest.c:1885      LDI16 RP0,0
.org 0x1FB1
    LDI16 RP1,0x000A ; dungeon_quest.c:1887      LDI16 RP1,10
.org 0x1FB5
    ADD16 RP3,RP1 ; dungeon_quest.c:1888      ADD16 RP3,RP1
.org 0x1FB7
    RET ; dungeon_quest.c:1889      RET
.org 0x1FB8
    LDI16 RP1,0x0008 ; dungeon_quest.c:1893      LDI16 RP1,8
.org 0x1FBC
    SUB16 RP3,RP1 ; dungeon_quest.c:1894      SUB16 RP3,RP1
.org 0x1FBE
    LDI16 RP1,0xA000 ; dungeon_quest.c:1895      LDI16 RP1,0xA000
.org 0x1FC2
    CMP16 RP3,RP1 ; dungeon_quest.c:1896      CMP16 RP3,RP1
.org 0x1FC4
    BHS +3 ; dungeon_quest.c:1897      BHS +3
.org 0x1FC6
    JMP 0x46FA ; dungeon_quest.c:1898      JMP __frame_fault
.org 0x1FC9
    LDI16 RP0,0x0006 ; dungeon_quest.c:1900      LDI16 RP0,0x0006
.org 0x1FCD
    LDI R1,0x00 ; dungeon_quest.c:1901      LDI R1,0
.org 0x1FD0
    PUSH16 RP0 ; dungeon_quest.c:1902      PUSH16 RP0
.org 0x1FD2
    CALL 0x1DE1 ; dungeon_quest.c:1903      CALL c_6B696C6C5F766F696365
.org 0x1FD5
    ADJSP +2 ; dungeon_quest.c:1904      ADJSP +2
.org 0x1FD7
    LDI16 RP0,0x0006 ; dungeon_quest.c:1905      LDI16 RP0,0x0006
.org 0x1FDB
    LDI R1,0x00 ; dungeon_quest.c:1906      LDI R1,0
.org 0x1FDE
    ST [0x8F65],R0 ; dungeon_quest.c:1907      ST [c_73686F745F6C656674+0],R0
.org 0x1FE2
    CALL 0x1E7B ; dungeon_quest.c:1908      CALL c_73686F745F757064617465
.org 0x1FE5
    LDI16 RP0,0x0000 ; dungeon_quest.c:1910      LDI16 RP0,0
.org 0x1FE9
    LDI16 RP1,0x0008 ; dungeon_quest.c:1912      LDI16 RP1,8
.org 0x1FED
    ADD16 RP3,RP1 ; dungeon_quest.c:1913      ADD16 RP3,RP1
.org 0x1FEF
    RET ; dungeon_quest.c:1914      RET
.org 0x1FF0
    LDI16 RP1,0x0008 ; dungeon_quest.c:1918      LDI16 RP1,8
.org 0x1FF4
    SUB16 RP3,RP1 ; dungeon_quest.c:1919      SUB16 RP3,RP1
.org 0x1FF6
    LDI16 RP1,0xA000 ; dungeon_quest.c:1920      LDI16 RP1,0xA000
.org 0x1FFA
    CMP16 RP3,RP1 ; dungeon_quest.c:1921      CMP16 RP3,RP1
.org 0x1FFC
    BHS +3 ; dungeon_quest.c:1922      BHS +3
.org 0x1FFE
    JMP 0x46FA ; dungeon_quest.c:1923      JMP __frame_fault
.org 0x2001
    LDI16 RP0,0x0000 ; dungeon_quest.c:1926      LDI16 RP0,0x0000
.org 0x2005
    LDI R1,0x00 ; dungeon_quest.c:1927      LDI R1,0
.org 0x2008
    STXI [RP3+0],R0 ; dungeon_quest.c:1928      STXI [RP3+0],R0
.org 0x200B
    JR +30 ; dungeon_quest.c:1929      JR L_185
.org 0x200D
    LDXI R0,[RP3+0] ; dungeon_quest.c:1931      LDXI R0,[RP3+0]
.org 0x2010
    LDI R1,0x00 ; dungeon_quest.c:1932      LDI R1,0
.org 0x2013
    LDI R1,0x00 ; dungeon_quest.c:1933      LDI R1,0
.org 0x2016
    PUSH16 RP0 ; dungeon_quest.c:1934      PUSH16 RP0
.org 0x2018
    CALL 0x1DE1 ; dungeon_quest.c:1935      CALL c_6B696C6C5F766F696365
.org 0x201B
    ADJSP +2 ; dungeon_quest.c:1936      ADJSP +2
.org 0x201D
    LDXI R0,[RP3+0] ; dungeon_quest.c:1938      LDXI R0,[RP3+0]
.org 0x2020
    LDI R1,0x00 ; dungeon_quest.c:1939      LDI R1,0
.org 0x2023
    INC16 RP0 ; dungeon_quest.c:1940      INC16 RP0
.org 0x2025
    LDI R1,0x00 ; dungeon_quest.c:1941      LDI R1,0
.org 0x2028
    STXI [RP3+0],R0 ; dungeon_quest.c:1942      STXI [RP3+0],R0
.org 0x202B
    LDXI R0,[RP3+0] ; dungeon_quest.c:1944      LDXI R0,[RP3+0]
.org 0x202E
    LDI R1,0x00 ; dungeon_quest.c:1945      LDI R1,0
.org 0x2031
    LDI16 RP1,0x0008 ; dungeon_quest.c:1946      LDI16 RP1,0x0008
.org 0x2035
    CMP16 RP0,RP1 ; dungeon_quest.c:1947      CMP16 RP0,RP1
.org 0x2037
    BLT -44 ; dungeon_quest.c:1948      BLT L_182
.org 0x2039
    LDI16 RP0,0x0000 ; dungeon_quest.c:1952      LDI16 RP0,0x0000
.org 0x203D
    LDI R1,0x00 ; dungeon_quest.c:1953      LDI R1,0
.org 0x2040
    ST [0x8F5A],R0 ; dungeon_quest.c:1954      ST [c_66785F6C656674+0],R0
.org 0x2044
    LDI16 RP0,0x0000 ; dungeon_quest.c:1955      LDI16 RP0,0x0000
.org 0x2048
    LDI R1,0x00 ; dungeon_quest.c:1956      LDI R1,0
.org 0x204B
    ST [0x8F65],R0 ; dungeon_quest.c:1957      ST [c_73686F745F6C656674+0],R0
.org 0x204F
    LDI16 RP0,0x0000 ; dungeon_quest.c:1958      LDI16 RP0,0x0000
.org 0x2053
    LDI R1,0x00 ; dungeon_quest.c:1959      LDI R1,0
.org 0x2056
    ST [0x8F66],R0 ; dungeon_quest.c:1960      ST [c_66616E666172655F73746570+0],R0
.org 0x205A
    LDI16 RP0,0x0000 ; dungeon_quest.c:1961      LDI16 RP0,0x0000
.org 0x205E
    LDI R1,0x00 ; dungeon_quest.c:1962      LDI R1,0
.org 0x2061
    ST [0x8F67],R0 ; dungeon_quest.c:1963      ST [c_66616E666172655F636C6F636B+0],R0
.org 0x2065
    LDI16 RP0,0x0000 ; dungeon_quest.c:1964      LDI16 RP0,0x0000
.org 0x2069
    LDI R1,0x00 ; dungeon_quest.c:1965      LDI R1,0
.org 0x206C
    ST [0x8F2A],R0 ; dungeon_quest.c:1966      ST [c_62656174+0],R0
.org 0x2070
    LDI16 RP0,0x0000 ; dungeon_quest.c:1967      LDI16 RP0,0x0000
.org 0x2074
    LDI R1,0x00 ; dungeon_quest.c:1968      LDI R1,0
.org 0x2077
    ST [0x8F2B],R0 ; dungeon_quest.c:1969      ST [c_6D69+0],R0
.org 0x207B
    LDI16 RP0,0x0000 ; dungeon_quest.c:1970      LDI16 RP0,0x0000
.org 0x207F
    LDI R1,0x00 ; dungeon_quest.c:1971      LDI R1,0
.org 0x2082
    ST [0x8F5B],R0 ; dungeon_quest.c:1972      ST [c_7468656D655F73746570+0],R0
.org 0x2086
    LDI16 RP0,0x0000 ; dungeon_quest.c:1973      LDI16 RP0,0x0000
.org 0x208A
    LDI R1,0x00 ; dungeon_quest.c:1974      LDI R1,0
.org 0x208D
    ST [0x8F5C],R0 ; dungeon_quest.c:1975      ST [c_7468656D655F636C6F636B+0],R0
.org 0x2091
    LDI16 RP0,0x0000 ; dungeon_quest.c:1977      LDI16 RP0,0
.org 0x2095
    LDI16 RP1,0x0008 ; dungeon_quest.c:1979      LDI16 RP1,8
.org 0x2099
    ADD16 RP3,RP1 ; dungeon_quest.c:1980      ADD16 RP3,RP1
.org 0x209B
    RET ; dungeon_quest.c:1981      RET
.org 0x209C
    LDI16 RP1,0x000A ; dungeon_quest.c:1985      LDI16 RP1,10
.org 0x20A0
    SUB16 RP3,RP1 ; dungeon_quest.c:1986      SUB16 RP3,RP1
.org 0x20A2
    LDI16 RP1,0xA000 ; dungeon_quest.c:1987      LDI16 RP1,0xA000
.org 0x20A6
    CMP16 RP3,RP1 ; dungeon_quest.c:1988      CMP16 RP3,RP1
.org 0x20A8
    BHS +3 ; dungeon_quest.c:1989      BHS +3
.org 0x20AA
    JMP 0x46FA ; dungeon_quest.c:1990      JMP __frame_fault
.org 0x20AD
    LDS16 RP0,[SP+4] ; dungeon_quest.c:1991      LDS16 RP0,[SP+4]
.org 0x20B0
    STXI [RP3+0],R0 ; dungeon_quest.c:1992      STXI [RP3+0],R0
.org 0x20B3
    LDS16 RP0,[SP+2] ; dungeon_quest.c:1993      LDS16 RP0,[SP+2]
.org 0x20B6
    STXI [RP3+1],R0 ; dungeon_quest.c:1994      STXI [RP3+1],R0
.org 0x20B9
    LDXI R0,[RP3+1] ; dungeon_quest.c:1997      LDXI R0,[RP3+1]
.org 0x20BC
    LDI R1,0x00 ; dungeon_quest.c:1998      LDI R1,0
.org 0x20BF
    OR R0,R1 ; dungeon_quest.c:1999      OR R0,R1
.org 0x20C1
    LDI16 RP0,0x0000 ; dungeon_quest.c:2000      LDI16 RP0,0
.org 0x20C5
    BNE +2 ; dungeon_quest.c:2001      BNE +2
.org 0x20C7
    INC16 RP0 ; dungeon_quest.c:2002      INC16 RP0
.org 0x20C9
    OR R0,R1 ; dungeon_quest.c:2003      OR R0,R1
.org 0x20CB
    BEQ +23 ; dungeon_quest.c:2004      BEQ L_190
.org 0x20CD
    LDXI R0,[RP3+0] ; dungeon_quest.c:2006      LDXI R0,[RP3+0]
.org 0x20D0
    LDI R1,0x00 ; dungeon_quest.c:2007      LDI R1,0
.org 0x20D3
    LDI R1,0x00 ; dungeon_quest.c:2008      LDI R1,0
.org 0x20D6
    PUSH16 RP0 ; dungeon_quest.c:2009      PUSH16 RP0
.org 0x20D8
    CALL 0x1DE1 ; dungeon_quest.c:2010      CALL c_6B696C6C5F766F696365
.org 0x20DB
    ADJSP +2 ; dungeon_quest.c:2011      ADJSP +2
.org 0x20DD
    LDI16 RP0,0x0000 ; dungeon_quest.c:2012      LDI16 RP0,0
.org 0x20E1
    JMP 0x217E ; dungeon_quest.c:2013      JMP L_186
.org 0x20E4
    LDXI R0,[RP3+1] ; dungeon_quest.c:2016      LDXI R0,[RP3+1]
.org 0x20E7
    LDI R1,0x00 ; dungeon_quest.c:2017      LDI R1,0
.org 0x20EA
    MOV16 RP1,RP0 ; dungeon_quest.c:2018      MOV16 RP1,RP0
.org 0x20EC
    ADD16 RP0,RP0 ; dungeon_quest.c:2019      ADD16 RP0,RP0
.org 0x20EE
    ADD16 RP0,RP1 ; dungeon_quest.c:2020      ADD16 RP0,RP1
.org 0x20F0
    STXI16 [RP3+2],RP0 ; dungeon_quest.c:2021      STXI16 [RP3+2],RP0
.org 0x20F3
    LDI16 RP0,0xF202 ; dungeon_quest.c:2022      LDI16 RP0,0xF202
.org 0x20F7
    PUSH16 RP0 ; dungeon_quest.c:2023      PUSH16 RP0
.org 0x20F9
    LDXI R0,[RP3+0] ; dungeon_quest.c:2024      LDXI R0,[RP3+0]
.org 0x20FC
    LDI R1,0x00 ; dungeon_quest.c:2025      LDI R1,0
.org 0x20FF
    LDI R1,0x00 ; dungeon_quest.c:2026      LDI R1,0
.org 0x2102
    POP16 RP1 ; dungeon_quest.c:2027      POP16 RP1
.org 0x2104
    STX [RP1],R0 ; dungeon_quest.c:2028      STX [RP1],R0
.org 0x2106
    LDI16 RP0,0xF210 ; dungeon_quest.c:2029      LDI16 RP0,0xF210
.org 0x210A
    PUSH16 RP0 ; dungeon_quest.c:2030      PUSH16 RP0
.org 0x210C
    LDI16 RP0,0x8F7A ; dungeon_quest.c:2031      LDI16 RP0,c_7468656D655F7069746368
.org 0x2110
    LDXI16 RP1,[RP3+2] ; dungeon_quest.c:2032      LDXI16 RP1,[RP3+2]
.org 0x2113
    ADD16 RP0,RP1 ; dungeon_quest.c:2033      ADD16 RP0,RP1
.org 0x2115
    LDX R0,[RP0] ; dungeon_quest.c:2034      LDX R0,[RP0]
.org 0x2117
    LDI R1,0x00 ; dungeon_quest.c:2035      LDI R1,0
.org 0x211A
    LDI R1,0x00 ; dungeon_quest.c:2036      LDI R1,0
.org 0x211D
    POP16 RP1 ; dungeon_quest.c:2037      POP16 RP1
.org 0x211F
    STX [RP1],R0 ; dungeon_quest.c:2038      STX [RP1],R0
.org 0x2121
    LDI16 RP0,0xF211 ; dungeon_quest.c:2039      LDI16 RP0,0xF211
.org 0x2125
    PUSH16 RP0 ; dungeon_quest.c:2040      PUSH16 RP0
.org 0x2127
    LDI16 RP0,0x8F7A ; dungeon_quest.c:2041      LDI16 RP0,c_7468656D655F7069746368
.org 0x212B
    PUSH16 RP0 ; dungeon_quest.c:2042      PUSH16 RP0
.org 0x212D
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:2043      LDXI16 RP0,[RP3+2]
.org 0x2130
    INC16 RP0 ; dungeon_quest.c:2044      INC16 RP0
.org 0x2132
    MOV16 RP1,RP0 ; dungeon_quest.c:2045      MOV16 RP1,RP0
.org 0x2134
    POP16 RP0 ; dungeon_quest.c:2046      POP16 RP0
.org 0x2136
    ADD16 RP0,RP1 ; dungeon_quest.c:2047      ADD16 RP0,RP1
.org 0x2138
    LDX R0,[RP0] ; dungeon_quest.c:2048      LDX R0,[RP0]
.org 0x213A
    LDI R1,0x00 ; dungeon_quest.c:2049      LDI R1,0
.org 0x213D
    LDI R1,0x00 ; dungeon_quest.c:2050      LDI R1,0
.org 0x2140
    POP16 RP1 ; dungeon_quest.c:2051      POP16 RP1
.org 0x2142
    STX [RP1],R0 ; dungeon_quest.c:2052      STX [RP1],R0
.org 0x2144
    LDI16 RP0,0xF212 ; dungeon_quest.c:2053      LDI16 RP0,0xF212
.org 0x2148
    PUSH16 RP0 ; dungeon_quest.c:2054      PUSH16 RP0
.org 0x214A
    LDI16 RP0,0x8F7A ; dungeon_quest.c:2055      LDI16 RP0,c_7468656D655F7069746368
.org 0x214E
    PUSH16 RP0 ; dungeon_quest.c:2056      PUSH16 RP0
.org 0x2150
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:2057      LDXI16 RP0,[RP3+2]
.org 0x2153
    INC16 RP0 ; dungeon_quest.c:2058      INC16 RP0
.org 0x2155
    INC16 RP0 ; dungeon_quest.c:2059      INC16 RP0
.org 0x2157
    MOV16 RP1,RP0 ; dungeon_quest.c:2060      MOV16 RP1,RP0
.org 0x2159
    POP16 RP0 ; dungeon_quest.c:2061      POP16 RP0
.org 0x215B
    ADD16 RP0,RP1 ; dungeon_quest.c:2062      ADD16 RP0,RP1
.org 0x215D
    LDX R0,[RP0] ; dungeon_quest.c:2063      LDX R0,[RP0]
.org 0x215F
    LDI R1,0x00 ; dungeon_quest.c:2064      LDI R1,0
.org 0x2162
    LDI R1,0x00 ; dungeon_quest.c:2065      LDI R1,0
.org 0x2165
    POP16 RP1 ; dungeon_quest.c:2066      POP16 RP1
.org 0x2167
    STX [RP1],R0 ; dungeon_quest.c:2067      STX [RP1],R0
.org 0x2169
    LDI16 RP0,0xF213 ; dungeon_quest.c:2068      LDI16 RP0,0xF213
.org 0x216D
    PUSH16 RP0 ; dungeon_quest.c:2069      PUSH16 RP0
.org 0x216F
    LDI16 RP0,0x0003 ; dungeon_quest.c:2070      LDI16 RP0,0x0003
.org 0x2173
    LDI R1,0x00 ; dungeon_quest.c:2071      LDI R1,0
.org 0x2176
    POP16 RP1 ; dungeon_quest.c:2072      POP16 RP1
.org 0x2178
    STX [RP1],R0 ; dungeon_quest.c:2073      STX [RP1],R0
.org 0x217A
    LDI16 RP0,0x0000 ; dungeon_quest.c:2075      LDI16 RP0,0
.org 0x217E
    LDI16 RP1,0x000A ; dungeon_quest.c:2077      LDI16 RP1,10
.org 0x2182
    ADD16 RP3,RP1 ; dungeon_quest.c:2078      ADD16 RP3,RP1
.org 0x2184
    RET ; dungeon_quest.c:2079      RET
.org 0x2185
    LDI16 RP1,0x000A ; dungeon_quest.c:2083      LDI16 RP1,10
.org 0x2189
    SUB16 RP3,RP1 ; dungeon_quest.c:2084      SUB16 RP3,RP1
.org 0x218B
    LDI16 RP1,0xA000 ; dungeon_quest.c:2085      LDI16 RP1,0xA000
.org 0x218F
    CMP16 RP3,RP1 ; dungeon_quest.c:2086      CMP16 RP3,RP1
.org 0x2191
    BHS +3 ; dungeon_quest.c:2087      BHS +3
.org 0x2193
    JMP 0x46FA ; dungeon_quest.c:2088      JMP __frame_fault
.org 0x2196
    LD R0,[0x8F5C] ; dungeon_quest.c:2090      LD R0,[c_7468656D655F636C6F636B]
.org 0x219A
    LDI R1,0x00 ; dungeon_quest.c:2091      LDI R1,0
.org 0x219D
    OR R0,R1 ; dungeon_quest.c:2092      OR R0,R1
.org 0x219F
    BEQ +23 ; dungeon_quest.c:2093      BEQ L_196
.org 0x21A1
    LD R0,[0x8F5C] ; dungeon_quest.c:2095      LD R0,[c_7468656D655F636C6F636B]
.org 0x21A5
    LDI R1,0x00 ; dungeon_quest.c:2096      LDI R1,0
.org 0x21A8
    DEC16 RP0 ; dungeon_quest.c:2097      DEC16 RP0
.org 0x21AA
    LDI R1,0x00 ; dungeon_quest.c:2098      LDI R1,0
.org 0x21AD
    ST [0x8F5C],R0 ; dungeon_quest.c:2099      ST [c_7468656D655F636C6F636B+0],R0
.org 0x21B1
    LDI16 RP0,0x0000 ; dungeon_quest.c:2100      LDI16 RP0,0
.org 0x21B5
    JMP 0x22E4 ; dungeon_quest.c:2101      JMP L_193
.org 0x21B8
    LDI16 RP0,0x000E ; dungeon_quest.c:2104      LDI16 RP0,0x000E
.org 0x21BC
    LDI R1,0x00 ; dungeon_quest.c:2105      LDI R1,0
.org 0x21BF
    ST [0x8F5C],R0 ; dungeon_quest.c:2106      ST [c_7468656D655F636C6F636B+0],R0
.org 0x21C3
    LDI16 RP0,0x0000 ; dungeon_quest.c:2107      LDI16 RP0,0x0000
.org 0x21C7
    LDI R1,0x00 ; dungeon_quest.c:2108      LDI R1,0
.org 0x21CA
    PUSH16 RP0 ; dungeon_quest.c:2109      PUSH16 RP0
.org 0x21CC
    LDI16 RP0,0x9010 ; dungeon_quest.c:2110      LDI16 RP0,c_7468656D655F73636F7265
.org 0x21D0
    LD R2,[0x8F5B] ; dungeon_quest.c:2111      LD R2,[c_7468656D655F73746570]
.org 0x21D4
    LDI R3,0x00 ; dungeon_quest.c:2112      LDI R3,0
.org 0x21D7
    ADD16 RP0,RP1 ; dungeon_quest.c:2113      ADD16 RP0,RP1
.org 0x21D9
    LDX R0,[RP0] ; dungeon_quest.c:2114      LDX R0,[RP0]
.org 0x21DB
    LDI R1,0x00 ; dungeon_quest.c:2115      LDI R1,0
.org 0x21DE
    LDI R1,0x00 ; dungeon_quest.c:2116      LDI R1,0
.org 0x21E1
    PUSH16 RP0 ; dungeon_quest.c:2117      PUSH16 RP0
.org 0x21E3
    CALL 0x209C ; dungeon_quest.c:2118      CALL c_7468656D655F6E6F7465
.org 0x21E6
    ADJSP +4 ; dungeon_quest.c:2119      ADJSP +4
.org 0x21E8
    LDI16 RP0,0x0001 ; dungeon_quest.c:2120      LDI16 RP0,0x0001
.org 0x21EC
    LDI R1,0x00 ; dungeon_quest.c:2121      LDI R1,0
.org 0x21EF
    PUSH16 RP0 ; dungeon_quest.c:2122      PUSH16 RP0
.org 0x21F1
    LDI16 RP0,0x9010 ; dungeon_quest.c:2123      LDI16 RP0,c_7468656D655F73636F7265
.org 0x21F5
    PUSH16 RP0 ; dungeon_quest.c:2124      PUSH16 RP0
.org 0x21F7
    LDI16 RP0,0x0040 ; dungeon_quest.c:2125      LDI16 RP0,0x0040
.org 0x21FB
    LD R2,[0x8F5B] ; dungeon_quest.c:2126      LD R2,[c_7468656D655F73746570]
.org 0x21FF
    LDI R3,0x00 ; dungeon_quest.c:2127      LDI R3,0
.org 0x2202
    ADD16 RP0,RP1 ; dungeon_quest.c:2128      ADD16 RP0,RP1
.org 0x2204
    MOV16 RP1,RP0 ; dungeon_quest.c:2129      MOV16 RP1,RP0
.org 0x2206
    POP16 RP0 ; dungeon_quest.c:2130      POP16 RP0
.org 0x2208
    ADD16 RP0,RP1 ; dungeon_quest.c:2131      ADD16 RP0,RP1
.org 0x220A
    LDX R0,[RP0] ; dungeon_quest.c:2132      LDX R0,[RP0]
.org 0x220C
    LDI R1,0x00 ; dungeon_quest.c:2133      LDI R1,0
.org 0x220F
    LDI R1,0x00 ; dungeon_quest.c:2134      LDI R1,0
.org 0x2212
    PUSH16 RP0 ; dungeon_quest.c:2135      PUSH16 RP0
.org 0x2214
    CALL 0x209C ; dungeon_quest.c:2136      CALL c_7468656D655F6E6F7465
.org 0x2217
    ADJSP +4 ; dungeon_quest.c:2137      ADJSP +4
.org 0x2219
    LDI16 RP0,0x0003 ; dungeon_quest.c:2138      LDI16 RP0,0x0003
.org 0x221D
    LDI R1,0x00 ; dungeon_quest.c:2139      LDI R1,0
.org 0x2220
    PUSH16 RP0 ; dungeon_quest.c:2140      PUSH16 RP0
.org 0x2222
    LDI16 RP0,0x9010 ; dungeon_quest.c:2141      LDI16 RP0,c_7468656D655F73636F7265
.org 0x2226
    PUSH16 RP0 ; dungeon_quest.c:2142      PUSH16 RP0
.org 0x2228
    LDI16 RP0,0x0080 ; dungeon_quest.c:2143      LDI16 RP0,0x0080
.org 0x222C
    LD R2,[0x8F5B] ; dungeon_quest.c:2144      LD R2,[c_7468656D655F73746570]
.org 0x2230
    LDI R3,0x00 ; dungeon_quest.c:2145      LDI R3,0
.org 0x2233
    ADD16 RP0,RP1 ; dungeon_quest.c:2146      ADD16 RP0,RP1
.org 0x2235
    MOV16 RP1,RP0 ; dungeon_quest.c:2147      MOV16 RP1,RP0
.org 0x2237
    POP16 RP0 ; dungeon_quest.c:2148      POP16 RP0
.org 0x2239
    ADD16 RP0,RP1 ; dungeon_quest.c:2149      ADD16 RP0,RP1
.org 0x223B
    LDX R0,[RP0] ; dungeon_quest.c:2150      LDX R0,[RP0]
.org 0x223D
    LDI R1,0x00 ; dungeon_quest.c:2151      LDI R1,0
.org 0x2240
    LDI R1,0x00 ; dungeon_quest.c:2152      LDI R1,0
.org 0x2243
    PUSH16 RP0 ; dungeon_quest.c:2153      PUSH16 RP0
.org 0x2245
    CALL 0x209C ; dungeon_quest.c:2154      CALL c_7468656D655F6E6F7465
.org 0x2248
    ADJSP +4 ; dungeon_quest.c:2155      ADJSP +4
.org 0x224A
    LD R0,[0x8F5B] ; dungeon_quest.c:2156      LD R0,[c_7468656D655F73746570]
.org 0x224E
    LDI R1,0x00 ; dungeon_quest.c:2157      LDI R1,0
.org 0x2251
    ANDI R0,0x03 ; dungeon_quest.c:2158      ANDI R0,3
.org 0x2254
    LDI R1,0x00 ; dungeon_quest.c:2159      LDI R1,0
.org 0x2257
    OR R0,R1 ; dungeon_quest.c:2160      OR R0,R1
.org 0x2259
    LDI16 RP0,0x0000 ; dungeon_quest.c:2161      LDI16 RP0,0
.org 0x225D
    BNE +2 ; dungeon_quest.c:2162      BNE +2
.org 0x225F
    INC16 RP0 ; dungeon_quest.c:2163      INC16 RP0
.org 0x2261
    OR R0,R1 ; dungeon_quest.c:2164      OR R0,R1
.org 0x2263
    BEQ +98 ; dungeon_quest.c:2165      BEQ L_199
.org 0x2265
    LDI16 RP0,0x0004 ; dungeon_quest.c:2167      LDI16 RP0,0x0004
.org 0x2269
    LDI R1,0x00 ; dungeon_quest.c:2168      LDI R1,0
.org 0x226C
    PUSH16 RP0 ; dungeon_quest.c:2169      PUSH16 RP0
.org 0x226E
    LDI16 RP0,0x9010 ; dungeon_quest.c:2170      LDI16 RP0,c_7468656D655F73636F7265
.org 0x2272
    PUSH16 RP0 ; dungeon_quest.c:2171      PUSH16 RP0
.org 0x2274
    LDI16 RP0,0x00C0 ; dungeon_quest.c:2172      LDI16 RP0,0x00C0
.org 0x2278
    LD R2,[0x8F5B] ; dungeon_quest.c:2173      LD R2,[c_7468656D655F73746570]
.org 0x227C
    LDI R3,0x00 ; dungeon_quest.c:2174      LDI R3,0
.org 0x227F
    ADD16 RP0,RP1 ; dungeon_quest.c:2175      ADD16 RP0,RP1
.org 0x2281
    MOV16 RP1,RP0 ; dungeon_quest.c:2176      MOV16 RP1,RP0
.org 0x2283
    POP16 RP0 ; dungeon_quest.c:2177      POP16 RP0
.org 0x2285
    ADD16 RP0,RP1 ; dungeon_quest.c:2178      ADD16 RP0,RP1
.org 0x2287
    LDX R0,[RP0] ; dungeon_quest.c:2179      LDX R0,[RP0]
.org 0x2289
    LDI R1,0x00 ; dungeon_quest.c:2180      LDI R1,0
.org 0x228C
    LDI R1,0x00 ; dungeon_quest.c:2181      LDI R1,0
.org 0x228F
    PUSH16 RP0 ; dungeon_quest.c:2182      PUSH16 RP0
.org 0x2291
    CALL 0x209C ; dungeon_quest.c:2183      CALL c_7468656D655F6E6F7465
.org 0x2294
    ADJSP +4 ; dungeon_quest.c:2184      ADJSP +4
.org 0x2296
    LDI16 RP0,0x0005 ; dungeon_quest.c:2185      LDI16 RP0,0x0005
.org 0x229A
    LDI R1,0x00 ; dungeon_quest.c:2186      LDI R1,0
.org 0x229D
    PUSH16 RP0 ; dungeon_quest.c:2187      PUSH16 RP0
.org 0x229F
    LDI16 RP0,0x9010 ; dungeon_quest.c:2188      LDI16 RP0,c_7468656D655F73636F7265
.org 0x22A3
    PUSH16 RP0 ; dungeon_quest.c:2189      PUSH16 RP0
.org 0x22A5
    LDI16 RP0,0x0100 ; dungeon_quest.c:2190      LDI16 RP0,0x0100
.org 0x22A9
    LD R2,[0x8F5B] ; dungeon_quest.c:2191      LD R2,[c_7468656D655F73746570]
.org 0x22AD
    LDI R3,0x00 ; dungeon_quest.c:2192      LDI R3,0
.org 0x22B0
    ADD16 RP0,RP1 ; dungeon_quest.c:2193      ADD16 RP0,RP1
.org 0x22B2
    MOV16 RP1,RP0 ; dungeon_quest.c:2194      MOV16 RP1,RP0
.org 0x22B4
    POP16 RP0 ; dungeon_quest.c:2195      POP16 RP0
.org 0x22B6
    ADD16 RP0,RP1 ; dungeon_quest.c:2196      ADD16 RP0,RP1
.org 0x22B8
    LDX R0,[RP0] ; dungeon_quest.c:2197      LDX R0,[RP0]
.org 0x22BA
    LDI R1,0x00 ; dungeon_quest.c:2198      LDI R1,0
.org 0x22BD
    LDI R1,0x00 ; dungeon_quest.c:2199      LDI R1,0
.org 0x22C0
    PUSH16 RP0 ; dungeon_quest.c:2200      PUSH16 RP0
.org 0x22C2
    CALL 0x209C ; dungeon_quest.c:2201      CALL c_7468656D655F6E6F7465
.org 0x22C5
    ADJSP +4 ; dungeon_quest.c:2202      ADJSP +4
.org 0x22C7
    LD R0,[0x8F5B] ; dungeon_quest.c:2205      LD R0,[c_7468656D655F73746570]
.org 0x22CB
    LDI R1,0x00 ; dungeon_quest.c:2206      LDI R1,0
.org 0x22CE
    INC16 RP0 ; dungeon_quest.c:2207      INC16 RP0
.org 0x22D0
    ANDI R0,0x3F ; dungeon_quest.c:2208      ANDI R0,63
.org 0x22D3
    LDI R1,0x00 ; dungeon_quest.c:2209      LDI R1,0
.org 0x22D6
    LDI R1,0x00 ; dungeon_quest.c:2210      LDI R1,0
.org 0x22D9
    LDI R1,0x00 ; dungeon_quest.c:2211      LDI R1,0
.org 0x22DC
    ST [0x8F5B],R0 ; dungeon_quest.c:2212      ST [c_7468656D655F73746570+0],R0
.org 0x22E0
    LDI16 RP0,0x0000 ; dungeon_quest.c:2214      LDI16 RP0,0
.org 0x22E4
    LDI16 RP1,0x000A ; dungeon_quest.c:2216      LDI16 RP1,10
.org 0x22E8
    ADD16 RP3,RP1 ; dungeon_quest.c:2217      ADD16 RP3,RP1
.org 0x22EA
    RET ; dungeon_quest.c:2218      RET
.org 0x22EB
    LDI16 RP1,0x000C ; dungeon_quest.c:2222      LDI16 RP1,12
.org 0x22EF
    SUB16 RP3,RP1 ; dungeon_quest.c:2223      SUB16 RP3,RP1
.org 0x22F1
    LDI16 RP1,0xA000 ; dungeon_quest.c:2224      LDI16 RP1,0xA000
.org 0x22F5
    CMP16 RP3,RP1 ; dungeon_quest.c:2225      CMP16 RP3,RP1
.org 0x22F7
    BHS +3 ; dungeon_quest.c:2226      BHS +3
.org 0x22F9
    JMP 0x46FA ; dungeon_quest.c:2227      JMP __frame_fault
.org 0x22FC
    LDI16 RP0,0x828C ; dungeon_quest.c:2235      LDI16 RP0,c_666C6F6F7230
.org 0x2300
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:2236      STXI16 [RP3+0],RP0
.org 0x2303
    LD R0,[0x8F23] ; dungeon_quest.c:2237      LD R0,[c_6C6576656C]
.org 0x2307
    LDI R1,0x00 ; dungeon_quest.c:2238      LDI R1,0
.org 0x230A
    LDI16 RP1,0x0001 ; dungeon_quest.c:2239      LDI16 RP1,0x0001
.org 0x230E
    CMP16 RP0,RP1 ; dungeon_quest.c:2240      CMP16 RP0,RP1
.org 0x2310
    BNE +7 ; dungeon_quest.c:2241      BNE L_210
.org 0x2312
    LDI16 RP0,0x85B2 ; dungeon_quest.c:2243      LDI16 RP0,c_666C6F6F7231
.org 0x2316
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:2244      STXI16 [RP3+0],RP0
.org 0x2319
    LD R0,[0x8F23] ; dungeon_quest.c:2246      LD R0,[c_6C6576656C]
.org 0x231D
    LDI R1,0x00 ; dungeon_quest.c:2247      LDI R1,0
.org 0x2320
    LDI16 RP1,0x0002 ; dungeon_quest.c:2248      LDI16 RP1,0x0002
.org 0x2324
    CMP16 RP0,RP1 ; dungeon_quest.c:2249      CMP16 RP0,RP1
.org 0x2326
    BNE +7 ; dungeon_quest.c:2250      BNE L_212
.org 0x2328
    LDI16 RP0,0x88D8 ; dungeon_quest.c:2252      LDI16 RP0,c_666C6F6F7232
.org 0x232C
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:2253      STXI16 [RP3+0],RP0
.org 0x232F
    LDI16 RP0,0x0000 ; dungeon_quest.c:2255      LDI16 RP0,0x0000
.org 0x2333
    LDI R1,0x00 ; dungeon_quest.c:2256      LDI R1,0
.org 0x2336
    STXI [RP3+6],R0 ; dungeon_quest.c:2257      STXI [RP3+6],R0
.org 0x2339
    LDI16 RP0,0x0000 ; dungeon_quest.c:2258      LDI16 RP0,0x0000
.org 0x233D
    STXI16 [RP3+2],RP0 ; dungeon_quest.c:2259      STXI16 [RP3+2],RP0
.org 0x2340
    JMP 0x2409 ; dungeon_quest.c:2260      JMP L_218
.org 0x2343
    LDI16 RP0,0x8BFE ; dungeon_quest.c:2262      LDI16 RP0,c_776F726C64
.org 0x2347
    LDXI16 RP1,[RP3+2] ; dungeon_quest.c:2263      LDXI16 RP1,[RP3+2]
.org 0x234A
    ADD16 RP0,RP1 ; dungeon_quest.c:2264      ADD16 RP0,RP1
.org 0x234C
    PUSH16 RP0 ; dungeon_quest.c:2265      PUSH16 RP0
.org 0x234E
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:2266      LDXI16 RP0,[RP3+0]
.org 0x2351
    LDXI16 RP1,[RP3+2] ; dungeon_quest.c:2267      LDXI16 RP1,[RP3+2]
.org 0x2354
    ADD16 RP0,RP1 ; dungeon_quest.c:2268      ADD16 RP0,RP1
.org 0x2356
    LDX R0,[RP0] ; dungeon_quest.c:2269      LDX R0,[RP0]
.org 0x2358
    LDI R1,0x00 ; dungeon_quest.c:2270      LDI R1,0
.org 0x235B
    LDI R1,0x00 ; dungeon_quest.c:2271      LDI R1,0
.org 0x235E
    LDI R1,0x00 ; dungeon_quest.c:2272      LDI R1,0
.org 0x2361
    POP16 RP1 ; dungeon_quest.c:2273      POP16 RP1
.org 0x2363
    STX [RP1],R0 ; dungeon_quest.c:2274      STX [RP1],R0
.org 0x2365
    LDI16 RP0,0x8BFE ; dungeon_quest.c:2275      LDI16 RP0,c_776F726C64
.org 0x2369
    LDXI16 RP1,[RP3+2] ; dungeon_quest.c:2276      LDXI16 RP1,[RP3+2]
.org 0x236C
    ADD16 RP0,RP1 ; dungeon_quest.c:2277      ADD16 RP0,RP1
.org 0x236E
    LDX R0,[RP0] ; dungeon_quest.c:2278      LDX R0,[RP0]
.org 0x2370
    LDI R1,0x00 ; dungeon_quest.c:2279      LDI R1,0
.org 0x2373
    LDI16 RP1,0x004D ; dungeon_quest.c:2280      LDI16 RP1,0x004D
.org 0x2377
    CMP16 RP0,RP1 ; dungeon_quest.c:2281      CMP16 RP0,RP1
.org 0x2379
    BEQ +3 ; dungeon_quest.c:2282      BEQ +3
.org 0x237B
    JMP 0x2401 ; dungeon_quest.c:2283      JMP L_220
.org 0x237E
    LDI16 RP0,0x8F2E ; dungeon_quest.c:2284      LDI16 RP0,c_6578
.org 0x2382
    LDXI R2,[RP3+6] ; dungeon_quest.c:2285      LDXI R2,[RP3+6]
.org 0x2385
    LDI R3,0x00 ; dungeon_quest.c:2286      LDI R3,0
.org 0x2388
    ADD16 RP0,RP1 ; dungeon_quest.c:2287      ADD16 RP0,RP1
.org 0x238A
    PUSH16 RP0 ; dungeon_quest.c:2288      PUSH16 RP0
.org 0x238C
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:2289      LDXI16 RP0,[RP3+2]
.org 0x238F
    LDI16 RP1,0x0023 ; dungeon_quest.c:2290      LDI16 RP1,0x0023
.org 0x2393
    CALL 0x4737 ; dungeon_quest.c:2291      CALL __udiv
.org 0x2396
    MOV16 RP0,RP2 ; dungeon_quest.c:2292      MOV16 RP0,RP2
.org 0x2398
    LDI R1,0x00 ; dungeon_quest.c:2293      LDI R1,0
.org 0x239B
    LDI R1,0x00 ; dungeon_quest.c:2294      LDI R1,0
.org 0x239E
    POP16 RP1 ; dungeon_quest.c:2295      POP16 RP1
.org 0x23A0
    STX [RP1],R0 ; dungeon_quest.c:2296      STX [RP1],R0
.org 0x23A2
    LDI16 RP0,0x8F35 ; dungeon_quest.c:2297      LDI16 RP0,c_6579
.org 0x23A6
    LDXI R2,[RP3+6] ; dungeon_quest.c:2298      LDXI R2,[RP3+6]
.org 0x23A9
    LDI R3,0x00 ; dungeon_quest.c:2299      LDI R3,0
.org 0x23AC
    ADD16 RP0,RP1 ; dungeon_quest.c:2300      ADD16 RP0,RP1
.org 0x23AE
    PUSH16 RP0 ; dungeon_quest.c:2301      PUSH16 RP0
.org 0x23B0
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:2302      LDXI16 RP0,[RP3+2]
.org 0x23B3
    LDI16 RP1,0x0023 ; dungeon_quest.c:2303      LDI16 RP1,0x0023
.org 0x23B7
    CALL 0x4737 ; dungeon_quest.c:2304      CALL __udiv
.org 0x23BA
    LDI R1,0x00 ; dungeon_quest.c:2305      LDI R1,0
.org 0x23BD
    LDI R1,0x00 ; dungeon_quest.c:2306      LDI R1,0
.org 0x23C0
    POP16 RP1 ; dungeon_quest.c:2307      POP16 RP1
.org 0x23C2
    STX [RP1],R0 ; dungeon_quest.c:2308      STX [RP1],R0
.org 0x23C4
    LDI16 RP0,0x8F3C ; dungeon_quest.c:2309      LDI16 RP0,c_6568
.org 0x23C8
    LDXI R2,[RP3+6] ; dungeon_quest.c:2310      LDXI R2,[RP3+6]
.org 0x23CB
    LDI R3,0x00 ; dungeon_quest.c:2311      LDI R3,0
.org 0x23CE
    ADD16 RP0,RP1 ; dungeon_quest.c:2312      ADD16 RP0,RP1
.org 0x23D0
    PUSH16 RP0 ; dungeon_quest.c:2313      PUSH16 RP0
.org 0x23D2
    LDI16 RP0,0x0002 ; dungeon_quest.c:2314      LDI16 RP0,0x0002
.org 0x23D6
    LDI R1,0x00 ; dungeon_quest.c:2315      LDI R1,0
.org 0x23D9
    POP16 RP1 ; dungeon_quest.c:2316      POP16 RP1
.org 0x23DB
    STX [RP1],R0 ; dungeon_quest.c:2317      STX [RP1],R0
.org 0x23DD
    LDXI R0,[RP3+6] ; dungeon_quest.c:2318      LDXI R0,[RP3+6]
.org 0x23E0
    LDI R1,0x00 ; dungeon_quest.c:2319      LDI R1,0
.org 0x23E3
    INC16 RP0 ; dungeon_quest.c:2320      INC16 RP0
.org 0x23E5
    LDI R1,0x00 ; dungeon_quest.c:2321      LDI R1,0
.org 0x23E8
    STXI [RP3+6],R0 ; dungeon_quest.c:2322      STXI [RP3+6],R0
.org 0x23EB
    LDI16 RP0,0x8BFE ; dungeon_quest.c:2323      LDI16 RP0,c_776F726C64
.org 0x23EF
    LDXI16 RP1,[RP3+2] ; dungeon_quest.c:2324      LDXI16 RP1,[RP3+2]
.org 0x23F2
    ADD16 RP0,RP1 ; dungeon_quest.c:2325      ADD16 RP0,RP1
.org 0x23F4
    PUSH16 RP0 ; dungeon_quest.c:2326      PUSH16 RP0
.org 0x23F6
    LDI16 RP0,0x002E ; dungeon_quest.c:2327      LDI16 RP0,0x002E
.org 0x23FA
    LDI R1,0x00 ; dungeon_quest.c:2328      LDI R1,0
.org 0x23FD
    POP16 RP1 ; dungeon_quest.c:2329      POP16 RP1
.org 0x23FF
    STX [RP1],R0 ; dungeon_quest.c:2330      STX [RP1],R0
.org 0x2401
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:2335      LDXI16 RP0,[RP3+2]
.org 0x2404
    INC16 RP0 ; dungeon_quest.c:2336      INC16 RP0
.org 0x2406
    STXI16 [RP3+2],RP0 ; dungeon_quest.c:2337      STXI16 [RP3+2],RP0
.org 0x2409
    LDXI16 RP0,[RP3+2] ; dungeon_quest.c:2339      LDXI16 RP0,[RP3+2]
.org 0x240C
    LDI16 RP1,0x0325 ; dungeon_quest.c:2340      LDI16 RP1,0x0325
.org 0x2410
    CMP16 RP0,RP1 ; dungeon_quest.c:2341      CMP16 RP0,RP1
.org 0x2412
    BHS +3 ; dungeon_quest.c:2342      BHS +3
.org 0x2414
    JMP 0x2343 ; dungeon_quest.c:2343      JMP L_215
.org 0x2417
    LDI16 RP0,0x0001 ; dungeon_quest.c:2346      LDI16 RP0,0x0001
.org 0x241B
    LDI R1,0x00 ; dungeon_quest.c:2347      LDI R1,0
.org 0x241E
    ST [0x8F28],R0 ; dungeon_quest.c:2348      ST [c_7078+0],R0
.org 0x2422
    LDI16 RP0,0x0001 ; dungeon_quest.c:2349      LDI16 RP0,0x0001
.org 0x2426
    LDI R1,0x00 ; dungeon_quest.c:2350      LDI R1,0
.org 0x2429
    ST [0x8F29],R0 ; dungeon_quest.c:2351      ST [c_7079+0],R0
.org 0x242D
    LDI16 RP0,0x0000 ; dungeon_quest.c:2352      LDI16 RP0,0x0000
.org 0x2431
    LDI R1,0x00 ; dungeon_quest.c:2353      LDI R1,0
.org 0x2434
    ST [0x8F26],R0 ; dungeon_quest.c:2354      ST [c_6B6579+0],R0
.org 0x2438
    LDI16 RP0,0x0000 ; dungeon_quest.c:2355      LDI16 RP0,0x0000
.org 0x243C
    LDI R1,0x00 ; dungeon_quest.c:2356      LDI R1,0
.org 0x243F
    ST [0x8F43],R0 ; dungeon_quest.c:2357      ST [c_7475726E73+0],R0
.org 0x2443
    LDI16 RP0,0x0080 ; dungeon_quest.c:2358      LDI16 RP0,0x0080
.org 0x2447
    LDI R1,0x00 ; dungeon_quest.c:2359      LDI R1,0
.org 0x244A
    ST [0x8F54],R0 ; dungeon_quest.c:2360      ST [c_666163696E67+0],R0
.org 0x244E
    LDI16 RP0,0x0000 ; dungeon_quest.c:2361      LDI16 RP0,0x0000
.org 0x2452
    LDI R1,0x00 ; dungeon_quest.c:2362      LDI R1,0
.org 0x2455
    ST [0x8F55],R0 ; dungeon_quest.c:2363      ST [c_666972655F64656C6179+0],R0
.org 0x2459
    LDI16 RP0,0x0000 ; dungeon_quest.c:2364      LDI16 RP0,0x0000
.org 0x245D
    LDI R1,0x00 ; dungeon_quest.c:2365      LDI R1,0
.org 0x2460
    ST [0x8F56],R0 ; dungeon_quest.c:2366      ST [c_656E656D795F636C6F636B+0],R0
.org 0x2464
    LDI16 RP0,0x0000 ; dungeon_quest.c:2367      LDI16 RP0,0x0000
.org 0x2468
    LDI R1,0x00 ; dungeon_quest.c:2368      LDI R1,0
.org 0x246B
    ST [0x8F57],R0 ; dungeon_quest.c:2369      ST [c_62756C6C65745F636C6F636B+0],R0
.org 0x246F
    LDI16 RP0,0x0000 ; dungeon_quest.c:2370      LDI16 RP0,0x0000
.org 0x2473
    LDI R1,0x00 ; dungeon_quest.c:2371      LDI R1,0
.org 0x2476
    ST [0x8F58],R0 ; dungeon_quest.c:2372      ST [c_696E76756C+0],R0
.org 0x247A
    LDI16 RP0,0x0000 ; dungeon_quest.c:2373      LDI16 RP0,0x0000
.org 0x247E
    LDI R1,0x00 ; dungeon_quest.c:2374      LDI R1,0
.org 0x2481
    ST [0x8F2D],R0 ; dungeon_quest.c:2375      ST [c_64656C6179+0],R0
.org 0x2485
    LDI16 RP0,0x0000 ; dungeon_quest.c:2376      LDI16 RP0,0x0000
.org 0x2489
    LDI R1,0x00 ; dungeon_quest.c:2377      LDI R1,0
.org 0x248C
    STXI [RP3+6],R0 ; dungeon_quest.c:2378      STXI [RP3+6],R0
.org 0x248F
    JR +39 ; dungeon_quest.c:2379      JR L_227
.org 0x2491
    LDI16 RP0,0x8F50 ; dungeon_quest.c:2381      LDI16 RP0,c_616374697665
.org 0x2495
    LDXI R2,[RP3+6] ; dungeon_quest.c:2382      LDXI R2,[RP3+6]
.org 0x2498
    LDI R3,0x00 ; dungeon_quest.c:2383      LDI R3,0
.org 0x249B
    ADD16 RP0,RP1 ; dungeon_quest.c:2384      ADD16 RP0,RP1
.org 0x249D
    PUSH16 RP0 ; dungeon_quest.c:2385      PUSH16 RP0
.org 0x249F
    LDI16 RP0,0x0000 ; dungeon_quest.c:2386      LDI16 RP0,0x0000
.org 0x24A3
    LDI R1,0x00 ; dungeon_quest.c:2387      LDI R1,0
.org 0x24A6
    POP16 RP1 ; dungeon_quest.c:2388      POP16 RP1
.org 0x24A8
    STX [RP1],R0 ; dungeon_quest.c:2389      STX [RP1],R0
.org 0x24AA
    LDXI R0,[RP3+6] ; dungeon_quest.c:2391      LDXI R0,[RP3+6]
.org 0x24AD
    LDI R1,0x00 ; dungeon_quest.c:2392      LDI R1,0
.org 0x24B0
    INC16 RP0 ; dungeon_quest.c:2393      INC16 RP0
.org 0x24B2
    LDI R1,0x00 ; dungeon_quest.c:2394      LDI R1,0
.org 0x24B5
    STXI [RP3+6],R0 ; dungeon_quest.c:2395      STXI [RP3+6],R0
.org 0x24B8
    LDXI R0,[RP3+6] ; dungeon_quest.c:2397      LDXI R0,[RP3+6]
.org 0x24BB
    LDI R1,0x00 ; dungeon_quest.c:2398      LDI R1,0
.org 0x24BE
    LDI16 RP1,0x0004 ; dungeon_quest.c:2399      LDI16 RP1,0x0004
.org 0x24C2
    CMP16 RP0,RP1 ; dungeon_quest.c:2400      CMP16 RP0,RP1
.org 0x24C4
    BLT -53 ; dungeon_quest.c:2401      BLT L_224
.org 0x24C6
    CALL 0x18A9 ; dungeon_quest.c:2405      CALL c_626C616E6B
.org 0x24C9
    LDI16 RP0,0x0000 ; dungeon_quest.c:2406      LDI16 RP0,0x0000
.org 0x24CD
    LDI R1,0x00 ; dungeon_quest.c:2407      LDI R1,0
.org 0x24D0
    STXI [RP3+5],R0 ; dungeon_quest.c:2408      STXI [RP3+5],R0
.org 0x24D3
    JR +81 ; dungeon_quest.c:2409      JR L_232
.org 0x24D5
    LDI16 RP0,0x0000 ; dungeon_quest.c:2411      LDI16 RP0,0x0000
.org 0x24D9
    LDI R1,0x00 ; dungeon_quest.c:2412      LDI R1,0
.org 0x24DC
    STXI [RP3+4],R0 ; dungeon_quest.c:2413      STXI [RP3+4],R0
.org 0x24DF
    JR +41 ; dungeon_quest.c:2414      JR L_237
.org 0x24E1
    LDXI R0,[RP3+4] ; dungeon_quest.c:2416      LDXI R0,[RP3+4]
.org 0x24E4
    LDI R1,0x00 ; dungeon_quest.c:2417      LDI R1,0
.org 0x24E7
    LDI R1,0x00 ; dungeon_quest.c:2418      LDI R1,0
.org 0x24EA
    PUSH16 RP0 ; dungeon_quest.c:2419      PUSH16 RP0
.org 0x24EC
    LDXI R0,[RP3+5] ; dungeon_quest.c:2420      LDXI R0,[RP3+5]
.org 0x24EF
    LDI R1,0x00 ; dungeon_quest.c:2421      LDI R1,0
.org 0x24F2
    LDI R1,0x00 ; dungeon_quest.c:2422      LDI R1,0
.org 0x24F5
    PUSH16 RP0 ; dungeon_quest.c:2423      PUSH16 RP0
.org 0x24F7
    CALL 0x162A ; dungeon_quest.c:2424      CALL c_63656C6C
.org 0x24FA
    ADJSP +4 ; dungeon_quest.c:2425      ADJSP +4
.org 0x24FC
    LDXI R0,[RP3+4] ; dungeon_quest.c:2427      LDXI R0,[RP3+4]
.org 0x24FF
    LDI R1,0x00 ; dungeon_quest.c:2428      LDI R1,0
.org 0x2502
    INC16 RP0 ; dungeon_quest.c:2429      INC16 RP0
.org 0x2504
    LDI R1,0x00 ; dungeon_quest.c:2430      LDI R1,0
.org 0x2507
    STXI [RP3+4],R0 ; dungeon_quest.c:2431      STXI [RP3+4],R0
.org 0x250A
    LDXI R0,[RP3+4] ; dungeon_quest.c:2433      LDXI R0,[RP3+4]
.org 0x250D
    LDI R1,0x00 ; dungeon_quest.c:2434      LDI R1,0
.org 0x2510
    LDI16 RP1,0x0023 ; dungeon_quest.c:2435      LDI16 RP1,0x0023
.org 0x2514
    CMP16 RP0,RP1 ; dungeon_quest.c:2436      CMP16 RP0,RP1
.org 0x2516
    BLT -55 ; dungeon_quest.c:2437      BLT L_234
.org 0x2518
    LDXI R0,[RP3+5] ; dungeon_quest.c:2442      LDXI R0,[RP3+5]
.org 0x251B
    LDI R1,0x00 ; dungeon_quest.c:2443      LDI R1,0
.org 0x251E
    INC16 RP0 ; dungeon_quest.c:2444      INC16 RP0
.org 0x2520
    LDI R1,0x00 ; dungeon_quest.c:2445      LDI R1,0
.org 0x2523
    STXI [RP3+5],R0 ; dungeon_quest.c:2446      STXI [RP3+5],R0
.org 0x2526
    LDXI R0,[RP3+5] ; dungeon_quest.c:2448      LDXI R0,[RP3+5]
.org 0x2529
    LDI R1,0x00 ; dungeon_quest.c:2449      LDI R1,0
.org 0x252C
    LDI16 RP1,0x0017 ; dungeon_quest.c:2450      LDI16 RP1,0x0017
.org 0x2530
    CMP16 RP0,RP1 ; dungeon_quest.c:2451      CMP16 RP0,RP1
.org 0x2532
    BLT -95 ; dungeon_quest.c:2452      BLT L_229
.org 0x2534
    CALL 0x29BA ; dungeon_quest.c:2456      CALL c_687564
.org 0x2537
    LDI16 RP0,0x0002 ; dungeon_quest.c:2457      LDI16 RP0,0x0002
.org 0x253B
    LDI R1,0x00 ; dungeon_quest.c:2458      LDI R1,0
.org 0x253E
    PUSH16 RP0 ; dungeon_quest.c:2459      PUSH16 RP0
.org 0x2540
    LDI16 RP0,0x001C ; dungeon_quest.c:2460      LDI16 RP0,0x001C
.org 0x2544
    LDI R1,0x00 ; dungeon_quest.c:2461      LDI R1,0
.org 0x2547
    PUSH16 RP0 ; dungeon_quest.c:2462      PUSH16 RP0
.org 0x2549
    LDI16 RP0,0x4785 ; dungeon_quest.c:2463      LDI16 RP0,str_4
.org 0x254D
    PUSH16 RP0 ; dungeon_quest.c:2464      PUSH16 RP0
.org 0x254F
    CALL 0x1319 ; dungeon_quest.c:2465      CALL c_746578745F6174
.org 0x2552
    ADJSP +6 ; dungeon_quest.c:2466      ADJSP +6
.org 0x2554
    LDI16 RP0,0xF100 ; dungeon_quest.c:2467      LDI16 RP0,0xF100
.org 0x2558
    PUSH16 RP0 ; dungeon_quest.c:2468      PUSH16 RP0
.org 0x255A
    LDI16 RP0,0x0005 ; dungeon_quest.c:2469      LDI16 RP0,0x0005
.org 0x255E
    LDI R1,0x00 ; dungeon_quest.c:2470      LDI R1,0
.org 0x2561
    POP16 RP1 ; dungeon_quest.c:2471      POP16 RP1
.org 0x2563
    STX [RP1],R0 ; dungeon_quest.c:2472      STX [RP1],R0
.org 0x2565
    LDI16 RP0,0x0000 ; dungeon_quest.c:2474      LDI16 RP0,0
.org 0x2569
    LDI16 RP1,0x000C ; dungeon_quest.c:2476      LDI16 RP1,12
.org 0x256D
    ADD16 RP3,RP1 ; dungeon_quest.c:2477      ADD16 RP3,RP1
.org 0x256F
    RET ; dungeon_quest.c:2478      RET
.org 0x2570
    LDI16 RP1,0x000A ; dungeon_quest.c:2482      LDI16 RP1,10
.org 0x2574
    SUB16 RP3,RP1 ; dungeon_quest.c:2483      SUB16 RP3,RP1
.org 0x2576
    LDI16 RP1,0xA000 ; dungeon_quest.c:2484      LDI16 RP1,0xA000
.org 0x257A
    CMP16 RP3,RP1 ; dungeon_quest.c:2485      CMP16 RP3,RP1
.org 0x257C
    BHS +3 ; dungeon_quest.c:2486      BHS +3
.org 0x257E
    JMP 0x46FA ; dungeon_quest.c:2487      JMP __frame_fault
.org 0x2581
    LD R0,[0x8F67] ; dungeon_quest.c:2490      LD R0,[c_66616E666172655F636C6F636B]
.org 0x2585
    LDI R1,0x00 ; dungeon_quest.c:2491      LDI R1,0
.org 0x2588
    OR R0,R1 ; dungeon_quest.c:2492      OR R0,R1
.org 0x258A
    BEQ +23 ; dungeon_quest.c:2493      BEQ L_241
.org 0x258C
    LD R0,[0x8F67] ; dungeon_quest.c:2495      LD R0,[c_66616E666172655F636C6F636B]
.org 0x2590
    LDI R1,0x00 ; dungeon_quest.c:2496      LDI R1,0
.org 0x2593
    DEC16 RP0 ; dungeon_quest.c:2497      DEC16 RP0
.org 0x2595
    LDI R1,0x00 ; dungeon_quest.c:2498      LDI R1,0
.org 0x2598
    ST [0x8F67],R0 ; dungeon_quest.c:2499      ST [c_66616E666172655F636C6F636B+0],R0
.org 0x259C
    LDI16 RP0,0x0000 ; dungeon_quest.c:2500      LDI16 RP0,0
.org 0x25A0
    JMP 0x26A1 ; dungeon_quest.c:2501      JMP L_238
.org 0x25A3
    LD R0,[0x8F66] ; dungeon_quest.c:2505      LD R0,[c_66616E666172655F73746570]
.org 0x25A7
    LDI R1,0x00 ; dungeon_quest.c:2506      LDI R1,0
.org 0x25AA
    LDI16 RP1,0x000C ; dungeon_quest.c:2507      LDI16 RP1,0x000C
.org 0x25AE
    CMP16 RP0,RP1 ; dungeon_quest.c:2508      CMP16 RP0,RP1
.org 0x25B0
    BNE +24 ; dungeon_quest.c:2509      BNE L_244
.org 0x25B2
    CALL 0x1FF0 ; dungeon_quest.c:2511      CALL c_73696C656E6365
.org 0x25B5
    CALL 0x22EB ; dungeon_quest.c:2512      CALL c_7365747570
.org 0x25B8
    LDI16 RP0,0x0001 ; dungeon_quest.c:2513      LDI16 RP0,0x0001
.org 0x25BC
    LDI R1,0x00 ; dungeon_quest.c:2514      LDI R1,0
.org 0x25BF
    ST [0x8F27],R0 ; dungeon_quest.c:2515      ST [c_7374617465+0],R0
.org 0x25C3
    LDI16 RP0,0x0000 ; dungeon_quest.c:2516      LDI16 RP0,0
.org 0x25C7
    JMP 0x26A1 ; dungeon_quest.c:2517      JMP L_238
.org 0x25CA
    LDI16 RP0,0x0000 ; dungeon_quest.c:2521      LDI16 RP0,0x0000
.org 0x25CE
    LDI R1,0x00 ; dungeon_quest.c:2522      LDI R1,0
.org 0x25D1
    PUSH16 RP0 ; dungeon_quest.c:2523      PUSH16 RP0
.org 0x25D3
    LDI16 RP0,0x9150 ; dungeon_quest.c:2524      LDI16 RP0,c_66616E66617265
.org 0x25D7
    LD R2,[0x8F66] ; dungeon_quest.c:2525      LD R2,[c_66616E666172655F73746570]
.org 0x25DB
    LDI R3,0x00 ; dungeon_quest.c:2526      LDI R3,0
.org 0x25DE
    ADD16 RP0,RP1 ; dungeon_quest.c:2527      ADD16 RP0,RP1
.org 0x25E0
    LDX R0,[RP0] ; dungeon_quest.c:2528      LDX R0,[RP0]
.org 0x25E2
    LDI R1,0x00 ; dungeon_quest.c:2529      LDI R1,0
.org 0x25E5
    LDI R1,0x00 ; dungeon_quest.c:2530      LDI R1,0
.org 0x25E8
    PUSH16 RP0 ; dungeon_quest.c:2531      PUSH16 RP0
.org 0x25EA
    CALL 0x209C ; dungeon_quest.c:2532      CALL c_7468656D655F6E6F7465
.org 0x25ED
    ADJSP +4 ; dungeon_quest.c:2533      ADJSP +4
.org 0x25EF
    LDI16 RP0,0x0001 ; dungeon_quest.c:2535      LDI16 RP0,0x0001
.org 0x25F3
    LDI R1,0x00 ; dungeon_quest.c:2536      LDI R1,0
.org 0x25F6
    PUSH16 RP0 ; dungeon_quest.c:2537      PUSH16 RP0
.org 0x25F8
    LDI16 RP0,0x9150 ; dungeon_quest.c:2538      LDI16 RP0,c_66616E66617265
.org 0x25FC
    PUSH16 RP0 ; dungeon_quest.c:2539      PUSH16 RP0
.org 0x25FE
    LDI16 RP0,0x000C ; dungeon_quest.c:2540      LDI16 RP0,0x000C
.org 0x2602
    LD R2,[0x8F66] ; dungeon_quest.c:2541      LD R2,[c_66616E666172655F73746570]
.org 0x2606
    LDI R3,0x00 ; dungeon_quest.c:2542      LDI R3,0
.org 0x2609
    ADD16 RP0,RP1 ; dungeon_quest.c:2543      ADD16 RP0,RP1
.org 0x260B
    MOV16 RP1,RP0 ; dungeon_quest.c:2544      MOV16 RP1,RP0
.org 0x260D
    POP16 RP0 ; dungeon_quest.c:2545      POP16 RP0
.org 0x260F
    ADD16 RP0,RP1 ; dungeon_quest.c:2546      ADD16 RP0,RP1
.org 0x2611
    LDX R0,[RP0] ; dungeon_quest.c:2547      LDX R0,[RP0]
.org 0x2613
    LDI R1,0x00 ; dungeon_quest.c:2548      LDI R1,0
.org 0x2616
    LDI R1,0x00 ; dungeon_quest.c:2549      LDI R1,0
.org 0x2619
    PUSH16 RP0 ; dungeon_quest.c:2550      PUSH16 RP0
.org 0x261B
    CALL 0x209C ; dungeon_quest.c:2551      CALL c_7468656D655F6E6F7465
.org 0x261E
    ADJSP +4 ; dungeon_quest.c:2552      ADJSP +4
.org 0x2620
    LDI16 RP0,0x0003 ; dungeon_quest.c:2554      LDI16 RP0,0x0003
.org 0x2624
    LDI R1,0x00 ; dungeon_quest.c:2555      LDI R1,0
.org 0x2627
    PUSH16 RP0 ; dungeon_quest.c:2556      PUSH16 RP0
.org 0x2629
    LDI16 RP0,0x9150 ; dungeon_quest.c:2557      LDI16 RP0,c_66616E66617265
.org 0x262D
    PUSH16 RP0 ; dungeon_quest.c:2558      PUSH16 RP0
.org 0x262F
    LDI16 RP0,0x0018 ; dungeon_quest.c:2559      LDI16 RP0,0x0018
.org 0x2633
    LD R2,[0x8F66] ; dungeon_quest.c:2560      LD R2,[c_66616E666172655F73746570]
.org 0x2637
    LDI R3,0x00 ; dungeon_quest.c:2561      LDI R3,0
.org 0x263A
    ADD16 RP0,RP1 ; dungeon_quest.c:2562      ADD16 RP0,RP1
.org 0x263C
    MOV16 RP1,RP0 ; dungeon_quest.c:2563      MOV16 RP1,RP0
.org 0x263E
    POP16 RP0 ; dungeon_quest.c:2564      POP16 RP0
.org 0x2640
    ADD16 RP0,RP1 ; dungeon_quest.c:2565      ADD16 RP0,RP1
.org 0x2642
    LDX R0,[RP0] ; dungeon_quest.c:2566      LDX R0,[RP0]
.org 0x2644
    LDI R1,0x00 ; dungeon_quest.c:2567      LDI R1,0
.org 0x2647
    LDI R1,0x00 ; dungeon_quest.c:2568      LDI R1,0
.org 0x264A
    PUSH16 RP0 ; dungeon_quest.c:2569      PUSH16 RP0
.org 0x264C
    CALL 0x209C ; dungeon_quest.c:2570      CALL c_7468656D655F6E6F7465
.org 0x264F
    ADJSP +4 ; dungeon_quest.c:2571      ADJSP +4
.org 0x2651
    LDI16 RP0,0x0004 ; dungeon_quest.c:2573      LDI16 RP0,0x0004
.org 0x2655
    LDI R1,0x00 ; dungeon_quest.c:2574      LDI R1,0
.org 0x2658
    PUSH16 RP0 ; dungeon_quest.c:2575      PUSH16 RP0
.org 0x265A
    LDI16 RP0,0x9150 ; dungeon_quest.c:2576      LDI16 RP0,c_66616E66617265
.org 0x265E
    PUSH16 RP0 ; dungeon_quest.c:2577      PUSH16 RP0
.org 0x2660
    LDI16 RP0,0x0024 ; dungeon_quest.c:2578      LDI16 RP0,0x0024
.org 0x2664
    LD R2,[0x8F66] ; dungeon_quest.c:2579      LD R2,[c_66616E666172655F73746570]
.org 0x2668
    LDI R3,0x00 ; dungeon_quest.c:2580      LDI R3,0
.org 0x266B
    ADD16 RP0,RP1 ; dungeon_quest.c:2581      ADD16 RP0,RP1
.org 0x266D
    MOV16 RP1,RP0 ; dungeon_quest.c:2582      MOV16 RP1,RP0
.org 0x266F
    POP16 RP0 ; dungeon_quest.c:2583      POP16 RP0
.org 0x2671
    ADD16 RP0,RP1 ; dungeon_quest.c:2584      ADD16 RP0,RP1
.org 0x2673
    LDX R0,[RP0] ; dungeon_quest.c:2585      LDX R0,[RP0]
.org 0x2675
    LDI R1,0x00 ; dungeon_quest.c:2586      LDI R1,0
.org 0x2678
    LDI R1,0x00 ; dungeon_quest.c:2587      LDI R1,0
.org 0x267B
    PUSH16 RP0 ; dungeon_quest.c:2588      PUSH16 RP0
.org 0x267D
    CALL 0x209C ; dungeon_quest.c:2589      CALL c_7468656D655F6E6F7465
.org 0x2680
    ADJSP +4 ; dungeon_quest.c:2590      ADJSP +4
.org 0x2682
    LD R0,[0x8F66] ; dungeon_quest.c:2592      LD R0,[c_66616E666172655F73746570]
.org 0x2686
    LDI R1,0x00 ; dungeon_quest.c:2593      LDI R1,0
.org 0x2689
    INC16 RP0 ; dungeon_quest.c:2594      INC16 RP0
.org 0x268B
    LDI R1,0x00 ; dungeon_quest.c:2595      LDI R1,0
.org 0x268E
    ST [0x8F66],R0 ; dungeon_quest.c:2596      ST [c_66616E666172655F73746570+0],R0
.org 0x2692
    LDI16 RP0,0x0008 ; dungeon_quest.c:2597      LDI16 RP0,0x0008
.org 0x2696
    LDI R1,0x00 ; dungeon_quest.c:2598      LDI R1,0
.org 0x2699
    ST [0x8F67],R0 ; dungeon_quest.c:2599      ST [c_66616E666172655F636C6F636B+0],R0
.org 0x269D
    LDI16 RP0,0x0000 ; dungeon_quest.c:2601      LDI16 RP0,0
.org 0x26A1
    LDI16 RP1,0x000A ; dungeon_quest.c:2603      LDI16 RP1,10
.org 0x26A5
    ADD16 RP3,RP1 ; dungeon_quest.c:2604      ADD16 RP3,RP1
.org 0x26A7
    RET ; dungeon_quest.c:2605      RET
.org 0x26A8
    LDI16 RP1,0x0008 ; dungeon_quest.c:2609      LDI16 RP1,8
.org 0x26AC
    SUB16 RP3,RP1 ; dungeon_quest.c:2610      SUB16 RP3,RP1
.org 0x26AE
    LDI16 RP1,0xA000 ; dungeon_quest.c:2611      LDI16 RP1,0xA000
.org 0x26B2
    CMP16 RP3,RP1 ; dungeon_quest.c:2612      CMP16 RP3,RP1
.org 0x26B4
    BHS +3 ; dungeon_quest.c:2613      BHS +3
.org 0x26B6
    JMP 0x46FA ; dungeon_quest.c:2614      JMP __frame_fault
.org 0x26B9
    LD R0,[0x8F65] ; dungeon_quest.c:2616      LD R0,[c_73686F745F6C656674]
.org 0x26BD
    LDI R1,0x00 ; dungeon_quest.c:2617      LDI R1,0
.org 0x26C0
    OR R0,R1 ; dungeon_quest.c:2618      OR R0,R1
.org 0x26C2
    BEQ +5 ; dungeon_quest.c:2619      BEQ L_250
.org 0x26C4
    CALL 0x1E7B ; dungeon_quest.c:2621      CALL c_73686F745F757064617465
.org 0x26C7
    JR +14 ; dungeon_quest.c:2622      JR L_251
.org 0x26C9
    LDI16 RP0,0x0006 ; dungeon_quest.c:2624      LDI16 RP0,0x0006
.org 0x26CD
    LDI R1,0x00 ; dungeon_quest.c:2625      LDI R1,0
.org 0x26D0
    PUSH16 RP0 ; dungeon_quest.c:2626      PUSH16 RP0
.org 0x26D2
    CALL 0x1DE1 ; dungeon_quest.c:2627      CALL c_6B696C6C5F766F696365
.org 0x26D5
    ADJSP +2 ; dungeon_quest.c:2628      ADJSP +2
.org 0x26D7
    LD R0,[0x8F5A] ; dungeon_quest.c:2630      LD R0,[c_66785F6C656674]
.org 0x26DB
    LDI R1,0x00 ; dungeon_quest.c:2631      LDI R1,0
.org 0x26DE
    OR R0,R1 ; dungeon_quest.c:2632      OR R0,R1
.org 0x26E0
    BEQ +51 ; dungeon_quest.c:2633      BEQ L_252
.org 0x26E2
    LD R0,[0x8F5A] ; dungeon_quest.c:2635      LD R0,[c_66785F6C656674]
.org 0x26E6
    LDI R1,0x00 ; dungeon_quest.c:2636      LDI R1,0
.org 0x26E9
    DEC16 RP0 ; dungeon_quest.c:2637      DEC16 RP0
.org 0x26EB
    LDI R1,0x00 ; dungeon_quest.c:2638      LDI R1,0
.org 0x26EE
    ST [0x8F5A],R0 ; dungeon_quest.c:2639      ST [c_66785F6C656674+0],R0
.org 0x26F2
    LD R0,[0x8F5A] ; dungeon_quest.c:2640      LD R0,[c_66785F6C656674]
.org 0x26F6
    LDI R1,0x00 ; dungeon_quest.c:2641      LDI R1,0
.org 0x26F9
    OR R0,R1 ; dungeon_quest.c:2642      OR R0,R1
.org 0x26FB
    LDI16 RP0,0x0000 ; dungeon_quest.c:2643      LDI16 RP0,0
.org 0x26FF
    BNE +2 ; dungeon_quest.c:2644      BNE +2
.org 0x2701
    INC16 RP0 ; dungeon_quest.c:2645      INC16 RP0
.org 0x2703
    OR R0,R1 ; dungeon_quest.c:2646      OR R0,R1
.org 0x2705
    BEQ +14 ; dungeon_quest.c:2647      BEQ L_255
.org 0x2707
    LDI16 RP0,0x0002 ; dungeon_quest.c:2649      LDI16 RP0,0x0002
.org 0x270B
    LDI R1,0x00 ; dungeon_quest.c:2650      LDI R1,0
.org 0x270E
    PUSH16 RP0 ; dungeon_quest.c:2651      PUSH16 RP0
.org 0x2710
    CALL 0x1DE1 ; dungeon_quest.c:2652      CALL c_6B696C6C5F766F696365
.org 0x2713
    ADJSP +2 ; dungeon_quest.c:2653      ADJSP +2
.org 0x2715
    LD R0,[0x8F27] ; dungeon_quest.c:2657      LD R0,[c_7374617465]
.org 0x2719
    LDI R1,0x00 ; dungeon_quest.c:2658      LDI R1,0
.org 0x271C
    OR R0,R1 ; dungeon_quest.c:2659      OR R0,R1
.org 0x271E
    BNE +5 ; dungeon_quest.c:2660      BNE L_257
.org 0x2720
    CALL 0x2185 ; dungeon_quest.c:2662      CALL c_7468656D655F6D75736963
.org 0x2723
    JR +38 ; dungeon_quest.c:2663      JR L_258
.org 0x2725
    LD R0,[0x8F27] ; dungeon_quest.c:2665      LD R0,[c_7374617465]
.org 0x2729
    LDI R1,0x00 ; dungeon_quest.c:2666      LDI R1,0
.org 0x272C
    LDI16 RP1,0x0001 ; dungeon_quest.c:2667      LDI16 RP1,0x0001
.org 0x2730
    CMP16 RP0,RP1 ; dungeon_quest.c:2668      CMP16 RP0,RP1
.org 0x2732
    BNE +5 ; dungeon_quest.c:2669      BNE L_259
.org 0x2734
    CALL 0x1D0E ; dungeon_quest.c:2671      CALL c_67616D65706C61795F6D75736963
.org 0x2737
    JR +18 ; dungeon_quest.c:2672      JR L_260
.org 0x2739
    LD R0,[0x8F27] ; dungeon_quest.c:2674      LD R0,[c_7374617465]
.org 0x273D
    LDI R1,0x00 ; dungeon_quest.c:2675      LDI R1,0
.org 0x2740
    LDI16 RP1,0x0004 ; dungeon_quest.c:2676      LDI16 RP1,0x0004
.org 0x2744
    CMP16 RP0,RP1 ; dungeon_quest.c:2677      CMP16 RP0,RP1
.org 0x2746
    BNE +3 ; dungeon_quest.c:2678      BNE L_261
.org 0x2748
    CALL 0x2570 ; dungeon_quest.c:2680      CALL c_66616E666172655F6D75736963
.org 0x274B
    LDI16 RP0,0x0000 ; dungeon_quest.c:2685      LDI16 RP0,0
.org 0x274F
    LDI16 RP1,0x0008 ; dungeon_quest.c:2687      LDI16 RP1,8
.org 0x2753
    ADD16 RP3,RP1 ; dungeon_quest.c:2688      ADD16 RP3,RP1
.org 0x2755
    RET ; dungeon_quest.c:2689      RET
.org 0x2756
    LDI16 RP1,0x0008 ; dungeon_quest.c:2693      LDI16 RP1,8
.org 0x275A
    SUB16 RP3,RP1 ; dungeon_quest.c:2694      SUB16 RP3,RP1
.org 0x275C
    LDI16 RP1,0xA000 ; dungeon_quest.c:2695      LDI16 RP1,0xA000
.org 0x2760
    CMP16 RP3,RP1 ; dungeon_quest.c:2696      CMP16 RP3,RP1
.org 0x2762
    BHS +3 ; dungeon_quest.c:2697      BHS +3
.org 0x2764
    JMP 0x46FA ; dungeon_quest.c:2698      JMP __frame_fault
.org 0x2767
    LDI16 RP0,0x0000 ; dungeon_quest.c:2702      LDI16 RP0,0x0000
.org 0x276B
    LDI R1,0x00 ; dungeon_quest.c:2703      LDI R1,0
.org 0x276E
    STXI [RP3+2],R0 ; dungeon_quest.c:2704      STXI [RP3+2],R0
.org 0x2771
    JMP 0x282C ; dungeon_quest.c:2705      JMP L_272
.org 0x2774
    CALL 0x0F9A ; dungeon_quest.c:2707      CALL c_61686E385F6B6579
.org 0x2777
    STXI16 [RP3+0],RP0 ; dungeon_quest.c:2708      STXI16 [RP3+0],RP0
.org 0x277A
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:2709      LDXI16 RP0,[RP3+0]
.org 0x277D
    LDI16 RP1,0xFFFF ; dungeon_quest.c:2710      LDI16 RP1,0xFFFF
.org 0x2781
    CMP16 RP0,RP1 ; dungeon_quest.c:2711      CMP16 RP0,RP1
.org 0x2783
    BNE +7 ; dungeon_quest.c:2712      BNE L_274
.org 0x2785
    LDI16 RP0,0x0000 ; dungeon_quest.c:2714      LDI16 RP0,0
.org 0x2789
    JMP 0x2841 ; dungeon_quest.c:2715      JMP L_263
.org 0x278C
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:2717      LDXI16 RP0,[RP3+0]
.org 0x278F
    LDI16 RP1,0x00F0 ; dungeon_quest.c:2718      LDI16 RP1,0x00F0
.org 0x2793
    CMP16 RP0,RP1 ; dungeon_quest.c:2719      CMP16 RP0,RP1
.org 0x2795
    BNE +14 ; dungeon_quest.c:2720      BNE L_276
.org 0x2797
    LDI16 RP0,0x0001 ; dungeon_quest.c:2722      LDI16 RP0,0x0001
.org 0x279B
    LDI R1,0x00 ; dungeon_quest.c:2723      LDI R1,0
.org 0x279E
    ST [0x8F5F],R0 ; dungeon_quest.c:2724      ST [c_6B65795F627265616B+0],R0
.org 0x27A2
    JMP 0x281E ; dungeon_quest.c:2725      JMP L_277
.org 0x27A5
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:2727      LDXI16 RP0,[RP3+0]
.org 0x27A8
    LDI16 RP1,0x00E0 ; dungeon_quest.c:2728      LDI16 RP1,0x00E0
.org 0x27AC
    CMP16 RP0,RP1 ; dungeon_quest.c:2729      CMP16 RP0,RP1
.org 0x27AE
    BNE +13 ; dungeon_quest.c:2730      BNE L_278
.org 0x27B0
    LDI16 RP0,0x0001 ; dungeon_quest.c:2732      LDI16 RP0,0x0001
.org 0x27B4
    LDI R1,0x00 ; dungeon_quest.c:2733      LDI R1,0
.org 0x27B7
    ST [0x8F60],R0 ; dungeon_quest.c:2734      ST [c_6B65795F657874+0],R0
.org 0x27BB
    JR +97 ; dungeon_quest.c:2735      JR L_279
.org 0x27BD
    LDXI16 RP0,[RP3+0] ; dungeon_quest.c:2737      LDXI16 RP0,[RP3+0]
.org 0x27C0
    LDI16 RP1,0x0029 ; dungeon_quest.c:2738      LDI16 RP1,0x0029
.org 0x27C4
    CMP16 RP0,RP1 ; dungeon_quest.c:2739      CMP16 RP0,RP1
.org 0x27C6
    BNE +29 ; dungeon_quest.c:2740      BNE L_283
.org 0x27C8
    LD R0,[0x8F60] ; dungeon_quest.c:2742      LD R0,[c_6B65795F657874]
.org 0x27CC
    LDI R1,0x00 ; dungeon_quest.c:2743      LDI R1,0
.org 0x27CF
    OR R0,R1 ; dungeon_quest.c:2744      OR R0,R1
.org 0x27D1
    LDI16 RP0,0x0000 ; dungeon_quest.c:2745      LDI16 RP0,0
.org 0x27D5
    BNE +2 ; dungeon_quest.c:2746      BNE +2
.org 0x27D7
    INC16 RP0 ; dungeon_quest.c:2747      INC16 RP0
.org 0x27D9
    OR R0,R1 ; dungeon_quest.c:2748      OR R0,R1
.org 0x27DB
    LDI16 RP0,0x0000 ; dungeon_quest.c:2749      LDI16 RP0,0
.org 0x27DF
    BEQ +2 ; dungeon_quest.c:2750      BEQ +2
.org 0x27E1
    INC16 RP0 ; dungeon_quest.c:2751      INC16 RP0
.org 0x27E3
    JR +4 ; dungeon_quest.c:2752      JR L_284
.org 0x27E5
    LDI16 RP0,0x0000 ; dungeon_quest.c:2754      LDI16 RP0,0
.org 0x27E9
    OR R0,R1 ; dungeon_quest.c:2756      OR R0,R1
.org 0x27EB
    BEQ +27 ; dungeon_quest.c:2757      BEQ L_281
.org 0x27ED
    LD R0,[0x8F5F] ; dungeon_quest.c:2759      LD R0,[c_6B65795F627265616B]
.org 0x27F1
    LDI R1,0x00 ; dungeon_quest.c:2760      LDI R1,0
.org 0x27F4
    OR R0,R1 ; dungeon_quest.c:2761      OR R0,R1
.org 0x27F6
    LDI16 RP0,0x0000 ; dungeon_quest.c:2762      LDI16 RP0,0
.org 0x27FA
    BNE +2 ; dungeon_quest.c:2763      BNE +2
.org 0x27FC
    INC16 RP0 ; dungeon_quest.c:2764      INC16 RP0
.org 0x27FE
    LDI R1,0x00 ; dungeon_quest.c:2765      LDI R1,0
.org 0x2801
    LDI R1,0x00 ; dungeon_quest.c:2766      LDI R1,0
.org 0x2804
    ST [0x8F5E],R0 ; dungeon_quest.c:2767      ST [c_73706163655F646F776E+0],R0
.org 0x2808
    LDI16 RP0,0x0000 ; dungeon_quest.c:2769      LDI16 RP0,0x0000
.org 0x280C
    LDI R1,0x00 ; dungeon_quest.c:2770      LDI R1,0
.org 0x280F
    ST [0x8F5F],R0 ; dungeon_quest.c:2771      ST [c_6B65795F627265616B+0],R0
.org 0x2813
    LDI16 RP0,0x0000 ; dungeon_quest.c:2772      LDI16 RP0,0x0000
.org 0x2817
    LDI R1,0x00 ; dungeon_quest.c:2773      LDI R1,0
.org 0x281A
    ST [0x8F60],R0 ; dungeon_quest.c:2774      ST [c_6B65795F657874+0],R0
.org 0x281E
    LDXI R0,[RP3+2] ; dungeon_quest.c:2780      LDXI R0,[RP3+2]
.org 0x2821
    LDI R1,0x00 ; dungeon_quest.c:2781      LDI R1,0
.org 0x2824
    INC16 RP0 ; dungeon_quest.c:2782      INC16 RP0
.org 0x2826
    LDI R1,0x00 ; dungeon_quest.c:2783      LDI R1,0
.org 0x2829
    STXI [RP3+2],R0 ; dungeon_quest.c:2784      STXI [RP3+2],R0
.org 0x282C
    LDXI R0,[RP3+2] ; dungeon_quest.c:2786      LDXI R0,[RP3+2]
.org 0x282F
    LDI R1,0x00 ; dungeon_quest.c:2787      LDI R1,0
.org 0x2832
    LDI16 RP1,0x0008 ; dungeon_quest.c:2788      LDI16 RP1,0x0008
.org 0x2836
    CMP16 RP0,RP1 ; dungeon_quest.c:2789      CMP16 RP0,RP1
.org 0x2838
    BGE +3 ; dungeon_quest.c:2790      BGE +3
.org 0x283A
    JMP 0x2774 ; dungeon_quest.c:2791      JMP L_269
.org 0x283D
    LDI16 RP0,0x0000 ; dungeon_quest.c:2795      LDI16 RP0,0
.org 0x2841
    LDI16 RP1,0x0008 ; dungeon_quest.c:2797      LDI16 RP1,8
.org 0x2845
    ADD16 RP3,RP1 ; dungeon_quest.c:2798      ADD16 RP3,RP1
.org 0x2847
    RET ; dungeon_quest.c:2799      RET
.org 0x2848
    LDI16 RP1,0x000C ; dungeon_quest.c:2803      LDI16 RP1,12
.org 0x284C
    SUB16 RP3,RP1 ; dungeon_quest.c:2804      SUB16 RP3,RP1
.org 0x284E
    LDI16 RP1,0xA000 ; dungeon_quest.c:2805      LDI16 RP1,0xA000
.org 0x2852
    CMP16 RP3,RP1 ; dungeon_quest.c:2806      CMP16 RP3,RP1
.org 0x2854
    BHS +3 ; dungeon_quest.c:2807      BHS +3
.org 0x2856
    JMP 0x46FA ; dungeon_quest.c:2808      JMP __frame_fault
.org 0x2859
    LD R0,[0x8F5D] ; dungeon_quest.c:2811      LD R0,[c_696E74726F5F7469636B]
.org 0x285D
    LDI R1,0x00 ; dungeon_quest.c:2812      LDI R1,0
.org 0x2860
    INC16 RP0 ; dungeon_quest.c:2813      INC16 RP0
.org 0x2862
    LDI R1,0x00 ; dungeon_quest.c:2814      LDI R1,0
.org 0x2865
    ST [0x8F5D],R0 ; dungeon_quest.c:2815      ST [c_696E74726F5F7469636B+0],R0
.org 0x2869
    LD R0,[0x8F5D] ; dungeon_quest.c:2816      LD R0,[c_696E74726F5F7469636B]
.org 0x286D
    LDI R1,0x00 ; dungeon_quest.c:2817      LDI R1,0
.org 0x2870
    ANDI R0,0x07 ; dungeon_quest.c:2818      ANDI R0,7
.org 0x2873
    LDI R1,0x00 ; dungeon_quest.c:2819      LDI R1,0
.org 0x2876
    OR R0,R1 ; dungeon_quest.c:2820      OR R0,R1
.org 0x2878
    BEQ +7 ; dungeon_quest.c:2821      BEQ L_289
.org 0x287A
    LDI16 RP0,0x0000 ; dungeon_quest.c:2823      LDI16 RP0,0
.org 0x287E
    JMP 0x29B3 ; dungeon_quest.c:2824      JMP L_285
.org 0x2881
    LD R0,[0x8F5D] ; dungeon_quest.c:2826      LD R0,[c_696E74726F5F7469636B]
.org 0x2885
    LDI R1,0x00 ; dungeon_quest.c:2827      LDI R1,0
.org 0x2888
    SAR R1 ; dungeon_quest.c:2828      SAR R1
.org 0x288A
    RCR R0 ; dungeon_quest.c:2829      RCR R0
.org 0x288C
    SAR R1 ; dungeon_quest.c:2830      SAR R1
.org 0x288E
    RCR R0 ; dungeon_quest.c:2831      RCR R0
.org 0x2890
    SAR R1 ; dungeon_quest.c:2832      SAR R1
.org 0x2892
    RCR R0 ; dungeon_quest.c:2833      RCR R0
.org 0x2894
    ANDI R0,0x0F ; dungeon_quest.c:2834      ANDI R0,15
.org 0x2897
    LDI R1,0x00 ; dungeon_quest.c:2835      LDI R1,0
.org 0x289A
    LDI R1,0x00 ; dungeon_quest.c:2836      LDI R1,0
.org 0x289D
    LDI R1,0x00 ; dungeon_quest.c:2837      LDI R1,0
.org 0x28A0
    STXI [RP3+0],R0 ; dungeon_quest.c:2838      STXI [RP3+0],R0
.org 0x28A3
    LDI16 RP0,0xD780 ; dungeon_quest.c:2839      LDI16 RP0,0xD780
.org 0x28A7
    PUSH16 RP0 ; dungeon_quest.c:2840      PUSH16 RP0
.org 0x28A9
    LDI16 RP0,0x0002 ; dungeon_quest.c:2841      LDI16 RP0,0x0002
.org 0x28AD
    PUSH16 RP0 ; dungeon_quest.c:2842      PUSH16 RP0
.org 0x28AF
    LDI16 RP0,0x000C ; dungeon_quest.c:2843      LDI16 RP0,0x000C
.org 0x28B3
    LDXI R2,[RP3+0] ; dungeon_quest.c:2844      LDXI R2,[RP3+0]
.org 0x28B6
    LDI R3,0x00 ; dungeon_quest.c:2845      LDI R3,0
.org 0x28B9
    ADD16 RP0,RP1 ; dungeon_quest.c:2846      ADD16 RP0,RP1
.org 0x28BB
    MOV16 RP1,RP0 ; dungeon_quest.c:2847      MOV16 RP1,RP0
.org 0x28BD
    POP16 RP0 ; dungeon_quest.c:2848      POP16 RP0
.org 0x28BF
    CALL 0x46FD ; dungeon_quest.c:2849      CALL __mul
.org 0x28C2
    MOV16 RP1,RP0 ; dungeon_quest.c:2850      MOV16 RP1,RP0
.org 0x28C4
    POP16 RP0 ; dungeon_quest.c:2851      POP16 RP0
.org 0x28C6
    ADD16 RP0,RP1 ; dungeon_quest.c:2852      ADD16 RP0,RP1
.org 0x28C8
    PUSH16 RP0 ; dungeon_quest.c:2853      PUSH16 RP0
.org 0x28CA
    CALL 0x11B7 ; dungeon_quest.c:2854      CALL c_61646472657373
.org 0x28CD
    ADJSP +2 ; dungeon_quest.c:2855      ADJSP +2
.org 0x28CF
    LDI16 RP0,0x0003 ; dungeon_quest.c:2856      LDI16 RP0,0x0003
.org 0x28D3
    LDI R1,0x00 ; dungeon_quest.c:2857      LDI R1,0
.org 0x28D6
    PUSH16 RP0 ; dungeon_quest.c:2858      PUSH16 RP0
.org 0x28D8
    CALL 0x1204 ; dungeon_quest.c:2859      CALL c_74696C65
.org 0x28DB
    ADJSP +2 ; dungeon_quest.c:2860      ADJSP +2
.org 0x28DD
    LDI16 RP0,0xD780 ; dungeon_quest.c:2861      LDI16 RP0,0xD780
.org 0x28E1
    PUSH16 RP0 ; dungeon_quest.c:2862      PUSH16 RP0
.org 0x28E3
    LDI16 RP0,0x0002 ; dungeon_quest.c:2863      LDI16 RP0,0x0002
.org 0x28E7
    PUSH16 RP0 ; dungeon_quest.c:2864      PUSH16 RP0
.org 0x28E9
    LDI16 RP0,0x000C ; dungeon_quest.c:2865      LDI16 RP0,0x000C
.org 0x28ED
    PUSH16 RP0 ; dungeon_quest.c:2866      PUSH16 RP0
.org 0x28EF
    LDXI R0,[RP3+0] ; dungeon_quest.c:2867      LDXI R0,[RP3+0]
.org 0x28F2
    LDI R1,0x00 ; dungeon_quest.c:2868      LDI R1,0
.org 0x28F5
    LDI16 RP1,0x000F ; dungeon_quest.c:2869      LDI16 RP1,0x000F
.org 0x28F9
    ADD16 RP0,RP1 ; dungeon_quest.c:2870      ADD16 RP0,RP1
.org 0x28FB
    ANDI R0,0x0F ; dungeon_quest.c:2871      ANDI R0,15
.org 0x28FE
    LDI R1,0x00 ; dungeon_quest.c:2872      LDI R1,0
.org 0x2901
    MOV16 RP1,RP0 ; dungeon_quest.c:2873      MOV16 RP1,RP0
.org 0x2903
    POP16 RP0 ; dungeon_quest.c:2874      POP16 RP0
.org 0x2905
    ADD16 RP0,RP1 ; dungeon_quest.c:2875      ADD16 RP0,RP1
.org 0x2907
    MOV16 RP1,RP0 ; dungeon_quest.c:2876      MOV16 RP1,RP0
.org 0x2909
    POP16 RP0 ; dungeon_quest.c:2877      POP16 RP0
.org 0x290B
    CALL 0x46FD ; dungeon_quest.c:2878      CALL __mul
.org 0x290E
    MOV16 RP1,RP0 ; dungeon_quest.c:2879      MOV16 RP1,RP0
.org 0x2910
    POP16 RP0 ; dungeon_quest.c:2880      POP16 RP0
.org 0x2912
    ADD16 RP0,RP1 ; dungeon_quest.c:2881      ADD16 RP0,RP1
.org 0x2914
    PUSH16 RP0 ; dungeon_quest.c:2882      PUSH16 RP0
.org 0x2916
    CALL 0x11B7 ; dungeon_quest.c:2883      CALL c_61646472657373
.org 0x2919
    ADJSP +2 ; dungeon_quest.c:2884      ADJSP +2
.org 0x291B
    LDI16 RP0,0x0000 ; dungeon_quest.c:2885      LDI16 RP0,0x0000
.org 0x291F
    LDI R1,0x00 ; dungeon_quest.c:2886      LDI R1,0
.org 0x2922
    PUSH16 RP0 ; dungeon_quest.c:2887      PUSH16 RP0
.org 0x2924
    CALL 0x1204 ; dungeon_quest.c:2888      CALL c_74696C65
.org 0x2927
    ADJSP +2 ; dungeon_quest.c:2889      ADJSP +2
.org 0x2929
    LDI16 RP0,0xE100 ; dungeon_quest.c:2890      LDI16 RP0,0xE100
.org 0x292D
    PUSH16 RP0 ; dungeon_quest.c:2891      PUSH16 RP0
.org 0x292F
    LDI16 RP0,0x0002 ; dungeon_quest.c:2892      LDI16 RP0,0x0002
.org 0x2933
    PUSH16 RP0 ; dungeon_quest.c:2893      PUSH16 RP0
.org 0x2935
    LDI16 RP0,0x001B ; dungeon_quest.c:2894      LDI16 RP0,0x001B
.org 0x2939
    LDXI R2,[RP3+0] ; dungeon_quest.c:2895      LDXI R2,[RP3+0]
.org 0x293C
    LDI R3,0x00 ; dungeon_quest.c:2896      LDI R3,0
.org 0x293F
    SUB16 RP0,RP1 ; dungeon_quest.c:2897      SUB16 RP0,RP1
.org 0x2941
    MOV16 RP1,RP0 ; dungeon_quest.c:2898      MOV16 RP1,RP0
.org 0x2943
    POP16 RP0 ; dungeon_quest.c:2899      POP16 RP0
.org 0x2945
    CALL 0x46FD ; dungeon_quest.c:2900      CALL __mul
.org 0x2948
    MOV16 RP1,RP0 ; dungeon_quest.c:2901      MOV16 RP1,RP0
.org 0x294A
    POP16 RP0 ; dungeon_quest.c:2902      POP16 RP0
.org 0x294C
    ADD16 RP0,RP1 ; dungeon_quest.c:2903      ADD16 RP0,RP1
.org 0x294E
    PUSH16 RP0 ; dungeon_quest.c:2904      PUSH16 RP0
.org 0x2950
    CALL 0x11B7 ; dungeon_quest.c:2905      CALL c_61646472657373
.org 0x2953
    ADJSP +2 ; dungeon_quest.c:2906      ADJSP +2
.org 0x2955
    LDI16 RP0,0x0007 ; dungeon_quest.c:2907      LDI16 RP0,0x0007
.org 0x2959
    LDI R1,0x00 ; dungeon_quest.c:2908      LDI R1,0
.org 0x295C
    PUSH16 RP0 ; dungeon_quest.c:2909      PUSH16 RP0
.org 0x295E
    CALL 0x1204 ; dungeon_quest.c:2910      CALL c_74696C65
.org 0x2961
    ADJSP +2 ; dungeon_quest.c:2911      ADJSP +2
.org 0x2963
    LDI16 RP0,0xE100 ; dungeon_quest.c:2912      LDI16 RP0,0xE100
.org 0x2967
    PUSH16 RP0 ; dungeon_quest.c:2913      PUSH16 RP0
.org 0x2969
    LDI16 RP0,0x0002 ; dungeon_quest.c:2914      LDI16 RP0,0x0002
.org 0x296D
    PUSH16 RP0 ; dungeon_quest.c:2915      PUSH16 RP0
.org 0x296F
    LDI16 RP0,0x001B ; dungeon_quest.c:2916      LDI16 RP0,0x001B
.org 0x2973
    PUSH16 RP0 ; dungeon_quest.c:2917      PUSH16 RP0
.org 0x2975
    LDXI R0,[RP3+0] ; dungeon_quest.c:2918      LDXI R0,[RP3+0]
.org 0x2978
    LDI R1,0x00 ; dungeon_quest.c:2919      LDI R1,0
.org 0x297B
    LDI16 RP1,0x000F ; dungeon_quest.c:2920      LDI16 RP1,0x000F
.org 0x297F
    ADD16 RP0,RP1 ; dungeon_quest.c:2921      ADD16 RP0,RP1
.org 0x2981
    ANDI R0,0x0F ; dungeon_quest.c:2922      ANDI R0,15
.org 0x2984
    LDI R1,0x00 ; dungeon_quest.c:2923      LDI R1,0
.org 0x2987
    MOV16 RP1,RP0 ; dungeon_quest.c:2924      MOV16 RP1,RP0
.org 0x2989
    POP16 RP0 ; dungeon_quest.c:2925      POP16 RP0
.org 0x298B
    SUB16 RP0,RP1 ; dungeon_quest.c:2926      SUB16 RP0,RP1
.org 0x298D
    MOV16 RP1,RP0 ; dungeon_quest.c:2927      MOV16 RP1,RP0
.org 0x298F
    POP16 RP0 ; dungeon_quest.c:2928      POP16 RP0
.org 0x2991
    CALL 0x46FD ; dungeon_quest.c:2929      CALL __mul
.org 0x2994
    MOV16 RP1,RP0 ; dungeon_quest.c:2930      MOV16 RP1,RP0
.org 0x2996
    POP16 RP0 ; dungeon_quest.c:2931      POP16 RP0
.org 0x2998
    ADD16 RP0,RP1 ; dungeon_quest.c:2932      ADD16 RP0,RP1
.org 0x299A
    PUSH16 RP0 ; dungeon_quest.c:2933      PUSH16 RP0
.org 0x299C
    CALL 0x11B7 ; dungeon_quest.c:2934      CALL c_61646472657373
.org 0x299F
    ADJSP +2 ; dungeon_quest.c:2935      ADJSP +2
.org 0x29A1
    LDI16 RP0,0x0000 ; dungeon_quest.c:2936      LDI16 RP0,0x0000
.org 0x29A5
    LDI R1,0x00 ; dungeon_quest.c:2937      LDI R1,0
.org 0x29A8
    PUSH16 RP0 ; dungeon_quest.c:2938      PUSH16 RP0
.org 0x29AA
    CALL 0x1204 ; dungeon_quest.c:2939      CALL c_74696C65
.org 0x29AD
    ADJSP +2 ; dungeon_quest.c:2940      ADJSP +2
.org 0x29AF
    LDI16 RP0,0x0000 ; dungeon_quest.c:2942      LDI16 RP0,0
.org 0x29B3
    LDI16 RP1,0x000C ; dungeon_quest.c:2944      LDI16 RP1,12
.org 0x29B7
    ADD16 RP3,RP1 ; dungeon_quest.c:2945      ADD16 RP3,RP1
.org 0x29B9
    RET ; dungeon_quest.c:2946      RET
.org 0x29BA
    LDI16 RP1,0x000C ; dungeon_quest.c:2950      LDI16 RP1,12
.org 0x29BE
    SUB16 RP3,RP1 ; dungeon_quest.c:2951      SUB16 RP3,RP1
.org 0x29C0
    LDI16 RP1,0xA000 ; dungeon_quest.c:2952      LDI16 RP1,0xA000
.org 0x29C4
    CMP16 RP3,RP1 ; dungeon_quest.c:2953      CMP16 RP3,RP1
.org 0x29C6
    BHS +3 ; dungeon_quest.c:2954      BHS +3
.org 0x29C8
    JMP 0x46FA ; dungeon_quest.c:2955      JMP __frame_fault
.org 0x29CB
    LDI16 RP0,0x0002 ; dungeon_quest.c:2957      LDI16 RP0,0x0002
.org 0x29CF
    LDI R1,0x00 ; dungeon_quest.c:2958      LDI R1,0
.org 0x29D2
    PUSH16 RP0 ; dungeon_quest.c:2959      PUSH16 RP0
.org 0x29D4
    LDI16 RP0,0x0001 ; dungeon_quest.c:2960      LDI16 RP0,0x0001
.org 0x29D8
    LDI R1,0x00 ; dungeon_quest.c:2961      LDI R1,0
.org 0x29DB
    PUSH16 RP0 ; dungeon_quest.c:2962      PUSH16 RP0
.org 0x29DD
    LDI16 RP0,0x4773 ; dungeon_quest.c:2963      LDI16 RP0,str_0
.org 0x29E1
    PUSH16 RP0 ; dungeon_quest.c:2964      PUSH16 RP0
.org 0x29E3
    CALL 0x1319 ; dungeon_quest.c:2965      CALL c_746578745F6174
.org 0x29E6
    ADJSP +6 ; dungeon_quest.c:2966      ADJSP +6
.org 0x29E8
    LDI16 RP0,0x0008 ; dungeon_quest.c:2967      LDI16 RP0,0x0008
.org 0x29EC
    LDI R1,0x00 ; dungeon_quest.c:2968      LDI R1,0
.org 0x29EF
    PUSH16 RP0 ; dungeon_quest.c:2969      PUSH16 RP0
.org 0x29F1
    LDI16 RP0,0x0001 ; dungeon_quest.c:2970      LDI16 RP0,0x0001
.org 0x29F5
    LDI R1,0x00 ; dungeon_quest.c:2971      LDI R1,0
.org 0x29F8
    PUSH16 RP0 ; dungeon_quest.c:2972      PUSH16 RP0
.org 0x29FA
    LD R0,[0x8F23] ; dungeon_quest.c:2973      LD R0,[c_6C6576656C]
.org 0x29FE
    LDI R1,0x00 ; dungeon_quest.c:2974      LDI R1,0
.org 0x2A01
    INC16 RP0 ; dungeon_quest.c:2975      INC16 RP0
.org 0x2A03
    LDI R1,0x00 ; dungeon_quest.c:2976      LDI R1,0
.org 0x2A06
    LDI R1,0x00 ; dungeon_quest.c:2977      LDI R1,0
.org 0x2A09
    PUSH16 RP0 ; dungeon_quest.c:2978      PUSH16 RP0
.org 0x2A0B
    CALL 0x13C3 ; dungeon_quest.c:2979      CALL c_6E756D626572
.org 0x2A0E
    ADJSP +6 ; dungeon_quest.c:2980      ADJSP +6
.org 0x2A10
    LDI16 RP0,0x000C ; dungeon_quest.c:2981      LDI16 RP0,0x000C
.org 0x2A14
    LDI R1,0x00 ; dungeon_quest.c:2982      LDI R1,0
.org 0x2A17
    PUSH16 RP0 ; dungeon_quest.c:2983      PUSH16 RP0
.org 0x2A19
    LDI16 RP0,0x0001 ; dungeon_quest.c:2984      LDI16 RP0,0x0001
.org 0x2A1D
    LDI R1,0x00 ; dungeon_quest.c:2985      LDI R1,0
.org 0x2A20
    PUSH16 RP0 ; dungeon_quest.c:2986      PUSH16 RP0
.org 0x2A22
    LDI16 RP0,0x4779 ; dungeon_quest.c:2987      LDI16 RP0,str_1
.org 0x2A26
    PUSH16 RP0 ; dungeon_quest.c:2988      PUSH16 RP0
.org 0x2A28
    CALL 0x1319 ; dungeon_quest.c:2989      CALL c_746578745F6174
.org 0x2A2B
    ADJSP +6 ; dungeon_quest.c:2990      ADJSP +6
.org 0x2A2D
    LDI16 RP0,0x000F ; dungeon_quest.c:2991      LDI16 RP0,0x000F
.org 0x2A31
    LDI R1,0x00 ; dungeon_quest.c:2992      LDI R1,0
.org 0x2A34
    PUSH16 RP0 ; dungeon_quest.c:2993      PUSH16 RP0
.org 0x2A36
    LDI16 RP0,0x0001 ; dungeon_quest.c:2994      LDI16 RP0,0x0001
.org 0x2A3A
    LDI R1,0x00 ; dungeon_quest.c:2995      LDI R1,0
.org 0x2A3D
    PUSH16 RP0 ; dungeon_quest.c:2996      PUSH16 RP0
.org 0x2A3F
    LD R0,[0x8F24] ; dungeon_quest.c:2997      LD R0,[c_6870]
.org 0x2A43
    LDI R1,0x00 ; dungeon_quest.c:2998      LDI R1,0
.org 0x2A46
    LDI R1,0x00 ; dungeon_quest.c:2999      LDI R1,0
.org 0x2A49
    PUSH16 RP0 ; dungeon_quest.c:3000      PUSH16 RP0
.org 0x2A4B
    CALL 0x13C3 ; dungeon_quest.c:3001      CALL c_6E756D626572
.org 0x2A4E
    ADJSP +6 ; dungeon_quest.c:3002      ADJSP +6
.org 0x2A50
    LDI16 RP0,0x0014 ; dungeon_quest.c:3003      LDI16 RP0,0x0014
.org 0x2A54
    LDI R1,0x00 ; dungeon_quest.c:3004      LDI R1,0
.org 0x2A57
    PUSH16 RP0 ; dungeon_quest.c:3005      PUSH16 RP0
.org 0x2A59
    LDI16 RP0,0x0001 ; dungeon_quest.c:3006      LDI16 RP0,0x0001
.org 0x2A5D
    LDI R1,0x00 ; dungeon_quest.c:3007      LDI R1,0
.org 0x2A60
    PUSH16 RP0 ; dungeon_quest.c:3008      PUSH16 RP0
.org 0x2A62
    LDI16 RP0,0x477C ; dungeon_quest.c:3009      LDI16 RP0,str_2
.org 0x2A66
    PUSH16 RP0 ; dungeon_quest.c:3010      PUSH16 RP0
.org 0x2A68
    CALL 0x1319 ; dungeon_quest.c:3011      CALL c_746578745F6174
.org 0x2A6B
    ADJSP +6 ; dungeon_quest.c:3012      ADJSP +6
.org 0x2A6D
    LDI16 RP0,0x0019 ; dungeon_quest.c:3013      LDI16 RP0,0x0019
.org 0x2A71
    LDI R1,0x00 ; dungeon_quest.c:3014      LDI R1,0
.org 0x2A74
    PUSH16 RP0 ; dungeon_quest.c:3015      PUSH16 RP0
.org 0x2A76
    LDI16 RP0,0x0001 ; dungeon_quest.c:3016      LDI16 RP0,0x0001
.org 0x2A7A
    LDI R1,0x00 ; dungeon_quest.c:3017      LDI R1,0
.org 0x2A7D
    PUSH16 RP0 ; dungeon_quest.c:3018      PUSH16 RP0
.org 0x2A7F
    LD R0,[0x8F25] ; dungeon_quest.c:3019      LD R0,[c_67656D73]
.org 0x2A83
    LDI R1,0x00 ; dungeon_quest.c:3020      LDI R1,0
.org 0x2A86
    LDI R1,0x00 ; dungeon_quest.c:3021      LDI R1,0
.org 0x2A89
    PUSH16 RP0 ; dungeon_quest.c:3022      PUSH16 RP0
.org 0x2A8B
    CALL 0x13C3 ; dungeon_quest.c:3023      CALL c_6E756D626572
.org 0x2A8E
    ADJSP +6 ; dungeon_quest.c:3024      ADJSP +6
.org 0x2A90
    LDI16 RP0,0x001E ; dungeon_quest.c:3025      LDI16 RP0,0x001E
.org 0x2A94
    LDI R1,0x00 ; dungeon_quest.c:3026      LDI R1,0
.org 0x2A97
    PUSH16 RP0 ; dungeon_quest.c:3027      PUSH16 RP0
.org 0x2A99
    LDI16 RP0,0x0001 ; dungeon_quest.c:3028      LDI16 RP0,0x0001
.org 0x2A9D
    LDI R1,0x00 ; dungeon_quest.c:3029      LDI R1,0
.org 0x2AA0
    PUSH16 RP0 ; dungeon_quest.c:3030      PUSH16 RP0
.org 0x2AA2
    LDI16 RP0,0x4781 ; dungeon_quest.c:3031      LDI16 RP0,str_3
.org 0x2AA6
    PUSH16 RP0 ; dungeon_quest.c:3032      PUSH16 RP0
.org 0x2AA8
    CALL 0x1319 ; dungeon_quest.c:3033      CALL c_746578745F6174
.org 0x2AAB
    ADJSP +6 ; dungeon_quest.c:3034      ADJSP +6
.org 0x2AAD
    LDI16 RP0,0x0022 ; dungeon_quest.c:3035      LDI16 RP0,0x0022
.org 0x2AB1
    LDI R1,0x00 ; dungeon_quest.c:3036      LDI R1,0
.org 0x2AB4
    PUSH16 RP0 ; dungeon_quest.c:3037      PUSH16 RP0
.org 0x2AB6
    LDI16 RP0,0x0001 ; dungeon_quest.c:3038      LDI16 RP0,0x0001
.org 0x2ABA
    LDI R1,0x00 ; dungeon_quest.c:3039      LDI R1,0
.org 0x2ABD
    PUSH16 RP0 ; dungeon_quest.c:3040      PUSH16 RP0
.org 0x2ABF
    LD R0,[0x8F26] ; dungeon_quest.c:3041      LD R0,[c_6B6579]
.org 0x2AC3
    LDI R1,0x00 ; dungeon_quest.c:3042      LDI R1,0
.org 0x2AC6
    LDI R1,0x00 ; dungeon_quest.c:3043      LDI R1,0
.org 0x2AC9
    PUSH16 RP0 ; dungeon_quest.c:3044      PUSH16 RP0
.org 0x2ACB
    CALL 0x13C3 ; dungeon_quest.c:3045      CALL c_6E756D626572
.org 0x2ACE
    ADJSP +6 ; dungeon_quest.c:3046      ADJSP +6
.org 0x2AD0
    LDI16 RP0,0x0000 ; dungeon_quest.c:3048      LDI16 RP0,0
.org 0x2AD4
    LDI16 RP1,0x000C ; dungeon_quest.c:3050      LDI16 RP1,12
.org 0x2AD8
    ADD16 RP3,RP1 ; dungeon_quest.c:3051      ADD16 RP3,RP1
.org 0x2ADA
    RET ; dungeon_quest.c:3052      RET
.org 0x2ADB
    LDI16 RP1,0x000C ; dungeon_quest.c:3056      LDI16 RP1,12
.org 0x2ADF
    SUB16 RP3,RP1 ; dungeon_quest.c:3057      SUB16 RP3,RP1
.org 0x2AE1
    LDI16 RP1,0xA000 ; dungeon_quest.c:3058      LDI16 RP1,0xA000
.org 0x2AE5
    CMP16 RP3,RP1 ; dungeon_quest.c:3059      CMP16 RP3,RP1
.org 0x2AE7
    BHS +3 ; dungeon_quest.c:3060      BHS +3
.org 0x2AE9
    JMP 0x46FA ; dungeon_quest.c:3061      JMP __frame_fault
.org 0x2AEC
    LDS16 RP0,[SP+2] ; dungeon_quest.c:3062      LDS16 RP0,[SP+2]
.org 0x2AEF
    STXI [RP3+0],R0 ; dungeon_quest.c:3063      STXI [RP3+0],R0
.org 0x2AF2
    LDXI R0,[RP3+0] ; dungeon_quest.c:3065      LDXI R0,[RP3+0]
.org 0x2AF5
    LDI R1,0x00 ; dungeon_quest.c:3066      LDI R1,0
.org 0x2AF8
    LDI R1,0x00 ; dungeon_quest.c:3067      LDI R1,0
.org 0x2AFB
    ST [0x8F27],R0 ; dungeon_quest.c:3068      ST [c_7374617465+0],R0
.org 0x2AFF
    CALL 0x1FF0 ; dungeon_quest.c:3069      CALL c_73696C656E6365
.org 0x2B02
    LDI16 RP0,0x0000 ; dungeon_quest.c:3070      LDI16 RP0,0x0000
.org 0x2B06
    LDI R1,0x00 ; dungeon_quest.c:3071      LDI R1,0
.org 0x2B09
    ST [0x8F5D],R0 ; dungeon_quest.c:3072      ST [c_696E74726F5F7469636B+0],R0
.org 0x2B0D
    CALL 0x18A9 ; dungeon_quest.c:3073      CALL c_626C616E6B
.org 0x2B10
    LDXI R0,[RP3+0] ; dungeon_quest.c:3074      LDXI R0,[RP3+0]
.org 0x2B13
    LDI R1,0x00 ; dungeon_quest.c:3075      LDI R1,0
.org 0x2B16
    OR R0,R1 ; dungeon_quest.c:3076      OR R0,R1
.org 0x2B18
    BEQ +3 ; dungeon_quest.c:3077      BEQ +3
.org 0x2B1A
    JMP 0x2BCE ; dungeon_quest.c:3078      JMP L_297
.org 0x2B1D
    LDI16 RP0,0x000D ; dungeon_quest.c:3079      LDI16 RP0,0x000D
.org 0x2B21
    LDI R1,0x00 ; dungeon_quest.c:3080      LDI R1,0
.org 0x2B24
    PUSH16 RP0 ; dungeon_quest.c:3081      PUSH16 RP0
.org 0x2B26
    LDI16 RP0,0x0005 ; dungeon_quest.c:3082      LDI16 RP0,0x0005
.org 0x2B2A
    LDI R1,0x00 ; dungeon_quest.c:3083      LDI R1,0
.org 0x2B2D
    PUSH16 RP0 ; dungeon_quest.c:3084      PUSH16 RP0
.org 0x2B2F
    LDI16 RP0,0x479D ; dungeon_quest.c:3085      LDI16 RP0,str_5
.org 0x2B33
    PUSH16 RP0 ; dungeon_quest.c:3086      PUSH16 RP0
.org 0x2B35
    CALL 0x1319 ; dungeon_quest.c:3087      CALL c_746578745F6174
.org 0x2B38
    ADJSP +6 ; dungeon_quest.c:3088      ADJSP +6
.org 0x2B3A
    LDI16 RP0,0x0007 ; dungeon_quest.c:3089      LDI16 RP0,0x0007
.org 0x2B3E
    LDI R1,0x00 ; dungeon_quest.c:3090      LDI R1,0
.org 0x2B41
    PUSH16 RP0 ; dungeon_quest.c:3091      PUSH16 RP0
.org 0x2B43
    LDI16 RP0,0x0009 ; dungeon_quest.c:3092      LDI16 RP0,0x0009
.org 0x2B47
    LDI R1,0x00 ; dungeon_quest.c:3093      LDI R1,0
.org 0x2B4A
    PUSH16 RP0 ; dungeon_quest.c:3094      PUSH16 RP0
.org 0x2B4C
    LDI16 RP0,0x47AB ; dungeon_quest.c:3095      LDI16 RP0,str_6
.org 0x2B50
    PUSH16 RP0 ; dungeon_quest.c:3096      PUSH16 RP0
.org 0x2B52
    CALL 0x1319 ; dungeon_quest.c:3097      CALL c_746578745F6174
.org 0x2B55
    ADJSP +6 ; dungeon_quest.c:3098      ADJSP +6
.org 0x2B57
    LDI16 RP0,0x0005 ; dungeon_quest.c:3099      LDI16 RP0,0x0005
.org 0x2B5B
    LDI R1,0x00 ; dungeon_quest.c:3100      LDI R1,0
.org 0x2B5E
    PUSH16 RP0 ; dungeon_quest.c:3101      PUSH16 RP0
.org 0x2B60
    LDI16 RP0,0x000C ; dungeon_quest.c:3102      LDI16 RP0,0x000C
.org 0x2B64
    LDI R1,0x00 ; dungeon_quest.c:3103      LDI R1,0
.org 0x2B67
    PUSH16 RP0 ; dungeon_quest.c:3104      PUSH16 RP0
.org 0x2B69
    LDI16 RP0,0x47C3 ; dungeon_quest.c:3105      LDI16 RP0,str_7
.org 0x2B6D
    PUSH16 RP0 ; dungeon_quest.c:3106      PUSH16 RP0
.org 0x2B6F
    CALL 0x1319 ; dungeon_quest.c:3107      CALL c_746578745F6174
.org 0x2B72
    ADJSP +6 ; dungeon_quest.c:3108      ADJSP +6
.org 0x2B74
    LDI16 RP0,0x0005 ; dungeon_quest.c:3109      LDI16 RP0,0x0005
.org 0x2B78
    LDI R1,0x00 ; dungeon_quest.c:3110      LDI R1,0
.org 0x2B7B
    PUSH16 RP0 ; dungeon_quest.c:3111      PUSH16 RP0
.org 0x2B7D
    LDI16 RP0,0x000E ; dungeon_quest.c:3112      LDI16 RP0,0x000E
.org 0x2B81
    LDI R1,0x00 ; dungeon_quest.c:3113      LDI R1,0
.org 0x2B84
    PUSH16 RP0 ; dungeon_quest.c:3114      PUSH16 RP0
.org 0x2B86
    LDI16 RP0,0x47DE ; dungeon_quest.c:3115      LDI16 RP0,str_8
.org 0x2B8A
    PUSH16 RP0 ; dungeon_quest.c:3116      PUSH16 RP0
.org 0x2B8C
    CALL 0x1319 ; dungeon_quest.c:3117      CALL c_746578745F6174
.org 0x2B8F
    ADJSP +6 ; dungeon_quest.c:3118      ADJSP +6
.org 0x2B91
    LDI16 RP0,0x0005 ; dungeon_quest.c:3119      LDI16 RP0,0x0005
.org 0x2B95
    LDI R1,0x00 ; dungeon_quest.c:3120      LDI R1,0
.org 0x2B98
    PUSH16 RP0 ; dungeon_quest.c:3121      PUSH16 RP0
.org 0x2B9A
    LDI16 RP0,0x0010 ; dungeon_quest.c:3122      LDI16 RP0,0x0010
.org 0x2B9E
    LDI R1,0x00 ; dungeon_quest.c:3123      LDI R1,0
.org 0x2BA1
    PUSH16 RP0 ; dungeon_quest.c:3124      PUSH16 RP0
.org 0x2BA3
    LDI16 RP0,0x47F9 ; dungeon_quest.c:3125      LDI16 RP0,str_9
.org 0x2BA7
    PUSH16 RP0 ; dungeon_quest.c:3126      PUSH16 RP0
.org 0x2BA9
    CALL 0x1319 ; dungeon_quest.c:3127      CALL c_746578745F6174
.org 0x2BAC
    ADJSP +6 ; dungeon_quest.c:3128      ADJSP +6
.org 0x2BAE
    LDI16 RP0,0x0009 ; dungeon_quest.c:3129      LDI16 RP0,0x0009
.org 0x2BB2
    LDI R1,0x00 ; dungeon_quest.c:3130      LDI R1,0
.org 0x2BB5
    PUSH16 RP0 ; dungeon_quest.c:3131      PUSH16 RP0
.org 0x2BB7
    LDI16 RP0,0x0014 ; dungeon_quest.c:3132      LDI16 RP0,0x0014
.org 0x2BBB
    LDI R1,0x00 ; dungeon_quest.c:3133      LDI R1,0
.org 0x2BBE
    PUSH16 RP0 ; dungeon_quest.c:3134      PUSH16 RP0
.org 0x2BC0
    LDI16 RP0,0x4812 ; dungeon_quest.c:3135      LDI16 RP0,str_10
.org 0x2BC4
    PUSH16 RP0 ; dungeon_quest.c:3136      PUSH16 RP0
.org 0x2BC6
    CALL 0x1319 ; dungeon_quest.c:3137      CALL c_746578745F6174
.org 0x2BC9
    ADJSP +6 ; dungeon_quest.c:3138      ADJSP +6
.org 0x2BCB
    JMP 0x2C75 ; dungeon_quest.c:3140      JMP L_298
.org 0x2BCE
    LDXI R0,[RP3+0] ; dungeon_quest.c:3142      LDXI R0,[RP3+0]
.org 0x2BD1
    LDI R1,0x00 ; dungeon_quest.c:3143      LDI R1,0
.org 0x2BD4
    LDI16 RP1,0x0002 ; dungeon_quest.c:3144      LDI16 RP1,0x0002
.org 0x2BD8
    CMP16 RP0,RP1 ; dungeon_quest.c:3145      CMP16 RP0,RP1
.org 0x2BDA
    BNE +31 ; dungeon_quest.c:3146      BNE L_301
.org 0x2BDC
    LDI16 RP0,0x0009 ; dungeon_quest.c:3148      LDI16 RP0,0x0009
.org 0x2BE0
    LDI R1,0x00 ; dungeon_quest.c:3149      LDI R1,0
.org 0x2BE3
    PUSH16 RP0 ; dungeon_quest.c:3150      PUSH16 RP0
.org 0x2BE5
    LDI16 RP0,0x0008 ; dungeon_quest.c:3151      LDI16 RP0,0x0008
.org 0x2BE9
    LDI R1,0x00 ; dungeon_quest.c:3152      LDI R1,0
.org 0x2BEC
    PUSH16 RP0 ; dungeon_quest.c:3153      PUSH16 RP0
.org 0x2BEE
    LDI16 RP0,0x4827 ; dungeon_quest.c:3154      LDI16 RP0,str_11
.org 0x2BF2
    PUSH16 RP0 ; dungeon_quest.c:3155      PUSH16 RP0
.org 0x2BF4
    CALL 0x1319 ; dungeon_quest.c:3156      CALL c_746578745F6174
.org 0x2BF7
    ADJSP +6 ; dungeon_quest.c:3157      ADJSP +6
.org 0x2BF9
    JR +29 ; dungeon_quest.c:3158      JR L_302
.org 0x2BFB
    LDI16 RP0,0x000C ; dungeon_quest.c:3160      LDI16 RP0,0x000C
.org 0x2BFF
    LDI R1,0x00 ; dungeon_quest.c:3161      LDI R1,0
.org 0x2C02
    PUSH16 RP0 ; dungeon_quest.c:3162      PUSH16 RP0
.org 0x2C04
    LDI16 RP0,0x0008 ; dungeon_quest.c:3163      LDI16 RP0,0x0008
.org 0x2C08
    LDI R1,0x00 ; dungeon_quest.c:3164      LDI R1,0
.org 0x2C0B
    PUSH16 RP0 ; dungeon_quest.c:3165      PUSH16 RP0
.org 0x2C0D
    LDI16 RP0,0x4840 ; dungeon_quest.c:3166      LDI16 RP0,str_12
.org 0x2C11
    PUSH16 RP0 ; dungeon_quest.c:3167      PUSH16 RP0
.org 0x2C13
    CALL 0x1319 ; dungeon_quest.c:3168      CALL c_746578745F6174
.org 0x2C16
    ADJSP +6 ; dungeon_quest.c:3169      ADJSP +6
.org 0x2C18
    LDI16 RP0,0x000C ; dungeon_quest.c:3171      LDI16 RP0,0x000C
.org 0x2C1C
    LDI R1,0x00 ; dungeon_quest.c:3172      LDI R1,0
.org 0x2C1F
    PUSH16 RP0 ; dungeon_quest.c:3173      PUSH16 RP0
.org 0x2C21
    LDI16 RP0,0x000C ; dungeon_quest.c:3174      LDI16 RP0,0x000C
.org 0x2C25
    LDI R1,0x00 ; dungeon_quest.c:3175      LDI R1,0
.org 0x2C28
    PUSH16 RP0 ; dungeon_quest.c:3176      PUSH16 RP0
.org 0x2C2A
    LDI16 RP0,0x4851 ; dungeon_quest.c:3177      LDI16 RP0,str_13
.org 0x2C2E
    PUSH16 RP0 ; dungeon_quest.c:3178      PUSH16 RP0
.org 0x2C30
    CALL 0x1319 ; dungeon_quest.c:3179      CALL c_746578745F6174
.org 0x2C33
    ADJSP +6 ; dungeon_quest.c:3180      ADJSP +6
.org 0x2C35
    LDI16 RP0,0x0018 ; dungeon_quest.c:3181      LDI16 RP0,0x0018
.org 0x2C39
    LDI R1,0x00 ; dungeon_quest.c:3182      LDI R1,0
.org 0x2C3C
    PUSH16 RP0 ; dungeon_quest.c:3183      PUSH16 RP0
.org 0x2C3E
    LDI16 RP0,0x000C ; dungeon_quest.c:3184      LDI16 RP0,0x000C
.org 0x2C42
    LDI R1,0x00 ; dungeon_quest.c:3185      LDI R1,0
.org 0x2C45
    PUSH16 RP0 ; dungeon_quest.c:3186      PUSH16 RP0
.org 0x2C47
    LD R0,[0x8F25] ; dungeon_quest.c:3187      LD R0,[c_67656D73]
.org 0x2C4B
    LDI R1,0x00 ; dungeon_quest.c:3188      LDI R1,0
.org 0x2C4E
    LDI R1,0x00 ; dungeon_quest.c:3189      LDI R1,0
.org 0x2C51
    PUSH16 RP0 ; dungeon_quest.c:3190      PUSH16 RP0
.org 0x2C53
    CALL 0x13C3 ; dungeon_quest.c:3191      CALL c_6E756D626572
.org 0x2C56
    ADJSP +6 ; dungeon_quest.c:3192      ADJSP +6
.org 0x2C58
    LDI16 RP0,0x0009 ; dungeon_quest.c:3193      LDI16 RP0,0x0009
.org 0x2C5C
    LDI R1,0x00 ; dungeon_quest.c:3194      LDI R1,0
.org 0x2C5F
    PUSH16 RP0 ; dungeon_quest.c:3195      PUSH16 RP0
.org 0x2C61
    LDI16 RP0,0x0012 ; dungeon_quest.c:3196      LDI16 RP0,0x0012
.org 0x2C65
    LDI R1,0x00 ; dungeon_quest.c:3197      LDI R1,0
.org 0x2C68
    PUSH16 RP0 ; dungeon_quest.c:3198      PUSH16 RP0
.org 0x2C6A
    LDI16 RP0,0x485C ; dungeon_quest.c:3199      LDI16 RP0,str_14
.org 0x2C6E
    PUSH16 RP0 ; dungeon_quest.c:3200      PUSH16 RP0
.org 0x2C70
    CALL 0x1319 ; dungeon_quest.c:3201      CALL c_746578745F6174
.org 0x2C73
    ADJSP +6 ; dungeon_quest.c:3202      ADJSP +6
.org 0x2C75
    LDI16 RP0,0xF100 ; dungeon_quest.c:3205      LDI16 RP0,0xF100
.org 0x2C79
    PUSH16 RP0 ; dungeon_quest.c:3206      PUSH16 RP0
.org 0x2C7B
    LDI16 RP0,0x0005 ; dungeon_quest.c:3207      LDI16 RP0,0x0005
.org 0x2C7F
    LDI R1,0x00 ; dungeon_quest.c:3208      LDI R1,0
.org 0x2C82
    POP16 RP1 ; dungeon_quest.c:3209      POP16 RP1
.org 0x2C84
    STX [RP1],R0 ; dungeon_quest.c:3210      STX [RP1],R0
.org 0x2C86
    LDI16 RP0,0x0000 ; dungeon_quest.c:3212      LDI16 RP0,0
.org 0x2C8A
    LDI16 RP1,0x000C ; dungeon_quest.c:3214      LDI16 RP1,12
.org 0x2C8E
    ADD16 RP3,RP1 ; dungeon_quest.c:3215      ADD16 RP3,RP1
.org 0x2C90
    RET ; dungeon_quest.c:3216      RET
.org 0x2C91
    LDI16 RP1,0x0008 ; dungeon_quest.c:3220      LDI16 RP1,8
.org 0x2C95
    SUB16 RP3,RP1 ; dungeon_quest.c:3221      SUB16 RP3,RP1
.org 0x2C97
    LDI16 RP1,0xA000 ; dungeon_quest.c:3222      LDI16 RP1,0xA000
.org 0x2C9B
    CMP16 RP3,RP1 ; dungeon_quest.c:3223      CMP16 RP3,RP1
.org 0x2C9D
    BHS +3 ; dungeon_quest.c:3224      BHS +3
.org 0x2C9F
    JMP 0x46FA ; dungeon_quest.c:3225      JMP __frame_fault
.org 0x2CA2
    LDS16 RP0,[SP+4] ; dungeon_quest.c:3226      LDS16 RP0,[SP+4]
.org 0x2CA5
    STXI [RP3+0],R0 ; dungeon_quest.c:3227      STXI [RP3+0],R0
.org 0x2CA8
    LDS16 RP0,[SP+2] ; dungeon_quest.c:3228      LDS16 RP0,[SP+2]
.org 0x2CAB
    STXI [RP3+1],R0 ; dungeon_quest.c:3229      STXI [RP3+1],R0
.org 0x2CAE
    LDI16 RP0,0x0000 ; dungeon_quest.c:3232      LDI16 RP0,0x0000
.org 0x2CB2
    LDI R1,0x00 ; dungeon_quest.c:3233      LDI R1,0
.org 0x2CB5
    STXI [RP3+2],R0 ; dungeon_quest.c:3234      STXI [RP3+2],R0
.org 0x2CB8
    JMP 0x2D57 ; dungeon_quest.c:3235      JMP L_311
.org 0x2CBB
    LDI16 RP0,0x8F3C ; dungeon_quest.c:3237      LDI16 RP0,c_6568
.org 0x2CBF
    LDXI R2,[RP3+2] ; dungeon_quest.c:3238      LDXI R2,[RP3+2]
.org 0x2CC2
    LDI R3,0x00 ; dungeon_quest.c:3239      LDI R3,0
.org 0x2CC5
    ADD16 RP0,RP1 ; dungeon_quest.c:3240      ADD16 RP0,RP1
.org 0x2CC7
    LDX R0,[RP0] ; dungeon_quest.c:3241      LDX R0,[RP0]
.org 0x2CC9
    LDI R1,0x00 ; dungeon_quest.c:3242      LDI R1,0
.org 0x2CCC
    OR R0,R1 ; dungeon_quest.c:3243      OR R0,R1
.org 0x2CCE
    BEQ +47 ; dungeon_quest.c:3244      BEQ L_316
.org 0x2CD0
    LDI16 RP0,0x8F2E ; dungeon_quest.c:3246      LDI16 RP0,c_6578
.org 0x2CD4
    LDXI R2,[RP3+2] ; dungeon_quest.c:3247      LDXI R2,[RP3+2]
.org 0x2CD7
    LDI R3,0x00 ; dungeon_quest.c:3248      LDI R3,0
.org 0x2CDA
    ADD16 RP0,RP1 ; dungeon_quest.c:3249      ADD16 RP0,RP1
.org 0x2CDC
    LDX R0,[RP0] ; dungeon_quest.c:3250      LDX R0,[RP0]
.org 0x2CDE
    LDI R1,0x00 ; dungeon_quest.c:3251      LDI R1,0
.org 0x2CE1
    LDXI R2,[RP3+0] ; dungeon_quest.c:3252      LDXI R2,[RP3+0]
.org 0x2CE4
    LDI R3,0x00 ; dungeon_quest.c:3253      LDI R3,0
.org 0x2CE7
    CMP16 RP0,RP1 ; dungeon_quest.c:3254      CMP16 RP0,RP1
.org 0x2CE9
    LDI16 RP0,0x0001 ; dungeon_quest.c:3255      LDI16 RP0,1
.org 0x2CED
    BEQ +4 ; dungeon_quest.c:3256      BEQ +4
.org 0x2CEF
    LDI16 RP0,0x0000 ; dungeon_quest.c:3257      LDI16 RP0,0
.org 0x2CF3
    OR R0,R1 ; dungeon_quest.c:3258      OR R0,R1
.org 0x2CF5
    LDI16 RP0,0x0000 ; dungeon_quest.c:3259      LDI16 RP0,0
.org 0x2CF9
    BEQ +2 ; dungeon_quest.c:3260      BEQ +2
.org 0x2CFB
    INC16 RP0 ; dungeon_quest.c:3261      INC16 RP0
.org 0x2CFD
    JR +4 ; dungeon_quest.c:3262      JR L_317
.org 0x2CFF
    LDI16 RP0,0x0000 ; dungeon_quest.c:3264      LDI16 RP0,0
.org 0x2D03
    OR R0,R1 ; dungeon_quest.c:3266      OR R0,R1
.org 0x2D05
    BEQ +47 ; dungeon_quest.c:3267      BEQ L_314
.org 0x2D07
    LDI16 RP0,0x8F35 ; dungeon_quest.c:3269      LDI16 RP0,c_6579
.org 0x2D0B
    LDXI R2,[RP3+2] ; dungeon_quest.c:3270      LDXI R2,[RP3+2]
.org 0x2D0E
    LDI R3,0x00 ; dungeon_quest.c:3271      LDI R3,0
.org 0x2D11
    ADD16 RP0,RP1 ; dungeon_quest.c:3272      ADD16 RP0,RP1
.org 0x2D13
    LDX R0,[RP0] ; dungeon_quest.c:3273      LDX R0,[RP0]
.org 0x2D15
    LDI R1,0x00 ; dungeon_quest.c:3274      LDI R1,0
.org 0x2D18
    LDXI R2,[RP3+1] ; dungeon_quest.c:3275      LDXI R2,[RP3+1]
.org 0x2D1B
    LDI R3,0x00 ; dungeon_quest.c:3276      LDI R3,0
.org 0x2D1E
    CMP16 RP0,RP1 ; dungeon_quest.c:3277      CMP16 RP0,RP1
.org 0x2D20
    LDI16 RP0,0x0001 ; dungeon_quest.c:3278      LDI16 RP0,1
.org 0x2D24
    BEQ +4 ; dungeon_quest.c:3279      BEQ +4
.org 0x2D26
    LDI16 RP0,0x0000 ; dungeon_quest.c:3280      LDI16 RP0,0
.org 0x2D2A
    OR R0,R1 ; dungeon_quest.c:3281      OR R0,R1
.org 0x2D2C
    LDI16 RP0,0x0000 ; dungeon_quest.c:3282      LDI16 RP0,0
.org 0x2D30
    BEQ +2 ; dungeon_quest.c:3283      BEQ +2
.org 0x2D32
    INC16 RP0 ; dungeon_quest.c:3284      INC16 RP0
.org 0x2D34
    JR +4 ; dungeon_quest.c:3285      JR L_315
.org 0x2D36
    LDI16 RP0,0x0000 ; dungeon_quest.c:3287      LDI16 RP0,0
.org 0x2D3A
    OR R0,R1 ; dungeon_quest.c:3289      OR R0,R1
.org 0x2D3C
    BEQ +11 ; dungeon_quest.c:3290      BEQ L_312
.org 0x2D3E
    LDXI R0,[RP3+2] ; dungeon_quest.c:3292      LDXI R0,[RP3+2]
.org 0x2D41
    LDI R1,0x00 ; dungeon_quest.c:3293      LDI R1,0
.org 0x2D44
    LDI R1,0x00 ; dungeon_quest.c:3294      LDI R1,0
.org 0x2D47
    JR +44 ; dungeon_quest.c:3295      JR L_303
.org 0x2D49
    LDXI R0,[RP3+2] ; dungeon_quest.c:3298      LDXI R0,[RP3+2]
.org 0x2D4C
    LDI R1,0x00 ; dungeon_quest.c:3299      LDI R1,0
.org 0x2D4F
    INC16 RP0 ; dungeon_quest.c:3300      INC16 RP0
.org 0x2D51
    LDI R1,0x00 ; dungeon_quest.c:3301      LDI R1,0
.org 0x2D54
    STXI [RP3+2],R0 ; dungeon_quest.c:3302      STXI [RP3+2],R0
.org 0x2D57
    LDXI R0,[RP3+2] ; dungeon_quest.c:3304      LDXI R0,[RP3+2]
.org 0x2D5A
    LDI R1,0x00 ; dungeon_quest.c:3305      LDI R1,0
.org 0x2D5D
    LDI16 RP1,0x0007 ; dungeon_quest.c:3306      LDI16 RP1,0x0007
.org 0x2D61
    CMP16 RP0,RP1 ; dungeon_quest.c:3307      CMP16 RP0,RP1
.org 0x2D63
    BGE +3 ; dungeon_quest.c:3308      BGE +3
.org 0x2D65
    JMP 0x2CBB ; dungeon_quest.c:3309      JMP L_308
.org 0x2D68
    LDI16 RP0,0x00FF ; dungeon_quest.c:3312      LDI16 RP0,0x00FF
.org 0x2D6C
    LDI R1,0x00 ; dungeon_quest.c:3313      LDI R1,0
.org 0x2D6F
    JR +4 ; dungeon_quest.c:3314      JR L_303
.org 0x2D71
    LDI16 RP0,0x0000 ; dungeon_quest.c:3316      LDI16 RP0,0
.org 0x2D75
    LDI16 RP1,0x0008 ; dungeon_quest.c:3318      LDI16 RP1,8
.org 0x2D79
    ADD16 RP3,RP1 ; dungeon_quest.c:3319      ADD16 RP3,RP1
.org 0x2D7B
    RET ; dungeon_quest.c:3320      RET
.org 0x2D7C
    LDI16 RP1,0x0008 ; dungeon_quest.c:3324      LDI16 RP1,8
.org 0x2D80
    SUB16 RP3,RP1 ; dungeon_quest.c:3325      SUB16 RP3,RP1
.org 0x2D82
    LDI16 RP1,0xA000 ; dungeon_quest.c:3326      LDI16 RP1,0xA000
.org 0x2D86
    CMP16 RP3,RP1 ; dungeon_quest.c:3327      CMP16 RP3,RP1
.org 0x2D88
    BHS +3 ; dungeon_quest.c:3328      BHS +3
.org 0x2D8A
    JMP 0x46FA ; dungeon_quest.c:3329      JMP __frame_fault
.org 0x2D8D
    LD R0,[0x8F58] ; dungeon_quest.c:3331      LD R0,[c_696E76756C]
.org 0x2D91
    LDI R1,0x00 ; dungeon_quest.c:3332      LDI R1,0
.org 0x2D94
    OR R0,R1 ; dungeon_quest.c:3333      OR R0,R1
.org 0x2D96
    BEQ +6 ; dungeon_quest.c:3334      BEQ L_321
.org 0x2D98
    LDI16 RP0,0x0000 ; dungeon_quest.c:3336      LDI16 RP0,0
.org 0x2D9C
    JR +96 ; dungeon_quest.c:3337      JR L_318
.org 0x2D9E
    LDI16 RP0,0x002D ; dungeon_quest.c:3339      LDI16 RP0,0x002D
.org 0x2DA2
    LDI R1,0x00 ; dungeon_quest.c:3340      LDI R1,0
.org 0x2DA5
    ST [0x8F58],R0 ; dungeon_quest.c:3341      ST [c_696E76756C+0],R0
.org 0x2DA9
    LD R0,[0x8F24] ; dungeon_quest.c:3342      LD R0,[c_6870]
.org 0x2DAD
    LDI R1,0x00 ; dungeon_quest.c:3343      LDI R1,0
.org 0x2DB0
    OR R0,R1 ; dungeon_quest.c:3344      OR R0,R1
.org 0x2DB2
    BEQ +16 ; dungeon_quest.c:3345      BEQ L_323
.org 0x2DB4
    LD R0,[0x8F24] ; dungeon_quest.c:3347      LD R0,[c_6870]
.org 0x2DB8
    LDI R1,0x00 ; dungeon_quest.c:3348      LDI R1,0
.org 0x2DBB
    DEC16 RP0 ; dungeon_quest.c:3349      DEC16 RP0
.org 0x2DBD
    LDI R1,0x00 ; dungeon_quest.c:3350      LDI R1,0
.org 0x2DC0
    ST [0x8F24],R0 ; dungeon_quest.c:3351      ST [c_6870+0],R0
.org 0x2DC4
    LDI16 RP0,0x0001 ; dungeon_quest.c:3353      LDI16 RP0,0x0001
.org 0x2DC8
    LDI R1,0x00 ; dungeon_quest.c:3354      LDI R1,0
.org 0x2DCB
    PUSH16 RP0 ; dungeon_quest.c:3355      PUSH16 RP0
.org 0x2DCD
    CALL 0x1E27 ; dungeon_quest.c:3356      CALL c_656666656374
.org 0x2DD0
    ADJSP +2 ; dungeon_quest.c:3357      ADJSP +2
.org 0x2DD2
    LD R0,[0x8F24] ; dungeon_quest.c:3358      LD R0,[c_6870]
.org 0x2DD6
    LDI R1,0x00 ; dungeon_quest.c:3359      LDI R1,0
.org 0x2DD9
    OR R0,R1 ; dungeon_quest.c:3360      OR R0,R1
.org 0x2DDB
    LDI16 RP0,0x0000 ; dungeon_quest.c:3361      LDI16 RP0,0
.org 0x2DDF
    BNE +2 ; dungeon_quest.c:3362      BNE +2
.org 0x2DE1
    INC16 RP0 ; dungeon_quest.c:3363      INC16 RP0
.org 0x2DE3
    OR R0,R1 ; dungeon_quest.c:3364      OR R0,R1
.org 0x2DE5
    BEQ +16 ; dungeon_quest.c:3365      BEQ L_325
.org 0x2DE7
    LDI16 RP0,0x0003 ; dungeon_quest.c:3367      LDI16 RP0,0x0003
.org 0x2DEB
    LDI R1,0x00 ; dungeon_quest.c:3368      LDI R1,0
.org 0x2DEE
    PUSH16 RP0 ; dungeon_quest.c:3369      PUSH16 RP0
.org 0x2DF0
    CALL 0x2ADB ; dungeon_quest.c:3370      CALL c_73637265656E
.org 0x2DF3
    ADJSP +2 ; dungeon_quest.c:3371      ADJSP +2
.org 0x2DF5
    JR +3 ; dungeon_quest.c:3372      JR L_326
.org 0x2DF7
    CALL 0x29BA ; dungeon_quest.c:3374      CALL c_687564
.org 0x2DFA
    LDI16 RP0,0x0000 ; dungeon_quest.c:3377      LDI16 RP0,0
.org 0x2DFE
    LDI16 RP1,0x0008 ; dungeon_quest.c:3379      LDI16 RP1,8
.org 0x2E02
    ADD16 RP3,RP1 ; dungeon_quest.c:3380      ADD16 RP3,RP1
.org 0x2E04
    RET ; dungeon_quest.c:3381      RET
.org 0x2E05
    LDI16 RP1,0x000C ; dungeon_quest.c:3385      LDI16 RP1,12
.org 0x2E09
    SUB16 RP3,RP1 ; dungeon_quest.c:3386      SUB16 RP3,RP1
.org 0x2E0B
    LDI16 RP1,0xA000 ; dungeon_quest.c:3387      LDI16 RP1,0xA000
.org 0x2E0F
    CMP16 RP3,RP1 ; dungeon_quest.c:3388      CMP16 RP3,RP1
.org 0x2E11
    BHS +3 ; dungeon_quest.c:3389      BHS +3
.org 0x2E13
    JMP 0x46FA ; dungeon_quest.c:3390      JMP __frame_fault
.org 0x2E16
    LDS16 RP0,[SP+4] ; dungeon_quest.c:3391      LDS16 RP0,[SP+4]
.org 0x2E19
    STXI [RP3+0],R0 ; dungeon_quest.c:3392      STXI [RP3+0],R0
.org 0x2E1C
    LDS16 RP0,[SP+2] ; dungeon_quest.c:3393      LDS16 RP0,[SP+2]
.org 0x2E1F
    STXI [RP3+1],R0 ; dungeon_quest.c:3394      STXI [RP3+1],R0
.org 0x2E22
    LDI16 RP0,0x8F2E ; dungeon_quest.c:3401      LDI16 RP0,c_6578
.org 0x2E26
    LDXI R2,[RP3+0] ; dungeon_quest.c:3402      LDXI R2,[RP3+0]
.org 0x2E29
    LDI R3,0x00 ; dungeon_quest.c:3403      LDI R3,0
.org 0x2E2C
    ADD16 RP0,RP1 ; dungeon_quest.c:3404      ADD16 RP0,RP1
.org 0x2E2E
    LDX R0,[RP0] ; dungeon_quest.c:3405      LDX R0,[RP0]
.org 0x2E30
    LDI R1,0x00 ; dungeon_quest.c:3406      LDI R1,0
.org 0x2E33
    LDI R1,0x00 ; dungeon_quest.c:3407      LDI R1,0
.org 0x2E36
    STXI [RP3+4],R0 ; dungeon_quest.c:3408      STXI [RP3+4],R0
.org 0x2E39
    LDI16 RP0,0x8F35 ; dungeon_quest.c:3409      LDI16 RP0,c_6579
.org 0x2E3D
    LDXI R2,[RP3+0] ; dungeon_quest.c:3410      LDXI R2,[RP3+0]
.org 0x2E40
    LDI R3,0x00 ; dungeon_quest.c:3411      LDI R3,0
.org 0x2E43
    ADD16 RP0,RP1 ; dungeon_quest.c:3412      ADD16 RP0,RP1
.org 0x2E45
    LDX R0,[RP0] ; dungeon_quest.c:3413      LDX R0,[RP0]
.org 0x2E47
    LDI R1,0x00 ; dungeon_quest.c:3414      LDI R1,0
.org 0x2E4A
    LDI R1,0x00 ; dungeon_quest.c:3415      LDI R1,0
.org 0x2E4D
    STXI [RP3+5],R0 ; dungeon_quest.c:3416      STXI [RP3+5],R0
.org 0x2E50
    LDXI R0,[RP3+4] ; dungeon_quest.c:3417      LDXI R0,[RP3+4]
.org 0x2E53
    LDI R1,0x00 ; dungeon_quest.c:3418      LDI R1,0
.org 0x2E56
    LDI R1,0x00 ; dungeon_quest.c:3419      LDI R1,0
.org 0x2E59
    STXI [RP3+2],R0 ; dungeon_quest.c:3420      STXI [RP3+2],R0
.org 0x2E5C
    LDXI R0,[RP3+5] ; dungeon_quest.c:3421      LDXI R0,[RP3+5]
.org 0x2E5F
    LDI R1,0x00 ; dungeon_quest.c:3422      LDI R1,0
.org 0x2E62
    LDI R1,0x00 ; dungeon_quest.c:3423      LDI R1,0
.org 0x2E65
    STXI [RP3+3],R0 ; dungeon_quest.c:3424      STXI [RP3+3],R0
.org 0x2E68
    LDXI R0,[RP3+1] ; dungeon_quest.c:3426      LDXI R0,[RP3+1]
.org 0x2E6B
    LDI R1,0x00 ; dungeon_quest.c:3427      LDI R1,0
.org 0x2E6E
    LDI16 RP1,0x0010 ; dungeon_quest.c:3428      LDI16 RP1,0x0010
.org 0x2E72
    CMP16 RP0,RP1 ; dungeon_quest.c:3429      CMP16 RP0,RP1
.org 0x2E74
    BNE +16 ; dungeon_quest.c:3430      BNE L_334
.org 0x2E76
    LDXI R0,[RP3+3] ; dungeon_quest.c:3432      LDXI R0,[RP3+3]
.org 0x2E79
    LDI R1,0x00 ; dungeon_quest.c:3433      LDI R1,0
.org 0x2E7C
    DEC16 RP0 ; dungeon_quest.c:3434      DEC16 RP0
.org 0x2E7E
    LDI R1,0x00 ; dungeon_quest.c:3435      LDI R1,0
.org 0x2E81
    STXI [RP3+3],R0 ; dungeon_quest.c:3436      STXI [RP3+3],R0
.org 0x2E84
    JR +74 ; dungeon_quest.c:3437      JR L_335
.org 0x2E86
    LDXI R0,[RP3+1] ; dungeon_quest.c:3439      LDXI R0,[RP3+1]
.org 0x2E89
    LDI R1,0x00 ; dungeon_quest.c:3440      LDI R1,0
.org 0x2E8C
    LDI16 RP1,0x0020 ; dungeon_quest.c:3441      LDI16 RP1,0x0020
.org 0x2E90
    CMP16 RP0,RP1 ; dungeon_quest.c:3442      CMP16 RP0,RP1
.org 0x2E92
    BNE +16 ; dungeon_quest.c:3443      BNE L_336
.org 0x2E94
    LDXI R0,[RP3+3] ; dungeon_quest.c:3445      LDXI R0,[RP3+3]
.org 0x2E97
    LDI R1,0x00 ; dungeon_quest.c:3446      LDI R1,0
.org 0x2E9A
    INC16 RP0 ; dungeon_quest.c:3447      INC16 RP0
.org 0x2E9C
    LDI R1,0x00 ; dungeon_quest.c:3448      LDI R1,0
.org 0x2E9F
    STXI [RP3+3],R0 ; dungeon_quest.c:3449      STXI [RP3+3],R0
.org 0x2EA2
    JR +44 ; dungeon_quest.c:3450      JR L_337
.org 0x2EA4
    LDXI R0,[RP3+1] ; dungeon_quest.c:3452      LDXI R0,[RP3+1]
.org 0x2EA7
    LDI R1,0x00 ; dungeon_quest.c:3453      LDI R1,0
.org 0x2EAA
    LDI16 RP1,0x0040 ; dungeon_quest.c:3454      LDI16 RP1,0x0040
.org 0x2EAE
    CMP16 RP0,RP1 ; dungeon_quest.c:3455      CMP16 RP0,RP1
.org 0x2EB0
    BNE +16 ; dungeon_quest.c:3456      BNE L_338
.org 0x2EB2
    LDXI R0,[RP3+2] ; dungeon_quest.c:3458      LDXI R0,[RP3+2]
.org 0x2EB5
    LDI R1,0x00 ; dungeon_quest.c:3459      LDI R1,0
.org 0x2EB8
    DEC16 RP0 ; dungeon_quest.c:3460      DEC16 RP0
.org 0x2EBA
    LDI R1,0x00 ; dungeon_quest.c:3461      LDI R1,0
.org 0x2EBD
    STXI [RP3+2],R0 ; dungeon_quest.c:3462      STXI [RP3+2],R0
.org 0x2EC0
    JR +14 ; dungeon_quest.c:3463      JR L_339
.org 0x2EC2
    LDXI R0,[RP3+2] ; dungeon_quest.c:3465      LDXI R0,[RP3+2]
.org 0x2EC5
    LDI R1,0x00 ; dungeon_quest.c:3466      LDI R1,0
.org 0x2EC8
    INC16 RP0 ; dungeon_quest.c:3467      INC16 RP0
.org 0x2ECA
    LDI R1,0x00 ; dungeon_quest.c:3468      LDI R1,0
.org 0x2ECD
    STXI [RP3+2],R0 ; dungeon_quest.c:3469      STXI [RP3+2],R0
.org 0x2ED0
    LDXI R0,[RP3+2] ; dungeon_quest.c:3474      LDXI R0,[RP3+2]
.org 0x2ED3
    LDI R1,0x00 ; dungeon_quest.c:3475      LDI R1,0
.org 0x2ED6
    LD R2,[0x8F28] ; dungeon_quest.c:3476      LD R2,[c_7078]
.org 0x2EDA
    LDI R3,0x00 ; dungeon_quest.c:3477      LDI R3,0
.org 0x2EDD
    CMP16 RP0,RP1 ; dungeon_quest.c:3478      CMP16 RP0,RP1
.org 0x2EDF
    BNE +37 ; dungeon_quest.c:3479      BNE L_342
.org 0x2EE1
    LDXI R0,[RP3+3] ; dungeon_quest.c:3481      LDXI R0,[RP3+3]
.org 0x2EE4
    LDI R1,0x00 ; dungeon_quest.c:3482      LDI R1,0
.org 0x2EE7
    LD R2,[0x8F29] ; dungeon_quest.c:3483      LD R2,[c_7079]
.org 0x2EEB
    LDI R3,0x00 ; dungeon_quest.c:3484      LDI R3,0
.org 0x2EEE
    CMP16 RP0,RP1 ; dungeon_quest.c:3485      CMP16 RP0,RP1
.org 0x2EF0
    LDI16 RP0,0x0001 ; dungeon_quest.c:3486      LDI16 RP0,1
.org 0x2EF4
    BEQ +4 ; dungeon_quest.c:3487      BEQ +4
.org 0x2EF6
    LDI16 RP0,0x0000 ; dungeon_quest.c:3488      LDI16 RP0,0
.org 0x2EFA
    OR R0,R1 ; dungeon_quest.c:3489      OR R0,R1
.org 0x2EFC
    LDI16 RP0,0x0000 ; dungeon_quest.c:3490      LDI16 RP0,0
.org 0x2F00
    BEQ +2 ; dungeon_quest.c:3491      BEQ +2
.org 0x2F02
    INC16 RP0 ; dungeon_quest.c:3492      INC16 RP0
.org 0x2F04
    JR +4 ; dungeon_quest.c:3493      JR L_343
.org 0x2F06
    LDI16 RP0,0x0000 ; dungeon_quest.c:3495      LDI16 RP0,0
.org 0x2F0A
    OR R0,R1 ; dungeon_quest.c:3497      OR R0,R1
.org 0x2F0C
    BEQ +13 ; dungeon_quest.c:3498      BEQ L_340
.org 0x2F0E
    CALL 0x2D7C ; dungeon_quest.c:3500      CALL c_68757274
.org 0x2F11
    LDI16 RP0,0x0001 ; dungeon_quest.c:3501      LDI16 RP0,0x0001
.org 0x2F15
    LDI R1,0x00 ; dungeon_quest.c:3502      LDI R1,0
.org 0x2F18
    JMP 0x3010 ; dungeon_quest.c:3503      JMP L_327
.org 0x2F1B
    LDI16 RP0,0x8BFE ; dungeon_quest.c:3507      LDI16 RP0,c_776F726C64
.org 0x2F1F
    PUSH16 RP0 ; dungeon_quest.c:3508      PUSH16 RP0
.org 0x2F21
    LDXI R0,[RP3+2] ; dungeon_quest.c:3509      LDXI R0,[RP3+2]
.org 0x2F24
    LDI R1,0x00 ; dungeon_quest.c:3510      LDI R1,0
.org 0x2F27
    LDI R1,0x00 ; dungeon_quest.c:3511      LDI R1,0
.org 0x2F2A
    PUSH16 RP0 ; dungeon_quest.c:3512      PUSH16 RP0
.org 0x2F2C
    LDXI R0,[RP3+3] ; dungeon_quest.c:3513      LDXI R0,[RP3+3]
.org 0x2F2F
    LDI R1,0x00 ; dungeon_quest.c:3514      LDI R1,0
.org 0x2F32
    LDI R1,0x00 ; dungeon_quest.c:3515      LDI R1,0
.org 0x2F35
    PUSH16 RP0 ; dungeon_quest.c:3516      PUSH16 RP0
.org 0x2F37
    CALL 0x1515 ; dungeon_quest.c:3517      CALL c_706F73
.org 0x2F3A
    ADJSP +4 ; dungeon_quest.c:3518      ADJSP +4
.org 0x2F3C
    MOV16 RP1,RP0 ; dungeon_quest.c:3519      MOV16 RP1,RP0
.org 0x2F3E
    POP16 RP0 ; dungeon_quest.c:3520      POP16 RP0
.org 0x2F40
    ADD16 RP0,RP1 ; dungeon_quest.c:3521      ADD16 RP0,RP1
.org 0x2F42
    LDX R0,[RP0] ; dungeon_quest.c:3522      LDX R0,[RP0]
.org 0x2F44
    LDI R1,0x00 ; dungeon_quest.c:3523      LDI R1,0
.org 0x2F47
    LDI16 RP1,0x002E ; dungeon_quest.c:3524      LDI16 RP1,0x002E
.org 0x2F4B
    CMP16 RP0,RP1 ; dungeon_quest.c:3525      CMP16 RP0,RP1
.org 0x2F4D
    BNE +55 ; dungeon_quest.c:3526      BNE L_347
.org 0x2F4F
    LDXI R0,[RP3+2] ; dungeon_quest.c:3528      LDXI R0,[RP3+2]
.org 0x2F52
    LDI R1,0x00 ; dungeon_quest.c:3529      LDI R1,0
.org 0x2F55
    LDI R1,0x00 ; dungeon_quest.c:3530      LDI R1,0
.org 0x2F58
    PUSH16 RP0 ; dungeon_quest.c:3531      PUSH16 RP0
.org 0x2F5A
    LDXI R0,[RP3+3] ; dungeon_quest.c:3532      LDXI R0,[RP3+3]
.org 0x2F5D
    LDI R1,0x00 ; dungeon_quest.c:3533      LDI R1,0
.org 0x2F60
    LDI R1,0x00 ; dungeon_quest.c:3534      LDI R1,0
.org 0x2F63
    PUSH16 RP0 ; dungeon_quest.c:3535      PUSH16 RP0
.org 0x2F65
    CALL 0x2C91 ; dungeon_quest.c:3536      CALL c_656E656D795F6174
.org 0x2F68
    ADJSP +4 ; dungeon_quest.c:3537      ADJSP +4
.org 0x2F6A
    LDI16 RP1,0x00FF ; dungeon_quest.c:3538      LDI16 RP1,0x00FF
.org 0x2F6E
    CMP16 RP0,RP1 ; dungeon_quest.c:3539      CMP16 RP0,RP1
.org 0x2F70
    LDI16 RP0,0x0001 ; dungeon_quest.c:3540      LDI16 RP0,1
.org 0x2F74
    BNE +4 ; dungeon_quest.c:3541      BNE +4
.org 0x2F76
    LDI16 RP0,0x0000 ; dungeon_quest.c:3542      LDI16 RP0,0
.org 0x2F7A
    OR R0,R1 ; dungeon_quest.c:3543      OR R0,R1
.org 0x2F7C
    LDI16 RP0,0x0000 ; dungeon_quest.c:3544      LDI16 RP0,0
.org 0x2F80
    BEQ +2 ; dungeon_quest.c:3545      BEQ +2
.org 0x2F82
    INC16 RP0 ; dungeon_quest.c:3546      INC16 RP0
.org 0x2F84
    JR +4 ; dungeon_quest.c:3547      JR L_348
.org 0x2F86
    LDI16 RP0,0x0001 ; dungeon_quest.c:3549      LDI16 RP0,1
.org 0x2F8A
    OR R0,R1 ; dungeon_quest.c:3551      OR R0,R1
.org 0x2F8C
    BEQ +9 ; dungeon_quest.c:3552      BEQ L_345
.org 0x2F8E
    LDI16 RP0,0x0000 ; dungeon_quest.c:3554      LDI16 RP0,0x0000
.org 0x2F92
    LDI R1,0x00 ; dungeon_quest.c:3555      LDI R1,0
.org 0x2F95
    JR +121 ; dungeon_quest.c:3556      JR L_327
.org 0x2F97
    LDI16 RP0,0x8F2E ; dungeon_quest.c:3559      LDI16 RP0,c_6578
.org 0x2F9B
    LDXI R2,[RP3+0] ; dungeon_quest.c:3560      LDXI R2,[RP3+0]
.org 0x2F9E
    LDI R3,0x00 ; dungeon_quest.c:3561      LDI R3,0
.org 0x2FA1
    ADD16 RP0,RP1 ; dungeon_quest.c:3562      ADD16 RP0,RP1
.org 0x2FA3
    PUSH16 RP0 ; dungeon_quest.c:3563      PUSH16 RP0
.org 0x2FA5
    LDXI R0,[RP3+2] ; dungeon_quest.c:3564      LDXI R0,[RP3+2]
.org 0x2FA8
    LDI R1,0x00 ; dungeon_quest.c:3565      LDI R1,0
.org 0x2FAB
    LDI R1,0x00 ; dungeon_quest.c:3566      LDI R1,0
.org 0x2FAE
    POP16 RP1 ; dungeon_quest.c:3567      POP16 RP1
.org 0x2FB0
    STX [RP1],R0 ; dungeon_quest.c:3568      STX [RP1],R0
.org 0x2FB2
    LDI16 RP0,0x8F35 ; dungeon_quest.c:3569      LDI16 RP0,c_6579
.org 0x2FB6
    LDXI R2,[RP3+0] ; dungeon_quest.c:3570      LDXI R2,[RP3+0]
.org 0x2FB9
    LDI R3,0x00 ; dungeon_quest.c:3571      LDI R3,0
.org 0x2FBC
    ADD16 RP0,RP1 ; dungeon_quest.c:3572      ADD16 RP0,RP1
.org 0x2FBE
    PUSH16 RP0 ; dungeon_quest.c:3573      PUSH16 RP0
.org 0x2FC0
    LDXI R0,[RP3+3] ; dungeon_quest.c:3574      LDXI R0,[RP3+3]
.org 0x2FC3
    LDI R1,0x00 ; dungeon_quest.c:3575      LDI R1,0
.org 0x2FC6
    LDI R1,0x00 ; dungeon_quest.c:3576      LDI R1,0
.org 0x2FC9
    POP16 RP1 ; dungeon_quest.c:3577      POP16 RP1
.org 0x2FCB
    STX [RP1],R0 ; dungeon_quest.c:3578      STX [RP1],R0
.org 0x2FCD
    LDXI R0,[RP3+4] ; dungeon_quest.c:3579      LDXI R0,[RP3+4]
.org 0x2FD0
    LDI R1,0x00 ; dungeon_quest.c:3580      LDI R1,0
.org 0x2FD3
    LDI R1,0x00 ; dungeon_quest.c:3581      LDI R1,0
.org 0x2FD6
    PUSH16 RP0 ; dungeon_quest.c:3582      PUSH16 RP0
.org 0x2FD8
    LDXI R0,[RP3+5] ; dungeon_quest.c:3583      LDXI R0,[RP3+5]
.org 0x2FDB
    LDI R1,0x00 ; dungeon_quest.c:3584      LDI R1,0
.org 0x2FDE
    LDI R1,0x00 ; dungeon_quest.c:3585      LDI R1,0
.org 0x2FE1
    PUSH16 RP0 ; dungeon_quest.c:3586      PUSH16 RP0
.org 0x2FE3
    CALL 0x162A ; dungeon_quest.c:3587      CALL c_63656C6C
.org 0x2FE6
    ADJSP +4 ; dungeon_quest.c:3588      ADJSP +4
.org 0x2FE8
    LDXI R0,[RP3+2] ; dungeon_quest.c:3589      LDXI R0,[RP3+2]
.org 0x2FEB
    LDI R1,0x00 ; dungeon_quest.c:3590      LDI R1,0
.org 0x2FEE
    LDI R1,0x00 ; dungeon_quest.c:3591      LDI R1,0
.org 0x2FF1
    PUSH16 RP0 ; dungeon_quest.c:3592      PUSH16 RP0
.org 0x2FF3
    LDXI R0,[RP3+3] ; dungeon_quest.c:3593      LDXI R0,[RP3+3]
.org 0x2FF6
    LDI R1,0x00 ; dungeon_quest.c:3594      LDI R1,0
.org 0x2FF9
    LDI R1,0x00 ; dungeon_quest.c:3595      LDI R1,0
.org 0x2FFC
    PUSH16 RP0 ; dungeon_quest.c:3596      PUSH16 RP0
.org 0x2FFE
    CALL 0x162A ; dungeon_quest.c:3597      CALL c_63656C6C
.org 0x3001
    ADJSP +4 ; dungeon_quest.c:3598      ADJSP +4
.org 0x3003
    LDI16 RP0,0x0001 ; dungeon_quest.c:3599      LDI16 RP0,0x0001
.org 0x3007
    LDI R1,0x00 ; dungeon_quest.c:3600      LDI R1,0
.org 0x300A
    JR +4 ; dungeon_quest.c:3601      JR L_327
.org 0x300C
    LDI16 RP0,0x0000 ; dungeon_quest.c:3603      LDI16 RP0,0
.org 0x3010
    LDI16 RP1,0x000C ; dungeon_quest.c:3605      LDI16 RP1,12
.org 0x3014
    ADD16 RP3,RP1 ; dungeon_quest.c:3606      ADD16 RP3,RP1
.org 0x3016
    RET ; dungeon_quest.c:3607      RET
.org 0x3017
    LDI16 RP1,0x000B ; dungeon_quest.c:3611      LDI16 RP1,11
.org 0x301B
    SUB16 RP3,RP1 ; dungeon_quest.c:3612      SUB16 RP3,RP1
.org 0x301D
    LDI16 RP1,0xA000 ; dungeon_quest.c:3613      LDI16 RP1,0xA000
.org 0x3021
    CMP16 RP3,RP1 ; dungeon_quest.c:3614      CMP16 RP3,RP1
.org 0x3023
    BHS +3 ; dungeon_quest.c:3615      BHS +3
.org 0x3025
    JMP 0x46FA ; dungeon_quest.c:3616      JMP __frame_fault
.org 0x3028
    LD R0,[0x8F43] ; dungeon_quest.c:3626      LD R0,[c_7475726E73]
.org 0x302C
    LDI R1,0x00 ; dungeon_quest.c:3627      LDI R1,0
.org 0x302F
    INC16 RP0 ; dungeon_quest.c:3628      INC16 RP0
.org 0x3031
    LDI R1,0x00 ; dungeon_quest.c:3629      LDI R1,0
.org 0x3034
    ST [0x8F43],R0 ; dungeon_quest.c:3630      ST [c_7475726E73+0],R0
.org 0x3038
    LDI16 RP0,0x0000 ; dungeon_quest.c:3632      LDI16 RP0,0x0000
.org 0x303C
    LDI R1,0x00 ; dungeon_quest.c:3633      LDI R1,0
.org 0x303F
    STXI [RP3+0],R0 ; dungeon_quest.c:3634      STXI [RP3+0],R0
.org 0x3042
    JMP 0x3334 ; dungeon_quest.c:3635      JMP L_363
.org 0x3045
    LDI16 RP0,0x8F3C ; dungeon_quest.c:3638      LDI16 RP0,c_6568
.org 0x3049
    LDXI R2,[RP3+0] ; dungeon_quest.c:3639      LDXI R2,[RP3+0]
.org 0x304C
    LDI R3,0x00 ; dungeon_quest.c:3640      LDI R3,0
.org 0x304F
    ADD16 RP0,RP1 ; dungeon_quest.c:3641      ADD16 RP0,RP1
.org 0x3051
    LDX R0,[RP0] ; dungeon_quest.c:3642      LDX R0,[RP0]
.org 0x3053
    LDI R1,0x00 ; dungeon_quest.c:3643      LDI R1,0
.org 0x3056
    OR R0,R1 ; dungeon_quest.c:3644      OR R0,R1
.org 0x3058
    LDI16 RP0,0x0000 ; dungeon_quest.c:3645      LDI16 RP0,0
.org 0x305C
    BNE +2 ; dungeon_quest.c:3646      BNE +2
.org 0x305E
    INC16 RP0 ; dungeon_quest.c:3647      INC16 RP0
.org 0x3060
    OR R0,R1 ; dungeon_quest.c:3648      OR R0,R1
.org 0x3062
    BEQ +3 ; dungeon_quest.c:3649      BEQ L_365
.org 0x3064
    JMP 0x3326 ; dungeon_quest.c:3651      JMP L_361
.org 0x3067
    LD R0,[0x8F28] ; dungeon_quest.c:3654      LD R0,[c_7078]
.org 0x306B
    LDI R1,0x00 ; dungeon_quest.c:3655      LDI R1,0
.org 0x306E
    PUSH16 RP0 ; dungeon_quest.c:3656      PUSH16 RP0
.org 0x3070
    LDI16 RP0,0x8F2E ; dungeon_quest.c:3657      LDI16 RP0,c_6578
.org 0x3074
    LDXI R2,[RP3+0] ; dungeon_quest.c:3658      LDXI R2,[RP3+0]
.org 0x3077
    LDI R3,0x00 ; dungeon_quest.c:3659      LDI R3,0
.org 0x307A
    ADD16 RP0,RP1 ; dungeon_quest.c:3660      ADD16 RP0,RP1
.org 0x307C
    LDX R0,[RP0] ; dungeon_quest.c:3661      LDX R0,[RP0]
.org 0x307E
    LDI R1,0x00 ; dungeon_quest.c:3662      LDI R1,0
.org 0x3081
    MOV16 RP1,RP0 ; dungeon_quest.c:3663      MOV16 RP1,RP0
.org 0x3083
    POP16 RP0 ; dungeon_quest.c:3664      POP16 RP0
.org 0x3085
    SUB16 RP0,RP1 ; dungeon_quest.c:3665      SUB16 RP0,RP1
.org 0x3087
    STXI16 [RP3+3],RP0 ; dungeon_quest.c:3666      STXI16 [RP3+3],RP0
.org 0x308A
    LD R0,[0x8F29] ; dungeon_quest.c:3667      LD R0,[c_7079]
.org 0x308E
    LDI R1,0x00 ; dungeon_quest.c:3668      LDI R1,0
.org 0x3091
    PUSH16 RP0 ; dungeon_quest.c:3669      PUSH16 RP0
.org 0x3093
    LDI16 RP0,0x8F35 ; dungeon_quest.c:3670      LDI16 RP0,c_6579
.org 0x3097
    LDXI R2,[RP3+0] ; dungeon_quest.c:3671      LDXI R2,[RP3+0]
.org 0x309A
    LDI R3,0x00 ; dungeon_quest.c:3672      LDI R3,0
.org 0x309D
    ADD16 RP0,RP1 ; dungeon_quest.c:3673      ADD16 RP0,RP1
.org 0x309F
    LDX R0,[RP0] ; dungeon_quest.c:3674      LDX R0,[RP0]
.org 0x30A1
    LDI R1,0x00 ; dungeon_quest.c:3675      LDI R1,0
.org 0x30A4
    MOV16 RP1,RP0 ; dungeon_quest.c:3676      MOV16 RP1,RP0
.org 0x30A6
    POP16 RP0 ; dungeon_quest.c:3677      POP16 RP0
.org 0x30A8
    SUB16 RP0,RP1 ; dungeon_quest.c:3678      SUB16 RP0,RP1
.org 0x30AA
    STXI16 [RP3+5],RP0 ; dungeon_quest.c:3679      STXI16 [RP3+5],RP0
.org 0x30AD
    LDXI16 RP0,[RP3+3] ; dungeon_quest.c:3680      LDXI16 RP0,[RP3+3]
.org 0x30B0
    STXI16 [RP3+7],RP0 ; dungeon_quest.c:3681      STXI16 [RP3+7],RP0
.org 0x30B3
    LDXI16 RP0,[RP3+5] ; dungeon_quest.c:3682      LDXI16 RP0,[RP3+5]
.org 0x30B6
    STXI16 [RP3+9],RP0 ; dungeon_quest.c:3683      STXI16 [RP3+9],RP0
.org 0x30B9
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:3685      LDXI16 RP0,[RP3+7]
.org 0x30BC
    LDI16 RP1,0x0000 ; dungeon_quest.c:3686      LDI16 RP1,0x0000
.org 0x30C0
    CMP16 RP0,RP1 ; dungeon_quest.c:3687      CMP16 RP0,RP1
.org 0x30C2
    BGE +12 ; dungeon_quest.c:3688      BGE L_367
.org 0x30C4
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:3690      LDXI16 RP0,[RP3+7]
.org 0x30C7
    NOT R0 ; dungeon_quest.c:3691      NOT R0
.org 0x30C9
    NOT R1 ; dungeon_quest.c:3692      NOT R1
.org 0x30CB
    INC16 RP0 ; dungeon_quest.c:3693      INC16 RP0
.org 0x30CD
    STXI16 [RP3+7],RP0 ; dungeon_quest.c:3694      STXI16 [RP3+7],RP0
.org 0x30D0
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:3696      LDXI16 RP0,[RP3+9]
.org 0x30D3
    LDI16 RP1,0x0000 ; dungeon_quest.c:3697      LDI16 RP1,0x0000
.org 0x30D7
    CMP16 RP0,RP1 ; dungeon_quest.c:3698      CMP16 RP0,RP1
.org 0x30D9
    BGE +12 ; dungeon_quest.c:3699      BGE L_369
.org 0x30DB
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:3701      LDXI16 RP0,[RP3+9]
.org 0x30DE
    NOT R0 ; dungeon_quest.c:3702      NOT R0
.org 0x30E0
    NOT R1 ; dungeon_quest.c:3703      NOT R1
.org 0x30E2
    INC16 RP0 ; dungeon_quest.c:3704      INC16 RP0
.org 0x30E4
    STXI16 [RP3+9],RP0 ; dungeon_quest.c:3705      STXI16 [RP3+9],RP0
.org 0x30E7
    LDI16 RP0,0x0080 ; dungeon_quest.c:3708      LDI16 RP0,0x0080
.org 0x30EB
    LDI R1,0x00 ; dungeon_quest.c:3709      LDI R1,0
.org 0x30EE
    STXI [RP3+1],R0 ; dungeon_quest.c:3710      STXI [RP3+1],R0
.org 0x30F1
    LDXI16 RP0,[RP3+3] ; dungeon_quest.c:3711      LDXI16 RP0,[RP3+3]
.org 0x30F4
    LDI16 RP1,0x0000 ; dungeon_quest.c:3712      LDI16 RP1,0x0000
.org 0x30F8
    CMP16 RP0,RP1 ; dungeon_quest.c:3713      CMP16 RP0,RP1
.org 0x30FA
    BGE +10 ; dungeon_quest.c:3714      BGE L_371
.org 0x30FC
    LDI16 RP0,0x0040 ; dungeon_quest.c:3716      LDI16 RP0,0x0040
.org 0x3100
    LDI R1,0x00 ; dungeon_quest.c:3717      LDI R1,0
.org 0x3103
    STXI [RP3+1],R0 ; dungeon_quest.c:3718      STXI [RP3+1],R0
.org 0x3106
    LDI16 RP0,0x0020 ; dungeon_quest.c:3720      LDI16 RP0,0x0020
.org 0x310A
    LDI R1,0x00 ; dungeon_quest.c:3721      LDI R1,0
.org 0x310D
    STXI [RP3+2],R0 ; dungeon_quest.c:3722      STXI [RP3+2],R0
.org 0x3110
    LDXI16 RP0,[RP3+5] ; dungeon_quest.c:3723      LDXI16 RP0,[RP3+5]
.org 0x3113
    LDI16 RP1,0x0000 ; dungeon_quest.c:3724      LDI16 RP1,0x0000
.org 0x3117
    CMP16 RP0,RP1 ; dungeon_quest.c:3725      CMP16 RP0,RP1
.org 0x3119
    BGE +10 ; dungeon_quest.c:3726      BGE L_373
.org 0x311B
    LDI16 RP0,0x0010 ; dungeon_quest.c:3728      LDI16 RP0,0x0010
.org 0x311F
    LDI R1,0x00 ; dungeon_quest.c:3729      LDI R1,0
.org 0x3122
    STXI [RP3+2],R0 ; dungeon_quest.c:3730      STXI [RP3+2],R0
.org 0x3125
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:3733      LDXI16 RP0,[RP3+7]
.org 0x3128
    LDXI16 RP1,[RP3+9] ; dungeon_quest.c:3734      LDXI16 RP1,[RP3+9]
.org 0x312B
    ADD16 RP0,RP1 ; dungeon_quest.c:3735      ADD16 RP0,RP1
.org 0x312D
    LDI16 RP1,0x0009 ; dungeon_quest.c:3736      LDI16 RP1,0x0009
.org 0x3131
    CMP16 RP0,RP1 ; dungeon_quest.c:3737      CMP16 RP0,RP1
.org 0x3133
    BLE +3 ; dungeon_quest.c:3738      BLE +3
.org 0x3135
    JMP 0x3284 ; dungeon_quest.c:3739      JMP L_375
.org 0x3138
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:3741      LDXI16 RP0,[RP3+7]
.org 0x313B
    LDXI16 RP1,[RP3+9] ; dungeon_quest.c:3742      LDXI16 RP1,[RP3+9]
.org 0x313E
    CMP16 RP0,RP1 ; dungeon_quest.c:3743      CMP16 RP0,RP1
.org 0x3140
    BGE +3 ; dungeon_quest.c:3744      BGE +3
.org 0x3142
    JMP 0x31E6 ; dungeon_quest.c:3745      JMP L_378
.org 0x3145
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:3746      LDXI16 RP0,[RP3+7]
.org 0x3148
    OR R0,R1 ; dungeon_quest.c:3747      OR R0,R1
.org 0x314A
    BEQ +39 ; dungeon_quest.c:3748      BEQ L_383
.org 0x314C
    LDXI R0,[RP3+0] ; dungeon_quest.c:3750      LDXI R0,[RP3+0]
.org 0x314F
    LDI R1,0x00 ; dungeon_quest.c:3751      LDI R1,0
.org 0x3152
    LDI R1,0x00 ; dungeon_quest.c:3752      LDI R1,0
.org 0x3155
    PUSH16 RP0 ; dungeon_quest.c:3753      PUSH16 RP0
.org 0x3157
    LDXI R0,[RP3+1] ; dungeon_quest.c:3754      LDXI R0,[RP3+1]
.org 0x315A
    LDI R1,0x00 ; dungeon_quest.c:3755      LDI R1,0
.org 0x315D
    LDI R1,0x00 ; dungeon_quest.c:3756      LDI R1,0
.org 0x3160
    PUSH16 RP0 ; dungeon_quest.c:3757      PUSH16 RP0
.org 0x3162
    CALL 0x2E05 ; dungeon_quest.c:3758      CALL c_656E656D795F73746570
.org 0x3165
    ADJSP +4 ; dungeon_quest.c:3759      ADJSP +4
.org 0x3167
    OR R0,R1 ; dungeon_quest.c:3760      OR R0,R1
.org 0x3169
    LDI16 RP0,0x0000 ; dungeon_quest.c:3761      LDI16 RP0,0
.org 0x316D
    BEQ +2 ; dungeon_quest.c:3762      BEQ +2
.org 0x316F
    INC16 RP0 ; dungeon_quest.c:3763      INC16 RP0
.org 0x3171
    JR +4 ; dungeon_quest.c:3764      JR L_384
.org 0x3173
    LDI16 RP0,0x0000 ; dungeon_quest.c:3766      LDI16 RP0,0
.org 0x3177
    OR R0,R1 ; dungeon_quest.c:3768      OR R0,R1
.org 0x3179
    BEQ +25 ; dungeon_quest.c:3769      BEQ L_381
.org 0x317B
    LD R0,[0x8F27] ; dungeon_quest.c:3771      LD R0,[c_7374617465]
.org 0x317F
    LDI R1,0x00 ; dungeon_quest.c:3772      LDI R1,0
.org 0x3182
    LDI16 RP1,0x0001 ; dungeon_quest.c:3773      LDI16 RP1,0x0001
.org 0x3186
    CMP16 RP0,RP1 ; dungeon_quest.c:3774      CMP16 RP0,RP1
.org 0x3188
    BEQ +7 ; dungeon_quest.c:3775      BEQ L_386
.org 0x318A
    LDI16 RP0,0x0000 ; dungeon_quest.c:3777      LDI16 RP0,0
.org 0x318E
    JMP 0x3349 ; dungeon_quest.c:3778      JMP L_349
.org 0x3191
    JMP 0x3326 ; dungeon_quest.c:3780      JMP L_361
.org 0x3194
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:3783      LDXI16 RP0,[RP3+9]
.org 0x3197
    OR R0,R1 ; dungeon_quest.c:3784      OR R0,R1
.org 0x3199
    BEQ +39 ; dungeon_quest.c:3785      BEQ L_390
.org 0x319B
    LDXI R0,[RP3+0] ; dungeon_quest.c:3787      LDXI R0,[RP3+0]
.org 0x319E
    LDI R1,0x00 ; dungeon_quest.c:3788      LDI R1,0
.org 0x31A1
    LDI R1,0x00 ; dungeon_quest.c:3789      LDI R1,0
.org 0x31A4
    PUSH16 RP0 ; dungeon_quest.c:3790      PUSH16 RP0
.org 0x31A6
    LDXI R0,[RP3+2] ; dungeon_quest.c:3791      LDXI R0,[RP3+2]
.org 0x31A9
    LDI R1,0x00 ; dungeon_quest.c:3792      LDI R1,0
.org 0x31AC
    LDI R1,0x00 ; dungeon_quest.c:3793      LDI R1,0
.org 0x31AF
    PUSH16 RP0 ; dungeon_quest.c:3794      PUSH16 RP0
.org 0x31B1
    CALL 0x2E05 ; dungeon_quest.c:3795      CALL c_656E656D795F73746570
.org 0x31B4
    ADJSP +4 ; dungeon_quest.c:3796      ADJSP +4
.org 0x31B6
    OR R0,R1 ; dungeon_quest.c:3797      OR R0,R1
.org 0x31B8
    LDI16 RP0,0x0000 ; dungeon_quest.c:3798      LDI16 RP0,0
.org 0x31BC
    BEQ +2 ; dungeon_quest.c:3799      BEQ +2
.org 0x31BE
    INC16 RP0 ; dungeon_quest.c:3800      INC16 RP0
.org 0x31C0
    JR +4 ; dungeon_quest.c:3801      JR L_391
.org 0x31C2
    LDI16 RP0,0x0000 ; dungeon_quest.c:3803      LDI16 RP0,0
.org 0x31C6
    OR R0,R1 ; dungeon_quest.c:3805      OR R0,R1
.org 0x31C8
    BEQ +25 ; dungeon_quest.c:3806      BEQ L_388
.org 0x31CA
    LD R0,[0x8F27] ; dungeon_quest.c:3808      LD R0,[c_7374617465]
.org 0x31CE
    LDI R1,0x00 ; dungeon_quest.c:3809      LDI R1,0
.org 0x31D1
    LDI16 RP1,0x0001 ; dungeon_quest.c:3810      LDI16 RP1,0x0001
.org 0x31D5
    CMP16 RP0,RP1 ; dungeon_quest.c:3811      CMP16 RP0,RP1
.org 0x31D7
    BEQ +7 ; dungeon_quest.c:3812      BEQ L_393
.org 0x31D9
    LDI16 RP0,0x0000 ; dungeon_quest.c:3814      LDI16 RP0,0
.org 0x31DD
    JMP 0x3349 ; dungeon_quest.c:3815      JMP L_349
.org 0x31E0
    JMP 0x3326 ; dungeon_quest.c:3817      JMP L_361
.org 0x31E3
    JMP 0x3284 ; dungeon_quest.c:3821      JMP L_379
.org 0x31E6
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:3824      LDXI16 RP0,[RP3+9]
.org 0x31E9
    OR R0,R1 ; dungeon_quest.c:3825      OR R0,R1
.org 0x31EB
    BEQ +39 ; dungeon_quest.c:3826      BEQ L_398
.org 0x31ED
    LDXI R0,[RP3+0] ; dungeon_quest.c:3828      LDXI R0,[RP3+0]
.org 0x31F0
    LDI R1,0x00 ; dungeon_quest.c:3829      LDI R1,0
.org 0x31F3
    LDI R1,0x00 ; dungeon_quest.c:3830      LDI R1,0
.org 0x31F6
    PUSH16 RP0 ; dungeon_quest.c:3831      PUSH16 RP0
.org 0x31F8
    LDXI R0,[RP3+2] ; dungeon_quest.c:3832      LDXI R0,[RP3+2]
.org 0x31FB
    LDI R1,0x00 ; dungeon_quest.c:3833      LDI R1,0
.org 0x31FE
    LDI R1,0x00 ; dungeon_quest.c:3834      LDI R1,0
.org 0x3201
    PUSH16 RP0 ; dungeon_quest.c:3835      PUSH16 RP0
.org 0x3203
    CALL 0x2E05 ; dungeon_quest.c:3836      CALL c_656E656D795F73746570
.org 0x3206
    ADJSP +4 ; dungeon_quest.c:3837      ADJSP +4
.org 0x3208
    OR R0,R1 ; dungeon_quest.c:3838      OR R0,R1
.org 0x320A
    LDI16 RP0,0x0000 ; dungeon_quest.c:3839      LDI16 RP0,0
.org 0x320E
    BEQ +2 ; dungeon_quest.c:3840      BEQ +2
.org 0x3210
    INC16 RP0 ; dungeon_quest.c:3841      INC16 RP0
.org 0x3212
    JR +4 ; dungeon_quest.c:3842      JR L_399
.org 0x3214
    LDI16 RP0,0x0000 ; dungeon_quest.c:3844      LDI16 RP0,0
.org 0x3218
    OR R0,R1 ; dungeon_quest.c:3846      OR R0,R1
.org 0x321A
    BEQ +25 ; dungeon_quest.c:3847      BEQ L_396
.org 0x321C
    LD R0,[0x8F27] ; dungeon_quest.c:3849      LD R0,[c_7374617465]
.org 0x3220
    LDI R1,0x00 ; dungeon_quest.c:3850      LDI R1,0
.org 0x3223
    LDI16 RP1,0x0001 ; dungeon_quest.c:3851      LDI16 RP1,0x0001
.org 0x3227
    CMP16 RP0,RP1 ; dungeon_quest.c:3852      CMP16 RP0,RP1
.org 0x3229
    BEQ +7 ; dungeon_quest.c:3853      BEQ L_401
.org 0x322B
    LDI16 RP0,0x0000 ; dungeon_quest.c:3855      LDI16 RP0,0
.org 0x322F
    JMP 0x3349 ; dungeon_quest.c:3856      JMP L_349
.org 0x3232
    JMP 0x3326 ; dungeon_quest.c:3858      JMP L_361
.org 0x3235
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:3861      LDXI16 RP0,[RP3+7]
.org 0x3238
    OR R0,R1 ; dungeon_quest.c:3862      OR R0,R1
.org 0x323A
    BEQ +39 ; dungeon_quest.c:3863      BEQ L_405
.org 0x323C
    LDXI R0,[RP3+0] ; dungeon_quest.c:3865      LDXI R0,[RP3+0]
.org 0x323F
    LDI R1,0x00 ; dungeon_quest.c:3866      LDI R1,0
.org 0x3242
    LDI R1,0x00 ; dungeon_quest.c:3867      LDI R1,0
.org 0x3245
    PUSH16 RP0 ; dungeon_quest.c:3868      PUSH16 RP0
.org 0x3247
    LDXI R0,[RP3+1] ; dungeon_quest.c:3869      LDXI R0,[RP3+1]
.org 0x324A
    LDI R1,0x00 ; dungeon_quest.c:3870      LDI R1,0
.org 0x324D
    LDI R1,0x00 ; dungeon_quest.c:3871      LDI R1,0
.org 0x3250
    PUSH16 RP0 ; dungeon_quest.c:3872      PUSH16 RP0
.org 0x3252
    CALL 0x2E05 ; dungeon_quest.c:3873      CALL c_656E656D795F73746570
.org 0x3255
    ADJSP +4 ; dungeon_quest.c:3874      ADJSP +4
.org 0x3257
    OR R0,R1 ; dungeon_quest.c:3875      OR R0,R1
.org 0x3259
    LDI16 RP0,0x0000 ; dungeon_quest.c:3876      LDI16 RP0,0
.org 0x325D
    BEQ +2 ; dungeon_quest.c:3877      BEQ +2
.org 0x325F
    INC16 RP0 ; dungeon_quest.c:3878      INC16 RP0
.org 0x3261
    JR +4 ; dungeon_quest.c:3879      JR L_406
.org 0x3263
    LDI16 RP0,0x0000 ; dungeon_quest.c:3881      LDI16 RP0,0
.org 0x3267
    OR R0,R1 ; dungeon_quest.c:3883      OR R0,R1
.org 0x3269
    BEQ +25 ; dungeon_quest.c:3884      BEQ L_403
.org 0x326B
    LD R0,[0x8F27] ; dungeon_quest.c:3886      LD R0,[c_7374617465]
.org 0x326F
    LDI R1,0x00 ; dungeon_quest.c:3887      LDI R1,0
.org 0x3272
    LDI16 RP1,0x0001 ; dungeon_quest.c:3888      LDI16 RP1,0x0001
.org 0x3276
    CMP16 RP0,RP1 ; dungeon_quest.c:3889      CMP16 RP0,RP1
.org 0x3278
    BEQ +7 ; dungeon_quest.c:3890      BEQ L_408
.org 0x327A
    LDI16 RP0,0x0000 ; dungeon_quest.c:3892      LDI16 RP0,0
.org 0x327E
    JMP 0x3349 ; dungeon_quest.c:3893      JMP L_349
.org 0x3281
    JMP 0x3326 ; dungeon_quest.c:3895      JMP L_361
.org 0x3284
    LD R0,[0x8F43] ; dungeon_quest.c:3903      LD R0,[c_7475726E73]
.org 0x3288
    LDI R1,0x00 ; dungeon_quest.c:3904      LDI R1,0
.org 0x328B
    LDXI R2,[RP3+0] ; dungeon_quest.c:3905      LDXI R2,[RP3+0]
.org 0x328E
    LDI R3,0x00 ; dungeon_quest.c:3906      LDI R3,0
.org 0x3291
    ADD16 RP0,RP1 ; dungeon_quest.c:3907      ADD16 RP0,RP1
.org 0x3293
    ANDI R0,0x03 ; dungeon_quest.c:3908      ANDI R0,3
.org 0x3296
    LDI R1,0x00 ; dungeon_quest.c:3909      LDI R1,0
.org 0x3299
    LDI R1,0x00 ; dungeon_quest.c:3910      LDI R1,0
.org 0x329C
    LDI R1,0x00 ; dungeon_quest.c:3911      LDI R1,0
.org 0x329F
    STXI [RP3+1],R0 ; dungeon_quest.c:3912      STXI [RP3+1],R0
.org 0x32A2
    LDXI R0,[RP3+1] ; dungeon_quest.c:3913      LDXI R0,[RP3+1]
.org 0x32A5
    LDI R1,0x00 ; dungeon_quest.c:3914      LDI R1,0
.org 0x32A8
    OR R0,R1 ; dungeon_quest.c:3915      OR R0,R1
.org 0x32AA
    BNE +12 ; dungeon_quest.c:3916      BNE L_410
.org 0x32AC
    LDI16 RP0,0x0010 ; dungeon_quest.c:3918      LDI16 RP0,0x0010
.org 0x32B0
    LDI R1,0x00 ; dungeon_quest.c:3919      LDI R1,0
.org 0x32B3
    STXI [RP3+2],R0 ; dungeon_quest.c:3920      STXI [RP3+2],R0
.org 0x32B6
    JR +62 ; dungeon_quest.c:3921      JR L_411
.org 0x32B8
    LDXI R0,[RP3+1] ; dungeon_quest.c:3923      LDXI R0,[RP3+1]
.org 0x32BB
    LDI R1,0x00 ; dungeon_quest.c:3924      LDI R1,0
.org 0x32BE
    LDI16 RP1,0x0001 ; dungeon_quest.c:3925      LDI16 RP1,0x0001
.org 0x32C2
    CMP16 RP0,RP1 ; dungeon_quest.c:3926      CMP16 RP0,RP1
.org 0x32C4
    BNE +12 ; dungeon_quest.c:3927      BNE L_412
.org 0x32C6
    LDI16 RP0,0x0020 ; dungeon_quest.c:3929      LDI16 RP0,0x0020
.org 0x32CA
    LDI R1,0x00 ; dungeon_quest.c:3930      LDI R1,0
.org 0x32CD
    STXI [RP3+2],R0 ; dungeon_quest.c:3931      STXI [RP3+2],R0
.org 0x32D0
    JR +36 ; dungeon_quest.c:3932      JR L_413
.org 0x32D2
    LDXI R0,[RP3+1] ; dungeon_quest.c:3934      LDXI R0,[RP3+1]
.org 0x32D5
    LDI R1,0x00 ; dungeon_quest.c:3935      LDI R1,0
.org 0x32D8
    LDI16 RP1,0x0002 ; dungeon_quest.c:3936      LDI16 RP1,0x0002
.org 0x32DC
    CMP16 RP0,RP1 ; dungeon_quest.c:3937      CMP16 RP0,RP1
.org 0x32DE
    BNE +12 ; dungeon_quest.c:3938      BNE L_414
.org 0x32E0
    LDI16 RP0,0x0040 ; dungeon_quest.c:3940      LDI16 RP0,0x0040
.org 0x32E4
    LDI R1,0x00 ; dungeon_quest.c:3941      LDI R1,0
.org 0x32E7
    STXI [RP3+2],R0 ; dungeon_quest.c:3942      STXI [RP3+2],R0
.org 0x32EA
    JR +10 ; dungeon_quest.c:3943      JR L_415
.org 0x32EC
    LDI16 RP0,0x0080 ; dungeon_quest.c:3945      LDI16 RP0,0x0080
.org 0x32F0
    LDI R1,0x00 ; dungeon_quest.c:3946      LDI R1,0
.org 0x32F3
    STXI [RP3+2],R0 ; dungeon_quest.c:3947      STXI [RP3+2],R0
.org 0x32F6
    LDXI R0,[RP3+0] ; dungeon_quest.c:3952      LDXI R0,[RP3+0]
.org 0x32F9
    LDI R1,0x00 ; dungeon_quest.c:3953      LDI R1,0
.org 0x32FC
    LDI R1,0x00 ; dungeon_quest.c:3954      LDI R1,0
.org 0x32FF
    PUSH16 RP0 ; dungeon_quest.c:3955      PUSH16 RP0
.org 0x3301
    LDXI R0,[RP3+2] ; dungeon_quest.c:3956      LDXI R0,[RP3+2]
.org 0x3304
    LDI R1,0x00 ; dungeon_quest.c:3957      LDI R1,0
.org 0x3307
    LDI R1,0x00 ; dungeon_quest.c:3958      LDI R1,0
.org 0x330A
    PUSH16 RP0 ; dungeon_quest.c:3959      PUSH16 RP0
.org 0x330C
    CALL 0x2E05 ; dungeon_quest.c:3960      CALL c_656E656D795F73746570
.org 0x330F
    ADJSP +4 ; dungeon_quest.c:3961      ADJSP +4
.org 0x3311
    LD R0,[0x8F27] ; dungeon_quest.c:3962      LD R0,[c_7374617465]
.org 0x3315
    LDI R1,0x00 ; dungeon_quest.c:3963      LDI R1,0
.org 0x3318
    LDI16 RP1,0x0001 ; dungeon_quest.c:3964      LDI16 RP1,0x0001
.org 0x331C
    CMP16 RP0,RP1 ; dungeon_quest.c:3965      CMP16 RP0,RP1
.org 0x331E
    BEQ +6 ; dungeon_quest.c:3966      BEQ L_416
.org 0x3320
    LDI16 RP0,0x0000 ; dungeon_quest.c:3968      LDI16 RP0,0
.org 0x3324
    JR +35 ; dungeon_quest.c:3969      JR L_349
.org 0x3326
    LDXI R0,[RP3+0] ; dungeon_quest.c:3974      LDXI R0,[RP3+0]
.org 0x3329
    LDI R1,0x00 ; dungeon_quest.c:3975      LDI R1,0
.org 0x332C
    INC16 RP0 ; dungeon_quest.c:3976      INC16 RP0
.org 0x332E
    LDI R1,0x00 ; dungeon_quest.c:3977      LDI R1,0
.org 0x3331
    STXI [RP3+0],R0 ; dungeon_quest.c:3978      STXI [RP3+0],R0
.org 0x3334
    LDXI R0,[RP3+0] ; dungeon_quest.c:3980      LDXI R0,[RP3+0]
.org 0x3337
    LDI R1,0x00 ; dungeon_quest.c:3981      LDI R1,0
.org 0x333A
    LDI16 RP1,0x0007 ; dungeon_quest.c:3982      LDI16 RP1,0x0007
.org 0x333E
    CMP16 RP0,RP1 ; dungeon_quest.c:3983      CMP16 RP0,RP1
.org 0x3340
    BGE +3 ; dungeon_quest.c:3984      BGE +3
.org 0x3342
    JMP 0x3045 ; dungeon_quest.c:3985      JMP L_360
.org 0x3345
    LDI16 RP0,0x0000 ; dungeon_quest.c:3989      LDI16 RP0,0
.org 0x3349
    LDI16 RP1,0x000B ; dungeon_quest.c:3991      LDI16 RP1,11
.org 0x334D
    ADD16 RP3,RP1 ; dungeon_quest.c:3992      ADD16 RP3,RP1
.org 0x334F
    RET ; dungeon_quest.c:3993      RET
.org 0x3350
    LDI16 RP1,0x0017 ; dungeon_quest.c:3997      LDI16 RP1,23
.org 0x3354
    SUB16 RP3,RP1 ; dungeon_quest.c:3998      SUB16 RP3,RP1
.org 0x3356
    LDI16 RP1,0xA000 ; dungeon_quest.c:3999      LDI16 RP1,0xA000
.org 0x335A
    CMP16 RP3,RP1 ; dungeon_quest.c:4000      CMP16 RP3,RP1
.org 0x335C
    BHS +3 ; dungeon_quest.c:4001      BHS +3
.org 0x335E
    JMP 0x46FA ; dungeon_quest.c:4002      JMP __frame_fault
.org 0x3361
    LDI16 RP0,0x00FF ; dungeon_quest.c:4018      LDI16 RP0,0x00FF
.org 0x3365
    LDI R1,0x00 ; dungeon_quest.c:4019      LDI R1,0
.org 0x3368
    STXI [RP3+1],R0 ; dungeon_quest.c:4020      STXI [RP3+1],R0
.org 0x336B
    LDI16 RP0,0x7FFF ; dungeon_quest.c:4021      LDI16 RP0,0x7FFF
.org 0x336F
    STXI16 [RP3+21],RP0 ; dungeon_quest.c:4022      STXI16 [RP3+21],RP0
.org 0x3372
    LDI16 RP0,0x0000 ; dungeon_quest.c:4023      LDI16 RP0,0x0000
.org 0x3376
    LDI R1,0x00 ; dungeon_quest.c:4024      LDI R1,0
.org 0x3379
    STXI [RP3+0],R0 ; dungeon_quest.c:4025      STXI [RP3+0],R0
.org 0x337C
    JMP 0x366B ; dungeon_quest.c:4026      JMP L_439
.org 0x337F
    LDI16 RP0,0x8F3C ; dungeon_quest.c:4028      LDI16 RP0,c_6568
.org 0x3383
    LDXI R2,[RP3+0] ; dungeon_quest.c:4029      LDXI R2,[RP3+0]
.org 0x3386
    LDI R3,0x00 ; dungeon_quest.c:4030      LDI R3,0
.org 0x3389
    ADD16 RP0,RP1 ; dungeon_quest.c:4031      ADD16 RP0,RP1
.org 0x338B
    LDX R0,[RP0] ; dungeon_quest.c:4032      LDX R0,[RP0]
.org 0x338D
    LDI R1,0x00 ; dungeon_quest.c:4033      LDI R1,0
.org 0x3390
    OR R0,R1 ; dungeon_quest.c:4034      OR R0,R1
.org 0x3392
    LDI16 RP0,0x0000 ; dungeon_quest.c:4035      LDI16 RP0,0
.org 0x3396
    BNE +2 ; dungeon_quest.c:4036      BNE +2
.org 0x3398
    INC16 RP0 ; dungeon_quest.c:4037      INC16 RP0
.org 0x339A
    OR R0,R1 ; dungeon_quest.c:4038      OR R0,R1
.org 0x339C
    BEQ +3 ; dungeon_quest.c:4039      BEQ L_441
.org 0x339E
    JMP 0x365D ; dungeon_quest.c:4041      JMP L_437
.org 0x33A1
    LDI16 RP0,0x8F2E ; dungeon_quest.c:4043      LDI16 RP0,c_6578
.org 0x33A5
    LDXI R2,[RP3+0] ; dungeon_quest.c:4044      LDXI R2,[RP3+0]
.org 0x33A8
    LDI R3,0x00 ; dungeon_quest.c:4045      LDI R3,0
.org 0x33AB
    ADD16 RP0,RP1 ; dungeon_quest.c:4046      ADD16 RP0,RP1
.org 0x33AD
    LDX R0,[RP0] ; dungeon_quest.c:4047      LDX R0,[RP0]
.org 0x33AF
    LDI R1,0x00 ; dungeon_quest.c:4048      LDI R1,0
.org 0x33B2
    LD R2,[0x8F28] ; dungeon_quest.c:4049      LD R2,[c_7078]
.org 0x33B6
    LDI R3,0x00 ; dungeon_quest.c:4050      LDI R3,0
.org 0x33B9
    SUB16 RP0,RP1 ; dungeon_quest.c:4051      SUB16 RP0,RP1
.org 0x33BB
    STXI16 [RP3+5],RP0 ; dungeon_quest.c:4052      STXI16 [RP3+5],RP0
.org 0x33BE
    LDI16 RP0,0x8F35 ; dungeon_quest.c:4053      LDI16 RP0,c_6579
.org 0x33C2
    LDXI R2,[RP3+0] ; dungeon_quest.c:4054      LDXI R2,[RP3+0]
.org 0x33C5
    LDI R3,0x00 ; dungeon_quest.c:4055      LDI R3,0
.org 0x33C8
    ADD16 RP0,RP1 ; dungeon_quest.c:4056      ADD16 RP0,RP1
.org 0x33CA
    LDX R0,[RP0] ; dungeon_quest.c:4057      LDX R0,[RP0]
.org 0x33CC
    LDI R1,0x00 ; dungeon_quest.c:4058      LDI R1,0
.org 0x33CF
    LD R2,[0x8F29] ; dungeon_quest.c:4059      LD R2,[c_7079]
.org 0x33D3
    LDI R3,0x00 ; dungeon_quest.c:4060      LDI R3,0
.org 0x33D6
    SUB16 RP0,RP1 ; dungeon_quest.c:4061      SUB16 RP0,RP1
.org 0x33D8
    STXI16 [RP3+7],RP0 ; dungeon_quest.c:4062      STXI16 [RP3+7],RP0
.org 0x33DB
    LDXI16 RP0,[RP3+5] ; dungeon_quest.c:4063      LDXI16 RP0,[RP3+5]
.org 0x33DE
    STXI16 [RP3+9],RP0 ; dungeon_quest.c:4064      STXI16 [RP3+9],RP0
.org 0x33E1
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:4065      LDXI16 RP0,[RP3+7]
.org 0x33E4
    STXI16 [RP3+11],RP0 ; dungeon_quest.c:4066      STXI16 [RP3+11],RP0
.org 0x33E7
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:4067      LDXI16 RP0,[RP3+9]
.org 0x33EA
    LDI16 RP1,0x0000 ; dungeon_quest.c:4068      LDI16 RP1,0x0000
.org 0x33EE
    CMP16 RP0,RP1 ; dungeon_quest.c:4069      CMP16 RP0,RP1
.org 0x33F0
    BGE +12 ; dungeon_quest.c:4070      BGE L_443
.org 0x33F2
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:4072      LDXI16 RP0,[RP3+9]
.org 0x33F5
    NOT R0 ; dungeon_quest.c:4073      NOT R0
.org 0x33F7
    NOT R1 ; dungeon_quest.c:4074      NOT R1
.org 0x33F9
    INC16 RP0 ; dungeon_quest.c:4075      INC16 RP0
.org 0x33FB
    STXI16 [RP3+9],RP0 ; dungeon_quest.c:4076      STXI16 [RP3+9],RP0
.org 0x33FE
    LDXI16 RP0,[RP3+11] ; dungeon_quest.c:4078      LDXI16 RP0,[RP3+11]
.org 0x3401
    LDI16 RP1,0x0000 ; dungeon_quest.c:4079      LDI16 RP1,0x0000
.org 0x3405
    CMP16 RP0,RP1 ; dungeon_quest.c:4080      CMP16 RP0,RP1
.org 0x3407
    BGE +12 ; dungeon_quest.c:4081      BGE L_445
.org 0x3409
    LDXI16 RP0,[RP3+11] ; dungeon_quest.c:4083      LDXI16 RP0,[RP3+11]
.org 0x340C
    NOT R0 ; dungeon_quest.c:4084      NOT R0
.org 0x340E
    NOT R1 ; dungeon_quest.c:4085      NOT R1
.org 0x3410
    INC16 RP0 ; dungeon_quest.c:4086      INC16 RP0
.org 0x3412
    STXI16 [RP3+11],RP0 ; dungeon_quest.c:4087      STXI16 [RP3+11],RP0
.org 0x3415
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:4089      LDXI16 RP0,[RP3+9]
.org 0x3418
    LDXI16 RP1,[RP3+11] ; dungeon_quest.c:4090      LDXI16 RP1,[RP3+11]
.org 0x341B
    ADD16 RP0,RP1 ; dungeon_quest.c:4091      ADD16 RP0,RP1
.org 0x341D
    STXI16 [RP3+17],RP0 ; dungeon_quest.c:4092      STXI16 [RP3+17],RP0
.org 0x3420
    LDI16 RP0,0x0000 ; dungeon_quest.c:4093      LDI16 RP0,0x0000
.org 0x3424
    LDI R1,0x00 ; dungeon_quest.c:4094      LDI R1,0
.org 0x3427
    STXI [RP3+2],R0 ; dungeon_quest.c:4095      STXI [RP3+2],R0
.org 0x342A
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:4096      LDXI16 RP0,[RP3+9]
.org 0x342D
    OR R0,R1 ; dungeon_quest.c:4097      OR R0,R1
.org 0x342F
    LDI16 RP0,0x0000 ; dungeon_quest.c:4098      LDI16 RP0,0
.org 0x3433
    BNE +2 ; dungeon_quest.c:4099      BNE +2
.org 0x3435
    INC16 RP0 ; dungeon_quest.c:4100      INC16 RP0
.org 0x3437
    OR R0,R1 ; dungeon_quest.c:4101      OR R0,R1
.org 0x3439
    BNE +25 ; dungeon_quest.c:4102      BNE L_451
.org 0x343B
    LDXI16 RP0,[RP3+11] ; dungeon_quest.c:4104      LDXI16 RP0,[RP3+11]
.org 0x343E
    OR R0,R1 ; dungeon_quest.c:4105      OR R0,R1
.org 0x3440
    LDI16 RP0,0x0000 ; dungeon_quest.c:4106      LDI16 RP0,0
.org 0x3444
    BNE +2 ; dungeon_quest.c:4107      BNE +2
.org 0x3446
    INC16 RP0 ; dungeon_quest.c:4108      INC16 RP0
.org 0x3448
    OR R0,R1 ; dungeon_quest.c:4109      OR R0,R1
.org 0x344A
    LDI16 RP0,0x0000 ; dungeon_quest.c:4110      LDI16 RP0,0
.org 0x344E
    BEQ +2 ; dungeon_quest.c:4111      BEQ +2
.org 0x3450
    INC16 RP0 ; dungeon_quest.c:4112      INC16 RP0
.org 0x3452
    JR +4 ; dungeon_quest.c:4113      JR L_452
.org 0x3454
    LDI16 RP0,0x0001 ; dungeon_quest.c:4115      LDI16 RP0,1
.org 0x3458
    OR R0,R1 ; dungeon_quest.c:4117      OR R0,R1
.org 0x345A
    BNE +30 ; dungeon_quest.c:4118      BNE L_449
.org 0x345C
    LDXI16 RP0,[RP3+9] ; dungeon_quest.c:4120      LDXI16 RP0,[RP3+9]
.org 0x345F
    LDXI16 RP1,[RP3+11] ; dungeon_quest.c:4121      LDXI16 RP1,[RP3+11]
.org 0x3462
    CMP16 RP0,RP1 ; dungeon_quest.c:4122      CMP16 RP0,RP1
.org 0x3464
    LDI16 RP0,0x0001 ; dungeon_quest.c:4123      LDI16 RP0,1
.org 0x3468
    BEQ +4 ; dungeon_quest.c:4124      BEQ +4
.org 0x346A
    LDI16 RP0,0x0000 ; dungeon_quest.c:4125      LDI16 RP0,0
.org 0x346E
    OR R0,R1 ; dungeon_quest.c:4126      OR R0,R1
.org 0x3470
    LDI16 RP0,0x0000 ; dungeon_quest.c:4127      LDI16 RP0,0
.org 0x3474
    BEQ +2 ; dungeon_quest.c:4128      BEQ +2
.org 0x3476
    INC16 RP0 ; dungeon_quest.c:4129      INC16 RP0
.org 0x3478
    JR +4 ; dungeon_quest.c:4130      JR L_450
.org 0x347A
    LDI16 RP0,0x0001 ; dungeon_quest.c:4132      LDI16 RP0,1
.org 0x347E
    OR R0,R1 ; dungeon_quest.c:4134      OR R0,R1
.org 0x3480
    BNE +3 ; dungeon_quest.c:4135      BNE +3
.org 0x3482
    JMP 0x361B ; dungeon_quest.c:4136      JMP L_447
.org 0x3485
    LDI16 RP0,0x0000 ; dungeon_quest.c:4137      LDI16 RP0,0x0000
.org 0x3489
    STXI16 [RP3+13],RP0 ; dungeon_quest.c:4138      STXI16 [RP3+13],RP0
.org 0x348C
    LDI16 RP0,0x0000 ; dungeon_quest.c:4139      LDI16 RP0,0x0000
.org 0x3490
    STXI16 [RP3+15],RP0 ; dungeon_quest.c:4140      STXI16 [RP3+15],RP0
.org 0x3493
    LDXI16 RP0,[RP3+5] ; dungeon_quest.c:4141      LDXI16 RP0,[RP3+5]
.org 0x3496
    LDI16 RP1,0x0000 ; dungeon_quest.c:4142      LDI16 RP1,0x0000
.org 0x349A
    CMP16 RP0,RP1 ; dungeon_quest.c:4143      CMP16 RP0,RP1
.org 0x349C
    BLE +7 ; dungeon_quest.c:4144      BLE L_454
.org 0x349E
    LDI16 RP0,0x0001 ; dungeon_quest.c:4146      LDI16 RP0,0x0001
.org 0x34A2
    STXI16 [RP3+13],RP0 ; dungeon_quest.c:4147      STXI16 [RP3+13],RP0
.org 0x34A5
    LDXI16 RP0,[RP3+5] ; dungeon_quest.c:4149      LDXI16 RP0,[RP3+5]
.org 0x34A8
    LDI16 RP1,0x0000 ; dungeon_quest.c:4150      LDI16 RP1,0x0000
.org 0x34AC
    CMP16 RP0,RP1 ; dungeon_quest.c:4151      CMP16 RP0,RP1
.org 0x34AE
    BGE +7 ; dungeon_quest.c:4152      BGE L_456
.org 0x34B0
    LDI16 RP0,0xFFFF ; dungeon_quest.c:4154      LDI16 RP0,0xFFFF
.org 0x34B4
    STXI16 [RP3+13],RP0 ; dungeon_quest.c:4155      STXI16 [RP3+13],RP0
.org 0x34B7
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:4157      LDXI16 RP0,[RP3+7]
.org 0x34BA
    LDI16 RP1,0x0000 ; dungeon_quest.c:4158      LDI16 RP1,0x0000
.org 0x34BE
    CMP16 RP0,RP1 ; dungeon_quest.c:4159      CMP16 RP0,RP1
.org 0x34C0
    BLE +7 ; dungeon_quest.c:4160      BLE L_458
.org 0x34C2
    LDI16 RP0,0x0001 ; dungeon_quest.c:4162      LDI16 RP0,0x0001
.org 0x34C6
    STXI16 [RP3+15],RP0 ; dungeon_quest.c:4163      STXI16 [RP3+15],RP0
.org 0x34C9
    LDXI16 RP0,[RP3+7] ; dungeon_quest.c:4165      LDXI16 RP0,[RP3+7]
.org 0x34CC
    LDI16 RP1,0x0000 ; dungeon_quest.c:4166      LDI16 RP1,0x0000
.org 0x34D0
    CMP16 RP0,RP1 ; dungeon_quest.c:4167      CMP16 RP0,RP1
.org 0x34D2
    BGE +7 ; dungeon_quest.c:4168      BGE L_460
.org 0x34D4
    LDI16 RP0,0xFFFF ; dungeon_quest.c:4170      LDI16 RP0,0xFFFF
.org 0x34D8
    STXI16 [RP3+15],RP0 ; dungeon_quest.c:4171      STXI16 [RP3+15],RP0
.org 0x34DB
    LD R0,[0x8F28] ; dungeon_quest.c:4173      LD R0,[c_7078]
.org 0x34DF
    LDI R1,0x00 ; dungeon_quest.c:4174      LDI R1,0
.org 0x34E2
    LDI R1,0x00 ; dungeon_quest.c:4175      LDI R1,0
.org 0x34E5
    STXI [RP3+3],R0 ; dungeon_quest.c:4176      STXI [RP3+3],R0
.org 0x34E8
    LD R0,[0x8F29] ; dungeon_quest.c:4177      LD R0,[c_7079]
.org 0x34EC
    LDI R1,0x00 ; dungeon_quest.c:4178      LDI R1,0
.org 0x34EF
    LDI R1,0x00 ; dungeon_quest.c:4179      LDI R1,0
.org 0x34F2
    STXI [RP3+4],R0 ; dungeon_quest.c:4180      STXI [RP3+4],R0
.org 0x34F5
    LDI16 RP0,0x0001 ; dungeon_quest.c:4181      LDI16 RP0,0x0001
.org 0x34F9
    LDI R1,0x00 ; dungeon_quest.c:4182      LDI R1,0
.org 0x34FC
    STXI [RP3+2],R0 ; dungeon_quest.c:4183      STXI [RP3+2],R0
.org 0x34FF
    JMP 0x35BA ; dungeon_quest.c:4184      JMP L_466
.org 0x3502
    LDXI R0,[RP3+3] ; dungeon_quest.c:4186      LDXI R0,[RP3+3]
.org 0x3505
    LDI R1,0x00 ; dungeon_quest.c:4187      LDI R1,0
.org 0x3508
    LDXI16 RP1,[RP3+13] ; dungeon_quest.c:4188      LDXI16 RP1,[RP3+13]
.org 0x350B
    ADD16 RP0,RP1 ; dungeon_quest.c:4189      ADD16 RP0,RP1
.org 0x350D
    LDI R1,0x00 ; dungeon_quest.c:4190      LDI R1,0
.org 0x3510
    LDI R1,0x00 ; dungeon_quest.c:4191      LDI R1,0
.org 0x3513
    STXI [RP3+3],R0 ; dungeon_quest.c:4192      STXI [RP3+3],R0
.org 0x3516
    LDXI R0,[RP3+4] ; dungeon_quest.c:4193      LDXI R0,[RP3+4]
.org 0x3519
    LDI R1,0x00 ; dungeon_quest.c:4194      LDI R1,0
.org 0x351C
    LDXI16 RP1,[RP3+15] ; dungeon_quest.c:4195      LDXI16 RP1,[RP3+15]
.org 0x351F
    ADD16 RP0,RP1 ; dungeon_quest.c:4196      ADD16 RP0,RP1
.org 0x3521
    LDI R1,0x00 ; dungeon_quest.c:4197      LDI R1,0
.org 0x3524
    LDI R1,0x00 ; dungeon_quest.c:4198      LDI R1,0
.org 0x3527
    STXI [RP3+4],R0 ; dungeon_quest.c:4199      STXI [RP3+4],R0
.org 0x352A
    LDI16 RP0,0x8BFE ; dungeon_quest.c:4200      LDI16 RP0,c_776F726C64
.org 0x352E
    PUSH16 RP0 ; dungeon_quest.c:4201      PUSH16 RP0
.org 0x3530
    LDXI R0,[RP3+3] ; dungeon_quest.c:4202      LDXI R0,[RP3+3]
.org 0x3533
    LDI R1,0x00 ; dungeon_quest.c:4203      LDI R1,0
.org 0x3536
    LDI R1,0x00 ; dungeon_quest.c:4204      LDI R1,0
.org 0x3539
    PUSH16 RP0 ; dungeon_quest.c:4205      PUSH16 RP0
.org 0x353B
    LDXI R0,[RP3+4] ; dungeon_quest.c:4206      LDXI R0,[RP3+4]
.org 0x353E
    LDI R1,0x00 ; dungeon_quest.c:4207      LDI R1,0
.org 0x3541
    LDI R1,0x00 ; dungeon_quest.c:4208      LDI R1,0
.org 0x3544
    PUSH16 RP0 ; dungeon_quest.c:4209      PUSH16 RP0
.org 0x3546
    CALL 0x1515 ; dungeon_quest.c:4210      CALL c_706F73
.org 0x3549
    ADJSP +4 ; dungeon_quest.c:4211      ADJSP +4
.org 0x354B
    MOV16 RP1,RP0 ; dungeon_quest.c:4212      MOV16 RP1,RP0
.org 0x354D
    POP16 RP0 ; dungeon_quest.c:4213      POP16 RP0
.org 0x354F
    ADD16 RP0,RP1 ; dungeon_quest.c:4214      ADD16 RP0,RP1
.org 0x3551
    LDX R0,[RP0] ; dungeon_quest.c:4215      LDX R0,[RP0]
.org 0x3553
    LDI R1,0x00 ; dungeon_quest.c:4216      LDI R1,0
.org 0x3556
    LDI16 RP1,0x0023 ; dungeon_quest.c:4217      LDI16 RP1,0x0023
.org 0x355A
    CMP16 RP0,RP1 ; dungeon_quest.c:4218      CMP16 RP0,RP1
.org 0x355C
    BEQ +72 ; dungeon_quest.c:4219      BEQ L_470
.org 0x355E
    LDI16 RP0,0x8BFE ; dungeon_quest.c:4221      LDI16 RP0,c_776F726C64
.org 0x3562
    PUSH16 RP0 ; dungeon_quest.c:4222      PUSH16 RP0
.org 0x3564
    LDXI R0,[RP3+3] ; dungeon_quest.c:4223      LDXI R0,[RP3+3]
.org 0x3567
    LDI R1,0x00 ; dungeon_quest.c:4224      LDI R1,0
.org 0x356A
    LDI R1,0x00 ; dungeon_quest.c:4225      LDI R1,0
.org 0x356D
    PUSH16 RP0 ; dungeon_quest.c:4226      PUSH16 RP0
.org 0x356F
    LDXI R0,[RP3+4] ; dungeon_quest.c:4227      LDXI R0,[RP3+4]
.org 0x3572
    LDI R1,0x00 ; dungeon_quest.c:4228      LDI R1,0
.org 0x3575
    LDI R1,0x00 ; dungeon_quest.c:4229      LDI R1,0
.org 0x3578
    PUSH16 RP0 ; dungeon_quest.c:4230      PUSH16 RP0
.org 0x357A
    CALL 0x1515 ; dungeon_quest.c:4231      CALL c_706F73
.org 0x357D
    ADJSP +4 ; dungeon_quest.c:4232      ADJSP +4
.org 0x357F
    MOV16 RP1,RP0 ; dungeon_quest.c:4233      MOV16 RP1,RP0
.org 0x3581
    POP16 RP0 ; dungeon_quest.c:4234      POP16 RP0
.org 0x3583
    ADD16 RP0,RP1 ; dungeon_quest.c:4235      ADD16 RP0,RP1
.org 0x3585
    LDX R0,[RP0] ; dungeon_quest.c:4236      LDX R0,[RP0]
.org 0x3587
    LDI R1,0x00 ; dungeon_quest.c:4237      LDI R1,0
.org 0x358A
    LDI16 RP1,0x0045 ; dungeon_quest.c:4238      LDI16 RP1,0x0045
.org 0x358E
    CMP16 RP0,RP1 ; dungeon_quest.c:4239      CMP16 RP0,RP1
.org 0x3590
    LDI16 RP0,0x0001 ; dungeon_quest.c:4240      LDI16 RP0,1
.org 0x3594
    BEQ +4 ; dungeon_quest.c:4241      BEQ +4
.org 0x3596
    LDI16 RP0,0x0000 ; dungeon_quest.c:4242      LDI16 RP0,0
.org 0x359A
    OR R0,R1 ; dungeon_quest.c:4243      OR R0,R1
.org 0x359C
    LDI16 RP0,0x0000 ; dungeon_quest.c:4244      LDI16 RP0,0
.org 0x35A0
    BEQ +2 ; dungeon_quest.c:4245      BEQ +2
.org 0x35A2
    INC16 RP0 ; dungeon_quest.c:4246      INC16 RP0
.org 0x35A4
    JR +4 ; dungeon_quest.c:4247      JR L_471
.org 0x35A6
    LDI16 RP0,0x0001 ; dungeon_quest.c:4249      LDI16 RP0,1
.org 0x35AA
    OR R0,R1 ; dungeon_quest.c:4251      OR R0,R1
.org 0x35AC
    BEQ +12 ; dungeon_quest.c:4252      BEQ L_468
.org 0x35AE
    LDI16 RP0,0x0000 ; dungeon_quest.c:4254      LDI16 RP0,0x0000
.org 0x35B2
    LDI R1,0x00 ; dungeon_quest.c:4255      LDI R1,0
.org 0x35B5
    STXI [RP3+2],R0 ; dungeon_quest.c:4256      STXI [RP3+2],R0
.org 0x35B8
    JR +97 ; dungeon_quest.c:4257      JR L_465
.org 0x35BA
    LDXI R0,[RP3+3] ; dungeon_quest.c:4263      LDXI R0,[RP3+3]
.org 0x35BD
    LDI R1,0x00 ; dungeon_quest.c:4264      LDI R1,0
.org 0x35C0
    PUSH16 RP0 ; dungeon_quest.c:4265      PUSH16 RP0
.org 0x35C2
    LDI16 RP0,0x8F2E ; dungeon_quest.c:4266      LDI16 RP0,c_6578
.org 0x35C6
    LDXI R2,[RP3+0] ; dungeon_quest.c:4267      LDXI R2,[RP3+0]
.org 0x35C9
    LDI R3,0x00 ; dungeon_quest.c:4268      LDI R3,0
.org 0x35CC
    ADD16 RP0,RP1 ; dungeon_quest.c:4269      ADD16 RP0,RP1
.org 0x35CE
    LDX R0,[RP0] ; dungeon_quest.c:4270      LDX R0,[RP0]
.org 0x35D0
    LDI R1,0x00 ; dungeon_quest.c:4271      LDI R1,0
.org 0x35D3
    MOV16 RP1,RP0 ; dungeon_quest.c:4272      MOV16 RP1,RP0
.org 0x35D5
    POP16 RP0 ; dungeon_quest.c:4273      POP16 RP0
.org 0x35D7
    CMP16 RP0,RP1 ; dungeon_quest.c:4274      CMP16 RP0,RP1
.org 0x35D9
    BNE +53 ; dungeon_quest.c:4275      BNE L_473
.org 0x35DB
    LDXI R0,[RP3+4] ; dungeon_quest.c:4277      LDXI R0,[RP3+4]
.org 0x35DE
    LDI R1,0x00 ; dungeon_quest.c:4278      LDI R1,0
.org 0x35E1
    PUSH16 RP0 ; dungeon_quest.c:4279      PUSH16 RP0
.org 0x35E3
    LDI16 RP0,0x8F35 ; dungeon_quest.c:4280      LDI16 RP0,c_6579
.org 0x35E7
    LDXI R2,[RP3+0] ; dungeon_quest.c:4281      LDXI R2,[RP3+0]
.org 0x35EA
    LDI R3,0x00 ; dungeon_quest.c:4282      LDI R3,0
.org 0x35ED
    ADD16 RP0,RP1 ; dungeon_quest.c:4283      ADD16 RP0,RP1
.org 0x35EF
    LDX R0,[RP0] ; dungeon_quest.c:4284      LDX R0,[RP0]
.org 0x35F1
    LDI R1,0x00 ; dungeon_quest.c:4285      LDI R1,0
.org 0x35F4
    MOV16 RP1,RP0 ; dungeon_quest.c:4286      MOV16 RP1,RP0
.org 0x35F6
    POP16 RP0 ; dungeon_quest.c:4287      POP16 RP0
.org 0x35F8
    CMP16 RP0,RP1 ; dungeon_quest.c:4288      CMP16 RP0,RP1
.org 0x35FA
    LDI16 RP0,0x0001 ; dungeon_quest.c:4289      LDI16 RP0,1
.org 0x35FE
    BNE +4 ; dungeon_quest.c:4290      BNE +4
.org 0x3600
    LDI16 RP0,0x0000 ; dungeon_quest.c:4291      LDI16 RP0,0
.org 0x3604
    OR R0,R1 ; dungeon_quest.c:4292      OR R0,R1
.org 0x3606
    LDI16 RP0,0x0000 ; dungeon_quest.c:4293      LDI16 RP0,0
.org 0x360A
    BEQ +2 ; dungeon_quest.c:4294      BEQ +2
.org 0x360C
    INC16 RP0 ; dungeon_quest.c:4295      INC16 RP0
.org 0x360E
    JR +4 ; dungeon_quest.c:4296      JR L_474
.org 0x3610
    LDI16 RP0,0x0001 ; dungeon_quest.c:4298      LDI16 RP0,1
.org 0x3614
    OR R0,R1 ; dungeon_quest.c:4300      OR R0,R1
.org 0x3616
    BEQ +3 ; dungeon_quest.c:4301      BEQ +3
.org 0x3618
    JMP 0x3502 ; dungeon_quest.c:4302      JMP L_463
.org 0x361B
    LDXI16 RP0,[RP3+17] ; dungeon_quest.c:4307      LDXI16 RP0,[RP3+17]
.org 0x361E
    STXI16 [RP3+19],RP0 ; dungeon_quest.c:4308      STXI16 [RP3+19],RP0
.org 0x3621
    LDXI R0,[RP3+2] ; dungeon_quest.c:4309      LDXI R0,[RP3+2]
.org 0x3624
    LDI R1,0x00 ; dungeon_quest.c:4310      LDI R1,0
.org 0x3627
    OR R0,R1 ; dungeon_quest.c:4311      OR R0,R1
.org 0x3629
    LDI16 RP0,0x0000 ; dungeon_quest.c:4312      LDI16 RP0,0
.org 0x362D
    BNE +2 ; dungeon_quest.c:4313      BNE +2
.org 0x362F
    INC16 RP0 ; dungeon_quest.c:4314      INC16 RP0
.org 0x3631
    OR R0,R1 ; dungeon_quest.c:4315      OR R0,R1
.org 0x3633
    BEQ +12 ; dungeon_quest.c:4316      BEQ L_475
.org 0x3635
    LDXI16 RP0,[RP3+19] ; dungeon_quest.c:4318      LDXI16 RP0,[RP3+19]
.org 0x3638
    LDI16 RP1,0x0064 ; dungeon_quest.c:4319      LDI16 RP1,0x0064
.org 0x363C
    ADD16 RP0,RP1 ; dungeon_quest.c:4320      ADD16 RP0,RP1
.org 0x363E
    STXI16 [RP3+19],RP0 ; dungeon_quest.c:4321      STXI16 [RP3+19],RP0
.org 0x3641
    LDXI16 RP0,[RP3+19] ; dungeon_quest.c:4323      LDXI16 RP0,[RP3+19]
.org 0x3644
    LDXI16 RP1,[RP3+21] ; dungeon_quest.c:4324      LDXI16 RP1,[RP3+21]
.org 0x3647
    CMP16 RP0,RP1 ; dungeon_quest.c:4325      CMP16 RP0,RP1
.org 0x3649
    BGE +18 ; dungeon_quest.c:4326      BGE L_477
.org 0x364B
    LDXI16 RP0,[RP3+19] ; dungeon_quest.c:4328      LDXI16 RP0,[RP3+19]
.org 0x364E
    STXI16 [RP3+21],RP0 ; dungeon_quest.c:4329      STXI16 [RP3+21],RP0
.org 0x3651
    LDXI R0,[RP3+0] ; dungeon_quest.c:4330      LDXI R0,[RP3+0]
.org 0x3654
    LDI R1,0x00 ; dungeon_quest.c:4331      LDI R1,0
.org 0x3657
    LDI R1,0x00 ; dungeon_quest.c:4332      LDI R1,0
.org 0x365A
    STXI [RP3+1],R0 ; dungeon_quest.c:4333      STXI [RP3+1],R0
.org 0x365D
    LDXI R0,[RP3+0] ; dungeon_quest.c:4338      LDXI R0,[RP3+0]
.org 0x3660
    LDI R1,0x00 ; dungeon_quest.c:4339      LDI R1,0
.org 0x3663
    INC16 RP0 ; dungeon_quest.c:4340      INC16 RP0
.org 0x3665
    LDI R1,0x00 ; dungeon_quest.c:4341      LDI R1,0
.org 0x3668
    STXI [RP3+0],R0 ; dungeon_quest.c:4342      STXI [RP3+0],R0
.org 0x366B
    LDXI R0,[RP3+0] ; dungeon_quest.c:4344      LDXI R0,[RP3+0]
.org 0x366E
    LDI R1,0x00 ; dungeon_quest.c:4345      LDI R1,0
.org 0x3671
    LDI16 RP1,0x0007 ; dungeon_quest.c:4346      LDI16 RP1,0x0007
.org 0x3675
    CMP16 RP0,RP1 ; dungeon_quest.c:4347      CMP16 RP0,RP1
.org 0x3677
    BGE +3 ; dungeon_quest.c:4348      BGE +3
.org 0x3679
    JMP 0x337F ; dungeon_quest.c:4349      JMP L_436
.org 0x367C
    LDXI R0,[RP3+1] ; dungeon_quest.c:4352      LDXI R0,[RP3+1]
.org 0x367F
    LDI R1,0x00 ; dungeon_quest.c:4353      LDI R1,0
.org 0x3682
    LDI R1,0x00 ; dungeon_quest.c:4354      LDI R1,0
.org 0x3685
    JR +4 ; dungeon_quest.c:4355      JR L_418
.org 0x3687
    LDI16 RP0,0x0000 ; dungeon_quest.c:4357      LDI16 RP0,0
.org 0x368B
    LDI16 RP1,0x0017 ; dungeon_quest.c:4359      LDI16 RP1,23
.org 0x368F
    ADD16 RP3,RP1 ; dungeon_quest.c:4360      ADD16 RP3,RP1
.org 0x3691
    RET ; dungeon_quest.c:4361      RET
.org 0x3692
    LDI16 RP1,0x0008 ; dungeon_quest.c:4365      LDI16 RP1,8
.org 0x3696
    SUB16 RP3,RP1 ; dungeon_quest.c:4366      SUB16 RP3,RP1
.org 0x3698
    LDI16 RP1,0xA000 ; dungeon_quest.c:4367      LDI16 RP1,0xA000
.org 0x369C
    CMP16 RP3,RP1 ; dungeon_quest.c:4368      CMP16 RP3,RP1
.org 0x369E
    BHS +3 ; dungeon_quest.c:4369      BHS +3
.org 0x36A0
    JMP 0x46FA ; dungeon_quest.c:4370      JMP __frame_fault
.org 0x36A3
    LD R0,[0x8F55] ; dungeon_quest.c:4373      LD R0,[c_666972655F64656C6179]
.org 0x36A7
    LDI R1,0x00 ; dungeon_quest.c:4374      LDI R1,0
.org 0x36AA
    OR R0,R1 ; dungeon_quest.c:4375      OR R0,R1
.org 0x36AC
    BEQ +7 ; dungeon_quest.c:4376      BEQ L_484
.org 0x36AE
    LDI16 RP0,0x0000 ; dungeon_quest.c:4378      LDI16 RP0,0
.org 0x36B2
    JMP 0x37A0 ; dungeon_quest.c:4379      JMP L_480
.org 0x36B5
    LDI16 RP0,0x0000 ; dungeon_quest.c:4381      LDI16 RP0,0x0000
.org 0x36B9
    LDI R1,0x00 ; dungeon_quest.c:4382      LDI R1,0
.org 0x36BC
    STXI [RP3+0],R0 ; dungeon_quest.c:4383      STXI [RP3+0],R0
.org 0x36BF
    JMP 0x378B ; dungeon_quest.c:4384      JMP L_490
.org 0x36C2
    LDI16 RP0,0x8F50 ; dungeon_quest.c:4386      LDI16 RP0,c_616374697665
.org 0x36C6
    LDXI R2,[RP3+0] ; dungeon_quest.c:4387      LDXI R2,[RP3+0]
.org 0x36C9
    LDI R3,0x00 ; dungeon_quest.c:4388      LDI R3,0
.org 0x36CC
    ADD16 RP0,RP1 ; dungeon_quest.c:4389      ADD16 RP0,RP1
.org 0x36CE
    LDX R0,[RP0] ; dungeon_quest.c:4390      LDX R0,[RP0]
.org 0x36D0
    LDI R1,0x00 ; dungeon_quest.c:4391      LDI R1,0
.org 0x36D3
    OR R0,R1 ; dungeon_quest.c:4392      OR R0,R1
.org 0x36D5
    LDI16 RP0,0x0000 ; dungeon_quest.c:4393      LDI16 RP0,0
.org 0x36D9
    BNE +2 ; dungeon_quest.c:4394      BNE +2
.org 0x36DB
    INC16 RP0 ; dungeon_quest.c:4395      INC16 RP0
.org 0x36DD
    OR R0,R1 ; dungeon_quest.c:4396      OR R0,R1
.org 0x36DF
    BNE +3 ; dungeon_quest.c:4397      BNE +3
.org 0x36E1
    JMP 0x377D ; dungeon_quest.c:4398      JMP L_491
.org 0x36E4
    LDI16 RP0,0x8F44 ; dungeon_quest.c:4399      LDI16 RP0,c_6278
.org 0x36E8
    LDXI R2,[RP3+0] ; dungeon_quest.c:4400      LDXI R2,[RP3+0]
.org 0x36EB
    LDI R3,0x00 ; dungeon_quest.c:4401      LDI R3,0
.org 0x36EE
    ADD16 RP0,RP1 ; dungeon_quest.c:4402      ADD16 RP0,RP1
.org 0x36F0
    PUSH16 RP0 ; dungeon_quest.c:4403      PUSH16 RP0
.org 0x36F2
    LD R0,[0x8F28] ; dungeon_quest.c:4404      LD R0,[c_7078]
.org 0x36F6
    LDI R1,0x00 ; dungeon_quest.c:4405      LDI R1,0
.org 0x36F9
    LDI R1,0x00 ; dungeon_quest.c:4406      LDI R1,0
.org 0x36FC
    POP16 RP1 ; dungeon_quest.c:4407      POP16 RP1
.org 0x36FE
    STX [RP1],R0 ; dungeon_quest.c:4408      STX [RP1],R0
.org 0x3700
    LDI16 RP0,0x8F48 ; dungeon_quest.c:4409      LDI16 RP0,c_6279
.org 0x3704
    LDXI R2,[RP3+0] ; dungeon_quest.c:4410      LDXI R2,[RP3+0]
.org 0x3707
    LDI R3,0x00 ; dungeon_quest.c:4411      LDI R3,0
.org 0x370A
    ADD16 RP0,RP1 ; dungeon_quest.c:4412      ADD16 RP0,RP1
.org 0x370C
    PUSH16 RP0 ; dungeon_quest.c:4413      PUSH16 RP0
.org 0x370E
    LD R0,[0x8F29] ; dungeon_quest.c:4414      LD R0,[c_7079]
.org 0x3712
    LDI R1,0x00 ; dungeon_quest.c:4415      LDI R1,0
.org 0x3715
    LDI R1,0x00 ; dungeon_quest.c:4416      LDI R1,0
.org 0x3718
    POP16 RP1 ; dungeon_quest.c:4417      POP16 RP1
.org 0x371A
    STX [RP1],R0 ; dungeon_quest.c:4418      STX [RP1],R0
.org 0x371C
    LDI16 RP0,0x8F4C ; dungeon_quest.c:4419      LDI16 RP0,c_6264
.org 0x3720
    LDXI R2,[RP3+0] ; dungeon_quest.c:4420      LDXI R2,[RP3+0]
.org 0x3723
    LDI R3,0x00 ; dungeon_quest.c:4421      LDI R3,0
.org 0x3726
    ADD16 RP0,RP1 ; dungeon_quest.c:4422      ADD16 RP0,RP1
.org 0x3728
    PUSH16 RP0 ; dungeon_quest.c:4423      PUSH16 RP0
.org 0x372A
    LD R0,[0x8F54] ; dungeon_quest.c:4424      LD R0,[c_666163696E67]
.org 0x372E
    LDI R1,0x00 ; dungeon_quest.c:4425      LDI R1,0
.org 0x3731
    LDI R1,0x00 ; dungeon_quest.c:4426      LDI R1,0
.org 0x3734
    POP16 RP1 ; dungeon_quest.c:4427      POP16 RP1
.org 0x3736
    STX [RP1],R0 ; dungeon_quest.c:4428      STX [RP1],R0
.org 0x3738
    LDI16 RP0,0x8F61 ; dungeon_quest.c:4429      LDI16 RP0,c_62746172676574
.org 0x373C
    LDXI R2,[RP3+0] ; dungeon_quest.c:4430      LDXI R2,[RP3+0]
.org 0x373F
    LDI R3,0x00 ; dungeon_quest.c:4431      LDI R3,0
.org 0x3742
    ADD16 RP0,RP1 ; dungeon_quest.c:4432      ADD16 RP0,RP1
.org 0x3744
    PUSH16 RP0 ; dungeon_quest.c:4433      PUSH16 RP0
.org 0x3746
    CALL 0x3350 ; dungeon_quest.c:4434      CALL c_61696D
.org 0x3749
    LDI R1,0x00 ; dungeon_quest.c:4435      LDI R1,0
.org 0x374C
    POP16 RP1 ; dungeon_quest.c:4436      POP16 RP1
.org 0x374E
    STX [RP1],R0 ; dungeon_quest.c:4437      STX [RP1],R0
.org 0x3750
    LDI16 RP0,0x8F50 ; dungeon_quest.c:4438      LDI16 RP0,c_616374697665
.org 0x3754
    LDXI R2,[RP3+0] ; dungeon_quest.c:4439      LDXI R2,[RP3+0]
.org 0x3757
    LDI R3,0x00 ; dungeon_quest.c:4440      LDI R3,0
.org 0x375A
    ADD16 RP0,RP1 ; dungeon_quest.c:4441      ADD16 RP0,RP1
.org 0x375C
    PUSH16 RP0 ; dungeon_quest.c:4442      PUSH16 RP0
.org 0x375E
    LDI16 RP0,0x0001 ; dungeon_quest.c:4443      LDI16 RP0,0x0001
.org 0x3762
    LDI R1,0x00 ; dungeon_quest.c:4444      LDI R1,0
.org 0x3765
    POP16 RP1 ; dungeon_quest.c:4445      POP16 RP1
.org 0x3767
    STX [RP1],R0 ; dungeon_quest.c:4446      STX [RP1],R0
.org 0x3769
    LDI16 RP0,0x000A ; dungeon_quest.c:4447      LDI16 RP0,0x000A
.org 0x376D
    LDI R1,0x00 ; dungeon_quest.c:4448      LDI R1,0
.org 0x3770
    ST [0x8F55],R0 ; dungeon_quest.c:4449      ST [c_666972655F64656C6179+0],R0
.org 0x3774
    CALL 0x1FB8 ; dungeon_quest.c:4450      CALL c_73686F74
.org 0x3777
    LDI16 RP0,0x0000 ; dungeon_quest.c:4451      LDI16 RP0,0
.org 0x377B
    JR +35 ; dungeon_quest.c:4452      JR L_480
.org 0x377D
    LDXI R0,[RP3+0] ; dungeon_quest.c:4456      LDXI R0,[RP3+0]
.org 0x3780
    LDI R1,0x00 ; dungeon_quest.c:4457      LDI R1,0
.org 0x3783
    INC16 RP0 ; dungeon_quest.c:4458      INC16 RP0
.org 0x3785
    LDI R1,0x00 ; dungeon_quest.c:4459      LDI R1,0
.org 0x3788
    STXI [RP3+0],R0 ; dungeon_quest.c:4460      STXI [RP3+0],R0
.org 0x378B
    LDXI R0,[RP3+0] ; dungeon_quest.c:4462      LDXI R0,[RP3+0]
.org 0x378E
    LDI R1,0x00 ; dungeon_quest.c:4463      LDI R1,0
.org 0x3791
    LDI16 RP1,0x0004 ; dungeon_quest.c:4464      LDI16 RP1,0x0004
.org 0x3795
    CMP16 RP0,RP1 ; dungeon_quest.c:4465      CMP16 RP0,RP1
.org 0x3797
    BGE +3 ; dungeon_quest.c:4466      BGE +3
.org 0x3799
    JMP 0x36C2 ; dungeon_quest.c:4467      JMP L_487
.org 0x379C
    LDI16 RP0,0x0000 ; dungeon_quest.c:4471      LDI16 RP0,0
.org 0x37A0
    LDI16 RP1,0x0008 ; dungeon_quest.c:4473      LDI16 RP1,8
.org 0x37A4
    ADD16 RP3,RP1 ; dungeon_quest.c:4474      ADD16 RP3,RP1
.org 0x37A6
    RET ; dungeon_quest.c:4475      RET
.org 0x37A7
    LDI16 RP1,0x000C ; dungeon_quest.c:4479      LDI16 RP1,12
.org 0x37AB
    SUB16 RP3,RP1 ; dungeon_quest.c:4480      SUB16 RP3,RP1
.org 0x37AD
    LDI16 RP1,0xA000 ; dungeon_quest.c:4481      LDI16 RP1,0xA000
.org 0x37B1
    CMP16 RP3,RP1 ; dungeon_quest.c:4482      CMP16 RP3,RP1
.org 0x37B3
    BHS +3 ; dungeon_quest.c:4483      BHS +3
.org 0x37B5
    JMP 0x46FA ; dungeon_quest.c:4484      JMP __frame_fault
.org 0x37B8
    LDI16 RP0,0x0000 ; dungeon_quest.c:4494      LDI16 RP0,0x0000
.org 0x37BC
    LDI R1,0x00 ; dungeon_quest.c:4495      LDI R1,0
.org 0x37BF
    STXI [RP3+0],R0 ; dungeon_quest.c:4496      STXI [RP3+0],R0
.org 0x37C2
    JMP 0x3DC1 ; dungeon_quest.c:4497      JMP L_508
.org 0x37C5
    LDI16 RP0,0x8F50 ; dungeon_quest.c:4500      LDI16 RP0,c_616374697665
.org 0x37C9
    LDXI R2,[RP3+0] ; dungeon_quest.c:4501      LDXI R2,[RP3+0]
.org 0x37CC
    LDI R3,0x00 ; dungeon_quest.c:4502      LDI R3,0
.org 0x37CF
    ADD16 RP0,RP1 ; dungeon_quest.c:4503      ADD16 RP0,RP1
.org 0x37D1
    LDX R0,[RP0] ; dungeon_quest.c:4504      LDX R0,[RP0]
.org 0x37D3
    LDI R1,0x00 ; dungeon_quest.c:4505      LDI R1,0
.org 0x37D6
    OR R0,R1 ; dungeon_quest.c:4506      OR R0,R1
.org 0x37D8
    LDI16 RP0,0x0000 ; dungeon_quest.c:4507      LDI16 RP0,0
.org 0x37DC
    BNE +2 ; dungeon_quest.c:4508      BNE +2
.org 0x37DE
    INC16 RP0 ; dungeon_quest.c:4509      INC16 RP0
.org 0x37E0
    OR R0,R1 ; dungeon_quest.c:4510      OR R0,R1
.org 0x37E2
    BEQ +3 ; dungeon_quest.c:4511      BEQ L_510
.org 0x37E4
    JMP 0x3DB3 ; dungeon_quest.c:4513      JMP L_506
.org 0x37E7
    LDI16 RP0,0x8F44 ; dungeon_quest.c:4516      LDI16 RP0,c_6278
.org 0x37EB
    LDXI R2,[RP3+0] ; dungeon_quest.c:4517      LDXI R2,[RP3+0]
.org 0x37EE
    LDI R3,0x00 ; dungeon_quest.c:4518      LDI R3,0
.org 0x37F1
    ADD16 RP0,RP1 ; dungeon_quest.c:4519      ADD16 RP0,RP1
.org 0x37F3
    LDX R0,[RP0] ; dungeon_quest.c:4520      LDX R0,[RP0]
.org 0x37F5
    LDI R1,0x00 ; dungeon_quest.c:4521      LDI R1,0
.org 0x37F8
    LDI R1,0x00 ; dungeon_quest.c:4522      LDI R1,0
.org 0x37FB
    STXI [RP3+3],R0 ; dungeon_quest.c:4523      STXI [RP3+3],R0
.org 0x37FE
    LDI16 RP0,0x8F48 ; dungeon_quest.c:4524      LDI16 RP0,c_6279
.org 0x3802
    LDXI R2,[RP3+0] ; dungeon_quest.c:4525      LDXI R2,[RP3+0]
.org 0x3805
    LDI R3,0x00 ; dungeon_quest.c:4526      LDI R3,0
.org 0x3808
    ADD16 RP0,RP1 ; dungeon_quest.c:4527      ADD16 RP0,RP1
.org 0x380A
    LDX R0,[RP0] ; dungeon_quest.c:4528      LDX R0,[RP0]
.org 0x380C
    LDI R1,0x00 ; dungeon_quest.c:4529      LDI R1,0
.org 0x380F
    LDI R1,0x00 ; dungeon_quest.c:4530      LDI R1,0
.org 0x3812
    STXI [RP3+4],R0 ; dungeon_quest.c:4531      STXI [RP3+4],R0
.org 0x3815
    LDXI R0,[RP3+3] ; dungeon_quest.c:4532      LDXI R0,[RP3+3]
.org 0x3818
    LDI R1,0x00 ; dungeon_quest.c:4533      LDI R1,0
.org 0x381B
    LDI R1,0x00 ; dungeon_quest.c:4534      LDI R1,0
.org 0x381E
    STXI [RP3+1],R0 ; dungeon_quest.c:4535      STXI [RP3+1],R0
.org 0x3821
    LDXI R0,[RP3+4] ; dungeon_quest.c:4536      LDXI R0,[RP3+4]
.org 0x3824
    LDI R1,0x00 ; dungeon_quest.c:4537      LDI R1,0
.org 0x3827
    LDI R1,0x00 ; dungeon_quest.c:4538      LDI R1,0
.org 0x382A
    STXI [RP3+2],R0 ; dungeon_quest.c:4539      STXI [RP3+2],R0
.org 0x382D
    LDXI R0,[RP3+1] ; dungeon_quest.c:4540      LDXI R0,[RP3+1]
.org 0x3830
    LDI R1,0x00 ; dungeon_quest.c:4541      LDI R1,0
.org 0x3833
    LDI R1,0x00 ; dungeon_quest.c:4542      LDI R1,0
.org 0x3836
    PUSH16 RP0 ; dungeon_quest.c:4543      PUSH16 RP0
.org 0x3838
    LDXI R0,[RP3+2] ; dungeon_quest.c:4544      LDXI R0,[RP3+2]
.org 0x383B
    LDI R1,0x00 ; dungeon_quest.c:4545      LDI R1,0
.org 0x383E
    LDI R1,0x00 ; dungeon_quest.c:4546      LDI R1,0
.org 0x3841
    PUSH16 RP0 ; dungeon_quest.c:4547      PUSH16 RP0
.org 0x3843
    CALL 0x2C91 ; dungeon_quest.c:4548      CALL c_656E656D795F6174
.org 0x3846
    ADJSP +4 ; dungeon_quest.c:4549      ADJSP +4
.org 0x3848
    LDI R1,0x00 ; dungeon_quest.c:4550      LDI R1,0
.org 0x384B
    STXI [RP3+5],R0 ; dungeon_quest.c:4551      STXI [RP3+5],R0
.org 0x384E
    LDXI R0,[RP3+5] ; dungeon_quest.c:4552      LDXI R0,[RP3+5]
.org 0x3851
    LDI R1,0x00 ; dungeon_quest.c:4553      LDI R1,0
.org 0x3854
    LDI16 RP1,0x00FF ; dungeon_quest.c:4554      LDI16 RP1,0x00FF
.org 0x3858
    CMP16 RP0,RP1 ; dungeon_quest.c:4555      CMP16 RP0,RP1
.org 0x385A
    BNE +3 ; dungeon_quest.c:4556      BNE +3
.org 0x385C
    JMP 0x38EF ; dungeon_quest.c:4557      JMP L_512
.org 0x385F
    LDI16 RP0,0x8F50 ; dungeon_quest.c:4558      LDI16 RP0,c_616374697665
.org 0x3863
    LDXI R2,[RP3+0] ; dungeon_quest.c:4559      LDXI R2,[RP3+0]
.org 0x3866
    LDI R3,0x00 ; dungeon_quest.c:4560      LDI R3,0
.org 0x3869
    ADD16 RP0,RP1 ; dungeon_quest.c:4561      ADD16 RP0,RP1
.org 0x386B
    PUSH16 RP0 ; dungeon_quest.c:4562      PUSH16 RP0
.org 0x386D
    LDI16 RP0,0x0000 ; dungeon_quest.c:4563      LDI16 RP0,0x0000
.org 0x3871
    LDI R1,0x00 ; dungeon_quest.c:4564      LDI R1,0
.org 0x3874
    POP16 RP1 ; dungeon_quest.c:4565      POP16 RP1
.org 0x3876
    STX [RP1],R0 ; dungeon_quest.c:4566      STX [RP1],R0
.org 0x3878
    LDI16 RP0,0x8F3C ; dungeon_quest.c:4567      LDI16 RP0,c_6568
.org 0x387C
    LDXI R2,[RP3+5] ; dungeon_quest.c:4568      LDXI R2,[RP3+5]
.org 0x387F
    LDI R3,0x00 ; dungeon_quest.c:4569      LDI R3,0
.org 0x3882
    ADD16 RP0,RP1 ; dungeon_quest.c:4570      ADD16 RP0,RP1
.org 0x3884
    PUSH16 RP0 ; dungeon_quest.c:4571      PUSH16 RP0
.org 0x3886
    LDX R0,[RP0] ; dungeon_quest.c:4572      LDX R0,[RP0]
.org 0x3888
    LDI R1,0x00 ; dungeon_quest.c:4573      LDI R1,0
.org 0x388B
    DEC16 RP0 ; dungeon_quest.c:4574      DEC16 RP0
.org 0x388D
    LDI R1,0x00 ; dungeon_quest.c:4575      LDI R1,0
.org 0x3890
    POP16 RP1 ; dungeon_quest.c:4576      POP16 RP1
.org 0x3892
    STX [RP1],R0 ; dungeon_quest.c:4577      STX [RP1],R0
.org 0x3894
    LDI16 RP0,0x8F3C ; dungeon_quest.c:4578      LDI16 RP0,c_6568
.org 0x3898
    LDXI R2,[RP3+5] ; dungeon_quest.c:4579      LDXI R2,[RP3+5]
.org 0x389B
    LDI R3,0x00 ; dungeon_quest.c:4580      LDI R3,0
.org 0x389E
    ADD16 RP0,RP1 ; dungeon_quest.c:4581      ADD16 RP0,RP1
.org 0x38A0
    LDX R0,[RP0] ; dungeon_quest.c:4582      LDX R0,[RP0]
.org 0x38A2
    LDI R1,0x00 ; dungeon_quest.c:4583      LDI R1,0
.org 0x38A5
    OR R0,R1 ; dungeon_quest.c:4584      OR R0,R1
.org 0x38A7
    LDI16 RP0,0x0000 ; dungeon_quest.c:4585      LDI16 RP0,0
.org 0x38AB
    BNE +2 ; dungeon_quest.c:4586      BNE +2
.org 0x38AD
    INC16 RP0 ; dungeon_quest.c:4587      INC16 RP0
.org 0x38AF
    OR R0,R1 ; dungeon_quest.c:4588      OR R0,R1
.org 0x38B1
    BEQ +16 ; dungeon_quest.c:4589      BEQ L_515
.org 0x38B3
    LD R0,[0x8F59] ; dungeon_quest.c:4591      LD R0,[c_6B696C6C73]
.org 0x38B7
    LDI R1,0x00 ; dungeon_quest.c:4592      LDI R1,0
.org 0x38BA
    INC16 RP0 ; dungeon_quest.c:4593      INC16 RP0
.org 0x38BC
    LDI R1,0x00 ; dungeon_quest.c:4594      LDI R1,0
.org 0x38BF
    ST [0x8F59],R0 ; dungeon_quest.c:4595      ST [c_6B696C6C73+0],R0
.org 0x38C3
    LDI16 RP0,0x0006 ; dungeon_quest.c:4597      LDI16 RP0,0x0006
.org 0x38C7
    LDI R1,0x00 ; dungeon_quest.c:4598      LDI R1,0
.org 0x38CA
    PUSH16 RP0 ; dungeon_quest.c:4599      PUSH16 RP0
.org 0x38CC
    CALL 0x1E27 ; dungeon_quest.c:4600      CALL c_656666656374
.org 0x38CF
    ADJSP +2 ; dungeon_quest.c:4601      ADJSP +2
.org 0x38D1
    LDXI R0,[RP3+1] ; dungeon_quest.c:4602      LDXI R0,[RP3+1]
.org 0x38D4
    LDI R1,0x00 ; dungeon_quest.c:4603      LDI R1,0
.org 0x38D7
    LDI R1,0x00 ; dungeon_quest.c:4604      LDI R1,0
.org 0x38DA
    PUSH16 RP0 ; dungeon_quest.c:4605      PUSH16 RP0
.org 0x38DC
    LDXI R0,[RP3+2] ; dungeon_quest.c:4606      LDXI R0,[RP3+2]
.org 0x38DF
    LDI R1,0x00 ; dungeon_quest.c:4607      LDI R1,0
.org 0x38E2
    LDI R1,0x00 ; dungeon_quest.c:4608      LDI R1,0
.org 0x38E5
    PUSH16 RP0 ; dungeon_quest.c:4609      PUSH16 RP0
.org 0x38E7
    CALL 0x162A ; dungeon_quest.c:4610      CALL c_63656C6C
.org 0x38EA
    ADJSP +4 ; dungeon_quest.c:4611      ADJSP +4
.org 0x38EC
    JMP 0x3DB3 ; dungeon_quest.c:4612      JMP L_506
.org 0x38EF
    LDI16 RP0,0x8F61 ; dungeon_quest.c:4616      LDI16 RP0,c_62746172676574
.org 0x38F3
    LDXI R2,[RP3+0] ; dungeon_quest.c:4617      LDXI R2,[RP3+0]
.org 0x38F6
    LDI R3,0x00 ; dungeon_quest.c:4618      LDI R3,0
.org 0x38F9
    ADD16 RP0,RP1 ; dungeon_quest.c:4619      ADD16 RP0,RP1
.org 0x38FB
    LDX R0,[RP0] ; dungeon_quest.c:4620      LDX R0,[RP0]
.org 0x38FD
    LDI R1,0x00 ; dungeon_quest.c:4621      LDI R1,0
.org 0x3900
    LDI R1,0x00 ; dungeon_quest.c:4622      LDI R1,0
.org 0x3903
    STXI [RP3+6],R0 ; dungeon_quest.c:4623      STXI [RP3+6],R0
.org 0x3906
    LDXI R0,[RP3+6] ; dungeon_quest.c:4624      LDXI R0,[RP3+6]
.org 0x3909
    LDI R1,0x00 ; dungeon_quest.c:4625      LDI R1,0
.org 0x390C
    LDI16 RP1,0x00FF ; dungeon_quest.c:4626      LDI16 RP1,0x00FF
.org 0x3910
    CMP16 RP0,RP1 ; dungeon_quest.c:4627      CMP16 RP0,RP1
.org 0x3912
    BEQ +29 ; dungeon_quest.c:4628      BEQ L_519
.org 0x3914
    LDI16 RP0,0x8F3C ; dungeon_quest.c:4630      LDI16 RP0,c_6568
.org 0x3918
    LDXI R2,[RP3+6] ; dungeon_quest.c:4631      LDXI R2,[RP3+6]
.org 0x391B
    LDI R3,0x00 ; dungeon_quest.c:4632      LDI R3,0
.org 0x391E
    ADD16 RP0,RP1 ; dungeon_quest.c:4633      ADD16 RP0,RP1
.org 0x3920
    LDX R0,[RP0] ; dungeon_quest.c:4634      LDX R0,[RP0]
.org 0x3922
    LDI R1,0x00 ; dungeon_quest.c:4635      LDI R1,0
.org 0x3925
    OR R0,R1 ; dungeon_quest.c:4636      OR R0,R1
.org 0x3927
    LDI16 RP0,0x0000 ; dungeon_quest.c:4637      LDI16 RP0,0
.org 0x392B
    BEQ +2 ; dungeon_quest.c:4638      BEQ +2
.org 0x392D
    INC16 RP0 ; dungeon_quest.c:4639      INC16 RP0
.org 0x392F
    JR +4 ; dungeon_quest.c:4640      JR L_520
.org 0x3931
    LDI16 RP0,0x0000 ; dungeon_quest.c:4642      LDI16 RP0,0
.org 0x3935
    OR R0,R1 ; dungeon_quest.c:4644      OR R0,R1
.org 0x3937
    BNE +3 ; dungeon_quest.c:4645      BNE +3
.org 0x3939
    JMP 0x39E7 ; dungeon_quest.c:4646      JMP L_517
.org 0x393C
    LDI16 RP0,0x8F2E ; dungeon_quest.c:4647      LDI16 RP0,c_6578
.org 0x3940
    LDXI R2,[RP3+6] ; dungeon_quest.c:4648      LDXI R2,[RP3+6]
.org 0x3943
    LDI R3,0x00 ; dungeon_quest.c:4649      LDI R3,0
.org 0x3946
    ADD16 RP0,RP1 ; dungeon_quest.c:4650      ADD16 RP0,RP1
.org 0x3948
    LDX R0,[RP0] ; dungeon_quest.c:4651      LDX R0,[RP0]
.org 0x394A
    LDI R1,0x00 ; dungeon_quest.c:4652      LDI R1,0
.org 0x394D
    LDXI R2,[RP3+1] ; dungeon_quest.c:4653      LDXI R2,[RP3+1]
.org 0x3950
    LDI R3,0x00 ; dungeon_quest.c:4654      LDI R3,0
.org 0x3953
    CMP16 RP0,RP1 ; dungeon_quest.c:4655      CMP16 RP0,RP1
.org 0x3955
    BLE +16 ; dungeon_quest.c:4656      BLE L_522
.org 0x3957
    LDXI R0,[RP3+1] ; dungeon_quest.c:4658      LDXI R0,[RP3+1]
.org 0x395A
    LDI R1,0x00 ; dungeon_quest.c:4659      LDI R1,0
.org 0x395D
    INC16 RP0 ; dungeon_quest.c:4660      INC16 RP0
.org 0x395F
    LDI R1,0x00 ; dungeon_quest.c:4661      LDI R1,0
.org 0x3962
    STXI [RP3+1],R0 ; dungeon_quest.c:4662      STXI [RP3+1],R0
.org 0x3965
    JR +41 ; dungeon_quest.c:4663      JR L_523
.org 0x3967
    LDI16 RP0,0x8F2E ; dungeon_quest.c:4665      LDI16 RP0,c_6578
.org 0x396B
    LDXI R2,[RP3+6] ; dungeon_quest.c:4666      LDXI R2,[RP3+6]
.org 0x396E
    LDI R3,0x00 ; dungeon_quest.c:4667      LDI R3,0
.org 0x3971
    ADD16 RP0,RP1 ; dungeon_quest.c:4668      ADD16 RP0,RP1
.org 0x3973
    LDX R0,[RP0] ; dungeon_quest.c:4669      LDX R0,[RP0]
.org 0x3975
    LDI R1,0x00 ; dungeon_quest.c:4670      LDI R1,0
.org 0x3978
    LDXI R2,[RP3+1] ; dungeon_quest.c:4671      LDXI R2,[RP3+1]
.org 0x397B
    LDI R3,0x00 ; dungeon_quest.c:4672      LDI R3,0
.org 0x397E
    CMP16 RP0,RP1 ; dungeon_quest.c:4673      CMP16 RP0,RP1
.org 0x3980
    BGE +14 ; dungeon_quest.c:4674      BGE L_524
.org 0x3982
    LDXI R0,[RP3+1] ; dungeon_quest.c:4676      LDXI R0,[RP3+1]
.org 0x3985
    LDI R1,0x00 ; dungeon_quest.c:4677      LDI R1,0
.org 0x3988
    DEC16 RP0 ; dungeon_quest.c:4678      DEC16 RP0
.org 0x398A
    LDI R1,0x00 ; dungeon_quest.c:4679      LDI R1,0
.org 0x398D
    STXI [RP3+1],R0 ; dungeon_quest.c:4680      STXI [RP3+1],R0
.org 0x3990
    LDI16 RP0,0x8F35 ; dungeon_quest.c:4683      LDI16 RP0,c_6579
.org 0x3994
    LDXI R2,[RP3+6] ; dungeon_quest.c:4684      LDXI R2,[RP3+6]
.org 0x3997
    LDI R3,0x00 ; dungeon_quest.c:4685      LDI R3,0
.org 0x399A
    ADD16 RP0,RP1 ; dungeon_quest.c:4686      ADD16 RP0,RP1
.org 0x399C
    LDX R0,[RP0] ; dungeon_quest.c:4687      LDX R0,[RP0]
.org 0x399E
    LDI R1,0x00 ; dungeon_quest.c:4688      LDI R1,0
.org 0x39A1
    LDXI R2,[RP3+2] ; dungeon_quest.c:4689      LDXI R2,[RP3+2]
.org 0x39A4
    LDI R3,0x00 ; dungeon_quest.c:4690      LDI R3,0
.org 0x39A7
    CMP16 RP0,RP1 ; dungeon_quest.c:4691      CMP16 RP0,RP1
.org 0x39A9
    BLE +16 ; dungeon_quest.c:4692      BLE L_526
.org 0x39AB
    LDXI R0,[RP3+2] ; dungeon_quest.c:4694      LDXI R0,[RP3+2]
.org 0x39AE
    LDI R1,0x00 ; dungeon_quest.c:4695      LDI R1,0
.org 0x39B1
    INC16 RP0 ; dungeon_quest.c:4696      INC16 RP0
.org 0x39B3
    LDI R1,0x00 ; dungeon_quest.c:4697      LDI R1,0
.org 0x39B6
    STXI [RP3+2],R0 ; dungeon_quest.c:4698      STXI [RP3+2],R0
.org 0x39B9
    JR +41 ; dungeon_quest.c:4699      JR L_527
.org 0x39BB
    LDI16 RP0,0x8F35 ; dungeon_quest.c:4701      LDI16 RP0,c_6579
.org 0x39BF
    LDXI R2,[RP3+6] ; dungeon_quest.c:4702      LDXI R2,[RP3+6]
.org 0x39C2
    LDI R3,0x00 ; dungeon_quest.c:4703      LDI R3,0
.org 0x39C5
    ADD16 RP0,RP1 ; dungeon_quest.c:4704      ADD16 RP0,RP1
.org 0x39C7
    LDX R0,[RP0] ; dungeon_quest.c:4705      LDX R0,[RP0]
.org 0x39C9
    LDI R1,0x00 ; dungeon_quest.c:4706      LDI R1,0
.org 0x39CC
    LDXI R2,[RP3+2] ; dungeon_quest.c:4707      LDXI R2,[RP3+2]
.org 0x39CF
    LDI R3,0x00 ; dungeon_quest.c:4708      LDI R3,0
.org 0x39D2
    CMP16 RP0,RP1 ; dungeon_quest.c:4709      CMP16 RP0,RP1
.org 0x39D4
    BGE +14 ; dungeon_quest.c:4710      BGE L_528
.org 0x39D6
    LDXI R0,[RP3+2] ; dungeon_quest.c:4712      LDXI R0,[RP3+2]
.org 0x39D9
    LDI R1,0x00 ; dungeon_quest.c:4713      LDI R1,0
.org 0x39DC
    DEC16 RP0 ; dungeon_quest.c:4714      DEC16 RP0
.org 0x39DE
    LDI R1,0x00 ; dungeon_quest.c:4715      LDI R1,0
.org 0x39E1
    STXI [RP3+2],R0 ; dungeon_quest.c:4716      STXI [RP3+2],R0
.org 0x39E4
    JMP 0x3A70 ; dungeon_quest.c:4720      JMP L_518
.org 0x39E7
    LDI16 RP0,0x8F4C ; dungeon_quest.c:4722      LDI16 RP0,c_6264
.org 0x39EB
    LDXI R2,[RP3+0] ; dungeon_quest.c:4723      LDXI R2,[RP3+0]
.org 0x39EE
    LDI R3,0x00 ; dungeon_quest.c:4724      LDI R3,0
.org 0x39F1
    ADD16 RP0,RP1 ; dungeon_quest.c:4725      ADD16 RP0,RP1
.org 0x39F3
    LDX R0,[RP0] ; dungeon_quest.c:4726      LDX R0,[RP0]
.org 0x39F5
    LDI R1,0x00 ; dungeon_quest.c:4727      LDI R1,0
.org 0x39F8
    LDI16 RP1,0x0010 ; dungeon_quest.c:4728      LDI16 RP1,0x0010
.org 0x39FC
    CMP16 RP0,RP1 ; dungeon_quest.c:4729      CMP16 RP0,RP1
.org 0x39FE
    BNE +16 ; dungeon_quest.c:4730      BNE L_531
.org 0x3A00
    LDXI R0,[RP3+2] ; dungeon_quest.c:4732      LDXI R0,[RP3+2]
.org 0x3A03
    LDI R1,0x00 ; dungeon_quest.c:4733      LDI R1,0
.org 0x3A06
    DEC16 RP0 ; dungeon_quest.c:4734      DEC16 RP0
.org 0x3A08
    LDI R1,0x00 ; dungeon_quest.c:4735      LDI R1,0
.org 0x3A0B
    STXI [RP3+2],R0 ; dungeon_quest.c:4736      STXI [RP3+2],R0
.org 0x3A0E
    JR +96 ; dungeon_quest.c:4737      JR L_532
.org 0x3A10
    LDI16 RP0,0x8F4C ; dungeon_quest.c:4739      LDI16 RP0,c_6264
.org 0x3A14
    LDXI R2,[RP3+0] ; dungeon_quest.c:4740      LDXI R2,[RP3+0]
.org 0x3A17
    LDI R3,0x00 ; dungeon_quest.c:4741      LDI R3,0
.org 0x3A1A
    ADD16 RP0,RP1 ; dungeon_quest.c:4742      ADD16 RP0,RP1
.org 0x3A1C
    LDX R0,[RP0] ; dungeon_quest.c:4743      LDX R0,[RP0]
.org 0x3A1E
    LDI R1,0x00 ; dungeon_quest.c:4744      LDI R1,0
.org 0x3A21
    LDI16 RP1,0x0020 ; dungeon_quest.c:4745      LDI16 RP1,0x0020
.org 0x3A25
    CMP16 RP0,RP1 ; dungeon_quest.c:4746      CMP16 RP0,RP1
.org 0x3A27
    BNE +16 ; dungeon_quest.c:4747      BNE L_533
.org 0x3A29
    LDXI R0,[RP3+2] ; dungeon_quest.c:4749      LDXI R0,[RP3+2]
.org 0x3A2C
    LDI R1,0x00 ; dungeon_quest.c:4750      LDI R1,0
.org 0x3A2F
    INC16 RP0 ; dungeon_quest.c:4751      INC16 RP0
.org 0x3A31
    LDI R1,0x00 ; dungeon_quest.c:4752      LDI R1,0
.org 0x3A34
    STXI [RP3+2],R0 ; dungeon_quest.c:4753      STXI [RP3+2],R0
.org 0x3A37
    JR +55 ; dungeon_quest.c:4754      JR L_534
.org 0x3A39
    LDI16 RP0,0x8F4C ; dungeon_quest.c:4756      LDI16 RP0,c_6264
.org 0x3A3D
    LDXI R2,[RP3+0] ; dungeon_quest.c:4757      LDXI R2,[RP3+0]
.org 0x3A40
    LDI R3,0x00 ; dungeon_quest.c:4758      LDI R3,0
.org 0x3A43
    ADD16 RP0,RP1 ; dungeon_quest.c:4759      ADD16 RP0,RP1
.org 0x3A45
    LDX R0,[RP0] ; dungeon_quest.c:4760      LDX R0,[RP0]
.org 0x3A47
    LDI R1,0x00 ; dungeon_quest.c:4761      LDI R1,0
.org 0x3A4A
    LDI16 RP1,0x0040 ; dungeon_quest.c:4762      LDI16 RP1,0x0040
.org 0x3A4E
    CMP16 RP0,RP1 ; dungeon_quest.c:4763      CMP16 RP0,RP1
.org 0x3A50
    BNE +16 ; dungeon_quest.c:4764      BNE L_535
.org 0x3A52
    LDXI R0,[RP3+1] ; dungeon_quest.c:4766      LDXI R0,[RP3+1]
.org 0x3A55
    LDI R1,0x00 ; dungeon_quest.c:4767      LDI R1,0
.org 0x3A58
    DEC16 RP0 ; dungeon_quest.c:4768      DEC16 RP0
.org 0x3A5A
    LDI R1,0x00 ; dungeon_quest.c:4769      LDI R1,0
.org 0x3A5D
    STXI [RP3+1],R0 ; dungeon_quest.c:4770      STXI [RP3+1],R0
.org 0x3A60
    JR +14 ; dungeon_quest.c:4771      JR L_536
.org 0x3A62
    LDXI R0,[RP3+1] ; dungeon_quest.c:4773      LDXI R0,[RP3+1]
.org 0x3A65
    LDI R1,0x00 ; dungeon_quest.c:4774      LDI R1,0
.org 0x3A68
    INC16 RP0 ; dungeon_quest.c:4775      INC16 RP0
.org 0x3A6A
    LDI R1,0x00 ; dungeon_quest.c:4776      LDI R1,0
.org 0x3A6D
    STXI [RP3+1],R0 ; dungeon_quest.c:4777      STXI [RP3+1],R0
.org 0x3A70
    LDXI R0,[RP3+1] ; dungeon_quest.c:4784      LDXI R0,[RP3+1]
.org 0x3A73
    LDI R1,0x00 ; dungeon_quest.c:4785      LDI R1,0
.org 0x3A76
    LDI16 RP1,0x0023 ; dungeon_quest.c:4786      LDI16 RP1,0x0023
.org 0x3A7A
    CMP16 RP0,RP1 ; dungeon_quest.c:4787      CMP16 RP0,RP1
.org 0x3A7C
    BGE +34 ; dungeon_quest.c:4788      BGE L_539
.org 0x3A7E
    LDXI R0,[RP3+2] ; dungeon_quest.c:4790      LDXI R0,[RP3+2]
.org 0x3A81
    LDI R1,0x00 ; dungeon_quest.c:4791      LDI R1,0
.org 0x3A84
    LDI16 RP1,0x0017 ; dungeon_quest.c:4792      LDI16 RP1,0x0017
.org 0x3A88
    CMP16 RP0,RP1 ; dungeon_quest.c:4793      CMP16 RP0,RP1
.org 0x3A8A
    LDI16 RP0,0x0001 ; dungeon_quest.c:4794      LDI16 RP0,1
.org 0x3A8E
    BGE +4 ; dungeon_quest.c:4795      BGE +4
.org 0x3A90
    LDI16 RP0,0x0000 ; dungeon_quest.c:4796      LDI16 RP0,0
.org 0x3A94
    OR R0,R1 ; dungeon_quest.c:4797      OR R0,R1
.org 0x3A96
    LDI16 RP0,0x0000 ; dungeon_quest.c:4798      LDI16 RP0,0
.org 0x3A9A
    BEQ +2 ; dungeon_quest.c:4799      BEQ +2
.org 0x3A9C
    INC16 RP0 ; dungeon_quest.c:4800      INC16 RP0
.org 0x3A9E
    JR +4 ; dungeon_quest.c:4801      JR L_540
.org 0x3AA0
    LDI16 RP0,0x0001 ; dungeon_quest.c:4803      LDI16 RP0,1
.org 0x3AA4
    OR R0,R1 ; dungeon_quest.c:4805      OR R0,R1
.org 0x3AA6
    BEQ +55 ; dungeon_quest.c:4806      BEQ L_537
.org 0x3AA8
    LDI16 RP0,0x8F50 ; dungeon_quest.c:4808      LDI16 RP0,c_616374697665
.org 0x3AAC
    LDXI R2,[RP3+0] ; dungeon_quest.c:4809      LDXI R2,[RP3+0]
.org 0x3AAF
    LDI R3,0x00 ; dungeon_quest.c:4810      LDI R3,0
.org 0x3AB2
    ADD16 RP0,RP1 ; dungeon_quest.c:4811      ADD16 RP0,RP1
.org 0x3AB4
    PUSH16 RP0 ; dungeon_quest.c:4812      PUSH16 RP0
.org 0x3AB6
    LDI16 RP0,0x0000 ; dungeon_quest.c:4813      LDI16 RP0,0x0000
.org 0x3ABA
    LDI R1,0x00 ; dungeon_quest.c:4814      LDI R1,0
.org 0x3ABD
    POP16 RP1 ; dungeon_quest.c:4815      POP16 RP1
.org 0x3ABF
    STX [RP1],R0 ; dungeon_quest.c:4816      STX [RP1],R0
.org 0x3AC1
    LDXI R0,[RP3+3] ; dungeon_quest.c:4817      LDXI R0,[RP3+3]
.org 0x3AC4
    LDI R1,0x00 ; dungeon_quest.c:4818      LDI R1,0
.org 0x3AC7
    LDI R1,0x00 ; dungeon_quest.c:4819      LDI R1,0
.org 0x3ACA
    PUSH16 RP0 ; dungeon_quest.c:4820      PUSH16 RP0
.org 0x3ACC
    LDXI R0,[RP3+4] ; dungeon_quest.c:4821      LDXI R0,[RP3+4]
.org 0x3ACF
    LDI R1,0x00 ; dungeon_quest.c:4822      LDI R1,0
.org 0x3AD2
    LDI R1,0x00 ; dungeon_quest.c:4823      LDI R1,0
.org 0x3AD5
    PUSH16 RP0 ; dungeon_quest.c:4824      PUSH16 RP0
.org 0x3AD7
    CALL 0x162A ; dungeon_quest.c:4825      CALL c_63656C6C
.org 0x3ADA
    ADJSP +4 ; dungeon_quest.c:4826      ADJSP +4
.org 0x3ADC
    JMP 0x3DB3 ; dungeon_quest.c:4827      JMP L_506
.org 0x3ADF
    LDXI R0,[RP3+1] ; dungeon_quest.c:4831      LDXI R0,[RP3+1]
.org 0x3AE2
    LDI R1,0x00 ; dungeon_quest.c:4832      LDI R1,0
.org 0x3AE5
    LDXI R2,[RP3+3] ; dungeon_quest.c:4833      LDXI R2,[RP3+3]
.org 0x3AE8
    LDI R3,0x00 ; dungeon_quest.c:4834      LDI R3,0
.org 0x3AEB
    CMP16 RP0,RP1 ; dungeon_quest.c:4835      CMP16 RP0,RP1
.org 0x3AED
    BEQ +36 ; dungeon_quest.c:4836      BEQ L_546
.org 0x3AEF
    LDXI R0,[RP3+2] ; dungeon_quest.c:4838      LDXI R0,[RP3+2]
.org 0x3AF2
    LDI R1,0x00 ; dungeon_quest.c:4839      LDI R1,0
.org 0x3AF5
    LDXI R2,[RP3+4] ; dungeon_quest.c:4840      LDXI R2,[RP3+4]
.org 0x3AF8
    LDI R3,0x00 ; dungeon_quest.c:4841      LDI R3,0
.org 0x3AFB
    CMP16 RP0,RP1 ; dungeon_quest.c:4842      CMP16 RP0,RP1
.org 0x3AFD
    LDI16 RP0,0x0001 ; dungeon_quest.c:4843      LDI16 RP0,1
.org 0x3B01
    BNE +4 ; dungeon_quest.c:4844      BNE +4
.org 0x3B03
    LDI16 RP0,0x0000 ; dungeon_quest.c:4845      LDI16 RP0,0
.org 0x3B07
    OR R0,R1 ; dungeon_quest.c:4846      OR R0,R1
.org 0x3B09
    LDI16 RP0,0x0000 ; dungeon_quest.c:4847      LDI16 RP0,0
.org 0x3B0D
    BEQ +2 ; dungeon_quest.c:4848      BEQ +2
.org 0x3B0F
    INC16 RP0 ; dungeon_quest.c:4849      INC16 RP0
.org 0x3B11
    JR +4 ; dungeon_quest.c:4850      JR L_547
.org 0x3B13
    LDI16 RP0,0x0000 ; dungeon_quest.c:4852      LDI16 RP0,0
.org 0x3B17
    OR R0,R1 ; dungeon_quest.c:4854      OR R0,R1
.org 0x3B19
    BNE +3 ; dungeon_quest.c:4855      BNE +3
.org 0x3B1B
    JMP 0x3BAA ; dungeon_quest.c:4856      JMP L_544
.org 0x3B1E
    LDI16 RP0,0x8BFE ; dungeon_quest.c:4857      LDI16 RP0,c_776F726C64
.org 0x3B22
    PUSH16 RP0 ; dungeon_quest.c:4858      PUSH16 RP0
.org 0x3B24
    LDXI R0,[RP3+1] ; dungeon_quest.c:4859      LDXI R0,[RP3+1]
.org 0x3B27
    LDI R1,0x00 ; dungeon_quest.c:4860      LDI R1,0
.org 0x3B2A
    LDI R1,0x00 ; dungeon_quest.c:4861      LDI R1,0
.org 0x3B2D
    PUSH16 RP0 ; dungeon_quest.c:4862      PUSH16 RP0
.org 0x3B2F
    LDXI R0,[RP3+4] ; dungeon_quest.c:4863      LDXI R0,[RP3+4]
.org 0x3B32
    LDI R1,0x00 ; dungeon_quest.c:4864      LDI R1,0
.org 0x3B35
    LDI R1,0x00 ; dungeon_quest.c:4865      LDI R1,0
.org 0x3B38
    PUSH16 RP0 ; dungeon_quest.c:4866      PUSH16 RP0
.org 0x3B3A
    CALL 0x1515 ; dungeon_quest.c:4867      CALL c_706F73
.org 0x3B3D
    ADJSP +4 ; dungeon_quest.c:4868      ADJSP +4
.org 0x3B3F
    MOV16 RP1,RP0 ; dungeon_quest.c:4869      MOV16 RP1,RP0
.org 0x3B41
    POP16 RP0 ; dungeon_quest.c:4870      POP16 RP0
.org 0x3B43
    ADD16 RP0,RP1 ; dungeon_quest.c:4871      ADD16 RP0,RP1
.org 0x3B45
    LDX R0,[RP0] ; dungeon_quest.c:4872      LDX R0,[RP0]
.org 0x3B47
    LDI R1,0x00 ; dungeon_quest.c:4873      LDI R1,0
.org 0x3B4A
    LDI16 RP1,0x0023 ; dungeon_quest.c:4874      LDI16 RP1,0x0023
.org 0x3B4E
    CMP16 RP0,RP1 ; dungeon_quest.c:4875      CMP16 RP0,RP1
.org 0x3B50
    BEQ +72 ; dungeon_quest.c:4876      BEQ L_548
.org 0x3B52
    LDI16 RP0,0x8BFE ; dungeon_quest.c:4878      LDI16 RP0,c_776F726C64
.org 0x3B56
    PUSH16 RP0 ; dungeon_quest.c:4879      PUSH16 RP0
.org 0x3B58
    LDXI R0,[RP3+3] ; dungeon_quest.c:4880      LDXI R0,[RP3+3]
.org 0x3B5B
    LDI R1,0x00 ; dungeon_quest.c:4881      LDI R1,0
.org 0x3B5E
    LDI R1,0x00 ; dungeon_quest.c:4882      LDI R1,0
.org 0x3B61
    PUSH16 RP0 ; dungeon_quest.c:4883      PUSH16 RP0
.org 0x3B63
    LDXI R0,[RP3+2] ; dungeon_quest.c:4884      LDXI R0,[RP3+2]
.org 0x3B66
    LDI R1,0x00 ; dungeon_quest.c:4885      LDI R1,0
.org 0x3B69
    LDI R1,0x00 ; dungeon_quest.c:4886      LDI R1,0
.org 0x3B6C
    PUSH16 RP0 ; dungeon_quest.c:4887      PUSH16 RP0
.org 0x3B6E
    CALL 0x1515 ; dungeon_quest.c:4888      CALL c_706F73
.org 0x3B71
    ADJSP +4 ; dungeon_quest.c:4889      ADJSP +4
.org 0x3B73
    MOV16 RP1,RP0 ; dungeon_quest.c:4890      MOV16 RP1,RP0
.org 0x3B75
    POP16 RP0 ; dungeon_quest.c:4891      POP16 RP0
.org 0x3B77
    ADD16 RP0,RP1 ; dungeon_quest.c:4892      ADD16 RP0,RP1
.org 0x3B79
    LDX R0,[RP0] ; dungeon_quest.c:4893      LDX R0,[RP0]
.org 0x3B7B
    LDI R1,0x00 ; dungeon_quest.c:4894      LDI R1,0
.org 0x3B7E
    LDI16 RP1,0x0023 ; dungeon_quest.c:4895      LDI16 RP1,0x0023
.org 0x3B82
    CMP16 RP0,RP1 ; dungeon_quest.c:4896      CMP16 RP0,RP1
.org 0x3B84
    LDI16 RP0,0x0001 ; dungeon_quest.c:4897      LDI16 RP0,1
.org 0x3B88
    BEQ +4 ; dungeon_quest.c:4898      BEQ +4
.org 0x3B8A
    LDI16 RP0,0x0000 ; dungeon_quest.c:4899      LDI16 RP0,0
.org 0x3B8E
    OR R0,R1 ; dungeon_quest.c:4900      OR R0,R1
.org 0x3B90
    LDI16 RP0,0x0000 ; dungeon_quest.c:4901      LDI16 RP0,0
.org 0x3B94
    BEQ +2 ; dungeon_quest.c:4902      BEQ +2
.org 0x3B96
    INC16 RP0 ; dungeon_quest.c:4903      INC16 RP0
.org 0x3B98
    JR +4 ; dungeon_quest.c:4904      JR L_549
.org 0x3B9A
    LDI16 RP0,0x0001 ; dungeon_quest.c:4906      LDI16 RP0,1
.org 0x3B9E
    OR R0,R1 ; dungeon_quest.c:4908      OR R0,R1
.org 0x3BA0
    LDI16 RP0,0x0000 ; dungeon_quest.c:4909      LDI16 RP0,0
.org 0x3BA4
    BEQ +2 ; dungeon_quest.c:4910      BEQ +2
.org 0x3BA6
    INC16 RP0 ; dungeon_quest.c:4911      INC16 RP0
.org 0x3BA8
    JR +4 ; dungeon_quest.c:4912      JR L_545
.org 0x3BAA
    LDI16 RP0,0x0000 ; dungeon_quest.c:4914      LDI16 RP0,0
.org 0x3BAE
    OR R0,R1 ; dungeon_quest.c:4916      OR R0,R1
.org 0x3BB0
    BEQ +55 ; dungeon_quest.c:4917      BEQ L_542
.org 0x3BB2
    LDI16 RP0,0x8F50 ; dungeon_quest.c:4919      LDI16 RP0,c_616374697665
.org 0x3BB6
    LDXI R2,[RP3+0] ; dungeon_quest.c:4920      LDXI R2,[RP3+0]
.org 0x3BB9
    LDI R3,0x00 ; dungeon_quest.c:4921      LDI R3,0
.org 0x3BBC
    ADD16 RP0,RP1 ; dungeon_quest.c:4922      ADD16 RP0,RP1
.org 0x3BBE
    PUSH16 RP0 ; dungeon_quest.c:4923      PUSH16 RP0
.org 0x3BC0
    LDI16 RP0,0x0000 ; dungeon_quest.c:4924      LDI16 RP0,0x0000
.org 0x3BC4
    LDI R1,0x00 ; dungeon_quest.c:4925      LDI R1,0
.org 0x3BC7
    POP16 RP1 ; dungeon_quest.c:4926      POP16 RP1
.org 0x3BC9
    STX [RP1],R0 ; dungeon_quest.c:4927      STX [RP1],R0
.org 0x3BCB
    LDXI R0,[RP3+3] ; dungeon_quest.c:4928      LDXI R0,[RP3+3]
.org 0x3BCE
    LDI R1,0x00 ; dungeon_quest.c:4929      LDI R1,0
.org 0x3BD1
    LDI R1,0x00 ; dungeon_quest.c:4930      LDI R1,0
.org 0x3BD4
    PUSH16 RP0 ; dungeon_quest.c:4931      PUSH16 RP0
.org 0x3BD6
    LDXI R0,[RP3+4] ; dungeon_quest.c:4932      LDXI R0,[RP3+4]
.org 0x3BD9
    LDI R1,0x00 ; dungeon_quest.c:4933      LDI R1,0
.org 0x3BDC
    LDI R1,0x00 ; dungeon_quest.c:4934      LDI R1,0
.org 0x3BDF
    PUSH16 RP0 ; dungeon_quest.c:4935      PUSH16 RP0
.org 0x3BE1
    CALL 0x162A ; dungeon_quest.c:4936      CALL c_63656C6C
.org 0x3BE4
    ADJSP +4 ; dungeon_quest.c:4937      ADJSP +4
.org 0x3BE6
    JMP 0x3DB3 ; dungeon_quest.c:4938      JMP L_506
.org 0x3BE9
    LDI16 RP0,0x8F50 ; dungeon_quest.c:4942      LDI16 RP0,c_616374697665
.org 0x3BED
    LDXI R2,[RP3+0] ; dungeon_quest.c:4943      LDXI R2,[RP3+0]
.org 0x3BF0
    LDI R3,0x00 ; dungeon_quest.c:4944      LDI R3,0
.org 0x3BF3
    ADD16 RP0,RP1 ; dungeon_quest.c:4945      ADD16 RP0,RP1
.org 0x3BF5
    PUSH16 RP0 ; dungeon_quest.c:4946      PUSH16 RP0
.org 0x3BF7
    LDI16 RP0,0x0000 ; dungeon_quest.c:4947      LDI16 RP0,0x0000
.org 0x3BFB
    LDI R1,0x00 ; dungeon_quest.c:4948      LDI R1,0
.org 0x3BFE
    POP16 RP1 ; dungeon_quest.c:4949      POP16 RP1
.org 0x3C00
    STX [RP1],R0 ; dungeon_quest.c:4950      STX [RP1],R0
.org 0x3C02
    LDXI R0,[RP3+3] ; dungeon_quest.c:4951      LDXI R0,[RP3+3]
.org 0x3C05
    LDI R1,0x00 ; dungeon_quest.c:4952      LDI R1,0
.org 0x3C08
    LDI R1,0x00 ; dungeon_quest.c:4953      LDI R1,0
.org 0x3C0B
    PUSH16 RP0 ; dungeon_quest.c:4954      PUSH16 RP0
.org 0x3C0D
    LDXI R0,[RP3+4] ; dungeon_quest.c:4955      LDXI R0,[RP3+4]
.org 0x3C10
    LDI R1,0x00 ; dungeon_quest.c:4956      LDI R1,0
.org 0x3C13
    LDI R1,0x00 ; dungeon_quest.c:4957      LDI R1,0
.org 0x3C16
    PUSH16 RP0 ; dungeon_quest.c:4958      PUSH16 RP0
.org 0x3C18
    CALL 0x162A ; dungeon_quest.c:4959      CALL c_63656C6C
.org 0x3C1B
    ADJSP +4 ; dungeon_quest.c:4960      ADJSP +4
.org 0x3C1D
    LDI16 RP0,0x8BFE ; dungeon_quest.c:4962      LDI16 RP0,c_776F726C64
.org 0x3C21
    PUSH16 RP0 ; dungeon_quest.c:4963      PUSH16 RP0
.org 0x3C23
    LDXI R0,[RP3+1] ; dungeon_quest.c:4964      LDXI R0,[RP3+1]
.org 0x3C26
    LDI R1,0x00 ; dungeon_quest.c:4965      LDI R1,0
.org 0x3C29
    LDI R1,0x00 ; dungeon_quest.c:4966      LDI R1,0
.org 0x3C2C
    PUSH16 RP0 ; dungeon_quest.c:4967      PUSH16 RP0
.org 0x3C2E
    LDXI R0,[RP3+2] ; dungeon_quest.c:4968      LDXI R0,[RP3+2]
.org 0x3C31
    LDI R1,0x00 ; dungeon_quest.c:4969      LDI R1,0
.org 0x3C34
    LDI R1,0x00 ; dungeon_quest.c:4970      LDI R1,0
.org 0x3C37
    PUSH16 RP0 ; dungeon_quest.c:4971      PUSH16 RP0
.org 0x3C39
    CALL 0x1515 ; dungeon_quest.c:4972      CALL c_706F73
.org 0x3C3C
    ADJSP +4 ; dungeon_quest.c:4973      ADJSP +4
.org 0x3C3E
    MOV16 RP1,RP0 ; dungeon_quest.c:4974      MOV16 RP1,RP0
.org 0x3C40
    POP16 RP0 ; dungeon_quest.c:4975      POP16 RP0
.org 0x3C42
    ADD16 RP0,RP1 ; dungeon_quest.c:4976      ADD16 RP0,RP1
.org 0x3C44
    LDX R0,[RP0] ; dungeon_quest.c:4977      LDX R0,[RP0]
.org 0x3C46
    LDI R1,0x00 ; dungeon_quest.c:4978      LDI R1,0
.org 0x3C49
    LDI16 RP1,0x0023 ; dungeon_quest.c:4979      LDI16 RP1,0x0023
.org 0x3C4D
    CMP16 RP0,RP1 ; dungeon_quest.c:4980      CMP16 RP0,RP1
.org 0x3C4F
    BEQ +72 ; dungeon_quest.c:4981      BEQ L_553
.org 0x3C51
    LDI16 RP0,0x8BFE ; dungeon_quest.c:4983      LDI16 RP0,c_776F726C64
.org 0x3C55
    PUSH16 RP0 ; dungeon_quest.c:4984      PUSH16 RP0
.org 0x3C57
    LDXI R0,[RP3+1] ; dungeon_quest.c:4985      LDXI R0,[RP3+1]
.org 0x3C5A
    LDI R1,0x00 ; dungeon_quest.c:4986      LDI R1,0
.org 0x3C5D
    LDI R1,0x00 ; dungeon_quest.c:4987      LDI R1,0
.org 0x3C60
    PUSH16 RP0 ; dungeon_quest.c:4988      PUSH16 RP0
.org 0x3C62
    LDXI R0,[RP3+2] ; dungeon_quest.c:4989      LDXI R0,[RP3+2]
.org 0x3C65
    LDI R1,0x00 ; dungeon_quest.c:4990      LDI R1,0
.org 0x3C68
    LDI R1,0x00 ; dungeon_quest.c:4991      LDI R1,0
.org 0x3C6B
    PUSH16 RP0 ; dungeon_quest.c:4992      PUSH16 RP0
.org 0x3C6D
    CALL 0x1515 ; dungeon_quest.c:4993      CALL c_706F73
.org 0x3C70
    ADJSP +4 ; dungeon_quest.c:4994      ADJSP +4
.org 0x3C72
    MOV16 RP1,RP0 ; dungeon_quest.c:4995      MOV16 RP1,RP0
.org 0x3C74
    POP16 RP0 ; dungeon_quest.c:4996      POP16 RP0
.org 0x3C76
    ADD16 RP0,RP1 ; dungeon_quest.c:4997      ADD16 RP0,RP1
.org 0x3C78
    LDX R0,[RP0] ; dungeon_quest.c:4998      LDX R0,[RP0]
.org 0x3C7A
    LDI R1,0x00 ; dungeon_quest.c:4999      LDI R1,0
.org 0x3C7D
    LDI16 RP1,0x0045 ; dungeon_quest.c:5000      LDI16 RP1,0x0045
.org 0x3C81
    CMP16 RP0,RP1 ; dungeon_quest.c:5001      CMP16 RP0,RP1
.org 0x3C83
    LDI16 RP0,0x0001 ; dungeon_quest.c:5002      LDI16 RP0,1
.org 0x3C87
    BEQ +4 ; dungeon_quest.c:5003      BEQ +4
.org 0x3C89
    LDI16 RP0,0x0000 ; dungeon_quest.c:5004      LDI16 RP0,0
.org 0x3C8D
    OR R0,R1 ; dungeon_quest.c:5005      OR R0,R1
.org 0x3C8F
    LDI16 RP0,0x0000 ; dungeon_quest.c:5006      LDI16 RP0,0
.org 0x3C93
    BEQ +2 ; dungeon_quest.c:5007      BEQ +2
.org 0x3C95
    INC16 RP0 ; dungeon_quest.c:5008      INC16 RP0
.org 0x3C97
    JR +4 ; dungeon_quest.c:5009      JR L_554
.org 0x3C99
    LDI16 RP0,0x0001 ; dungeon_quest.c:5011      LDI16 RP0,1
.org 0x3C9D
    OR R0,R1 ; dungeon_quest.c:5013      OR R0,R1
.org 0x3C9F
    BEQ +3 ; dungeon_quest.c:5014      BEQ L_551
.org 0x3CA1
    JMP 0x3DB3 ; dungeon_quest.c:5016      JMP L_506
.org 0x3CA4
    LDXI R0,[RP3+1] ; dungeon_quest.c:5019      LDXI R0,[RP3+1]
.org 0x3CA7
    LDI R1,0x00 ; dungeon_quest.c:5020      LDI R1,0
.org 0x3CAA
    LDI R1,0x00 ; dungeon_quest.c:5021      LDI R1,0
.org 0x3CAD
    PUSH16 RP0 ; dungeon_quest.c:5022      PUSH16 RP0
.org 0x3CAF
    LDXI R0,[RP3+2] ; dungeon_quest.c:5023      LDXI R0,[RP3+2]
.org 0x3CB2
    LDI R1,0x00 ; dungeon_quest.c:5024      LDI R1,0
.org 0x3CB5
    LDI R1,0x00 ; dungeon_quest.c:5025      LDI R1,0
.org 0x3CB8
    PUSH16 RP0 ; dungeon_quest.c:5026      PUSH16 RP0
.org 0x3CBA
    CALL 0x2C91 ; dungeon_quest.c:5027      CALL c_656E656D795F6174
.org 0x3CBD
    ADJSP +4 ; dungeon_quest.c:5028      ADJSP +4
.org 0x3CBF
    LDI R1,0x00 ; dungeon_quest.c:5029      LDI R1,0
.org 0x3CC2
    STXI [RP3+5],R0 ; dungeon_quest.c:5030      STXI [RP3+5],R0
.org 0x3CC5
    LDXI R0,[RP3+5] ; dungeon_quest.c:5031      LDXI R0,[RP3+5]
.org 0x3CC8
    LDI R1,0x00 ; dungeon_quest.c:5032      LDI R1,0
.org 0x3CCB
    LDI16 RP1,0x00FF ; dungeon_quest.c:5033      LDI16 RP1,0x00FF
.org 0x3CCF
    CMP16 RP0,RP1 ; dungeon_quest.c:5034      CMP16 RP0,RP1
.org 0x3CD1
    BEQ +118 ; dungeon_quest.c:5035      BEQ L_555
.org 0x3CD3
    LDI16 RP0,0x8F3C ; dungeon_quest.c:5037      LDI16 RP0,c_6568
.org 0x3CD7
    LDXI R2,[RP3+5] ; dungeon_quest.c:5038      LDXI R2,[RP3+5]
.org 0x3CDA
    LDI R3,0x00 ; dungeon_quest.c:5039      LDI R3,0
.org 0x3CDD
    ADD16 RP0,RP1 ; dungeon_quest.c:5040      ADD16 RP0,RP1
.org 0x3CDF
    PUSH16 RP0 ; dungeon_quest.c:5041      PUSH16 RP0
.org 0x3CE1
    LDX R0,[RP0] ; dungeon_quest.c:5042      LDX R0,[RP0]
.org 0x3CE3
    LDI R1,0x00 ; dungeon_quest.c:5043      LDI R1,0
.org 0x3CE6
    DEC16 RP0 ; dungeon_quest.c:5044      DEC16 RP0
.org 0x3CE8
    LDI R1,0x00 ; dungeon_quest.c:5045      LDI R1,0
.org 0x3CEB
    POP16 RP1 ; dungeon_quest.c:5046      POP16 RP1
.org 0x3CED
    STX [RP1],R0 ; dungeon_quest.c:5047      STX [RP1],R0
.org 0x3CEF
    LDI16 RP0,0x8F3C ; dungeon_quest.c:5048      LDI16 RP0,c_6568
.org 0x3CF3
    LDXI R2,[RP3+5] ; dungeon_quest.c:5049      LDXI R2,[RP3+5]
.org 0x3CF6
    LDI R3,0x00 ; dungeon_quest.c:5050      LDI R3,0
.org 0x3CF9
    ADD16 RP0,RP1 ; dungeon_quest.c:5051      ADD16 RP0,RP1
.org 0x3CFB
    LDX R0,[RP0] ; dungeon_quest.c:5052      LDX R0,[RP0]
.org 0x3CFD
    LDI R1,0x00 ; dungeon_quest.c:5053      LDI R1,0
.org 0x3D00
    OR R0,R1 ; dungeon_quest.c:5054      OR R0,R1
.org 0x3D02
    LDI16 RP0,0x0000 ; dungeon_quest.c:5055      LDI16 RP0,0
.org 0x3D06
    BNE +2 ; dungeon_quest.c:5056      BNE +2
.org 0x3D08
    INC16 RP0 ; dungeon_quest.c:5057      INC16 RP0
.org 0x3D0A
    OR R0,R1 ; dungeon_quest.c:5058      OR R0,R1
.org 0x3D0C
    BEQ +16 ; dungeon_quest.c:5059      BEQ L_558
.org 0x3D0E
    LD R0,[0x8F59] ; dungeon_quest.c:5061      LD R0,[c_6B696C6C73]
.org 0x3D12
    LDI R1,0x00 ; dungeon_quest.c:5062      LDI R1,0
.org 0x3D15
    INC16 RP0 ; dungeon_quest.c:5063      INC16 RP0
.org 0x3D17
    LDI R1,0x00 ; dungeon_quest.c:5064      LDI R1,0
.org 0x3D1A
    ST [0x8F59],R0 ; dungeon_quest.c:5065      ST [c_6B696C6C73+0],R0
.org 0x3D1E
    LDI16 RP0,0x0006 ; dungeon_quest.c:5067      LDI16 RP0,0x0006
.org 0x3D22
    LDI R1,0x00 ; dungeon_quest.c:5068      LDI R1,0
.org 0x3D25
    PUSH16 RP0 ; dungeon_quest.c:5069      PUSH16 RP0
.org 0x3D27
    CALL 0x1E27 ; dungeon_quest.c:5070      CALL c_656666656374
.org 0x3D2A
    ADJSP +2 ; dungeon_quest.c:5071      ADJSP +2
.org 0x3D2C
    LDXI R0,[RP3+1] ; dungeon_quest.c:5072      LDXI R0,[RP3+1]
.org 0x3D2F
    LDI R1,0x00 ; dungeon_quest.c:5073      LDI R1,0
.org 0x3D32
    LDI R1,0x00 ; dungeon_quest.c:5074      LDI R1,0
.org 0x3D35
    PUSH16 RP0 ; dungeon_quest.c:5075      PUSH16 RP0
.org 0x3D37
    LDXI R0,[RP3+2] ; dungeon_quest.c:5076      LDXI R0,[RP3+2]
.org 0x3D3A
    LDI R1,0x00 ; dungeon_quest.c:5077      LDI R1,0
.org 0x3D3D
    LDI R1,0x00 ; dungeon_quest.c:5078      LDI R1,0
.org 0x3D40
    PUSH16 RP0 ; dungeon_quest.c:5079      PUSH16 RP0
.org 0x3D42
    CALL 0x162A ; dungeon_quest.c:5080      CALL c_63656C6C
.org 0x3D45
    ADJSP +4 ; dungeon_quest.c:5081      ADJSP +4
.org 0x3D47
    JR +106 ; dungeon_quest.c:5082      JR L_506
.org 0x3D49
    LDI16 RP0,0x8F44 ; dungeon_quest.c:5086      LDI16 RP0,c_6278
.org 0x3D4D
    LDXI R2,[RP3+0] ; dungeon_quest.c:5087      LDXI R2,[RP3+0]
.org 0x3D50
    LDI R3,0x00 ; dungeon_quest.c:5088      LDI R3,0
.org 0x3D53
    ADD16 RP0,RP1 ; dungeon_quest.c:5089      ADD16 RP0,RP1
.org 0x3D55
    PUSH16 RP0 ; dungeon_quest.c:5090      PUSH16 RP0
.org 0x3D57
    LDXI R0,[RP3+1] ; dungeon_quest.c:5091      LDXI R0,[RP3+1]
.org 0x3D5A
    LDI R1,0x00 ; dungeon_quest.c:5092      LDI R1,0
.org 0x3D5D
    LDI R1,0x00 ; dungeon_quest.c:5093      LDI R1,0
.org 0x3D60
    POP16 RP1 ; dungeon_quest.c:5094      POP16 RP1
.org 0x3D62
    STX [RP1],R0 ; dungeon_quest.c:5095      STX [RP1],R0
.org 0x3D64
    LDI16 RP0,0x8F48 ; dungeon_quest.c:5096      LDI16 RP0,c_6279
.org 0x3D68
    LDXI R2,[RP3+0] ; dungeon_quest.c:5097      LDXI R2,[RP3+0]
.org 0x3D6B
    LDI R3,0x00 ; dungeon_quest.c:5098      LDI R3,0
.org 0x3D6E
    ADD16 RP0,RP1 ; dungeon_quest.c:5099      ADD16 RP0,RP1
.org 0x3D70
    PUSH16 RP0 ; dungeon_quest.c:5100      PUSH16 RP0
.org 0x3D72
    LDXI R0,[RP3+2] ; dungeon_quest.c:5101      LDXI R0,[RP3+2]
.org 0x3D75
    LDI R1,0x00 ; dungeon_quest.c:5102      LDI R1,0
.org 0x3D78
    LDI R1,0x00 ; dungeon_quest.c:5103      LDI R1,0
.org 0x3D7B
    POP16 RP1 ; dungeon_quest.c:5104      POP16 RP1
.org 0x3D7D
    STX [RP1],R0 ; dungeon_quest.c:5105      STX [RP1],R0
.org 0x3D7F
    LDI16 RP0,0x8F50 ; dungeon_quest.c:5106      LDI16 RP0,c_616374697665
.org 0x3D83
    LDXI R2,[RP3+0] ; dungeon_quest.c:5107      LDXI R2,[RP3+0]
.org 0x3D86
    LDI R3,0x00 ; dungeon_quest.c:5108      LDI R3,0
.org 0x3D89
    ADD16 RP0,RP1 ; dungeon_quest.c:5109      ADD16 RP0,RP1
.org 0x3D8B
    PUSH16 RP0 ; dungeon_quest.c:5110      PUSH16 RP0
.org 0x3D8D
    LDI16 RP0,0x0001 ; dungeon_quest.c:5111      LDI16 RP0,0x0001
.org 0x3D91
    LDI R1,0x00 ; dungeon_quest.c:5112      LDI R1,0
.org 0x3D94
    POP16 RP1 ; dungeon_quest.c:5113      POP16 RP1
.org 0x3D96
    STX [RP1],R0 ; dungeon_quest.c:5114      STX [RP1],R0
.org 0x3D98
    LDXI R0,[RP3+1] ; dungeon_quest.c:5115      LDXI R0,[RP3+1]
.org 0x3D9B
    LDI R1,0x00 ; dungeon_quest.c:5116      LDI R1,0
.org 0x3D9E
    LDI R1,0x00 ; dungeon_quest.c:5117      LDI R1,0
.org 0x3DA1
    PUSH16 RP0 ; dungeon_quest.c:5118      PUSH16 RP0
.org 0x3DA3
    LDXI R0,[RP3+2] ; dungeon_quest.c:5119      LDXI R0,[RP3+2]
.org 0x3DA6
    LDI R1,0x00 ; dungeon_quest.c:5120      LDI R1,0
.org 0x3DA9
    LDI R1,0x00 ; dungeon_quest.c:5121      LDI R1,0
.org 0x3DAC
    PUSH16 RP0 ; dungeon_quest.c:5122      PUSH16 RP0
.org 0x3DAE
    CALL 0x162A ; dungeon_quest.c:5123      CALL c_63656C6C
.org 0x3DB1
    ADJSP +4 ; dungeon_quest.c:5124      ADJSP +4
.org 0x3DB3
    LDXI R0,[RP3+0] ; dungeon_quest.c:5128      LDXI R0,[RP3+0]
.org 0x3DB6
    LDI R1,0x00 ; dungeon_quest.c:5129      LDI R1,0
.org 0x3DB9
    INC16 RP0 ; dungeon_quest.c:5130      INC16 RP0
.org 0x3DBB
    LDI R1,0x00 ; dungeon_quest.c:5131      LDI R1,0
.org 0x3DBE
    STXI [RP3+0],R0 ; dungeon_quest.c:5132      STXI [RP3+0],R0
.org 0x3DC1
    LDXI R0,[RP3+0] ; dungeon_quest.c:5134      LDXI R0,[RP3+0]
.org 0x3DC4
    LDI R1,0x00 ; dungeon_quest.c:5135      LDI R1,0
.org 0x3DC7
    LDI16 RP1,0x0004 ; dungeon_quest.c:5136      LDI16 RP1,0x0004
.org 0x3DCB
    CMP16 RP0,RP1 ; dungeon_quest.c:5137      CMP16 RP0,RP1
.org 0x3DCD
    BGE +3 ; dungeon_quest.c:5138      BGE +3
.org 0x3DCF
    JMP 0x37C5 ; dungeon_quest.c:5139      JMP L_505
.org 0x3DD2
    LDI16 RP0,0x0000 ; dungeon_quest.c:5143      LDI16 RP0,0
.org 0x3DD6
    LDI16 RP1,0x000C ; dungeon_quest.c:5145      LDI16 RP1,12
.org 0x3DDA
    ADD16 RP3,RP1 ; dungeon_quest.c:5146      ADD16 RP3,RP1
.org 0x3DDC
    RET ; dungeon_quest.c:5147      RET
.org 0x3DDD
    LDI16 RP1,0x000C ; dungeon_quest.c:5151      LDI16 RP1,12
.org 0x3DE1
    SUB16 RP3,RP1 ; dungeon_quest.c:5152      SUB16 RP3,RP1
.org 0x3DE3
    LDI16 RP1,0xA000 ; dungeon_quest.c:5153      LDI16 RP1,0xA000
.org 0x3DE7
    CMP16 RP3,RP1 ; dungeon_quest.c:5154      CMP16 RP3,RP1
.org 0x3DE9
    BHS +3 ; dungeon_quest.c:5155      BHS +3
.org 0x3DEB
    JMP 0x46FA ; dungeon_quest.c:5156      JMP __frame_fault
.org 0x3DEE
    LDS16 RP0,[SP+2] ; dungeon_quest.c:5157      LDS16 RP0,[SP+2]
.org 0x3DF1
    STXI [RP3+0],R0 ; dungeon_quest.c:5158      STXI [RP3+0],R0
.org 0x3DF4
    LD R0,[0x8F28] ; dungeon_quest.c:5167      LD R0,[c_7078]
.org 0x3DF8
    LDI R1,0x00 ; dungeon_quest.c:5168      LDI R1,0
.org 0x3DFB
    LDI R1,0x00 ; dungeon_quest.c:5169      LDI R1,0
.org 0x3DFE
    STXI [RP3+1],R0 ; dungeon_quest.c:5170      STXI [RP3+1],R0
.org 0x3E01
    LD R0,[0x8F29] ; dungeon_quest.c:5171      LD R0,[c_7079]
.org 0x3E05
    LDI R1,0x00 ; dungeon_quest.c:5172      LDI R1,0
.org 0x3E08
    LDI R1,0x00 ; dungeon_quest.c:5173      LDI R1,0
.org 0x3E0B
    STXI [RP3+2],R0 ; dungeon_quest.c:5174      STXI [RP3+2],R0
.org 0x3E0E
    LDXI R0,[RP3+0] ; dungeon_quest.c:5176      LDXI R0,[RP3+0]
.org 0x3E11
    LDI R1,0x00 ; dungeon_quest.c:5177      LDI R1,0
.org 0x3E14
    ANDI R0,0x10 ; dungeon_quest.c:5178      ANDI R0,16
.org 0x3E17
    LDI R1,0x00 ; dungeon_quest.c:5179      LDI R1,0
.org 0x3E1A
    OR R0,R1 ; dungeon_quest.c:5180      OR R0,R1
.org 0x3E1C
    BEQ +28 ; dungeon_quest.c:5181      BEQ L_569
.org 0x3E1E
    LDXI R0,[RP3+2] ; dungeon_quest.c:5183      LDXI R0,[RP3+2]
.org 0x3E21
    LDI R1,0x00 ; dungeon_quest.c:5184      LDI R1,0
.org 0x3E24
    DEC16 RP0 ; dungeon_quest.c:5185      DEC16 RP0
.org 0x3E26
    LDI R1,0x00 ; dungeon_quest.c:5186      LDI R1,0
.org 0x3E29
    STXI [RP3+2],R0 ; dungeon_quest.c:5187      STXI [RP3+2],R0
.org 0x3E2C
    LDI16 RP0,0x0010 ; dungeon_quest.c:5188      LDI16 RP0,0x0010
.org 0x3E30
    LDI R1,0x00 ; dungeon_quest.c:5189      LDI R1,0
.org 0x3E33
    ST [0x8F54],R0 ; dungeon_quest.c:5190      ST [c_666163696E67+0],R0
.org 0x3E37
    JMP 0x3EC2 ; dungeon_quest.c:5192      JMP L_570
.org 0x3E3A
    LDXI R0,[RP3+0] ; dungeon_quest.c:5194      LDXI R0,[RP3+0]
.org 0x3E3D
    LDI R1,0x00 ; dungeon_quest.c:5195      LDI R1,0
.org 0x3E40
    ANDI R0,0x20 ; dungeon_quest.c:5196      ANDI R0,32
.org 0x3E43
    LDI R1,0x00 ; dungeon_quest.c:5197      LDI R1,0
.org 0x3E46
    OR R0,R1 ; dungeon_quest.c:5198      OR R0,R1
.org 0x3E48
    BEQ +27 ; dungeon_quest.c:5199      BEQ L_572
.org 0x3E4A
    LDXI R0,[RP3+2] ; dungeon_quest.c:5201      LDXI R0,[RP3+2]
.org 0x3E4D
    LDI R1,0x00 ; dungeon_quest.c:5202      LDI R1,0
.org 0x3E50
    INC16 RP0 ; dungeon_quest.c:5203      INC16 RP0
.org 0x3E52
    LDI R1,0x00 ; dungeon_quest.c:5204      LDI R1,0
.org 0x3E55
    STXI [RP3+2],R0 ; dungeon_quest.c:5205      STXI [RP3+2],R0
.org 0x3E58
    LDI16 RP0,0x0020 ; dungeon_quest.c:5206      LDI16 RP0,0x0020
.org 0x3E5C
    LDI R1,0x00 ; dungeon_quest.c:5207      LDI R1,0
.org 0x3E5F
    ST [0x8F54],R0 ; dungeon_quest.c:5208      ST [c_666163696E67+0],R0
.org 0x3E63
    JR +93 ; dungeon_quest.c:5210      JR L_573
.org 0x3E65
    LDXI R0,[RP3+0] ; dungeon_quest.c:5212      LDXI R0,[RP3+0]
.org 0x3E68
    LDI R1,0x00 ; dungeon_quest.c:5213      LDI R1,0
.org 0x3E6B
    ANDI R0,0x40 ; dungeon_quest.c:5214      ANDI R0,64
.org 0x3E6E
    LDI R1,0x00 ; dungeon_quest.c:5215      LDI R1,0
.org 0x3E71
    OR R0,R1 ; dungeon_quest.c:5216      OR R0,R1
.org 0x3E73
    BEQ +27 ; dungeon_quest.c:5217      BEQ L_575
.org 0x3E75
    LDXI R0,[RP3+1] ; dungeon_quest.c:5219      LDXI R0,[RP3+1]
.org 0x3E78
    LDI R1,0x00 ; dungeon_quest.c:5220      LDI R1,0
.org 0x3E7B
    DEC16 RP0 ; dungeon_quest.c:5221      DEC16 RP0
.org 0x3E7D
    LDI R1,0x00 ; dungeon_quest.c:5222      LDI R1,0
.org 0x3E80
    STXI [RP3+1],R0 ; dungeon_quest.c:5223      STXI [RP3+1],R0
.org 0x3E83
    LDI16 RP0,0x0040 ; dungeon_quest.c:5224      LDI16 RP0,0x0040
.org 0x3E87
    LDI R1,0x00 ; dungeon_quest.c:5225      LDI R1,0
.org 0x3E8A
    ST [0x8F54],R0 ; dungeon_quest.c:5226      ST [c_666163696E67+0],R0
.org 0x3E8E
    JR +50 ; dungeon_quest.c:5228      JR L_576
.org 0x3E90
    LDXI R0,[RP3+0] ; dungeon_quest.c:5230      LDXI R0,[RP3+0]
.org 0x3E93
    LDI R1,0x00 ; dungeon_quest.c:5231      LDI R1,0
.org 0x3E96
    ANDI R0,0x80 ; dungeon_quest.c:5232      ANDI R0,128
.org 0x3E99
    LDI R1,0x00 ; dungeon_quest.c:5233      LDI R1,0
.org 0x3E9C
    OR R0,R1 ; dungeon_quest.c:5234      OR R0,R1
.org 0x3E9E
    BEQ +27 ; dungeon_quest.c:5235      BEQ L_578
.org 0x3EA0
    LDXI R0,[RP3+1] ; dungeon_quest.c:5237      LDXI R0,[RP3+1]
.org 0x3EA3
    LDI R1,0x00 ; dungeon_quest.c:5238      LDI R1,0
.org 0x3EA6
    INC16 RP0 ; dungeon_quest.c:5239      INC16 RP0
.org 0x3EA8
    LDI R1,0x00 ; dungeon_quest.c:5240      LDI R1,0
.org 0x3EAB
    STXI [RP3+1],R0 ; dungeon_quest.c:5241      STXI [RP3+1],R0
.org 0x3EAE
    LDI16 RP0,0x0080 ; dungeon_quest.c:5242      LDI16 RP0,0x0080
.org 0x3EB2
    LDI R1,0x00 ; dungeon_quest.c:5243      LDI R1,0
.org 0x3EB5
    ST [0x8F54],R0 ; dungeon_quest.c:5244      ST [c_666163696E67+0],R0
.org 0x3EB9
    JR +7 ; dungeon_quest.c:5246      JR L_579
.org 0x3EBB
    LDI16 RP0,0x0000 ; dungeon_quest.c:5248      LDI16 RP0,0
.org 0x3EBF
    JMP 0x4154 ; dungeon_quest.c:5249      JMP L_560
.org 0x3EC2
    LDXI R0,[RP3+1] ; dungeon_quest.c:5255      LDXI R0,[RP3+1]
.org 0x3EC5
    LDI R1,0x00 ; dungeon_quest.c:5256      LDI R1,0
.org 0x3EC8
    LDI R1,0x00 ; dungeon_quest.c:5257      LDI R1,0
.org 0x3ECB
    PUSH16 RP0 ; dungeon_quest.c:5258      PUSH16 RP0
.org 0x3ECD
    LDXI R0,[RP3+2] ; dungeon_quest.c:5259      LDXI R0,[RP3+2]
.org 0x3ED0
    LDI R1,0x00 ; dungeon_quest.c:5260      LDI R1,0
.org 0x3ED3
    LDI R1,0x00 ; dungeon_quest.c:5261      LDI R1,0
.org 0x3ED6
    PUSH16 RP0 ; dungeon_quest.c:5262      PUSH16 RP0
.org 0x3ED8
    CALL 0x1515 ; dungeon_quest.c:5263      CALL c_706F73
.org 0x3EDB
    ADJSP +4 ; dungeon_quest.c:5264      ADJSP +4
.org 0x3EDD
    STXI16 [RP3+6],RP0 ; dungeon_quest.c:5265      STXI16 [RP3+6],RP0
.org 0x3EE0
    LDI16 RP0,0x8BFE ; dungeon_quest.c:5266      LDI16 RP0,c_776F726C64
.org 0x3EE4
    LDXI16 RP1,[RP3+6] ; dungeon_quest.c:5267      LDXI16 RP1,[RP3+6]
.org 0x3EE7
    ADD16 RP0,RP1 ; dungeon_quest.c:5268      ADD16 RP0,RP1
.org 0x3EE9
    LDX R0,[RP0] ; dungeon_quest.c:5269      LDX R0,[RP0]
.org 0x3EEB
    LDI R1,0x00 ; dungeon_quest.c:5270      LDI R1,0
.org 0x3EEE
    LDI R1,0x00 ; dungeon_quest.c:5271      LDI R1,0
.org 0x3EF1
    STXI [RP3+3],R0 ; dungeon_quest.c:5272      STXI [RP3+3],R0
.org 0x3EF4
    LDXI R0,[RP3+3] ; dungeon_quest.c:5273      LDXI R0,[RP3+3]
.org 0x3EF7
    LDI R1,0x00 ; dungeon_quest.c:5274      LDI R1,0
.org 0x3EFA
    LDI16 RP1,0x0023 ; dungeon_quest.c:5275      LDI16 RP1,0x0023
.org 0x3EFE
    CMP16 RP0,RP1 ; dungeon_quest.c:5276      CMP16 RP0,RP1
.org 0x3F00
    BNE +7 ; dungeon_quest.c:5277      BNE L_581
.org 0x3F02
    LDI16 RP0,0x0000 ; dungeon_quest.c:5279      LDI16 RP0,0
.org 0x3F06
    JMP 0x4154 ; dungeon_quest.c:5280      JMP L_560
.org 0x3F09
    LDXI R0,[RP3+1] ; dungeon_quest.c:5283      LDXI R0,[RP3+1]
.org 0x3F0C
    LDI R1,0x00 ; dungeon_quest.c:5284      LDI R1,0
.org 0x3F0F
    LDI R1,0x00 ; dungeon_quest.c:5285      LDI R1,0
.org 0x3F12
    PUSH16 RP0 ; dungeon_quest.c:5286      PUSH16 RP0
.org 0x3F14
    LDXI R0,[RP3+2] ; dungeon_quest.c:5287      LDXI R0,[RP3+2]
.org 0x3F17
    LDI R1,0x00 ; dungeon_quest.c:5288      LDI R1,0
.org 0x3F1A
    LDI R1,0x00 ; dungeon_quest.c:5289      LDI R1,0
.org 0x3F1D
    PUSH16 RP0 ; dungeon_quest.c:5290      PUSH16 RP0
.org 0x3F1F
    CALL 0x2C91 ; dungeon_quest.c:5291      CALL c_656E656D795F6174
.org 0x3F22
    ADJSP +4 ; dungeon_quest.c:5292      ADJSP +4
.org 0x3F24
    LDI16 RP1,0x00FF ; dungeon_quest.c:5293      LDI16 RP1,0x00FF
.org 0x3F28
    CMP16 RP0,RP1 ; dungeon_quest.c:5294      CMP16 RP0,RP1
.org 0x3F2A
    BEQ +10 ; dungeon_quest.c:5295      BEQ L_583
.org 0x3F2C
    CALL 0x2D7C ; dungeon_quest.c:5297      CALL c_68757274
.org 0x3F2F
    LDI16 RP0,0x0000 ; dungeon_quest.c:5298      LDI16 RP0,0
.org 0x3F33
    JMP 0x4154 ; dungeon_quest.c:5299      JMP L_560
.org 0x3F36
    LDXI R0,[RP3+3] ; dungeon_quest.c:5303      LDXI R0,[RP3+3]
.org 0x3F39
    LDI R1,0x00 ; dungeon_quest.c:5304      LDI R1,0
.org 0x3F3C
    LDI16 RP1,0x0045 ; dungeon_quest.c:5305      LDI16 RP1,0x0045
.org 0x3F40
    CMP16 RP0,RP1 ; dungeon_quest.c:5306      CMP16 RP0,RP1
.org 0x3F42
    BEQ +3 ; dungeon_quest.c:5307      BEQ +3
.org 0x3F44
    JMP 0x4022 ; dungeon_quest.c:5308      JMP L_586
.org 0x3F47
    LD R0,[0x8F26] ; dungeon_quest.c:5309      LD R0,[c_6B6579]
.org 0x3F4B
    LDI R1,0x00 ; dungeon_quest.c:5310      LDI R1,0
.org 0x3F4E
    OR R0,R1 ; dungeon_quest.c:5311      OR R0,R1
.org 0x3F50
    LDI16 RP0,0x0000 ; dungeon_quest.c:5312      LDI16 RP0,0
.org 0x3F54
    BNE +2 ; dungeon_quest.c:5313      BNE +2
.org 0x3F56
    INC16 RP0 ; dungeon_quest.c:5314      INC16 RP0
.org 0x3F58
    OR R0,R1 ; dungeon_quest.c:5315      OR R0,R1
.org 0x3F5A
    BEQ +7 ; dungeon_quest.c:5316      BEQ L_589
.org 0x3F5C
    LDI16 RP0,0x0000 ; dungeon_quest.c:5318      LDI16 RP0,0
.org 0x3F60
    JMP 0x4154 ; dungeon_quest.c:5319      JMP L_560
.org 0x3F63
    LD R0,[0x8F23] ; dungeon_quest.c:5321      LD R0,[c_6C6576656C]
.org 0x3F67
    LDI R1,0x00 ; dungeon_quest.c:5322      LDI R1,0
.org 0x3F6A
    LDI16 RP1,0x0002 ; dungeon_quest.c:5323      LDI16 RP1,0x0002
.org 0x3F6E
    CMP16 RP0,RP1 ; dungeon_quest.c:5324      CMP16 RP0,RP1
.org 0x3F70
    BNE +21 ; dungeon_quest.c:5325      BNE L_591
.org 0x3F72
    LDI16 RP0,0x0002 ; dungeon_quest.c:5327      LDI16 RP0,0x0002
.org 0x3F76
    LDI R1,0x00 ; dungeon_quest.c:5328      LDI R1,0
.org 0x3F79
    PUSH16 RP0 ; dungeon_quest.c:5329      PUSH16 RP0
.org 0x3F7B
    CALL 0x2ADB ; dungeon_quest.c:5330      CALL c_73637265656E
.org 0x3F7E
    ADJSP +2 ; dungeon_quest.c:5331      ADJSP +2
.org 0x3F80
    LDI16 RP0,0x0000 ; dungeon_quest.c:5332      LDI16 RP0,0
.org 0x3F84
    JMP 0x4154 ; dungeon_quest.c:5333      JMP L_560
.org 0x3F87
    LD R0,[0x8F23] ; dungeon_quest.c:5336      LD R0,[c_6C6576656C]
.org 0x3F8B
    LDI R1,0x00 ; dungeon_quest.c:5337      LDI R1,0
.org 0x3F8E
    INC16 RP0 ; dungeon_quest.c:5338      INC16 RP0
.org 0x3F90
    LDI R1,0x00 ; dungeon_quest.c:5339      LDI R1,0
.org 0x3F93
    ST [0x8F23],R0 ; dungeon_quest.c:5340      ST [c_6C6576656C+0],R0
.org 0x3F97
    CALL 0x1FF0 ; dungeon_quest.c:5341      CALL c_73696C656E6365
.org 0x3F9A
    LDI16 RP0,0x0004 ; dungeon_quest.c:5342      LDI16 RP0,0x0004
.org 0x3F9E
    LDI R1,0x00 ; dungeon_quest.c:5343      LDI R1,0
.org 0x3FA1
    ST [0x8F27],R0 ; dungeon_quest.c:5344      ST [c_7374617465+0],R0
.org 0x3FA5
    CALL 0x18A9 ; dungeon_quest.c:5345      CALL c_626C616E6B
.org 0x3FA8
    LDI16 RP0,0x000C ; dungeon_quest.c:5346      LDI16 RP0,0x000C
.org 0x3FAC
    LDI R1,0x00 ; dungeon_quest.c:5347      LDI R1,0
.org 0x3FAF
    PUSH16 RP0 ; dungeon_quest.c:5348      PUSH16 RP0
.org 0x3FB1
    LDI16 RP0,0x0009 ; dungeon_quest.c:5349      LDI16 RP0,0x0009
.org 0x3FB5
    LDI R1,0x00 ; dungeon_quest.c:5350      LDI R1,0
.org 0x3FB8
    PUSH16 RP0 ; dungeon_quest.c:5351      PUSH16 RP0
.org 0x3FBA
    LDI16 RP0,0x4871 ; dungeon_quest.c:5352      LDI16 RP0,str_15
.org 0x3FBE
    PUSH16 RP0 ; dungeon_quest.c:5353      PUSH16 RP0
.org 0x3FC0
    CALL 0x1319 ; dungeon_quest.c:5354      CALL c_746578745F6174
.org 0x3FC3
    ADJSP +6 ; dungeon_quest.c:5355      ADJSP +6
.org 0x3FC5
    LDI16 RP0,0x000B ; dungeon_quest.c:5356      LDI16 RP0,0x000B
.org 0x3FC9
    LDI R1,0x00 ; dungeon_quest.c:5357      LDI R1,0
.org 0x3FCC
    PUSH16 RP0 ; dungeon_quest.c:5358      PUSH16 RP0
.org 0x3FCE
    LDI16 RP0,0x000E ; dungeon_quest.c:5359      LDI16 RP0,0x000E
.org 0x3FD2
    LDI R1,0x00 ; dungeon_quest.c:5360      LDI R1,0
.org 0x3FD5
    PUSH16 RP0 ; dungeon_quest.c:5361      PUSH16 RP0
.org 0x3FD7
    LDI16 RP0,0x487F ; dungeon_quest.c:5362      LDI16 RP0,str_16
.org 0x3FDB
    PUSH16 RP0 ; dungeon_quest.c:5363      PUSH16 RP0
.org 0x3FDD
    CALL 0x1319 ; dungeon_quest.c:5364      CALL c_746578745F6174
.org 0x3FE0
    ADJSP +6 ; dungeon_quest.c:5365      ADJSP +6
.org 0x3FE2
    LDI16 RP0,0x001B ; dungeon_quest.c:5366      LDI16 RP0,0x001B
.org 0x3FE6
    LDI R1,0x00 ; dungeon_quest.c:5367      LDI R1,0
.org 0x3FE9
    PUSH16 RP0 ; dungeon_quest.c:5368      PUSH16 RP0
.org 0x3FEB
    LDI16 RP0,0x000E ; dungeon_quest.c:5369      LDI16 RP0,0x000E
.org 0x3FEF
    LDI R1,0x00 ; dungeon_quest.c:5370      LDI R1,0
.org 0x3FF2
    PUSH16 RP0 ; dungeon_quest.c:5371      PUSH16 RP0
.org 0x3FF4
    LD R0,[0x8F23] ; dungeon_quest.c:5372      LD R0,[c_6C6576656C]
.org 0x3FF8
    LDI R1,0x00 ; dungeon_quest.c:5373      LDI R1,0
.org 0x3FFB
    INC16 RP0 ; dungeon_quest.c:5374      INC16 RP0
.org 0x3FFD
    LDI R1,0x00 ; dungeon_quest.c:5375      LDI R1,0
.org 0x4000
    LDI R1,0x00 ; dungeon_quest.c:5376      LDI R1,0
.org 0x4003
    PUSH16 RP0 ; dungeon_quest.c:5377      PUSH16 RP0
.org 0x4005
    CALL 0x13C3 ; dungeon_quest.c:5378      CALL c_6E756D626572
.org 0x4008
    ADJSP +6 ; dungeon_quest.c:5379      ADJSP +6
.org 0x400A
    LDI16 RP0,0xF100 ; dungeon_quest.c:5380      LDI16 RP0,0xF100
.org 0x400E
    PUSH16 RP0 ; dungeon_quest.c:5381      PUSH16 RP0
.org 0x4010
    LDI16 RP0,0x0005 ; dungeon_quest.c:5382      LDI16 RP0,0x0005
.org 0x4014
    LDI R1,0x00 ; dungeon_quest.c:5383      LDI R1,0
.org 0x4017
    POP16 RP1 ; dungeon_quest.c:5384      POP16 RP1
.org 0x4019
    STX [RP1],R0 ; dungeon_quest.c:5385      STX [RP1],R0
.org 0x401B
    LDI16 RP0,0x0000 ; dungeon_quest.c:5386      LDI16 RP0,0
.org 0x401F
    JMP 0x4154 ; dungeon_quest.c:5387      JMP L_560
.org 0x4022
    LD R0,[0x8F28] ; dungeon_quest.c:5391      LD R0,[c_7078]
.org 0x4026
    LDI R1,0x00 ; dungeon_quest.c:5392      LDI R1,0
.org 0x4029
    LDI R1,0x00 ; dungeon_quest.c:5393      LDI R1,0
.org 0x402C
    STXI [RP3+4],R0 ; dungeon_quest.c:5394      STXI [RP3+4],R0
.org 0x402F
    LD R0,[0x8F29] ; dungeon_quest.c:5395      LD R0,[c_7079]
.org 0x4033
    LDI R1,0x00 ; dungeon_quest.c:5396      LDI R1,0
.org 0x4036
    LDI R1,0x00 ; dungeon_quest.c:5397      LDI R1,0
.org 0x4039
    STXI [RP3+5],R0 ; dungeon_quest.c:5398      STXI [RP3+5],R0
.org 0x403C
    LDXI R0,[RP3+1] ; dungeon_quest.c:5399      LDXI R0,[RP3+1]
.org 0x403F
    LDI R1,0x00 ; dungeon_quest.c:5400      LDI R1,0
.org 0x4042
    LDI R1,0x00 ; dungeon_quest.c:5401      LDI R1,0
.org 0x4045
    ST [0x8F28],R0 ; dungeon_quest.c:5402      ST [c_7078+0],R0
.org 0x4049
    LDXI R0,[RP3+2] ; dungeon_quest.c:5403      LDXI R0,[RP3+2]
.org 0x404C
    LDI R1,0x00 ; dungeon_quest.c:5404      LDI R1,0
.org 0x404F
    LDI R1,0x00 ; dungeon_quest.c:5405      LDI R1,0
.org 0x4052
    ST [0x8F29],R0 ; dungeon_quest.c:5406      ST [c_7079+0],R0
.org 0x4056
    LDXI R0,[RP3+3] ; dungeon_quest.c:5408      LDXI R0,[RP3+3]
.org 0x4059
    LDI R1,0x00 ; dungeon_quest.c:5409      LDI R1,0
.org 0x405C
    LDI16 RP1,0x004B ; dungeon_quest.c:5410      LDI16 RP1,0x004B
.org 0x4060
    CMP16 RP0,RP1 ; dungeon_quest.c:5411      CMP16 RP0,RP1
.org 0x4062
    BNE +25 ; dungeon_quest.c:5412      BNE L_594
.org 0x4064
    LDI16 RP0,0x0001 ; dungeon_quest.c:5414      LDI16 RP0,0x0001
.org 0x4068
    LDI R1,0x00 ; dungeon_quest.c:5415      LDI R1,0
.org 0x406B
    ST [0x8F26],R0 ; dungeon_quest.c:5416      ST [c_6B6579+0],R0
.org 0x406F
    LDI16 RP0,0x000F ; dungeon_quest.c:5417      LDI16 RP0,0x000F
.org 0x4073
    LDI R1,0x00 ; dungeon_quest.c:5418      LDI R1,0
.org 0x4076
    PUSH16 RP0 ; dungeon_quest.c:5419      PUSH16 RP0
.org 0x4078
    CALL 0x1E27 ; dungeon_quest.c:5420      CALL c_656666656374
.org 0x407B
    ADJSP +2 ; dungeon_quest.c:5421      ADJSP +2
.org 0x407D
    LDXI R0,[RP3+3] ; dungeon_quest.c:5424      LDXI R0,[RP3+3]
.org 0x4080
    LDI R1,0x00 ; dungeon_quest.c:5425      LDI R1,0
.org 0x4083
    LDI16 RP1,0x0047 ; dungeon_quest.c:5426      LDI16 RP1,0x0047
.org 0x4087
    CMP16 RP0,RP1 ; dungeon_quest.c:5427      CMP16 RP0,RP1
.org 0x4089
    BNE +30 ; dungeon_quest.c:5428      BNE L_597
.org 0x408B
    LD R0,[0x8F25] ; dungeon_quest.c:5430      LD R0,[c_67656D73]
.org 0x408F
    LDI R1,0x00 ; dungeon_quest.c:5431      LDI R1,0
.org 0x4092
    INC16 RP0 ; dungeon_quest.c:5432      INC16 RP0
.org 0x4094
    LDI R1,0x00 ; dungeon_quest.c:5433      LDI R1,0
.org 0x4097
    ST [0x8F25],R0 ; dungeon_quest.c:5434      ST [c_67656D73+0],R0
.org 0x409B
    LDI16 RP0,0x000C ; dungeon_quest.c:5435      LDI16 RP0,0x000C
.org 0x409F
    LDI R1,0x00 ; dungeon_quest.c:5436      LDI R1,0
.org 0x40A2
    PUSH16 RP0 ; dungeon_quest.c:5437      PUSH16 RP0
.org 0x40A4
    CALL 0x1E27 ; dungeon_quest.c:5438      CALL c_656666656374
.org 0x40A7
    ADJSP +2 ; dungeon_quest.c:5439      ADJSP +2
.org 0x40A9
    LDXI R0,[RP3+3] ; dungeon_quest.c:5442      LDXI R0,[RP3+3]
.org 0x40AC
    LDI R1,0x00 ; dungeon_quest.c:5443      LDI R1,0
.org 0x40AF
    LDI16 RP1,0x0048 ; dungeon_quest.c:5444      LDI16 RP1,0x0048
.org 0x40B3
    CMP16 RP0,RP1 ; dungeon_quest.c:5445      CMP16 RP0,RP1
.org 0x40B5
    BNE +60 ; dungeon_quest.c:5446      BNE L_600
.org 0x40B7
    LD R0,[0x8F24] ; dungeon_quest.c:5448      LD R0,[c_6870]
.org 0x40BB
    LDI R1,0x00 ; dungeon_quest.c:5449      LDI R1,0
.org 0x40BE
    LDI16 RP1,0x0003 ; dungeon_quest.c:5450      LDI16 RP1,0x0003
.org 0x40C2
    ADD16 RP0,RP1 ; dungeon_quest.c:5451      ADD16 RP0,RP1
.org 0x40C4
    LDI R1,0x00 ; dungeon_quest.c:5452      LDI R1,0
.org 0x40C7
    ST [0x8F24],R0 ; dungeon_quest.c:5453      ST [c_6870+0],R0
.org 0x40CB
    LD R0,[0x8F24] ; dungeon_quest.c:5454      LD R0,[c_6870]
.org 0x40CF
    LDI R1,0x00 ; dungeon_quest.c:5455      LDI R1,0
.org 0x40D2
    LDI16 RP1,0x000C ; dungeon_quest.c:5456      LDI16 RP1,0x000C
.org 0x40D6
    CMP16 RP0,RP1 ; dungeon_quest.c:5457      CMP16 RP0,RP1
.org 0x40D8
    BLE +11 ; dungeon_quest.c:5458      BLE L_603
.org 0x40DA
    LDI16 RP0,0x000C ; dungeon_quest.c:5460      LDI16 RP0,0x000C
.org 0x40DE
    LDI R1,0x00 ; dungeon_quest.c:5461      LDI R1,0
.org 0x40E1
    ST [0x8F24],R0 ; dungeon_quest.c:5462      ST [c_6870+0],R0
.org 0x40E5
    LDI16 RP0,0x000A ; dungeon_quest.c:5464      LDI16 RP0,0x000A
.org 0x40E9
    LDI R1,0x00 ; dungeon_quest.c:5465      LDI R1,0
.org 0x40EC
    PUSH16 RP0 ; dungeon_quest.c:5466      PUSH16 RP0
.org 0x40EE
    CALL 0x1E27 ; dungeon_quest.c:5467      CALL c_656666656374
.org 0x40F1
    ADJSP +2 ; dungeon_quest.c:5468      ADJSP +2
.org 0x40F3
    LDI16 RP0,0x8BFE ; dungeon_quest.c:5472      LDI16 RP0,c_776F726C64
.org 0x40F7
    LDXI16 RP1,[RP3+6] ; dungeon_quest.c:5473      LDXI16 RP1,[RP3+6]
.org 0x40FA
    ADD16 RP0,RP1 ; dungeon_quest.c:5474      ADD16 RP0,RP1
.org 0x40FC
    PUSH16 RP0 ; dungeon_quest.c:5475      PUSH16 RP0
.org 0x40FE
    LDI16 RP0,0x002E ; dungeon_quest.c:5476      LDI16 RP0,0x002E
.org 0x4102
    LDI R1,0x00 ; dungeon_quest.c:5477      LDI R1,0
.org 0x4105
    POP16 RP1 ; dungeon_quest.c:5478      POP16 RP1
.org 0x4107
    STX [RP1],R0 ; dungeon_quest.c:5479      STX [RP1],R0
.org 0x4109
    LDXI R0,[RP3+4] ; dungeon_quest.c:5480      LDXI R0,[RP3+4]
.org 0x410C
    LDI R1,0x00 ; dungeon_quest.c:5481      LDI R1,0
.org 0x410F
    LDI R1,0x00 ; dungeon_quest.c:5482      LDI R1,0
.org 0x4112
    PUSH16 RP0 ; dungeon_quest.c:5483      PUSH16 RP0
.org 0x4114
    LDXI R0,[RP3+5] ; dungeon_quest.c:5484      LDXI R0,[RP3+5]
.org 0x4117
    LDI R1,0x00 ; dungeon_quest.c:5485      LDI R1,0
.org 0x411A
    LDI R1,0x00 ; dungeon_quest.c:5486      LDI R1,0
.org 0x411D
    PUSH16 RP0 ; dungeon_quest.c:5487      PUSH16 RP0
.org 0x411F
    CALL 0x162A ; dungeon_quest.c:5488      CALL c_63656C6C
.org 0x4122
    ADJSP +4 ; dungeon_quest.c:5489      ADJSP +4
.org 0x4124
    LDXI R0,[RP3+1] ; dungeon_quest.c:5490      LDXI R0,[RP3+1]
.org 0x4127
    LDI R1,0x00 ; dungeon_quest.c:5491      LDI R1,0
.org 0x412A
    LDI R1,0x00 ; dungeon_quest.c:5492      LDI R1,0
.org 0x412D
    PUSH16 RP0 ; dungeon_quest.c:5493      PUSH16 RP0
.org 0x412F
    LDXI R0,[RP3+2] ; dungeon_quest.c:5494      LDXI R0,[RP3+2]
.org 0x4132
    LDI R1,0x00 ; dungeon_quest.c:5495      LDI R1,0
.org 0x4135
    LDI R1,0x00 ; dungeon_quest.c:5496      LDI R1,0
.org 0x4138
    PUSH16 RP0 ; dungeon_quest.c:5497      PUSH16 RP0
.org 0x413A
    CALL 0x162A ; dungeon_quest.c:5498      CALL c_63656C6C
.org 0x413D
    ADJSP +4 ; dungeon_quest.c:5499      ADJSP +4
.org 0x413F
    LDXI R0,[RP3+3] ; dungeon_quest.c:5500      LDXI R0,[RP3+3]
.org 0x4142
    LDI R1,0x00 ; dungeon_quest.c:5501      LDI R1,0
.org 0x4145
    LDI16 RP1,0x002E ; dungeon_quest.c:5502      LDI16 RP1,0x002E
.org 0x4149
    CMP16 RP0,RP1 ; dungeon_quest.c:5503      CMP16 RP0,RP1
.org 0x414B
    BEQ +3 ; dungeon_quest.c:5504      BEQ L_605
.org 0x414D
    CALL 0x29BA ; dungeon_quest.c:5506      CALL c_687564
.org 0x4150
    LDI16 RP0,0x0000 ; dungeon_quest.c:5509      LDI16 RP0,0
.org 0x4154
    LDI16 RP1,0x000C ; dungeon_quest.c:5511      LDI16 RP1,12
.org 0x4158
    ADD16 RP3,RP1 ; dungeon_quest.c:5512      ADD16 RP3,RP1
.org 0x415A
    RET ; dungeon_quest.c:5513      RET
.org 0x415B
    LDI16 RP1,0x0010 ; dungeon_quest.c:5517      LDI16 RP1,16
.org 0x415F
    SUB16 RP3,RP1 ; dungeon_quest.c:5518      SUB16 RP3,RP1
.org 0x4161
    LDI16 RP1,0xA000 ; dungeon_quest.c:5519      LDI16 RP1,0xA000
.org 0x4165
    CMP16 RP3,RP1 ; dungeon_quest.c:5520      CMP16 RP3,RP1
.org 0x4167
    BHS +3 ; dungeon_quest.c:5521      BHS +3
.org 0x4169
    JMP 0x46FA ; dungeon_quest.c:5522      JMP __frame_fault
.org 0x416C
    LDI16 RP0,0xF100 ; dungeon_quest.c:5529      LDI16 RP0,0xF100
.org 0x4170
    PUSH16 RP0 ; dungeon_quest.c:5530      PUSH16 RP0
.org 0x4172
    LDI16 RP0,0x0000 ; dungeon_quest.c:5531      LDI16 RP0,0x0000
.org 0x4176
    LDI R1,0x00 ; dungeon_quest.c:5532      LDI R1,0
.org 0x4179
    POP16 RP1 ; dungeon_quest.c:5533      POP16 RP1
.org 0x417B
    STX [RP1],R0 ; dungeon_quest.c:5534      STX [RP1],R0
.org 0x417D
    LDI16 RP0,0xF107 ; dungeon_quest.c:5535      LDI16 RP0,0xF107
.org 0x4181
    PUSH16 RP0 ; dungeon_quest.c:5536      PUSH16 RP0
.org 0x4183
    LDI16 RP0,0x0001 ; dungeon_quest.c:5537      LDI16 RP0,0x0001
.org 0x4187
    LDI R1,0x00 ; dungeon_quest.c:5538      LDI R1,0
.org 0x418A
    POP16 RP1 ; dungeon_quest.c:5539      POP16 RP1
.org 0x418C
    STX [RP1],R0 ; dungeon_quest.c:5540      STX [RP1],R0
.org 0x418E
    LDI16 RP0,0xF108 ; dungeon_quest.c:5541      LDI16 RP0,0xF108
.org 0x4192
    PUSH16 RP0 ; dungeon_quest.c:5542      PUSH16 RP0
.org 0x4194
    LDI16 RP0,0x0000 ; dungeon_quest.c:5543      LDI16 RP0,0x0000
.org 0x4198
    LDI R1,0x00 ; dungeon_quest.c:5544      LDI R1,0
.org 0x419B
    POP16 RP1 ; dungeon_quest.c:5545      POP16 RP1
.org 0x419D
    STX [RP1],R0 ; dungeon_quest.c:5546      STX [RP1],R0
.org 0x419F
    LDI16 RP0,0xF109 ; dungeon_quest.c:5547      LDI16 RP0,0xF109
.org 0x41A3
    PUSH16 RP0 ; dungeon_quest.c:5548      PUSH16 RP0
.org 0x41A5
    LDI16 RP0,0x0000 ; dungeon_quest.c:5549      LDI16 RP0,0x0000
.org 0x41A9
    LDI R1,0x00 ; dungeon_quest.c:5550      LDI R1,0
.org 0x41AC
    POP16 RP1 ; dungeon_quest.c:5551      POP16 RP1
.org 0x41AE
    STX [RP1],R0 ; dungeon_quest.c:5552      STX [RP1],R0
.org 0x41B0
    LDI16 RP0,0xF600 ; dungeon_quest.c:5553      LDI16 RP0,0xF600
.org 0x41B4
    PUSH16 RP0 ; dungeon_quest.c:5554      PUSH16 RP0
.org 0x41B6
    CALL 0x11B7 ; dungeon_quest.c:5555      CALL c_61646472657373
.org 0x41B9
    ADJSP +2 ; dungeon_quest.c:5556      ADJSP +2
.org 0x41BB
    LDI16 RP0,0x0000 ; dungeon_quest.c:5557      LDI16 RP0,0x0000
.org 0x41BF
    STXI16 [RP3+4],RP0 ; dungeon_quest.c:5558      STXI16 [RP3+4],RP0
.org 0x41C2
    JR +25 ; dungeon_quest.c:5559      JR L_619
.org 0x41C4
    LDI16 RP0,0xF106 ; dungeon_quest.c:5561      LDI16 RP0,0xF106
.org 0x41C8
    PUSH16 RP0 ; dungeon_quest.c:5562      PUSH16 RP0
.org 0x41CA
    LDI16 RP0,0x0000 ; dungeon_quest.c:5563      LDI16 RP0,0x0000
.org 0x41CE
    LDI R1,0x00 ; dungeon_quest.c:5564      LDI R1,0
.org 0x41D1
    POP16 RP1 ; dungeon_quest.c:5565      POP16 RP1
.org 0x41D3
    STX [RP1],R0 ; dungeon_quest.c:5566      STX [RP1],R0
.org 0x41D5
    LDXI16 RP0,[RP3+4] ; dungeon_quest.c:5568      LDXI16 RP0,[RP3+4]
.org 0x41D8
    INC16 RP0 ; dungeon_quest.c:5569      INC16 RP0
.org 0x41DA
    STXI16 [RP3+4],RP0 ; dungeon_quest.c:5570      STXI16 [RP3+4],RP0
.org 0x41DD
    LDXI16 RP0,[RP3+4] ; dungeon_quest.c:5572      LDXI16 RP0,[RP3+4]
.org 0x41E0
    LDI16 RP1,0x0200 ; dungeon_quest.c:5573      LDI16 RP1,0x0200
.org 0x41E4
    CMP16 RP0,RP1 ; dungeon_quest.c:5574      CMP16 RP0,RP1
.org 0x41E6
    BLO -36 ; dungeon_quest.c:5575      BLO L_616
.org 0x41E8
    CALL 0x190B ; dungeon_quest.c:5579      CALL c_6C6F61645F617274
.org 0x41EB
    LDI16 RP0,0xF110 ; dungeon_quest.c:5580      LDI16 RP0,0xF110
.org 0x41EF
    PUSH16 RP0 ; dungeon_quest.c:5581      PUSH16 RP0
.org 0x41F1
    LDI16 RP0,0x0000 ; dungeon_quest.c:5582      LDI16 RP0,0x0000
.org 0x41F5
    LDI R1,0x00 ; dungeon_quest.c:5583      LDI R1,0
.org 0x41F8
    POP16 RP1 ; dungeon_quest.c:5584      POP16 RP1
.org 0x41FA
    STX [RP1],R0 ; dungeon_quest.c:5585      STX [RP1],R0
.org 0x41FC
    LDI16 RP0,0xF111 ; dungeon_quest.c:5586      LDI16 RP0,0xF111
.org 0x4200
    PUSH16 RP0 ; dungeon_quest.c:5587      PUSH16 RP0
.org 0x4202
    LDI16 RP0,0x0000 ; dungeon_quest.c:5588      LDI16 RP0,0x0000
.org 0x4206
    LDI R1,0x00 ; dungeon_quest.c:5589      LDI R1,0
.org 0x4209
    POP16 RP1 ; dungeon_quest.c:5590      POP16 RP1
.org 0x420B
    STX [RP1],R0 ; dungeon_quest.c:5591      STX [RP1],R0
.org 0x420D
    LDI16 RP0,0x0000 ; dungeon_quest.c:5592      LDI16 RP0,0x0000
.org 0x4211
    STXI16 [RP3+4],RP0 ; dungeon_quest.c:5593      STXI16 [RP3+4],RP0
.org 0x4214
    JR +35 ; dungeon_quest.c:5594      JR L_624
.org 0x4216
    LDI16 RP0,0xF112 ; dungeon_quest.c:5596      LDI16 RP0,0xF112
.org 0x421A
    PUSH16 RP0 ; dungeon_quest.c:5597      PUSH16 RP0
.org 0x421C
    LDI16 RP0,0x825C ; dungeon_quest.c:5598      LDI16 RP0,c_636F6C6F7273
.org 0x4220
    LDXI16 RP1,[RP3+4] ; dungeon_quest.c:5599      LDXI16 RP1,[RP3+4]
.org 0x4223
    ADD16 RP0,RP1 ; dungeon_quest.c:5600      ADD16 RP0,RP1
.org 0x4225
    LDX R0,[RP0] ; dungeon_quest.c:5601      LDX R0,[RP0]
.org 0x4227
    LDI R1,0x00 ; dungeon_quest.c:5602      LDI R1,0
.org 0x422A
    LDI R1,0x00 ; dungeon_quest.c:5603      LDI R1,0
.org 0x422D
    POP16 RP1 ; dungeon_quest.c:5604      POP16 RP1
.org 0x422F
    STX [RP1],R0 ; dungeon_quest.c:5605      STX [RP1],R0
.org 0x4231
    LDXI16 RP0,[RP3+4] ; dungeon_quest.c:5607      LDXI16 RP0,[RP3+4]
.org 0x4234
    INC16 RP0 ; dungeon_quest.c:5608      INC16 RP0
.org 0x4236
    STXI16 [RP3+4],RP0 ; dungeon_quest.c:5609      STXI16 [RP3+4],RP0
.org 0x4239
    LDXI16 RP0,[RP3+4] ; dungeon_quest.c:5611      LDXI16 RP0,[RP3+4]
.org 0x423C
    LDI16 RP1,0x0020 ; dungeon_quest.c:5612      LDI16 RP1,0x0020
.org 0x4240
    CMP16 RP0,RP1 ; dungeon_quest.c:5613      CMP16 RP0,RP1
.org 0x4242
    BLO -46 ; dungeon_quest.c:5614      BLO L_621
.org 0x4244
    LDI16 RP0,0xF200 ; dungeon_quest.c:5618      LDI16 RP0,0xF200
.org 0x4248
    PUSH16 RP0 ; dungeon_quest.c:5619      PUSH16 RP0
.org 0x424A
    LDI16 RP0,0x0001 ; dungeon_quest.c:5620      LDI16 RP0,0x0001
.org 0x424E
    LDI R1,0x00 ; dungeon_quest.c:5621      LDI R1,0
.org 0x4251
    POP16 RP1 ; dungeon_quest.c:5622      POP16 RP1
.org 0x4253
    STX [RP1],R0 ; dungeon_quest.c:5623      STX [RP1],R0
.org 0x4255
    LDI16 RP0,0xF201 ; dungeon_quest.c:5624      LDI16 RP0,0xF201
.org 0x4259
    PUSH16 RP0 ; dungeon_quest.c:5625      PUSH16 RP0
.org 0x425B
    LDI16 RP0,0x00B4 ; dungeon_quest.c:5626      LDI16 RP0,0x00B4
.org 0x425F
    LDI R1,0x00 ; dungeon_quest.c:5627      LDI R1,0
.org 0x4262
    POP16 RP1 ; dungeon_quest.c:5628      POP16 RP1
.org 0x4264
    STX [RP1],R0 ; dungeon_quest.c:5629      STX [RP1],R0
.org 0x4266
    LDI16 RP0,0x0000 ; dungeon_quest.c:5630      LDI16 RP0,0x0000
.org 0x426A
    LDI R1,0x00 ; dungeon_quest.c:5631      LDI R1,0
.org 0x426D
    PUSH16 RP0 ; dungeon_quest.c:5632      PUSH16 RP0
.org 0x426F
    LDI16 RP0,0x0064 ; dungeon_quest.c:5633      LDI16 RP0,0x0064
.org 0x4273
    LDI R1,0x00 ; dungeon_quest.c:5634      LDI R1,0
.org 0x4276
    PUSH16 RP0 ; dungeon_quest.c:5635      PUSH16 RP0
.org 0x4278
    LDI16 RP0,0x005C ; dungeon_quest.c:5636      LDI16 RP0,0x005C
.org 0x427C
    LDI R1,0x00 ; dungeon_quest.c:5637      LDI R1,0
.org 0x427F
    PUSH16 RP0 ; dungeon_quest.c:5638      PUSH16 RP0
.org 0x4281
    LDI16 RP0,0x0010 ; dungeon_quest.c:5639      LDI16 RP0,0x0010
.org 0x4285
    LDI R1,0x00 ; dungeon_quest.c:5640      LDI R1,0
.org 0x4288
    PUSH16 RP0 ; dungeon_quest.c:5641      PUSH16 RP0
.org 0x428A
    LDI16 RP0,0x001E ; dungeon_quest.c:5642      LDI16 RP0,0x001E
.org 0x428E
    LDI R1,0x00 ; dungeon_quest.c:5643      LDI R1,0
.org 0x4291
    PUSH16 RP0 ; dungeon_quest.c:5644      PUSH16 RP0
.org 0x4293
    CALL 0x1AC1 ; dungeon_quest.c:5645      CALL c_766F696365
.org 0x4296
    ADJSP +10 ; dungeon_quest.c:5646      ADJSP +10
.org 0x4298
    LDI16 RP0,0x0001 ; dungeon_quest.c:5647      LDI16 RP0,0x0001
.org 0x429C
    LDI R1,0x00 ; dungeon_quest.c:5648      LDI R1,0
.org 0x429F
    PUSH16 RP0 ; dungeon_quest.c:5649      PUSH16 RP0
.org 0x42A1
    LDI16 RP0,0x005A ; dungeon_quest.c:5650      LDI16 RP0,0x005A
.org 0x42A5
    LDI R1,0x00 ; dungeon_quest.c:5651      LDI R1,0
.org 0x42A8
    PUSH16 RP0 ; dungeon_quest.c:5652      PUSH16 RP0
.org 0x42AA
    LDI16 RP0,0x00AC ; dungeon_quest.c:5653      LDI16 RP0,0x00AC
.org 0x42AE
    LDI R1,0x00 ; dungeon_quest.c:5654      LDI R1,0
.org 0x42B1
    PUSH16 RP0 ; dungeon_quest.c:5655      PUSH16 RP0
.org 0x42B3
    LDI16 RP0,0x0020 ; dungeon_quest.c:5656      LDI16 RP0,0x0020
.org 0x42B7
    LDI R1,0x00 ; dungeon_quest.c:5657      LDI R1,0
.org 0x42BA
    PUSH16 RP0 ; dungeon_quest.c:5658      PUSH16 RP0
.org 0x42BC
    LDI16 RP0,0x002D ; dungeon_quest.c:5659      LDI16 RP0,0x002D
.org 0x42C0
    LDI R1,0x00 ; dungeon_quest.c:5660      LDI R1,0
.org 0x42C3
    PUSH16 RP0 ; dungeon_quest.c:5661      PUSH16 RP0
.org 0x42C5
    CALL 0x1AC1 ; dungeon_quest.c:5662      CALL c_766F696365
.org 0x42C8
    ADJSP +10 ; dungeon_quest.c:5663      ADJSP +10
.org 0x42CA
    LDI16 RP0,0x0002 ; dungeon_quest.c:5664      LDI16 RP0,0x0002
.org 0x42CE
    LDI R1,0x00 ; dungeon_quest.c:5665      LDI R1,0
.org 0x42D1
    PUSH16 RP0 ; dungeon_quest.c:5666      PUSH16 RP0
.org 0x42D3
    LDI16 RP0,0x009B ; dungeon_quest.c:5667      LDI16 RP0,0x009B
.org 0x42D7
    LDI R1,0x00 ; dungeon_quest.c:5668      LDI R1,0
.org 0x42DA
    PUSH16 RP0 ; dungeon_quest.c:5669      PUSH16 RP0
.org 0x42DC
    LDI16 RP0,0x0080 ; dungeon_quest.c:5670      LDI16 RP0,0x0080
.org 0x42E0
    LDI R1,0x00 ; dungeon_quest.c:5671      LDI R1,0
.org 0x42E3
    PUSH16 RP0 ; dungeon_quest.c:5672      PUSH16 RP0
.org 0x42E5
    LDI16 RP0,0x0030 ; dungeon_quest.c:5673      LDI16 RP0,0x0030
.org 0x42E9
    LDI R1,0x00 ; dungeon_quest.c:5674      LDI R1,0
.org 0x42EC
    PUSH16 RP0 ; dungeon_quest.c:5675      PUSH16 RP0
.org 0x42EE
    LDI16 RP0,0x0041 ; dungeon_quest.c:5676      LDI16 RP0,0x0041
.org 0x42F2
    LDI R1,0x00 ; dungeon_quest.c:5677      LDI R1,0
.org 0x42F5
    PUSH16 RP0 ; dungeon_quest.c:5678      PUSH16 RP0
.org 0x42F7
    CALL 0x1AC1 ; dungeon_quest.c:5679      CALL c_766F696365
.org 0x42FA
    ADJSP +10 ; dungeon_quest.c:5680      ADJSP +10
.org 0x42FC
    LDI16 RP0,0x0003 ; dungeon_quest.c:5681      LDI16 RP0,0x0003
.org 0x4300
    LDI R1,0x00 ; dungeon_quest.c:5682      LDI R1,0
.org 0x4303
    PUSH16 RP0 ; dungeon_quest.c:5683      PUSH16 RP0
.org 0x4305
    LDI16 RP0,0x0041 ; dungeon_quest.c:5684      LDI16 RP0,0x0041
.org 0x4309
    LDI R1,0x00 ; dungeon_quest.c:5685      LDI R1,0
.org 0x430C
    PUSH16 RP0 ; dungeon_quest.c:5686      PUSH16 RP0
.org 0x430E
    LDI16 RP0,0x0037 ; dungeon_quest.c:5687      LDI16 RP0,0x0037
.org 0x4312
    LDI R1,0x00 ; dungeon_quest.c:5688      LDI R1,0
.org 0x4315
    PUSH16 RP0 ; dungeon_quest.c:5689      PUSH16 RP0
.org 0x4317
    LDI16 RP0,0x0020 ; dungeon_quest.c:5690      LDI16 RP0,0x0020
.org 0x431B
    LDI R1,0x00 ; dungeon_quest.c:5691      LDI R1,0
.org 0x431E
    PUSH16 RP0 ; dungeon_quest.c:5692      PUSH16 RP0
.org 0x4320
    LDI16 RP0,0x001C ; dungeon_quest.c:5693      LDI16 RP0,0x001C
.org 0x4324
    LDI R1,0x00 ; dungeon_quest.c:5694      LDI R1,0
.org 0x4327
    PUSH16 RP0 ; dungeon_quest.c:5695      PUSH16 RP0
.org 0x4329
    CALL 0x1AC1 ; dungeon_quest.c:5696      CALL c_766F696365
.org 0x432C
    ADJSP +10 ; dungeon_quest.c:5697      ADJSP +10
.org 0x432E
    LDI16 RP0,0x0004 ; dungeon_quest.c:5698      LDI16 RP0,0x0004
.org 0x4332
    LDI R1,0x00 ; dungeon_quest.c:5699      LDI R1,0
.org 0x4335
    PUSH16 RP0 ; dungeon_quest.c:5700      PUSH16 RP0
.org 0x4337
    LDI16 RP0,0x0037 ; dungeon_quest.c:5701      LDI16 RP0,0x0037
.org 0x433B
    LDI R1,0x00 ; dungeon_quest.c:5702      LDI R1,0
.org 0x433E
    PUSH16 RP0 ; dungeon_quest.c:5703      PUSH16 RP0
.org 0x4340
    LDI16 RP0,0x00B9 ; dungeon_quest.c:5704      LDI16 RP0,0x00B9
.org 0x4344
    LDI R1,0x00 ; dungeon_quest.c:5705      LDI R1,0
.org 0x4347
    PUSH16 RP0 ; dungeon_quest.c:5706      PUSH16 RP0
.org 0x4349
    LDI16 RP0,0x0010 ; dungeon_quest.c:5707      LDI16 RP0,0x0010
.org 0x434D
    LDI R1,0x00 ; dungeon_quest.c:5708      LDI R1,0
.org 0x4350
    PUSH16 RP0 ; dungeon_quest.c:5709      PUSH16 RP0
.org 0x4352
    LDI16 RP0,0x000C ; dungeon_quest.c:5710      LDI16 RP0,0x000C
.org 0x4356
    LDI R1,0x00 ; dungeon_quest.c:5711      LDI R1,0
.org 0x4359
    PUSH16 RP0 ; dungeon_quest.c:5712      PUSH16 RP0
.org 0x435B
    CALL 0x1AC1 ; dungeon_quest.c:5713      CALL c_766F696365
.org 0x435E
    ADJSP +10 ; dungeon_quest.c:5714      ADJSP +10
.org 0x4360
    LDI16 RP0,0x0005 ; dungeon_quest.c:5715      LDI16 RP0,0x0005
.org 0x4364
    LDI R1,0x00 ; dungeon_quest.c:5716      LDI R1,0
.org 0x4367
    PUSH16 RP0 ; dungeon_quest.c:5717      PUSH16 RP0
.org 0x4369
    LDI16 RP0,0x0030 ; dungeon_quest.c:5718      LDI16 RP0,0x0030
.org 0x436D
    LDI R1,0x00 ; dungeon_quest.c:5719      LDI R1,0
.org 0x4370
    PUSH16 RP0 ; dungeon_quest.c:5720      PUSH16 RP0
.org 0x4372
    LDI16 RP0,0x00DC ; dungeon_quest.c:5721      LDI16 RP0,0x00DC
.org 0x4376
    LDI R1,0x00 ; dungeon_quest.c:5722      LDI R1,0
.org 0x4379
    PUSH16 RP0 ; dungeon_quest.c:5723      PUSH16 RP0
.org 0x437B
    LDI16 RP0,0x0010 ; dungeon_quest.c:5724      LDI16 RP0,0x0010
.org 0x437F
    LDI R1,0x00 ; dungeon_quest.c:5725      LDI R1,0
.org 0x4382
    PUSH16 RP0 ; dungeon_quest.c:5726      PUSH16 RP0
.org 0x4384
    LDI16 RP0,0x0012 ; dungeon_quest.c:5727      LDI16 RP0,0x0012
.org 0x4388
    LDI R1,0x00 ; dungeon_quest.c:5728      LDI R1,0
.org 0x438B
    PUSH16 RP0 ; dungeon_quest.c:5729      PUSH16 RP0
.org 0x438D
    CALL 0x1AC1 ; dungeon_quest.c:5730      CALL c_766F696365
.org 0x4390
    ADJSP +10 ; dungeon_quest.c:5731      ADJSP +10
.org 0x4392
    LDI16 RP0,0x0006 ; dungeon_quest.c:5732      LDI16 RP0,0x0006
.org 0x4396
    LDI R1,0x00 ; dungeon_quest.c:5733      LDI R1,0
.org 0x4399
    PUSH16 RP0 ; dungeon_quest.c:5734      PUSH16 RP0
.org 0x439B
    LDI16 RP0,0x0096 ; dungeon_quest.c:5735      LDI16 RP0,0x0096
.org 0x439F
    LDI R1,0x00 ; dungeon_quest.c:5736      LDI R1,0
.org 0x43A2
    PUSH16 RP0 ; dungeon_quest.c:5737      PUSH16 RP0
.org 0x43A4
    LDI16 RP0,0x0080 ; dungeon_quest.c:5738      LDI16 RP0,0x0080
.org 0x43A8
    LDI R1,0x00 ; dungeon_quest.c:5739      LDI R1,0
.org 0x43AB
    PUSH16 RP0 ; dungeon_quest.c:5740      PUSH16 RP0
.org 0x43AD
    LDI16 RP0,0x0030 ; dungeon_quest.c:5741      LDI16 RP0,0x0030
.org 0x43B1
    LDI R1,0x00 ; dungeon_quest.c:5742      LDI R1,0
.org 0x43B4
    PUSH16 RP0 ; dungeon_quest.c:5743      PUSH16 RP0
.org 0x43B6
    LDI16 RP0,0x0090 ; dungeon_quest.c:5744      LDI16 RP0,0x0090
.org 0x43BA
    LDI R1,0x00 ; dungeon_quest.c:5745      LDI R1,0
.org 0x43BD
    PUSH16 RP0 ; dungeon_quest.c:5746      PUSH16 RP0
.org 0x43BF
    CALL 0x1AC1 ; dungeon_quest.c:5747      CALL c_766F696365
.org 0x43C2
    ADJSP +10 ; dungeon_quest.c:5748      ADJSP +10
.org 0x43C4
    LDI16 RP0,0x0000 ; dungeon_quest.c:5749      LDI16 RP0,0x0000
.org 0x43C8
    LDI R1,0x00 ; dungeon_quest.c:5750      LDI R1,0
.org 0x43CB
    PUSH16 RP0 ; dungeon_quest.c:5751      PUSH16 RP0
.org 0x43CD
    CALL 0x2ADB ; dungeon_quest.c:5752      CALL c_73637265656E
.org 0x43D0
    ADJSP +2 ; dungeon_quest.c:5753      ADJSP +2
.org 0x43D2
    JMP 0x46DE ; dungeon_quest.c:5754      JMP L_629
.org 0x43D5
    JR +0 ; dungeon_quest.c:5756      JR L_635
.org 0x43D7
    LDI16 RP0,0xF101 ; dungeon_quest.c:5761      LDI16 RP0,0xF101
.org 0x43DB
    LDX R0,[RP0] ; dungeon_quest.c:5762      LDX R0,[RP0]
.org 0x43DD
    LDI R1,0x00 ; dungeon_quest.c:5763      LDI R1,0
.org 0x43E0
    ANDI R0,0x01 ; dungeon_quest.c:5764      ANDI R0,1
.org 0x43E3
    LDI R1,0x00 ; dungeon_quest.c:5765      LDI R1,0
.org 0x43E6
    OR R0,R1 ; dungeon_quest.c:5766      OR R0,R1
.org 0x43E8
    BNE -19 ; dungeon_quest.c:5767      BNE L_632
.org 0x43EA
    JR +0 ; dungeon_quest.c:5771      JR L_641
.org 0x43EC
    LDI16 RP0,0xF101 ; dungeon_quest.c:5776      LDI16 RP0,0xF101
.org 0x43F0
    LDX R0,[RP0] ; dungeon_quest.c:5777      LDX R0,[RP0]
.org 0x43F2
    LDI R1,0x00 ; dungeon_quest.c:5778      LDI R1,0
.org 0x43F5
    ANDI R0,0x01 ; dungeon_quest.c:5779      ANDI R0,1
.org 0x43F8
    LDI R1,0x00 ; dungeon_quest.c:5780      LDI R1,0
.org 0x43FB
    OR R0,R1 ; dungeon_quest.c:5781      OR R0,R1
.org 0x43FD
    LDI16 RP0,0x0000 ; dungeon_quest.c:5782      LDI16 RP0,0
.org 0x4401
    BNE +2 ; dungeon_quest.c:5783      BNE +2
.org 0x4403
    INC16 RP0 ; dungeon_quest.c:5784      INC16 RP0
.org 0x4405
    OR R0,R1 ; dungeon_quest.c:5785      OR R0,R1
.org 0x4407
    BNE -29 ; dungeon_quest.c:5786      BNE L_638
.org 0x4409
    CALL 0x26A8 ; dungeon_quest.c:5790      CALL c_6D75736963
.org 0x440C
    CALL 0x2756 ; dungeon_quest.c:5791      CALL c_6B6579626F617264
.org 0x440F
    LD R0,[0x8F27] ; dungeon_quest.c:5792      LD R0,[c_7374617465]
.org 0x4413
    LDI R1,0x00 ; dungeon_quest.c:5793      LDI R1,0
.org 0x4416
    OR R0,R1 ; dungeon_quest.c:5794      OR R0,R1
.org 0x4418
    BNE +3 ; dungeon_quest.c:5795      BNE L_643
.org 0x441A
    CALL 0x2848 ; dungeon_quest.c:5797      CALL c_696E74726F5F616E696D6174696F6E
.org 0x441D
    LDI16 RP0,0xF410 ; dungeon_quest.c:5799      LDI16 RP0,0xF410
.org 0x4421
    LDX R0,[RP0] ; dungeon_quest.c:5800      LDX R0,[RP0]
.org 0x4423
    LDI R1,0x00 ; dungeon_quest.c:5801      LDI R1,0
.org 0x4426
    LDI R1,0x00 ; dungeon_quest.c:5802      LDI R1,0
.org 0x4429
    STXI [RP3+0],R0 ; dungeon_quest.c:5803      STXI [RP3+0],R0
.org 0x442C
    LDI16 RP0,0xF411 ; dungeon_quest.c:5804      LDI16 RP0,0xF411
.org 0x4430
    LDX R0,[RP0] ; dungeon_quest.c:5805      LDX R0,[RP0]
.org 0x4432
    LDI R1,0x00 ; dungeon_quest.c:5806      LDI R1,0
.org 0x4435
    LDI R1,0x00 ; dungeon_quest.c:5807      LDI R1,0
.org 0x4438
    STXI [RP3+1],R0 ; dungeon_quest.c:5808      STXI [RP3+1],R0
.org 0x443B
    LDXI R0,[RP3+0] ; dungeon_quest.c:5809      LDXI R0,[RP3+0]
.org 0x443E
    LDI R1,0x00 ; dungeon_quest.c:5810      LDI R1,0
.org 0x4441
    ANDI R0,0x04 ; dungeon_quest.c:5811      ANDI R0,4
.org 0x4444
    LDI R1,0x00 ; dungeon_quest.c:5812      LDI R1,0
.org 0x4447
    OR R0,R1 ; dungeon_quest.c:5813      OR R0,R1
.org 0x4449
    BEQ +27 ; dungeon_quest.c:5814      BEQ L_645
.org 0x444B
    CALL 0x1FF0 ; dungeon_quest.c:5816      CALL c_73696C656E6365
.org 0x444E
    LDI16 RP0,0xF200 ; dungeon_quest.c:5817      LDI16 RP0,0xF200
.org 0x4452
    PUSH16 RP0 ; dungeon_quest.c:5818      PUSH16 RP0
.org 0x4454
    LDI16 RP0,0x0000 ; dungeon_quest.c:5819      LDI16 RP0,0x0000
.org 0x4458
    LDI R1,0x00 ; dungeon_quest.c:5820      LDI R1,0
.org 0x445B
    POP16 RP1 ; dungeon_quest.c:5821      POP16 RP1
.org 0x445D
    STX [RP1],R0 ; dungeon_quest.c:5822      STX [RP1],R0
.org 0x445F
    LDI16 RP0,0x0000 ; dungeon_quest.c:5823      LDI16 RP0,0x0000
.org 0x4463
    JMP 0x46F3 ; dungeon_quest.c:5824      JMP L_607
.org 0x4466
    LDXI R0,[RP3+0] ; dungeon_quest.c:5827      LDXI R0,[RP3+0]
.org 0x4469
    LDI R1,0x00 ; dungeon_quest.c:5828      LDI R1,0
.org 0x446C
    ANDI R0,0x08 ; dungeon_quest.c:5829      ANDI R0,8
.org 0x446F
    LDI R1,0x00 ; dungeon_quest.c:5830      LDI R1,0
.org 0x4472
    LDI R1,0x00 ; dungeon_quest.c:5831      LDI R1,0
.org 0x4475
    LDI R1,0x00 ; dungeon_quest.c:5832      LDI R1,0
.org 0x4478
    STXI [RP3+2],R0 ; dungeon_quest.c:5833      STXI [RP3+2],R0
.org 0x447B
    LDXI R0,[RP3+0] ; dungeon_quest.c:5834      LDXI R0,[RP3+0]
.org 0x447E
    LDI R1,0x00 ; dungeon_quest.c:5835      LDI R1,0
.org 0x4481
    ANDI R0,0xF0 ; dungeon_quest.c:5836      ANDI R0,240
.org 0x4484
    LDI R1,0x00 ; dungeon_quest.c:5837      LDI R1,0
.org 0x4487
    LDI R1,0x00 ; dungeon_quest.c:5838      LDI R1,0
.org 0x448A
    LDI R1,0x00 ; dungeon_quest.c:5839      LDI R1,0
.org 0x448D
    STXI [RP3+3],R0 ; dungeon_quest.c:5840      STXI [RP3+3],R0
.org 0x4490
    LD R0,[0x8F27] ; dungeon_quest.c:5841      LD R0,[c_7374617465]
.org 0x4494
    LDI R1,0x00 ; dungeon_quest.c:5842      LDI R1,0
.org 0x4497
    LDI16 RP1,0x0001 ; dungeon_quest.c:5843      LDI16 RP1,0x0001
.org 0x449B
    CMP16 RP0,RP1 ; dungeon_quest.c:5844      CMP16 RP0,RP1
.org 0x449D
    BNE +3 ; dungeon_quest.c:5845      BNE +3
.org 0x449F
    JMP 0x4536 ; dungeon_quest.c:5846      JMP L_648
.org 0x44A2
    LD R0,[0x8F27] ; dungeon_quest.c:5847      LD R0,[c_7374617465]
.org 0x44A6
    LDI R1,0x00 ; dungeon_quest.c:5848      LDI R1,0
.org 0x44A9
    LDI16 RP1,0x0004 ; dungeon_quest.c:5849      LDI16 RP1,0x0004
.org 0x44AD
    CMP16 RP0,RP1 ; dungeon_quest.c:5850      CMP16 RP0,RP1
.org 0x44AF
    BEQ +18 ; dungeon_quest.c:5851      BEQ L_655
.org 0x44B1
    LDXI R0,[RP3+2] ; dungeon_quest.c:5853      LDXI R0,[RP3+2]
.org 0x44B4
    LDI R1,0x00 ; dungeon_quest.c:5854      LDI R1,0
.org 0x44B7
    OR R0,R1 ; dungeon_quest.c:5855      OR R0,R1
.org 0x44B9
    LDI16 RP0,0x0000 ; dungeon_quest.c:5856      LDI16 RP0,0
.org 0x44BD
    BEQ +2 ; dungeon_quest.c:5857      BEQ +2
.org 0x44BF
    INC16 RP0 ; dungeon_quest.c:5858      INC16 RP0
.org 0x44C1
    JR +4 ; dungeon_quest.c:5859      JR L_656
.org 0x44C3
    LDI16 RP0,0x0000 ; dungeon_quest.c:5861      LDI16 RP0,0
.org 0x44C7
    OR R0,R1 ; dungeon_quest.c:5863      OR R0,R1
.org 0x44C9
    BEQ +35 ; dungeon_quest.c:5864      BEQ L_653
.org 0x44CB
    LD R0,[0x8F2C] ; dungeon_quest.c:5866      LD R0,[c_70726576]
.org 0x44CF
    LDI R1,0x00 ; dungeon_quest.c:5867      LDI R1,0
.org 0x44D2
    ANDI R0,0x08 ; dungeon_quest.c:5868      ANDI R0,8
.org 0x44D5
    LDI R1,0x00 ; dungeon_quest.c:5869      LDI R1,0
.org 0x44D8
    OR R0,R1 ; dungeon_quest.c:5870      OR R0,R1
.org 0x44DA
    LDI16 RP0,0x0000 ; dungeon_quest.c:5871      LDI16 RP0,0
.org 0x44DE
    BNE +2 ; dungeon_quest.c:5872      BNE +2
.org 0x44E0
    INC16 RP0 ; dungeon_quest.c:5873      INC16 RP0
.org 0x44E2
    OR R0,R1 ; dungeon_quest.c:5874      OR R0,R1
.org 0x44E4
    LDI16 RP0,0x0000 ; dungeon_quest.c:5875      LDI16 RP0,0
.org 0x44E8
    BEQ +2 ; dungeon_quest.c:5876      BEQ +2
.org 0x44EA
    INC16 RP0 ; dungeon_quest.c:5877      INC16 RP0
.org 0x44EC
    JR +4 ; dungeon_quest.c:5878      JR L_654
.org 0x44EE
    LDI16 RP0,0x0000 ; dungeon_quest.c:5880      LDI16 RP0,0
.org 0x44F2
    OR R0,R1 ; dungeon_quest.c:5882      OR R0,R1
.org 0x44F4
    BEQ +61 ; dungeon_quest.c:5883      BEQ L_651
.org 0x44F6
    CALL 0x1FF0 ; dungeon_quest.c:5885      CALL c_73696C656E6365
.org 0x44F9
    LDI16 RP0,0x0000 ; dungeon_quest.c:5886      LDI16 RP0,0x0000
.org 0x44FD
    LDI R1,0x00 ; dungeon_quest.c:5887      LDI R1,0
.org 0x4500
    ST [0x8F23],R0 ; dungeon_quest.c:5888      ST [c_6C6576656C+0],R0
.org 0x4504
    LDI16 RP0,0x000C ; dungeon_quest.c:5889      LDI16 RP0,0x000C
.org 0x4508
    LDI R1,0x00 ; dungeon_quest.c:5890      LDI R1,0
.org 0x450B
    ST [0x8F24],R0 ; dungeon_quest.c:5891      ST [c_6870+0],R0
.org 0x450F
    LDI16 RP0,0x0000 ; dungeon_quest.c:5892      LDI16 RP0,0x0000
.org 0x4513
    LDI R1,0x00 ; dungeon_quest.c:5893      LDI R1,0
.org 0x4516
    ST [0x8F25],R0 ; dungeon_quest.c:5894      ST [c_67656D73+0],R0
.org 0x451A
    LDI16 RP0,0x0000 ; dungeon_quest.c:5895      LDI16 RP0,0x0000
.org 0x451E
    LDI R1,0x00 ; dungeon_quest.c:5896      LDI R1,0
.org 0x4521
    ST [0x8F59],R0 ; dungeon_quest.c:5897      ST [c_6B696C6C73+0],R0
.org 0x4525
    LDI16 RP0,0x0001 ; dungeon_quest.c:5898      LDI16 RP0,0x0001
.org 0x4529
    LDI R1,0x00 ; dungeon_quest.c:5899      LDI R1,0
.org 0x452C
    ST [0x8F27],R0 ; dungeon_quest.c:5900      ST [c_7374617465+0],R0
.org 0x4530
    CALL 0x22EB ; dungeon_quest.c:5901      CALL c_7365747570
.org 0x4533
    JMP 0x46D1 ; dungeon_quest.c:5905      JMP L_649
.org 0x4536
    LD R0,[0x8F2D] ; dungeon_quest.c:5907      LD R0,[c_64656C6179]
.org 0x453A
    LDI R1,0x00 ; dungeon_quest.c:5908      LDI R1,0
.org 0x453D
    OR R0,R1 ; dungeon_quest.c:5909      OR R0,R1
.org 0x453F
    BEQ +16 ; dungeon_quest.c:5910      BEQ L_659
.org 0x4541
    LD R0,[0x8F2D] ; dungeon_quest.c:5912      LD R0,[c_64656C6179]
.org 0x4545
    LDI R1,0x00 ; dungeon_quest.c:5913      LDI R1,0
.org 0x4548
    DEC16 RP0 ; dungeon_quest.c:5914      DEC16 RP0
.org 0x454A
    LDI R1,0x00 ; dungeon_quest.c:5915      LDI R1,0
.org 0x454D
    ST [0x8F2D],R0 ; dungeon_quest.c:5916      ST [c_64656C6179+0],R0
.org 0x4551
    LDXI R0,[RP3+3] ; dungeon_quest.c:5918      LDXI R0,[RP3+3]
.org 0x4554
    LDI R1,0x00 ; dungeon_quest.c:5919      LDI R1,0
.org 0x4557
    OR R0,R1 ; dungeon_quest.c:5920      OR R0,R1
.org 0x4559
    BEQ +86 ; dungeon_quest.c:5921      BEQ L_663
.org 0x455B
    LD R0,[0x8F2D] ; dungeon_quest.c:5923      LD R0,[c_64656C6179]
.org 0x455F
    LDI R1,0x00 ; dungeon_quest.c:5924      LDI R1,0
.org 0x4562
    OR R0,R1 ; dungeon_quest.c:5925      OR R0,R1
.org 0x4564
    LDI16 RP0,0x0000 ; dungeon_quest.c:5926      LDI16 RP0,0
.org 0x4568
    BNE +2 ; dungeon_quest.c:5927      BNE +2
.org 0x456A
    INC16 RP0 ; dungeon_quest.c:5928      INC16 RP0
.org 0x456C
    OR R0,R1 ; dungeon_quest.c:5929      OR R0,R1
.org 0x456E
    BNE +49 ; dungeon_quest.c:5930      BNE L_665
.org 0x4570
    LDXI R0,[RP3+3] ; dungeon_quest.c:5932      LDXI R0,[RP3+3]
.org 0x4573
    LDI R1,0x00 ; dungeon_quest.c:5933      LDI R1,0
.org 0x4576
    PUSH16 RP0 ; dungeon_quest.c:5934      PUSH16 RP0
.org 0x4578
    LD R0,[0x8F2C] ; dungeon_quest.c:5935      LD R0,[c_70726576]
.org 0x457C
    LDI R1,0x00 ; dungeon_quest.c:5936      LDI R1,0
.org 0x457F
    ANDI R0,0xF0 ; dungeon_quest.c:5937      ANDI R0,240
.org 0x4582
    LDI R1,0x00 ; dungeon_quest.c:5938      LDI R1,0
.org 0x4585
    MOV16 RP1,RP0 ; dungeon_quest.c:5939      MOV16 RP1,RP0
.org 0x4587
    POP16 RP0 ; dungeon_quest.c:5940      POP16 RP0
.org 0x4589
    CMP16 RP0,RP1 ; dungeon_quest.c:5941      CMP16 RP0,RP1
.org 0x458B
    LDI16 RP0,0x0001 ; dungeon_quest.c:5942      LDI16 RP0,1
.org 0x458F
    BNE +4 ; dungeon_quest.c:5943      BNE +4
.org 0x4591
    LDI16 RP0,0x0000 ; dungeon_quest.c:5944      LDI16 RP0,0
.org 0x4595
    OR R0,R1 ; dungeon_quest.c:5945      OR R0,R1
.org 0x4597
    LDI16 RP0,0x0000 ; dungeon_quest.c:5946      LDI16 RP0,0
.org 0x459B
    BEQ +2 ; dungeon_quest.c:5947      BEQ +2
.org 0x459D
    INC16 RP0 ; dungeon_quest.c:5948      INC16 RP0
.org 0x459F
    JR +4 ; dungeon_quest.c:5949      JR L_666
.org 0x45A1
    LDI16 RP0,0x0001 ; dungeon_quest.c:5951      LDI16 RP0,1
.org 0x45A5
    OR R0,R1 ; dungeon_quest.c:5953      OR R0,R1
.org 0x45A7
    LDI16 RP0,0x0000 ; dungeon_quest.c:5954      LDI16 RP0,0
.org 0x45AB
    BEQ +2 ; dungeon_quest.c:5955      BEQ +2
.org 0x45AD
    INC16 RP0 ; dungeon_quest.c:5956      INC16 RP0
.org 0x45AF
    JR +4 ; dungeon_quest.c:5957      JR L_664
.org 0x45B1
    LDI16 RP0,0x0000 ; dungeon_quest.c:5959      LDI16 RP0,0
.org 0x45B5
    OR R0,R1 ; dungeon_quest.c:5961      OR R0,R1
.org 0x45B7
    BEQ +27 ; dungeon_quest.c:5962      BEQ L_661
.org 0x45B9
    LDI16 RP0,0x0006 ; dungeon_quest.c:5964      LDI16 RP0,0x0006
.org 0x45BD
    LDI R1,0x00 ; dungeon_quest.c:5965      LDI R1,0
.org 0x45C0
    ST [0x8F2D],R0 ; dungeon_quest.c:5966      ST [c_64656C6179+0],R0
.org 0x45C4
    LDXI R0,[RP3+3] ; dungeon_quest.c:5967      LDXI R0,[RP3+3]
.org 0x45C7
    LDI R1,0x00 ; dungeon_quest.c:5968      LDI R1,0
.org 0x45CA
    LDI R1,0x00 ; dungeon_quest.c:5969      LDI R1,0
.org 0x45CD
    PUSH16 RP0 ; dungeon_quest.c:5970      PUSH16 RP0
.org 0x45CF
    CALL 0x3DDD ; dungeon_quest.c:5971      CALL c_6D6F7665
.org 0x45D2
    ADJSP +2 ; dungeon_quest.c:5972      ADJSP +2
.org 0x45D4
    LD R0,[0x8F27] ; dungeon_quest.c:5975      LD R0,[c_7374617465]
.org 0x45D8
    LDI R1,0x00 ; dungeon_quest.c:5976      LDI R1,0
.org 0x45DB
    LDI16 RP1,0x0001 ; dungeon_quest.c:5977      LDI16 RP1,0x0001
.org 0x45DF
    CMP16 RP0,RP1 ; dungeon_quest.c:5978      CMP16 RP0,RP1
.org 0x45E1
    BEQ +3 ; dungeon_quest.c:5979      BEQ +3
.org 0x45E3
    JMP 0x46D1 ; dungeon_quest.c:5980      JMP L_668
.org 0x45E6
    LD R0,[0x8F58] ; dungeon_quest.c:5981      LD R0,[c_696E76756C]
.org 0x45EA
    LDI R1,0x00 ; dungeon_quest.c:5982      LDI R1,0
.org 0x45ED
    OR R0,R1 ; dungeon_quest.c:5983      OR R0,R1
.org 0x45EF
    BEQ +16 ; dungeon_quest.c:5984      BEQ L_671
.org 0x45F1
    LD R0,[0x8F58] ; dungeon_quest.c:5986      LD R0,[c_696E76756C]
.org 0x45F5
    LDI R1,0x00 ; dungeon_quest.c:5987      LDI R1,0
.org 0x45F8
    DEC16 RP0 ; dungeon_quest.c:5988      DEC16 RP0
.org 0x45FA
    LDI R1,0x00 ; dungeon_quest.c:5989      LDI R1,0
.org 0x45FD
    ST [0x8F58],R0 ; dungeon_quest.c:5990      ST [c_696E76756C+0],R0
.org 0x4601
    LD R0,[0x8F55] ; dungeon_quest.c:5992      LD R0,[c_666972655F64656C6179]
.org 0x4605
    LDI R1,0x00 ; dungeon_quest.c:5993      LDI R1,0
.org 0x4608
    OR R0,R1 ; dungeon_quest.c:5994      OR R0,R1
.org 0x460A
    BEQ +16 ; dungeon_quest.c:5995      BEQ L_673
.org 0x460C
    LD R0,[0x8F55] ; dungeon_quest.c:5997      LD R0,[c_666972655F64656C6179]
.org 0x4610
    LDI R1,0x00 ; dungeon_quest.c:5998      LDI R1,0
.org 0x4613
    DEC16 RP0 ; dungeon_quest.c:5999      DEC16 RP0
.org 0x4615
    LDI R1,0x00 ; dungeon_quest.c:6000      LDI R1,0
.org 0x4618
    ST [0x8F55],R0 ; dungeon_quest.c:6001      ST [c_666972655F64656C6179+0],R0
.org 0x461C
    LD R0,[0x8F5E] ; dungeon_quest.c:6003      LD R0,[c_73706163655F646F776E]
.org 0x4620
    LDI R1,0x00 ; dungeon_quest.c:6004      LDI R1,0
.org 0x4623
    OR R0,R1 ; dungeon_quest.c:6005      OR R0,R1
.org 0x4625
    BNE +24 ; dungeon_quest.c:6006      BNE L_679
.org 0x4627
    LDXI R0,[RP3+0] ; dungeon_quest.c:6008      LDXI R0,[RP3+0]
.org 0x462A
    LDI R1,0x00 ; dungeon_quest.c:6009      LDI R1,0
.org 0x462D
    ANDI R0,0x01 ; dungeon_quest.c:6010      ANDI R0,1
.org 0x4630
    LDI R1,0x00 ; dungeon_quest.c:6011      LDI R1,0
.org 0x4633
    OR R0,R1 ; dungeon_quest.c:6012      OR R0,R1
.org 0x4635
    LDI16 RP0,0x0000 ; dungeon_quest.c:6013      LDI16 RP0,0
.org 0x4639
    BEQ +2 ; dungeon_quest.c:6014      BEQ +2
.org 0x463B
    INC16 RP0 ; dungeon_quest.c:6015      INC16 RP0
.org 0x463D
    JR +4 ; dungeon_quest.c:6016      JR L_680
.org 0x463F
    LDI16 RP0,0x0001 ; dungeon_quest.c:6018      LDI16 RP0,1
.org 0x4643
    OR R0,R1 ; dungeon_quest.c:6020      OR R0,R1
.org 0x4645
    BNE +24 ; dungeon_quest.c:6021      BNE L_677
.org 0x4647
    LDXI R0,[RP3+1] ; dungeon_quest.c:6023      LDXI R0,[RP3+1]
.org 0x464A
    LDI R1,0x00 ; dungeon_quest.c:6024      LDI R1,0
.org 0x464D
    ANDI R0,0x01 ; dungeon_quest.c:6025      ANDI R0,1
.org 0x4650
    LDI R1,0x00 ; dungeon_quest.c:6026      LDI R1,0
.org 0x4653
    OR R0,R1 ; dungeon_quest.c:6027      OR R0,R1
.org 0x4655
    LDI16 RP0,0x0000 ; dungeon_quest.c:6028      LDI16 RP0,0
.org 0x4659
    BEQ +2 ; dungeon_quest.c:6029      BEQ +2
.org 0x465B
    INC16 RP0 ; dungeon_quest.c:6030      INC16 RP0
.org 0x465D
    JR +4 ; dungeon_quest.c:6031      JR L_678
.org 0x465F
    LDI16 RP0,0x0001 ; dungeon_quest.c:6033      LDI16 RP0,1
.org 0x4663
    OR R0,R1 ; dungeon_quest.c:6035      OR R0,R1
.org 0x4665
    BEQ +3 ; dungeon_quest.c:6036      BEQ L_675
.org 0x4667
    CALL 0x3692 ; dungeon_quest.c:6038      CALL c_73686F6F74
.org 0x466A
    LD R0,[0x8F57] ; dungeon_quest.c:6040      LD R0,[c_62756C6C65745F636C6F636B]
.org 0x466E
    LDI R1,0x00 ; dungeon_quest.c:6041      LDI R1,0
.org 0x4671
    INC16 RP0 ; dungeon_quest.c:6042      INC16 RP0
.org 0x4673
    LDI R1,0x00 ; dungeon_quest.c:6043      LDI R1,0
.org 0x4676
    ST [0x8F57],R0 ; dungeon_quest.c:6044      ST [c_62756C6C65745F636C6F636B+0],R0
.org 0x467A
    LDI16 RP1,0x0002 ; dungeon_quest.c:6045      LDI16 RP1,0x0002
.org 0x467E
    CMP16 RP0,RP1 ; dungeon_quest.c:6046      CMP16 RP0,RP1
.org 0x4680
    BLT +14 ; dungeon_quest.c:6047      BLT L_681
.org 0x4682
    LDI16 RP0,0x0000 ; dungeon_quest.c:6049      LDI16 RP0,0x0000
.org 0x4686
    LDI R1,0x00 ; dungeon_quest.c:6050      LDI R1,0
.org 0x4689
    ST [0x8F57],R0 ; dungeon_quest.c:6051      ST [c_62756C6C65745F636C6F636B+0],R0
.org 0x468D
    CALL 0x37A7 ; dungeon_quest.c:6052      CALL c_62756C6C657473
.org 0x4690
    LD R0,[0x8F56] ; dungeon_quest.c:6055      LD R0,[c_656E656D795F636C6F636B]
.org 0x4694
    LDI R1,0x00 ; dungeon_quest.c:6056      LDI R1,0
.org 0x4697
    INC16 RP0 ; dungeon_quest.c:6057      INC16 RP0
.org 0x4699
    LDI R1,0x00 ; dungeon_quest.c:6058      LDI R1,0
.org 0x469C
    ST [0x8F56],R0 ; dungeon_quest.c:6059      ST [c_656E656D795F636C6F636B+0],R0
.org 0x46A0
    PUSH16 RP0 ; dungeon_quest.c:6060      PUSH16 RP0
.org 0x46A2
    LDI16 RP0,0x0012 ; dungeon_quest.c:6061      LDI16 RP0,0x0012
.org 0x46A6
    PUSH16 RP0 ; dungeon_quest.c:6062      PUSH16 RP0
.org 0x46A8
    LD R0,[0x8F23] ; dungeon_quest.c:6063      LD R0,[c_6C6576656C]
.org 0x46AC
    LDI R1,0x00 ; dungeon_quest.c:6064      LDI R1,0
.org 0x46AF
    MOV16 RP1,RP0 ; dungeon_quest.c:6065      MOV16 RP1,RP0
.org 0x46B1
    ADD16 RP0,RP0 ; dungeon_quest.c:6066      ADD16 RP0,RP0
.org 0x46B3
    ADD16 RP0,RP1 ; dungeon_quest.c:6067      ADD16 RP0,RP1
.org 0x46B5
    MOV16 RP1,RP0 ; dungeon_quest.c:6068      MOV16 RP1,RP0
.org 0x46B7
    POP16 RP0 ; dungeon_quest.c:6069      POP16 RP0
.org 0x46B9
    SUB16 RP0,RP1 ; dungeon_quest.c:6070      SUB16 RP0,RP1
.org 0x46BB
    MOV16 RP1,RP0 ; dungeon_quest.c:6071      MOV16 RP1,RP0
.org 0x46BD
    POP16 RP0 ; dungeon_quest.c:6072      POP16 RP0
.org 0x46BF
    CMP16 RP0,RP1 ; dungeon_quest.c:6073      CMP16 RP0,RP1
.org 0x46C1
    BLT +14 ; dungeon_quest.c:6074      BLT L_684
.org 0x46C3
    LDI16 RP0,0x0000 ; dungeon_quest.c:6076      LDI16 RP0,0x0000
.org 0x46C7
    LDI R1,0x00 ; dungeon_quest.c:6077      LDI R1,0
.org 0x46CA
    ST [0x8F56],R0 ; dungeon_quest.c:6078      ST [c_656E656D795F636C6F636B+0],R0
.org 0x46CE
    CALL 0x3017 ; dungeon_quest.c:6079      CALL c_656E656D696573
.org 0x46D1
    LDXI R0,[RP3+0] ; dungeon_quest.c:6086      LDXI R0,[RP3+0]
.org 0x46D4
    LDI R1,0x00 ; dungeon_quest.c:6087      LDI R1,0
.org 0x46D7
    LDI R1,0x00 ; dungeon_quest.c:6088      LDI R1,0
.org 0x46DA
    ST [0x8F2C],R0 ; dungeon_quest.c:6089      ST [c_70726576+0],R0
.org 0x46DE
    LDI16 RP0,0x0001 ; dungeon_quest.c:6093      LDI16 RP0,0x0001
.org 0x46E2
    OR R0,R1 ; dungeon_quest.c:6094      OR R0,R1
.org 0x46E4
    BEQ +3 ; dungeon_quest.c:6095      BEQ +3
.org 0x46E6
    JMP 0x43D5 ; dungeon_quest.c:6096      JMP L_626
.org 0x46E9
    LDI16 RP0,0x0000 ; dungeon_quest.c:6099      LDI16 RP0,0x0000
.org 0x46ED
    JR +4 ; dungeon_quest.c:6100      JR L_607
.org 0x46EF
    LDI16 RP0,0x0000 ; dungeon_quest.c:6102      LDI16 RP0,0
.org 0x46F3
    LDI16 RP1,0x0010 ; dungeon_quest.c:6104      LDI16 RP1,16
.org 0x46F7
    ADD16 RP3,RP1 ; dungeon_quest.c:6105      ADD16 RP3,RP1
.org 0x46F9
    RET ; dungeon_quest.c:6106      RET
.org 0x46FA
    HALT ; dungeon_quest.c:6108      HALT
.org 0x46FB
    JR -3 ; dungeon_quest.c:6109      JR __frame_fault
.org 0x46FD
    LDI16 RP2,0x0000 ; dungeon_quest.c:6112      LDI16 RP2,0
.org 0x4701
    SHR R3 ; dungeon_quest.c:6114      SHR R3
.org 0x4703
    RCR R2 ; dungeon_quest.c:6115      RCR R2
.org 0x4705
    BCC +2 ; dungeon_quest.c:6116      BCC __mul_next
.org 0x4707
    ADD16 RP2,RP0 ; dungeon_quest.c:6117      ADD16 RP2,RP0
.org 0x4709
    ADD16 RP0,RP0 ; dungeon_quest.c:6119      ADD16 RP0,RP0
.org 0x470B
    TEST R3,R3 ; dungeon_quest.c:6120      TEST R3,R3
.org 0x470D
    BNE -14 ; dungeon_quest.c:6121      BNE __mul_loop
.org 0x470F
    TEST R2,R2 ; dungeon_quest.c:6122      TEST R2,R2
.org 0x4711
    BNE -18 ; dungeon_quest.c:6123      BNE __mul_loop
.org 0x4713
    MOV16 RP0,RP2 ; dungeon_quest.c:6124      MOV16 RP0,RP2
.org 0x4715
    RET ; dungeon_quest.c:6125      RET
.org 0x4716
    PUSH16 RP3 ; dungeon_quest.c:6130      PUSH16 RP3
.org 0x4718
    LDI R7,0x00 ; dungeon_quest.c:6131      LDI R7,0
.org 0x471B
    TEST R1,R1 ; dungeon_quest.c:6132      TEST R1,R1
.org 0x471D
    BPL +9 ; dungeon_quest.c:6133      BPL __div_rhs
.org 0x471F
    NOT R0 ; dungeon_quest.c:6134      NOT R0
.org 0x4721
    NOT R1 ; dungeon_quest.c:6135      NOT R1
.org 0x4723
    INC16 RP0 ; dungeon_quest.c:6136      INC16 RP0
.org 0x4725
    LDI R7,0x03 ; dungeon_quest.c:6137      LDI R7,3
.org 0x4728
    TEST R3,R3 ; dungeon_quest.c:6139      TEST R3,R3
.org 0x472A
    BPL +16 ; dungeon_quest.c:6140      BPL __div_run
.org 0x472C
    NOT R2 ; dungeon_quest.c:6141      NOT R2
.org 0x472E
    NOT R3 ; dungeon_quest.c:6142      NOT R3
.org 0x4730
    INC16 RP1 ; dungeon_quest.c:6143      INC16 RP1
.org 0x4732
    XORI R7,0x01 ; dungeon_quest.c:6144      XORI R7,1
.org 0x4735
    JR +5 ; dungeon_quest.c:6145      JR __div_run
.org 0x4737
    PUSH16 RP3 ; dungeon_quest.c:6147      PUSH16 RP3
.org 0x4739
    LDI R7,0x00 ; dungeon_quest.c:6148      LDI R7,0
.org 0x473C
    MOV R6,R2 ; dungeon_quest.c:6150      MOV R6,R2
.org 0x473E
    OR R6,R3 ; dungeon_quest.c:6151      OR R6,R3
.org 0x4740
    BEQ +46 ; dungeon_quest.c:6152      BEQ __div_zero
.org 0x4742
    LDI R6,0x10 ; dungeon_quest.c:6153      LDI R6,16
.org 0x4745
    LDI16 RP2,0x0000 ; dungeon_quest.c:6154      LDI16 RP2,0
.org 0x4749
    ADD16 RP0,RP0 ; dungeon_quest.c:6156      ADD16 RP0,RP0
.org 0x474B
    ADC16 RP2,RP2 ; dungeon_quest.c:6157      ADC16 RP2,RP2
.org 0x474D
    CMP16 RP2,RP1 ; dungeon_quest.c:6158      CMP16 RP2,RP1
.org 0x474F
    BLO +4 ; dungeon_quest.c:6159      BLO __div_next
.org 0x4751
    SUB16 RP2,RP1 ; dungeon_quest.c:6160      SUB16 RP2,RP1
.org 0x4753
    INC16 RP0 ; dungeon_quest.c:6161      INC16 RP0
.org 0x4755
    DEC R6 ; dungeon_quest.c:6163      DEC R6
.org 0x4757
    BNE -16 ; dungeon_quest.c:6164      BNE __div_loop
.org 0x4759
    SHR R7 ; dungeon_quest.c:6165      SHR R7
.org 0x475B
    BCC +6 ; dungeon_quest.c:6166      BCC __div_sign_r
.org 0x475D
    NOT R0 ; dungeon_quest.c:6167      NOT R0
.org 0x475F
    NOT R1 ; dungeon_quest.c:6168      NOT R1
.org 0x4761
    INC16 RP0 ; dungeon_quest.c:6169      INC16 RP0
.org 0x4763
    SHR R7 ; dungeon_quest.c:6171      SHR R7
.org 0x4765
    BCC +6 ; dungeon_quest.c:6172      BCC __div_done
.org 0x4767
    NOT R4 ; dungeon_quest.c:6173      NOT R4
.org 0x4769
    NOT R5 ; dungeon_quest.c:6174      NOT R5
.org 0x476B
    INC16 RP2 ; dungeon_quest.c:6175      INC16 RP2
.org 0x476D
    POP16 RP3 ; dungeon_quest.c:6177      POP16 RP3
.org 0x476F
    RET ; dungeon_quest.c:6178      RET
.org 0x4770
    HALT ; dungeon_quest.c:6180      HALT
.org 0x4771
    JR -3 ; dungeon_quest.c:6181      JR __div_zero
.org 0x4773
    .byte 0x44,0x45,0x50,0x54,0x48,0x00
.org 0x4779
    .byte 0x48,0x50,0x00
.org 0x477C
    .byte 0x47,0x45,0x4D,0x53,0x00
.org 0x4781
    .byte 0x4B,0x45,0x59,0x00
.org 0x4785
    .byte 0x41,0x52,0x52,0x4F,0x57,0x53,0x20,0x4D,0x4F,0x56,0x45,0x20,0x20,0x53,0x50,0x41
.org 0x4795
    .byte 0x43,0x45,0x20,0x46,0x49,0x52,0x45,0x00
.org 0x479D
    .byte 0x44,0x55,0x4E,0x47,0x45,0x4F,0x4E,0x20,0x51,0x55,0x45,0x53,0x54,0x00
.org 0x47AB
    .byte 0x54,0x48,0x45,0x20,0x54,0x48,0x52,0x45,0x45,0x20,0x56,0x41,0x55,0x4C,0x54,0x53
.org 0x47BB
    .byte 0x20,0x4F,0x46,0x20,0x41,0x53,0x48,0x00
.org 0x47C3
    .byte 0x46,0x49,0x4E,0x44,0x20,0x54,0x48,0x45,0x20,0x4B,0x45,0x59,0x20,0x4F,0x4E,0x20
.org 0x47D3
    .byte 0x45,0x41,0x43,0x48,0x20,0x46,0x4C,0x4F,0x4F,0x52,0x00
.org 0x47DE
    .byte 0x53,0x50,0x41,0x43,0x45,0x20,0x54,0x4F,0x20,0x41,0x55,0x54,0x4F,0x20,0x41,0x49
.org 0x47EE
    .byte 0x4D,0x20,0x41,0x4E,0x44,0x20,0x46,0x49,0x52,0x45,0x00
.org 0x47F9
    .byte 0x47,0x45,0x4D,0x53,0x20,0x53,0x43,0x4F,0x52,0x45,0x20,0x20,0x50,0x4F,0x54,0x49
.org 0x4809
    .byte 0x4F,0x4E,0x53,0x20,0x48,0x45,0x41,0x4C,0x00
.org 0x4812
    .byte 0x50,0x52,0x45,0x53,0x53,0x20,0x45,0x4E,0x54,0x45,0x52,0x20,0x54,0x4F,0x20,0x53
.org 0x4822
    .byte 0x54,0x41,0x52,0x54,0x00
.org 0x4827
    .byte 0x54,0x48,0x45,0x20,0x56,0x41,0x55,0x4C,0x54,0x53,0x20,0x41,0x52,0x45,0x20,0x43
.org 0x4837
    .byte 0x4F,0x4E,0x51,0x55,0x45,0x52,0x45,0x44,0x00
.org 0x4840
    .byte 0x4C,0x4F,0x53,0x54,0x20,0x49,0x4E,0x20,0x54,0x48,0x45,0x20,0x44,0x41,0x52,0x4B
.org 0x4850
    .byte 0x00
.org 0x4851
    .byte 0x47,0x45,0x4D,0x53,0x20,0x46,0x4F,0x55,0x4E,0x44,0x00
.org 0x485C
    .byte 0x50,0x52,0x45,0x53,0x53,0x20,0x45,0x4E,0x54,0x45,0x52,0x20,0x54,0x4F,0x20,0x52
.org 0x486C
    .byte 0x45,0x54,0x52,0x59,0x00
.org 0x4871
    .byte 0x56,0x41,0x55,0x4C,0x54,0x20,0x43,0x4C,0x45,0x41,0x52,0x45,0x44,0x00
.org 0x487F
    .byte 0x45,0x4E,0x54,0x45,0x52,0x49,0x4E,0x47,0x20,0x44,0x45,0x50,0x54,0x48,0x00
.org 0x488E
    .byte 0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x21,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x489E
    .byte 0x11,0x11,0x11,0x11,0x11,0x11,0x12,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x48AE
    .byte 0x44,0x44,0x44,0x44,0x45,0x55,0x45,0x55,0x45,0x55,0x45,0x55,0x44,0x44,0x44,0x44
.org 0x48BE
    .byte 0x55,0x45,0x55,0x45,0x55,0x45,0x55,0x45,0x44,0x44,0x44,0x44,0x33,0x33,0x33,0x33
.org 0x48CE
    .byte 0x33,0x33,0x33,0x33,0x36,0x66,0x66,0x63,0x36,0x77,0x77,0x63,0x36,0x76,0x76,0x63
.org 0x48DE
    .byte 0x36,0x77,0x77,0x63,0x36,0x76,0x76,0x63,0x36,0x66,0x66,0x63,0x33,0x33,0x33,0x33
.org 0x48EE
    .byte 0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x19,0x11,0x11,0x11,0x99,0x91,0x11
.org 0x48FE
    .byte 0x11,0x19,0x11,0x11,0x11,0x19,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x490E
    .byte 0x11,0x11,0x11,0x11,0x11,0x1A,0xA1,0x11,0x11,0xAA,0xAA,0x11,0x11,0xAF,0xAA,0x11
.org 0x491E
    .byte 0x11,0x1A,0xA1,0x11,0x11,0x1A,0xA1,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x492E
    .byte 0x11,0x11,0x11,0x11,0x11,0x1C,0xC1,0x11,0x11,0x1C,0xC1,0x11,0x1C,0xCC,0xCC,0xC1
.org 0x493E
    .byte 0x1C,0xCC,0xCC,0xC1,0x11,0x1C,0xC1,0x11,0x11,0x1C,0xC1,0x11,0x11,0x11,0x11,0x11
.org 0x494E
    .byte 0x11,0x11,0x11,0x11,0x11,0x88,0x88,0x11,0x18,0xFF,0xFF,0x81,0x18,0xF8,0x8F,0x81
.org 0x495E
    .byte 0x18,0x88,0x88,0x81,0x11,0x88,0x88,0x11,0x11,0x81,0x18,0x11,0x11,0x11,0x11,0x11
.org 0x496E
    .byte 0x11,0x11,0x11,0x11,0x11,0x1B,0xB1,0x11,0x11,0xBB,0xBB,0x11,0x1B,0xFB,0xFB,0xB1
.org 0x497E
    .byte 0x1B,0xBB,0xBB,0xB1,0x11,0xBB,0xBB,0x11,0x1B,0x1B,0xB1,0xB1,0x11,0x11,0x11,0x11
.org 0x498E
    .byte 0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x1F,0xF1,0x11,0x11,0xFF,0xFF,0x11
.org 0x499E
    .byte 0x11,0xFF,0xFF,0x11,0x11,0x1F,0xF1,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x49AE
    .byte 0x0E,0x11,0x11,0x1F,0x11,0x11,0x11,0x1E,0x11,0x11,0x1E,0x11,0x11,0x1E,0x0E,0x11
.org 0x49BE
    .byte 0x10,0x10,0x10,0x11,0x0E,0x1E,0x11,0x11,0x11,0x11,0x11,0x1E,0x1F,0x10,0x10,0x1E
.org 0x49CE
    .byte 0x10,0x10,0x1F,0x1F,0x10,0x10,0x1E,0x10,0x10,0x10,0x0E,0x11,0x10,0x17,0x11,0x11
.org 0x49DE
    .byte 0x0F,0x11,0x11,0x11,0x1F,0x11,0x11,0x11,0x0E,0x04,0x04,0x04,0x04,0x04,0x0E,0x07
.org 0x49EE
    .byte 0x02,0x02,0x02,0x12,0x12,0x0C,0x11,0x12,0x14,0x18,0x14,0x12,0x11,0x10,0x10,0x10
.org 0x49FE
    .byte 0x10,0x10,0x10,0x1F,0x11,0x1B,0x15,0x15,0x11,0x11,0x11,0x11,0x19,0x15,0x13,0x11
.org 0x4A0E
    .byte 0x11,0x11,0x0E,0x11,0x11,0x11,0x11,0x11,0x0E,0x1E,0x11,0x11,0x1E,0x10,0x10,0x10
.org 0x4A1E
    .byte 0x0E,0x11,0x11,0x11,0x15,0x12,0x0D,0x1E,0x11,0x11,0x1E,0x14,0x12,0x11,0x0F,0x10
.org 0x4A2E
    .byte 0x10,0x0E,0x01,0x01,0x1E,0x1F,0x04,0x04,0x04,0x04,0x04,0x04,0x11,0x11,0x11,0x11
.org 0x4A3E
    .byte 0x11,0x11,0x0E,0x11,0x11,0x11,0x11,0x11,0x0A,0x04,0x11,0x11,0x11,0x15,0x15,0x1B
.org 0x4A4E
    .byte 0x11,0x11,0x11,0x0A,0x04,0x0A,0x11,0x11,0x11,0x11,0x0A,0x04,0x04,0x04,0x04,0x1F
.org 0x4A5E
    .byte 0x01,0x02,0x04,0x08,0x10,0x1F,0x0E,0x11,0x13,0x15,0x19,0x11,0x0E,0x04,0x0C,0x04
.org 0x4A6E
    .byte 0x04,0x04,0x04,0x0E,0x0E,0x11,0x01,0x02,0x04,0x08,0x1F,0x1E,0x01,0x01,0x0E,0x01
.org 0x4A7E
    .byte 0x01,0x1E,0x02,0x06,0x0A,0x12,0x1F,0x02,0x02,0x1F,0x10,0x10,0x1E,0x01,0x01,0x1E
.org 0x4A8E
    .byte 0x0E,0x10,0x10,0x1E,0x11,0x11,0x0E,0x1F,0x01,0x02,0x04,0x08,0x08,0x08,0x0E,0x11
.org 0x4A9E
    .byte 0x11,0x0E,0x11,0x11,0x0E,0x0E,0x11,0x11,0x0F,0x01,0x01,0x0E
.org 0x4AAA
    .byte 0x00,0x00,0x00,0x9A,0xB2,0x00,0x7A,0xC8,0x00,0x07,0xE1,0x00,0x9A,0x0B,0x01,0x35
.org 0x4ABA
    .byte 0x65,0x01,0x34,0x17,0x02,0x51,0xA2,0x02,0x6A,0xCA,0x02,0xE7,0x21,0x03,0x1A,0x84
.org 0x4ACA
    .byte 0x03,0xA0,0xB9,0x03,0x69,0x2E,0x04,0x7E,0xB1,0x04,0xA1,0x44,0x05,0xD3,0x94,0x05
.org 0x4ADA
    .byte 0x00,0x00,0x12,0x01,0x23,0x02,0x34,0x03,0x45,0x04,0x67,0x06,0x89,0x08,0xAB,0x0A
.org 0x4AEA
    .byte 0xCD,0x0C,0xEF,0x0E,0xCF,0x0C,0x8E,0x03,0x4F,0x02,0xAF,0x05,0xFF,0x0A,0xFF,0x0F
.org 0x4AFA
    .byte 0x03,0x00,0x06,0x08,0x05,0x00,0x08,0x0A,0x03,0x06,0x08,0x00,0x02,0x05,0x07,0x00
.org 0x4B0A
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x4B1A
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x4B2A
    .byte 0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x4D,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x4B3A
    .byte 0x2E,0x2E,0x47,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x4D,0x2E,0x23
.org 0x4B4A
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23
.org 0x4B5A
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E
.org 0x4B6A
    .byte 0x23,0x2E,0x23,0x23,0x23,0x4B,0x23,0x2E,0x23,0x23,0x2E,0x23,0x47,0x2E,0x2E,0x2E
.org 0x4B7A
    .byte 0x2E,0x23,0x2E,0x23,0x2E,0x23,0x45,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23
.org 0x4B8A
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E
.org 0x4B9A
    .byte 0x23,0x23,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x2E,0x2E
.org 0x4BAA
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23
.org 0x4BBA
    .byte 0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x4BCA
    .byte 0x48,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x4BDA
    .byte 0x2E,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x4BEA
    .byte 0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23
.org 0x4BFA
    .byte 0x2E,0x2E,0x23,0x4D,0x23,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23
.org 0x4C0A
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x48,0x2E,0x47,0x2E,0x23
.org 0x4C1A
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x4C2A
    .byte 0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x4C3A
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x2E,0x2E,0x2E
.org 0x4C4A
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x4C5A
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x23,0x23
.org 0x4C6A
    .byte 0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E
.org 0x4C7A
    .byte 0x23,0x4D,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E
.org 0x4C8A
    .byte 0x23,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x4C9A
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x4CAA
    .byte 0x2E,0x2E,0x2E,0x23,0x23,0x48,0x2E,0x2E,0x23,0x23,0x23,0x2E,0x2E,0x2E,0x23,0x23
.org 0x4CBA
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23
.org 0x4CCA
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23
.org 0x4CDA
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23
.org 0x4CEA
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x2E
.org 0x4CFA
    .byte 0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E
.org 0x4D0A
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x4D,0x23,0x2E,0x23,0x23,0x2E,0x2E
.org 0x4D1A
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23
.org 0x4D2A
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23
.org 0x4D3A
    .byte 0x23,0x47,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x4D
.org 0x4D4A
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23
.org 0x4D5A
    .byte 0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x4D6A
    .byte 0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23
.org 0x4D7A
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x23,0x4D,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E
.org 0x4D8A
    .byte 0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E
.org 0x4D9A
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23
.org 0x4DAA
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x4DBA
    .byte 0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x47,0x2E,0x2E,0x2E,0x23,0x23,0x2E,0x23,0x2E
.org 0x4DCA
    .byte 0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E
.org 0x4DDA
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23
.org 0x4DEA
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x4DFA
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E
.org 0x4E0A
    .byte 0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x4E1A
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x4E2A
    .byte 0x23,0x23,0x23,0x23,0x23,0x00
.org 0x4E30
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x4E40
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x4E50
    .byte 0x23,0x23,0x23,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E
.org 0x4E60
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E
.org 0x4E70
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23
.org 0x4E80
    .byte 0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E
.org 0x4E90
    .byte 0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23
.org 0x4EA0
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x48,0x23
.org 0x4EB0
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x45,0x23,0x23,0x2E,0x23,0x2E
.org 0x4EC0
    .byte 0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x47
.org 0x4ED0
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23
.org 0x4EE0
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23
.org 0x4EF0
    .byte 0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x4B,0x2E
.org 0x4F00
    .byte 0x2E,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E
.org 0x4F10
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x4D
.org 0x4F20
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x4F30
    .byte 0x2E,0x23,0x4D,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E
.org 0x4F40
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x2E,0x23
.org 0x4F50
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E
.org 0x4F60
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x2E,0x2E,0x2E,0x2E
.org 0x4F70
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E
.org 0x4F80
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x23,0x2E
.org 0x4F90
    .byte 0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E
.org 0x4FA0
    .byte 0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x2E,0x2E,0x23,0x23
.org 0x4FB0
    .byte 0x23,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E
.org 0x4FC0
    .byte 0x2E,0x2E,0x47,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x48,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x4FD0
    .byte 0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E
.org 0x4FE0
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E
.org 0x4FF0
    .byte 0x23,0x23,0x2E,0x23,0x23,0x2E,0x23,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E
.org 0x5000
    .byte 0x2E,0x23,0x4D,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E
.org 0x5010
    .byte 0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E
.org 0x5020
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E
.org 0x5030
    .byte 0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23
.org 0x5040
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E
.org 0x5050
    .byte 0x2E,0x4D,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23
.org 0x5060
    .byte 0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23
.org 0x5070
    .byte 0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23
.org 0x5080
    .byte 0x23,0x2E,0x23,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23
.org 0x5090
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x47,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23
.org 0x50A0
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E
.org 0x50B0
    .byte 0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23
.org 0x50C0
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x50D0
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x4D,0x2E,0x2E,0x4D,0x23,0x2E,0x2E,0x2E,0x23,0x4D,0x2E
.org 0x50E0
    .byte 0x2E,0x23,0x2E,0x2E,0x47,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x23,0x2E,0x23,0x2E
.org 0x50F0
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23
.org 0x5100
    .byte 0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23
.org 0x5110
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x48,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E
.org 0x5120
    .byte 0x2E,0x2E,0x2E,0x47,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E
.org 0x5130
    .byte 0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x5140
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x5150
    .byte 0x23,0x23,0x23,0x23,0x23,0x00
.org 0x5156
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x5166
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x5176
    .byte 0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E
.org 0x5186
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x4D,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x5196
    .byte 0x2E,0x2E,0x47,0x2E,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23
.org 0x51A6
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E
.org 0x51B6
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x2E,0x23,0x4D,0x48,0x2E,0x2E
.org 0x51C6
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E
.org 0x51D6
    .byte 0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x23,0x2E,0x23,0x23
.org 0x51E6
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23
.org 0x51F6
    .byte 0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x4D,0x2E,0x23,0x23
.org 0x5206
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x5216
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x5226
    .byte 0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23
.org 0x5236
    .byte 0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E
.org 0x5246
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x5256
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x47,0x2E,0x23,0x2E,0x2E
.org 0x5266
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23
.org 0x5276
    .byte 0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E
.org 0x5286
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x2E
.org 0x5296
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x52A6
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x23,0x2E
.org 0x52B6
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23
.org 0x52C6
    .byte 0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23
.org 0x52D6
    .byte 0x23,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x52E6
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x47,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x47,0x2E,0x23
.org 0x52F6
    .byte 0x2E,0x2E,0x45,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23
.org 0x5306
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E
.org 0x5316
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x5326
    .byte 0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23
.org 0x5336
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x23,0x2E,0x23,0x23,0x23,0x2E
.org 0x5346
    .byte 0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x48,0x23,0x2E,0x23,0x2E,0x23,0x23
.org 0x5356
    .byte 0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x2E,0x2E
.org 0x5366
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23
.org 0x5376
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23
.org 0x5386
    .byte 0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E
.org 0x5396
    .byte 0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x4D
.org 0x53A6
    .byte 0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23
.org 0x53B6
    .byte 0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x4D,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E
.org 0x53C6
    .byte 0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x2E
.org 0x53D6
    .byte 0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x2E,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x53E6
    .byte 0x23,0x23,0x23,0x23,0x23,0x2E,0x2E,0x48,0x23,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23
.org 0x53F6
    .byte 0x4D,0x23,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x47,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E
.org 0x5406
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x23,0x2E,0x23,0x2E
.org 0x5416
    .byte 0x23,0x2E,0x2E,0x2E,0x23,0x2E,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x2E,0x23,0x23
.org 0x5426
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x4D,0x23,0x2E,0x23,0x23,0x23,0x2E,0x23,0x23
.org 0x5436
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E,0x4B,0x2E,0x2E,0x23
.org 0x5446
    .byte 0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x2E,0x23,0x2E,0x2E
.org 0x5456
    .byte 0x2E,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x5466
    .byte 0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23,0x23
.org 0x5476
    .byte 0x23,0x23,0x23,0x23,0x23,0x00
.org 0x547C
    .byte 0x00,0x00,0x09,0x00,0x00,0x06,0x00,0x00,0x04,0x00,0x80,0x02,0x00,0x80,0x01,0x00
.org 0x548C
    .byte 0xC0,0x00
.org 0x548E
    .byte 0x00,0x00,0x00,0x4D,0x59,0x00,0x9D,0x5E,0x00,0x3D,0x64,0x00,0x33,0x6A,0x00,0x83
.org 0x549E
    .byte 0x70,0x00,0x34,0x77,0x00,0x4B,0x7E,0x00,0xCD,0x85,0x00,0xC2,0x8D,0x00,0x30,0x96
.org 0x54AE
    .byte 0x00,0x1E,0x9F,0x00,0x94,0xA8,0x00,0x9A,0xB2,0x00,0x39,0xBD,0x00,0x7A,0xC8,0x00
.org 0x54BE
    .byte 0x65,0xD4,0x00,0x07,0xE1,0x00,0x68,0xEE,0x00,0x95,0xFC,0x00,0x9A,0x0B,0x01,0x84
.org 0x54CE
    .byte 0x1B,0x01,0x60,0x2C,0x01,0x3C,0x3E,0x01,0x28,0x51,0x01,0x35,0x65,0x01,0x72,0x7A
.org 0x54DE
    .byte 0x01,0xF3,0x90,0x01,0xCB,0xA8,0x01,0x0D,0xC2,0x01,0xD0,0xDC,0x01,0x2A,0xF9,0x01
.org 0x54EE
    .byte 0x34,0x17,0x02,0x08,0x37,0x02,0xBF,0x58,0x02,0x78,0x7C,0x02,0x51,0xA2,0x02,0x6A
.org 0x54FE
    .byte 0xCA,0x02,0xE5,0xF4,0x02,0xE7,0x21,0x03,0x96,0x51,0x03,0x1A,0x84,0x03,0xA0,0xB9
.org 0x550E
    .byte 0x03,0x55,0xF2,0x03,0x69,0x2E,0x04,0x0F,0x6E,0x04,0x7E,0xB1,0x04,0xF0,0xF8,0x04
.org 0x551E
    .byte 0xA1,0x44,0x05,0xD3,0x94,0x05
.org 0x5524
    .byte 0x22,0x00,0x25,0x27,0x29,0x27,0x25,0x22,0x1E,0x00,0x22,0x23,0x25,0x23,0x22,0x1E
.org 0x5534
    .byte 0x22,0x25,0x2A,0x00,0x29,0x25,0x22,0x00,0x20,0x22,0x25,0x29,0x27,0x25,0x20,0x00
.org 0x5544
    .byte 0x27,0x29,0x2A,0x2E,0x2C,0x2A,0x29,0x27,0x23,0x27,0x2C,0x00,0x2A,0x27,0x23,0x00
.org 0x5554
    .byte 0x22,0x26,0x29,0x2E,0x2C,0x29,0x26,0x22,0x27,0x00,0x22,0x1E,0x1B,0x00,0x00,0x00
.org 0x5564
    .byte 0x03,0x00,0x0F,0x00,0x03,0x00,0x0F,0x00,0x00,0x00,0x0B,0x00,0x00,0x00,0x0B,0x00
.org 0x5574
    .byte 0x06,0x00,0x12,0x00,0x06,0x00,0x12,0x00,0x01,0x00,0x0D,0x00,0x01,0x00,0x0D,0x00
.org 0x5584
    .byte 0x03,0x00,0x0F,0x00,0x03,0x00,0x0F,0x00,0x08,0x00,0x14,0x00,0x08,0x00,0x14,0x00
.org 0x5594
    .byte 0x00,0x00,0x0A,0x00,0x00,0x00,0x0A,0x00,0x03,0x00,0x0F,0x00,0x03,0x00,0x0F,0x00
.org 0x55A4
    .byte 0x0F,0x12,0x16,0x12,0x0F,0x12,0x16,0x12,0x0B,0x0F,0x12,0x0F,0x0B,0x0F,0x12,0x0F
.org 0x55B4
    .byte 0x12,0x16,0x19,0x16,0x12,0x16,0x19,0x16,0x0D,0x11,0x14,0x11,0x0D,0x11,0x14,0x11
.org 0x55C4
    .byte 0x0F,0x12,0x16,0x12,0x0F,0x12,0x16,0x12,0x14,0x17,0x1B,0x17,0x14,0x17,0x1B,0x17
.org 0x55D4
    .byte 0x0A,0x0E,0x11,0x0E,0x0A,0x0E,0x11,0x0E,0x0F,0x12,0x16,0x12,0x0F,0x12,0x16,0x12
.org 0x55E4
    .byte 0x12,0x00,0x00,0x00,0x16,0x00,0x00,0x00,0x0F,0x00,0x00,0x00,0x12,0x00,0x00,0x00
.org 0x55F4
    .byte 0x16,0x00,0x00,0x00,0x19,0x00,0x00,0x00,0x11,0x00,0x00,0x00,0x14,0x00,0x00,0x00
.org 0x5604
    .byte 0x12,0x00,0x00,0x00,0x16,0x00,0x00,0x00,0x17,0x00,0x00,0x00,0x1B,0x00,0x00,0x00
.org 0x5614
    .byte 0x0E,0x00,0x00,0x00,0x11,0x00,0x00,0x00,0x12,0x00,0x00,0x00,0x16,0x00,0x00,0x00
.org 0x5624
    .byte 0x16,0x00,0x00,0x00,0x1B,0x00,0x00,0x00,0x12,0x00,0x00,0x00,0x17,0x00,0x00,0x00
.org 0x5634
    .byte 0x19,0x00,0x00,0x00,0x1E,0x00,0x00,0x00,0x14,0x00,0x00,0x00,0x19,0x00,0x00,0x00
.org 0x5644
    .byte 0x16,0x00,0x00,0x00,0x1B,0x00,0x00,0x00,0x1B,0x00,0x00,0x00,0x20,0x00,0x00,0x00
.org 0x5654
    .byte 0x11,0x00,0x00,0x00,0x16,0x00,0x00,0x00,0x16,0x00,0x00,0x00,0x1B,0x00,0x00,0x00
.org 0x5664
    .byte 0x22,0x26,0x29,0x2E,0x29,0x2E,0x30,0x2E,0x2E,0x00,0x00,0x00,0x16,0x16,0x1D,0x22
.org 0x5674
    .byte 0x1D,0x22,0x24,0x22,0x22,0x00,0x00,0x00,0x0F,0x00,0x16,0x00,0x11,0x00,0x16,0x00
.org 0x5684
    .byte 0x0F,0x00,0x00,0x00,0x1A,0x1D,0x22,0x26,0x22,0x26,0x29,0x26,0x26,0x00,0x00,0x00
