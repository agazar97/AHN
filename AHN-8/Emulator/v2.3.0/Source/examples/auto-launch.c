/* Studio scratch-disk one-shot A8X runner. LBA 63 is outside A8B1 and FAT32. */
#include <ahn8_fs.h>
#include <string.h>
static Ahn8FsEntry entry;
static uint8_t marker[512];
int main(void)
{
    uint16_t status=ahn8_fs_mount();
    if(status)return status;
    status=ahn8_sd_read(63,0,marker);if(status)return status;
    if(marker[0]==0xA8)
    {
        ahn8_text_reset();
        ahn8_text_write(4,4,1,"APPLICATION RETURNED");
        ahn8_text_write(4,6,0,"BUILD AGAIN TO RELAUNCH");
        return 0;
    }
    marker[0]=0xA8;status=ahn8_sd_write(63,0,marker);if(status)return status;
    status=ahn8_fs_root();if(status)return status;
    while(ahn8_fs_next(&entry)==0)
        if(strcmp(entry.name,"MYAPP.A8X")==0)return ahn8_exec(&entry);
    return AHN8_FS_NOT_FOUND;
}
