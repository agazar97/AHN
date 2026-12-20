using System.Globalization;
using System.Text;
using System.Text.RegularExpressions;

namespace Ahn8.Assembly;

public sealed class AssemblyError(int line, string message) : Exception($"Line {line}: {message}")
{
    public int Line { get; } = line;
}

public sealed record ListingRow(int Line, ushort Address, byte[] Bytes, string Source, bool Instruction)
{
    public string Hex => string.Join(" ", Bytes.Select(b => b.ToString("X2")));
}

public sealed record AssemblyResult(byte[] Image, IReadOnlyList<ListingRow> Listing,
    IReadOnlyDictionary<string, int> Symbols)
{
    public string SymbolTable => string.Join(Environment.NewLine,
        Symbols.OrderBy(pair => pair.Key, StringComparer.OrdinalIgnoreCase)
            .Select(pair => $"{pair.Key} = {(pair.Value < 0 ? pair.Value.ToString() : $"0x{pair.Value:X4}")}"));

    public string ListingText()
    {
        var text = new StringBuilder("Line  Addr  Bytes        Source").AppendLine();
        foreach (var row in Listing)
            text.AppendLine($"{row.Line,4}  {row.Address:X4}  {row.Hex,-11}  {row.Source}");
        return text.AppendLine().AppendLine("Symbols").AppendLine(SymbolTable).ToString();
    }
}

public static class Assembler
{
    public static AssemblyResult Assemble(string source) => new Builder().Build(source);
    public static ObjectFile AssembleObject(string source,string name="module.asm") =>
        new Builder(true).BuildObject(source,name);

    private sealed record Statement(int Line, int Address, string Source, string[] Args, Opcode? Op, int Size);
    private static readonly Regex Name = new(@"^[A-Za-z_][A-Za-z_0-9]*$");
    private static readonly Regex Register = new(@"^(R[0-7]|RP[0-3]|SP|PC|FLAGS)$", RegexOptions.IgnoreCase);
    private static readonly Regex Indexed = new(@"^(SP|RP[0-3])\s*([+-].+)?$", RegexOptions.IgnoreCase);
    private static readonly Regex Term = new(@"\G\s*([+-]?)\s*(0[xX][0-9A-Fa-f]+|0[bB][01]+|[0-9]+|[A-Za-z_][A-Za-z_0-9]*)");
    private static readonly Dictionary<string, Opcode> Opcodes =
        Enum.GetValues<Opcode>().ToDictionary(o => o.ToString(), StringComparer.OrdinalIgnoreCase);

    private sealed class Builder(bool relocatable = false)
    {
        private readonly Dictionary<string, int> symbols = new(StringComparer.OrdinalIgnoreCase);
        private readonly Dictionary<string, (int Line, string Expr)> constants = new(StringComparer.OrdinalIgnoreCase);
        private readonly HashSet<string> resolving = new(StringComparer.OrdinalIgnoreCase);
        private readonly List<Statement> statements = [];
        private int line;
        private int location;
        private int textLocation, bssLocation;
        private ObjectSection section = ObjectSection.Text;
        private readonly Dictionary<string,ObjectSection> sections = new(StringComparer.OrdinalIgnoreCase);
        private readonly HashSet<string> globals = new(StringComparer.OrdinalIgnoreCase);
        private readonly HashSet<string> externals = new(StringComparer.OrdinalIgnoreCase);
        private readonly List<Relocation> relocations = [];

        private void ReadSource(string source)
        {
            using var input = new StringReader(source);
            while (input.ReadLine() is { } raw) { line++; Parse(raw); }
            foreach (var key in constants.Keys) Resolve(key);
        }

