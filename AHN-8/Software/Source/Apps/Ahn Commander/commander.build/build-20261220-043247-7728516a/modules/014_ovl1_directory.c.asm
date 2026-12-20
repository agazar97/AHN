; AHN-8 C relocatable module
.extern c_6765743332
.extern c_6765743136
.extern c_6C6567616C
.extern c_726561645F636C7573746572
.extern c_6661745F676574
.global c_6469725F72656164
.extern c_63616368655F72656164
.extern c_63616368655F7772697465
.global c_736F72745F70616E656C
.global c_6D61726B5F746F67676C65
.global c_6D61726B5F616C6C
.extern c_736563746F72
.extern c_6C6173745F636C7573746572
.extern c_636F756E7473
.extern c_6D61726B6564
.extern c_6C696D69746564
.extern c_736F72745F6D6F6465
.extern c_656E747279
.extern c_6D61726B65645F6279746573
.section .bss
.section .text
__module_init:
    LDI16 RP1,6
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDI16 RP1,6
    ADD16 RP3,RP1
    RET

c_6469725F72656164:
; C commander.h:53  uint16_t dir_read(uint8_t p,uint32_t dir);
    LDI16 RP1,33
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+6]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+4]
    STXI16 [RP3+1],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+3],RP0
L_2:
; C ovl1_directory.c:3  uint32_t cl=dir,n,steps=0;uint16_t r,i;
    LDI16 RP0,1
    ADD16 RP0,RP3
    LDI16 RP1,21
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP1,5
    ADD16 RP1,RP3
    CALL __os_copy4
L_4:
L_5:
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,21
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    LDI16 RP1,13
    ADD16 RP1,RP3
    CALL __os_copy4
L_6:
L_7:
L_8:
; C ovl1_directory.c:4  counts[p]=0;marked[p]=0;marked_bytes[p]=0;limited[p]=0;
    LDI16 RP0,c_636F756E7473
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_6D61726B6564
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_6D61726B65645F6279746573
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,21
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    POP16 RP1
    CALL __os_copy4
    LDI16 RP0,c_6C696D69746564
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_10:
; C ovl1_directory.c:5  while(legal(cl)){
    LDI16 RP0,5
    ADD16 RP0,RP3
    LDI16 RP1,21
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_6C6567616C
    ADJSP +4
    OR R0,R1
    BNE +3
    JMP L_12
; C ovl1_directory.c:6  if(++steps>last_cluster)return ERR_CHAIN;
    LDI16 RP0,13
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP1,25
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP2,1
    LDXI16 RP1,[RP0+0]
    ADD16 RP1,RP2
    STXI16 [RP0+0],RP1
    LDI16 RP2,0
    LDXI16 RP1,[RP0+2]
    ADC16 RP1,RP2
    STXI16 [RP0+2],RP1
    POP16 RP1
    CALL __os_copy4
    PUSH16 RP0
    LDI16 RP0,c_6C6173745F636C7573746572
    LDI16 RP1,29
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_16
    BNE L_17
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_16
    BNE L_17
    JR L_18
L_16:
    LDI16 RP0,0
    JR L_19
L_17:
    LDI16 RP0,1
    JR L_19
L_18:
    LDI16 RP0,0
L_19:
    POP16 RP3
    OR R0,R1
    BEQ L_14
; relaxed conditional jump
    LDI16 RP0,0x7202
    JMP L_1
L_14:
; C ovl1_directory.c:7  r=read_cluster(cl);if(r)return r;
    LDI16 RP0,5
    ADD16 RP0,RP3
    LDI16 RP1,25
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_726561645F636C7573746572
    ADJSP +4
    STXI16 [RP3+17],RP0
    LDXI16 RP0,[RP3+17]
    OR R0,R1
    BEQ L_20
; relaxed conditional jump
    LDXI16 RP0,[RP3+17]
    JMP L_1
L_20:
; C ovl1_directory.c:8  for(i=0;i<512;i+=32){
    LDI16 RP0,0x0000
    STXI16 [RP3+19],RP0
L_23:
    LDXI16 RP0,[RP3+19]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BLO +3
    JMP L_25
; C ovl1_directory.c:9  if(!sector[i])return sort_panel(p);
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+19]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_27
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_736F72745F70616E656C
    ADJSP +2
    JMP L_1
L_27:
; C ovl1_directory.c:10  if(sector[i]==229 || (sector[i+11]&8) || sector[i]==46)continue;
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+19]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x00E5
    CMP16 RP0,RP1
    BEQ L_33
; relaxed conditional jump
    LDI16 RP0,c_736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+19]
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,8
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_34
L_33:
    LDI16 RP0,1
