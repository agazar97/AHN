#include <math.h>
union DBits {double d;unsigned int w[4];};
double frexp(double x,int *exp) {
    union DBits u;u.d=x;
    int e=(u.w[3]&0x7ff0)>>4;
    *exp=0;
    if(e==2047||!x)return x;
    if(!e){u.d=x*18014398509481984.0;e=(u.w[3]&0x7ff0)>>4;*exp=-54;}
    *exp+=e-1022;
    u.w[3]=(u.w[3]&0x800f)|0x3fe0;
    return u.d;
}
double ldexp(double x,int n) {
    union DBits u;
    int e;
    if(!x||!isfinite(x))return x;
    if(n>4096)return copysign(HUGE_VAL,x);
    if(n<-4096)return copysign(0.0,x);
    u.d=frexp(x,&e);e+=n;
    if(e>1024)return copysign(HUGE_VAL,x);
    if(e<-1074)return copysign(0.0,x);
    if(e>=-1021){u.w[3]=(u.w[3]&0x800f)|((e+1022)<<4);return u.d;}
    u.w[3]=(u.w[3]&0x800f)|((e+1076)<<4);
    return u.d*5.5511151231257827021181583404541015625e-17;
}
double scalbn(double x,int n){return ldexp(x,n);}
float frexpf(float x,int *exp){return (float)frexp(x,exp);}
float ldexpf(float x,int n){return (float)ldexp(x,n);}
float scalbnf(float x,int n){return (float)ldexp(x,n);}
