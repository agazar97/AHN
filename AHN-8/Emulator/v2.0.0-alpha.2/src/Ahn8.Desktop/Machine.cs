using Ahn8.Assembly;

namespace Ahn8.Studio;

// The timer and UI commands both execute on the UI thread. Keep only a bounded trace.
internal sealed class Machine
{
    internal FlatRam Ram { get; } = new();
    internal Cpu Cpu { get; private set; }
    internal Computer? Computer { get; private set; }
    internal bool IsComputer => Computer != null;
    private byte[] loaded = [];
    internal byte Peek(ushort address) => Computer?.Bus.Peek(address) ?? Ram.Peek(address);
    internal CpuState State => Cpu.State;
    internal SortedSet<ushort> Breaks { get; } = [];
    internal Queue<Line> History { get; } = new();
    internal Queue<Transfer> Bus { get; } = new();
    internal record struct Line(StepResult Event, ushort PC, ushort SP, byte Flags, byte R0);
    internal bool Irq, Edge;
    internal ushort? LastWrite { get; private set; }
    private ushort? pausedAt;
    internal int CallDepth { get; private set; }
    internal int StackUsed => Math.Max(0,0xE000-(int)State.SP);
    internal int StackPeak { get; private set; }
    internal bool StackOutside { get; private set; }
    internal int FrameUsed { get; private set; }
    internal int FramePeak { get; private set; }

    internal Machine()
    {
        Cpu = new(Ram);
        TrackTransfers();
    }

    private void TrackTransfers()
    {
        Cpu.Transferred += t =>
        {
            if (t.Kind == TransferKind.Write) LastWrite = t.Address;
            if (Bus.Count == 512) Bus.Dequeue();
            Bus.Enqueue(t);
        };
    }

    internal void ValidateImage(byte[] image)
    {
        if (IsComputer && (image.Length == 1 || image.Length > SystemBus.RomSize))
            throw new ArgumentException("Computer mode requires a ROM image of 2 to 32768 bytes. Choose CPU only for flat images.");
    }

    internal void SelectProfile(bool computer)
    {
        if (computer == IsComputer) return;
        if (computer && (loaded.Length == 1 || loaded.Length > SystemBus.RomSize))
            throw new ArgumentException("This image does not fit the Computer ROM format (2 to 32768 bytes). Choose a smaller standalone ROM image first.");
        Computer = computer ? new Computer() : null;
        Cpu = Computer?.Cpu ?? new(Ram);
        TrackTransfers();
        Load(loaded, false);
    }

    internal void Load(byte[] image, bool clearBreakpoints)
    {
        ValidateImage(image);
        loaded = image.ToArray();
        if (Computer is { } system) system.LoadRom(image.Length == 0 ? new byte[2] : image);
        else { Ram.Bytes.Clear(); Ram.Load(image); }
        if (clearBreakpoints) Breaks.Clear();
        Irq = false;
        Reset();
    }

    internal void Reset()
    {
        Edge = false;
        CallDepth=StackPeak=FrameUsed=FramePeak=0;StackOutside=false;
        History.Clear();
        Bus.Clear();
        LastWrite = null;
        Advance(true);
    }

    internal void Advance(bool reset = false)
    {
        pausedAt = null;
        var inputs = new Inputs(reset, Edge, Irq);
        var step = Computer?.Step(inputs) ?? Cpu.Step(inputs);
        Edge = false;
        if(step.Kind is StepKind.IrqEntry or StepKind.NmiEntry)CallDepth++;
        if(step.Kind==StepKind.Retired)
        {
            if(step.Instruction.Op is Opcode.CALL or Opcode.CALLR or Opcode.INT)CallDepth++;
            else if(step.Instruction.Op is Opcode.RET or Opcode.RETI)CallDepth=Math.Max(0,CallDepth-1);
            // RP3 is also used as helper scratch. Only observe the C frame
            // prologue/epilogue arithmetic and boot initialization.
            if(step.Instruction.Op is Opcode.SUB16 or Opcode.ADD16 && step.Instruction.P==3&&step.Instruction.Q==1)
            {
                int fp=State.Pair(3);
                FrameUsed=Math.Max(0,0xC000-fp);
                FramePeak=Math.Max(FrameUsed,FramePeak);
            }
            if(step.Instruction.Op==Opcode.LDI16&&step.Instruction.P==3&&State.Pair(3)==0xC000)FrameUsed=0;
        }
        if(State.SP is <0xC000 or >0xE000)StackOutside=true;
        StackPeak=Math.Max(StackPeak,StackUsed);
        if (History.Count == 256) History.Dequeue();
        History.Enqueue(new(step, State.PC, State.SP, (byte)State.Status, State.R[0]));
    }

    internal bool BreakHere()
    {
        if (State.Mode != CpuMode.Run || !Breaks.Contains(State.PC) || pausedAt == State.PC) return false;
        pausedAt = State.PC;
        return true;
    }

    internal Instruction Inspect(ushort pc)
    {
        Span<byte> code = stackalloc byte[4];
        for (int i = 0; i < 4; i++) code[i] = Peek(unchecked((ushort)(pc + i)));
        return Decoder.Decode(code);
    }
}
