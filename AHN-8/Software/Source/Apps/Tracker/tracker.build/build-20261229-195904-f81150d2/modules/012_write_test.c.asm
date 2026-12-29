; AHN-8 C relocatable module
.global c_66735F746573745F64617461
.extern c_66735F706C616E5F6E6577
.extern c_66735F706C616E5F64617461
.extern c_66735F6D6F756E74
.extern c_66735F73645F72656164
.extern c_66735F73645F7772697465
.extern c_61686D5F70726570617265
.extern c_61686D5F62797465
.global c_66735F77726974655F726573756C74
.global c_66735F77726974655F7665726966696564
.extern c_66735F706C616E5F636C757374657273
.extern c_66735F6D62725F736563746F72
.section .bss
c_66735F77726974655F726573756C74:
.space 2
c_66735F77726974655F7665726966696564:
.space 2
.section .text
__module_init:
; C write_test.c:7  uint16_t fs_write_result=FS_NOT_READY,fs_write_verified;
    LDI16 RP0,0x72FF
    ST16 [c_66735F77726974655F726573756C74+0],RP0
    RET

c_66735F746573745F64617461:
; C write_test.h:5  uint16_t fs_test_data(const uint8_t *name);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_2:
; C write_test.c:31  fs_write_verified=0;
    LDI16 RP0,0x0000
    ST16 [c_66735F77726974655F7665726966696564+0],RP0
; C write_test.c:32  fs_write_result=test(name);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL fn_test_18
    ADJSP +2
    ST16 [c_66735F77726974655F726573756C74+0],RP0
; C write_test.c:33  return fs_write_result;
    LD16 RP0,[c_66735F77726974655F726573756C74]
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_test_18:
; C write_test.c:8  static uint16_t test(const uint8_t *name) {
    LDI16 RP1,13
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_5:
L_7:
L_8:
L_9:
L_10:
L_11:
L_12:
; C write_test.c:10  r=ahm_prepare(); if(r) return r;
    CALL c_61686D5F70726570617265
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_13
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JMP L_4
L_13:
; C write_test.c:11  r=fs_mount(); if(r) return r;
    CALL c_66735F6D6F756E74
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_15
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JMP L_4
L_15:
; C write_test.c:12  r=fs_plan_new(name); if(r) return r;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_66735F706C616E5F6E6577
    ADJSP +2
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_17
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JMP L_4
L_17:
; C write_test.c:13  for(i=0;i<9;++i) {
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
    JMP L_23
L_20:
; C write_test.c:14  cl=fs_plan_clusters[i];
    LDI16 RP0,c_66735F706C616E5F636C757374657273
    LDXI16 RP1,[RP3+4]
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+10],RP0
; C write_test.c:15  if(cl<3 || cl>=4096) return FS_PLAN_INVALID;
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLO L_27
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x1000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_28
L_27:
    LDI16 RP0,1
L_28:
    OR R0,R1
    BEQ L_25
; relaxed conditional jump
    LDI16 RP0,0x7405
    JMP L_4
L_25:
; C write_test.c:16  r=fs_plan_data(i); if(r) return r;
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    CALL c_66735F706C616E5F64617461
    ADJSP +2
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_29
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JMP L_4
L_29:
; C write_test.c:17  r=fs_sd_write(1120+cl,0,fs_mbr_sector); if(r) return r;
    LDI16 RP0,0x0460
    LDXI16 RP1,[RP3+10]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    CALL c_66735F73645F7772697465
    ADJSP +6
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_31
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JMP L_4
L_31:
; C write_test.c:18  r=fs_sd_read(1120+cl,0,fs_mbr_sector); if(r) return r;
    LDI16 RP0,0x0460
    LDXI16 RP1,[RP3+10]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    CALL c_66735F73645F72656164
    ADJSP +6
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_33
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JMP L_4
L_33:
; C write_test.c:19  p=i<<9;
    LDXI16 RP0,[RP3+4]
    MOV R1,R0
    LDI R0,0
    SHL R0
    RCL R1
    STXI16 [RP3+8],RP0
; C write_test.c:20  for(j=0;j<512;++j) {
    LDI16 RP0,0x0000
    STXI16 [RP3+6],RP0
    JR L_39
L_36:
; C write_test.c:21  expected=0;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+12],R0
; C write_test.c:22  if(p<AHM_SIZE) expected=ahm_byte(p);
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x10F0
    CMP16 RP0,RP1
    BHS L_41
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    CALL c_61686D5F62797465
    ADJSP +2
    LDI R1,0
    STXI [RP3+12],R0
L_41:
; C write_test.c:23  if(fs_mbr_sector[j]!=expected) return 0x7501;
    LDI16 RP0,c_66735F6D62725F736563746F72
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDXI R2,[RP3+12]
    LDI R3,0
    CMP16 RP0,RP1
    BEQ L_43
; relaxed conditional jump
    LDI16 RP0,0x7501
    JR L_4
L_43:
; C write_test.c:24  ++p;
    LDXI16 RP0,[RP3+8]
    INC16 RP0
    STXI16 [RP3+8],RP0
L_40:
L_37:
; C write_test.c:20  for(j=0;j<512;++j) {
    LDXI16 RP0,[RP3+6]
    INC16 RP0
    STXI16 [RP3+6],RP0
L_39:
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BLO L_36
; relaxed conditional jump
L_38:
L_35:
; C write_test.c:26  ++fs_write_verified;
    LD16 RP0,[c_66735F77726974655F7665726966696564]
    INC16 RP0
    ST16 [c_66735F77726974655F7665726966696564+0],RP0
L_24:
L_21:
; C write_test.c:13  for(i=0;i<9;++i) {
    LDXI16 RP0,[RP3+4]
    INC16 RP0
    STXI16 [RP3+4],RP0
L_23:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BHS +3
    JMP L_20
L_22:
L_19:
; C write_test.c:28  return 0;
    LDI16 RP0,0x0000
    JR L_4
L_6:
    LDI16 RP0,0
L_4:
    LDI16 RP1,13
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
