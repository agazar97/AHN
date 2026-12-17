using Ahn8;
using Ahn8.Assembly;

internal static partial class Tests
{
    private static void CompleteSystemIntegration()
    {
        string temporary=Path.Combine(Path.GetTempPath(),"ahn8-integrated-"+Guid.NewGuid().ToString("N")+".img");
        try
        {
            byte[] image=new byte[2048];image[1024]=0xB6;File.WriteAllBytes(temporary,image);
            byte[] rom=Assembler.Assemble(File.ReadAllText(Path.Combine(AppContext.BaseDirectory,"system-integration.asm"))).Image;
            foreach(int banks in new[]{128,256})
            {
                using var c=new Computer(banks);c.Storage.Mount(temporary);c.LoadRom(rom);c.Step(new(Reset:true));
                var b=c.Bus;uint nonzero=0;c.Audio.SampleProduced+=s=>{if(s.Left!=0||s.Right!=0)nonzero++;};
                for(int i=0;i<10000&&b.Peek(0x801F)!=0xA5;i++)c.Step();
                Check(b.Peek(0x801F)==0xA5,"all-device guest initialized");
                c.Input.InjectKeyboard([0x1C]);c.Input.SetPadReport(0,0x180,true);c.Gpio.SetExternalPin(2,true);
                byte[] debug=new byte[65536];var access=b.LastAccess;b.CopyDebugMap(debug);
                Check(c.Input.Count==1&&debug[0xF400]==0x1C&&b.LastAccess==access,"whole-system debugger peek preserves FIFO and last bus transaction");
                int entries=0;bool simultaneous=false;
                for(int i=0;i<500000;i++)
                {
                    if(c.Pic.Raw==0xFF)simultaneous=true;
                    var result=c.Step();
                    Check(result.Kind!=StepKind.Fault,"integrated ROM executes legal opcodes");
                    if(result.Kind==StepKind.IrqEntry)entries++;
                    if(c.Cpu.State.Mode==CpuMode.Halt&&!c.CanWakeFromHalt)break;
                }
                Check(simultaneous&&entries==8&&b.Peek(0x800F)==8,"all eight overlapping interrupt sources serviced");
                for(int i=0;i<8;i++)Check(b.Peek((ushort)(0x8000+i))==i,"real IRQ priority "+i);
                Check(b.Peek(0x8010)==0x1C&&b.Peek(0x8011)==0xB6&&b.Peek(0x8012)==4&&b.Peek(0x8013)==0x80&&b.Peek(0x8014)==1,"guest input, disk, GPIO and pad results");
                Check(b.Peek(0x8015)==(banks==128?255:0x5A)&&b.Peek(0x8016)==0xA5,"both memory profiles");
                // The first complete rendered frame starts after initialization.
                ulong nextFrame=c.Video.Frames+1;while(c.Video.Frames<nextFrame)c.Clock.AdvanceIdle(400);
                Check(c.Video.Frame[0]==0xFFFF0000&&c.Video.Frame[1]==0xFFFF0000&&nonzero>0,"guest rendered pixels and audible PCM while servicing IRQ");
                Check(c.Cpu.State.Mode==CpuMode.Halt&&c.Cpu.State.SP==0xE000&&c.Pic.Active==0&&c.Input.Count==0&&c.Gpio.Inspect().Pending==0,"clean HALT, balanced stack, source acknowledgement");
                Check(c.Storage.Inspect().Capacity==4&&c.Storage.InspectBuffer()[0]==0xB6,"read from sector 2");
                c.Step(new(Reset:true));Check(c.Pic.Raw==0&&c.Pic.Mask==0&&c.Gpio.Inspect().Direction==0&&c.Storage.Inspect().Status==0&&c.Storage.Inspect().Image!=null&&c.Video.Vram[0]==17&&b.Peek(0x8011)==0xB6,"integrated warm reset retains RAM/VRAM/disk, resets device state");
                c.LoadRom(rom);Check(c.Video.Vram[0]==0&&b.Peek(0x8011)==0&&b.Expansion[^1]==0,"cold boot zero backing");
                Console.WriteLine($"PASS  full-system guest {banks} banks: simultaneous IRQ0–7 ordered, actual CPU memory/VDP/APU/input/SD/GPIO, {nonzero} nonzero PCM samples, warm/cold reset");
            }
        }
        finally{File.Delete(temporary);}
    }
}
