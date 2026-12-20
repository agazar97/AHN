using Ahn8;
using Ahn8.Compiler;

internal static class PlatformerTests
{
    internal static void Run()
    {
        string path=Path.Combine(AppContext.BaseDirectory,"examples","aster-trail.c");
        var build=CCompiler.Compile(File.ReadAllText(path),"aster-trail.c");
        if(!build.Program.Image.SequenceEqual(File.ReadAllBytes(Path.ChangeExtension(path,".bin"))))throw new Exception("Aster Trail binary differs from compiler");
        using var c=new Computer();
        c.LoadRom(build.Program.Image);c.Step(new(Reset:true));
        uint audible=0;c.Audio.SampleProduced+=s=>{if(s.Left!=0||s.Right!=0)audible++;};
        ushort Address(string n)=>(ushort)build.Program.Symbols.Single(x=>x.Key.StartsWith("g_"+n+"_",StringComparison.Ordinal)).Value;
        byte B(string n)=>c.Bus.Peek(Address(n));
        int W(string n)=>unchecked((short)(c.Bus.Peek(Address(n))|(c.Bus.Peek((ushort)(Address(n)+1))<<8)));
        void Check(bool yes,string message){if(!yes)throw new Exception("Aster Trail: "+message);}
        void Frame(ushort pad)
        {
            c.Input.SetPadReport(0,pad,true);
            ulong target=c.Video.Frames+1;
            for(int i=0;c.Video.Frames<target;i++)
            {
                Check(i<100000,"frame timeout");
                var step=c.Step();Check(step.Kind!=StepKind.Fault,"guest opcode");
                Check(c.Cpu.State.Mode!=CpuMode.Halt,"guest unexpectedly halted");
            }
        }
        void Wait(Func<bool> done,int max,ushort p=0)
        {
            for(int i=0;i<max&&!done();i++)Frame(p);
            Check(done(),"timed out waiting for state");
        }
        void Capture(string name)
        {
            string? dir=Environment.GetEnvironmentVariable("AHN8_GAME_CAPTURE");
            if(dir==null)return;
            Directory.CreateDirectory(dir);
            using var f=File.Create(Path.Combine(dir,name+".ppm"));
            f.Write(System.Text.Encoding.ASCII.GetBytes("P6\n320 240\n255\n"));
            byte[] data=new byte[320*240*3];int i=0;
            foreach(uint pixel in c.Video.Frame){data[i++]=unchecked((byte)(pixel>>16));data[i++]=unchecked((byte)(pixel>>8));data[i++]=unchecked((byte)pixel);}
            f.Write(data);
        }
        Wait(()=>B("tick")>=3,180);
        Check(B("state")==0&&audible>0,"title and music");
        Capture("aster-title");
        Wait(()=>B("state")==1&&B("tick")>=5,180,8);
        Wait(()=>c.Video.ActiveControl==5&&B("tick")>=8,180);
        Frame(0);Frame(0);
        Check(B("lives")==3&&W("px")==24,"initial life and player");
        Wait(()=>W("px")>=60,80,0x80);
        Check(B("crystals")>=1,"collected ground crystal");
        Wait(()=>W("px")>=75,40,0x80);
        int oldY=W("py");Wait(()=>W("py")<oldY,20,0x180);
        Wait(()=>W("px")>=94,40,0x80);
        Wait(()=>B("grounded")!=0,80);
        Frame(0);Frame(0);
        Console.WriteLine($"ASTER gem attempt px={W("px")} py={W("py")} crystals={B("crystals")}");
        Check(B("crystals")>=2,"collected elevated crystal");
        Capture("aster-gameplay");
        Console.WriteLine($"ASTER phase: px={W("px")} py={W("py")} grounded={B("grounded")} crystals={B("crystals")} tick={B("tick")} frame={c.Video.Frames}");
        // Aim for the far side of the first pit, then walk into a real enemy.
        for(int i=0;i<300&&W("px")<215&&B("lives")==3;i++)
        {
            int x=W("px");
            ushort pad=(ushort)(0x80|((x>=119&&x<139&&B("grounded")!=0&&B("previous_jump")==0)?0x100:0));
            Frame(pad);
        }
        Check(W("px")>=215&&W("camera")>0&&B("lives")==3,"jump over pit and hardware scroll");
        for(int i=0;i<60&&B("lives")==3;i++)Frame(0x80);
        Check(B("lives")==2&&W("px")<70,"enemy damages player and respawns");
        // A separate fresh run starts from the original title and completes
        // all three stages through controller inputs, not debugger writes.
        c.LoadRom(build.Program.Image);c.Step(new(Reset:true));
        Wait(()=>B("tick")>=3,180);
        Wait(()=>B("state")==1&&B("tick")>=5,180,8);
        Wait(()=>c.Video.ActiveControl==5&&B("tick")>=8,180);
        Frame(0);Frame(0);
        void WalkTo(int target)
        {
            Wait(()=>W("px")>=target||B("state")!=1,100,0x80);
            if(B("state")==1)Frame(0);
        }
        void JumpTo(int target)
        {
            Wait(()=>B("grounded")!=0,80);
            Frame(0);Frame(0);
            int y=W("py");
            Wait(()=>W("py")<y,25,0x180);
            WalkTo(target);
            Wait(()=>B("grounded")!=0||B("state")!=1,90);
            Frame(0);Frame(0);
        }
        for(int stage=0;stage<3;stage++)
        {
            Check(B("level")==stage&&B("state")==1,"actual stage start");
            int livesBefore=B("lives");
            WalkTo(75);JumpTo(94);
            Check(B("crystals")>=2,"stage first two crystals "+stage);
            WalkTo(stage==1?108:119);JumpTo(stage==2?198:195);
            WalkTo(208);
            Check(B("crystals")>=3&&B("lives")==livesBefore,"stage third crystal and first gap "+stage);
            JumpTo(246);
            WalkTo(stage==0?271:stage==1?246:263);
            JumpTo(stage==0?355:stage==1?315:347);
            WalkTo(390);JumpTo(453);
            Check(B("lives")==livesBefore,"stage hazards avoided "+stage);
            Wait(()=>B("level")!=stage||B("state")==2,80,0x80);
            if(stage<2) { Wait(()=>c.Video.ActiveControl==5&&W("px")==24,180); Frame(0);Frame(0); }
            Console.WriteLine($"ASTER completed stage {stage+1}; state={B("state")} lives={B("lives")} frames={c.Video.Frames}");
        }
        Check(B("state")==2,"three-level victory");
        for(int i=0;i<60;i++)Frame(0);
        Capture("aster-victory");
        Wait(()=>B("state")==1&&B("level")==0,180,8);
        Check(B("lives")==3,"restart after victory");
        Check(audible>1000&&c.Video.Frames>30,"sound and frames");
        Console.WriteLine($"PASS  Aster Trail compiler, real CPU/title/VDP/FM/pad, movement, jumping, two crystals, pit crossing, scroll, enemy collision, respawn, three-stage victory and restart; {audible} nonzero PCM samples");
    }
}
