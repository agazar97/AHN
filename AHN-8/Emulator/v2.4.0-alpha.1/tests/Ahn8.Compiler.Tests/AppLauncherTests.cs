using Ahn8;
using Ahn8.Assembly;
using Ahn8.Compiler;
using System.Buffers.Binary;
using System.Security.Cryptography;

internal static class AppLauncherTests
{
    static void Check(bool ok,string detail){if(!ok)throw new Exception("Launcher: "+detail);}
    static byte Read(Computer c,int a)=>c.Bus.Peek((ushort)a);
    static string TextAt(Computer c,int x,int y,int n)=>new(Enumerable.Range(0,n).Select(i=>(char)c.Video.Vram[0xD600+y*128+(x+i)*2]).ToArray());
    static void Until(Computer c,Func<bool> done,int max=8_000_000)
    {
        for(int i=0;!done();i++)
        {
            if(i>=max)throw new Exception($"Launcher timeout PC={c.Cpu.State.PC:X4} phase={Read(c,0x8000):X2} text={TextAt(c,3,22,32)}");
            if(c.Step().Kind==StepKind.Fault)throw new Exception($"Launcher CPU fault {c.Cpu.State.PC:X4}");
        }
    }
    static void Frames(Computer c,int n){ulong target=c.Video.Frames+(uint)n;Until(c,()=>c.Video.Frames>=target);}
    static void Press(Computer c,ushort pad,int n=5){c.Input.SetPadReport(0,pad,true);Frames(c,n);c.Input.SetPadReport(0,0,true);Frames(c,5);}
    static LinkedImage Compile(string s,string file,bool app=false,bool optimize=true)=>RuntimeLibrary.Link(
        [CCompiler.CompileObject(s,file,optimize:optimize)],optimize:optimize,bootImage:true,appImage:app);

