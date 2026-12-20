using Ahn8;

internal static partial class Tests
{
    static void Arithmetic()
    {
        var ram = new FlatRam();
        var cpu = new Cpu(ram);
        CpuState s = cpu.State;
        int count = 0;
        void Verify(int op, int x, int y, int c, int bits, int d, int src)
        {
            int mask = (1 << bits) - 1, h = 1 << (bits - 1);
            bool sub = op is 2 or 3 or 5 or 6;
            bool unary = op is 4 or 5;
            if (unary) y = 1;
            int k = op is 1 or 3 ? c : 0;
            int total = sub ? x - y - k : x + y + k;
            // Independent oracle uses signed mathematical range, not the bitwise formula.
            int sx = (x ^ h) - h, sy = (y ^ h) - h;
            int signed = sub ? sx - sy - k : sx + sy + k;
            bool carry = unary ? c != 0 : total < 0 || total > mask;
            int r = total & mask;
            int flags = 16 + (signed < -h || signed >= h ? 8 : 0) + (r >= h ? 4 : 0)
                + (carry ? 2 : 0) + (r == 0 ? 1 : 0);
            bool word = bits == 16;
            ram.Bytes[0] = (byte)((word ? 0x40 : 0x30) + op);
            ram.Bytes[1] = (byte)((d << (word ? 6 : 5)) | (unary ? 0 : src << (word ? 4 : 2)));
            s.PC = 0;
            s.Status = (Flags)(0x1D | c << 1);
            if (word)
            {
                s.SetPair(d, (ushort)x);
                if (!unary) s.SetPair(src, (ushort)y);
            }
            else
            {
                s.R[d] = (byte)x;
                if (!unary) s.R[src] = (byte)y;
            }
            cpu.Step();
            int actual = word ? s.Pair(d) : s.R[d];
            if (actual != (op == 6 ? x : r) || (int)s.Status != flags || s.PC != 2)
                throw new Exception($"ALU {ram.Bytes[0]:X2} x={x} y={y} carry={c}");
            count++;
        }

        for (int op = 0; op <= 6; op++)
        for (int c = 0; c <= 1; c++)
        for (int a = 0; a <= 255; a++)
        for (int b = 0; b < (op is 4 or 5 ? 1 : 256); b++)
            Verify(op, a, b, c, 8, 0, 1);

        int[] values = [0, 1, 0x7F, 0x80, 0xFF, 0x100, 0x7FFF, 0x8000, 0xFF00, 0xFFFE, 0xFFFF];
        for (int op = 0; op <= 6; op++)
        for (int c = 0; c <= 1; c++)
        for (int d = 0; d < 4; d++)
        foreach (int a in values)
        {
            if (op is 4 or 5) Verify(op, a, 1, c, 16, d, 0);
            else for (int src = 0; src < 4; src++)
                foreach (int b in values)
                    if (d != src || a == b) Verify(op, a, b, c, 16, d, src);
        }
        Console.WriteLine($"PASS  {count} byte and word arithmetic cases");
    }

    static void Shifts()
    {
        var ram = new FlatRam();
        var cpu = new Cpu(ram);
        var s = cpu.State;
        int count = 0;
        for (int op = 0; op < 7; op++)
        for (int x = 0; x < 256; x++)
        for (int c = 0; c < 2; c++)
        {
            int high = x / 128, low = x % 2;
            int left = (x * 2) % 256, right = x / 2;
            int r = op switch
            {
                0 => left, 1 => right, 2 => right + high * 128, 3 => left + high,
                4 => right + low * 128, 5 => left + c, _ => right + c * 128
            };
            int flags = 16 + 2 * (op is 0 or 3 or 5 ? high : low) + (r == 0 ? 1 : 0) + (r >= 128 ? 4 : 0);
            ram.Bytes[0] = (byte)(96 + op);
            s.PC = 0;
            s.Status = (Flags)(0x18 | c * 2);
            s.R[0] = (byte)x;
            cpu.Step();
            Check(s.R[0] == r && (int)s.Status == flags, "Shift/rotate failure");
            count++;
        }
        Console.WriteLine($"PASS  {count} shift and rotate cases");
    }

    static void Branches()
    {
        var ram = new FlatRam();
        var cpu = new Cpu(ram);
        var s = cpu.State;
        int count = 0;
        for (int f = 0; f < 32; f++)
        {
            bool z = (f & 1) != 0, c = (f & 2) != 0, n = (f & 4) != 0, v = (f & 8) != 0;
            bool lt = n ^ v;
            bool[] truth = [z,!z,c,!c,n,!n,v,!v,!(z || lt),lt,!lt,z || lt,!(c || z),c || z,!c,c];
            for (int i = 0; i < 16; i++)
            for (int disp = -128; disp <= 127; disp++)
            {
                ram.Bytes[65534] = (byte)(114 + i);
                ram.Bytes[65535] = unchecked((byte)disp);
                s.PC = 65534;
                s.Status = (Flags)f;
                cpu.Step();
                Check(s.PC == (truth[i] ? disp & 65535 : 0) && (int)s.Status == f, "Branch failure");
                count++;
            }
        }
        Console.WriteLine($"PASS  {count} conditional branch cases across PC wrap");
    }
}
