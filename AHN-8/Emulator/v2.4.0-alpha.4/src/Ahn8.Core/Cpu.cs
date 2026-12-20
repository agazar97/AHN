namespace Ahn8;

// Single-threaded boundary interpreter. Inject logical input levels at Step().
public sealed partial class Cpu(IBus bus)
{
    public CpuState State { get; } = new();
    public event Action<Transfer>? Transferred;

    private static byte U8(int value) => unchecked((byte)value);
    private static ushort U16(int value) => unchecked((ushort)value);

    private byte Read(ushort address, TransferKind kind = TransferKind.Read)
    {
        byte value = bus.Read(address);
        Transferred?.Invoke(new(kind, address, value));
        return value;
    }

    private void Write(ushort address, byte value)
    {
        bus.Write(address, value);
        Transferred?.Invoke(new(TransferKind.Write, address, value));
    }

    private ushort ReadWord(ushort address)
    {
        byte lo = Read(address);
        byte hi = Read(U16(address + 1));
        return (ushort)(lo | hi << 8);
    }

    private void WriteWord(ushort address, ushort value)
    {
        Write(address, U8(value));
        Write(U16(address + 1), U8(value >> 8));
    }

    private void Push(byte value)
    {
        State.SP = U16(State.SP - 1);
        Write(State.SP, value);
    }

    private byte Pop()
    {
        byte value = Read(State.SP);
        State.SP = U16(State.SP + 1);
        return value;
    }

    private void PushWord(ushort value)
    {
        Push(U8(value >> 8));
        Push(U8(value));
    }

    private ushort PopWord()
    {
        byte lo = Pop();
        return (ushort)(lo | Pop() << 8);
    }

    private void Enter(ushort vector, bool nmi = false)
    {
        PushWord(State.PC);
        Push((byte)State.Status);
        State.Status &= ~Flags.I;
        if (nmi)
        {
            State.NmiActive = true;
            State.NestedDepth = 0;
        }
        else if (State.NmiActive)
        {
            State.NestedDepth++;
        }
        State.PC = ReadWord(vector);
        State.Mode = CpuMode.Run;
    }

    private void ReturnFromInterrupt()
    {
        byte saved = Pop();
        ushort pc = PopWord();
        State.Status = (Flags)saved;
        State.PC = pc;
        // An inner INT or IRQ must not release the enclosing NMI.
        if (State.NestedDepth > 0) State.NestedDepth--;
        else State.NmiActive = false;
    }

    public StepResult Reset() => Step(new(Reset: true));

    public StepResult Step(Inputs inputs = default)
    {
        ushort start = State.PC;
        if (inputs.Reset)
        {
            State.Clear();
            State.PC = ReadWord(0);
            return new(StepKind.Reset, start);
        }
        if (State.Mode == CpuMode.Illegal) return new(StepKind.Stopped, start);

        State.NmiPending |= inputs.NmiEdge;
        if (State.NmiPending && !State.NmiActive)
        {
            State.NmiPending = false;
            Enter(2, nmi: true);
            return new(StepKind.NmiEntry, start);
        }
        if (inputs.Irq && IsSet(Flags.I))
        {
            Enter(4);
            return new(StepKind.IrqEntry, start);
        }
        if (State.Mode == CpuMode.Halt) return new(StepKind.Wait, start);

        // Decode incrementally to avoid fetching a literal after an invalid selector.
        Span<byte> bytes = stackalloc byte[4];
        int length = 0;
        Instruction inst;
        do
        {
            bytes[length++] = Read(State.PC, TransferKind.Fetch);
            State.PC = U16(State.PC + 1);
            inst = Decoder.Decode(bytes[..length]);
        } while (inst.Error == DecodeError.Truncated);

        if (inst.Error != DecodeError.None)
        {
            State.Mode = CpuMode.Illegal;
            return new(StepKind.Fault, start, inst);
        }
        Execute(inst);
        State.Retired++;
        return new(StepKind.Retired, start, inst);
    }

