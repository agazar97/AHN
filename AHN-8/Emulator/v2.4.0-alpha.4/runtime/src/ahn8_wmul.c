/* Native modular schoolbook multiply, for 4 or 8 little-endian bytes. */
void __ahn8_wmul(unsigned char *a, unsigned char *b, unsigned int n)
{
    unsigned char out[8]={0,0,0,0,0,0,0,0};
    unsigned int i,j,k,carry,t;
    for(i=0;i<n;i++)
    {
        carry=0;
        for(j=0;j<n-i;j++)
        {
            k=i+j;
            t=(unsigned int)a[i]*b[j]+out[k]+carry;
            out[k]=(unsigned char)t;
            carry=t>>8;
        }
    }
    for(i=0;i<n;i++)a[i]=out[i];
}