        public ObjectFile BuildObject(string source,string name)
        {
            ReadSource(source);
            if (section == ObjectSection.Text) textLocation = location; else bssLocation = location;
            foreach (var g in globals)
                if (!symbols.ContainsKey(g)) throw Error($"Export '{g}' is not defined.");
            foreach (var e in externals)
                if (symbols.ContainsKey(e) || globals.Contains(e)) throw Error($"Import '{e}' is also defined.");
            var image = new byte[textLocation];
            List<ObjectLine> listing = [];
            foreach (var st in statements)
            {
                line = st.Line;
                byte[] bytes = st.Op is Opcode op ? Encode(st,op) : Data(st);
                bytes.CopyTo(image,st.Address);
                listing.Add(new(st.Address,st.Size,st.Op.HasValue,st.Source,st.Line));
            }
            var syms = symbols.Select(s=>new ObjectSymbol(s.Key,sections.GetValueOrDefault(s.Key,ObjectSection.Absolute),s.Value,globals.Contains(s.Key)))
                .Concat(externals.Select(e=>new ObjectSymbol(e,ObjectSection.Undefined,0,true))).ToArray();
            ObjectFile obj = new(name,image,bssLocation,syms,relocations.ToArray(),listing.ToArray(),AssemblySource:source);
            obj.Validate();
            return obj;
        }

        private void SwitchSection(ObjectSection next)
        {
            if (section == ObjectSection.Text) textLocation = location; else bssLocation = location;
            section = next;
            location = section == ObjectSection.Text ? textLocation : bssLocation;
        }

        private void Declare(string key, HashSet<string> names)
        {
            if (!Name.IsMatch(key) || Register.IsMatch(key)) throw Error($"Invalid or reserved symbol '{key}'.");
            names.Add(key);
        }

        // Object operands may be absolute or a single relocatable symbol plus a signed addend.
        // Same-section label differences are absolute. No relocation can change instruction size.
        private int Operand(string expr,int offset,RelocationKind kind,bool target = false)
        {
            if (!relocatable) return Eval(expr);
            Dictionary<string,int> terms = new(StringComparer.OrdinalIgnoreCase);
            long add = 0;
            if (expr.Length == 0) throw Error("Expected an expression.");
            for (int i=0;i<expr.Length;)
            {
                var m = Term.Match(expr,i);
                if (!m.Success || i!=0 && m.Groups[1].Length==0) throw Error($"Invalid expression '{expr}'.");
                string t=m.Groups[2].Value;
                int sign=m.Groups[1].Value=="-"?-1:1;
                if (Name.IsMatch(t) && (sections.ContainsKey(t)||externals.Contains(t)))
                    terms[t]=terms.GetValueOrDefault(t)+sign;
                else add += (long)sign*Eval(t);
                i+=m.Length;
            }
            foreach (var k in terms.Where(t=>t.Value==0).Select(t=>t.Key).ToArray()) terms.Remove(k);
            if (terms.Count==2)
            {
                var p=terms.First(); var q=terms.Last();
                if (p.Value+q.Value==0 && Math.Abs(p.Value)==1 && sections.TryGetValue(p.Key,out var a) &&
                    sections.TryGetValue(q.Key,out var b) && a==b)
                {
                    add+=(long)p.Value*symbols[p.Key]+(long)q.Value*symbols[q.Key]; terms.Clear();
                }
            }
            if (add<int.MinValue||add>int.MaxValue) throw Error("Expression addend overflows.");
            if (terms.Count==0 && !target) return (int)add;
            if (terms.Count>1||terms.Count==1&&terms.First().Value!=1)
                throw Error("Expected a single relocatable symbol plus an absolute addend.");
            relocations.Add(new(offset,target?RelocationKind.Relative:kind,terms.Count==0?null:terms.First().Key,(int)add,line));
            return target ? offset+1 : 0;
        }

        private AssemblyError Error(string message) => new(line, message);

