using Ahn8;
using Ahn8.Assembly;
using System.Text.Json;

internal static partial class Tests
{
    static void AssemblerTests(JsonElement cases)
    {
        foreach (var row in cases.EnumerateArray())
        {
            var asm = row.GetProperty("asm").GetString()!;
            var output = Assembler.Assemble(asm);
            Check(output.Image.SequenceEqual(Bytes(row.GetProperty("code"))), "Assembly mismatch " + asm);
        }
        foreach (string name in new[] { "countdown", "service" })
        {
            string path = Path.Combine(AppContext.BaseDirectory, "examples", name);
            string source = string.Join("\n", File.ReadAllLines(path + ".asm").Select(s => s.Split(';')[0]));
            Check(Assembler.Assemble(source).Image.SequenceEqual(File.ReadAllBytes(path + ".bin")), name + " without comments");
        }
        int count = 0;
        foreach (Opcode op in Enum.GetValues<Opcode>())
        {
            var f = Decoder.Describe(op)!.Value;
            for (int b = 0; b < (f.Mask == 0 ? 1 : 256); b++)
            {
                if ((b & f.Mask) != 0) continue;
                byte[] input = [(byte)op, (byte)b, 0x80, 0xFF];
                var instruction = Decoder.Decode(input);
                byte[] output = Assembler.Assemble(instruction.ToString()).Image;
                Check(output.SequenceEqual(input.Take(f.Size)), $"Round trip {instruction}");
                count++;
            }
        }
        static void Expect(string asm, string hex) =>
            Check(Assembler.Assemble(asm).Image.SequenceEqual(Convert.FromHexString(hex)), asm);
        Expect(".equ val, answer-1\n.equ answer,0b101011\nldi r7,VAL ; 00 BAD\n.word end\nend: halt", "11E02A050001");
        Expect("JR done\n.byte -1, 0x0F\ndone: JR -2", "7102FF0F71FE");
        Expect(".word -1, 0x1234, 12\n.byte 0b11111111", "FFFF34120C00FF");
        Expect("CALLR subr\nsubr: LDXI16 rp2,[rp1 - 128]\nRET", "91002A908004");
        Expect(".equ X, 3\nSTXI [RP2 + X],R3\nLDS16 RP0,[sp]", "297003A40000");
        var wrap = Assembler.Assemble("top: NOP\n.org 0xFFFE\nBNE top");
        Check(wrap.Image[65535] == 0 && wrap.Symbols["TOP"] == 0, "wrap across FFFF");
        Check(Assembler.Assemble("JR a\n.org 129\na: NOP").Image[1] == 127, "branch +127");
        Check(Assembler.Assemble("a: NOP\n.org 126\nJR a").Image[127] == 128, "branch -128");
        string[] failures =
        [
            "LDI R8,1", "LDI R0,256", "SUB R0,RP2", "MOV16 RP0,RP4", "X: NOP\nx: HALT",
            ".org 65535\n.word 1", "LDS R0,[RP0+2]", "LDX R0,[RP1+1]", "ST R0,[123]",
            "JR missing", "JR +128", "CALLR -129", "JR target\n.org 130\ntarget: NOP",
            "x: HALT\n.org 127\nJR x", ".equ x,y\n.equ y,x\nNOP", "LDI R0,",
            ".byte 1\n.org 0\nNOP", ".word 65536", "INT -1", ".byte 0b12", "FOO", "NOP R0",
            "HALT\nBAD", "LDXI R1,[RP1-129]", "0", "LDI R1,0x", "JMP 0x10000"
        ];
        foreach (var text in failures)
        {
            try { Assembler.Assemble(text); throw new Exception($"Should have rejected {text}"); }
            catch (AssemblyError e) { Check(e.Line > 0, "Source location"); }
        }
        Console.WriteLine($"PASS  344 assembly fixtures, {count} disassembly round trips, {failures.Length} rejection cases and both original binaries");
    }
}
