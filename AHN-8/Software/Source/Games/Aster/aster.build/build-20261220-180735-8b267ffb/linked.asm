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
    LDI16 RP2,0x0470 ; LDI16 RP2,1136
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
    CALL 0x2DC7 ; CALL 11719
.org 0x1063
    JMP 0x0208 ; JMP 0x0208
.org 0x1066
    LDI16 RP0,0x8010 ; aster.c:132      LDI16 RP0,c_617274
.org 0x106A
    LDI16 RP1,0x30A2 ; aster.c:133      LDI16 RP1,init_0
.org 0x106E
    LDI16 RP2,0x0280 ; aster.c:134      LDI16 RP2,640
.org 0x1072
    PUSH16 RP3 ; aster.c:135      PUSH16 RP3
.org 0x1074
    LDX R6,[RP1] ; aster.c:137      LDX R6,[RP1]
.org 0x1076
    STX [RP0],R6 ; aster.c:138      STX [RP0],R6
.org 0x1078
    INC16 RP0 ; aster.c:139      INC16 RP0
.org 0x107A
    INC16 RP1 ; aster.c:140      INC16 RP1
.org 0x107C
    DEC16 RP2 ; aster.c:141      DEC16 RP2
.org 0x107E
    BNE -12 ; aster.c:142      BNE L_1
.org 0x1080
    POP16 RP3 ; aster.c:143      POP16 RP3
.org 0x1082
    LDI16 RP0,0x8290 ; aster.c:145      LDI16 RP0,c_666F6E745F726F7773
.org 0x1086
    LDI16 RP1,0x3322 ; aster.c:146      LDI16 RP1,init_1
.org 0x108A
    LDI16 RP2,0x00FC ; aster.c:147      LDI16 RP2,252
.org 0x108E
    PUSH16 RP3 ; aster.c:148      PUSH16 RP3
.org 0x1090
    LDX R6,[RP1] ; aster.c:150      LDX R6,[RP1]
.org 0x1092
    STX [RP0],R6 ; aster.c:151      STX [RP0],R6
.org 0x1094
    INC16 RP0 ; aster.c:152      INC16 RP0
.org 0x1096
    INC16 RP1 ; aster.c:153      INC16 RP1
.org 0x1098
    DEC16 RP2 ; aster.c:154      DEC16 RP2
.org 0x109A
    BNE -12 ; aster.c:155      BNE L_2
.org 0x109C
    POP16 RP3 ; aster.c:156      POP16 RP3
.org 0x109E
    LDI16 RP0,0x838C ; aster.c:158      LDI16 RP0,c_70616C6574746573
.org 0x10A2
    LDI16 RP1,0x341E ; aster.c:159      LDI16 RP1,init_2
.org 0x10A6
    LDI16 RP2,0x0060 ; aster.c:160      LDI16 RP2,96
.org 0x10AA
    PUSH16 RP3 ; aster.c:161      PUSH16 RP3
.org 0x10AC
    LDX R6,[RP1] ; aster.c:163      LDX R6,[RP1]
.org 0x10AE
    STX [RP0],R6 ; aster.c:164      STX [RP0],R6
.org 0x10B0
    INC16 RP0 ; aster.c:165      INC16 RP0
.org 0x10B2
    INC16 RP1 ; aster.c:166      INC16 RP1
.org 0x10B4
    DEC16 RP2 ; aster.c:167      DEC16 RP2
.org 0x10B6
    BNE -12 ; aster.c:168      BNE L_3
.org 0x10B8
    POP16 RP3 ; aster.c:169      POP16 RP3
.org 0x10BA
    LDI16 RP0,0x83EC ; aster.c:171      LDI16 RP0,c_6E6F746573
.org 0x10BE
    LDI16 RP1,0x347E ; aster.c:172      LDI16 RP1,init_3
.org 0x10C2
    LDI16 RP2,0x0030 ; aster.c:173      LDI16 RP2,48
.org 0x10C6
    PUSH16 RP3 ; aster.c:174      PUSH16 RP3
.org 0x10C8
    LDX R6,[RP1] ; aster.c:176      LDX R6,[RP1]
.org 0x10CA
    STX [RP0],R6 ; aster.c:177      STX [RP0],R6
.org 0x10CC
    INC16 RP0 ; aster.c:178      INC16 RP0
.org 0x10CE
    INC16 RP1 ; aster.c:179      INC16 RP1
.org 0x10D0
    DEC16 RP2 ; aster.c:180      DEC16 RP2
.org 0x10D2
    BNE -12 ; aster.c:181      BNE L_4
.org 0x10D4
    POP16 RP3 ; aster.c:182      POP16 RP3
.org 0x10D6
    LDI16 RP0,0x841C ; aster.c:184      LDI16 RP0,c_6D656C6F6479
.org 0x10DA
    LDI16 RP1,0x34AE ; aster.c:185      LDI16 RP1,init_4
.org 0x10DE
    LDI16 RP2,0x0020 ; aster.c:186      LDI16 RP2,32
.org 0x10E2
    PUSH16 RP3 ; aster.c:187      PUSH16 RP3
.org 0x10E4
    LDX R6,[RP1] ; aster.c:189      LDX R6,[RP1]
.org 0x10E6
    STX [RP0],R6 ; aster.c:190      STX [RP0],R6
.org 0x10E8
    INC16 RP0 ; aster.c:191      INC16 RP0
.org 0x10EA
    INC16 RP1 ; aster.c:192      INC16 RP1
.org 0x10EC
    DEC16 RP2 ; aster.c:193      DEC16 RP2
.org 0x10EE
    BNE -12 ; aster.c:194      BNE L_5
.org 0x10F0
    POP16 RP3 ; aster.c:195      POP16 RP3
.org 0x10F2
    LDI16 RP0,0x843C ; aster.c:197      LDI16 RP0,c_62617373
.org 0x10F6
    LDI16 RP1,0x34CE ; aster.c:198      LDI16 RP1,init_5
.org 0x10FA
    LDI16 RP2,0x0010 ; aster.c:199      LDI16 RP2,16
.org 0x10FE
    PUSH16 RP3 ; aster.c:200      PUSH16 RP3
.org 0x1100
    LDX R6,[RP1] ; aster.c:202      LDX R6,[RP1]
.org 0x1102
    STX [RP0],R6 ; aster.c:203      STX [RP0],R6
.org 0x1104
    INC16 RP0 ; aster.c:204      INC16 RP0
.org 0x1106
    INC16 RP1 ; aster.c:205      INC16 RP1
.org 0x1108
    DEC16 RP2 ; aster.c:206      DEC16 RP2
.org 0x110A
    BNE -12 ; aster.c:207      BNE L_6
.org 0x110C
    POP16 RP3 ; aster.c:208      POP16 RP3
.org 0x110E
    LDI16 RP0,0x0012 ; aster.c:210      LDI16 RP0,0x0012
.org 0x1112
    LDI R1,0x00 ; aster.c:211      LDI R1,0
.org 0x1115
    ST [0x846A],R0 ; aster.c:212      ST [c_70697431+0],R0
.org 0x1119
    LDI16 RP0,0x000F ; aster.c:213      LDI16 RP0,0x000F
.org 0x111D
    LDI R1,0x00 ; aster.c:214      LDI R1,0
.org 0x1120
    ST [0x846B],R0 ; aster.c:215      ST [c_70697431+1],R0
.org 0x1124
    LDI16 RP0,0x0014 ; aster.c:216      LDI16 RP0,0x0014
.org 0x1128
    LDI R1,0x00 ; aster.c:217      LDI R1,0
.org 0x112B
    ST [0x846C],R0 ; aster.c:218      ST [c_70697431+2],R0
.org 0x112F
    LDI16 RP0,0x0028 ; aster.c:220      LDI16 RP0,0x0028
.org 0x1133
    LDI R1,0x00 ; aster.c:221      LDI R1,0
.org 0x1136
    ST [0x846D],R0 ; aster.c:222      ST [c_70697432+0],R0
.org 0x113A
    LDI16 RP0,0x0023 ; aster.c:223      LDI16 RP0,0x0023
.org 0x113E
    LDI R1,0x00 ; aster.c:224      LDI R1,0
.org 0x1141
    ST [0x846E],R0 ; aster.c:225      ST [c_70697432+1],R0
.org 0x1145
    LDI16 RP0,0x0027 ; aster.c:226      LDI16 RP0,0x0027
.org 0x1149
    LDI R1,0x00 ; aster.c:227      LDI R1,0
.org 0x114C
    ST [0x846F],R0 ; aster.c:228      ST [c_70697432+2],R0
.org 0x1150
    LDI16 RP0,0x000A ; aster.c:230      LDI16 RP0,0x000A
.org 0x1154
    LDI R1,0x00 ; aster.c:231      LDI R1,0
.org 0x1157
    ST [0x8470],R0 ; aster.c:232      ST [c_706C6174666F726D31+0],R0
.org 0x115B
    LDI16 RP0,0x0009 ; aster.c:233      LDI16 RP0,0x0009
.org 0x115F
    LDI R1,0x00 ; aster.c:234      LDI R1,0
.org 0x1162
    ST [0x8471],R0 ; aster.c:235      ST [c_706C6174666F726D31+1],R0
.org 0x1166
    LDI16 RP0,0x000A ; aster.c:236      LDI16 RP0,0x000A
.org 0x116A
    LDI R1,0x00 ; aster.c:237      LDI R1,0
.org 0x116D
    ST [0x8472],R0 ; aster.c:238      ST [c_706C6174666F726D31+2],R0
.org 0x1171
    LDI16 RP0,0x001D ; aster.c:240      LDI16 RP0,0x001D
.org 0x1175
    LDI R1,0x00 ; aster.c:241      LDI R1,0
.org 0x1178
    ST [0x8473],R0 ; aster.c:242      ST [c_706C6174666F726D32+0],R0
.org 0x117C
    LDI16 RP0,0x0019 ; aster.c:243      LDI16 RP0,0x0019
.org 0x1180
    LDI R1,0x00 ; aster.c:244      LDI R1,0
.org 0x1183
    ST [0x8474],R0 ; aster.c:245      ST [c_706C6174666F726D32+1],R0
.org 0x1187
    LDI16 RP0,0x001D ; aster.c:246      LDI16 RP0,0x001D
.org 0x118B
    LDI R1,0x00 ; aster.c:247      LDI R1,0
.org 0x118E
    ST [0x8475],R0 ; aster.c:248      ST [c_706C6174666F726D32+2],R0
.org 0x1192
    LDI16 RP0,0x8476 ; aster.c:250      LDI16 RP0,c_67656D5F636F6C756D6E
.org 0x1196
    LDI16 RP1,0x34DE ; aster.c:251      LDI16 RP1,init_6
.org 0x119A
    LDI16 RP2,0x0005 ; aster.c:252      LDI16 RP2,5
.org 0x119E
    PUSH16 RP3 ; aster.c:253      PUSH16 RP3
.org 0x11A0
    LDX R6,[RP1] ; aster.c:255      LDX R6,[RP1]
.org 0x11A2
    STX [RP0],R6 ; aster.c:256      STX [RP0],R6
.org 0x11A4
    INC16 RP0 ; aster.c:257      INC16 RP0
.org 0x11A6
    INC16 RP1 ; aster.c:258      INC16 RP1
.org 0x11A8
    DEC16 RP2 ; aster.c:259      DEC16 RP2
.org 0x11AA
    BNE -12 ; aster.c:260      BNE L_7
.org 0x11AC
    POP16 RP3 ; aster.c:261      POP16 RP3
.org 0x11AE
    LDI16 RP0,0x847B ; aster.c:263      LDI16 RP0,c_67656D5F79
.org 0x11B2
    LDI16 RP1,0x34E3 ; aster.c:264      LDI16 RP1,init_7
.org 0x11B6
    LDI16 RP2,0x0005 ; aster.c:265      LDI16 RP2,5
.org 0x11BA
    PUSH16 RP3 ; aster.c:266      PUSH16 RP3
.org 0x11BC
    LDX R6,[RP1] ; aster.c:268      LDX R6,[RP1]
.org 0x11BE
    STX [RP0],R6 ; aster.c:269      STX [RP0],R6
.org 0x11C0
    INC16 RP0 ; aster.c:270      INC16 RP0
.org 0x11C2
    INC16 RP1 ; aster.c:271      INC16 RP1
.org 0x11C4
    DEC16 RP2 ; aster.c:272      DEC16 RP2
.org 0x11C6
    BNE -12 ; aster.c:273      BNE L_8
.org 0x11C8
    POP16 RP3 ; aster.c:274      POP16 RP3
.org 0x11CA
    RET ; aster.c:275      RET
.org 0x11CB
    LDI16 RP1,0x0008 ; aster.c:279      LDI16 RP1,8
.org 0x11CF
    SUB16 RP3,RP1 ; aster.c:280      SUB16 RP3,RP1
.org 0x11D1
    LDI16 RP1,0xA000 ; aster.c:281      LDI16 RP1,0xA000
.org 0x11D5
    CMP16 RP3,RP1 ; aster.c:282      CMP16 RP3,RP1
.org 0x11D7
    BHS +3 ; aster.c:283      BHS +3
.org 0x11D9
    JMP 0x3003 ; aster.c:284      JMP __frame_fault
.org 0x11DC
    LDS16 RP0,[SP+2] ; aster.c:285      LDS16 RP0,[SP+2]
.org 0x11DF
    STXI16 [RP3+0],RP0 ; aster.c:286      STXI16 [RP3+0],RP0
.org 0x11E2
    LDI16 RP0,0xF104 ; aster.c:288      LDI16 RP0,0xF104
.org 0x11E6
    PUSH16 RP0 ; aster.c:289      PUSH16 RP0
.org 0x11E8
    LDXI16 RP0,[RP3+0] ; aster.c:290      LDXI16 RP0,[RP3+0]
.org 0x11EB
    LDI R1,0x00 ; aster.c:291      LDI R1,0
.org 0x11EE
    LDI R1,0x00 ; aster.c:292      LDI R1,0
.org 0x11F1
    POP16 RP1 ; aster.c:293      POP16 RP1
.org 0x11F3
    STX [RP1],R0 ; aster.c:294      STX [RP1],R0
.org 0x11F5
    LDI16 RP0,0xF105 ; aster.c:295      LDI16 RP0,0xF105
.org 0x11F9
    PUSH16 RP0 ; aster.c:296      PUSH16 RP0
.org 0x11FB
    LDXI16 RP0,[RP3+0] ; aster.c:297      LDXI16 RP0,[RP3+0]
.org 0x11FE
    MOV R0,R1 ; aster.c:298      MOV R0,R1
.org 0x1200
    LDI R1,0x00 ; aster.c:299      LDI R1,0
.org 0x1203
    LDI R1,0x00 ; aster.c:300      LDI R1,0
.org 0x1206
    LDI R1,0x00 ; aster.c:301      LDI R1,0
.org 0x1209
    POP16 RP1 ; aster.c:302      POP16 RP1
.org 0x120B
    STX [RP1],R0 ; aster.c:303      STX [RP1],R0
.org 0x120D
    LDI16 RP0,0x0000 ; aster.c:305      LDI16 RP0,0
.org 0x1211
    LDI16 RP1,0x0008 ; aster.c:307      LDI16 RP1,8
.org 0x1215
    ADD16 RP3,RP1 ; aster.c:308      ADD16 RP3,RP1
.org 0x1217
    RET ; aster.c:309      RET
.org 0x1218
    LDI16 RP1,0x0008 ; aster.c:313      LDI16 RP1,8
.org 0x121C
    SUB16 RP3,RP1 ; aster.c:314      SUB16 RP3,RP1
.org 0x121E
    LDI16 RP1,0xA000 ; aster.c:315      LDI16 RP1,0xA000
.org 0x1222
    CMP16 RP3,RP1 ; aster.c:316      CMP16 RP3,RP1
.org 0x1224
    BHS +3 ; aster.c:317      BHS +3
.org 0x1226
    JMP 0x3003 ; aster.c:318      JMP __frame_fault
.org 0x1229
    LDS16 RP0,[SP+2] ; aster.c:319      LDS16 RP0,[SP+2]
.org 0x122C
    STXI [RP3+0],R0 ; aster.c:320      STXI [RP3+0],R0
.org 0x122F
    LDI16 RP0,0xF106 ; aster.c:322      LDI16 RP0,0xF106
.org 0x1233
    PUSH16 RP0 ; aster.c:323      PUSH16 RP0
.org 0x1235
    LDXI R0,[RP3+0] ; aster.c:324      LDXI R0,[RP3+0]
.org 0x1238
    LDI R1,0x00 ; aster.c:325      LDI R1,0
.org 0x123B
    LDI R1,0x00 ; aster.c:326      LDI R1,0
.org 0x123E
    POP16 RP1 ; aster.c:327      POP16 RP1
.org 0x1240
    STX [RP1],R0 ; aster.c:328      STX [RP1],R0
.org 0x1242
    LDI16 RP0,0xF106 ; aster.c:329      LDI16 RP0,0xF106
.org 0x1246
    PUSH16 RP0 ; aster.c:330      PUSH16 RP0
.org 0x1248
    LDI16 RP0,0x0000 ; aster.c:331      LDI16 RP0,0x0000
.org 0x124C
    LDI R1,0x00 ; aster.c:332      LDI R1,0
.org 0x124F
    POP16 RP1 ; aster.c:333      POP16 RP1
.org 0x1251
    STX [RP1],R0 ; aster.c:334      STX [RP1],R0
.org 0x1253
    LDI16 RP0,0x0000 ; aster.c:336      LDI16 RP0,0
.org 0x1257
    LDI16 RP1,0x0008 ; aster.c:338      LDI16 RP1,8
.org 0x125B
    ADD16 RP3,RP1 ; aster.c:339      ADD16 RP3,RP1
.org 0x125D
    RET ; aster.c:340      RET
.org 0x125E
    LDI16 RP1,0x0008 ; aster.c:344      LDI16 RP1,8
.org 0x1262
    SUB16 RP3,RP1 ; aster.c:345      SUB16 RP3,RP1
.org 0x1264
    LDI16 RP1,0xA000 ; aster.c:346      LDI16 RP1,0xA000
.org 0x1268
    CMP16 RP3,RP1 ; aster.c:347      CMP16 RP3,RP1
.org 0x126A
    BHS +3 ; aster.c:348      BHS +3
.org 0x126C
    JMP 0x3003 ; aster.c:349      JMP __frame_fault
.org 0x126F
    LDS16 RP0,[SP+2] ; aster.c:350      LDS16 RP0,[SP+2]
.org 0x1272
    STXI [RP3+0],R0 ; aster.c:351      STXI [RP3+0],R0
.org 0x1275
    LDXI R0,[RP3+0] ; aster.c:354      LDXI R0,[RP3+0]
.org 0x1278
    LDI R1,0x00 ; aster.c:355      LDI R1,0
.org 0x127B
    LDI16 RP1,0x0041 ; aster.c:356      LDI16 RP1,0x0041
.org 0x127F
    CMP16 RP0,RP1 ; aster.c:357      CMP16 RP0,RP1
.org 0x1281
    BLT +34 ; aster.c:358      BLT L_20
.org 0x1283
    LDXI R0,[RP3+0] ; aster.c:360      LDXI R0,[RP3+0]
.org 0x1286
    LDI R1,0x00 ; aster.c:361      LDI R1,0
.org 0x1289
    LDI16 RP1,0x005A ; aster.c:362      LDI16 RP1,0x005A
.org 0x128D
    CMP16 RP0,RP1 ; aster.c:363      CMP16 RP0,RP1
.org 0x128F
    LDI16 RP0,0x0001 ; aster.c:364      LDI16 RP0,1
.org 0x1293
    BLE +4 ; aster.c:365      BLE +4
.org 0x1295
    LDI16 RP0,0x0000 ; aster.c:366      LDI16 RP0,0
.org 0x1299
    OR R0,R1 ; aster.c:367      OR R0,R1
.org 0x129B
    LDI16 RP0,0x0000 ; aster.c:368      LDI16 RP0,0
.org 0x129F
    BEQ +2 ; aster.c:369      BEQ +2
.org 0x12A1
    INC16 RP0 ; aster.c:370      INC16 RP0
.org 0x12A3
    JR +4 ; aster.c:371      JR L_21
.org 0x12A5
    LDI16 RP0,0x0000 ; aster.c:373      LDI16 RP0,0
.org 0x12A9
    OR R0,R1 ; aster.c:375      OR R0,R1
.org 0x12AB
    BEQ +26 ; aster.c:376      BEQ L_18
.org 0x12AD
    LDI16 RP0,0x0020 ; aster.c:378      LDI16 RP0,0x0020
.org 0x12B1
    LDXI R2,[RP3+0] ; aster.c:379      LDXI R2,[RP3+0]
.org 0x12B4
    LDI R3,0x00 ; aster.c:380      LDI R3,0
.org 0x12B7
    ADD16 RP0,RP1 ; aster.c:381      ADD16 RP0,RP1
.org 0x12B9
    LDI16 RP1,0x0041 ; aster.c:382      LDI16 RP1,0x0041
.org 0x12BD
    SUB16 RP0,RP1 ; aster.c:383      SUB16 RP0,RP1
.org 0x12BF
    LDI R1,0x00 ; aster.c:384      LDI R1,0
.org 0x12C2
    LDI R1,0x00 ; aster.c:385      LDI R1,0
.org 0x12C5
    JR +95 ; aster.c:386      JR L_15
.org 0x12C7
    LDXI R0,[RP3+0] ; aster.c:389      LDXI R0,[RP3+0]
.org 0x12CA
    LDI R1,0x00 ; aster.c:390      LDI R1,0
.org 0x12CD
    LDI16 RP1,0x0030 ; aster.c:391      LDI16 RP1,0x0030
.org 0x12D1
    CMP16 RP0,RP1 ; aster.c:392      CMP16 RP0,RP1
.org 0x12D3
    BLT +34 ; aster.c:393      BLT L_24
.org 0x12D5
    LDXI R0,[RP3+0] ; aster.c:395      LDXI R0,[RP3+0]
.org 0x12D8
    LDI R1,0x00 ; aster.c:396      LDI R1,0
.org 0x12DB
    LDI16 RP1,0x0039 ; aster.c:397      LDI16 RP1,0x0039
.org 0x12DF
    CMP16 RP0,RP1 ; aster.c:398      CMP16 RP0,RP1
.org 0x12E1
    LDI16 RP0,0x0001 ; aster.c:399      LDI16 RP0,1
.org 0x12E5
    BLE +4 ; aster.c:400      BLE +4
.org 0x12E7
    LDI16 RP0,0x0000 ; aster.c:401      LDI16 RP0,0
.org 0x12EB
    OR R0,R1 ; aster.c:402      OR R0,R1
.org 0x12ED
    LDI16 RP0,0x0000 ; aster.c:403      LDI16 RP0,0
.org 0x12F1
    BEQ +2 ; aster.c:404      BEQ +2
.org 0x12F3
    INC16 RP0 ; aster.c:405      INC16 RP0
.org 0x12F5
    JR +4 ; aster.c:406      JR L_25
.org 0x12F7
    LDI16 RP0,0x0000 ; aster.c:408      LDI16 RP0,0
.org 0x12FB
    OR R0,R1 ; aster.c:410      OR R0,R1
.org 0x12FD
    BEQ +26 ; aster.c:411      BEQ L_22
.org 0x12FF
    LDI16 RP0,0x003A ; aster.c:413      LDI16 RP0,0x003A
.org 0x1303
    LDXI R2,[RP3+0] ; aster.c:414      LDXI R2,[RP3+0]
.org 0x1306
    LDI R3,0x00 ; aster.c:415      LDI R3,0
.org 0x1309
    ADD16 RP0,RP1 ; aster.c:416      ADD16 RP0,RP1
.org 0x130B
    LDI16 RP1,0x0030 ; aster.c:417      LDI16 RP1,0x0030
.org 0x130F
    SUB16 RP0,RP1 ; aster.c:418      SUB16 RP0,RP1
.org 0x1311
    LDI R1,0x00 ; aster.c:419      LDI R1,0
.org 0x1314
    LDI R1,0x00 ; aster.c:420      LDI R1,0
.org 0x1317
    JR +13 ; aster.c:421      JR L_15
.org 0x1319
    LDI16 RP0,0x0000 ; aster.c:424      LDI16 RP0,0x0000
.org 0x131D
    LDI R1,0x00 ; aster.c:425      LDI R1,0
.org 0x1320
    JR +4 ; aster.c:426      JR L_15
.org 0x1322
    LDI16 RP0,0x0000 ; aster.c:428      LDI16 RP0,0
.org 0x1326
    LDI16 RP1,0x0008 ; aster.c:430      LDI16 RP1,8
.org 0x132A
    ADD16 RP3,RP1 ; aster.c:431      ADD16 RP3,RP1
.org 0x132C
    RET ; aster.c:432      RET
.org 0x132D
    LDI16 RP1,0x0008 ; aster.c:436      LDI16 RP1,8
.org 0x1331
    SUB16 RP3,RP1 ; aster.c:437      SUB16 RP3,RP1
.org 0x1333
    LDI16 RP1,0xA000 ; aster.c:438      LDI16 RP1,0xA000
.org 0x1337
    CMP16 RP3,RP1 ; aster.c:439      CMP16 RP3,RP1
.org 0x1339
    BHS +3 ; aster.c:440      BHS +3
.org 0x133B
    JMP 0x3003 ; aster.c:441      JMP __frame_fault
.org 0x133E
    LDS16 RP0,[SP+6] ; aster.c:442      LDS16 RP0,[SP+6]
.org 0x1341
    STXI [RP3+0],R0 ; aster.c:443      STXI [RP3+0],R0
.org 0x1344
    LDS16 RP0,[SP+4] ; aster.c:444      LDS16 RP0,[SP+4]
.org 0x1347
    STXI [RP3+1],R0 ; aster.c:445      STXI [RP3+1],R0
.org 0x134A
    LDS16 RP0,[SP+2] ; aster.c:446      LDS16 RP0,[SP+2]
.org 0x134D
    STXI16 [RP3+2],RP0 ; aster.c:447      STXI16 [RP3+2],RP0
.org 0x1350
    LDI16 RP0,0xD600 ; aster.c:450      LDI16 RP0,0xD600
.org 0x1354
    PUSH16 RP0 ; aster.c:451      PUSH16 RP0
.org 0x1356
    LDXI R0,[RP3+1] ; aster.c:452      LDXI R0,[RP3+1]
.org 0x1359
    LDI R1,0x00 ; aster.c:453      LDI R1,0
.org 0x135C
    LDI R2,0x07 ; aster.c:454      LDI R2,7
.org 0x135F
    SHL R0 ; aster.c:456      SHL R0
.org 0x1361
    RCL R1 ; aster.c:457      RCL R1
.org 0x1363
    DEC R2 ; aster.c:458      DEC R2
.org 0x1365
    BNE -8 ; aster.c:459      BNE L_29
.org 0x1367
    MOV16 RP1,RP0 ; aster.c:460      MOV16 RP1,RP0
.org 0x1369
    POP16 RP0 ; aster.c:461      POP16 RP0
.org 0x136B
    ADD16 RP0,RP1 ; aster.c:462      ADD16 RP0,RP1
.org 0x136D
    PUSH16 RP0 ; aster.c:463      PUSH16 RP0
.org 0x136F
    LDXI R0,[RP3+0] ; aster.c:464      LDXI R0,[RP3+0]
.org 0x1372
    LDI R1,0x00 ; aster.c:465      LDI R1,0
.org 0x1375
    SHL R0 ; aster.c:466      SHL R0
.org 0x1377
    RCL R1 ; aster.c:467      RCL R1
.org 0x1379
    MOV16 RP1,RP0 ; aster.c:468      MOV16 RP1,RP0
.org 0x137B
    POP16 RP0 ; aster.c:469      POP16 RP0
.org 0x137D
    ADD16 RP0,RP1 ; aster.c:470      ADD16 RP0,RP1
.org 0x137F
    PUSH16 RP0 ; aster.c:471      PUSH16 RP0
.org 0x1381
    CALL 0x11CB ; aster.c:472      CALL c_61646472657373
.org 0x1384
    ADJSP +2 ; aster.c:473      ADJSP +2
.org 0x1386
    LDXI16 RP0,[RP3+2] ; aster.c:476      LDXI16 RP0,[RP3+2]
.org 0x1389
    LDX R0,[RP0] ; aster.c:477      LDX R0,[RP0]
.org 0x138B
    LDI R1,0x00 ; aster.c:478      LDI R1,0
.org 0x138E
    OR R0,R1 ; aster.c:479      OR R0,R1
.org 0x1390
    BEQ +41 ; aster.c:480      BEQ L_33
.org 0x1392
    LDXI16 RP0,[RP3+2] ; aster.c:482      LDXI16 RP0,[RP3+2]
.org 0x1395
    LDX R0,[RP0] ; aster.c:483      LDX R0,[RP0]
.org 0x1397
    LDI R1,0x00 ; aster.c:484      LDI R1,0
.org 0x139A
    LDI R1,0x00 ; aster.c:485      LDI R1,0
.org 0x139D
    LDI R1,0x00 ; aster.c:486      LDI R1,0
.org 0x13A0
    PUSH16 RP0 ; aster.c:487      PUSH16 RP0
.org 0x13A2
    CALL 0x125E ; aster.c:488      CALL c_676C797068
.org 0x13A5
    ADJSP +2 ; aster.c:489      ADJSP +2
.org 0x13A7
    LDI R1,0x00 ; aster.c:490      LDI R1,0
.org 0x13AA
    PUSH16 RP0 ; aster.c:491      PUSH16 RP0
.org 0x13AC
    CALL 0x1218 ; aster.c:492      CALL c_74696C65
.org 0x13AF
    ADJSP +2 ; aster.c:493      ADJSP +2
.org 0x13B1
    LDXI16 RP0,[RP3+2] ; aster.c:494      LDXI16 RP0,[RP3+2]
.org 0x13B4
    INC16 RP0 ; aster.c:495      INC16 RP0
.org 0x13B6
    STXI16 [RP3+2],RP0 ; aster.c:496      STXI16 [RP3+2],RP0
.org 0x13B9
    JR -53 ; aster.c:499      JR L_31
.org 0x13BB
    LDI16 RP0,0x0000 ; aster.c:503      LDI16 RP0,0
.org 0x13BF
    LDI16 RP1,0x0008 ; aster.c:505      LDI16 RP1,8
.org 0x13C3
    ADD16 RP3,RP1 ; aster.c:506      ADD16 RP3,RP1
.org 0x13C5
    RET ; aster.c:507      RET
.org 0x13C6
    LDI16 RP1,0x0008 ; aster.c:511      LDI16 RP1,8
.org 0x13CA
    SUB16 RP3,RP1 ; aster.c:512      SUB16 RP3,RP1
.org 0x13CC
    LDI16 RP1,0xA000 ; aster.c:513      LDI16 RP1,0xA000
.org 0x13D0
    CMP16 RP3,RP1 ; aster.c:514      CMP16 RP3,RP1
.org 0x13D2
    BHS +3 ; aster.c:515      BHS +3
.org 0x13D4
    JMP 0x3003 ; aster.c:516      JMP __frame_fault
.org 0x13D7
    LDS16 RP0,[SP+12] ; aster.c:517      LDS16 RP0,[SP+12]
.org 0x13DA
    STXI [RP3+0],R0 ; aster.c:518      STXI [RP3+0],R0
.org 0x13DD
    LDS16 RP0,[SP+10] ; aster.c:519      LDS16 RP0,[SP+10]
.org 0x13E0
    STXI16 [RP3+1],RP0 ; aster.c:520      STXI16 [RP3+1],RP0
.org 0x13E3
    LDS16 RP0,[SP+8] ; aster.c:521      LDS16 RP0,[SP+8]
.org 0x13E6
    STXI16 [RP3+3],RP0 ; aster.c:522      STXI16 [RP3+3],RP0
.org 0x13E9
    LDS16 RP0,[SP+6] ; aster.c:523      LDS16 RP0,[SP+6]
.org 0x13EC
    STXI [RP3+5],R0 ; aster.c:524      STXI [RP3+5],R0
.org 0x13EF
    LDS16 RP0,[SP+4] ; aster.c:525      LDS16 RP0,[SP+4]
.org 0x13F2
    STXI [RP3+6],R0 ; aster.c:526      STXI [RP3+6],R0
.org 0x13F5
    LDS16 RP0,[SP+2] ; aster.c:527      LDS16 RP0,[SP+2]
.org 0x13F8
    STXI [RP3+7],R0 ; aster.c:528      STXI [RP3+7],R0
.org 0x13FB
    LDI16 RP0,0xF600 ; aster.c:531      LDI16 RP0,0xF600
.org 0x13FF
    PUSH16 RP0 ; aster.c:532      PUSH16 RP0
.org 0x1401
    LDXI R0,[RP3+0] ; aster.c:533      LDXI R0,[RP3+0]
.org 0x1404
    LDI R1,0x00 ; aster.c:534      LDI R1,0
.org 0x1407
    SHL R0 ; aster.c:535      SHL R0
.org 0x1409
    RCL R1 ; aster.c:536      RCL R1
.org 0x140B
    SHL R0 ; aster.c:537      SHL R0
.org 0x140D
    RCL R1 ; aster.c:538      RCL R1
.org 0x140F
    SHL R0 ; aster.c:539      SHL R0
.org 0x1411
    RCL R1 ; aster.c:540      RCL R1
.org 0x1413
    MOV16 RP1,RP0 ; aster.c:541      MOV16 RP1,RP0
.org 0x1415
    POP16 RP0 ; aster.c:542      POP16 RP0
.org 0x1417
    ADD16 RP0,RP1 ; aster.c:543      ADD16 RP0,RP1
.org 0x1419
    PUSH16 RP0 ; aster.c:544      PUSH16 RP0
.org 0x141B
    CALL 0x11CB ; aster.c:545      CALL c_61646472657373
.org 0x141E
    ADJSP +2 ; aster.c:546      ADJSP +2
.org 0x1420
    LDI16 RP0,0xF106 ; aster.c:548      LDI16 RP0,0xF106
.org 0x1424
    PUSH16 RP0 ; aster.c:549      PUSH16 RP0
.org 0x1426
    LDXI16 RP0,[RP3+1] ; aster.c:550      LDXI16 RP0,[RP3+1]
.org 0x1429
    LDI R1,0x00 ; aster.c:551      LDI R1,0
.org 0x142C
    LDI R1,0x00 ; aster.c:552      LDI R1,0
.org 0x142F
    POP16 RP1 ; aster.c:553      POP16 RP1
.org 0x1431
    STX [RP1],R0 ; aster.c:554      STX [RP1],R0
.org 0x1433
    LDI16 RP0,0xF106 ; aster.c:555      LDI16 RP0,0xF106
.org 0x1437
    PUSH16 RP0 ; aster.c:556      PUSH16 RP0
.org 0x1439
    LDXI16 RP0,[RP3+1] ; aster.c:557      LDXI16 RP0,[RP3+1]
.org 0x143C
    MOV R0,R1 ; aster.c:558      MOV R0,R1
.org 0x143E
    LDI R1,0x00 ; aster.c:559      LDI R1,0
.org 0x1441
    LDI R1,0x00 ; aster.c:560      LDI R1,0
.org 0x1444
    LDI R1,0x00 ; aster.c:561      LDI R1,0
.org 0x1447
    POP16 RP1 ; aster.c:562      POP16 RP1
.org 0x1449
    STX [RP1],R0 ; aster.c:563      STX [RP1],R0
.org 0x144B
    LDI16 RP0,0xF106 ; aster.c:565      LDI16 RP0,0xF106
.org 0x144F
    PUSH16 RP0 ; aster.c:566      PUSH16 RP0
.org 0x1451
    LDXI16 RP0,[RP3+3] ; aster.c:567      LDXI16 RP0,[RP3+3]
.org 0x1454
    LDI R1,0x00 ; aster.c:568      LDI R1,0
.org 0x1457
    LDI R1,0x00 ; aster.c:569      LDI R1,0
.org 0x145A
    POP16 RP1 ; aster.c:570      POP16 RP1
.org 0x145C
    STX [RP1],R0 ; aster.c:571      STX [RP1],R0
.org 0x145E
    LDI16 RP0,0xF106 ; aster.c:572      LDI16 RP0,0xF106
.org 0x1462
    PUSH16 RP0 ; aster.c:573      PUSH16 RP0
.org 0x1464
    LDXI16 RP0,[RP3+3] ; aster.c:574      LDXI16 RP0,[RP3+3]
.org 0x1467
    MOV R0,R1 ; aster.c:575      MOV R0,R1
.org 0x1469
    LDI R1,0x00 ; aster.c:576      LDI R1,0
.org 0x146C
    LDI R1,0x00 ; aster.c:577      LDI R1,0
.org 0x146F
    LDI R1,0x00 ; aster.c:578      LDI R1,0
.org 0x1472
    POP16 RP1 ; aster.c:579      POP16 RP1
.org 0x1474
    STX [RP1],R0 ; aster.c:580      STX [RP1],R0
.org 0x1476
    LDI16 RP0,0xF106 ; aster.c:582      LDI16 RP0,0xF106
.org 0x147A
    PUSH16 RP0 ; aster.c:583      PUSH16 RP0
.org 0x147C
    LDXI R0,[RP3+5] ; aster.c:584      LDXI R0,[RP3+5]
.org 0x147F
    LDI R1,0x00 ; aster.c:585      LDI R1,0
.org 0x1482
    LDI R1,0x00 ; aster.c:586      LDI R1,0
