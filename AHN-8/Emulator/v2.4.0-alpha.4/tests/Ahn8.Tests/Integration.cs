using Ahn8;

internal static partial class Tests
{
    static void Integration()
    {
        Examples();
        Interrupts();
        Memory();
        Console.WriteLine("PASS  both manual programs, stack frames, interrupt arbitration, HALT, reset, aliasing and MMIO");
    }

    static void Examples()
    {
        var ram = new FlatRam();
        var cpu = new Cpu(ram);
        var s = cpu.State;
        var tx = new List<Transfer>();
        cpu.Transferred += tx.Add;
        void Load(string name)
        {
            ram.Bytes.Clear();
            ram.Load(File.ReadAllBytes(Path.Combine(AppContext.BaseDirectory, "examples", name + ".bin")));
            cpu.Reset();
            tx.Clear();
        }
        void Step(ushort pc, ushort sp, int flags, byte r0, byte r2)
        {
            var step = cpu.Step();
            Check(step.Kind == StepKind.Retired && s.PC == pc && s.SP == sp && (int)s.Status == flags
                && s.R[0] == r0 && s.R[2] == r2, $"Trace mismatch after {step.Start:X4}");
        }
        Load("countdown");
        Step(0x1003, 0xE000, 0, 0, 0);
        Step(0x1006, 0xE000, 0, 0, 3);
        byte sum = 0;
        for (byte count = 3; count > 0; count--)
        {
            sum += count;
            Step(0x1008, 0xE000, 0, sum, count);
            int flags = count == 1 ? 1 : 0;
            Step(0x100A, 0xE000, flags, sum, (byte)(count - 1));
            Step((ushort)(count == 1 ? 0x100C : 0x1006), 0xE000, flags, sum, (byte)(count - 1));
        }
        Step(0x1010, 0xE000, 1, 6, 0);
        Step(0x1011, 0xE000, 1, 6, 0);
        Check(s.Mode == CpuMode.Halt && s.Retired == 13 && ram.Read(0x8000) == 6, "Countdown");
        Check(tx.Count == 30 && tx.Count(t => t.Kind == TransferKind.Fetch) == 29, "Countdown transfers");
        Check(cpu.Step(new(Irq: true)).Kind == StepKind.Wait && tx.Count == 30, "Masked HALT");
        Load("service");
        Step(0x1003, 0xE000, 0, 255, 0);
        Step(0x1006, 0xE000, 0, 255, 85);
        Step(0x1007, 0xE000, 16, 255, 85);
        Step(0x2000, 0xDFFD, 0, 255, 85);
        Step(0x2002, 0xDFFC, 0, 255, 85);
        Step(0x2005, 0xDFFC, 0, 255, 1);
        Step(0x2007, 0xDFFC, 3, 0, 1);
        Step(0x2009, 0xDFFD, 3, 0, 85);
        Step(0x1009, 0xE000, 16, 0, 85);
        Step(0x100A, 0xE000, 16, 0, 85);
        Check(s.Mode == CpuMode.Halt && s.Retired == 10, "Service");
        Check(cpu.Step(new(Irq: true)).Kind == StepKind.IrqEntry && s.Mode == CpuMode.Run, "IRQ wake");
    }

