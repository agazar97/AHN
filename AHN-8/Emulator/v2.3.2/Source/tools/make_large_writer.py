"""Generate extended writer variant without changing the historical shell runtime."""
from pathlib import Path
root=Path(__file__).resolve().parents[1]
src=(root/'tools/fs_write_root_template.c').read_text()
src=src.replace('#include <ahn8_fs.h>', '#include <ahn8_fs.h>\nvoid ahn8_fs_copy(const uint8_t *src,uint8_t *dst,uint16_t n);')
src=src.replace('newchain[8],oldchain[8]','newchain[32],oldchain[32]').replace('size>4096','size>16384')
src=src.replace('static uint16_t store(const char *name,const uint8_t *data,uint16_t size,uint16_t replace)','static uint16_t store(const char *name,uint16_t size,uint16_t replace)')
src=src.replace('uint16_t r,p,i,j,n,cl=0,was_end,start=3,grow=0,dc;', 'uint16_t r,p,i,j,n,cl=0,was_end,start=3,grow=0,dc,previous,bank,off;\n    const uint8_t *data;')
src=src.replace('for(j=0;j<512;j++){uint16_t off=i*512+j;blockbuf[j]=off<size?data[off]:0;}','''previous=ahn8_bank_current();bank=8+(i>>3);
        r=ahn8_bank_select(bank);if(r)return r;
        data=(const uint8_t*)(0xE000+((i&7)<<9));
        off=size-(i<<9);if(off>512)off=512;
        ahn8_fs_copy(data,blockbuf,off);for(j=off;j<512;j++)blockbuf[j]=0;
        r=ahn8_bank_select(previous);if(r)return r;''')
src=src.replace('uint16_t ahn8_fs_create(const char *name,const uint8_t *data,uint16_t size){return store(name,data,size,0);}\n','')
src=src.replace('uint16_t ahn8_fs_replace(const char *name,const uint8_t *data,uint16_t size){return store(name,data,size,1);}','uint16_t ahn8_fs_replace_banked(const char *name,uint16_t size){return store(name,size,1);}')
src=src.replace('uint16_t ahn8_fs_rename(', 'uint16_t ahn8_file_rename(').replace('uint16_t ahn8_fs_remove(', 'uint16_t ahn8_file_remove(')
# Directory-aware banked saves; root stream API remains compatible.
src=src.replace('static uint16_t slot,','static uint16_t parent=2;\nstatic uint16_t slot,').replace('cl=2,next,r;','cl=parent,next,r;')
src=src.replace('    return 0;\n}\nstatic uint16_t name83',"""    if(parent!=2)
    {
        if(parent<3||parent>=4096)return AHN8_FS_WRITE_PROFILE;
        r=rd(1120+parent,blockbuf);if(r)return r;
        if(blockbuf[0]!=46||blockbuf[1]!=32||blockbuf[11]!=16||w(blockbuf,20)||w(blockbuf,26)!=parent)return AHN8_FS_WRITE_PROFILE;
    }
    return 0;
}
static uint16_t name83""",1)
src=src.replace('uint16_t ahn8_fs_replace_banked(const char *name,uint16_t size){return store(name,size,1);}','uint16_t ahn8_fs_replace_banked_at(uint16_t dir,const char *name,uint16_t size){parent=dir;return store(name,size,1);}\nuint16_t ahn8_fs_replace_banked(const char *name,uint16_t size){return ahn8_fs_replace_banked_at(2,name,size);}\nuint16_t ahn8_fs_create_banked_at(uint16_t dir,const char *name,uint16_t size){parent=dir;return store(name,size,0);}')
src=src.replace('    r=name83(from,oldname);','    parent=2;r=name83(from,oldname);').replace('    r=name83(name,oldname);','    parent=2;r=name83(name,oldname);')
(root/'runtime/src/ahn8_fs_write_large.c').write_text('/* Generated extended bank-staged writer, 16 KiB, scratch banks 8..11. */\n'+src)
