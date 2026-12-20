#include <math.h>
double exp(double x){
    int k,i;
    double t=1.0,r=1.0;
    if(isnan(x))return x;
    if(x>709.782712893383973096)return HUGE_VAL;
    if(x<-745.13321910194110842)return 0.0;
    k=(int)(x*1.44269504088896340736+(x<0.0?-0.5:0.5));
    x=(x-(double)k*0.69314718036912381649)-(double)k*1.90821492927058770002e-10;
    for(i=1;i<=16;i++){t=t*x/(double)i;r+=t;}
    return ldexp(r,k);
}
float expf(float x){return (float)exp(x);}
