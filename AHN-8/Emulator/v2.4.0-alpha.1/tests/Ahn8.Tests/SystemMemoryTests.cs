using Ahn8;
using Ahn8.Assembly;

internal static partial class Tests
{
    private sealed class SideEffectDevice : ISystemDevice
    {
        public int Reads, Writes, Resets;
        public bool Cold;
        public byte Value = 0x7F;
        public byte Peek(ushort address) => address == 6 ? Value : (byte)0xFF;
        public byte Read(ushort address) { Reads++; return Peek(address); }
        public void Write(ushort address,byte value) { Writes++; }
        public void Reset(bool cold) { Resets++; Cold = cold; }
    }

    private static void SystemMemoryTests()
    {
        var c = new Computer();
        var b = c.Bus;
        var image = new byte[0x1001];
        image[1] = 0x10; image[0x1000] = 0xA1;
        c.LoadRom(image);
        c.Step(new(Reset:true));
        b.Write(0xF001,1); b.Write(0x1000,0xB2); b.Write(0xF001,0);
        Check(b.Read(0x1000)==0xA1,"MEM-01 ROM initial");
        b.Write(0x1000,0xCC);
        Check(b.LastAccess!.Value.Ignored,"MEM-01 ROM protection");
        b.Write(0xF001,0xFF);
        Check(b.Read(0xF001)==1 && b.Read(0x1000)==0xB2,"MEM-01 reserved bits and independent backing");
        b.Write(0x1000,0xDD);b.Write(0xF001,0);
        Check(b.Read(0x1000)==0xA1 && b.FixedRam[0x1000]==0xDD,"MEM-01 independent storage");
        b.Write(0xF001,1); b.Write(1,0xAA);
        Check(b.Read(1)==0x10,"fixed ROM even RAM mode");
        b.Write(0xF000,5);b.Write(0xE123,0x5A);
        b.Write(0xF000,6); Check(b.Read(0xE123)==0,"MEM-02 isolation");
        b.Write(0xF000,5);Check(b.Read(0xE123)==0x5A && b.Expansion[0x5123]==0x5A,"MEM-02 bank offset");
        b.Write(0xF000,0x80);b.Write(0xE000,0xAA);
        Check(b.LastAccess!.Value.Ignored && b.Read(0xE000)==0xFF&&b.Read(0xF000)==0x80&&b.Read(0xF002)==0x80&&b.Read(0xF003)==0,"MEM-03 invalid bank");
        for (int i=0;i<128;i++) {b.Write(0xF000,(byte)i);b.Write(0xEFFF,(byte)i);}
        for (int i=0;i<128;i++) {b.Write(0xF000,(byte)i);Check(b.Read(0xEFFF)==i,"all base banks isolated");}
        b.Write(0xF000,0xFF);b.Write(0xEFFF,0xFF);
        Check(b.Read(0xEFFF)==0xFF && b.Expansion[^1]==127,"invalid last bank no alias");
        for (int a=0xF004;a<=0xFFFF;a++) {if(a>=0xF100&&a<=0xF8FF)continue;b.Write((ushort)a,0xAA);Check(b.Read((ushort)a)==0xFF,"BUS-01 unmapped");}
        b.Write(0xF002,0);b.Write(0xF003,0xFF);Check(b.Read(0xF002)==0x80&&b.Read(0xF003)==0,"BUS-01 read-only");

        // A real CPU word store crossing the DFFF/E000 boundary.
        var code = Assembler.Assemble("""
            .org 0
            .word start
            .org 0x1000
            start:
                LDI16 RP0,0x1234
                ST16 [0xDFFF],RP0
                ST16 [0xFFFF],RP0
                HALT
            """).Image;
        c.LoadRom(code); c.Step(new(Reset:true));
        var trace = new List<Transfer>();
        c.Cpu.Transferred += trace.Add;
        while (c.Cpu.State.Mode==CpuMode.Run) c.Step();
        var writes=trace.Where(x=>x.Kind==TransferKind.Write).ToArray();
        Check(writes.SequenceEqual(new Transfer[]{new(TransferKind.Write,0xDFFF,0x34),new(TransferKind.Write,0xE000,0x12),
            new(TransferKind.Write,0xFFFF,0x34),new(TransferKind.Write,0,0x12)}),"MEM-04 ordered boundary and wrap");
        Check(b.Peek(0xDFFF)==0x34&&b.Expansion[0]==0x12&&b.Peek(0)==0&&b.Peek(0xFFFF)==0xFF,"MEM-04 mapping");
        Check(c.Cycles==(ulong)(3+trace.Count+4),"provisional cycle calculation");
        ulong cycle=c.Cycles;Check(c.Step().Kind==StepKind.Wait&&c.Cycles==cycle+1,"HALT wait advances virtual cycle");
        b.Write(0x8000,0x5A);b.Write(0xF000,5);b.Write(0xE123,0x5A);b.Write(0xF001,1);
        c.Step(new(Reset:true));
        Check(c.Cpu.State.PC==0x1000&&c.Cpu.State.SP==0xE000&&c.Cpu.State.Status==0&&b.Bank==0&&!b.ProgramRam&&b.Peek(0x8000)==0x5A&&b.Expansion[0x5123]==0x5A&&c.Cycles==3,"RESET-01 warm reset");
        var d=new SideEffectDevice();var probe=new SystemBus();probe.Attach(0xF800,0xF8FF,d);
        var last=probe.LastAccess;
        Check(probe.Peek(0xF806)==0x7F&&d.Reads==0&&probe.LastAccess==last,"BUS-02 no side effect peek (stub)");
        Check(probe.Read(0xF806)==0x7F&&d.Reads==1,"BUS-02 routed read");
        probe.Write(0xF806,0xBB);Check(d.Writes==1,"routed write");
        probe.Reset();Check(d.Resets==1&&!d.Cold,"warm device reset");
        probe.LoadRom(image);c.LoadRom(image);Check(d.Resets==2&&d.Cold&&b.FixedRam[0x8000]==0&&b.Expansion[0x5123]==0,"cold power-on");
        try { c.LoadRom(new byte[32769]); throw new InvalidOperationException("oversized ROM accepted"); } catch (ArgumentException) {}
        Check(b.Rom[0x1000]==0xA1,"invalid ROM load leaves previous image");
        // Execute in fixed ROM, select program RAM, write code, and jump into it.
        var remap = Assembler.Assemble("""
            .org 0
            .word boot
            .org 0x0206
            boot:
                LDI R0,1
                ST [0xF001],R0
                ST [0x1000],R0
                JMP 0x1000
            .org 0x1000
                NOP
            """).Image;
        c.LoadRom(remap); c.Step(new(Reset:true));
        for (int i=0;i<5;i++) c.Step();
        Check(c.Cpu.State.Mode==CpuMode.Halt&&c.Cpu.State.PC==0x1001&&b.ProgramRam&&b.Rom[0x1000]==0&&b.FixedRam[0x1000]==1,"execute program RAM without changing ROM");
        var upgraded=new SystemBus(256);upgraded.Write(0xF000,255);upgraded.Write(0xEFFF,0xA7);
        Check(upgraded.Read(0xF002)==0&&upgraded.Read(0xF003)==1&&upgraded.Expansion[^1]==0xA7,"optional 1 MiB profile");
        try { b.Attach(0xF000,0xF001,d);throw new InvalidOperationException("illegal mapping accepted"); } catch(ArgumentException){}
        try { b.Attach(0xF106,0xF106,d);throw new InvalidOperationException("overlapping mapping accepted"); } catch(ArgumentException){}
        Console.WriteLine("PASS  M8B.1 MEM-01..04, BUS-01, stub BUS-02, RESET-01, 128/256 banks, CPU boundary/wrap transfers, cycle accounting, MMIO hooks");
    }
}
