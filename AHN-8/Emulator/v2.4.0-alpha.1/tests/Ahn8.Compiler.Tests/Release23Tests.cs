using Ahn8;
using Ahn8.Assembly;
using Ahn8.Compiler;

internal static class Release23Tests
{
    static void Check(bool value,string label){if(!value)throw new Exception("v2.3: "+label);}
    static readonly byte[] Rom=File.ReadAllBytes(Path.Combine(AppContext.BaseDirectory,"examples","boot-rom.bin"));
    static LinkedImage Build(string source,bool app=false)=>RuntimeLibrary.Link([CCompiler.CompileObject(source,"release23.c")],bootImage:true,appImage:app);
    static void Until(Computer c,Func<bool> done,int max=20_000_000)
    {
        for(int i=0;!done();i++){if(i==max)throw new Exception($"v2.3 timeout {c.Cpu.State.PC:X4}");if(c.Step().Kind==StepKind.Fault)throw new Exception($"v2.3 CPU fault {c.Cpu.State.PC:X4}");}
    }
    static string Text(Computer c,int y,int n)=>new(Enumerable.Range(0,n).Select(i=>CharacterEncoding.Decode(c.Video.Vram[0xD600+128*y+2*i])).ToArray());
    public static void Run()
    {
        string tmp=Directory.CreateTempSubdirectory("ahn8-v23-").FullName;
        try
        {
            void Guest(string label,string source,Action<Computer>? verify=null,Action<Computer>? ready=null,Func<byte[],byte[]>? diskChange=null)
            {
                var app=Build(source);byte[] disk=Fat32BootDisk.Create(app.Program.Image,[]);
                if(diskChange!=null)disk=diskChange(disk);
                string path=Path.Combine(tmp,label+".img");File.WriteAllBytes(path,disk);
                using var c=new Computer();
                c.LoadRom(Rom);c.Storage.Mount(path,true);c.Step(new(Reset:true));
                Until(c,()=>c.Bus.Peek(0x8000)==4);
                ready?.Invoke(c);Until(c,()=>c.Cpu.State.Mode!=CpuMode.Run);
                Check(c.Cpu.State.Pair(0)==42,$"{label} result {c.Cpu.State.Pair(0):X4}");verify?.Invoke(c);
            }
            Guest("console","""
                #include <ahn8_console.h>
                #include <stdio.h>
                int main(void) {
                    char b[32];uint16_t x,y;
                    ahn8_console_clear();
                    if(ahn8_console_printf("Hello! ÁÉíőű ñ ¿ %u %d %04X",42,-19,0xAB)<0)return 1;
                    ahn8_console_put('\n');
                    if(snprintf(b,32,"%s %% %c","test",'Z')!=8)return 2;
                    puts(b);
                    if(ahn8_console_set_cursor(2,4)!=0||ahn8_console_set_color(2)!=0)return 3;
                    ahn8_console_print("┌─┐");
                    ahn8_console_get_cursor(&x,&y);
                    if(x!=5||y!=4)return 4;
                    if(ahn8_console_set_cursor(40,0)!=AHN8_INVALID)return 5;
                    if(snprintf(b,3,"%u",1234)!=4||b[0]!='1'||b[1]!='2'||b[2]!=0)return 6;
                    return 42;
                }
                """,c=>{
                    Check(Text(c,0,28)=="Hello! ÁÉíőű ñ ¿ 42 -19 00AB","case, symbols, accented glyphs and formatter "+Text(c,0,28));
                    Check(Text(c,1,8)=="test % Z","puts/snprintf");
                    Check(Text(c,4,5)=="  ┌─┐"&&c.Video.Vram[0xD600+4*128+5]==4,"cursor colour and drawing codes");
                    foreach(char ch in "aőűñ¿┌─┐")Check(c.Video.Vram.Slice(0x9600+CharacterEncoding.Encode(ch)*32,32).ToArray().Any(b=>b!=0),"native font "+ch);
                });
            try{Build("#include <ahn8_console.h>\nint main(void){ahn8_console_print(\"🙂\");return 0;}");throw new Exception("unmapped Unicode accepted");}
            catch(CompileError ex){Check(ex.Detail.Contains("AHN-8/23"),"unmapped diagnostic");}
            Guest("graphics","""
                #include <ahn8_gfx.h>
                #include <ahn8_audio.h>
                int main(void) {
                    uint8_t pixels[4]={1,2,3,4};
                    ahn8_video_mode(3);
                    if(ahn8_gfx_line(0,0,3,0,5)||ahn8_gfx_pixel(320,0,1)!=AHN8_INVALID)return 1;
                    if(ahn8_gfx_fill_rect(2,2,2,2,7)||ahn8_gfx_circle(20,20,3,6))return 2;
                    if(ahn8_gfx_blit(4,4,2,2,pixels))return 3;
                    ahn8_gfx_load_font();ahn8_gfx_text(10,40,"a",9);
                    if(ahn8_audio_note(0,69,100)||ahn8_audio_pan(0,40)||ahn8_audio_volume(0,120))return 4;
                    ahn8_delay_ms(20);
                    return 42;
                }
                """,c=>{
                    Check(c.Video.Vram[0]==0x55&&c.Video.Vram[1]==0x55&&c.Video.Vram[321]==0x77&&c.Video.Vram[642]==0x12,"packed bitmap operations");
                    Check(c.Audio.InspectVoice(0).Increment==153791&&c.Audio.Peek(0x215-0x200)==120,"MIDI pitch and voice volume");
                });
            Guest("input","""
                #include <ahn8_input.h>
                int main(void) {
                    Ahn8KeyEvent e;
                    if(!ahn8_input_poll(&e)||e.scan!=0x12||!e.pressed||e.modifiers!=1)return 1;
                    if(!ahn8_input_poll(&e)||e.scan!=0x1C||!e.pressed)return 2;
                    if(!ahn8_input_poll(&e)||e.scan!=0x1C||e.pressed)return 3;
                    if(!ahn8_input_poll(&e)||e.scan!=0x12||e.pressed||e.modifiers)return 4;
                    return 42;
                }
                """,ready:c=>c.Input.InjectKeyboard([0x12,0x1C,0xF0,0x1C,0xF0,0x12]));
            Guest("layouts","""
                #include <ahn8_console.h>
                int main(void) {
                    if(ahn8_console_set_layout(AHN8_KEYBOARD_ES)||ahn8_console_key()!=241||ahn8_console_key()!=225)return 1;
                    if(ahn8_console_set_layout(AHN8_KEYBOARD_HU)||ahn8_console_key()!=129||ahn8_console_key()!=131||ahn8_console_key()!='y')return 2;
                    return 42;
                }
                """,ready:c=>c.Input.InjectKeyboard([0x4C,0x52,0x1C,0x54,0x5D,0x1A]));
            Guest("file","""
                #include <ahn8_file.h>
                int main(void) {
                    uint8_t b[10],block[512];uint16_t h,n,i,j;
                    h=ahn8_file_open("BIG.TXT",AHN8_FILE_READ);if(!h)return 1;
                    if(ahn8_file_seek(h,5000UL)||ahn8_file_read(h,b,10,&n)||n!=10)return 2;
                    for(i=0;i<10;i++)if(b[i]!=(uint8_t)(5000+i))return 3;
                    if(ahn8_file_tell(h)!=5010UL||ahn8_file_close(h))return 4;
                    h=ahn8_file_open("SAVE.DAT",AHN8_FILE_WRITE);if(!h)return 5;
                    ahn8_bank_select(12);
                    for(j=0;j<600;j++)if(ahn8_file_write(h,b,10))return 6;
                    for(i=0;i<512;i++)block[i]=0xAB;
                    for(j=0;j<20;j++)if(ahn8_file_write(h,block,512))return 6;
                    if(ahn8_file_write(h,block,144)||ahn8_file_write(h,block,1)!=AHN8_FS_LIMIT)return 6;
                    if(ahn8_bank_current()!=12||ahn8_file_seek(h,2UL)||ahn8_file_write(h,b,2)||ahn8_file_close(h))return 6;
                    h=ahn8_file_open("SAVE.DAT",0);if(!h)return 7;
                    if(ahn8_file_read(h,b,10,&n)||n!=10||b[2]!=136||b[3]!=137)return 8;
                    if(ahn8_file_seek(h,5990UL)||ahn8_file_read(h,b,10,&n)||n!=10||b[0]!=136)return 9;
                    if(ahn8_file_seek(h,16383UL)||ahn8_file_read(h,b,10,&n)||n!=1||b[0]!=0xAB||ahn8_file_close(h))return 10;
                    return 42;
                }
                """,diskChange:bytes=>{var editor=new DiskImageEditor(bytes);editor.Add("BIG.TXT",Enumerable.Range(0,6000).Select(i=>unchecked((byte)i)).ToArray());return editor.Snapshot();});
            var launcher=Build(File.ReadAllText(Path.Combine(AppContext.BaseDirectory,"examples","auto-launch.c")));
            var user=Build("int main(void){(*(volatile unsigned char*)0xE100)=0x5A;return 0;}",true);
            var appDisk=Fat32BootDisk.Create(launcher.Program.Image,[new("MYAPP.A8X",ApplicationImage.Package(user.Program.Image))]);
            string ap=Path.Combine(tmp,"ap.img");File.WriteAllBytes(ap,appDisk);
            using(var c=new Computer())
            {
                c.LoadRom(Rom);c.Storage.Mount(ap,true);c.Step(new(Reset:true));
                Until(c,()=>c.Cpu.State.Mode==CpuMode.Halt,12_000_000);
                Check(c.Bus.Peek(0xE100)==0x5A,"A8X actual launched and returned");
                Check(Text(c,4,24).Contains("APPLICATION RETURNED"),"one-shot launcher return screen");
            }
            Console.WriteLine("PASS v2.3: AHN-8/23 native font and Unicode mapping, bounded formatting, cursor/color, graphics, MIDI, key events, 32-bit file seek and safe writes, real A8X one-shot launch");
        }
        finally{Directory.Delete(tmp,true);}
    }
}
