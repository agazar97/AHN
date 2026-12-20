#include <math.h>
double atan(double x){
    double a,z,t,r,base=0.0;
    int i,neg=signbit(x),inv=0;
    if(!x||isnan(x))return x;
    a=fabs(x);
    if(a>1.0){a=1.0/a;inv=1;}
    if(a>0.4142135623730950488){a=(a-1.0)/(a+1.0);base=0.78539816339744830962;}
    z=-a*a;t=a;r=a;
    for(i=3;i<=39;i+=2){t*=z;r+=t/(double)i;}
    r=base+r;
    if(inv)r=1.57079632679489661923-r;
    return neg?-r:r;
}
double atan2(double y,double x){
    double a;
    if(isnan(x)||isnan(y))return (double)NAN;
    if(isinf(y)&&isinf(x)){
        a=signbit(x)?2.35619449019234492885:0.78539816339744830962;
        return copysign(a,y);
    }
    if(!y){if(signbit(x))return copysign(M_PI,y);return y;}
    if(!x)return copysign(1.57079632679489661923,y);
    if(isinf(y))return copysign(1.57079632679489661923,y);
    if(isinf(x))return copysign(signbit(x)?M_PI:0.0,y);
    a=atan(fabs(y/x));
    if(signbit(x))a=M_PI-a;
    return copysign(a,y);
}
float atanf(float x){return (float)atan(x);}
float atan2f(float y,float x){return (float)atan2(y,x);}
