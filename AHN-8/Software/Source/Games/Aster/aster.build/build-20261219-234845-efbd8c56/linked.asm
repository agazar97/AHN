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
    CALL 0x2DE0 ; CALL 11744
.org 0x1063
    JMP 0x0208 ; JMP 0x0208
.org 0x1066
    LDI16 RP0,0x8010 ; untitled.c:132      LDI16 RP0,c_617274
.org 0x106A
    LDI16 RP1,0x30A2 ; untitled.c:133      LDI16 RP1,init_0
.org 0x106E
    LDI16 RP2,0x0280 ; untitled.c:134      LDI16 RP2,640
.org 0x1072
    PUSH16 RP3 ; untitled.c:135      PUSH16 RP3
.org 0x1074
    LDX R6,[RP1] ; untitled.c:137      LDX R6,[RP1]
.org 0x1076
    STX [RP0],R6 ; untitled.c:138      STX [RP0],R6
.org 0x1078
    INC16 RP0 ; untitled.c:139      INC16 RP0
.org 0x107A
    INC16 RP1 ; untitled.c:140      INC16 RP1
.org 0x107C
    DEC16 RP2 ; untitled.c:141      DEC16 RP2
.org 0x107E
    BNE -12 ; untitled.c:142      BNE L_1
.org 0x1080
    POP16 RP3 ; untitled.c:143      POP16 RP3
.org 0x1082
    LDI16 RP0,0x8290 ; untitled.c:145      LDI16 RP0,c_666F6E745F726F7773
.org 0x1086
    LDI16 RP1,0x3322 ; untitled.c:146      LDI16 RP1,init_1
.org 0x108A
    LDI16 RP2,0x00FC ; untitled.c:147      LDI16 RP2,252
.org 0x108E
    PUSH16 RP3 ; untitled.c:148      PUSH16 RP3
.org 0x1090
    LDX R6,[RP1] ; untitled.c:150      LDX R6,[RP1]
.org 0x1092
    STX [RP0],R6 ; untitled.c:151      STX [RP0],R6
.org 0x1094
    INC16 RP0 ; untitled.c:152      INC16 RP0
.org 0x1096
    INC16 RP1 ; untitled.c:153      INC16 RP1
.org 0x1098
    DEC16 RP2 ; untitled.c:154      DEC16 RP2
.org 0x109A
    BNE -12 ; untitled.c:155      BNE L_2
.org 0x109C
    POP16 RP3 ; untitled.c:156      POP16 RP3
.org 0x109E
    LDI16 RP0,0x838C ; untitled.c:158      LDI16 RP0,c_70616C6574746573
.org 0x10A2
    LDI16 RP1,0x341E ; untitled.c:159      LDI16 RP1,init_2
.org 0x10A6
    LDI16 RP2,0x0060 ; untitled.c:160      LDI16 RP2,96
.org 0x10AA
    PUSH16 RP3 ; untitled.c:161      PUSH16 RP3
.org 0x10AC
    LDX R6,[RP1] ; untitled.c:163      LDX R6,[RP1]
.org 0x10AE
    STX [RP0],R6 ; untitled.c:164      STX [RP0],R6
.org 0x10B0
    INC16 RP0 ; untitled.c:165      INC16 RP0
.org 0x10B2
    INC16 RP1 ; untitled.c:166      INC16 RP1
.org 0x10B4
    DEC16 RP2 ; untitled.c:167      DEC16 RP2
.org 0x10B6
    BNE -12 ; untitled.c:168      BNE L_3
.org 0x10B8
    POP16 RP3 ; untitled.c:169      POP16 RP3
.org 0x10BA
    LDI16 RP0,0x83EC ; untitled.c:171      LDI16 RP0,c_6E6F746573
.org 0x10BE
    LDI16 RP1,0x347E ; untitled.c:172      LDI16 RP1,init_3
.org 0x10C2
    LDI16 RP2,0x0030 ; untitled.c:173      LDI16 RP2,48
.org 0x10C6
    PUSH16 RP3 ; untitled.c:174      PUSH16 RP3
.org 0x10C8
    LDX R6,[RP1] ; untitled.c:176      LDX R6,[RP1]
.org 0x10CA
    STX [RP0],R6 ; untitled.c:177      STX [RP0],R6
.org 0x10CC
    INC16 RP0 ; untitled.c:178      INC16 RP0
.org 0x10CE
    INC16 RP1 ; untitled.c:179      INC16 RP1
.org 0x10D0
    DEC16 RP2 ; untitled.c:180      DEC16 RP2
.org 0x10D2
    BNE -12 ; untitled.c:181      BNE L_4
.org 0x10D4
    POP16 RP3 ; untitled.c:182      POP16 RP3
.org 0x10D6
    LDI16 RP0,0x841C ; untitled.c:184      LDI16 RP0,c_6D656C6F6479
.org 0x10DA
    LDI16 RP1,0x34AE ; untitled.c:185      LDI16 RP1,init_4
.org 0x10DE
    LDI16 RP2,0x0020 ; untitled.c:186      LDI16 RP2,32
.org 0x10E2
    PUSH16 RP3 ; untitled.c:187      PUSH16 RP3
.org 0x10E4
    LDX R6,[RP1] ; untitled.c:189      LDX R6,[RP1]
.org 0x10E6
    STX [RP0],R6 ; untitled.c:190      STX [RP0],R6
.org 0x10E8
    INC16 RP0 ; untitled.c:191      INC16 RP0
.org 0x10EA
    INC16 RP1 ; untitled.c:192      INC16 RP1
.org 0x10EC
    DEC16 RP2 ; untitled.c:193      DEC16 RP2
.org 0x10EE
    BNE -12 ; untitled.c:194      BNE L_5
.org 0x10F0
    POP16 RP3 ; untitled.c:195      POP16 RP3
.org 0x10F2
    LDI16 RP0,0x843C ; untitled.c:197      LDI16 RP0,c_62617373
.org 0x10F6
    LDI16 RP1,0x34CE ; untitled.c:198      LDI16 RP1,init_5
.org 0x10FA
    LDI16 RP2,0x0010 ; untitled.c:199      LDI16 RP2,16
.org 0x10FE
    PUSH16 RP3 ; untitled.c:200      PUSH16 RP3
.org 0x1100
    LDX R6,[RP1] ; untitled.c:202      LDX R6,[RP1]
.org 0x1102
    STX [RP0],R6 ; untitled.c:203      STX [RP0],R6
.org 0x1104
    INC16 RP0 ; untitled.c:204      INC16 RP0
.org 0x1106
    INC16 RP1 ; untitled.c:205      INC16 RP1
.org 0x1108
    DEC16 RP2 ; untitled.c:206      DEC16 RP2
.org 0x110A
    BNE -12 ; untitled.c:207      BNE L_6
.org 0x110C
    POP16 RP3 ; untitled.c:208      POP16 RP3
.org 0x110E
    LDI16 RP0,0x0012 ; untitled.c:210      LDI16 RP0,0x0012
.org 0x1112
    LDI R1,0x00 ; untitled.c:211      LDI R1,0
.org 0x1115
    ST [0x846A],R0 ; untitled.c:212      ST [c_70697431+0],R0
.org 0x1119
    LDI16 RP0,0x000F ; untitled.c:213      LDI16 RP0,0x000F
.org 0x111D
    LDI R1,0x00 ; untitled.c:214      LDI R1,0
.org 0x1120
    ST [0x846B],R0 ; untitled.c:215      ST [c_70697431+1],R0
.org 0x1124
    LDI16 RP0,0x0014 ; untitled.c:216      LDI16 RP0,0x0014
.org 0x1128
    LDI R1,0x00 ; untitled.c:217      LDI R1,0
.org 0x112B
    ST [0x846C],R0 ; untitled.c:218      ST [c_70697431+2],R0
.org 0x112F
    LDI16 RP0,0x0028 ; untitled.c:220      LDI16 RP0,0x0028
.org 0x1133
    LDI R1,0x00 ; untitled.c:221      LDI R1,0
.org 0x1136
    ST [0x846D],R0 ; untitled.c:222      ST [c_70697432+0],R0
.org 0x113A
    LDI16 RP0,0x0023 ; untitled.c:223      LDI16 RP0,0x0023
.org 0x113E
    LDI R1,0x00 ; untitled.c:224      LDI R1,0
.org 0x1141
    ST [0x846E],R0 ; untitled.c:225      ST [c_70697432+1],R0
.org 0x1145
    LDI16 RP0,0x0027 ; untitled.c:226      LDI16 RP0,0x0027
.org 0x1149
    LDI R1,0x00 ; untitled.c:227      LDI R1,0
.org 0x114C
    ST [0x846F],R0 ; untitled.c:228      ST [c_70697432+2],R0
.org 0x1150
    LDI16 RP0,0x000A ; untitled.c:230      LDI16 RP0,0x000A
.org 0x1154
    LDI R1,0x00 ; untitled.c:231      LDI R1,0
.org 0x1157
    ST [0x8470],R0 ; untitled.c:232      ST [c_706C6174666F726D31+0],R0
.org 0x115B
    LDI16 RP0,0x0009 ; untitled.c:233      LDI16 RP0,0x0009
.org 0x115F
    LDI R1,0x00 ; untitled.c:234      LDI R1,0
.org 0x1162
    ST [0x8471],R0 ; untitled.c:235      ST [c_706C6174666F726D31+1],R0
.org 0x1166
    LDI16 RP0,0x000A ; untitled.c:236      LDI16 RP0,0x000A
.org 0x116A
    LDI R1,0x00 ; untitled.c:237      LDI R1,0
.org 0x116D
    ST [0x8472],R0 ; untitled.c:238      ST [c_706C6174666F726D31+2],R0
.org 0x1171
    LDI16 RP0,0x001D ; untitled.c:240      LDI16 RP0,0x001D
.org 0x1175
    LDI R1,0x00 ; untitled.c:241      LDI R1,0
.org 0x1178
    ST [0x8473],R0 ; untitled.c:242      ST [c_706C6174666F726D32+0],R0
.org 0x117C
    LDI16 RP0,0x0019 ; untitled.c:243      LDI16 RP0,0x0019
.org 0x1180
    LDI R1,0x00 ; untitled.c:244      LDI R1,0
.org 0x1183
    ST [0x8474],R0 ; untitled.c:245      ST [c_706C6174666F726D32+1],R0
.org 0x1187
    LDI16 RP0,0x001D ; untitled.c:246      LDI16 RP0,0x001D
.org 0x118B
    LDI R1,0x00 ; untitled.c:247      LDI R1,0
.org 0x118E
    ST [0x8475],R0 ; untitled.c:248      ST [c_706C6174666F726D32+2],R0
.org 0x1192
    LDI16 RP0,0x8476 ; untitled.c:250      LDI16 RP0,c_67656D5F636F6C756D6E
.org 0x1196
    LDI16 RP1,0x34DE ; untitled.c:251      LDI16 RP1,init_6
.org 0x119A
    LDI16 RP2,0x0005 ; untitled.c:252      LDI16 RP2,5
.org 0x119E
    PUSH16 RP3 ; untitled.c:253      PUSH16 RP3
.org 0x11A0
    LDX R6,[RP1] ; untitled.c:255      LDX R6,[RP1]
.org 0x11A2
    STX [RP0],R6 ; untitled.c:256      STX [RP0],R6
.org 0x11A4
    INC16 RP0 ; untitled.c:257      INC16 RP0
.org 0x11A6
    INC16 RP1 ; untitled.c:258      INC16 RP1
.org 0x11A8
    DEC16 RP2 ; untitled.c:259      DEC16 RP2
.org 0x11AA
    BNE -12 ; untitled.c:260      BNE L_7
.org 0x11AC
    POP16 RP3 ; untitled.c:261      POP16 RP3
.org 0x11AE
    LDI16 RP0,0x847B ; untitled.c:263      LDI16 RP0,c_67656D5F79
.org 0x11B2
    LDI16 RP1,0x34E3 ; untitled.c:264      LDI16 RP1,init_7
.org 0x11B6
    LDI16 RP2,0x0005 ; untitled.c:265      LDI16 RP2,5
.org 0x11BA
    PUSH16 RP3 ; untitled.c:266      PUSH16 RP3
.org 0x11BC
    LDX R6,[RP1] ; untitled.c:268      LDX R6,[RP1]
.org 0x11BE
    STX [RP0],R6 ; untitled.c:269      STX [RP0],R6
.org 0x11C0
    INC16 RP0 ; untitled.c:270      INC16 RP0
.org 0x11C2
    INC16 RP1 ; untitled.c:271      INC16 RP1
.org 0x11C4
    DEC16 RP2 ; untitled.c:272      DEC16 RP2
.org 0x11C6
    BNE -12 ; untitled.c:273      BNE L_8
.org 0x11C8
    POP16 RP3 ; untitled.c:274      POP16 RP3
.org 0x11CA
    RET ; untitled.c:275      RET
.org 0x11CB
    LDI16 RP1,0x0008 ; untitled.c:279      LDI16 RP1,8
.org 0x11CF
    SUB16 RP3,RP1 ; untitled.c:280      SUB16 RP3,RP1
.org 0x11D1
    LDI16 RP1,0xA000 ; untitled.c:281      LDI16 RP1,0xA000
.org 0x11D5
    CMP16 RP3,RP1 ; untitled.c:282      CMP16 RP3,RP1
.org 0x11D7
    BHS +3 ; untitled.c:283      BHS +3
.org 0x11D9
    JMP 0x301C ; untitled.c:284      JMP __frame_fault
.org 0x11DC
    LDS16 RP0,[SP+2] ; untitled.c:285      LDS16 RP0,[SP+2]
.org 0x11DF
    STXI16 [RP3+0],RP0 ; untitled.c:286      STXI16 [RP3+0],RP0
.org 0x11E2
    LDI16 RP0,0xF104 ; untitled.c:288      LDI16 RP0,0xF104
.org 0x11E6
    PUSH16 RP0 ; untitled.c:289      PUSH16 RP0
.org 0x11E8
    LDXI16 RP0,[RP3+0] ; untitled.c:290      LDXI16 RP0,[RP3+0]
.org 0x11EB
    LDI R1,0x00 ; untitled.c:291      LDI R1,0
.org 0x11EE
    LDI R1,0x00 ; untitled.c:292      LDI R1,0
.org 0x11F1
    POP16 RP1 ; untitled.c:293      POP16 RP1
.org 0x11F3
    STX [RP1],R0 ; untitled.c:294      STX [RP1],R0
.org 0x11F5
    LDI16 RP0,0xF105 ; untitled.c:295      LDI16 RP0,0xF105
.org 0x11F9
    PUSH16 RP0 ; untitled.c:296      PUSH16 RP0
.org 0x11FB
    LDXI16 RP0,[RP3+0] ; untitled.c:297      LDXI16 RP0,[RP3+0]
.org 0x11FE
    MOV R0,R1 ; untitled.c:298      MOV R0,R1
.org 0x1200
    LDI R1,0x00 ; untitled.c:299      LDI R1,0
.org 0x1203
    LDI R1,0x00 ; untitled.c:300      LDI R1,0
.org 0x1206
    LDI R1,0x00 ; untitled.c:301      LDI R1,0
.org 0x1209
    POP16 RP1 ; untitled.c:302      POP16 RP1
.org 0x120B
    STX [RP1],R0 ; untitled.c:303      STX [RP1],R0
.org 0x120D
    LDI16 RP0,0x0000 ; untitled.c:305      LDI16 RP0,0
.org 0x1211
    LDI16 RP1,0x0008 ; untitled.c:307      LDI16 RP1,8
.org 0x1215
    ADD16 RP3,RP1 ; untitled.c:308      ADD16 RP3,RP1
.org 0x1217
    RET ; untitled.c:309      RET
.org 0x1218
    LDI16 RP1,0x0008 ; untitled.c:313      LDI16 RP1,8
.org 0x121C
    SUB16 RP3,RP1 ; untitled.c:314      SUB16 RP3,RP1
.org 0x121E
    LDI16 RP1,0xA000 ; untitled.c:315      LDI16 RP1,0xA000
.org 0x1222
    CMP16 RP3,RP1 ; untitled.c:316      CMP16 RP3,RP1
.org 0x1224
    BHS +3 ; untitled.c:317      BHS +3
.org 0x1226
    JMP 0x301C ; untitled.c:318      JMP __frame_fault
.org 0x1229
    LDS16 RP0,[SP+2] ; untitled.c:319      LDS16 RP0,[SP+2]
.org 0x122C
    STXI [RP3+0],R0 ; untitled.c:320      STXI [RP3+0],R0
.org 0x122F
    LDI16 RP0,0xF106 ; untitled.c:322      LDI16 RP0,0xF106
.org 0x1233
    PUSH16 RP0 ; untitled.c:323      PUSH16 RP0
.org 0x1235
    LDXI R0,[RP3+0] ; untitled.c:324      LDXI R0,[RP3+0]
.org 0x1238
    LDI R1,0x00 ; untitled.c:325      LDI R1,0
.org 0x123B
    LDI R1,0x00 ; untitled.c:326      LDI R1,0
.org 0x123E
    POP16 RP1 ; untitled.c:327      POP16 RP1
.org 0x1240
    STX [RP1],R0 ; untitled.c:328      STX [RP1],R0
.org 0x1242
    LDI16 RP0,0xF106 ; untitled.c:329      LDI16 RP0,0xF106
.org 0x1246
    PUSH16 RP0 ; untitled.c:330      PUSH16 RP0
.org 0x1248
    LDI16 RP0,0x0000 ; untitled.c:331      LDI16 RP0,0x0000
.org 0x124C
    LDI R1,0x00 ; untitled.c:332      LDI R1,0
.org 0x124F
    POP16 RP1 ; untitled.c:333      POP16 RP1
.org 0x1251
    STX [RP1],R0 ; untitled.c:334      STX [RP1],R0
.org 0x1253
    LDI16 RP0,0x0000 ; untitled.c:336      LDI16 RP0,0
.org 0x1257
    LDI16 RP1,0x0008 ; untitled.c:338      LDI16 RP1,8
.org 0x125B
    ADD16 RP3,RP1 ; untitled.c:339      ADD16 RP3,RP1
.org 0x125D
    RET ; untitled.c:340      RET
.org 0x125E
    LDI16 RP1,0x0008 ; untitled.c:344      LDI16 RP1,8
.org 0x1262
    SUB16 RP3,RP1 ; untitled.c:345      SUB16 RP3,RP1
.org 0x1264
    LDI16 RP1,0xA000 ; untitled.c:346      LDI16 RP1,0xA000
.org 0x1268
    CMP16 RP3,RP1 ; untitled.c:347      CMP16 RP3,RP1
.org 0x126A
    BHS +3 ; untitled.c:348      BHS +3
.org 0x126C
    JMP 0x301C ; untitled.c:349      JMP __frame_fault
.org 0x126F
    LDS16 RP0,[SP+2] ; untitled.c:350      LDS16 RP0,[SP+2]
.org 0x1272
    STXI [RP3+0],R0 ; untitled.c:351      STXI [RP3+0],R0
.org 0x1275
    LDXI R0,[RP3+0] ; untitled.c:354      LDXI R0,[RP3+0]
.org 0x1278
    LDI R1,0x00 ; untitled.c:355      LDI R1,0
.org 0x127B
    LDI16 RP1,0x0041 ; untitled.c:356      LDI16 RP1,0x0041
.org 0x127F
    CMP16 RP0,RP1 ; untitled.c:357      CMP16 RP0,RP1
.org 0x1281
    BLT +34 ; untitled.c:358      BLT L_20
.org 0x1283
    LDXI R0,[RP3+0] ; untitled.c:360      LDXI R0,[RP3+0]
.org 0x1286
    LDI R1,0x00 ; untitled.c:361      LDI R1,0
.org 0x1289
    LDI16 RP1,0x005A ; untitled.c:362      LDI16 RP1,0x005A
.org 0x128D
    CMP16 RP0,RP1 ; untitled.c:363      CMP16 RP0,RP1
.org 0x128F
    LDI16 RP0,0x0001 ; untitled.c:364      LDI16 RP0,1
.org 0x1293
    BLE +4 ; untitled.c:365      BLE +4
.org 0x1295
    LDI16 RP0,0x0000 ; untitled.c:366      LDI16 RP0,0
.org 0x1299
    OR R0,R1 ; untitled.c:367      OR R0,R1
.org 0x129B
    LDI16 RP0,0x0000 ; untitled.c:368      LDI16 RP0,0
.org 0x129F
    BEQ +2 ; untitled.c:369      BEQ +2
.org 0x12A1
    INC16 RP0 ; untitled.c:370      INC16 RP0
.org 0x12A3
    JR +4 ; untitled.c:371      JR L_21
.org 0x12A5
    LDI16 RP0,0x0000 ; untitled.c:373      LDI16 RP0,0
.org 0x12A9
    OR R0,R1 ; untitled.c:375      OR R0,R1
.org 0x12AB
    BEQ +26 ; untitled.c:376      BEQ L_18
.org 0x12AD
    LDI16 RP0,0x0020 ; untitled.c:378      LDI16 RP0,0x0020
.org 0x12B1
    LDXI R2,[RP3+0] ; untitled.c:379      LDXI R2,[RP3+0]
.org 0x12B4
    LDI R3,0x00 ; untitled.c:380      LDI R3,0
.org 0x12B7
    ADD16 RP0,RP1 ; untitled.c:381      ADD16 RP0,RP1
.org 0x12B9
    LDI16 RP1,0x0041 ; untitled.c:382      LDI16 RP1,0x0041
.org 0x12BD
    SUB16 RP0,RP1 ; untitled.c:383      SUB16 RP0,RP1
.org 0x12BF
    LDI R1,0x00 ; untitled.c:384      LDI R1,0
.org 0x12C2
    LDI R1,0x00 ; untitled.c:385      LDI R1,0
.org 0x12C5
    JR +95 ; untitled.c:386      JR L_15
.org 0x12C7
    LDXI R0,[RP3+0] ; untitled.c:389      LDXI R0,[RP3+0]
.org 0x12CA
    LDI R1,0x00 ; untitled.c:390      LDI R1,0
.org 0x12CD
    LDI16 RP1,0x0030 ; untitled.c:391      LDI16 RP1,0x0030
.org 0x12D1
    CMP16 RP0,RP1 ; untitled.c:392      CMP16 RP0,RP1
.org 0x12D3
    BLT +34 ; untitled.c:393      BLT L_24
.org 0x12D5
    LDXI R0,[RP3+0] ; untitled.c:395      LDXI R0,[RP3+0]
.org 0x12D8
    LDI R1,0x00 ; untitled.c:396      LDI R1,0
.org 0x12DB
    LDI16 RP1,0x0039 ; untitled.c:397      LDI16 RP1,0x0039
.org 0x12DF
    CMP16 RP0,RP1 ; untitled.c:398      CMP16 RP0,RP1
.org 0x12E1
    LDI16 RP0,0x0001 ; untitled.c:399      LDI16 RP0,1
.org 0x12E5
    BLE +4 ; untitled.c:400      BLE +4
.org 0x12E7
    LDI16 RP0,0x0000 ; untitled.c:401      LDI16 RP0,0
.org 0x12EB
    OR R0,R1 ; untitled.c:402      OR R0,R1
.org 0x12ED
    LDI16 RP0,0x0000 ; untitled.c:403      LDI16 RP0,0
.org 0x12F1
    BEQ +2 ; untitled.c:404      BEQ +2
.org 0x12F3
    INC16 RP0 ; untitled.c:405      INC16 RP0
.org 0x12F5
    JR +4 ; untitled.c:406      JR L_25
.org 0x12F7
    LDI16 RP0,0x0000 ; untitled.c:408      LDI16 RP0,0
.org 0x12FB
    OR R0,R1 ; untitled.c:410      OR R0,R1
.org 0x12FD
    BEQ +26 ; untitled.c:411      BEQ L_22
.org 0x12FF
    LDI16 RP0,0x003A ; untitled.c:413      LDI16 RP0,0x003A
.org 0x1303
    LDXI R2,[RP3+0] ; untitled.c:414      LDXI R2,[RP3+0]
.org 0x1306
    LDI R3,0x00 ; untitled.c:415      LDI R3,0
.org 0x1309
    ADD16 RP0,RP1 ; untitled.c:416      ADD16 RP0,RP1
.org 0x130B
    LDI16 RP1,0x0030 ; untitled.c:417      LDI16 RP1,0x0030
.org 0x130F
    SUB16 RP0,RP1 ; untitled.c:418      SUB16 RP0,RP1
.org 0x1311
    LDI R1,0x00 ; untitled.c:419      LDI R1,0
.org 0x1314
    LDI R1,0x00 ; untitled.c:420      LDI R1,0
.org 0x1317
    JR +13 ; untitled.c:421      JR L_15
.org 0x1319
    LDI16 RP0,0x0000 ; untitled.c:424      LDI16 RP0,0x0000
.org 0x131D
    LDI R1,0x00 ; untitled.c:425      LDI R1,0
.org 0x1320
    JR +4 ; untitled.c:426      JR L_15
.org 0x1322
    LDI16 RP0,0x0000 ; untitled.c:428      LDI16 RP0,0
.org 0x1326
    LDI16 RP1,0x0008 ; untitled.c:430      LDI16 RP1,8
.org 0x132A
    ADD16 RP3,RP1 ; untitled.c:431      ADD16 RP3,RP1
.org 0x132C
    RET ; untitled.c:432      RET
.org 0x132D
    LDI16 RP1,0x0008 ; untitled.c:436      LDI16 RP1,8
.org 0x1331
    SUB16 RP3,RP1 ; untitled.c:437      SUB16 RP3,RP1
.org 0x1333
    LDI16 RP1,0xA000 ; untitled.c:438      LDI16 RP1,0xA000
.org 0x1337
    CMP16 RP3,RP1 ; untitled.c:439      CMP16 RP3,RP1
.org 0x1339
    BHS +3 ; untitled.c:440      BHS +3
.org 0x133B
    JMP 0x301C ; untitled.c:441      JMP __frame_fault
.org 0x133E
    LDS16 RP0,[SP+6] ; untitled.c:442      LDS16 RP0,[SP+6]
.org 0x1341
    STXI [RP3+0],R0 ; untitled.c:443      STXI [RP3+0],R0
.org 0x1344
    LDS16 RP0,[SP+4] ; untitled.c:444      LDS16 RP0,[SP+4]
.org 0x1347
    STXI [RP3+1],R0 ; untitled.c:445      STXI [RP3+1],R0
.org 0x134A
    LDS16 RP0,[SP+2] ; untitled.c:446      LDS16 RP0,[SP+2]
.org 0x134D
    STXI16 [RP3+2],RP0 ; untitled.c:447      STXI16 [RP3+2],RP0
.org 0x1350
    LDI16 RP0,0xD600 ; untitled.c:450      LDI16 RP0,0xD600
.org 0x1354
    PUSH16 RP0 ; untitled.c:451      PUSH16 RP0
.org 0x1356
    LDXI R0,[RP3+1] ; untitled.c:452      LDXI R0,[RP3+1]
.org 0x1359
    LDI R1,0x00 ; untitled.c:453      LDI R1,0
.org 0x135C
    SHL R0 ; untitled.c:454      SHL R0
.org 0x135E
    RCL R1 ; untitled.c:455      RCL R1
.org 0x1360
    SHL R0 ; untitled.c:456      SHL R0
.org 0x1362
    RCL R1 ; untitled.c:457      RCL R1
.org 0x1364
    SHL R0 ; untitled.c:458      SHL R0
.org 0x1366
    RCL R1 ; untitled.c:459      RCL R1
.org 0x1368
    SHL R0 ; untitled.c:460      SHL R0
.org 0x136A
    RCL R1 ; untitled.c:461      RCL R1
.org 0x136C
    SHL R0 ; untitled.c:462      SHL R0
.org 0x136E
    RCL R1 ; untitled.c:463      RCL R1
.org 0x1370
    SHL R0 ; untitled.c:464      SHL R0
.org 0x1372
    RCL R1 ; untitled.c:465      RCL R1
.org 0x1374
    SHL R0 ; untitled.c:466      SHL R0
.org 0x1376
    RCL R1 ; untitled.c:467      RCL R1
.org 0x1378
    MOV16 RP1,RP0 ; untitled.c:468      MOV16 RP1,RP0
.org 0x137A
    POP16 RP0 ; untitled.c:469      POP16 RP0
.org 0x137C
    ADD16 RP0,RP1 ; untitled.c:470      ADD16 RP0,RP1
.org 0x137E
    PUSH16 RP0 ; untitled.c:471      PUSH16 RP0
.org 0x1380
    LDXI R0,[RP3+0] ; untitled.c:472      LDXI R0,[RP3+0]
.org 0x1383
    LDI R1,0x00 ; untitled.c:473      LDI R1,0
.org 0x1386
    SHL R0 ; untitled.c:474      SHL R0
.org 0x1388
    RCL R1 ; untitled.c:475      RCL R1
.org 0x138A
    MOV16 RP1,RP0 ; untitled.c:476      MOV16 RP1,RP0
.org 0x138C
    POP16 RP0 ; untitled.c:477      POP16 RP0
.org 0x138E
    ADD16 RP0,RP1 ; untitled.c:478      ADD16 RP0,RP1
.org 0x1390
    PUSH16 RP0 ; untitled.c:479      PUSH16 RP0
.org 0x1392
    CALL 0x11CB ; untitled.c:480      CALL c_61646472657373
.org 0x1395
    ADJSP +2 ; untitled.c:481      ADJSP +2
.org 0x1397
    JR +39 ; untitled.c:483      JR L_33
.org 0x1399
    LDXI16 RP0,[RP3+2] ; untitled.c:485      LDXI16 RP0,[RP3+2]
.org 0x139C
    LDX R0,[RP0] ; untitled.c:486      LDX R0,[RP0]
.org 0x139E
    LDI R1,0x00 ; untitled.c:487      LDI R1,0
.org 0x13A1
    LDI R1,0x00 ; untitled.c:488      LDI R1,0
.org 0x13A4
    LDI R1,0x00 ; untitled.c:489      LDI R1,0
.org 0x13A7
    PUSH16 RP0 ; untitled.c:490      PUSH16 RP0
.org 0x13A9
    CALL 0x125E ; untitled.c:491      CALL c_676C797068
.org 0x13AC
    ADJSP +2 ; untitled.c:492      ADJSP +2
.org 0x13AE
    LDI R1,0x00 ; untitled.c:493      LDI R1,0
.org 0x13B1
    PUSH16 RP0 ; untitled.c:494      PUSH16 RP0
.org 0x13B3
    CALL 0x1218 ; untitled.c:495      CALL c_74696C65
.org 0x13B6
    ADJSP +2 ; untitled.c:496      ADJSP +2
.org 0x13B8
    LDXI16 RP0,[RP3+2] ; untitled.c:497      LDXI16 RP0,[RP3+2]
.org 0x13BB
    INC16 RP0 ; untitled.c:498      INC16 RP0
.org 0x13BD
    STXI16 [RP3+2],RP0 ; untitled.c:499      STXI16 [RP3+2],RP0
.org 0x13C0
    LDXI16 RP0,[RP3+2] ; untitled.c:503      LDXI16 RP0,[RP3+2]
.org 0x13C3
    LDX R0,[RP0] ; untitled.c:504      LDX R0,[RP0]
.org 0x13C5
    LDI R1,0x00 ; untitled.c:505      LDI R1,0
.org 0x13C8
    OR R0,R1 ; untitled.c:506      OR R0,R1
.org 0x13CA
    BNE -51 ; untitled.c:507      BNE L_30
.org 0x13CC
    LDI16 RP0,0x0000 ; untitled.c:512      LDI16 RP0,0
.org 0x13D0
    LDI16 RP1,0x0008 ; untitled.c:514      LDI16 RP1,8
.org 0x13D4
    ADD16 RP3,RP1 ; untitled.c:515      ADD16 RP3,RP1
.org 0x13D6
    RET ; untitled.c:516      RET
.org 0x13D7
    LDI16 RP1,0x0008 ; untitled.c:520      LDI16 RP1,8
.org 0x13DB
    SUB16 RP3,RP1 ; untitled.c:521      SUB16 RP3,RP1
.org 0x13DD
    LDI16 RP1,0xA000 ; untitled.c:522      LDI16 RP1,0xA000
.org 0x13E1
    CMP16 RP3,RP1 ; untitled.c:523      CMP16 RP3,RP1
.org 0x13E3
    BHS +3 ; untitled.c:524      BHS +3
.org 0x13E5
    JMP 0x301C ; untitled.c:525      JMP __frame_fault
.org 0x13E8
    LDS16 RP0,[SP+12] ; untitled.c:526      LDS16 RP0,[SP+12]
.org 0x13EB
    STXI [RP3+0],R0 ; untitled.c:527      STXI [RP3+0],R0
.org 0x13EE
    LDS16 RP0,[SP+10] ; untitled.c:528      LDS16 RP0,[SP+10]
.org 0x13F1
    STXI16 [RP3+1],RP0 ; untitled.c:529      STXI16 [RP3+1],RP0
.org 0x13F4
    LDS16 RP0,[SP+8] ; untitled.c:530      LDS16 RP0,[SP+8]
.org 0x13F7
    STXI16 [RP3+3],RP0 ; untitled.c:531      STXI16 [RP3+3],RP0
.org 0x13FA
    LDS16 RP0,[SP+6] ; untitled.c:532      LDS16 RP0,[SP+6]
.org 0x13FD
    STXI [RP3+5],R0 ; untitled.c:533      STXI [RP3+5],R0
.org 0x1400
    LDS16 RP0,[SP+4] ; untitled.c:534      LDS16 RP0,[SP+4]
.org 0x1403
    STXI [RP3+6],R0 ; untitled.c:535      STXI [RP3+6],R0
.org 0x1406
    LDS16 RP0,[SP+2] ; untitled.c:536      LDS16 RP0,[SP+2]
.org 0x1409
    STXI [RP3+7],R0 ; untitled.c:537      STXI [RP3+7],R0
.org 0x140C
    LDI16 RP0,0xF600 ; untitled.c:540      LDI16 RP0,0xF600
.org 0x1410
    PUSH16 RP0 ; untitled.c:541      PUSH16 RP0
.org 0x1412
    LDXI R0,[RP3+0] ; untitled.c:542      LDXI R0,[RP3+0]
.org 0x1415
    LDI R1,0x00 ; untitled.c:543      LDI R1,0
.org 0x1418
    SHL R0 ; untitled.c:544      SHL R0
.org 0x141A
    RCL R1 ; untitled.c:545      RCL R1
.org 0x141C
    SHL R0 ; untitled.c:546      SHL R0
.org 0x141E
    RCL R1 ; untitled.c:547      RCL R1
.org 0x1420
    SHL R0 ; untitled.c:548      SHL R0
.org 0x1422
    RCL R1 ; untitled.c:549      RCL R1
.org 0x1424
    MOV16 RP1,RP0 ; untitled.c:550      MOV16 RP1,RP0
.org 0x1426
    POP16 RP0 ; untitled.c:551      POP16 RP0
.org 0x1428
    ADD16 RP0,RP1 ; untitled.c:552      ADD16 RP0,RP1
.org 0x142A
    PUSH16 RP0 ; untitled.c:553      PUSH16 RP0
.org 0x142C
    CALL 0x11CB ; untitled.c:554      CALL c_61646472657373
.org 0x142F
    ADJSP +2 ; untitled.c:555      ADJSP +2
.org 0x1431
    LDI16 RP0,0xF106 ; untitled.c:557      LDI16 RP0,0xF106
.org 0x1435
    PUSH16 RP0 ; untitled.c:558      PUSH16 RP0
.org 0x1437
    LDXI16 RP0,[RP3+1] ; untitled.c:559      LDXI16 RP0,[RP3+1]
.org 0x143A
    LDI R1,0x00 ; untitled.c:560      LDI R1,0
.org 0x143D
    LDI R1,0x00 ; untitled.c:561      LDI R1,0
.org 0x1440
    POP16 RP1 ; untitled.c:562      POP16 RP1
.org 0x1442
    STX [RP1],R0 ; untitled.c:563      STX [RP1],R0
.org 0x1444
    LDI16 RP0,0xF106 ; untitled.c:564      LDI16 RP0,0xF106
.org 0x1448
    PUSH16 RP0 ; untitled.c:565      PUSH16 RP0
.org 0x144A
    LDXI16 RP0,[RP3+1] ; untitled.c:566      LDXI16 RP0,[RP3+1]
.org 0x144D
    MOV R0,R1 ; untitled.c:567      MOV R0,R1
.org 0x144F
    LDI R1,0x00 ; untitled.c:568      LDI R1,0
.org 0x1452
    LDI R1,0x00 ; untitled.c:569      LDI R1,0