        public AssemblyResult Build(string source)
        {
            // Pass one determines symbol addresses without evaluating forward operands.
            using var input = new StringReader(source);
            while (input.ReadLine() is { } raw)
            {
                line++;
                Parse(raw);
            }
            foreach (var key in constants.Keys) Resolve(key);
            if (statements.Count == 0) throw Error("No code or data to emit.");

            // Pass two resolves expressions and refuses to overwrite an earlier region.
            var image = new byte[statements.Max(st => st.Address + st.Size)];
            int[] owner = new int[image.Length];
            List<ListingRow> listing = [];
            foreach (var st in statements)
            {
                line = st.Line;
                byte[] bytes = st.Op is Opcode op ? Encode(st, op) : Data(st);
                if (bytes.Length != st.Size) throw new InvalidOperationException("Inconsistent instruction size.");
                for (int i = 0; i < bytes.Length; i++)
                {
                    int a = st.Address + i;
                    if (owner[a] != 0) throw Error($"Address 0x{a:X4} overlaps line {owner[a]}.");
                    owner[a] = line;
                    image[a] = bytes[i];
                }
                listing.Add(new(line, (ushort)st.Address, bytes, st.Source, st.Op.HasValue));
            }
            return new(image, listing, symbols);
        }

        private void Define(string key, string? expression = null)
        {
            if (!Name.IsMatch(key) || Register.IsMatch(key))
                throw Error($"Invalid or reserved symbol '{key}'.");
            if (symbols.ContainsKey(key) || constants.ContainsKey(key))
                throw Error($"Duplicate symbol '{key}'.");
            if (expression != null) constants.Add(key, (line, expression));
            else
            {
                symbols.Add(key, Range(location, 0, 65535, "Label address"));
                if (relocatable) sections.Add(key,section);
            }
        }

        private void Parse(string raw)
        {
            string code = raw.Split(';', 2)[0].Trim();
            int colon = code.IndexOf(':');
            if (colon >= 0)
            {
                Define(code[..colon].Trim());
                code = code[(colon + 1)..].Trim();
            }
            if (code.Length == 0) return;
            string[] parts = code.Split((char[]?)null, 2, StringSplitOptions.RemoveEmptyEntries);
            string token = parts[0].ToUpperInvariant();
            string[] args = parts.Length == 1 ? [] : parts[1].Split(',', StringSplitOptions.TrimEntries);
            if (args.Any(a => a.Length == 0)) throw Error("Missing operand next to comma.");
            Opcode? op = null;
            int size;
            switch (token)
            {
                case ".SECTION" when relocatable:
                    Require(args,1,token);
                    SwitchSection(args[0].ToUpperInvariant() switch { ".TEXT" or "TEXT" or ".RODATA" or "RODATA" => ObjectSection.Text,
                        ".BSS" or "BSS" => ObjectSection.Bss, _ => throw Error("Use .section .text or .section .bss.") });
                    return;
                case ".TEXT" or ".RODATA" or ".BSS" when relocatable:
                    Require(args,0,token); SwitchSection(token==".BSS"?ObjectSection.Bss:ObjectSection.Text); return;
                case ".GLOBAL" or ".EXTERN" when relocatable:
                    if (args.Length==0) throw Error("Expected at least one symbol.");
                    foreach(var name in args) Declare(name,token==".GLOBAL"?globals:externals);
                    return;
                case ".SPACE" when relocatable:
                    if(section!=ObjectSection.Bss) throw Error(".space is supported only in .bss.");
                    Require(args,1,token); location+=Range(Eval(args[0]),0,8192-location,"BSS allocation");
                    return;
                case ".ORG":
                    if (relocatable) throw Error(".org is only for flat binary assembly.");
                    Require(args, 1, token);
                    location = Range(Eval(args[0]), 0, 65535, "Origin");
                    return;
                case ".EQU":
                    Require(args, 2, token);
                    Define(args[0], args[1]);
                    return;
                case ".BYTE": case ".WORD":
                    if (args.Length == 0) throw Error($"{token} needs at least one value.");
                    size = args.Length * (token == ".WORD" ? 2 : 1);
                    break;
                default:
                    if (!Opcodes.TryGetValue(token, out var found)) throw Error($"Unknown mnemonic or directive '{token}'.");
                    op = found;
                    size = Decoder.Describe(found)!.Value.Size;
                    break;
            }
            if (relocatable && (section != ObjectSection.Text || location+size>0x7000))
                throw Error(section!=ObjectSection.Text?"Only labels and .space can allocate .bss.":"ROM section exceeds 28 KiB.");
            if (size > FlatRam.Size - location) throw Error("Output crosses the 64 KiB address limit.");
            statements.Add(new(line, location, raw, args, op, size));
            location += size;
        }

