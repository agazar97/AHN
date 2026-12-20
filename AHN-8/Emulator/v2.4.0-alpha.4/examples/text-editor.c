#include <ahn8_fs.h>
#include <ahn8_console.h>
#define MAX_TEXT 16384
#define VIEW 24
#define WIDTH 34
#define CLIP 512
static char filename[13],query[40],replacement[40];
static uint8_t clipboard[CLIP];
static Ahn8FsEntry ent;
static uint16_t length,pos,top,left,dirty,confirm,opened,dir=2,bank=0xFFFF;
static uint16_t anchor=0xFFFF,cliplen,wrap,overwrite,undo_valid,redo_valid,undo_len,undo_pos;
static uint8_t scratch[128],other[128];
static char namebuf[13];
static uint16_t upper(uint16_t c){return c>=97&&c<=122?c-32:c;}
static uint16_t same(const char *a,const char *b)
{
    while(*a&&*b&&upper(*a)==upper(*b)){a++;b++;}
    return !*a&&!*b;
}
static void select_bank(uint16_t b){if(bank!=b){ahn8_bank_select(b);bank=b;}}
static uint8_t get(uint16_t i){select_bank(8+(i>>12));return *(volatile uint8_t*)(0xE000+(i&4095));}
static void set(uint16_t i,uint8_t v){select_bank(8+(i>>12));*(volatile uint8_t*)(0xE000+(i&4095))=v;}
static void snap(void)
{
    uint16_t i,j,n;volatile uint8_t *p;
    for(i=0;i<length;i+=n)
    {
        n=length-i;if(n>128)n=128;p=(volatile uint8_t*)(0xE000+(i&4095));
        select_bank(8+(i>>12));for(j=0;j<n;j++)scratch[j]=p[j];
        select_bank(12+(i>>12));for(j=0;j<n;j++)p[j]=scratch[j];
    }
    undo_len=length;undo_pos=pos;undo_valid=1;redo_valid=0;
}
static void swap(void)
{
    uint16_t i,j,n,max=length>undo_len?length:undo_len;volatile uint8_t *p;
    for(i=0;i<max;i+=n)
    {
        n=max-i;if(n>128)n=128;p=(volatile uint8_t*)(0xE000+(i&4095));
        select_bank(8+(i>>12));for(j=0;j<n;j++)scratch[j]=p[j];
        select_bank(12+(i>>12));for(j=0;j<n;j++){other[j]=p[j];p[j]=scratch[j];}
        select_bank(8+(i>>12));for(j=0;j<n;j++)p[j]=other[j];
    }
    n=length;length=undo_len;undo_len=n;n=pos;pos=undo_pos;undo_pos=n;
    dirty=1;anchor=0xFFFF;
}
static void write(uint16_t x,uint16_t y,uint16_t color,const char *s){ahn8_text_write(x,y,color,s);}
static void status(const char *s)
{
    write(0,27,0,"                                        ");write(0,27,1,s);
}
static uint16_t key(void){uint16_t k;for(;;){k=ahn8_console_key();if(k)return k;ahn8_wait_vblank();}}
static uint16_t valid_name(const char *name)
{
    uint16_t i=0,n=0,e=0,dot=0,c;
    while(name[i])
    {
        c=upper(name[i++]);
        if(c=='.'){if(dot||!n)return 0;dot=1;continue;}
        if(!((c>=65&&c<=90)||(c>=48&&c<=57)||c==95||c==45))return 0;
        if(dot){if(++e>3)return 0;}else if(++n>8)return 0;
    }
    return n&&(!dot||e);
}
static uint16_t mailbox(void)
{
    volatile uint8_t *m=(volatile uint8_t*)0xE000;uint16_t i,n=0;
    select_bank(7);
    if(m[0]==65&&m[1]==56&&m[2]==69&&m[3]==68&&m[4]<=12)
    {
        n=m[4];for(i=0;i<n;i++)filename[i]=(char)m[5+i];filename[n]=0;
        dir=(uint16_t)m[18]|((uint16_t)m[19]<<8);if(!dir)dir=2;
        ahn8_console_set_layout(m[20]);
    }
    m[0]=0;select_bank(0);return n&&valid_name(filename);
}
static uint16_t ask(char *s,uint16_t max,const char *label)
{
    uint16_t n=0,k;
    while(s[n])n++;
    status(label);
    for(;;)
    {
        write(0,26,0,"                                        ");write(0,26,1,s);
        k=key();if(k==27)return 0;if(k==10)return 1;
        if(k==8&&n)s[--n]=0;
        else if(k>=32&&k<=255&&k!=127&&n<max){s[n++]=(char)k;s[n]=0;}
    }
}
static uint16_t load(void)
{
    uint16_t r,n,i,o=0,k;
    r=ahn8_fs_mount();if(r)return r;
    ent.attributes=16;ent.cluster_low=dir;ent.cluster_high=0;
    r=dir==2?ahn8_fs_root():ahn8_fs_enter(&ent);if(r)return r;
    for(;;)
    {
        r=ahn8_fs_next(&ent);
        if(r==AHN8_FS_END){length=0;opened=0;ahn8_fs_close();return 0;}
        if(r)return r;
        if(same(ent.name,filename))break;
    }
    if(ent.attributes&0x18||ent.size_high||ent.size_low>MAX_TEXT)return AHN8_FS_LIMIT;
    r=ahn8_fs_open(&ent);if(r)return r;
    /* Read into banked document storage; BIOS SD buffer is fixed RAM. */
    for(i=0;i<ent.size_low;i+=n)
    {
        k=ent.size_low-i;if(k>512)k=512;select_bank(8+(i>>12));
        r=ahn8_fs_read((uint8_t*)(0xE000+(i&4095)),k,&n);
        if(r||n!=k){ahn8_fs_close();return r?r:AHN8_FS_CHAIN;}
    }
    ahn8_fs_close();
    for(i=0;i<ent.size_low;i++)
    {
        k=get(i);
        if(k==13){if(i+1<ent.size_low&&get(i+1)==10)continue;return AHN8_FS_FORMAT;}
        if(k!=10&&k!=9&&(k<32||k==127))return AHN8_FS_FORMAT;
        set(o++,(uint8_t)k);
    }
    length=o;opened=1;return 0;
}
static void coords(uint16_t index,uint16_t *row,uint16_t *col)
{
    uint16_t i,r=0,x=0;
    for(i=0;i<index;i++)
    {
        if(get(i)==10){r++;x=0;}
        else if(++x==WIDTH&&wrap){r++;x=0;}
    }
    *row=r;*col=x;
}
static uint16_t target(uint16_t row,uint16_t col)
{
    uint16_t i,r=0,x=0,prev=0;
    for(i=0;i<=length;i++)
    {
        if(r==row){prev=i;if(x>=col||i==length||get(i)==10)return i;}
        if(r>row)return prev;
        if(i==length)break;
        if(get(i)==10){r++;x=0;}else if(++x==WIDTH&&wrap){r++;x=0;}
    }
    return length;
}
static void dec(char *s,uint16_t v)
{
    uint16_t i=5;while(i){i--;s[i]=(char)(48+v%10);v=v/10;}
}
static uint16_t low(void){return anchor<pos?anchor:pos;}
static uint16_t high(void){return anchor>pos?anchor:pos;}
static void draw(void)
{
    uint16_t cr,cx,i,j,r=0,x=0,k,ln=1,a=low(),b=high(),start;
    char row[41],one[2],meta[40],number[6];
    coords(pos,&cr,&cx);
    if(cr<top)top=cr;if(cr>=top+VIEW)top=cr-VIEW+1;
    if(wrap)left=0;else{if(cx<left)left=cx;if(cx>=left+WIDTH)left=cx-WIDTH+1;}
    for(i=0;i<VIEW;i++)write(0,2+i,0,"                                        ");
    for(i=0;i<40;i++)row[i]=32;row[40]=0;
    number[5]=0;start=0;
    for(i=0;i<=length;i++)
    {
        k=i<length?get(i):10;
        if(k!=10)
        {
            if(r>=top&&r<top+VIEW&&x>=left&&x<left+WIDTH)row[6+x-left]=(char)(k==9?32:k);
            x++;
        }
        if(k==10||(wrap&&x==WIDTH))
        {
            if(r>=top&&r<top+VIEW)
            {
                dec(number,ln);for(j=0;j<5;j++)row[j]=number[j];
                write(0,2+r-top,0,row);
                if(anchor!=0xFFFF&&a!=b)
                {
                    for(j=0;j<WIDTH&&start+left+j<i+(k!=10);j++)
                    {
                        if(start+left+j>=a&&start+left+j<b){one[0]=row[6+j];one[1]=0;write(6+j,2+r-top,1,one);}
                    }
                }
                for(j=0;j<40;j++)row[j]=32;
            }
            if(k==10)ln++;
            start=i+1;r++;x=0;if(r>=top+VIEW)break;
        }
    }
    one[0]=(char)(pos<length&&get(pos)!=10&&get(pos)!=9&&get(pos)!=32?get(pos):'_');one[1]=0;
    write(6+cx-left,2+cr-top,2,one);
    write(0,0,1," AHN-8 EDITOR 2.3.1                     ");write(21,0,1,filename);
    write(0,1,0," Line  Text                             ");
    for(j=0;j<39;j++)meta[j]=32;meta[39]=0;
    meta[0]='L';meta[1]='n';meta[2]=' ';dec(meta+3,cr+1);
    meta[9]='C';meta[10]='o';meta[11]='l';meta[12]=' ';dec(meta+13,cx+1);
    meta[19]='B';meta[20]=' ';dec(meta+21,length);
    write(0,28,0,meta);write(27,28,1,overwrite?"OVR":"INS");write(31,28,1,dirty?"MODIFIED":"CLEAN   ");
    write(0,29,1," F1 Help F2 Save F3 Find Esc Exit       ");
}
static void erase_range(uint16_t a,uint16_t b)
{
    uint16_t i;for(i=b;i<length;i++)set(i-b+a,get(i));
    length-=b-a;pos=a;anchor=0xFFFF;dirty=1;
}
static void clear_selection(void){if(anchor!=0xFFFF&&anchor!=pos)erase_range(low(),high());anchor=0xFFFF;}
static void insert(uint16_t k)
{
    uint16_t i;
    if(overwrite&&pos<length&&get(pos)!=10&&k!=10){set(pos++,(uint8_t)k);dirty=1;return;}
    if(length==MAX_TEXT){status("Buffer full");return;}
    for(i=length;i>pos;i--)set(i,get(i-1));
    set(pos++,(uint8_t)k);length++;dirty=1;
}
static void copy(void)
{
    uint16_t a=low(),b=high(),i;
    if(anchor==0xFFFF||a==b)return;
    if(b-a>CLIP){status("Selection exceeds 512-byte clipboard");return;}
    cliplen=b-a;for(i=0;i<cliplen;i++)clipboard[i]=get(a+i);
}
static uint16_t find(void)
{
    uint16_t i,j,n=0,start=pos;
    while(query[n])n++;if(!n)return 0;
    for(i=start;i+n<=length;i++)
    {
        for(j=0;j<n&&get(i+j)==(uint8_t)query[j];j++){}
        if(j==n){anchor=i;pos=i+n;return 1;}
    }
    for(i=0;i<start&&i+n<=length;i++)
    {
        for(j=0;j<n&&get(i+j)==(uint8_t)query[j];j++){}
        if(j==n){anchor=i;pos=i+n;return 1;}
    }
    return 0;
}
static uint16_t ask_name(const char *label)
{
    uint16_t i;
    for(i=0;i<13;i++)namebuf[i]=filename[i];
    if(!ask(namebuf,12,label)||!valid_name(namebuf))return 0;
    for(i=0;i<13;i++)filename[i]=namebuf[i];
    return 1;
}
static void save(void)
{
    uint16_t r;if(!valid_name(filename)&&!ask_name("Save filename (8.3)")){status("Invalid 8.3 filename");return;}
    select_bank(0);r=opened?ahn8_fs_replace_banked_at(dir,filename,length):ahn8_fs_create_banked_at(dir,filename,length);bank=0xFFFF;
    if(!r){dirty=0;opened=1;status("Saved");}else status("Save failed - disk or file error");
}
static void help(void)
{
    write(0,3,1,"Editor keys                             ");
    write(0,5,0,"Ctrl-S Save       Ctrl-F Find           ");
    write(0,6,0,"Ctrl-H Replace    F3 Find next          ");
    write(0,7,0,"Shift-Arrows Select; Ctrl-A Select all  ");
    write(0,8,0,"Ctrl-C Copy       Ctrl-X Cut            ");
    write(0,9,0,"Ctrl-V Paste      Ctrl-Z/Y Undo/Redo    ");
    write(0,10,0,"Ctrl-O Open       Ctrl-N New            ");
    write(0,11,0,"Ctrl-W Wrap       Ctrl-R Save as        ");
    write(0,12,0,"Insert Toggle     PgUp/PgDn Scroll      ");
    write(0,14,1,"Press any key                           ");key();draw();
}
int main(void)
{
    uint16_t k,r,row,col,m,i,n;
    ahn8_text_reset();
    if(!mailbox()&&(!ask(filename,12,"Filename (8.3), Enter open, Esc exit")||!valid_name(filename)))return 0;
    r=load();if(r){status("Cannot open text file");key();return 1;}
    draw();status(opened?"Opened":"New file");
    (*(volatile uint8_t*)0x8000)=0x0D;
    for(;;)
    {
        k=key();m=ahn8_console_modifiers();
        if(k==27){if(!dirty||confirm)return 0;confirm=1;status("Unsaved - Esc again to discard");continue;}
        confirm=0;
        if(k==AHN8_KEY_F1){help();continue;}
        if(k==AHN8_KEY_F2||((m&4)&&upper(k)=='S')){save();draw();continue;}
        if((m&4)&&upper(k)=='R'){if(ask_name("Save as (8.3)")){opened=0;save();}draw();continue;}
        if((m&4)&&(upper(k)=='N'||upper(k)=='O'))
        {
            if(dirty){status("Save or undo changes first");continue;}
            if(upper(k)=='N'){length=0;filename[0]=0;dirty=0;opened=0;}
            else if(ask_name("Open filename (8.3)")){r=load();if(r){status("Cannot open file");key();return 1;}}
            else continue;
            pos=0;top=0;left=0;anchor=0xFFFF;undo_valid=redo_valid=0;draw();continue;
        }
        if((m&4)&&(upper(k)=='F'||upper(k)=='H'))
        {
            if(ask(query,39,"Find text")&&find()&&upper(k)=='H'&&ask(replacement,39,"Replace selected match"))
            {
                snap();clear_selection();n=overwrite;overwrite=0;for(i=0;replacement[i];i++)insert((uint8_t)replacement[i]);overwrite=n;
            }
            draw();continue;
        }
        if(k==AHN8_KEY_F3){if(!find())status("Not found");draw();continue;}
        if(k==AHN8_KEY_INSERT){overwrite=!overwrite;draw();continue;}
        if(m&4)
        {
            k=upper(k);
            if(k=='A'){anchor=0;pos=length;}
            if(k=='C')copy();
            if(k=='X'&&anchor!=0xFFFF&&high()-low()<=CLIP){copy();snap();clear_selection();}
            if(k=='V'&&cliplen&&length+cliplen<=MAX_TEXT){snap();clear_selection();n=overwrite;overwrite=0;for(i=0;i<cliplen;i++)insert(clipboard[i]);overwrite=n;}
            if(k=='Z'&&undo_valid){swap();undo_valid=0;redo_valid=1;}
            if(k=='Y'&&redo_valid){swap();undo_valid=1;redo_valid=0;}
            if(k=='W'){wrap=!wrap;left=0;top=0;}
            draw();continue;
        }
        if((k>=AHN8_KEY_LEFT&&k<=AHN8_KEY_END)||k==AHN8_KEY_PAGEUP||k==AHN8_KEY_PAGEDOWN)
        {
            if(m&1){if(anchor==0xFFFF)anchor=pos;}else anchor=0xFFFF;
            if(k==AHN8_KEY_LEFT){if(pos)pos--;}
            else if(k==AHN8_KEY_RIGHT){if(pos<length)pos++;}
            else
            {
                coords(pos,&row,&col);
                if(k==AHN8_KEY_UP&&row)pos=target(row-1,col);
                if(k==AHN8_KEY_DOWN)pos=target(row+1,col);
                if(k==AHN8_KEY_HOME)pos=target(row,0);
                if(k==AHN8_KEY_END)pos=target(row,16384);
                if(k==AHN8_KEY_PAGEUP)pos=target(row>VIEW?row-VIEW:0,col);
                if(k==AHN8_KEY_PAGEDOWN)pos=target(row+VIEW,col);
            }
        }
        else if(k==8||k==AHN8_KEY_DELETE||k==10||k==9||(k>=32&&k<=255&&k!=127))
        {
            snap();n=anchor!=0xFFFF&&anchor!=pos;clear_selection();
            if(k==8){if(!n&&pos)erase_range(pos-1,pos);}
            else if(k==AHN8_KEY_DELETE){if(!n&&pos<length)erase_range(pos,pos+1);}
            else insert(k);
        }
        draw();
    }
}
