#include <stdlib.h>
#include <limits.h>
#include <errno.h>
static int digit(char c){
    if(c>='0'&&c<='9')return c-'0';
    if(c>='A'&&c<='Z')return c-'A'+10;
    if(c>='a'&&c<='z')return c-'a'+10;
    return 99;
}
static unsigned long long parse(const char *src,char **end,int base,int width,int sg){
    const char *p=src;
    int neg=0,d,any=0,overflow=0;
    unsigned long long n=0,limit,cutoff,cutlim;
    if(end)*end=(char*)src;
    if(base!=0&&(base<2||base>36)){errno=EINVAL;return 0;}
    while(*p==' '||(*p>=9&&*p<=13))p++;
    if(*p=='-'||*p=='+'){neg=*p=='-';p++;}
    if((base==0||base==16)&&*p=='0'&&(p[1]=='x'||p[1]=='X')&&digit(p[2])<16){base=16;p+=2;}
    if(!base)base=*p=='0'?8:10;
    if(width==4)limit=sg?(neg?2147483648ULL:2147483647ULL):4294967295ULL;
    else limit=sg?(neg?9223372036854775808ULL:9223372036854775807ULL):18446744073709551615ULL;
    cutoff=limit/(unsigned int)base;cutlim=limit%(unsigned int)base;
    while((d=digit(*p))<base){
        any=1;
        if(!overflow){
            if(n>cutoff||(n==cutoff&&(unsigned int)d>cutlim)){overflow=1;n=limit;}
            else n=n*(unsigned int)base+(unsigned int)d;
        }
        p++;
    }
    if(!any)return 0;
    if(end)*end=(char*)p;
    if(overflow){errno=ERANGE;if(!sg)return limit;}
    if(neg)return 0ULL-n;
    return n;
}
long strtol(const char *s,char **end,int base){return (long)parse(s,end,base,4,1);}
unsigned long strtoul(const char *s,char **end,int base){return (unsigned long)parse(s,end,base,4,0);}
long long strtoll(const char *s,char **end,int base){return (long long)parse(s,end,base,8,1);}
unsigned long long strtoull(const char *s,char **end,int base){return parse(s,end,base,8,0);}
long atol(const char *s){return strtol(s,0,10);}
long long atoll(const char *s){return strtoll(s,0,10);}
long labs(long x){return x<0?-x:x;}
long long llabs(long long x){return x<0?-x:x;}
