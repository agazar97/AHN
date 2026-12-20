namespace Ahn8;

[Flags]
public enum Flags : byte
{
    None = 0, Z = 1, C = 2, N = 4, V = 8, I = 16
}

public enum CpuMode { Run, Halt, Illegal }
public enum StepKind { Retired, Reset, NmiEntry, IrqEntry, Wait, Fault, Stopped }
public readonly record struct Inputs(bool Reset = false, bool NmiEdge = false, bool Irq = false);
public readonly record struct StepResult(StepKind Kind, ushort Start, Instruction Instruction = default);

public sealed class CpuState
{
    private readonly byte[] registers = new byte[8];
    private Flags status;

    public Span<byte> R => registers;
    public ushort PC { get; set; }
    public ushort SP { get; set; } = 0xE000;
    public Flags Status
    {
        get => status;
        set => status = value & (Flags)0x1F;
    }
    public CpuMode Mode { get; internal set; }
    public bool NmiPending { get; internal set; }
    public bool NmiActive { get; internal set; }
    public long NestedDepth { get; internal set; }
    public ulong Retired { get; internal set; }

    public ushort Pair(int index)
    {
        int i = index * 2;
        return (ushort)(R[i] | R[i + 1] << 8);
    }

    public void SetPair(int index, ushort value)
    {
        int i = index * 2;
        R[i] = unchecked((byte)value);
        R[i + 1] = (byte)(value >> 8);
    }

    public CpuState Snapshot()
    {
        var copy=new CpuState{PC=PC,SP=SP,Status=Status,Mode=Mode,NmiPending=NmiPending,
            NmiActive=NmiActive,NestedDepth=NestedDepth,Retired=Retired};
        R.CopyTo(copy.R);
        return copy;
    }

    internal void Clear()
    {
        R.Clear(); // Deterministic emulator profile. Silicon reset leaves R0-R7 unspecified.
        SP = 0xE000;
        Status = Flags.None;
        Mode = CpuMode.Run;
        NmiPending = NmiActive = false;
        NestedDepth = 0;
        Retired = 0;
    }
}