    public static void Run()
    {
        string examples=Path.Combine(AppContext.BaseDirectory,"examples");
        byte[] Bytes(string n)=>File.ReadAllBytes(Path.Combine(examples,n));
        string Source(string n)=>File.ReadAllText(Path.Combine(examples,n));
        byte[] rom=Bytes("boot-rom.bin");
        byte[] menu=Bytes("application-menu.bin");
        byte[] disk=Bytes("ahn8-apps-demo.img");
        string[] names=["ASTER.A8X","COLORS.A8X","SYSTEM.A8X"];
        string[] sources=["aster-trail-app.c","color-lab.c","bios-dashboard.c"];
        byte[][] apps=names.Select(n=>Bytes("apps/"+n)).ToArray();
        Check(Compile(Source("application-menu.c"),"application-menu.c").Program.Image.SequenceEqual(menu),"native menu reproducible");
        for(int i=0;i<apps.Length;i++)
        {
            ApplicationImage.Validate(apps[i]);
            Check(ApplicationImage.Package(Compile(Source(sources[i]),sources[i],app:true).Program.Image).SequenceEqual(apps[i]),"A8X reproducible "+names[i]);
        }
        Check(Fat32BootDisk.Create(menu,names.Select((n,i)=>new Fat32BootDisk.Entry(n,apps[i]))).SequenceEqual(disk),"FAT32 disk reproducible");
        int data=Fat32BootDisk.DataStart*512;
        uint D(byte[] b,int at)=>BinaryPrimitives.ReadUInt32LittleEndian(b.AsSpan(at));
        ushort W(byte[] b,int at)=>BinaryPrimitives.ReadUInt16LittleEndian(b.AsSpan(at));
        void SetD(byte[] b,int at,uint val)=>BinaryPrimitives.WriteUInt32LittleEndian(b.AsSpan(at),val);
        void SetW(byte[] b,int at,ushort val)=>BinaryPrimitives.WriteUInt16LittleEndian(b.AsSpan(at),val);
        void Fat(byte[] b,int cluster,uint value)
        {SetD(b,Fat32BootDisk.FatStart*512+cluster*4,value);SetD(b,(Fat32BootDisk.FatStart+Fat32BootDisk.FatSectors)*512+cluster*4,value);}
        int First(byte[] b,int ent)=>W(b,ent+26)|(W(b,ent+20)<<16);
        int At(int cl)=>data+(cl-2)*512;
        Check(D(disk,454)==64&&W(disk,510)==0xAA55&&W(disk,64*512+11)==512&&D(disk,64*512+36)==513,"MBR and FAT32 BPB");
        Check(disk.AsSpan(Fat32BootDisk.FatStart*512,Fat32BootDisk.FatSectors*512).SequenceEqual(disk.AsSpan((Fat32BootDisk.FatStart+Fat32BootDisk.FatSectors)*512,Fat32BootDisk.FatSectors*512)),"two FATs identical");
        int first=First(disk,data+32);Check(D(disk,Fat32BootDisk.FatStart*512+first*4)==first-1,"fragmented file follows descending links");
        void Reject(Action a){try{a();}catch(LinkError){return;}throw new Exception("Launcher host packer accepted invalid file");}
        Reject(()=>ApplicationImage.Package(new byte[0x8001]));
        Reject(()=>ApplicationImage.Validate(apps[0][..^1]));
        Reject(()=>Fat32BootDisk.Create(menu,[new("TOOLONGNAME.A8X",apps[0])]));
        Reject(()=>Fat32BootDisk.Create(menu,[new("ONE.A8X",apps[0]),new("one.a8x",apps[1])]));

        string scratch=Directory.CreateTempSubdirectory("ahn8-apps-").FullName;
        try
        {
            string Save(string name,byte[] content){string p=Path.Combine(scratch,name);File.WriteAllBytes(p,content);return p;}
            void Start(Computer c,string path)
            {c.LoadRom(rom);c.Storage.Mount(path);c.Step(new(Reset:true));}
            void Menu(Computer c)
            {
                Until(c,()=>Read(c,0x8000)==9);Frames(c,3);
                Check(TextAt(c,5,9,9)=="ASTER.A8X"&&TextAt(c,5,10,10)=="COLORS.A8X"&&TextAt(c,5,11,10)=="SYSTEM.A8X","guest enumerated real FAT directory");
            }
            void Load(Computer c,int index)
            {
                for(int i=0;i<index;i++)Press(c,0x20);
                c.Input.SetPadReport(0,0x100,true);
                Until(c,()=>Read(c,0x8000)==8);
                Check(c.Bus.FixedRam.Slice(0x1000,apps[index].Length-16).SequenceEqual(apps[index].AsSpan(16)),"actual program RAM payload "+names[index]);
                Check(c.Bus.Bank==0&&c.Bus.ProgramRam&&c.Bus.Rom[..4096].SequenceEqual(rom),"bank 0, fixed ROM preserved");
                c.Input.SetPadReport(0,0,true);Frames(c,5);
            }
            void Capture(Computer c,string name)
            {
                string? dir=Environment.GetEnvironmentVariable("AHN8_APPS_CAPTURE");if(dir==null)return;
                Directory.CreateDirectory(dir);using var f=File.Create(Path.Combine(dir,name+".ppm"));
                f.Write("P6\n320 240\n255\n"u8);
                foreach(uint p in c.Video.Frame){f.WriteByte(unchecked((byte)(p>>16)));f.WriteByte(unchecked((byte)(p>>8)));f.WriteByte(unchecked((byte)p));}
            }
            string good=Save("good.img",disk);
            string hash=Convert.ToHexString(SHA256.HashData(disk));
            foreach(int banks in new[]{128,256})
            {
                using var c=new Computer(banks);Start(c,good);Menu(c);
                if(banks==128)Capture(c,"launcher");
                Load(c,1);Until(c,()=>Read(c,0x8000)==0x0A);Frames(c,2);
                Check(TextAt(c,3,2,17)=="C O L O R   L A B","Color Lab real guest");
                int pcm=0;c.Audio.SampleProduced+=s=>{if(s.Left!=0||s.Right!=0)pcm++;};
                Press(c,0x100,10);Check(pcm>0,"Color Lab tone");
                if(banks==128)Capture(c,"colors");
                c.Input.SetPadReport(0,8,true);Until(c,()=>c.Cpu.State.PC==0x0208);c.Input.SetPadReport(0,0,true);Menu(c);
                Load(c,0);
                var game=Compile(Source("aster-trail-app.c"),"aster-trail-app.c",app:true);
                int StateAddress=game.Modules[0].Symbols["c_7374617465"];
                int TickAddress=game.Modules[0].Symbols["c_7469636B"];
                int PxAddress=game.Modules[0].Symbols["c_7078"];
                for(int frame=0;frame<180&&Read(c,TickAddress)<3;frame++)Frames(c,1);
                Check(Read(c,StateAddress)==0&&Read(c,TickAddress)>=3,"Aster Trail title loaded");
                c.Input.SetPadReport(0,8,true);
                for(int frame=0;frame<180&&(Read(c,StateAddress)!=1||c.Video.ActiveControl!=5);frame++)Frames(c,1);
                c.Input.SetPadReport(0,0,true);Frames(c,3);
                Check(Read(c,StateAddress)==1&&c.Video.Frame.ToArray().Distinct().Count()>5,"Aster Trail real gameplay output");
                int oldX=Read(c,PxAddress)|(Read(c,PxAddress+1)<<8);
                Press(c,0x80,5);Check((Read(c,PxAddress)|(Read(c,PxAddress+1)<<8))>oldX,"Aster Trail playable from launcher");
                if(banks==128)Capture(c,"aster");
                c.Input.SetPadReport(0,4,true);Until(c,()=>c.Cpu.State.PC==0x0208);c.Input.SetPadReport(0,0,true);Menu(c);
                Load(c,2);Until(c,()=>Read(c,0x8000)==6);Frames(c,2);
                Check(TextAt(c,3,27,20)=="C APPLICATION ONLINE","BIOS dashboard launched from file");
                c.Input.SetPadReport(0,8,true);Until(c,()=>c.Cpu.State.PC==0x0208);c.Input.SetPadReport(0,0,true);Menu(c);
            }
            Check(Convert.ToHexString(SHA256.HashData(File.ReadAllBytes(good)))==hash,"all launcher operations read-only");

            // Bad BPB/partition: native menu displays error, does not call any payload.
            foreach(int at in new[]{450,64*512+11,64*512+13,64*512+36})
            {
                byte[] bad=disk.ToArray();bad[at]^=0x40;
                using var c=new Computer();Start(c,Save("format"+at+".img",bad));Until(c,()=>Read(c,0x8000)==9);
                Check(TextAt(c,3,22,5)=="ERROR"&&TextAt(c,10,22,4)=="0101","reject corrupted format "+at);
            }
            foreach(string kind in new[]{"header","crc","short","cycle","bad"})
            {
                byte[] bad=disk.ToArray();
                int cl=First(bad,data+32),pos=At(cl);
                string expected;
                if(kind=="header"){bad[pos]=0;expected="0105";}
                else if(kind=="crc"){bad[pos+20]^=1;expected="0106";}
                else if(kind=="short"){Fat(bad,cl,0x0FFFFFFF);expected="0102";}
                else if(kind=="cycle"){Fat(bad,cl,(uint)cl);expected="0102";}
                else{Fat(bad,cl,0x0FFFFFF7);expected="0102";}
                using var c=new Computer();Start(c,Save(kind+".img",bad));Menu(c);
                c.Input.SetPadReport(0,0x100,true);
                Until(c,()=>TextAt(c,3,22,5)=="ERROR"&&TextAt(c,10,22,4)==expected);
                Check(Read(c,0x8000)==9&&c.Bus.FixedRam.Slice(0x1000,menu.Length-0x1000).SequenceEqual(menu.AsSpan(0x1000)),"corrupt executable does not overwrite menu "+kind);
            }

            // 32-bit cluster/LBA, directory navigation, raw file reads, empty file, and bounds.
            var probe=Compile("""
                #include <ahn8_fs.h>
                Ahn8FsEntry ent;
                uint8_t bytes[4];
                int main(void)
                {
                    uint16_t n;
                    if(ahn8_fs_mount()||ahn8_fs_root()||ahn8_fs_next(&ent))return 1;
                    if(ent.name[0]!='S'||!(ent.attributes&0x10)||ahn8_fs_enter(&ent))return 2;
                    if(ahn8_fs_next(&ent)||ent.name[0]!='D'||ent.cluster_high!=1||ahn8_fs_open(&ent))return 3;
                    if(ahn8_fs_read(bytes,2,&n)||n!=2||bytes[0]!=0xAB||bytes[1]!=0xCD)return 4;
                    if(ahn8_fs_read(bytes,4,&n)||n!=1||bytes[0]!=0xEF||ahn8_fs_read(bytes,1,&n)!=AHN8_FS_END)return 5;
                    ahn8_fs_close();if(ahn8_fs_read(bytes,1,&n)!=AHN8_FS_STATE)return 6;
                    return 0x1234;
                }
                ""","fs-probe.c",optimize:false);
            byte[] special=Fat32BootDisk.Create(probe.Program.Image,[]);
            void DirEntry(byte[] b,int pos,string shortName,byte attr,int cl,int size)
            {
                System.Text.Encoding.ASCII.GetBytes(shortName).CopyTo(b,pos);b[pos+11]=attr;
                SetW(b,pos+20,(ushort)(cl>>16));SetW(b,pos+26,unchecked((ushort)cl));SetD(b,pos+28,(uint)size);
            }
            DirEntry(special,data+32,"SUBDIR     ",0x10,3,0);Fat(special,3,0x0FFFFFFF);
            DirEntry(special,At(3),"DATA    TXT",0x20,65537,3);Fat(special,65537,0x0FFFFFFF);
            special[At(65537)]=0xAB;special[At(65537)+1]=0xCD;special[At(65537)+2]=0xEF;
            using(var c=new Computer()){Start(c,Save("high-lba.img",special));Until(c,()=>c.Cpu.State.Mode!=CpuMode.Run);Check(c.Cpu.State.Mode==CpuMode.Halt&&c.Cpu.State.Pair(0)==0x1234,$"high 32-bit LBA/subdir probe return {c.Cpu.State.Pair(0):X4}");}
            // Independently exercise resident CRC mismatch on overwritten program RAM.
            var badLaunch=Compile("#include <ahn8.h>\nint main(){ahn8_bank_select(0);(*(volatile uint8_t*)0xE000)=0xAB;return ahn8_launch_staged(1,0);}","bad-launch.c");
            using(var c=new Computer()){Start(c,Save("bad-launch.img",BootDisk.Package(badLaunch.Program.Image)));Until(c,()=>Read(c,0x8000)==0xE0&&!c.Bus.ProgramRam);Check(!c.Bus.ProgramRam&&Read(c,0x8001)==5&&c.Cpu.State.PC<0x1000,"resident copy CRC recovery");}
            // Full 28 KiB executable, every bank boundary, exact final address.
            byte[] raw=new byte[0x8000];byte[] begin=Assembler.Assemble(".org 0x1000\nLDI R0,0x0B\nST [0x8000],R0\nloop: JR loop\n").Image;
            begin.CopyTo(raw,0);
            for(int i=begin.Length;i<raw.Length;i++)raw[i]=unchecked((byte)(i*13+1));
            byte[] maxApp=ApplicationImage.Package(raw);
            using(var c=new Computer())
            {
                Start(c,Save("max.img",Fat32BootDisk.Create(menu,[new("MAX.A8X",maxApp)])));
                Until(c,()=>Read(c,0x8000)==9);c.Input.SetPadReport(0,0x100,true);
                Until(c,()=>Read(c,0x8000)==0x0B,16_000_000);
                Check(c.Bus.FixedRam.Slice(0x1000,0x7000).SequenceEqual(raw.AsSpan(0x1000)),"28 KiB executable exact bank boundary");
            }
            Console.WriteLine("PASS  M8C.3 native FAT32/A8X: reproducible disk, fragmented FAT chains, both bank profiles, three programs including Aster Trail, menu return, read-only media, corrupted BPB/header/CRC/chains, 32-bit LBA and subdir, resident CRC recovery, full 28 KiB executable");
        }
        finally{Directory.Delete(scratch,true);}
    }
}
