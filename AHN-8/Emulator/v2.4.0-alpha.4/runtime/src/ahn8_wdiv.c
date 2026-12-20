/* Native restoring division, 4 or 8 bytes. Mode bit 0 signed, bit 1 remainder.
   a and b are private caller temporaries. Return 1 on zero divisor. */
static void negate(unsigned char *p,unsigned int n)
{
    unsigned int i,c=1,t;
    for(i=0;i<n;i++){t=(unsigned int)(255-p[i])+c;p[i]=(unsigned char)t;c=t>>8;}
}
static unsigned int ge(unsigned char *a,unsigned char *b,unsigned int n)
{
    while(n){n--;if(a[n]!=b[n])return a[n]>b[n];}
    return 1;
}
unsigned int __ahn8_wdiv(unsigned char *a,unsigned char *b,unsigned int n,unsigned int mode)
{
    unsigned char rem[8]={0,0,0,0,0,0,0,0};
    unsigned int i,k,t,c,borrow,an=0,bn=0,z=0;
    for(i=0;i<n;i++)z|=b[i];
    if(!z)return 1;
    if(mode&1)
    {
        an=(a[n-1]&128)!=0;bn=(b[n-1]&128)!=0;
        if(an)negate(a,n);if(bn)negate(b,n);
    }
    for(k=0;k<n*8;k++)
    {
        c=0;
        for(i=0;i<n;i++){t=(unsigned int)a[i]*2+c;a[i]=(unsigned char)t;c=t>>8;}
        for(i=0;i<n;i++){t=(unsigned int)rem[i]*2+c;rem[i]=(unsigned char)t;c=t>>8;}
        if(c||ge(rem,b,n))
        {
            borrow=0;
            for(i=0;i<n;i++)
            {
                t=(unsigned int)rem[i]-b[i]-borrow;
                rem[i]=(unsigned char)t;borrow=(t>>8)&1;
            }
            a[0]|=1;
        }
    }
    if(mode&2)
    {
        for(i=0;i<n;i++)a[i]=rem[i];
        if(an)negate(a,n);
    }
    else if(an!=bn)negate(a,n);
    return 0;
}
