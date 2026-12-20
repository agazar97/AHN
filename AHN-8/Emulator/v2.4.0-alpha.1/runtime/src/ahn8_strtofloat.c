#include <stdlib.h>
#include <errno.h>
#include <float.h>
#include <math.h>
static int ci(char c,char lo){return c==lo||c==lo-32;}
double strtod(const char *src,char **end){
    const char *p=src;
    const char *mark;
    int neg=0,any=0,dot=0,started=0,kept=0,e=0,ex=0,eneg=0,d;
    double m=0.0;
    if(end)*end=(char*)src;
    while(*p==' '||(*p>=9&&*p<=13))p++;
    if(*p=='-'||*p=='+'){neg=*p=='-';p++;}
    if(ci(p[0],'i')&&ci(p[1],'n')&&ci(p[2],'f')){
        p+=3;
        if(ci(p[0],'i')&&ci(p[1],'n')&&ci(p[2],'i')&&ci(p[3],'t')&&ci(p[4],'y'))p+=5;
        if(end)*end=(char*)p;return neg?-HUGE_VAL:HUGE_VAL;
    }
    if(ci(p[0],'n')&&ci(p[1],'a')&&ci(p[2],'n')){if(end)*end=(char*)(p+3);return (double)NAN;}
    while(1){
        if(*p=='.'&&!dot){dot=1;p++;continue;}
        if(*p<'0'||*p>'9')break;
        any=1;d=*p-'0';p++;
        if(d)started=1;
        if(started&&kept<17){m=m*10.0+(double)d;kept++;if(dot&&e>-4096)e--;}
        else if(!started&&dot){if(e>-4096)e--;}
        else if(!dot&&kept==17){if(e<4096)e++;}
    }
    if(!any)return 0.0;
    if(*p=='e'||*p=='E'){
        mark=p;p++;
        if(*p=='+'||*p=='-'){eneg=*p=='-';p++;}
        if(*p<'0'||*p>'9')p=mark;
        else{
            while(*p>='0'&&*p<='9'){if(ex<4096){if(ex>409)ex=4096;else {ex=ex*10+(*p-'0');if(ex>4096)ex=4096;}}p++;}
            e+=eneg?-ex:ex;
        }
    }
    if(end)*end=(char*)p;
    if(!started)return neg?-0.0:0.0;
    while(e>=100){m*=1e100;e-=100;if(!isfinite(m))break;}
    while(e>0&&isfinite(m)){m*=10.0;e--;}
    while(e<=-100){m*=1e-100;e+=100;if(!m)break;}
    while(e<0&&m){m*=0.1;e++;}
    if(!isfinite(m)||m<DBL_MIN)errno=ERANGE;
    return neg?-m:m;
}
float strtof(const char *s,char **end){
    double d=strtod(s,end);
    float f=(float)d;
    if(isfinite(d)&&d!=0.0&&(!isfinite(f)||fabs((double)f)<FLT_MIN))errno=ERANGE;
    return f;
}
double atof(const char *s){return strtod(s,0);}