.org 0x1485
    POP16 RP1 ; aster.c:587      POP16 RP1
.org 0x1487
    STX [RP1],R0 ; aster.c:588      STX [RP1],R0
.org 0x1489
    LDI16 RP0,0xF106 ; aster.c:589      LDI16 RP0,0xF106
.org 0x148D
    PUSH16 RP0 ; aster.c:590      PUSH16 RP0
.org 0x148F
    LDXI R0,[RP3+7] ; aster.c:591      LDXI R0,[RP3+7]
.org 0x1492
    LDI R1,0x00 ; aster.c:592      LDI R1,0
.org 0x1495
    LDI R1,0x00 ; aster.c:593      LDI R1,0
.org 0x1498
    POP16 RP1 ; aster.c:594      POP16 RP1
.org 0x149A
    STX [RP1],R0 ; aster.c:595      STX [RP1],R0
.org 0x149C
    LDI16 RP0,0xF106 ; aster.c:596      LDI16 RP0,0xF106
.org 0x14A0
    PUSH16 RP0 ; aster.c:597      PUSH16 RP0
.org 0x14A2
    LDXI R0,[RP3+6] ; aster.c:598      LDXI R0,[RP3+6]
.org 0x14A5
    LDI R1,0x00 ; aster.c:599      LDI R1,0
.org 0x14A8
    LDI R1,0x00 ; aster.c:600      LDI R1,0
.org 0x14AB
    POP16 RP1 ; aster.c:601      POP16 RP1
.org 0x14AD
    STX [RP1],R0 ; aster.c:602      STX [RP1],R0
.org 0x14AF
    LDI16 RP0,0xF106 ; aster.c:603      LDI16 RP0,0xF106
.org 0x14B3
    PUSH16 RP0 ; aster.c:604      PUSH16 RP0
.org 0x14B5
    LDI16 RP0,0x0000 ; aster.c:605      LDI16 RP0,0x0000
.org 0x14B9
    LDI R1,0x00 ; aster.c:606      LDI R1,0
.org 0x14BC
    POP16 RP1 ; aster.c:607      POP16 RP1
.org 0x14BE
    STX [RP1],R0 ; aster.c:608      STX [RP1],R0
.org 0x14C0
    LDI16 RP0,0x0000 ; aster.c:610      LDI16 RP0,0
.org 0x14C4
    LDI16 RP1,0x0008 ; aster.c:612      LDI16 RP1,8
.org 0x14C8
    ADD16 RP3,RP1 ; aster.c:613      ADD16 RP3,RP1
.org 0x14CA
    RET ; aster.c:614      RET
.org 0x14CB
    LDI16 RP1,0x0008 ; aster.c:618      LDI16 RP1,8
.org 0x14CF
    SUB16 RP3,RP1 ; aster.c:619      SUB16 RP3,RP1
.org 0x14D1
    LDI16 RP1,0xA000 ; aster.c:620      LDI16 RP1,0xA000
.org 0x14D5
    CMP16 RP3,RP1 ; aster.c:621      CMP16 RP3,RP1
.org 0x14D7
    BHS +3 ; aster.c:622      BHS +3
.org 0x14D9
    JMP 0x3003 ; aster.c:623      JMP __frame_fault
.org 0x14DC
    LDI16 RP0,0xF600 ; aster.c:627      LDI16 RP0,0xF600
.org 0x14E0
    PUSH16 RP0 ; aster.c:628      PUSH16 RP0
.org 0x14E2
    CALL 0x11CB ; aster.c:629      CALL c_61646472657373
.org 0x14E5
    ADJSP +2 ; aster.c:630      ADJSP +2
.org 0x14E7
    LDI16 RP0,0x0000 ; aster.c:632      LDI16 RP0,0x0000
.org 0x14EB
    STXI16 [RP3+0],RP0 ; aster.c:633      STXI16 [RP3+0],RP0
.org 0x14EE
    LDXI16 RP0,[RP3+0] ; aster.c:635      LDXI16 RP0,[RP3+0]
.org 0x14F1
    LDI16 RP1,0x0200 ; aster.c:636      LDI16 RP1,0x0200
.org 0x14F5
    CMP16 RP0,RP1 ; aster.c:637      CMP16 RP0,RP1
.org 0x14F7
    BHS +27 ; aster.c:638      BHS L_45
.org 0x14F9
    LDI16 RP0,0xF106 ; aster.c:640      LDI16 RP0,0xF106
.org 0x14FD
    PUSH16 RP0 ; aster.c:641      PUSH16 RP0
.org 0x14FF
    LDI16 RP0,0x0000 ; aster.c:642      LDI16 RP0,0x0000
.org 0x1503
    LDI R1,0x00 ; aster.c:643      LDI R1,0
.org 0x1506
    POP16 RP1 ; aster.c:644      POP16 RP1
.org 0x1508
    STX [RP1],R0 ; aster.c:645      STX [RP1],R0
.org 0x150A
    LDXI16 RP0,[RP3+0] ; aster.c:647      LDXI16 RP0,[RP3+0]
.org 0x150D
    INC16 RP0 ; aster.c:648      INC16 RP0
.org 0x150F
    STXI16 [RP3+0],RP0 ; aster.c:649      STXI16 [RP3+0],RP0
.org 0x1512
    JR -38 ; aster.c:650      JR L_43
.org 0x1514
    LDI16 RP0,0x0000 ; aster.c:654      LDI16 RP0,0
.org 0x1518
    LDI16 RP1,0x0008 ; aster.c:656      LDI16 RP1,8
.org 0x151C
    ADD16 RP3,RP1 ; aster.c:657      ADD16 RP3,RP1
.org 0x151E
    RET ; aster.c:658      RET
.org 0x151F
    LDI16 RP1,0x0008 ; aster.c:662      LDI16 RP1,8
.org 0x1523
    SUB16 RP3,RP1 ; aster.c:663      SUB16 RP3,RP1
.org 0x1525
    LDI16 RP1,0xA000 ; aster.c:664      LDI16 RP1,0xA000
.org 0x1529
    CMP16 RP3,RP1 ; aster.c:665      CMP16 RP3,RP1
.org 0x152B
    BHS +3 ; aster.c:666      BHS +3
.org 0x152D
    JMP 0x3003 ; aster.c:667      JMP __frame_fault
.org 0x1530
    LDI16 RP0,0x9600 ; aster.c:676      LDI16 RP0,0x9600
.org 0x1534
    PUSH16 RP0 ; aster.c:677      PUSH16 RP0
.org 0x1536
    CALL 0x11CB ; aster.c:678      CALL c_61646472657373
.org 0x1539
    ADJSP +2 ; aster.c:679      ADJSP +2
.org 0x153B
    LDI16 RP0,0x0000 ; aster.c:681      LDI16 RP0,0x0000
.org 0x153F
    STXI16 [RP3+0],RP0 ; aster.c:682      STXI16 [RP3+0],RP0
.org 0x1542
    LDXI16 RP0,[RP3+0] ; aster.c:684      LDXI16 RP0,[RP3+0]
.org 0x1545
    LDI16 RP1,0x0280 ; aster.c:685      LDI16 RP1,0x0280
.org 0x1549
    CMP16 RP0,RP1 ; aster.c:686      CMP16 RP0,RP1
.org 0x154B
    BHS +37 ; aster.c:687      BHS L_58
.org 0x154D
    LDI16 RP0,0xF106 ; aster.c:689      LDI16 RP0,0xF106
.org 0x1551
    PUSH16 RP0 ; aster.c:690      PUSH16 RP0
.org 0x1553
    LDI16 RP0,0x8010 ; aster.c:691      LDI16 RP0,c_617274
.org 0x1557
    LDXI16 RP1,[RP3+0] ; aster.c:692      LDXI16 RP1,[RP3+0]
.org 0x155A
    ADD16 RP0,RP1 ; aster.c:693      ADD16 RP0,RP1
.org 0x155C
    LDX R0,[RP0] ; aster.c:694      LDX R0,[RP0]
.org 0x155E
    LDI R1,0x00 ; aster.c:695      LDI R1,0
.org 0x1561
    LDI R1,0x00 ; aster.c:696      LDI R1,0
.org 0x1564
    POP16 RP1 ; aster.c:697      POP16 RP1
.org 0x1566
    STX [RP1],R0 ; aster.c:698      STX [RP1],R0
.org 0x1568
    LDXI16 RP0,[RP3+0] ; aster.c:700      LDXI16 RP0,[RP3+0]
.org 0x156B
    INC16 RP0 ; aster.c:701      INC16 RP0
.org 0x156D
    STXI16 [RP3+0],RP0 ; aster.c:702      STXI16 [RP3+0],RP0
.org 0x1570
    JR -48 ; aster.c:703      JR L_56
.org 0x1572
    LDI16 RP0,0x9A00 ; aster.c:707      LDI16 RP0,0x9A00
.org 0x1576
    PUSH16 RP0 ; aster.c:708      PUSH16 RP0
.org 0x1578
    CALL 0x11CB ; aster.c:709      CALL c_61646472657373
.org 0x157B
    ADJSP +2 ; aster.c:710      ADJSP +2
.org 0x157D
    LDI16 RP0,0x0000 ; aster.c:712      LDI16 RP0,0x0000
.org 0x1581
    STXI16 [RP3+0],RP0 ; aster.c:713      STXI16 [RP3+0],RP0
.org 0x1584
    LDI16 RP0,0x0000 ; aster.c:715      LDI16 RP0,0x0000
.org 0x1588
    LDI R1,0x00 ; aster.c:716      LDI R1,0
.org 0x158B
    STXI [RP3+2],R0 ; aster.c:717      STXI [RP3+2],R0
.org 0x158E
    LDXI R0,[RP3+2] ; aster.c:719      LDXI R0,[RP3+2]
.org 0x1591
    LDI R1,0x00 ; aster.c:720      LDI R1,0
.org 0x1594
    LDI16 RP1,0x0024 ; aster.c:721      LDI16 RP1,0x0024
.org 0x1598
    CMP16 RP0,RP1 ; aster.c:722      CMP16 RP0,RP1
.org 0x159A
    BLT +3 ; aster.c:723      BLT +3
.org 0x159C
    JMP 0x16CA ; aster.c:724      JMP L_62
.org 0x159F
    LDI16 RP0,0x0000 ; aster.c:726      LDI16 RP0,0x0000
.org 0x15A3
    LDI R1,0x00 ; aster.c:727      LDI R1,0
.org 0x15A6
    STXI [RP3+3],R0 ; aster.c:728      STXI [RP3+3],R0
.org 0x15A9
    LDXI R0,[RP3+3] ; aster.c:730      LDXI R0,[RP3+3]
.org 0x15AC
    LDI R1,0x00 ; aster.c:731      LDI R1,0
.org 0x15AF
    LDI16 RP1,0x0008 ; aster.c:732      LDI16 RP1,0x0008
.org 0x15B3
    CMP16 RP0,RP1 ; aster.c:733      CMP16 RP0,RP1
.org 0x15B5
    BLT +3 ; aster.c:734      BLT +3
.org 0x15B7
    JMP 0x16B9 ; aster.c:735      JMP L_67
.org 0x15BA
    LDI16 RP0,0x0000 ; aster.c:737      LDI16 RP0,0x0000
.org 0x15BE
    LDI R1,0x00 ; aster.c:738      LDI R1,0
.org 0x15C1
    STXI [RP3+4],R0 ; aster.c:739      STXI [RP3+4],R0
.org 0x15C4
    LDXI R0,[RP3+3] ; aster.c:740      LDXI R0,[RP3+3]
.org 0x15C7
    LDI R1,0x00 ; aster.c:741      LDI R1,0
.org 0x15CA
    LDI16 RP1,0x0007 ; aster.c:742      LDI16 RP1,0x0007
.org 0x15CE
    CMP16 RP0,RP1 ; aster.c:743      CMP16 RP0,RP1
.org 0x15D0
    BGE +35 ; aster.c:744      BGE L_69
.org 0x15D2
    LDI16 RP0,0x8290 ; aster.c:746      LDI16 RP0,c_666F6E745F726F7773
.org 0x15D6
    PUSH16 RP0 ; aster.c:747      PUSH16 RP0
.org 0x15D8
    LDXI16 RP0,[RP3+0] ; aster.c:748      LDXI16 RP0,[RP3+0]
.org 0x15DB
    MOV16 RP2,RP0 ; aster.c:749      MOV16 RP2,RP0
.org 0x15DD
    INC16 RP0 ; aster.c:750      INC16 RP0
.org 0x15DF
    STXI16 [RP3+0],RP0 ; aster.c:751      STXI16 [RP3+0],RP0
.org 0x15E2
    MOV16 RP0,RP2 ; aster.c:752      MOV16 RP0,RP2
.org 0x15E4
    MOV16 RP1,RP0 ; aster.c:753      MOV16 RP1,RP0
.org 0x15E6
    POP16 RP0 ; aster.c:754      POP16 RP0
.org 0x15E8
    ADD16 RP0,RP1 ; aster.c:755      ADD16 RP0,RP1
.org 0x15EA
    LDX R0,[RP0] ; aster.c:756      LDX R0,[RP0]
.org 0x15EC
    LDI R1,0x00 ; aster.c:757      LDI R1,0
.org 0x15EF
    LDI R1,0x00 ; aster.c:758      LDI R1,0
.org 0x15F2
    STXI [RP3+4],R0 ; aster.c:759      STXI [RP3+4],R0
.org 0x15F5
    LDXI R0,[RP3+4] ; aster.c:762      LDXI R0,[RP3+4]
.org 0x15F8
    LDI R1,0x00 ; aster.c:763      LDI R1,0
.org 0x15FB
    SHL R0 ; aster.c:764      SHL R0
.org 0x15FD
    RCL R1 ; aster.c:765      RCL R1
.org 0x15FF
    SHL R0 ; aster.c:766      SHL R0
.org 0x1601
    RCL R1 ; aster.c:767      RCL R1
.org 0x1603
    LDI R1,0x00 ; aster.c:768      LDI R1,0
.org 0x1606
    LDI R1,0x00 ; aster.c:769      LDI R1,0
.org 0x1609
    STXI [RP3+4],R0 ; aster.c:770      STXI [RP3+4],R0
.org 0x160C
    LDI16 RP0,0x0000 ; aster.c:772      LDI16 RP0,0x0000
.org 0x1610
    LDI R1,0x00 ; aster.c:773      LDI R1,0
.org 0x1613
    STXI [RP3+5],R0 ; aster.c:774      STXI [RP3+5],R0
.org 0x1616
    LDXI R0,[RP3+5] ; aster.c:776      LDXI R0,[RP3+5]
.org 0x1619
    LDI R1,0x00 ; aster.c:777      LDI R1,0
.org 0x161C
    LDI16 RP1,0x0004 ; aster.c:778      LDI16 RP1,0x0004
.org 0x1620
    CMP16 RP0,RP1 ; aster.c:779      CMP16 RP0,RP1
.org 0x1622
    BLT +3 ; aster.c:780      BLT +3
.org 0x1624
    JMP 0x16A8 ; aster.c:781      JMP L_74
.org 0x1627
    LDI16 RP0,0x0000 ; aster.c:783      LDI16 RP0,0x0000
.org 0x162B
    LDI R1,0x00 ; aster.c:784      LDI R1,0
.org 0x162E
    STXI [RP3+6],R0 ; aster.c:785      STXI [RP3+6],R0
.org 0x1631
    LDXI R0,[RP3+4] ; aster.c:787      LDXI R0,[RP3+4]
.org 0x1634
    LDI R1,0x00 ; aster.c:788      LDI R1,0
.org 0x1637
    ANDI R0,0x80 ; aster.c:789      ANDI R0,128
.org 0x163A
    LDI R1,0x00 ; aster.c:790      LDI R1,0
.org 0x163D
    OR R0,R1 ; aster.c:791      OR R0,R1
.org 0x163F
    BEQ +10 ; aster.c:792      BEQ L_76
.org 0x1641
    LDI16 RP0,0x00F0 ; aster.c:794      LDI16 RP0,0x00F0
.org 0x1645
    LDI R1,0x00 ; aster.c:795      LDI R1,0
.org 0x1648
    STXI [RP3+6],R0 ; aster.c:796      STXI [RP3+6],R0
.org 0x164B
    LDXI R0,[RP3+4] ; aster.c:799      LDXI R0,[RP3+4]
.org 0x164E
    LDI R1,0x00 ; aster.c:800      LDI R1,0
.org 0x1651
    ANDI R0,0x40 ; aster.c:801      ANDI R0,64
.org 0x1654
    LDI R1,0x00 ; aster.c:802      LDI R1,0
.org 0x1657
    OR R0,R1 ; aster.c:803      OR R0,R1
.org 0x1659
    BEQ +18 ; aster.c:804      BEQ L_78
.org 0x165B
    LDXI R0,[RP3+6] ; aster.c:806      LDXI R0,[RP3+6]
.org 0x165E
    LDI R1,0x00 ; aster.c:807      LDI R1,0
.org 0x1661
    ORI R0,0x0F ; aster.c:808      ORI R0,15
.org 0x1664
    LDI R1,0x00 ; aster.c:809      LDI R1,0
.org 0x1667
    LDI R1,0x00 ; aster.c:810      LDI R1,0
.org 0x166A
    STXI [RP3+6],R0 ; aster.c:811      STXI [RP3+6],R0
.org 0x166D
    LDI16 RP0,0xF106 ; aster.c:814      LDI16 RP0,0xF106
.org 0x1671
    PUSH16 RP0 ; aster.c:815      PUSH16 RP0
.org 0x1673
    LDXI R0,[RP3+6] ; aster.c:816      LDXI R0,[RP3+6]
.org 0x1676
    LDI R1,0x00 ; aster.c:817      LDI R1,0
.org 0x1679
    LDI R1,0x00 ; aster.c:818      LDI R1,0
.org 0x167C
    POP16 RP1 ; aster.c:819      POP16 RP1
.org 0x167E
    STX [RP1],R0 ; aster.c:820      STX [RP1],R0
.org 0x1680
    LDXI R0,[RP3+4] ; aster.c:821      LDXI R0,[RP3+4]
.org 0x1683
    LDI R1,0x00 ; aster.c:822      LDI R1,0
.org 0x1686
    SHL R0 ; aster.c:823      SHL R0
.org 0x1688
    RCL R1 ; aster.c:824      RCL R1
.org 0x168A
    SHL R0 ; aster.c:825      SHL R0
.org 0x168C
    RCL R1 ; aster.c:826      RCL R1
.org 0x168E
    LDI R1,0x00 ; aster.c:827      LDI R1,0
.org 0x1691
    LDI R1,0x00 ; aster.c:828      LDI R1,0
.org 0x1694
    STXI [RP3+4],R0 ; aster.c:829      STXI [RP3+4],R0
.org 0x1697
    LDXI R0,[RP3+5] ; aster.c:833      LDXI R0,[RP3+5]
.org 0x169A
    LDI R1,0x00 ; aster.c:834      LDI R1,0
.org 0x169D
    INC16 RP0 ; aster.c:835      INC16 RP0
.org 0x169F
    LDI R1,0x00 ; aster.c:836      LDI R1,0
.org 0x16A2
    STXI [RP3+5],R0 ; aster.c:837      STXI [RP3+5],R0
.org 0x16A5
    JMP 0x1616 ; aster.c:838      JMP L_72
.org 0x16A8
    LDXI R0,[RP3+3] ; aster.c:844      LDXI R0,[RP3+3]
.org 0x16AB
    LDI R1,0x00 ; aster.c:845      LDI R1,0
.org 0x16AE
    INC16 RP0 ; aster.c:846      INC16 RP0
.org 0x16B0
    LDI R1,0x00 ; aster.c:847      LDI R1,0
.org 0x16B3
    STXI [RP3+3],R0 ; aster.c:848      STXI [RP3+3],R0
.org 0x16B6
    JMP 0x15A9 ; aster.c:849      JMP L_65
.org 0x16B9
    LDXI R0,[RP3+2] ; aster.c:855      LDXI R0,[RP3+2]
.org 0x16BC
    LDI R1,0x00 ; aster.c:856      LDI R1,0
.org 0x16BF
    INC16 RP0 ; aster.c:857      INC16 RP0
.org 0x16C1
    LDI R1,0x00 ; aster.c:858      LDI R1,0
.org 0x16C4
    STXI [RP3+2],R0 ; aster.c:859      STXI [RP3+2],R0
.org 0x16C7
    JMP 0x158E ; aster.c:860      JMP L_60
.org 0x16CA
    LDI16 RP0,0x0000 ; aster.c:864      LDI16 RP0,0
.org 0x16CE
    LDI16 RP1,0x0008 ; aster.c:866      LDI16 RP1,8
.org 0x16D2
    ADD16 RP3,RP1 ; aster.c:867      ADD16 RP3,RP1
.org 0x16D4
    RET ; aster.c:868      RET
.org 0x16D5
    LDI16 RP1,0x000A ; aster.c:872      LDI16 RP1,10
.org 0x16D9
    SUB16 RP3,RP1 ; aster.c:873      SUB16 RP3,RP1
.org 0x16DB
    LDI16 RP1,0xA000 ; aster.c:874      LDI16 RP1,0xA000
.org 0x16DF
    CMP16 RP3,RP1 ; aster.c:875      CMP16 RP3,RP1
.org 0x16E1
    BHS +3 ; aster.c:876      BHS +3
.org 0x16E3
    JMP 0x3003 ; aster.c:877      JMP __frame_fault
.org 0x16E6
    LDI16 RP0,0xF110 ; aster.c:882      LDI16 RP0,0xF110
.org 0x16EA
    PUSH16 RP0 ; aster.c:883      PUSH16 RP0
.org 0x16EC
    LDI16 RP0,0x0000 ; aster.c:884      LDI16 RP0,0x0000
.org 0x16F0
    LDI R1,0x00 ; aster.c:885      LDI R1,0
.org 0x16F3
    POP16 RP1 ; aster.c:886      POP16 RP1
.org 0x16F5
    STX [RP1],R0 ; aster.c:887      STX [RP1],R0
.org 0x16F7
    LDI16 RP0,0xF111 ; aster.c:888      LDI16 RP0,0xF111
.org 0x16FB
    PUSH16 RP0 ; aster.c:889      PUSH16 RP0
.org 0x16FD
    LDI16 RP0,0x0000 ; aster.c:890      LDI16 RP0,0x0000
.org 0x1701
    LDI R1,0x00 ; aster.c:891      LDI R1,0
.org 0x1704
    POP16 RP1 ; aster.c:892      POP16 RP1
.org 0x1706
    STX [RP1],R0 ; aster.c:893      STX [RP1],R0
.org 0x1708
    LD R0,[0x844D] ; aster.c:895      LD R0,[c_6C6576656C]
.org 0x170C
    LDI R1,0x00 ; aster.c:896      LDI R1,0
.org 0x170F
    LDI R2,0x05 ; aster.c:897      LDI R2,5
.org 0x1712
    SHL R0 ; aster.c:899      SHL R0
.org 0x1714
    RCL R1 ; aster.c:900      RCL R1
.org 0x1716
    DEC R2 ; aster.c:901      DEC R2
.org 0x1718
    BNE -8 ; aster.c:902      BNE L_85
.org 0x171A
    LDI R1,0x00 ; aster.c:903      LDI R1,0
.org 0x171D
    LDI R1,0x00 ; aster.c:904      LDI R1,0
.org 0x1720
    STXI [RP3+1],R0 ; aster.c:905      STXI [RP3+1],R0
.org 0x1723
    LDI16 RP0,0x0000 ; aster.c:907      LDI16 RP0,0x0000
.org 0x1727
    LDI R1,0x00 ; aster.c:908      LDI R1,0
.org 0x172A
    STXI [RP3+0],R0 ; aster.c:909      STXI [RP3+0],R0
.org 0x172D
    LDXI R0,[RP3+0] ; aster.c:911      LDXI R0,[RP3+0]
.org 0x1730
    LDI R1,0x00 ; aster.c:912      LDI R1,0
.org 0x1733
    LDI16 RP1,0x0020 ; aster.c:913      LDI16 RP1,0x0020
.org 0x1737
    CMP16 RP0,RP1 ; aster.c:914      CMP16 RP0,RP1
.org 0x1739
    BGE +60 ; aster.c:915      BGE L_89
.org 0x173B
    LDI16 RP0,0xF112 ; aster.c:917      LDI16 RP0,0xF112
.org 0x173F
    PUSH16 RP0 ; aster.c:918      PUSH16 RP0
.org 0x1741
    LDI16 RP0,0x838C ; aster.c:919      LDI16 RP0,c_70616C6574746573
.org 0x1745
    PUSH16 RP0 ; aster.c:920      PUSH16 RP0
.org 0x1747
    LDXI R0,[RP3+1] ; aster.c:921      LDXI R0,[RP3+1]
.org 0x174A
    LDI R1,0x00 ; aster.c:922      LDI R1,0
.org 0x174D
    LDXI R2,[RP3+0] ; aster.c:923      LDXI R2,[RP3+0]
.org 0x1750
    LDI R3,0x00 ; aster.c:924      LDI R3,0
.org 0x1753
    ADD16 RP0,RP1 ; aster.c:925      ADD16 RP0,RP1
.org 0x1755
    MOV16 RP1,RP0 ; aster.c:926      MOV16 RP1,RP0
.org 0x1757
    POP16 RP0 ; aster.c:927      POP16 RP0
.org 0x1759
    ADD16 RP0,RP1 ; aster.c:928      ADD16 RP0,RP1
.org 0x175B
    LDX R0,[RP0] ; aster.c:929      LDX R0,[RP0]
.org 0x175D
    LDI R1,0x00 ; aster.c:930      LDI R1,0
.org 0x1760
    LDI R1,0x00 ; aster.c:931      LDI R1,0
.org 0x1763
    POP16 RP1 ; aster.c:932      POP16 RP1
.org 0x1765
    STX [RP1],R0 ; aster.c:933      STX [RP1],R0
.org 0x1767
    LDXI R0,[RP3+0] ; aster.c:935      LDXI R0,[RP3+0]
.org 0x176A
    LDI R1,0x00 ; aster.c:936      LDI R1,0
.org 0x176D
    INC16 RP0 ; aster.c:937      INC16 RP0
.org 0x176F
    LDI R1,0x00 ; aster.c:938      LDI R1,0
.org 0x1772
    STXI [RP3+0],R0 ; aster.c:939      STXI [RP3+0],R0
.org 0x1775
    JR -74 ; aster.c:940      JR L_87
.org 0x1777
    LDI16 RP0,0x0000 ; aster.c:944      LDI16 RP0,0
.org 0x177B
    LDI16 RP1,0x000A ; aster.c:946      LDI16 RP1,10
.org 0x177F
    ADD16 RP3,RP1 ; aster.c:947      ADD16 RP3,RP1
.org 0x1781
    RET ; aster.c:948      RET
.org 0x1782
    LDI16 RP1,0x0008 ; aster.c:952      LDI16 RP1,8
.org 0x1786
    SUB16 RP3,RP1 ; aster.c:953      SUB16 RP3,RP1
.org 0x1788
    LDI16 RP1,0xA000 ; aster.c:954      LDI16 RP1,0xA000
.org 0x178C
    CMP16 RP3,RP1 ; aster.c:955      CMP16 RP3,RP1
.org 0x178E
    BHS +3 ; aster.c:956      BHS +3
.org 0x1790
    JMP 0x3003 ; aster.c:957      JMP __frame_fault
.org 0x1793
    LDS16 RP0,[SP+2] ; aster.c:958      LDS16 RP0,[SP+2]
.org 0x1796
    STXI [RP3+0],R0 ; aster.c:959      STXI [RP3+0],R0
.org 0x1799
    LDXI R0,[RP3+0] ; aster.c:962      LDXI R0,[RP3+0]
.org 0x179C
    LDI R1,0x00 ; aster.c:963      LDI R1,0
.org 0x179F
    PUSH16 RP0 ; aster.c:964      PUSH16 RP0
.org 0x17A1
    LDI16 RP0,0x846A ; aster.c:965      LDI16 RP0,c_70697431
.org 0x17A5
    LD R2,[0x844D] ; aster.c:966      LD R2,[c_6C6576656C]
.org 0x17A9
    LDI R3,0x00 ; aster.c:967      LDI R3,0
.org 0x17AC
    ADD16 RP0,RP1 ; aster.c:968      ADD16 RP0,RP1
.org 0x17AE
    LDX R0,[RP0] ; aster.c:969      LDX R0,[RP0]
.org 0x17B0
    LDI R1,0x00 ; aster.c:970      LDI R1,0
.org 0x17B3
    MOV16 RP1,RP0 ; aster.c:971      MOV16 RP1,RP0
.org 0x17B5
    POP16 RP0 ; aster.c:972      POP16 RP0
.org 0x17B7
    CMP16 RP0,RP1 ; aster.c:973      CMP16 RP0,RP1
.org 0x17B9
    BLT +60 ; aster.c:974      BLT L_95
.org 0x17BB
    LDXI R0,[RP3+0] ; aster.c:976      LDXI R0,[RP3+0]
.org 0x17BE
    LDI R1,0x00 ; aster.c:977      LDI R1,0
.org 0x17C1
    PUSH16 RP0 ; aster.c:978      PUSH16 RP0
.org 0x17C3
    LDI16 RP0,0x846A ; aster.c:979      LDI16 RP0,c_70697431
.org 0x17C7
    LD R2,[0x844D] ; aster.c:980      LD R2,[c_6C6576656C]
.org 0x17CB
    LDI R3,0x00 ; aster.c:981      LDI R3,0
.org 0x17CE
    ADD16 RP0,RP1 ; aster.c:982      ADD16 RP0,RP1
.org 0x17D0
    LDX R0,[RP0] ; aster.c:983      LDX R0,[RP0]
.org 0x17D2
    LDI R1,0x00 ; aster.c:984      LDI R1,0
.org 0x17D5
    LDI16 RP1,0x0004 ; aster.c:985      LDI16 RP1,0x0004
.org 0x17D9
    ADD16 RP0,RP1 ; aster.c:986      ADD16 RP0,RP1
.org 0x17DB
    MOV16 RP1,RP0 ; aster.c:987      MOV16 RP1,RP0
.org 0x17DD
    POP16 RP0 ; aster.c:988      POP16 RP0
.org 0x17DF
    CMP16 RP0,RP1 ; aster.c:989      CMP16 RP0,RP1
.org 0x17E1
    LDI16 RP0,0x0001 ; aster.c:990      LDI16 RP0,1
.org 0x17E5
    BLT +4 ; aster.c:991      BLT +4
.org 0x17E7
    LDI16 RP0,0x0000 ; aster.c:992      LDI16 RP0,0
.org 0x17EB
    OR R0,R1 ; aster.c:993      OR R0,R1
.org 0x17ED
    LDI16 RP0,0x0000 ; aster.c:994      LDI16 RP0,0
.org 0x17F1
    BEQ +2 ; aster.c:995      BEQ +2
.org 0x17F3
    INC16 RP0 ; aster.c:996      INC16 RP0
.org 0x17F5
    JR +4 ; aster.c:997      JR L_96
.org 0x17F7
    LDI16 RP0,0x0000 ; aster.c:999      LDI16 RP0,0
.org 0x17FB
    OR R0,R1 ; aster.c:1001      OR R0,R1
.org 0x17FD
    BEQ +10 ; aster.c:1002      BEQ L_93
.org 0x17FF
    LDI16 RP0,0x0001 ; aster.c:1004      LDI16 RP0,0x0001
.org 0x1803
    LDI R1,0x00 ; aster.c:1005      LDI R1,0
.org 0x1806
    JMP 0x1885 ; aster.c:1006      JMP L_90
.org 0x1809
    LDXI R0,[RP3+0] ; aster.c:1009      LDXI R0,[RP3+0]
.org 0x180C
    LDI R1,0x00 ; aster.c:1010      LDI R1,0
.org 0x180F
    PUSH16 RP0 ; aster.c:1011      PUSH16 RP0
.org 0x1811
    LDI16 RP0,0x846D ; aster.c:1012      LDI16 RP0,c_70697432
.org 0x1815
    LD R2,[0x844D] ; aster.c:1013      LD R2,[c_6C6576656C]
.org 0x1819
    LDI R3,0x00 ; aster.c:1014      LDI R3,0
.org 0x181C
    ADD16 RP0,RP1 ; aster.c:1015      ADD16 RP0,RP1
.org 0x181E
    LDX R0,[RP0] ; aster.c:1016      LDX R0,[RP0]
.org 0x1820
    LDI R1,0x00 ; aster.c:1017      LDI R1,0
.org 0x1823
    MOV16 RP1,RP0 ; aster.c:1018      MOV16 RP1,RP0
.org 0x1825
    POP16 RP0 ; aster.c:1019      POP16 RP0
.org 0x1827
    CMP16 RP0,RP1 ; aster.c:1020      CMP16 RP0,RP1
.org 0x1829
    BLT +60 ; aster.c:1021      BLT L_99
.org 0x182B
    LDXI R0,[RP3+0] ; aster.c:1023      LDXI R0,[RP3+0]
.org 0x182E
    LDI R1,0x00 ; aster.c:1024      LDI R1,0
.org 0x1831
    PUSH16 RP0 ; aster.c:1025      PUSH16 RP0
.org 0x1833
    LDI16 RP0,0x846D ; aster.c:1026      LDI16 RP0,c_70697432
.org 0x1837
    LD R2,[0x844D] ; aster.c:1027      LD R2,[c_6C6576656C]
.org 0x183B
    LDI R3,0x00 ; aster.c:1028      LDI R3,0
.org 0x183E
    ADD16 RP0,RP1 ; aster.c:1029      ADD16 RP0,RP1
.org 0x1840
    LDX R0,[RP0] ; aster.c:1030      LDX R0,[RP0]
.org 0x1842
    LDI R1,0x00 ; aster.c:1031      LDI R1,0
.org 0x1845
    LDI16 RP1,0x0004 ; aster.c:1032      LDI16 RP1,0x0004
.org 0x1849
    ADD16 RP0,RP1 ; aster.c:1033      ADD16 RP0,RP1
.org 0x184B
    MOV16 RP1,RP0 ; aster.c:1034      MOV16 RP1,RP0
.org 0x184D
    POP16 RP0 ; aster.c:1035      POP16 RP0
.org 0x184F
    CMP16 RP0,RP1 ; aster.c:1036      CMP16 RP0,RP1
.org 0x1851
    LDI16 RP0,0x0001 ; aster.c:1037      LDI16 RP0,1
.org 0x1855
    BLT +4 ; aster.c:1038      BLT +4
.org 0x1857
    LDI16 RP0,0x0000 ; aster.c:1039      LDI16 RP0,0
.org 0x185B
    OR R0,R1 ; aster.c:1040      OR R0,R1
.org 0x185D
    LDI16 RP0,0x0000 ; aster.c:1041      LDI16 RP0,0
.org 0x1861
    BEQ +2 ; aster.c:1042      BEQ +2
.org 0x1863
    INC16 RP0 ; aster.c:1043      INC16 RP0
.org 0x1865
    JR +4 ; aster.c:1044      JR L_100
.org 0x1867
    LDI16 RP0,0x0000 ; aster.c:1046      LDI16 RP0,0
.org 0x186B
    OR R0,R1 ; aster.c:1048      OR R0,R1
.org 0x186D
    BEQ +9 ; aster.c:1049      BEQ L_97
.org 0x186F
    LDI16 RP0,0x0001 ; aster.c:1051      LDI16 RP0,0x0001
.org 0x1873
    LDI R1,0x00 ; aster.c:1052      LDI R1,0
.org 0x1876
    JR +13 ; aster.c:1053      JR L_90
.org 0x1878
    LDI16 RP0,0x0000 ; aster.c:1056      LDI16 RP0,0x0000
.org 0x187C
    LDI R1,0x00 ; aster.c:1057      LDI R1,0
.org 0x187F
    JR +4 ; aster.c:1058      JR L_90
.org 0x1881
    LDI16 RP0,0x0000 ; aster.c:1060      LDI16 RP0,0
.org 0x1885
    LDI16 RP1,0x0008 ; aster.c:1062      LDI16 RP1,8
.org 0x1889
    ADD16 RP3,RP1 ; aster.c:1063      ADD16 RP3,RP1
.org 0x188B
    RET ; aster.c:1064      RET
.org 0x188C
    LDI16 RP1,0x0008 ; aster.c:1068      LDI16 RP1,8
.org 0x1890
    SUB16 RP3,RP1 ; aster.c:1069      SUB16 RP3,RP1
.org 0x1892
    LDI16 RP1,0xA000 ; aster.c:1070      LDI16 RP1,0xA000
.org 0x1896
    CMP16 RP3,RP1 ; aster.c:1071      CMP16 RP3,RP1
.org 0x1898
    BHS +3 ; aster.c:1072      BHS +3
.org 0x189A
    JMP 0x3003 ; aster.c:1073      JMP __frame_fault
.org 0x189D
    LDS16 RP0,[SP+2] ; aster.c:1074      LDS16 RP0,[SP+2]
.org 0x18A0
    STXI [RP3+0],R0 ; aster.c:1075      STXI [RP3+0],R0
.org 0x18A3
    LDXI R0,[RP3+0] ; aster.c:1078      LDXI R0,[RP3+0]
.org 0x18A6
    LDI R1,0x00 ; aster.c:1079      LDI R1,0
.org 0x18A9
    PUSH16 RP0 ; aster.c:1080      PUSH16 RP0
.org 0x18AB
    LDI16 RP0,0x8470 ; aster.c:1081      LDI16 RP0,c_706C6174666F726D31
