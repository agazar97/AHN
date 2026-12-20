using Ahn8;
using Ahn8.Assembly;
using Ahn8.Compiler;
using System.Buffers.Binary;
using System.Text;

internal static class SystemReleaseTests
{
    static void Check(bool ok,string detail){if(!ok)throw new Exception("M8C.5: "+detail);}
    static byte Read(Computer c,int a)=>c.Bus.Peek((ushort)a);
    static string Row(Computer c,int y)=>new(Enumerable.Range(0,40).Select(i=>(char)c.Video.Vram[0xD600+y*128+i*2]).ToArray());
    static string Screen(Computer c)=>string.Join("\n",Enumerable.Range(0,30).Select(i=>Row(c,i)));
    static void Until(Computer c,Func<bool> done,int max=16_000_000)
    {
        for(int i=0;i<max;i++)
        {
            if(i%256==0&&done())return;
            if(c.Step().Kind==StepKind.Fault)throw new Exception($"CPU fault PC={c.Cpu.State.PC:X4}");
        }
        throw new Exception($"timeout PC={c.Cpu.State.PC:X4}, phase={Read(c,0x8000):X2}\n{Screen(c)}");
    }
    static void Frames(Computer c,int n){ulong stop=c.Video.Frames+(uint)n;Until(c,()=>c.Video.Frames>=stop);}
    static void Tap(Computer c,ushort usage,bool wait=true)
    {
        Check(c.Input.HostKey(usage,true)&&c.Input.HostKey(usage,false),"key "+usage);
        if(wait)Until(c,()=>c.Input.Count==0);
    }
    static void Type(Computer c,string input)
    {
        foreach(char ch in input)
        {
            ushort u=ch switch{' '=>0x2C,'.'=>0x37,'/'=>0x38,'-'=>0x2D,'\n'=>0x28,'\b'=>0x2A,_ when ch>='a'&&ch<='z'=>(ushort)(4+ch-'a'),_ when ch>='1'&&ch<='9'=>(ushort)(0x1E+ch-'1'),'0'=>0x27,_=>throw new Exception("test char "+ch)};
            Tap(c,u);
        }
    }
    static void Command(Computer c,string cmd,string output)
    {
        Type(c,cmd+"\n");
        Until(c,()=>Screen(c).Contains(output)&&Enumerable.Range(0,30).Any(y=>Row(c,y).TrimEnd()=="A8:"));
        Frames(c,2);
    }
    static void Capture(Computer c,string name)
    {
        string? dir=Environment.GetEnvironmentVariable("AHN8_SYSTEM_CAPTURE");if(dir==null)return;
        Directory.CreateDirectory(dir);using var f=File.Create(Path.Combine(dir,name+".ppm"));
        f.Write("P6\n320 240\n255\n"u8);foreach(uint p in c.Video.Frame){f.WriteByte(unchecked((byte)(p>>16)));f.WriteByte(unchecked((byte)(p>>8)));f.WriteByte(unchecked((byte)p));}
    }
    static LinkedImage Compile(string s,string file,bool app=false)=>RuntimeLibrary.Link([CCompiler.CompileObject(s,file)],bootImage:true,appImage:app);

