using Ahn8;
using static Program;

internal sealed class Session
{
    private readonly IInspectableBus memory;
    private readonly Computer? computer;
    private readonly Cpu cpu;
    internal CpuState S => cpu.State;
    private readonly int max;
    private readonly List<Transfer> transfers = [];
    private readonly SortedSet<ushort> breaks = [];
    private bool trace, bus, irq, nmi;
    private ushort? pausedAt;

    public Session(IInspectableBus memory, int limit, bool showTrace, bool showBus, Computer? system = null)
    {
        this.memory = memory;
        computer = system;
        cpu = computer?.Cpu ?? new(memory);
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
        if (computer != null) PrintMap();
        Console.WriteLine($"IRQ={irq}  NMI queued={nmi || S.NmiPending}  active={S.NmiActive}  nested={S.NestedDepth}");
    }

    public void Reset()
    {
        pausedAt = null;
        nmi = false;
        transfers.Clear();
        var result = computer?.Step(new(Reset:true)) ?? cpu.Reset();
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
        var inputs = new Inputs(NmiEdge:nmi, Irq:irq);
        var result = computer?.Step(inputs) ?? cpu.Step(inputs);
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
            if (S.Mode == CpuMode.Halt && !(computer?.CanWakeFromHalt==true || irq&&(S.Status&Flags.I)!=0 || nmi)) return 0;
        }
        Console.WriteLine($"Step limit reached ({limit}).");
        return 3;
    }

    private void Inspect(ushort start, int count, bool disassemble)
    {
        // Debugger peeks never perform accepted bus transactions.
        Span<byte> data = stackalloc byte[16];
        ushort pc = start;
        while (count > 0)
        {
            int length = disassemble ? 4 : Math.Min(count, data.Length);
            for (int i = 0; i < length; i++) data[i] = memory.Peek(unchecked((ushort)(pc + i)));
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

    private void PrintMap()
    {
        if (computer == null) { Console.WriteLine("CPU-only profile: flat 64 KiB."); return; }
        var b = computer.Bus;
        Console.WriteLine($"TIM: {computer.Timers.Millis} ms; PIC RAW={computer.Pic.Raw:X4} MASK={computer.Pic.Mask:X4} ACTIVE={computer.Pic.Active:X4} PRIORITY={computer.Pic.Priority:X2}");
        Console.WriteLine($"INPUT: KBD={computer.Input.KeyboardStatus:X2} FIFO={computer.Input.Count} PAD1={computer.Input.InspectPad(0).State:X4} PAD2={computer.Input.InspectPad(1).State:X4} PAD_STATUS={computer.Input.PadStatus:X2}");
        Console.WriteLine($"GPIO: {computer.Gpio.Inspect()}");
        Console.WriteLine($"STORAGE: {computer.Storage.Inspect()}");
        Console.WriteLine($"APU: samples={computer.Audio.Samples}, active={computer.Audio.Peek(3):X2}, PCM={computer.Audio.LastSample}");
        Console.WriteLine($"VDP: frame={computer.Video.Frames}, line={computer.Video.Line}, dot={computer.Video.Dot}, IRQ={computer.Video.Irq}");
        Console.WriteLine($"Computer: 1000-7FFF={(b.ProgramRam?"RAM":"ROM")}, E000-EFFF bank={b.Bank:X2} ({(b.Bank<b.BankCount?"valid":"invalid")}), banks={b.BankCount}, cycles*={computer.Cycles}");
        if (b.LastAccess is { } t) Console.WriteLine($"Last bus: {(t.Write?"W":"R")}{t.Address:X4}={t.Value:X2} {t.Region}{(t.Ignored?" ignored":"")}; wait=0");
    }

    private void PrintBank(ushort bank, ushort offset)
    {
        if (computer == null || bank >= computer.Bus.BankCount || offset >= SystemBus.BankSize)
            throw new ArgumentException("Select Computer mode and a valid physical bank/offset.");
        var bytes = computer.Bus.Expansion.Slice(bank*SystemBus.BankSize+offset,Math.Min(32,SystemBus.BankSize-offset));
        Console.WriteLine($"Bank {bank:X2}:{offset:X3}  "+string.Join(" ",bytes.ToArray().Select(b=>b.ToString("X2"))));
    }

    private InputDevice Input()=>computer?.Input??throw new ArgumentException("Select Computer mode for input.");

    private static bool Toggle(string arg) => arg switch
    {
        "on" => true, "off" => false, _ => throw new ArgumentException("Choose on or off.")
    };

    private const string Help = """
        s | step             One boundary event (including interrupt entry)
        c | run [N]          Continue to halt, fault, breakpoint or step limit
        r | regs             All registers and interrupt state
        m | mem HEX [N]      Display N bytes from logical memory (default 32)
        d | dis [HEX] [N]    Disassemble N instructions (default 8 from PC)
        b | break [HEX]      List breakpoints or toggle an address
        irq on|off           Set the external IRQ level
        nmi                  Queue one NMI edge for the next step
        trace on|off         Trace continued execution
        bus on|off           Include ordered fetch, read and write transactions
        map                  Show computer memory mapping and provisional cycles
        bank HEX [OFFSET]    Inspect 32 physical bank bytes (offset default 000)
        key HEX [HEX...]     Inject raw keyboard bytes (Computer mode)
        keyboard on|off      Report keyboard connection
        pad 1|2 HEX|off      Inject latest normalized pad report (12 bits)
        input                Show input device state and FIFO without consuming
        gpio [HEX]           Inspect GPIO or set external 8-bit levels
        storage              Inspect storage state and sector buffer
        eject                Eject mounted disk image
        storagefault timeout|io|off  Inject failure into next valid command
        reset                Warm reset, retaining RAM and breakpoints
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
                    case "map": PrintMap(); break;
                    case "key" when a.Length>=2:
                        Input().InjectKeyboard(a.Skip(1).Select(x=>{ushort v=Hex(x);if(v>255)throw new ArgumentException("Byte must be 00–FF.");return (byte)v;}).ToArray());break;
                    case "keyboard" when a.Length==2:Input().SetKeyboardConnected(Toggle(a[1]));break;
                    case "pad" when a.Length==3:
                        int pad=a[1] switch {"1"=>0,"2"=>1,_=>throw new ArgumentException("Choose Pad 1 or 2.")};
                        ushort state=a[2]=="off"?(ushort)0:Hex(a[2]);if(state>0xFFF)throw new ArgumentException("Pad state must fit 12 bits.");
                        Input().SetPadReport(pad,state,a[2]!="off");break;
                    case "gpio" when a.Length is 1 or 2:
                        var gpio=computer?.Gpio??throw new ArgumentException("Select Computer mode.");
                        if(a.Length==2){ushort value=Hex(a[1]);if(value>255)throw new ArgumentException("GPIO levels must be 00–FF.");gpio.SetExternalLevels((byte)value);}
                        Console.WriteLine(gpio.Inspect());break;
                    case "storage":
                        var device=computer?.Storage??throw new ArgumentException("Select Computer mode.");
                        Console.WriteLine(device.Inspect());
                        var data=device.InspectBuffer();
                        for(int i=0;i<data.Length;i+=16)Console.WriteLine($"{0xF600+i:X4}  "+string.Join(" ",data.Skip(i).Take(16).Select(b=>b.ToString("X2"))));
                        break;
                    case "eject":
                        (computer?.Storage??throw new ArgumentException("Select Computer mode.")).Eject();break;
                    case "storagefault" when a.Length==2:
                        (computer?.Storage??throw new ArgumentException("Select Computer mode.")).InjectNextError(a[1] switch {"timeout"=>StorageError.Timeout,"io"=>StorageError.Io,"off"=>StorageError.None,_=>throw new ArgumentException("Choose timeout/io/off.")});break;
                    case "input":
                        var input=Input();Console.WriteLine($"KBD STATUS={input.KeyboardStatus:X2} CTRL={input.KeyboardControl:X2} FIFO={string.Join(" ",input.InspectFifo().Select(v=>v.ToString("X2")))}");
                        for(int i=0;i<2;i++)Console.WriteLine($"PAD{i+1} {input.InspectPad(i)}");break;
                    case "bank" when a.Length is 2 or 3:
                        PrintBank(Hex(a[1]),a.Length==3?Hex(a[2]):(ushort)0); break;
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