.org 0x1455
    LDI R1,0x00 ; untitled.c:570      LDI R1,0
.org 0x1458
    POP16 RP1 ; untitled.c:571      POP16 RP1
.org 0x145A
    STX [RP1],R0 ; untitled.c:572      STX [RP1],R0
.org 0x145C
    LDI16 RP0,0xF106 ; untitled.c:574      LDI16 RP0,0xF106
.org 0x1460
    PUSH16 RP0 ; untitled.c:575      PUSH16 RP0
.org 0x1462
    LDXI16 RP0,[RP3+3] ; untitled.c:576      LDXI16 RP0,[RP3+3]
.org 0x1465
    LDI R1,0x00 ; untitled.c:577      LDI R1,0
.org 0x1468
    LDI R1,0x00 ; untitled.c:578      LDI R1,0
.org 0x146B
    POP16 RP1 ; untitled.c:579      POP16 RP1
.org 0x146D
    STX [RP1],R0 ; untitled.c:580      STX [RP1],R0
.org 0x146F
    LDI16 RP0,0xF106 ; untitled.c:581      LDI16 RP0,0xF106
.org 0x1473
    PUSH16 RP0 ; untitled.c:582      PUSH16 RP0
.org 0x1475
    LDXI16 RP0,[RP3+3] ; untitled.c:583      LDXI16 RP0,[RP3+3]
.org 0x1478
    MOV R0,R1 ; untitled.c:584      MOV R0,R1
.org 0x147A
    LDI R1,0x00 ; untitled.c:585      LDI R1,0
.org 0x147D
    LDI R1,0x00 ; untitled.c:586      LDI R1,0
.org 0x1480
    LDI R1,0x00 ; untitled.c:587      LDI R1,0
.org 0x1483
    POP16 RP1 ; untitled.c:588      POP16 RP1
.org 0x1485
    STX [RP1],R0 ; untitled.c:589      STX [RP1],R0
.org 0x1487
    LDI16 RP0,0xF106 ; untitled.c:591      LDI16 RP0,0xF106
.org 0x148B
    PUSH16 RP0 ; untitled.c:592      PUSH16 RP0
.org 0x148D
    LDXI R0,[RP3+5] ; untitled.c:593      LDXI R0,[RP3+5]
.org 0x1490
    LDI R1,0x00 ; untitled.c:594      LDI R1,0
.org 0x1493
    LDI R1,0x00 ; untitled.c:595      LDI R1,0
.org 0x1496
    POP16 RP1 ; untitled.c:596      POP16 RP1
.org 0x1498
    STX [RP1],R0 ; untitled.c:597      STX [RP1],R0
.org 0x149A
    LDI16 RP0,0xF106 ; untitled.c:598      LDI16 RP0,0xF106
.org 0x149E
    PUSH16 RP0 ; untitled.c:599      PUSH16 RP0
.org 0x14A0
    LDXI R0,[RP3+7] ; untitled.c:600      LDXI R0,[RP3+7]
.org 0x14A3
    LDI R1,0x00 ; untitled.c:601      LDI R1,0
.org 0x14A6
    LDI R1,0x00 ; untitled.c:602      LDI R1,0
.org 0x14A9
    POP16 RP1 ; untitled.c:603      POP16 RP1
.org 0x14AB
    STX [RP1],R0 ; untitled.c:604      STX [RP1],R0
.org 0x14AD
    LDI16 RP0,0xF106 ; untitled.c:605      LDI16 RP0,0xF106
.org 0x14B1
    PUSH16 RP0 ; untitled.c:606      PUSH16 RP0
.org 0x14B3
    LDXI R0,[RP3+6] ; untitled.c:607      LDXI R0,[RP3+6]
.org 0x14B6
    LDI R1,0x00 ; untitled.c:608      LDI R1,0
.org 0x14B9
    LDI R1,0x00 ; untitled.c:609      LDI R1,0
.org 0x14BC
    POP16 RP1 ; untitled.c:610      POP16 RP1
.org 0x14BE
    STX [RP1],R0 ; untitled.c:611      STX [RP1],R0
.org 0x14C0
    LDI16 RP0,0xF106 ; untitled.c:612      LDI16 RP0,0xF106
.org 0x14C4
    PUSH16 RP0 ; untitled.c:613      PUSH16 RP0
.org 0x14C6
    LDI16 RP0,0x0000 ; untitled.c:614      LDI16 RP0,0x0000
.org 0x14CA
    LDI R1,0x00 ; untitled.c:615      LDI R1,0
.org 0x14CD
    POP16 RP1 ; untitled.c:616      POP16 RP1
.org 0x14CF
    STX [RP1],R0 ; untitled.c:617      STX [RP1],R0
.org 0x14D1
    LDI16 RP0,0x0000 ; untitled.c:619      LDI16 RP0,0
.org 0x14D5
    LDI16 RP1,0x0008 ; untitled.c:621      LDI16 RP1,8
.org 0x14D9
    ADD16 RP3,RP1 ; untitled.c:622      ADD16 RP3,RP1
.org 0x14DB
    RET ; untitled.c:623      RET
.org 0x14DC
    LDI16 RP1,0x0008 ; untitled.c:627      LDI16 RP1,8
.org 0x14E0
    SUB16 RP3,RP1 ; untitled.c:628      SUB16 RP3,RP1
.org 0x14E2
    LDI16 RP1,0xA000 ; untitled.c:629      LDI16 RP1,0xA000
.org 0x14E6
    CMP16 RP3,RP1 ; untitled.c:630      CMP16 RP3,RP1
.org 0x14E8
    BHS +3 ; untitled.c:631      BHS +3
.org 0x14EA
    JMP 0x301C ; untitled.c:632      JMP __frame_fault
.org 0x14ED
    LDI16 RP0,0xF600 ; untitled.c:636      LDI16 RP0,0xF600
.org 0x14F1
    PUSH16 RP0 ; untitled.c:637      PUSH16 RP0
.org 0x14F3
    CALL 0x11CB ; untitled.c:638      CALL c_61646472657373
.org 0x14F6
    ADJSP +2 ; untitled.c:639      ADJSP +2
.org 0x14F8
    LDI16 RP0,0x0000 ; untitled.c:641      LDI16 RP0,0x0000
.org 0x14FC
    STXI16 [RP3+0],RP0 ; untitled.c:642      STXI16 [RP3+0],RP0
.org 0x14FF
    JR +25 ; untitled.c:643      JR L_46
.org 0x1501
    LDI16 RP0,0xF106 ; untitled.c:645      LDI16 RP0,0xF106
.org 0x1505
    PUSH16 RP0 ; untitled.c:646      PUSH16 RP0
.org 0x1507
    LDI16 RP0,0x0000 ; untitled.c:647      LDI16 RP0,0x0000
.org 0x150B
    LDI R1,0x00 ; untitled.c:648      LDI R1,0
.org 0x150E
    POP16 RP1 ; untitled.c:649      POP16 RP1
.org 0x1510
    STX [RP1],R0 ; untitled.c:650      STX [RP1],R0
.org 0x1512
    LDXI16 RP0,[RP3+0] ; untitled.c:652      LDXI16 RP0,[RP3+0]
.org 0x1515
    INC16 RP0 ; untitled.c:653      INC16 RP0
.org 0x1517
    STXI16 [RP3+0],RP0 ; untitled.c:654      STXI16 [RP3+0],RP0
.org 0x151A
    LDXI16 RP0,[RP3+0] ; untitled.c:656      LDXI16 RP0,[RP3+0]
.org 0x151D
    LDI16 RP1,0x0200 ; untitled.c:657      LDI16 RP1,0x0200
.org 0x1521
    CMP16 RP0,RP1 ; untitled.c:658      CMP16 RP0,RP1
.org 0x1523
    BLO -36 ; untitled.c:659      BLO L_43
.org 0x1525
    LDI16 RP0,0x0000 ; untitled.c:664      LDI16 RP0,0
.org 0x1529
    LDI16 RP1,0x0008 ; untitled.c:666      LDI16 RP1,8
.org 0x152D
    ADD16 RP3,RP1 ; untitled.c:667      ADD16 RP3,RP1
.org 0x152F
    RET ; untitled.c:668      RET
.org 0x1530
    LDI16 RP1,0x0008 ; untitled.c:672      LDI16 RP1,8
.org 0x1534
    SUB16 RP3,RP1 ; untitled.c:673      SUB16 RP3,RP1
.org 0x1536
    LDI16 RP1,0xA000 ; untitled.c:674      LDI16 RP1,0xA000
.org 0x153A
    CMP16 RP3,RP1 ; untitled.c:675      CMP16 RP3,RP1
.org 0x153C
    BHS +3 ; untitled.c:676      BHS +3
.org 0x153E
    JMP 0x301C ; untitled.c:677      JMP __frame_fault
.org 0x1541
    LDI16 RP0,0x9600 ; untitled.c:686      LDI16 RP0,0x9600
.org 0x1545
    PUSH16 RP0 ; untitled.c:687      PUSH16 RP0
.org 0x1547
    CALL 0x11CB ; untitled.c:688      CALL c_61646472657373
.org 0x154A
    ADJSP +2 ; untitled.c:689      ADJSP +2
.org 0x154C
    LDI16 RP0,0x0000 ; untitled.c:691      LDI16 RP0,0x0000
.org 0x1550
    STXI16 [RP3+0],RP0 ; untitled.c:692      STXI16 [RP3+0],RP0
.org 0x1553
    JR +35 ; untitled.c:693      JR L_60
.org 0x1555
    LDI16 RP0,0xF106 ; untitled.c:695      LDI16 RP0,0xF106
.org 0x1559
    PUSH16 RP0 ; untitled.c:696      PUSH16 RP0
.org 0x155B
    LDI16 RP0,0x8010 ; untitled.c:697      LDI16 RP0,c_617274
.org 0x155F
    LDXI16 RP1,[RP3+0] ; untitled.c:698      LDXI16 RP1,[RP3+0]
.org 0x1562
    ADD16 RP0,RP1 ; untitled.c:699      ADD16 RP0,RP1
.org 0x1564
    LDX R0,[RP0] ; untitled.c:700      LDX R0,[RP0]
.org 0x1566
    LDI R1,0x00 ; untitled.c:701      LDI R1,0
.org 0x1569
    LDI R1,0x00 ; untitled.c:702      LDI R1,0
.org 0x156C
    POP16 RP1 ; untitled.c:703      POP16 RP1
.org 0x156E
    STX [RP1],R0 ; untitled.c:704      STX [RP1],R0
.org 0x1570
    LDXI16 RP0,[RP3+0] ; untitled.c:706      LDXI16 RP0,[RP3+0]
.org 0x1573
    INC16 RP0 ; untitled.c:707      INC16 RP0
.org 0x1575
    STXI16 [RP3+0],RP0 ; untitled.c:708      STXI16 [RP3+0],RP0
.org 0x1578
    LDXI16 RP0,[RP3+0] ; untitled.c:710      LDXI16 RP0,[RP3+0]
.org 0x157B
    LDI16 RP1,0x0280 ; untitled.c:711      LDI16 RP1,0x0280
.org 0x157F
    CMP16 RP0,RP1 ; untitled.c:712      CMP16 RP0,RP1
.org 0x1581
    BLO -46 ; untitled.c:713      BLO L_57
.org 0x1583
    LDI16 RP0,0x9A00 ; untitled.c:718      LDI16 RP0,0x9A00
.org 0x1587
    PUSH16 RP0 ; untitled.c:719      PUSH16 RP0
.org 0x1589
    CALL 0x11CB ; untitled.c:720      CALL c_61646472657373
.org 0x158C
    ADJSP +2 ; untitled.c:721      ADJSP +2
.org 0x158E
    LDI16 RP0,0x0000 ; untitled.c:723      LDI16 RP0,0x0000
.org 0x1592
    STXI16 [RP3+0],RP0 ; untitled.c:724      STXI16 [RP3+0],RP0
.org 0x1595
    LDI16 RP0,0x0000 ; untitled.c:726      LDI16 RP0,0x0000
.org 0x1599
    LDI R1,0x00 ; untitled.c:727      LDI R1,0
.org 0x159C
    STXI [RP3+2],R0 ; untitled.c:728      STXI [RP3+2],R0
.org 0x159F
    JMP 0x16CA ; untitled.c:729      JMP L_65
.org 0x15A2
    LDI16 RP0,0x0000 ; untitled.c:732      LDI16 RP0,0x0000
.org 0x15A6
    LDI R1,0x00 ; untitled.c:733      LDI R1,0
.org 0x15A9
    STXI [RP3+3],R0 ; untitled.c:734      STXI [RP3+3],R0
.org 0x15AC
    JMP 0x16AB ; untitled.c:735      JMP L_71
.org 0x15AF
    LDI16 RP0,0x0000 ; untitled.c:738      LDI16 RP0,0x0000
.org 0x15B3
    LDI R1,0x00 ; untitled.c:739      LDI R1,0
.org 0x15B6
    STXI [RP3+4],R0 ; untitled.c:740      STXI [RP3+4],R0
.org 0x15B9
    LDXI R0,[RP3+3] ; untitled.c:741      LDXI R0,[RP3+3]
.org 0x15BC
    LDI R1,0x00 ; untitled.c:742      LDI R1,0
.org 0x15BF
    LDI16 RP1,0x0007 ; untitled.c:743      LDI16 RP1,0x0007
.org 0x15C3
    CMP16 RP0,RP1 ; untitled.c:744      CMP16 RP0,RP1
.org 0x15C5
    BGE +35 ; untitled.c:745      BGE L_73
.org 0x15C7
    LDI16 RP0,0x8290 ; untitled.c:747      LDI16 RP0,c_666F6E745F726F7773
.org 0x15CB
    PUSH16 RP0 ; untitled.c:748      PUSH16 RP0
.org 0x15CD
    LDXI16 RP0,[RP3+0] ; untitled.c:749      LDXI16 RP0,[RP3+0]
.org 0x15D0
    MOV16 RP2,RP0 ; untitled.c:750      MOV16 RP2,RP0
.org 0x15D2
    INC16 RP0 ; untitled.c:751      INC16 RP0
.org 0x15D4
    STXI16 [RP3+0],RP0 ; untitled.c:752      STXI16 [RP3+0],RP0
.org 0x15D7
    MOV16 RP0,RP2 ; untitled.c:753      MOV16 RP0,RP2
.org 0x15D9
    MOV16 RP1,RP0 ; untitled.c:754      MOV16 RP1,RP0
.org 0x15DB
    POP16 RP0 ; untitled.c:755      POP16 RP0
.org 0x15DD
    ADD16 RP0,RP1 ; untitled.c:756      ADD16 RP0,RP1
.org 0x15DF
    LDX R0,[RP0] ; untitled.c:757      LDX R0,[RP0]
.org 0x15E1
    LDI R1,0x00 ; untitled.c:758      LDI R1,0
.org 0x15E4
    LDI R1,0x00 ; untitled.c:759      LDI R1,0
.org 0x15E7
    STXI [RP3+4],R0 ; untitled.c:760      STXI [RP3+4],R0
.org 0x15EA
    LDXI R0,[RP3+4] ; untitled.c:763      LDXI R0,[RP3+4]
.org 0x15ED
    LDI R1,0x00 ; untitled.c:764      LDI R1,0
.org 0x15F0
    SHL R0 ; untitled.c:765      SHL R0
.org 0x15F2
    RCL R1 ; untitled.c:766      RCL R1
.org 0x15F4
    SHL R0 ; untitled.c:767      SHL R0
.org 0x15F6
    RCL R1 ; untitled.c:768      RCL R1
.org 0x15F8
    LDI R1,0x00 ; untitled.c:769      LDI R1,0
.org 0x15FB
    LDI R1,0x00 ; untitled.c:770      LDI R1,0
.org 0x15FE
    STXI [RP3+4],R0 ; untitled.c:771      STXI [RP3+4],R0
.org 0x1601
    LDI16 RP0,0x0000 ; untitled.c:773      LDI16 RP0,0x0000
.org 0x1605
    LDI R1,0x00 ; untitled.c:774      LDI R1,0
.org 0x1608
    STXI [RP3+5],R0 ; untitled.c:775      STXI [RP3+5],R0
.org 0x160B
    JMP 0x168C ; untitled.c:776      JMP L_79
.org 0x160E
    LDI16 RP0,0x0000 ; untitled.c:779      LDI16 RP0,0x0000
.org 0x1612
    LDI R1,0x00 ; untitled.c:780      LDI R1,0
.org 0x1615
    STXI [RP3+6],R0 ; untitled.c:781      STXI [RP3+6],R0
.org 0x1618
    LDXI R0,[RP3+4] ; untitled.c:783      LDXI R0,[RP3+4]
.org 0x161B
    LDI R1,0x00 ; untitled.c:784      LDI R1,0
.org 0x161E
    ANDI R0,0x80 ; untitled.c:785      ANDI R0,128
.org 0x1621
    LDI R1,0x00 ; untitled.c:786      LDI R1,0
.org 0x1624
    OR R0,R1 ; untitled.c:787      OR R0,R1
.org 0x1626
    BEQ +10 ; untitled.c:788      BEQ L_81
.org 0x1628
    LDI16 RP0,0x00F0 ; untitled.c:790      LDI16 RP0,0x00F0
.org 0x162C
    LDI R1,0x00 ; untitled.c:791      LDI R1,0
.org 0x162F
    STXI [RP3+6],R0 ; untitled.c:792      STXI [RP3+6],R0
.org 0x1632
    LDXI R0,[RP3+4] ; untitled.c:795      LDXI R0,[RP3+4]
.org 0x1635
    LDI R1,0x00 ; untitled.c:796      LDI R1,0
.org 0x1638
    ANDI R0,0x40 ; untitled.c:797      ANDI R0,64
.org 0x163B
    LDI R1,0x00 ; untitled.c:798      LDI R1,0
.org 0x163E
    OR R0,R1 ; untitled.c:799      OR R0,R1
.org 0x1640
    BEQ +18 ; untitled.c:800      BEQ L_83
.org 0x1642
    LDXI R0,[RP3+6] ; untitled.c:802      LDXI R0,[RP3+6]
.org 0x1645
    LDI R1,0x00 ; untitled.c:803      LDI R1,0
.org 0x1648
    ORI R0,0x0F ; untitled.c:804      ORI R0,15
.org 0x164B
    LDI R1,0x00 ; untitled.c:805      LDI R1,0
.org 0x164E
    LDI R1,0x00 ; untitled.c:806      LDI R1,0
.org 0x1651
    STXI [RP3+6],R0 ; untitled.c:807      STXI [RP3+6],R0
.org 0x1654
    LDI16 RP0,0xF106 ; untitled.c:810      LDI16 RP0,0xF106
.org 0x1658
    PUSH16 RP0 ; untitled.c:811      PUSH16 RP0
.org 0x165A
    LDXI R0,[RP3+6] ; untitled.c:812      LDXI R0,[RP3+6]
.org 0x165D
    LDI R1,0x00 ; untitled.c:813      LDI R1,0
.org 0x1660
    LDI R1,0x00 ; untitled.c:814      LDI R1,0
.org 0x1663
    POP16 RP1 ; untitled.c:815      POP16 RP1
.org 0x1665
    STX [RP1],R0 ; untitled.c:816      STX [RP1],R0
.org 0x1667
    LDXI R0,[RP3+4] ; untitled.c:817      LDXI R0,[RP3+4]
.org 0x166A
    LDI R1,0x00 ; untitled.c:818      LDI R1,0
.org 0x166D
    SHL R0 ; untitled.c:819      SHL R0
.org 0x166F
    RCL R1 ; untitled.c:820      RCL R1
.org 0x1671
    SHL R0 ; untitled.c:821      SHL R0
.org 0x1673
    RCL R1 ; untitled.c:822      RCL R1
.org 0x1675
    LDI R1,0x00 ; untitled.c:823      LDI R1,0
.org 0x1678
    LDI R1,0x00 ; untitled.c:824      LDI R1,0
.org 0x167B
    STXI [RP3+4],R0 ; untitled.c:825      STXI [RP3+4],R0
.org 0x167E
    LDXI R0,[RP3+5] ; untitled.c:829      LDXI R0,[RP3+5]
.org 0x1681
    LDI R1,0x00 ; untitled.c:830      LDI R1,0
.org 0x1684
    INC16 RP0 ; untitled.c:831      INC16 RP0
.org 0x1686
    LDI R1,0x00 ; untitled.c:832      LDI R1,0
.org 0x1689
    STXI [RP3+5],R0 ; untitled.c:833      STXI [RP3+5],R0
.org 0x168C
    LDXI R0,[RP3+5] ; untitled.c:835      LDXI R0,[RP3+5]
.org 0x168F
    LDI R1,0x00 ; untitled.c:836      LDI R1,0
.org 0x1692
    LDI16 RP1,0x0004 ; untitled.c:837      LDI16 RP1,0x0004
.org 0x1696
    CMP16 RP0,RP1 ; untitled.c:838      CMP16 RP0,RP1
.org 0x1698
    BGE +3 ; untitled.c:839      BGE +3
.org 0x169A
    JMP 0x160E ; untitled.c:840      JMP L_76
.org 0x169D
    LDXI R0,[RP3+3] ; untitled.c:846      LDXI R0,[RP3+3]
.org 0x16A0
    LDI R1,0x00 ; untitled.c:847      LDI R1,0
.org 0x16A3
    INC16 RP0 ; untitled.c:848      INC16 RP0
.org 0x16A5
    LDI R1,0x00 ; untitled.c:849      LDI R1,0
.org 0x16A8
    STXI [RP3+3],R0 ; untitled.c:850      STXI [RP3+3],R0
.org 0x16AB
    LDXI R0,[RP3+3] ; untitled.c:852      LDXI R0,[RP3+3]
.org 0x16AE
    LDI R1,0x00 ; untitled.c:853      LDI R1,0
.org 0x16B1
    LDI16 RP1,0x0008 ; untitled.c:854      LDI16 RP1,0x0008
.org 0x16B5
    CMP16 RP0,RP1 ; untitled.c:855      CMP16 RP0,RP1
.org 0x16B7
    BGE +3 ; untitled.c:856      BGE +3
.org 0x16B9
    JMP 0x15AF ; untitled.c:857      JMP L_68
.org 0x16BC
    LDXI R0,[RP3+2] ; untitled.c:863      LDXI R0,[RP3+2]
.org 0x16BF
    LDI R1,0x00 ; untitled.c:864      LDI R1,0
.org 0x16C2
    INC16 RP0 ; untitled.c:865      INC16 RP0
.org 0x16C4
    LDI R1,0x00 ; untitled.c:866      LDI R1,0
.org 0x16C7
    STXI [RP3+2],R0 ; untitled.c:867      STXI [RP3+2],R0
.org 0x16CA
    LDXI R0,[RP3+2] ; untitled.c:869      LDXI R0,[RP3+2]
.org 0x16CD
    LDI R1,0x00 ; untitled.c:870      LDI R1,0
.org 0x16D0
    LDI16 RP1,0x0024 ; untitled.c:871      LDI16 RP1,0x0024
.org 0x16D4
    CMP16 RP0,RP1 ; untitled.c:872      CMP16 RP0,RP1
.org 0x16D6
    BGE +3 ; untitled.c:873      BGE +3
.org 0x16D8
    JMP 0x15A2 ; untitled.c:874      JMP L_62
.org 0x16DB
    LDI16 RP0,0x0000 ; untitled.c:878      LDI16 RP0,0
.org 0x16DF
    LDI16 RP1,0x0008 ; untitled.c:880      LDI16 RP1,8
.org 0x16E3
    ADD16 RP3,RP1 ; untitled.c:881      ADD16 RP3,RP1
.org 0x16E5
    RET ; untitled.c:882      RET
.org 0x16E6
    LDI16 RP1,0x000A ; untitled.c:886      LDI16 RP1,10
.org 0x16EA
    SUB16 RP3,RP1 ; untitled.c:887      SUB16 RP3,RP1
.org 0x16EC
    LDI16 RP1,0xA000 ; untitled.c:888      LDI16 RP1,0xA000
.org 0x16F0
    CMP16 RP3,RP1 ; untitled.c:889      CMP16 RP3,RP1
.org 0x16F2
    BHS +3 ; untitled.c:890      BHS +3
.org 0x16F4
    JMP 0x301C ; untitled.c:891      JMP __frame_fault
.org 0x16F7
    LDI16 RP0,0xF110 ; untitled.c:896      LDI16 RP0,0xF110
.org 0x16FB
    PUSH16 RP0 ; untitled.c:897      PUSH16 RP0
.org 0x16FD
    LDI16 RP0,0x0000 ; untitled.c:898      LDI16 RP0,0x0000
.org 0x1701
    LDI R1,0x00 ; untitled.c:899      LDI R1,0
.org 0x1704
    POP16 RP1 ; untitled.c:900      POP16 RP1
.org 0x1706
    STX [RP1],R0 ; untitled.c:901      STX [RP1],R0
.org 0x1708
    LDI16 RP0,0xF111 ; untitled.c:902      LDI16 RP0,0xF111
.org 0x170C
    PUSH16 RP0 ; untitled.c:903      PUSH16 RP0
.org 0x170E
    LDI16 RP0,0x0000 ; untitled.c:904      LDI16 RP0,0x0000
.org 0x1712
    LDI R1,0x00 ; untitled.c:905      LDI R1,0
.org 0x1715
    POP16 RP1 ; untitled.c:906      POP16 RP1
.org 0x1717
    STX [RP1],R0 ; untitled.c:907      STX [RP1],R0
.org 0x1719
    LD R0,[0x844D] ; untitled.c:909      LD R0,[c_6C6576656C]
.org 0x171D
    LDI R1,0x00 ; untitled.c:910      LDI R1,0
.org 0x1720
    SHL R0 ; untitled.c:911      SHL R0
.org 0x1722
    RCL R1 ; untitled.c:912      RCL R1
.org 0x1724
    SHL R0 ; untitled.c:913      SHL R0
.org 0x1726
    RCL R1 ; untitled.c:914      RCL R1
.org 0x1728
    SHL R0 ; untitled.c:915      SHL R0
.org 0x172A
    RCL R1 ; untitled.c:916      RCL R1
.org 0x172C
    SHL R0 ; untitled.c:917      SHL R0
.org 0x172E
    RCL R1 ; untitled.c:918      RCL R1
.org 0x1730
    SHL R0 ; untitled.c:919      SHL R0
.org 0x1732
    RCL R1 ; untitled.c:920      RCL R1
.org 0x1734
    LDI R1,0x00 ; untitled.c:921      LDI R1,0
.org 0x1737
    LDI R1,0x00 ; untitled.c:922      LDI R1,0
.org 0x173A
    STXI [RP3+1],R0 ; untitled.c:923      STXI [RP3+1],R0
.org 0x173D
    LDI16 RP0,0x0000 ; untitled.c:925      LDI16 RP0,0x0000
.org 0x1741
    LDI R1,0x00 ; untitled.c:926      LDI R1,0
.org 0x1744
    STXI [RP3+0],R0 ; untitled.c:927      STXI [RP3+0],R0
.org 0x1747
    JR +58 ; untitled.c:928      JR L_94
.org 0x1749
    LDI16 RP0,0xF112 ; untitled.c:930      LDI16 RP0,0xF112
.org 0x174D
    PUSH16 RP0 ; untitled.c:931      PUSH16 RP0
.org 0x174F
    LDI16 RP0,0x838C ; untitled.c:932      LDI16 RP0,c_70616C6574746573
.org 0x1753
    PUSH16 RP0 ; untitled.c:933      PUSH16 RP0
.org 0x1755
    LDXI R0,[RP3+1] ; untitled.c:934      LDXI R0,[RP3+1]
.org 0x1758
    LDI R1,0x00 ; untitled.c:935      LDI R1,0
.org 0x175B
    LDXI R2,[RP3+0] ; untitled.c:936      LDXI R2,[RP3+0]
.org 0x175E
    LDI R3,0x00 ; untitled.c:937      LDI R3,0
.org 0x1761
    ADD16 RP0,RP1 ; untitled.c:938      ADD16 RP0,RP1
.org 0x1763
    MOV16 RP1,RP0 ; untitled.c:939      MOV16 RP1,RP0
.org 0x1765
    POP16 RP0 ; untitled.c:940      POP16 RP0
.org 0x1767
    ADD16 RP0,RP1 ; untitled.c:941      ADD16 RP0,RP1
.org 0x1769
    LDX R0,[RP0] ; untitled.c:942      LDX R0,[RP0]
.org 0x176B
    LDI R1,0x00 ; untitled.c:943      LDI R1,0
.org 0x176E
    LDI R1,0x00 ; untitled.c:944      LDI R1,0
.org 0x1771
    POP16 RP1 ; untitled.c:945      POP16 RP1
.org 0x1773
    STX [RP1],R0 ; untitled.c:946      STX [RP1],R0
.org 0x1775
    LDXI R0,[RP3+0] ; untitled.c:948      LDXI R0,[RP3+0]
.org 0x1778
    LDI R1,0x00 ; untitled.c:949      LDI R1,0
.org 0x177B
    INC16 RP0 ; untitled.c:950      INC16 RP0
.org 0x177D
    LDI R1,0x00 ; untitled.c:951      LDI R1,0
.org 0x1780
    STXI [RP3+0],R0 ; untitled.c:952      STXI [RP3+0],R0
.org 0x1783
    LDXI R0,[RP3+0] ; untitled.c:954      LDXI R0,[RP3+0]
.org 0x1786
    LDI R1,0x00 ; untitled.c:955      LDI R1,0
.org 0x1789
    LDI16 RP1,0x0020 ; untitled.c:956      LDI16 RP1,0x0020
.org 0x178D
    CMP16 RP0,RP1 ; untitled.c:957      CMP16 RP0,RP1
.org 0x178F
    BLT -72 ; untitled.c:958      BLT L_91
.org 0x1791
    LDI16 RP0,0x0000 ; untitled.c:963      LDI16 RP0,0
.org 0x1795
    LDI16 RP1,0x000A ; untitled.c:965      LDI16 RP1,10
.org 0x1799
    ADD16 RP3,RP1 ; untitled.c:966      ADD16 RP3,RP1
.org 0x179B
    RET ; untitled.c:967      RET
.org 0x179C
    LDI16 RP1,0x0008 ; untitled.c:971      LDI16 RP1,8
.org 0x17A0
    SUB16 RP3,RP1 ; untitled.c:972      SUB16 RP3,RP1
.org 0x17A2
    LDI16 RP1,0xA000 ; untitled.c:973      LDI16 RP1,0xA000
.org 0x17A6
    CMP16 RP3,RP1 ; untitled.c:974      CMP16 RP3,RP1
.org 0x17A8
    BHS +3 ; untitled.c:975      BHS +3
.org 0x17AA
    JMP 0x301C ; untitled.c:976      JMP __frame_fault
.org 0x17AD
    LDS16 RP0,[SP+2] ; untitled.c:977      LDS16 RP0,[SP+2]
.org 0x17B0
    STXI [RP3+0],R0 ; untitled.c:978      STXI [RP3+0],R0
.org 0x17B3
    LDXI R0,[RP3+0] ; untitled.c:981      LDXI R0,[RP3+0]
.org 0x17B6
    LDI R1,0x00 ; untitled.c:982      LDI R1,0
.org 0x17B9
    PUSH16 RP0 ; untitled.c:983      PUSH16 RP0
.org 0x17BB
    LDI16 RP0,0x846A ; untitled.c:984      LDI16 RP0,c_70697431
.org 0x17BF
    LD R2,[0x844D] ; untitled.c:985      LD R2,[c_6C6576656C]
.org 0x17C3
    LDI R3,0x00 ; untitled.c:986      LDI R3,0
.org 0x17C6
    ADD16 RP0,RP1 ; untitled.c:987      ADD16 RP0,RP1
.org 0x17C8
    LDX R0,[RP0] ; untitled.c:988      LDX R0,[RP0]
.org 0x17CA
    LDI R1,0x00 ; untitled.c:989      LDI R1,0
.org 0x17CD
    MOV16 RP1,RP0 ; untitled.c:990      MOV16 RP1,RP0
.org 0x17CF
    POP16 RP0 ; untitled.c:991      POP16 RP0
.org 0x17D1
    CMP16 RP0,RP1 ; untitled.c:992      CMP16 RP0,RP1
.org 0x17D3
    BLT +60 ; untitled.c:993      BLT L_100
.org 0x17D5
    LDXI R0,[RP3+0] ; untitled.c:995      LDXI R0,[RP3+0]
.org 0x17D8
    LDI R1,0x00 ; untitled.c:996      LDI R1,0
.org 0x17DB
    PUSH16 RP0 ; untitled.c:997      PUSH16 RP0
.org 0x17DD
    LDI16 RP0,0x846A ; untitled.c:998      LDI16 RP0,c_70697431
.org 0x17E1
    LD R2,[0x844D] ; untitled.c:999      LD R2,[c_6C6576656C]
.org 0x17E5
    LDI R3,0x00 ; untitled.c:1000      LDI R3,0
.org 0x17E8
    ADD16 RP0,RP1 ; untitled.c:1001      ADD16 RP0,RP1
.org 0x17EA
    LDX R0,[RP0] ; untitled.c:1002      LDX R0,[RP0]
.org 0x17EC
    LDI R1,0x00 ; untitled.c:1003      LDI R1,0
.org 0x17EF
    LDI16 RP1,0x0004 ; untitled.c:1004      LDI16 RP1,0x0004
.org 0x17F3
    ADD16 RP0,RP1 ; untitled.c:1005      ADD16 RP0,RP1
.org 0x17F5
    MOV16 RP1,RP0 ; untitled.c:1006      MOV16 RP1,RP0
.org 0x17F7
    POP16 RP0 ; untitled.c:1007      POP16 RP0
.org 0x17F9
    CMP16 RP0,RP1 ; untitled.c:1008      CMP16 RP0,RP1
.org 0x17FB
    LDI16 RP0,0x0001 ; untitled.c:1009      LDI16 RP0,1
.org 0x17FF
    BLT +4 ; untitled.c:1010      BLT +4
.org 0x1801
    LDI16 RP0,0x0000 ; untitled.c:1011      LDI16 RP0,0
.org 0x1805
    OR R0,R1 ; untitled.c:1012      OR R0,R1
.org 0x1807
    LDI16 RP0,0x0000 ; untitled.c:1013      LDI16 RP0,0
.org 0x180B
    BEQ +2 ; untitled.c:1014      BEQ +2
.org 0x180D
    INC16 RP0 ; untitled.c:1015      INC16 RP0
.org 0x180F
    JR +4 ; untitled.c:1016      JR L_101
.org 0x1811
    LDI16 RP0,0x0000 ; untitled.c:1018      LDI16 RP0,0
.org 0x1815
    OR R0,R1 ; untitled.c:1020      OR R0,R1
.org 0x1817
    BEQ +10 ; untitled.c:1021      BEQ L_98
.org 0x1819
    LDI16 RP0,0x0001 ; untitled.c:1023      LDI16 RP0,0x0001
.org 0x181D
    LDI R1,0x00 ; untitled.c:1024      LDI R1,0
.org 0x1820
    JMP 0x189F ; untitled.c:1025      JMP L_95
.org 0x1823
    LDXI R0,[RP3+0] ; untitled.c:1028      LDXI R0,[RP3+0]
.org 0x1826
    LDI R1,0x00 ; untitled.c:1029      LDI R1,0
.org 0x1829
    PUSH16 RP0 ; untitled.c:1030      PUSH16 RP0
.org 0x182B
    LDI16 RP0,0x846D ; untitled.c:1031      LDI16 RP0,c_70697432
.org 0x182F
    LD R2,[0x844D] ; untitled.c:1032      LD R2,[c_6C6576656C]
.org 0x1833
    LDI R3,0x00 ; untitled.c:1033      LDI R3,0
.org 0x1836
    ADD16 RP0,RP1 ; untitled.c:1034      ADD16 RP0,RP1
.org 0x1838
    LDX R0,[RP0] ; untitled.c:1035      LDX R0,[RP0]
.org 0x183A
    LDI R1,0x00 ; untitled.c:1036      LDI R1,0
.org 0x183D
    MOV16 RP1,RP0 ; untitled.c:1037      MOV16 RP1,RP0
.org 0x183F
    POP16 RP0 ; untitled.c:1038      POP16 RP0
.org 0x1841
    CMP16 RP0,RP1 ; untitled.c:1039      CMP16 RP0,RP1
.org 0x1843
    BLT +60 ; untitled.c:1040      BLT L_104
.org 0x1845
    LDXI R0,[RP3+0] ; untitled.c:1042      LDXI R0,[RP3+0]
.org 0x1848
    LDI R1,0x00 ; untitled.c:1043      LDI R1,0