    public static void Run()
    {
        string e=Path.Combine(AppContext.BaseDirectory,"examples");
        byte[] Bytes(string n)=>File.ReadAllBytes(Path.Combine(e,n));
        var rom=Bytes("boot-rom.bin");var shell=Bytes("system-shell.bin");var disk=Bytes("ahn8-shell-demo.img");
        var editor=RuntimeLibrary.Link([CCompiler.CompileObject(File.ReadAllText(Path.Combine(e,"text-editor.c")),OptimizationLevel.Os,"text-editor.c"),CCompiler.CompileObject(File.ReadAllText(Path.Combine(e,"system-fs.c")),OptimizationLevel.Os,"system-fs.c")],OptimizationLevel.Os,appImage:true);
        Check(editor.Program.Image.SequenceEqual(Bytes("text-editor.bin")),"editor binary reproducible");
        Check(ApplicationImage.Package(editor.Program.Image).SequenceEqual(Bytes("apps/EDITOR.A8X")),"editor A8X reproducible");
        string tmp=Directory.CreateTempSubdirectory("ahn8-system-").FullName;
        try
        {
            string Save(string name,byte[] b){string p=Path.Combine(tmp,name);File.WriteAllBytes(p,b);return p;}
            void Start(Computer c,string p,bool writable){c.LoadRom(rom);c.Storage.Mount(p,writable);c.Step(new(Reset:true));c.Input.SetKeyboardConnected(true);}
            void Edit(Computer c,string name)
            {
                Type(c,"edit "+name);Tap(c,0x28,false);
                Until(c,()=>Read(c,0x8000)==0x0D);Frames(c,3);
                Check(Screen(c).Contains("AHN-8 EDITOR 2.3.1")&&Screen(c).Contains(name),"native editor received filename");
            }
            void Exit(Computer c)
            {
                Tap(c,0x29,false);Until(c,()=>Read(c,0x8000)==0x0C);c.Input.SetKeyboardConnected(true);Frames(c,2);
            }
            string ui=Save("editor.img",disk);
            using(var c=new Computer())
            {
                Start(c,ui,true);Until(c,()=>Read(c,0x8000)==0x0C);
                Edit(c,"note.txt");
                Type(c,"hello\nworld");
                Tap(c,0x3B);Until(c,()=>Screen(c).Contains("Saved"));Frames(c,3);
                Check(Row(c,2).Contains("hello")&&Row(c,3).Contains("world"),"editor multi-line display");
                Tap(c,0x50);Tap(c,0x50);Type(c,"x");
                Tap(c,0x3B);Until(c,()=>Screen(c).Contains("Saved")&&Screen(c).Contains("worxld"));Frames(c,3);
                Capture(c,"editor");
                Exit(c);
                Command(c,"type note.txt","worxld");
                Command(c,"copy note.txt copy.txt","OK");
                Command(c,"type copy.txt","worxld");
                Tap(c,0x52);Tap(c,0x28);
                Until(c,()=>Screen(c).Contains("type copy.txt"));
                Edit(c,"note.txt");
                Check(Row(c,2).Contains("hello")&&Row(c,3).Contains("worxld"),"reopened text persists");
                Type(c,"z");Tap(c,0x29);Until(c,()=>Screen(c).Contains("Unsaved"));
                Exit(c);Command(c,"type note.txt","worxld");
                Capture(c,"shell");
            }
            byte[] updated=File.ReadAllBytes(ui);
            int fat=Fat32BootDisk.FatStart*512,dir=Fat32BootDisk.DataStart*512;
            uint D(byte[] b,int at)=>BinaryPrimitives.ReadUInt32LittleEndian(b.AsSpan(at));
            int Find(byte[] b,string name)
            {
                int root=2;
                for(int hop=0;hop<8;hop++)
                {
                    int d=dir+(root-2)*512;
                    for(int i=0;i<16;i++)
                    {
                        int p=d+i*32;if(b[p]==0)return -1;
                        if(b.AsSpan(p,11).SequenceEqual(Encoding.ASCII.GetBytes(name)))return p;
                    }
                    uint n=D(b,fat+root*4)&0x0FFFFFFF;if(n>=0x0FFFFFF8)return -1;root=(int)n;
                }
                return -1;
            }
            byte[] Content(byte[] b,string name)
            {
                int p=Find(b,name);Check(p>=0,"directory entry "+name);
                int n=(int)D(b,p+28),cl=BinaryPrimitives.ReadUInt16LittleEndian(b.AsSpan(p+26));
                byte[] result=new byte[n];
                for(int at=0;at<n;at+=512)
                {b.AsSpan(dir+(cl-2)*512,Math.Min(512,n-at)).CopyTo(result.AsSpan(at));cl=(int)(D(b,fat+cl*4)&0x0FFFFFFF);}
                return result;
            }
            Check(Content(updated,"NOTE    TXT").SequenceEqual("hello\nworxld"u8.ToArray()),"editor persisted exact case and LF");
            Check(Content(updated,"COPY    TXT").SequenceEqual("hello\nworxld"u8.ToArray()),"COPY persisted exact bytes");
            Check(updated.AsSpan(fat,513*512).SequenceEqual(updated.AsSpan(fat+513*512,513*512)),"editor FAT mirrors");

            var probe=Compile("""
                #include <ahn8_fs.h>
                uint8_t bytes[4096]; Ahn8FsEntry ent;
                int main(void)
                {
                    uint16_t i,r,n,seen=0;char name[8];
                    for(i=0;i<4096;i++)bytes[i]=(uint8_t)(i^0xA5);
                    if(ahn8_fs_create("ONE.BIN",bytes,512))return 1;
                    if(ahn8_fs_create("TWO.BIN",bytes,512))return 2;
                    if(ahn8_fs_remove("ONE.BIN"))return 3;
                    if(ahn8_fs_create("BIG.BIN",bytes,1537))return 4;
                    if(ahn8_fs_replace("BIG.BIN",bytes,4096))return 5;
                    if(ahn8_fs_replace("BIG.BIN",bytes,4097)!=AHN8_FS_LIMIT)return 6;
                    for(i=0;i<22;i++)
                    {
                        name[0]='F';name[1]=(char)(48+(i/10));name[2]=(char)(48+i%10);name[3]=0;
                        if(ahn8_fs_create(name,bytes,0))return 7;
                    }
                    if(ahn8_fs_rename("F21","LAST"))return 8;
                    if(ahn8_fs_remove("F20"))return 9;
                    if(ahn8_fs_mount()||ahn8_fs_root())return 10;
                    for(;;)
                    {
                        r=ahn8_fs_next(&ent);if(r==AHN8_FS_END)break;if(r)return 11;
                        seen++;
                    }
                    if(seen!=23)return 12;
                    if(ahn8_fs_root())return 13;
                    for(;;)
                    {
                        r=ahn8_fs_next(&ent);if(r)return 14;
                        if(ent.name[0]=='B')break;
                    }
                    if(ahn8_fs_open(&ent)||ahn8_fs_read(bytes,4096,&n)||n!=4096)return 15;
                    for(i=0;i<4096;i++)if(bytes[i]!=(uint8_t)(i^0xA5))return 16;
                    if(ahn8_fs_remove("TWO.BIN"))return 17;
                    return 0x1234;
                }
                ""","system-probe.c");
            byte[] baseDisk=Fat32BootDisk.Create(probe.Program.Image,[]);
            string multi=Save("multi.img",baseDisk);
            using(var c=new Computer(256))
            {
                Start(c,multi,true);Until(c,()=>c.Cpu.State.Mode!=CpuMode.Run,50_000_000);
                Check(c.Cpu.State.Mode==CpuMode.Halt&&c.Cpu.State.Pair(0)==0x1234,$"multi-cluster probe {c.Cpu.State.Pair(0):X4}");
            }
            byte[] after=File.ReadAllBytes(multi);
            Check(Content(after,"BIG     BIN").SequenceEqual(Enumerable.Range(0,4096).Select(i=>unchecked((byte)(i^0xA5)))),"4096-byte host readback");
            Check(Find(after,"LAST       ")>=0&&Find(after,"F20        ")<0,"root growth rename/delete");
            Check((D(after,fat+2*4)&0x0FFFFFFF)<0x0FFFFFF8,"root chain physically extended");
            Check(after.AsSpan(fat,513*512).SequenceEqual(after.AsSpan(fat+513*512,513*512)),"multi-sector FAT mirrors");
            Check(after.AsSpan(0,64*512).SequenceEqual(baseDisk.AsSpan(0,64*512)),"boot area unchanged");
            // Replacement I/O failure: publish old file then inject before first new data write.
            var failure=Compile("""
                #include <ahn8_fs.h>
                uint8_t bytes[1024];
                int main(void)
                {
                    if(ahn8_fs_create("KEEP.TXT",(const uint8_t*)"OLD",3))return 1;
                    (*(volatile uint8_t*)0x8000)=0x0E;
                    return ahn8_fs_replace("KEEP.TXT",bytes,1024);
                }
                ""","replace-failure.c");
            string fail=Save("failure.img",Fat32BootDisk.Create(failure.Program.Image,[]));
            using(var c=new Computer())
            {
                Start(c,fail,true);Until(c,()=>Read(c,0x8000)==0x0E);
                // After backup FSInfo read, the following write fails before publishing replacement.
                for(int i=0;;i++)
                {
                    if(i>=8_000_000)throw new Exception("replacement injection timeout");
                    var state=c.Storage.Inspect();
                    if(state.Command==2&&state.Lba==71&&!c.Storage.Busy){c.Storage.InjectNextError(StorageError.Io);break;}
                    if(c.Step().Kind==StepKind.Fault)throw new Exception("replace CPU fault");
                }
                Until(c,()=>c.Cpu.State.Mode!=CpuMode.Run);Check(c.Cpu.State.Pair(0)==7,"replace error propagated");
            }
            Check(Content(File.ReadAllBytes(fail),"KEEP    TXT").SequenceEqual("OLD"u8.ToArray()),"old file intact when replacement aborts before publication");
            Console.WriteLine("PASS  M8C.5 native editor: boot from shell, filename mailbox, keyboard edit, arrows, F2 save, reopen, exact persistent bytes, unsaved discard, shell COPY/history; 4096-byte COW replace, root growth, rename/delete, mirrored FAT, unchanged boot area, failure preserves old file");
        }
        finally{Directory.Delete(tmp,true);}
    }
}
