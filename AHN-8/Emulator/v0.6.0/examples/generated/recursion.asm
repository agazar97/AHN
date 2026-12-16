; AHN-8 Studio 0.6.0  |  generated for ISA 1.0
.org 0
.word __boot
.equ g_answer_0, 0x8000
.org 0x1000
__boot:
    LDI16 RP3,0xC000
    LDI16 RP0,0x8000
    LDI R2,0
    LDI16 RP2,2
L_1:
    STX [RP0],R2
    INC16 RP0
    DEC16 RP2
    BNE L_1
    CALL fn_main_1
__stop:
    HALT
    JR __stop

fn_factorial_0:
; C recursion.c:7  uint16_t factorial(uint16_t n)
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_3:
; C recursion.c:9  if (n <= 1)
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLS +4
    LDI16 RP0,0
    OR R0,R1
    BNE +3
    JMP L_5
; C recursion.c:10  return 1;
    LDI16 RP0,0x0001
    JMP L_2
L_5:
; C recursion.c:11  return n * factorial(n - 1);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0001
    SUB16 RP0,RP1
    PUSH16 RP0
    CALL fn_factorial_0
    ADJSP +2
    MOV16 RP1,RP0
    POP16 RP0
    CALL __mul
    JMP L_2
L_4:
    LDI16 RP0,0
L_2:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_main_1:
; C recursion.c:14  int main(void)
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_8:
; C recursion.c:16  answer = factorial(6);
    LDI16 RP0,0x0006
    PUSH16 RP0
    CALL fn_factorial_0
    ADJSP +2
    ST16 [g_answer_0+0],RP0
; C recursion.c:17  return answer;
    LD16 RP0,[g_answer_0]
    JMP L_7
L_9:
    LDI16 RP0,0
L_7:
    LDI16 RP1,8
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
