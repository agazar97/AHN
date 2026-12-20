#include <math.h>
// Cody-Waite split reduction for |x| <= 1e6 radians.
// Higher magnitude arguments explicitly return NaN in this beta.
static const double sin_coeff[8]={-0.16666666666666666667,0.00833333333333333333,-0.00019841269841269841,2.7557319223985891e-6,-2.505210838544172e-8,1.6059043836821613e-10,-7.647163731819816e-13,2.8114572543455206e-15};
static const double cos_coeff[8]={-0.5,0.04166666666666666667,-0.00138888888888888889,2.48015873015873e-5,-2.755731922398589e-7,2.08767569878681e-9,-1.14707455977297e-11,4.779477332387385e-14};
static void sincos_core(double x,double *s,double *c) {
    long k;
    int q;
    double z,a,b;
    if(x!=x||x>1000000.0||x<-1000000.0){*s=(double)NAN;*c=(double)NAN;return;}
    if(!x){*s=x;*c=1.0;return;}
    k=(long)(x*0.63661977236758134308+(x<0.0?-0.5:0.5));
    x=(x-(double)k*1.57079632673412561417)-(double)k*6.07710050650619224932e-11;
    z=x*x;
    // Horner evaluation of sine and cosine on [-pi/4, pi/4].
    a=sin_coeff[7];b=cos_coeff[7];
    for(int i=6;i>=0;i--){a=sin_coeff[i]+z*a;b=cos_coeff[i]+z*b;}
    a=x+x*z*a;b=1.0+z*b;
    q=(int)k&3;
    if(q==0){*s=a;*c=b;}
    else if(q==1){*s=b;*c=-a;}
    else if(q==2){*s=-a;*c=-b;}
    else{*s=-b;*c=a;}
}
double sin(double x){double s,c;sincos_core(x,&s,&c);return s;}
double cos(double x){double s,c;sincos_core(x,&s,&c);return c;}
double tan(double x){double s,c;sincos_core(x,&s,&c);return s/c;}
float sinf(float x){return (float)sin(x);}
float cosf(float x){return (float)cos(x);}
float tanf(float x){return (float)tan(x);}