.org 0x18AF
    LD R2,[0x844D] ; aster.c:1082      LD R2,[c_6C6576656C]
.org 0x18B3
    LDI R3,0x00 ; aster.c:1083      LDI R3,0
.org 0x18B6
    ADD16 RP0,RP1 ; aster.c:1084      ADD16 RP0,RP1
.org 0x18B8
    LDX R0,[RP0] ; aster.c:1085      LDX R0,[RP0]
.org 0x18BA
    LDI R1,0x00 ; aster.c:1086      LDI R1,0
.org 0x18BD
    MOV16 RP1,RP0 ; aster.c:1087      MOV16 RP1,RP0
.org 0x18BF
    POP16 RP0 ; aster.c:1088      POP16 RP0
.org 0x18C1
    CMP16 RP0,RP1 ; aster.c:1089      CMP16 RP0,RP1
.org 0x18C3
    BLT +60 ; aster.c:1090      BLT L_106
.org 0x18C5
    LDXI R0,[RP3+0] ; aster.c:1092      LDXI R0,[RP3+0]
.org 0x18C8
    LDI R1,0x00 ; aster.c:1093      LDI R1,0
.org 0x18CB
    PUSH16 RP0 ; aster.c:1094      PUSH16 RP0
.org 0x18CD
    LDI16 RP0,0x8470 ; aster.c:1095      LDI16 RP0,c_706C6174666F726D31
.org 0x18D1
    LD R2,[0x844D] ; aster.c:1096      LD R2,[c_6C6576656C]
.org 0x18D5
    LDI R3,0x00 ; aster.c:1097      LDI R3,0
.org 0x18D8
    ADD16 RP0,RP1 ; aster.c:1098      ADD16 RP0,RP1
.org 0x18DA
    LDX R0,[RP0] ; aster.c:1099      LDX R0,[RP0]
.org 0x18DC
    LDI R1,0x00 ; aster.c:1100      LDI R1,0
.org 0x18DF
    LDI16 RP1,0x0007 ; aster.c:1101      LDI16 RP1,0x0007
.org 0x18E3
    ADD16 RP0,RP1 ; aster.c:1102      ADD16 RP0,RP1
.org 0x18E5
    MOV16 RP1,RP0 ; aster.c:1103      MOV16 RP1,RP0
.org 0x18E7
    POP16 RP0 ; aster.c:1104      POP16 RP0
.org 0x18E9
    CMP16 RP0,RP1 ; aster.c:1105      CMP16 RP0,RP1
.org 0x18EB
    LDI16 RP0,0x0001 ; aster.c:1106      LDI16 RP0,1
.org 0x18EF
    BLT +4 ; aster.c:1107      BLT +4
.org 0x18F1
    LDI16 RP0,0x0000 ; aster.c:1108      LDI16 RP0,0
.org 0x18F5
    OR R0,R1 ; aster.c:1109      OR R0,R1
.org 0x18F7
    LDI16 RP0,0x0000 ; aster.c:1110      LDI16 RP0,0
.org 0x18FB
    BEQ +2 ; aster.c:1111      BEQ +2
.org 0x18FD
    INC16 RP0 ; aster.c:1112      INC16 RP0
.org 0x18FF
    JR +4 ; aster.c:1113      JR L_107
.org 0x1901
    LDI16 RP0,0x0000 ; aster.c:1115      LDI16 RP0,0
.org 0x1905
    OR R0,R1 ; aster.c:1117      OR R0,R1
.org 0x1907
    BEQ +10 ; aster.c:1118      BEQ L_104
.org 0x1909
    LDI16 RP0,0x0001 ; aster.c:1120      LDI16 RP0,0x0001
.org 0x190D
    LDI R1,0x00 ; aster.c:1121      LDI R1,0
.org 0x1910
    JMP 0x198F ; aster.c:1122      JMP L_101
.org 0x1913
    LDXI R0,[RP3+0] ; aster.c:1125      LDXI R0,[RP3+0]
.org 0x1916
    LDI R1,0x00 ; aster.c:1126      LDI R1,0
.org 0x1919
    PUSH16 RP0 ; aster.c:1127      PUSH16 RP0
.org 0x191B
    LDI16 RP0,0x8473 ; aster.c:1128      LDI16 RP0,c_706C6174666F726D32
.org 0x191F
    LD R2,[0x844D] ; aster.c:1129      LD R2,[c_6C6576656C]
.org 0x1923
    LDI R3,0x00 ; aster.c:1130      LDI R3,0
.org 0x1926
    ADD16 RP0,RP1 ; aster.c:1131      ADD16 RP0,RP1
.org 0x1928
    LDX R0,[RP0] ; aster.c:1132      LDX R0,[RP0]
.org 0x192A
    LDI R1,0x00 ; aster.c:1133      LDI R1,0
.org 0x192D
    MOV16 RP1,RP0 ; aster.c:1134      MOV16 RP1,RP0
.org 0x192F
    POP16 RP0 ; aster.c:1135      POP16 RP0
.org 0x1931
    CMP16 RP0,RP1 ; aster.c:1136      CMP16 RP0,RP1
.org 0x1933
    BLT +60 ; aster.c:1137      BLT L_110
.org 0x1935
    LDXI R0,[RP3+0] ; aster.c:1139      LDXI R0,[RP3+0]
.org 0x1938
    LDI R1,0x00 ; aster.c:1140      LDI R1,0
.org 0x193B
    PUSH16 RP0 ; aster.c:1141      PUSH16 RP0
.org 0x193D
    LDI16 RP0,0x8473 ; aster.c:1142      LDI16 RP0,c_706C6174666F726D32
.org 0x1941
    LD R2,[0x844D] ; aster.c:1143      LD R2,[c_6C6576656C]
.org 0x1945
    LDI R3,0x00 ; aster.c:1144      LDI R3,0
.org 0x1948
    ADD16 RP0,RP1 ; aster.c:1145      ADD16 RP0,RP1
.org 0x194A
    LDX R0,[RP0] ; aster.c:1146      LDX R0,[RP0]
.org 0x194C
    LDI R1,0x00 ; aster.c:1147      LDI R1,0
.org 0x194F
    LDI16 RP1,0x0007 ; aster.c:1148      LDI16 RP1,0x0007
.org 0x1953
    ADD16 RP0,RP1 ; aster.c:1149      ADD16 RP0,RP1
.org 0x1955
    MOV16 RP1,RP0 ; aster.c:1150      MOV16 RP1,RP0
.org 0x1957
    POP16 RP0 ; aster.c:1151      POP16 RP0
.org 0x1959
    CMP16 RP0,RP1 ; aster.c:1152      CMP16 RP0,RP1
.org 0x195B
    LDI16 RP0,0x0001 ; aster.c:1153      LDI16 RP0,1
.org 0x195F
    BLT +4 ; aster.c:1154      BLT +4
.org 0x1961
    LDI16 RP0,0x0000 ; aster.c:1155      LDI16 RP0,0
.org 0x1965
    OR R0,R1 ; aster.c:1156      OR R0,R1
.org 0x1967
    LDI16 RP0,0x0000 ; aster.c:1157      LDI16 RP0,0
.org 0x196B
    BEQ +2 ; aster.c:1158      BEQ +2
.org 0x196D
    INC16 RP0 ; aster.c:1159      INC16 RP0
.org 0x196F
    JR +4 ; aster.c:1160      JR L_111
.org 0x1971
    LDI16 RP0,0x0000 ; aster.c:1162      LDI16 RP0,0
.org 0x1975
    OR R0,R1 ; aster.c:1164      OR R0,R1
.org 0x1977
    BEQ +9 ; aster.c:1165      BEQ L_108
.org 0x1979
    LDI16 RP0,0x0001 ; aster.c:1167      LDI16 RP0,0x0001
.org 0x197D
    LDI R1,0x00 ; aster.c:1168      LDI R1,0
.org 0x1980
    JR +13 ; aster.c:1169      JR L_101
.org 0x1982
    LDI16 RP0,0x0000 ; aster.c:1172      LDI16 RP0,0x0000
.org 0x1986
    LDI R1,0x00 ; aster.c:1173      LDI R1,0
.org 0x1989
    JR +4 ; aster.c:1174      JR L_101
.org 0x198B
    LDI16 RP0,0x0000 ; aster.c:1176      LDI16 RP0,0
.org 0x198F
    LDI16 RP1,0x0008 ; aster.c:1178      LDI16 RP1,8
.org 0x1993
    ADD16 RP3,RP1 ; aster.c:1179      ADD16 RP3,RP1
.org 0x1995
    RET ; aster.c:1180      RET
.org 0x1996
    LDI16 RP1,0x0008 ; aster.c:1184      LDI16 RP1,8
.org 0x199A
    SUB16 RP3,RP1 ; aster.c:1185      SUB16 RP3,RP1
.org 0x199C
    LDI16 RP1,0xA000 ; aster.c:1186      LDI16 RP1,0xA000
.org 0x19A0
    CMP16 RP3,RP1 ; aster.c:1187      CMP16 RP3,RP1
.org 0x19A2
    BHS +3 ; aster.c:1188      BHS +3
.org 0x19A4
    JMP 0x3003 ; aster.c:1189      JMP __frame_fault
.org 0x19A7
    LDI16 RP0,0xF100 ; aster.c:1195      LDI16 RP0,0xF100
.org 0x19AB
    PUSH16 RP0 ; aster.c:1196      PUSH16 RP0
.org 0x19AD
    LDI16 RP0,0x0000 ; aster.c:1197      LDI16 RP0,0x0000
.org 0x19B1
    LDI R1,0x00 ; aster.c:1198      LDI R1,0
.org 0x19B4
    POP16 RP1 ; aster.c:1199      POP16 RP1
.org 0x19B6
    STX [RP1],R0 ; aster.c:1200      STX [RP1],R0
.org 0x19B8
    LDI16 RP0,0xF108 ; aster.c:1201      LDI16 RP0,0xF108
.org 0x19BC
    PUSH16 RP0 ; aster.c:1202      PUSH16 RP0
.org 0x19BE
    LDI16 RP0,0x0000 ; aster.c:1203      LDI16 RP0,0x0000
.org 0x19C2
    LDI R1,0x00 ; aster.c:1204      LDI R1,0
.org 0x19C5
    POP16 RP1 ; aster.c:1205      POP16 RP1
.org 0x19C7
    STX [RP1],R0 ; aster.c:1206      STX [RP1],R0
.org 0x19C9
    LDI16 RP0,0xF109 ; aster.c:1207      LDI16 RP0,0xF109
.org 0x19CD
    PUSH16 RP0 ; aster.c:1208      PUSH16 RP0
.org 0x19CF
    LDI16 RP0,0x0000 ; aster.c:1209      LDI16 RP0,0x0000
.org 0x19D3
    LDI R1,0x00 ; aster.c:1210      LDI R1,0
.org 0x19D6
    POP16 RP1 ; aster.c:1211      POP16 RP1
.org 0x19D8
    STX [RP1],R0 ; aster.c:1212      STX [RP1],R0
.org 0x19DA
    CALL 0x16D5 ; aster.c:1214      CALL c_6C6F61645F70616C65747465
.org 0x19DD
    LDI16 RP0,0xD600 ; aster.c:1216      LDI16 RP0,0xD600
.org 0x19E1
    PUSH16 RP0 ; aster.c:1217      PUSH16 RP0
.org 0x19E3
    CALL 0x11CB ; aster.c:1218      CALL c_61646472657373
.org 0x19E6
    ADJSP +2 ; aster.c:1219      ADJSP +2
.org 0x19E8
    LDI16 RP0,0x0000 ; aster.c:1221      LDI16 RP0,0x0000
.org 0x19EC
    LDI R1,0x00 ; aster.c:1222      LDI R1,0
.org 0x19EF
    STXI [RP3+0],R0 ; aster.c:1223      STXI [RP3+0],R0
.org 0x19F2
    LDXI R0,[RP3+0] ; aster.c:1225      LDXI R0,[RP3+0]
.org 0x19F5
    LDI R1,0x00 ; aster.c:1226      LDI R1,0
.org 0x19F8
    LDI16 RP1,0x001E ; aster.c:1227      LDI16 RP1,0x001E
.org 0x19FC
    CMP16 RP0,RP1 ; aster.c:1228      CMP16 RP0,RP1
.org 0x19FE
    BLT +3 ; aster.c:1229      BLT +3
.org 0x1A00
    JMP 0x1CB0 ; aster.c:1230      JMP L_121
.org 0x1A03
    LDI16 RP0,0x0000 ; aster.c:1232      LDI16 RP0,0x0000
.org 0x1A07
    LDI R1,0x00 ; aster.c:1233      LDI R1,0
.org 0x1A0A
    STXI [RP3+1],R0 ; aster.c:1234      STXI [RP3+1],R0
.org 0x1A0D
    LDXI R0,[RP3+1] ; aster.c:1236      LDXI R0,[RP3+1]
.org 0x1A10
    LDI R1,0x00 ; aster.c:1237      LDI R1,0
.org 0x1A13
    LDI16 RP1,0x0040 ; aster.c:1238      LDI16 RP1,0x0040
.org 0x1A17
    CMP16 RP0,RP1 ; aster.c:1239      CMP16 RP0,RP1
.org 0x1A19
    BLT +3 ; aster.c:1240      BLT +3
.org 0x1A1B
    JMP 0x1C9F ; aster.c:1241      JMP L_126
.org 0x1A1E
    LDI16 RP0,0x0000 ; aster.c:1243      LDI16 RP0,0x0000
.org 0x1A22
    LDI R1,0x00 ; aster.c:1244      LDI R1,0
.org 0x1A25
    STXI [RP3+2],R0 ; aster.c:1245      STXI [RP3+2],R0
.org 0x1A28
    LDXI R0,[RP3+0] ; aster.c:1247      LDXI R0,[RP3+0]
.org 0x1A2B
    LDI R1,0x00 ; aster.c:1248      LDI R1,0
.org 0x1A2E
    LDI16 RP1,0x000D ; aster.c:1249      LDI16 RP1,0x000D
.org 0x1A32
    CMP16 RP0,RP1 ; aster.c:1250      CMP16 RP0,RP1
.org 0x1A34
    BGE +61 ; aster.c:1251      BGE L_130
.org 0x1A36
    LDXI R0,[RP3+1] ; aster.c:1253      LDXI R0,[RP3+1]
.org 0x1A39
    LDI R1,0x00 ; aster.c:1254      LDI R1,0
.org 0x1A3C
    PUSH16 RP0 ; aster.c:1255      PUSH16 RP0
.org 0x1A3E
    LDXI R0,[RP3+0] ; aster.c:1256      LDXI R0,[RP3+0]
.org 0x1A41
    LDI R1,0x00 ; aster.c:1257      LDI R1,0
.org 0x1A44
    LDI16 RP1,0x0005 ; aster.c:1258      LDI16 RP1,0x0005
.org 0x1A48
    CALL 0x3006 ; aster.c:1259      CALL __mul
.org 0x1A4B
    MOV16 RP1,RP0 ; aster.c:1260      MOV16 RP1,RP0
.org 0x1A4D
    POP16 RP0 ; aster.c:1261      POP16 RP0
.org 0x1A4F
    ADD16 RP0,RP1 ; aster.c:1262      ADD16 RP0,RP1
.org 0x1A51
    ANDI R0,0x0F ; aster.c:1263      ANDI R0,15
.org 0x1A54
    LDI R1,0x00 ; aster.c:1264      LDI R1,0
.org 0x1A57
    LDI16 RP1,0x0003 ; aster.c:1265      LDI16 RP1,0x0003
.org 0x1A5B
    CMP16 RP0,RP1 ; aster.c:1266      CMP16 RP0,RP1
.org 0x1A5D
    LDI16 RP0,0x0001 ; aster.c:1267      LDI16 RP0,1
.org 0x1A61
    BEQ +4 ; aster.c:1268      BEQ +4
.org 0x1A63
    LDI16 RP0,0x0000 ; aster.c:1269      LDI16 RP0,0
.org 0x1A67
    OR R0,R1 ; aster.c:1270      OR R0,R1
.org 0x1A69
    LDI16 RP0,0x0000 ; aster.c:1271      LDI16 RP0,0
.org 0x1A6D
    BEQ +2 ; aster.c:1272      BEQ +2
.org 0x1A6F
    INC16 RP0 ; aster.c:1273      INC16 RP0
.org 0x1A71
    JR +4 ; aster.c:1274      JR L_131
.org 0x1A73
    LDI16 RP0,0x0000 ; aster.c:1276      LDI16 RP0,0
.org 0x1A77
    OR R0,R1 ; aster.c:1278      OR R0,R1
.org 0x1A79
    BEQ +10 ; aster.c:1279      BEQ L_128
.org 0x1A7B
    LDI16 RP0,0x0001 ; aster.c:1281      LDI16 RP0,0x0001
.org 0x1A7F
    LDI R1,0x00 ; aster.c:1282      LDI R1,0
.org 0x1A82
    STXI [RP3+2],R0 ; aster.c:1283      STXI [RP3+2],R0
.org 0x1A85
    LDXI R0,[RP3+0] ; aster.c:1286      LDXI R0,[RP3+0]
.org 0x1A88
    LDI R1,0x00 ; aster.c:1287      LDI R1,0
.org 0x1A8B
    LDI16 RP1,0x000C ; aster.c:1288      LDI16 RP1,0x000C
.org 0x1A8F
    CMP16 RP0,RP1 ; aster.c:1289      CMP16 RP0,RP1
.org 0x1A91
    BGE +61 ; aster.c:1290      BGE L_134
.org 0x1A93
    LDXI R0,[RP3+1] ; aster.c:1292      LDXI R0,[RP3+1]
.org 0x1A96
    LDI R1,0x00 ; aster.c:1293      LDI R1,0
.org 0x1A99
    PUSH16 RP0 ; aster.c:1294      PUSH16 RP0
.org 0x1A9B
    LDXI R0,[RP3+0] ; aster.c:1295      LDXI R0,[RP3+0]
.org 0x1A9E
    LDI R1,0x00 ; aster.c:1296      LDI R1,0
.org 0x1AA1
    LDI16 RP1,0x0003 ; aster.c:1297      LDI16 RP1,0x0003
.org 0x1AA5
    CALL 0x3006 ; aster.c:1298      CALL __mul
.org 0x1AA8
    MOV16 RP1,RP0 ; aster.c:1299      MOV16 RP1,RP0
.org 0x1AAA
    POP16 RP0 ; aster.c:1300      POP16 RP0
.org 0x1AAC
    ADD16 RP0,RP1 ; aster.c:1301      ADD16 RP0,RP1
.org 0x1AAE
    ANDI R0,0x1F ; aster.c:1302      ANDI R0,31
.org 0x1AB1
    LDI R1,0x00 ; aster.c:1303      LDI R1,0
.org 0x1AB4
    LDI16 RP1,0x0013 ; aster.c:1304      LDI16 RP1,0x0013
.org 0x1AB8
    CMP16 RP0,RP1 ; aster.c:1305      CMP16 RP0,RP1
.org 0x1ABA
    LDI16 RP0,0x0001 ; aster.c:1306      LDI16 RP0,1
.org 0x1ABE
    BEQ +4 ; aster.c:1307      BEQ +4
.org 0x1AC0
    LDI16 RP0,0x0000 ; aster.c:1308      LDI16 RP0,0
.org 0x1AC4
    OR R0,R1 ; aster.c:1309      OR R0,R1
.org 0x1AC6
    LDI16 RP0,0x0000 ; aster.c:1310      LDI16 RP0,0
.org 0x1ACA
    BEQ +2 ; aster.c:1311      BEQ +2
.org 0x1ACC
    INC16 RP0 ; aster.c:1312      INC16 RP0
.org 0x1ACE
    JR +4 ; aster.c:1313      JR L_135
.org 0x1AD0
    LDI16 RP0,0x0000 ; aster.c:1315      LDI16 RP0,0
.org 0x1AD4
    OR R0,R1 ; aster.c:1317      OR R0,R1
.org 0x1AD6
    BEQ +10 ; aster.c:1318      BEQ L_132
.org 0x1AD8
    LDI16 RP0,0x0007 ; aster.c:1320      LDI16 RP0,0x0007
.org 0x1ADC
    LDI R1,0x00 ; aster.c:1321      LDI R1,0
.org 0x1ADF
    STXI [RP3+2],R0 ; aster.c:1322      STXI [RP3+2],R0
.org 0x1AE2
    LDXI R0,[RP3+0] ; aster.c:1325      LDXI R0,[RP3+0]
.org 0x1AE5
    LDI R1,0x00 ; aster.c:1326      LDI R1,0
.org 0x1AE8
    LDI16 RP1,0x000E ; aster.c:1327      LDI16 RP1,0x000E
.org 0x1AEC
    CMP16 RP0,RP1 ; aster.c:1328      CMP16 RP0,RP1
.org 0x1AEE
    BNE +40 ; aster.c:1329      BNE L_138
.org 0x1AF0
    LDXI R0,[RP3+1] ; aster.c:1331      LDXI R0,[RP3+1]
.org 0x1AF3
    LDI R1,0x00 ; aster.c:1332      LDI R1,0
.org 0x1AF6
    ANDI R0,0x07 ; aster.c:1333      ANDI R0,7
.org 0x1AF9
    LDI R1,0x00 ; aster.c:1334      LDI R1,0
.org 0x1AFC
    LDI16 RP1,0x0003 ; aster.c:1335      LDI16 RP1,0x0003
.org 0x1B00
    CMP16 RP0,RP1 ; aster.c:1336      CMP16 RP0,RP1
.org 0x1B02
    LDI16 RP0,0x0001 ; aster.c:1337      LDI16 RP0,1
.org 0x1B06
    BEQ +4 ; aster.c:1338      BEQ +4
.org 0x1B08
    LDI16 RP0,0x0000 ; aster.c:1339      LDI16 RP0,0
.org 0x1B0C
    OR R0,R1 ; aster.c:1340      OR R0,R1
.org 0x1B0E
    LDI16 RP0,0x0000 ; aster.c:1341      LDI16 RP0,0
.org 0x1B12
    BEQ +2 ; aster.c:1342      BEQ +2
.org 0x1B14
    INC16 RP0 ; aster.c:1343      INC16 RP0
.org 0x1B16
    JR +4 ; aster.c:1344      JR L_139
.org 0x1B18
    LDI16 RP0,0x0000 ; aster.c:1346      LDI16 RP0,0
.org 0x1B1C
    OR R0,R1 ; aster.c:1348      OR R0,R1
.org 0x1B1E
    BEQ +10 ; aster.c:1349      BEQ L_136
.org 0x1B20
    LDI16 RP0,0x0002 ; aster.c:1351      LDI16 RP0,0x0002
.org 0x1B24
    LDI R1,0x00 ; aster.c:1352      LDI R1,0
.org 0x1B27
    STXI [RP3+2],R0 ; aster.c:1353      STXI [RP3+2],R0
.org 0x1B2A
    LDXI R0,[RP3+0] ; aster.c:1356      LDXI R0,[RP3+0]
.org 0x1B2D
    LDI R1,0x00 ; aster.c:1357      LDI R1,0
.org 0x1B30
    LDI16 RP1,0x000F ; aster.c:1358      LDI16 RP1,0x000F
.org 0x1B34
    CMP16 RP0,RP1 ; aster.c:1359      CMP16 RP0,RP1
.org 0x1B36
    BNE +40 ; aster.c:1360      BNE L_144
.org 0x1B38
    LDXI R0,[RP3+1] ; aster.c:1362      LDXI R0,[RP3+1]
.org 0x1B3B
    LDI R1,0x00 ; aster.c:1363      LDI R1,0
.org 0x1B3E
    ANDI R0,0x07 ; aster.c:1364      ANDI R0,7
.org 0x1B41
    LDI R1,0x00 ; aster.c:1365      LDI R1,0
.org 0x1B44
    LDI16 RP1,0x0002 ; aster.c:1366      LDI16 RP1,0x0002
.org 0x1B48
    CMP16 RP0,RP1 ; aster.c:1367      CMP16 RP0,RP1
.org 0x1B4A
    LDI16 RP0,0x0001 ; aster.c:1368      LDI16 RP0,1
.org 0x1B4E
    BGE +4 ; aster.c:1369      BGE +4
.org 0x1B50
    LDI16 RP0,0x0000 ; aster.c:1370      LDI16 RP0,0
.org 0x1B54
    OR R0,R1 ; aster.c:1371      OR R0,R1
.org 0x1B56
    LDI16 RP0,0x0000 ; aster.c:1372      LDI16 RP0,0
.org 0x1B5A
    BEQ +2 ; aster.c:1373      BEQ +2
.org 0x1B5C
    INC16 RP0 ; aster.c:1374      INC16 RP0
.org 0x1B5E
    JR +4 ; aster.c:1375      JR L_145
.org 0x1B60
    LDI16 RP0,0x0000 ; aster.c:1377      LDI16 RP0,0
.org 0x1B64
    OR R0,R1 ; aster.c:1379      OR R0,R1
.org 0x1B66
    BEQ +40 ; aster.c:1380      BEQ L_142
.org 0x1B68
    LDXI R0,[RP3+1] ; aster.c:1382      LDXI R0,[RP3+1]
.org 0x1B6B
    LDI R1,0x00 ; aster.c:1383      LDI R1,0
.org 0x1B6E
    ANDI R0,0x07 ; aster.c:1384      ANDI R0,7
.org 0x1B71
    LDI R1,0x00 ; aster.c:1385      LDI R1,0
.org 0x1B74
    LDI16 RP1,0x0004 ; aster.c:1386      LDI16 RP1,0x0004
.org 0x1B78
    CMP16 RP0,RP1 ; aster.c:1387      CMP16 RP0,RP1
.org 0x1B7A
    LDI16 RP0,0x0001 ; aster.c:1388      LDI16 RP0,1
.org 0x1B7E
    BLE +4 ; aster.c:1389      BLE +4
.org 0x1B80
    LDI16 RP0,0x0000 ; aster.c:1390      LDI16 RP0,0
.org 0x1B84
    OR R0,R1 ; aster.c:1391      OR R0,R1
.org 0x1B86
    LDI16 RP0,0x0000 ; aster.c:1392      LDI16 RP0,0
.org 0x1B8A
    BEQ +2 ; aster.c:1393      BEQ +2
.org 0x1B8C
    INC16 RP0 ; aster.c:1394      INC16 RP0
.org 0x1B8E
    JR +4 ; aster.c:1395      JR L_143
.org 0x1B90
    LDI16 RP0,0x0000 ; aster.c:1397      LDI16 RP0,0
.org 0x1B94
    OR R0,R1 ; aster.c:1399      OR R0,R1
.org 0x1B96
    BEQ +10 ; aster.c:1400      BEQ L_140
.org 0x1B98
    LDI16 RP0,0x0006 ; aster.c:1402      LDI16 RP0,0x0006
.org 0x1B9C
    LDI R1,0x00 ; aster.c:1403      LDI R1,0
.org 0x1B9F
    STXI [RP3+2],R0 ; aster.c:1404      STXI [RP3+2],R0
.org 0x1BA2
    LDXI R0,[RP3+0] ; aster.c:1407      LDXI R0,[RP3+0]
.org 0x1BA5
    LDI R1,0x00 ; aster.c:1408      LDI R1,0
.org 0x1BA8
    LDI16 RP1,0x0010 ; aster.c:1409      LDI16 RP1,0x0010
.org 0x1BAC
    CMP16 RP0,RP1 ; aster.c:1410      CMP16 RP0,RP1
.org 0x1BAE
    BLT +34 ; aster.c:1411      BLT L_148
.org 0x1BB0
    LDXI R0,[RP3+0] ; aster.c:1413      LDXI R0,[RP3+0]
.org 0x1BB3
    LDI R1,0x00 ; aster.c:1414      LDI R1,0
.org 0x1BB6
    LDI16 RP1,0x001A ; aster.c:1415      LDI16 RP1,0x001A
.org 0x1BBA
    CMP16 RP0,RP1 ; aster.c:1416      CMP16 RP0,RP1
.org 0x1BBC
    LDI16 RP0,0x0001 ; aster.c:1417      LDI16 RP0,1
.org 0x1BC0
    BLT +4 ; aster.c:1418      BLT +4
.org 0x1BC2
    LDI16 RP0,0x0000 ; aster.c:1419      LDI16 RP0,0
.org 0x1BC6
    OR R0,R1 ; aster.c:1420      OR R0,R1
.org 0x1BC8
    LDI16 RP0,0x0000 ; aster.c:1421      LDI16 RP0,0
.org 0x1BCC
    BEQ +2 ; aster.c:1422      BEQ +2
.org 0x1BCE
    INC16 RP0 ; aster.c:1423      INC16 RP0
.org 0x1BD0
    JR +4 ; aster.c:1424      JR L_149
.org 0x1BD2
    LDI16 RP0,0x0000 ; aster.c:1426      LDI16 RP0,0
.org 0x1BD6
    OR R0,R1 ; aster.c:1428      OR R0,R1
.org 0x1BD8
    BEQ +10 ; aster.c:1429      BEQ L_146
.org 0x1BDA
    LDI16 RP0,0x0006 ; aster.c:1431      LDI16 RP0,0x0006
.org 0x1BDE
    LDI R1,0x00 ; aster.c:1432      LDI R1,0
.org 0x1BE1
    STXI [RP3+2],R0 ; aster.c:1433      STXI [RP3+2],R0
.org 0x1BE4
    LDXI R0,[RP3+0] ; aster.c:1436      LDXI R0,[RP3+0]
.org 0x1BE7
    LDI R1,0x00 ; aster.c:1437      LDI R1,0
.org 0x1BEA
    LDI16 RP1,0x0016 ; aster.c:1438      LDI16 RP1,0x0016
.org 0x1BEE
    CMP16 RP0,RP1 ; aster.c:1439      CMP16 RP0,RP1
.org 0x1BF0
    BNE +28 ; aster.c:1440      BNE L_152
.org 0x1BF2
    LDXI R0,[RP3+1] ; aster.c:1442      LDXI R0,[RP3+1]
.org 0x1BF5
    LDI R1,0x00 ; aster.c:1443      LDI R1,0
.org 0x1BF8
    LDI R1,0x00 ; aster.c:1444      LDI R1,0
.org 0x1BFB
    PUSH16 RP0 ; aster.c:1445      PUSH16 RP0
.org 0x1BFD
    CALL 0x188C ; aster.c:1446      CALL c_6C65646765
.org 0x1C00
    ADJSP +2 ; aster.c:1447      ADJSP +2
.org 0x1C02
    OR R0,R1 ; aster.c:1448      OR R0,R1
.org 0x1C04
    LDI16 RP0,0x0000 ; aster.c:1449      LDI16 RP0,0
.org 0x1C08
    BEQ +2 ; aster.c:1450      BEQ +2
.org 0x1C0A
    INC16 RP0 ; aster.c:1451      INC16 RP0
.org 0x1C0C
    JR +4 ; aster.c:1452      JR L_153
.org 0x1C0E
    LDI16 RP0,0x0000 ; aster.c:1454      LDI16 RP0,0
.org 0x1C12
    OR R0,R1 ; aster.c:1456      OR R0,R1
.org 0x1C14
    BEQ +10 ; aster.c:1457      BEQ L_150
.org 0x1C16
    LDI16 RP0,0x0005 ; aster.c:1459      LDI16 RP0,0x0005
.org 0x1C1A
    LDI R1,0x00 ; aster.c:1460      LDI R1,0
.org 0x1C1D
    STXI [RP3+2],R0 ; aster.c:1461      STXI [RP3+2],R0
.org 0x1C20
    LDXI R0,[RP3+0] ; aster.c:1464      LDXI R0,[RP3+0]
.org 0x1C23
    LDI R1,0x00 ; aster.c:1465      LDI R1,0
.org 0x1C26
    LDI16 RP1,0x001A ; aster.c:1466      LDI16 RP1,0x001A
.org 0x1C2A
    CMP16 RP0,RP1 ; aster.c:1467      CMP16 RP0,RP1
.org 0x1C2C
    BLT +38 ; aster.c:1468      BLT L_156
.org 0x1C2E
    LDXI R0,[RP3+1] ; aster.c:1470      LDXI R0,[RP3+1]
.org 0x1C31
    LDI R1,0x00 ; aster.c:1471      LDI R1,0
.org 0x1C34
    LDI R1,0x00 ; aster.c:1472      LDI R1,0
.org 0x1C37
    PUSH16 RP0 ; aster.c:1473      PUSH16 RP0
.org 0x1C39
    CALL 0x1782 ; aster.c:1474      CALL c_686F6C65
.org 0x1C3C
    ADJSP +2 ; aster.c:1475      ADJSP +2
.org 0x1C3E
    OR R0,R1 ; aster.c:1476      OR R0,R1
.org 0x1C40
    LDI16 RP0,0x0000 ; aster.c:1477      LDI16 RP0,0
.org 0x1C44
    BNE +2 ; aster.c:1478      BNE +2
.org 0x1C46
    INC16 RP0 ; aster.c:1479      INC16 RP0
.org 0x1C48
    OR R0,R1 ; aster.c:1480      OR R0,R1
.org 0x1C4A
    LDI16 RP0,0x0000 ; aster.c:1481      LDI16 RP0,0
.org 0x1C4E
    BEQ +2 ; aster.c:1482      BEQ +2
.org 0x1C50
    INC16 RP0 ; aster.c:1483      INC16 RP0
.org 0x1C52
    JR +4 ; aster.c:1484      JR L_157
.org 0x1C54
    LDI16 RP0,0x0000 ; aster.c:1486      LDI16 RP0,0
.org 0x1C58
    OR R0,R1 ; aster.c:1488      OR R0,R1
.org 0x1C5A
    BEQ +34 ; aster.c:1489      BEQ L_154
.org 0x1C5C
    LDI16 RP0,0x0004 ; aster.c:1492      LDI16 RP0,0x0004
.org 0x1C60
    LDI R1,0x00 ; aster.c:1493      LDI R1,0
.org 0x1C63
    STXI [RP3+2],R0 ; aster.c:1494      STXI [RP3+2],R0
.org 0x1C66
    LDXI R0,[RP3+0] ; aster.c:1495      LDXI R0,[RP3+0]
.org 0x1C69
    LDI R1,0x00 ; aster.c:1496      LDI R1,0
.org 0x1C6C
    LDI16 RP1,0x001A ; aster.c:1497      LDI16 RP1,0x001A
.org 0x1C70
    CMP16 RP0,RP1 ; aster.c:1498      CMP16 RP0,RP1
.org 0x1C72
    BNE +10 ; aster.c:1499      BNE L_159
.org 0x1C74
    LDI16 RP0,0x0003 ; aster.c:1501      LDI16 RP0,0x0003
.org 0x1C78
    LDI R1,0x00 ; aster.c:1502      LDI R1,0
.org 0x1C7B
    STXI [RP3+2],R0 ; aster.c:1503      STXI [RP3+2],R0
.org 0x1C7E
    LDXI R0,[RP3+2] ; aster.c:1508      LDXI R0,[RP3+2]
.org 0x1C81
    LDI R1,0x00 ; aster.c:1509      LDI R1,0
.org 0x1C84
    LDI R1,0x00 ; aster.c:1510      LDI R1,0
.org 0x1C87
    PUSH16 RP0 ; aster.c:1511      PUSH16 RP0
.org 0x1C89
    CALL 0x1218 ; aster.c:1512      CALL c_74696C65
.org 0x1C8C
    ADJSP +2 ; aster.c:1513      ADJSP +2
.org 0x1C8E
    LDXI R0,[RP3+1] ; aster.c:1517      LDXI R0,[RP3+1]
.org 0x1C91
    LDI R1,0x00 ; aster.c:1518      LDI R1,0
.org 0x1C94
    INC16 RP0 ; aster.c:1519      INC16 RP0
.org 0x1C96
    LDI R1,0x00 ; aster.c:1520      LDI R1,0
.org 0x1C99
    STXI [RP3+1],R0 ; aster.c:1521      STXI [RP3+1],R0
.org 0x1C9C
    JMP 0x1A0D ; aster.c:1522      JMP L_124
.org 0x1C9F
    LDXI R0,[RP3+0] ; aster.c:1528      LDXI R0,[RP3+0]
.org 0x1CA2
    LDI R1,0x00 ; aster.c:1529      LDI R1,0
.org 0x1CA5
    INC16 RP0 ; aster.c:1530      INC16 RP0
.org 0x1CA7
    LDI R1,0x00 ; aster.c:1531      LDI R1,0
.org 0x1CAA
    STXI [RP3+0],R0 ; aster.c:1532      STXI [RP3+0],R0
.org 0x1CAD
    JMP 0x19F2 ; aster.c:1533      JMP L_119
.org 0x1CB0
    LDI16 RP0,0xF100 ; aster.c:1537      LDI16 RP0,0xF100
.org 0x1CB4
    PUSH16 RP0 ; aster.c:1538      PUSH16 RP0
.org 0x1CB6
    LDI16 RP0,0x0005 ; aster.c:1539      LDI16 RP0,0x0005
.org 0x1CBA
    LDI R1,0x00 ; aster.c:1540      LDI R1,0
.org 0x1CBD
    POP16 RP1 ; aster.c:1541      POP16 RP1
.org 0x1CBF
    STX [RP1],R0 ; aster.c:1542      STX [RP1],R0
.org 0x1CC1
    LDI16 RP0,0x0000 ; aster.c:1544      LDI16 RP0,0
.org 0x1CC5
    LDI16 RP1,0x0008 ; aster.c:1546      LDI16 RP1,8
