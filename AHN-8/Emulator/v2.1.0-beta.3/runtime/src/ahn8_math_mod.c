#include <math.h>
double fmod(double x,double y){
    double a=fabs(x),b=fabs(y),d;
    int ex,ey,k;
    if(isnan(a)||isnan(b)||isinf(a)||!b)return (double)NAN;
    if(a<b||isinf(b))return x;
    frexp(b,&ey);
    while(a>=b){
        frexp(a,&ex);k=ex-ey;
        d=ldexp(b,k);
        if(d>a)d=ldexp(b,k-1);
        a-=d;
    }
    return copysign(a,x);
}
float fmodf(float x,float y){return (float)fmod(x,y);}