        private void Require(string[] args, int count, string op)
        {
            if (args.Length != count) throw Error($"{op} expects {count} operand(s), received {args.Length}.");
        }

        private int Resolve(string key)
        {
            if (symbols.TryGetValue(key, out int value))
            {
                if(relocatable && sections.ContainsKey(key)) throw Error(".equ and .space require absolute constants.");
                return value;
            }
            if (!constants.TryGetValue(key, out var def)) throw Error($"Undefined symbol '{key}'.");
            if (!resolving.Add(key)) throw Error($"Circular definition involving '{key}'.");
            if (resolving.Count > 128) throw Error("Constant dependency chain exceeds 128 definitions.");
            int caller = line;
            line = def.Line;
            value = Eval(def.Expr);
            symbols[key] = value;
            line = caller;
            resolving.Remove(key);
            return value;
        }

        private int Eval(string expr)
        {
            int value = 0;
            if (expr.Length == 0) throw Error("Expected an expression.");
            for (int i = 0; i < expr.Length;)
            {
                var m = Term.Match(expr, i);
                if (!m.Success || (i != 0 && m.Groups[1].Length == 0)) throw Error($"Invalid expression '{expr}'.");
                string t = m.Groups[2].Value;
                int radix = t.StartsWith("0x", StringComparison.OrdinalIgnoreCase) ? 16
                    : t.StartsWith("0b", StringComparison.OrdinalIgnoreCase) ? 2 : 10;
                long part;
                if (Name.IsMatch(t)) part = Resolve(t);
                else
                {
                    try { part = Convert.ToInt64(radix == 10 ? t : t[2..], radix); }
                    catch (Exception ex) when (ex is OverflowException or FormatException)
                    { throw Error($"Invalid number '{t}'."); }
                    if (part is < 0 or > int.MaxValue) throw Error($"Literal '{t}' is too large.");
                }
                long total = (long)value + (m.Groups[1].Value == "-" ? -part : part);
                if (total is < int.MinValue or > int.MaxValue) throw Error($"Expression '{expr}' overflows.");
                value = (int)total;
                i += m.Length;
            }
            return value;
        }

        private int Range(int v, int lo, int hi, string kind)
        {
            if (v < lo || v > hi) throw Error($"{kind} {v} is outside {lo}..{hi}.");
            return v;
        }

        private byte[] Data(Statement st)
        {
            bool word = st.Size != st.Args.Length;
            List<byte> result = [];
            foreach (string arg in st.Args)
            {
                int n = Range(Operand(arg,st.Address+result.Count,word?RelocationKind.Word:RelocationKind.Byte), word ? -32768 : -128, word ? 65535 : 255, word ? "Word" : "Byte");
                result.Add(unchecked((byte)n));
                if (word) result.Add(unchecked((byte)(n >> 8)));
            }
            return result.ToArray();
        }

        private int Reg(string name, bool pair)
        {
            string prefix = pair ? "RP" : "R";
            if (!name.StartsWith(prefix, StringComparison.OrdinalIgnoreCase) || name.Length != prefix.Length + 1 ||
                name[^1] < '0' || name[^1] > (pair ? '3' : '7'))
                throw Error($"Expected {(pair ? "RP0..RP3" : "R0..R7")}, received '{name}'.");
            return name[^1] - '0';
        }