.org 0x1CC9
    ADD16 RP3,RP1 ; aster.c:1547      ADD16 RP3,RP1
.org 0x1CCB
    RET ; aster.c:1548      RET
.org 0x1CCC
    LDI16 RP1,0x0008 ; aster.c:1552      LDI16 RP1,8
.org 0x1CD0
    SUB16 RP3,RP1 ; aster.c:1553      SUB16 RP3,RP1
.org 0x1CD2
    LDI16 RP1,0xA000 ; aster.c:1554      LDI16 RP1,0xA000
.org 0x1CD6
    CMP16 RP3,RP1 ; aster.c:1555      CMP16 RP3,RP1
.org 0x1CD8
    BHS +3 ; aster.c:1556      BHS +3
.org 0x1CDA
    JMP 0x3003 ; aster.c:1557      JMP __frame_fault
.org 0x1CDD
    LDS16 RP0,[SP+10] ; aster.c:1558      LDS16 RP0,[SP+10]
.org 0x1CE0
    STXI [RP3+0],R0 ; aster.c:1559      STXI [RP3+0],R0
.org 0x1CE3
    LDS16 RP0,[SP+8] ; aster.c:1560      LDS16 RP0,[SP+8]
.org 0x1CE6
    STXI [RP3+1],R0 ; aster.c:1561      STXI [RP3+1],R0
.org 0x1CE9
    LDS16 RP0,[SP+6] ; aster.c:1562      LDS16 RP0,[SP+6]
.org 0x1CEC
    STXI [RP3+2],R0 ; aster.c:1563      STXI [RP3+2],R0
.org 0x1CEF
    LDS16 RP0,[SP+4] ; aster.c:1564      LDS16 RP0,[SP+4]
.org 0x1CF2
    STXI [RP3+3],R0 ; aster.c:1565      STXI [RP3+3],R0
.org 0x1CF5
    LDS16 RP0,[SP+2] ; aster.c:1566      LDS16 RP0,[SP+2]
.org 0x1CF8
    STXI [RP3+4],R0 ; aster.c:1567      STXI [RP3+4],R0
.org 0x1CFB
    LDI16 RP0,0xF202 ; aster.c:1570      LDI16 RP0,0xF202
.org 0x1CFF
    PUSH16 RP0 ; aster.c:1571      PUSH16 RP0
.org 0x1D01
    LDXI R0,[RP3+0] ; aster.c:1572      LDXI R0,[RP3+0]
.org 0x1D04
    LDI R1,0x00 ; aster.c:1573      LDI R1,0
.org 0x1D07
    LDI R1,0x00 ; aster.c:1574      LDI R1,0
.org 0x1D0A
    POP16 RP1 ; aster.c:1575      POP16 RP1
.org 0x1D0C
    STX [RP1],R0 ; aster.c:1576      STX [RP1],R0
.org 0x1D0E
    LDI16 RP0,0xF214 ; aster.c:1577      LDI16 RP0,0xF214
.org 0x1D12
    PUSH16 RP0 ; aster.c:1578      PUSH16 RP0
.org 0x1D14
    LDI16 RP0,0x0000 ; aster.c:1579      LDI16 RP0,0x0000
.org 0x1D18
    LDI R1,0x00 ; aster.c:1580      LDI R1,0
.org 0x1D1B
    POP16 RP1 ; aster.c:1581      POP16 RP1
.org 0x1D1D
    STX [RP1],R0 ; aster.c:1582      STX [RP1],R0
.org 0x1D1F
    LDI16 RP0,0xF215 ; aster.c:1583      LDI16 RP0,0xF215
.org 0x1D23
    PUSH16 RP0 ; aster.c:1584      PUSH16 RP0
.org 0x1D25
    LDXI R0,[RP3+1] ; aster.c:1585      LDXI R0,[RP3+1]
.org 0x1D28
    LDI R1,0x00 ; aster.c:1586      LDI R1,0
.org 0x1D2B
    LDI R1,0x00 ; aster.c:1587      LDI R1,0
.org 0x1D2E
    POP16 RP1 ; aster.c:1588      POP16 RP1
.org 0x1D30
    STX [RP1],R0 ; aster.c:1589      STX [RP1],R0
.org 0x1D32
    LDI16 RP0,0xF216 ; aster.c:1590      LDI16 RP0,0xF216
.org 0x1D36
    PUSH16 RP0 ; aster.c:1591      PUSH16 RP0
.org 0x1D38
    LDXI R0,[RP3+2] ; aster.c:1592      LDXI R0,[RP3+2]
.org 0x1D3B
    LDI R1,0x00 ; aster.c:1593      LDI R1,0
.org 0x1D3E
    LDI R1,0x00 ; aster.c:1594      LDI R1,0
.org 0x1D41
    POP16 RP1 ; aster.c:1595      POP16 RP1
.org 0x1D43
    STX [RP1],R0 ; aster.c:1596      STX [RP1],R0
.org 0x1D45
    LDI16 RP0,0xF217 ; aster.c:1598      LDI16 RP0,0xF217
.org 0x1D49
    PUSH16 RP0 ; aster.c:1599      PUSH16 RP0
.org 0x1D4B
    LDXI R0,[RP3+3] ; aster.c:1600      LDXI R0,[RP3+3]
.org 0x1D4E
    LDI R1,0x00 ; aster.c:1601      LDI R1,0
.org 0x1D51
    LDI R1,0x00 ; aster.c:1602      LDI R1,0
.org 0x1D54
    POP16 RP1 ; aster.c:1603      POP16 RP1
.org 0x1D56
    STX [RP1],R0 ; aster.c:1604      STX [RP1],R0
.org 0x1D58
    LDI16 RP0,0xF218 ; aster.c:1605      LDI16 RP0,0xF218
.org 0x1D5C
    PUSH16 RP0 ; aster.c:1606      PUSH16 RP0
.org 0x1D5E
    LDXI R0,[RP3+4] ; aster.c:1607      LDXI R0,[RP3+4]
.org 0x1D61
    LDI R1,0x00 ; aster.c:1608      LDI R1,0
.org 0x1D64
    LDI R1,0x00 ; aster.c:1609      LDI R1,0
.org 0x1D67
    POP16 RP1 ; aster.c:1610      POP16 RP1
.org 0x1D69
    STX [RP1],R0 ; aster.c:1611      STX [RP1],R0
.org 0x1D6B
    LDI16 RP0,0xF219 ; aster.c:1612      LDI16 RP0,0xF219
.org 0x1D6F
    PUSH16 RP0 ; aster.c:1613      PUSH16 RP0
.org 0x1D71
    LDI16 RP0,0x00A0 ; aster.c:1614      LDI16 RP0,0x00A0
.org 0x1D75
    LDI R1,0x00 ; aster.c:1615      LDI R1,0
.org 0x1D78
    POP16 RP1 ; aster.c:1616      POP16 RP1
.org 0x1D7A
    STX [RP1],R0 ; aster.c:1617      STX [RP1],R0
.org 0x1D7C
    LDI16 RP0,0xF21A ; aster.c:1619      LDI16 RP0,0xF21A
.org 0x1D80
    PUSH16 RP0 ; aster.c:1620      PUSH16 RP0
.org 0x1D82
    LDI16 RP0,0x0000 ; aster.c:1621      LDI16 RP0,0x0000
.org 0x1D86
    LDI R1,0x00 ; aster.c:1622      LDI R1,0
.org 0x1D89
    POP16 RP1 ; aster.c:1623      POP16 RP1
.org 0x1D8B
    STX [RP1],R0 ; aster.c:1624      STX [RP1],R0
.org 0x1D8D
    LDI16 RP0,0xF21B ; aster.c:1625      LDI16 RP0,0xF21B
.org 0x1D91
    PUSH16 RP0 ; aster.c:1626      PUSH16 RP0
.org 0x1D93
    LDI16 RP0,0x000C ; aster.c:1627      LDI16 RP0,0x000C
.org 0x1D97
    LDI R1,0x00 ; aster.c:1628      LDI R1,0
.org 0x1D9A
    POP16 RP1 ; aster.c:1629      POP16 RP1
.org 0x1D9C
    STX [RP1],R0 ; aster.c:1630      STX [RP1],R0
.org 0x1D9E
    LDI16 RP0,0xF21C ; aster.c:1631      LDI16 RP0,0xF21C
.org 0x1DA2
    PUSH16 RP0 ; aster.c:1632      PUSH16 RP0
.org 0x1DA4
    LDI16 RP0,0x001E ; aster.c:1633      LDI16 RP0,0x001E
.org 0x1DA8
    LDI R1,0x00 ; aster.c:1634      LDI R1,0
.org 0x1DAB
    POP16 RP1 ; aster.c:1635      POP16 RP1
.org 0x1DAD
    STX [RP1],R0 ; aster.c:1636      STX [RP1],R0
.org 0x1DAF
    LDI16 RP0,0xF21D ; aster.c:1637      LDI16 RP0,0xF21D
.org 0x1DB3
    PUSH16 RP0 ; aster.c:1638      PUSH16 RP0
.org 0x1DB5
    LDI16 RP0,0x0004 ; aster.c:1639      LDI16 RP0,0x0004
.org 0x1DB9
    LDI R1,0x00 ; aster.c:1640      LDI R1,0
.org 0x1DBC
    POP16 RP1 ; aster.c:1641      POP16 RP1
.org 0x1DBE
    STX [RP1],R0 ; aster.c:1642      STX [RP1],R0
.org 0x1DC0
    LDI16 RP0,0xF21E ; aster.c:1644      LDI16 RP0,0xF21E
.org 0x1DC4
    PUSH16 RP0 ; aster.c:1645      PUSH16 RP0
.org 0x1DC6
    LDI16 RP0,0x00FF ; aster.c:1646      LDI16 RP0,0x00FF
.org 0x1DCA
    LDI R1,0x00 ; aster.c:1647      LDI R1,0
.org 0x1DCD
    POP16 RP1 ; aster.c:1648      POP16 RP1
.org 0x1DCF
    STX [RP1],R0 ; aster.c:1649      STX [RP1],R0
.org 0x1DD1
    LDI16 RP0,0xF21F ; aster.c:1650      LDI16 RP0,0xF21F
.org 0x1DD5
    PUSH16 RP0 ; aster.c:1651      PUSH16 RP0
.org 0x1DD7
    LDI16 RP0,0x0001 ; aster.c:1652      LDI16 RP0,0x0001
.org 0x1DDB
    LDI R1,0x00 ; aster.c:1653      LDI R1,0
.org 0x1DDE
    POP16 RP1 ; aster.c:1654      POP16 RP1
.org 0x1DE0
    STX [RP1],R0 ; aster.c:1655      STX [RP1],R0
.org 0x1DE2
    LDI16 RP0,0xF220 ; aster.c:1656      LDI16 RP0,0xF220
.org 0x1DE6
    PUSH16 RP0 ; aster.c:1657      PUSH16 RP0
.org 0x1DE8
    LDI16 RP0,0x0012 ; aster.c:1658      LDI16 RP0,0x0012
.org 0x1DEC
    LDI R1,0x00 ; aster.c:1659      LDI R1,0
.org 0x1DEF
    POP16 RP1 ; aster.c:1660      POP16 RP1
.org 0x1DF1
    STX [RP1],R0 ; aster.c:1661      STX [RP1],R0
.org 0x1DF3
    LDI16 RP0,0xF221 ; aster.c:1662      LDI16 RP0,0xF221
.org 0x1DF7
    PUSH16 RP0 ; aster.c:1663      PUSH16 RP0
.org 0x1DF9
    LDI16 RP0,0x0078 ; aster.c:1664      LDI16 RP0,0x0078
.org 0x1DFD
    LDI R1,0x00 ; aster.c:1665      LDI R1,0
.org 0x1E00
    POP16 RP1 ; aster.c:1666      POP16 RP1
.org 0x1E02
    STX [RP1],R0 ; aster.c:1667      STX [RP1],R0
.org 0x1E04
    LDI16 RP0,0xF222 ; aster.c:1668      LDI16 RP0,0xF222
.org 0x1E08
    PUSH16 RP0 ; aster.c:1669      PUSH16 RP0
.org 0x1E0A
    LDI16 RP0,0x0005 ; aster.c:1670      LDI16 RP0,0x0005
.org 0x1E0E
    LDI R1,0x00 ; aster.c:1671      LDI R1,0
.org 0x1E11
    POP16 RP1 ; aster.c:1672      POP16 RP1
.org 0x1E13
    STX [RP1],R0 ; aster.c:1673      STX [RP1],R0
.org 0x1E15
    LDI16 RP0,0x0000 ; aster.c:1675      LDI16 RP0,0
.org 0x1E19
    LDI16 RP1,0x0008 ; aster.c:1677      LDI16 RP1,8
.org 0x1E1D
    ADD16 RP3,RP1 ; aster.c:1678      ADD16 RP3,RP1
.org 0x1E1F
    RET ; aster.c:1679      RET
.org 0x1E20
    LDI16 RP1,0x000A ; aster.c:1683      LDI16 RP1,10
.org 0x1E24
    SUB16 RP3,RP1 ; aster.c:1684      SUB16 RP3,RP1
.org 0x1E26
    LDI16 RP1,0xA000 ; aster.c:1685      LDI16 RP1,0xA000
.org 0x1E2A
    CMP16 RP3,RP1 ; aster.c:1686      CMP16 RP3,RP1
.org 0x1E2C
    BHS +3 ; aster.c:1687      BHS +3
.org 0x1E2E
    JMP 0x3003 ; aster.c:1688      JMP __frame_fault
.org 0x1E31
    LDS16 RP0,[SP+4] ; aster.c:1689      LDS16 RP0,[SP+4]
.org 0x1E34
    STXI [RP3+0],R0 ; aster.c:1690      STXI [RP3+0],R0
.org 0x1E37
    LDS16 RP0,[SP+2] ; aster.c:1691      LDS16 RP0,[SP+2]
.org 0x1E3A
    STXI [RP3+1],R0 ; aster.c:1692      STXI [RP3+1],R0
.org 0x1E3D
    LDXI R0,[RP3+1] ; aster.c:1695      LDXI R0,[RP3+1]
.org 0x1E40
    LDI R1,0x00 ; aster.c:1696      LDI R1,0
.org 0x1E43
    LDI16 RP1,0x0003 ; aster.c:1697      LDI16 RP1,0x0003
.org 0x1E47
    CALL 0x3006 ; aster.c:1698      CALL __mul
.org 0x1E4A
    LDI R1,0x00 ; aster.c:1699      LDI R1,0
.org 0x1E4D
    LDI R1,0x00 ; aster.c:1700      LDI R1,0
.org 0x1E50
    STXI [RP3+2],R0 ; aster.c:1701      STXI [RP3+2],R0
.org 0x1E53
    LDI16 RP0,0xF202 ; aster.c:1703      LDI16 RP0,0xF202
.org 0x1E57
    PUSH16 RP0 ; aster.c:1704      PUSH16 RP0
.org 0x1E59
    LDXI R0,[RP3+0] ; aster.c:1705      LDXI R0,[RP3+0]
.org 0x1E5C
    LDI R1,0x00 ; aster.c:1706      LDI R1,0
.org 0x1E5F
    LDI R1,0x00 ; aster.c:1707      LDI R1,0
.org 0x1E62
    POP16 RP1 ; aster.c:1708      POP16 RP1
.org 0x1E64
    STX [RP1],R0 ; aster.c:1709      STX [RP1],R0
.org 0x1E66
    LDXI R0,[RP3+1] ; aster.c:1711      LDXI R0,[RP3+1]
.org 0x1E69
    LDI R1,0x00 ; aster.c:1712      LDI R1,0
.org 0x1E6C
    OR R0,R1 ; aster.c:1713      OR R0,R1
.org 0x1E6E
    LDI16 RP0,0x0000 ; aster.c:1714      LDI16 RP0,0
.org 0x1E72
    BNE +2 ; aster.c:1715      BNE +2
.org 0x1E74
    INC16 RP0 ; aster.c:1716      INC16 RP0
.org 0x1E76
    OR R0,R1 ; aster.c:1717      OR R0,R1
.org 0x1E78
    BEQ +24 ; aster.c:1718      BEQ L_168
.org 0x1E7A
    LDI16 RP0,0xF213 ; aster.c:1720      LDI16 RP0,0xF213
.org 0x1E7E
    PUSH16 RP0 ; aster.c:1721      PUSH16 RP0
.org 0x1E80
    LDI16 RP0,0x0004 ; aster.c:1722      LDI16 RP0,0x0004
.org 0x1E84
    LDI R1,0x00 ; aster.c:1723      LDI R1,0
.org 0x1E87
    POP16 RP1 ; aster.c:1724      POP16 RP1
.org 0x1E89
    STX [RP1],R0 ; aster.c:1725      STX [RP1],R0
.org 0x1E8B
    LDI16 RP0,0x0000 ; aster.c:1726      LDI16 RP0,0
.org 0x1E8F
    JMP 0x1F13 ; aster.c:1727      JMP L_164
.org 0x1E92
    LDI16 RP0,0xF210 ; aster.c:1731      LDI16 RP0,0xF210
.org 0x1E96
    PUSH16 RP0 ; aster.c:1732      PUSH16 RP0
.org 0x1E98
    LDI16 RP0,0x83EC ; aster.c:1733      LDI16 RP0,c_6E6F746573
.org 0x1E9C
    LDXI R2,[RP3+2] ; aster.c:1734      LDXI R2,[RP3+2]
.org 0x1E9F
    LDI R3,0x00 ; aster.c:1735      LDI R3,0
.org 0x1EA2
    ADD16 RP0,RP1 ; aster.c:1736      ADD16 RP0,RP1
.org 0x1EA4
    LDX R0,[RP0] ; aster.c:1737      LDX R0,[RP0]
.org 0x1EA6
    LDI R1,0x00 ; aster.c:1738      LDI R1,0
.org 0x1EA9
    LDI R1,0x00 ; aster.c:1739      LDI R1,0
.org 0x1EAC
    POP16 RP1 ; aster.c:1740      POP16 RP1
.org 0x1EAE
    STX [RP1],R0 ; aster.c:1741      STX [RP1],R0
.org 0x1EB0
    LDI16 RP0,0xF211 ; aster.c:1742      LDI16 RP0,0xF211
.org 0x1EB4
    PUSH16 RP0 ; aster.c:1743      PUSH16 RP0
.org 0x1EB6
    LDI16 RP0,0x83EC ; aster.c:1744      LDI16 RP0,c_6E6F746573
.org 0x1EBA
    PUSH16 RP0 ; aster.c:1745      PUSH16 RP0
.org 0x1EBC
    LDXI R0,[RP3+2] ; aster.c:1746      LDXI R0,[RP3+2]
.org 0x1EBF
    LDI R1,0x00 ; aster.c:1747      LDI R1,0
.org 0x1EC2
    INC16 RP0 ; aster.c:1748      INC16 RP0
.org 0x1EC4
    MOV16 RP1,RP0 ; aster.c:1749      MOV16 RP1,RP0
.org 0x1EC6
    POP16 RP0 ; aster.c:1750      POP16 RP0
.org 0x1EC8
    ADD16 RP0,RP1 ; aster.c:1751      ADD16 RP0,RP1
.org 0x1ECA
    LDX R0,[RP0] ; aster.c:1752      LDX R0,[RP0]
.org 0x1ECC
    LDI R1,0x00 ; aster.c:1753      LDI R1,0
.org 0x1ECF
    LDI R1,0x00 ; aster.c:1754      LDI R1,0
.org 0x1ED2
    POP16 RP1 ; aster.c:1755      POP16 RP1
.org 0x1ED4
    STX [RP1],R0 ; aster.c:1756      STX [RP1],R0
.org 0x1ED6
    LDI16 RP0,0xF212 ; aster.c:1757      LDI16 RP0,0xF212
.org 0x1EDA
    PUSH16 RP0 ; aster.c:1758      PUSH16 RP0
.org 0x1EDC
    LDI16 RP0,0x83EC ; aster.c:1759      LDI16 RP0,c_6E6F746573
.org 0x1EE0
    PUSH16 RP0 ; aster.c:1760      PUSH16 RP0
.org 0x1EE2
    LDXI R0,[RP3+2] ; aster.c:1761      LDXI R0,[RP3+2]
.org 0x1EE5
    LDI R1,0x00 ; aster.c:1762      LDI R1,0
.org 0x1EE8
    INC16 RP0 ; aster.c:1763      INC16 RP0
.org 0x1EEA
    INC16 RP0 ; aster.c:1764      INC16 RP0
.org 0x1EEC
    MOV16 RP1,RP0 ; aster.c:1765      MOV16 RP1,RP0
.org 0x1EEE
    POP16 RP0 ; aster.c:1766      POP16 RP0
.org 0x1EF0
    ADD16 RP0,RP1 ; aster.c:1767      ADD16 RP0,RP1
.org 0x1EF2
    LDX R0,[RP0] ; aster.c:1768      LDX R0,[RP0]
.org 0x1EF4
    LDI R1,0x00 ; aster.c:1769      LDI R1,0
.org 0x1EF7
    LDI R1,0x00 ; aster.c:1770      LDI R1,0
.org 0x1EFA
    POP16 RP1 ; aster.c:1771      POP16 RP1
.org 0x1EFC
    STX [RP1],R0 ; aster.c:1772      STX [RP1],R0
.org 0x1EFE
    LDI16 RP0,0xF213 ; aster.c:1773      LDI16 RP0,0xF213
.org 0x1F02
    PUSH16 RP0 ; aster.c:1774      PUSH16 RP0
.org 0x1F04
    LDI16 RP0,0x0003 ; aster.c:1775      LDI16 RP0,0x0003
.org 0x1F08
    LDI R1,0x00 ; aster.c:1776      LDI R1,0
.org 0x1F0B
    POP16 RP1 ; aster.c:1777      POP16 RP1
.org 0x1F0D
    STX [RP1],R0 ; aster.c:1778      STX [RP1],R0
.org 0x1F0F
    LDI16 RP0,0x0000 ; aster.c:1780      LDI16 RP0,0
.org 0x1F13
    LDI16 RP1,0x000A ; aster.c:1782      LDI16 RP1,10
.org 0x1F17
    ADD16 RP3,RP1 ; aster.c:1783      ADD16 RP3,RP1
.org 0x1F19
    RET ; aster.c:1784      RET
.org 0x1F1A
    LDI16 RP1,0x000A ; aster.c:1788      LDI16 RP1,10
.org 0x1F1E
    SUB16 RP3,RP1 ; aster.c:1789      SUB16 RP3,RP1
.org 0x1F20
    LDI16 RP1,0xA000 ; aster.c:1790      LDI16 RP1,0xA000
.org 0x1F24
    CMP16 RP3,RP1 ; aster.c:1791      CMP16 RP3,RP1
.org 0x1F26
    BHS +3 ; aster.c:1792      BHS +3
.org 0x1F28
    JMP 0x3003 ; aster.c:1793      JMP __frame_fault
.org 0x1F2B
    LD R0,[0x8458] ; aster.c:1796      LD R0,[c_62656174]
.org 0x1F2F
    LDI R1,0x00 ; aster.c:1797      LDI R1,0
.org 0x1F32
    OR R0,R1 ; aster.c:1798      OR R0,R1
.org 0x1F34
    BEQ +23 ; aster.c:1799      BEQ L_174
.org 0x1F36
    LD R0,[0x8458] ; aster.c:1801      LD R0,[c_62656174]
.org 0x1F3A
    LDI R1,0x00 ; aster.c:1802      LDI R1,0
.org 0x1F3D
    DEC16 RP0 ; aster.c:1803      DEC16 RP0
.org 0x1F3F
    LDI R1,0x00 ; aster.c:1804      LDI R1,0
.org 0x1F42
    ST [0x8458],R0 ; aster.c:1805      ST [c_62656174+0],R0
.org 0x1F46
    LDI16 RP0,0x0000 ; aster.c:1806      LDI16 RP0,0
.org 0x1F4A
    JMP 0x1FE4 ; aster.c:1807      JMP L_171
.org 0x1F4D
    LDI16 RP0,0x0009 ; aster.c:1811      LDI16 RP0,0x0009
.org 0x1F51
    LDI R1,0x00 ; aster.c:1812      LDI R1,0
.org 0x1F54
    ST [0x8458],R0 ; aster.c:1813      ST [c_62656174+0],R0
.org 0x1F58
    LDI16 RP0,0x0000 ; aster.c:1815      LDI16 RP0,0x0000
.org 0x1F5C
    LDI R1,0x00 ; aster.c:1816      LDI R1,0
.org 0x1F5F
    PUSH16 RP0 ; aster.c:1817      PUSH16 RP0
.org 0x1F61
    LDI16 RP0,0x841C ; aster.c:1818      LDI16 RP0,c_6D656C6F6479
.org 0x1F65
    LD R2,[0x8459] ; aster.c:1819      LD R2,[c_6D757369635F696E646578]
.org 0x1F69
    LDI R3,0x00 ; aster.c:1820      LDI R3,0
.org 0x1F6C
    ADD16 RP0,RP1 ; aster.c:1821      ADD16 RP0,RP1
.org 0x1F6E
    LDX R0,[RP0] ; aster.c:1822      LDX R0,[RP0]
.org 0x1F70
    LDI R1,0x00 ; aster.c:1823      LDI R1,0
.org 0x1F73
    LDI R1,0x00 ; aster.c:1824      LDI R1,0
.org 0x1F76
    PUSH16 RP0 ; aster.c:1825      PUSH16 RP0
.org 0x1F78
    CALL 0x1E20 ; aster.c:1826      CALL c_736F756E64
.org 0x1F7B
    ADJSP +4 ; aster.c:1827      ADJSP +4
.org 0x1F7D
    LD R0,[0x8459] ; aster.c:1829      LD R0,[c_6D757369635F696E646578]
.org 0x1F81
    LDI R1,0x00 ; aster.c:1830      LDI R1,0
.org 0x1F84
    ANDI R0,0x01 ; aster.c:1831      ANDI R0,1
.org 0x1F87
    LDI R1,0x00 ; aster.c:1832      LDI R1,0
.org 0x1F8A
    OR R0,R1 ; aster.c:1833      OR R0,R1
.org 0x1F8C
    LDI16 RP0,0x0000 ; aster.c:1834      LDI16 RP0,0
.org 0x1F90
    BNE +2 ; aster.c:1835      BNE +2
.org 0x1F92
    INC16 RP0 ; aster.c:1836      INC16 RP0
.org 0x1F94
    OR R0,R1 ; aster.c:1837      OR R0,R1
.org 0x1F96
    BEQ +47 ; aster.c:1838      BEQ L_177
.org 0x1F98
    LDI16 RP0,0x0001 ; aster.c:1840      LDI16 RP0,0x0001
.org 0x1F9C
    LDI R1,0x00 ; aster.c:1841      LDI R1,0
.org 0x1F9F
    PUSH16 RP0 ; aster.c:1842      PUSH16 RP0
.org 0x1FA1
    LDI16 RP0,0x843C ; aster.c:1843      LDI16 RP0,c_62617373
.org 0x1FA5
    PUSH16 RP0 ; aster.c:1844      PUSH16 RP0
.org 0x1FA7
    LD R0,[0x8459] ; aster.c:1845      LD R0,[c_6D757369635F696E646578]
.org 0x1FAB
    LDI R1,0x00 ; aster.c:1846      LDI R1,0
.org 0x1FAE
    SAR R1 ; aster.c:1847      SAR R1
.org 0x1FB0
    RCR R0 ; aster.c:1848      RCR R0
.org 0x1FB2
    MOV16 RP1,RP0 ; aster.c:1849      MOV16 RP1,RP0
.org 0x1FB4
    POP16 RP0 ; aster.c:1850      POP16 RP0
.org 0x1FB6
    ADD16 RP0,RP1 ; aster.c:1851      ADD16 RP0,RP1
.org 0x1FB8
    LDX R0,[RP0] ; aster.c:1852      LDX R0,[RP0]
.org 0x1FBA
    LDI R1,0x00 ; aster.c:1853      LDI R1,0
.org 0x1FBD
    LDI R1,0x00 ; aster.c:1854      LDI R1,0
.org 0x1FC0
    PUSH16 RP0 ; aster.c:1855      PUSH16 RP0
.org 0x1FC2
    CALL 0x1E20 ; aster.c:1856      CALL c_736F756E64
.org 0x1FC5
    ADJSP +4 ; aster.c:1857      ADJSP +4
.org 0x1FC7
    LD R0,[0x8459] ; aster.c:1860      LD R0,[c_6D757369635F696E646578]
.org 0x1FCB
    LDI R1,0x00 ; aster.c:1861      LDI R1,0
.org 0x1FCE
    INC16 RP0 ; aster.c:1862      INC16 RP0
.org 0x1FD0
    ANDI R0,0x1F ; aster.c:1863      ANDI R0,31
.org 0x1FD3
    LDI R1,0x00 ; aster.c:1864      LDI R1,0
.org 0x1FD6
    LDI R1,0x00 ; aster.c:1865      LDI R1,0
.org 0x1FD9
    LDI R1,0x00 ; aster.c:1866      LDI R1,0
.org 0x1FDC
    ST [0x8459],R0 ; aster.c:1867      ST [c_6D757369635F696E646578+0],R0
.org 0x1FE0
    LDI16 RP0,0x0000 ; aster.c:1869      LDI16 RP0,0
.org 0x1FE4
    LDI16 RP1,0x000A ; aster.c:1871      LDI16 RP1,10
.org 0x1FE8
    ADD16 RP3,RP1 ; aster.c:1872      ADD16 RP3,RP1
.org 0x1FEA
    RET ; aster.c:1873      RET
.org 0x1FEB
    LDI16 RP1,0x0008 ; aster.c:1877      LDI16 RP1,8
.org 0x1FEF
    SUB16 RP3,RP1 ; aster.c:1878      SUB16 RP3,RP1
.org 0x1FF1
    LDI16 RP1,0xA000 ; aster.c:1879      LDI16 RP1,0xA000
.org 0x1FF5
    CMP16 RP3,RP1 ; aster.c:1880      CMP16 RP3,RP1
.org 0x1FF7
    BHS +3 ; aster.c:1881      BHS +3
.org 0x1FF9
    JMP 0x3003 ; aster.c:1882      JMP __frame_fault
.org 0x1FFC
    LDI16 RP0,0x0018 ; aster.c:1885      LDI16 RP0,0x0018
.org 0x2000
    ST16 [0x845A],RP0 ; aster.c:1886      ST16 [c_7078+0],RP0
.org 0x2004
    LDI16 RP0,0x00C0 ; aster.c:1887      LDI16 RP0,0x00C0
.org 0x2008
    ST16 [0x845C],RP0 ; aster.c:1888      ST16 [c_7079+0],RP0
.org 0x200C
    LDI16 RP0,0x0000 ; aster.c:1889      LDI16 RP0,0x0000
.org 0x2010
    ST16 [0x845E],RP0 ; aster.c:1890      ST16 [c_7679+0],RP0
.org 0x2014
    LDI16 RP0,0x0000 ; aster.c:1891      LDI16 RP0,0x0000
.org 0x2018
    ST16 [0x8460],RP0 ; aster.c:1892      ST16 [c_63616D657261+0],RP0
.org 0x201C
    LDI16 RP0,0x0001 ; aster.c:1893      LDI16 RP0,0x0001
.org 0x2020
    LDI R1,0x00 ; aster.c:1894      LDI R1,0
.org 0x2023
    ST [0x8451],R0 ; aster.c:1895      ST [c_67726F756E646564+0],R0
.org 0x2027
    LDI16 RP0,0x003C ; aster.c:1896      LDI16 RP0,0x003C
.org 0x202B
    LDI R1,0x00 ; aster.c:1897      LDI R1,0
.org 0x202E
    ST [0x8452],R0 ; aster.c:1898      ST [c_696E76756C6E657261626C65+0],R0
.org 0x2032
    LDI16 RP0,0x0000 ; aster.c:1900      LDI16 RP0,0
.org 0x2036
    LDI16 RP1,0x0008 ; aster.c:1902      LDI16 RP1,8
.org 0x203A
    ADD16 RP3,RP1 ; aster.c:1903      ADD16 RP3,RP1
.org 0x203C
    RET ; aster.c:1904      RET
.org 0x203D
    LDI16 RP1,0x0008 ; aster.c:1908      LDI16 RP1,8
.org 0x2041
    SUB16 RP3,RP1 ; aster.c:1909      SUB16 RP3,RP1
.org 0x2043
    LDI16 RP1,0xA000 ; aster.c:1910      LDI16 RP1,0xA000
.org 0x2047
    CMP16 RP3,RP1 ; aster.c:1911      CMP16 RP3,RP1
.org 0x2049
    BHS +3 ; aster.c:1912      BHS +3
.org 0x204B
    JMP 0x3003 ; aster.c:1913      JMP __frame_fault
.org 0x204E
    LDI16 RP0,0x0000 ; aster.c:1916      LDI16 RP0,0x0000
.org 0x2052
    LDI R1,0x00 ; aster.c:1917      LDI R1,0
.org 0x2055
    ST [0x8450],R0 ; aster.c:1918      ST [c_636F6C6C6563746564+0],R0
.org 0x2059
    LDI16 RP0,0x0000 ; aster.c:1919      LDI16 RP0,0x0000
.org 0x205D
    LDI R1,0x00 ; aster.c:1920      LDI R1,0
.org 0x2060
    ST [0x844F],R0 ; aster.c:1921      ST [c_6372797374616C73+0],R0
.org 0x2064
    CALL 0x1FEB ; aster.c:1922      CALL c_7265737061776E
.org 0x2067
    LDI16 RP0,0x00E8 ; aster.c:1924      LDI16 RP0,0x00E8
.org 0x206B
    ST16 [0x8462],RP0 ; aster.c:1925      ST16 [c_656E656D7931+0],RP0
.org 0x206F
    LDI16 RP0,0x01A0 ; aster.c:1926      LDI16 RP0,0x01A0
.org 0x2073
    ST16 [0x8464],RP0 ; aster.c:1927      ST16 [c_656E656D7932+0],RP0
.org 0x2077
    LDI16 RP0,0x0001 ; aster.c:1928      LDI16 RP0,0x0001
.org 0x207B
    ST16 [0x8466],RP0 ; aster.c:1929      ST16 [c_64697231+0],RP0
.org 0x207F
    LDI16 RP0,0xFFFF ; aster.c:1930      LDI16 RP0,0xFFFF
.org 0x2083
    ST16 [0x8468],RP0 ; aster.c:1931      ST16 [c_64697232+0],RP0
.org 0x2087
    CALL 0x1996 ; aster.c:1933      CALL c_647261775F776F726C64
.org 0x208A
    CALL 0x14CB ; aster.c:1934      CALL c_636C6561725F73707269746573
.org 0x208D
    LDI16 RP0,0x0000 ; aster.c:1936      LDI16 RP0,0
.org 0x2091
    LDI16 RP1,0x0008 ; aster.c:1938      LDI16 RP1,8
.org 0x2095
    ADD16 RP3,RP1 ; aster.c:1939      ADD16 RP3,RP1
.org 0x2097
    RET ; aster.c:1940      RET
.org 0x2098
    LDI16 RP1,0x0012 ; aster.c:1944      LDI16 RP1,18
.org 0x209C
    SUB16 RP3,RP1 ; aster.c:1945      SUB16 RP3,RP1
.org 0x209E
    LDI16 RP1,0xA000 ; aster.c:1946      LDI16 RP1,0xA000
.org 0x20A2
    CMP16 RP3,RP1 ; aster.c:1947      CMP16 RP3,RP1
.org 0x20A4
    BHS +3 ; aster.c:1948      BHS +3
.org 0x20A6
    JMP 0x3003 ; aster.c:1949      JMP __frame_fault
.org 0x20A9
    LDI16 RP0,0x0000 ; aster.c:1952      LDI16 RP0,0x0000
.org 0x20AD
    LDI R1,0x00 ; aster.c:1953      LDI R1,0
.org 0x20B0
    ST [0x844C],R0 ; aster.c:1954      ST [c_7374617465+0],R0
.org 0x20B4
    LDI16 RP0,0x0000 ; aster.c:1955      LDI16 RP0,0x0000
.org 0x20B8
    LDI R1,0x00 ; aster.c:1956      LDI R1,0
.org 0x20BB
    ST [0x844D],R0 ; aster.c:1957      ST [c_6C6576656C+0],R0
.org 0x20BF
    CALL 0x1996 ; aster.c:1958      CALL c_647261775F776F726C64
.org 0x20C2
    CALL 0x14CB ; aster.c:1959      CALL c_636C6561725F73707269746573
.org 0x20C5
    LDI16 RP0,0x000E ; aster.c:1961      LDI16 RP0,0x000E
.org 0x20C9
    LDI R1,0x00 ; aster.c:1962      LDI R1,0
.org 0x20CC
    PUSH16 RP0 ; aster.c:1963      PUSH16 RP0
.org 0x20CE
    LDI16 RP0,0x0007 ; aster.c:1964      LDI16 RP0,0x0007
.org 0x20D2
    LDI R1,0x00 ; aster.c:1965      LDI R1,0
.org 0x20D5
    PUSH16 RP0 ; aster.c:1966      PUSH16 RP0
.org 0x20D7
    LDI16 RP0,0x301F ; aster.c:1967      LDI16 RP0,str_0
.org 0x20DB
    PUSH16 RP0 ; aster.c:1968      PUSH16 RP0
.org 0x20DD
    CALL 0x132D ; aster.c:1969      CALL c_746578745F6174
