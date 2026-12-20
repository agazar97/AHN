namespace Ahn8;

public enum Selector { None, R, P, RR, PP, RP }
public enum Literal { None, Byte, Word, Address, Displacement }

public readonly record struct Format(Selector Selector, Literal Literal)
{
    public int Size => 1 + (Selector == Selector.None ? 0 : 1) + (Literal switch
    {
        Literal.None => 0,
        Literal.Word or Literal.Address => 2,
        _ => 1
    });

    public int Mask => Selector switch
    {
        Selector.R => 31, Selector.P => 63, Selector.RR => 3,
        Selector.PP => 15, Selector.RP => 7, _ => 0
    };
}

public enum DecodeError { None, ReservedOpcode, InvalidSelector, Truncated }

// Raw holds captured instruction bytes in fetch order, least significant first.
public readonly record struct Instruction(uint Raw, int Length, DecodeError Error)
{
    public Opcode Op => unchecked((Opcode)Raw);
    public byte Operand => unchecked((byte)(Raw >> 8));
    public int R => Operand >> 5;
    public int S => (Operand >> 2) & 7;
    public int P => Operand >> 6;
    public int Q => (Operand >> 4) & 3;
    public int Pointer => (Operand >> 3) & 3;
    public byte Last => unchecked((byte)(Raw >> (8 * (Length - 1))));
    public int Delta => unchecked((sbyte)Last);
    public ushort Word => unchecked((ushort)(Raw >> (8 * (Length - 2))));
    public byte ByteAt(int i) => i >= 0 && i < Length
        ? unchecked((byte)(Raw >> (8 * i))) : throw new ArgumentOutOfRangeException(nameof(i));
    public string Hex
    {
        get
        {
            var bytes = new string[Length];
            for (int i = 0; i < Length; i++) bytes[i] = ByteAt(i).ToString("X2");
            return string.Join(" ", bytes);
        }
    }

    public override string ToString()
    {
        if (Error != DecodeError.None) return $"<{Error}>";
        if (Length == 0) return "";
        Format f = Decoder.Describe(Op)!.Value;
        string reg = f.Selector switch
        {
            Selector.R or Selector.RR or Selector.RP => $"R{R}",
            Selector.P or Selector.PP => $"RP{P}",
            _ => ""
        };
        bool store = Op is Opcode.ST or Opcode.ST16 or Opcode.STX or Opcode.STX16
            or Opcode.STXI or Opcode.STXI16 or Opcode.STS or Opcode.STS16;
        string d = Delta >= 0 ? $"+{Delta}" : $"{Delta}";
        string rhs = f.Literal switch
        {
            Literal.Byte => $"0x{Last:X2}",
            Literal.Word => $"0x{Word:X4}",
            Literal.Address when reg.Length > 0 => $"[0x{Word:X4}]",
            Literal.Address => $"0x{Word:X4}",
            Literal.Displacement when f.Selector == Selector.RP => $"[RP{Pointer}{d}]",
            Literal.Displacement when f.Selector == Selector.PP => $"[RP{Q}{d}]",
            Literal.Displacement when reg.Length > 0 => $"[SP{d}]",
            Literal.Displacement => d,
            _ => f.Selector switch
            {
                Selector.RR => $"R{S}",
                Selector.RP => $"[RP{Pointer}]",
                Selector.PP when Op is Opcode.LDX16 or Opcode.STX16 => $"[RP{Q}]",
                Selector.PP => $"RP{Q}",
                _ => ""
            }
        };
        string args = reg.Length == 0 ? rhs : rhs.Length == 0 ? reg
            : store ? $"{rhs},{reg}" : $"{reg},{rhs}";
        return args.Length == 0 ? Op.ToString() : $"{Op} {args}";
    }
}

public static class Decoder
{
    private static readonly Format?[] Formats = Build();
    public static Format? Describe(Opcode op) => Formats[(byte)op];

    private static Format?[] Build()
    {
        var table = new Format?[256];
        foreach (var op in Enum.GetValues<Opcode>())
        {
            var sel = op switch
            {
                Opcode.MOV or Opcode.XCHG or Opcode.ADD or Opcode.ADC or Opcode.SUB or Opcode.SBC
                    or Opcode.CMP or Opcode.AND or Opcode.OR or Opcode.XOR or Opcode.TEST => Selector.RR,
                Opcode.MOV16 or Opcode.XCHG16 or Opcode.LDX16 or Opcode.STX16 or Opcode.LDXI16
                    or Opcode.STXI16 or Opcode.ADD16 or Opcode.ADC16 or Opcode.SUB16 or Opcode.SBC16
                    or Opcode.CMP16 => Selector.PP,
                Opcode.LDX or Opcode.STX or Opcode.LDXI or Opcode.STXI => Selector.RP,
                Opcode.LDI16 or Opcode.LD16 or Opcode.ST16 or Opcode.INC16 or Opcode.DEC16
                    or Opcode.PUSH16 or Opcode.POP16 or Opcode.LDS16 or Opcode.STS16 => Selector.P,
                Opcode.LDI or Opcode.LD or Opcode.ST or Opcode.INC or Opcode.DEC or Opcode.ADDI
                    or Opcode.SUBI or Opcode.NOT or Opcode.ANDI or Opcode.ORI or Opcode.XORI
                    or Opcode.SHL or Opcode.SHR or Opcode.SAR or Opcode.ROL or Opcode.ROR
                    or Opcode.RCL or Opcode.RCR or Opcode.PUSH or Opcode.POP or Opcode.LDS
                    or Opcode.STS => Selector.R,
                _ => Selector.None
            };
            var literal = op switch
            {
                Opcode.INT or Opcode.LDI or Opcode.ADDI or Opcode.SUBI or Opcode.ANDI
                    or Opcode.ORI or Opcode.XORI => Literal.Byte,
                Opcode.LDI16 or Opcode.SETSP => Literal.Word,
                Opcode.LD or Opcode.ST or Opcode.LD16 or Opcode.ST16 or Opcode.JMP or Opcode.CALL => Literal.Address,
                Opcode.LDXI or Opcode.STXI or Opcode.LDXI16 or Opcode.STXI16 or Opcode.CALLR
                    or Opcode.ADJSP or Opcode.LDS or Opcode.STS or Opcode.LDS16 or Opcode.STS16 => Literal.Displacement,
                _ when (byte)op is >= 0x71 and <= 0x81 => Literal.Displacement,
                _ => Literal.None
            };
            table[(byte)op] = new(sel, literal);
        }
        return table;
    }

    // Both live fetch and off-line disassembly stop on the first invalid byte.
    public static Instruction Decode(ReadOnlySpan<byte> bytes)
    {
        if (bytes.IsEmpty) return new(0, 0, DecodeError.Truncated);
        if (Formats[bytes[0]] is not { } f) return new(bytes[0], 1, DecodeError.ReservedOpcode);
        uint raw = bytes[0];
        for (int i = 1; i < f.Size; i++)
        {
            if (bytes.Length <= i) return new(raw, i, DecodeError.Truncated);
            raw |= (uint)bytes[i] << (8 * i);
            if (i == 1 && (bytes[i] & f.Mask) != 0) return new(raw, 2, DecodeError.InvalidSelector);
        }
        return new(raw, f.Size, DecodeError.None);
    }
}
