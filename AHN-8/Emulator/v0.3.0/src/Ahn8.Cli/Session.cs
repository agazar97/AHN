using Ahn8;
using static Program;

internal sealed class Session
{
    private readonly FlatRam ram;
    private readonly Cpu cpu;
    internal CpuState S => cpu.State;
    private readonly int max;
    private readonly List<Transfer> transfers = [];
    private readonly SortedSet<ushort> breaks = [];
    private bool trace, bus, irq, nmi;
    private ushort? pausedAt;

    public Session(FlatRam memory, int limit, bool showTrace, bool showBus)
    {
        ram = memory;
        cpu = new(memory);
        max = limit;
        trace = showTrace;
        ShowBus(showBus);
    }

    private void ShowBus(bool enabled)
    {
        if (bus == enabled) return;
        bus = enabled;
        if (bus) cpu.Transferred += transfers.Add;
        else cpu.Transferred -= transfers.Add;
    }

    public void PrintState()
    {
        Console.WriteLine($"PC={S.PC:X4}  SP={S.SP:X4}  FLAGS={(byte)S.Status:X2} [{S.Status}]  {S.Mode}  retired={S.Retired}");
        Console.WriteLine("R0..R7  " + string.Join(" ", S.R.ToArray().Select(value => value.ToString("X2"))));
        Console.WriteLine($"RP0..3  {S.Pair(0):X4} {S.Pair(1):X4} {S.Pair(2):X4} {S.Pair(3):X4}");
        Console.WriteLine($"IRQ={irq}  NMI queued={nmi || S.NmiPending}  active={S.NmiActive}  nested={S.NestedDepth}");
    }

    public void Reset()
    {
        pausedAt = null;
        nmi = false;
        transfers.Clear();
        var result = cpu.Reset();
        if (trace || bus) PrintStep(result);
    }

    private void PrintStep(StepResult result)
    {
        var i = result.Instruction;
        string operation = i.Length == 0 ? $"<{result.Kind}>" : i.ToString();
        Console.WriteLine($"{result.Start:X4}  {i.Hex,-11}  {operation,-23} -> {S.PC:X4}  SP={S.SP:X4} FL={(byte)S.Status:X2} R0={S.R[0]:X2} R2={S.R[2]:X2}");
        if (bus && transfers.Count != 0) Console.WriteLine("      " + string.Join("  ", transfers));
    }

    private StepKind Step(bool verbose = false)
    {
        pausedAt = null;
        transfers.Clear();
        var result = cpu.Step(new(NmiEdge: nmi, Irq: irq));
        nmi = false;
        if (verbose || trace || bus || result.Kind == StepKind.Fault) PrintStep(result);
        return result.Kind;
    }

    public int Run(int limit)
    {
        for (int i = 0; i < limit; i++)
        {
            if (S.Mode == CpuMode.Run && breaks.Contains(S.PC) && pausedAt != S.PC)
            {
                pausedAt = S.PC;
                Console.WriteLine($"Breakpoint at {S.PC:X4}");
                return 0;
            }
            var kind = Step();
            if (kind is StepKind.Fault or StepKind.Stopped) return 2;
            if (S.Mode == CpuMode.Halt) return 0;
        }
        Console.WriteLine($"Step limit reached ({limit}).");
        return 3;
    }

    private void Inspect(ushort start, int count, bool disassemble)
    {
        // This monitor inspects flat RAM directly and never rereads a mapped device.
        Span<byte> data = stackalloc byte[16];
        ushort pc = start;
        while (count > 0)
        {
            int length = disassemble ? 4 : Math.Min(count, data.Length);
            for (int i = 0; i < length; i++) data[i] = ram.Read(unchecked((ushort)(pc + i)));
            if (disassemble)
            {
                var instruction = Decoder.Decode(data[..4]);
                length = instruction.Length;
                Console.WriteLine($"{pc:X4}  {instruction.Hex,-11}  {instruction}");
                count--;
            }
            else
            {
                Console.WriteLine($"{pc:X4}  {string.Join(" ", data[..length].ToArray().Select(v => v.ToString("X2")))}");
                count -= length;
            }
            pc = unchecked((ushort)(pc + length));
        }
    }

    private static bool Toggle(string arg) => arg switch
    {
        "on" => true, "off" => false, _ => throw new ArgumentException("Choose on or off.")
    };

    private const string Help = """
        s | step             One boundary event (including interrupt entry)
        c | run [N]          Continue to halt, fault, breakpoint or step limit
        r | regs             All registers and interrupt state
        m | mem HEX [N]      Display N bytes from flat memory (default 32)
        d | dis [HEX] [N]    Disassemble N instructions (default 8 from PC)
        b | break [HEX]      List breakpoints or toggle an address
        irq on|off           Set the external IRQ level
        nmi                  Queue one NMI edge for the next step
        trace on|off         Trace continued execution
        bus on|off           Include ordered fetch, read and write transactions
        reset                Reset CPU, retaining RAM, breakpoints and IRQ level
        q | quit             Exit
        Addresses are hex. Counts are decimal.
        """;

    public int Debug()
    {
        Console.WriteLine(Help);
        PrintState();
        while (true)
        {
            Console.Write($"{S.PC:X4}> ");
            if (Console.ReadLine() is not string line) return 0;
            string[] a = line.ToLowerInvariant().Split((char[]?)null, StringSplitOptions.RemoveEmptyEntries);
            if (a.Length == 0) continue;
            try
            {
                switch (a[0])
                {
                    case "s": case "step": Step(true); break;
                    case "c": case "run": Run(a.Length > 1 ? Count(a[1], int.MaxValue) : max); PrintState(); break;
                    case "r": case "regs": PrintState(); break;
                    case "m" or "mem" when a.Length >= 2:
                        Inspect(Hex(a[1]), a.Length > 2 ? Count(a[2], 65536) : 32, false);
                        break;
                    case "d": case "dis":
                        Inspect(a.Length > 1 ? Hex(a[1]) : S.PC, a.Length > 2 ? Count(a[2], 65536) : 8, true);
                        break;
                    case "b": case "break":
                        if (a.Length > 1)
                        {
                            ushort address = Hex(a[1]);
                            if (!breaks.Add(address)) breaks.Remove(address);
                            pausedAt = null;
                        }
                        Console.WriteLine("Breakpoints: " + string.Join(" ", breaks.Select(x => x.ToString("X4"))));
                        break;
                    case "irq" when a.Length == 2: irq = Toggle(a[1]); break;
                    case "nmi": nmi = true; break;
                    case "reset": Reset(); PrintState(); break;
                    case "trace" when a.Length == 2: trace = Toggle(a[1]); break;
                    case "bus" when a.Length == 2: ShowBus(Toggle(a[1])); break;
                    case "q": case "quit": return 0;
                    default: Console.WriteLine(Help); break;
                }
            }
            catch (ArgumentException ex) { Console.WriteLine(ex.Message); }
        }
    }
}