.org 0x20E0
    ADJSP +6 ; aster.c:1970      ADJSP +6
.org 0x20E2
    LDI16 RP0,0x000C ; aster.c:1972      LDI16 RP0,0x000C
.org 0x20E6
    LDI R1,0x00 ; aster.c:1973      LDI R1,0
.org 0x20E9
    PUSH16 RP0 ; aster.c:1974      PUSH16 RP0
.org 0x20EB
    LDI16 RP0,0x000A ; aster.c:1975      LDI16 RP0,0x000A
.org 0x20EF
    LDI R1,0x00 ; aster.c:1976      LDI R1,0
.org 0x20F2
    PUSH16 RP0 ; aster.c:1977      PUSH16 RP0
.org 0x20F4
    LDI16 RP0,0x302B ; aster.c:1978      LDI16 RP0,str_1
.org 0x20F8
    PUSH16 RP0 ; aster.c:1979      PUSH16 RP0
.org 0x20FA
    CALL 0x132D ; aster.c:1980      CALL c_746578745F6174
.org 0x20FD
    ADJSP +6 ; aster.c:1981      ADJSP +6
.org 0x20FF
    LDI16 RP0,0x0009 ; aster.c:1983      LDI16 RP0,0x0009
.org 0x2103
    LDI R1,0x00 ; aster.c:1984      LDI R1,0
.org 0x2106
    PUSH16 RP0 ; aster.c:1985      PUSH16 RP0
.org 0x2108
    LDI16 RP0,0x000C ; aster.c:1986      LDI16 RP0,0x000C
.org 0x210C
    LDI R1,0x00 ; aster.c:1987      LDI R1,0
.org 0x210F
    PUSH16 RP0 ; aster.c:1988      PUSH16 RP0
.org 0x2111
    LDI16 RP0,0x303B ; aster.c:1989      LDI16 RP0,str_2
.org 0x2115
    PUSH16 RP0 ; aster.c:1990      PUSH16 RP0
.org 0x2117
    CALL 0x132D ; aster.c:1991      CALL c_746578745F6174
.org 0x211A
    ADJSP +6 ; aster.c:1992      ADJSP +6
.org 0x211C
    LDI16 RP0,0x0008 ; aster.c:1994      LDI16 RP0,0x0008
.org 0x2120
    LDI R1,0x00 ; aster.c:1995      LDI R1,0
.org 0x2123
    PUSH16 RP0 ; aster.c:1996      PUSH16 RP0
.org 0x2125
    LDI16 RP0,0x000E ; aster.c:1997      LDI16 RP0,0x000E
.org 0x2129
    LDI R1,0x00 ; aster.c:1998      LDI R1,0
.org 0x212C
    PUSH16 RP0 ; aster.c:1999      PUSH16 RP0
.org 0x212E
    LDI16 RP0,0x304F ; aster.c:2000      LDI16 RP0,str_3
.org 0x2132
    PUSH16 RP0 ; aster.c:2001      PUSH16 RP0
.org 0x2134
    CALL 0x132D ; aster.c:2002      CALL c_746578745F6174
.org 0x2137
    ADJSP +6 ; aster.c:2003      ADJSP +6
.org 0x2139
    LDI16 RP0,0x000C ; aster.c:2005      LDI16 RP0,0x000C
.org 0x213D
    LDI R1,0x00 ; aster.c:2006      LDI R1,0
.org 0x2140
    PUSH16 RP0 ; aster.c:2007      PUSH16 RP0
.org 0x2142
    LDI16 RP0,0x0011 ; aster.c:2008      LDI16 RP0,0x0011
.org 0x2146
    LDI R1,0x00 ; aster.c:2009      LDI R1,0
.org 0x2149
    PUSH16 RP0 ; aster.c:2010      PUSH16 RP0
.org 0x214B
    LDI16 RP0,0x3067 ; aster.c:2011      LDI16 RP0,str_4
.org 0x214F
    PUSH16 RP0 ; aster.c:2012      PUSH16 RP0
.org 0x2151
    CALL 0x132D ; aster.c:2013      CALL c_746578745F6174
.org 0x2154
    ADJSP +6 ; aster.c:2014      ADJSP +6
.org 0x2156
    LDI16 RP0,0x0000 ; aster.c:2016      LDI16 RP0,0x0000
.org 0x215A
    LDI R1,0x00 ; aster.c:2017      LDI R1,0
.org 0x215D
    PUSH16 RP0 ; aster.c:2018      PUSH16 RP0
.org 0x215F
    LDI16 RP0,0x0098 ; aster.c:2019      LDI16 RP0,0x0098
.org 0x2163
    PUSH16 RP0 ; aster.c:2020      PUSH16 RP0
.org 0x2165
    LDI16 RP0,0x0090 ; aster.c:2021      LDI16 RP0,0x0090
.org 0x2169
    PUSH16 RP0 ; aster.c:2022      PUSH16 RP0
.org 0x216B
    LDI16 RP0,0x0008 ; aster.c:2023      LDI16 RP0,0x0008
.org 0x216F
    LDI R1,0x00 ; aster.c:2024      LDI R1,0
.org 0x2172
    PUSH16 RP0 ; aster.c:2025      PUSH16 RP0
.org 0x2174
    LDI16 RP0,0x0003 ; aster.c:2026      LDI16 RP0,0x0003
.org 0x2178
    LDI R1,0x00 ; aster.c:2027      LDI R1,0
.org 0x217B
    PUSH16 RP0 ; aster.c:2028      PUSH16 RP0
.org 0x217D
    LDI16 RP0,0x0000 ; aster.c:2029      LDI16 RP0,0x0000
.org 0x2181
    LDI R1,0x00 ; aster.c:2030      LDI R1,0
.org 0x2184
    PUSH16 RP0 ; aster.c:2031      PUSH16 RP0
.org 0x2186
    CALL 0x13C6 ; aster.c:2032      CALL c_737072697465
.org 0x2189
    ADJSP +12 ; aster.c:2033      ADJSP +12
.org 0x218B
    LDI16 RP0,0x0000 ; aster.c:2035      LDI16 RP0,0
.org 0x218F
    LDI16 RP1,0x0012 ; aster.c:2037      LDI16 RP1,18
.org 0x2193
    ADD16 RP3,RP1 ; aster.c:2038      ADD16 RP3,RP1
.org 0x2195
    RET ; aster.c:2039      RET
.org 0x2196
    LDI16 RP1,0x0008 ; aster.c:2043      LDI16 RP1,8
.org 0x219A
    SUB16 RP3,RP1 ; aster.c:2044      SUB16 RP3,RP1
.org 0x219C
    LDI16 RP1,0xA000 ; aster.c:2045      LDI16 RP1,0xA000
.org 0x21A0
    CMP16 RP3,RP1 ; aster.c:2046      CMP16 RP3,RP1
.org 0x21A2
    BHS +3 ; aster.c:2047      BHS +3
.org 0x21A4
    JMP 0x3003 ; aster.c:2048      JMP __frame_fault
.org 0x21A7
    LDI16 RP0,0x0000 ; aster.c:2051      LDI16 RP0,0x0000
.org 0x21AB
    LDI R1,0x00 ; aster.c:2052      LDI R1,0
.org 0x21AE
    ST [0x844D],R0 ; aster.c:2053      ST [c_6C6576656C+0],R0
.org 0x21B2
    LDI16 RP0,0x0003 ; aster.c:2054      LDI16 RP0,0x0003
.org 0x21B6
    LDI R1,0x00 ; aster.c:2055      LDI R1,0
.org 0x21B9
    ST [0x844E],R0 ; aster.c:2056      ST [c_6C69766573+0],R0
.org 0x21BD
    LDI16 RP0,0x0001 ; aster.c:2057      LDI16 RP0,0x0001
.org 0x21C1
    LDI R1,0x00 ; aster.c:2058      LDI R1,0
.org 0x21C4
    ST [0x844C],R0 ; aster.c:2059      ST [c_7374617465+0],R0
.org 0x21C8
    CALL 0x203D ; aster.c:2060      CALL c_73657475705F6C6576656C
.org 0x21CB
    LDI16 RP0,0x0000 ; aster.c:2062      LDI16 RP0,0
.org 0x21CF
    LDI16 RP1,0x0008 ; aster.c:2064      LDI16 RP1,8
.org 0x21D3
    ADD16 RP3,RP1 ; aster.c:2065      ADD16 RP3,RP1
.org 0x21D5
    RET ; aster.c:2066      RET
.org 0x21D6
    LDI16 RP1,0x000C ; aster.c:2070      LDI16 RP1,12
.org 0x21DA
    SUB16 RP3,RP1 ; aster.c:2071      SUB16 RP3,RP1
.org 0x21DC
    LDI16 RP1,0xA000 ; aster.c:2072      LDI16 RP1,0xA000
.org 0x21E0
    CMP16 RP3,RP1 ; aster.c:2073      CMP16 RP3,RP1
.org 0x21E2
    BHS +3 ; aster.c:2074      BHS +3
.org 0x21E4
    JMP 0x3003 ; aster.c:2075      JMP __frame_fault
.org 0x21E7
    LDS16 RP0,[SP+2] ; aster.c:2076      LDS16 RP0,[SP+2]
.org 0x21EA
    STXI [RP3+0],R0 ; aster.c:2077      STXI [RP3+0],R0
.org 0x21ED
    LDXI R0,[RP3+0] ; aster.c:2080      LDXI R0,[RP3+0]
.org 0x21F0
    LDI R1,0x00 ; aster.c:2081      LDI R1,0
.org 0x21F3
    OR R0,R1 ; aster.c:2082      OR R0,R1
.org 0x21F5
    BEQ +6 ; aster.c:2083      BEQ L_194
.org 0x21F7
    LDI16 RP0,0x0002 ; aster.c:2085      LDI16 RP0,0x0002
.org 0x21FB
    JR +4 ; aster.c:2086      JR L_195
.org 0x21FD
    LDI16 RP0,0x0003 ; aster.c:2088      LDI16 RP0,0x0003
.org 0x2201
    LDI R1,0x00 ; aster.c:2090      LDI R1,0
.org 0x2204
    ST [0x844C],R0 ; aster.c:2091      ST [c_7374617465+0],R0
.org 0x2208
    LDI16 RP0,0xF108 ; aster.c:2092      LDI16 RP0,0xF108
.org 0x220C
    PUSH16 RP0 ; aster.c:2093      PUSH16 RP0
.org 0x220E
    LDI16 RP0,0x0000 ; aster.c:2094      LDI16 RP0,0x0000
.org 0x2212
    LDI R1,0x00 ; aster.c:2095      LDI R1,0
.org 0x2215
    POP16 RP1 ; aster.c:2096      POP16 RP1
.org 0x2217
    STX [RP1],R0 ; aster.c:2097      STX [RP1],R0
.org 0x2219
    LDI16 RP0,0xF109 ; aster.c:2098      LDI16 RP0,0xF109
.org 0x221D
    PUSH16 RP0 ; aster.c:2099      PUSH16 RP0
.org 0x221F
    LDI16 RP0,0x0000 ; aster.c:2100      LDI16 RP0,0x0000
.org 0x2223
    LDI R1,0x00 ; aster.c:2101      LDI R1,0
.org 0x2226
    POP16 RP1 ; aster.c:2102      POP16 RP1
.org 0x2228
    STX [RP1],R0 ; aster.c:2103      STX [RP1],R0
.org 0x222A
    CALL 0x14CB ; aster.c:2105      CALL c_636C6561725F73707269746573
.org 0x222D
    CALL 0x1996 ; aster.c:2106      CALL c_647261775F776F726C64
.org 0x2230
    LDXI R0,[RP3+0] ; aster.c:2108      LDXI R0,[RP3+0]
.org 0x2233
    LDI R1,0x00 ; aster.c:2109      LDI R1,0
.org 0x2236
    OR R0,R1 ; aster.c:2110      OR R0,R1
.org 0x2238
    BEQ +31 ; aster.c:2111      BEQ L_196
.org 0x223A
    LDI16 RP0,0x000A ; aster.c:2113      LDI16 RP0,0x000A
.org 0x223E
    LDI R1,0x00 ; aster.c:2114      LDI R1,0
.org 0x2241
    PUSH16 RP0 ; aster.c:2115      PUSH16 RP0
.org 0x2243
    LDI16 RP0,0x0009 ; aster.c:2116      LDI16 RP0,0x0009
.org 0x2247
    LDI R1,0x00 ; aster.c:2117      LDI R1,0
.org 0x224A
    PUSH16 RP0 ; aster.c:2118      PUSH16 RP0
.org 0x224C
    LDI16 RP0,0x3073 ; aster.c:2119      LDI16 RP0,str_5
.org 0x2250
    PUSH16 RP0 ; aster.c:2120      PUSH16 RP0
.org 0x2252
    CALL 0x132D ; aster.c:2121      CALL c_746578745F6174
.org 0x2255
    ADJSP +6 ; aster.c:2122      ADJSP +6
.org 0x2257
    JR +29 ; aster.c:2123      JR L_197
.org 0x2259
    LDI16 RP0,0x000F ; aster.c:2126      LDI16 RP0,0x000F
.org 0x225D
    LDI R1,0x00 ; aster.c:2127      LDI R1,0
.org 0x2260
    PUSH16 RP0 ; aster.c:2128      PUSH16 RP0
.org 0x2262
    LDI16 RP0,0x0009 ; aster.c:2129      LDI16 RP0,0x0009
.org 0x2266
    LDI R1,0x00 ; aster.c:2130      LDI R1,0
.org 0x2269
    PUSH16 RP0 ; aster.c:2131      PUSH16 RP0
.org 0x226B
    LDI16 RP0,0x3083 ; aster.c:2132      LDI16 RP0,str_6
.org 0x226F
    PUSH16 RP0 ; aster.c:2133      PUSH16 RP0
.org 0x2271
    CALL 0x132D ; aster.c:2134      CALL c_746578745F6174
.org 0x2274
    ADJSP +6 ; aster.c:2135      ADJSP +6
.org 0x2276
    LDI16 RP0,0x000A ; aster.c:2138      LDI16 RP0,0x000A
.org 0x227A
    LDI R1,0x00 ; aster.c:2139      LDI R1,0
.org 0x227D
    PUSH16 RP0 ; aster.c:2140      PUSH16 RP0
.org 0x227F
    LDI16 RP0,0x000D ; aster.c:2141      LDI16 RP0,0x000D
.org 0x2283
    LDI R1,0x00 ; aster.c:2142      LDI R1,0
.org 0x2286
    PUSH16 RP0 ; aster.c:2143      PUSH16 RP0
.org 0x2288
    LDI16 RP0,0x308D ; aster.c:2144      LDI16 RP0,str_7
.org 0x228C
    PUSH16 RP0 ; aster.c:2145      PUSH16 RP0
.org 0x228E
    CALL 0x132D ; aster.c:2146      CALL c_746578745F6174
.org 0x2291
    ADJSP +6 ; aster.c:2147      ADJSP +6
.org 0x2293
    LDI16 RP0,0x0000 ; aster.c:2149      LDI16 RP0,0
.org 0x2297
    LDI16 RP1,0x000C ; aster.c:2151      LDI16 RP1,12
.org 0x229B
    ADD16 RP3,RP1 ; aster.c:2152      ADD16 RP3,RP1
.org 0x229D
    RET ; aster.c:2153      RET
.org 0x229E
    LDI16 RP1,0x000A ; aster.c:2157      LDI16 RP1,10
.org 0x22A2
    SUB16 RP3,RP1 ; aster.c:2158      SUB16 RP3,RP1
.org 0x22A4
    LDI16 RP1,0xA000 ; aster.c:2159      LDI16 RP1,0xA000
.org 0x22A8
    CMP16 RP3,RP1 ; aster.c:2160      CMP16 RP3,RP1
.org 0x22AA
    BHS +3 ; aster.c:2161      BHS +3
.org 0x22AC
    JMP 0x3003 ; aster.c:2162      JMP __frame_fault
.org 0x22AF
    LD R0,[0x844E] ; aster.c:2165      LD R0,[c_6C69766573]
.org 0x22B3
    LDI R1,0x00 ; aster.c:2166      LDI R1,0
.org 0x22B6
    OR R0,R1 ; aster.c:2167      OR R0,R1
.org 0x22B8
    LDI16 RP0,0x0000 ; aster.c:2168      LDI16 RP0,0
.org 0x22BC
    BNE +2 ; aster.c:2169      BNE +2
.org 0x22BE
    INC16 RP0 ; aster.c:2170      INC16 RP0
.org 0x22C0
    OR R0,R1 ; aster.c:2171      OR R0,R1
.org 0x22C2
    BEQ +6 ; aster.c:2172      BEQ L_201
.org 0x22C4
    LDI16 RP0,0x0000 ; aster.c:2174      LDI16 RP0,0
.org 0x22C8
    JR +87 ; aster.c:2175      JR L_198
.org 0x22CA
    LD R0,[0x844E] ; aster.c:2178      LD R0,[c_6C69766573]
.org 0x22CE
    LDI R1,0x00 ; aster.c:2179      LDI R1,0
.org 0x22D1
    DEC16 RP0 ; aster.c:2180      DEC16 RP0
.org 0x22D3
    LDI R1,0x00 ; aster.c:2181      LDI R1,0
.org 0x22D6
    ST [0x844E],R0 ; aster.c:2182      ST [c_6C69766573+0],R0
.org 0x22DA
    LDI16 RP0,0x0002 ; aster.c:2183      LDI16 RP0,0x0002
.org 0x22DE
    LDI R1,0x00 ; aster.c:2184      LDI R1,0
.org 0x22E1
    PUSH16 RP0 ; aster.c:2185      PUSH16 RP0
.org 0x22E3
    LDI16 RP0,0x0001 ; aster.c:2186      LDI16 RP0,0x0001
.org 0x22E7
    LDI R1,0x00 ; aster.c:2187      LDI R1,0
.org 0x22EA
    PUSH16 RP0 ; aster.c:2188      PUSH16 RP0
.org 0x22EC
    CALL 0x1E20 ; aster.c:2189      CALL c_736F756E64
.org 0x22EF
    ADJSP +4 ; aster.c:2190      ADJSP +4
.org 0x22F1
    LD R0,[0x844E] ; aster.c:2192      LD R0,[c_6C69766573]
.org 0x22F5
    LDI R1,0x00 ; aster.c:2193      LDI R1,0
.org 0x22F8
    OR R0,R1 ; aster.c:2194      OR R0,R1
.org 0x22FA
    LDI16 RP0,0x0000 ; aster.c:2195      LDI16 RP0,0
.org 0x22FE
    BNE +2 ; aster.c:2196      BNE +2
.org 0x2300
    INC16 RP0 ; aster.c:2197      INC16 RP0
.org 0x2302
    OR R0,R1 ; aster.c:2198      OR R0,R1
.org 0x2304
    BEQ +20 ; aster.c:2199      BEQ L_203
.org 0x2306
    LDI16 RP0,0x0000 ; aster.c:2201      LDI16 RP0,0x0000
.org 0x230A
    LDI R1,0x00 ; aster.c:2202      LDI R1,0
.org 0x230D
    PUSH16 RP0 ; aster.c:2203      PUSH16 RP0
.org 0x230F
    CALL 0x21D6 ; aster.c:2204      CALL c_656E645F67616D65
.org 0x2312
    ADJSP +2 ; aster.c:2205      ADJSP +2
.org 0x2314
    LDI16 RP0,0x0000 ; aster.c:2206      LDI16 RP0,0
.org 0x2318
    JR +7 ; aster.c:2207      JR L_198
.org 0x231A
    CALL 0x1FEB ; aster.c:2211      CALL c_7265737061776E
.org 0x231D
    LDI16 RP0,0x0000 ; aster.c:2213      LDI16 RP0,0
.org 0x2321
    LDI16 RP1,0x000A ; aster.c:2215      LDI16 RP1,10
.org 0x2325
    ADD16 RP3,RP1 ; aster.c:2216      ADD16 RP3,RP1
.org 0x2327
    RET ; aster.c:2217      RET
.org 0x2328
    LDI16 RP1,0x0008 ; aster.c:2221      LDI16 RP1,8
.org 0x232C
    SUB16 RP3,RP1 ; aster.c:2222      SUB16 RP3,RP1
.org 0x232E
    LDI16 RP1,0xA000 ; aster.c:2223      LDI16 RP1,0xA000
.org 0x2332
    CMP16 RP3,RP1 ; aster.c:2224      CMP16 RP3,RP1
.org 0x2334
    BHS +3 ; aster.c:2225      BHS +3
.org 0x2336
    JMP 0x3003 ; aster.c:2226      JMP __frame_fault
.org 0x2339
    LDS16 RP0,[SP+4] ; aster.c:2227      LDS16 RP0,[SP+4]
.org 0x233C
    STXI16 [RP3+0],RP0 ; aster.c:2228      STXI16 [RP3+0],RP0
.org 0x233F
    LDS16 RP0,[SP+2] ; aster.c:2229      LDS16 RP0,[SP+2]
.org 0x2342
    STXI16 [RP3+2],RP0 ; aster.c:2230      STXI16 [RP3+2],RP0
.org 0x2345
    LDXI16 RP0,[RP3+0] ; aster.c:2232      LDXI16 RP0,[RP3+0]
.org 0x2348
    LDXI16 RP1,[RP3+2] ; aster.c:2233      LDXI16 RP1,[RP3+2]
.org 0x234B
    CMP16 RP0,RP1 ; aster.c:2234      CMP16 RP0,RP1
.org 0x234D
    BLE +10 ; aster.c:2235      BLE L_209
.org 0x234F
    LDXI16 RP0,[RP3+0] ; aster.c:2237      LDXI16 RP0,[RP3+0]
.org 0x2352
    LDXI16 RP1,[RP3+2] ; aster.c:2238      LDXI16 RP1,[RP3+2]
.org 0x2355
    SUB16 RP0,RP1 ; aster.c:2239      SUB16 RP0,RP1
.org 0x2357
    JR +14 ; aster.c:2240      JR L_206
.org 0x2359
    LDXI16 RP0,[RP3+2] ; aster.c:2242      LDXI16 RP0,[RP3+2]
.org 0x235C
    LDXI16 RP1,[RP3+0] ; aster.c:2243      LDXI16 RP1,[RP3+0]
.org 0x235F
    SUB16 RP0,RP1 ; aster.c:2244      SUB16 RP0,RP1
.org 0x2361
    JR +4 ; aster.c:2245      JR L_206
.org 0x2363
    LDI16 RP0,0x0000 ; aster.c:2247      LDI16 RP0,0
.org 0x2367
    LDI16 RP1,0x0008 ; aster.c:2249      LDI16 RP1,8
.org 0x236B
    ADD16 RP3,RP1 ; aster.c:2250      ADD16 RP3,RP1
.org 0x236D
    RET ; aster.c:2251      RET
.org 0x236E
    LDI16 RP1,0x000F ; aster.c:2255      LDI16 RP1,15
.org 0x2372
    SUB16 RP3,RP1 ; aster.c:2256      SUB16 RP3,RP1
.org 0x2374
    LDI16 RP1,0xA000 ; aster.c:2257      LDI16 RP1,0xA000
.org 0x2378
    CMP16 RP3,RP1 ; aster.c:2258      CMP16 RP3,RP1
.org 0x237A
    BHS +3 ; aster.c:2259      BHS +3
.org 0x237C
    JMP 0x3003 ; aster.c:2260      JMP __frame_fault
.org 0x237F
    LDS16 RP0,[SP+4] ; aster.c:2261      LDS16 RP0,[SP+4]
.org 0x2382
    STXI [RP3+0],R0 ; aster.c:2262      STXI [RP3+0],R0
.org 0x2385
    LDS16 RP0,[SP+2] ; aster.c:2263      LDS16 RP0,[SP+2]
.org 0x2388
    STXI [RP3+1],R0 ; aster.c:2264      STXI [RP3+1],R0
.org 0x238B
    LD R0,[0x8452] ; aster.c:2275      LD R0,[c_696E76756C6E657261626C65]
.org 0x238F
    LDI R1,0x00 ; aster.c:2276      LDI R1,0
.org 0x2392
    OR R0,R1 ; aster.c:2277      OR R0,R1
.org 0x2394
    BEQ +16 ; aster.c:2278      BEQ L_222
.org 0x2396
    LD R0,[0x8452] ; aster.c:2280      LD R0,[c_696E76756C6E657261626C65]
.org 0x239A
    LDI R1,0x00 ; aster.c:2281      LDI R1,0
.org 0x239D
    DEC16 RP0 ; aster.c:2282      DEC16 RP0
.org 0x239F
    LDI R1,0x00 ; aster.c:2283      LDI R1,0
.org 0x23A2
    ST [0x8452],R0 ; aster.c:2284      ST [c_696E76756C6E657261626C65+0],R0
.org 0x23A6
    LDXI R0,[RP3+0] ; aster.c:2287      LDXI R0,[RP3+0]
.org 0x23A9
    LDI R1,0x00 ; aster.c:2288      LDI R1,0
.org 0x23AC
    ANDI R0,0x40 ; aster.c:2289      ANDI R0,64
.org 0x23AF
    LDI R1,0x00 ; aster.c:2290      LDI R1,0
.org 0x23B2
    OR R0,R1 ; aster.c:2291      OR R0,R1
.org 0x23B4
    BEQ +63 ; aster.c:2292      BEQ L_224
.org 0x23B6
    LD16 RP0,[0x845A] ; aster.c:2294      LD16 RP0,[c_7078]
.org 0x23BA
    LDI16 RP1,0x0002 ; aster.c:2295      LDI16 RP1,0x0002
.org 0x23BE
    CMP16 RP0,RP1 ; aster.c:2296      CMP16 RP0,RP1
.org 0x23C0
    BLE +16 ; aster.c:2297      BLE L_227
.org 0x23C2
    LD16 RP0,[0x845A] ; aster.c:2299      LD16 RP0,[c_7078]
.org 0x23C6
    LDI16 RP1,0x0003 ; aster.c:2300      LDI16 RP1,0x0003
.org 0x23CA
    SUB16 RP0,RP1 ; aster.c:2301      SUB16 RP0,RP1
.org 0x23CC
    ST16 [0x845A],RP0 ; aster.c:2302      ST16 [c_7078+0],RP0
.org 0x23D0
    JR +8 ; aster.c:2303      JR L_228
.org 0x23D2
    LDI16 RP0,0x0000 ; aster.c:2305      LDI16 RP0,0x0000
.org 0x23D6
    ST16 [0x845A],RP0 ; aster.c:2306      ST16 [c_7078+0],RP0
.org 0x23DA
    LDI16 RP0,0x0020 ; aster.c:2308      LDI16 RP0,0x0020
.org 0x23DE
    LDI R1,0x00 ; aster.c:2309      LDI R1,0
.org 0x23E1
    ST [0x8454],R0 ; aster.c:2310      ST [c_66616365+0],R0
.org 0x23E5
    LD R0,[0x8453] ; aster.c:2311      LD R0,[c_77616C6B]
.org 0x23E9
    LDI R1,0x00 ; aster.c:2312      LDI R1,0
.org 0x23EC
    INC16 RP0 ; aster.c:2313      INC16 RP0
.org 0x23EE
    LDI R1,0x00 ; aster.c:2314      LDI R1,0
.org 0x23F1
    ST [0x8453],R0 ; aster.c:2315      ST [c_77616C6B+0],R0
.org 0x23F5
    LDXI R0,[RP3+0] ; aster.c:2319      LDXI R0,[RP3+0]
.org 0x23F8
    LDI R1,0x00 ; aster.c:2320      LDI R1,0
.org 0x23FB
    ANDI R0,0x80 ; aster.c:2321      ANDI R0,128
.org 0x23FE
    LDI R1,0x00 ; aster.c:2322      LDI R1,0
.org 0x2401
    OR R0,R1 ; aster.c:2323      OR R0,R1
.org 0x2403
    BEQ +53 ; aster.c:2324      BEQ L_229
.org 0x2405
    LD16 RP0,[0x845A] ; aster.c:2326      LD16 RP0,[c_7078]
.org 0x2409
    LDI16 RP1,0x01ED ; aster.c:2327      LDI16 RP1,0x01ED
.org 0x240D
    CMP16 RP0,RP1 ; aster.c:2328      CMP16 RP0,RP1
.org 0x240F
    BGE +14 ; aster.c:2329      BGE L_232
.org 0x2411
    LD16 RP0,[0x845A] ; aster.c:2331      LD16 RP0,[c_7078]
.org 0x2415
    LDI16 RP1,0x0003 ; aster.c:2332      LDI16 RP1,0x0003
.org 0x2419
    ADD16 RP0,RP1 ; aster.c:2333      ADD16 RP0,RP1
.org 0x241B
    ST16 [0x845A],RP0 ; aster.c:2334      ST16 [c_7078+0],RP0
.org 0x241F
    LDI16 RP0,0x0000 ; aster.c:2336      LDI16 RP0,0x0000
.org 0x2423
    LDI R1,0x00 ; aster.c:2337      LDI R1,0
.org 0x2426
    ST [0x8454],R0 ; aster.c:2338      ST [c_66616365+0],R0
.org 0x242A
    LD R0,[0x8453] ; aster.c:2339      LD R0,[c_77616C6B]
.org 0x242E
    LDI R1,0x00 ; aster.c:2340      LDI R1,0
.org 0x2431
    INC16 RP0 ; aster.c:2341      INC16 RP0
.org 0x2433
    LDI R1,0x00 ; aster.c:2342      LDI R1,0
.org 0x2436
    ST [0x8453],R0 ; aster.c:2343      ST [c_77616C6B+0],R0
.org 0x243A
    LDXI R0,[RP3+1] ; aster.c:2347      LDXI R0,[RP3+1]
.org 0x243D
    LDI R1,0x00 ; aster.c:2348      LDI R1,0
.org 0x2440
    OR R0,R1 ; aster.c:2349      OR R0,R1
.org 0x2442
    BEQ +29 ; aster.c:2350      BEQ L_238
.org 0x2444
    LD R0,[0x8456] ; aster.c:2352      LD R0,[c_70726576696F75735F6A756D70]
.org 0x2448
    LDI R1,0x00 ; aster.c:2353      LDI R1,0
.org 0x244B
    OR R0,R1 ; aster.c:2354      OR R0,R1
.org 0x244D
    LDI16 RP0,0x0000 ; aster.c:2355      LDI16 RP0,0
.org 0x2451
    BNE +2 ; aster.c:2356      BNE +2
.org 0x2453
    INC16 RP0 ; aster.c:2357      INC16 RP0
.org 0x2455
    OR R0,R1 ; aster.c:2358      OR R0,R1
.org 0x2457
    LDI16 RP0,0x0000 ; aster.c:2359      LDI16 RP0,0
.org 0x245B
    BEQ +2 ; aster.c:2360      BEQ +2
.org 0x245D
    INC16 RP0 ; aster.c:2361      INC16 RP0
.org 0x245F
    JR +4 ; aster.c:2362      JR L_239
.org 0x2461
    LDI16 RP0,0x0000 ; aster.c:2364      LDI16 RP0,0
.org 0x2465
    OR R0,R1 ; aster.c:2366      OR R0,R1
.org 0x2467
    BEQ +19 ; aster.c:2367      BEQ L_236
.org 0x2469
    LD R0,[0x8451] ; aster.c:2369      LD R0,[c_67726F756E646564]
.org 0x246D
    LDI R1,0x00 ; aster.c:2370      LDI R1,0
.org 0x2470
    OR R0,R1 ; aster.c:2371      OR R0,R1
.org 0x2472
    LDI16 RP0,0x0000 ; aster.c:2372      LDI16 RP0,0
.org 0x2476
    BEQ +2 ; aster.c:2373      BEQ +2
.org 0x2478
    INC16 RP0 ; aster.c:2374      INC16 RP0
.org 0x247A
    JR +4 ; aster.c:2375      JR L_237
.org 0x247C
    LDI16 RP0,0x0000 ; aster.c:2377      LDI16 RP0,0
.org 0x2480
    OR R0,R1 ; aster.c:2379      OR R0,R1
.org 0x2482
    BEQ +42 ; aster.c:2380      BEQ L_234
.org 0x2484
    LDI16 RP0,0xFFF6 ; aster.c:2382      LDI16 RP0,0xFFF6
.org 0x2488
    ST16 [0x845E],RP0 ; aster.c:2383      ST16 [c_7679+0],RP0
.org 0x248C
    LDI16 RP0,0x0000 ; aster.c:2384      LDI16 RP0,0x0000
.org 0x2490
    LDI R1,0x00 ; aster.c:2385      LDI R1,0
.org 0x2493
    ST [0x8451],R0 ; aster.c:2386      ST [c_67726F756E646564+0],R0
.org 0x2497
    LDI16 RP0,0x0002 ; aster.c:2387      LDI16 RP0,0x0002
.org 0x249B
    LDI R1,0x00 ; aster.c:2388      LDI R1,0
.org 0x249E
    PUSH16 RP0 ; aster.c:2389      PUSH16 RP0
.org 0x24A0
    LDI16 RP0,0x0006 ; aster.c:2390      LDI16 RP0,0x0006
.org 0x24A4
    LDI R1,0x00 ; aster.c:2391      LDI R1,0
.org 0x24A7
    PUSH16 RP0 ; aster.c:2392      PUSH16 RP0
.org 0x24A9
    CALL 0x1E20 ; aster.c:2393      CALL c_736F756E64
.org 0x24AC
    ADJSP +4 ; aster.c:2394      ADJSP +4
.org 0x24AE
    LDXI R0,[RP3+1] ; aster.c:2398      LDXI R0,[RP3+1]
.org 0x24B1
    LDI R1,0x00 ; aster.c:2399      LDI R1,0
.org 0x24B4
    LDI R1,0x00 ; aster.c:2400      LDI R1,0
.org 0x24B7
    ST [0x8456],R0 ; aster.c:2401      ST [c_70726576696F75735F6A756D70+0],R0
.org 0x24BB
    LD16 RP0,[0x845C] ; aster.c:2403      LD16 RP0,[c_7079]
.org 0x24BF
    LDI16 RP1,0x0010 ; aster.c:2404      LDI16 RP1,0x0010
.org 0x24C3
    ADD16 RP0,RP1 ; aster.c:2405      ADD16 RP0,RP1
.org 0x24C5
    STXI16 [RP3+2],RP0 ; aster.c:2406      STXI16 [RP3+2],RP0
.org 0x24C8
    LD16 RP0,[0x845C] ; aster.c:2407      LD16 RP0,[c_7079]
.org 0x24CC
    LD16 RP1,[0x845E] ; aster.c:2408      LD16 RP1,[c_7679]
.org 0x24D0
    ADD16 RP0,RP1 ; aster.c:2409      ADD16 RP0,RP1
.org 0x24D2
    ST16 [0x845C],RP0 ; aster.c:2410      ST16 [c_7079+0],RP0
.org 0x24D6
    LD16 RP0,[0x845C] ; aster.c:2411      LD16 RP0,[c_7079]
.org 0x24DA
    LDI16 RP1,0x0010 ; aster.c:2412      LDI16 RP1,0x0010
.org 0x24DE
    ADD16 RP0,RP1 ; aster.c:2413      ADD16 RP0,RP1
.org 0x24E0
    STXI16 [RP3+4],RP0 ; aster.c:2414      STXI16 [RP3+4],RP0
.org 0x24E3
    LD16 RP0,[0x845A] ; aster.c:2416      LD16 RP0,[c_7078]
.org 0x24E7
    LDI16 RP1,0x0008 ; aster.c:2417      LDI16 RP1,0x0008
.org 0x24EB
    ADD16 RP0,RP1 ; aster.c:2418      ADD16 RP0,RP1
.org 0x24ED
    STXI16 [RP3+6],RP0 ; aster.c:2419      STXI16 [RP3+6],RP0
.org 0x24F0
    LDXI16 RP0,[RP3+6] ; aster.c:2420      LDXI16 RP0,[RP3+6]
.org 0x24F3
    SAR R1 ; aster.c:2421      SAR R1
.org 0x24F5
    RCR R0 ; aster.c:2422      RCR R0
.org 0x24F7
    SAR R1 ; aster.c:2423      SAR R1
.org 0x24F9
    RCR R0 ; aster.c:2424      RCR R0
.org 0x24FB
    SAR R1 ; aster.c:2425      SAR R1
.org 0x24FD
    RCR R0 ; aster.c:2426      RCR R0
.org 0x24FF
    LDI R1,0x00 ; aster.c:2427      LDI R1,0
.org 0x2502
    LDI R1,0x00 ; aster.c:2428      LDI R1,0
.org 0x2505
    STXI [RP3+8],R0 ; aster.c:2429      STXI [RP3+8],R0
.org 0x2508
    LDI16 RP0,0x0000 ; aster.c:2431      LDI16 RP0,0x0000
.org 0x250C
    LDI R1,0x00 ; aster.c:2432      LDI R1,0
.org 0x250F
    ST [0x8451],R0 ; aster.c:2433      ST [c_67726F756E646564+0],R0
.org 0x2513
    LD16 RP0,[0x845E] ; aster.c:2435      LD16 RP0,[c_7679]
.org 0x2517
    LDI16 RP1,0x0000 ; aster.c:2436      LDI16 RP1,0x0000
.org 0x251B
    CMP16 RP0,RP1 ; aster.c:2437      CMP16 RP0,RP1
.org 0x251D
    BGE +3 ; aster.c:2438      BGE +3
.org 0x251F
    JMP 0x2611 ; aster.c:2439      JMP L_241