L_34:
    OR R0,R1
    BNE L_31
; relaxed conditional jump
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+19]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x002E
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_32
L_31:
    LDI16 RP0,1
L_32:
    OR R0,R1
    BEQ L_29
; relaxed conditional jump
    JMP L_24
L_29:
; C ovl1_directory.c:11  if(counts[p]==MAX_ENTRIES){limited[p]=1;return sort_panel(p);}
    LDI16 RP0,c_636F756E7473
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0100
    CMP16 RP0,RP1
    BNE L_35
; relaxed conditional jump
    LDI16 RP0,c_6C696D69746564
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_736F72745F70616E656C
    ADJSP +2
    JMP L_1
L_37:
L_35:
; C ovl1_directory.c:13  sector[i+12]=0;
    LDI16 RP0,c_736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+19]
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ovl1_directory.c:14  r=cache_write(p,counts[p],sector+i);if(r)return r;++counts[p];
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_636F756E7473
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+19]
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_63616368655F7772697465
    ADJSP +6
    STXI16 [RP3+17],RP0
    LDXI16 RP0,[RP3+17]
    OR R0,R1
    BEQ L_38
; relaxed conditional jump
    LDXI16 RP0,[RP3+17]
    JMP L_1
L_38:
    LDI16 RP0,c_636F756E7473
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX16 RP0,[RP0]
    INC16 RP0
    POP16 RP1
    STX16 [RP1],RP0
