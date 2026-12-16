using Ahn8.Assembly;

namespace Ahn8.Studio;

// The timer and UI commands both execute on the UI thread. Keep only a bounded trace.
internal sealed class Machine
{
    internal FlatRam Ram { get; } = new();
    internal Cpu Cpu { get; }
    internal CpuState State => Cpu.State;
    internal SortedSet<ushort> Breaks { get; } = [];
    internal Queue<Line> History { get; } = new();
    internal Queue<Transfer> Bus { get; } = new();
    internal record struct Line(StepResult Event, ushort PC, ushort SP, byte Flags, byte R0);
    internal bool Irq, Edge;
    internal ushort? LastWrite { get; private set; }
    private ushort? pausedAt;

    internal Machine()
    {
        Cpu = new(Ram);
        Cpu.Transferred += t =>
        {
            if (t.Kind == TransferKind.Write) LastWrite = t.Address;
            if (Bus.Count == 512) Bus.Dequeue();
            Bus.Enqueue(t);
        };
    }

    internal void Load(byte[] image, bool clearBreakpoints)
    {
        Ram.Bytes.Clear();
        Ram.Load(image);
        if (clearBreakpoints) Breaks.Clear();
        Irq = false;
        Reset();
    }

    internal void Reset()
    {
        Edge = false;
        History.Clear();
        Bus.Clear();
        LastWrite = null;
        Advance(true);
    }

    internal void Advance(bool reset = false)
    {
        pausedAt = null;
        var step = Cpu.Step(new(reset, Edge, Irq));
        Edge = false;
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
        for (int i = 0; i < 4; i++) code[i] = Ram.Read(unchecked((ushort)(pc + i)));
        return Decoder.Decode(code);
    }
}
