; AHN-8 C relocatable module
.global c_6D656D637079
.global c_6D656D6D6F7665
.global c_6D656D736574
.global c_6D656D636D70
.global c_6D656D636872
.global c_7374726C656E
.global c_737472637079
.global c_7374726E637079
.global c_737472636174
.global c_7374726E636174
.global c_737472636D70
.global c_7374726E636D70
.global c_737472636872
.global c_73747272636872
.global c_737472737472
.section .bss
.section .text
__module_init:
    RET

c_6D656D637079:
; C string.h:2  void *memcpy(void *, const void *, size_t);
    LDI16 RP1,10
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
    STXI16 [RP3+4],RP0
L_2:
; C ahn8_string.c:3  uint8_t *d=(uint8_t*)dst;
    LDXI16 RP0,[RP3+0]
    STXI16 [RP3+6],RP0
L_4:
; C ahn8_string.c:4  const uint8_t *s=(const uint8_t*)src;
    LDXI16 RP0,[RP3+2]
    STXI16 [RP3+8],RP0
L_5:
L_7:
; C ahn8_string.c:5  while(n--) *d++=*s++;
    LDXI16 RP0,[RP3+4]
    MOV16 RP2,RP0
    DEC16 RP0
    STXI16 [RP3+4],RP0
    MOV16 RP0,RP2
    OR R0,R1
    BNE +3
    JMP L_9
    LDXI16 RP0,[RP3+6]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+6],RP0
    MOV16 RP0,RP2
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+8],RP0
    MOV16 RP0,RP2
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_8:
    JMP L_7
L_9:
L_6:
; C ahn8_string.c:6  return dst;
    LDXI16 RP0,[RP3+0]
    JMP L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_6D656D6D6F7665:
; C string.h:3  void *memmove(void *, const void *, size_t);
    LDI16 RP1,10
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
    STXI16 [RP3+4],RP0
L_11:
; C ahn8_string.c:9  uint8_t *d=(uint8_t*)dst;
    LDXI16 RP0,[RP3+0]
    STXI16 [RP3+6],RP0
L_13:
; C ahn8_string.c:10  const uint8_t *s=(const uint8_t*)src;
    LDXI16 RP0,[RP3+2]
    STXI16 [RP3+8],RP0
L_14:
; C ahn8_string.c:11  if((uintptr_t)d < (uintptr_t)s) {
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLO +3
    JMP L_15
L_19:
; C ahn8_string.c:12  while(n--) *d++=*s++;
    LDXI16 RP0,[RP3+4]
    MOV16 RP2,RP0
    DEC16 RP0
    STXI16 [RP3+4],RP0
    MOV16 RP0,RP2
    OR R0,R1
    BNE +3
    JMP L_21
    LDXI16 RP0,[RP3+6]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+6],RP0
    MOV16 RP0,RP2
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+8],RP0
    MOV16 RP0,RP2
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_20:
    JMP L_19
L_21:
L_18:
L_17:
    JMP L_16
L_15:
; C ahn8_string.c:14  d+=n; s+=n;
    LDXI16 RP0,[RP3+6]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+8]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    STXI16 [RP3+8],RP0
L_24:
; C ahn8_string.c:15  while(n--) *--d=*--s;
    LDXI16 RP0,[RP3+4]
    MOV16 RP2,RP0
    DEC16 RP0
    STXI16 [RP3+4],RP0
    MOV16 RP0,RP2
    OR R0,R1
    BNE +3
    JMP L_26
    LDXI16 RP0,[RP3+6]
    DEC16 RP0
    STXI16 [RP3+6],RP0
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    DEC16 RP0
    STXI16 [RP3+8],RP0
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_25:
    JMP L_24
L_26:
L_23:
L_22:
L_16:
; C ahn8_string.c:17  return dst;
    LDXI16 RP0,[RP3+0]
    JMP L_10
L_12:
    LDI16 RP0,0
L_10:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_6D656D736574:
; C string.h:4  void *memset(void *, int, size_t);
    LDI16 RP1,8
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
    STXI16 [RP3+4],RP0
L_28:
; C ahn8_string.c:20  uint8_t *d=(uint8_t*)dst;
    LDXI16 RP0,[RP3+0]
    STXI16 [RP3+6],RP0