.org 0x184B
    PUSH16 RP0 ; untitled.c:1044      PUSH16 RP0
.org 0x184D
    LDI16 RP0,0x846D ; untitled.c:1045      LDI16 RP0,c_70697432
.org 0x1851
    LD R2,[0x844D] ; untitled.c:1046      LD R2,[c_6C6576656C]
.org 0x1855
    LDI R3,0x00 ; untitled.c:1047      LDI R3,0
.org 0x1858
    ADD16 RP0,RP1 ; untitled.c:1048      ADD16 RP0,RP1
.org 0x185A
    LDX R0,[RP0] ; untitled.c:1049      LDX R0,[RP0]
.org 0x185C
    LDI R1,0x00 ; untitled.c:1050      LDI R1,0
.org 0x185F
    LDI16 RP1,0x0004 ; untitled.c:1051      LDI16 RP1,0x0004
.org 0x1863
    ADD16 RP0,RP1 ; untitled.c:1052      ADD16 RP0,RP1
.org 0x1865
    MOV16 RP1,RP0 ; untitled.c:1053      MOV16 RP1,RP0
.org 0x1867
    POP16 RP0 ; untitled.c:1054      POP16 RP0
.org 0x1869
    CMP16 RP0,RP1 ; untitled.c:1055      CMP16 RP0,RP1
.org 0x186B
    LDI16 RP0,0x0001 ; untitled.c:1056      LDI16 RP0,1
.org 0x186F
    BLT +4 ; untitled.c:1057      BLT +4
.org 0x1871
    LDI16 RP0,0x0000 ; untitled.c:1058      LDI16 RP0,0
.org 0x1875
    OR R0,R1 ; untitled.c:1059      OR R0,R1
.org 0x1877
    LDI16 RP0,0x0000 ; untitled.c:1060      LDI16 RP0,0
.org 0x187B
    BEQ +2 ; untitled.c:1061      BEQ +2
.org 0x187D
    INC16 RP0 ; untitled.c:1062      INC16 RP0
.org 0x187F
    JR +4 ; untitled.c:1063      JR L_105
.org 0x1881
    LDI16 RP0,0x0000 ; untitled.c:1065      LDI16 RP0,0
.org 0x1885
    OR R0,R1 ; untitled.c:1067      OR R0,R1
.org 0x1887
    BEQ +9 ; untitled.c:1068      BEQ L_102
.org 0x1889
    LDI16 RP0,0x0001 ; untitled.c:1070      LDI16 RP0,0x0001
.org 0x188D
    LDI R1,0x00 ; untitled.c:1071      LDI R1,0
.org 0x1890
    JR +13 ; untitled.c:1072      JR L_95
.org 0x1892
    LDI16 RP0,0x0000 ; untitled.c:1075      LDI16 RP0,0x0000
.org 0x1896
    LDI R1,0x00 ; untitled.c:1076      LDI R1,0
.org 0x1899
    JR +4 ; untitled.c:1077      JR L_95
.org 0x189B
    LDI16 RP0,0x0000 ; untitled.c:1079      LDI16 RP0,0
.org 0x189F
    LDI16 RP1,0x0008 ; untitled.c:1081      LDI16 RP1,8
.org 0x18A3
    ADD16 RP3,RP1 ; untitled.c:1082      ADD16 RP3,RP1
.org 0x18A5
    RET ; untitled.c:1083      RET
.org 0x18A6
    LDI16 RP1,0x0008 ; untitled.c:1087      LDI16 RP1,8
.org 0x18AA
    SUB16 RP3,RP1 ; untitled.c:1088      SUB16 RP3,RP1
.org 0x18AC
    LDI16 RP1,0xA000 ; untitled.c:1089      LDI16 RP1,0xA000
.org 0x18B0
    CMP16 RP3,RP1 ; untitled.c:1090      CMP16 RP3,RP1
.org 0x18B2
    BHS +3 ; untitled.c:1091      BHS +3
.org 0x18B4
    JMP 0x301C ; untitled.c:1092      JMP __frame_fault
.org 0x18B7
    LDS16 RP0,[SP+2] ; untitled.c:1093      LDS16 RP0,[SP+2]
.org 0x18BA
    STXI [RP3+0],R0 ; untitled.c:1094      STXI [RP3+0],R0
.org 0x18BD
    LDXI R0,[RP3+0] ; untitled.c:1097      LDXI R0,[RP3+0]
.org 0x18C0
    LDI R1,0x00 ; untitled.c:1098      LDI R1,0
.org 0x18C3
    PUSH16 RP0 ; untitled.c:1099      PUSH16 RP0
.org 0x18C5
    LDI16 RP0,0x8470 ; untitled.c:1100      LDI16 RP0,c_706C6174666F726D31
.org 0x18C9
    LD R2,[0x844D] ; untitled.c:1101      LD R2,[c_6C6576656C]
.org 0x18CD
    LDI R3,0x00 ; untitled.c:1102      LDI R3,0
.org 0x18D0
    ADD16 RP0,RP1 ; untitled.c:1103      ADD16 RP0,RP1
.org 0x18D2
    LDX R0,[RP0] ; untitled.c:1104      LDX R0,[RP0]
.org 0x18D4
    LDI R1,0x00 ; untitled.c:1105      LDI R1,0
.org 0x18D7
    MOV16 RP1,RP0 ; untitled.c:1106      MOV16 RP1,RP0
.org 0x18D9
    POP16 RP0 ; untitled.c:1107      POP16 RP0
.org 0x18DB
    CMP16 RP0,RP1 ; untitled.c:1108      CMP16 RP0,RP1
.org 0x18DD
    BLT +60 ; untitled.c:1109      BLT L_111
.org 0x18DF
    LDXI R0,[RP3+0] ; untitled.c:1111      LDXI R0,[RP3+0]
.org 0x18E2
    LDI R1,0x00 ; untitled.c:1112      LDI R1,0
.org 0x18E5
    PUSH16 RP0 ; untitled.c:1113      PUSH16 RP0
.org 0x18E7
    LDI16 RP0,0x8470 ; untitled.c:1114      LDI16 RP0,c_706C6174666F726D31
.org 0x18EB
    LD R2,[0x844D] ; untitled.c:1115      LD R2,[c_6C6576656C]
.org 0x18EF
    LDI R3,0x00 ; untitled.c:1116      LDI R3,0
.org 0x18F2
    ADD16 RP0,RP1 ; untitled.c:1117      ADD16 RP0,RP1
.org 0x18F4
    LDX R0,[RP0] ; untitled.c:1118      LDX R0,[RP0]
.org 0x18F6
    LDI R1,0x00 ; untitled.c:1119      LDI R1,0
.org 0x18F9
    LDI16 RP1,0x0007 ; untitled.c:1120      LDI16 RP1,0x0007
.org 0x18FD
    ADD16 RP0,RP1 ; untitled.c:1121      ADD16 RP0,RP1
.org 0x18FF
    MOV16 RP1,RP0 ; untitled.c:1122      MOV16 RP1,RP0
.org 0x1901
    POP16 RP0 ; untitled.c:1123      POP16 RP0
.org 0x1903
    CMP16 RP0,RP1 ; untitled.c:1124      CMP16 RP0,RP1
.org 0x1905
    LDI16 RP0,0x0001 ; untitled.c:1125      LDI16 RP0,1
.org 0x1909
    BLT +4 ; untitled.c:1126      BLT +4
.org 0x190B
    LDI16 RP0,0x0000 ; untitled.c:1127      LDI16 RP0,0
.org 0x190F
    OR R0,R1 ; untitled.c:1128      OR R0,R1
.org 0x1911
    LDI16 RP0,0x0000 ; untitled.c:1129      LDI16 RP0,0
.org 0x1915
    BEQ +2 ; untitled.c:1130      BEQ +2
.org 0x1917
    INC16 RP0 ; untitled.c:1131      INC16 RP0
.org 0x1919
    JR +4 ; untitled.c:1132      JR L_112
.org 0x191B
    LDI16 RP0,0x0000 ; untitled.c:1134      LDI16 RP0,0
.org 0x191F
    OR R0,R1 ; untitled.c:1136      OR R0,R1
.org 0x1921
    BEQ +10 ; untitled.c:1137      BEQ L_109
.org 0x1923
    LDI16 RP0,0x0001 ; untitled.c:1139      LDI16 RP0,0x0001
.org 0x1927
    LDI R1,0x00 ; untitled.c:1140      LDI R1,0
.org 0x192A
    JMP 0x19A9 ; untitled.c:1141      JMP L_106
.org 0x192D
    LDXI R0,[RP3+0] ; untitled.c:1144      LDXI R0,[RP3+0]
.org 0x1930
    LDI R1,0x00 ; untitled.c:1145      LDI R1,0
.org 0x1933
    PUSH16 RP0 ; untitled.c:1146      PUSH16 RP0
.org 0x1935
    LDI16 RP0,0x8473 ; untitled.c:1147      LDI16 RP0,c_706C6174666F726D32
.org 0x1939
    LD R2,[0x844D] ; untitled.c:1148      LD R2,[c_6C6576656C]
.org 0x193D
    LDI R3,0x00 ; untitled.c:1149      LDI R3,0
.org 0x1940
    ADD16 RP0,RP1 ; untitled.c:1150      ADD16 RP0,RP1
.org 0x1942
    LDX R0,[RP0] ; untitled.c:1151      LDX R0,[RP0]
.org 0x1944
    LDI R1,0x00 ; untitled.c:1152      LDI R1,0
.org 0x1947
    MOV16 RP1,RP0 ; untitled.c:1153      MOV16 RP1,RP0
.org 0x1949
    POP16 RP0 ; untitled.c:1154      POP16 RP0
.org 0x194B
    CMP16 RP0,RP1 ; untitled.c:1155      CMP16 RP0,RP1
.org 0x194D
    BLT +60 ; untitled.c:1156      BLT L_115
.org 0x194F
    LDXI R0,[RP3+0] ; untitled.c:1158      LDXI R0,[RP3+0]
.org 0x1952
    LDI R1,0x00 ; untitled.c:1159      LDI R1,0
.org 0x1955
    PUSH16 RP0 ; untitled.c:1160      PUSH16 RP0
.org 0x1957
    LDI16 RP0,0x8473 ; untitled.c:1161      LDI16 RP0,c_706C6174666F726D32
.org 0x195B
    LD R2,[0x844D] ; untitled.c:1162      LD R2,[c_6C6576656C]
.org 0x195F
    LDI R3,0x00 ; untitled.c:1163      LDI R3,0
.org 0x1962
    ADD16 RP0,RP1 ; untitled.c:1164      ADD16 RP0,RP1
.org 0x1964
    LDX R0,[RP0] ; untitled.c:1165      LDX R0,[RP0]
.org 0x1966
    LDI R1,0x00 ; untitled.c:1166      LDI R1,0
.org 0x1969
    LDI16 RP1,0x0007 ; untitled.c:1167      LDI16 RP1,0x0007
.org 0x196D
    ADD16 RP0,RP1 ; untitled.c:1168      ADD16 RP0,RP1
.org 0x196F
    MOV16 RP1,RP0 ; untitled.c:1169      MOV16 RP1,RP0
.org 0x1971
    POP16 RP0 ; untitled.c:1170      POP16 RP0
.org 0x1973
    CMP16 RP0,RP1 ; untitled.c:1171      CMP16 RP0,RP1
.org 0x1975
    LDI16 RP0,0x0001 ; untitled.c:1172      LDI16 RP0,1
.org 0x1979
    BLT +4 ; untitled.c:1173      BLT +4
.org 0x197B
    LDI16 RP0,0x0000 ; untitled.c:1174      LDI16 RP0,0
.org 0x197F
    OR R0,R1 ; untitled.c:1175      OR R0,R1
.org 0x1981
    LDI16 RP0,0x0000 ; untitled.c:1176      LDI16 RP0,0
.org 0x1985
    BEQ +2 ; untitled.c:1177      BEQ +2
.org 0x1987
    INC16 RP0 ; untitled.c:1178      INC16 RP0
.org 0x1989
    JR +4 ; untitled.c:1179      JR L_116
.org 0x198B
    LDI16 RP0,0x0000 ; untitled.c:1181      LDI16 RP0,0
.org 0x198F
    OR R0,R1 ; untitled.c:1183      OR R0,R1
.org 0x1991
    BEQ +9 ; untitled.c:1184      BEQ L_113
.org 0x1993
    LDI16 RP0,0x0001 ; untitled.c:1186      LDI16 RP0,0x0001
.org 0x1997
    LDI R1,0x00 ; untitled.c:1187      LDI R1,0
.org 0x199A
    JR +13 ; untitled.c:1188      JR L_106
.org 0x199C
    LDI16 RP0,0x0000 ; untitled.c:1191      LDI16 RP0,0x0000
.org 0x19A0
    LDI R1,0x00 ; untitled.c:1192      LDI R1,0
.org 0x19A3
    JR +4 ; untitled.c:1193      JR L_106
.org 0x19A5
    LDI16 RP0,0x0000 ; untitled.c:1195      LDI16 RP0,0
.org 0x19A9
    LDI16 RP1,0x0008 ; untitled.c:1197      LDI16 RP1,8
.org 0x19AD
    ADD16 RP3,RP1 ; untitled.c:1198      ADD16 RP3,RP1
.org 0x19AF
    RET ; untitled.c:1199      RET
.org 0x19B0
    LDI16 RP1,0x0008 ; untitled.c:1203      LDI16 RP1,8
.org 0x19B4
    SUB16 RP3,RP1 ; untitled.c:1204      SUB16 RP3,RP1
.org 0x19B6
    LDI16 RP1,0xA000 ; untitled.c:1205      LDI16 RP1,0xA000
.org 0x19BA
    CMP16 RP3,RP1 ; untitled.c:1206      CMP16 RP3,RP1
.org 0x19BC
    BHS +3 ; untitled.c:1207      BHS +3
.org 0x19BE
    JMP 0x301C ; untitled.c:1208      JMP __frame_fault
.org 0x19C1
    LDI16 RP0,0xF100 ; untitled.c:1214      LDI16 RP0,0xF100
.org 0x19C5
    PUSH16 RP0 ; untitled.c:1215      PUSH16 RP0
.org 0x19C7
    LDI16 RP0,0x0000 ; untitled.c:1216      LDI16 RP0,0x0000
.org 0x19CB
    LDI R1,0x00 ; untitled.c:1217      LDI R1,0
.org 0x19CE
    POP16 RP1 ; untitled.c:1218      POP16 RP1
.org 0x19D0
    STX [RP1],R0 ; untitled.c:1219      STX [RP1],R0
.org 0x19D2
    LDI16 RP0,0xF108 ; untitled.c:1220      LDI16 RP0,0xF108
.org 0x19D6
    PUSH16 RP0 ; untitled.c:1221      PUSH16 RP0
.org 0x19D8
    LDI16 RP0,0x0000 ; untitled.c:1222      LDI16 RP0,0x0000
.org 0x19DC
    LDI R1,0x00 ; untitled.c:1223      LDI R1,0
.org 0x19DF
    POP16 RP1 ; untitled.c:1224      POP16 RP1
.org 0x19E1
    STX [RP1],R0 ; untitled.c:1225      STX [RP1],R0
.org 0x19E3
    LDI16 RP0,0xF109 ; untitled.c:1226      LDI16 RP0,0xF109
.org 0x19E7
    PUSH16 RP0 ; untitled.c:1227      PUSH16 RP0
.org 0x19E9
    LDI16 RP0,0x0000 ; untitled.c:1228      LDI16 RP0,0x0000
.org 0x19ED
    LDI R1,0x00 ; untitled.c:1229      LDI R1,0
.org 0x19F0
    POP16 RP1 ; untitled.c:1230      POP16 RP1
.org 0x19F2
    STX [RP1],R0 ; untitled.c:1231      STX [RP1],R0
.org 0x19F4
    CALL 0x16E6 ; untitled.c:1233      CALL c_6C6F61645F70616C65747465
.org 0x19F7
    LDI16 RP0,0xD600 ; untitled.c:1235      LDI16 RP0,0xD600
.org 0x19FB
    PUSH16 RP0 ; untitled.c:1236      PUSH16 RP0
.org 0x19FD
    CALL 0x11CB ; untitled.c:1237      CALL c_61646472657373
.org 0x1A00
    ADJSP +2 ; untitled.c:1238      ADJSP +2
.org 0x1A02
    LDI16 RP0,0x0000 ; untitled.c:1240      LDI16 RP0,0x0000
.org 0x1A06
    LDI R1,0x00 ; untitled.c:1241      LDI R1,0
.org 0x1A09
    STXI [RP3+0],R0 ; untitled.c:1242      STXI [RP3+0],R0
.org 0x1A0C
    JMP 0x1CB9 ; untitled.c:1243      JMP L_127
.org 0x1A0F
    LDI16 RP0,0x0000 ; untitled.c:1246      LDI16 RP0,0x0000
.org 0x1A13
    LDI R1,0x00 ; untitled.c:1247      LDI R1,0
.org 0x1A16
    STXI [RP3+1],R0 ; untitled.c:1248      STXI [RP3+1],R0
.org 0x1A19
    JMP 0x1C9A ; untitled.c:1249      JMP L_133
.org 0x1A1C
    LDI16 RP0,0x0000 ; untitled.c:1252      LDI16 RP0,0x0000
.org 0x1A20
    LDI R1,0x00 ; untitled.c:1253      LDI R1,0
.org 0x1A23
    STXI [RP3+2],R0 ; untitled.c:1254      STXI [RP3+2],R0
.org 0x1A26
    LDXI R0,[RP3+0] ; untitled.c:1256      LDXI R0,[RP3+0]
.org 0x1A29
    LDI R1,0x00 ; untitled.c:1257      LDI R1,0
.org 0x1A2C
    LDI16 RP1,0x000D ; untitled.c:1258      LDI16 RP1,0x000D
.org 0x1A30
    CMP16 RP0,RP1 ; untitled.c:1259      CMP16 RP0,RP1
.org 0x1A32
    BGE +62 ; untitled.c:1260      BGE L_137
.org 0x1A34
    LDXI R0,[RP3+1] ; untitled.c:1262      LDXI R0,[RP3+1]
.org 0x1A37
    LDI R1,0x00 ; untitled.c:1263      LDI R1,0
.org 0x1A3A
    PUSH16 RP0 ; untitled.c:1264      PUSH16 RP0
.org 0x1A3C
    LDXI R0,[RP3+0] ; untitled.c:1265      LDXI R0,[RP3+0]
.org 0x1A3F
    LDI R1,0x00 ; untitled.c:1266      LDI R1,0
.org 0x1A42
    MOV16 RP1,RP0 ; untitled.c:1267      MOV16 RP1,RP0
.org 0x1A44
    ADD16 RP0,RP0 ; untitled.c:1268      ADD16 RP0,RP0
.org 0x1A46
    ADD16 RP0,RP0 ; untitled.c:1269      ADD16 RP0,RP0
.org 0x1A48
    ADD16 RP0,RP1 ; untitled.c:1270      ADD16 RP0,RP1
.org 0x1A4A
    MOV16 RP1,RP0 ; untitled.c:1271      MOV16 RP1,RP0
.org 0x1A4C
    POP16 RP0 ; untitled.c:1272      POP16 RP0
.org 0x1A4E
    ADD16 RP0,RP1 ; untitled.c:1273      ADD16 RP0,RP1
.org 0x1A50
    ANDI R0,0x0F ; untitled.c:1274      ANDI R0,15
.org 0x1A53
    LDI R1,0x00 ; untitled.c:1275      LDI R1,0
.org 0x1A56
    LDI16 RP1,0x0003 ; untitled.c:1276      LDI16 RP1,0x0003
.org 0x1A5A
    CMP16 RP0,RP1 ; untitled.c:1277      CMP16 RP0,RP1
.org 0x1A5C
    LDI16 RP0,0x0001 ; untitled.c:1278      LDI16 RP0,1
.org 0x1A60
    BEQ +4 ; untitled.c:1279      BEQ +4
.org 0x1A62
    LDI16 RP0,0x0000 ; untitled.c:1280      LDI16 RP0,0
.org 0x1A66
    OR R0,R1 ; untitled.c:1281      OR R0,R1
.org 0x1A68
    LDI16 RP0,0x0000 ; untitled.c:1282      LDI16 RP0,0
.org 0x1A6C
    BEQ +2 ; untitled.c:1283      BEQ +2
.org 0x1A6E
    INC16 RP0 ; untitled.c:1284      INC16 RP0
.org 0x1A70
    JR +4 ; untitled.c:1285      JR L_138
.org 0x1A72
    LDI16 RP0,0x0000 ; untitled.c:1287      LDI16 RP0,0
.org 0x1A76
    OR R0,R1 ; untitled.c:1289      OR R0,R1
.org 0x1A78
    BEQ +10 ; untitled.c:1290      BEQ L_135
.org 0x1A7A
    LDI16 RP0,0x0001 ; untitled.c:1292      LDI16 RP0,0x0001
.org 0x1A7E
    LDI R1,0x00 ; untitled.c:1293      LDI R1,0
.org 0x1A81
    STXI [RP3+2],R0 ; untitled.c:1294      STXI [RP3+2],R0
.org 0x1A84
    LDXI R0,[RP3+0] ; untitled.c:1297      LDXI R0,[RP3+0]
.org 0x1A87
    LDI R1,0x00 ; untitled.c:1298      LDI R1,0
.org 0x1A8A
    LDI16 RP1,0x000C ; untitled.c:1299      LDI16 RP1,0x000C
.org 0x1A8E
    CMP16 RP0,RP1 ; untitled.c:1300      CMP16 RP0,RP1
.org 0x1A90
    BGE +60 ; untitled.c:1301      BGE L_141
.org 0x1A92
    LDXI R0,[RP3+1] ; untitled.c:1303      LDXI R0,[RP3+1]
.org 0x1A95
    LDI R1,0x00 ; untitled.c:1304      LDI R1,0
.org 0x1A98
    PUSH16 RP0 ; untitled.c:1305      PUSH16 RP0
.org 0x1A9A
    LDXI R0,[RP3+0] ; untitled.c:1306      LDXI R0,[RP3+0]
.org 0x1A9D
    LDI R1,0x00 ; untitled.c:1307      LDI R1,0
.org 0x1AA0
    MOV16 RP1,RP0 ; untitled.c:1308      MOV16 RP1,RP0
.org 0x1AA2
    ADD16 RP0,RP0 ; untitled.c:1309      ADD16 RP0,RP0
.org 0x1AA4
    ADD16 RP0,RP1 ; untitled.c:1310      ADD16 RP0,RP1
.org 0x1AA6
    MOV16 RP1,RP0 ; untitled.c:1311      MOV16 RP1,RP0
.org 0x1AA8
    POP16 RP0 ; untitled.c:1312      POP16 RP0
.org 0x1AAA
    ADD16 RP0,RP1 ; untitled.c:1313      ADD16 RP0,RP1
.org 0x1AAC
    ANDI R0,0x1F ; untitled.c:1314      ANDI R0,31
.org 0x1AAF
    LDI R1,0x00 ; untitled.c:1315      LDI R1,0
.org 0x1AB2
    LDI16 RP1,0x0013 ; untitled.c:1316      LDI16 RP1,0x0013
.org 0x1AB6
    CMP16 RP0,RP1 ; untitled.c:1317      CMP16 RP0,RP1
.org 0x1AB8
    LDI16 RP0,0x0001 ; untitled.c:1318      LDI16 RP0,1
.org 0x1ABC
    BEQ +4 ; untitled.c:1319      BEQ +4
.org 0x1ABE
    LDI16 RP0,0x0000 ; untitled.c:1320      LDI16 RP0,0
.org 0x1AC2
    OR R0,R1 ; untitled.c:1321      OR R0,R1
.org 0x1AC4
    LDI16 RP0,0x0000 ; untitled.c:1322      LDI16 RP0,0
.org 0x1AC8
    BEQ +2 ; untitled.c:1323      BEQ +2
.org 0x1ACA
    INC16 RP0 ; untitled.c:1324      INC16 RP0
.org 0x1ACC
    JR +4 ; untitled.c:1325      JR L_142
.org 0x1ACE
    LDI16 RP0,0x0000 ; untitled.c:1327      LDI16 RP0,0
.org 0x1AD2
    OR R0,R1 ; untitled.c:1329      OR R0,R1
.org 0x1AD4
    BEQ +10 ; untitled.c:1330      BEQ L_139
.org 0x1AD6
    LDI16 RP0,0x0007 ; untitled.c:1332      LDI16 RP0,0x0007
.org 0x1ADA
    LDI R1,0x00 ; untitled.c:1333      LDI R1,0
.org 0x1ADD
    STXI [RP3+2],R0 ; untitled.c:1334      STXI [RP3+2],R0
.org 0x1AE0
    LDXI R0,[RP3+0] ; untitled.c:1337      LDXI R0,[RP3+0]
.org 0x1AE3
    LDI R1,0x00 ; untitled.c:1338      LDI R1,0
.org 0x1AE6
    LDI16 RP1,0x000E ; untitled.c:1339      LDI16 RP1,0x000E
.org 0x1AEA
    CMP16 RP0,RP1 ; untitled.c:1340      CMP16 RP0,RP1
.org 0x1AEC
    BNE +40 ; untitled.c:1341      BNE L_145
.org 0x1AEE
    LDXI R0,[RP3+1] ; untitled.c:1343      LDXI R0,[RP3+1]
.org 0x1AF1
    LDI R1,0x00 ; untitled.c:1344      LDI R1,0
.org 0x1AF4
    ANDI R0,0x07 ; untitled.c:1345      ANDI R0,7
.org 0x1AF7
    LDI R1,0x00 ; untitled.c:1346      LDI R1,0
.org 0x1AFA
    LDI16 RP1,0x0003 ; untitled.c:1347      LDI16 RP1,0x0003
.org 0x1AFE
    CMP16 RP0,RP1 ; untitled.c:1348      CMP16 RP0,RP1
.org 0x1B00
    LDI16 RP0,0x0001 ; untitled.c:1349      LDI16 RP0,1
.org 0x1B04
    BEQ +4 ; untitled.c:1350      BEQ +4
.org 0x1B06
    LDI16 RP0,0x0000 ; untitled.c:1351      LDI16 RP0,0
.org 0x1B0A
    OR R0,R1 ; untitled.c:1352      OR R0,R1
.org 0x1B0C
    LDI16 RP0,0x0000 ; untitled.c:1353      LDI16 RP0,0
.org 0x1B10
    BEQ +2 ; untitled.c:1354      BEQ +2
.org 0x1B12
    INC16 RP0 ; untitled.c:1355      INC16 RP0
.org 0x1B14
    JR +4 ; untitled.c:1356      JR L_146
.org 0x1B16
    LDI16 RP0,0x0000 ; untitled.c:1358      LDI16 RP0,0
.org 0x1B1A
    OR R0,R1 ; untitled.c:1360      OR R0,R1
.org 0x1B1C
    BEQ +10 ; untitled.c:1361      BEQ L_143
.org 0x1B1E
    LDI16 RP0,0x0002 ; untitled.c:1363      LDI16 RP0,0x0002
.org 0x1B22
    LDI R1,0x00 ; untitled.c:1364      LDI R1,0
.org 0x1B25
    STXI [RP3+2],R0 ; untitled.c:1365      STXI [RP3+2],R0
.org 0x1B28
    LDXI R0,[RP3+0] ; untitled.c:1368      LDXI R0,[RP3+0]
.org 0x1B2B
    LDI R1,0x00 ; untitled.c:1369      LDI R1,0
.org 0x1B2E
    LDI16 RP1,0x000F ; untitled.c:1370      LDI16 RP1,0x000F
.org 0x1B32
    CMP16 RP0,RP1 ; untitled.c:1371      CMP16 RP0,RP1
.org 0x1B34
    BNE +40 ; untitled.c:1372      BNE L_151
.org 0x1B36
    LDXI R0,[RP3+1] ; untitled.c:1374      LDXI R0,[RP3+1]
.org 0x1B39
    LDI R1,0x00 ; untitled.c:1375      LDI R1,0
.org 0x1B3C
    ANDI R0,0x07 ; untitled.c:1376      ANDI R0,7
.org 0x1B3F
    LDI R1,0x00 ; untitled.c:1377      LDI R1,0
.org 0x1B42
    LDI16 RP1,0x0002 ; untitled.c:1378      LDI16 RP1,0x0002
.org 0x1B46
    CMP16 RP0,RP1 ; untitled.c:1379      CMP16 RP0,RP1
.org 0x1B48
    LDI16 RP0,0x0001 ; untitled.c:1380      LDI16 RP0,1
.org 0x1B4C
    BGE +4 ; untitled.c:1381      BGE +4
.org 0x1B4E
    LDI16 RP0,0x0000 ; untitled.c:1382      LDI16 RP0,0
.org 0x1B52
    OR R0,R1 ; untitled.c:1383      OR R0,R1
.org 0x1B54
    LDI16 RP0,0x0000 ; untitled.c:1384      LDI16 RP0,0
.org 0x1B58
    BEQ +2 ; untitled.c:1385      BEQ +2
.org 0x1B5A
    INC16 RP0 ; untitled.c:1386      INC16 RP0
.org 0x1B5C
    JR +4 ; untitled.c:1387      JR L_152
.org 0x1B5E
    LDI16 RP0,0x0000 ; untitled.c:1389      LDI16 RP0,0
.org 0x1B62
    OR R0,R1 ; untitled.c:1391      OR R0,R1
.org 0x1B64
    BEQ +40 ; untitled.c:1392      BEQ L_149
.org 0x1B66
    LDXI R0,[RP3+1] ; untitled.c:1394      LDXI R0,[RP3+1]
.org 0x1B69
    LDI R1,0x00 ; untitled.c:1395      LDI R1,0
.org 0x1B6C
    ANDI R0,0x07 ; untitled.c:1396      ANDI R0,7
.org 0x1B6F
    LDI R1,0x00 ; untitled.c:1397      LDI R1,0
.org 0x1B72
    LDI16 RP1,0x0004 ; untitled.c:1398      LDI16 RP1,0x0004
.org 0x1B76
    CMP16 RP0,RP1 ; untitled.c:1399      CMP16 RP0,RP1
.org 0x1B78
    LDI16 RP0,0x0001 ; untitled.c:1400      LDI16 RP0,1
.org 0x1B7C
    BLE +4 ; untitled.c:1401      BLE +4
.org 0x1B7E
    LDI16 RP0,0x0000 ; untitled.c:1402      LDI16 RP0,0
.org 0x1B82
    OR R0,R1 ; untitled.c:1403      OR R0,R1
.org 0x1B84
    LDI16 RP0,0x0000 ; untitled.c:1404      LDI16 RP0,0
.org 0x1B88
    BEQ +2 ; untitled.c:1405      BEQ +2
.org 0x1B8A
    INC16 RP0 ; untitled.c:1406      INC16 RP0
.org 0x1B8C
    JR +4 ; untitled.c:1407      JR L_150
.org 0x1B8E
    LDI16 RP0,0x0000 ; untitled.c:1409      LDI16 RP0,0
.org 0x1B92
    OR R0,R1 ; untitled.c:1411      OR R0,R1
.org 0x1B94
    BEQ +10 ; untitled.c:1412      BEQ L_147
.org 0x1B96
    LDI16 RP0,0x0006 ; untitled.c:1414      LDI16 RP0,0x0006
.org 0x1B9A
    LDI R1,0x00 ; untitled.c:1415      LDI R1,0
.org 0x1B9D
    STXI [RP3+2],R0 ; untitled.c:1416      STXI [RP3+2],R0
.org 0x1BA0
    LDXI R0,[RP3+0] ; untitled.c:1419      LDXI R0,[RP3+0]
.org 0x1BA3
    LDI R1,0x00 ; untitled.c:1420      LDI R1,0
.org 0x1BA6
    LDI16 RP1,0x0010 ; untitled.c:1421      LDI16 RP1,0x0010
.org 0x1BAA
    CMP16 RP0,RP1 ; untitled.c:1422      CMP16 RP0,RP1
.org 0x1BAC
    BLT +34 ; untitled.c:1423      BLT L_155
.org 0x1BAE
    LDXI R0,[RP3+0] ; untitled.c:1425      LDXI R0,[RP3+0]
.org 0x1BB1
    LDI R1,0x00 ; untitled.c:1426      LDI R1,0
.org 0x1BB4
    LDI16 RP1,0x001A ; untitled.c:1427      LDI16 RP1,0x001A
.org 0x1BB8
    CMP16 RP0,RP1 ; untitled.c:1428      CMP16 RP0,RP1
.org 0x1BBA
    LDI16 RP0,0x0001 ; untitled.c:1429      LDI16 RP0,1
.org 0x1BBE
    BLT +4 ; untitled.c:1430      BLT +4
.org 0x1BC0
    LDI16 RP0,0x0000 ; untitled.c:1431      LDI16 RP0,0
.org 0x1BC4
    OR R0,R1 ; untitled.c:1432      OR R0,R1
.org 0x1BC6
    LDI16 RP0,0x0000 ; untitled.c:1433      LDI16 RP0,0
.org 0x1BCA
    BEQ +2 ; untitled.c:1434      BEQ +2
.org 0x1BCC
    INC16 RP0 ; untitled.c:1435      INC16 RP0
.org 0x1BCE
    JR +4 ; untitled.c:1436      JR L_156
.org 0x1BD0
    LDI16 RP0,0x0000 ; untitled.c:1438      LDI16 RP0,0
.org 0x1BD4
    OR R0,R1 ; untitled.c:1440      OR R0,R1
.org 0x1BD6
    BEQ +10 ; untitled.c:1441      BEQ L_153
.org 0x1BD8
    LDI16 RP0,0x0006 ; untitled.c:1443      LDI16 RP0,0x0006
.org 0x1BDC
    LDI R1,0x00 ; untitled.c:1444      LDI R1,0
.org 0x1BDF
    STXI [RP3+2],R0 ; untitled.c:1445      STXI [RP3+2],R0
.org 0x1BE2
    LDXI R0,[RP3+0] ; untitled.c:1448      LDXI R0,[RP3+0]
.org 0x1BE5
    LDI R1,0x00 ; untitled.c:1449      LDI R1,0
.org 0x1BE8
    LDI16 RP1,0x0016 ; untitled.c:1450      LDI16 RP1,0x0016
.org 0x1BEC
    CMP16 RP0,RP1 ; untitled.c:1451      CMP16 RP0,RP1
.org 0x1BEE
    BNE +28 ; untitled.c:1452      BNE L_159
.org 0x1BF0
    LDXI R0,[RP3+1] ; untitled.c:1454      LDXI R0,[RP3+1]
.org 0x1BF3
    LDI R1,0x00 ; untitled.c:1455      LDI R1,0
.org 0x1BF6
    LDI R1,0x00 ; untitled.c:1456      LDI R1,0
.org 0x1BF9
    PUSH16 RP0 ; untitled.c:1457      PUSH16 RP0
.org 0x1BFB
    CALL 0x18A6 ; untitled.c:1458      CALL c_6C65646765
.org 0x1BFE
    ADJSP +2 ; untitled.c:1459      ADJSP +2
.org 0x1C00
    OR R0,R1 ; untitled.c:1460      OR R0,R1
.org 0x1C02
    LDI16 RP0,0x0000 ; untitled.c:1461      LDI16 RP0,0
.org 0x1C06
    BEQ +2 ; untitled.c:1462      BEQ +2
.org 0x1C08
    INC16 RP0 ; untitled.c:1463      INC16 RP0
.org 0x1C0A
    JR +4 ; untitled.c:1464      JR L_160
.org 0x1C0C
    LDI16 RP0,0x0000 ; untitled.c:1466      LDI16 RP0,0
.org 0x1C10
    OR R0,R1 ; untitled.c:1468      OR R0,R1
.org 0x1C12
    BEQ +10 ; untitled.c:1469      BEQ L_157
.org 0x1C14
    LDI16 RP0,0x0005 ; untitled.c:1471      LDI16 RP0,0x0005
.org 0x1C18
    LDI R1,0x00 ; untitled.c:1472      LDI R1,0
.org 0x1C1B
    STXI [RP3+2],R0 ; untitled.c:1473      STXI [RP3+2],R0
.org 0x1C1E
    LDXI R0,[RP3+0] ; untitled.c:1476      LDXI R0,[RP3+0]
.org 0x1C21
    LDI R1,0x00 ; untitled.c:1477      LDI R1,0
.org 0x1C24
    LDI16 RP1,0x001A ; untitled.c:1478      LDI16 RP1,0x001A
.org 0x1C28
    CMP16 RP0,RP1 ; untitled.c:1479      CMP16 RP0,RP1
.org 0x1C2A
    BLT +38 ; untitled.c:1480      BLT L_163
