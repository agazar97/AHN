#include <ahn8_fs.h>
#include <ahn8_console_legacy.h>
#define MAX_TEXT 4096
#define VIEW 25
static uint8_t data[MAX_TEXT];
static char filename[13];
static Ahn8FsEntry ent;
static uint16_t length,pos,top,oldrows,dirty,confirm,opened;
static uint16_t upper(uint16_t c){return c>=97&&c<=122?c-32:c;}
static uint16_t same(const char *a,const char *b)
{
    while(*a&&*b&&upper(*a)==upper(*b)){a++;b++;}
    return !*a&&!*b;
}
static uint16_t valid_name(void)
{
    uint16_t i=0,n=0,e=0,dot=0,c;
    while(filename[i])
    {
        c=upper(filename[i++]);
        if(c=='.'){if(dot||!n)return 0;dot=1;continue;}
        if(!((c>=65&&c<=90)||(c>=48&&c<=57)||c==95||c==45))return 0;
        if(dot){if(++e>3)return 0;}else if(++n>8)return 0;
    }
    return n&&(!dot||e);
}
static uint16_t mailbox(void)
{
    volatile uint8_t *m=(volatile uint8_t*)0xE000;uint16_t i,n=0;
    if(ahn8_bank_select(7))return 0;
    if(m[0]==65&&m[1]==56&&m[2]==69&&m[3]==68&&m[4]<=12)
    {
        n=m[4];for(i=0;i<n;i++)filename[i]=(char)m[5+i];filename[n]=0;
    }
    m[0]=0;ahn8_bank_select(0);
    return n&&valid_name();
}
static void status(const char *s)
{
    ahn8_text_write(0,27,0,"                                        ");
    ahn8_text_write(0,27,1,s);
}
static void hex4(char *s,uint16_t v)
{
    uint16_t i,d;for(i=0;i<4;i++){d=(v>>12)&15;s[i]=(char)(d<10?48+d:55+d);v=v<<4;}
}
static uint16_t ask(void)
{
    uint16_t n=0,k;
    filename[0]=0;
    ahn8_text_reset();
    ahn8_text_write(2,2,1,"AHN-8 TEXT EDITOR 1.0");
    ahn8_text_write(2,5,0,"ENTER A ROOT FILENAME (8.3)");
    ahn8_text_write(2,9,0,"ENTER OPEN/NEW    ESC EXIT");
    for(;;)
    {
        k=ahn8_console_key();if(!k){ahn8_wait_vblank();continue;}
        if(k==27)return 0;
        if(k==10&&n){if(valid_name())return 1;status("INVALID SHORT NAME");continue;}
        if(k==8&&n)filename[--n]=0;
        if(k>=32&&k<=126&&n<12){filename[n++]=(char)k;filename[n]=0;}
        ahn8_text_write(2,7,0,"             ");ahn8_text_write(2,7,1,filename);
    }
}
static uint16_t load(void)
{
    uint16_t r,n,i,o=0;
    r=ahn8_fs_mount();if(r)return r;
    r=ahn8_fs_root();if(r)return r;
    for(;;)
    {
        r=ahn8_fs_next(&ent);
        if(r==AHN8_FS_END){length=0;opened=0;ahn8_fs_close();return 0;}
        if(r)return r;
        if(same(ent.name,filename))break;
    }
    if(ent.attributes&0x18||ent.size_high||ent.size_low>MAX_TEXT)return AHN8_FS_LIMIT;
    r=ahn8_fs_open(&ent);if(r)return r;
    r=ahn8_fs_read(data,ent.size_low,&n);ahn8_fs_close();
    if(r&&r!=AHN8_FS_END)return r;
    if(n!=ent.size_low)return AHN8_FS_CHAIN;
    for(i=0;i<n;i++)
    {
        /* Normalize CRLF, reject non-text bytes rather than corrupt binaries. */
        if(data[i]==13){if(i+1<n&&data[i+1]==10)continue;return AHN8_FS_FORMAT;}
        if(data[i]!=10&&(data[i]<32||data[i]>126))return AHN8_FS_FORMAT;
        data[o++]=data[i];
    }
    length=o;opened=1;return 0;
}
static void coords(uint16_t index,uint16_t *row,uint16_t *col)
{
    uint16_t i,r=0,x=0;
    for(i=0;i<index;i++)
    {
        if(data[i]==10){r++;x=0;}
        else{if(++x==40){r++;x=0;}}
    }
    *row=r;*col=x;
}
/* Locate the nearest index in a visual row at or before the desired column. */
static uint16_t target(uint16_t row,uint16_t col)
{
    uint16_t i,r=0,x=0,prev=0;
    for(i=0;i<=length;i++)
    {
        if(r==row){prev=i;if(x>=col||i==length||data[i]==10)return i;}
        if(r>row)return prev;
        if(i==length)break;
        if(data[i]==10){r++;x=0;}else if(++x==40){r++;x=0;}
    }
    return length;
}
static void draw(void)
{
    uint16_t cr,cx,lr,lx,vr,i,j,k,r=0,x=0,nrows;
    char row[41],one[2],meta[40];
    coords(pos,&cr,&cx);coords(length,&lr,&lx);
    if(cr<top)top=cr;
    if(cr>=top+VIEW)top=cr-VIEW+1;
    nrows=lr>=top?lr-top+1:1;if(nrows>VIEW)nrows=VIEW;
    if(oldrows>nrows)nrows=oldrows;
    for(i=0;i<40;i++)row[i]=32;row[40]=0;
    for(i=0;i<=length;i++)
    {
        if(i<length&&data[i]!=10){if(r>=top&&r<top+VIEW)row[x]=(char)data[i];x++;}
        if(i==length||data[i]==10||x==40)
        {
            /* The cursor at a wrap boundary occupies the following visual row. */
            if(r>=top&&r<top+VIEW){ahn8_text_write(0,2+r-top,0,row);for(j=0;j<40;j++)row[j]=32;}
            r++;x=0;if(r>=top+VIEW)break;
        }
    }
    vr=r>top?r-top:0;
    for(k=vr;k<nrows;k++)ahn8_text_write(0,2+k,0,row);
    oldrows=lr-top+1;if(oldrows>VIEW)oldrows=VIEW;
    one[0]=(char)(pos<length&&data[pos]!=10&&data[pos]!=32?data[pos]:'-');one[1]=0;
    ahn8_text_write(cx,2+cr-top,2,one);
    ahn8_text_write(0,0,1," AHN-8 EDITOR 1.0                       ");
    ahn8_text_write(20,0,1,filename);
    for(j=0;j<39;j++)meta[j]=32;meta[39]=0;
    meta[0]='L';meta[1]='E';meta[2]='N';meta[3]=' ';hex4(meta+4,length);
    meta[10]='P';meta[11]='O';meta[12]='S';meta[13]=' ';hex4(meta+14,pos);
    ahn8_text_write(0,28,0,meta);
    ahn8_text_write(26,28,1,dirty?"MODIFIED":"CLEAN   ");
    ahn8_text_write(0,29,1," F2 SAVE  ESC EXIT  ARROWS MOVE         ");
}
static void insert(uint16_t k)
{
    uint16_t i;if(length==MAX_TEXT){status("BUFFER FULL (4096)");return;}
    for(i=length;i>pos;i--)data[i]=data[i-1];
    data[pos++]=(uint8_t)k;length++;dirty=1;
}
static void erase(void)
{
    uint16_t i;if(pos==length)return;
    for(i=pos;i+1<length;i++)data[i]=data[i+1];length--;dirty=1;
}
int main(void)
{
    uint16_t k,r,row,col;char err[12];
    if(!mailbox()&&!ask())return 0;
    r=load();
    if(r)
    {
        ahn8_text_reset();ahn8_text_write(0,1,2,"CANNOT OPEN TEXT FILE");
        hex4(err,r);err[4]=0;ahn8_text_write(0,3,2,err);ahn8_text_write(0,5,0,"ESC RETURN");
        while(ahn8_console_key()!=27)ahn8_wait_vblank();return 1;
    }
    pos=0;top=0;oldrows=0;dirty=0;confirm=0;ahn8_text_reset();draw();
    status(opened?"OPENED":"NEW FILE");
    (*(volatile uint8_t*)0x8000)=0x0D;
    for(;;)
    {
        k=ahn8_console_key();if(!k){ahn8_wait_vblank();continue;}
        if(k==27){if(!dirty||confirm)return 0;confirm=1;status("UNSAVED - ESC AGAIN TO DISCARD");continue;}
        confirm=0;
        if(k==AHN8_KEY_F2)
        {
            r=ahn8_fs_replace(filename,data,length);
            if(!r){dirty=0;status("SAVED");}
            else{err[0]='E';err[1]='R';err[2]='R';err[3]=' ';hex4(err+4,r);err[8]=0;status(err);}
            draw();continue;
        }
        status("");
        if(k==8){if(pos){pos--;erase();}}
        else if(k==AHN8_KEY_DELETE)erase();
        else if(k==AHN8_KEY_LEFT){if(pos)pos--;}
        else if(k==AHN8_KEY_RIGHT){if(pos<length)pos++;}
        else if(k>=AHN8_KEY_UP&&k<=AHN8_KEY_END)
        {
            coords(pos,&row,&col);
            if(k==AHN8_KEY_UP&&row)pos=target(row-1,col);
            if(k==AHN8_KEY_DOWN)pos=target(row+1,col);
            if(k==AHN8_KEY_HOME)pos=target(row,0);
            if(k==AHN8_KEY_END)pos=target(row,39);
        }
        else if(k==10||(k>=32&&k<=126))insert(k);
        draw();
    }
}
