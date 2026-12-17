#include <ahn8_fs.h>
#include <ahn8_console_legacy.h>
#define print ahn8_console_print
#define put ahn8_console_put
#define hex ahn8_console_hex
static Ahn8FsEntry cwd,entry;
static uint8_t in_dir,mounted;
static char line[80],history[80];
static uint8_t data[4096];
static char *skip(char *p){while(*p==32)p++;return p;}
static char *word(char *p){while(*p&&*p!=32)p++;if(*p){*p=0;p++;}return skip(p);}
static uint8_t up(uint8_t c){if(c>=97&&c<=122)return c-32;return c;}
static uint16_t equal(const char *a,const char *b)
{
    while(*a&&*b&&up((uint8_t)*a)==up((uint8_t)*b)){a++;b++;}
    return !*a&&!*b;
}
static void result(uint16_t r)
{
    if(!r)print("OK\n");
    else if(r==AHN8_SD_WRITE_PROTECTED)print("READ-ONLY DISK (0005)\n");
    else if(r==AHN8_FS_NOT_FOUND)print("NOT FOUND\n");
    else if(r==AHN8_FS_EXISTS)print("ALREADY EXISTS\n");
    else if(r==AHN8_FS_NO_SPACE)print("NO SPACE\n");
    else{print("ERROR ");hex(r);put(10);}
}
static uint16_t mount(void)
{
    uint16_t r=ahn8_fs_mount();mounted=!r;in_dir=0;return r;
}
static uint16_t here(void)
{
    if(!mounted)return AHN8_FS_STATE;
    if(in_dir)return ahn8_fs_enter(&cwd);
    return ahn8_fs_root();
}
static uint16_t lookup(const char *name)
{
    uint16_t r=here();if(r)return r;
    for(;;)
    {
        r=ahn8_fs_next(&entry);
        if(r==AHN8_FS_END)return AHN8_FS_NOT_FOUND;
        if(r)return r;
        if(equal(entry.name,name)){ahn8_fs_close();return 0;}
    }
}
static uint16_t list(void)
{
    uint16_t r,count=0,i;
    r=here();if(r)return r;
    print("NAME          SIZE HEX\n");
    for(;;)
    {
        r=ahn8_fs_next(&entry);
        if(r==AHN8_FS_END)break;
        if(r)return r;
        print(entry.name);i=0;while(entry.name[i])i++;while(i<14){put(32);i++;}
        if(entry.attributes&AHN8_FS_DIRECTORY)print("<DIR>");
        else{hex(entry.size_high);hex(entry.size_low);}
        put(10);count++;
        if(count==20)
        {
            print("MORE - SPACE NEXT, ESC STOP\n");
            for(;;){i=ahn8_console_key();if(i==32||i==27)break;ahn8_wait_vblank();}
            if(i==27){ahn8_fs_close();break;}count=0;
        }
    }
    return 0;
}
static uint16_t type(const char *name)
{
    uint16_t n,r,i;
    r=lookup(name);if(r)return r;
    r=ahn8_fs_open(&entry);if(r)return r;
    r=ahn8_fs_read(data,512,&n);
    ahn8_fs_close();
    if(r&&r!=AHN8_FS_END)return r;
    for(i=0;i<n;i++)put(data[i]);
    put(10);
    if(entry.size_high||entry.size_low>512)print("[FIRST 512 BYTES]\n");
    return 0;
}
static uint16_t copy(const char *from,const char *to)
{
    uint16_t r,n;
    r=lookup(from);if(r)return r;
    if(entry.size_high||entry.size_low>4096)return AHN8_FS_LIMIT;
    r=ahn8_fs_open(&entry);if(r)return r;
    r=ahn8_fs_read(data,entry.size_low,&n);ahn8_fs_close();
    if(r&&r!=AHN8_FS_END)return r;
    if(n!=entry.size_low)return AHN8_FS_CHAIN;
    return ahn8_fs_create(to,data,n);
}
static uint16_t edit(const char *name)
{
    volatile uint8_t *m=(volatile uint8_t*)0xE000;uint16_t r,n=0,i;
    if(in_dir)return AHN8_FS_WRITE_PROFILE;
    while(name[n]){if(n==12)return AHN8_FS_FORMAT;n++;}
    r=lookup("EDITOR.A8X");if(r)return r;
    r=ahn8_bank_select(7);if(r)return r;
    m[0]=65;m[1]=56;m[2]=69;m[3]=68;m[4]=(uint8_t)n;
    for(i=0;i<n;i++)m[5+i]=(uint8_t)name[i];
    ahn8_bank_select(0);
    r=ahn8_exec(&entry);
    ahn8_bank_select(7);m[0]=0;ahn8_bank_select(0);return r;
}
static uint16_t cmd(char *p)
{
    char *arg,*value;uint16_t r,n;
    p=skip(p);arg=word(p);if(!*p)return 0;
    if(equal(p,"help"))
    {
        print("DIR  CD NAME  CD /  PWD\nTYPE FILE  RUN APP.A8X\nWRITE FILE TEXT  REN OLD NEW\nDEL FILE  COPY OLD NEW  EDIT FILE\nCLS  MOUNT  INFO  REBOOT\n");
        print("WRITE/COPY/DEL: ROOT, MAX 4096 BYTES\n");
        return 0;
    }
    if(equal(p,"cls")){ahn8_console_clear();return 0;}
    if(equal(p,"mount")){result(mount());return 0;}
    if(equal(p,"reboot"))ahn8_reboot();
    if(equal(p,"info"))
    {
        print("BIOS ");hex(ahn8_bios_version());print("  BANKS ");hex(ahn8_bank_count());put(10);
        print("SD SECTORS ");hex(ahn8_sd_capacity(1));hex(ahn8_sd_capacity(0));put(10);
        print("FAT32  /  A8X1  /  C SDK\n");return 0;
    }
    if(equal(p,"pwd")){put('/');if(in_dir)print(cwd.name);put(10);return 0;}
    if(equal(p,"dir"))return list();
    if(equal(p,"cd"))
    {
        if(equal(arg,"/")||equal(arg,"..")){in_dir=0;return 0;}
        r=lookup(arg);if(r)return r;if(!(entry.attributes&AHN8_FS_DIRECTORY))return AHN8_FS_FORMAT;
        cwd=entry;in_dir=1;return 0;
    }
    if(equal(p,"type"))return type(arg);
    if(equal(p,"edit"))return edit(arg);
    if(equal(p,"run")){r=lookup(arg);if(r)return r;print("VERIFYING...\n");return ahn8_exec(&entry);}
    if(equal(p,"write")||equal(p,"ren")||equal(p,"del")||equal(p,"copy"))
    {
        if(in_dir||!mounted)return AHN8_FS_WRITE_PROFILE;
        value=word(arg);
        if(equal(p,"write"))
        {
            n=0;while(value[n])n++;
            r=ahn8_fs_create(arg,(const uint8_t *)value,n);
        }
        else if(equal(p,"ren"))r=ahn8_fs_rename(arg,value);
        else if(equal(p,"copy"))r=copy(arg,value);
        else r=ahn8_fs_remove(arg);
        /* Mutators invalidate the reader; remount fresh before subsequent reads. */
        n=mount();if(!r)r=n;result(r);return 0;
    }
    print("UNKNOWN COMMAND - HELP\n");return 0;
}
int main(void)
{
    uint16_t r,n=0,k,i;
    ahn8_bank_select(7);(*(volatile uint8_t*)0xE000)=0;ahn8_bank_select(0);
    ahn8_console_clear();print("AHN-8 SYSTEM READY\nTYPE HELP FOR COMMANDS\n");
    r=mount();if(r)result(r);else print("FAT32 MOUNTED\n");
    print("\nA8: ");
    (*(volatile uint8_t*)0x8000)=0x0C;
    for(;;)
    {
        k=ahn8_console_key();if(!k){ahn8_wait_vblank();continue;}
        if(k==8){if(n){n--;ahn8_console_backspace();}continue;}
        if(k==27||k==AHN8_KEY_DOWN||k==AHN8_KEY_UP)
        {
            while(n){n--;ahn8_console_backspace();}
            if(k==AHN8_KEY_UP){while(history[n]){line[n]=history[n];put((uint8_t)line[n]);n++;}}
            continue;
        }
        if(k==10)
        {
            line[n]=0;if(n){for(i=0;i<=n;i++)history[i]=line[i];}
            put(10);r=cmd(line);if(r)result(r);
            n=0;print("A8: ");continue;
        }
        if(k>=32&&k<=126&&n<79){line[n++]=(char)k;put((uint8_t)k);}
    }
}