.org 0x1C2C
    LDXI R0,[RP3+1] ; untitled.c:1482      LDXI R0,[RP3+1]
.org 0x1C2F
    LDI R1,0x00 ; untitled.c:1483      LDI R1,0
.org 0x1C32
    LDI R1,0x00 ; untitled.c:1484      LDI R1,0
.org 0x1C35
    PUSH16 RP0 ; untitled.c:1485      PUSH16 RP0
.org 0x1C37
    CALL 0x179C ; untitled.c:1486      CALL c_686F6C65
.org 0x1C3A
    ADJSP +2 ; untitled.c:1487      ADJSP +2
.org 0x1C3C
    OR R0,R1 ; untitled.c:1488      OR R0,R1
.org 0x1C3E
    LDI16 RP0,0x0000 ; untitled.c:1489      LDI16 RP0,0
.org 0x1C42
    BNE +2 ; untitled.c:1490      BNE +2
.org 0x1C44
    INC16 RP0 ; untitled.c:1491      INC16 RP0
.org 0x1C46
    OR R0,R1 ; untitled.c:1492      OR R0,R1
.org 0x1C48
    LDI16 RP0,0x0000 ; untitled.c:1493      LDI16 RP0,0
.org 0x1C4C
    BEQ +2 ; untitled.c:1494      BEQ +2
.org 0x1C4E
    INC16 RP0 ; untitled.c:1495      INC16 RP0
.org 0x1C50
    JR +4 ; untitled.c:1496      JR L_164
.org 0x1C52
    LDI16 RP0,0x0000 ; untitled.c:1498      LDI16 RP0,0
.org 0x1C56
    OR R0,R1 ; untitled.c:1500      OR R0,R1
.org 0x1C58
    BEQ +34 ; untitled.c:1501      BEQ L_161
.org 0x1C5A
    LDI16 RP0,0x0004 ; untitled.c:1504      LDI16 RP0,0x0004
.org 0x1C5E
    LDI R1,0x00 ; untitled.c:1505      LDI R1,0
.org 0x1C61
    STXI [RP3+2],R0 ; untitled.c:1506      STXI [RP3+2],R0
.org 0x1C64
    LDXI R0,[RP3+0] ; untitled.c:1507      LDXI R0,[RP3+0]
.org 0x1C67
    LDI R1,0x00 ; untitled.c:1508      LDI R1,0
.org 0x1C6A
    LDI16 RP1,0x001A ; untitled.c:1509      LDI16 RP1,0x001A
.org 0x1C6E
    CMP16 RP0,RP1 ; untitled.c:1510      CMP16 RP0,RP1
.org 0x1C70
    BNE +10 ; untitled.c:1511      BNE L_166
.org 0x1C72
    LDI16 RP0,0x0003 ; untitled.c:1513      LDI16 RP0,0x0003
.org 0x1C76
    LDI R1,0x00 ; untitled.c:1514      LDI R1,0
.org 0x1C79
    STXI [RP3+2],R0 ; untitled.c:1515      STXI [RP3+2],R0
.org 0x1C7C
    LDXI R0,[RP3+2] ; untitled.c:1520      LDXI R0,[RP3+2]
.org 0x1C7F
    LDI R1,0x00 ; untitled.c:1521      LDI R1,0
.org 0x1C82
    LDI R1,0x00 ; untitled.c:1522      LDI R1,0
.org 0x1C85
    PUSH16 RP0 ; untitled.c:1523      PUSH16 RP0
.org 0x1C87
    CALL 0x1218 ; untitled.c:1524      CALL c_74696C65
.org 0x1C8A
    ADJSP +2 ; untitled.c:1525      ADJSP +2
.org 0x1C8C
    LDXI R0,[RP3+1] ; untitled.c:1529      LDXI R0,[RP3+1]
.org 0x1C8F
    LDI R1,0x00 ; untitled.c:1530      LDI R1,0
.org 0x1C92
    INC16 RP0 ; untitled.c:1531      INC16 RP0
.org 0x1C94
    LDI R1,0x00 ; untitled.c:1532      LDI R1,0
.org 0x1C97
    STXI [RP3+1],R0 ; untitled.c:1533      STXI [RP3+1],R0
.org 0x1C9A
    LDXI R0,[RP3+1] ; untitled.c:1535      LDXI R0,[RP3+1]
.org 0x1C9D
    LDI R1,0x00 ; untitled.c:1536      LDI R1,0
.org 0x1CA0
    LDI16 RP1,0x0040 ; untitled.c:1537      LDI16 RP1,0x0040
.org 0x1CA4
    CMP16 RP0,RP1 ; untitled.c:1538      CMP16 RP0,RP1
.org 0x1CA6
    BGE +3 ; untitled.c:1539      BGE +3
.org 0x1CA8
    JMP 0x1A1C ; untitled.c:1540      JMP L_130
.org 0x1CAB
    LDXI R0,[RP3+0] ; untitled.c:1546      LDXI R0,[RP3+0]
.org 0x1CAE
    LDI R1,0x00 ; untitled.c:1547      LDI R1,0
.org 0x1CB1
    INC16 RP0 ; untitled.c:1548      INC16 RP0
.org 0x1CB3
    LDI R1,0x00 ; untitled.c:1549      LDI R1,0
.org 0x1CB6
    STXI [RP3+0],R0 ; untitled.c:1550      STXI [RP3+0],R0
.org 0x1CB9
    LDXI R0,[RP3+0] ; untitled.c:1552      LDXI R0,[RP3+0]
.org 0x1CBC
    LDI R1,0x00 ; untitled.c:1553      LDI R1,0
.org 0x1CBF
    LDI16 RP1,0x001E ; untitled.c:1554      LDI16 RP1,0x001E
.org 0x1CC3
    CMP16 RP0,RP1 ; untitled.c:1555      CMP16 RP0,RP1
.org 0x1CC5
    BGE +3 ; untitled.c:1556      BGE +3
.org 0x1CC7
    JMP 0x1A0F ; untitled.c:1557      JMP L_124
.org 0x1CCA
    LDI16 RP0,0xF100 ; untitled.c:1561      LDI16 RP0,0xF100
.org 0x1CCE
    PUSH16 RP0 ; untitled.c:1562      PUSH16 RP0
.org 0x1CD0
    LDI16 RP0,0x0005 ; untitled.c:1563      LDI16 RP0,0x0005
.org 0x1CD4
    LDI R1,0x00 ; untitled.c:1564      LDI R1,0
.org 0x1CD7
    POP16 RP1 ; untitled.c:1565      POP16 RP1
.org 0x1CD9
    STX [RP1],R0 ; untitled.c:1566      STX [RP1],R0
.org 0x1CDB
    LDI16 RP0,0x0000 ; untitled.c:1568      LDI16 RP0,0
.org 0x1CDF
    LDI16 RP1,0x0008 ; untitled.c:1570      LDI16 RP1,8
.org 0x1CE3
    ADD16 RP3,RP1 ; untitled.c:1571      ADD16 RP3,RP1
.org 0x1CE5
    RET ; untitled.c:1572      RET
.org 0x1CE6
    LDI16 RP1,0x0008 ; untitled.c:1576      LDI16 RP1,8
.org 0x1CEA
    SUB16 RP3,RP1 ; untitled.c:1577      SUB16 RP3,RP1
.org 0x1CEC
    LDI16 RP1,0xA000 ; untitled.c:1578      LDI16 RP1,0xA000
.org 0x1CF0
    CMP16 RP3,RP1 ; untitled.c:1579      CMP16 RP3,RP1
.org 0x1CF2
    BHS +3 ; untitled.c:1580      BHS +3
.org 0x1CF4
    JMP 0x301C ; untitled.c:1581      JMP __frame_fault
.org 0x1CF7
    LDS16 RP0,[SP+10] ; untitled.c:1582      LDS16 RP0,[SP+10]
.org 0x1CFA
    STXI [RP3+0],R0 ; untitled.c:1583      STXI [RP3+0],R0
.org 0x1CFD
    LDS16 RP0,[SP+8] ; untitled.c:1584      LDS16 RP0,[SP+8]
.org 0x1D00
    STXI [RP3+1],R0 ; untitled.c:1585      STXI [RP3+1],R0
.org 0x1D03
    LDS16 RP0,[SP+6] ; untitled.c:1586      LDS16 RP0,[SP+6]
.org 0x1D06
    STXI [RP3+2],R0 ; untitled.c:1587      STXI [RP3+2],R0
.org 0x1D09
    LDS16 RP0,[SP+4] ; untitled.c:1588      LDS16 RP0,[SP+4]
.org 0x1D0C
    STXI [RP3+3],R0 ; untitled.c:1589      STXI [RP3+3],R0
.org 0x1D0F
    LDS16 RP0,[SP+2] ; untitled.c:1590      LDS16 RP0,[SP+2]
.org 0x1D12
    STXI [RP3+4],R0 ; untitled.c:1591      STXI [RP3+4],R0
.org 0x1D15
    LDI16 RP0,0xF202 ; untitled.c:1594      LDI16 RP0,0xF202
.org 0x1D19
    PUSH16 RP0 ; untitled.c:1595      PUSH16 RP0
.org 0x1D1B
    LDXI R0,[RP3+0] ; untitled.c:1596      LDXI R0,[RP3+0]
.org 0x1D1E
    LDI R1,0x00 ; untitled.c:1597      LDI R1,0
.org 0x1D21
    LDI R1,0x00 ; untitled.c:1598      LDI R1,0
.org 0x1D24
    POP16 RP1 ; untitled.c:1599      POP16 RP1
.org 0x1D26
    STX [RP1],R0 ; untitled.c:1600      STX [RP1],R0
.org 0x1D28
    LDI16 RP0,0xF214 ; untitled.c:1601      LDI16 RP0,0xF214
.org 0x1D2C
    PUSH16 RP0 ; untitled.c:1602      PUSH16 RP0
.org 0x1D2E
    LDI16 RP0,0x0000 ; untitled.c:1603      LDI16 RP0,0x0000
.org 0x1D32
    LDI R1,0x00 ; untitled.c:1604      LDI R1,0
.org 0x1D35
    POP16 RP1 ; untitled.c:1605      POP16 RP1
.org 0x1D37
    STX [RP1],R0 ; untitled.c:1606      STX [RP1],R0
.org 0x1D39
    LDI16 RP0,0xF215 ; untitled.c:1607      LDI16 RP0,0xF215
.org 0x1D3D
    PUSH16 RP0 ; untitled.c:1608      PUSH16 RP0
.org 0x1D3F
    LDXI R0,[RP3+1] ; untitled.c:1609      LDXI R0,[RP3+1]
.org 0x1D42
    LDI R1,0x00 ; untitled.c:1610      LDI R1,0
.org 0x1D45
    LDI R1,0x00 ; untitled.c:1611      LDI R1,0
.org 0x1D48
    POP16 RP1 ; untitled.c:1612      POP16 RP1
.org 0x1D4A
    STX [RP1],R0 ; untitled.c:1613      STX [RP1],R0
.org 0x1D4C
    LDI16 RP0,0xF216 ; untitled.c:1614      LDI16 RP0,0xF216
.org 0x1D50
    PUSH16 RP0 ; untitled.c:1615      PUSH16 RP0
.org 0x1D52
    LDXI R0,[RP3+2] ; untitled.c:1616      LDXI R0,[RP3+2]
.org 0x1D55
    LDI R1,0x00 ; untitled.c:1617      LDI R1,0
.org 0x1D58
    LDI R1,0x00 ; untitled.c:1618      LDI R1,0
.org 0x1D5B
    POP16 RP1 ; untitled.c:1619      POP16 RP1
.org 0x1D5D
    STX [RP1],R0 ; untitled.c:1620      STX [RP1],R0
.org 0x1D5F
    LDI16 RP0,0xF217 ; untitled.c:1622      LDI16 RP0,0xF217
.org 0x1D63
    PUSH16 RP0 ; untitled.c:1623      PUSH16 RP0
.org 0x1D65
    LDXI R0,[RP3+3] ; untitled.c:1624      LDXI R0,[RP3+3]
.org 0x1D68
    LDI R1,0x00 ; untitled.c:1625      LDI R1,0
.org 0x1D6B
    LDI R1,0x00 ; untitled.c:1626      LDI R1,0
.org 0x1D6E
    POP16 RP1 ; untitled.c:1627      POP16 RP1
.org 0x1D70
    STX [RP1],R0 ; untitled.c:1628      STX [RP1],R0
.org 0x1D72
    LDI16 RP0,0xF218 ; untitled.c:1629      LDI16 RP0,0xF218
.org 0x1D76
    PUSH16 RP0 ; untitled.c:1630      PUSH16 RP0
.org 0x1D78
    LDXI R0,[RP3+4] ; untitled.c:1631      LDXI R0,[RP3+4]
.org 0x1D7B
    LDI R1,0x00 ; untitled.c:1632      LDI R1,0
.org 0x1D7E
    LDI R1,0x00 ; untitled.c:1633      LDI R1,0
.org 0x1D81
    POP16 RP1 ; untitled.c:1634      POP16 RP1
.org 0x1D83
    STX [RP1],R0 ; untitled.c:1635      STX [RP1],R0
.org 0x1D85
    LDI16 RP0,0xF219 ; untitled.c:1636      LDI16 RP0,0xF219
.org 0x1D89
    PUSH16 RP0 ; untitled.c:1637      PUSH16 RP0
.org 0x1D8B
    LDI16 RP0,0x00A0 ; untitled.c:1638      LDI16 RP0,0x00A0
.org 0x1D8F
    LDI R1,0x00 ; untitled.c:1639      LDI R1,0
.org 0x1D92
    POP16 RP1 ; untitled.c:1640      POP16 RP1
.org 0x1D94
    STX [RP1],R0 ; untitled.c:1641      STX [RP1],R0
.org 0x1D96
    LDI16 RP0,0xF21A ; untitled.c:1643      LDI16 RP0,0xF21A
.org 0x1D9A
    PUSH16 RP0 ; untitled.c:1644      PUSH16 RP0
.org 0x1D9C
    LDI16 RP0,0x0000 ; untitled.c:1645      LDI16 RP0,0x0000
.org 0x1DA0
    LDI R1,0x00 ; untitled.c:1646      LDI R1,0
.org 0x1DA3
    POP16 RP1 ; untitled.c:1647      POP16 RP1
.org 0x1DA5
    STX [RP1],R0 ; untitled.c:1648      STX [RP1],R0
.org 0x1DA7
    LDI16 RP0,0xF21B ; untitled.c:1649      LDI16 RP0,0xF21B
.org 0x1DAB
    PUSH16 RP0 ; untitled.c:1650      PUSH16 RP0
.org 0x1DAD
    LDI16 RP0,0x000C ; untitled.c:1651      LDI16 RP0,0x000C
.org 0x1DB1
    LDI R1,0x00 ; untitled.c:1652      LDI R1,0
.org 0x1DB4
    POP16 RP1 ; untitled.c:1653      POP16 RP1
.org 0x1DB6
    STX [RP1],R0 ; untitled.c:1654      STX [RP1],R0
.org 0x1DB8
    LDI16 RP0,0xF21C ; untitled.c:1655      LDI16 RP0,0xF21C
.org 0x1DBC
    PUSH16 RP0 ; untitled.c:1656      PUSH16 RP0
.org 0x1DBE
    LDI16 RP0,0x001E ; untitled.c:1657      LDI16 RP0,0x001E
.org 0x1DC2
    LDI R1,0x00 ; untitled.c:1658      LDI R1,0
.org 0x1DC5
    POP16 RP1 ; untitled.c:1659      POP16 RP1
.org 0x1DC7
    STX [RP1],R0 ; untitled.c:1660      STX [RP1],R0
.org 0x1DC9
    LDI16 RP0,0xF21D ; untitled.c:1661      LDI16 RP0,0xF21D
.org 0x1DCD
    PUSH16 RP0 ; untitled.c:1662      PUSH16 RP0
.org 0x1DCF
    LDI16 RP0,0x0004 ; untitled.c:1663      LDI16 RP0,0x0004
.org 0x1DD3
    LDI R1,0x00 ; untitled.c:1664      LDI R1,0
.org 0x1DD6
    POP16 RP1 ; untitled.c:1665      POP16 RP1
.org 0x1DD8
    STX [RP1],R0 ; untitled.c:1666      STX [RP1],R0
.org 0x1DDA
    LDI16 RP0,0xF21E ; untitled.c:1668      LDI16 RP0,0xF21E
.org 0x1DDE
    PUSH16 RP0 ; untitled.c:1669      PUSH16 RP0
.org 0x1DE0
    LDI16 RP0,0x00FF ; untitled.c:1670      LDI16 RP0,0x00FF
.org 0x1DE4
    LDI R1,0x00 ; untitled.c:1671      LDI R1,0
.org 0x1DE7
    POP16 RP1 ; untitled.c:1672      POP16 RP1
.org 0x1DE9
    STX [RP1],R0 ; untitled.c:1673      STX [RP1],R0
.org 0x1DEB
    LDI16 RP0,0xF21F ; untitled.c:1674      LDI16 RP0,0xF21F
.org 0x1DEF
    PUSH16 RP0 ; untitled.c:1675      PUSH16 RP0
.org 0x1DF1
    LDI16 RP0,0x0001 ; untitled.c:1676      LDI16 RP0,0x0001
.org 0x1DF5
    LDI R1,0x00 ; untitled.c:1677      LDI R1,0
.org 0x1DF8
    POP16 RP1 ; untitled.c:1678      POP16 RP1
.org 0x1DFA
    STX [RP1],R0 ; untitled.c:1679      STX [RP1],R0
.org 0x1DFC
    LDI16 RP0,0xF220 ; untitled.c:1680      LDI16 RP0,0xF220
.org 0x1E00
    PUSH16 RP0 ; untitled.c:1681      PUSH16 RP0
.org 0x1E02
    LDI16 RP0,0x0012 ; untitled.c:1682      LDI16 RP0,0x0012
.org 0x1E06
    LDI R1,0x00 ; untitled.c:1683      LDI R1,0
.org 0x1E09
    POP16 RP1 ; untitled.c:1684      POP16 RP1
.org 0x1E0B
    STX [RP1],R0 ; untitled.c:1685      STX [RP1],R0
.org 0x1E0D
    LDI16 RP0,0xF221 ; untitled.c:1686      LDI16 RP0,0xF221
.org 0x1E11
    PUSH16 RP0 ; untitled.c:1687      PUSH16 RP0
.org 0x1E13
    LDI16 RP0,0x0078 ; untitled.c:1688      LDI16 RP0,0x0078
.org 0x1E17
    LDI R1,0x00 ; untitled.c:1689      LDI R1,0
.org 0x1E1A
    POP16 RP1 ; untitled.c:1690      POP16 RP1
.org 0x1E1C
    STX [RP1],R0 ; untitled.c:1691      STX [RP1],R0
.org 0x1E1E
    LDI16 RP0,0xF222 ; untitled.c:1692      LDI16 RP0,0xF222
.org 0x1E22
    PUSH16 RP0 ; untitled.c:1693      PUSH16 RP0
.org 0x1E24
    LDI16 RP0,0x0005 ; untitled.c:1694      LDI16 RP0,0x0005
.org 0x1E28
    LDI R1,0x00 ; untitled.c:1695      LDI R1,0
.org 0x1E2B
    POP16 RP1 ; untitled.c:1696      POP16 RP1
.org 0x1E2D
    STX [RP1],R0 ; untitled.c:1697      STX [RP1],R0
.org 0x1E2F
    LDI16 RP0,0x0000 ; untitled.c:1699      LDI16 RP0,0
.org 0x1E33
    LDI16 RP1,0x0008 ; untitled.c:1701      LDI16 RP1,8
.org 0x1E37
    ADD16 RP3,RP1 ; untitled.c:1702      ADD16 RP3,RP1
.org 0x1E39
    RET ; untitled.c:1703      RET
.org 0x1E3A
    LDI16 RP1,0x000A ; untitled.c:1707      LDI16 RP1,10
.org 0x1E3E
    SUB16 RP3,RP1 ; untitled.c:1708      SUB16 RP3,RP1
.org 0x1E40
    LDI16 RP1,0xA000 ; untitled.c:1709      LDI16 RP1,0xA000
.org 0x1E44
    CMP16 RP3,RP1 ; untitled.c:1710      CMP16 RP3,RP1
.org 0x1E46
    BHS +3 ; untitled.c:1711      BHS +3
.org 0x1E48
    JMP 0x301C ; untitled.c:1712      JMP __frame_fault
.org 0x1E4B
    LDS16 RP0,[SP+4] ; untitled.c:1713      LDS16 RP0,[SP+4]
.org 0x1E4E
    STXI [RP3+0],R0 ; untitled.c:1714      STXI [RP3+0],R0
.org 0x1E51
    LDS16 RP0,[SP+2] ; untitled.c:1715      LDS16 RP0,[SP+2]
.org 0x1E54
    STXI [RP3+1],R0 ; untitled.c:1716      STXI [RP3+1],R0
.org 0x1E57
    LDXI R0,[RP3+1] ; untitled.c:1719      LDXI R0,[RP3+1]
.org 0x1E5A
    LDI R1,0x00 ; untitled.c:1720      LDI R1,0
.org 0x1E5D
    MOV16 RP1,RP0 ; untitled.c:1721      MOV16 RP1,RP0
.org 0x1E5F
    ADD16 RP0,RP0 ; untitled.c:1722      ADD16 RP0,RP0
.org 0x1E61
    ADD16 RP0,RP1 ; untitled.c:1723      ADD16 RP0,RP1
.org 0x1E63
    LDI R1,0x00 ; untitled.c:1724      LDI R1,0
.org 0x1E66
    LDI R1,0x00 ; untitled.c:1725      LDI R1,0
.org 0x1E69
    STXI [RP3+2],R0 ; untitled.c:1726      STXI [RP3+2],R0
.org 0x1E6C
    LDI16 RP0,0xF202 ; untitled.c:1728      LDI16 RP0,0xF202
.org 0x1E70
    PUSH16 RP0 ; untitled.c:1729      PUSH16 RP0
.org 0x1E72
    LDXI R0,[RP3+0] ; untitled.c:1730      LDXI R0,[RP3+0]
.org 0x1E75
    LDI R1,0x00 ; untitled.c:1731      LDI R1,0
.org 0x1E78
    LDI R1,0x00 ; untitled.c:1732      LDI R1,0
.org 0x1E7B
    POP16 RP1 ; untitled.c:1733      POP16 RP1
.org 0x1E7D
    STX [RP1],R0 ; untitled.c:1734      STX [RP1],R0
.org 0x1E7F
    LDXI R0,[RP3+1] ; untitled.c:1736      LDXI R0,[RP3+1]
.org 0x1E82
    LDI R1,0x00 ; untitled.c:1737      LDI R1,0
.org 0x1E85
    OR R0,R1 ; untitled.c:1738      OR R0,R1
.org 0x1E87
    LDI16 RP0,0x0000 ; untitled.c:1739      LDI16 RP0,0
.org 0x1E8B
    BNE +2 ; untitled.c:1740      BNE +2
.org 0x1E8D
    INC16 RP0 ; untitled.c:1741      INC16 RP0
.org 0x1E8F
    OR R0,R1 ; untitled.c:1742      OR R0,R1
.org 0x1E91
    BEQ +24 ; untitled.c:1743      BEQ L_175
.org 0x1E93
    LDI16 RP0,0xF213 ; untitled.c:1745      LDI16 RP0,0xF213
.org 0x1E97
    PUSH16 RP0 ; untitled.c:1746      PUSH16 RP0
.org 0x1E99
    LDI16 RP0,0x0004 ; untitled.c:1747      LDI16 RP0,0x0004
.org 0x1E9D
    LDI R1,0x00 ; untitled.c:1748      LDI R1,0
.org 0x1EA0
    POP16 RP1 ; untitled.c:1749      POP16 RP1
.org 0x1EA2
    STX [RP1],R0 ; untitled.c:1750      STX [RP1],R0
.org 0x1EA4
    LDI16 RP0,0x0000 ; untitled.c:1751      LDI16 RP0,0
.org 0x1EA8
    JMP 0x1F2C ; untitled.c:1752      JMP L_171
.org 0x1EAB
    LDI16 RP0,0xF210 ; untitled.c:1756      LDI16 RP0,0xF210
.org 0x1EAF
    PUSH16 RP0 ; untitled.c:1757      PUSH16 RP0
.org 0x1EB1
    LDI16 RP0,0x83EC ; untitled.c:1758      LDI16 RP0,c_6E6F746573
.org 0x1EB5
    LDXI R2,[RP3+2] ; untitled.c:1759      LDXI R2,[RP3+2]
.org 0x1EB8
    LDI R3,0x00 ; untitled.c:1760      LDI R3,0
.org 0x1EBB
    ADD16 RP0,RP1 ; untitled.c:1761      ADD16 RP0,RP1
.org 0x1EBD
    LDX R0,[RP0] ; untitled.c:1762      LDX R0,[RP0]
.org 0x1EBF
    LDI R1,0x00 ; untitled.c:1763      LDI R1,0
.org 0x1EC2
    LDI R1,0x00 ; untitled.c:1764      LDI R1,0
.org 0x1EC5
    POP16 RP1 ; untitled.c:1765      POP16 RP1
.org 0x1EC7
    STX [RP1],R0 ; untitled.c:1766      STX [RP1],R0
.org 0x1EC9
    LDI16 RP0,0xF211 ; untitled.c:1767      LDI16 RP0,0xF211
.org 0x1ECD
    PUSH16 RP0 ; untitled.c:1768      PUSH16 RP0
.org 0x1ECF
    LDI16 RP0,0x83EC ; untitled.c:1769      LDI16 RP0,c_6E6F746573
.org 0x1ED3
    PUSH16 RP0 ; untitled.c:1770      PUSH16 RP0
.org 0x1ED5
    LDXI R0,[RP3+2] ; untitled.c:1771      LDXI R0,[RP3+2]
.org 0x1ED8
    LDI R1,0x00 ; untitled.c:1772      LDI R1,0
.org 0x1EDB
    INC16 RP0 ; untitled.c:1773      INC16 RP0
.org 0x1EDD
    MOV16 RP1,RP0 ; untitled.c:1774      MOV16 RP1,RP0
.org 0x1EDF
    POP16 RP0 ; untitled.c:1775      POP16 RP0
.org 0x1EE1
    ADD16 RP0,RP1 ; untitled.c:1776      ADD16 RP0,RP1
.org 0x1EE3
    LDX R0,[RP0] ; untitled.c:1777      LDX R0,[RP0]
.org 0x1EE5
    LDI R1,0x00 ; untitled.c:1778      LDI R1,0
.org 0x1EE8
    LDI R1,0x00 ; untitled.c:1779      LDI R1,0
.org 0x1EEB
    POP16 RP1 ; untitled.c:1780      POP16 RP1
.org 0x1EED
    STX [RP1],R0 ; untitled.c:1781      STX [RP1],R0
.org 0x1EEF
    LDI16 RP0,0xF212 ; untitled.c:1782      LDI16 RP0,0xF212
.org 0x1EF3
    PUSH16 RP0 ; untitled.c:1783      PUSH16 RP0
.org 0x1EF5
    LDI16 RP0,0x83EC ; untitled.c:1784      LDI16 RP0,c_6E6F746573
.org 0x1EF9
    PUSH16 RP0 ; untitled.c:1785      PUSH16 RP0
.org 0x1EFB
    LDXI R0,[RP3+2] ; untitled.c:1786      LDXI R0,[RP3+2]
.org 0x1EFE
    LDI R1,0x00 ; untitled.c:1787      LDI R1,0
.org 0x1F01
    INC16 RP0 ; untitled.c:1788      INC16 RP0
.org 0x1F03
    INC16 RP0 ; untitled.c:1789      INC16 RP0
.org 0x1F05
    MOV16 RP1,RP0 ; untitled.c:1790      MOV16 RP1,RP0
.org 0x1F07
    POP16 RP0 ; untitled.c:1791      POP16 RP0
.org 0x1F09
    ADD16 RP0,RP1 ; untitled.c:1792      ADD16 RP0,RP1
.org 0x1F0B
    LDX R0,[RP0] ; untitled.c:1793      LDX R0,[RP0]
.org 0x1F0D
    LDI R1,0x00 ; untitled.c:1794      LDI R1,0
.org 0x1F10
    LDI R1,0x00 ; untitled.c:1795      LDI R1,0
.org 0x1F13
    POP16 RP1 ; untitled.c:1796      POP16 RP1
.org 0x1F15
    STX [RP1],R0 ; untitled.c:1797      STX [RP1],R0
.org 0x1F17
    LDI16 RP0,0xF213 ; untitled.c:1798      LDI16 RP0,0xF213
.org 0x1F1B
    PUSH16 RP0 ; untitled.c:1799      PUSH16 RP0
.org 0x1F1D
    LDI16 RP0,0x0003 ; untitled.c:1800      LDI16 RP0,0x0003
.org 0x1F21
    LDI R1,0x00 ; untitled.c:1801      LDI R1,0
.org 0x1F24
    POP16 RP1 ; untitled.c:1802      POP16 RP1
.org 0x1F26
    STX [RP1],R0 ; untitled.c:1803      STX [RP1],R0
.org 0x1F28
    LDI16 RP0,0x0000 ; untitled.c:1805      LDI16 RP0,0
.org 0x1F2C
    LDI16 RP1,0x000A ; untitled.c:1807      LDI16 RP1,10
.org 0x1F30
    ADD16 RP3,RP1 ; untitled.c:1808      ADD16 RP3,RP1
.org 0x1F32
    RET ; untitled.c:1809      RET
.org 0x1F33
    LDI16 RP1,0x000A ; untitled.c:1813      LDI16 RP1,10
.org 0x1F37
    SUB16 RP3,RP1 ; untitled.c:1814      SUB16 RP3,RP1
.org 0x1F39
    LDI16 RP1,0xA000 ; untitled.c:1815      LDI16 RP1,0xA000
.org 0x1F3D
    CMP16 RP3,RP1 ; untitled.c:1816      CMP16 RP3,RP1
.org 0x1F3F
    BHS +3 ; untitled.c:1817      BHS +3
.org 0x1F41
    JMP 0x301C ; untitled.c:1818      JMP __frame_fault
.org 0x1F44
    LD R0,[0x8458] ; untitled.c:1821      LD R0,[c_62656174]
.org 0x1F48
    LDI R1,0x00 ; untitled.c:1822      LDI R1,0
.org 0x1F4B
    OR R0,R1 ; untitled.c:1823      OR R0,R1
.org 0x1F4D
    BEQ +23 ; untitled.c:1824      BEQ L_181
.org 0x1F4F
    LD R0,[0x8458] ; untitled.c:1826      LD R0,[c_62656174]
.org 0x1F53
    LDI R1,0x00 ; untitled.c:1827      LDI R1,0
.org 0x1F56
    DEC16 RP0 ; untitled.c:1828      DEC16 RP0
.org 0x1F58
    LDI R1,0x00 ; untitled.c:1829      LDI R1,0
.org 0x1F5B
    ST [0x8458],R0 ; untitled.c:1830      ST [c_62656174+0],R0
.org 0x1F5F
    LDI16 RP0,0x0000 ; untitled.c:1831      LDI16 RP0,0
.org 0x1F63
    JMP 0x1FFD ; untitled.c:1832      JMP L_178
.org 0x1F66
    LDI16 RP0,0x0009 ; untitled.c:1836      LDI16 RP0,0x0009
.org 0x1F6A
    LDI R1,0x00 ; untitled.c:1837      LDI R1,0
.org 0x1F6D
    ST [0x8458],R0 ; untitled.c:1838      ST [c_62656174+0],R0
.org 0x1F71
    LDI16 RP0,0x0000 ; untitled.c:1840      LDI16 RP0,0x0000
.org 0x1F75
    LDI R1,0x00 ; untitled.c:1841      LDI R1,0
.org 0x1F78
    PUSH16 RP0 ; untitled.c:1842      PUSH16 RP0
.org 0x1F7A
    LDI16 RP0,0x841C ; untitled.c:1843      LDI16 RP0,c_6D656C6F6479
.org 0x1F7E
    LD R2,[0x8459] ; untitled.c:1844      LD R2,[c_6D757369635F696E646578]
.org 0x1F82
    LDI R3,0x00 ; untitled.c:1845      LDI R3,0
.org 0x1F85
    ADD16 RP0,RP1 ; untitled.c:1846      ADD16 RP0,RP1
.org 0x1F87
    LDX R0,[RP0] ; untitled.c:1847      LDX R0,[RP0]
.org 0x1F89
    LDI R1,0x00 ; untitled.c:1848      LDI R1,0
.org 0x1F8C
    LDI R1,0x00 ; untitled.c:1849      LDI R1,0
.org 0x1F8F
    PUSH16 RP0 ; untitled.c:1850      PUSH16 RP0
.org 0x1F91
    CALL 0x1E3A ; untitled.c:1851      CALL c_736F756E64
.org 0x1F94
    ADJSP +4 ; untitled.c:1852      ADJSP +4
.org 0x1F96
    LD R0,[0x8459] ; untitled.c:1854      LD R0,[c_6D757369635F696E646578]
.org 0x1F9A
    LDI R1,0x00 ; untitled.c:1855      LDI R1,0
.org 0x1F9D
    ANDI R0,0x01 ; untitled.c:1856      ANDI R0,1
.org 0x1FA0
    LDI R1,0x00 ; untitled.c:1857      LDI R1,0
.org 0x1FA3
    OR R0,R1 ; untitled.c:1858      OR R0,R1
.org 0x1FA5
    LDI16 RP0,0x0000 ; untitled.c:1859      LDI16 RP0,0
.org 0x1FA9
    BNE +2 ; untitled.c:1860      BNE +2
.org 0x1FAB
    INC16 RP0 ; untitled.c:1861      INC16 RP0
.org 0x1FAD
    OR R0,R1 ; untitled.c:1862      OR R0,R1
.org 0x1FAF
    BEQ +47 ; untitled.c:1863      BEQ L_184
.org 0x1FB1
    LDI16 RP0,0x0001 ; untitled.c:1865      LDI16 RP0,0x0001
.org 0x1FB5
    LDI R1,0x00 ; untitled.c:1866      LDI R1,0
.org 0x1FB8
    PUSH16 RP0 ; untitled.c:1867      PUSH16 RP0
.org 0x1FBA
    LDI16 RP0,0x843C ; untitled.c:1868      LDI16 RP0,c_62617373
.org 0x1FBE
    PUSH16 RP0 ; untitled.c:1869      PUSH16 RP0
.org 0x1FC0
    LD R0,[0x8459] ; untitled.c:1870      LD R0,[c_6D757369635F696E646578]
.org 0x1FC4
    LDI R1,0x00 ; untitled.c:1871      LDI R1,0
.org 0x1FC7
    SAR R1 ; untitled.c:1872      SAR R1
.org 0x1FC9
    RCR R0 ; untitled.c:1873      RCR R0
.org 0x1FCB
    MOV16 RP1,RP0 ; untitled.c:1874      MOV16 RP1,RP0
.org 0x1FCD
    POP16 RP0 ; untitled.c:1875      POP16 RP0
.org 0x1FCF
    ADD16 RP0,RP1 ; untitled.c:1876      ADD16 RP0,RP1
.org 0x1FD1
    LDX R0,[RP0] ; untitled.c:1877      LDX R0,[RP0]
.org 0x1FD3
    LDI R1,0x00 ; untitled.c:1878      LDI R1,0
.org 0x1FD6
    LDI R1,0x00 ; untitled.c:1879      LDI R1,0
.org 0x1FD9
    PUSH16 RP0 ; untitled.c:1880      PUSH16 RP0
.org 0x1FDB
    CALL 0x1E3A ; untitled.c:1881      CALL c_736F756E64
.org 0x1FDE
    ADJSP +4 ; untitled.c:1882      ADJSP +4
.org 0x1FE0
    LD R0,[0x8459] ; untitled.c:1885      LD R0,[c_6D757369635F696E646578]
.org 0x1FE4
    LDI R1,0x00 ; untitled.c:1886      LDI R1,0
.org 0x1FE7
    INC16 RP0 ; untitled.c:1887      INC16 RP0
.org 0x1FE9
    ANDI R0,0x1F ; untitled.c:1888      ANDI R0,31
.org 0x1FEC
    LDI R1,0x00 ; untitled.c:1889      LDI R1,0
.org 0x1FEF
    LDI R1,0x00 ; untitled.c:1890      LDI R1,0
.org 0x1FF2
    LDI R1,0x00 ; untitled.c:1891      LDI R1,0
.org 0x1FF5
    ST [0x8459],R0 ; untitled.c:1892      ST [c_6D757369635F696E646578+0],R0
