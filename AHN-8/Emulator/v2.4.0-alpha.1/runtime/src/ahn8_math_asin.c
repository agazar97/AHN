#include <math.h>
double asin(double x){if(x>1.0||x<-1.0)return (double)NAN;return atan2(x,sqrt((1.0-x)*(1.0+x)));}
double acos(double x){if(x>1.0||x<-1.0)return (double)NAN;return atan2(sqrt((1.0-x)*(1.0+x)),x);}
float asinf(float x){return (float)asin(x);}
float acosf(float x){return (float)acos(x);}
