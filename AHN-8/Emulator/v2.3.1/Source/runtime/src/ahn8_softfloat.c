// AHN-8 native binary32/binary64 software arithmetic. All operations here
// use narrow integer instructions; no floating or wide integer dependencies.
// Internal magnitude has its leading bit at bit 62; bit 63 is headroom.
struct sf {
    unsigned char m[8];
    int e;
    unsigned char sign;
    unsigned char cls; // 0 finite nonzero, 1 zero, 2 infinity, 3 NaN
};

static void sf_zero(unsigned char *a, int n) {
    int i; for(i=0;i<n;i++) a[i]=0;
}
static void sf_copy(unsigned char *a, unsigned char *b, int n) {
    int i; for(i=0;i<n;i++) a[i]=b[i];
}
static int sf_nonzero(unsigned char *a, int n) {
    int i; for(i=0;i<n;i++) if(a[i]) return 1;
    return 0;
}
static int sf_cmp(unsigned char *a, unsigned char *b) {
    int i; for(i=7;i>=0;i--) {
        if(a[i]>b[i])return 1;
        if(a[i]<b[i])return -1;
    }
    return 0;
}
static void sf_add(unsigned char *a,unsigned char *b) {
    int i; unsigned int c=0;
    for(i=0;i<8;i++){c=(unsigned int)a[i]+b[i]+c; a[i]=c; c=c>>8;}
}
static void sf_sub(unsigned char *a,unsigned char *b) {
    int i; int c=0;
    for(i=0;i<8;i++){c=(int)a[i]-b[i]-c; a[i]=c; c=c<0;}
}
static void sf_inc(unsigned char *a) {
    int i; for(i=0;i<8;i++){a[i]++; if(a[i])return;}
}
static void sf_neg(unsigned char *a,int n) {
    int i; int c=1;
    for(i=0;i<n;i++){c=(255-a[i])+c; a[i]=c; c=c>>8;}
}
static void sf_left1(unsigned char *a) {
    unsigned int c=0; int i;
    for(i=0;i<8;i++){c=((unsigned int)a[i]<<1)|c; a[i]=c; c=c>>8;}
}
static int sf_right1(unsigned char *a) {
    unsigned int c=0, v; int i;
    for(i=7;i>=0;i--){v=a[i];a[i]=(v>>1)|c;c=(v&1)<<7;}
    return c!=0;
}
static void sf_left(unsigned char *a,int n) {
    int i,k;
    if(n>=64){sf_zero(a,8);return;}
    k=n>>3;
    if(k){for(i=7;i>=k;i--)a[i]=a[i-k];for(i=0;i<k;i++)a[i]=0;}
    n=n&7;
    while(n){sf_left1(a);n--;}
}
// Return sticky bit for all bits lost; no sticky inserted unless requested.
static int sf_right(unsigned char *a,int n) {
    int i,k,sticky=0;
    if(n>=64){sticky=sf_nonzero(a,8);sf_zero(a,8);return sticky;}
    k=n>>3;
    if(k){for(i=0;i<k;i++)if(a[i])sticky=1;
        for(i=0;i<8-k;i++)a[i]=a[i+k];for(i=8-k;i<8;i++)a[i]=0;}
    n=n&7;
    while(n){if(sf_right1(a))sticky=1;n--;}
    return sticky;
}
static void sf_jam(unsigned char *a,int n) {
    if(sf_right(a,n))a[0]|=1;
}
static void sf_norm(struct sf *x) {
    if(!sf_nonzero(x->m,8)){x->cls=1;return;}
    if(x->m[7]&128){sf_jam(x->m,1);x->e++;}
    while(!(x->m[7]&64)){sf_left1(x->m);x->e--;}
}
static void sf_unpack(struct sf *x,unsigned char *a,int n) {
    int exp,bias,maxexp;
    sf_zero(x->m,8);
    sf_copy(x->m,a,n);
    x->sign=(a[n-1]>>7);
    if(n==4) {
        exp=((a[3]&127)<<1)|(a[2]>>7);
        bias=127;maxexp=255;x->m[3]=0;x->m[2]&=127;
    } else {
        exp=((a[7]&127)<<4)|(a[6]>>4);
        bias=1023;maxexp=2047;x->m[7]=0;x->m[6]&=15;
    }
    if(exp==maxexp){x->cls=sf_nonzero(x->m,8)?3:2;return;}
    if(!exp&&!sf_nonzero(x->m,8)){x->cls=1;return;}
    x->cls=0;
    x->e=(exp?exp:1)-bias;
    if(exp){if(n==4)x->m[2]|=128;else x->m[6]|=16;}
    sf_left(x->m,n==4?39:10);
    sf_norm(x);
}
static void sf_pack(unsigned char *out,struct sf *x,int n) {
    int bias=n==4?127:1023;
    int maxexp=n==4?255:2047;
    int emin=1-bias, exp, shift, sticky, guard, hidden;
    sf_zero(out,n);
    if(x->cls==0)sf_norm(x);
    if(x->cls==3){ // canonical quiet NaN, sign irrelevant
        if(n==4){out[3]=127;out[2]=192;}
        else{out[7]=127;out[6]=248;}
        return;
    }
    if(x->cls==2 || (x->cls==0&&x->e>bias)) {
        if(n==4){out[3]=127;out[2]=128;}
        else{out[7]=127;out[6]=240;}
    } else if(x->cls==0) {
        shift=n==4?39:10;
        if(x->e<emin){shift+=emin-x->e;x->e=emin;}
        sticky=sf_right(x->m,shift-1);
        guard=x->m[0]&1;
        sf_right1(x->m);
        if(guard&&(sticky||(x->m[0]&1)))sf_inc(x->m);
        if((n==4&&(x->m[3]&1))||(n==8&&(x->m[6]&32))) {
            sf_right1(x->m);x->e++;
        }
        hidden=n==4?(x->m[2]&128):(x->m[6]&16);
        exp=hidden?x->e+bias:0;
        if(exp>=maxexp) {
            if(n==4){out[3]=127;out[2]=128;}
            else{out[7]=127;out[6]=240;}
        } else {
            sf_copy(out,x->m,n);
            if(n==4){out[3]=exp>>1;out[2]=(out[2]&127)|((exp&1)<<7);}
            else{out[7]=exp>>4;out[6]=(out[6]&15)|((exp&15)<<4);}
        }
    }
    if(x->sign)out[n-1]|=128;
}
static void sf_plus(struct sf *a,struct sf *b) {
    // a and b are unpacked finite, nonzero. Align the smaller exponent.
    int cmp;
    if(a->e>b->e){sf_jam(b->m,a->e-b->e);b->e=a->e;}
    else if(a->e<b->e){sf_jam(a->m,b->e-a->e);a->e=b->e;}
    if(a->sign==b->sign){sf_add(a->m,b->m);return;}
    cmp=sf_cmp(a->m,b->m);
    if(cmp==0){a->cls=1;a->sign=0;return;}
    if(cmp>0)sf_sub(a->m,b->m);
    else{sf_sub(b->m,a->m);sf_copy(a->m,b->m,8);a->sign=b->sign;}
}
static void sf_times(struct sf *a,struct sf *b) {
    // Full 128-bit product, then extract bits 62..125 with sticky.
    unsigned char p[16];int i,j;
    unsigned int c,v;
    sf_zero(p,16);
    for(i=0;i<8;i++){
        c=0;for(j=0;j<8;j++){
            v=(unsigned int)a->m[i]*b->m[j]+p[i+j]+c;
            p[i+j]=v;c=v>>8;
        }
        p[i+8]=c;
    }
    for(i=0;i<8;i++)a->m[i]=(p[i+7]>>6)|(p[i+8]<<2);
    if(sf_nonzero(p,7)||(p[7]&63))a->m[0]|=1;
    a->e+=b->e;
}
static void sf_divide(struct sf *a,struct sf *b) {
    // Quotient bits 62..0, with exact remainder supplying sticky.
    unsigned char q[8];int i;
    sf_zero(q,8);
    a->e-=b->e;
    if(sf_cmp(a->m,b->m)<0){sf_left1(a->m);a->e--;}
    for(i=0;i<63;i++){
        sf_left1(q);
        if(sf_cmp(a->m,b->m)>=0){sf_sub(a->m,b->m);q[0]|=1;}
        if(i!=62)sf_left1(a->m);
    }
    if(sf_nonzero(a->m,8))q[0]|=1;
    sf_copy(a->m,q,8);
}
void __ahn8_farith(unsigned char *dst,unsigned char *rhs,int n,int op) {
    struct sf a,b;
    sf_unpack(&a,dst,n);sf_unpack(&b,rhs,n);
    if(a.cls==3||b.cls==3){a.cls=3;}
    else if(op<2){
        if(op==1)b.sign^=1;
        if(a.cls==2&&b.cls==2&&a.sign!=b.sign)a.cls=3;
        else if(a.cls==2){}
        else if(b.cls==2)a=b;
        else if(a.cls==1&&b.cls==1)a.sign=a.sign&b.sign;
        else if(a.cls==1)a=b;
        else if(b.cls!=1)sf_plus(&a,&b);
    }else{
        a.sign^=b.sign;
        if(op==2){
            if((a.cls==2&&b.cls==1)||(a.cls==1&&b.cls==2))a.cls=3;
            else if(a.cls==2||b.cls==2)a.cls=2;
            else if(a.cls==1||b.cls==1)a.cls=1;
            else sf_times(&a,&b);
        }else{
            if((a.cls==2&&b.cls==2)||(a.cls==1&&b.cls==1))a.cls=3;
            else if(a.cls==2||b.cls==1)a.cls=2;
            else if(a.cls==1||b.cls==2)a.cls=1;
            else sf_divide(&a,&b);
        }
    }
    sf_pack(dst,&a,n);
}
int __ahn8_fcmp(unsigned char *lhs,unsigned char *rhs,int n,int op) {
    struct sf a,b;int cmp;
    sf_unpack(&a,lhs,n);sf_unpack(&b,rhs,n);
    if(a.cls==3||b.cls==3)return op==1;
    if(a.cls==1&&b.cls==1)cmp=0;
    else if(a.sign!=b.sign)cmp=a.sign?-1:1;
    else{
        if(a.cls==2)cmp=b.cls==2?0:1;
        else if(b.cls==2)cmp=-1;
        else if(a.cls==1)cmp=-1;
        else if(b.cls==1)cmp=1;
        else if(a.e!=b.e)cmp=a.e>b.e?1:-1;
        else cmp=sf_cmp(a.m,b.m);
        if(a.sign)cmp=-cmp;
    }
    if(op==0)return cmp==0;
    if(op==1)return cmp!=0;
    if(op==2)return cmp<0;
    if(op==3)return cmp<=0;
    if(op==4)return cmp>0;
    return cmp>=0;
}
void __ahn8_fconvert(unsigned char *dst,unsigned char *src,int from,int to) {
    struct sf a; int n,uns,shift,limit;
    if(from>=12)sf_unpack(&a,src,from-8);
    else {
        n=from<0?-from:from;
        sf_zero(a.m,8);sf_copy(a.m,src,n);
        a.sign=from>0&&(src[n-1]&128);
        if(a.sign)sf_neg(a.m,n);
        a.e=62;a.cls=0;
        // An integer with top bit 63 has more precision than needed by the destination.
        sf_norm(&a);
    }
    if(to>=12){sf_pack(dst,&a,to-8);return;}
    uns=to<0;n=uns?-to:to;
    sf_zero(dst,n);
    if(a.cls||a.e<0||a.e>63)return;
    // Cast truncates toward zero. Out of range / nonfinite -> zero.
    if(a.e==63)sf_left1(a.m);else sf_right(a.m,62-a.e);
    limit=n*8-(uns?0:1);
    if(a.sign&&uns)return;
    if(a.e>=limit) {
        if(uns||!a.sign||a.e!=limit)return;
        // Permit exactly the signed minimum (after truncation).
        if(a.m[n-1]!=128||sf_nonzero(a.m,n-1))return;
    }
    if(a.sign)sf_neg(a.m,n);
    sf_copy(dst,a.m,n);
}