.org 0x1FF9
    LDI16 RP0,0x0000 ; untitled.c:1894      LDI16 RP0,0
.org 0x1FFD
    LDI16 RP1,0x000A ; untitled.c:1896      LDI16 RP1,10
.org 0x2001
    ADD16 RP3,RP1 ; untitled.c:1897      ADD16 RP3,RP1
.org 0x2003
    RET ; untitled.c:1898      RET
.org 0x2004
    LDI16 RP1,0x0008 ; untitled.c:1902      LDI16 RP1,8
.org 0x2008
    SUB16 RP3,RP1 ; untitled.c:1903      SUB16 RP3,RP1
.org 0x200A
    LDI16 RP1,0xA000 ; untitled.c:1904      LDI16 RP1,0xA000
.org 0x200E
    CMP16 RP3,RP1 ; untitled.c:1905      CMP16 RP3,RP1
.org 0x2010
    BHS +3 ; untitled.c:1906      BHS +3
.org 0x2012
    JMP 0x301C ; untitled.c:1907      JMP __frame_fault
.org 0x2015
    LDI16 RP0,0x0018 ; untitled.c:1910      LDI16 RP0,0x0018
.org 0x2019
    ST16 [0x845A],RP0 ; untitled.c:1911      ST16 [c_7078+0],RP0
.org 0x201D
    LDI16 RP0,0x00C0 ; untitled.c:1912      LDI16 RP0,0x00C0
.org 0x2021
    ST16 [0x845C],RP0 ; untitled.c:1913      ST16 [c_7079+0],RP0
.org 0x2025
    LDI16 RP0,0x0000 ; untitled.c:1914      LDI16 RP0,0x0000
.org 0x2029
    ST16 [0x845E],RP0 ; untitled.c:1915      ST16 [c_7679+0],RP0
.org 0x202D
    LDI16 RP0,0x0000 ; untitled.c:1916      LDI16 RP0,0x0000
.org 0x2031
    ST16 [0x8460],RP0 ; untitled.c:1917      ST16 [c_63616D657261+0],RP0
.org 0x2035
    LDI16 RP0,0x0001 ; untitled.c:1918      LDI16 RP0,0x0001
.org 0x2039
    LDI R1,0x00 ; untitled.c:1919      LDI R1,0
.org 0x203C
    ST [0x8451],R0 ; untitled.c:1920      ST [c_67726F756E646564+0],R0
.org 0x2040
    LDI16 RP0,0x003C ; untitled.c:1921      LDI16 RP0,0x003C
.org 0x2044
    LDI R1,0x00 ; untitled.c:1922      LDI R1,0
.org 0x2047
    ST [0x8452],R0 ; untitled.c:1923      ST [c_696E76756C6E657261626C65+0],R0
.org 0x204B
    LDI16 RP0,0x0000 ; untitled.c:1925      LDI16 RP0,0
.org 0x204F
    LDI16 RP1,0x0008 ; untitled.c:1927      LDI16 RP1,8
.org 0x2053
    ADD16 RP3,RP1 ; untitled.c:1928      ADD16 RP3,RP1
.org 0x2055
    RET ; untitled.c:1929      RET
.org 0x2056
    LDI16 RP1,0x0008 ; untitled.c:1933      LDI16 RP1,8
.org 0x205A
    SUB16 RP3,RP1 ; untitled.c:1934      SUB16 RP3,RP1
.org 0x205C
    LDI16 RP1,0xA000 ; untitled.c:1935      LDI16 RP1,0xA000
.org 0x2060
    CMP16 RP3,RP1 ; untitled.c:1936      CMP16 RP3,RP1
.org 0x2062
    BHS +3 ; untitled.c:1937      BHS +3
.org 0x2064
    JMP 0x301C ; untitled.c:1938      JMP __frame_fault
.org 0x2067
    LDI16 RP0,0x0000 ; untitled.c:1941      LDI16 RP0,0x0000
.org 0x206B
    LDI R1,0x00 ; untitled.c:1942      LDI R1,0
.org 0x206E
    ST [0x8450],R0 ; untitled.c:1943      ST [c_636F6C6C6563746564+0],R0
.org 0x2072
    LDI16 RP0,0x0000 ; untitled.c:1944      LDI16 RP0,0x0000
.org 0x2076
    LDI R1,0x00 ; untitled.c:1945      LDI R1,0
.org 0x2079
    ST [0x844F],R0 ; untitled.c:1946      ST [c_6372797374616C73+0],R0
.org 0x207D
    CALL 0x2004 ; untitled.c:1947      CALL c_7265737061776E
.org 0x2080
    LDI16 RP0,0x00E8 ; untitled.c:1949      LDI16 RP0,0x00E8
.org 0x2084
    ST16 [0x8462],RP0 ; untitled.c:1950      ST16 [c_656E656D7931+0],RP0
.org 0x2088
    LDI16 RP0,0x01A0 ; untitled.c:1951      LDI16 RP0,0x01A0
.org 0x208C
    ST16 [0x8464],RP0 ; untitled.c:1952      ST16 [c_656E656D7932+0],RP0
.org 0x2090
    LDI16 RP0,0x0001 ; untitled.c:1953      LDI16 RP0,0x0001
.org 0x2094
    ST16 [0x8466],RP0 ; untitled.c:1954      ST16 [c_64697231+0],RP0
.org 0x2098
    LDI16 RP0,0xFFFF ; untitled.c:1955      LDI16 RP0,0xFFFF
.org 0x209C
    ST16 [0x8468],RP0 ; untitled.c:1956      ST16 [c_64697232+0],RP0
.org 0x20A0
    CALL 0x19B0 ; untitled.c:1958      CALL c_647261775F776F726C64
.org 0x20A3
    CALL 0x14DC ; untitled.c:1959      CALL c_636C6561725F73707269746573
.org 0x20A6
    LDI16 RP0,0x0000 ; untitled.c:1961      LDI16 RP0,0
.org 0x20AA
    LDI16 RP1,0x0008 ; untitled.c:1963      LDI16 RP1,8
.org 0x20AE
    ADD16 RP3,RP1 ; untitled.c:1964      ADD16 RP3,RP1
.org 0x20B0
    RET ; untitled.c:1965      RET
.org 0x20B1
    LDI16 RP1,0x0012 ; untitled.c:1969      LDI16 RP1,18
.org 0x20B5
    SUB16 RP3,RP1 ; untitled.c:1970      SUB16 RP3,RP1
.org 0x20B7
    LDI16 RP1,0xA000 ; untitled.c:1971      LDI16 RP1,0xA000
.org 0x20BB
    CMP16 RP3,RP1 ; untitled.c:1972      CMP16 RP3,RP1
.org 0x20BD
    BHS +3 ; untitled.c:1973      BHS +3
.org 0x20BF
    JMP 0x301C ; untitled.c:1974      JMP __frame_fault
.org 0x20C2
    LDI16 RP0,0x0000 ; untitled.c:1977      LDI16 RP0,0x0000
.org 0x20C6
    LDI R1,0x00 ; untitled.c:1978      LDI R1,0
.org 0x20C9
    ST [0x844C],R0 ; untitled.c:1979      ST [c_7374617465+0],R0
.org 0x20CD
    LDI16 RP0,0x0000 ; untitled.c:1980      LDI16 RP0,0x0000
.org 0x20D1
    LDI R1,0x00 ; untitled.c:1981      LDI R1,0
.org 0x20D4
    ST [0x844D],R0 ; untitled.c:1982      ST [c_6C6576656C+0],R0
.org 0x20D8
    CALL 0x19B0 ; untitled.c:1983      CALL c_647261775F776F726C64
.org 0x20DB
    CALL 0x14DC ; untitled.c:1984      CALL c_636C6561725F73707269746573
.org 0x20DE
    LDI16 RP0,0x000E ; untitled.c:1986      LDI16 RP0,0x000E
.org 0x20E2
    LDI R1,0x00 ; untitled.c:1987      LDI R1,0
.org 0x20E5
    PUSH16 RP0 ; untitled.c:1988      PUSH16 RP0
.org 0x20E7
    LDI16 RP0,0x0007 ; untitled.c:1989      LDI16 RP0,0x0007
.org 0x20EB
    LDI R1,0x00 ; untitled.c:1990      LDI R1,0
.org 0x20EE
    PUSH16 RP0 ; untitled.c:1991      PUSH16 RP0
.org 0x20F0
    LDI16 RP0,0x301F ; untitled.c:1992      LDI16 RP0,str_0
.org 0x20F4
    PUSH16 RP0 ; untitled.c:1993      PUSH16 RP0
.org 0x20F6
    CALL 0x132D ; untitled.c:1994      CALL c_746578745F6174
.org 0x20F9
    ADJSP +6 ; untitled.c:1995      ADJSP +6
.org 0x20FB
    LDI16 RP0,0x000C ; untitled.c:1997      LDI16 RP0,0x000C
.org 0x20FF
    LDI R1,0x00 ; untitled.c:1998      LDI R1,0
.org 0x2102
    PUSH16 RP0 ; untitled.c:1999      PUSH16 RP0
.org 0x2104
    LDI16 RP0,0x000A ; untitled.c:2000      LDI16 RP0,0x000A
.org 0x2108
    LDI R1,0x00 ; untitled.c:2001      LDI R1,0
.org 0x210B
    PUSH16 RP0 ; untitled.c:2002      PUSH16 RP0
.org 0x210D
    LDI16 RP0,0x302B ; untitled.c:2003      LDI16 RP0,str_1
.org 0x2111
    PUSH16 RP0 ; untitled.c:2004      PUSH16 RP0
.org 0x2113
    CALL 0x132D ; untitled.c:2005      CALL c_746578745F6174
.org 0x2116
    ADJSP +6 ; untitled.c:2006      ADJSP +6
.org 0x2118
    LDI16 RP0,0x0009 ; untitled.c:2008      LDI16 RP0,0x0009
.org 0x211C
    LDI R1,0x00 ; untitled.c:2009      LDI R1,0
.org 0x211F
    PUSH16 RP0 ; untitled.c:2010      PUSH16 RP0
.org 0x2121
    LDI16 RP0,0x000C ; untitled.c:2011      LDI16 RP0,0x000C
.org 0x2125
    LDI R1,0x00 ; untitled.c:2012      LDI R1,0
.org 0x2128
    PUSH16 RP0 ; untitled.c:2013      PUSH16 RP0
.org 0x212A
    LDI16 RP0,0x303B ; untitled.c:2014      LDI16 RP0,str_2
.org 0x212E
    PUSH16 RP0 ; untitled.c:2015      PUSH16 RP0
.org 0x2130
    CALL 0x132D ; untitled.c:2016      CALL c_746578745F6174
.org 0x2133
    ADJSP +6 ; untitled.c:2017      ADJSP +6
.org 0x2135
    LDI16 RP0,0x0008 ; untitled.c:2019      LDI16 RP0,0x0008
.org 0x2139
    LDI R1,0x00 ; untitled.c:2020      LDI R1,0
.org 0x213C
    PUSH16 RP0 ; untitled.c:2021      PUSH16 RP0
.org 0x213E
    LDI16 RP0,0x000E ; untitled.c:2022      LDI16 RP0,0x000E
.org 0x2142
    LDI R1,0x00 ; untitled.c:2023      LDI R1,0
.org 0x2145
    PUSH16 RP0 ; untitled.c:2024      PUSH16 RP0
.org 0x2147
    LDI16 RP0,0x304F ; untitled.c:2025      LDI16 RP0,str_3
.org 0x214B
    PUSH16 RP0 ; untitled.c:2026      PUSH16 RP0
.org 0x214D
    CALL 0x132D ; untitled.c:2027      CALL c_746578745F6174
.org 0x2150
    ADJSP +6 ; untitled.c:2028      ADJSP +6
.org 0x2152
    LDI16 RP0,0x000C ; untitled.c:2030      LDI16 RP0,0x000C
.org 0x2156
    LDI R1,0x00 ; untitled.c:2031      LDI R1,0
.org 0x2159
    PUSH16 RP0 ; untitled.c:2032      PUSH16 RP0
.org 0x215B
    LDI16 RP0,0x0011 ; untitled.c:2033      LDI16 RP0,0x0011
.org 0x215F
    LDI R1,0x00 ; untitled.c:2034      LDI R1,0
.org 0x2162
    PUSH16 RP0 ; untitled.c:2035      PUSH16 RP0
.org 0x2164
    LDI16 RP0,0x3067 ; untitled.c:2036      LDI16 RP0,str_4
.org 0x2168
    PUSH16 RP0 ; untitled.c:2037      PUSH16 RP0
.org 0x216A
    CALL 0x132D ; untitled.c:2038      CALL c_746578745F6174
.org 0x216D
    ADJSP +6 ; untitled.c:2039      ADJSP +6
.org 0x216F
    LDI16 RP0,0x0000 ; untitled.c:2041      LDI16 RP0,0x0000
.org 0x2173
    LDI R1,0x00 ; untitled.c:2042      LDI R1,0
.org 0x2176
    PUSH16 RP0 ; untitled.c:2043      PUSH16 RP0
.org 0x2178
    LDI16 RP0,0x0098 ; untitled.c:2044      LDI16 RP0,0x0098
.org 0x217C
    PUSH16 RP0 ; untitled.c:2045      PUSH16 RP0
.org 0x217E
    LDI16 RP0,0x0090 ; untitled.c:2046      LDI16 RP0,0x0090
.org 0x2182
    PUSH16 RP0 ; untitled.c:2047      PUSH16 RP0
.org 0x2184
    LDI16 RP0,0x0008 ; untitled.c:2048      LDI16 RP0,0x0008
.org 0x2188
    LDI R1,0x00 ; untitled.c:2049      LDI R1,0
.org 0x218B
    PUSH16 RP0 ; untitled.c:2050      PUSH16 RP0
.org 0x218D
    LDI16 RP0,0x0003 ; untitled.c:2051      LDI16 RP0,0x0003
.org 0x2191
    LDI R1,0x00 ; untitled.c:2052      LDI R1,0
.org 0x2194
    PUSH16 RP0 ; untitled.c:2053      PUSH16 RP0
.org 0x2196
    LDI16 RP0,0x0000 ; untitled.c:2054      LDI16 RP0,0x0000
.org 0x219A
    LDI R1,0x00 ; untitled.c:2055      LDI R1,0
.org 0x219D
    PUSH16 RP0 ; untitled.c:2056      PUSH16 RP0
.org 0x219F
    CALL 0x13D7 ; untitled.c:2057      CALL c_737072697465
.org 0x21A2
    ADJSP +12 ; untitled.c:2058      ADJSP +12
.org 0x21A4
    LDI16 RP0,0x0000 ; untitled.c:2060      LDI16 RP0,0
.org 0x21A8
    LDI16 RP1,0x0012 ; untitled.c:2062      LDI16 RP1,18
.org 0x21AC
    ADD16 RP3,RP1 ; untitled.c:2063      ADD16 RP3,RP1
.org 0x21AE
    RET ; untitled.c:2064      RET
.org 0x21AF
    LDI16 RP1,0x0008 ; untitled.c:2068      LDI16 RP1,8
.org 0x21B3
    SUB16 RP3,RP1 ; untitled.c:2069      SUB16 RP3,RP1
.org 0x21B5
    LDI16 RP1,0xA000 ; untitled.c:2070      LDI16 RP1,0xA000
.org 0x21B9
    CMP16 RP3,RP1 ; untitled.c:2071      CMP16 RP3,RP1
.org 0x21BB
    BHS +3 ; untitled.c:2072      BHS +3
.org 0x21BD
    JMP 0x301C ; untitled.c:2073      JMP __frame_fault
.org 0x21C0
    LDI16 RP0,0x0000 ; untitled.c:2076      LDI16 RP0,0x0000
.org 0x21C4
    LDI R1,0x00 ; untitled.c:2077      LDI R1,0
.org 0x21C7
    ST [0x844D],R0 ; untitled.c:2078      ST [c_6C6576656C+0],R0
.org 0x21CB
    LDI16 RP0,0x0003 ; untitled.c:2079      LDI16 RP0,0x0003
.org 0x21CF
    LDI R1,0x00 ; untitled.c:2080      LDI R1,0
.org 0x21D2
    ST [0x844E],R0 ; untitled.c:2081      ST [c_6C69766573+0],R0
.org 0x21D6
    LDI16 RP0,0x0001 ; untitled.c:2082      LDI16 RP0,0x0001
.org 0x21DA
    LDI R1,0x00 ; untitled.c:2083      LDI R1,0
.org 0x21DD
    ST [0x844C],R0 ; untitled.c:2084      ST [c_7374617465+0],R0
.org 0x21E1
    CALL 0x2056 ; untitled.c:2085      CALL c_73657475705F6C6576656C
.org 0x21E4
    LDI16 RP0,0x0000 ; untitled.c:2087      LDI16 RP0,0
.org 0x21E8
    LDI16 RP1,0x0008 ; untitled.c:2089      LDI16 RP1,8
.org 0x21EC
    ADD16 RP3,RP1 ; untitled.c:2090      ADD16 RP3,RP1
.org 0x21EE
    RET ; untitled.c:2091      RET
.org 0x21EF
    LDI16 RP1,0x000C ; untitled.c:2095      LDI16 RP1,12
.org 0x21F3
    SUB16 RP3,RP1 ; untitled.c:2096      SUB16 RP3,RP1
.org 0x21F5
    LDI16 RP1,0xA000 ; untitled.c:2097      LDI16 RP1,0xA000
.org 0x21F9
    CMP16 RP3,RP1 ; untitled.c:2098      CMP16 RP3,RP1
.org 0x21FB
    BHS +3 ; untitled.c:2099      BHS +3
.org 0x21FD
    JMP 0x301C ; untitled.c:2100      JMP __frame_fault
.org 0x2200
    LDS16 RP0,[SP+2] ; untitled.c:2101      LDS16 RP0,[SP+2]
.org 0x2203
    STXI [RP3+0],R0 ; untitled.c:2102      STXI [RP3+0],R0
.org 0x2206
    LDXI R0,[RP3+0] ; untitled.c:2105      LDXI R0,[RP3+0]
.org 0x2209
    LDI R1,0x00 ; untitled.c:2106      LDI R1,0
.org 0x220C
    OR R0,R1 ; untitled.c:2107      OR R0,R1
.org 0x220E
    BEQ +6 ; untitled.c:2108      BEQ L_201
.org 0x2210
    LDI16 RP0,0x0002 ; untitled.c:2110      LDI16 RP0,0x0002
.org 0x2214
    JR +4 ; untitled.c:2111      JR L_202
.org 0x2216
    LDI16 RP0,0x0003 ; untitled.c:2113      LDI16 RP0,0x0003
.org 0x221A
    LDI R1,0x00 ; untitled.c:2115      LDI R1,0
.org 0x221D
    ST [0x844C],R0 ; untitled.c:2116      ST [c_7374617465+0],R0
.org 0x2221
    LDI16 RP0,0xF108 ; untitled.c:2117      LDI16 RP0,0xF108
.org 0x2225
    PUSH16 RP0 ; untitled.c:2118      PUSH16 RP0
.org 0x2227
    LDI16 RP0,0x0000 ; untitled.c:2119      LDI16 RP0,0x0000
.org 0x222B
    LDI R1,0x00 ; untitled.c:2120      LDI R1,0
.org 0x222E
    POP16 RP1 ; untitled.c:2121      POP16 RP1
.org 0x2230
    STX [RP1],R0 ; untitled.c:2122      STX [RP1],R0
.org 0x2232
    LDI16 RP0,0xF109 ; untitled.c:2123      LDI16 RP0,0xF109
.org 0x2236
    PUSH16 RP0 ; untitled.c:2124      PUSH16 RP0
.org 0x2238
    LDI16 RP0,0x0000 ; untitled.c:2125      LDI16 RP0,0x0000
.org 0x223C
    LDI R1,0x00 ; untitled.c:2126      LDI R1,0
.org 0x223F
    POP16 RP1 ; untitled.c:2127      POP16 RP1
.org 0x2241
    STX [RP1],R0 ; untitled.c:2128      STX [RP1],R0
.org 0x2243
    CALL 0x14DC ; untitled.c:2130      CALL c_636C6561725F73707269746573
.org 0x2246
    CALL 0x19B0 ; untitled.c:2131      CALL c_647261775F776F726C64
.org 0x2249
    LDXI R0,[RP3+0] ; untitled.c:2133      LDXI R0,[RP3+0]
.org 0x224C
    LDI R1,0x00 ; untitled.c:2134      LDI R1,0
.org 0x224F
    OR R0,R1 ; untitled.c:2135      OR R0,R1
.org 0x2251
    BEQ +31 ; untitled.c:2136      BEQ L_203
.org 0x2253
    LDI16 RP0,0x000A ; untitled.c:2138      LDI16 RP0,0x000A
.org 0x2257
    LDI R1,0x00 ; untitled.c:2139      LDI R1,0
.org 0x225A
    PUSH16 RP0 ; untitled.c:2140      PUSH16 RP0
.org 0x225C
    LDI16 RP0,0x0009 ; untitled.c:2141      LDI16 RP0,0x0009
.org 0x2260
    LDI R1,0x00 ; untitled.c:2142      LDI R1,0
.org 0x2263
    PUSH16 RP0 ; untitled.c:2143      PUSH16 RP0
.org 0x2265
    LDI16 RP0,0x3073 ; untitled.c:2144      LDI16 RP0,str_5
.org 0x2269
    PUSH16 RP0 ; untitled.c:2145      PUSH16 RP0
.org 0x226B
    CALL 0x132D ; untitled.c:2146      CALL c_746578745F6174
.org 0x226E
    ADJSP +6 ; untitled.c:2147      ADJSP +6
.org 0x2270
    JR +29 ; untitled.c:2148      JR L_204
.org 0x2272
    LDI16 RP0,0x000F ; untitled.c:2151      LDI16 RP0,0x000F
.org 0x2276
    LDI R1,0x00 ; untitled.c:2152      LDI R1,0
.org 0x2279
    PUSH16 RP0 ; untitled.c:2153      PUSH16 RP0
.org 0x227B
    LDI16 RP0,0x0009 ; untitled.c:2154      LDI16 RP0,0x0009
.org 0x227F
    LDI R1,0x00 ; untitled.c:2155      LDI R1,0
.org 0x2282
    PUSH16 RP0 ; untitled.c:2156      PUSH16 RP0
.org 0x2284
    LDI16 RP0,0x3083 ; untitled.c:2157      LDI16 RP0,str_6
.org 0x2288
    PUSH16 RP0 ; untitled.c:2158      PUSH16 RP0
.org 0x228A
    CALL 0x132D ; untitled.c:2159      CALL c_746578745F6174
.org 0x228D
    ADJSP +6 ; untitled.c:2160      ADJSP +6
.org 0x228F
    LDI16 RP0,0x000A ; untitled.c:2163      LDI16 RP0,0x000A
.org 0x2293
    LDI R1,0x00 ; untitled.c:2164      LDI R1,0
.org 0x2296
    PUSH16 RP0 ; untitled.c:2165      PUSH16 RP0
.org 0x2298
    LDI16 RP0,0x000D ; untitled.c:2166      LDI16 RP0,0x000D
.org 0x229C
    LDI R1,0x00 ; untitled.c:2167      LDI R1,0
.org 0x229F
    PUSH16 RP0 ; untitled.c:2168      PUSH16 RP0
.org 0x22A1
    LDI16 RP0,0x308D ; untitled.c:2169      LDI16 RP0,str_7
.org 0x22A5
    PUSH16 RP0 ; untitled.c:2170      PUSH16 RP0
.org 0x22A7
    CALL 0x132D ; untitled.c:2171      CALL c_746578745F6174
.org 0x22AA
    ADJSP +6 ; untitled.c:2172      ADJSP +6
.org 0x22AC
    LDI16 RP0,0x0000 ; untitled.c:2174      LDI16 RP0,0
.org 0x22B0
    LDI16 RP1,0x000C ; untitled.c:2176      LDI16 RP1,12
.org 0x22B4
    ADD16 RP3,RP1 ; untitled.c:2177      ADD16 RP3,RP1
.org 0x22B6
    RET ; untitled.c:2178      RET
.org 0x22B7
    LDI16 RP1,0x000A ; untitled.c:2182      LDI16 RP1,10
.org 0x22BB
    SUB16 RP3,RP1 ; untitled.c:2183      SUB16 RP3,RP1
.org 0x22BD
    LDI16 RP1,0xA000 ; untitled.c:2184      LDI16 RP1,0xA000
.org 0x22C1
    CMP16 RP3,RP1 ; untitled.c:2185      CMP16 RP3,RP1
.org 0x22C3
    BHS +3 ; untitled.c:2186      BHS +3
.org 0x22C5
    JMP 0x301C ; untitled.c:2187      JMP __frame_fault
.org 0x22C8
    LD R0,[0x844E] ; untitled.c:2190      LD R0,[c_6C69766573]
.org 0x22CC
    LDI R1,0x00 ; untitled.c:2191      LDI R1,0
.org 0x22CF
    OR R0,R1 ; untitled.c:2192      OR R0,R1
.org 0x22D1
    LDI16 RP0,0x0000 ; untitled.c:2193      LDI16 RP0,0
.org 0x22D5
    BNE +2 ; untitled.c:2194      BNE +2
.org 0x22D7
    INC16 RP0 ; untitled.c:2195      INC16 RP0
.org 0x22D9
    OR R0,R1 ; untitled.c:2196      OR R0,R1
.org 0x22DB
    BEQ +6 ; untitled.c:2197      BEQ L_208
.org 0x22DD
    LDI16 RP0,0x0000 ; untitled.c:2199      LDI16 RP0,0
.org 0x22E1
    JR +87 ; untitled.c:2200      JR L_205
.org 0x22E3
    LD R0,[0x844E] ; untitled.c:2203      LD R0,[c_6C69766573]
.org 0x22E7
    LDI R1,0x00 ; untitled.c:2204      LDI R1,0
.org 0x22EA
    DEC16 RP0 ; untitled.c:2205      DEC16 RP0
.org 0x22EC
    LDI R1,0x00 ; untitled.c:2206      LDI R1,0
.org 0x22EF
    ST [0x844E],R0 ; untitled.c:2207      ST [c_6C69766573+0],R0
.org 0x22F3
    LDI16 RP0,0x0002 ; untitled.c:2208      LDI16 RP0,0x0002
.org 0x22F7
    LDI R1,0x00 ; untitled.c:2209      LDI R1,0
.org 0x22FA
    PUSH16 RP0 ; untitled.c:2210      PUSH16 RP0
.org 0x22FC
    LDI16 RP0,0x0001 ; untitled.c:2211      LDI16 RP0,0x0001
.org 0x2300
    LDI R1,0x00 ; untitled.c:2212      LDI R1,0
.org 0x2303
    PUSH16 RP0 ; untitled.c:2213      PUSH16 RP0
.org 0x2305
    CALL 0x1E3A ; untitled.c:2214      CALL c_736F756E64
.org 0x2308
    ADJSP +4 ; untitled.c:2215      ADJSP +4
.org 0x230A
    LD R0,[0x844E] ; untitled.c:2217      LD R0,[c_6C69766573]
.org 0x230E
    LDI R1,0x00 ; untitled.c:2218      LDI R1,0
.org 0x2311
    OR R0,R1 ; untitled.c:2219      OR R0,R1
.org 0x2313
    LDI16 RP0,0x0000 ; untitled.c:2220      LDI16 RP0,0
.org 0x2317
    BNE +2 ; untitled.c:2221      BNE +2
.org 0x2319
    INC16 RP0 ; untitled.c:2222      INC16 RP0
.org 0x231B
    OR R0,R1 ; untitled.c:2223      OR R0,R1
.org 0x231D
    BEQ +20 ; untitled.c:2224      BEQ L_210
.org 0x231F
    LDI16 RP0,0x0000 ; untitled.c:2226      LDI16 RP0,0x0000
.org 0x2323
    LDI R1,0x00 ; untitled.c:2227      LDI R1,0
.org 0x2326
    PUSH16 RP0 ; untitled.c:2228      PUSH16 RP0
.org 0x2328
    CALL 0x21EF ; untitled.c:2229      CALL c_656E645F67616D65
.org 0x232B
    ADJSP +2 ; untitled.c:2230      ADJSP +2
.org 0x232D
    LDI16 RP0,0x0000 ; untitled.c:2231      LDI16 RP0,0
.org 0x2331
    JR +7 ; untitled.c:2232      JR L_205
.org 0x2333
    CALL 0x2004 ; untitled.c:2236      CALL c_7265737061776E
.org 0x2336
    LDI16 RP0,0x0000 ; untitled.c:2238      LDI16 RP0,0
.org 0x233A
    LDI16 RP1,0x000A ; untitled.c:2240      LDI16 RP1,10
.org 0x233E
    ADD16 RP3,RP1 ; untitled.c:2241      ADD16 RP3,RP1
.org 0x2340
    RET ; untitled.c:2242      RET
.org 0x2341
    LDI16 RP1,0x0008 ; untitled.c:2246      LDI16 RP1,8
.org 0x2345
    SUB16 RP3,RP1 ; untitled.c:2247      SUB16 RP3,RP1
.org 0x2347
    LDI16 RP1,0xA000 ; untitled.c:2248      LDI16 RP1,0xA000
.org 0x234B
    CMP16 RP3,RP1 ; untitled.c:2249      CMP16 RP3,RP1
.org 0x234D
    BHS +3 ; untitled.c:2250      BHS +3
.org 0x234F
    JMP 0x301C ; untitled.c:2251      JMP __frame_fault
.org 0x2352
    LDS16 RP0,[SP+4] ; untitled.c:2252      LDS16 RP0,[SP+4]
.org 0x2355
    STXI16 [RP3+0],RP0 ; untitled.c:2253      STXI16 [RP3+0],RP0
.org 0x2358
    LDS16 RP0,[SP+2] ; untitled.c:2254      LDS16 RP0,[SP+2]
.org 0x235B
    STXI16 [RP3+2],RP0 ; untitled.c:2255      STXI16 [RP3+2],RP0
.org 0x235E
    LDXI16 RP0,[RP3+0] ; untitled.c:2257      LDXI16 RP0,[RP3+0]
.org 0x2361
    LDXI16 RP1,[RP3+2] ; untitled.c:2258      LDXI16 RP1,[RP3+2]
.org 0x2364
    CMP16 RP0,RP1 ; untitled.c:2259      CMP16 RP0,RP1
.org 0x2366
    BLE +10 ; untitled.c:2260      BLE L_216
.org 0x2368
    LDXI16 RP0,[RP3+0] ; untitled.c:2262      LDXI16 RP0,[RP3+0]
.org 0x236B
    LDXI16 RP1,[RP3+2] ; untitled.c:2263      LDXI16 RP1,[RP3+2]
.org 0x236E
    SUB16 RP0,RP1 ; untitled.c:2264      SUB16 RP0,RP1
.org 0x2370
    JR +14 ; untitled.c:2265      JR L_213
.org 0x2372
    LDXI16 RP0,[RP3+2] ; untitled.c:2267      LDXI16 RP0,[RP3+2]
.org 0x2375
    LDXI16 RP1,[RP3+0] ; untitled.c:2268      LDXI16 RP1,[RP3+0]
.org 0x2378
    SUB16 RP0,RP1 ; untitled.c:2269      SUB16 RP0,RP1
.org 0x237A
    JR +4 ; untitled.c:2270      JR L_213
.org 0x237C
    LDI16 RP0,0x0000 ; untitled.c:2272      LDI16 RP0,0
.org 0x2380
    LDI16 RP1,0x0008 ; untitled.c:2274      LDI16 RP1,8
.org 0x2384
    ADD16 RP3,RP1 ; untitled.c:2275      ADD16 RP3,RP1
.org 0x2386
    RET ; untitled.c:2276      RET
.org 0x2387
    LDI16 RP1,0x000F ; untitled.c:2280      LDI16 RP1,15
.org 0x238B
    SUB16 RP3,RP1 ; untitled.c:2281      SUB16 RP3,RP1
.org 0x238D
    LDI16 RP1,0xA000 ; untitled.c:2282      LDI16 RP1,0xA000
.org 0x2391
    CMP16 RP3,RP1 ; untitled.c:2283      CMP16 RP3,RP1
.org 0x2393
    BHS +3 ; untitled.c:2284      BHS +3
.org 0x2395
    JMP 0x301C ; untitled.c:2285      JMP __frame_fault
.org 0x2398
    LDS16 RP0,[SP+4] ; untitled.c:2286      LDS16 RP0,[SP+4]
.org 0x239B
    STXI [RP3+0],R0 ; untitled.c:2287      STXI [RP3+0],R0
.org 0x239E
    LDS16 RP0,[SP+2] ; untitled.c:2288      LDS16 RP0,[SP+2]
.org 0x23A1
    STXI [RP3+1],R0 ; untitled.c:2289      STXI [RP3+1],R0
.org 0x23A4
    LD R0,[0x8452] ; untitled.c:2300      LD R0,[c_696E76756C6E657261626C65]
.org 0x23A8
    LDI R1,0x00 ; untitled.c:2301      LDI R1,0
.org 0x23AB
    OR R0,R1 ; untitled.c:2302      OR R0,R1
.org 0x23AD
    BEQ +16 ; untitled.c:2303      BEQ L_229
.org 0x23AF
    LD R0,[0x8452] ; untitled.c:2305      LD R0,[c_696E76756C6E657261626C65]
.org 0x23B3
    LDI R1,0x00 ; untitled.c:2306      LDI R1,0
.org 0x23B6
    DEC16 RP0 ; untitled.c:2307      DEC16 RP0
.org 0x23B8
    LDI R1,0x00 ; untitled.c:2308      LDI R1,0
.org 0x23BB
    ST [0x8452],R0 ; untitled.c:2309      ST [c_696E76756C6E657261626C65+0],R0
.org 0x23BF
    LDXI R0,[RP3+0] ; untitled.c:2312      LDXI R0,[RP3+0]
.org 0x23C2
    LDI R1,0x00 ; untitled.c:2313      LDI R1,0
.org 0x23C5
    ANDI R0,0x40 ; untitled.c:2314      ANDI R0,64
.org 0x23C8
    LDI R1,0x00 ; untitled.c:2315      LDI R1,0
.org 0x23CB
    OR R0,R1 ; untitled.c:2316      OR R0,R1
.org 0x23CD
    BEQ +63 ; untitled.c:2317      BEQ L_231
.org 0x23CF
    LD16 RP0,[0x845A] ; untitled.c:2319      LD16 RP0,[c_7078]
.org 0x23D3
    LDI16 RP1,0x0002 ; untitled.c:2320      LDI16 RP1,0x0002
.org 0x23D7
    CMP16 RP0,RP1 ; untitled.c:2321      CMP16 RP0,RP1
.org 0x23D9
    BLE +16 ; untitled.c:2322      BLE L_234
.org 0x23DB
    LD16 RP0,[0x845A] ; untitled.c:2324      LD16 RP0,[c_7078]
.org 0x23DF
    LDI16 RP1,0x0003 ; untitled.c:2325      LDI16 RP1,0x0003
.org 0x23E3
    SUB16 RP0,RP1 ; untitled.c:2326      SUB16 RP0,RP1
.org 0x23E5
    ST16 [0x845A],RP0 ; untitled.c:2327      ST16 [c_7078+0],RP0
.org 0x23E9
    JR +8 ; untitled.c:2328      JR L_235
.org 0x23EB
    LDI16 RP0,0x0000 ; untitled.c:2330      LDI16 RP0,0x0000
.org 0x23EF
    ST16 [0x845A],RP0 ; untitled.c:2331      ST16 [c_7078+0],RP0
.org 0x23F3
    LDI16 RP0,0x0020 ; untitled.c:2333      LDI16 RP0,0x0020
.org 0x23F7
    LDI R1,0x00 ; untitled.c:2334      LDI R1,0
.org 0x23FA
    ST [0x8454],R0 ; untitled.c:2335      ST [c_66616365+0],R0
.org 0x23FE
    LD R0,[0x8453] ; untitled.c:2336      LD R0,[c_77616C6B]
.org 0x2402
    LDI R1,0x00 ; untitled.c:2337      LDI R1,0
.org 0x2405
    INC16 RP0 ; untitled.c:2338      INC16 RP0
.org 0x2407
    LDI R1,0x00 ; untitled.c:2339      LDI R1,0
.org 0x240A
    ST [0x8453],R0 ; untitled.c:2340      ST [c_77616C6B+0],R0
.org 0x240E
    LDXI R0,[RP3+0] ; untitled.c:2344      LDXI R0,[RP3+0]
.org 0x2411
    LDI R1,0x00 ; untitled.c:2345      LDI R1,0
