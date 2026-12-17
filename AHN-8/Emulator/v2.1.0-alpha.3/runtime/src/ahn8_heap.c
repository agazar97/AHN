#include <stdlib.h>
#include <string.h>
#define HEAP_SIZE 2048U
typedef struct HeapBlock { size_t size; uint16_t used; } HeapBlock;
static uint16_t arena[1024];
static uint8_t ready;
static uint8_t *base(void){return (uint8_t*)arena;}
static uint8_t *end(void){return base()+HEAP_SIZE;}
static HeapBlock *next(HeapBlock *p){return (HeapBlock*)((uint8_t*)p+4+p->size);}
static void init(void) {
    if(!ready) {
        HeapBlock *p=(HeapBlock*)base();
        p->size=HEAP_SIZE-4; p->used=0; ready=1;
    }
}
static HeapBlock *find(void *ptr) {
    HeapBlock *p=(HeapBlock*)base();
    while((uint8_t*)p<end()) {
        if(p->used&&(void*)((uint8_t*)p+4)==ptr) return p;
        p=next(p);
    }
    return NULL;
}
void *malloc(size_t n) {
    if(!n||n>HEAP_SIZE-4) return NULL;
    init();
    n=(n+1U)&65534U;
    HeapBlock *p=(HeapBlock*)base();
    while((uint8_t*)p<end()) {
        if(!p->used&&p->size>=n) {
            if(p->size-n>=6) {
                HeapBlock *q=(HeapBlock*)((uint8_t*)p+4+n);
                q->size=p->size-n-4; q->used=0;
                p->size=n;
            }
            p->used=1;
            return (void*)((uint8_t*)p+4);
        }
        p=next(p);
    }
    return NULL;
}
void free(void *ptr) {
    if(!ptr||!ready)return;
    HeapBlock *p=find(ptr);
    if(!p)return;
    p->used=0;
    p=(HeapBlock*)base();
    while((uint8_t*)p<end()) {
        HeapBlock *q=next(p);
        if(!p->used&&(uint8_t*)q<end()&&!q->used)
            p->size+=4+q->size;
        else p=q;
    }
}
void *calloc(size_t n,size_t width) {
    if(!n||!width||width>(HEAP_SIZE-4)/n)return NULL;
    size_t bytes=n*width;
    void *p=malloc(bytes);
    if(p)memset(p,0,bytes);
    return p;
}
void *realloc(void *ptr,size_t n) {
    if(!ptr)return malloc(n);
    if(!n){free(ptr);return NULL;}
    if(!ready)return NULL;
    HeapBlock *p=find(ptr);
    if(!p)return NULL;
    if(p->size>=n)return ptr;
    void *q=malloc(n);
    if(!q)return NULL;
    memcpy(q,ptr,p->size);
    free(ptr);
    return q;
}
