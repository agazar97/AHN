using Ahn8;
using Ahn8.Assembly;
using Ahn8.Compiler;

internal static class BiosSdkTests
{
    static void Check(bool ok,string detail){if(!ok)throw new Exception("BIOS: "+detail);}
    static byte Read(Computer c,int a)=>c.Bus.Peek((ushort)a);
    static string TextAt(Computer c,int x,int y,int n)=>new(Enumerable.Range(0,n).Select(i=>(char)c.Video.Vram[0xD600+y*128+(x+i)*2]).ToArray());
    static void Until(Computer c,Func<bool> done,int max=4_000_000)
    {
        for(int i=0;!done();i++)
        {
            if(i>=max)throw new Exception($"BIOS timeout PC={c.Cpu.State.PC:X4} phase={Read(c,0x8000)}");
            if(c.Step().Kind==StepKind.Fault)throw new Exception($"BIOS CPU fault {c.Cpu.State.PC:X4}");
        }
    }
    static void Halt(Computer c)
    {
        Until(c,()=>c.Cpu.State.Mode!=CpuMode.Run);
        Check(c.Cpu.State.Mode==CpuMode.Halt,$"guest halt {c.Cpu.State.Mode}");
    }
    static LinkedImage Compile(string s,OptimizationLevel optimize=OptimizationLevel.O1)=>RuntimeLibrary.Link(
        [CCompiler.CompileObject(s,optimize,"bios-test.c")],optimize,bootImage:true);

