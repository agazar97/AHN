using Ahn8;
using Ahn8.Assembly;

internal static partial class Tests
{
    static void TimerPicTests()
    {
        var t=new TimerDevice();
        void W(int a,int v)=>t.Write((ushort)a,unchecked((byte)v));
        void Reload(int n,int v){W(n*16+2,v);W(n*16+3,v>>8);}
        Check(t.Peek(0)==0&&t.Peek(6)==0&&t.Peek(7)==255&&t.Peek(0x44)==255,"timer reset/reserved");
        Reload(0,2);W(0,7);Check(t.Inspect(0).Count==2,"timer starts");
        t.AdvanceTicks(1);Check(t.Inspect(0).Count==1&&t.Requests==0,"TIM-01 1");
        t.AdvanceTicks(1);Check(t.Inspect(0).Count==0&&t.Requests==0,"TIM-01 0");
        t.AdvanceTicks(1);Check(t.Inspect(0).Count==2&&t.Requests==2,"TIM-01 expired");
        W(6,1);Check(t.Requests==0&&t.Peek(6)==2,"W1C only expired");
        t.Reset(false);Reload(0,0);W(0,5);t.AdvanceTicks(1);
        Check(t.Peek(6)==1&&t.Peek(0)==4&&t.Requests==2,"TIM-02 one shot");
        t.AdvanceTicks(100);Check(t.Inspect(0).Count==0&&!t.Inspect(0).Running,"one shot stays stopped");
        W(7,3);Check(!t.Inspect(0).Running,"stop wins");
        W(7,1);Check(t.Inspect(0).Running&&t.Inspect(0).Expired,"start retains sticky event");
        t.Reset(false);Reload(0,0x100);W(0,1);
        Check(t.Read(4)==0,"snapshot low");t.AdvanceTicks(1);
        Check(t.Peek(5)==0&&t.Read(5)==1&&t.Read(5)==0,"TIM-03 peek live, read snapshot release");
        t.Reset(false);Reload(1,2);W(0x11,1);W(0x10,7);t.AdvanceTicks(5);
        W(0x12,4);W(0x11,2);t.AdvanceTicks(5);
        Check(t.Inspect(1).Count==1&&t.Inspect(1).ActivePrescaler==10&&t.Inspect(1).CommittedReload==2&&t.Inspect(1).StagedReload==4,"staged reload/prescale");
        W(0x13,0);t.AdvanceTicks(20);
        Check(t.Inspect(1).Count==4&&t.Inspect(1).ActivePrescaler==100&&t.Requests==4,"next interval uses committed parameters");
        W(0x11,255);Check(t.Peek(0x11)==0,"invalid prescale clamps");
        W(0x10,5);t.AdvanceTicks(500);Check(!t.Inspect(1).Running,"immediate one shot mode change");
        t.Reset(false);t.AdvanceTicks(255000);Check(t.Read(0x40)==255,"uptime low");
        t.AdvanceTicks(1000);Check(t.Peek(0x41)==1&&t.Read(0x41)==0&&t.Read(0x43)==0&&t.Read(0x41)==1,"uptime coherent latch, peek live");
        t.AdvanceTicks((uint.MaxValue-255UL)*1000);Check(t.Millis==0,"uptime wraps");

        ushort raw=0x49;var p=new InterruptController(()=>raw);
        p.Write(2,0x48);p.Write(3,0xFF);
        Check(p.Raw==0x49&&p.Active==0x48&&p.Priority==3&&p.Irq,"PIC-01 priority");
        Check(p.Read(0)==0x49&&p.Read(4)==0x48,"raw active low");
        raw=0x41;Check(p.Priority==6&&p.Read(1)==0&&p.Read(5)==0&&p.Peek(4)==0x40,"PIC live priority");
        p.Write(2,0);Check(!p.Irq&&p.Priority==255&&p.Raw==0x41,"PIC mask independent");
        raw=0xFF00;Check(p.Raw==0,"reserved sources zero");
        p.Reset(false);Check(p.Mask==0&&p.Peek(0x7F)==255,"PIC reset");

        // Bulk vs single ticks, all prescalers, edits and periodic/one-shot.
        var random=new Random(87);
        for(int Trial=0;Trial<100;Trial++)
        {
            var a=new TimerDevice();var b=new TimerDevice();
            for(int i=0;i<4;i++){ushort o=(ushort)(16*i);byte lo=(byte)random.Next(16),pres=(byte)random.Next(5),ctrl=(byte)(5+2*random.Next(2));
                foreach(var dev in new[]{a,b}){dev.Write((ushort)(o+1),pres);dev.Write((ushort)(o+2),lo);dev.Write((ushort)(o+3),0);dev.Write(o,ctrl);}}
            int ticks=random.Next(30000);a.AdvanceTicks((ulong)ticks);
            for(int k=0;k<ticks;k++)b.AdvanceTicks(1);
            Check(a.Millis==b.Millis&&Enumerable.Range(0,4).All(i=>a.Inspect(i)==b.Inspect(i)),"bulk timer equivalence");
        }
        var c=new Computer();
        c.Bus.Write(0xF300,7);c.Bus.Write(0xF382,2);
        // Accepted W1C at same trailing edge as expiration: event set wins.
        c.Clock.AdvanceIdle(3);c.Clock.BeginCycle();c.Bus.Write(0xF306,1);c.Clock.EndCycle();
        Check(c.Timers.Inspect(0).Expired&&c.Pic.Irq,"timer tie set wins");
        c.Bus.Write(0xF306,1);Check(!c.Pic.Irq,"W1C outside expiration");
        c.Bus.Write(0xF300,0);c.Bus.Write(0xF103,1);c.Bus.Write(0xF382,1);
        c.Video.AdvanceDots(800*480);Check(c.Pic.Raw==1&&c.Pic.Irq,"actual VDP route");
        c.Bus.Write(0xF102,1);Check(!c.Pic.Irq,"VDP ack via source");
        byte[] image=Assembler.Assemble("""
            .org 0
            .word start,0,handler
            .org 0x1000
            start:
                LDI R0,0
                ST [0x8000],R0
                LDI R0,10
                ST [0xF302],R0
                LDI R0,0
                ST [0xF303],R0
                LDI R0,2
                ST [0xF382],R0
                LDI R0,5
                ST [0xF300],R0
                EI
                HALT
                DI
                HALT
            handler:
                PUSH R0
                LDI R0,1
                ST [0x8000],R0
                ST [0xF306],R0
                POP R0
                RETI
            """).Image;
        c.LoadRom(image);c.Step(new(Reset:true));
        bool waited=false,entered=false;
        for(int i=0;i<150;i++){var r=c.Step();waited|=r.Kind==StepKind.Wait;entered|=r.Kind==StepKind.IrqEntry;
            if(entered&&c.Cpu.State.Mode==CpuMode.Halt)break;}
        Check(waited&&entered&&c.Bus.Peek(0x8000)==1&&c.Cpu.State.SP==0xE000&&c.Cpu.State.Mode==CpuMode.Halt&&!c.Pic.Irq,"real timer HALT IRQ and RETI");
        c.Clock.AdvanceIdle(4000);Check(c.Audio.Samples>0&&c.Timers.Millis>=1,"domains continue during idle");
        c.Step(new(Reset:true));Check(c.Timers.Millis==0&&c.Pic.Mask==0&&c.Timers.Peek(6)==0&&c.Bus.Peek(0x8000)==1,"warm reset controls and RAM");
        // CPU-IRQ-01 exact stack and return through actual PIC.
        c.Bus.Write(0xF300,5);c.Clock.AdvanceIdle(4);c.Bus.Write(0xF382,2);
        c.Cpu.State.PC=0x1234;c.Cpu.State.SP=0xE000;c.Cpu.State.Status=(Flags)0x15;
        Check(c.Step().Kind==StepKind.IrqEntry&&c.Cpu.State.SP==0xDFFD&&c.Cpu.State.Status==(Flags)5&&
            c.Bus.Peek(0xDFFF)==0x12&&c.Bus.Peek(0xDFFE)==0x34&&c.Bus.Peek(0xDFFD)==0x15,"CPU-IRQ-01 PIC stack");
        Console.WriteLine("PASS M8B.4 TIM-01..03, PIC-01, CPU-IRQ-01, timer staging, prescalers, snapshots, uptime rollover, ties, VDP routing, HALT wake, warm reset, bulk equivalence");
    }
}
