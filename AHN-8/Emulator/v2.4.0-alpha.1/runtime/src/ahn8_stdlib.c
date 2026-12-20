#include <stdlib.h>
static unsigned int random_state=1;
int abs(int x){return x<0?-x:x;}
int atoi(const char *s) {
    while(*s==' '||(*s>=9&&*s<=13)) ++s;
    int sign=1;
    if(*s=='-'){sign=-1;++s;}
    else if(*s=='+')++s;
    int value=0;
    while(*s>='0'&&*s<='9') value=value*10+(*s++-'0');
    return sign*value;
}
void srand(unsigned int seed){random_state=seed;}
int rand(void){random_state=random_state*25173U+13849U;return (int)(random_state>>1);}
