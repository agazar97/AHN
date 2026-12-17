#include <math.h>
double trunc(double x){
    union DBits {double d;unsigned char b[8];unsigned int w[4];}u;u.d=x;
    int e=((u.w[3]&0x7ff0)>>4)-1023;
    int n,i;
    if(e>=52)return x;
    if(e<0){for(i=0;i<7;i++)u.b[i]=0;u.b[7]&=128;return u.d;}
    n=52-e;i=0;
    while(n>=8){u.b[i++]=0;n-=8;}
    if(n)u.b[i]&=(255<<n)&255;
    return u.d;
}
double floor(double x){double t=trunc(x);return t>x?t-1.0:t;}
double ceil(double x){double t=trunc(x);return t<x?t+1.0:t;}
double round(double x){double t=trunc(x);double f=x-t;if(f>=0.5)return t+1.0;if(f<=-0.5)return t-1.0;return t;}
float truncf(float x){return (float)trunc(x);}
float floorf(float x){return (float)floor(x);}
float ceilf(float x){return (float)ceil(x);}
float roundf(float x){return (float)round(x);}
