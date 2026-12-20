#include <stdint.h>
/* Compiler supplies argc plus 8 narrow value slots. */
static void out(char *dest,uint16_t cap,uint16_t *n,uint8_t c)
{
    if(*n<32767){if(cap && *n<cap-1)dest[*n]=(char)c;*n=*n+1;}
}
int snprintf(char *dest,uint16_t cap,const char *fmt,uint16_t argc,uint16_t a0,uint16_t a1,uint16_t a2,uint16_t a3,uint16_t a4,uint16_t a5,uint16_t a6,uint16_t a7)
{
    uint16_t args[8],i=0,n=0,v,base,width,pad,negative,k,j;
    char digits[16];const char *str;uint8_t c,flag,upper;
    args[0]=a0;args[1]=a1;args[2]=a2;args[3]=a3;args[4]=a4;args[5]=a5;args[6]=a6;args[7]=a7;
    while(*fmt)
    {
        c=(uint8_t)*fmt++;
        if(c!='%'){out(dest,cap,&n,c);continue;}
        if(*fmt=='%'){fmt++;out(dest,cap,&n,'%');continue;}
        flag=0;width=0;if(*fmt=='0'){flag=1;fmt++;}
        while(*fmt>='0'&&*fmt<='9'){if(width<100)width=width*10+(uint16_t)(*fmt-'0');fmt++;}
        if(width>255)width=255;
        c=(uint8_t)*fmt;if(c)fmt++;
        if(i>=argc||i>=8||!(c=='d'||c=='i'||c=='u'||c=='x'||c=='X'||c=='s'||c=='c')){if(cap)dest[n<cap?n:cap-1]=0;return -1;}
        v=args[i++];negative=0;k=0;
        if(c=='s')
        {
            str=(const char*)v;if(!str)str="(null)";
            j=0;while(str[j]&&j<32767)j++;
            for(pad=j;pad<width;pad++)out(dest,cap,&n,' ');
            while(*str)out(dest,cap,&n,(uint8_t)*str++);
            continue;
        }
        if(c=='c'){for(pad=1;pad<width;pad++)out(dest,cap,&n,' ');out(dest,cap,&n,(uint8_t)v);continue;}
        if((c=='d'||c=='i')&&(v&0x8000)){negative=1;v=0-v;}
        base=(c=='x'||c=='X')?16:10;upper=c=='X';
        do{j=v%base;digits[k++]=(char)(j<10?48+j:(upper?55:87)+j);v=v/base;}while(v);
        if(negative&&flag)out(dest,cap,&n,'-');
        for(pad=k+negative;pad<width;pad++)out(dest,cap,&n,flag?'0':' ');
        if(negative&&!flag)out(dest,cap,&n,'-');
        while(k)out(dest,cap,&n,(uint8_t)digits[--k]);
    }
    if(cap)dest[n<cap?n:cap-1]=0;
    return (int)n;
}
