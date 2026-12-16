; AHN-8 Studio 0.6.0  |  generated for ISA 1.0
.org 0
.word __boot
.org 0x1000
__boot:
    LDI16 RP3,0xC000
    CALL fn_main_1
__stop:
    HALT
    JR __stop

fn_print_at_0:
; C message.c:4  void print_at(volatile char *dst, const char *src)
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_2:
L_5:
; C message.c:6  while (*src)
    LDXI16 RP0,[RP3+2]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_7
; C message.c:7  *dst++ = *src++;
    LDXI16 RP0,[RP3+0]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+0],RP0
    MOV16 RP0,RP2
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+2],RP0
    MOV16 RP0,RP2
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_6:
; C message.c:6  while (*src)
    JMP L_5
L_7:
L_4:
; C message.c:8  *dst = 0;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_main_1:
; C message.c:11  int main(void)
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_9:
; C message.c:13  volatile char *screen = (volatile char *)0x8000;
    LDI16 RP0,0x8000
    STXI16 [RP3+0],RP0
L_11:
; C message.c:14  print_at(screen, "Hello, AHN-8!");
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,str_0
    PUSH16 RP0
    CALL fn_print_at_0
    ADJSP +4
; C message.c:15  print_at(screen + 16, "Compiled from C");
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0010
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,str_1
    PUSH16 RP0
    CALL fn_print_at_0
    ADJSP +4
; C message.c:16  return screen[0];
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0000
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    JMP L_8
L_10:
    LDI16 RP0,0
L_8:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
str_0:
    .byte 72,101,108,108,111,44,32,65,72,78,45,56,33,0
str_1:
    .byte 67,111,109,112,105,108,101,100,32,102,114,111,109,32,67,0
