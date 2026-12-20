using Ahn8;
using Ahn8.Assembly;
using Ahn8.Compiler;
using System.Buffers.Binary;
using System.Security.Cryptography;

internal static class ShellTests
{
    static void Check(bool ok,string detail){if(!ok)throw new Exception("Shell: "+detail);}
    static byte Read(Computer c,int a)=>c.Bus.Peek((ushort)a);
    static string Row(Computer c,int y)=>new(Enumerable.Range(0,40).Select(i=>(char)c.Video.Vram[0xD600+y*128+i*2]).ToArray());
    static string Screen(Computer c)=>string.Join("\n",Enumerable.Range(0,30).Select(i=>Row(c,i)));
    static void Until(Computer c,Func<bool> done,int max=8_000_000)
    {
        for(int i=0;i<max;i++)
        {
            if(i%256==0&&done())return;
            if(c.Step().Kind==StepKind.Fault)throw new Exception($"Shell CPU fault PC={c.Cpu.State.PC:X4}");
        }
        throw new Exception($"Shell timeout PC={c.Cpu.State.PC:X4}\n{Screen(c)}");
    }
    static void Frames(Computer c,int n){ulong stop=c.Video.Frames+(uint)n;Until(c,()=>c.Video.Frames>=stop);}
    static void Tap(Computer c,ushort usage)
    {
        Check(c.Input.HostKey(usage,true),"key down");Check(c.Input.HostKey(usage,false),"key up");
        Until(c,()=>c.Input.Count==0);
    }
    static void Type(Computer c,string input)
    {
        foreach(char ch in input)
        {
            ushort u=ch switch{' '=>0x2C,'.'=>0x37,'/'=>0x38,'-'=>0x2D,'\n'=>0x28,'\b'=>0x2A,_ when ch>='a'&&ch<='z'=>(ushort)(4+ch-'a'),_ when ch>='1'&&ch<='9'=>(ushort)(0x1E+ch-'1'),'0'=>0x27,_=>throw new Exception("Unsupported test character "+ch)};
            Tap(c,u);
        }
    }
    static void Command(Computer c,string cmd,string output)
    {
        Type(c,cmd+"\n");
        Until(c,()=>Screen(c).Contains(output)&&Enumerable.Range(0,30).Any(y=>Row(c,y).StartsWith("A8: ")&&Row(c,y).TrimEnd()=="A8:"));
        Frames(c,2);
    }
    static void Capture(Computer c,string name)
    {
        string? dir=Environment.GetEnvironmentVariable("AHN8_SHELL_CAPTURE");if(dir==null)return;
        Directory.CreateDirectory(dir);using var f=File.Create(Path.Combine(dir,name+".ppm"));
        f.Write("P6\n320 240\n255\n"u8);foreach(uint p in c.Video.Frame){f.WriteByte(unchecked((byte)(p>>16)));f.WriteByte(unchecked((byte)(p>>8)));f.WriteByte(unchecked((byte)p));}
    }
    static LinkedImage Compile(string s,string file)=>RuntimeLibrary.Link([CCompiler.CompileObject(s,file)],bootImage:true);
    public static void Run()
    {
        string e=Path.Combine(AppContext.BaseDirectory,"examples");
        byte[] Bytes(string n)=>File.ReadAllBytes(Path.Combine(e,n));
        var rom=Bytes("boot-rom.bin");var shell=Bytes("system-shell.bin");var img=Bytes("ahn8-shell-demo.img");
        Check(RuntimeLibrary.Link([CCompiler.CompileObject(File.ReadAllText(Path.Combine(e,"system-shell.c")),OptimizationLevel.Os,"system-shell.c"),CCompiler.CompileObject(File.ReadAllText(Path.Combine(e,"system-fs.c")),OptimizationLevel.Os,"system-fs.c")],OptimizationLevel.Os,bootImage:true).Program.Image.SequenceEqual(shell),"reproducible shell");
        string[] names=["ASTER.A8X","COLORS.A8X","SYSTEM.A8X","EDITOR.A8X"];
        Check(Fat32BootDisk.Create(shell,names.Select(n=>new Fat32BootDisk.Entry(n,Bytes("apps/"+n)))).SequenceEqual(img),"reproducible SD");
        string tmp=Directory.CreateTempSubdirectory("ahn8-shell-").FullName;
        try
        {
            string Save(string name,byte[] b){string path=Path.Combine(tmp,name);File.WriteAllBytes(path,b);return path;}
            void Start(Computer c,string path,bool rw)
            {
                c.LoadRom(rom);c.Storage.Mount(path,rw);c.Step(new(Reset:true));c.Input.SetKeyboardConnected(true);
                Until(c,()=>Read(c,0x8000)==0x0C);Frames(c,2);
                Check(Screen(c).Contains("AHN-8 SYSTEM READY")&&Screen(c).Contains("FAT32 MOUNTED"),"native shell boot");
            }
            string rw=Save("rw.img",img);
            using(var c=new Computer())
            {
                Start(c,rw,true);
                Command(c,"help","WRITE FILE TEXT");
                Command(c,"dir","COLORS.A8X");
                Command(c,"write note.txt hello world","OK");
                Command(c,"type note.txt","hello world");
                Check(Enumerable.Range(0,30).Any(y=>Row(c,y).TrimEnd()=="hello world"),"TYPE actual contents");
                Command(c,"write note.txt duplicate","ALREADY EXISTS");
                Command(c,"ren note.txt keep.txt","OK");
                Command(c,"type note.txt","NOT FOUND");
                Command(c,"type keep.txt","hello world");
                Command(c,"write trash.txt remove me","OK");
                Command(c,"del trash.txt","OK");
                Command(c,"type trash.txt","NOT FOUND");
                Capture(c,"shell-session");
                Command(c,"cls","A8:");
                Command(c,"dir","KEEP.TXT");
                Capture(c,"shell");
            }
            byte[] written=File.ReadAllBytes(rw);
            int fat=Fat32BootDisk.FatStart*512,dir=Fat32BootDisk.DataStart*512;
            Check(written.AsSpan(fat,513*512).SequenceEqual(written.AsSpan(fat+513*512,513*512)),"FAT mirrors exact");
            Check(written.AsSpan(0,64*512).SequenceEqual(img.AsSpan(0,64*512)),"raw boot area intact");
            int entry=Enumerable.Range(0,16).Select(i=>dir+i*32).Single(p=>written.AsSpan(p,11).SequenceEqual("KEEP    TXT"u8));
            int cluster=BinaryPrimitives.ReadUInt16LittleEndian(written.AsSpan(entry+26));
            Check(BinaryPrimitives.ReadUInt32LittleEndian(written.AsSpan(entry+28))==11&&written.AsSpan(dir+(cluster-2)*512,11).SequenceEqual("hello world"u8),"host bytes persisted");
            Check(BinaryPrimitives.ReadUInt32LittleEndian(written.AsSpan(65*512+488))==uint.MaxValue&&BinaryPrimitives.ReadUInt32LittleEndian(written.AsSpan(71*512+488))==uint.MaxValue,"FSInfo unknown counts mirrored");
            using(var c=new Computer(256))
            {
                Start(c,rw,true);Command(c,"type keep.txt","hello world");
                // Actual key editing: make/break backspace and text.
                Type(c,"infz\bo\n");Until(c,()=>Screen(c).Contains("SD SECTORS"));
                Type(c,"run colors.a8x");Check(c.Input.HostKey(0x28,true)&&c.Input.HostKey(0x28,false),"run Enter");Until(c,()=>Read(c,0x8000)==0x0A);Frames(c,3);
                Check(Screen(c).Contains("C O L O R   L A B"),"native shell A8X handoff");
                c.Input.SetPadReport(0,8,true);Until(c,()=>Read(c,0x8000)==0x0C);c.Input.SetPadReport(0,0,true);
                Until(c,()=>Read(c,0x8000)==0x0C);c.Input.SetKeyboardConnected(true);Command(c,"type keep.txt","hello world");
            }
            string ro=Save("ro.img",img);
            using(var c=new Computer()){Start(c,ro,false);Command(c,"write no.txt nope","READ-ONLY DISK");}
            Check(File.ReadAllBytes(ro).SequenceEqual(img),"RO disk unchanged");
            // Direct native SDK operations, guest can create full sector, empty file,
            // reject oversized/missing/duplicate/malformed and remove small files.
            var probe=Compile("""
                #include <ahn8_fs.h>
                uint8_t bytes[512]; Ahn8FsEntry ent;
                int main(void)
                {
                    uint16_t i,r,n,seen=0;
                    for(i=0;i<512;i++)bytes[i]=(uint8_t)(i^0xA5);
                    if(ahn8_fs_create("BOUND.BIN",bytes,4097)!=AHN8_FS_LIMIT)return 1;
                    if(ahn8_fs_create("BOUND.BIN",bytes,512))return 2;
                    if(ahn8_fs_create("EMPTY",bytes,0))return 3;
                    if(ahn8_fs_create("bOuNd.Bin",bytes,1)!=AHN8_FS_EXISTS)return 4;
                    if(ahn8_fs_create("TOOLONGNAME.TXT",bytes,1)!=AHN8_FS_FORMAT)return 5;
                    if(ahn8_fs_remove("ASTER.A8X")!=AHN8_FS_WRITE_PROFILE)return 6;
                    if(ahn8_fs_remove("MISSING")!=AHN8_FS_NOT_FOUND)return 7;
                    if(ahn8_fs_rename("BOUND.BIN","EMPTY")!=AHN8_FS_EXISTS)return 8;
                    if(ahn8_fs_mount()||ahn8_fs_root())return 9;
                    for(;;)
                    {
                        r=ahn8_fs_next(&ent);if(r==AHN8_FS_END)break;if(r)return 10;
                        if(ent.name[0]=='B')
                        {
                            if(ahn8_fs_open(&ent)||ahn8_fs_read(bytes,512,&n)||n!=512)return 11;
                            for(i=0;i<512;i++)if(bytes[i]!=(uint8_t)(i^0xA5))return 12;
                            seen=1;break;
                        }
                    }
                    if(!seen||ahn8_fs_remove("BOUND.BIN")||ahn8_fs_remove("EMPTY"))return 13;
                    return 0x1234;
                }
                ""","write-probe.c");
            string probePath=Save("probe.img",Fat32BootDisk.Create(probe.Program.Image,[new("ASTER.A8X",Bytes("apps/ASTER.A8X"))]));
            using(var c=new Computer())
            {
                c.LoadRom(rom);c.Storage.Mount(probePath,true);c.Step(new(Reset:true));
                Until(c,()=>c.Cpu.State.Mode!=CpuMode.Run);
                Check(c.Cpu.State.Mode==CpuMode.Halt&&c.Cpu.State.Pair(0)==0x1234,$"SDK probe return {c.Cpu.State.Pair(0):X4}");
            }
            // Inject an I/O failure before publishing a directory entry.
            var failureProbe=Compile("""
                #include <ahn8_fs.h>
                int main(void){return ahn8_fs_create("FAULT.TXT",(const uint8_t *)"X",1);}
                ""","fault-probe.c");
            byte[] baseline=Fat32BootDisk.Create(failureProbe.Program.Image,[]);
            string fault=Save("fault.img",baseline);
            using(var c=new Computer())
            {
                c.LoadRom(rom);c.Storage.Mount(fault,true);c.Step(new(Reset:true));
                // After backup FSInfo read, the next command is its write.
                for(int i=0;;i++)
                {
                    if(i>=8_000_000)throw new Exception("fault injection timeout");
                    var state=c.Storage.Inspect();
                    if(state.Command==2&&state.Lba==71&&!c.Storage.Busy){c.Storage.InjectNextError(StorageError.Io);break;}
                    if(c.Step().Kind==StepKind.Fault)throw new Exception("fault probe CPU fault");
                }
                Until(c,()=>c.Cpu.State.Mode!=CpuMode.Run);
                Check(c.Cpu.State.Pair(0)==7,"write failure propagated");
            }
            byte[] faultBytes=File.ReadAllBytes(fault);
            Check(faultBytes.AsSpan(fat,1026*512).SequenceEqual(baseline.AsSpan(fat,1026*512))&&faultBytes.AsSpan(dir,512).SequenceEqual(baseline.AsSpan(dir,512)),"injected failure before FAT and directory publication");
            byte[] mismatch=baseline.ToArray();mismatch[fat+513*512+8]=0;
            string bad=Save("mismatch.img",mismatch);
            using(var c=new Computer())
            {
                c.LoadRom(rom);c.Storage.Mount(bad,true);c.Step(new(Reset:true));Until(c,()=>c.Cpu.State.Mode!=CpuMode.Run);
                Check(c.Cpu.State.Pair(0)==0x102,"mirror mismatch refused");
            }
            Check(File.ReadAllBytes(bad).SequenceEqual(mismatch),"no mutations on mirror mismatch");
            Console.WriteLine("PASS  M8C.4 native shell: real PS/2 make/break/edit, boot, help, directory, write/type/rename/delete, reset and persistent re-open, read-only refusal, raw boot unchanged, mirrored FAT and FSInfo, 512-byte/empty files, validation, injected I/O failure, FAT mirror mismatch, actual A8X launch/return");
        }
        finally{Directory.Delete(tmp,true);}
    }
}