.org 0x2522
    LDXI16 RP0,[RP3+2] ; aster.c:2441      LDXI16 RP0,[RP3+2]
.org 0x2525
    LDI16 RP1,0x00B0 ; aster.c:2442      LDI16 RP1,0x00B0
.org 0x2529
    CMP16 RP0,RP1 ; aster.c:2443      CMP16 RP0,RP1
.org 0x252B
    BGT +31 ; aster.c:2444      BGT L_248
.org 0x252D
    LDXI16 RP0,[RP3+4] ; aster.c:2446      LDXI16 RP0,[RP3+4]
.org 0x2530
    LDI16 RP1,0x00B0 ; aster.c:2447      LDI16 RP1,0x00B0
.org 0x2534
    CMP16 RP0,RP1 ; aster.c:2448      CMP16 RP0,RP1
.org 0x2536
    LDI16 RP0,0x0001 ; aster.c:2449      LDI16 RP0,1
.org 0x253A
    BGE +4 ; aster.c:2450      BGE +4
.org 0x253C
    LDI16 RP0,0x0000 ; aster.c:2451      LDI16 RP0,0
.org 0x2540
    OR R0,R1 ; aster.c:2452      OR R0,R1
.org 0x2542
    LDI16 RP0,0x0000 ; aster.c:2453      LDI16 RP0,0
.org 0x2546
    BEQ +2 ; aster.c:2454      BEQ +2
.org 0x2548
    INC16 RP0 ; aster.c:2455      INC16 RP0
.org 0x254A
    JR +4 ; aster.c:2456      JR L_249
.org 0x254C
    LDI16 RP0,0x0000 ; aster.c:2458      LDI16 RP0,0
.org 0x2550
    OR R0,R1 ; aster.c:2460      OR R0,R1
.org 0x2552
    BEQ +28 ; aster.c:2461      BEQ L_246
.org 0x2554
    LDXI R0,[RP3+8] ; aster.c:2463      LDXI R0,[RP3+8]
.org 0x2557
    LDI R1,0x00 ; aster.c:2464      LDI R1,0
.org 0x255A
    LDI R1,0x00 ; aster.c:2465      LDI R1,0
.org 0x255D
    PUSH16 RP0 ; aster.c:2466      PUSH16 RP0
.org 0x255F
    CALL 0x188C ; aster.c:2467      CALL c_6C65646765
.org 0x2562
    ADJSP +2 ; aster.c:2468      ADJSP +2
.org 0x2564
    OR R0,R1 ; aster.c:2469      OR R0,R1
.org 0x2566
    LDI16 RP0,0x0000 ; aster.c:2470      LDI16 RP0,0
.org 0x256A
    BEQ +2 ; aster.c:2471      BEQ +2
.org 0x256C
    INC16 RP0 ; aster.c:2472      INC16 RP0
.org 0x256E
    JR +4 ; aster.c:2473      JR L_247
.org 0x2570
    LDI16 RP0,0x0000 ; aster.c:2475      LDI16 RP0,0
.org 0x2574
    OR R0,R1 ; aster.c:2477      OR R0,R1
.org 0x2576
    BEQ +30 ; aster.c:2478      BEQ L_244
.org 0x2578
    LDI16 RP0,0x00A0 ; aster.c:2481      LDI16 RP0,0x00A0
.org 0x257C
    ST16 [0x845C],RP0 ; aster.c:2482      ST16 [c_7079+0],RP0
.org 0x2580
    LDI16 RP0,0x0000 ; aster.c:2483      LDI16 RP0,0x0000
.org 0x2584
    ST16 [0x845E],RP0 ; aster.c:2484      ST16 [c_7679+0],RP0
.org 0x2588
    LDI16 RP0,0x0001 ; aster.c:2485      LDI16 RP0,0x0001
.org 0x258C
    LDI R1,0x00 ; aster.c:2486      LDI R1,0
.org 0x258F
    ST [0x8451],R0 ; aster.c:2487      ST [c_67726F756E646564+0],R0
.org 0x2593
    JMP 0x2611 ; aster.c:2489      JMP L_245
.org 0x2596
    LDXI16 RP0,[RP3+2] ; aster.c:2492      LDXI16 RP0,[RP3+2]
.org 0x2599
    LDI16 RP1,0x00D0 ; aster.c:2493      LDI16 RP1,0x00D0
.org 0x259D
    CMP16 RP0,RP1 ; aster.c:2494      CMP16 RP0,RP1
.org 0x259F
    BGT +31 ; aster.c:2495      BGT L_255
.org 0x25A1
    LDXI16 RP0,[RP3+4] ; aster.c:2497      LDXI16 RP0,[RP3+4]
.org 0x25A4
    LDI16 RP1,0x00D0 ; aster.c:2498      LDI16 RP1,0x00D0
.org 0x25A8
    CMP16 RP0,RP1 ; aster.c:2499      CMP16 RP0,RP1
.org 0x25AA
    LDI16 RP0,0x0001 ; aster.c:2500      LDI16 RP0,1
.org 0x25AE
    BGE +4 ; aster.c:2501      BGE +4
.org 0x25B0
    LDI16 RP0,0x0000 ; aster.c:2502      LDI16 RP0,0
.org 0x25B4
    OR R0,R1 ; aster.c:2503      OR R0,R1
.org 0x25B6
    LDI16 RP0,0x0000 ; aster.c:2504      LDI16 RP0,0
.org 0x25BA
    BEQ +2 ; aster.c:2505      BEQ +2
.org 0x25BC
    INC16 RP0 ; aster.c:2506      INC16 RP0
.org 0x25BE
    JR +4 ; aster.c:2507      JR L_256
.org 0x25C0
    LDI16 RP0,0x0000 ; aster.c:2509      LDI16 RP0,0
.org 0x25C4
    OR R0,R1 ; aster.c:2511      OR R0,R1
.org 0x25C6
    BEQ +38 ; aster.c:2512      BEQ L_253
.org 0x25C8
    LDXI R0,[RP3+8] ; aster.c:2514      LDXI R0,[RP3+8]
.org 0x25CB
    LDI R1,0x00 ; aster.c:2515      LDI R1,0
.org 0x25CE
    LDI R1,0x00 ; aster.c:2516      LDI R1,0
.org 0x25D1
    PUSH16 RP0 ; aster.c:2517      PUSH16 RP0
.org 0x25D3
    CALL 0x1782 ; aster.c:2518      CALL c_686F6C65
.org 0x25D6
    ADJSP +2 ; aster.c:2519      ADJSP +2
.org 0x25D8
    OR R0,R1 ; aster.c:2520      OR R0,R1
.org 0x25DA
    LDI16 RP0,0x0000 ; aster.c:2521      LDI16 RP0,0
.org 0x25DE
    BNE +2 ; aster.c:2522      BNE +2
.org 0x25E0
    INC16 RP0 ; aster.c:2523      INC16 RP0
.org 0x25E2
    OR R0,R1 ; aster.c:2524      OR R0,R1
.org 0x25E4
    LDI16 RP0,0x0000 ; aster.c:2525      LDI16 RP0,0
.org 0x25E8
    BEQ +2 ; aster.c:2526      BEQ +2
.org 0x25EA
    INC16 RP0 ; aster.c:2527      INC16 RP0
.org 0x25EC
    JR +4 ; aster.c:2528      JR L_254
.org 0x25EE
    LDI16 RP0,0x0000 ; aster.c:2530      LDI16 RP0,0
.org 0x25F2
    OR R0,R1 ; aster.c:2532      OR R0,R1
.org 0x25F4
    BEQ +27 ; aster.c:2533      BEQ L_251
.org 0x25F6
    LDI16 RP0,0x00C0 ; aster.c:2536      LDI16 RP0,0x00C0
.org 0x25FA
    ST16 [0x845C],RP0 ; aster.c:2537      ST16 [c_7079+0],RP0
.org 0x25FE
    LDI16 RP0,0x0000 ; aster.c:2538      LDI16 RP0,0x0000
.org 0x2602
    ST16 [0x845E],RP0 ; aster.c:2539      ST16 [c_7679+0],RP0
.org 0x2606
    LDI16 RP0,0x0001 ; aster.c:2540      LDI16 RP0,0x0001
.org 0x260A
    LDI R1,0x00 ; aster.c:2541      LDI R1,0
.org 0x260D
    ST [0x8451],R0 ; aster.c:2542      ST [c_67726F756E646564+0],R0
.org 0x2611
    LD R0,[0x8451] ; aster.c:2549      LD R0,[c_67726F756E646564]
.org 0x2615
    LDI R1,0x00 ; aster.c:2550      LDI R1,0
.org 0x2618
    OR R0,R1 ; aster.c:2551      OR R0,R1
.org 0x261A
    LDI16 RP0,0x0000 ; aster.c:2552      LDI16 RP0,0
.org 0x261E
    BNE +2 ; aster.c:2553      BNE +2
.org 0x2620
    INC16 RP0 ; aster.c:2554      INC16 RP0
.org 0x2622
    OR R0,R1 ; aster.c:2555      OR R0,R1
.org 0x2624
    BEQ +32 ; aster.c:2556      BEQ L_260
.org 0x2626
    LD16 RP0,[0x845E] ; aster.c:2558      LD16 RP0,[c_7679]
.org 0x262A
    LDI16 RP1,0x0009 ; aster.c:2559      LDI16 RP1,0x0009
.org 0x262E
    CMP16 RP0,RP1 ; aster.c:2560      CMP16 RP0,RP1
.org 0x2630
    LDI16 RP0,0x0001 ; aster.c:2561      LDI16 RP0,1
.org 0x2634
    BLT +4 ; aster.c:2562      BLT +4
.org 0x2636
    LDI16 RP0,0x0000 ; aster.c:2563      LDI16 RP0,0
.org 0x263A
    OR R0,R1 ; aster.c:2564      OR R0,R1
.org 0x263C
    LDI16 RP0,0x0000 ; aster.c:2565      LDI16 RP0,0
.org 0x2640
    BEQ +2 ; aster.c:2566      BEQ +2
.org 0x2642
    INC16 RP0 ; aster.c:2567      INC16 RP0
.org 0x2644
    JR +4 ; aster.c:2568      JR L_261
.org 0x2646
    LDI16 RP0,0x0000 ; aster.c:2570      LDI16 RP0,0
.org 0x264A
    OR R0,R1 ; aster.c:2572      OR R0,R1
.org 0x264C
    BEQ +10 ; aster.c:2573      BEQ L_258
.org 0x264E
    LD16 RP0,[0x845E] ; aster.c:2575      LD16 RP0,[c_7679]
.org 0x2652
    INC16 RP0 ; aster.c:2576      INC16 RP0
.org 0x2654
    ST16 [0x845E],RP0 ; aster.c:2577      ST16 [c_7679+0],RP0
.org 0x2658
    LD16 RP0,[0x845C] ; aster.c:2580      LD16 RP0,[c_7079]
.org 0x265C
    LDI16 RP1,0x00EF ; aster.c:2581      LDI16 RP1,0x00EF
.org 0x2660
    CMP16 RP0,RP1 ; aster.c:2582      CMP16 RP0,RP1
.org 0x2662
    BLE +10 ; aster.c:2583      BLE L_262
.org 0x2664
    CALL 0x229E ; aster.c:2585      CALL c_68757274
.org 0x2667
    LDI16 RP0,0x0000 ; aster.c:2586      LDI16 RP0,0
.org 0x266B
    JMP 0x2987 ; aster.c:2587      JMP L_211
.org 0x266E
    LD16 RP0,[0x8462] ; aster.c:2591      LD16 RP0,[c_656E656D7931]
.org 0x2672
    LD16 RP1,[0x8466] ; aster.c:2592      LD16 RP1,[c_64697231]
.org 0x2676
    ADD16 RP0,RP1 ; aster.c:2593      ADD16 RP0,RP1
.org 0x2678
    ST16 [0x8462],RP0 ; aster.c:2594      ST16 [c_656E656D7931+0],RP0
.org 0x267C
    LD16 RP0,[0x8464] ; aster.c:2595      LD16 RP0,[c_656E656D7932]
.org 0x2680
    LD16 RP1,[0x8468] ; aster.c:2596      LD16 RP1,[c_64697232]
.org 0x2684
    ADD16 RP0,RP1 ; aster.c:2597      ADD16 RP0,RP1
.org 0x2686
    ST16 [0x8464],RP0 ; aster.c:2598      ST16 [c_656E656D7932+0],RP0
.org 0x268A
    LD16 RP0,[0x8462] ; aster.c:2600      LD16 RP0,[c_656E656D7931]
.org 0x268E
    LDI16 RP1,0x00FD ; aster.c:2601      LDI16 RP1,0x00FD
.org 0x2692
    CMP16 RP0,RP1 ; aster.c:2602      CMP16 RP0,RP1
.org 0x2694
    BLT +8 ; aster.c:2603      BLT L_265
.org 0x2696
    LDI16 RP0,0xFFFF ; aster.c:2605      LDI16 RP0,0xFFFF
.org 0x269A
    ST16 [0x8466],RP0 ; aster.c:2606      ST16 [c_64697231+0],RP0
.org 0x269E
    LD16 RP0,[0x8462] ; aster.c:2609      LD16 RP0,[c_656E656D7931]
.org 0x26A2
    LDI16 RP1,0x00E2 ; aster.c:2610      LDI16 RP1,0x00E2
.org 0x26A6
    CMP16 RP0,RP1 ; aster.c:2611      CMP16 RP0,RP1
.org 0x26A8
    BGT +8 ; aster.c:2612      BGT L_267
.org 0x26AA
    LDI16 RP0,0x0001 ; aster.c:2614      LDI16 RP0,0x0001
.org 0x26AE
    ST16 [0x8466],RP0 ; aster.c:2615      ST16 [c_64697231+0],RP0
.org 0x26B2
    LD16 RP0,[0x8464] ; aster.c:2618      LD16 RP0,[c_656E656D7932]
.org 0x26B6
    LDI16 RP1,0x01B2 ; aster.c:2619      LDI16 RP1,0x01B2
.org 0x26BA
    CMP16 RP0,RP1 ; aster.c:2620      CMP16 RP0,RP1
.org 0x26BC
    BLT +8 ; aster.c:2621      BLT L_269
.org 0x26BE
    LDI16 RP0,0xFFFF ; aster.c:2623      LDI16 RP0,0xFFFF
.org 0x26C2
    ST16 [0x8468],RP0 ; aster.c:2624      ST16 [c_64697232+0],RP0
.org 0x26C6
    LD16 RP0,[0x8464] ; aster.c:2627      LD16 RP0,[c_656E656D7932]
.org 0x26CA
    LDI16 RP1,0x019A ; aster.c:2628      LDI16 RP1,0x019A
.org 0x26CE
    CMP16 RP0,RP1 ; aster.c:2629      CMP16 RP0,RP1
.org 0x26D0
    BGT +8 ; aster.c:2630      BGT L_271
.org 0x26D2
    LDI16 RP0,0x0001 ; aster.c:2632      LDI16 RP0,0x0001
.org 0x26D6
    ST16 [0x8468],RP0 ; aster.c:2633      ST16 [c_64697232+0],RP0
.org 0x26DA
    LD R0,[0x8452] ; aster.c:2636      LD R0,[c_696E76756C6E657261626C65]
.org 0x26DE
    LDI R1,0x00 ; aster.c:2637      LDI R1,0
.org 0x26E1
    OR R0,R1 ; aster.c:2638      OR R0,R1
.org 0x26E3
    LDI16 RP0,0x0000 ; aster.c:2639      LDI16 RP0,0
.org 0x26E7
    BNE +2 ; aster.c:2640      BNE +2
.org 0x26E9
    INC16 RP0 ; aster.c:2641      INC16 RP0
.org 0x26EB
    OR R0,R1 ; aster.c:2642      OR R0,R1
.org 0x26ED
    BEQ +32 ; aster.c:2643      BEQ L_277
.org 0x26EF
    LD16 RP0,[0x845C] ; aster.c:2645      LD16 RP0,[c_7079]
.org 0x26F3
    LDI16 RP1,0x00B5 ; aster.c:2646      LDI16 RP1,0x00B5
.org 0x26F7
    CMP16 RP0,RP1 ; aster.c:2647      CMP16 RP0,RP1
.org 0x26F9
    LDI16 RP0,0x0001 ; aster.c:2648      LDI16 RP0,1
.org 0x26FD
    BGT +4 ; aster.c:2649      BGT +4
.org 0x26FF
    LDI16 RP0,0x0000 ; aster.c:2650      LDI16 RP0,0
.org 0x2703
    OR R0,R1 ; aster.c:2651      OR R0,R1
.org 0x2705
    LDI16 RP0,0x0000 ; aster.c:2652      LDI16 RP0,0
.org 0x2709
    BEQ +2 ; aster.c:2653      BEQ +2
.org 0x270B
    INC16 RP0 ; aster.c:2654      INC16 RP0
.org 0x270D
    JR +4 ; aster.c:2655      JR L_278
.org 0x270F
    LDI16 RP0,0x0000 ; aster.c:2657      LDI16 RP0,0
.org 0x2713
    OR R0,R1 ; aster.c:2659      OR R0,R1
.org 0x2715
    BEQ +98 ; aster.c:2660      BEQ L_275
.org 0x2717
    LD16 RP0,[0x845A] ; aster.c:2662      LD16 RP0,[c_7078]
.org 0x271B
    LDI16 RP1,0x0005 ; aster.c:2663      LDI16 RP1,0x0005
.org 0x271F
    ADD16 RP0,RP1 ; aster.c:2664      ADD16 RP0,RP1
.org 0x2721
    PUSH16 RP0 ; aster.c:2665      PUSH16 RP0
.org 0x2723
    LD16 RP0,[0x8462] ; aster.c:2666      LD16 RP0,[c_656E656D7931]
.org 0x2727
    PUSH16 RP0 ; aster.c:2667      PUSH16 RP0
.org 0x2729
    CALL 0x2328 ; aster.c:2668      CALL c_64697374616E6365
.org 0x272C
    ADJSP +4 ; aster.c:2669      ADJSP +4
.org 0x272E
    LDI16 RP1,0x000A ; aster.c:2670      LDI16 RP1,0x000A
.org 0x2732
    CMP16 RP0,RP1 ; aster.c:2671      CMP16 RP0,RP1
.org 0x2734
    BLT +51 ; aster.c:2672      BLT L_279
.org 0x2736
    LD16 RP0,[0x845A] ; aster.c:2674      LD16 RP0,[c_7078]
.org 0x273A
    LDI16 RP1,0x0005 ; aster.c:2675      LDI16 RP1,0x0005
.org 0x273E
    ADD16 RP0,RP1 ; aster.c:2676      ADD16 RP0,RP1
.org 0x2740
    PUSH16 RP0 ; aster.c:2677      PUSH16 RP0
.org 0x2742
    LD16 RP0,[0x8464] ; aster.c:2678      LD16 RP0,[c_656E656D7932]
.org 0x2746
    PUSH16 RP0 ; aster.c:2679      PUSH16 RP0
.org 0x2748
    CALL 0x2328 ; aster.c:2680      CALL c_64697374616E6365
.org 0x274B
    ADJSP +4 ; aster.c:2681      ADJSP +4
.org 0x274D
    LDI16 RP1,0x000A ; aster.c:2682      LDI16 RP1,0x000A
.org 0x2751
    CMP16 RP0,RP1 ; aster.c:2683      CMP16 RP0,RP1
.org 0x2753
    LDI16 RP0,0x0001 ; aster.c:2684      LDI16 RP0,1
.org 0x2757
    BLT +4 ; aster.c:2685      BLT +4
.org 0x2759
    LDI16 RP0,0x0000 ; aster.c:2686      LDI16 RP0,0
.org 0x275D
    OR R0,R1 ; aster.c:2687      OR R0,R1
.org 0x275F
    LDI16 RP0,0x0000 ; aster.c:2688      LDI16 RP0,0
.org 0x2763
    BEQ +2 ; aster.c:2689      BEQ +2
.org 0x2765
    INC16 RP0 ; aster.c:2690      INC16 RP0
.org 0x2767
    JR +4 ; aster.c:2691      JR L_280
.org 0x2769
    LDI16 RP0,0x0001 ; aster.c:2693      LDI16 RP0,1
.org 0x276D
    OR R0,R1 ; aster.c:2695      OR R0,R1
.org 0x276F
    LDI16 RP0,0x0000 ; aster.c:2696      LDI16 RP0,0
.org 0x2773
    BEQ +2 ; aster.c:2697      BEQ +2
.org 0x2775
    INC16 RP0 ; aster.c:2698      INC16 RP0
.org 0x2777
    JR +4 ; aster.c:2699      JR L_276
.org 0x2779
    LDI16 RP0,0x0000 ; aster.c:2701      LDI16 RP0,0
.org 0x277D
    OR R0,R1 ; aster.c:2703      OR R0,R1
.org 0x277F
    BEQ +10 ; aster.c:2704      BEQ L_273
.org 0x2781
    CALL 0x229E ; aster.c:2706      CALL c_68757274
.org 0x2784
    LDI16 RP0,0x0000 ; aster.c:2707      LDI16 RP0,0
.org 0x2788
    JMP 0x2987 ; aster.c:2708      JMP L_211
.org 0x278B
    LDI16 RP0,0x0001 ; aster.c:2712      LDI16 RP0,0x0001
.org 0x278F
    LDI R1,0x00 ; aster.c:2713      LDI R1,0
.org 0x2792
    STXI [RP3+10],R0 ; aster.c:2714      STXI [RP3+10],R0
.org 0x2795
    LDI16 RP0,0x0000 ; aster.c:2716      LDI16 RP0,0x0000
.org 0x2799
    LDI R1,0x00 ; aster.c:2717      LDI R1,0
.org 0x279C
    STXI [RP3+9],R0 ; aster.c:2718      STXI [RP3+9],R0
.org 0x279F
    LDXI R0,[RP3+9] ; aster.c:2720      LDXI R0,[RP3+9]
.org 0x27A2
    LDI R1,0x00 ; aster.c:2721      LDI R1,0
.org 0x27A5
    LDI16 RP1,0x0005 ; aster.c:2722      LDI16 RP1,0x0005
.org 0x27A9
    CMP16 RP0,RP1 ; aster.c:2723      CMP16 RP0,RP1
.org 0x27AB
    BLT +3 ; aster.c:2724      BLT +3
.org 0x27AD
    JMP 0x28DA ; aster.c:2725      JMP L_285
.org 0x27B0
    LDI16 RP0,0x8476 ; aster.c:2727      LDI16 RP0,c_67656D5F636F6C756D6E
.org 0x27B4
    LDXI R2,[RP3+9] ; aster.c:2728      LDXI R2,[RP3+9]
.org 0x27B7
    LDI R3,0x00 ; aster.c:2729      LDI R3,0
.org 0x27BA
    ADD16 RP0,RP1 ; aster.c:2730      ADD16 RP0,RP1
.org 0x27BC
    LDX R0,[RP0] ; aster.c:2731      LDX R0,[RP0]
.org 0x27BE
    LDI R1,0x00 ; aster.c:2732      LDI R1,0
.org 0x27C1
    SHL R0 ; aster.c:2733      SHL R0
.org 0x27C3
    RCL R1 ; aster.c:2734      RCL R1
.org 0x27C5
    SHL R0 ; aster.c:2735      SHL R0
.org 0x27C7
    RCL R1 ; aster.c:2736      RCL R1
.org 0x27C9
    SHL R0 ; aster.c:2737      SHL R0
.org 0x27CB
    RCL R1 ; aster.c:2738      RCL R1
.org 0x27CD
    STXI16 [RP3+11],RP0 ; aster.c:2739      STXI16 [RP3+11],RP0
.org 0x27D0
    LDI16 RP0,0x847B ; aster.c:2740      LDI16 RP0,c_67656D5F79
.org 0x27D4
    LDXI R2,[RP3+9] ; aster.c:2741      LDXI R2,[RP3+9]
.org 0x27D7
    LDI R3,0x00 ; aster.c:2742      LDI R3,0
.org 0x27DA
    ADD16 RP0,RP1 ; aster.c:2743      ADD16 RP0,RP1
.org 0x27DC
    LDX R0,[RP0] ; aster.c:2744      LDX R0,[RP0]
.org 0x27DE
    LDI R1,0x00 ; aster.c:2745      LDI R1,0
.org 0x27E1
    STXI16 [RP3+13],RP0 ; aster.c:2746      STXI16 [RP3+13],RP0
.org 0x27E4
    LDXI R0,[RP3+10] ; aster.c:2748      LDXI R0,[RP3+10]
.org 0x27E7
    LDI R1,0x00 ; aster.c:2749      LDI R1,0
.org 0x27EA
    LD R2,[0x8450] ; aster.c:2750      LD R2,[c_636F6C6C6563746564]
.org 0x27EE
    LDI R3,0x00 ; aster.c:2751      LDI R3,0
.org 0x27F1
    AND R0,R2 ; aster.c:2752      AND R0,R2
.org 0x27F3
    AND R1,R3 ; aster.c:2753      AND R1,R3
.org 0x27F5
    OR R0,R1 ; aster.c:2754      OR R0,R1
.org 0x27F7
    LDI16 RP0,0x0000 ; aster.c:2755      LDI16 RP0,0
.org 0x27FB
    BNE +2 ; aster.c:2756      BNE +2
.org 0x27FD
    INC16 RP0 ; aster.c:2757      INC16 RP0
.org 0x27FF
    OR R0,R1 ; aster.c:2758      OR R0,R1
.org 0x2801
    BEQ +50 ; aster.c:2759      BEQ L_291
.org 0x2803
    LD16 RP0,[0x845A] ; aster.c:2761      LD16 RP0,[c_7078]
.org 0x2807
    LDI16 RP1,0x0004 ; aster.c:2762      LDI16 RP1,0x0004
.org 0x280B
    ADD16 RP0,RP1 ; aster.c:2763      ADD16 RP0,RP1
.org 0x280D
    PUSH16 RP0 ; aster.c:2764      PUSH16 RP0
.org 0x280F
    LDXI16 RP0,[RP3+11] ; aster.c:2765      LDXI16 RP0,[RP3+11]
.org 0x2812
    PUSH16 RP0 ; aster.c:2766      PUSH16 RP0
.org 0x2814
    CALL 0x2328 ; aster.c:2767      CALL c_64697374616E6365
.org 0x2817
    ADJSP +4 ; aster.c:2768      ADJSP +4
.org 0x2819
    LDI16 RP1,0x000C ; aster.c:2769      LDI16 RP1,0x000C
.org 0x281D
    CMP16 RP0,RP1 ; aster.c:2770      CMP16 RP0,RP1
.org 0x281F
    LDI16 RP0,0x0001 ; aster.c:2771      LDI16 RP0,1
.org 0x2823
    BLT +4 ; aster.c:2772      BLT +4
.org 0x2825
    LDI16 RP0,0x0000 ; aster.c:2773      LDI16 RP0,0
.org 0x2829
    OR R0,R1 ; aster.c:2774      OR R0,R1
.org 0x282B
    LDI16 RP0,0x0000 ; aster.c:2775      LDI16 RP0,0
.org 0x282F
    BEQ +2 ; aster.c:2776      BEQ +2
.org 0x2831
    INC16 RP0 ; aster.c:2777      INC16 RP0
.org 0x2833
    JR +4 ; aster.c:2778      JR L_292
.org 0x2835
    LDI16 RP0,0x0000 ; aster.c:2780      LDI16 RP0,0
.org 0x2839
    OR R0,R1 ; aster.c:2782      OR R0,R1
.org 0x283B
    BEQ +50 ; aster.c:2783      BEQ L_289
.org 0x283D
    LD16 RP0,[0x845C] ; aster.c:2785      LD16 RP0,[c_7079]
.org 0x2841
    LDI16 RP1,0x0004 ; aster.c:2786      LDI16 RP1,0x0004
.org 0x2845
    ADD16 RP0,RP1 ; aster.c:2787      ADD16 RP0,RP1
.org 0x2847
    PUSH16 RP0 ; aster.c:2788      PUSH16 RP0
.org 0x2849
    LDXI16 RP0,[RP3+13] ; aster.c:2789      LDXI16 RP0,[RP3+13]
.org 0x284C
    PUSH16 RP0 ; aster.c:2790      PUSH16 RP0
.org 0x284E
    CALL 0x2328 ; aster.c:2791      CALL c_64697374616E6365
.org 0x2851
    ADJSP +4 ; aster.c:2792      ADJSP +4
.org 0x2853
    LDI16 RP1,0x000C ; aster.c:2793      LDI16 RP1,0x000C
.org 0x2857
    CMP16 RP0,RP1 ; aster.c:2794      CMP16 RP0,RP1
.org 0x2859
    LDI16 RP0,0x0001 ; aster.c:2795      LDI16 RP0,1
.org 0x285D
    BLT +4 ; aster.c:2796      BLT +4
.org 0x285F
    LDI16 RP0,0x0000 ; aster.c:2797      LDI16 RP0,0
.org 0x2863
    OR R0,R1 ; aster.c:2798      OR R0,R1
.org 0x2865
    LDI16 RP0,0x0000 ; aster.c:2799      LDI16 RP0,0
.org 0x2869
    BEQ +2 ; aster.c:2800      BEQ +2
.org 0x286B
    INC16 RP0 ; aster.c:2801      INC16 RP0
.org 0x286D
    JR +4 ; aster.c:2802      JR L_290
.org 0x286F
    LDI16 RP0,0x0000 ; aster.c:2804      LDI16 RP0,0
.org 0x2873
    OR R0,R1 ; aster.c:2806      OR R0,R1
.org 0x2875
    BEQ +63 ; aster.c:2807      BEQ L_287
.org 0x2877
    LD R0,[0x8450] ; aster.c:2810      LD R0,[c_636F6C6C6563746564]
.org 0x287B
    LDI R1,0x00 ; aster.c:2811      LDI R1,0
.org 0x287E
    LDXI R2,[RP3+10] ; aster.c:2812      LDXI R2,[RP3+10]
.org 0x2881
    LDI R3,0x00 ; aster.c:2813      LDI R3,0
.org 0x2884
    OR R0,R2 ; aster.c:2814      OR R0,R2
.org 0x2886
    OR R1,R3 ; aster.c:2815      OR R1,R3
.org 0x2888
    LDI R1,0x00 ; aster.c:2816      LDI R1,0
.org 0x288B
    ST [0x8450],R0 ; aster.c:2817      ST [c_636F6C6C6563746564+0],R0
.org 0x288F
    LD R0,[0x844F] ; aster.c:2818      LD R0,[c_6372797374616C73]
.org 0x2893
    LDI R1,0x00 ; aster.c:2819      LDI R1,0
.org 0x2896
    INC16 RP0 ; aster.c:2820      INC16 RP0
.org 0x2898
    LDI R1,0x00 ; aster.c:2821      LDI R1,0
.org 0x289B
    ST [0x844F],R0 ; aster.c:2822      ST [c_6372797374616C73+0],R0
.org 0x289F
    LDI16 RP0,0x0002 ; aster.c:2823      LDI16 RP0,0x0002
.org 0x28A3
    LDI R1,0x00 ; aster.c:2824      LDI R1,0
.org 0x28A6
    PUSH16 RP0 ; aster.c:2825      PUSH16 RP0
.org 0x28A8
    LDI16 RP0,0x000F ; aster.c:2826      LDI16 RP0,0x000F
.org 0x28AC
    LDI R1,0x00 ; aster.c:2827      LDI R1,0
.org 0x28AF
    PUSH16 RP0 ; aster.c:2828      PUSH16 RP0
.org 0x28B1
    CALL 0x1E20 ; aster.c:2829      CALL c_736F756E64
.org 0x28B4
    ADJSP +4 ; aster.c:2830      ADJSP +4
.org 0x28B6
    LDXI R0,[RP3+10] ; aster.c:2834      LDXI R0,[RP3+10]
.org 0x28B9
    LDI R1,0x00 ; aster.c:2835      LDI R1,0
.org 0x28BC
    SHL R0 ; aster.c:2836      SHL R0
.org 0x28BE
    RCL R1 ; aster.c:2837      RCL R1
.org 0x28C0
    LDI R1,0x00 ; aster.c:2838      LDI R1,0
.org 0x28C3
    LDI R1,0x00 ; aster.c:2839      LDI R1,0
.org 0x28C6
    STXI [RP3+10],R0 ; aster.c:2840      STXI [RP3+10],R0
.org 0x28C9
    LDXI R0,[RP3+9] ; aster.c:2844      LDXI R0,[RP3+9]
.org 0x28CC
    LDI R1,0x00 ; aster.c:2845      LDI R1,0
.org 0x28CF
    INC16 RP0 ; aster.c:2846      INC16 RP0
.org 0x28D1
    LDI R1,0x00 ; aster.c:2847      LDI R1,0
.org 0x28D4
    STXI [RP3+9],R0 ; aster.c:2848      STXI [RP3+9],R0
.org 0x28D7
    JMP 0x279F ; aster.c:2849      JMP L_283
.org 0x28DA
    LD16 RP0,[0x845A] ; aster.c:2853      LD16 RP0,[c_7078]
.org 0x28DE
    LDI16 RP1,0x01E0 ; aster.c:2854      LDI16 RP1,0x01E0
.org 0x28E2
    CMP16 RP0,RP1 ; aster.c:2855      CMP16 RP0,RP1
.org 0x28E4
    BLT +35 ; aster.c:2856      BLT L_296
.org 0x28E6
    LD R0,[0x844F] ; aster.c:2858      LD R0,[c_6372797374616C73]
.org 0x28EA
    LDI R1,0x00 ; aster.c:2859      LDI R1,0
.org 0x28ED
    LDI16 RP1,0x0003 ; aster.c:2860      LDI16 RP1,0x0003
.org 0x28F1
    CMP16 RP0,RP1 ; aster.c:2861      CMP16 RP0,RP1
.org 0x28F3
    LDI16 RP0,0x0001 ; aster.c:2862      LDI16 RP0,1
.org 0x28F7
    BGE +4 ; aster.c:2863      BGE +4
.org 0x28F9
    LDI16 RP0,0x0000 ; aster.c:2864      LDI16 RP0,0
.org 0x28FD
    OR R0,R1 ; aster.c:2865      OR R0,R1
.org 0x28FF
    LDI16 RP0,0x0000 ; aster.c:2866      LDI16 RP0,0
.org 0x2903
    BEQ +2 ; aster.c:2867      BEQ +2
.org 0x2905
    INC16 RP0 ; aster.c:2868      INC16 RP0
.org 0x2907
    JR +4 ; aster.c:2869      JR L_297
.org 0x2909
    LDI16 RP0,0x0000 ; aster.c:2871      LDI16 RP0,0
.org 0x290D
    OR R0,R1 ; aster.c:2873      OR R0,R1
.org 0x290F
    BEQ +60 ; aster.c:2874      BEQ L_294
.org 0x2911
    LD R0,[0x844D] ; aster.c:2877      LD R0,[c_6C6576656C]
.org 0x2915
    LDI R1,0x00 ; aster.c:2878      LDI R1,0
.org 0x2918
    LDI16 RP1,0x0002 ; aster.c:2879      LDI16 RP1,0x0002
.org 0x291C
    CMP16 RP0,RP1 ; aster.c:2880      CMP16 RP0,RP1
.org 0x291E
    BNE +20 ; aster.c:2881      BNE L_299
.org 0x2920
    LDI16 RP0,0x0001 ; aster.c:2883      LDI16 RP0,0x0001
.org 0x2924
    LDI R1,0x00 ; aster.c:2884      LDI R1,0
.org 0x2927
    PUSH16 RP0 ; aster.c:2885      PUSH16 RP0
.org 0x2929
    CALL 0x21D6 ; aster.c:2886      CALL c_656E645F67616D65
.org 0x292C
    ADJSP +2 ; aster.c:2887      ADJSP +2
.org 0x292E
    LDI16 RP0,0x0000 ; aster.c:2888      LDI16 RP0,0
.org 0x2932
    JR +83 ; aster.c:2889      JR L_211
.org 0x2934
    LD R0,[0x844D] ; aster.c:2893      LD R0,[c_6C6576656C]
.org 0x2938
    LDI R1,0x00 ; aster.c:2894      LDI R1,0
.org 0x293B
    INC16 RP0 ; aster.c:2895      INC16 RP0
.org 0x293D
    LDI R1,0x00 ; aster.c:2896      LDI R1,0
.org 0x2940
    ST [0x844D],R0 ; aster.c:2897      ST [c_6C6576656C+0],R0
.org 0x2944
    CALL 0x203D ; aster.c:2898      CALL c_73657475705F6C6576656C
.org 0x2947
    LDI16 RP0,0x0000 ; aster.c:2899      LDI16 RP0,0
.org 0x294B
    JR +58 ; aster.c:2900      JR L_211
.org 0x294D
    LD16 RP0,[0x845A] ; aster.c:2904      LD16 RP0,[c_7078]
.org 0x2951
    LDI16 RP1,0x0090 ; aster.c:2905      LDI16 RP1,0x0090
.org 0x2955
    SUB16 RP0,RP1 ; aster.c:2906      SUB16 RP0,RP1
.org 0x2957
    ST16 [0x8460],RP0 ; aster.c:2907      ST16 [c_63616D657261+0],RP0
.org 0x295B
    LD16 RP0,[0x8460] ; aster.c:2908      LD16 RP0,[c_63616D657261]
.org 0x295F
    LDI16 RP1,0x0000 ; aster.c:2909      LDI16 RP1,0x0000
.org 0x2963
    CMP16 RP0,RP1 ; aster.c:2910      CMP16 RP0,RP1
