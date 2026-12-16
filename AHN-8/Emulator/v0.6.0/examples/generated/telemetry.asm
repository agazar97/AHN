; AHN-8 Studio 0.6.0  |  generated for ISA 1.0
.org 0
.word __boot
.equ g_samples_0, 0x8000
.equ g_history_9, 0x8009
.equ g_totals_21, 0x8015
.org 0x1000
__boot:
    LDI16 RP3,0xC000
    LDI16 RP0,0x8000
    LDI R2,0
    LDI16 RP2,25
L_1:
    STX [RP0],R2
    INC16 RP0
    DEC16 RP2
    BNE L_1
; C telemetry.c:12  Sample samples[3] = {{0, 12}, {1, -3}, {0, 20}};
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_samples_0+0],R0
    LDI16 RP0,0x000C
    ST16 [g_samples_0+1],RP0
    LDI16 RP0,0x0001
    LDI R1,0
    ST [g_samples_0+3],R0
    LDI16 RP0,0xFFFD
    ST16 [g_samples_0+4],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_samples_0+6],R0
    LDI16 RP0,0x0014
    ST16 [g_samples_0+7],RP0
; C telemetry.c:13  int16_t history[2][3] = {{1, 2, 3}, {4, 5, 6}};
    LDI16 RP0,0x0001
    ST16 [g_history_9+0],RP0
    LDI16 RP0,0x0002
    ST16 [g_history_9+2],RP0
    LDI16 RP0,0x0003
    ST16 [g_history_9+4],RP0
    LDI16 RP0,0x0004
    ST16 [g_history_9+6],RP0
    LDI16 RP0,0x0005
    ST16 [g_history_9+8],RP0
    LDI16 RP0,0x0006
    ST16 [g_history_9+10],RP0
    CALL fn_main_1
__stop:
    HALT
    JR __stop

fn_dispatch_0:
; C telemetry.c:16  void dispatch(Command cmd, const Sample *s)
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_3:
; C telemetry.c:18  switch (cmd) {
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE +3
    JMP L_6
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE +3
    JMP L_7
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE +3
    JMP L_8
    JMP L_9
L_6:
; C telemetry.c:20  history[s->channel][0] = s->reading;
    LDI16 RP0,g_history_9
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,0x0000
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    POP16 RP1
    STX16 [RP1],RP0
; C telemetry.c:21  break;
    JMP L_5
L_7:
; C telemetry.c:23  totals[s->channel] += s->reading;
    LDI16 RP0,g_totals_21
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
; C telemetry.c:24  break;
    JMP L_5
L_8:
; C telemetry.c:26  totals[s->channel] = 0;
    LDI16 RP0,g_totals_21
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    POP16 RP1
    STX16 [RP1],RP0
; C telemetry.c:27  break;
    JMP L_5
L_9:
; C telemetry.c:29  break;
    JMP L_5
L_5:
L_4:
    LDI16 RP0,0
L_2:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_main_1:
; C telemetry.c:33  int main(void)
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_11:
; C telemetry.c:35  for (Sample *p = samples; p != samples + 3; ++p) {
    LDI16 RP0,g_samples_0
    STXI16 [RP3+0],RP0
L_14:
L_15:
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,g_samples_0
    LDI16 RP1,0x0003
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,3
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    BNE +3
    JMP L_17
; C telemetry.c:36  dispatch(STORE, p);
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL fn_dispatch_0
    ADJSP +4
; C telemetry.c:37  dispatch(ACCUMULATE, p);
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL fn_dispatch_0
    ADJSP +4
L_18:
L_16:
; C telemetry.c:35  for (Sample *p = samples; p != samples + 3; ++p) {
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    LDI16 RP1,2
    ADD16 RP0,RP1
    STXI16 [RP3+0],RP0
    JMP L_15
L_17:
L_13:
; C telemetry.c:39  Sample last = samples[2];
    LDI16 RP0,2
    ADD16 RP0,RP3
    LDI R2,0
    LDI16 RP2,3
L_19:
    STX [RP0],R2
    INC16 RP0
    DEC16 RP2
    BNE L_19
    LDI16 RP0,2
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,g_samples_0
    LDI16 RP1,0x0002
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,3
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP0
    PUSH16 RP3
    LDI16 RP2,3
L_20:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_20
    POP16 RP3
    POP16 RP0
L_21:
; C telemetry.c:40  return totals[0] + totals[1] + last.reading;
    LDI16 RP0,g_totals_21
    LDI16 RP1,0x0000
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,g_totals_21
    LDI16 RP1,0x0001
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,2
    ADD16 RP0,RP3
    LDI16 RP1,1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    JMP L_10
L_12:
    LDI16 RP0,0
L_10:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
; 16-bit shift and add. Return low product in RP0.
__mul:
    LDI16 RP2,0
__mul_loop:
    SHR R3
    RCR R2
    BCC __mul_next
    ADD16 RP2,RP0
__mul_next:
    ADD16 RP0,RP0
    TEST R3,R3
    BNE __mul_loop
    TEST R2,R2
    BNE __mul_loop
    MOV16 RP0,RP2
    RET