    public static void Run()
    {
        string examples=Path.Combine(AppContext.BaseDirectory,"examples");
        byte[] rom=File.ReadAllBytes(Path.Combine(examples,"boot-rom.bin"));
        var assembled=Assembler.Assemble(File.ReadAllText(Path.Combine(examples,"boot-rom.asm")));
        Check(rom.SequenceEqual(assembled.Image)&&rom.Length==4096,"ROM reproducibility");
        Check(rom.AsSpan(0xF80,8).SequenceEqual(new byte[]{65,56,66,73,1,3,16,3}),"BIOS descriptor");
        for(int i=0;i<16;i++)
        {
            int addr=0xF88+3*i;
            Check(assembled.Symbols["bios_entry_"+i]==addr&&Decoder.Decode(rom.AsSpan(addr,3)).Op==Opcode.JMP,"stable jump table "+i);
        }
        Check(BootDisk.Crc("123456789"u8)==0x29B1,"CRC standard check vector");
        void Reject(Action action,string message)
        {
            try{action();}catch(LinkError){return;}
            throw new Exception("BIOS failed to reject "+message);
        }
        Reject(()=>CCompiler.Compile("#include <ahn8.h>\nint main(){return ahn8_bios_version();}"),"standalone BIOS import");
        Reject(()=>Compile("char oversized[8177]; int main(){return oversized[0];}"),"boot BSS overlap");
        Reject(()=>BootDisk.Package(new byte[0x1000]),"empty payload");
        Reject(()=>BootDisk.Package(new byte[0x8001]),"oversized payload");
        byte[] badPrefix=new byte[0x1001];badPrefix[2]=1;
        Reject(()=>BootDisk.Package(badPrefix),"nonzero prefix");
        var max=BootDisk.Package(new byte[0x8000]);Check(max[517]==56,"packer upper bound");

        const string test="""
            #include <ahn8.h>
            static uint8_t sector[512];
            static uint8_t source[4]={1,2,3,4};
            static uint8_t result[4];
            uint16_t written;
            int main(void)
            {
                uint16_t b,old,i,t,status;
                (*(volatile uint8_t*)0x8000)=5;
                if(ahn8_bios_version()!=0x103)return 1;
                b=ahn8_bank_count();old=ahn8_bank_current();
                if((b!=128 && b!=256)||old!=0)return 2;
                if(ahn8_bank_select(b)!=AHN8_INVALID || ahn8_bank_current()!=old)return 3;
                if(ahn8_bank_select(b-1)!=0 || ahn8_bank_current()!=b-1)return 4;
                (*(volatile uint8_t*)0xE000)=0xAB;
                if(ahn8_bank_select(0)!=0 || (*(volatile uint8_t*)0xE000)==0xAB)return 5;
                if(ahn8_bank_select(b-1)!=0 || (*(volatile uint8_t*)0xE000)!=0xAB)return 6;
                ahn8_bank_select(0);
                if(ahn8_text_reset()!=0)return 7;
                if(ahn8_text_write(38,28,2,"abc")!=2)return 8;
                if(ahn8_text_write(0,29,1,"a~Z")!=3)return 9;
                if(ahn8_text_write(40,0,0,"X")!=AHN8_EMPTY||ahn8_text_write(0,30,0,"X")!=AHN8_EMPTY||ahn8_text_write(0,0,256,"X")!=AHN8_EMPTY)return 10;
                if(ahn8_pad(2)!=AHN8_EMPTY||ahn8_pad(0)!=0x140||ahn8_pad(1)!=0x80)return 11;
                if(ahn8_key()!=0||ahn8_key()!=0xE0||ahn8_key()!=0x75||ahn8_key()!=AHN8_EMPTY)return 12;
                t=ahn8_millis();if(ahn8_delay_ms(12)!=0||(uint16_t)(ahn8_millis()-t)<12||ahn8_delay_ms(32768)!=AHN8_INVALID)return 13;
                if(ahn8_wait_vblank()!=0)return 14;
                if(ahn8_sd_init()!=0||ahn8_sd_capacity(0)!=64||ahn8_sd_capacity(1)!=0||ahn8_sd_capacity(2)!=AHN8_EMPTY)return 15;
                if(ahn8_sd_read(1,0,sector)!=0||sector[0]!=65||sector[3]!=49)return 16;
                if(ahn8_sd_read(1,0,(uint8_t*)0x8000)!=AHN8_INVALID||ahn8_sd_read(1,0,(uint8_t*)0xBE01)!=AHN8_INVALID)return 17;
                sector[0]=0x5A;
                if(ahn8_sd_read(0,1,sector)!=AHN8_SD_RANGE||sector[0]!=0x5A)return 18;
                for(i=0;i<512;i++)sector[i]=(uint8_t)(i^0xA5);
                written=ahn8_sd_write(63,0,sector);
                if(written!=0&&written!=AHN8_SD_WRITE_PROTECTED)return 19;
                if(written==0)
                {
                    sector[0]=0;
                    if(ahn8_sd_read(63,0,sector)!=0)return 20;
                    for(i=0;i<512;i++)if(sector[i]!=(uint8_t)(i^0xA5))return 21;
                }
                if(ahn8_vram_write(0x9000,source,4)!=0||ahn8_vram_read(0x9000,result,4)!=0)return 22;
                for(i=0;i<4;i++)if(result[i]!=source[i])return 23;
                if(ahn8_vram_write(0xFFFE,source,4)!=AHN8_INVALID||ahn8_vram_read(0xFFFF,result,2)!=AHN8_INVALID)return 24;
                if(ahn8_vram_write(0xFFFF,source,1)!=0||ahn8_vram_write(0xFFFF,source,0)!=0)return 25;
                if(ahn8_palette_set(255,0xABC)!=0||ahn8_palette_set(256,0)!=AHN8_INVALID||ahn8_palette_set(0,0x1000)!=AHN8_INVALID)return 26;
                if(ahn8_tile_set(63,63,0xBEEF)!=0||ahn8_tile_set(64,0,0)!=AHN8_INVALID)return 27;
                if(ahn8_sprite_set(0,-2,160,0x0601,3)!=0||ahn8_sprite_set(64,0,0,0,0)!=AHN8_INVALID)return 28;
                if(ahn8_scroll(511,200)!=0||ahn8_scroll(512,0)!=AHN8_INVALID||ahn8_video_mode(7)!=0||ahn8_video_mode(8)!=AHN8_INVALID)return 29;
                ahn8_gpio_config(15,5);if(ahn8_gpio_read()!=0xA5)return 30;
                ahn8_gpio_write(9);if(ahn8_gpio_read()!=0xA9)return 31;
                if(ahn8_tone(8,0,0,0)!=AHN8_INVALID||ahn8_tone(0,0,128,255)!=AHN8_INVALID||ahn8_tone(0,0x58BF,2,80)!=0)return 32;
                ahn8_delay_ms(30);if(ahn8_note_off(0)!=0||ahn8_note_off(8)!=AHN8_INVALID||ahn8_audio_stop()!=0)return 33;
                return 0x1234;
            }
            """;
        string scratch=Directory.CreateTempSubdirectory("ahn8-bios-").FullName;
        try
        {
            string Save(string name,byte[] content){string p=Path.Combine(scratch,name);File.WriteAllBytes(p,content);return p;}
            void Start(Computer c,string disk,bool writable=false,byte[]? customRom=null)
            {c.LoadRom(customRom??rom);c.Storage.Mount(disk,writable);c.Step(new(Reset:true));}
            foreach(var optimize in Enum.GetValues<OptimizationLevel>())
            {
                LinkedImage linked=Compile(test,optimize);
                Check(linked.BootImage&&linked.Modules[0].BssAddress==0x8010&&linked.Map.Contains("SD boot application"),"explicit boot linker layout");
                Check(Assembler.Assemble(linked.AssemblyText).Image.SequenceEqual(linked.Program.Image),"boot target listing reproducible");
                byte[] disk=BootDisk.Package(linked.Program.Image);
                foreach(int banks in new[]{128,256})
                {
                    bool writable=banks==256;
                    string path=Save($"test-{optimize}-{banks}.img",disk);
                    using var c=new Computer(banks);
                    Start(c,path,writable);
                    int pcm=0;c.Audio.SampleProduced+=s=>{if(s.Left!=0||s.Right!=0)pcm++;};
                    Until(c,()=>Read(c,0x8000)==4);
                    c.Input.SetPadReport(0,0x140,true);c.Input.SetPadReport(1,0x80,true);
                    c.Input.InjectKeyboard([0,0xE0,0x75]);c.Gpio.SetExternalLevels(0xA0);
                    c.Bus.Write(0xF502,1);
                    Halt(c);
                    Check(c.Cpu.State.Pair(0)==0x1234,$"C API assertion {c.Cpu.State.Pair(0):X4} opt={optimize} banks={banks} PC={c.Cpu.State.PC:X4}");
                    Check(c.Cpu.State.Pair(3)==0xC000&&c.Cpu.State.SP==0xE000,"C ABI preserved frame and machine stack");
                    Check(Read(c,0x8003)==disk[517]&&Read(c,0x8004)==disk[524]&&Read(c,0x8005)==disk[525],"boot diagnostics survive startup");
                    Check(TextAt(c,38,28,2)=="AB"&&TextAt(c,0,29,3)=="A?Z"&&c.Video.Vram[0xD600+28*128+77]==4&&TextAt(c,40,28,1)==" ","text conversion, palette and clipping");
                    Check(c.Video.Vram[0xFFFF]==1&&c.Video.Vram[0x9003]==4&&c.Video.Palette[510]==0xBC&&c.Video.Palette[511]==0x0A,"VRAM and palette");
                    Check(c.Video.Vram[0xF5FE]==0xEF&&c.Video.Vram[0xF5FF]==0xBE&&c.Video.Vram[0xF600]==0xFE&&c.Video.Vram[0xF601]==0xFF&&c.Video.Vram[0xF606]==3,"tile and sprite attributes");
                    Check(c.Gpio.Inspect().Direction==15&&c.Gpio.Inspect().Output==9&&pcm>0&&c.Audio.Peek(0)==0,"GPIO, audible PCM and silence");
                    Check(c.Storage.Inspect().Control==1,"SD control restored");
                    byte[] current=File.ReadAllBytes(path);
                    Check(current.AsSpan(0,63*512).SequenceEqual(disk.AsSpan(0,63*512)),"unrelated disk sectors preserved");
                    Check(writable?current.AsSpan(63*512,512).SequenceEqual(Enumerable.Range(0,512).Select(i=>unchecked((byte)(i^0xA5))).ToArray()):current.SequenceEqual(disk),"writes honored only on writable media");
                }
            }

            // The same C image cannot call an incompatible BIOS. Guard runs before BSS init.
            byte[] guardRom=rom.ToArray();guardRom[0xF84]=2;
            var tiny=Compile("#include <ahn8.h>\nint main(){return ahn8_bios_version();}");
            string guardDisk=Save("guard.img",BootDisk.Package(tiny.Program.Image));
            using(var c=new Computer()){Start(c,guardDisk,customRom:guardRom);Halt(c);Check(c.Cpu.State.Pair(0)==0xE001,"reject BIOS major mismatch");}

            // SDK table/mask validation and mixed C/ASM CPU IRQ helpers.
            const string irqSdk="""
                #include <ahn8.h>
                static uint16_t handlers[8];
                int main(void) {
                    ahn8_irq_disable();
                    if(ahn8_irq_mask(256)!=AHN8_INVALID)return 1;
                    if(ahn8_irq_mask(2)!=0||ahn8_irq_get_mask()!=2)return 2;
                    if(ahn8_irq_install(handlers)!=AHN8_BUSY)return 3;
                    ahn8_irq_mask(0);
                    if(ahn8_irq_install((uint16_t*)0x9FF1)!=AHN8_INVALID)return 4;
                    handlers[3]=0xE000;
                    if(ahn8_irq_install(handlers)!=AHN8_INVALID)return 5;
                    handlers[3]=0;
                    if(ahn8_irq_install(handlers)!=0)return 6;
                    if(*(volatile uint16_t*)0x800E!=(uint16_t)handlers)return 7;
                    ahn8_irq_enable();
                    ahn8_irq_disable();
                    if(ahn8_irq_install((uint16_t*)0)!=0)return 8;
                    if(*(volatile uint16_t*)0x800E!=0)return 9;
                    return 0;
                }
                """;
            foreach(var level in new[]{OptimizationLevel.O0,OptimizationLevel.O3})
            {
                var irqImage=Compile(irqSdk,level);
                string irqDisk=Save("irq-sdk-"+level+".img",BootDisk.Package(irqImage.Program.Image));
                using var c=new Computer();Start(c,irqDisk);Halt(c);
                Check(c.Cpu.State.Pair(0)==0&&c.Pic.Mask==0&&c.Cpu.State.SP==0xE000&&c.Cpu.State.Pair(3)==0xC000,"IRQ SDK "+level);
            }

            // Run real timer1 callbacks through the documented mixed C/ASM sample.
            var exampleIrq=RuntimeLibrary.Link([
                CCompiler.CompileObject(File.ReadAllText(Path.Combine(examples,"irq-timer-sdk.c")),OptimizationLevel.O3,"irq-timer-sdk.c"),
                Assembler.AssembleObject(File.ReadAllText(Path.Combine(examples,"irq-timer-handler.asm")),"irq-timer-handler.asm")
            ],OptimizationLevel.O3,bootImage:true);
            string exampleIrqDisk=Save("irq-timer-sdk.img",BootDisk.Package(exampleIrq.Program.Image));
            using(var c=new Computer())
            {
                Start(c,exampleIrqDisk);Halt(c);
                Check(c.Cpu.State.Pair(0)==0xA5&&c.Pic.Mask==0&&!c.Timers.Inspect(1).Running,"mixed IRQ SDK timer1 sample");
            }

            // Host injects controller conditions after boot handoff but before guest API command.
            var errors=Compile("""
                #include <ahn8.h>
                uint8_t sector[512];
                int main(void){sector[0]=0x5A;(*(volatile uint8_t*)0x8000)=5;return ahn8_sd_read(1,0,sector);}
                """);
            string errDisk=Save("errors.img",BootDisk.Package(errors.Program.Image));
            foreach(int expected in new[]{1,2,6,7,0x80,0x83})
            {
                using var c=new Computer();Start(c,errDisk);Until(c,()=>Read(c,0x8000)==5);
                switch(expected)
                {
                    case 1:c.Storage.Eject();break;
                    case 2:c.Storage.Reset(false);break;
                    case 6:c.Storage.InjectNextError(StorageError.Timeout);break;
                    case 7:c.Storage.InjectNextError(StorageError.Io);break;
                    case 0x80:c.Storage.ConfigureLatency(10000,10000000,5000);break;
                    case 0x83:c.Storage.ConfigureLatency(10000,10000000,5000);c.Bus.Write(0xF500,2);break;
                }
                Halt(c);Check(c.Cpu.State.Pair(0)==expected&&Read(c,0x8010)==0x5A,"SD error "+expected+" no partial copy");
            }

            string demoSource=File.ReadAllText(Path.Combine(examples,"bios-dashboard.c"));
            var demo=RuntimeLibrary.Link([CCompiler.CompileObject(demoSource,"bios-dashboard.c")],bootImage:true);
            byte[] demoBin=File.ReadAllBytes(Path.Combine(examples,"bios-dashboard.bin"));
            byte[] demoDisk=File.ReadAllBytes(Path.Combine(examples,"ahn8-bios-demo.img"));
            Check(demo.Program.Image.SequenceEqual(demoBin)&&BootDisk.Package(demoBin).SequenceEqual(demoDisk),"reproducible C demo and boot media");
            using(var c=new Computer())
            {
                Start(c,Save("demo.img",demoDisk));int pcm=0;
                c.Audio.SampleProduced+=s=>{if(s.Left!=0||s.Right!=0)pcm++;};
                Until(c,()=>Read(c,0x8000)==6);
                ulong frames=c.Video.Frames+3;Until(c,()=>c.Video.Frames>=frames);
                Check(TextAt(c,3,27,20)=="C APPLICATION ONLINE"&&TextAt(c,3,9,25)=="BANK SELECT / READBACK OK"&&TextAt(c,3,11,19)=="SD READ / HEADER OK"&&pcm>0,"real C dashboard + music");
                string? dir=Environment.GetEnvironmentVariable("AHN8_BIOS_CAPTURE");
                if(dir!=null)
                {
                    Directory.CreateDirectory(dir);using var f=File.Create(Path.Combine(dir,"bios-dashboard.ppm"));
                    f.Write("P6\n320 240\n255\n"u8);
                    foreach(uint pixel in c.Video.Frame){f.WriteByte(unchecked((byte)(pixel>>16)));f.WriteByte(unchecked((byte)(pixel>>8)));f.WriteByte(unchecked((byte)pixel));}
                }
                int xpos=c.Video.Vram[0xF600]|c.Video.Vram[0xF601]<<8;
                c.Input.SetPadReport(0,0x180,true);
                frames=c.Video.Frames+8;Until(c,()=>c.Video.Frames>=frames);
                Check((c.Video.Vram[0xF600]|c.Video.Vram[0xF601]<<8)>xpos&&c.Gpio.Inspect().Output==1&&c.Audio.Peek(0)==1,"demo actual pad, sprite, audio, GPIO");
                c.Input.SetPadReport(0,0,true);frames=c.Video.Frames+3;Until(c,()=>c.Video.Frames>=frames);
                c.Input.SetPadReport(0,8,true);Until(c,()=>c.Cpu.State.PC==0x0208);
                c.Input.SetPadReport(0,0,true);Until(c,()=>Read(c,0x8000)==1);Until(c,()=>Read(c,0x8000)==6);
            }
            Console.WriteLine("PASS  M8C.2 BIOS: 16 stable ROM slots (15 original), all five C optimization levels and RAM profiles, boot BSS/ABI, all native BIOS/HAL services, clipping, input, timers, SD RO/RW/no-media/not-ready/range/IO/timeout/busy, APU PCM, GPIO, BIOS guard, actual interactive C SD boot and reboot");
        }
        finally{Directory.Delete(scratch,true);}
    }
}
