using Ahn8;
using Ahn8.Assembly;
using System.Buffers.Binary;
using System.Security.Cryptography;

internal static partial class Tests
{
    private static void BootFirmwareTests()
    {
        string examples=Path.Combine(AppContext.BaseDirectory,"examples");
        var rom=Assembler.Assemble(File.ReadAllText(Path.Combine(examples,"boot-rom.asm")));
        var stage=Assembler.Assemble(File.ReadAllText(Path.Combine(examples,"boot-stage2.asm")));
        byte[] disk=File.ReadAllBytes(Path.Combine(examples,"ahn8-boot-demo.img"));
        string scratch=Directory.CreateTempSubdirectory("ahn8-boot-tests-").FullName;
        Check(rom.Image.Length==0x1000&&rom.Image.SequenceEqual(File.ReadAllBytes(Path.Combine(examples,"boot-rom.bin"))),"resident ROM exactly 4 KiB and reproducible");
        Check(stage.Image.SequenceEqual(File.ReadAllBytes(Path.Combine(examples,"boot-stage2.bin")))&&stage.Symbols["stage2_entry"]==0x1000,"stage2 official assembler artifact");
        Check(disk.AsSpan(1024,stage.Image.Length-0x1000).SequenceEqual(stage.Image.AsSpan(0x1000)),"disk contains actual stage2");
        ushort Crc(ReadOnlySpan<byte> b)
        {
            int crc=0xFFFF;
            foreach(byte v in b){crc^=v<<8;for(int j=0;j<8;j++)crc=((crc<<1)^((crc&0x8000)!=0?0x1021:0))&0xFFFF;}
            return (ushort)crc;
        }
        byte Read(Computer c,int a)=>c.Bus.Peek((ushort)a);
        ushort Word(Computer c,int a)=>(ushort)(Read(c,a)|(Read(c,a+1)<<8));
        string FileImage(string name,byte[] bytes){string p=Path.Combine(scratch,name+".img");File.WriteAllBytes(p,bytes);return p;}
        void Until(Computer c,Func<bool> done,int max=3_500_000)
        {
            for(int i=0;!done();i++)
            {
                if(i>=max)throw new Exception($"Boot timeout phase={Read(c,0x8000):X2} PC={c.Cpu.State.PC:X4}");
                var step=c.Step();
                if(step.Kind==StepKind.Fault||c.Cpu.State.Mode!=CpuMode.Run)throw new Exception($"Boot guest fault {c.Cpu.State.PC:X4}");
            }
        }
        void Frame(Computer c)
        {
            ulong target=c.Video.Frames+2;Until(c,()=>c.Video.Frames>=target,100000);
        }
        void Capture(Computer c,string name)
        {
            string? dir=Environment.GetEnvironmentVariable("AHN8_BOOT_CAPTURE");
            if(dir==null)return;
            Directory.CreateDirectory(dir);
            using var f=File.Create(Path.Combine(dir,name+".ppm"));
            f.Write(System.Text.Encoding.ASCII.GetBytes("P6\n320 240\n255\n"));
            byte[] data=new byte[320*240*3];int i=0;
            foreach(uint pixel in c.Video.Frame){data[i++]=unchecked((byte)(pixel>>16));data[i++]=unchecked((byte)(pixel>>8));data[i++]=unchecked((byte)pixel);}
            f.Write(data);
        }
        string TextAt(Computer c,int at,int len)
        {
            char[] chars=new char[len];for(int i=0;i<len;i++)chars[i]=(char)c.Video.Vram[at+i*2];return new(chars);
        }
        void Success(Computer c,byte[] payload,string label)
        {
            Until(c,()=>Read(c,0x8000)==6);
            Check(c.Bus.ProgramRam&&c.Cpu.State.PC is >=0x1000 and <0x8000&&c.Cpu.State.SP==0xE000,"actual RAM handoff "+label);
            Check(c.Bus.FixedRam.Slice(0x1000,payload.Length).SequenceEqual(payload),"complete guest RAM copy "+label);
            Check(Word(c,0x8004)==Crc(payload)&&Word(c,0x8006)==Crc(payload)&&Word(c,0x8008)==0x1000+payload.Length,"readback CRC and exact bounds "+label);
            Check(c.Bus.Rom[..0x1000].SequenceEqual(rom.Image)&&c.Bus.Rom[0x1000]==0&&c.Pic.Mask==0,"ROM untouched, DI + PIC masked "+label);
            Frame(c);Check(TextAt(c,0xDE86,c.Bus.BankCount==128?21:19)==(c.Bus.BankCount==128?"EXPANSION RAM 512 KIB":"EXPANSION RAM 1 MIB"),"guest memory capacity");
            Check(TextAt(c,0xDB86,15)=="BOOT SUCCESSFUL"&&TextAt(c,0xDF86,13)=="SYSTEM ONLINE"&&c.Video.Frame.ToArray().Distinct().Count()>=3,"stage2 guest VDP UI "+label);
        }
        void Recovery(Computer c,byte error,byte detail)
        {
            Until(c,()=>Read(c,0x8000)==0xE0&&c.Cpu.State.PC==(ushort)rom.Symbols["wait_start"]);
            Check(Read(c,0x8001)==error&&Read(c,0x8002)==detail&&!c.Bus.ProgramRam&&c.Cpu.State.PC<0x1000,"recovery error "+error+"/"+detail);
            Check(TextAt(c,0xDF06,13)=="RECOVERY MODE","recovery guest screen");
            Frame(c);
        }
        void Start(Computer c,string? path)
        {
            c.LoadRom(rom.Image);
            if(path!=null)c.Storage.Mount(path);
            c.Step(new(Reset:true));
        }
        try
        {
            string good=FileImage("valid",disk);
            string hash=Convert.ToHexString(SHA256.HashData(disk));
            foreach(int banks in new[]{128,256})
            {
                using var c=new Computer(banks);
                Start(c,good);
                Success(c,disk.AsSpan(1024,1024).ToArray(),banks+" banks");
                Check(c.Storage.Inspect().Lba==58&&!c.Storage.Inspect().Writable,"payload and optional font header read, read-only media");
                if(banks==128)Capture(c,"boot-success");
                // Real stage2 Start button, release, and reload via fixed ROM.
                c.Input.SetPadReport(0,8,true);
                Until(c,()=>c.Cpu.State.PC==0x0208);
                c.Input.SetPadReport(0,0,true);
                Until(c,()=>Read(c,0x8000)==1);
                Success(c,disk.AsSpan(1024,1024).ToArray(),"software reboot");
                c.Step(new(Reset:true));
                Until(c,()=>Read(c,0x8000)==1);
                Success(c,disk.AsSpan(1024,1024).ToArray(),"hardware reset");
            }
            Check(Convert.ToHexString(SHA256.HashData(File.ReadAllBytes(good)))==hash,"boot never writes disk");

            // No media: remain in ROM, then mount read-only and retry via real pad.
            using(var c=new Computer())
            {
                Start(c,null);Recovery(c,1,(byte)StorageError.NoMedia);Capture(c,"boot-recovery");
                c.Storage.Mount(good);c.Input.SetPadReport(0,8,true);
                Until(c,()=>c.Cpu.State.PC==0x0208);
                c.Input.SetPadReport(0,0,true);Until(c,()=>Read(c,0x8000)==1);
                Success(c,disk.AsSpan(1024,1024).ToArray(),"media retry");
            }
            // Header bounds, version, load/entry and reserved flag rejection.
            foreach(var bad in new (int Offset,byte Value)[]{(0,0),(4,2),(5,0),(5,57),(6,1),(8,1),(10,1),(11,5),(14,1)})
            {
                byte[] malformed=disk.ToArray();malformed[512+bad.Offset]=bad.Value;
                using var c=new Computer();
                Start(c,FileImage("bad-"+bad.Offset+"-"+bad.Value,malformed));Recovery(c,3,0);
                Check(c.Bus.FixedRam[0x1000]==0,"invalid header never writes program RAM");
            }
            byte[] broken=disk.ToArray();broken[1024+100]^=1;
            using(var c=new Computer()){Start(c,FileImage("corrupt",broken));Recovery(c,5,0);Check(Word(c,0x8004)!=Word(c,0x8006),"corrupt payload CRC rejection");}
            using(var c=new Computer()){Start(c,FileImage("short",disk[..1536]));Recovery(c,4,(byte)StorageError.Range);}
            using(var c=new Computer()){Start(c,FileImage("header-absent",disk[..512]));Recovery(c,2,(byte)StorageError.Range);}
            using(var c=new Computer()){Start(c,good);c.Storage.InjectNextError(StorageError.Timeout);Recovery(c,1,(byte)StorageError.Timeout);}
            using(var c=new Computer()){Start(c,good);c.Storage.ConfigureLatency(10_000_000,1000,5000);Recovery(c,1,0x80);Check(c.Storage.Busy,"software timeout bounded while device busy");}
            using(var c=new Computer())
            {
                Start(c,good);Until(c,()=>Read(c,0x8000)==2);
                c.Storage.InjectNextError(StorageError.Io);Recovery(c,2,(byte)StorageError.Io);
            }
            using(var c=new Computer())
            {
                Start(c,good);Until(c,()=>Read(c,0x8000)==3);
                c.Storage.InjectNextError(StorageError.Io);Recovery(c,4,(byte)StorageError.Io);
            }
            // Maximum approved payload ends exactly at 8000, not fixed RAM.
            byte[] max=disk.ToArray();
            max[517]=56;BinaryPrimitives.WriteUInt16LittleEndian(max.AsSpan(522,2),0x7000);
            for(int i=2048;i<1024+0x7000;i++)max[i]=unchecked((byte)(i*17+3));
            BinaryPrimitives.WriteUInt16LittleEndian(max.AsSpan(524,2),Crc(max.AsSpan(1024,0x7000)));
            using(var c=new Computer())
            {
                Start(c,FileImage("max",max));
                Success(c,max.AsSpan(1024,0x7000).ToArray(),"maximum 56 sectors");
                Check(Read(c,0x8000)==6&&c.Storage.Inspect().Lba==58,"max payload boundary followed by optional font header");
            }
            Console.WriteLine("PASS  M8C.1 Boot ROM: official artifacts, real SD->RAM execution on 128/256 banks, stage2 VDP, soft reboot and hardware reset, read-only disk, missing media/retry, 9 bad headers, CRC, short disk, injected faults, bounded timeout, 56-sector boundary");
        }
        finally{Directory.Delete(scratch,true);}
    }
}