.org 0x2414
    ANDI R0,0x80 ; untitled.c:2346      ANDI R0,128
.org 0x2417
    LDI R1,0x00 ; untitled.c:2347      LDI R1,0
.org 0x241A
    OR R0,R1 ; untitled.c:2348      OR R0,R1
.org 0x241C
    BEQ +53 ; untitled.c:2349      BEQ L_236
.org 0x241E
    LD16 RP0,[0x845A] ; untitled.c:2351      LD16 RP0,[c_7078]
.org 0x2422
    LDI16 RP1,0x01ED ; untitled.c:2352      LDI16 RP1,0x01ED
.org 0x2426
    CMP16 RP0,RP1 ; untitled.c:2353      CMP16 RP0,RP1
.org 0x2428
    BGE +14 ; untitled.c:2354      BGE L_239
.org 0x242A
    LD16 RP0,[0x845A] ; untitled.c:2356      LD16 RP0,[c_7078]
.org 0x242E
    LDI16 RP1,0x0003 ; untitled.c:2357      LDI16 RP1,0x0003
.org 0x2432
    ADD16 RP0,RP1 ; untitled.c:2358      ADD16 RP0,RP1
.org 0x2434
    ST16 [0x845A],RP0 ; untitled.c:2359      ST16 [c_7078+0],RP0
.org 0x2438
    LDI16 RP0,0x0000 ; untitled.c:2361      LDI16 RP0,0x0000
.org 0x243C
    LDI R1,0x00 ; untitled.c:2362      LDI R1,0
.org 0x243F
    ST [0x8454],R0 ; untitled.c:2363      ST [c_66616365+0],R0
.org 0x2443
    LD R0,[0x8453] ; untitled.c:2364      LD R0,[c_77616C6B]
.org 0x2447
    LDI R1,0x00 ; untitled.c:2365      LDI R1,0
.org 0x244A
    INC16 RP0 ; untitled.c:2366      INC16 RP0
.org 0x244C
    LDI R1,0x00 ; untitled.c:2367      LDI R1,0
.org 0x244F
    ST [0x8453],R0 ; untitled.c:2368      ST [c_77616C6B+0],R0
.org 0x2453
    LDXI R0,[RP3+1] ; untitled.c:2372      LDXI R0,[RP3+1]
.org 0x2456
    LDI R1,0x00 ; untitled.c:2373      LDI R1,0
.org 0x2459
    OR R0,R1 ; untitled.c:2374      OR R0,R1
.org 0x245B
    BEQ +29 ; untitled.c:2375      BEQ L_245
.org 0x245D
    LD R0,[0x8456] ; untitled.c:2377      LD R0,[c_70726576696F75735F6A756D70]
.org 0x2461
    LDI R1,0x00 ; untitled.c:2378      LDI R1,0
.org 0x2464
    OR R0,R1 ; untitled.c:2379      OR R0,R1
.org 0x2466
    LDI16 RP0,0x0000 ; untitled.c:2380      LDI16 RP0,0
.org 0x246A
    BNE +2 ; untitled.c:2381      BNE +2
.org 0x246C
    INC16 RP0 ; untitled.c:2382      INC16 RP0
.org 0x246E
    OR R0,R1 ; untitled.c:2383      OR R0,R1
.org 0x2470
    LDI16 RP0,0x0000 ; untitled.c:2384      LDI16 RP0,0
.org 0x2474
    BEQ +2 ; untitled.c:2385      BEQ +2
.org 0x2476
    INC16 RP0 ; untitled.c:2386      INC16 RP0
.org 0x2478
    JR +4 ; untitled.c:2387      JR L_246
.org 0x247A
    LDI16 RP0,0x0000 ; untitled.c:2389      LDI16 RP0,0
.org 0x247E
    OR R0,R1 ; untitled.c:2391      OR R0,R1
.org 0x2480
    BEQ +19 ; untitled.c:2392      BEQ L_243
.org 0x2482
    LD R0,[0x8451] ; untitled.c:2394      LD R0,[c_67726F756E646564]
.org 0x2486
    LDI R1,0x00 ; untitled.c:2395      LDI R1,0
.org 0x2489
    OR R0,R1 ; untitled.c:2396      OR R0,R1
.org 0x248B
    LDI16 RP0,0x0000 ; untitled.c:2397      LDI16 RP0,0
.org 0x248F
    BEQ +2 ; untitled.c:2398      BEQ +2
.org 0x2491
    INC16 RP0 ; untitled.c:2399      INC16 RP0
.org 0x2493
    JR +4 ; untitled.c:2400      JR L_244
.org 0x2495
    LDI16 RP0,0x0000 ; untitled.c:2402      LDI16 RP0,0
.org 0x2499
    OR R0,R1 ; untitled.c:2404      OR R0,R1
.org 0x249B
    BEQ +42 ; untitled.c:2405      BEQ L_241
.org 0x249D
    LDI16 RP0,0xFFF6 ; untitled.c:2407      LDI16 RP0,0xFFF6
.org 0x24A1
    ST16 [0x845E],RP0 ; untitled.c:2408      ST16 [c_7679+0],RP0
.org 0x24A5
    LDI16 RP0,0x0000 ; untitled.c:2409      LDI16 RP0,0x0000
.org 0x24A9
    LDI R1,0x00 ; untitled.c:2410      LDI R1,0
.org 0x24AC
    ST [0x8451],R0 ; untitled.c:2411      ST [c_67726F756E646564+0],R0
.org 0x24B0
    LDI16 RP0,0x0002 ; untitled.c:2412      LDI16 RP0,0x0002
.org 0x24B4
    LDI R1,0x00 ; untitled.c:2413      LDI R1,0
.org 0x24B7
    PUSH16 RP0 ; untitled.c:2414      PUSH16 RP0
.org 0x24B9
    LDI16 RP0,0x0006 ; untitled.c:2415      LDI16 RP0,0x0006
.org 0x24BD
    LDI R1,0x00 ; untitled.c:2416      LDI R1,0
.org 0x24C0
    PUSH16 RP0 ; untitled.c:2417      PUSH16 RP0
.org 0x24C2
    CALL 0x1E3A ; untitled.c:2418      CALL c_736F756E64
.org 0x24C5
    ADJSP +4 ; untitled.c:2419      ADJSP +4
.org 0x24C7
    LDXI R0,[RP3+1] ; untitled.c:2423      LDXI R0,[RP3+1]
.org 0x24CA
    LDI R1,0x00 ; untitled.c:2424      LDI R1,0
.org 0x24CD
    LDI R1,0x00 ; untitled.c:2425      LDI R1,0
.org 0x24D0
    ST [0x8456],R0 ; untitled.c:2426      ST [c_70726576696F75735F6A756D70+0],R0
.org 0x24D4
    LD16 RP0,[0x845C] ; untitled.c:2428      LD16 RP0,[c_7079]
.org 0x24D8
    LDI16 RP1,0x0010 ; untitled.c:2429      LDI16 RP1,0x0010
.org 0x24DC
    ADD16 RP0,RP1 ; untitled.c:2430      ADD16 RP0,RP1
.org 0x24DE
    STXI16 [RP3+2],RP0 ; untitled.c:2431      STXI16 [RP3+2],RP0
.org 0x24E1
    LD16 RP0,[0x845C] ; untitled.c:2432      LD16 RP0,[c_7079]
.org 0x24E5
    LD16 RP1,[0x845E] ; untitled.c:2433      LD16 RP1,[c_7679]
.org 0x24E9
    ADD16 RP0,RP1 ; untitled.c:2434      ADD16 RP0,RP1
.org 0x24EB
    ST16 [0x845C],RP0 ; untitled.c:2435      ST16 [c_7079+0],RP0
.org 0x24EF
    LD16 RP0,[0x845C] ; untitled.c:2436      LD16 RP0,[c_7079]
.org 0x24F3
    LDI16 RP1,0x0010 ; untitled.c:2437      LDI16 RP1,0x0010
.org 0x24F7
    ADD16 RP0,RP1 ; untitled.c:2438      ADD16 RP0,RP1
.org 0x24F9
    STXI16 [RP3+4],RP0 ; untitled.c:2439      STXI16 [RP3+4],RP0
.org 0x24FC
    LD16 RP0,[0x845A] ; untitled.c:2441      LD16 RP0,[c_7078]
.org 0x2500
    LDI16 RP1,0x0008 ; untitled.c:2442      LDI16 RP1,0x0008
.org 0x2504
    ADD16 RP0,RP1 ; untitled.c:2443      ADD16 RP0,RP1
.org 0x2506
    STXI16 [RP3+6],RP0 ; untitled.c:2444      STXI16 [RP3+6],RP0
.org 0x2509
    LDXI16 RP0,[RP3+6] ; untitled.c:2445      LDXI16 RP0,[RP3+6]
.org 0x250C
    SAR R1 ; untitled.c:2446      SAR R1
.org 0x250E
    RCR R0 ; untitled.c:2447      RCR R0
.org 0x2510
    SAR R1 ; untitled.c:2448      SAR R1
.org 0x2512
    RCR R0 ; untitled.c:2449      RCR R0
.org 0x2514
    SAR R1 ; untitled.c:2450      SAR R1
.org 0x2516
    RCR R0 ; untitled.c:2451      RCR R0
.org 0x2518
    LDI R1,0x00 ; untitled.c:2452      LDI R1,0
.org 0x251B
    LDI R1,0x00 ; untitled.c:2453      LDI R1,0
.org 0x251E
    STXI [RP3+8],R0 ; untitled.c:2454      STXI [RP3+8],R0
.org 0x2521
    LDI16 RP0,0x0000 ; untitled.c:2456      LDI16 RP0,0x0000
.org 0x2525
    LDI R1,0x00 ; untitled.c:2457      LDI R1,0
.org 0x2528
    ST [0x8451],R0 ; untitled.c:2458      ST [c_67726F756E646564+0],R0
.org 0x252C
    LD16 RP0,[0x845E] ; untitled.c:2460      LD16 RP0,[c_7679]
.org 0x2530
    LDI16 RP1,0x0000 ; untitled.c:2461      LDI16 RP1,0x0000
.org 0x2534
    CMP16 RP0,RP1 ; untitled.c:2462      CMP16 RP0,RP1
.org 0x2536
    BGE +3 ; untitled.c:2463      BGE +3
.org 0x2538
    JMP 0x262A ; untitled.c:2464      JMP L_248
.org 0x253B
    LDXI16 RP0,[RP3+2] ; untitled.c:2466      LDXI16 RP0,[RP3+2]
.org 0x253E
    LDI16 RP1,0x00B0 ; untitled.c:2467      LDI16 RP1,0x00B0
.org 0x2542
    CMP16 RP0,RP1 ; untitled.c:2468      CMP16 RP0,RP1
.org 0x2544
    BGT +31 ; untitled.c:2469      BGT L_255
.org 0x2546
    LDXI16 RP0,[RP3+4] ; untitled.c:2471      LDXI16 RP0,[RP3+4]
.org 0x2549
    LDI16 RP1,0x00B0 ; untitled.c:2472      LDI16 RP1,0x00B0
.org 0x254D
    CMP16 RP0,RP1 ; untitled.c:2473      CMP16 RP0,RP1
.org 0x254F
    LDI16 RP0,0x0001 ; untitled.c:2474      LDI16 RP0,1
.org 0x2553
    BGE +4 ; untitled.c:2475      BGE +4
.org 0x2555
    LDI16 RP0,0x0000 ; untitled.c:2476      LDI16 RP0,0
.org 0x2559
    OR R0,R1 ; untitled.c:2477      OR R0,R1
.org 0x255B
    LDI16 RP0,0x0000 ; untitled.c:2478      LDI16 RP0,0
.org 0x255F
    BEQ +2 ; untitled.c:2479      BEQ +2
.org 0x2561
    INC16 RP0 ; untitled.c:2480      INC16 RP0
.org 0x2563
    JR +4 ; untitled.c:2481      JR L_256
.org 0x2565
    LDI16 RP0,0x0000 ; untitled.c:2483      LDI16 RP0,0
.org 0x2569
    OR R0,R1 ; untitled.c:2485      OR R0,R1
.org 0x256B
    BEQ +28 ; untitled.c:2486      BEQ L_253
.org 0x256D
    LDXI R0,[RP3+8] ; untitled.c:2488      LDXI R0,[RP3+8]
.org 0x2570
    LDI R1,0x00 ; untitled.c:2489      LDI R1,0
.org 0x2573
    LDI R1,0x00 ; untitled.c:2490      LDI R1,0
.org 0x2576
    PUSH16 RP0 ; untitled.c:2491      PUSH16 RP0
.org 0x2578
    CALL 0x18A6 ; untitled.c:2492      CALL c_6C65646765
.org 0x257B
    ADJSP +2 ; untitled.c:2493      ADJSP +2
.org 0x257D
    OR R0,R1 ; untitled.c:2494      OR R0,R1
.org 0x257F
    LDI16 RP0,0x0000 ; untitled.c:2495      LDI16 RP0,0
.org 0x2583
    BEQ +2 ; untitled.c:2496      BEQ +2
.org 0x2585
    INC16 RP0 ; untitled.c:2497      INC16 RP0
.org 0x2587
    JR +4 ; untitled.c:2498      JR L_254
.org 0x2589
    LDI16 RP0,0x0000 ; untitled.c:2500      LDI16 RP0,0
.org 0x258D
    OR R0,R1 ; untitled.c:2502      OR R0,R1
.org 0x258F
    BEQ +30 ; untitled.c:2503      BEQ L_251
.org 0x2591
    LDI16 RP0,0x00A0 ; untitled.c:2506      LDI16 RP0,0x00A0
.org 0x2595
    ST16 [0x845C],RP0 ; untitled.c:2507      ST16 [c_7079+0],RP0
.org 0x2599
    LDI16 RP0,0x0000 ; untitled.c:2508      LDI16 RP0,0x0000
.org 0x259D
    ST16 [0x845E],RP0 ; untitled.c:2509      ST16 [c_7679+0],RP0
.org 0x25A1
    LDI16 RP0,0x0001 ; untitled.c:2510      LDI16 RP0,0x0001
.org 0x25A5
    LDI R1,0x00 ; untitled.c:2511      LDI R1,0
.org 0x25A8
    ST [0x8451],R0 ; untitled.c:2512      ST [c_67726F756E646564+0],R0
.org 0x25AC
    JMP 0x262A ; untitled.c:2514      JMP L_252
.org 0x25AF
    LDXI16 RP0,[RP3+2] ; untitled.c:2517      LDXI16 RP0,[RP3+2]
.org 0x25B2
    LDI16 RP1,0x00D0 ; untitled.c:2518      LDI16 RP1,0x00D0
.org 0x25B6
    CMP16 RP0,RP1 ; untitled.c:2519      CMP16 RP0,RP1
.org 0x25B8
    BGT +31 ; untitled.c:2520      BGT L_262
.org 0x25BA
    LDXI16 RP0,[RP3+4] ; untitled.c:2522      LDXI16 RP0,[RP3+4]
.org 0x25BD
    LDI16 RP1,0x00D0 ; untitled.c:2523      LDI16 RP1,0x00D0
.org 0x25C1
    CMP16 RP0,RP1 ; untitled.c:2524      CMP16 RP0,RP1
.org 0x25C3
    LDI16 RP0,0x0001 ; untitled.c:2525      LDI16 RP0,1
.org 0x25C7
    BGE +4 ; untitled.c:2526      BGE +4
.org 0x25C9
    LDI16 RP0,0x0000 ; untitled.c:2527      LDI16 RP0,0
.org 0x25CD
    OR R0,R1 ; untitled.c:2528      OR R0,R1
.org 0x25CF
    LDI16 RP0,0x0000 ; untitled.c:2529      LDI16 RP0,0
.org 0x25D3
    BEQ +2 ; untitled.c:2530      BEQ +2
.org 0x25D5
    INC16 RP0 ; untitled.c:2531      INC16 RP0
.org 0x25D7
    JR +4 ; untitled.c:2532      JR L_263
.org 0x25D9
    LDI16 RP0,0x0000 ; untitled.c:2534      LDI16 RP0,0
.org 0x25DD
    OR R0,R1 ; untitled.c:2536      OR R0,R1
.org 0x25DF
    BEQ +38 ; untitled.c:2537      BEQ L_260
.org 0x25E1
    LDXI R0,[RP3+8] ; untitled.c:2539      LDXI R0,[RP3+8]
.org 0x25E4
    LDI R1,0x00 ; untitled.c:2540      LDI R1,0
.org 0x25E7
    LDI R1,0x00 ; untitled.c:2541      LDI R1,0
.org 0x25EA
    PUSH16 RP0 ; untitled.c:2542      PUSH16 RP0
.org 0x25EC
    CALL 0x179C ; untitled.c:2543      CALL c_686F6C65
.org 0x25EF
    ADJSP +2 ; untitled.c:2544      ADJSP +2
.org 0x25F1
    OR R0,R1 ; untitled.c:2545      OR R0,R1
.org 0x25F3
    LDI16 RP0,0x0000 ; untitled.c:2546      LDI16 RP0,0
.org 0x25F7
    BNE +2 ; untitled.c:2547      BNE +2
.org 0x25F9
    INC16 RP0 ; untitled.c:2548      INC16 RP0
.org 0x25FB
    OR R0,R1 ; untitled.c:2549      OR R0,R1
.org 0x25FD
    LDI16 RP0,0x0000 ; untitled.c:2550      LDI16 RP0,0
.org 0x2601
    BEQ +2 ; untitled.c:2551      BEQ +2
.org 0x2603
    INC16 RP0 ; untitled.c:2552      INC16 RP0
.org 0x2605
    JR +4 ; untitled.c:2553      JR L_261
.org 0x2607
    LDI16 RP0,0x0000 ; untitled.c:2555      LDI16 RP0,0
.org 0x260B
    OR R0,R1 ; untitled.c:2557      OR R0,R1
.org 0x260D
    BEQ +27 ; untitled.c:2558      BEQ L_258
.org 0x260F
    LDI16 RP0,0x00C0 ; untitled.c:2561      LDI16 RP0,0x00C0
.org 0x2613
    ST16 [0x845C],RP0 ; untitled.c:2562      ST16 [c_7079+0],RP0
.org 0x2617
    LDI16 RP0,0x0000 ; untitled.c:2563      LDI16 RP0,0x0000
.org 0x261B
    ST16 [0x845E],RP0 ; untitled.c:2564      ST16 [c_7679+0],RP0
.org 0x261F
    LDI16 RP0,0x0001 ; untitled.c:2565      LDI16 RP0,0x0001
.org 0x2623
    LDI R1,0x00 ; untitled.c:2566      LDI R1,0
.org 0x2626
    ST [0x8451],R0 ; untitled.c:2567      ST [c_67726F756E646564+0],R0
.org 0x262A
    LD R0,[0x8451] ; untitled.c:2574      LD R0,[c_67726F756E646564]
.org 0x262E
    LDI R1,0x00 ; untitled.c:2575      LDI R1,0
.org 0x2631
    OR R0,R1 ; untitled.c:2576      OR R0,R1
.org 0x2633
    LDI16 RP0,0x0000 ; untitled.c:2577      LDI16 RP0,0
.org 0x2637
    BNE +2 ; untitled.c:2578      BNE +2
.org 0x2639
    INC16 RP0 ; untitled.c:2579      INC16 RP0
.org 0x263B
    OR R0,R1 ; untitled.c:2580      OR R0,R1
.org 0x263D
    BEQ +32 ; untitled.c:2581      BEQ L_267
.org 0x263F
    LD16 RP0,[0x845E] ; untitled.c:2583      LD16 RP0,[c_7679]
.org 0x2643
    LDI16 RP1,0x0009 ; untitled.c:2584      LDI16 RP1,0x0009
.org 0x2647
    CMP16 RP0,RP1 ; untitled.c:2585      CMP16 RP0,RP1
.org 0x2649
    LDI16 RP0,0x0001 ; untitled.c:2586      LDI16 RP0,1
.org 0x264D
    BLT +4 ; untitled.c:2587      BLT +4
.org 0x264F
    LDI16 RP0,0x0000 ; untitled.c:2588      LDI16 RP0,0
.org 0x2653
    OR R0,R1 ; untitled.c:2589      OR R0,R1
.org 0x2655
    LDI16 RP0,0x0000 ; untitled.c:2590      LDI16 RP0,0
.org 0x2659
    BEQ +2 ; untitled.c:2591      BEQ +2
.org 0x265B
    INC16 RP0 ; untitled.c:2592      INC16 RP0
.org 0x265D
    JR +4 ; untitled.c:2593      JR L_268
.org 0x265F
    LDI16 RP0,0x0000 ; untitled.c:2595      LDI16 RP0,0
.org 0x2663
    OR R0,R1 ; untitled.c:2597      OR R0,R1
.org 0x2665
    BEQ +10 ; untitled.c:2598      BEQ L_265
.org 0x2667
    LD16 RP0,[0x845E] ; untitled.c:2600      LD16 RP0,[c_7679]
.org 0x266B
    INC16 RP0 ; untitled.c:2601      INC16 RP0
.org 0x266D
    ST16 [0x845E],RP0 ; untitled.c:2602      ST16 [c_7679+0],RP0
.org 0x2671
    LD16 RP0,[0x845C] ; untitled.c:2605      LD16 RP0,[c_7079]
.org 0x2675
    LDI16 RP1,0x00EF ; untitled.c:2606      LDI16 RP1,0x00EF
.org 0x2679
    CMP16 RP0,RP1 ; untitled.c:2607      CMP16 RP0,RP1
.org 0x267B
    BLE +10 ; untitled.c:2608      BLE L_269
.org 0x267D
    CALL 0x22B7 ; untitled.c:2610      CALL c_68757274
.org 0x2680
    LDI16 RP0,0x0000 ; untitled.c:2611      LDI16 RP0,0
.org 0x2684
    JMP 0x29A0 ; untitled.c:2612      JMP L_218
.org 0x2687
    LD16 RP0,[0x8462] ; untitled.c:2616      LD16 RP0,[c_656E656D7931]
.org 0x268B
    LD16 RP1,[0x8466] ; untitled.c:2617      LD16 RP1,[c_64697231]
.org 0x268F
    ADD16 RP0,RP1 ; untitled.c:2618      ADD16 RP0,RP1
.org 0x2691
    ST16 [0x8462],RP0 ; untitled.c:2619      ST16 [c_656E656D7931+0],RP0
.org 0x2695
    LD16 RP0,[0x8464] ; untitled.c:2620      LD16 RP0,[c_656E656D7932]
.org 0x2699
    LD16 RP1,[0x8468] ; untitled.c:2621      LD16 RP1,[c_64697232]
.org 0x269D
    ADD16 RP0,RP1 ; untitled.c:2622      ADD16 RP0,RP1
.org 0x269F
    ST16 [0x8464],RP0 ; untitled.c:2623      ST16 [c_656E656D7932+0],RP0
.org 0x26A3
    LD16 RP0,[0x8462] ; untitled.c:2625      LD16 RP0,[c_656E656D7931]
.org 0x26A7
    LDI16 RP1,0x00FD ; untitled.c:2626      LDI16 RP1,0x00FD
.org 0x26AB
    CMP16 RP0,RP1 ; untitled.c:2627      CMP16 RP0,RP1
.org 0x26AD
    BLT +8 ; untitled.c:2628      BLT L_272
.org 0x26AF
    LDI16 RP0,0xFFFF ; untitled.c:2630      LDI16 RP0,0xFFFF
.org 0x26B3
    ST16 [0x8466],RP0 ; untitled.c:2631      ST16 [c_64697231+0],RP0
.org 0x26B7
    LD16 RP0,[0x8462] ; untitled.c:2634      LD16 RP0,[c_656E656D7931]
.org 0x26BB
    LDI16 RP1,0x00E2 ; untitled.c:2635      LDI16 RP1,0x00E2
.org 0x26BF
    CMP16 RP0,RP1 ; untitled.c:2636      CMP16 RP0,RP1
.org 0x26C1
    BGT +8 ; untitled.c:2637      BGT L_274
.org 0x26C3
    LDI16 RP0,0x0001 ; untitled.c:2639      LDI16 RP0,0x0001
.org 0x26C7
    ST16 [0x8466],RP0 ; untitled.c:2640      ST16 [c_64697231+0],RP0
.org 0x26CB
    LD16 RP0,[0x8464] ; untitled.c:2643      LD16 RP0,[c_656E656D7932]
.org 0x26CF
    LDI16 RP1,0x01B2 ; untitled.c:2644      LDI16 RP1,0x01B2
.org 0x26D3
    CMP16 RP0,RP1 ; untitled.c:2645      CMP16 RP0,RP1
.org 0x26D5
    BLT +8 ; untitled.c:2646      BLT L_276
.org 0x26D7
    LDI16 RP0,0xFFFF ; untitled.c:2648      LDI16 RP0,0xFFFF
.org 0x26DB
    ST16 [0x8468],RP0 ; untitled.c:2649      ST16 [c_64697232+0],RP0
.org 0x26DF
    LD16 RP0,[0x8464] ; untitled.c:2652      LD16 RP0,[c_656E656D7932]
.org 0x26E3
    LDI16 RP1,0x019A ; untitled.c:2653      LDI16 RP1,0x019A
.org 0x26E7
    CMP16 RP0,RP1 ; untitled.c:2654      CMP16 RP0,RP1
.org 0x26E9
    BGT +8 ; untitled.c:2655      BGT L_278
.org 0x26EB
    LDI16 RP0,0x0001 ; untitled.c:2657      LDI16 RP0,0x0001
.org 0x26EF
    ST16 [0x8468],RP0 ; untitled.c:2658      ST16 [c_64697232+0],RP0
.org 0x26F3
    LD R0,[0x8452] ; untitled.c:2661      LD R0,[c_696E76756C6E657261626C65]
.org 0x26F7
    LDI R1,0x00 ; untitled.c:2662      LDI R1,0
.org 0x26FA
    OR R0,R1 ; untitled.c:2663      OR R0,R1
.org 0x26FC
    LDI16 RP0,0x0000 ; untitled.c:2664      LDI16 RP0,0
.org 0x2700
    BNE +2 ; untitled.c:2665      BNE +2
.org 0x2702
    INC16 RP0 ; untitled.c:2666      INC16 RP0
.org 0x2704
    OR R0,R1 ; untitled.c:2667      OR R0,R1
.org 0x2706
    BEQ +32 ; untitled.c:2668      BEQ L_284
.org 0x2708
    LD16 RP0,[0x845C] ; untitled.c:2670      LD16 RP0,[c_7079]
.org 0x270C
    LDI16 RP1,0x00B5 ; untitled.c:2671      LDI16 RP1,0x00B5
.org 0x2710
    CMP16 RP0,RP1 ; untitled.c:2672      CMP16 RP0,RP1
.org 0x2712
    LDI16 RP0,0x0001 ; untitled.c:2673      LDI16 RP0,1
.org 0x2716
    BGT +4 ; untitled.c:2674      BGT +4
.org 0x2718
    LDI16 RP0,0x0000 ; untitled.c:2675      LDI16 RP0,0
.org 0x271C
    OR R0,R1 ; untitled.c:2676      OR R0,R1
.org 0x271E
    LDI16 RP0,0x0000 ; untitled.c:2677      LDI16 RP0,0
.org 0x2722
    BEQ +2 ; untitled.c:2678      BEQ +2
.org 0x2724
    INC16 RP0 ; untitled.c:2679      INC16 RP0
.org 0x2726
    JR +4 ; untitled.c:2680      JR L_285
.org 0x2728
    LDI16 RP0,0x0000 ; untitled.c:2682      LDI16 RP0,0
.org 0x272C
    OR R0,R1 ; untitled.c:2684      OR R0,R1
.org 0x272E
    BEQ +98 ; untitled.c:2685      BEQ L_282
.org 0x2730
    LD16 RP0,[0x845A] ; untitled.c:2687      LD16 RP0,[c_7078]
.org 0x2734
    LDI16 RP1,0x0005 ; untitled.c:2688      LDI16 RP1,0x0005
.org 0x2738
    ADD16 RP0,RP1 ; untitled.c:2689      ADD16 RP0,RP1
.org 0x273A
    PUSH16 RP0 ; untitled.c:2690      PUSH16 RP0
.org 0x273C
    LD16 RP0,[0x8462] ; untitled.c:2691      LD16 RP0,[c_656E656D7931]
.org 0x2740
    PUSH16 RP0 ; untitled.c:2692      PUSH16 RP0
.org 0x2742
    CALL 0x2341 ; untitled.c:2693      CALL c_64697374616E6365
.org 0x2745
    ADJSP +4 ; untitled.c:2694      ADJSP +4
.org 0x2747
    LDI16 RP1,0x000A ; untitled.c:2695      LDI16 RP1,0x000A
.org 0x274B
    CMP16 RP0,RP1 ; untitled.c:2696      CMP16 RP0,RP1
.org 0x274D
    BLT +51 ; untitled.c:2697      BLT L_286
.org 0x274F
    LD16 RP0,[0x845A] ; untitled.c:2699      LD16 RP0,[c_7078]
.org 0x2753
    LDI16 RP1,0x0005 ; untitled.c:2700      LDI16 RP1,0x0005
.org 0x2757
    ADD16 RP0,RP1 ; untitled.c:2701      ADD16 RP0,RP1
.org 0x2759
    PUSH16 RP0 ; untitled.c:2702      PUSH16 RP0
.org 0x275B
    LD16 RP0,[0x8464] ; untitled.c:2703      LD16 RP0,[c_656E656D7932]
.org 0x275F
    PUSH16 RP0 ; untitled.c:2704      PUSH16 RP0
.org 0x2761
    CALL 0x2341 ; untitled.c:2705      CALL c_64697374616E6365
.org 0x2764
    ADJSP +4 ; untitled.c:2706      ADJSP +4
.org 0x2766
    LDI16 RP1,0x000A ; untitled.c:2707      LDI16 RP1,0x000A
.org 0x276A
    CMP16 RP0,RP1 ; untitled.c:2708      CMP16 RP0,RP1
.org 0x276C
    LDI16 RP0,0x0001 ; untitled.c:2709      LDI16 RP0,1
.org 0x2770
    BLT +4 ; untitled.c:2710      BLT +4
.org 0x2772
    LDI16 RP0,0x0000 ; untitled.c:2711      LDI16 RP0,0
.org 0x2776
    OR R0,R1 ; untitled.c:2712      OR R0,R1
.org 0x2778
    LDI16 RP0,0x0000 ; untitled.c:2713      LDI16 RP0,0
.org 0x277C
    BEQ +2 ; untitled.c:2714      BEQ +2
.org 0x277E
    INC16 RP0 ; untitled.c:2715      INC16 RP0
.org 0x2780
    JR +4 ; untitled.c:2716      JR L_287
.org 0x2782
    LDI16 RP0,0x0001 ; untitled.c:2718      LDI16 RP0,1
.org 0x2786
    OR R0,R1 ; untitled.c:2720      OR R0,R1
.org 0x2788
    LDI16 RP0,0x0000 ; untitled.c:2721      LDI16 RP0,0
.org 0x278C
    BEQ +2 ; untitled.c:2722      BEQ +2
.org 0x278E
    INC16 RP0 ; untitled.c:2723      INC16 RP0
.org 0x2790
    JR +4 ; untitled.c:2724      JR L_283
.org 0x2792
    LDI16 RP0,0x0000 ; untitled.c:2726      LDI16 RP0,0
.org 0x2796
    OR R0,R1 ; untitled.c:2728      OR R0,R1
.org 0x2798
    BEQ +10 ; untitled.c:2729      BEQ L_280
.org 0x279A
    CALL 0x22B7 ; untitled.c:2731      CALL c_68757274
.org 0x279D
    LDI16 RP0,0x0000 ; untitled.c:2732      LDI16 RP0,0
.org 0x27A1
    JMP 0x29A0 ; untitled.c:2733      JMP L_218
.org 0x27A4
    LDI16 RP0,0x0001 ; untitled.c:2737      LDI16 RP0,0x0001
.org 0x27A8
    LDI R1,0x00 ; untitled.c:2738      LDI R1,0
.org 0x27AB
    STXI [RP3+10],R0 ; untitled.c:2739      STXI [RP3+10],R0
.org 0x27AE
    LDI16 RP0,0x0000 ; untitled.c:2741      LDI16 RP0,0x0000
.org 0x27B2
    LDI R1,0x00 ; untitled.c:2742      LDI R1,0
.org 0x27B5
    STXI [RP3+9],R0 ; untitled.c:2743      STXI [RP3+9],R0
.org 0x27B8
    JMP 0x28E2 ; untitled.c:2744      JMP L_293
.org 0x27BB
    LDI16 RP0,0x8476 ; untitled.c:2747      LDI16 RP0,c_67656D5F636F6C756D6E
.org 0x27BF
    LDXI R2,[RP3+9] ; untitled.c:2748      LDXI R2,[RP3+9]
.org 0x27C2
    LDI R3,0x00 ; untitled.c:2749      LDI R3,0
.org 0x27C5
    ADD16 RP0,RP1 ; untitled.c:2750      ADD16 RP0,RP1
.org 0x27C7
    LDX R0,[RP0] ; untitled.c:2751      LDX R0,[RP0]
.org 0x27C9
    LDI R1,0x00 ; untitled.c:2752      LDI R1,0
.org 0x27CC
    SHL R0 ; untitled.c:2753      SHL R0
.org 0x27CE
    RCL R1 ; untitled.c:2754      RCL R1
.org 0x27D0
    SHL R0 ; untitled.c:2755      SHL R0
.org 0x27D2
    RCL R1 ; untitled.c:2756      RCL R1
.org 0x27D4
    SHL R0 ; untitled.c:2757      SHL R0
.org 0x27D6
    RCL R1 ; untitled.c:2758      RCL R1
.org 0x27D8
    STXI16 [RP3+11],RP0 ; untitled.c:2759      STXI16 [RP3+11],RP0
.org 0x27DB
    LDI16 RP0,0x847B ; untitled.c:2760      LDI16 RP0,c_67656D5F79
.org 0x27DF
    LDXI R2,[RP3+9] ; untitled.c:2761      LDXI R2,[RP3+9]
.org 0x27E2
    LDI R3,0x00 ; untitled.c:2762      LDI R3,0
.org 0x27E5
    ADD16 RP0,RP1 ; untitled.c:2763      ADD16 RP0,RP1
.org 0x27E7
    LDX R0,[RP0] ; untitled.c:2764      LDX R0,[RP0]
.org 0x27E9
    LDI R1,0x00 ; untitled.c:2765      LDI R1,0
.org 0x27EC
    STXI16 [RP3+13],RP0 ; untitled.c:2766      STXI16 [RP3+13],RP0
.org 0x27EF
    LDXI R0,[RP3+10] ; untitled.c:2768      LDXI R0,[RP3+10]
.org 0x27F2
    LDI R1,0x00 ; untitled.c:2769      LDI R1,0
.org 0x27F5
    LD R2,[0x8450] ; untitled.c:2770      LD R2,[c_636F6C6C6563746564]
.org 0x27F9
    LDI R3,0x00 ; untitled.c:2771      LDI R3,0
.org 0x27FC
    AND R0,R2 ; untitled.c:2772      AND R0,R2
.org 0x27FE
    AND R1,R3 ; untitled.c:2773      AND R1,R3
.org 0x2800
    OR R0,R1 ; untitled.c:2774      OR R0,R1
.org 0x2802
    LDI16 RP0,0x0000 ; untitled.c:2775      LDI16 RP0,0
.org 0x2806
    BNE +2 ; untitled.c:2776      BNE +2
.org 0x2808
    INC16 RP0 ; untitled.c:2777      INC16 RP0
.org 0x280A
    OR R0,R1 ; untitled.c:2778      OR R0,R1
.org 0x280C
    BEQ +50 ; untitled.c:2779      BEQ L_299
.org 0x280E
    LD16 RP0,[0x845A] ; untitled.c:2781      LD16 RP0,[c_7078]
.org 0x2812
    LDI16 RP1,0x0004 ; untitled.c:2782      LDI16 RP1,0x0004
.org 0x2816
    ADD16 RP0,RP1 ; untitled.c:2783      ADD16 RP0,RP1
.org 0x2818
    PUSH16 RP0 ; untitled.c:2784      PUSH16 RP0
.org 0x281A
    LDXI16 RP0,[RP3+11] ; untitled.c:2785      LDXI16 RP0,[RP3+11]
.org 0x281D
    PUSH16 RP0 ; untitled.c:2786      PUSH16 RP0
.org 0x281F
    CALL 0x2341 ; untitled.c:2787      CALL c_64697374616E6365
.org 0x2822
    ADJSP +4 ; untitled.c:2788      ADJSP +4
.org 0x2824
    LDI16 RP1,0x000C ; untitled.c:2789      LDI16 RP1,0x000C
