using Ahn8;
using System.Text.Json;

internal static partial class Tests
{
    static int Main(string[] args)
    {
        try
        {
            if(args.Contains("--irq-only")){IrqFirmwareTests();return 0;}
            if(args.Contains("--boot-only")){BootFirmwareTests();return 0;}
            string path = Path.Combine(AppContext.BaseDirectory, "AHN-8_ISA_Test_Vectors_v1.0.json");
            using var json = JsonDocument.Parse(File.ReadAllBytes(path));
            var root = json.RootElement;
            Catalog(root.GetProperty("opcodes"));
            Vectors(root.GetProperty("cases"), root.GetProperty("illegal"));
            Arithmetic();
            Shifts();
            Branches();
            Integration();
            SystemMemoryTests();
            VideoTests();
            AudioTests();
            TimerPicTests();
            InputTests();
            StorageTests();
            GpioTests();
            CompleteSystemIntegration();
            BootFirmwareTests();
            IrqFirmwareTests();
            IonSentinelTest();
            AssemblerTests(root.GetProperty("cases"));
            Console.WriteLine("All AHN-8 checks passed.");
            return 0;
        }
        catch (Exception ex)
        {
            Console.Error.WriteLine(ex);
            return 1;
        }
    }

    static void Check(bool ok, string detail)
    {
        if (!ok) throw new InvalidOperationException(detail);
    }

    static byte[] Bytes(JsonElement array) => array.EnumerateArray().Select(e => e.GetByte()).ToArray();

    static void Catalog(JsonElement catalog)
    {
        int valid = 0, invalid = 0, reserved = 0;
        Check(catalog.GetArrayLength() == 86 && Enum.GetValues<Opcode>().Length == 86, "Opcode count");
        var defs = catalog.EnumerateArray().ToDictionary(row => row.GetProperty("opcode").GetInt32());
        for (int op = 0; op < 256; op++)
        {
            var format = Decoder.Describe((Opcode)op);
            if (!defs.TryGetValue(op, out var item))
            {
                Check(format is null && Decoder.Decode([(byte)op]).Error == DecodeError.ReservedOpcode, $"Reserved {op:X2}");
                reserved++;
                continue;
            }
            Format f = format ?? throw new Exception($"Missing {op:X2}");
            string name = item.GetProperty("syntax").GetString()!.Split(' ')[0];
            Check(((Opcode)op).ToString() == name && f.Size == item.GetProperty("size").GetInt32(), name);
            string fields = string.Join(" ", item.GetProperty("fields").EnumerateArray().Select(e => e.GetString()));
            string lit = f.Literal switch
            {
                Literal.Byte => "b", Literal.Word => "w", Literal.Address => "a",
                Literal.Displacement => "d", _ => ""
            };
            string selector = f.Selector == Selector.None ? "" : f.Selector.ToString();
            Check(fields == $"{selector} {lit}".Trim(), name + " fields");
            var mask = item.GetProperty("reserved_mask");
            Check(f.Mask == (mask.ValueKind == JsonValueKind.Null ? 0 : mask.GetInt32()), name + " mask");
            if (f.Mask == 0) continue;
            var ram = new FlatRam();
            var cpu = new Cpu(ram);
            ram.Bytes[0] = (byte)op;
            for (int sel = 0; sel < 256; sel++)
            {
                byte[] bytes = [(byte)op, (byte)sel, 0xFF, 0xFF];
                var decoded = Decoder.Decode(bytes);
                if ((sel & mask.GetInt32()) == 0)
                {
                    Check(decoded.Length == f.Size && decoded.Error == DecodeError.None, name);
                    for (int cut = 0; cut < f.Size; cut++)
                        Check(Decoder.Decode(bytes.AsSpan(0, cut)).Error == DecodeError.Truncated, name);
                    valid++;
                }
                else
                {
                    Check(decoded.Length == 2 && decoded.Error == DecodeError.InvalidSelector, name);
                    cpu.Reset();
                    cpu.State.PC = 0;
                    ram.Bytes[1] = (byte)sel;
                    Check(cpu.Step().Kind == StepKind.Fault && cpu.State.PC == 2, name + " selector fault");
                    invalid++;
                }
            }
        }
        Check(valid == 1220 && invalid == 13372 && reserved == 170, "Decoder counts");
        Console.WriteLine($"PASS  86 opcode definitions, {reserved} reserved, {valid} legal and {invalid} invalid selectors");
    }

