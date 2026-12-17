"""Generate extended writer variant without changing the historical shell runtime."""
from pathlib import Path
root=Path(__file__).resolve().parents[1]
src=(root/'runtime/src/ahn8_fs_write.c').read_text()
src=src.replace('newchain[8],oldchain[8]','newchain[32],oldchain[32]').replace('size>4096','size>16384')
src=src.replace('static uint16_t store(const char *name,const uint8_t *data,uint16_t size,uint16_t replace)','static uint16_t store(const char *name,uint16_t size,uint16_t replace)')
src=src.replace('uint16_t r,p,i,j,n,cl=0,was_end,start=3,grow=0,dc;', 'uint16_t r,p,i,j,n,cl=0,was_end,start=3,grow=0,dc,previous,bank,off;\n    const uint8_t *data;')
src=src.replace('for(j=0;j<512;j++){uint16_t off=i*512+j;blockbuf[j]=off<size?data[off]:0;}','''previous=ahn8_bank_current();bank=8+(i>>3);
        r=ahn8_bank_select(bank);if(r)return r;
        data=(const uint8_t*)(0xE000+((i&7)<<9));
        for(j=0;j<512;j++){off=i*512+j;blockbuf[j]=off<size?data[j]:0;}
        r=ahn8_bank_select(previous);if(r)return r;''')
src=src.replace('uint16_t ahn8_fs_create(const char *name,const uint8_t *data,uint16_t size){return store(name,data,size,0);}\n','')
src=src.replace('uint16_t ahn8_fs_replace(const char *name,const uint8_t *data,uint16_t size){return store(name,data,size,1);}','uint16_t ahn8_fs_replace_banked(const char *name,uint16_t size){return store(name,size,1);}')
src=src.replace('uint16_t ahn8_fs_rename(', 'uint16_t ahn8_file_rename(').replace('uint16_t ahn8_fs_remove(', 'uint16_t ahn8_file_remove(')
(root/'runtime/src/ahn8_fs_write_large.c').write_text('/* Generated extended bank-staged writer, 16 KiB, scratch banks 8..11. */\n'+src)