.org 0x2828
    CMP16 RP0,RP1 ; untitled.c:2790      CMP16 RP0,RP1
.org 0x282A
    LDI16 RP0,0x0001 ; untitled.c:2791      LDI16 RP0,1
.org 0x282E
    BLT +4 ; untitled.c:2792      BLT +4
.org 0x2830
    LDI16 RP0,0x0000 ; untitled.c:2793      LDI16 RP0,0
.org 0x2834
    OR R0,R1 ; untitled.c:2794      OR R0,R1
.org 0x2836
    LDI16 RP0,0x0000 ; untitled.c:2795      LDI16 RP0,0
.org 0x283A
    BEQ +2 ; untitled.c:2796      BEQ +2
.org 0x283C
    INC16 RP0 ; untitled.c:2797      INC16 RP0
.org 0x283E
    JR +4 ; untitled.c:2798      JR L_300
.org 0x2840
    LDI16 RP0,0x0000 ; untitled.c:2800      LDI16 RP0,0
.org 0x2844
    OR R0,R1 ; untitled.c:2802      OR R0,R1
.org 0x2846
    BEQ +50 ; untitled.c:2803      BEQ L_297
.org 0x2848
    LD16 RP0,[0x845C] ; untitled.c:2805      LD16 RP0,[c_7079]
.org 0x284C
    LDI16 RP1,0x0004 ; untitled.c:2806      LDI16 RP1,0x0004
.org 0x2850
    ADD16 RP0,RP1 ; untitled.c:2807      ADD16 RP0,RP1
.org 0x2852
    PUSH16 RP0 ; untitled.c:2808      PUSH16 RP0
.org 0x2854
    LDXI16 RP0,[RP3+13] ; untitled.c:2809      LDXI16 RP0,[RP3+13]
.org 0x2857
    PUSH16 RP0 ; untitled.c:2810      PUSH16 RP0
.org 0x2859
    CALL 0x2341 ; untitled.c:2811      CALL c_64697374616E6365
.org 0x285C
    ADJSP +4 ; untitled.c:2812      ADJSP +4
.org 0x285E
    LDI16 RP1,0x000C ; untitled.c:2813      LDI16 RP1,0x000C
.org 0x2862
    CMP16 RP0,RP1 ; untitled.c:2814      CMP16 RP0,RP1
.org 0x2864
    LDI16 RP0,0x0001 ; untitled.c:2815      LDI16 RP0,1
.org 0x2868
    BLT +4 ; untitled.c:2816      BLT +4
.org 0x286A
    LDI16 RP0,0x0000 ; untitled.c:2817      LDI16 RP0,0
.org 0x286E
    OR R0,R1 ; untitled.c:2818      OR R0,R1
.org 0x2870
    LDI16 RP0,0x0000 ; untitled.c:2819      LDI16 RP0,0
.org 0x2874
    BEQ +2 ; untitled.c:2820      BEQ +2
.org 0x2876
    INC16 RP0 ; untitled.c:2821      INC16 RP0
.org 0x2878
    JR +4 ; untitled.c:2822      JR L_298
.org 0x287A
    LDI16 RP0,0x0000 ; untitled.c:2824      LDI16 RP0,0
.org 0x287E
    OR R0,R1 ; untitled.c:2826      OR R0,R1
.org 0x2880
    BEQ +63 ; untitled.c:2827      BEQ L_295
.org 0x2882
    LD R0,[0x8450] ; untitled.c:2830      LD R0,[c_636F6C6C6563746564]
.org 0x2886
    LDI R1,0x00 ; untitled.c:2831      LDI R1,0
.org 0x2889
    LDXI R2,[RP3+10] ; untitled.c:2832      LDXI R2,[RP3+10]
.org 0x288C
    LDI R3,0x00 ; untitled.c:2833      LDI R3,0
.org 0x288F
    OR R0,R2 ; untitled.c:2834      OR R0,R2
.org 0x2891
    OR R1,R3 ; untitled.c:2835      OR R1,R3
.org 0x2893
    LDI R1,0x00 ; untitled.c:2836      LDI R1,0
.org 0x2896
    ST [0x8450],R0 ; untitled.c:2837      ST [c_636F6C6C6563746564+0],R0
.org 0x289A
    LD R0,[0x844F] ; untitled.c:2838      LD R0,[c_6372797374616C73]
.org 0x289E
    LDI R1,0x00 ; untitled.c:2839      LDI R1,0
.org 0x28A1
    INC16 RP0 ; untitled.c:2840      INC16 RP0
.org 0x28A3
    LDI R1,0x00 ; untitled.c:2841      LDI R1,0
.org 0x28A6
    ST [0x844F],R0 ; untitled.c:2842      ST [c_6372797374616C73+0],R0
.org 0x28AA
    LDI16 RP0,0x0002 ; untitled.c:2843      LDI16 RP0,0x0002
.org 0x28AE
    LDI R1,0x00 ; untitled.c:2844      LDI R1,0
.org 0x28B1
    PUSH16 RP0 ; untitled.c:2845      PUSH16 RP0
.org 0x28B3
    LDI16 RP0,0x000F ; untitled.c:2846      LDI16 RP0,0x000F
.org 0x28B7
    LDI R1,0x00 ; untitled.c:2847      LDI R1,0
.org 0x28BA
    PUSH16 RP0 ; untitled.c:2848      PUSH16 RP0
.org 0x28BC
    CALL 0x1E3A ; untitled.c:2849      CALL c_736F756E64
.org 0x28BF
    ADJSP +4 ; untitled.c:2850      ADJSP +4
.org 0x28C1
    LDXI R0,[RP3+10] ; untitled.c:2854      LDXI R0,[RP3+10]
.org 0x28C4
    LDI R1,0x00 ; untitled.c:2855      LDI R1,0
.org 0x28C7
    SHL R0 ; untitled.c:2856      SHL R0
.org 0x28C9
    RCL R1 ; untitled.c:2857      RCL R1
.org 0x28CB
    LDI R1,0x00 ; untitled.c:2858      LDI R1,0
.org 0x28CE
    LDI R1,0x00 ; untitled.c:2859      LDI R1,0
.org 0x28D1
    STXI [RP3+10],R0 ; untitled.c:2860      STXI [RP3+10],R0
.org 0x28D4
    LDXI R0,[RP3+9] ; untitled.c:2864      LDXI R0,[RP3+9]
.org 0x28D7
    LDI R1,0x00 ; untitled.c:2865      LDI R1,0
.org 0x28DA
    INC16 RP0 ; untitled.c:2866      INC16 RP0
.org 0x28DC
    LDI R1,0x00 ; untitled.c:2867      LDI R1,0
.org 0x28DF
    STXI [RP3+9],R0 ; untitled.c:2868      STXI [RP3+9],R0
.org 0x28E2
    LDXI R0,[RP3+9] ; untitled.c:2870      LDXI R0,[RP3+9]
.org 0x28E5
    LDI R1,0x00 ; untitled.c:2871      LDI R1,0
.org 0x28E8
    LDI16 RP1,0x0005 ; untitled.c:2872      LDI16 RP1,0x0005
.org 0x28EC
    CMP16 RP0,RP1 ; untitled.c:2873      CMP16 RP0,RP1
.org 0x28EE
    BGE +3 ; untitled.c:2874      BGE +3
.org 0x28F0
    JMP 0x27BB ; untitled.c:2875      JMP L_290
.org 0x28F3
    LD16 RP0,[0x845A] ; untitled.c:2879      LD16 RP0,[c_7078]
.org 0x28F7
    LDI16 RP1,0x01E0 ; untitled.c:2880      LDI16 RP1,0x01E0
.org 0x28FB
    CMP16 RP0,RP1 ; untitled.c:2881      CMP16 RP0,RP1
.org 0x28FD
    BLT +35 ; untitled.c:2882      BLT L_304
.org 0x28FF
    LD R0,[0x844F] ; untitled.c:2884      LD R0,[c_6372797374616C73]
.org 0x2903
    LDI R1,0x00 ; untitled.c:2885      LDI R1,0
.org 0x2906
    LDI16 RP1,0x0003 ; untitled.c:2886      LDI16 RP1,0x0003
.org 0x290A
    CMP16 RP0,RP1 ; untitled.c:2887      CMP16 RP0,RP1
.org 0x290C
    LDI16 RP0,0x0001 ; untitled.c:2888      LDI16 RP0,1
.org 0x2910
    BGE +4 ; untitled.c:2889      BGE +4
.org 0x2912
    LDI16 RP0,0x0000 ; untitled.c:2890      LDI16 RP0,0
.org 0x2916
    OR R0,R1 ; untitled.c:2891      OR R0,R1
.org 0x2918
    LDI16 RP0,0x0000 ; untitled.c:2892      LDI16 RP0,0
.org 0x291C
    BEQ +2 ; untitled.c:2893      BEQ +2
.org 0x291E
    INC16 RP0 ; untitled.c:2894      INC16 RP0
.org 0x2920
    JR +4 ; untitled.c:2895      JR L_305
.org 0x2922
    LDI16 RP0,0x0000 ; untitled.c:2897      LDI16 RP0,0
.org 0x2926
    OR R0,R1 ; untitled.c:2899      OR R0,R1
.org 0x2928
    BEQ +60 ; untitled.c:2900      BEQ L_302
.org 0x292A
    LD R0,[0x844D] ; untitled.c:2903      LD R0,[c_6C6576656C]
.org 0x292E
    LDI R1,0x00 ; untitled.c:2904      LDI R1,0
.org 0x2931
    LDI16 RP1,0x0002 ; untitled.c:2905      LDI16 RP1,0x0002
.org 0x2935
    CMP16 RP0,RP1 ; untitled.c:2906      CMP16 RP0,RP1
.org 0x2937
    BNE +20 ; untitled.c:2907      BNE L_307
.org 0x2939
    LDI16 RP0,0x0001 ; untitled.c:2909      LDI16 RP0,0x0001
.org 0x293D
    LDI R1,0x00 ; untitled.c:2910      LDI R1,0
.org 0x2940
    PUSH16 RP0 ; untitled.c:2911      PUSH16 RP0
.org 0x2942
    CALL 0x21EF ; untitled.c:2912      CALL c_656E645F67616D65
.org 0x2945
    ADJSP +2 ; untitled.c:2913      ADJSP +2
.org 0x2947
    LDI16 RP0,0x0000 ; untitled.c:2914      LDI16 RP0,0
.org 0x294B
    JR +83 ; untitled.c:2915      JR L_218
.org 0x294D
    LD R0,[0x844D] ; untitled.c:2919      LD R0,[c_6C6576656C]
.org 0x2951
    LDI R1,0x00 ; untitled.c:2920      LDI R1,0
.org 0x2954
    INC16 RP0 ; untitled.c:2921      INC16 RP0
.org 0x2956
    LDI R1,0x00 ; untitled.c:2922      LDI R1,0
.org 0x2959
    ST [0x844D],R0 ; untitled.c:2923      ST [c_6C6576656C+0],R0
.org 0x295D
    CALL 0x2056 ; untitled.c:2924      CALL c_73657475705F6C6576656C
.org 0x2960
    LDI16 RP0,0x0000 ; untitled.c:2925      LDI16 RP0,0
.org 0x2964
    JR +58 ; untitled.c:2926      JR L_218
.org 0x2966
    LD16 RP0,[0x845A] ; untitled.c:2930      LD16 RP0,[c_7078]
.org 0x296A
    LDI16 RP1,0x0090 ; untitled.c:2931      LDI16 RP1,0x0090
.org 0x296E
    SUB16 RP0,RP1 ; untitled.c:2932      SUB16 RP0,RP1
.org 0x2970
    ST16 [0x8460],RP0 ; untitled.c:2933      ST16 [c_63616D657261+0],RP0
.org 0x2974
    LD16 RP0,[0x8460] ; untitled.c:2934      LD16 RP0,[c_63616D657261]
.org 0x2978
    LDI16 RP1,0x0000 ; untitled.c:2935      LDI16 RP1,0x0000
.org 0x297C
    CMP16 RP0,RP1 ; untitled.c:2936      CMP16 RP0,RP1
.org 0x297E
    BGE +8 ; untitled.c:2937      BGE L_310
.org 0x2980
    LDI16 RP0,0x0000 ; untitled.c:2939      LDI16 RP0,0x0000
.org 0x2984
    ST16 [0x8460],RP0 ; untitled.c:2940      ST16 [c_63616D657261+0],RP0
.org 0x2988
    LD16 RP0,[0x8460] ; untitled.c:2942      LD16 RP0,[c_63616D657261]
.org 0x298C
    LDI16 RP1,0x00C0 ; untitled.c:2943      LDI16 RP1,0x00C0
.org 0x2990
    CMP16 RP0,RP1 ; untitled.c:2944      CMP16 RP0,RP1
.org 0x2992
    BLE +8 ; untitled.c:2945      BLE L_312
.org 0x2994
    LDI16 RP0,0x00C0 ; untitled.c:2947      LDI16 RP0,0x00C0
.org 0x2998
    ST16 [0x8460],RP0 ; untitled.c:2948      ST16 [c_63616D657261+0],RP0
.org 0x299C
    LDI16 RP0,0x0000 ; untitled.c:2951      LDI16 RP0,0
.org 0x29A0
    LDI16 RP1,0x000F ; untitled.c:2953      LDI16 RP1,15
.org 0x29A4
    ADD16 RP3,RP1 ; untitled.c:2954      ADD16 RP3,RP1
.org 0x29A6
    RET ; untitled.c:2955      RET
.org 0x29A7
    LDI16 RP1,0x0012 ; untitled.c:2959      LDI16 RP1,18
.org 0x29AB
    SUB16 RP3,RP1 ; untitled.c:2960      SUB16 RP3,RP1
.org 0x29AD
    LDI16 RP1,0xA000 ; untitled.c:2961      LDI16 RP1,0xA000
.org 0x29B1
    CMP16 RP3,RP1 ; untitled.c:2962      CMP16 RP3,RP1
.org 0x29B3
    BHS +3 ; untitled.c:2963      BHS +3
.org 0x29B5
    JMP 0x301C ; untitled.c:2964      JMP __frame_fault
.org 0x29B8
    LDI16 RP0,0xF108 ; untitled.c:2972      LDI16 RP0,0xF108
.org 0x29BC
    PUSH16 RP0 ; untitled.c:2973      PUSH16 RP0
.org 0x29BE
    LD16 RP0,[0x8460] ; untitled.c:2974      LD16 RP0,[c_63616D657261]
.org 0x29C2
    LDI R1,0x00 ; untitled.c:2975      LDI R1,0
.org 0x29C5
    LDI R1,0x00 ; untitled.c:2976      LDI R1,0
.org 0x29C8
    POP16 RP1 ; untitled.c:2977      POP16 RP1
.org 0x29CA
    STX [RP1],R0 ; untitled.c:2978      STX [RP1],R0
.org 0x29CC
    LDI16 RP0,0xF109 ; untitled.c:2979      LDI16 RP0,0xF109
.org 0x29D0
    PUSH16 RP0 ; untitled.c:2980      PUSH16 RP0
.org 0x29D2
    LD16 RP0,[0x8460] ; untitled.c:2981      LD16 RP0,[c_63616D657261]
.org 0x29D6
    MOV R0,R1 ; untitled.c:2982      MOV R0,R1
.org 0x29D8
    LDI R1,0x00 ; untitled.c:2983      LDI R1,0
.org 0x29DB
    LDI R1,0x00 ; untitled.c:2984      LDI R1,0
.org 0x29DE
    LDI R1,0x00 ; untitled.c:2985      LDI R1,0
.org 0x29E1
    POP16 RP1 ; untitled.c:2986      POP16 RP1
.org 0x29E3
    STX [RP1],R0 ; untitled.c:2987      STX [RP1],R0
.org 0x29E5
    LDI16 RP0,0x0008 ; untitled.c:2989      LDI16 RP0,0x0008
.org 0x29E9
    LDI R1,0x00 ; untitled.c:2990      LDI R1,0
.org 0x29EC
    STXI [RP3+2],R0 ; untitled.c:2991      STXI [RP3+2],R0
.org 0x29EF
    LD R0,[0x8453] ; untitled.c:2992      LD R0,[c_77616C6B]
.org 0x29F3
    LDI R1,0x00 ; untitled.c:2993      LDI R1,0
.org 0x29F6
    ANDI R0,0x08 ; untitled.c:2994      ANDI R0,8
.org 0x29F9
    LDI R1,0x00 ; untitled.c:2995      LDI R1,0
.org 0x29FC
    OR R0,R1 ; untitled.c:2996      OR R0,R1
.org 0x29FE
    BEQ +10 ; untitled.c:2997      BEQ L_322
.org 0x2A00
    LDI16 RP0,0x000C ; untitled.c:2999      LDI16 RP0,0x000C
.org 0x2A04
    LDI R1,0x00 ; untitled.c:3000      LDI R1,0
.org 0x2A07
    STXI [RP3+2],R0 ; untitled.c:3001      STXI [RP3+2],R0
.org 0x2A0A
    LDI16 RP0,0x0003 ; untitled.c:3004      LDI16 RP0,0x0003
.org 0x2A0E
    LDI R1,0x00 ; untitled.c:3005      LDI R1,0
.org 0x2A11
    STXI [RP3+3],R0 ; untitled.c:3006      STXI [RP3+3],R0
.org 0x2A14
    LD R0,[0x8452] ; untitled.c:3007      LD R0,[c_696E76756C6E657261626C65]
.org 0x2A18
    LDI R1,0x00 ; untitled.c:3008      LDI R1,0
.org 0x2A1B
    OR R0,R1 ; untitled.c:3009      OR R0,R1
.org 0x2A1D
    BEQ +25 ; untitled.c:3010      BEQ L_326
.org 0x2A1F
    LD R0,[0x8455] ; untitled.c:3012      LD R0,[c_7469636B]
.org 0x2A23
    LDI R1,0x00 ; untitled.c:3013      LDI R1,0
.org 0x2A26
    ANDI R0,0x04 ; untitled.c:3014      ANDI R0,4
.org 0x2A29
    LDI R1,0x00 ; untitled.c:3015      LDI R1,0
.org 0x2A2C
    OR R0,R1 ; untitled.c:3016      OR R0,R1
.org 0x2A2E
    LDI16 RP0,0x0000 ; untitled.c:3017      LDI16 RP0,0
.org 0x2A32
    BEQ +2 ; untitled.c:3018      BEQ +2
.org 0x2A34
    INC16 RP0 ; untitled.c:3019      INC16 RP0
.org 0x2A36
    JR +4 ; untitled.c:3020      JR L_327
.org 0x2A38
    LDI16 RP0,0x0000 ; untitled.c:3022      LDI16 RP0,0
.org 0x2A3C
    OR R0,R1 ; untitled.c:3024      OR R0,R1
.org 0x2A3E
    BEQ +10 ; untitled.c:3025      BEQ L_324
.org 0x2A40
    LDI16 RP0,0x0000 ; untitled.c:3027      LDI16 RP0,0x0000
.org 0x2A44
    LDI R1,0x00 ; untitled.c:3028      LDI R1,0
.org 0x2A47
    STXI [RP3+3],R0 ; untitled.c:3029      STXI [RP3+3],R0
.org 0x2A4A
    LDI16 RP0,0x0000 ; untitled.c:3032      LDI16 RP0,0x0000
.org 0x2A4E
    LDI R1,0x00 ; untitled.c:3033      LDI R1,0
.org 0x2A51
    PUSH16 RP0 ; untitled.c:3034      PUSH16 RP0
.org 0x2A53
    LD16 RP0,[0x845A] ; untitled.c:3035      LD16 RP0,[c_7078]
.org 0x2A57
    LD16 RP1,[0x8460] ; untitled.c:3036      LD16 RP1,[c_63616D657261]
.org 0x2A5B
    SUB16 RP0,RP1 ; untitled.c:3037      SUB16 RP0,RP1
.org 0x2A5D
    PUSH16 RP0 ; untitled.c:3038      PUSH16 RP0
.org 0x2A5F
    LD16 RP0,[0x845C] ; untitled.c:3039      LD16 RP0,[c_7079]
.org 0x2A63
    PUSH16 RP0 ; untitled.c:3040      PUSH16 RP0
.org 0x2A65
    LDXI R0,[RP3+2] ; untitled.c:3041      LDXI R0,[RP3+2]
.org 0x2A68
    LDI R1,0x00 ; untitled.c:3042      LDI R1,0
.org 0x2A6B
    LDI R1,0x00 ; untitled.c:3043      LDI R1,0
.org 0x2A6E
    PUSH16 RP0 ; untitled.c:3044      PUSH16 RP0
.org 0x2A70
    LDXI R0,[RP3+3] ; untitled.c:3045      LDXI R0,[RP3+3]
.org 0x2A73
    LDI R1,0x00 ; untitled.c:3046      LDI R1,0
.org 0x2A76
    LDI R1,0x00 ; untitled.c:3047      LDI R1,0
.org 0x2A79
    PUSH16 RP0 ; untitled.c:3048      PUSH16 RP0
.org 0x2A7B
    LD R0,[0x8454] ; untitled.c:3049      LD R0,[c_66616365]
.org 0x2A7F
    LDI R1,0x00 ; untitled.c:3050      LDI R1,0
.org 0x2A82
    LDI R1,0x00 ; untitled.c:3051      LDI R1,0
.org 0x2A85
    PUSH16 RP0 ; untitled.c:3052      PUSH16 RP0
.org 0x2A87
    CALL 0x13D7 ; untitled.c:3053      CALL c_737072697465
.org 0x2A8A
    ADJSP +12 ; untitled.c:3054      ADJSP +12
.org 0x2A8C
    LDI16 RP0,0x0001 ; untitled.c:3056      LDI16 RP0,0x0001
.org 0x2A90
    LDI R1,0x00 ; untitled.c:3057      LDI R1,0
.org 0x2A93
    PUSH16 RP0 ; untitled.c:3058      PUSH16 RP0
.org 0x2A95
    LD16 RP0,[0x8462] ; untitled.c:3059      LD16 RP0,[c_656E656D7931]
.org 0x2A99
    LD16 RP1,[0x8460] ; untitled.c:3060      LD16 RP1,[c_63616D657261]
.org 0x2A9D
    SUB16 RP0,RP1 ; untitled.c:3061      SUB16 RP0,RP1
.org 0x2A9F
    PUSH16 RP0 ; untitled.c:3062      PUSH16 RP0
.org 0x2AA1
    LDI16 RP0,0x00C8 ; untitled.c:3063      LDI16 RP0,0x00C8
.org 0x2AA5
    PUSH16 RP0 ; untitled.c:3064      PUSH16 RP0
.org 0x2AA7
    LDI16 RP0,0x0010 ; untitled.c:3065      LDI16 RP0,0x0010
.org 0x2AAB
    LDI R1,0x00 ; untitled.c:3066      LDI R1,0
.org 0x2AAE
    PUSH16 RP0 ; untitled.c:3067      PUSH16 RP0
.org 0x2AB0
    LDI16 RP0,0x0001 ; untitled.c:3068      LDI16 RP0,0x0001
.org 0x2AB4
    LDI R1,0x00 ; untitled.c:3069      LDI R1,0
.org 0x2AB7
    PUSH16 RP0 ; untitled.c:3070      PUSH16 RP0
.org 0x2AB9
    LDI16 RP0,0x0000 ; untitled.c:3071      LDI16 RP0,0x0000
.org 0x2ABD
    LDI R1,0x00 ; untitled.c:3072      LDI R1,0
.org 0x2AC0
    PUSH16 RP0 ; untitled.c:3073      PUSH16 RP0
.org 0x2AC2
    CALL 0x13D7 ; untitled.c:3074      CALL c_737072697465
.org 0x2AC5
    ADJSP +12 ; untitled.c:3075      ADJSP +12
.org 0x2AC7
    LDI16 RP0,0x0002 ; untitled.c:3077      LDI16 RP0,0x0002
.org 0x2ACB
    LDI R1,0x00 ; untitled.c:3078      LDI R1,0
.org 0x2ACE
    PUSH16 RP0 ; untitled.c:3079      PUSH16 RP0
.org 0x2AD0
    LD16 RP0,[0x8464] ; untitled.c:3080      LD16 RP0,[c_656E656D7932]
.org 0x2AD4
    LD16 RP1,[0x8460] ; untitled.c:3081      LD16 RP1,[c_63616D657261]
.org 0x2AD8
    SUB16 RP0,RP1 ; untitled.c:3082      SUB16 RP0,RP1
.org 0x2ADA
    PUSH16 RP0 ; untitled.c:3083      PUSH16 RP0
.org 0x2ADC
    LDI16 RP0,0x00C8 ; untitled.c:3084      LDI16 RP0,0x00C8
.org 0x2AE0
    PUSH16 RP0 ; untitled.c:3085      PUSH16 RP0
.org 0x2AE2
    LDI16 RP0,0x0010 ; untitled.c:3086      LDI16 RP0,0x0010
.org 0x2AE6
    LDI R1,0x00 ; untitled.c:3087      LDI R1,0
.org 0x2AE9
    PUSH16 RP0 ; untitled.c:3088      PUSH16 RP0
.org 0x2AEB
    LDI16 RP0,0x0001 ; untitled.c:3089      LDI16 RP0,0x0001
.org 0x2AEF
    LDI R1,0x00 ; untitled.c:3090      LDI R1,0
.org 0x2AF2
    PUSH16 RP0 ; untitled.c:3091      PUSH16 RP0
.org 0x2AF4
    LDI16 RP0,0x0000 ; untitled.c:3092      LDI16 RP0,0x0000
.org 0x2AF8
    LDI R1,0x00 ; untitled.c:3093      LDI R1,0
.org 0x2AFB
    PUSH16 RP0 ; untitled.c:3094      PUSH16 RP0
.org 0x2AFD
    CALL 0x13D7 ; untitled.c:3095      CALL c_737072697465
.org 0x2B00
    ADJSP +12 ; untitled.c:3096      ADJSP +12
.org 0x2B02
    LDI16 RP0,0x0001 ; untitled.c:3098      LDI16 RP0,0x0001
.org 0x2B06
    LDI R1,0x00 ; untitled.c:3099      LDI R1,0
.org 0x2B09
    STXI [RP3+1],R0 ; untitled.c:3100      STXI [RP3+1],R0
.org 0x2B0C
    LDI16 RP0,0x0000 ; untitled.c:3102      LDI16 RP0,0x0000
.org 0x2B10
    LDI R1,0x00 ; untitled.c:3103      LDI R1,0
.org 0x2B13
    STXI [RP3+0],R0 ; untitled.c:3104      STXI [RP3+0],R0
.org 0x2B16
    JMP 0x2BD7 ; untitled.c:3105      JMP L_332
.org 0x2B19
    LDI16 RP0,0x8476 ; untitled.c:3108      LDI16 RP0,c_67656D5F636F6C756D6E
.org 0x2B1D
    LDXI R2,[RP3+0] ; untitled.c:3109      LDXI R2,[RP3+0]
.org 0x2B20
    LDI R3,0x00 ; untitled.c:3110      LDI R3,0
.org 0x2B23
    ADD16 RP0,RP1 ; untitled.c:3111      ADD16 RP0,RP1
.org 0x2B25
    LDX R0,[RP0] ; untitled.c:3112      LDX R0,[RP0]
.org 0x2B27
    LDI R1,0x00 ; untitled.c:3113      LDI R1,0
.org 0x2B2A
    SHL R0 ; untitled.c:3114      SHL R0
.org 0x2B2C
    RCL R1 ; untitled.c:3115      RCL R1
.org 0x2B2E
    SHL R0 ; untitled.c:3116      SHL R0
.org 0x2B30
    RCL R1 ; untitled.c:3117      RCL R1
.org 0x2B32
    SHL R0 ; untitled.c:3118      SHL R0
.org 0x2B34
    RCL R1 ; untitled.c:3119      RCL R1
.org 0x2B36
    STXI16 [RP3+4],RP0 ; untitled.c:3120      STXI16 [RP3+4],RP0
.org 0x2B39
    LDI16 RP0,0x0001 ; untitled.c:3122      LDI16 RP0,0x0001
.org 0x2B3D
    LDI R1,0x00 ; untitled.c:3123      LDI R1,0
.org 0x2B40
    STXI [RP3+3],R0 ; untitled.c:3124      STXI [RP3+3],R0
.org 0x2B43
    LDXI R0,[RP3+1] ; untitled.c:3125      LDXI R0,[RP3+1]
.org 0x2B46
    LDI R1,0x00 ; untitled.c:3126      LDI R1,0
.org 0x2B49
    LD R2,[0x8450] ; untitled.c:3127      LD R2,[c_636F6C6C6563746564]
.org 0x2B4D
    LDI R3,0x00 ; untitled.c:3128      LDI R3,0
.org 0x2B50
    AND R0,R2 ; untitled.c:3129      AND R0,R2
.org 0x2B52
    AND R1,R3 ; untitled.c:3130      AND R1,R3
.org 0x2B54
    OR R0,R1 ; untitled.c:3131      OR R0,R1
.org 0x2B56
    BEQ +10 ; untitled.c:3132      BEQ L_334
.org 0x2B58
    LDI16 RP0,0x0000 ; untitled.c:3134      LDI16 RP0,0x0000
.org 0x2B5C
    LDI R1,0x00 ; untitled.c:3135      LDI R1,0
.org 0x2B5F
    STXI [RP3+3],R0 ; untitled.c:3136      STXI [RP3+3],R0
.org 0x2B62
    LDI16 RP0,0x0003 ; untitled.c:3139      LDI16 RP0,0x0003
.org 0x2B66
    LDXI R2,[RP3+0] ; untitled.c:3140      LDXI R2,[RP3+0]
.org 0x2B69
    LDI R3,0x00 ; untitled.c:3141      LDI R3,0
.org 0x2B6C
    ADD16 RP0,RP1 ; untitled.c:3142      ADD16 RP0,RP1
.org 0x2B6E
    LDI R1,0x00 ; untitled.c:3143      LDI R1,0
.org 0x2B71
    LDI R1,0x00 ; untitled.c:3144      LDI R1,0
.org 0x2B74
    PUSH16 RP0 ; untitled.c:3145      PUSH16 RP0
.org 0x2B76
    LDXI16 RP0,[RP3+4] ; untitled.c:3146      LDXI16 RP0,[RP3+4]
.org 0x2B79
    LD16 RP1,[0x8460] ; untitled.c:3147      LD16 RP1,[c_63616D657261]
.org 0x2B7D
    SUB16 RP0,RP1 ; untitled.c:3148      SUB16 RP0,RP1
.org 0x2B7F
    PUSH16 RP0 ; untitled.c:3149      PUSH16 RP0
.org 0x2B81
    LDI16 RP0,0x847B ; untitled.c:3150      LDI16 RP0,c_67656D5F79
.org 0x2B85
    LDXI R2,[RP3+0] ; untitled.c:3151      LDXI R2,[RP3+0]
.org 0x2B88
    LDI R3,0x00 ; untitled.c:3152      LDI R3,0
.org 0x2B8B
    ADD16 RP0,RP1 ; untitled.c:3153      ADD16 RP0,RP1
.org 0x2B8D
    LDX R0,[RP0] ; untitled.c:3154      LDX R0,[RP0]
.org 0x2B8F
    LDI R1,0x00 ; untitled.c:3155      LDI R1,0
.org 0x2B92
    PUSH16 RP0 ; untitled.c:3156      PUSH16 RP0
.org 0x2B94
    LDI16 RP0,0x0011 ; untitled.c:3157      LDI16 RP0,0x0011
.org 0x2B98
    LDI R1,0x00 ; untitled.c:3158      LDI R1,0
.org 0x2B9B
    PUSH16 RP0 ; untitled.c:3159      PUSH16 RP0
.org 0x2B9D
    LDXI R0,[RP3+3] ; untitled.c:3160      LDXI R0,[RP3+3]
.org 0x2BA0
    LDI R1,0x00 ; untitled.c:3161      LDI R1,0
.org 0x2BA3
    LDI R1,0x00 ; untitled.c:3162      LDI R1,0
.org 0x2BA6
    PUSH16 RP0 ; untitled.c:3163      PUSH16 RP0
.org 0x2BA8
    LDI16 RP0,0x0000 ; untitled.c:3164      LDI16 RP0,0x0000
.org 0x2BAC
    LDI R1,0x00 ; untitled.c:3165      LDI R1,0
.org 0x2BAF
    PUSH16 RP0 ; untitled.c:3166      PUSH16 RP0
.org 0x2BB1
    CALL 0x13D7 ; untitled.c:3167      CALL c_737072697465
.org 0x2BB4
    ADJSP +12 ; untitled.c:3168      ADJSP +12
.org 0x2BB6
    LDXI R0,[RP3+1] ; untitled.c:3170      LDXI R0,[RP3+1]
.org 0x2BB9
    LDI R1,0x00 ; untitled.c:3171      LDI R1,0
.org 0x2BBC
    SHL R0 ; untitled.c:3172      SHL R0
.org 0x2BBE
    RCL R1 ; untitled.c:3173      RCL R1
.org 0x2BC0
    LDI R1,0x00 ; untitled.c:3174      LDI R1,0
.org 0x2BC3
    LDI R1,0x00 ; untitled.c:3175      LDI R1,0
.org 0x2BC6
    STXI [RP3+1],R0 ; untitled.c:3176      STXI [RP3+1],R0
.org 0x2BC9
    LDXI R0,[RP3+0] ; untitled.c:3180      LDXI R0,[RP3+0]
.org 0x2BCC
    LDI R1,0x00 ; untitled.c:3181      LDI R1,0
.org 0x2BCF
    INC16 RP0 ; untitled.c:3182      INC16 RP0
.org 0x2BD1
    LDI R1,0x00 ; untitled.c:3183      LDI R1,0
.org 0x2BD4
    STXI [RP3+0],R0 ; untitled.c:3184      STXI [RP3+0],R0
.org 0x2BD7
    LDXI R0,[RP3+0] ; untitled.c:3186      LDXI R0,[RP3+0]
.org 0x2BDA
    LDI R1,0x00 ; untitled.c:3187      LDI R1,0
.org 0x2BDD
    LDI16 RP1,0x0005 ; untitled.c:3188      LDI16 RP1,0x0005
.org 0x2BE1
    CMP16 RP0,RP1 ; untitled.c:3189      CMP16 RP0,RP1
.org 0x2BE3
    BGE +3 ; untitled.c:3190      BGE +3
.org 0x2BE5
    JMP 0x2B19 ; untitled.c:3191      JMP L_329
.org 0x2BE8
    LDI16 RP0,0x0001 ; untitled.c:3195      LDI16 RP0,0x0001
.org 0x2BEC
    LDI R1,0x00 ; untitled.c:3196      LDI R1,0
.org 0x2BEF
    STXI [RP3+3],R0 ; untitled.c:3197      STXI [RP3+3],R0
.org 0x2BF2
    LD R0,[0x844F] ; untitled.c:3198      LD R0,[c_6372797374616C73]
.org 0x2BF6
    LDI R1,0x00 ; untitled.c:3199      LDI R1,0
.org 0x2BF9
    LDI16 RP1,0x0003 ; untitled.c:3200      LDI16 RP1,0x0003
.org 0x2BFD
    CMP16 RP0,RP1 ; untitled.c:3201      CMP16 RP0,RP1
.org 0x2BFF
    BGE +25 ; untitled.c:3202      BGE L_338
.org 0x2C01
    LD R0,[0x8455] ; untitled.c:3204      LD R0,[c_7469636B]
.org 0x2C05
    LDI R1,0x00 ; untitled.c:3205      LDI R1,0
.org 0x2C08
    ANDI R0,0x08 ; untitled.c:3206      ANDI R0,8
.org 0x2C0B
    LDI R1,0x00 ; untitled.c:3207      LDI R1,0
.org 0x2C0E
    OR R0,R1 ; untitled.c:3208      OR R0,R1
.org 0x2C10
    LDI16 RP0,0x0000 ; untitled.c:3209      LDI16 RP0,0
.org 0x2C14
    BEQ +2 ; untitled.c:3210      BEQ +2
.org 0x2C16
    INC16 RP0 ; untitled.c:3211      INC16 RP0
.org 0x2C18
    JR +4 ; untitled.c:3212      JR L_339
.org 0x2C1A
    LDI16 RP0,0x0000 ; untitled.c:3214      LDI16 RP0,0
.org 0x2C1E
    OR R0,R1 ; untitled.c:3216      OR R0,R1
.org 0x2C20
    BEQ +10 ; untitled.c:3217      BEQ L_336
.org 0x2C22
    LDI16 RP0,0x0000 ; untitled.c:3219      LDI16 RP0,0x0000
