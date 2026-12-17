#include <stdint.h>
/* Do not include the variadic prototypes: these are their fixed-slot ABI definitions. */
void ahn8_console2_print(const char *);
void ahn8_console2_put(uint8_t);
int snprintf(char *,uint16_t,const char *,uint16_t,uint16_t,uint16_t,uint16_t,uint16_t,uint16_t,uint16_t,uint16_t,uint16_t);
int ahn8_console_printf(const char *fmt,uint16_t n,uint16_t a,uint16_t b,uint16_t c,uint16_t d,uint16_t e,uint16_t f,uint16_t g,uint16_t h)
{
    char buffer[256];int result=snprintf(buffer,256,fmt,n,a,b,c,d,e,f,g,h);
    if(result<0||result>=256)return -1;
    ahn8_console2_print(buffer);return result;
}
int printf(const char *fmt,uint16_t n,uint16_t a,uint16_t b,uint16_t c,uint16_t d,uint16_t e,uint16_t f,uint16_t g,uint16_t h)
{return ahn8_console_printf(fmt,n,a,b,c,d,e,f,g,h);}
int puts(const char *s){ahn8_console2_print(s);ahn8_console2_put(10);return 0;}
int putchar(int c){ahn8_console2_put((uint8_t)c);return (uint8_t)c;}
