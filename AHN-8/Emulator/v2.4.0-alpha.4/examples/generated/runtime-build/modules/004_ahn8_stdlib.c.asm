; AHN-8 C relocatable module
.global c_616273
.global c_61746F69
.global c_72616E64
.global c_7372616E64
.section .bss
g_random_state_0:
.space 2
.section .text
__module_init:
; C ahn8_stdlib.c:2  static unsigned int random_state=1;
    LDI16 RP0,0x0001
    ST16 [g_random_state_0+0],RP0
    RET

c_616273:
; C stdlib.h:3  int abs(int);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_2:
; C ahn8_stdlib.c:3  int abs(int x){return x<0?-x:x;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLT +3
    JMP L_4
    LDXI16 RP0,[RP3+0]
    NOT R0
    NOT R1
    INC16 RP0
    JMP L_5
L_4:
    LDXI16 RP0,[RP3+0]
L_5:
    JMP L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_61746F69:
; C stdlib.h:4  int atoi(const char *);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_7:
L_10:
; C ahn8_stdlib.c:5  while(*s==' '||(*s>=9&&*s<=13)) ++s;
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BNE +3
    JMP L_13
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BGE +3
    JMP L_15
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_16
L_15:
    LDI16 RP0,0
L_16:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_14
L_13:
    LDI16 RP0,1
L_14:
    OR R0,R1
    BNE +3
    JMP L_12
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
L_11:
    JMP L_10
L_12:
L_9:
; C ahn8_stdlib.c:6  int sign=1;
    LDI16 RP0,0x0001
    STXI16 [RP3+2],RP0
L_17:
; C ahn8_stdlib.c:7  if(*s=='-'){sign=-1;++s;}
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x002D
    CMP16 RP0,RP1
    BEQ +3
    JMP L_18
    LDI16 RP0,0xFFFF
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
L_20:
    JMP L_19
L_18:
; C ahn8_stdlib.c:8  else if(*s=='+')++s;
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x002B
    CMP16 RP0,RP1
    BEQ +3
    JMP L_21
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
L_21:
L_19:
; C ahn8_stdlib.c:9  int value=0;
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
L_23:
L_25:
; C ahn8_stdlib.c:10  while(*s>='0'&&*s<='9') value=value*10+(*s++-'0');
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0030
    CMP16 RP0,RP1
    BGE +3
    JMP L_28
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0039
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_29
L_28:
    LDI16 RP0,0
L_29:
    OR R0,R1
    BNE +3
    JMP L_27
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x000A
    CALL __mul
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+0],RP0
    MOV16 RP0,RP2
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0030
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+4],RP0
L_26:
    JMP L_25
L_27:
L_24:
; C ahn8_stdlib.c:11  return sign*value;
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+4]
    CALL __mul
    JMP L_6
L_8:
    LDI16 RP0,0
L_6:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_72616E64:
; C stdlib.h:5  int rand(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_31:
; C ahn8_stdlib.c:14  int rand(void){random_state=random_state*25173U+13849U;return (int)(random_state>>1);}
    LD16 RP0,[g_random_state_0]
    LDI16 RP1,0x6255
    CALL __mul
    LDI16 RP1,0x3619
    ADD16 RP0,RP1
    ST16 [g_random_state_0+0],RP0
    LD16 RP0,[g_random_state_0]
    SHR R1
    RCR R0
    JMP L_30
L_32:
    LDI16 RP0,0
L_30:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_7372616E64:
; C stdlib.h:6  void srand(unsigned int);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_34:
; C ahn8_stdlib.c:13  void srand(unsigned int seed){random_state=seed;}
    LDXI16 RP0,[RP3+0]
    ST16 [g_random_state_0+0],RP0
L_35:
    LDI16 RP0,0
L_33:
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