    private void Execute(Instruction i)
    {
        var r = State.R;
        switch (i.Op)
        {
            case Opcode.NOP: break;
            case Opcode.HALT: State.Mode = CpuMode.Halt; break;
            case Opcode.EI: State.Status |= Flags.I; break;
            case Opcode.DI: State.Status &= ~Flags.I; break;
            case Opcode.RET: State.PC = PopWord(); break;
            case Opcode.RETI: ReturnFromInterrupt(); break;
            case Opcode.INT: Enter((ushort)(6 + 2 * i.Last)); break;

            case Opcode.MOV: r[i.R] = r[i.S]; break;
            case Opcode.LDI: r[i.R] = i.Last; break;
            case Opcode.MOV16: State.SetPair(i.P, State.Pair(i.Q)); break;
            case Opcode.LDI16: State.SetPair(i.P, i.Word); break;
            case Opcode.XCHG: (r[i.R], r[i.S]) = (r[i.S], r[i.R]); break;
            case Opcode.XCHG16:
                ushort old = State.Pair(i.P);
                State.SetPair(i.P, State.Pair(i.Q));
                State.SetPair(i.Q, old);
                break;

            case Opcode.LD: case Opcode.ST: case Opcode.LDX: case Opcode.STX:
            case Opcode.LD16: case Opcode.ST16: case Opcode.LDX16: case Opcode.STX16:
            case Opcode.LDXI: case Opcode.STXI: case Opcode.LDXI16: case Opcode.STXI16:
            case Opcode.LDS: case Opcode.STS: case Opcode.LDS16: case Opcode.STS16:
                Memory(i);
                break;

            case Opcode.JMP: State.PC = i.Word; break;
            case Opcode.CALL: PushWord(State.PC); State.PC = i.Word; break;
            case Opcode.CALLR: PushWord(State.PC); State.PC = U16(State.PC + i.Delta); break;
            case Opcode.PUSH: Push(r[i.R]); break;
            case Opcode.POP: r[i.R] = Pop(); break;
            case Opcode.PUSH16: PushWord(State.Pair(i.P)); break;
            case Opcode.POP16: State.SetPair(i.P, PopWord()); break;
            case Opcode.SETSP: State.SP = i.Word; break;
            case Opcode.ADJSP: State.SP = U16(State.SP + i.Delta); break;
            default:
                switch ((byte)i.Op)
                {
                    case >= 0x30 and <= 0x46: Arithmetic(i); break;
                    case >= 0x50 and <= 0x66: LogicOrShift(i); break;
                    case >= 0x71 and <= 0x81:
                        if (BranchTaken(i.Op)) State.PC = U16(State.PC + i.Delta);
                        break;
                    default: throw new InvalidOperationException($"Missing implementation for {i.Op}");
                }
                break;
        }
    }

    private void Memory(Instruction i)
    {
        // Snapshot the complete address before modifying any overlapping register.
        ushort address = i.Op switch
        {
            Opcode.LD or Opcode.ST or Opcode.LD16 or Opcode.ST16 => i.Word,
            Opcode.LDX or Opcode.STX => State.Pair(i.Pointer),
            Opcode.LDX16 or Opcode.STX16 => State.Pair(i.Q),
            Opcode.LDXI or Opcode.STXI => U16(State.Pair(i.Pointer) + i.Delta),
            Opcode.LDXI16 or Opcode.STXI16 => U16(State.Pair(i.Q) + i.Delta),
            Opcode.LDS or Opcode.STS or Opcode.LDS16 or Opcode.STS16 => U16(State.SP + i.Delta),
            _ => throw new InvalidOperationException()
        };
        switch (i.Op)
        {
            case Opcode.LD: case Opcode.LDX: case Opcode.LDXI: case Opcode.LDS:
                State.R[i.R] = Read(address);
                break;
            case Opcode.ST: case Opcode.STX: case Opcode.STXI: case Opcode.STS:
                Write(address, State.R[i.R]);
                break;
            case Opcode.LD16: case Opcode.LDX16: case Opcode.LDXI16: case Opcode.LDS16:
                State.SetPair(i.P, ReadWord(address));
                break;
            default:
                WriteWord(address, State.Pair(i.P));
                break;
        }
    }
}