    static void Vectors(JsonElement cases, JsonElement illegal)
    {
        Check(cases.GetArrayLength() == 344 && illegal.GetArrayLength() == 412, "Fixture counts");
        var seen = new HashSet<byte>();
        foreach (var row in cases.EnumerateArray())
        {
            var ram = new FlatRam();
            var cpu = new Cpu(ram);
            CpuState s = cpu.State;
            string id = row.GetProperty("id").GetString()!;
            var before = row.GetProperty("before");
            s.PC = before.GetProperty("pc").GetUInt16();
            s.SP = before.GetProperty("sp").GetUInt16();
            s.Status = (Flags)before.GetProperty("flags").GetByte();
            Bytes(before.GetProperty("r")).CopyTo(s.R);
            foreach (var m in row.GetProperty("memory").EnumerateArray())
                ram.Write(m[0].GetUInt16(), m[1].GetByte());
            byte[] code = Bytes(row.GetProperty("code"));
            seen.Add(code[0]);
            List<Transfer> expected = [], actual = [];
            for (int j = 0; j < code.Length; j++)
            {
                ushort a = unchecked((ushort)(s.PC + j));
                ram.Write(a, code[j]);
                expected.Add(new(TransferKind.Fetch, a, code[j]));
            }
            byte[] image = ram.Bytes.ToArray();
            foreach (var bus in row.GetProperty("data").EnumerateArray())
            {
                var kind = bus[0].GetString() == "W" ? TransferKind.Write : TransferKind.Read;
                ushort a = bus[1].GetUInt16();
                byte b = bus[2].GetByte();
                expected.Add(new(kind, a, b));
                if (kind == TransferKind.Write) image[a] = b;
            }
            cpu.Transferred += actual.Add;
            var result = cpu.Step();
            Check(result.Kind == StepKind.Retired && s.Retired == 1, id + " retirement");
            Check(result.Instruction.ToString() == row.GetProperty("asm").GetString(), $"{id} disassembly {result.Instruction}");
            Check(actual.SequenceEqual(expected), $"{id} bus {string.Join(" ", actual)} expected {string.Join(" ", expected)}");
            Check(ram.Bytes.SequenceEqual(image), id + " RAM");
            var after = row.GetProperty("after");
            Check(s.PC == after.GetProperty("pc").GetUInt16(), id + " PC");
            Check(s.SP == after.GetProperty("sp").GetUInt16(), id + " SP");
            Check((byte)s.Status == after.GetProperty("flags").GetByte(), id + " FLAGS");
            Check(s.R.SequenceEqual(Bytes(after.GetProperty("r"))), id + " registers");
            Check(s.Mode.ToString().ToLowerInvariant() == after.GetProperty("mode").GetString(), id + " mode");
        }
        Check(seen.Count == 86, "Opcode coverage");
        foreach (var row in illegal.EnumerateArray())
        {
            var ram = new FlatRam();
            var cpu = new Cpu(ram);
            var s = cpu.State;
            s.PC = row.GetProperty("start").GetUInt16();
            s.Status = Flags.Z | Flags.I;
            s.R.Fill(0x55);
            byte[] prefix = Bytes(row.GetProperty("code"));
            string id = Convert.ToHexString(prefix);
            var expected = new List<Transfer>();
            var actual = new List<Transfer>();
            cpu.Transferred += actual.Add;
            for (int j = 0; j < prefix.Length; j++)
            {
                ushort a = unchecked((ushort)(s.PC + j));
                ram.Write(a, prefix[j]);
                expected.Add(new(TransferKind.Fetch, a, prefix[j]));
            }
            Check(cpu.Step().Kind == StepKind.Fault && s.Mode == CpuMode.Illegal, id + " fault");
            Check(cpu.Step(new(NmiEdge: true, Irq: true)).Kind == StepKind.Stopped, id + " sticky fault");
            Check(actual.SequenceEqual(expected) && s.PC == row.GetProperty("halt_pc").GetUInt16(), id + " overfetch");
            Check(s.Retired == 0 && s.R.IndexOfAnyExcept((byte)0x55) == -1 && s.SP == 0xE000 &&
                  s.Status == (Flags.Z | Flags.I) && !s.NmiPending, id + " side effect");
            Check(cpu.Reset().Kind == StepKind.Reset && s.Mode == CpuMode.Run, id + " reset");
        }
        Console.WriteLine("PASS  344 instruction vectors including disassembly, state, RAM and bus trace, 412 illegal prefixes");
    }
}
