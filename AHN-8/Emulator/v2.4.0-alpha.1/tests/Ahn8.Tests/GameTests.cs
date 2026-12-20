using Ahn8;
using Ahn8.Assembly;

internal static partial class Tests
{
    private static void IonSentinelTest()
    {
        string path=Path.Combine(AppContext.BaseDirectory,"examples","ion-sentinel.asm");
        byte[] image=Assembler.Assemble(File.ReadAllText(path)).Image;
        Check(image.SequenceEqual(File.ReadAllBytes(Path.ChangeExtension(path,".bin"))),"Ion Sentinel preassembled image matches official assembler");
        using var c=new Computer();
        c.LoadRom(image);
        uint audible=0;c.Audio.SampleProduced+=s=>{if(s.Left!=0||s.Right!=0)audible++;};
        c.Step(new(Reset:true));
        byte Ram(int a)=>c.Bus.Peek((ushort)a);
        // Follow VBlank, not host wall time; send input through the real 250 Hz pad sampler.
        void Frame(ushort pad)
        {
            c.Input.SetPadReport(0,pad,true);
            ulong target=c.Video.Frames+1;
            for(int i=0;c.Video.Frames<target;i++)
            {
                Check(i<100000,"Ion Sentinel frame timeout");
                var step=c.Step();
                Check(step.Kind!=StepKind.Fault,"Ion Sentinel illegal guest opcode");
            }
        }
        for(int i=0;i<15;i++)Frame(0);
        Check(Ram(0x8001)==0&&c.Video.Frames>=15&&audible>0,"title and FM music");
        for(int i=0;i<4;i++)Frame(8);
        Check(Ram(0x8001)==1,"start from real pad report");
        int x=Ram(0x8002);for(int i=0;i<5;i++)Frame(0x40);
        Check(Ram(0x8002)<x,"keyboard/Pad Left movement");
        for(int f=0;f<400;f++)
        {
            int target=112,best=-1;
            for(int e=0;e<5;e++)
            {
                int a=0x8018+e*3;
                if(Ram(a)!=0&&Ram(a+2)>best){best=Ram(a+2);target=Ram(a+1)+2;}
            }
            x=Ram(0x8002);
            Frame((ushort)(1|(x>target+3?0x40:x<target-3?0x80:0)));
        }
        int score=10*Ram(0x800D)+100*Ram(0x800E)+1000*Ram(0x800F);
        Check(score>=30&&Ram(0x8001)==1&&Ram(0x8008)>0&&audible>1000,"actual C# game shooting, score, hull, audio");
        Console.WriteLine($"PASS  Ion Sentinel real C# CPU/VDP/APU/input: score={score}, wave={Ram(0x8010)}, hull={Ram(0x8008)}, frames={c.Video.Frames}, audible samples={audible}");
    }
}
