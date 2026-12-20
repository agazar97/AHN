#include <ahn8_fs.h>
static Ahn8FsEntry items[12];
static Ahn8FsEntry folder;
static uint16_t count,selected,in_folder,more;
static void hex_at(uint16_t x,uint16_t y,uint16_t value)
{
    char s[5];uint16_t i,d;
    for(i=0;i<4;i++){d=(value>>12)&15;s[i]=(char)(d<10?48+d:55+d);value=value<<4;}
    s[4]=0;ahn8_text_write(x,y,2,s);
}
static uint16_t app(const Ahn8FsEntry *e)
{
    uint16_t n=0;
    while(n<12&&e->name[n])n++;
    return n>=4&&e->name[n-4]=='.'&&e->name[n-3]=='A'&&e->name[n-2]=='8'&&e->name[n-1]=='X';
}
static uint16_t scan(void)
{
    Ahn8FsEntry ent;uint16_t r;
    selected=0;count=0;more=0;
    if(in_folder)r=ahn8_fs_enter(&folder);else r=ahn8_fs_root();
    if(r)return r;
    for(;;)
    {
        r=ahn8_fs_next(&ent);
        if(r==AHN8_FS_END)return 0;
        if(r)return r;
        if((ent.attributes&AHN8_FS_DIRECTORY)||app(&ent))
        {
            if(count==12){more=1;ahn8_fs_close();return 0;}
            items[count]=ent;count++;
        }
    }
}
static void draw(uint16_t error)
{
    uint16_t i,p;
    ahn8_text_reset();
    ahn8_text_write(3,2,1,"A H N - 8   /   L A U N C H E R");
    ahn8_text_write(3,4,0,"FAT32 APPLICATION LIBRARY");
    ahn8_text_write(3,5,1,"----------------------------------");
    if(in_folder)ahn8_text_write(3,7,0,folder.name);
    else ahn8_text_write(3,7,0,"ROOT DIRECTORY");
    for(i=0;i<count;i++)
    {
        p=i==selected?1:0;
        if(i==selected)ahn8_text_write(3,9+i,p,"-");
        ahn8_text_write(5,9+i,p,items[i].name);
        if(items[i].attributes&AHN8_FS_DIRECTORY)ahn8_text_write(24,9+i,p,"DIR");
        else ahn8_text_write(24,9+i,p,"A8X");
    }
    if(!count&&!error)ahn8_text_write(3,10,0,"NO APPLICATIONS FOUND");
    if(more)ahn8_text_write(3,22,2,"MORE ENTRIES - USE SUBDIRECTORIES");
    if(error){ahn8_text_write(3,22,2,"ERROR");hex_at(10,22,error);}
    ahn8_text_write(3,24,1,"UP/DOWN SELECT  Z/ENTER OPEN");
    ahn8_text_write(3,25,0,"X BACK TO ROOT  TAB RESCAN");
    ahn8_text_write(3,27,0,"NATIVE FAT32 / BIOS 1.1");
}
int main(void)
{
    uint16_t r,pad,prev,edge;
    if(ahn8_bios_version()<0x101)return 1;
    in_folder=0;count=0;selected=0;
    r=ahn8_fs_mount();if(!r)r=scan();
    if(r)count=0;
    draw(r);
    (*(volatile uint8_t *)0x8000)=9;
    prev=ahn8_pad(0);
    for(;;)
    {
        ahn8_wait_vblank();pad=ahn8_pad(0);edge=pad&~prev;prev=pad;
        if(edge&AHN8_PAD_SELECT)
        {
            in_folder=0;r=ahn8_fs_mount();if(!r)r=scan();
            if(r)count=0;draw(r);
        }
        else if(edge&AHN8_PAD_B)
        {
            in_folder=0;r=ahn8_fs_mount();if(!r)r=scan();
            if(r)count=0;draw(r);
        }
        else if(!r&&count&&(edge&(AHN8_PAD_UP|AHN8_PAD_DOWN)))
        {
            if(edge&AHN8_PAD_UP)selected=selected?selected-1:count-1;
            else selected=(selected+1==count)?0:selected+1;
            draw(0);
        }
        else if(count&&(edge&(AHN8_PAD_A|AHN8_PAD_START)))
        {
            if(items[selected].attributes&AHN8_FS_DIRECTORY)
            {
                folder=items[selected];in_folder=1;r=scan();if(r)count=0;draw(r);
            }
            else
            {
                ahn8_text_write(3,22,1,"VERIFYING AND LOADING...");
                r=ahn8_exec(&items[selected]);
                /* Only errors return. Retain the list and allow selecting another. */
                draw(r);
                r=0;
            }
        }
    }
}
