using Ahn8;
using Ahn8.Assembly;

internal static partial class Tests
{
    private static void GpioTests()
    {
        using var c=new Computer();var b=c.Bus;var g=c.Gpio;
        void W(int offset,byte v)=>b.Write((ushort)(0xF800+offset),v);
        byte R(int offset)=>b.Read((ushort)(0xF800+offset));
        void Tick(ulong count=1)=>g.AdvanceSamples(count);
        Check(Enumerable.Range(0,7).All(i=>R(i)==0)&&R(7)==255&&R(255)==255,"GPIO reset/reserved");
        W(0,255);W(7,255);Check(R(0)==0&&R(7)==255,"IN read-only, reserved writes ignored");
        W(3,4);W(4,4);W(6,4);g.SetExternalPin(2,true);
        Check(R(0)==0&&R(5)==0&&g.Inspect().External==4,"host levels sampled only in virtual time");
        Tick(0);Check(R(0)==0,"zero ticks");
        c.Clock.AdvanceIdle(3);Check(R(0)==0,"before 1 MHz sample");
        c.Clock.AdvanceIdle(1);Check(R(0)==4&&R(5)==4&&g.Irq&&c.Pic.Raw==0x80,"GPIO-01 rising edge at sample, IRQ7");
        Check(c.Pic.Active==0,"raw independent of PIC mask");
        b.Write(0xF382,0x80);Check(c.Pic.Active==0x80&&c.Pic.Priority==7,"PIC GPIO priority");
        var before=g.Inspect();Check(b.Peek(0xF805)==4&&g.Inspect()==before,"non-consuming GPIO peek");
        W(5,1);Check(R(5)==4,"only written bits clear");
        W(5,4);Check(R(5)==0&&!g.Irq,"selective W1C");
        W(6,0);g.SetExternalLevels(0);Tick();Check(R(5)==4&&!g.Irq,"falling flags latch even with mask off");
        W(6,4);Check(g.Irq,"unmask sticky flags");
        W(2,4);W(1,4);Check(R(0)==4&&R(1)==4&&R(5)==4,"driven OUT visible, direction doesn't clear pending");
        W(5,4);g.SetExternalPin(2,true);Tick();W(1,0);Check(R(0)==0&&R(5)==0,"output edges and external changes on output suppressed");
        g.SetExternalPin(2,false);W(2,0);Tick();Check(R(0)==0&&R(5)==0,"first sample after direction change suppresses pending");
        g.SetExternalPin(2,true);Tick(1000);Check(R(5)==4&&R(0)==4,"next input edge after suppression");W(5,4);
        W(3,0xFF);W(4,0xFF);W(2,1);g.SetExternalLevels(7);Tick();Check(R(5)==2,"suppression only for affected pin, existing input edge detected");
        W(5,255);W(2,0);g.SetExternalLevels(6);Tick();Check(R(5)==0&&R(0)==6,"output-to-input suppression");
        // CPU accepted W1C on the exact sample edge is processed before the device tick.
        c.Clock.Reset();g.SetExternalLevels(0);c.Clock.AdvanceIdle(3);
        c.Clock.BeginCycle();W(5,255);c.Clock.EndCycle();
        Check(R(5)==6,"GPIO edge set wins simultaneous W1C");
        W(1,0xA5);W(2,0xF0);g.SetExternalLevels(7);Tick();Check(R(0)==0xA7,"mixed direction IN returns OUT and sampled inputs");
        c.Step(new(Reset:true));Check(Enumerable.Range(0,7).All(i=>R(i)==0)&&g.Inspect().External==0&&c.Pic.Raw==0,"warm reset all GPIO control + external reports");
        // Load actual sample and drive two edge interrupts through host injection.
        string demo=Path.Combine(AppContext.BaseDirectory,"examples","gpio-panel.asm");
        c.LoadRom(Assembler.Assemble(File.ReadAllText(demo)).Image);c.Step(new(Reset:true));
        for(int i=0;i<1000&&c.Cpu.State.Mode!=CpuMode.Halt;i++)c.Step();
        Check(c.CanWakeFromHalt&&g.Inspect().Direction==0xF0,"IRQ7 enabled HALT");
        void Drive(byte levels,byte count,byte mirrored)
        {
            g.SetExternalLevels(levels);
            for(int i=0;i<2000&&(b.Peek(0x8000)!=count||c.Cpu.State.Mode!=CpuMode.Halt);i++)c.Step();
            Check(b.Peek(0x8000)==count&&R(1)==mirrored&&c.Cpu.State.SP==0xE000&&!g.Irq,"real GPIO mirror IRQ/RETI");
        }
        Drive(5,1,0x50);Drive(2,2,0x20);
        Console.WriteLine("PASS  M8B.7 GPIO: 1 MHz sampling, GPIO-01, masks, rise/fall, W1C tie ordering, mixed pin direction, suppression, reset, real guest IRQ7/HALT mirror");
    }
}
