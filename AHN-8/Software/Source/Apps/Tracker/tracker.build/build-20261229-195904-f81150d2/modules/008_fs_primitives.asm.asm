.text
.global c_66735F636F7079
.global c_66735F73645F72656164
c_66735F636F7079:
    PUSH16 RP3
    LDS16 RP0,[SP+8]
    LDS16 RP1,[SP+6]
    LDS16 RP2,[SP+4]
    LDI16 RP3,0
    CMP16 RP2,RP3
    BEQ copy_done
copy_loop:
    LDX R6,[RP0]
    STX [RP1],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE copy_loop
copy_done:
    POP16 RP3
    RET
c_66735F73645F72656164:
    LDS16 RP0,[SP+6]
    LDS16 RP1,[SP+4]
    LDS16 RP2,[SP+2]
    PUSH16 RP0
    PUSH16 RP1
    PUSH16 RP2
    CALL 0x0FA6
    ADJSP 6
    RET

.global c_66735F6D62725F70726F6265
; uint16_t fs_mbr_probe(uint8_t *sector)
; Return BIOS errors unchanged, 0x7101..0x7103 for validation failures.
c_66735F6D62725F70726F6265:
    PUSH16 RP3
    LDS16 RP3,[SP+4]
    CALL 0x0FA3
    LDI16 RP1,0
    CMP16 RP0,RP1
    BNE mbr_done
    PUSH16 RP1
    PUSH16 RP1
    PUSH16 RP3
    CALL 0x0FA6
    ADJSP 6
    LDI16 RP1,0
    CMP16 RP0,RP1
    BNE mbr_done
    MOV16 RP1,RP3
    LDI16 RP2,510
    ADD16 RP1,RP2
    LDX16 RP0,[RP1]
    LDI16 RP2,0xAA55
    CMP16 RP0,RP2
    BNE mbr_bad_sig
    MOV16 RP1,RP3
    LDI16 RP2,450
    ADD16 RP1,RP2
    LDX R0,[RP1]
    LDI R1,0x0B
    CMP R0,R1
    BEQ mbr_type_ok
    LDI R1,0x0C
    CMP R0,R1
    BNE mbr_bad_type
mbr_type_ok:
    LDXI16 RP0,[RP1+4]
    LDXI16 RP2,[RP1+6]
    OR R4,R5
    BNE mbr_ok
    LDI16 RP2,64
    CMP16 RP0,RP2
    BLO mbr_bad_start
mbr_ok:
    LDI16 RP0,0
    JR mbr_done
mbr_bad_sig:
    LDI16 RP0,0x7101
    JR mbr_done
mbr_bad_type:
    LDI16 RP0,0x7102
    JR mbr_done
mbr_bad_start:
    LDI16 RP0,0x7103
mbr_done:
    POP16 RP3
    RET

.global c_66735F6270625F636865636B
c_66735F6270625F636865636B:
    LDS16 RP1,[SP+2]
    LDI16 RP2,11
    LDS16 RP1,[SP+2]
    ADD16 RP1,RP2
    LDX16 RP0, [RP1]
    LDI16 RP2,512
    CMP16 RP0,RP2
    BEQ bpb_ok_0
    LDI16 RP0,0x7201
    RET
bpb_ok_0:
    LDI16 RP2,13
    LDS16 RP1,[SP+2]
    ADD16 RP1,RP2
    LDX R0, [RP1]
    LDI R4,1
    CMP R0,R4
    BEQ bpb_ok_1
    LDI16 RP0,0x7201
    RET
bpb_ok_1:
    LDI16 RP2,14
    LDS16 RP1,[SP+2]
    ADD16 RP1,RP2
    LDX16 RP0, [RP1]
    LDI16 RP2,32
    CMP16 RP0,RP2
    BEQ bpb_ok_2
    LDI16 RP0,0x7201
    RET
bpb_ok_2:
    LDI16 RP2,16
    LDS16 RP1,[SP+2]
    ADD16 RP1,RP2
    LDX R0, [RP1]
    LDI R4,2
    CMP R0,R4
    BEQ bpb_ok_3
    LDI16 RP0,0x7201
    RET
bpb_ok_3:
    LDI16 RP2,17
    LDS16 RP1,[SP+2]
    ADD16 RP1,RP2
    LDX16 RP0, [RP1]
    LDI16 RP2,0
    CMP16 RP0,RP2
    BEQ bpb_ok_4
    LDI16 RP0,0x7201
    RET
bpb_ok_4:
    LDI16 RP2,19
    LDS16 RP1,[SP+2]
    ADD16 RP1,RP2
    LDX16 RP0, [RP1]
    LDI16 RP2,0
    CMP16 RP0,RP2
    BEQ bpb_ok_5
    LDI16 RP0,0x7201
    RET
bpb_ok_5:
    LDI16 RP2,22
    LDS16 RP1,[SP+2]
    ADD16 RP1,RP2
    LDX16 RP0, [RP1]
    LDI16 RP2,0
    CMP16 RP0,RP2
    BEQ bpb_ok_6
    LDI16 RP0,0x7201
    RET
bpb_ok_6:
    LDI16 RP2,32
    LDS16 RP1,[SP+2]
    ADD16 RP1,RP2
    LDX16 RP0, [RP1]
    LDI16 RP2,1058
    CMP16 RP0,RP2
    BEQ bpb_ok_7
    LDI16 RP0,0x7201
    RET