L_30:
L_32:
; C ahn8_string.c:21  while(n--) *d++=(uint8_t)c;
    LDXI16 RP0,[RP3+4]
    MOV16 RP2,RP0
    DEC16 RP0
    STXI16 [RP3+4],RP0
    MOV16 RP0,RP2
    OR R0,R1
    BNE +3
    JMP L_34
    LDXI16 RP0,[RP3+6]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+6],RP0
    MOV16 RP0,RP2
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_33:
    JMP L_32
L_34:
L_31:
; C ahn8_string.c:22  return dst;
    LDXI16 RP0,[RP3+0]
    JMP L_27
L_29:
    LDI16 RP0,0
L_27:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6D656D636D70:
; C string.h:5  int memcmp(const void *, const void *, size_t);
    LDI16 RP1,12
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
    STXI16 [RP3+4],RP0
L_36:
; C ahn8_string.c:25  const uint8_t *p=(const uint8_t*)a,*q=(const uint8_t*)b;
    LDXI16 RP0,[RP3+0]
    STXI16 [RP3+6],RP0
L_38:
    LDXI16 RP0,[RP3+2]
    STXI16 [RP3+8],RP0
L_39:
L_41:
; C ahn8_string.c:26  while(n--) {
    LDXI16 RP0,[RP3+4]
    MOV16 RP2,RP0
    DEC16 RP0
    STXI16 [RP3+4],RP0
    MOV16 RP0,RP2
    OR R0,R1
    BNE +3
    JMP L_43
; C ahn8_string.c:27  int x=*p++- *q++;
    LDXI16 RP0,[RP3+6]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+6],RP0
    MOV16 RP0,RP2
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+8],RP0
    MOV16 RP0,RP2
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    STXI16 [RP3+10],RP0
L_45:
; C ahn8_string.c:28  if(x) return x;
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    BNE +3
    JMP L_46
    LDXI16 RP0,[RP3+10]
    JMP L_35