.org 0x2965
    BGE +8 ; aster.c:2911      BGE L_302
.org 0x2967
    LDI16 RP0,0x0000 ; aster.c:2913      LDI16 RP0,0x0000
.org 0x296B
    ST16 [0x8460],RP0 ; aster.c:2914      ST16 [c_63616D657261+0],RP0
.org 0x296F
    LD16 RP0,[0x8460] ; aster.c:2916      LD16 RP0,[c_63616D657261]
.org 0x2973
    LDI16 RP1,0x00C0 ; aster.c:2917      LDI16 RP1,0x00C0
.org 0x2977
    CMP16 RP0,RP1 ; aster.c:2918      CMP16 RP0,RP1
.org 0x2979
    BLE +8 ; aster.c:2919      BLE L_304
.org 0x297B
    LDI16 RP0,0x00C0 ; aster.c:2921      LDI16 RP0,0x00C0
.org 0x297F
    ST16 [0x8460],RP0 ; aster.c:2922      ST16 [c_63616D657261+0],RP0
.org 0x2983
    LDI16 RP0,0x0000 ; aster.c:2925      LDI16 RP0,0
.org 0x2987
    LDI16 RP1,0x000F ; aster.c:2927      LDI16 RP1,15
.org 0x298B
    ADD16 RP3,RP1 ; aster.c:2928      ADD16 RP3,RP1
.org 0x298D
    RET ; aster.c:2929      RET
.org 0x298E
    LDI16 RP1,0x0012 ; aster.c:2933      LDI16 RP1,18
.org 0x2992
    SUB16 RP3,RP1 ; aster.c:2934      SUB16 RP3,RP1
.org 0x2994
    LDI16 RP1,0xA000 ; aster.c:2935      LDI16 RP1,0xA000
.org 0x2998
    CMP16 RP3,RP1 ; aster.c:2936      CMP16 RP3,RP1
.org 0x299A
    BHS +3 ; aster.c:2937      BHS +3
.org 0x299C
    JMP 0x3003 ; aster.c:2938      JMP __frame_fault
.org 0x299F
    LDI16 RP0,0xF108 ; aster.c:2946      LDI16 RP0,0xF108
.org 0x29A3
    PUSH16 RP0 ; aster.c:2947      PUSH16 RP0
.org 0x29A5
    LD16 RP0,[0x8460] ; aster.c:2948      LD16 RP0,[c_63616D657261]
.org 0x29A9
    LDI R1,0x00 ; aster.c:2949      LDI R1,0
.org 0x29AC
    LDI R1,0x00 ; aster.c:2950      LDI R1,0
.org 0x29AF
    POP16 RP1 ; aster.c:2951      POP16 RP1
.org 0x29B1
    STX [RP1],R0 ; aster.c:2952      STX [RP1],R0
.org 0x29B3
    LDI16 RP0,0xF109 ; aster.c:2953      LDI16 RP0,0xF109
.org 0x29B7
    PUSH16 RP0 ; aster.c:2954      PUSH16 RP0
.org 0x29B9
    LD16 RP0,[0x8460] ; aster.c:2955      LD16 RP0,[c_63616D657261]
.org 0x29BD
    MOV R0,R1 ; aster.c:2956      MOV R0,R1
.org 0x29BF
    LDI R1,0x00 ; aster.c:2957      LDI R1,0
.org 0x29C2
    LDI R1,0x00 ; aster.c:2958      LDI R1,0
.org 0x29C5
    LDI R1,0x00 ; aster.c:2959      LDI R1,0
.org 0x29C8
    POP16 RP1 ; aster.c:2960      POP16 RP1
.org 0x29CA
    STX [RP1],R0 ; aster.c:2961      STX [RP1],R0
.org 0x29CC
    LDI16 RP0,0x0008 ; aster.c:2963      LDI16 RP0,0x0008
.org 0x29D0
    LDI R1,0x00 ; aster.c:2964      LDI R1,0
.org 0x29D3
    STXI [RP3+2],R0 ; aster.c:2965      STXI [RP3+2],R0
.org 0x29D6
    LD R0,[0x8453] ; aster.c:2966      LD R0,[c_77616C6B]
.org 0x29DA
    LDI R1,0x00 ; aster.c:2967      LDI R1,0
.org 0x29DD
    ANDI R0,0x08 ; aster.c:2968      ANDI R0,8
.org 0x29E0
    LDI R1,0x00 ; aster.c:2969      LDI R1,0
.org 0x29E3
    OR R0,R1 ; aster.c:2970      OR R0,R1
.org 0x29E5
    BEQ +10 ; aster.c:2971      BEQ L_314
.org 0x29E7
    LDI16 RP0,0x000C ; aster.c:2973      LDI16 RP0,0x000C
.org 0x29EB
    LDI R1,0x00 ; aster.c:2974      LDI R1,0
.org 0x29EE
    STXI [RP3+2],R0 ; aster.c:2975      STXI [RP3+2],R0
.org 0x29F1
    LDI16 RP0,0x0003 ; aster.c:2978      LDI16 RP0,0x0003
.org 0x29F5
    LDI R1,0x00 ; aster.c:2979      LDI R1,0
.org 0x29F8
    STXI [RP3+3],R0 ; aster.c:2980      STXI [RP3+3],R0
.org 0x29FB
    LD R0,[0x8452] ; aster.c:2981      LD R0,[c_696E76756C6E657261626C65]
.org 0x29FF
    LDI R1,0x00 ; aster.c:2982      LDI R1,0
.org 0x2A02
    OR R0,R1 ; aster.c:2983      OR R0,R1
.org 0x2A04
    BEQ +25 ; aster.c:2984      BEQ L_318
.org 0x2A06
    LD R0,[0x8455] ; aster.c:2986      LD R0,[c_7469636B]
.org 0x2A0A
    LDI R1,0x00 ; aster.c:2987      LDI R1,0
.org 0x2A0D
    ANDI R0,0x04 ; aster.c:2988      ANDI R0,4
.org 0x2A10
    LDI R1,0x00 ; aster.c:2989      LDI R1,0
.org 0x2A13
    OR R0,R1 ; aster.c:2990      OR R0,R1
.org 0x2A15
    LDI16 RP0,0x0000 ; aster.c:2991      LDI16 RP0,0
.org 0x2A19
    BEQ +2 ; aster.c:2992      BEQ +2
.org 0x2A1B
    INC16 RP0 ; aster.c:2993      INC16 RP0
.org 0x2A1D
    JR +4 ; aster.c:2994      JR L_319
.org 0x2A1F
    LDI16 RP0,0x0000 ; aster.c:2996      LDI16 RP0,0
.org 0x2A23
    OR R0,R1 ; aster.c:2998      OR R0,R1
.org 0x2A25
    BEQ +10 ; aster.c:2999      BEQ L_316
.org 0x2A27
    LDI16 RP0,0x0000 ; aster.c:3001      LDI16 RP0,0x0000
.org 0x2A2B
    LDI R1,0x00 ; aster.c:3002      LDI R1,0
.org 0x2A2E
    STXI [RP3+3],R0 ; aster.c:3003      STXI [RP3+3],R0
.org 0x2A31
    LDI16 RP0,0x0000 ; aster.c:3006      LDI16 RP0,0x0000
.org 0x2A35
    LDI R1,0x00 ; aster.c:3007      LDI R1,0
.org 0x2A38
    PUSH16 RP0 ; aster.c:3008      PUSH16 RP0
.org 0x2A3A
    LD16 RP0,[0x845A] ; aster.c:3009      LD16 RP0,[c_7078]
.org 0x2A3E
    LD16 RP1,[0x8460] ; aster.c:3010      LD16 RP1,[c_63616D657261]
.org 0x2A42
    SUB16 RP0,RP1 ; aster.c:3011      SUB16 RP0,RP1
.org 0x2A44
    PUSH16 RP0 ; aster.c:3012      PUSH16 RP0
.org 0x2A46
    LD16 RP0,[0x845C] ; aster.c:3013      LD16 RP0,[c_7079]
.org 0x2A4A
    PUSH16 RP0 ; aster.c:3014      PUSH16 RP0
.org 0x2A4C
    LDXI R0,[RP3+2] ; aster.c:3015      LDXI R0,[RP3+2]
.org 0x2A4F
    LDI R1,0x00 ; aster.c:3016      LDI R1,0
.org 0x2A52
    LDI R1,0x00 ; aster.c:3017      LDI R1,0
.org 0x2A55
    PUSH16 RP0 ; aster.c:3018      PUSH16 RP0
.org 0x2A57
    LDXI R0,[RP3+3] ; aster.c:3019      LDXI R0,[RP3+3]
.org 0x2A5A
    LDI R1,0x00 ; aster.c:3020      LDI R1,0
.org 0x2A5D
    LDI R1,0x00 ; aster.c:3021      LDI R1,0
.org 0x2A60
    PUSH16 RP0 ; aster.c:3022      PUSH16 RP0
.org 0x2A62
    LD R0,[0x8454] ; aster.c:3023      LD R0,[c_66616365]
.org 0x2A66
    LDI R1,0x00 ; aster.c:3024      LDI R1,0
.org 0x2A69
    LDI R1,0x00 ; aster.c:3025      LDI R1,0
.org 0x2A6C
    PUSH16 RP0 ; aster.c:3026      PUSH16 RP0
.org 0x2A6E
    CALL 0x13C6 ; aster.c:3027      CALL c_737072697465
.org 0x2A71
    ADJSP +12 ; aster.c:3028      ADJSP +12
.org 0x2A73
    LDI16 RP0,0x0001 ; aster.c:3030      LDI16 RP0,0x0001
.org 0x2A77
    LDI R1,0x00 ; aster.c:3031      LDI R1,0
.org 0x2A7A
    PUSH16 RP0 ; aster.c:3032      PUSH16 RP0
.org 0x2A7C
    LD16 RP0,[0x8462] ; aster.c:3033      LD16 RP0,[c_656E656D7931]
.org 0x2A80
    LD16 RP1,[0x8460] ; aster.c:3034      LD16 RP1,[c_63616D657261]
.org 0x2A84
    SUB16 RP0,RP1 ; aster.c:3035      SUB16 RP0,RP1
.org 0x2A86
    PUSH16 RP0 ; aster.c:3036      PUSH16 RP0
.org 0x2A88
    LDI16 RP0,0x00C8 ; aster.c:3037      LDI16 RP0,0x00C8
.org 0x2A8C
    PUSH16 RP0 ; aster.c:3038      PUSH16 RP0
.org 0x2A8E
    LDI16 RP0,0x0010 ; aster.c:3039      LDI16 RP0,0x0010
.org 0x2A92
    LDI R1,0x00 ; aster.c:3040      LDI R1,0
.org 0x2A95
    PUSH16 RP0 ; aster.c:3041      PUSH16 RP0
.org 0x2A97
    LDI16 RP0,0x0001 ; aster.c:3042      LDI16 RP0,0x0001
.org 0x2A9B
    LDI R1,0x00 ; aster.c:3043      LDI R1,0
.org 0x2A9E
    PUSH16 RP0 ; aster.c:3044      PUSH16 RP0
.org 0x2AA0
    LDI16 RP0,0x0000 ; aster.c:3045      LDI16 RP0,0x0000
.org 0x2AA4
    LDI R1,0x00 ; aster.c:3046      LDI R1,0
.org 0x2AA7
    PUSH16 RP0 ; aster.c:3047      PUSH16 RP0
.org 0x2AA9
    CALL 0x13C6 ; aster.c:3048      CALL c_737072697465
.org 0x2AAC
    ADJSP +12 ; aster.c:3049      ADJSP +12
.org 0x2AAE
    LDI16 RP0,0x0002 ; aster.c:3051      LDI16 RP0,0x0002
.org 0x2AB2
    LDI R1,0x00 ; aster.c:3052      LDI R1,0
.org 0x2AB5
    PUSH16 RP0 ; aster.c:3053      PUSH16 RP0
.org 0x2AB7
    LD16 RP0,[0x8464] ; aster.c:3054      LD16 RP0,[c_656E656D7932]
.org 0x2ABB
    LD16 RP1,[0x8460] ; aster.c:3055      LD16 RP1,[c_63616D657261]
.org 0x2ABF
    SUB16 RP0,RP1 ; aster.c:3056      SUB16 RP0,RP1
.org 0x2AC1
    PUSH16 RP0 ; aster.c:3057      PUSH16 RP0
.org 0x2AC3
    LDI16 RP0,0x00C8 ; aster.c:3058      LDI16 RP0,0x00C8
.org 0x2AC7
    PUSH16 RP0 ; aster.c:3059      PUSH16 RP0
.org 0x2AC9
    LDI16 RP0,0x0010 ; aster.c:3060      LDI16 RP0,0x0010
.org 0x2ACD
    LDI R1,0x00 ; aster.c:3061      LDI R1,0
.org 0x2AD0
    PUSH16 RP0 ; aster.c:3062      PUSH16 RP0
.org 0x2AD2
    LDI16 RP0,0x0001 ; aster.c:3063      LDI16 RP0,0x0001
.org 0x2AD6
    LDI R1,0x00 ; aster.c:3064      LDI R1,0
.org 0x2AD9
    PUSH16 RP0 ; aster.c:3065      PUSH16 RP0
.org 0x2ADB
    LDI16 RP0,0x0000 ; aster.c:3066      LDI16 RP0,0x0000
.org 0x2ADF
    LDI R1,0x00 ; aster.c:3067      LDI R1,0
.org 0x2AE2
    PUSH16 RP0 ; aster.c:3068      PUSH16 RP0
.org 0x2AE4
    CALL 0x13C6 ; aster.c:3069      CALL c_737072697465
.org 0x2AE7
    ADJSP +12 ; aster.c:3070      ADJSP +12
.org 0x2AE9
    LDI16 RP0,0x0001 ; aster.c:3072      LDI16 RP0,0x0001
.org 0x2AED
    LDI R1,0x00 ; aster.c:3073      LDI R1,0
.org 0x2AF0
    STXI [RP3+1],R0 ; aster.c:3074      STXI [RP3+1],R0
.org 0x2AF3
    LDI16 RP0,0x0000 ; aster.c:3076      LDI16 RP0,0x0000
.org 0x2AF7
    LDI R1,0x00 ; aster.c:3077      LDI R1,0
.org 0x2AFA
    STXI [RP3+0],R0 ; aster.c:3078      STXI [RP3+0],R0
.org 0x2AFD
    LDXI R0,[RP3+0] ; aster.c:3080      LDXI R0,[RP3+0]
.org 0x2B00
    LDI R1,0x00 ; aster.c:3081      LDI R1,0
.org 0x2B03
    LDI16 RP1,0x0005 ; aster.c:3082      LDI16 RP1,0x0005
.org 0x2B07
    CMP16 RP0,RP1 ; aster.c:3083      CMP16 RP0,RP1
.org 0x2B09
    BLT +3 ; aster.c:3084      BLT +3
.org 0x2B0B
    JMP 0x2BCF ; aster.c:3085      JMP L_323
.org 0x2B0E
    LDI16 RP0,0x8476 ; aster.c:3087      LDI16 RP0,c_67656D5F636F6C756D6E
.org 0x2B12
    LDXI R2,[RP3+0] ; aster.c:3088      LDXI R2,[RP3+0]
.org 0x2B15
    LDI R3,0x00 ; aster.c:3089      LDI R3,0
.org 0x2B18
    ADD16 RP0,RP1 ; aster.c:3090      ADD16 RP0,RP1
.org 0x2B1A
    LDX R0,[RP0] ; aster.c:3091      LDX R0,[RP0]
.org 0x2B1C
    LDI R1,0x00 ; aster.c:3092      LDI R1,0
.org 0x2B1F
    SHL R0 ; aster.c:3093      SHL R0
.org 0x2B21
    RCL R1 ; aster.c:3094      RCL R1
.org 0x2B23
    SHL R0 ; aster.c:3095      SHL R0
.org 0x2B25
    RCL R1 ; aster.c:3096      RCL R1
.org 0x2B27
    SHL R0 ; aster.c:3097      SHL R0
.org 0x2B29
    RCL R1 ; aster.c:3098      RCL R1
.org 0x2B2B
    STXI16 [RP3+4],RP0 ; aster.c:3099      STXI16 [RP3+4],RP0
.org 0x2B2E
    LDI16 RP0,0x0001 ; aster.c:3101      LDI16 RP0,0x0001
.org 0x2B32
    LDI R1,0x00 ; aster.c:3102      LDI R1,0
.org 0x2B35
    STXI [RP3+3],R0 ; aster.c:3103      STXI [RP3+3],R0
.org 0x2B38
    LDXI R0,[RP3+1] ; aster.c:3104      LDXI R0,[RP3+1]
.org 0x2B3B
    LDI R1,0x00 ; aster.c:3105      LDI R1,0
.org 0x2B3E
    LD R2,[0x8450] ; aster.c:3106      LD R2,[c_636F6C6C6563746564]
.org 0x2B42
    LDI R3,0x00 ; aster.c:3107      LDI R3,0
.org 0x2B45
    AND R0,R2 ; aster.c:3108      AND R0,R2
.org 0x2B47
    AND R1,R3 ; aster.c:3109      AND R1,R3
.org 0x2B49
    OR R0,R1 ; aster.c:3110      OR R0,R1
.org 0x2B4B
    BEQ +10 ; aster.c:3111      BEQ L_325
.org 0x2B4D
    LDI16 RP0,0x0000 ; aster.c:3113      LDI16 RP0,0x0000
.org 0x2B51
    LDI R1,0x00 ; aster.c:3114      LDI R1,0
.org 0x2B54
    STXI [RP3+3],R0 ; aster.c:3115      STXI [RP3+3],R0
.org 0x2B57
    LDI16 RP0,0x0003 ; aster.c:3118      LDI16 RP0,0x0003
.org 0x2B5B
    LDXI R2,[RP3+0] ; aster.c:3119      LDXI R2,[RP3+0]
.org 0x2B5E
    LDI R3,0x00 ; aster.c:3120      LDI R3,0
.org 0x2B61
    ADD16 RP0,RP1 ; aster.c:3121      ADD16 RP0,RP1
.org 0x2B63
    LDI R1,0x00 ; aster.c:3122      LDI R1,0
.org 0x2B66
    LDI R1,0x00 ; aster.c:3123      LDI R1,0
.org 0x2B69
    PUSH16 RP0 ; aster.c:3124      PUSH16 RP0
.org 0x2B6B
    LDXI16 RP0,[RP3+4] ; aster.c:3125      LDXI16 RP0,[RP3+4]
.org 0x2B6E
    LD16 RP1,[0x8460] ; aster.c:3126      LD16 RP1,[c_63616D657261]
.org 0x2B72
    SUB16 RP0,RP1 ; aster.c:3127      SUB16 RP0,RP1
.org 0x2B74
    PUSH16 RP0 ; aster.c:3128      PUSH16 RP0
.org 0x2B76
    LDI16 RP0,0x847B ; aster.c:3129      LDI16 RP0,c_67656D5F79
.org 0x2B7A
    LDXI R2,[RP3+0] ; aster.c:3130      LDXI R2,[RP3+0]
.org 0x2B7D
    LDI R3,0x00 ; aster.c:3131      LDI R3,0
.org 0x2B80
    ADD16 RP0,RP1 ; aster.c:3132      ADD16 RP0,RP1
.org 0x2B82
    LDX R0,[RP0] ; aster.c:3133      LDX R0,[RP0]
.org 0x2B84
    LDI R1,0x00 ; aster.c:3134      LDI R1,0
.org 0x2B87
    PUSH16 RP0 ; aster.c:3135      PUSH16 RP0
.org 0x2B89
    LDI16 RP0,0x0011 ; aster.c:3136      LDI16 RP0,0x0011
.org 0x2B8D
    LDI R1,0x00 ; aster.c:3137      LDI R1,0
.org 0x2B90
    PUSH16 RP0 ; aster.c:3138      PUSH16 RP0
.org 0x2B92
    LDXI R0,[RP3+3] ; aster.c:3139      LDXI R0,[RP3+3]
.org 0x2B95
    LDI R1,0x00 ; aster.c:3140      LDI R1,0
.org 0x2B98
    LDI R1,0x00 ; aster.c:3141      LDI R1,0
.org 0x2B9B
    PUSH16 RP0 ; aster.c:3142      PUSH16 RP0
.org 0x2B9D
    LDI16 RP0,0x0000 ; aster.c:3143      LDI16 RP0,0x0000
.org 0x2BA1
    LDI R1,0x00 ; aster.c:3144      LDI R1,0
.org 0x2BA4
    PUSH16 RP0 ; aster.c:3145      PUSH16 RP0
.org 0x2BA6
    CALL 0x13C6 ; aster.c:3146      CALL c_737072697465
.org 0x2BA9
    ADJSP +12 ; aster.c:3147      ADJSP +12
.org 0x2BAB
    LDXI R0,[RP3+1] ; aster.c:3149      LDXI R0,[RP3+1]
.org 0x2BAE
    LDI R1,0x00 ; aster.c:3150      LDI R1,0
.org 0x2BB1
    SHL R0 ; aster.c:3151      SHL R0
.org 0x2BB3
    RCL R1 ; aster.c:3152      RCL R1
.org 0x2BB5
    LDI R1,0x00 ; aster.c:3153      LDI R1,0
.org 0x2BB8
    LDI R1,0x00 ; aster.c:3154      LDI R1,0
.org 0x2BBB
    STXI [RP3+1],R0 ; aster.c:3155      STXI [RP3+1],R0
.org 0x2BBE
    LDXI R0,[RP3+0] ; aster.c:3159      LDXI R0,[RP3+0]
.org 0x2BC1
    LDI R1,0x00 ; aster.c:3160      LDI R1,0
.org 0x2BC4
    INC16 RP0 ; aster.c:3161      INC16 RP0
.org 0x2BC6
    LDI R1,0x00 ; aster.c:3162      LDI R1,0
.org 0x2BC9
    STXI [RP3+0],R0 ; aster.c:3163      STXI [RP3+0],R0
.org 0x2BCC
    JMP 0x2AFD ; aster.c:3164      JMP L_321
.org 0x2BCF
    LDI16 RP0,0x0001 ; aster.c:3168      LDI16 RP0,0x0001
.org 0x2BD3
    LDI R1,0x00 ; aster.c:3169      LDI R1,0
.org 0x2BD6
    STXI [RP3+3],R0 ; aster.c:3170      STXI [RP3+3],R0
.org 0x2BD9
    LD R0,[0x844F] ; aster.c:3171      LD R0,[c_6372797374616C73]
.org 0x2BDD
    LDI R1,0x00 ; aster.c:3172      LDI R1,0
.org 0x2BE0
    LDI16 RP1,0x0003 ; aster.c:3173      LDI16 RP1,0x0003
.org 0x2BE4
    CMP16 RP0,RP1 ; aster.c:3174      CMP16 RP0,RP1
.org 0x2BE6
    BGE +25 ; aster.c:3175      BGE L_329
.org 0x2BE8
    LD R0,[0x8455] ; aster.c:3177      LD R0,[c_7469636B]
.org 0x2BEC
    LDI R1,0x00 ; aster.c:3178      LDI R1,0
.org 0x2BEF
    ANDI R0,0x08 ; aster.c:3179      ANDI R0,8
.org 0x2BF2
    LDI R1,0x00 ; aster.c:3180      LDI R1,0
.org 0x2BF5
    OR R0,R1 ; aster.c:3181      OR R0,R1
.org 0x2BF7
    LDI16 RP0,0x0000 ; aster.c:3182      LDI16 RP0,0
.org 0x2BFB
    BEQ +2 ; aster.c:3183      BEQ +2
.org 0x2BFD
    INC16 RP0 ; aster.c:3184      INC16 RP0
.org 0x2BFF
    JR +4 ; aster.c:3185      JR L_330
.org 0x2C01
    LDI16 RP0,0x0000 ; aster.c:3187      LDI16 RP0,0
.org 0x2C05
    OR R0,R1 ; aster.c:3189      OR R0,R1
.org 0x2C07
    BEQ +10 ; aster.c:3190      BEQ L_327
.org 0x2C09
    LDI16 RP0,0x0000 ; aster.c:3192      LDI16 RP0,0x0000
.org 0x2C0D
    LDI R1,0x00 ; aster.c:3193      LDI R1,0
.org 0x2C10
    STXI [RP3+3],R0 ; aster.c:3194      STXI [RP3+3],R0
.org 0x2C13
    LDI16 RP0,0x0008 ; aster.c:3197      LDI16 RP0,0x0008
.org 0x2C17
    LDI R1,0x00 ; aster.c:3198      LDI R1,0
.org 0x2C1A
    PUSH16 RP0 ; aster.c:3199      PUSH16 RP0
.org 0x2C1C
    LDI16 RP0,0x01F0 ; aster.c:3200      LDI16 RP0,0x01F0
.org 0x2C20
    LD16 RP1,[0x8460] ; aster.c:3201      LD16 RP1,[c_63616D657261]
.org 0x2C24
    SUB16 RP0,RP1 ; aster.c:3202      SUB16 RP0,RP1
.org 0x2C26
    PUSH16 RP0 ; aster.c:3203      PUSH16 RP0
.org 0x2C28
    LDI16 RP0,0x00C2 ; aster.c:3204      LDI16 RP0,0x00C2
.org 0x2C2C
    PUSH16 RP0 ; aster.c:3205      PUSH16 RP0
.org 0x2C2E
    LDI16 RP0,0x0012 ; aster.c:3206      LDI16 RP0,0x0012
.org 0x2C32
    LDI R1,0x00 ; aster.c:3207      LDI R1,0
.org 0x2C35
    PUSH16 RP0 ; aster.c:3208      PUSH16 RP0
.org 0x2C37
    LDXI R0,[RP3+3] ; aster.c:3209      LDXI R0,[RP3+3]
.org 0x2C3A
    LDI R1,0x00 ; aster.c:3210      LDI R1,0
.org 0x2C3D
    LDI R1,0x00 ; aster.c:3211      LDI R1,0
.org 0x2C40
    PUSH16 RP0 ; aster.c:3212      PUSH16 RP0
.org 0x2C42
    LDI16 RP0,0x0000 ; aster.c:3213      LDI16 RP0,0x0000
.org 0x2C46
    LDI R1,0x00 ; aster.c:3214      LDI R1,0
.org 0x2C49
    PUSH16 RP0 ; aster.c:3215      PUSH16 RP0
.org 0x2C4B
    CALL 0x13C6 ; aster.c:3216      CALL c_737072697465
.org 0x2C4E
    ADJSP +12 ; aster.c:3217      ADJSP +12
.org 0x2C50
    LDI16 RP0,0x0009 ; aster.c:3219      LDI16 RP0,0x0009
.org 0x2C54
    LDI R1,0x00 ; aster.c:3220      LDI R1,0
.org 0x2C57
    PUSH16 RP0 ; aster.c:3221      PUSH16 RP0
.org 0x2C59
    LDI16 RP0,0x0008 ; aster.c:3222      LDI16 RP0,0x0008
.org 0x2C5D
    PUSH16 RP0 ; aster.c:3223      PUSH16 RP0
.org 0x2C5F
    LDI16 RP0,0x0008 ; aster.c:3224      LDI16 RP0,0x0008
.org 0x2C63
    PUSH16 RP0 ; aster.c:3225      PUSH16 RP0
.org 0x2C65
    LDI16 RP0,0x004C ; aster.c:3226      LDI16 RP0,0x004C
.org 0x2C69
    LDI R1,0x00 ; aster.c:3227      LDI R1,0
.org 0x2C6C
    PUSH16 RP0 ; aster.c:3228      PUSH16 RP0
.org 0x2C6E
    CALL 0x125E ; aster.c:3229      CALL c_676C797068
.org 0x2C71
    ADJSP +2 ; aster.c:3230      ADJSP +2
.org 0x2C73
    LDI R1,0x00 ; aster.c:3231      LDI R1,0
.org 0x2C76
    PUSH16 RP0 ; aster.c:3232      PUSH16 RP0
.org 0x2C78
    LDI16 RP0,0x0001 ; aster.c:3233      LDI16 RP0,0x0001
.org 0x2C7C
    LDI R1,0x00 ; aster.c:3234      LDI R1,0
.org 0x2C7F
    PUSH16 RP0 ; aster.c:3235      PUSH16 RP0
.org 0x2C81
    LDI16 RP0,0x0000 ; aster.c:3236      LDI16 RP0,0x0000
.org 0x2C85
    LDI R1,0x00 ; aster.c:3237      LDI R1,0
.org 0x2C88
    PUSH16 RP0 ; aster.c:3238      PUSH16 RP0
.org 0x2C8A
    CALL 0x13C6 ; aster.c:3239      CALL c_737072697465
.org 0x2C8D
    ADJSP +12 ; aster.c:3240      ADJSP +12
.org 0x2C8F
    LDI16 RP0,0x000A ; aster.c:3242      LDI16 RP0,0x000A
.org 0x2C93
    LDI R1,0x00 ; aster.c:3243      LDI R1,0
.org 0x2C96
    PUSH16 RP0 ; aster.c:3244      PUSH16 RP0
.org 0x2C98
    LDI16 RP0,0x0010 ; aster.c:3245      LDI16 RP0,0x0010
.org 0x2C9C
    PUSH16 RP0 ; aster.c:3246      PUSH16 RP0
.org 0x2C9E
    LDI16 RP0,0x0008 ; aster.c:3247      LDI16 RP0,0x0008
.org 0x2CA2
    PUSH16 RP0 ; aster.c:3248      PUSH16 RP0
.org 0x2CA4
    LDI16 RP0,0x003B ; aster.c:3249      LDI16 RP0,0x003B
.org 0x2CA8
    LD R2,[0x844D] ; aster.c:3250      LD R2,[c_6C6576656C]
.org 0x2CAC
    LDI R3,0x00 ; aster.c:3251      LDI R3,0
.org 0x2CAF
    ADD16 RP0,RP1 ; aster.c:3252      ADD16 RP0,RP1
.org 0x2CB1
    LDI R1,0x00 ; aster.c:3253      LDI R1,0
.org 0x2CB4
    LDI R1,0x00 ; aster.c:3254      LDI R1,0
.org 0x2CB7
    PUSH16 RP0 ; aster.c:3255      PUSH16 RP0
.org 0x2CB9
    LDI16 RP0,0x0001 ; aster.c:3256      LDI16 RP0,0x0001
.org 0x2CBD
    LDI R1,0x00 ; aster.c:3257      LDI R1,0
.org 0x2CC0
    PUSH16 RP0 ; aster.c:3258      PUSH16 RP0
.org 0x2CC2
    LDI16 RP0,0x0000 ; aster.c:3259      LDI16 RP0,0x0000
.org 0x2CC6
    LDI R1,0x00 ; aster.c:3260      LDI R1,0
.org 0x2CC9
    PUSH16 RP0 ; aster.c:3261      PUSH16 RP0
.org 0x2CCB
    CALL 0x13C6 ; aster.c:3262      CALL c_737072697465
.org 0x2CCE
    ADJSP +12 ; aster.c:3263      ADJSP +12
.org 0x2CD0
    LDI16 RP0,0x000B ; aster.c:3265      LDI16 RP0,0x000B
.org 0x2CD4
    LDI R1,0x00 ; aster.c:3266      LDI R1,0
.org 0x2CD7
    PUSH16 RP0 ; aster.c:3267      PUSH16 RP0
.org 0x2CD9
    LDI16 RP0,0x0034 ; aster.c:3268      LDI16 RP0,0x0034
.org 0x2CDD
    PUSH16 RP0 ; aster.c:3269      PUSH16 RP0
.org 0x2CDF
    LDI16 RP0,0x0008 ; aster.c:3270      LDI16 RP0,0x0008
.org 0x2CE3
    PUSH16 RP0 ; aster.c:3271      PUSH16 RP0
.org 0x2CE5
    LDI16 RP0,0x0011 ; aster.c:3272      LDI16 RP0,0x0011
.org 0x2CE9
    LDI R1,0x00 ; aster.c:3273      LDI R1,0
.org 0x2CEC
    PUSH16 RP0 ; aster.c:3274      PUSH16 RP0
.org 0x2CEE
    LDI16 RP0,0x0001 ; aster.c:3275      LDI16 RP0,0x0001
.org 0x2CF2
    LDI R1,0x00 ; aster.c:3276      LDI R1,0
.org 0x2CF5
    PUSH16 RP0 ; aster.c:3277      PUSH16 RP0
.org 0x2CF7
    LDI16 RP0,0x0000 ; aster.c:3278      LDI16 RP0,0x0000
.org 0x2CFB
    LDI R1,0x00 ; aster.c:3279      LDI R1,0
.org 0x2CFE
    PUSH16 RP0 ; aster.c:3280      PUSH16 RP0
.org 0x2D00
    CALL 0x13C6 ; aster.c:3281      CALL c_737072697465
.org 0x2D03
    ADJSP +12 ; aster.c:3282      ADJSP +12
.org 0x2D05
    LDI16 RP0,0x000C ; aster.c:3284      LDI16 RP0,0x000C
.org 0x2D09
    LDI R1,0x00 ; aster.c:3285      LDI R1,0
.org 0x2D0C
    PUSH16 RP0 ; aster.c:3286      PUSH16 RP0
.org 0x2D0E
    LDI16 RP0,0x003E ; aster.c:3287      LDI16 RP0,0x003E
.org 0x2D12
    PUSH16 RP0 ; aster.c:3288      PUSH16 RP0
.org 0x2D14
    LDI16 RP0,0x0008 ; aster.c:3289      LDI16 RP0,0x0008
.org 0x2D18
    PUSH16 RP0 ; aster.c:3290      PUSH16 RP0
.org 0x2D1A
    LDI16 RP0,0x003A ; aster.c:3291      LDI16 RP0,0x003A
.org 0x2D1E
    LD R2,[0x844F] ; aster.c:3292      LD R2,[c_6372797374616C73]
.org 0x2D22
    LDI R3,0x00 ; aster.c:3293      LDI R3,0
.org 0x2D25
    ADD16 RP0,RP1 ; aster.c:3294      ADD16 RP0,RP1
.org 0x2D27
    LDI R1,0x00 ; aster.c:3295      LDI R1,0
.org 0x2D2A
    LDI R1,0x00 ; aster.c:3296      LDI R1,0
.org 0x2D2D
    PUSH16 RP0 ; aster.c:3297      PUSH16 RP0
.org 0x2D2F
    LDI16 RP0,0x0001 ; aster.c:3298      LDI16 RP0,0x0001
.org 0x2D33
    LDI R1,0x00 ; aster.c:3299      LDI R1,0
.org 0x2D36
    PUSH16 RP0 ; aster.c:3300      PUSH16 RP0
.org 0x2D38
    LDI16 RP0,0x0000 ; aster.c:3301      LDI16 RP0,0x0000
.org 0x2D3C
    LDI R1,0x00 ; aster.c:3302      LDI R1,0
.org 0x2D3F
    PUSH16 RP0 ; aster.c:3303      PUSH16 RP0
.org 0x2D41
    CALL 0x13C6 ; aster.c:3304      CALL c_737072697465
.org 0x2D44
    ADJSP +12 ; aster.c:3305      ADJSP +12
.org 0x2D46
    LDI16 RP0,0x000D ; aster.c:3307      LDI16 RP0,0x000D
.org 0x2D4A
    LDI R1,0x00 ; aster.c:3308      LDI R1,0
.org 0x2D4D
    PUSH16 RP0 ; aster.c:3309      PUSH16 RP0
.org 0x2D4F
    LDI16 RP0,0x0064 ; aster.c:3310      LDI16 RP0,0x0064
.org 0x2D53
    PUSH16 RP0 ; aster.c:3311      PUSH16 RP0
.org 0x2D55
    LDI16 RP0,0x0008 ; aster.c:3312      LDI16 RP0,0x0008
.org 0x2D59
    PUSH16 RP0 ; aster.c:3313      PUSH16 RP0
.org 0x2D5B
    LDI16 RP0,0x0013 ; aster.c:3314      LDI16 RP0,0x0013
.org 0x2D5F
    LDI R1,0x00 ; aster.c:3315      LDI R1,0
.org 0x2D62
    PUSH16 RP0 ; aster.c:3316      PUSH16 RP0
.org 0x2D64
    LDI16 RP0,0x0001 ; aster.c:3317      LDI16 RP0,0x0001
.org 0x2D68
    LDI R1,0x00 ; aster.c:3318      LDI R1,0
.org 0x2D6B
    PUSH16 RP0 ; aster.c:3319      PUSH16 RP0
.org 0x2D6D
    LDI16 RP0,0x0000 ; aster.c:3320      LDI16 RP0,0x0000
.org 0x2D71
    LDI R1,0x00 ; aster.c:3321      LDI R1,0
.org 0x2D74
    PUSH16 RP0 ; aster.c:3322      PUSH16 RP0
.org 0x2D76
    CALL 0x13C6 ; aster.c:3323      CALL c_737072697465
.org 0x2D79
    ADJSP +12 ; aster.c:3324      ADJSP +12
.org 0x2D7B
    LDI16 RP0,0x000E ; aster.c:3326      LDI16 RP0,0x000E
.org 0x2D7F
    LDI R1,0x00 ; aster.c:3327      LDI R1,0
.org 0x2D82
    PUSH16 RP0 ; aster.c:3328      PUSH16 RP0
.org 0x2D84
    LDI16 RP0,0x006E ; aster.c:3329      LDI16 RP0,0x006E
.org 0x2D88
    PUSH16 RP0 ; aster.c:3330      PUSH16 RP0
