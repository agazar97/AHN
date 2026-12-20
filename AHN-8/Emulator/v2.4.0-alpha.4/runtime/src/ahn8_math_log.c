#include <math.h>
double log(double x){
    int e,i;
    double m,z,z2,t,r;
    if(x<0.0)return (double)NAN;
    if(!x)return -HUGE_VAL;
    if(!isfinite(x))return x;
    m=frexp(x,&e);
    if(m<0.70710678118654752440){m*=2.0;e--;}
    z=(m-1.0)/(m+1.0);z2=z*z;t=z;r=z;
    for(i=3;i<=33;i+=2){t*=z2;r+=t/(double)i;}
    return ((double)e*0.69314718036912381649+2.0*r)+(double)e*1.90821492927058770002e-10;
}
double log2(double x){return log(x)*1.44269504088896340736;}
double log10(double x){return log(x)*0.43429448190325182765;}
float logf(float x){return (float)log(x);}
float log2f(float x){return (float)log2(x);}
float log10f(float x){return (float)log10(x);}