bpb_ok_7:
    LDI16 RP2,34
    LDS16 RP1,[SP+2]
    ADD16 RP1,RP2
    LDX16 RP0, [RP1]
    LDI16 RP2,1
    CMP16 RP0,RP2
    BEQ bpb_ok_8
    LDI16 RP0,0x7201
    RET
bpb_ok_8:
    LDI16 RP2,36
    LDS16 RP1,[SP+2]
    ADD16 RP1,RP2
    LDX16 RP0, [RP1]
    LDI16 RP2,513
    CMP16 RP0,RP2
    BEQ bpb_ok_9
    LDI16 RP0,0x7201
    RET
bpb_ok_9:
    LDI16 RP2,38
    LDS16 RP1,[SP+2]
    ADD16 RP1,RP2
    LDX16 RP0, [RP1]
    LDI16 RP2,0
    CMP16 RP0,RP2
    BEQ bpb_ok_10
    LDI16 RP0,0x7201
    RET
bpb_ok_10:
    LDI16 RP2,44
    LDS16 RP1,[SP+2]
    ADD16 RP1,RP2
    LDX16 RP0, [RP1]
    LDI16 RP2,2
    CMP16 RP0,RP2
    BEQ bpb_ok_11
    LDI16 RP0,0x7201
    RET
bpb_ok_11:
    LDI16 RP2,46
    LDS16 RP1,[SP+2]
    ADD16 RP1,RP2
    LDX16 RP0, [RP1]
    LDI16 RP2,0
    CMP16 RP0,RP2
    BEQ bpb_ok_12
    LDI16 RP0,0x7201
    RET
bpb_ok_12:
    LDI16 RP2,48
    LDS16 RP1,[SP+2]
    ADD16 RP1,RP2
    LDX16 RP0, [RP1]
    LDI16 RP2,1
    CMP16 RP0,RP2
    BEQ bpb_ok_13
    LDI16 RP0,0x7201
    RET
bpb_ok_13:
    LDI16 RP2,50
    LDS16 RP1,[SP+2]
    ADD16 RP1,RP2
    LDX16 RP0, [RP1]
    LDI16 RP2,6
    CMP16 RP0,RP2
    BEQ bpb_ok_14
    LDI16 RP0,0x7201
    RET
bpb_ok_14:
    LDI16 RP2,510
    LDS16 RP1,[SP+2]
    ADD16 RP1,RP2
    LDX16 RP0, [RP1]
    LDI16 RP2,43605
    CMP16 RP0,RP2
    BEQ bpb_ok_15
    LDI16 RP0,0x7201
    RET
bpb_ok_15:
    LDI16 RP0,0
    RET

.global c_66735F6469725F7363616E
c_66735F6469725F7363616E:
    PUSH16 RP3
    LDS16 RP3,[SP+6]
    LDI16 RP2,0
scan_entry:
    LDX R0,[RP3]
    LDI R1,0
    CMP R0,R1
    BEQ scan_end
    LDI R1,229
    CMP R0,R1
    BEQ scan_next
    LDXI R0,[RP3+11]
    LDI R1,24
    AND R0,R1
    BNE scan_next
    PUSH16 RP2
    PUSH16 RP3
    LDS16 RP1,[SP+8]
    LDI R4,11
scan_compare:
    LDX R0,[RP3]
    LDX R1,[RP1]
    CMP R0,R1
    BNE scan_mismatch
    INC16 RP3
    INC16 RP1
    DEC R4
    BNE scan_compare
    POP16 RP3
    POP16 RP2
    MOV16 RP0,RP2
    JR scan_done
scan_mismatch:
    POP16 RP3
    POP16 RP2
scan_next:
    LDI16 RP0,32
    ADD16 RP3,RP0
    ADD16 RP2,RP0
    LDI16 RP0,512
    CMP16 RP2,RP0
    BNE scan_entry
    LDI16 RP0,0xFFFE
    JR scan_done
scan_end:
    LDI16 RP0,0xFFFF
scan_done:
    POP16 RP3
    RET

.global c_66735F6661745F6465636F6465
c_66735F6661745F6465636F6465:
    LDS16 RP0,[SP+10]
    LDS16 RP1,[SP+6]
    CMP16 RP0,RP1
    BNE fat_decode_bad
    LDS16 RP1,[SP+8]
    LDS16 RP2,[SP+4]
    PUSH16 RP3
    LDI R6,0x0F
    AND R3,R6
    AND R5,R6
    POP16 RP3
    CMP16 RP1,RP2
    BNE fat_decode_bad
    LDI16 RP2,0x0FFF
    CMP16 RP1,RP2
    BNE fat_decode_normal
    LDI16 RP2,0xFFF8
    CMP16 RP0,RP2
    BLO fat_decode_bad
    LDI16 RP0,0xFFFF
    RET
fat_decode_normal:
    LDI16 RP2,0
    CMP16 RP1,RP2
    BNE fat_decode_bad
    LDI16 RP2,2
    CMP16 RP0,RP2
    BLO fat_decode_bad
    LDI16 RP2,4096
    CMP16 RP0,RP2
    BLO fat_decode_range_ok
    JR fat_decode_bad
fat_decode_range_ok:
    LDS16 RP2,[SP+2]
    CMP16 RP0,RP2
    BEQ fat_decode_bad
    RET
fat_decode_bad:
    LDI16 RP0,0
    RET

.global c_66735F73645F7772697465
c_66735F73645F7772697465:
    LDS16 RP0,[SP+6]
    LDS16 RP1,[SP+4]
    LDS16 RP2,[SP+2]
    PUSH16 RP0
    PUSH16 RP1
    PUSH16 RP2
    CALL 0x0FA9
    ADJSP 6
    RET
