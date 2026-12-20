#include <math.h>
double sqrt(double x){
    int e,i;
    double m,r=1.0;
    if(x<0.0)return (double)NAN;
    if(!x||!isfinite(x))return x;
    m=frexp(x,&e);
    if(e&1){m*=2.0;e--;}
    for(i=0;i<7;i++)r=0.5*(r+m/r);
    return ldexp(r,e/2);
}
float sqrtf(float x){return (float)sqrt(x);}
double hypot(double x,double y){
    x=fabs(x);y=fabs(y);
    if(isinf(x)||isinf(y))return HUGE_VAL;
    if(isnan(x)||isnan(y))return (double)NAN;
    if(x<y){double t=x;x=y;y=t;}
    if(!x)return x;
    y=y/x;
    return x*sqrt(1.0+y*y);
}
float hypotf(float x,float y){return (float)hypot(x,y);}
