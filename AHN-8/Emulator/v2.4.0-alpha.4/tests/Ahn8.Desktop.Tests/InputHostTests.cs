using Ahn8;
using Ahn8.Assembly;
using Ahn8.Studio;
using Avalonia.Input;

internal static class InputHostTests
{
    private static void Check(bool yes,string msg){if(!yes)throw new Exception(msg);}
    internal static void Run()
    {
        Check(HostInput.HidUsage(PhysicalKey.A)==4&&HostInput.HidUsage(PhysicalKey.Z)==0x1D&&HostInput.HidUsage(PhysicalKey.Digit9)==0x26&&HostInput.HidUsage(PhysicalKey.F12)==0x45&&HostInput.HidUsage(PhysicalKey.NumPad9)==0x61&&HostInput.HidUsage(PhysicalKey.ArrowRight)==0x4F,"physical-key HID usage ranges");
        Check(XInputReader.Normalize(new(){Buttons=0x1000|0x8})==0x180&&XInputReader.Normalize(new(){Buttons=0xF33F})==0xFFF&&
            XInputReader.Normalize(new(){LX=-20000,LY=20000})==0x50&&XInputReader.Normalize(new(){LX=16000,LY=-16000})==0,"XInput 12-bit mapping and thumb threshold");
        var m=new Machine();m.SelectProfile(true);using var host=new HostInput(m);
        host.Poll();var c=m.Computer!;var d=c.Input;
        host.Key(PhysicalKey.ArrowRight,true);host.Key(PhysicalKey.ArrowRight,true);
        host.Key(PhysicalKey.Z,true);c.Clock.AdvanceIdle(16000);
        Check(d.InspectPad(0).State==0x180&&d.InspectFifo().SequenceEqual(new byte[]{0xE0,0x74,0x1A}),"keyboard/P1 simultaneous make and repeat");
        host.Release();c.Clock.AdvanceIdle(16000);
        Check(d.InspectPad(0).State==0&&d.InspectFifo().Length==8,"focus loss releases pad and keyboard");
        host.Virtual(1,0x402,true);c.Clock.AdvanceIdle(16000);Check(d.InspectPad(1).State==0x402&&d.InspectPad(1).Connected,"second virtual gamepad");
        host.Virtual(1,0,false);c.Clock.AdvanceIdle(16000);Check(!d.InspectPad(1).Connected,"virtual unplug");
        host.Key(PhysicalKey.ArrowRight,true);m.Reset();host.Poll();c.Clock.AdvanceIdle(16000);Check(d.InspectPad(0).State==0&&d.Count==0&&d.KeyboardConnected,"reset reannounces connection without stale keys");
        Console.WriteLine("PASS  host physical keyboard mapping, XInput normalization, simultaneous virtual pad, focus release and reset");
        var asm=typeof(MainWindow).Assembly.GetManifestResourceNames().Single(x=>x.EndsWith(".input-quest.asm",StringComparison.OrdinalIgnoreCase));
        using var source=new StreamReader(typeof(MainWindow).Assembly.GetManifestResourceStream(asm)!);
        m.Load(Assembler.Assemble(source.ReadToEnd()).Image,true);host.Poll();
        void Until(Func<bool> done,int max=2_000_000)
        {
            for(int i=0;i<max&&!done();i++){m.Advance();if(c.Cpu.State.Mode==CpuMode.Illegal)throw new Exception("Input Quest illegal opcode");}
            Check(done(),"Input Quest advance deadline PC "+c.Cpu.State.PC.ToString("X4"));
        }
        Until(()=>c.Bus.Peek(0x800B)>0);
        host.Key(PhysicalKey.ArrowRight,true);
        Until(()=>c.Bus.Peek(0x8008)==1);
        Check(c.Bus.Peek(0x8002)==96&&c.Bus.Peek(0x8003)==104&&c.Bus.Peek(0x8001)>=2&&c.Bus.Peek(0x8000)==0x74,"input IRQ and movement/collect");
        host.Release();host.Virtual(1,0x10,true);Until(()=>c.Bus.Peek(0x8005)<168);
        host.Virtual(1,0xC,true);Until(()=>c.Cpu.State.Mode==CpuMode.Halt&&!c.CanWakeFromHalt);
        Check(c.Cpu.State.SP==0xE000&&c.Cpu.State.Pair(0)==0&&c.Pic.Mask==0,"Input Quest clean exit");
        Console.WriteLine($"PASS  actual Input Quest guest: keyboard bytes={c.Bus.Peek(0x8001)}, P1 score={c.Bus.Peek(0x8008)}, P2 moved, frame={c.Video.Frames}, clean HALT");
    }
}
