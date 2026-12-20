#include <math.h>
// Packed AHN-8 union provides a real little-endian bit view.
union DBits {double d;unsigned char b[8];unsigned int w[4];};
int fpclassify(double x) {
    union DBits u;u.d=x;
    unsigned int e=u.w[3]&0x7ff0;
    int frac=(u.w[3]&15)||u.w[2]||u.w[1]||u.w[0];
    if(e==0x7ff0)return frac?FP_NAN:FP_INFINITE;
    if(e==0)return frac?FP_SUBNORMAL:FP_ZERO;
    return FP_NORMAL;
}
int fpclassifyf(float x){
    union FBits {float f;unsigned int w[2];}u;u.f=x;
    unsigned int e=u.w[1]&0x7f80;
    int frac=(u.w[1]&127)||u.w[0];
    if(e==0x7f80)return frac?FP_NAN:FP_INFINITE;
    if(!e)return frac?FP_SUBNORMAL:FP_ZERO;
    return FP_NORMAL;
}
int isnormalf(float x){return fpclassifyf(x)==FP_NORMAL;}
int isnan(double x){return fpclassify(x)==FP_NAN;}
int isinf(double x){return fpclassify(x)==FP_INFINITE;}
int isfinite(double x){int c=fpclassify(x);return c!=FP_NAN&&c!=FP_INFINITE;}
int isnormal(double x){return fpclassify(x)==FP_NORMAL;}
int signbit(double x){union DBits u;u.d=x;return (u.b[7]&128)!=0;}
double fabs(double x){union DBits u;u.d=x;u.b[7]&=127;return u.d;}
double copysign(double x,double y){
    union DBits u,v;u.d=x;v.d=y;u.b[7]=(u.b[7]&127)|(v.b[7]&128);return u.d;
}
float fabsf(float x){union FBits {float f;unsigned char b[4];}u;u.f=x;u.b[3]&=127;return u.f;}
float copysignf(float x,float y){union FBits {float f;unsigned char b[4];}u,v;u.f=x;v.f=y;u.b[3]=(u.b[3]&127)|(v.b[3]&128);return u.f;}
