#include <math.h>
double pow(double x,double y){
    double a=fabs(x),r=1.0;
    int odd=0,n,integral;
    long long iy;
    if(!y||x==1.0)return 1.0;
    if(isnan(x)||isnan(y))return (double)NAN;
    if(isinf(y)){
        if(a==1.0)return 1.0;
        return ((a>1.0)==(y>0.0))?HUGE_VAL:0.0;
    }
    if(fabs(y)>=9007199254740992.0)integral=1;
    else{iy=(long long)y;integral=(double)iy==y;if(integral)odd=(iy&1LL)!=0;}
    if(!a||isinf(a)){
        r=((!a)==(y<0.0))?HUGE_VAL:0.0;
        return signbit(x)&&odd?-r:r;
    }
    if(x<0.0&&!integral)return (double)NAN;
    if(integral&&fabs(y)<=32767.0){
        n=(int)y;
        if(n<0){a=1.0/a;n=-n;}
        while(n){if(n&1)r*=a;n>>=1;if(n)a*=a;}
    }else r=exp(y*log(a));
    return x<0.0&&odd?-r:r;
}
float powf(float x,float y){return (float)pow(x,y);}
