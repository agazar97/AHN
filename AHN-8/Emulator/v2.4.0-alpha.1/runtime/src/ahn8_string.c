#include <string.h>
void *memcpy(void *dst,const void *src,size_t n) {
    uint8_t *d=(uint8_t*)dst;
    const uint8_t *s=(const uint8_t*)src;
    while(n--) *d++=*s++;
    return dst;
}
void *memmove(void *dst,const void *src,size_t n) {
    uint8_t *d=(uint8_t*)dst;
    const uint8_t *s=(const uint8_t*)src;
    if((uintptr_t)d < (uintptr_t)s) {
        while(n--) *d++=*s++;
    } else {
        d+=n; s+=n;
        while(n--) *--d=*--s;
    }
    return dst;
}
void *memset(void *dst,int c,size_t n) {
    uint8_t *d=(uint8_t*)dst;
    while(n--) *d++=(uint8_t)c;
    return dst;
}
int memcmp(const void *a,const void *b,size_t n) {
    const uint8_t *p=(const uint8_t*)a,*q=(const uint8_t*)b;
    while(n--) {
        int x=*p++- *q++;
        if(x) return x;
    }
    return 0;
}
void *memchr(const void *a,int c,size_t n) {
    const uint8_t *p=(const uint8_t*)a;
    while(n--) {
        if(*p==(uint8_t)c) return (void*)p;
        ++p;
    }
    return NULL;
}
size_t strlen(const char *s) {
    size_t n=0;
    while(*s++) ++n;
    return n;
}
char *strcpy(char *d,const char *s) {
    char *out=d;
    while((*d++=*s++)!=0) {}
    return out;
}
char *strncpy(char *d,const char *s,size_t n) {
    char *out=d;
    while(n&&*s) { *d++=*s++; --n; }
    while(n--) *d++=0;
    return out;
}
char *strcat(char *d,const char *s) {
    char *out=d;
    while(*d) ++d;
    strcpy(d,s);
    return out;
}
char *strncat(char *d,const char *s,size_t n) {
    char *out=d;
    while(*d) ++d;
    while(n&&*s) { *d++=*s++; --n; }
    *d=0;
    return out;
}
int strcmp(const char *a,const char *b) {
    while(*a&&*a==*b) { ++a; ++b; }
    return *a-*b;
}
int strncmp(const char *a,const char *b,size_t n) {
    while(n--) {
        int x=*a-*b;
        if(x||!*a) return x;
        ++a; ++b;
    }
    return 0;
}
char *strchr(const char *s,int c) {
    while(1) {
        if(*s==(char)c) return (char*)s;
        if(!*s) return NULL;
        ++s;
    }
    return NULL;
}
char *strrchr(const char *s,int c) {
    const char *found=NULL;
    while(1) {
        if(*s==(char)c) found=s;
        if(!*s) return (char*)found;
        ++s;
    }
    return NULL;
}
char *strstr(const char *s,const char *needle) {
    size_t n=strlen(needle);
    if(!n) return (char*)s;
    while(*s) {
        if(!strncmp(s,needle,n)) return (char*)s;
        ++s;
    }
    return NULL;
}
