#include <ahn8_fs.h>
#include <ahn8_system_console.h>
#define print ahn8_sys_print
#define put ahn8_sys_put
#define hex ahn8_sys_hex
static Ahn8FsEntry cwd[8],entry;
static uint8_t depth,mounted,layout;
static uint16_t parent(void){return depth?cwd[depth-1].cluster_low:2;}
static void path(void){uint16_t i;put('/');for(i=0;i<depth;i++){print(cwd[i].name);if(i+1<depth)put('/');}}
static void prompt(void){if(!depth){print("A8: ");return;}path();print("> ");}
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
    else if(r==AHN8_FS_NOT_EMPTY)print("DIRECTORY NOT EMPTY\n");
    else if(r==AHN8_FS_NO_SPACE)print("NO SPACE\n");
    else{print("ERROR ");hex(r);put(10);}
}
static uint16_t mount(void)
{
    uint16_t r=ahn8_fs_mount();mounted=!r;depth=0;return r;
}
static uint16_t here(void)
{
    if(!mounted)return AHN8_FS_STATE;
    if(depth)return ahn8_fs_enter(&cwd[depth-1]);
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
static Ahn8FsEntry saved[8];
static uint8_t saved_depth;
static void savecwd(void){uint16_t i;saved_depth=depth;for(i=0;i<depth;i++)saved[i]=cwd[i];}
static void restorecwd(void){uint16_t i;depth=saved_depth;for(i=0;i<depth;i++)cwd[i]=saved[i];}
static uint16_t change(char *arg)
{
    char *value;uint16_t r;
        if(*arg=='/'){depth=0;arg++;}
        while(*arg)
        {
            value=arg;while(*value&&*value!='/')value++;
            if(*value)*value++=0;
            if(equal(arg,"..")){if(depth)depth--;}
            else if(!equal(arg,"."))
            {
                if(depth==8)return AHN8_FS_LIMIT;
                r=lookup(arg);if(r)return r;
                if(!(entry.attributes&AHN8_FS_DIRECTORY)||entry.cluster_high)return AHN8_FS_FORMAT;
                cwd[depth++]=entry;
            }
            arg=value;
        }
        return 0;
}
static uint16_t resolve(char **name)
{
    char *p=*name,*last=0;uint16_t r;
    while(*p){if(*p=='/')last=p;p++;}
    if(!last)return 0;
    *last=0;r=change(last==*name?"/":*name);*name=last+1;return r;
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
static uint16_t copy(char *from,char *to)
{
    uint16_t r,n;
    savecwd();r=resolve(&from);if(!r)r=lookup(from);restorecwd();if(r)return r;
    if(entry.size_high||entry.size_low>4096)return AHN8_FS_LIMIT;
    r=ahn8_fs_open(&entry);if(r)return r;
    r=ahn8_fs_read(data,entry.size_low,&n);ahn8_fs_close();
    if(r&&r!=AHN8_FS_END)return r;
    if(n!=entry.size_low)return AHN8_FS_CHAIN;
    r=resolve(&to);if(!r)r=ahn8_fs_create_at(parent(),to,data,n);restorecwd();return r;
}
static uint16_t edit(const char *name)
{
    volatile uint8_t *m=(volatile uint8_t*)0xE000;uint16_t r,n=0,i;

    while(name[n]){if(n==12)return AHN8_FS_FORMAT;n++;}
    i=depth;depth=0;r=lookup("EDITOR.A8X");depth=i;if(r)return r;
    r=ahn8_bank_select(7);if(r)return r;
    m[0]=65;m[1]=56;m[2]=69;m[3]=68;m[4]=(uint8_t)n;
    for(i=0;i<n;i++)m[5+i]=(uint8_t)name[i];
    m[18]=(uint8_t)parent();m[19]=(uint8_t)(parent()>>8);m[20]=layout;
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
        if(equal(arg,"cd")){print("CD PATH - absolute or relative\nExample: CD /DOCS/NOTES\nCD .. returns to parent.\n");return 0;}
        if(equal(arg,"mkdir")){print("MKDIR NAME - create an 8.3 folder\nExample: MKDIR DOCS\n");return 0;}
        if(equal(arg,"rmdir")){print("RMDIR NAME - empty folders only\nDelete files first.\n");return 0;}
        if(equal(arg,"edit")){print("EDIT FILE - open or create text\nF1 keys / F2 save / Esc exit\n");return 0;}
        ahn8_sys_set_color(1);print("AHN-8 / Command Reference 2.3.1\n");
        print("---------------------------------------\nFiles & Directories\n");ahn8_sys_set_color(0);
        print(" DIR [PATH]      List contents\n CD PATH         Change directory\n PWD             Current directory\n MKDIR NAME      Create directory\n RMDIR NAME      Remove empty directory\n TYPE FILE       View text\n EDIT FILE       Open editor\n WRITE FILE TEXT Create file\n COPY SRC DST    Copy file\n REN OLD NEW     Rename file\n DEL FILE        Delete file\n");
        ahn8_sys_set_color(1);print("System\n");ahn8_sys_set_color(0);
        print(" RUN APP.A8X     Launch application\n INFO            System information\n CLS             Clear screen\n MOUNT           Remount disk\n REBOOT          Restart\n KEY US/ES/HU    Keyboard layout\n");
        return 0;
    }
    if(equal(p,"cls")){ahn8_sys_clear();return 0;}
    if(equal(p,"mount")){result(mount());return 0;}
    if(equal(p,"reboot"))ahn8_reboot();
    if(equal(p,"info"))
    {
        print("BIOS ");hex(ahn8_bios_version());print("  BANKS ");hex(ahn8_bank_count());put(10);
        print("SD SECTORS ");hex(ahn8_sd_capacity(1));hex(ahn8_sd_capacity(0));put(10);
        print("FAT32  /  A8X1+A8X2  /  C SDK\n");return 0;
    }
    if(equal(p,"pwd")){path();put(10);return 0;}
    if(equal(p,"dir")){savecwd();r=change(arg);if(!r)r=list();restorecwd();return r;}
    if(equal(p,"cd")){savecwd();r=change(arg);if(r)restorecwd();return r;}
    if(equal(p,"key")){layout=equal(arg,"es")?1:equal(arg,"hu")?2:0;return ahn8_console_set_layout(layout);}
    if(equal(p,"type"))return type(arg);
    if(equal(p,"edit"))return edit(arg);
    if(equal(p,"run")){r=lookup(arg);if(r)return r;print("VERIFYING...\n");return ahn8_exec(&entry);}
    if(equal(p,"write")||equal(p,"ren")||equal(p,"del")||equal(p,"copy")||equal(p,"mkdir")||equal(p,"rmdir"))
    {
        if(!mounted)return AHN8_FS_WRITE_PROFILE;
        value=word(arg);
        if(equal(p,"write"))
        {
            n=0;while(value[n])n++;
            r=ahn8_fs_create_at(parent(),arg,(const uint8_t *)value,n);
        }
        else if(equal(p,"ren"))r=ahn8_fs_rename_at(parent(),arg,value);
        else if(equal(p,"copy"))r=copy(arg,value);
        else if(equal(p,"mkdir"))r=ahn8_fs_mkdir_at(parent(),arg);
        else if(equal(p,"rmdir"))r=ahn8_fs_rmdir_at(parent(),arg);
        else r=ahn8_fs_remove_at(parent(),arg);
        /* Mutators invalidate the reader; remount fresh before subsequent reads. */
        n=ahn8_fs_mount();mounted=!n;if(!r)r=n;result(r);return 0;
    }
    print("UNKNOWN COMMAND - HELP\n");return 0;
}
int main(void)
{
    uint16_t r,n=0,k,i;
    ahn8_bank_select(7);(*(volatile uint8_t*)0xE000)=0;ahn8_bank_select(0);
    ahn8_sys_clear();print("AHN-8 SYSTEM READY\nTYPE HELP FOR COMMANDS\n");
    r=mount();if(r)result(r);else print("FAT32 MOUNTED\n");
    put(10);prompt();
    (*(volatile uint8_t*)0x8000)=0x0C;
    for(;;)
    {
        k=ahn8_console_key();if(!k){ahn8_wait_vblank();continue;}
        if(k==8){if(n){n--;ahn8_sys_backspace();}continue;}
        if(k==27||k==AHN8_KEY_DOWN||k==AHN8_KEY_UP)
        {
            while(n){n--;ahn8_sys_backspace();}
            if(k==AHN8_KEY_UP){while(history[n]){line[n]=history[n];put((uint8_t)line[n]);n++;}}
            continue;
        }
        if(k==10)
        {
            line[n]=0;if(n){for(i=0;i<=n;i++)history[i]=line[i];}
            put(10);r=cmd(line);if(r)result(r);
            n=0;prompt();continue;
        }
        if(k>=32&&k<=255&&k!=127&&n<79){line[n++]=(char)k;put((uint8_t)k);}
    }
}