.org 0x2D8A
    LDI16 RP0,0x0008 ; aster.c:3331      LDI16 RP0,0x0008
.org 0x2D8E
    PUSH16 RP0 ; aster.c:3332      PUSH16 RP0
.org 0x2D90
    LDI16 RP0,0x003A ; aster.c:3333      LDI16 RP0,0x003A
.org 0x2D94
    LD R2,[0x844E] ; aster.c:3334      LD R2,[c_6C69766573]
.org 0x2D98
    LDI R3,0x00 ; aster.c:3335      LDI R3,0
.org 0x2D9B
    ADD16 RP0,RP1 ; aster.c:3336      ADD16 RP0,RP1
.org 0x2D9D
    LDI R1,0x00 ; aster.c:3337      LDI R1,0
.org 0x2DA0
    LDI R1,0x00 ; aster.c:3338      LDI R1,0
.org 0x2DA3
    PUSH16 RP0 ; aster.c:3339      PUSH16 RP0
.org 0x2DA5
    LDI16 RP0,0x0001 ; aster.c:3340      LDI16 RP0,0x0001
.org 0x2DA9
    LDI R1,0x00 ; aster.c:3341      LDI R1,0
.org 0x2DAC
    PUSH16 RP0 ; aster.c:3342      PUSH16 RP0
.org 0x2DAE
    LDI16 RP0,0x0000 ; aster.c:3343      LDI16 RP0,0x0000
.org 0x2DB2
    LDI R1,0x00 ; aster.c:3344      LDI R1,0
.org 0x2DB5
    PUSH16 RP0 ; aster.c:3345      PUSH16 RP0
.org 0x2DB7
    CALL 0x13C6 ; aster.c:3346      CALL c_737072697465
.org 0x2DBA
    ADJSP +12 ; aster.c:3347      ADJSP +12
.org 0x2DBC
    LDI16 RP0,0x0000 ; aster.c:3349      LDI16 RP0,0
.org 0x2DC0
    LDI16 RP1,0x0012 ; aster.c:3351      LDI16 RP1,18
.org 0x2DC4
    ADD16 RP3,RP1 ; aster.c:3352      ADD16 RP3,RP1
.org 0x2DC6
    RET ; aster.c:3353      RET
.org 0x2DC7
    LDI16 RP1,0x0010 ; aster.c:3357      LDI16 RP1,16
.org 0x2DCB
    SUB16 RP3,RP1 ; aster.c:3358      SUB16 RP3,RP1
.org 0x2DCD
    LDI16 RP1,0xA000 ; aster.c:3359      LDI16 RP1,0xA000
.org 0x2DD1
    CMP16 RP3,RP1 ; aster.c:3360      CMP16 RP3,RP1
.org 0x2DD3
    BHS +3 ; aster.c:3361      BHS +3
.org 0x2DD5
    JMP 0x3003 ; aster.c:3362      JMP __frame_fault
.org 0x2DD8
    LDI16 RP0,0xF100 ; aster.c:3369      LDI16 RP0,0xF100
.org 0x2DDC
    PUSH16 RP0 ; aster.c:3370      PUSH16 RP0
.org 0x2DDE
    LDI16 RP0,0x0000 ; aster.c:3371      LDI16 RP0,0x0000
.org 0x2DE2
    LDI R1,0x00 ; aster.c:3372      LDI R1,0
.org 0x2DE5
    POP16 RP1 ; aster.c:3373      POP16 RP1
.org 0x2DE7
    STX [RP1],R0 ; aster.c:3374      STX [RP1],R0
.org 0x2DE9
    LDI16 RP0,0xF107 ; aster.c:3375      LDI16 RP0,0xF107
.org 0x2DED
    PUSH16 RP0 ; aster.c:3376      PUSH16 RP0
.org 0x2DEF
    LDI16 RP0,0x0001 ; aster.c:3377      LDI16 RP0,0x0001
.org 0x2DF3
    LDI R1,0x00 ; aster.c:3378      LDI R1,0
.org 0x2DF6
    POP16 RP1 ; aster.c:3379      POP16 RP1
.org 0x2DF8
    STX [RP1],R0 ; aster.c:3380      STX [RP1],R0
.org 0x2DFA
    CALL 0x151F ; aster.c:3381      CALL c_6C6F61645F617274
.org 0x2DFD
    LDI16 RP0,0xF200 ; aster.c:3383      LDI16 RP0,0xF200
.org 0x2E01
    PUSH16 RP0 ; aster.c:3384      PUSH16 RP0
.org 0x2E03
    LDI16 RP0,0x0001 ; aster.c:3385      LDI16 RP0,0x0001
.org 0x2E07
    LDI R1,0x00 ; aster.c:3386      LDI R1,0
.org 0x2E0A
    POP16 RP1 ; aster.c:3387      POP16 RP1
.org 0x2E0C
    STX [RP1],R0 ; aster.c:3388      STX [RP1],R0
.org 0x2E0E
    LDI16 RP0,0xF201 ; aster.c:3389      LDI16 RP0,0xF201
.org 0x2E12
    PUSH16 RP0 ; aster.c:3390      PUSH16 RP0
.org 0x2E14
    LDI16 RP0,0x00E6 ; aster.c:3391      LDI16 RP0,0x00E6
.org 0x2E18
    LDI R1,0x00 ; aster.c:3392      LDI R1,0
.org 0x2E1B
    POP16 RP1 ; aster.c:3393      POP16 RP1
.org 0x2E1D
    STX [RP1],R0 ; aster.c:3394      STX [RP1],R0
.org 0x2E1F
    LDI16 RP0,0x0000 ; aster.c:3396      LDI16 RP0,0x0000
.org 0x2E23
    LDI R1,0x00 ; aster.c:3397      LDI R1,0
.org 0x2E26
    PUSH16 RP0 ; aster.c:3398      PUSH16 RP0
.org 0x2E28
    LDI16 RP0,0x00BE ; aster.c:3399      LDI16 RP0,0x00BE
.org 0x2E2C
    LDI R1,0x00 ; aster.c:3400      LDI R1,0
.org 0x2E2F
    PUSH16 RP0 ; aster.c:3401      PUSH16 RP0
.org 0x2E31
    LDI16 RP0,0x005C ; aster.c:3402      LDI16 RP0,0x005C
.org 0x2E35
    LDI R1,0x00 ; aster.c:3403      LDI R1,0
.org 0x2E38
    PUSH16 RP0 ; aster.c:3404      PUSH16 RP0
.org 0x2E3A
    LDI16 RP0,0x0010 ; aster.c:3405      LDI16 RP0,0x0010
.org 0x2E3E
    LDI R1,0x00 ; aster.c:3406      LDI R1,0
.org 0x2E41
    PUSH16 RP0 ; aster.c:3407      PUSH16 RP0
.org 0x2E43
    LDI16 RP0,0x0023 ; aster.c:3408      LDI16 RP0,0x0023
.org 0x2E47
    LDI R1,0x00 ; aster.c:3409      LDI R1,0
.org 0x2E4A
    PUSH16 RP0 ; aster.c:3410      PUSH16 RP0
.org 0x2E4C
    CALL 0x1CCC ; aster.c:3411      CALL c_766F696365
.org 0x2E4F
    ADJSP +10 ; aster.c:3412      ADJSP +10
.org 0x2E51
    LDI16 RP0,0x0001 ; aster.c:3413      LDI16 RP0,0x0001
.org 0x2E55
    LDI R1,0x00 ; aster.c:3414      LDI R1,0
.org 0x2E58
    PUSH16 RP0 ; aster.c:3415      PUSH16 RP0
.org 0x2E5A
    LDI16 RP0,0x0080 ; aster.c:3416      LDI16 RP0,0x0080
.org 0x2E5E
    LDI R1,0x00 ; aster.c:3417      LDI R1,0
.org 0x2E61
    PUSH16 RP0 ; aster.c:3418      PUSH16 RP0
.org 0x2E63
    LDI16 RP0,0x00AC ; aster.c:3419      LDI16 RP0,0x00AC
.org 0x2E67
    LDI R1,0x00 ; aster.c:3420      LDI R1,0
.org 0x2E6A
    PUSH16 RP0 ; aster.c:3421      PUSH16 RP0
.org 0x2E6C
    LDI16 RP0,0x0020 ; aster.c:3422      LDI16 RP0,0x0020
.org 0x2E70
    LDI R1,0x00 ; aster.c:3423      LDI R1,0
.org 0x2E73
    PUSH16 RP0 ; aster.c:3424      PUSH16 RP0
.org 0x2E75
    LDI16 RP0,0x0037 ; aster.c:3425      LDI16 RP0,0x0037
.org 0x2E79
    LDI R1,0x00 ; aster.c:3426      LDI R1,0
.org 0x2E7C
    PUSH16 RP0 ; aster.c:3427      PUSH16 RP0
.org 0x2E7E
    CALL 0x1CCC ; aster.c:3428      CALL c_766F696365
.org 0x2E81
    ADJSP +10 ; aster.c:3429      ADJSP +10
.org 0x2E83
    LDI16 RP0,0x0002 ; aster.c:3430      LDI16 RP0,0x0002
.org 0x2E87
    LDI R1,0x00 ; aster.c:3431      LDI R1,0
.org 0x2E8A
    PUSH16 RP0 ; aster.c:3432      PUSH16 RP0
.org 0x2E8C
    LDI16 RP0,0x00B9 ; aster.c:3433      LDI16 RP0,0x00B9
.org 0x2E90
    LDI R1,0x00 ; aster.c:3434      LDI R1,0
.org 0x2E93
    PUSH16 RP0 ; aster.c:3435      PUSH16 RP0
.org 0x2E95
    LDI16 RP0,0x0080 ; aster.c:3436      LDI16 RP0,0x0080
.org 0x2E99
    LDI R1,0x00 ; aster.c:3437      LDI R1,0
.org 0x2E9C
    PUSH16 RP0 ; aster.c:3438      PUSH16 RP0
.org 0x2E9E
    LDI16 RP0,0x0030 ; aster.c:3439      LDI16 RP0,0x0030
.org 0x2EA2
    LDI R1,0x00 ; aster.c:3440      LDI R1,0
.org 0x2EA5
    PUSH16 RP0 ; aster.c:3441      PUSH16 RP0
.org 0x2EA7
    LDI16 RP0,0x0041 ; aster.c:3442      LDI16 RP0,0x0041
.org 0x2EAB
    LDI R1,0x00 ; aster.c:3443      LDI R1,0
.org 0x2EAE
    PUSH16 RP0 ; aster.c:3444      PUSH16 RP0
.org 0x2EB0
    CALL 0x1CCC ; aster.c:3445      CALL c_766F696365
.org 0x2EB3
    ADJSP +10 ; aster.c:3446      ADJSP +10
.org 0x2EB5
    CALL 0x2098 ; aster.c:3448      CALL c_7469746C65
.org 0x2EB8
    LDI16 RP0,0x0001 ; aster.c:3451      LDI16 RP0,0x0001
.org 0x2EBC
    OR R0,R1 ; aster.c:3452      OR R0,R1
.org 0x2EBE
    BNE +3 ; aster.c:3453      BNE +3
.org 0x2EC0
    JMP 0x2FF2 ; aster.c:3454      JMP L_341
.org 0x2EC3
    LDI16 RP0,0xF101 ; aster.c:3457      LDI16 RP0,0xF101
.org 0x2EC7
    LDX R0,[RP0] ; aster.c:3458      LDX R0,[RP0]
.org 0x2EC9
    LDI R1,0x00 ; aster.c:3459      LDI R1,0
.org 0x2ECC
    ANDI R0,0x01 ; aster.c:3460      ANDI R0,1
.org 0x2ECF
    LDI R1,0x00 ; aster.c:3461      LDI R1,0
.org 0x2ED2
    OR R0,R1 ; aster.c:3462      OR R0,R1
.org 0x2ED4
    BEQ +2 ; aster.c:3463      BEQ L_346
.org 0x2ED6
    JR -21 ; aster.c:3467      JR L_344
.org 0x2ED8
    LDI16 RP0,0xF101 ; aster.c:3472      LDI16 RP0,0xF101
.org 0x2EDC
    LDX R0,[RP0] ; aster.c:3473      LDX R0,[RP0]
.org 0x2EDE
    LDI R1,0x00 ; aster.c:3474      LDI R1,0
.org 0x2EE1
    ANDI R0,0x01 ; aster.c:3475      ANDI R0,1
.org 0x2EE4
    LDI R1,0x00 ; aster.c:3476      LDI R1,0
.org 0x2EE7
    OR R0,R1 ; aster.c:3477      OR R0,R1
.org 0x2EE9
    LDI16 RP0,0x0000 ; aster.c:3478      LDI16 RP0,0
.org 0x2EED
    BNE +2 ; aster.c:3479      BNE +2
.org 0x2EEF
    INC16 RP0 ; aster.c:3480      INC16 RP0
.org 0x2EF1
    OR R0,R1 ; aster.c:3481      OR R0,R1
.org 0x2EF3
    BEQ +2 ; aster.c:3482      BEQ L_351
.org 0x2EF5
    JR -31 ; aster.c:3486      JR L_349
.org 0x2EF7
    LD R0,[0x8455] ; aster.c:3490      LD R0,[c_7469636B]
.org 0x2EFB
    LDI R1,0x00 ; aster.c:3491      LDI R1,0
.org 0x2EFE
    INC16 RP0 ; aster.c:3492      INC16 RP0
.org 0x2F00
    LDI R1,0x00 ; aster.c:3493      LDI R1,0
.org 0x2F03
    ST [0x8455],R0 ; aster.c:3494      ST [c_7469636B+0],R0
.org 0x2F07
    CALL 0x1F1A ; aster.c:3495      CALL c_6D75736963
.org 0x2F0A
    LDI16 RP0,0xF410 ; aster.c:3497      LDI16 RP0,0xF410
.org 0x2F0E
    LDX R0,[RP0] ; aster.c:3498      LDX R0,[RP0]
.org 0x2F10
    LDI R1,0x00 ; aster.c:3499      LDI R1,0
.org 0x2F13
    LDI R1,0x00 ; aster.c:3500      LDI R1,0
.org 0x2F16
    STXI [RP3+0],R0 ; aster.c:3501      STXI [RP3+0],R0
.org 0x2F19
    LDI16 RP0,0xF411 ; aster.c:3502      LDI16 RP0,0xF411
.org 0x2F1D
    LDX R0,[RP0] ; aster.c:3503      LDX R0,[RP0]
.org 0x2F1F
    LDI R1,0x00 ; aster.c:3504      LDI R1,0
.org 0x2F22
    LDI R1,0x00 ; aster.c:3505      LDI R1,0
.org 0x2F25
    STXI [RP3+1],R0 ; aster.c:3506      STXI [RP3+1],R0
.org 0x2F28
    LDXI R0,[RP3+0] ; aster.c:3508      LDXI R0,[RP3+0]
.org 0x2F2B
    LDI R1,0x00 ; aster.c:3509      LDI R1,0
.org 0x2F2E
    ANDI R0,0x11 ; aster.c:3510      ANDI R0,17
.org 0x2F31
    LDI R1,0x00 ; aster.c:3511      LDI R1,0
.org 0x2F34
    OR R0,R1 ; aster.c:3512      OR R0,R1
.org 0x2F36
    BNE +24 ; aster.c:3513      BNE L_353
.org 0x2F38
    LDXI R0,[RP3+1] ; aster.c:3515      LDXI R0,[RP3+1]
.org 0x2F3B
    LDI R1,0x00 ; aster.c:3516      LDI R1,0
.org 0x2F3E
    ANDI R0,0x01 ; aster.c:3517      ANDI R0,1
.org 0x2F41
    LDI R1,0x00 ; aster.c:3518      LDI R1,0
.org 0x2F44
    OR R0,R1 ; aster.c:3519      OR R0,R1
.org 0x2F46
    LDI16 RP0,0x0000 ; aster.c:3520      LDI16 RP0,0
.org 0x2F4A
    BEQ +2 ; aster.c:3521      BEQ +2
.org 0x2F4C
    INC16 RP0 ; aster.c:3522      INC16 RP0
.org 0x2F4E
    JR +4 ; aster.c:3523      JR L_354
.org 0x2F50
    LDI16 RP0,0x0001 ; aster.c:3525      LDI16 RP0,1
.org 0x2F54
    LDI R1,0x00 ; aster.c:3527      LDI R1,0
.org 0x2F57
    LDI R1,0x00 ; aster.c:3528      LDI R1,0
.org 0x2F5A
    STXI [RP3+2],R0 ; aster.c:3529      STXI [RP3+2],R0
.org 0x2F5D
    LDXI R0,[RP3+0] ; aster.c:3530      LDXI R0,[RP3+0]
.org 0x2F60
    LDI R1,0x00 ; aster.c:3531      LDI R1,0
.org 0x2F63
    ANDI R0,0x08 ; aster.c:3532      ANDI R0,8
.org 0x2F66
    LDI R1,0x00 ; aster.c:3533      LDI R1,0
.org 0x2F69
    LDI R1,0x00 ; aster.c:3534      LDI R1,0
.org 0x2F6C
    LDI R1,0x00 ; aster.c:3535      LDI R1,0
.org 0x2F6F
    STXI [RP3+3],R0 ; aster.c:3536      STXI [RP3+3],R0
.org 0x2F72
    LD R0,[0x844C] ; aster.c:3538      LD R0,[c_7374617465]
.org 0x2F76
    LDI R1,0x00 ; aster.c:3539      LDI R1,0
.org 0x2F79
    LDI16 RP1,0x0001 ; aster.c:3540      LDI16 RP1,0x0001
.org 0x2F7D
    CMP16 RP0,RP1 ; aster.c:3541      CMP16 RP0,RP1
.org 0x2F7F
    BNE +47 ; aster.c:3542      BNE L_355
.org 0x2F81
    LDXI R0,[RP3+0] ; aster.c:3545      LDXI R0,[RP3+0]
.org 0x2F84
    LDI R1,0x00 ; aster.c:3546      LDI R1,0
.org 0x2F87
    LDI R1,0x00 ; aster.c:3547      LDI R1,0
.org 0x2F8A
    PUSH16 RP0 ; aster.c:3548      PUSH16 RP0
.org 0x2F8C
    LDXI R0,[RP3+2] ; aster.c:3549      LDXI R0,[RP3+2]
.org 0x2F8F
    LDI R1,0x00 ; aster.c:3550      LDI R1,0
.org 0x2F92
    LDI R1,0x00 ; aster.c:3551      LDI R1,0
.org 0x2F95
    PUSH16 RP0 ; aster.c:3552      PUSH16 RP0
.org 0x2F97
    CALL 0x236E ; aster.c:3553      CALL c_757064617465
.org 0x2F9A
    ADJSP +4 ; aster.c:3554      ADJSP +4
.org 0x2F9C
    LD R0,[0x844C] ; aster.c:3556      LD R0,[c_7374617465]
.org 0x2FA0
    LDI R1,0x00 ; aster.c:3557      LDI R1,0
.org 0x2FA3
    LDI16 RP1,0x0001 ; aster.c:3558      LDI16 RP1,0x0001
.org 0x2FA7
    CMP16 RP0,RP1 ; aster.c:3559      CMP16 RP0,RP1
.org 0x2FA9
    BNE +3 ; aster.c:3560      BNE L_358
.org 0x2FAB
    CALL 0x298E ; aster.c:3562      CALL c_72656E646572
.org 0x2FAE
    JR +50 ; aster.c:3565      JR L_356
.org 0x2FB0
    LDXI R0,[RP3+3] ; aster.c:3568      LDXI R0,[RP3+3]
.org 0x2FB3
    LDI R1,0x00 ; aster.c:3569      LDI R1,0
.org 0x2FB6
    OR R0,R1 ; aster.c:3570      OR R0,R1
.org 0x2FB8
    BEQ +29 ; aster.c:3571      BEQ L_362
.org 0x2FBA
    LD R0,[0x8457] ; aster.c:3573      LD R0,[c_70726576696F75735F7374617274]
.org 0x2FBE
    LDI R1,0x00 ; aster.c:3574      LDI R1,0
.org 0x2FC1
    OR R0,R1 ; aster.c:3575      OR R0,R1
.org 0x2FC3
    LDI16 RP0,0x0000 ; aster.c:3576      LDI16 RP0,0
.org 0x2FC7
    BNE +2 ; aster.c:3577      BNE +2
.org 0x2FC9
    INC16 RP0 ; aster.c:3578      INC16 RP0
.org 0x2FCB
    OR R0,R1 ; aster.c:3579      OR R0,R1
.org 0x2FCD
    LDI16 RP0,0x0000 ; aster.c:3580      LDI16 RP0,0
.org 0x2FD1
    BEQ +2 ; aster.c:3581      BEQ +2
.org 0x2FD3
    INC16 RP0 ; aster.c:3582      INC16 RP0
.org 0x2FD5
    JR +4 ; aster.c:3583      JR L_363
.org 0x2FD7
    LDI16 RP0,0x0000 ; aster.c:3585      LDI16 RP0,0
.org 0x2FDB
    OR R0,R1 ; aster.c:3587      OR R0,R1
.org 0x2FDD
    BEQ +3 ; aster.c:3588      BEQ L_360
.org 0x2FDF
    CALL 0x2196 ; aster.c:3590      CALL c_73746172745F67616D65
.org 0x2FE2
    LDXI R0,[RP3+3] ; aster.c:3594      LDXI R0,[RP3+3]
.org 0x2FE5
    LDI R1,0x00 ; aster.c:3595      LDI R1,0
.org 0x2FE8
    LDI R1,0x00 ; aster.c:3596      LDI R1,0
.org 0x2FEB
    ST [0x8457],R0 ; aster.c:3597      ST [c_70726576696F75735F7374617274+0],R0
.org 0x2FEF
    JMP 0x2EB8 ; aster.c:3601      JMP L_339
.org 0x2FF2
    LDI16 RP0,0x0000 ; aster.c:3605      LDI16 RP0,0x0000
.org 0x2FF6
    JR +4 ; aster.c:3606      JR L_331
.org 0x2FF8
    LDI16 RP0,0x0000 ; aster.c:3608      LDI16 RP0,0
.org 0x2FFC
    LDI16 RP1,0x0010 ; aster.c:3610      LDI16 RP1,16
.org 0x3000
    ADD16 RP3,RP1 ; aster.c:3611      ADD16 RP3,RP1
.org 0x3002
    RET ; aster.c:3612      RET
.org 0x3003
    HALT ; aster.c:3614      HALT
.org 0x3004
    JR -3 ; aster.c:3615      JR __frame_fault
.org 0x3006
    LDI16 RP2,0x0000 ; aster.c:3618      LDI16 RP2,0
.org 0x300A
    SHR R3 ; aster.c:3620      SHR R3
.org 0x300C
    RCR R2 ; aster.c:3621      RCR R2
.org 0x300E
    BCC +2 ; aster.c:3622      BCC __mul_next
.org 0x3010
    ADD16 RP2,RP0 ; aster.c:3623      ADD16 RP2,RP0
.org 0x3012
    ADD16 RP0,RP0 ; aster.c:3625      ADD16 RP0,RP0
.org 0x3014
    TEST R3,R3 ; aster.c:3626      TEST R3,R3
.org 0x3016
    BNE -14 ; aster.c:3627      BNE __mul_loop
.org 0x3018
    TEST R2,R2 ; aster.c:3628      TEST R2,R2
.org 0x301A
    BNE -18 ; aster.c:3629      BNE __mul_loop
.org 0x301C
    MOV16 RP0,RP2 ; aster.c:3630      MOV16 RP0,RP2
.org 0x301E
    RET ; aster.c:3631      RET
.org 0x301F
    .byte 0x41,0x53,0x54,0x45,0x52,0x20,0x54,0x52,0x41,0x49,0x4C,0x00
.org 0x302B
    .byte 0x45,0x4E,0x45,0x52,0x47,0x59,0x20,0x43,0x52,0x59,0x53,0x54,0x41,0x4C,0x53,0x00
.org 0x303B
    .byte 0x41,0x52,0x52,0x4F,0x57,0x53,0x20,0x4D,0x4F,0x56,0x45,0x20,0x20,0x5A,0x20,0x4A
.org 0x304B
    .byte 0x55,0x4D,0x50,0x00
.org 0x304F
    .byte 0x43,0x4F,0x4C,0x4C,0x45,0x43,0x54,0x20,0x54,0x48,0x52,0x45,0x45,0x20,0x50,0x45
.org 0x305F
    .byte 0x52,0x20,0x53,0x54,0x41,0x47,0x45,0x00
.org 0x3067
    .byte 0x50,0x52,0x45,0x53,0x53,0x20,0x45,0x4E,0x54,0x45,0x52,0x00
.org 0x3073
    .byte 0x53,0x49,0x47,0x4E,0x41,0x4C,0x20,0x52,0x45,0x53,0x54,0x4F,0x52,0x45,0x44,0x00
.org 0x3083
    .byte 0x53,0x55,0x49,0x54,0x20,0x4C,0x4F,0x53,0x54,0x00
.org 0x308D
    .byte 0x50,0x52,0x45,0x53,0x53,0x20,0x45,0x4E,0x54,0x45,0x52,0x20,0x54,0x4F,0x20,0x52
.org 0x309D
    .byte 0x45,0x54,0x52,0x59,0x00
.org 0x30A2
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x30B2
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x30C2
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x09,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x30D2
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x30E2
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x20,0x00,0x00,0x02,0x22,0x00,0x00,0x22,0x22,0x20
.org 0x30F2
    .byte 0x02,0x22,0x22,0x22,0x22,0x22,0x22,0x22,0x22,0x22,0x22,0x22,0x22,0x22,0x22,0x22
.org 0x3102
    .byte 0x77,0x77,0x77,0x77,0x66,0x66,0x66,0x66,0x55,0x45,0x55,0x45,0x54,0x54,0x45,0x54
.org 0x3112
    .byte 0x44,0x55,0x54,0x45,0x45,0x45,0x44,0x54,0x55,0x54,0x45,0x44,0x44,0x44,0x44,0x44
.org 0x3122
    .byte 0x44,0x44,0x54,0x44,0x45,0x44,0x44,0x54,0x44,0x54,0x54,0x44,0x54,0x44,0x45,0x45
.org 0x3132
    .byte 0x44,0x45,0x44,0x44,0x45,0x44,0x44,0x54,0x44,0x54,0x44,0x45,0x44,0x44,0x54,0x44
.org 0x3142
    .byte 0xBB,0xBB,0xBB,0xBB,0xAA,0xAA,0xAA,0xAA,0xA5,0xA5,0x5A,0x5A,0x55,0x55,0x55,0x55
.org 0x3152
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x3162
    .byte 0x33,0x33,0x33,0x33,0x33,0x33,0x33,0x33,0x33,0x33,0x33,0x33,0x33,0x33,0x33,0x23
.org 0x3172
    .byte 0x33,0x33,0x33,0x33,0x33,0x33,0x33,0x33,0x32,0x33,0x33,0x33,0x33,0x33,0x33,0x33
.org 0x3182
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x09,0x00,0x00
.org 0x3192
    .byte 0x00,0x99,0x90,0x00,0x00,0x09,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x31A2
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x0B,0xBB,0x00,0x00,0xB8,0x88,0x00,0x0B,0x88,0xDD
.org 0x31B2
    .byte 0x00,0x0B,0x8D,0xD9,0x00,0x0B,0x88,0xDD,0x00,0x00,0xB8,0x88,0x00,0x00,0x0B,0xBB
.org 0x31C2
    .byte 0x00,0x00,0x00,0x00,0xBB,0xB0,0x00,0x00,0x88,0x8B,0x00,0x00,0xDD,0x88,0xB0,0x00
.org 0x31D2
    .byte 0x9D,0x88,0xB0,0x00,0xDD,0x88,0xB0,0x00,0x88,0x8B,0x00,0x00,0xBB,0xB0,0x00,0x00
.org 0x31E2
    .byte 0x00,0x00,0x06,0x66,0x00,0x00,0x6B,0x66,0x00,0x0B,0x6B,0x66,0x00,0x0B,0x06,0xBB
.org 0x31F2
    .byte 0x00,0x00,0x06,0x66,0x00,0x00,0x0B,0xB0,0x00,0x00,0x0B,0xB0,0x00,0x00,0xBB,0xB0
.org 0x3202
    .byte 0x66,0x60,0x00,0x00,0x66,0xB6,0x00,0x00,0x66,0xB6,0xB0,0x00,0xBB,0x60,0x0B,0x00
.org 0x3212
    .byte 0x66,0x60,0x00,0x00,0x0B,0xB0,0x00,0x00,0x0B,0xB0,0x00,0x00,0x0B,0xBB,0x00,0x00
.org 0x3222
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x0B,0xBB,0x00,0x00,0xB8,0x88,0x00,0x0B,0x88,0xDD
.org 0x3232
    .byte 0x00,0x0B,0x8D,0xD9,0x00,0x0B,0x88,0xDD,0x00,0x00,0xB8,0x88,0x00,0x00,0x0B,0xBB
.org 0x3242
    .byte 0x00,0x00,0x00,0x00,0xBB,0xB0,0x00,0x00,0x88,0x8B,0x00,0x00,0xDD,0x88,0xB0,0x00
.org 0x3252
    .byte 0x9D,0x88,0xB0,0x00,0xDD,0x88,0xB0,0x00,0x88,0x8B,0x00,0x00,0xBB,0xB0,0x00,0x00
.org 0x3262
    .byte 0x00,0x00,0x06,0x66,0x00,0x00,0x6B,0x66,0x00,0x0B,0x6B,0x66,0x00,0x0B,0x06,0xBB
.org 0x3272
    .byte 0x00,0x00,0x06,0x66,0x00,0x00,0x0B,0xB0,0x00,0x00,0xBB,0x00,0x00,0x0B,0xB0,0x00
.org 0x3282
    .byte 0x66,0x60,0x00,0x00,0x66,0xB6,0x00,0x00,0x66,0xB6,0xB0,0x00,0xBB,0x60,0x0B,0x00
.org 0x3292
    .byte 0x66,0x60,0x00,0x00,0x0B,0xB0,0x00,0x00,0x00,0xBB,0x00,0x00,0x00,0x0B,0xB0,0x00
.org 0x32A2
    .byte 0x00,0x00,0x00,0x00,0x00,0xCC,0xCC,0x00,0x0C,0x44,0x44,0xC0,0xC4,0xE4,0x4E,0x4C
.org 0x32B2
    .byte 0xC4,0x44,0x44,0x4C,0x0C,0xCC,0xCC,0xC0,0x00,0xC0,0x0C,0x00,0x0C,0x00,0x00,0xC0
.org 0x32C2
    .byte 0x00,0x0E,0x00,0x00,0x00,0xEE,0xE0,0x00,0x0E,0xE9,0xEE,0x00,0xEE,0x99,0x9E,0xE0
.org 0x32D2
    .byte 0x0E,0xE9,0xEE,0x00,0x00,0xEE,0xE0,0x00,0x00,0x0E,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x32E2
    .byte 0x00,0x0B,0xB0,0x00,0x00,0xB9,0x9B,0x00,0x0B,0x99,0x99,0xB0,0xBB,0x99,0x99,0xBB
.org 0x32F2
    .byte 0x0B,0x99,0x99,0xB0,0x00,0xB9,0x9B,0x00,0x00,0x0B,0xB0,0x00,0x00,0x0A,0xA0,0x00
.org 0x3302
    .byte 0x00,0x00,0x00,0x00,0x00,0xCC,0x0C,0xC0,0x0C,0xCC,0xCC,0xCC,0x0C,0xCC,0xCC,0xCC
.org 0x3312
    .byte 0x00,0xCC,0xCC,0xC0,0x00,0x0C,0xCC,0x00,0x00,0x00,0xC0,0x00,0x00,0x00,0x00,0x00
.org 0x3322
    .byte 0x0E,0x11,0x11,0x1F,0x11,0x11,0x11,0x1E,0x11,0x11,0x1E,0x11,0x11,0x1E,0x0E,0x11
.org 0x3332
    .byte 0x10,0x10,0x10,0x11,0x0E,0x1E,0x11,0x11,0x11,0x11,0x11,0x1E,0x1F,0x10,0x10,0x1E
.org 0x3342
    .byte 0x10,0x10,0x1F,0x1F,0x10,0x10,0x1E,0x10,0x10,0x10,0x0E,0x11,0x10,0x17,0x11,0x11
.org 0x3352
    .byte 0x0F,0x11,0x11,0x11,0x1F,0x11,0x11,0x11,0x0E,0x04,0x04,0x04,0x04,0x04,0x0E,0x07
.org 0x3362
    .byte 0x02,0x02,0x02,0x12,0x12,0x0C,0x11,0x12,0x14,0x18,0x14,0x12,0x11,0x10,0x10,0x10
.org 0x3372
    .byte 0x10,0x10,0x10,0x1F,0x11,0x1B,0x15,0x15,0x11,0x11,0x11,0x11,0x19,0x15,0x13,0x11
.org 0x3382
    .byte 0x11,0x11,0x0E,0x11,0x11,0x11,0x11,0x11,0x0E,0x1E,0x11,0x11,0x1E,0x10,0x10,0x10
.org 0x3392
    .byte 0x0E,0x11,0x11,0x11,0x15,0x12,0x0D,0x1E,0x11,0x11,0x1E,0x14,0x12,0x11,0x0F,0x10
.org 0x33A2
    .byte 0x10,0x0E,0x01,0x01,0x1E,0x1F,0x04,0x04,0x04,0x04,0x04,0x04,0x11,0x11,0x11,0x11
.org 0x33B2
    .byte 0x11,0x11,0x0E,0x11,0x11,0x11,0x11,0x11,0x0A,0x04,0x11,0x11,0x11,0x15,0x15,0x1B
.org 0x33C2
    .byte 0x11,0x11,0x11,0x0A,0x04,0x0A,0x11,0x11,0x11,0x11,0x0A,0x04,0x04,0x04,0x04,0x1F
.org 0x33D2
    .byte 0x01,0x02,0x04,0x08,0x10,0x1F,0x0E,0x11,0x13,0x15,0x19,0x11,0x0E,0x04,0x0C,0x04
.org 0x33E2
    .byte 0x04,0x04,0x04,0x0E,0x0E,0x11,0x01,0x02,0x04,0x08,0x1F,0x1E,0x01,0x01,0x0E,0x01
.org 0x33F2
    .byte 0x01,0x1E,0x02,0x06,0x0A,0x12,0x1F,0x02,0x02,0x1F,0x10,0x10,0x1E,0x01,0x01,0x1E
.org 0x3402
    .byte 0x0E,0x10,0x10,0x1E,0x11,0x11,0x0E,0x1F,0x01,0x02,0x04,0x08,0x08,0x08,0x0E,0x11
.org 0x3412
    .byte 0x11,0x0E,0x11,0x11,0x0E,0x0E,0x11,0x11,0x0F,0x01,0x01,0x0E
.org 0x341E
    .byte 0x23,0x01,0x35,0x02,0x46,0x03,0x57,0x04,0x34,0x04,0x55,0x06,0x86,0x09,0xC8,0x0D
.org 0x342E
    .byte 0xAB,0x04,0xFD,0x0F,0x86,0x04,0xFE,0x08,0x66,0x0D,0xEF,0x0D,0xE5,0x0F,0xFF,0x0F
.org 0x343E
    .byte 0x13,0x02,0x24,0x03,0x36,0x05,0x47,0x07,0x34,0x04,0x45,0x07,0x76,0x0A,0xBA,0x0F
.org 0x344E
    .byte 0xAB,0x04,0xFD,0x0F,0x86,0x04,0xFE,0x08,0x66,0x0D,0xEF,0x0D,0xE5,0x0F,0xFF,0x0F
.org 0x345E
    .byte 0x24,0x01,0x35,0x02,0x58,0x03,0x8A,0x05,0x45,0x03,0x67,0x05,0x9A,0x07,0xEF,0x0C
.org 0x346E
    .byte 0xAB,0x04,0xFD,0x0F,0x86,0x04,0xFE,0x08,0x66,0x0D,0xEF,0x0D,0xE5,0x0F,0xFF,0x0F
.org 0x347E
    .byte 0x00,0x00,0x00,0x9A,0xB2,0x00,0x7A,0xC8,0x00,0x07,0xE1,0x00,0x9A,0x0B,0x01,0x35
.org 0x348E
    .byte 0x65,0x01,0x34,0x17,0x02,0x51,0xA2,0x02,0x6A,0xCA,0x02,0xE7,0x21,0x03,0x1A,0x84
.org 0x349E
    .byte 0x03,0xA0,0xB9,0x03,0x69,0x2E,0x04,0x7E,0xB1,0x04,0xA1,0x44,0x05,0xD3,0x94,0x05
.org 0x34AE
    .byte 0x08,0x0A,0x0C,0x0A,0x09,0x0B,0x0D,0x0B,0x0A,0x0C,0x0E,0x0C,0x09,0x0B,0x0D,0x07
.org 0x34BE
    .byte 0x08,0x0A,0x0F,0x0C,0x09,0x0B,0x0D,0x0B,0x0A,0x0C,0x0E,0x0A,0x07,0x09,0x0C,0x00
.org 0x34CE
    .byte 0x01,0x01,0x02,0x02,0x03,0x03,0x04,0x04,0x01,0x01,0x02,0x02,0x03,0x03,0x04,0x04
.org 0x34DE
    .byte 0x08,0x0C,0x1B,0x1F,0x33
.org 0x34E3
    .byte 0xC2,0xA4,0xC2,0xA4,0xC2
