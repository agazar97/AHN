namespace Ahn8;

public sealed partial class Cpu
{
    private bool IsSet(Flags flag) => (State.Status & flag) != 0;

    private void Conditions(int result, int sign, bool carry, bool overflow)
    {
        Flags updated = State.Status & Flags.I;
        if (result == 0) updated |= Flags.Z;
        if (carry) updated |= Flags.C;
        if ((result & sign) != 0) updated |= Flags.N;
        if (overflow) updated |= Flags.V;
        State.Status = updated;
    }

    private void Arithmetic(Instruction i)
    {
        bool word = (byte)i.Op >= 0x40;
        bool unary = i.Op is Opcode.INC or Opcode.INC16 or Opcode.DEC or Opcode.DEC16;
        bool subtract = i.Op is Opcode.SUB or Opcode.SBC or Opcode.SUBI or Opcode.CMP or Opcode.DEC
            or Opcode.SUB16 or Opcode.SBC16 or Opcode.CMP16 or Opcode.DEC16;
        bool withCarry = i.Op is Opcode.ADC or Opcode.SBC or Opcode.ADC16 or Opcode.SBC16;
        int mask = word ? 0xFFFF : 0xFF;
        int sign = word ? 0x8000 : 0x80;
        int x = word ? State.Pair(i.P) : State.R[i.R];
        int y = unary ? 1 : i.Op is Opcode.ADDI or Opcode.SUBI ? i.Last
            : word ? State.Pair(i.Q) : State.R[i.S];
        int k = withCarry && IsSet(Flags.C) ? 1 : 0;
        int total = subtract ? x - y - k : x + y + k;
        int result = total & mask;

        // C denotes a borrow after subtraction, including y + k == mask + 1.
        bool carry = unary ? IsSet(Flags.C) : subtract ? total < 0 : total > mask;
        int signTest = subtract ? x ^ y : ~(x ^ y);
        bool overflow = (signTest & (x ^ result) & sign) != 0;
        Conditions(result, sign, carry, overflow);
        if (i.Op is Opcode.CMP or Opcode.CMP16) return;
        if (word) State.SetPair(i.P, (ushort)result);
        else State.R[i.R] = (byte)result;
    }

    private void LogicOrShift(Instruction i)
    {
        int x = State.R[i.R];
        int input = IsSet(Flags.C) ? 1 : 0;
        bool carry = i.Op switch
        {
            Opcode.SHL or Opcode.ROL or Opcode.RCL => (x & 128) != 0,
            Opcode.SHR or Opcode.SAR or Opcode.ROR or Opcode.RCR => (x & 1) != 0,
            _ => false
        };
        int value = i.Op switch
        {
            Opcode.AND or Opcode.TEST => x & State.R[i.S],
            Opcode.OR => x | State.R[i.S],
            Opcode.XOR => x ^ State.R[i.S],
            Opcode.NOT => ~x,
            Opcode.ANDI => x & i.Last,
            Opcode.ORI => x | i.Last,
            Opcode.XORI => x ^ i.Last,
            Opcode.SHL => x << 1,
            Opcode.SHR => x >> 1,
            Opcode.SAR => (x >> 1) | (x & 128),
            Opcode.ROL => (x << 1) | (x >> 7),
            Opcode.ROR => (x >> 1) | (x << 7),
            Opcode.RCL => (x << 1) | input,
            Opcode.RCR => (x >> 1) | (input << 7),
            _ => throw new InvalidOperationException()
        };
        byte result = U8(value);
        Conditions(result, 0x80, carry, false);
        if (i.Op != Opcode.TEST) State.R[i.R] = result;
    }

    private bool BranchTaken(Opcode op)
    {
        bool z = IsSet(Flags.Z), c = IsSet(Flags.C), n = IsSet(Flags.N), v = IsSet(Flags.V);
        return op switch
        {
            Opcode.JR => true,
            Opcode.BEQ => z, Opcode.BNE => !z,
            Opcode.BCS or Opcode.BLO => c,
            Opcode.BCC or Opcode.BHS => !c,
            Opcode.BMI => n, Opcode.BPL => !n,
            Opcode.BVS => v, Opcode.BVC => !v,
            Opcode.BGT => !z && n == v, Opcode.BLT => n != v,
            Opcode.BGE => n == v, Opcode.BLE => z || n != v,
            Opcode.BHI => !c && !z, Opcode.BLS => c || z,
            _ => throw new InvalidOperationException()
        };
    }
}
