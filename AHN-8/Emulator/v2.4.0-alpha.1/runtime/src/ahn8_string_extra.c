#include <string.h>
static int has(const char *set,char c){while(*set){if(*set==c)return 1;set++;}return 0;}
size_t strspn(const char *s,const char *set){size_t n=0;while(s[n]&&has(set,s[n]))n++;return n;}
size_t strcspn(const char *s,const char *set){size_t n=0;while(s[n]&&!has(set,s[n]))n++;return n;}
char *strpbrk(const char *s,const char *set){while(*s){if(has(set,*s))return (char*)s;s++;}return 0;}
char *strtok(char *s,const char *set){
    static char *next;
    char *start;
    if(s)next=s;
    if(!next)return 0;
    next+=strspn(next,set);
    if(!*next){next=0;return 0;}
    start=next;
    next+=strcspn(next,set);
    if(*next){*next=0;next++;}else next=0;
    return start;
}