.org 0x2C26
    LDI R1,0x00 ; untitled.c:3220      LDI R1,0
.org 0x2C29
    STXI [RP3+3],R0 ; untitled.c:3221      STXI [RP3+3],R0
.org 0x2C2C
    LDI16 RP0,0x0008 ; untitled.c:3224      LDI16 RP0,0x0008
.org 0x2C30
    LDI R1,0x00 ; untitled.c:3225      LDI R1,0
.org 0x2C33
    PUSH16 RP0 ; untitled.c:3226      PUSH16 RP0
.org 0x2C35
    LDI16 RP0,0x01F0 ; untitled.c:3227      LDI16 RP0,0x01F0
.org 0x2C39
    LD16 RP1,[0x8460] ; untitled.c:3228      LD16 RP1,[c_63616D657261]
.org 0x2C3D
    SUB16 RP0,RP1 ; untitled.c:3229      SUB16 RP0,RP1
.org 0x2C3F
    PUSH16 RP0 ; untitled.c:3230      PUSH16 RP0
.org 0x2C41
    LDI16 RP0,0x00C2 ; untitled.c:3231      LDI16 RP0,0x00C2
.org 0x2C45
    PUSH16 RP0 ; untitled.c:3232      PUSH16 RP0
.org 0x2C47
    LDI16 RP0,0x0012 ; untitled.c:3233      LDI16 RP0,0x0012
.org 0x2C4B
    LDI R1,0x00 ; untitled.c:3234      LDI R1,0
.org 0x2C4E
    PUSH16 RP0 ; untitled.c:3235      PUSH16 RP0
.org 0x2C50
    LDXI R0,[RP3+3] ; untitled.c:3236      LDXI R0,[RP3+3]
.org 0x2C53
    LDI R1,0x00 ; untitled.c:3237      LDI R1,0
.org 0x2C56
    LDI R1,0x00 ; untitled.c:3238      LDI R1,0
.org 0x2C59
    PUSH16 RP0 ; untitled.c:3239      PUSH16 RP0
.org 0x2C5B
    LDI16 RP0,0x0000 ; untitled.c:3240      LDI16 RP0,0x0000
.org 0x2C5F
    LDI R1,0x00 ; untitled.c:3241      LDI R1,0
.org 0x2C62
    PUSH16 RP0 ; untitled.c:3242      PUSH16 RP0
.org 0x2C64
    CALL 0x13D7 ; untitled.c:3243      CALL c_737072697465
.org 0x2C67
    ADJSP +12 ; untitled.c:3244      ADJSP +12
.org 0x2C69
    LDI16 RP0,0x0009 ; untitled.c:3246      LDI16 RP0,0x0009
.org 0x2C6D
    LDI R1,0x00 ; untitled.c:3247      LDI R1,0
.org 0x2C70
    PUSH16 RP0 ; untitled.c:3248      PUSH16 RP0
.org 0x2C72
    LDI16 RP0,0x0008 ; untitled.c:3249      LDI16 RP0,0x0008
.org 0x2C76
    PUSH16 RP0 ; untitled.c:3250      PUSH16 RP0
.org 0x2C78
    LDI16 RP0,0x0008 ; untitled.c:3251      LDI16 RP0,0x0008
.org 0x2C7C
    PUSH16 RP0 ; untitled.c:3252      PUSH16 RP0
.org 0x2C7E
    LDI16 RP0,0x004C ; untitled.c:3253      LDI16 RP0,0x004C
.org 0x2C82
    LDI R1,0x00 ; untitled.c:3254      LDI R1,0
.org 0x2C85
    PUSH16 RP0 ; untitled.c:3255      PUSH16 RP0
.org 0x2C87
    CALL 0x125E ; untitled.c:3256      CALL c_676C797068
.org 0x2C8A
    ADJSP +2 ; untitled.c:3257      ADJSP +2
.org 0x2C8C
    LDI R1,0x00 ; untitled.c:3258      LDI R1,0
.org 0x2C8F
    PUSH16 RP0 ; untitled.c:3259      PUSH16 RP0
.org 0x2C91
    LDI16 RP0,0x0001 ; untitled.c:3260      LDI16 RP0,0x0001
.org 0x2C95
    LDI R1,0x00 ; untitled.c:3261      LDI R1,0
.org 0x2C98
    PUSH16 RP0 ; untitled.c:3262      PUSH16 RP0
.org 0x2C9A
    LDI16 RP0,0x0000 ; untitled.c:3263      LDI16 RP0,0x0000
.org 0x2C9E
    LDI R1,0x00 ; untitled.c:3264      LDI R1,0
.org 0x2CA1
    PUSH16 RP0 ; untitled.c:3265      PUSH16 RP0
.org 0x2CA3
    CALL 0x13D7 ; untitled.c:3266      CALL c_737072697465
.org 0x2CA6
    ADJSP +12 ; untitled.c:3267      ADJSP +12
.org 0x2CA8
    LDI16 RP0,0x000A ; untitled.c:3269      LDI16 RP0,0x000A
.org 0x2CAC
    LDI R1,0x00 ; untitled.c:3270      LDI R1,0
.org 0x2CAF
    PUSH16 RP0 ; untitled.c:3271      PUSH16 RP0
.org 0x2CB1
    LDI16 RP0,0x0010 ; untitled.c:3272      LDI16 RP0,0x0010
.org 0x2CB5
    PUSH16 RP0 ; untitled.c:3273      PUSH16 RP0
.org 0x2CB7
    LDI16 RP0,0x0008 ; untitled.c:3274      LDI16 RP0,0x0008
.org 0x2CBB
    PUSH16 RP0 ; untitled.c:3275      PUSH16 RP0
.org 0x2CBD
    LDI16 RP0,0x003B ; untitled.c:3276      LDI16 RP0,0x003B
.org 0x2CC1
    LD R2,[0x844D] ; untitled.c:3277      LD R2,[c_6C6576656C]
.org 0x2CC5
    LDI R3,0x00 ; untitled.c:3278      LDI R3,0
.org 0x2CC8
    ADD16 RP0,RP1 ; untitled.c:3279      ADD16 RP0,RP1
.org 0x2CCA
    LDI R1,0x00 ; untitled.c:3280      LDI R1,0
.org 0x2CCD
    LDI R1,0x00 ; untitled.c:3281      LDI R1,0
.org 0x2CD0
    PUSH16 RP0 ; untitled.c:3282      PUSH16 RP0
.org 0x2CD2
    LDI16 RP0,0x0001 ; untitled.c:3283      LDI16 RP0,0x0001
.org 0x2CD6
    LDI R1,0x00 ; untitled.c:3284      LDI R1,0
.org 0x2CD9
    PUSH16 RP0 ; untitled.c:3285      PUSH16 RP0
.org 0x2CDB
    LDI16 RP0,0x0000 ; untitled.c:3286      LDI16 RP0,0x0000
.org 0x2CDF
    LDI R1,0x00 ; untitled.c:3287      LDI R1,0
.org 0x2CE2
    PUSH16 RP0 ; untitled.c:3288      PUSH16 RP0
.org 0x2CE4
    CALL 0x13D7 ; untitled.c:3289      CALL c_737072697465
.org 0x2CE7
    ADJSP +12 ; untitled.c:3290      ADJSP +12
.org 0x2CE9
    LDI16 RP0,0x000B ; untitled.c:3292      LDI16 RP0,0x000B
.org 0x2CED
    LDI R1,0x00 ; untitled.c:3293      LDI R1,0
.org 0x2CF0
    PUSH16 RP0 ; untitled.c:3294      PUSH16 RP0
.org 0x2CF2
    LDI16 RP0,0x0034 ; untitled.c:3295      LDI16 RP0,0x0034
.org 0x2CF6
    PUSH16 RP0 ; untitled.c:3296      PUSH16 RP0
.org 0x2CF8
    LDI16 RP0,0x0008 ; untitled.c:3297      LDI16 RP0,0x0008
.org 0x2CFC
    PUSH16 RP0 ; untitled.c:3298      PUSH16 RP0
.org 0x2CFE
    LDI16 RP0,0x0011 ; untitled.c:3299      LDI16 RP0,0x0011
.org 0x2D02
    LDI R1,0x00 ; untitled.c:3300      LDI R1,0
.org 0x2D05
    PUSH16 RP0 ; untitled.c:3301      PUSH16 RP0
.org 0x2D07
    LDI16 RP0,0x0001 ; untitled.c:3302      LDI16 RP0,0x0001
.org 0x2D0B
    LDI R1,0x00 ; untitled.c:3303      LDI R1,0
.org 0x2D0E
    PUSH16 RP0 ; untitled.c:3304      PUSH16 RP0
.org 0x2D10
    LDI16 RP0,0x0000 ; untitled.c:3305      LDI16 RP0,0x0000
.org 0x2D14
    LDI R1,0x00 ; untitled.c:3306      LDI R1,0
.org 0x2D17
    PUSH16 RP0 ; untitled.c:3307      PUSH16 RP0
.org 0x2D19
    CALL 0x13D7 ; untitled.c:3308      CALL c_737072697465
.org 0x2D1C
    ADJSP +12 ; untitled.c:3309      ADJSP +12
.org 0x2D1E
    LDI16 RP0,0x000C ; untitled.c:3311      LDI16 RP0,0x000C
.org 0x2D22
    LDI R1,0x00 ; untitled.c:3312      LDI R1,0
.org 0x2D25
    PUSH16 RP0 ; untitled.c:3313      PUSH16 RP0
.org 0x2D27
    LDI16 RP0,0x003E ; untitled.c:3314      LDI16 RP0,0x003E
.org 0x2D2B
    PUSH16 RP0 ; untitled.c:3315      PUSH16 RP0
.org 0x2D2D
    LDI16 RP0,0x0008 ; untitled.c:3316      LDI16 RP0,0x0008
.org 0x2D31
    PUSH16 RP0 ; untitled.c:3317      PUSH16 RP0
.org 0x2D33
    LDI16 RP0,0x003A ; untitled.c:3318      LDI16 RP0,0x003A
.org 0x2D37
    LD R2,[0x844F] ; untitled.c:3319      LD R2,[c_6372797374616C73]
.org 0x2D3B
    LDI R3,0x00 ; untitled.c:3320      LDI R3,0
.org 0x2D3E
    ADD16 RP0,RP1 ; untitled.c:3321      ADD16 RP0,RP1
.org 0x2D40
    LDI R1,0x00 ; untitled.c:3322      LDI R1,0
.org 0x2D43
    LDI R1,0x00 ; untitled.c:3323      LDI R1,0
.org 0x2D46
    PUSH16 RP0 ; untitled.c:3324      PUSH16 RP0
.org 0x2D48
    LDI16 RP0,0x0001 ; untitled.c:3325      LDI16 RP0,0x0001
.org 0x2D4C
    LDI R1,0x00 ; untitled.c:3326      LDI R1,0
.org 0x2D4F
    PUSH16 RP0 ; untitled.c:3327      PUSH16 RP0
.org 0x2D51
    LDI16 RP0,0x0000 ; untitled.c:3328      LDI16 RP0,0x0000
.org 0x2D55
    LDI R1,0x00 ; untitled.c:3329      LDI R1,0
.org 0x2D58
    PUSH16 RP0 ; untitled.c:3330      PUSH16 RP0
.org 0x2D5A
    CALL 0x13D7 ; untitled.c:3331      CALL c_737072697465
.org 0x2D5D
    ADJSP +12 ; untitled.c:3332      ADJSP +12
.org 0x2D5F
    LDI16 RP0,0x000D ; untitled.c:3334      LDI16 RP0,0x000D
.org 0x2D63
    LDI R1,0x00 ; untitled.c:3335      LDI R1,0
.org 0x2D66
    PUSH16 RP0 ; untitled.c:3336      PUSH16 RP0
.org 0x2D68
    LDI16 RP0,0x0064 ; untitled.c:3337      LDI16 RP0,0x0064
.org 0x2D6C
    PUSH16 RP0 ; untitled.c:3338      PUSH16 RP0
.org 0x2D6E
    LDI16 RP0,0x0008 ; untitled.c:3339      LDI16 RP0,0x0008
.org 0x2D72
    PUSH16 RP0 ; untitled.c:3340      PUSH16 RP0
.org 0x2D74
    LDI16 RP0,0x0013 ; untitled.c:3341      LDI16 RP0,0x0013
.org 0x2D78
    LDI R1,0x00 ; untitled.c:3342      LDI R1,0
.org 0x2D7B
    PUSH16 RP0 ; untitled.c:3343      PUSH16 RP0
.org 0x2D7D
    LDI16 RP0,0x0001 ; untitled.c:3344      LDI16 RP0,0x0001
.org 0x2D81
    LDI R1,0x00 ; untitled.c:3345      LDI R1,0
.org 0x2D84
    PUSH16 RP0 ; untitled.c:3346      PUSH16 RP0
.org 0x2D86
    LDI16 RP0,0x0000 ; untitled.c:3347      LDI16 RP0,0x0000
.org 0x2D8A
    LDI R1,0x00 ; untitled.c:3348      LDI R1,0
.org 0x2D8D
    PUSH16 RP0 ; untitled.c:3349      PUSH16 RP0
.org 0x2D8F
    CALL 0x13D7 ; untitled.c:3350      CALL c_737072697465
.org 0x2D92
    ADJSP +12 ; untitled.c:3351      ADJSP +12
.org 0x2D94
    LDI16 RP0,0x000E ; untitled.c:3353      LDI16 RP0,0x000E
.org 0x2D98
    LDI R1,0x00 ; untitled.c:3354      LDI R1,0
.org 0x2D9B
    PUSH16 RP0 ; untitled.c:3355      PUSH16 RP0
.org 0x2D9D
    LDI16 RP0,0x006E ; untitled.c:3356      LDI16 RP0,0x006E
.org 0x2DA1
    PUSH16 RP0 ; untitled.c:3357      PUSH16 RP0
.org 0x2DA3
    LDI16 RP0,0x0008 ; untitled.c:3358      LDI16 RP0,0x0008
.org 0x2DA7
    PUSH16 RP0 ; untitled.c:3359      PUSH16 RP0
.org 0x2DA9
    LDI16 RP0,0x003A ; untitled.c:3360      LDI16 RP0,0x003A
.org 0x2DAD
    LD R2,[0x844E] ; untitled.c:3361      LD R2,[c_6C69766573]
.org 0x2DB1
    LDI R3,0x00 ; untitled.c:3362      LDI R3,0
.org 0x2DB4
    ADD16 RP0,RP1 ; untitled.c:3363      ADD16 RP0,RP1
.org 0x2DB6
    LDI R1,0x00 ; untitled.c:3364      LDI R1,0
.org 0x2DB9
    LDI R1,0x00 ; untitled.c:3365      LDI R1,0
.org 0x2DBC
    PUSH16 RP0 ; untitled.c:3366      PUSH16 RP0
.org 0x2DBE
    LDI16 RP0,0x0001 ; untitled.c:3367      LDI16 RP0,0x0001
.org 0x2DC2
    LDI R1,0x00 ; untitled.c:3368      LDI R1,0
.org 0x2DC5
    PUSH16 RP0 ; untitled.c:3369      PUSH16 RP0
.org 0x2DC7
    LDI16 RP0,0x0000 ; untitled.c:3370      LDI16 RP0,0x0000
.org 0x2DCB
    LDI R1,0x00 ; untitled.c:3371      LDI R1,0
.org 0x2DCE
    PUSH16 RP0 ; untitled.c:3372      PUSH16 RP0
.org 0x2DD0
    CALL 0x13D7 ; untitled.c:3373      CALL c_737072697465
.org 0x2DD3
    ADJSP +12 ; untitled.c:3374      ADJSP +12
.org 0x2DD5
    LDI16 RP0,0x0000 ; untitled.c:3376      LDI16 RP0,0
.org 0x2DD9
    LDI16 RP1,0x0012 ; untitled.c:3378      LDI16 RP1,18
.org 0x2DDD
    ADD16 RP3,RP1 ; untitled.c:3379      ADD16 RP3,RP1
.org 0x2DDF
    RET ; untitled.c:3380      RET
.org 0x2DE0
    LDI16 RP1,0x0010 ; untitled.c:3384      LDI16 RP1,16
.org 0x2DE4
    SUB16 RP3,RP1 ; untitled.c:3385      SUB16 RP3,RP1
.org 0x2DE6
    LDI16 RP1,0xA000 ; untitled.c:3386      LDI16 RP1,0xA000
.org 0x2DEA
    CMP16 RP3,RP1 ; untitled.c:3387      CMP16 RP3,RP1
.org 0x2DEC
    BHS +3 ; untitled.c:3388      BHS +3
.org 0x2DEE
    JMP 0x301C ; untitled.c:3389      JMP __frame_fault
.org 0x2DF1
    LDI16 RP0,0xF100 ; untitled.c:3396      LDI16 RP0,0xF100
.org 0x2DF5
    PUSH16 RP0 ; untitled.c:3397      PUSH16 RP0
.org 0x2DF7
    LDI16 RP0,0x0000 ; untitled.c:3398      LDI16 RP0,0x0000
.org 0x2DFB
    LDI R1,0x00 ; untitled.c:3399      LDI R1,0
.org 0x2DFE
    POP16 RP1 ; untitled.c:3400      POP16 RP1
.org 0x2E00
    STX [RP1],R0 ; untitled.c:3401      STX [RP1],R0
.org 0x2E02
    LDI16 RP0,0xF107 ; untitled.c:3402      LDI16 RP0,0xF107
.org 0x2E06
    PUSH16 RP0 ; untitled.c:3403      PUSH16 RP0
.org 0x2E08
    LDI16 RP0,0x0001 ; untitled.c:3404      LDI16 RP0,0x0001
.org 0x2E0C
    LDI R1,0x00 ; untitled.c:3405      LDI R1,0
.org 0x2E0F
    POP16 RP1 ; untitled.c:3406      POP16 RP1
.org 0x2E11
    STX [RP1],R0 ; untitled.c:3407      STX [RP1],R0
.org 0x2E13
    CALL 0x1530 ; untitled.c:3408      CALL c_6C6F61645F617274
.org 0x2E16
    LDI16 RP0,0xF200 ; untitled.c:3410      LDI16 RP0,0xF200
.org 0x2E1A
    PUSH16 RP0 ; untitled.c:3411      PUSH16 RP0
.org 0x2E1C
    LDI16 RP0,0x0001 ; untitled.c:3412      LDI16 RP0,0x0001
.org 0x2E20
    LDI R1,0x00 ; untitled.c:3413      LDI R1,0
.org 0x2E23
    POP16 RP1 ; untitled.c:3414      POP16 RP1
.org 0x2E25
    STX [RP1],R0 ; untitled.c:3415      STX [RP1],R0
.org 0x2E27
    LDI16 RP0,0xF201 ; untitled.c:3416      LDI16 RP0,0xF201
.org 0x2E2B
    PUSH16 RP0 ; untitled.c:3417      PUSH16 RP0
.org 0x2E2D
    LDI16 RP0,0x00E6 ; untitled.c:3418      LDI16 RP0,0x00E6
.org 0x2E31
    LDI R1,0x00 ; untitled.c:3419      LDI R1,0
.org 0x2E34
    POP16 RP1 ; untitled.c:3420      POP16 RP1
.org 0x2E36
    STX [RP1],R0 ; untitled.c:3421      STX [RP1],R0
.org 0x2E38
    LDI16 RP0,0x0000 ; untitled.c:3423      LDI16 RP0,0x0000
.org 0x2E3C
    LDI R1,0x00 ; untitled.c:3424      LDI R1,0
.org 0x2E3F
    PUSH16 RP0 ; untitled.c:3425      PUSH16 RP0
.org 0x2E41
    LDI16 RP0,0x00BE ; untitled.c:3426      LDI16 RP0,0x00BE
.org 0x2E45
    LDI R1,0x00 ; untitled.c:3427      LDI R1,0
.org 0x2E48
    PUSH16 RP0 ; untitled.c:3428      PUSH16 RP0
.org 0x2E4A
    LDI16 RP0,0x005C ; untitled.c:3429      LDI16 RP0,0x005C
.org 0x2E4E
    LDI R1,0x00 ; untitled.c:3430      LDI R1,0
.org 0x2E51
    PUSH16 RP0 ; untitled.c:3431      PUSH16 RP0
.org 0x2E53
    LDI16 RP0,0x0010 ; untitled.c:3432      LDI16 RP0,0x0010
.org 0x2E57
    LDI R1,0x00 ; untitled.c:3433      LDI R1,0
.org 0x2E5A
    PUSH16 RP0 ; untitled.c:3434      PUSH16 RP0
.org 0x2E5C
    LDI16 RP0,0x0023 ; untitled.c:3435      LDI16 RP0,0x0023
.org 0x2E60
    LDI R1,0x00 ; untitled.c:3436      LDI R1,0
.org 0x2E63
    PUSH16 RP0 ; untitled.c:3437      PUSH16 RP0
.org 0x2E65
    CALL 0x1CE6 ; untitled.c:3438      CALL c_766F696365
.org 0x2E68
    ADJSP +10 ; untitled.c:3439      ADJSP +10
.org 0x2E6A
    LDI16 RP0,0x0001 ; untitled.c:3440      LDI16 RP0,0x0001
.org 0x2E6E
    LDI R1,0x00 ; untitled.c:3441      LDI R1,0
.org 0x2E71
    PUSH16 RP0 ; untitled.c:3442      PUSH16 RP0
.org 0x2E73
    LDI16 RP0,0x0080 ; untitled.c:3443      LDI16 RP0,0x0080
.org 0x2E77
    LDI R1,0x00 ; untitled.c:3444      LDI R1,0
.org 0x2E7A
    PUSH16 RP0 ; untitled.c:3445      PUSH16 RP0
.org 0x2E7C
    LDI16 RP0,0x00AC ; untitled.c:3446      LDI16 RP0,0x00AC
.org 0x2E80
    LDI R1,0x00 ; untitled.c:3447      LDI R1,0
.org 0x2E83
    PUSH16 RP0 ; untitled.c:3448      PUSH16 RP0
.org 0x2E85
    LDI16 RP0,0x0020 ; untitled.c:3449      LDI16 RP0,0x0020
.org 0x2E89
    LDI R1,0x00 ; untitled.c:3450      LDI R1,0
.org 0x2E8C
    PUSH16 RP0 ; untitled.c:3451      PUSH16 RP0
.org 0x2E8E
    LDI16 RP0,0x0037 ; untitled.c:3452      LDI16 RP0,0x0037
.org 0x2E92
    LDI R1,0x00 ; untitled.c:3453      LDI R1,0
.org 0x2E95
    PUSH16 RP0 ; untitled.c:3454      PUSH16 RP0
.org 0x2E97
    CALL 0x1CE6 ; untitled.c:3455      CALL c_766F696365
.org 0x2E9A
    ADJSP +10 ; untitled.c:3456      ADJSP +10
.org 0x2E9C
    LDI16 RP0,0x0002 ; untitled.c:3457      LDI16 RP0,0x0002
.org 0x2EA0
    LDI R1,0x00 ; untitled.c:3458      LDI R1,0
.org 0x2EA3
    PUSH16 RP0 ; untitled.c:3459      PUSH16 RP0
.org 0x2EA5
    LDI16 RP0,0x00B9 ; untitled.c:3460      LDI16 RP0,0x00B9
.org 0x2EA9
    LDI R1,0x00 ; untitled.c:3461      LDI R1,0
.org 0x2EAC
    PUSH16 RP0 ; untitled.c:3462      PUSH16 RP0
.org 0x2EAE
    LDI16 RP0,0x0080 ; untitled.c:3463      LDI16 RP0,0x0080
.org 0x2EB2
    LDI R1,0x00 ; untitled.c:3464      LDI R1,0
.org 0x2EB5
    PUSH16 RP0 ; untitled.c:3465      PUSH16 RP0
.org 0x2EB7
    LDI16 RP0,0x0030 ; untitled.c:3466      LDI16 RP0,0x0030
.org 0x2EBB
    LDI R1,0x00 ; untitled.c:3467      LDI R1,0
.org 0x2EBE
    PUSH16 RP0 ; untitled.c:3468      PUSH16 RP0
.org 0x2EC0
    LDI16 RP0,0x0041 ; untitled.c:3469      LDI16 RP0,0x0041
.org 0x2EC4
    LDI R1,0x00 ; untitled.c:3470      LDI R1,0
.org 0x2EC7
    PUSH16 RP0 ; untitled.c:3471      PUSH16 RP0
.org 0x2EC9
    CALL 0x1CE6 ; untitled.c:3472      CALL c_766F696365
.org 0x2ECC
    ADJSP +10 ; untitled.c:3473      ADJSP +10
.org 0x2ECE
    CALL 0x20B1 ; untitled.c:3475      CALL c_7469746C65
.org 0x2ED1
    JMP 0x3000 ; untitled.c:3477      JMP L_351
.org 0x2ED4
    JR +0 ; untitled.c:3480      JR L_357
.org 0x2ED6
    LDI16 RP0,0xF101 ; untitled.c:3485      LDI16 RP0,0xF101
.org 0x2EDA
    LDX R0,[RP0] ; untitled.c:3486      LDX R0,[RP0]
.org 0x2EDC
    LDI R1,0x00 ; untitled.c:3487      LDI R1,0
.org 0x2EDF
    ANDI R0,0x01 ; untitled.c:3488      ANDI R0,1
.org 0x2EE2
    LDI R1,0x00 ; untitled.c:3489      LDI R1,0
.org 0x2EE5
    OR R0,R1 ; untitled.c:3490      OR R0,R1
.org 0x2EE7
    BNE -19 ; untitled.c:3491      BNE L_354
.org 0x2EE9
    JR +0 ; untitled.c:3496      JR L_363
.org 0x2EEB
    LDI16 RP0,0xF101 ; untitled.c:3501      LDI16 RP0,0xF101
.org 0x2EEF
    LDX R0,[RP0] ; untitled.c:3502      LDX R0,[RP0]
.org 0x2EF1
    LDI R1,0x00 ; untitled.c:3503      LDI R1,0
.org 0x2EF4
    ANDI R0,0x01 ; untitled.c:3504      ANDI R0,1
.org 0x2EF7
    LDI R1,0x00 ; untitled.c:3505      LDI R1,0
.org 0x2EFA
    OR R0,R1 ; untitled.c:3506      OR R0,R1
.org 0x2EFC
    LDI16 RP0,0x0000 ; untitled.c:3507      LDI16 RP0,0
.org 0x2F00
    BNE +2 ; untitled.c:3508      BNE +2
.org 0x2F02
    INC16 RP0 ; untitled.c:3509      INC16 RP0
.org 0x2F04
    OR R0,R1 ; untitled.c:3510      OR R0,R1
.org 0x2F06
    BNE -29 ; untitled.c:3511      BNE L_360
.org 0x2F08
    LD R0,[0x8455] ; untitled.c:3516      LD R0,[c_7469636B]
.org 0x2F0C
    LDI R1,0x00 ; untitled.c:3517      LDI R1,0
.org 0x2F0F
    INC16 RP0 ; untitled.c:3518      INC16 RP0
.org 0x2F11
    LDI R1,0x00 ; untitled.c:3519      LDI R1,0
.org 0x2F14
    ST [0x8455],R0 ; untitled.c:3520      ST [c_7469636B+0],R0
.org 0x2F18
    CALL 0x1F33 ; untitled.c:3521      CALL c_6D75736963
.org 0x2F1B
    LDI16 RP0,0xF410 ; untitled.c:3523      LDI16 RP0,0xF410
.org 0x2F1F
    LDX R0,[RP0] ; untitled.c:3524      LDX R0,[RP0]
.org 0x2F21
    LDI R1,0x00 ; untitled.c:3525      LDI R1,0
.org 0x2F24
    LDI R1,0x00 ; untitled.c:3526      LDI R1,0
.org 0x2F27
    STXI [RP3+0],R0 ; untitled.c:3527      STXI [RP3+0],R0
.org 0x2F2A
    LDI16 RP0,0xF411 ; untitled.c:3528      LDI16 RP0,0xF411
.org 0x2F2E
    LDX R0,[RP0] ; untitled.c:3529      LDX R0,[RP0]
.org 0x2F30
    LDI R1,0x00 ; untitled.c:3530      LDI R1,0
.org 0x2F33
    LDI R1,0x00 ; untitled.c:3531      LDI R1,0
.org 0x2F36
    STXI [RP3+1],R0 ; untitled.c:3532      STXI [RP3+1],R0
.org 0x2F39
    LDXI R0,[RP3+0] ; untitled.c:3534      LDXI R0,[RP3+0]
.org 0x2F3C
    LDI R1,0x00 ; untitled.c:3535      LDI R1,0
.org 0x2F3F
    ANDI R0,0x11 ; untitled.c:3536      ANDI R0,17
.org 0x2F42
    LDI R1,0x00 ; untitled.c:3537      LDI R1,0
.org 0x2F45
    OR R0,R1 ; untitled.c:3538      OR R0,R1
.org 0x2F47
    BNE +24 ; untitled.c:3539      BNE L_365
.org 0x2F49
    LDXI R0,[RP3+1] ; untitled.c:3541      LDXI R0,[RP3+1]
.org 0x2F4C
    LDI R1,0x00 ; untitled.c:3542      LDI R1,0
.org 0x2F4F
    ANDI R0,0x01 ; untitled.c:3543      ANDI R0,1
.org 0x2F52
    LDI R1,0x00 ; untitled.c:3544      LDI R1,0
.org 0x2F55
    OR R0,R1 ; untitled.c:3545      OR R0,R1
.org 0x2F57
    LDI16 RP0,0x0000 ; untitled.c:3546      LDI16 RP0,0
.org 0x2F5B
    BEQ +2 ; untitled.c:3547      BEQ +2
.org 0x2F5D
    INC16 RP0 ; untitled.c:3548      INC16 RP0
.org 0x2F5F
    JR +4 ; untitled.c:3549      JR L_366
.org 0x2F61
    LDI16 RP0,0x0001 ; untitled.c:3551      LDI16 RP0,1
.org 0x2F65
    LDI R1,0x00 ; untitled.c:3553      LDI R1,0
.org 0x2F68
    LDI R1,0x00 ; untitled.c:3554      LDI R1,0
.org 0x2F6B
    STXI [RP3+2],R0 ; untitled.c:3555      STXI [RP3+2],R0
.org 0x2F6E
    LDXI R0,[RP3+0] ; untitled.c:3556      LDXI R0,[RP3+0]
.org 0x2F71
    LDI R1,0x00 ; untitled.c:3557      LDI R1,0
.org 0x2F74
    ANDI R0,0x08 ; untitled.c:3558      ANDI R0,8
.org 0x2F77
    LDI R1,0x00 ; untitled.c:3559      LDI R1,0
.org 0x2F7A
    LDI R1,0x00 ; untitled.c:3560      LDI R1,0
.org 0x2F7D
    LDI R1,0x00 ; untitled.c:3561      LDI R1,0
.org 0x2F80
    STXI [RP3+3],R0 ; untitled.c:3562      STXI [RP3+3],R0
.org 0x2F83
    LD R0,[0x844C] ; untitled.c:3564      LD R0,[c_7374617465]
.org 0x2F87
    LDI R1,0x00 ; untitled.c:3565      LDI R1,0
.org 0x2F8A
    LDI16 RP1,0x0001 ; untitled.c:3566      LDI16 RP1,0x0001
.org 0x2F8E
    CMP16 RP0,RP1 ; untitled.c:3567      CMP16 RP0,RP1
.org 0x2F90
    BNE +47 ; untitled.c:3568      BNE L_367
.org 0x2F92
    LDXI R0,[RP3+0] ; untitled.c:3571      LDXI R0,[RP3+0]
.org 0x2F95
    LDI R1,0x00 ; untitled.c:3572      LDI R1,0
.org 0x2F98
    LDI R1,0x00 ; untitled.c:3573      LDI R1,0
.org 0x2F9B
    PUSH16 RP0 ; untitled.c:3574      PUSH16 RP0
.org 0x2F9D
    LDXI R0,[RP3+2] ; untitled.c:3575      LDXI R0,[RP3+2]
.org 0x2FA0
    LDI R1,0x00 ; untitled.c:3576      LDI R1,0
.org 0x2FA3
    LDI R1,0x00 ; untitled.c:3577      LDI R1,0
.org 0x2FA6
    PUSH16 RP0 ; untitled.c:3578      PUSH16 RP0
.org 0x2FA8
    CALL 0x2387 ; untitled.c:3579      CALL c_757064617465
.org 0x2FAB
    ADJSP +4 ; untitled.c:3580      ADJSP +4
.org 0x2FAD
    LD R0,[0x844C] ; untitled.c:3582      LD R0,[c_7374617465]
.org 0x2FB1
    LDI R1,0x00 ; untitled.c:3583      LDI R1,0
.org 0x2FB4
    LDI16 RP1,0x0001 ; untitled.c:3584      LDI16 RP1,0x0001
.org 0x2FB8
    CMP16 RP0,RP1 ; untitled.c:3585      CMP16 RP0,RP1
.org 0x2FBA
    BNE +3 ; untitled.c:3586      BNE L_370
.org 0x2FBC
    CALL 0x29A7 ; untitled.c:3588      CALL c_72656E646572
.org 0x2FBF
    JR +50 ; untitled.c:3591      JR L_368
.org 0x2FC1
    LDXI R0,[RP3+3] ; untitled.c:3594      LDXI R0,[RP3+3]
.org 0x2FC4
    LDI R1,0x00 ; untitled.c:3595      LDI R1,0
.org 0x2FC7
    OR R0,R1 ; untitled.c:3596      OR R0,R1
.org 0x2FC9
    BEQ +29 ; untitled.c:3597      BEQ L_374
.org 0x2FCB
    LD R0,[0x8457] ; untitled.c:3599      LD R0,[c_70726576696F75735F7374617274]
.org 0x2FCF
    LDI R1,0x00 ; untitled.c:3600      LDI R1,0
.org 0x2FD2
    OR R0,R1 ; untitled.c:3601      OR R0,R1
.org 0x2FD4
    LDI16 RP0,0x0000 ; untitled.c:3602      LDI16 RP0,0
.org 0x2FD8
    BNE +2 ; untitled.c:3603      BNE +2
.org 0x2FDA
    INC16 RP0 ; untitled.c:3604      INC16 RP0
.org 0x2FDC
    OR R0,R1 ; untitled.c:3605      OR R0,R1
.org 0x2FDE
    LDI16 RP0,0x0000 ; untitled.c:3606      LDI16 RP0,0
.org 0x2FE2
    BEQ +2 ; untitled.c:3607      BEQ +2
.org 0x2FE4
    INC16 RP0 ; untitled.c:3608      INC16 RP0
.org 0x2FE6
    JR +4 ; untitled.c:3609      JR L_375
.org 0x2FE8
    LDI16 RP0,0x0000 ; untitled.c:3611      LDI16 RP0,0
.org 0x2FEC
    OR R0,R1 ; untitled.c:3613      OR R0,R1
.org 0x2FEE
    BEQ +3 ; untitled.c:3614      BEQ L_372
.org 0x2FF0
    CALL 0x21AF ; untitled.c:3616      CALL c_73746172745F67616D65
.org 0x2FF3
    LDXI R0,[RP3+3] ; untitled.c:3620      LDXI R0,[RP3+3]
.org 0x2FF6
    LDI R1,0x00 ; untitled.c:3621      LDI R1,0
.org 0x2FF9
    LDI R1,0x00 ; untitled.c:3622      LDI R1,0
.org 0x2FFC
    ST [0x8457],R0 ; untitled.c:3623      ST [c_70726576696F75735F7374617274+0],R0
.org 0x3000
    LDI16 RP0,0x0001 ; untitled.c:3628      LDI16 RP0,0x0001
.org 0x3004
    OR R0,R1 ; untitled.c:3629      OR R0,R1
.org 0x3006
    BEQ +3 ; untitled.c:3630      BEQ +3
.org 0x3008
    JMP 0x2ED4 ; untitled.c:3631      JMP L_348
.org 0x300B
    LDI16 RP0,0x0000 ; untitled.c:3635      LDI16 RP0,0x0000
.org 0x300F
    JR +4 ; untitled.c:3636      JR L_340
.org 0x3011
    LDI16 RP0,0x0000 ; untitled.c:3638      LDI16 RP0,0
.org 0x3015
    LDI16 RP1,0x0010 ; untitled.c:3640      LDI16 RP1,16
.org 0x3019
    ADD16 RP3,RP1 ; untitled.c:3641      ADD16 RP3,RP1
.org 0x301B
    RET ; untitled.c:3642      RET
.org 0x301C
    HALT ; untitled.c:3644      HALT
.org 0x301D
    JR -3 ; untitled.c:3645      JR __frame_fault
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