    static void Interrupts()
    {
        var ram = new FlatRam();
        var cpu = new Cpu(ram);
        var s = cpu.State;
        ram.Load([0x34, 0x12, 0, 0x30, 0, 0x20]);
        ram.Load([0, 0x40], 0x10);
        ram.Load([0x06, 5, 5], 0x3000);
        ram.Write(0x4000, 5);
        ram.Write(0x2000, 5);
        cpu.Step(new(Reset: true, Irq: true, NmiEdge: true));
        Check(!s.NmiPending && s.PC == 0x1234 && s.Status == 0, "Reset priority");
        s.Status = Flags.I;
        void Boundary(Inputs inputs, StepKind kind, int pc, int sp, bool active, bool pending, int depth)
        {
            var step = cpu.Step(inputs);
            Check(step.Kind == kind && s.PC == pc && s.SP == sp && s.NmiActive == active &&
                s.NmiPending == pending && s.NestedDepth == depth, $"Arbitration at {step.Start:X4}");
        }
        Boundary(new(NmiEdge: true, Irq: true), StepKind.NmiEntry, 0x3000, 0xDFFD, true, false, 0);
        Check(ram.Bytes.Slice(0xDFFD, 3).SequenceEqual(new byte[] {16, 0x34, 0x12}), "NMI frame");
        Boundary(new(Irq: true), StepKind.Retired, 0x4000, 0xDFFA, true, false, 1);
        Boundary(new(NmiEdge: true, Irq: true), StepKind.Retired, 0x3002, 0xDFFD, true, true, 0);
        Boundary(new(NmiEdge: true, Irq: true), StepKind.Retired, 0x1234, 0xE000, false, true, 0);
        ram.Write(0x3000, 5);
        Boundary(new(Irq: true), StepKind.NmiEntry, 0x3000, 0xDFFD, true, false, 0);
        Boundary(new(Irq: true), StepKind.Retired, 0x1234, 0xE000, false, false, 0);
        Boundary(new(Irq: true), StepKind.IrqEntry, 0x2000, 0xDFFD, false, false, 0);
        Boundary(new(Irq: true), StepKind.Retired, 0x1234, 0xE000, false, false, 0);
        Boundary(new(Irq: true), StepKind.IrqEntry, 0x2000, 0xDFFD, false, false, 0);
        cpu.Reset();
        ram.Load([2, 3, 1], 0x1234);
        cpu.Step(new(Irq: true)); // EI
        Boundary(new(Irq: true), StepKind.IrqEntry, 0x2000, 0xDFFD, false, false, 0);
        cpu.Step(); // RETI
        cpu.Step(); // DI
        cpu.Step(); // HALT
        Boundary(new(NmiEdge: true), StepKind.NmiEntry, 0x3000, 0xDFFD, true, false, 0);
        Boundary(default, StepKind.Retired, 0x1237, 0xE000, false, false, 0);
    }

    private sealed class StatusPort : IBus
    {
        public int Reads, Writes;
        public byte Value = 0x5A;
        public byte Read(ushort offset)
        {
            Check(offset == 0, "Device offset");
            Reads++;
            byte value = Value;
            Value = 0;
            return value;
        }
        public void Write(ushort offset, byte value)
        {
            Check(offset == 1, "Device offset");
            Writes++;
            Value = value;
        }
    }

    static void Memory()
    {
        var ram = new FlatRam();
        var bus = new MappedBus(ram);
        var port = new StatusPort();
        bus.Map(0xF040, 0xF041, port);
        var cpu = new Cpu(bus);
        var s = cpu.State;
        ram.Load([0, 0x10]);
        ram.Load([0x20,0x40,0x40,0xF0, 0x21,0x40,0x41,0xF0, 0x26,0x00], 0x1000);
        cpu.Reset();
        var tx = new List<Transfer>();
        cpu.Transferred += tx.Add;
        Check(cpu.Step().Instruction.ToString() == "LD R2,[0xF040]" && s.R[2] == 0x5A && port.Value == 0, "MMIO read");
        cpu.Step();
        Check(port.Value == 0x5A && port.Reads == 1 && port.Writes == 1 && tx.Count == 10, "MMIO trace");
        ram.Load([0x34,0x12], 0x81FF);
        s.SetPair(0, 0x81FF);
        cpu.Step();
        Check(s.Pair(0) == 0x1234 && tx[^1].Address == 0x8200, "Overlapping load");
        ram.Load([0x13,0xC0], 0xFFFE);
        ram.Load([0xCD,0xAB]);
        s.PC = 0xFFFE;
        cpu.Step();
        Check(s.PC == 2 && s.Pair(3) == 0xABCD, "Cross-boundary fetch");
        ram.Load([0x90,0,0x24], 0x1200);
        ram.Load([0xA1,0xFC, 0xA5,0x40,0, 0xA4,0,0, 0xA1,4, 4], 0x2400);
        s.PC = 0x1200;
        s.SetPair(1, 0xABCD);
        for (int i = 0; i < 6; i++) cpu.Step();
        Check(s.Pair(0) == 0xABCD && s.SP == 0xE000 && s.PC == 0x1203, "Local frame");
    }
}
