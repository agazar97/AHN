#pragma once
#define HUGE_VAL (1.0/0.0)
#define HUGE_VALF (1.0f/0.0f)
#define INFINITY (1.0f/0.0f)
#define NAN (0.0f/0.0f)
#define M_PI 3.14159265358979323846
#define M_E 2.71828182845904523536
#define FP_NAN 0
#define FP_INFINITE 1
#define FP_ZERO 2
#define FP_SUBNORMAL 3
#define FP_NORMAL 4
int fpclassify(double);
int fpclassifyf(float);
int isnormalf(float);
int isnan(double);
int isinf(double);
int isfinite(double);
int isnormal(double);
int signbit(double);
double fabs(double);
float fabsf(float);
double copysign(double,double);
float copysignf(float,float);
double trunc(double);
double floor(double);
double ceil(double);
double round(double);
float truncf(float);
float floorf(float);
float ceilf(float);
float roundf(float);
double frexp(double,int *);
double ldexp(double,int);
double scalbn(double,int);
float frexpf(float,int *);
float ldexpf(float,int);
float scalbnf(float,int);
double sqrt(double);
float sqrtf(float);
double hypot(double,double);
float hypotf(float,float);
double fmod(double,double);
float fmodf(float,float);
double sin(double);
double cos(double);
double tan(double);
float sinf(float);
float cosf(float);
float tanf(float);
double atan(double);
double atan2(double,double);
float atanf(float);
float atan2f(float,float);
double asin(double);
double acos(double);
float asinf(float);
float acosf(float);
double exp(double);
float expf(float);
double log(double);
double log2(double);
double log10(double);
float logf(float);
float log2f(float);
float log10f(float);
double pow(double,double);
float powf(float,float);
