; AHN-8 C relocatable module
.global c_6D616C6C6F63
.global c_63616C6C6F63
.global c_7265616C6C6F63
.global c_66726565
.extern c_6D656D637079
.extern c_6D656D736574
.section .bss
g_arena_0:
.space 2048
g_ready_2048:
.space 1
.section .text
__module_init:
    RET

c_6D616C6C6F63:
; C stdlib.h:7  void *malloc(size_t);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_2:
; C ahn8_heap.c:25  if(!n||n>HEAP_SIZE-4) return NULL;
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ +3
    JMP L_6
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x07FC
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHI +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_7
L_6:
    LDI16 RP0,1
L_7:
    OR R0,R1
    BNE +3
    JMP L_4
    LDI16 RP0,0x0000
    JMP L_1
L_4:
; C ahn8_heap.c:26  init();
    CALL fn_init_26
; C ahn8_heap.c:27  n=(n+1U)&65534U;
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    LDI16 RP1,0xFFFE
    AND R0,R2
    AND R1,R3
    STXI16 [RP3+0],RP0
; C ahn8_heap.c:28  HeapBlock *p=(HeapBlock*)base();
    CALL fn_base_23
    STXI16 [RP3+2],RP0
L_8:
L_10:
; C ahn8_heap.c:29  while((uint8_t*)p<end()) {
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL fn_end_24
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLO +3
    JMP L_12
; C ahn8_heap.c:30  if(!p->used&&p->size>=n) {
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_16
    LDXI16 RP0,[RP3+2]
    LDX16 RP0,[RP0]
    LDXI16 RP1,[RP3+0]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_17
L_16:
    LDI16 RP0,0
L_17:
    OR R0,R1
    BNE +3
    JMP L_14
; C ahn8_heap.c:31  if(p->size-n>=6) {
    LDXI16 RP0,[RP3+2]
    LDX16 RP0,[RP0]
    LDXI16 RP1,[RP3+0]
    SUB16 RP0,RP1
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    BHS +3
    JMP L_19
; C ahn8_heap.c:32  HeapBlock *q=(HeapBlock*)((uint8_t*)p+4+n);
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    STXI16 [RP3+4],RP0
L_22:
; C ahn8_heap.c:33  q->size=p->size-n-4; q->used=0;
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDX16 RP0,[RP0]
    LDXI16 RP1,[RP3+0]
    SUB16 RP0,RP1
    LDI16 RP1,0x0004
    SUB16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    POP16 RP1
    STX16 [RP1],RP0
; C ahn8_heap.c:34  p->size=n;
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    POP16 RP1
    STX16 [RP1],RP0
L_21:
L_19:
; C ahn8_heap.c:36  p->used=1;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0001
    POP16 RP1
    STX16 [RP1],RP0
; C ahn8_heap.c:37  return (void*)((uint8_t*)p+4);
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    JMP L_1
L_18:
L_14:
; C ahn8_heap.c:39  p=next(p);
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL fn_next_25
    ADJSP +2
    STXI16 [RP3+2],RP0
L_13:
L_11:
; C ahn8_heap.c:29  while((uint8_t*)p<end()) {
    JMP L_10
L_12:
L_9:
; C ahn8_heap.c:41  return NULL;
    LDI16 RP0,0x0000
    JMP L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_63616C6C6F63:
; C stdlib.h:8  void *calloc(size_t, size_t);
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
L_24:
; C ahn8_heap.c:57  if(!n||!width||width>(HEAP_SIZE-4)/n)return NULL;
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ +3
    JMP L_30
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_31
L_30:
    LDI16 RP0,1
L_31:
    OR R0,R1
    BEQ +3
    JMP L_28
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0x07FC
    LDXI16 RP1,[RP3+0]
    CALL __udiv
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHI +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_29
L_28:
    LDI16 RP0,1
L_29:
    OR R0,R1
    BNE +3
    JMP L_26
    LDI16 RP0,0x0000
    JMP L_23
L_26:
; C ahn8_heap.c:58  size_t bytes=n*width;
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+2]
    CALL __mul
    STXI16 [RP3+4],RP0
L_32:
; C ahn8_heap.c:59  void *p=malloc(bytes);
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    CALL c_6D616C6C6F63
    ADJSP +2
    STXI16 [RP3+6],RP0
L_33:
; C ahn8_heap.c:60  if(p)memset(p,0,bytes);
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BNE +3
    JMP L_34
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    CALL c_6D656D736574
    ADJSP +6
L_34:
; C ahn8_heap.c:61  return p;
    LDXI16 RP0,[RP3+6]
    JMP L_23
L_25:
    LDI16 RP0,0
L_23:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_7265616C6C6F63:
; C stdlib.h:9  void *realloc(void *, size_t);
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
L_37:
; C ahn8_heap.c:64  if(!ptr)return malloc(n);
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_39
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL c_6D616C6C6F63
    ADJSP +2
    JMP L_36
L_39:
; C ahn8_heap.c:65  if(!n){free(ptr);return NULL;}
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_41
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_66726565
    ADJSP +2
    LDI16 RP0,0x0000
    JMP L_36
L_43:
L_41:
; C ahn8_heap.c:66  if(!ready)return NULL;
    LD R0,[g_ready_2048]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_44
    LDI16 RP0,0x0000
    JMP L_36
L_44:
; C ahn8_heap.c:67  HeapBlock *p=find(ptr);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL fn_find_27
    ADJSP +2
    STXI16 [RP3+4],RP0
L_46:
; C ahn8_heap.c:68  if(!p)return NULL;
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_47
    LDI16 RP0,0x0000
    JMP L_36
L_47:
; C ahn8_heap.c:69  if(p->size>=n)return ptr;
    LDXI16 RP0,[RP3+4]
    LDX16 RP0,[RP0]
    LDXI16 RP1,[RP3+2]
    CMP16 RP0,RP1
    BHS +3
    JMP L_49
    LDXI16 RP0,[RP3+0]
    JMP L_36
L_49:
; C ahn8_heap.c:70  void *q=malloc(n);
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL c_6D616C6C6F63
    ADJSP +2
    STXI16 [RP3+6],RP0
L_51:
; C ahn8_heap.c:71  if(!q)return NULL;
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_52
    LDI16 RP0,0x0000
    JMP L_36
L_52:
; C ahn8_heap.c:72  memcpy(q,ptr,p->size);
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDX16 RP0,[RP0]
    PUSH16 RP0
    CALL c_6D656D637079
    ADJSP +6
; C ahn8_heap.c:73  free(ptr);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_66726565
    ADJSP +2
; C ahn8_heap.c:74  return q;
    LDXI16 RP0,[RP3+6]
    JMP L_36
L_38:
    LDI16 RP0,0
L_36:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_66726565:
; C stdlib.h:10  void free(void *);
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_55:
; C ahn8_heap.c:44  if(!ptr||!ready)return;
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ +3
    JMP L_59
    LD R0,[g_ready_2048]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_60
L_59:
    LDI16 RP0,1
L_60:
    OR R0,R1
    BNE +3
    JMP L_57
    LDI16 RP0,0
    JMP L_54
L_57:
; C ahn8_heap.c:45  HeapBlock *p=find(ptr);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL fn_find_27
    ADJSP +2
    STXI16 [RP3+2],RP0
L_61:
; C ahn8_heap.c:46  if(!p)return;
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_62
    LDI16 RP0,0
    JMP L_54
L_62:
; C ahn8_heap.c:47  p->used=0;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    POP16 RP1
    STX16 [RP1],RP0
; C ahn8_heap.c:48  p=(HeapBlock*)base();
    CALL fn_base_23
    STXI16 [RP3+2],RP0
L_65:
; C ahn8_heap.c:49  while((uint8_t*)p<end()) {
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL fn_end_24
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLO +3
    JMP L_67
; C ahn8_heap.c:50  HeapBlock *q=next(p);
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL fn_next_25
    ADJSP +2
    STXI16 [RP3+4],RP0
L_69:
; C ahn8_heap.c:51  if(!p->used&&(uint8_t*)q<end()&&!q->used)
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_74
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    CALL fn_end_24
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_75
L_74:
    LDI16 RP0,0
L_75:
    OR R0,R1
    BNE +3
    JMP L_72
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_73
L_72:
    LDI16 RP0,0
L_73:
    OR R0,R1
    BNE +3
    JMP L_70
; C ahn8_heap.c:52  p->size+=4+q->size;
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,0x0004
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
    JMP L_71
L_70:
; C ahn8_heap.c:53  else p=q;
    LDXI16 RP0,[RP3+4]
    STXI16 [RP3+2],RP0
L_71:
L_68:
L_66:
; C ahn8_heap.c:49  while((uint8_t*)p<end()) {
    JMP L_65
L_67:
L_64:
L_56:
    LDI16 RP0,0
L_54:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

fn_base_23:
; C ahn8_heap.c:7  static uint8_t *base(void){return (uint8_t*)arena;}
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_77:
    LDI16 RP0,g_arena_0
    JMP L_76
L_78:
    LDI16 RP0,0
L_76:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_end_24:
; C ahn8_heap.c:8  static uint8_t *end(void){return base()+HEAP_SIZE;}
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_80:
    CALL fn_base_23
    LDI16 RP1,0x0800
    ADD16 RP0,RP1
    JMP L_79
L_81:
    LDI16 RP0,0
L_79:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_next_25:
; C ahn8_heap.c:9  static HeapBlock *next(HeapBlock *p){return (HeapBlock*)((uint8_t*)p+4+p->size);}
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_83:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    JMP L_82
L_84:
    LDI16 RP0,0
L_82:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_init_26:
; C ahn8_heap.c:10  static void init(void) {
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_86:
; C ahn8_heap.c:11  if(!ready) {
    LD R0,[g_ready_2048]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_88
; C ahn8_heap.c:12  HeapBlock *p=(HeapBlock*)base();
    CALL fn_base_23
    STXI16 [RP3+0],RP0
L_91:
; C ahn8_heap.c:13  p->size=HEAP_SIZE-4; p->used=0; ready=1;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0x07FC
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,0x0001
    LDI R1,0
    ST [g_ready_2048+0],R0
L_90:
L_88:
L_87:
    LDI16 RP0,0
L_85:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_find_27:
; C ahn8_heap.c:16  static HeapBlock *find(void *ptr) {
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_93:
; C ahn8_heap.c:17  HeapBlock *p=(HeapBlock*)base();
    CALL fn_base_23
    STXI16 [RP3+2],RP0
L_95:
L_97:
; C ahn8_heap.c:18  while((uint8_t*)p<end()) {
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL fn_end_24
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLO +3
    JMP L_99
; C ahn8_heap.c:19  if(p->used&&(void*)((uint8_t*)p+4)==ptr) return p;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    BNE +3
    JMP L_103
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    LDXI16 RP1,[RP3+0]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_104
L_103:
    LDI16 RP0,0
L_104:
    OR R0,R1
    BNE +3
    JMP L_101
    LDXI16 RP0,[RP3+2]
    JMP L_92
L_101:
; C ahn8_heap.c:20  p=next(p);
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL fn_next_25
    ADJSP +2
    STXI16 [RP3+2],RP0
L_100:
L_98:
; C ahn8_heap.c:18  while((uint8_t*)p<end()) {
    JMP L_97
L_99:
L_96:
; C ahn8_heap.c:22  return NULL;
    LDI16 RP0,0x0000
    JMP L_92
L_94:
    LDI16 RP0,0
L_92:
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
; Unsigned restoring division, with a sign wrapper.
; RP0 = quotient, RP2 = remainder. R7 bit 0 negates the quotient.
; Bit 1 negates the remainder, which follows the dividend's sign.
__sdiv:
    PUSH16 RP3
    LDI R7,0
    TEST R1,R1
    BPL __div_rhs
    NOT R0
    NOT R1
    INC16 RP0
    LDI R7,3
__div_rhs:
    TEST R3,R3
    BPL __div_run
    NOT R2
    NOT R3
    INC16 RP1
    XORI R7,1
    JR __div_run
__udiv:
    PUSH16 RP3
    LDI R7,0
__div_run:
    MOV R6,R2
    OR R6,R3
    BEQ __div_zero
    LDI R6,16
    LDI16 RP2,0
__div_loop:
    ADD16 RP0,RP0
    ADC16 RP2,RP2
    CMP16 RP2,RP1
    BLO __div_next
    SUB16 RP2,RP1
    INC16 RP0
__div_next:
    DEC R6
    BNE __div_loop
    SHR R7
    BCC __div_sign_r
    NOT R0
    NOT R1
    INC16 RP0
__div_sign_r:
    SHR R7
    BCC __div_done
    NOT R4
    NOT R5
    INC16 RP2
__div_done:
    POP16 RP3
    RET
__div_zero:
    HALT
    JR __div_zero