        private byte[] Encode(Statement st, Opcode op)
        {
            Format fmt = Decoder.Describe(op)!.Value;
            var args = st.Args;
            bool store = op is Opcode.ST or Opcode.ST16 or Opcode.STX or Opcode.STX16
                or Opcode.STXI or Opcode.STXI16 or Opcode.STS or Opcode.STS16;
            bool memory = (byte)op is >= 0x20 and <= 0x2B or >= 0xA2 and <= 0xA5;
            bool pair = fmt.Selector is Selector.P or Selector.PP;
            bool two = memory || fmt.Selector is Selector.PP or Selector.RR ||
                (fmt.Selector != Selector.None && fmt.Literal != Literal.None);
            Require(args, two ? 2 : st.Size == 1 ? 0 : 1, op.ToString());
            List<byte> bytes = [(byte)op];
            int sel = 0;
            string literal = args.Length > 0 ? args[^1] : "";
            if (fmt.Selector != Selector.None)
                sel = Reg(args[store ? 1 : 0], pair) << (pair ? 6 : 5);
            if (memory)
            {
                string address = args[store ? 0 : 1];
                if (!address.StartsWith('[') || !address.EndsWith(']')) throw Error("Expected a memory operand in brackets.");
                literal = address[1..^1].Trim();
                if (fmt.Literal != Literal.Address)
                {
                    var m = Indexed.Match(literal);
                    if (!m.Success) throw Error($"Invalid base or displacement in [{literal}].");
                    string basis = m.Groups[1].Value;
                    if ((byte)op >= 0xA2)
                    {
                        if (!basis.Equals("SP", StringComparison.OrdinalIgnoreCase)) throw Error("Stack-relative access requires SP.");
                    }
                    else sel |= Reg(basis, true) << (pair ? 4 : 3);
                    if (fmt.Literal == Literal.None && m.Groups[2].Success)
                        throw Error("Use an indexed mnemonic for a displacement.");
                    literal = m.Groups[2].Success ? m.Groups[2].Value : "0";
                }
            }
            else if (fmt.Selector is Selector.RR or Selector.PP)
                sel |= Reg(args[1], pair) << (pair ? 4 : 2);
            if (fmt.Selector != Selector.None) bytes.Add((byte)sel);
            if (fmt.Literal == Literal.None) return bytes.ToArray();

            bool relative = fmt.Literal==Literal.Displacement && op!=Opcode.ADJSP && !memory &&
                literal[0] is not ('+' or '-');
            RelocationKind kind = fmt.Literal switch
            {
                Literal.Byte => op==Opcode.INT?RelocationKind.Vector:RelocationKind.Byte,
                Literal.Word => RelocationKind.Word, Literal.Address => RelocationKind.Address,
                _=>RelocationKind.SignedByte
            };
            // Only LDI16 accepts a signed word immediate. All other word literals are addresses.
            if (fmt.Literal==Literal.Word && op!=Opcode.LDI16) kind=RelocationKind.Address;
            int v = Operand(literal,st.Address+bytes.Count,kind,relative);
            if (fmt.Literal == Literal.Displacement)
            {
                bool branch = op != Opcode.ADJSP && !memory;
                // Unprefixed branch operands denote targets. Explicit +/- denotes a signed delta.
                if (branch && literal[0] is not ('+' or '-'))
                {
                    int target = Range(v, 0, 65535, "Target");
                    v = unchecked((short)(target - (st.Address + st.Size)));
                }
                Range(v, -128, 127, "Displacement");
            }
            else if (fmt.Literal == Literal.Byte) Range(v, op == Opcode.INT ? 0 : -128, 255, "Byte");
            else Range(v, op == Opcode.LDI16 ? -32768 : 0, 65535, "Word");
            bytes.Add(unchecked((byte)v));
            if (fmt.Literal is Literal.Word or Literal.Address) bytes.Add(unchecked((byte)(v >> 8)));
            return bytes.ToArray();
        }
    }
}