L_26:
L_24:
; C ovl1_directory.c:8  for(i=0;i<512;i+=32){
    LDXI16 RP0,[RP3+19]
    LDI16 RP1,0x0020
    ADD16 RP0,RP1
    STXI16 [RP3+19],RP0
    JMP L_23
L_25:
L_22:
; C ovl1_directory.c:16  r=fat_get(cl,&n);if(r)return r;if(n==EOC)return sort_panel(p);cl=n;
    LDI16 RP0,5
    ADD16 RP0,RP3
    LDI16 RP1,25
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,9
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_6661745F676574
    ADJSP +6
    STXI16 [RP3+17],RP0
    LDXI16 RP0,[RP3+17]
    OR R0,R1
    BEQ L_40
; relaxed conditional jump
    LDXI16 RP0,[RP3+17]
    JMP L_1
L_40:
    LDI16 RP0,9
    ADD16 RP0,RP3
    LDI16 RP1,25
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,29
    ADD16 RP0,RP3
    LDI16 RP1,0xFFFF
    STXI16 [RP0+0],RP1
    LDI16 RP1,0x0FFF
    STXI16 [RP0+2],RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_44
    BNE L_45
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_44
    BNE L_45
    JR L_46
L_44:
    LDI16 RP0,0
    JR L_47
L_45:
    LDI16 RP0,0
    JR L_47
L_46:
    LDI16 RP0,1
L_47:
    POP16 RP3
    OR R0,R1
    BEQ L_42
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_736F72745F70616E656C
    ADJSP +2
    JR L_1
L_42:
    LDI16 RP0,9
    ADD16 RP0,RP3
    LDI16 RP1,25
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP1,5
    ADD16 RP1,RP3
    CALL __os_copy4
L_13:
L_11:
; C ovl1_directory.c:5  while(legal(cl)){
    JMP L_10
L_12:
L_9:
; C ovl1_directory.c:18  return ERR_CHAIN;
    LDI16 RP0,0x7202
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,33
    ADD16 RP3,RP1
    RET

c_736F72745F70616E656C:
; C commander.h:56  uint16_t sort_panel(uint8_t p);
    LDI16 RP1,73
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_49:
L_51:
L_52:
L_53:
L_54:
L_55:
L_56:
; C ovl1_directory.c:32  for(gap=counts[p]>>1;gap;gap>>=1){
    LDI16 RP0,c_636F756E7473
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    SHR R1
    RCR R0
    STXI16 [RP3+1],RP0
L_58:
    LDXI16 RP0,[RP3+1]
    OR R0,R1
    BNE +3
    JMP L_60
; C ovl1_directory.c:33  for(i=gap;i<counts[p];++i){
    LDXI16 RP0,[RP3+1]
    STXI16 [RP3+3],RP0
L_63:
    LDXI16 RP0,[RP3+3]
    PUSH16 RP0
    LDI16 RP0,c_636F756E7473
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLO +3
    JMP L_65
; C ovl1_directory.c:34  r=cache_read(p,i,a);if(r)return r;j=i;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    PUSH16 RP0
    LDI16 RP0,9
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_63616368655F72656164
    ADJSP +6
    STXI16 [RP3+7],RP0
    LDXI16 RP0,[RP3+7]
    OR R0,R1
    BEQ L_67
; relaxed conditional jump
    LDXI16 RP0,[RP3+7]
    JMP L_48
L_67:
    LDXI16 RP0,[RP3+3]
    STXI16 [RP3+5],RP0
L_70:
; C ovl1_directory.c:35  while(j>=gap){
    LDXI16 RP0,[RP3+5]
    LDXI16 RP1,[RP3+1]
    CMP16 RP0,RP1
    BHS +3
    JMP L_72
; C ovl1_directory.c:36  r=cache_read(p,j-gap,b);if(r)return r;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+5]
    LDXI16 RP1,[RP3+1]
    SUB16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,41
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_63616368655F72656164
    ADJSP +6
    STXI16 [RP3+7],RP0
    LDXI16 RP0,[RP3+7]
    OR R0,R1
    BEQ L_74
; relaxed conditional jump
    LDXI16 RP0,[RP3+7]
    JMP L_48
L_74:
; C ovl1_directory.c:37  if(!after(b,a,sort_mode[p]))break;
    LDI16 RP0,41
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,9
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_736F72745F6D6F6465
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_after_104
    ADJSP +6
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_76
; relaxed conditional jump
    JR L_72
L_76:
; C ovl1_directory.c:38  r=cache_write(p,j,b);if(r)return r;j-=gap;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+5]
    PUSH16 RP0
    LDI16 RP0,41
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_63616368655F7772697465
    ADJSP +6
    STXI16 [RP3+7],RP0
    LDXI16 RP0,[RP3+7]
    OR R0,R1
    BEQ L_78
; relaxed conditional jump
    LDXI16 RP0,[RP3+7]
    JR L_48
L_78:
    LDXI16 RP0,[RP3+5]
    LDXI16 RP1,[RP3+1]
    SUB16 RP0,RP1
    STXI16 [RP3+5],RP0
L_73:
L_71:
; C ovl1_directory.c:35  while(j>=gap){
    JMP L_70
L_72:
L_69:
; C ovl1_directory.c:40  r=cache_write(p,j,a);if(r)return r;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+5]
    PUSH16 RP0
    LDI16 RP0,9
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_63616368655F7772697465
    ADJSP +6
    STXI16 [RP3+7],RP0
    LDXI16 RP0,[RP3+7]
    OR R0,R1
    BEQ L_80
; relaxed conditional jump
    LDXI16 RP0,[RP3+7]
    JR L_48
L_80:
L_66:
L_64:
; C ovl1_directory.c:33  for(i=gap;i<counts[p];++i){
    LDXI16 RP0,[RP3+3]
    INC16 RP0
    STXI16 [RP3+3],RP0
    JMP L_63
L_65:
L_62:
L_61:
L_59:
; C ovl1_directory.c:32  for(gap=counts[p]>>1;gap;gap>>=1){
    LDXI16 RP0,[RP3+1]
    SHR R1
    RCR R0
    STXI16 [RP3+1],RP0
    JMP L_58
L_60:
L_57:
; C ovl1_directory.c:43  return 0;
    LDI16 RP0,0x0000
    JR L_48
L_50:
    LDI16 RP0,0
L_48:
    LDI16 RP1,73
    ADD16 RP3,RP1
    RET

c_6D61726B5F746F67676C65:
; C commander.h:57  void mark_toggle(uint8_t p,uint16_t i);
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+1],RP0
L_83:
; C ovl1_directory.c:46  if(cache_read(p,i,entry))return;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    LDI16 RP0,c_656E747279
    PUSH16 RP0
    CALL c_63616368655F72656164
    ADJSP +6
    OR R0,R1
    BEQ L_85
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_82
L_85:
; C ovl1_directory.c:47  if(entry[11]&16)return;
    LDI16 RP0,c_656E747279
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    BEQ L_87
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_82
L_87:
; C ovl1_directory.c:48  if(entry[12]){entry[12]=0;--marked[p];marked_bytes[p]-=get32(entry+28);}else{entry[12]=1;++marked[p];marked_bytes[p]+=ge
    LDI16 RP0,c_656E747279
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_89
    LDI16 RP0,c_656E747279
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6D61726B6564
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX16 RP0,[RP0]
    DEC16 RP0
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_6D61726B65645F6279746573
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP1,8
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,12
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_656E747279
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743332
    ADJSP +4
    LDI16 RP0,12
    ADD16 RP0,RP3
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    SUB16 RP2,RP3
    STXI16 [RP0+0],RP2
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    SBC16 RP2,RP3
    STXI16 [RP0+2],RP2
    POP16 RP3
    POP16 RP1
    CALL __os_copy4
L_91:
    JMP L_90
L_89:
    LDI16 RP0,c_656E747279
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6D61726B6564
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX16 RP0,[RP0]
    INC16 RP0
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_6D61726B65645F6279746573
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP1,8
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,12
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_656E747279
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743332
    ADJSP +4
    LDI16 RP0,12
    ADD16 RP0,RP3
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    ADD16 RP2,RP3
    STXI16 [RP0+0],RP2
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    ADC16 RP2,RP3
    STXI16 [RP0+2],RP2
    POP16 RP3
    POP16 RP1
    CALL __os_copy4
L_92:
L_90:
; C ovl1_directory.c:49  cache_write(p,i,entry);
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    LDI16 RP0,c_656E747279
    PUSH16 RP0
    CALL c_63616368655F7772697465
    ADJSP +6
L_84:
    LDI16 RP0,0
L_82:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

c_6D61726B5F616C6C:
; C commander.h:58  void mark_all(uint8_t p);
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_94:
L_96:
; C ovl1_directory.c:52  uint16_t i;uint8_t mark=marked[p]==0;
    LDI16 RP0,c_6D61726B6564
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    LDI R1,0
    STXI [RP3+3],R0
L_97:
; C ovl1_directory.c:53  marked[p]=0;marked_bytes[p]=0;
    LDI16 RP0,c_6D61726B6564
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_6D61726B65645F6279746573
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,8
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    POP16 RP1
    CALL __os_copy4
; C ovl1_directory.c:54  for(i=0;i<counts[p];++i){
    LDI16 RP0,0x0000
    STXI16 [RP3+1],RP0
L_99:
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    LDI16 RP0,c_636F756E7473
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLO +3
    JMP L_101
; C ovl1_directory.c:55  if(cache_read(p,i,entry))return;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    LDI16 RP0,c_656E747279
    PUSH16 RP0
    CALL c_63616368655F72656164
    ADJSP +6
    OR R0,R1
    BEQ L_103
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_93
L_103:
; C ovl1_directory.c:56  entry[12]=mark && !(entry[11]&16);
    LDI16 RP0,c_656E747279
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    OR R0,R1
    BEQ L_105
; relaxed conditional jump
    LDI16 RP0,c_656E747279
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_106
L_105:
    LDI16 RP0,0
L_106:
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ovl1_directory.c:57  if(entry[12]){++marked[p];marked_bytes[p]+=get32(entry+28);}
    LDI16 RP0,c_656E747279
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_107
; relaxed conditional jump
    LDI16 RP0,c_6D61726B6564
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX16 RP0,[RP0]
    INC16 RP0
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_6D61726B65645F6279746573
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP1,8
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,12
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_656E747279
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743332
    ADJSP +4
    LDI16 RP0,12
    ADD16 RP0,RP3
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    ADD16 RP2,RP3
    STXI16 [RP0+0],RP2
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    ADC16 RP2,RP3
    STXI16 [RP0+2],RP2
    POP16 RP3
    POP16 RP1
    CALL __os_copy4
L_109:
L_107:
; C ovl1_directory.c:58  cache_write(p,i,entry);
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    LDI16 RP0,c_656E747279
    PUSH16 RP0
    CALL c_63616368655F7772697465
    ADJSP +6
L_102:
L_100:
; C ovl1_directory.c:54  for(i=0;i<counts[p];++i){
    LDXI16 RP0,[RP3+1]
    INC16 RP0
    STXI16 [RP3+1],RP0
    JMP L_99
L_101:
L_98:
L_95:
    LDI16 RP0,0
L_93:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

fn_after_104:
; C ovl1_directory.c:20  static uint8_t after(const uint8_t *a,const uint8_t *b,uint8_t mode){
    LDI16 RP1,30
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+6]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+4]
    STXI16 [RP3+2],RP0
    LDS16 RP0,[SP+2]
    STXI [RP3+4],R0
L_111:
L_113:
L_114:
L_115:
; C ovl1_directory.c:22  if((a[11]&16)!=(b[11]&16))return !(a[11]&16);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,16
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,16
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BEQ L_116
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    LDI R1,0
    JMP L_110
L_116:
; C ovl1_directory.c:23  if(mode==1){for(i=8;i<11;++i){if(a[i]!=b[i])return a[i]>b[i];}}
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BEQ +3
    JMP L_118
    LDI16 RP0,0x0008
    LDI R1,0
    STXI [RP3+5],R0
L_122:
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    BGE L_124
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDXI R2,[RP3+5]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDXI R2,[RP3+5]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BEQ L_126
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDXI R2,[RP3+5]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDXI R2,[RP3+5]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    LDI R1,0
    JMP L_110
L_126:
L_125:
L_123:
    LDXI R0,[RP3+5]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+5],R0
    JMP L_122
L_124:
L_121:
L_120:
L_118:
; C ovl1_directory.c:24  if(mode==2){x=get32(a+28);y=get32(b+28);if(x!=y)return x>y;}
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BEQ +3
    JMP L_128
    LDI16 RP0,14
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743332
    ADJSP +4
    LDI16 RP0,14
    ADD16 RP0,RP3
    LDI16 RP1,6
    ADD16 RP1,RP3
    CALL __os_copy4
    LDI16 RP0,14
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743332
    ADJSP +4
    LDI16 RP0,14
    ADD16 RP0,RP3
    LDI16 RP1,10
    ADD16 RP1,RP3
    CALL __os_copy4
    LDI16 RP0,6
    ADD16 RP0,RP3
    LDI16 RP1,14
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,10
    ADD16 RP0,RP3
    LDI16 RP1,18
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_133
    BNE L_134
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_133
    BNE L_134
    JR L_135
L_133:
    LDI16 RP0,1
    JR L_136
L_134:
    LDI16 RP0,1
    JR L_136
L_135:
    LDI16 RP0,0
L_136:
    POP16 RP3
    OR R0,R1
    BEQ L_131
; relaxed conditional jump
    LDI16 RP0,6
    ADD16 RP0,RP3
    LDI16 RP1,22
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,10
    ADD16 RP0,RP3
    LDI16 RP1,26
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_137
    BNE L_138
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_137
    BNE L_138
    JR L_139
L_137:
    LDI16 RP0,0
    JR L_140
L_138:
    LDI16 RP0,1
    JR L_140
L_139:
    LDI16 RP0,0
L_140:
    POP16 RP3
    LDI R1,0
    JMP L_110
L_131:
L_130:
L_128:
; C ovl1_directory.c:25  if(mode==3){x=get32(a+22);y=get32(b+22);if(x!=y){if(get16(a+24)!=get16(b+24))return get16(a+24)>get16(b+24);return get16
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BEQ +3
    JMP L_141
    LDI16 RP0,14
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0016
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743332
    ADJSP +4
    LDI16 RP0,14
    ADD16 RP0,RP3
    LDI16 RP1,6
    ADD16 RP1,RP3
    CALL __os_copy4
    LDI16 RP0,14
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0016
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743332
    ADJSP +4
    LDI16 RP0,14
    ADD16 RP0,RP3
    LDI16 RP1,10
    ADD16 RP1,RP3
    CALL __os_copy4
    LDI16 RP0,6
    ADD16 RP0,RP3
    LDI16 RP1,14
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,10
    ADD16 RP0,RP3
    LDI16 RP1,18
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_146
    BNE L_147
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_146
    BNE L_147
    JR L_148
L_146:
    LDI16 RP0,1
    JR L_149
L_147:
    LDI16 RP0,1
    JR L_149
L_148:
    LDI16 RP0,0
L_149:
    POP16 RP3
    OR R0,R1
    BNE +3
    JMP L_144
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0018
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743136
    ADJSP +2
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0018
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743136
    ADJSP +2
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BEQ L_151
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0018
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743136
    ADJSP +2
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0018
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743136
    ADJSP +2
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHI +4
    LDI16 RP0,0
    LDI R1,0
    JMP L_110
L_151:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0016
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743136
    ADJSP +2
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0016
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743136
    ADJSP +2
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHI +4
    LDI16 RP0,0
    LDI R1,0
    JMP L_110
L_150:
L_144:
L_143:
L_141:
; C ovl1_directory.c:26  for(i=0;i<11;++i)if(a[i]!=b[i])return a[i]>b[i];
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+5],R0
L_154:
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    BGE L_156
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDXI R2,[RP3+5]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDXI R2,[RP3+5]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BEQ L_157
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDXI R2,[RP3+5]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDXI R2,[RP3+5]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    LDI R1,0
    JR L_110
L_157:
L_155:
    LDXI R0,[RP3+5]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+5],R0
    JMP L_154
L_156:
L_153:
; C ovl1_directory.c:27  return 0;
    LDI16 RP0,0x0000
    LDI R1,0
    JR L_110
L_112:
    LDI16 RP0,0
L_110:
    LDI16 RP1,30
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
__os_copy4:
    LDXI16 RP2,[RP0+0]
    STXI16 [RP1+0],RP2
    LDXI16 RP2,[RP0+2]
    STXI16 [RP1+2],RP2
    RET