L_46:
L_44:
L_42:
; C ahn8_string.c:26  while(n--) {
    JMP L_41
L_43:
L_40:
; C ahn8_string.c:30  return 0;
    LDI16 RP0,0x0000
    JMP L_35
L_37:
    LDI16 RP0,0
L_35:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_6D656D636872:
; C string.h:6  void *memchr(const void *, int, size_t);
    LDI16 RP1,8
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
    STXI16 [RP3+4],RP0
L_49:
; C ahn8_string.c:33  const uint8_t *p=(const uint8_t*)a;
    LDXI16 RP0,[RP3+0]
    STXI16 [RP3+6],RP0
L_51:
L_53:
; C ahn8_string.c:34  while(n--) {
    LDXI16 RP0,[RP3+4]
    MOV16 RP2,RP0
    DEC16 RP0
    STXI16 [RP3+4],RP0
    MOV16 RP0,RP2
    OR R0,R1
    BNE +3
    JMP L_55
; C ahn8_string.c:35  if(*p==(uint8_t)c) return (void*)p;
    LDXI16 RP0,[RP3+6]
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BEQ +3
    JMP L_57
    LDXI16 RP0,[RP3+6]
    JMP L_48
L_57:
; C ahn8_string.c:36  ++p;
    LDXI16 RP0,[RP3+6]
    INC16 RP0
    STXI16 [RP3+6],RP0
L_56:
L_54:
; C ahn8_string.c:34  while(n--) {
    JMP L_53
L_55:
L_52:
; C ahn8_string.c:38  return NULL;
    LDI16 RP0,0x0000
    JMP L_48
L_50:
    LDI16 RP0,0
L_48:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_7374726C656E:
; C string.h:7  size_t strlen(const char *);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_60:
; C ahn8_string.c:41  size_t n=0;
    LDI16 RP0,0x0000
    STXI16 [RP3+2],RP0
L_62:
L_64:
; C ahn8_string.c:42  while(*s++) ++n;
    LDXI16 RP0,[RP3+0]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+0],RP0
    MOV16 RP0,RP2
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_66
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    STXI16 [RP3+2],RP0
L_65:
    JMP L_64
L_66:
L_63:
; C ahn8_string.c:43  return n;
    LDXI16 RP0,[RP3+2]
    JMP L_59
L_61:
    LDI16 RP0,0
L_59:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_737472637079:
; C string.h:8  char *strcpy(char *, const char *);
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
L_68:
; C ahn8_string.c:46  char *out=d;
    LDXI16 RP0,[RP3+0]
    STXI16 [RP3+4],RP0
L_70:
L_72:
; C ahn8_string.c:47  while((*d++=*s++)!=0) {}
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
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BNE +3
    JMP L_74
L_75:
L_73:
    JMP L_72
L_74:
L_71:
; C ahn8_string.c:48  return out;
    LDXI16 RP0,[RP3+4]
    JMP L_67
L_69:
    LDI16 RP0,0
L_67:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_7374726E637079:
; C string.h:9  char *strncpy(char *, const char *, size_t);
    LDI16 RP1,8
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
    STXI16 [RP3+4],RP0
L_77:
; C ahn8_string.c:51  char *out=d;
    LDXI16 RP0,[RP3+0]
    STXI16 [RP3+6],RP0
L_79:
L_81:
; C ahn8_string.c:52  while(n&&*s) { *d++=*s++; --n; }
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    BNE +3
    JMP L_84
    LDXI16 RP0,[RP3+2]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_85
L_84:
    LDI16 RP0,0
L_85:
    OR R0,R1
    BNE +3
    JMP L_83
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
    LDXI16 RP0,[RP3+4]
    DEC16 RP0
    STXI16 [RP3+4],RP0
L_86:
L_82:
    JMP L_81
L_83:
L_80:
L_88:
; C ahn8_string.c:53  while(n--) *d++=0;
    LDXI16 RP0,[RP3+4]
    MOV16 RP2,RP0
    DEC16 RP0
    STXI16 [RP3+4],RP0
    MOV16 RP0,RP2
    OR R0,R1
    BNE +3
    JMP L_90
    LDXI16 RP0,[RP3+0]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+0],RP0
    MOV16 RP0,RP2
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_89:
    JMP L_88
L_90:
L_87:
; C ahn8_string.c:54  return out;
    LDXI16 RP0,[RP3+6]
    JMP L_76
L_78:
    LDI16 RP0,0
L_76:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_737472636174:
; C string.h:10  char *strcat(char *, const char *);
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
L_92:
; C ahn8_string.c:57  char *out=d;
    LDXI16 RP0,[RP3+0]
    STXI16 [RP3+4],RP0
L_94:
L_96:
; C ahn8_string.c:58  while(*d) ++d;
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_98
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
L_97:
    JMP L_96
L_98:
L_95:
; C ahn8_string.c:59  strcpy(d,s);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL c_737472637079
    ADJSP +4
; C ahn8_string.c:60  return out;
    LDXI16 RP0,[RP3+4]
    JMP L_91
L_93:
    LDI16 RP0,0
L_91:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_7374726E636174:
; C string.h:11  char *strncat(char *, const char *, size_t);
    LDI16 RP1,8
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
    STXI16 [RP3+4],RP0
L_100:
; C ahn8_string.c:63  char *out=d;
    LDXI16 RP0,[RP3+0]
    STXI16 [RP3+6],RP0
L_102:
L_104:
; C ahn8_string.c:64  while(*d) ++d;
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_106
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
L_105:
    JMP L_104
L_106:
L_103:
L_108:
; C ahn8_string.c:65  while(n&&*s) { *d++=*s++; --n; }
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    BNE +3
    JMP L_111
    LDXI16 RP0,[RP3+2]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_112
L_111:
    LDI16 RP0,0
L_112:
    OR R0,R1
    BNE +3
    JMP L_110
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
    LDXI16 RP0,[RP3+4]
    DEC16 RP0
    STXI16 [RP3+4],RP0
L_113:
L_109:
    JMP L_108
L_110:
L_107:
; C ahn8_string.c:66  *d=0;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_string.c:67  return out;
    LDXI16 RP0,[RP3+6]
    JMP L_99
L_101:
    LDI16 RP0,0
L_99:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_737472636D70:
; C string.h:12  int strcmp(const char *, const char *);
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
L_115:
L_118:
; C ahn8_string.c:70  while(*a&&*a==*b) { ++a; ++b; }
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_121
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_122
L_121:
    LDI16 RP0,0
L_122:
    OR R0,R1
    BNE +3
    JMP L_120
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    STXI16 [RP3+2],RP0
L_123:
L_119:
    JMP L_118
L_120:
L_117:
; C ahn8_string.c:71  return *a-*b;
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    JMP L_114
L_116:
    LDI16 RP0,0
L_114:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_7374726E636D70:
; C string.h:13  int strncmp(const char *, const char *, size_t);
    LDI16 RP1,8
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
    STXI16 [RP3+4],RP0
L_125:
L_128:
; C ahn8_string.c:74  while(n--) {
    LDXI16 RP0,[RP3+4]
    MOV16 RP2,RP0
    DEC16 RP0
    STXI16 [RP3+4],RP0
    MOV16 RP0,RP2
    OR R0,R1
    BNE +3
    JMP L_130
; C ahn8_string.c:75  int x=*a-*b;
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    STXI16 [RP3+6],RP0
L_132:
; C ahn8_string.c:76  if(x||!*a) return x;
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ +3
    JMP L_135
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_136
L_135:
    LDI16 RP0,1
L_136:
    OR R0,R1
    BNE +3
    JMP L_133
    LDXI16 RP0,[RP3+6]
    JMP L_124
L_133:
; C ahn8_string.c:77  ++a; ++b;
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    STXI16 [RP3+2],RP0
L_131:
L_129:
; C ahn8_string.c:74  while(n--) {
    JMP L_128
L_130:
L_127:
; C ahn8_string.c:79  return 0;
    LDI16 RP0,0x0000
    JMP L_124
L_126:
    LDI16 RP0,0
L_124:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_737472636872:
; C string.h:14  char *strchr(const char *, int);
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
L_138:
L_141:
; C ahn8_string.c:82  while(1) {
    LDI16 RP0,0x0001
    OR R0,R1
    BNE +3
    JMP L_143
; C ahn8_string.c:83  if(*s==(char)c) return (char*)s;
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BEQ +3
    JMP L_145
    LDXI16 RP0,[RP3+0]
    JMP L_137
L_145:
; C ahn8_string.c:84  if(!*s) return NULL;
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_147
    LDI16 RP0,0x0000
    JMP L_137
L_147:
; C ahn8_string.c:85  ++s;
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
L_144:
L_142:
; C ahn8_string.c:82  while(1) {
    JMP L_141
L_143:
L_140:
; C ahn8_string.c:87  return NULL;
    LDI16 RP0,0x0000
    JMP L_137
L_139:
    LDI16 RP0,0
L_137:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_73747272636872:
; C string.h:15  char *strrchr(const char *, int);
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
L_150:
; C ahn8_string.c:90  const char *found=NULL;
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
L_152:
L_154:
; C ahn8_string.c:91  while(1) {
    LDI16 RP0,0x0001
    OR R0,R1
    BNE +3
    JMP L_156
; C ahn8_string.c:92  if(*s==(char)c) found=s;
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BEQ +3
    JMP L_158
    LDXI16 RP0,[RP3+0]
    STXI16 [RP3+4],RP0
L_158:
; C ahn8_string.c:93  if(!*s) return (char*)found;
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_160
    LDXI16 RP0,[RP3+4]
    JMP L_149
L_160:
; C ahn8_string.c:94  ++s;
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
L_157:
L_155:
; C ahn8_string.c:91  while(1) {
    JMP L_154
L_156:
L_153:
; C ahn8_string.c:96  return NULL;
    LDI16 RP0,0x0000
    JMP L_149
L_151:
    LDI16 RP0,0
L_149:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_737472737472:
; C string.h:16  char *strstr(const char *, const char *);
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_163:
; C ahn8_string.c:99  size_t n=strlen(needle);
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL c_7374726C656E
    ADJSP +2
    STXI16 [RP3+4],RP0
L_165:
; C ahn8_string.c:100  if(!n) return (char*)s;
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_166
    LDXI16 RP0,[RP3+0]
    JMP L_162
L_166:
L_169:
; C ahn8_string.c:101  while(*s) {
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_171
; C ahn8_string.c:102  if(!strncmp(s,needle,n)) return (char*)s;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    CALL c_7374726E636D70
    ADJSP +6
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_173
    LDXI16 RP0,[RP3+0]
    JMP L_162
L_173:
; C ahn8_string.c:103  ++s;
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
L_172:
L_170:
; C ahn8_string.c:101  while(*s) {
    JMP L_169
L_171:
L_168:
; C ahn8_string.c:105  return NULL;
    LDI16 RP0,0x0000
    JMP L_162
L_164:
    LDI16 RP0,0
L_162:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
