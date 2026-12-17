namespace Ahn8.Compiler;

public sealed class CompileError(int line, int column, string message,string? file=null)
    : Exception((file==null?"":file+": ")+$"Line {line}, column {column}: {message}")
{
    public int Line { get; } = line;
    public int Column { get; } = column;
    public string? File { get; }=file;
    public string Detail { get; }=message;
}

internal readonly record struct Token(string Text, int Line, int Column)
{
    internal CompileError Error(string message) => new(Line, Column, message);
    internal bool Identifier => char.IsAsciiLetter(Text[0]) || Text[0] == '_';
}

// Never opens files or executes external programs. Headers describe the target only.
internal static class Lexer
{
    private static readonly string[] Operators = [
        "<<=", ">>=", "++", "--", "==", "!=", "<=", ">=", "&&", "||", "<<", ">>",
        "+=", "-=", "*=", "/=", "%=", "&=", "|=", "^=", "->"
    ];

    internal static List<Token> Read(string source)
    {
        if (source.Length > 2_000_000) throw new CompileError(1, 1, "Source exceeds two million characters.");
        var tokens = new List<Token>();
        var macros = new Dictionary<string, Token[]>();
        int budget = 200000;
        void Expand(Token t, int depth)
        {
            if (--budget < 0 || depth > 32) throw t.Error("Token or macro expansion limit exceeded.");
            if (!macros.TryGetValue(t.Text, out var replacement)) tokens.Add(t);
            else foreach (var item in replacement) Expand(t with { Text = item.Text }, depth + 1);
        }

        string[] lines = source.ReplaceLineEndings("\n").Split('\n');
        Token? comment = null;
        for (int line = 1; line <= lines.Length; line++)
        {
            var row = new List<Token>();
            string s = lines[line - 1];
            int i = 0;
            while (i < s.Length)
            {
                if (comment != null)
                {
                    int end = s.IndexOf("*/", i, StringComparison.Ordinal);
                    if (end < 0) break;
                    i = end + 2;
                    comment = null;
                    continue;
                }
                if (char.IsWhiteSpace(s[i])) { i++; continue; }
                int start = i;
                Token at = new("", line, i+1);
                if (s.AsSpan(i).StartsWith("//")) break;
                if (s.AsSpan(i).StartsWith("/*")) { comment = at; i += 2; continue; }
                char c = s[i];
                if (c is '\'' or '"')
                {
                    i++;
                    while (i < s.Length && s[i] != c) i += s[i] == '\\' ? 2 : 1;
                    if (i >= s.Length) throw at.Error("Unterminated quoted literal.");
                    i++;
                }
                else if (char.IsAsciiDigit(c) || c=='.' && i+1<s.Length && char.IsAsciiDigit(s[i+1]))
                {
                    bool based=c=='0' && i+1<s.Length && s[i+1] is 'x' or 'X' or 'b' or 'B';
                    i++;
                    while(i<s.Length)
                    {
                        char n=s[i];
                        if(char.IsAsciiLetterOrDigit(n)||n=='_'||!based&&n=='.'){i++;continue;}
                        if(!based&&n is '+' or '-' && i>start && s[i-1] is 'e' or 'E'){i++;continue;}
                        break;
                    }
                }
                else if (char.IsAsciiLetter(c) || c == '_')
                {
                    while (i < s.Length && (char.IsAsciiLetterOrDigit(s[i]) || s[i] == '_')) i++;
                }
                else
                {
                    string? op = Operators.FirstOrDefault(x => s.AsSpan(i).StartsWith(x));
                    if (op == null && !"#(){}[];,.?:+-*/%=!~&|^<>".Contains(c))
                        throw at.Error($"Unexpected character '{c}'.");
                    i += op?.Length ?? 1;
                }
                row.Add(at with { Text = s[start..i] });
            }
            if (row.Count == 0) continue;
            if (row[0].Text != "#")
            {
                foreach (var t in row) Expand(t, 0);
                continue;
            }
            if (row.Count >= 3 && row[1].Text == "define" && row[2].Identifier)
            {
                if (row.Count > 3 && row[3].Text == "(" && row[3].Column == row[2].Column + row[2].Text.Length)
                    throw row[2].Error("Use an object-like macro. Function macros are unsupported.");
                macros[row[2].Text] = row.Skip(3).ToArray();
            }
            else if (row.Count == 3 && row[1].Text == "undef") macros.Remove(row[2].Text);
            else if (row.Count > 2 && row[1].Text == "include")
            {
                string header = string.Concat(row.Skip(2).Select(t => t.Text));
                if (header is not ("<stdint.h>" or "<stdbool.h>" or "<stddef.h>"))
                    throw row[1].Error($"No {header} in the freestanding AHN-8 runtime. Use stdint.h, stdbool.h or stddef.h.");
            }
            else throw row[0].Error("Unsupported preprocessor directive.");
        }
        if (comment is Token bad) throw bad.Error("Unterminated block comment.");
        tokens.Add(new("<end>", lines.Length, lines[^1].Length + 1));
        return tokens;
    }

    internal static (ulong Bits,CType Type) Numeric(Token t)
    {
        string s=t.Text.ToLowerInvariant();
        if(s.StartsWith("0x")||s.StartsWith("0b")||!s.Contains('.')&&!s.Contains('e'))return Integer(t);
        bool single=s.EndsWith('f');
        if(single)s=s[..^1];
        // Parse directly at the selected precision (avoid double rounding).
        var style=System.Globalization.NumberStyles.Float;
        var culture=System.Globalization.CultureInfo.InvariantCulture;
        if(single && float.TryParse(s,style,culture,out float f))
            return (BitConverter.SingleToUInt32Bits(f),CType.F);
        if(!single && double.TryParse(s,style,culture,out double d))
            return (BitConverter.DoubleToUInt64Bits(d),CType.D);
        throw t.Error("Invalid or unsupported floating-point literal.");
    }

    internal static (ulong Bits,CType Type) Integer(Token t)
    {
        string s=t.Text.ToLowerInvariant();
        int tail=s.Length;
        while(tail>0 && s[tail-1] is 'u' or 'l')tail--;
        string suffix=s[tail..];s=s[..tail];
        if(suffix is not ("" or "u" or "l" or "ul" or "lu" or "ll" or "ull" or "llu"))
            throw t.Error("Invalid integer suffix.");
        bool uns=suffix.Contains('u');int longs=suffix.Count(c=>c=='l');
        int radix=s.StartsWith("0x")?16:s.StartsWith("0b")?2:s.StartsWith('0')?8:10;
        if(radix is 16 or 2)s=s[2..];
        if(s.Length==0)throw t.Error("Missing digits.");
        ulong n=0;
        foreach(char c in s)
        {
            int v="0123456789abcdef".IndexOf(c);
            if(v<0||v>=radix)throw t.Error($"Invalid or unsupported integer literal '{t.Text}'.");
            if(n>(ulong.MaxValue-(uint)v)/(uint)radix)throw t.Error("Integer literal exceeds 64 bits.");
            n=n*(uint)radix+(uint)v;
        }
        // Keep the legacy 16-bit literal rules for existing source.
        if(longs==0&&n<=65535)return(n,uns||n>32767?CType.U:CType.I);
        if(longs<2&&n<=uint.MaxValue)
        {
            if(uns)return(n,CType.UL);
            if(n<=int.MaxValue)return(n,CType.L);
            if(radix!=10)return(n,CType.UL);
        }
        if(!uns&&n<=long.MaxValue)return(n,CType.LL);
        if(uns||radix!=10)return(n,CType.ULL);
        throw t.Error("Signed decimal literal exceeds INT64_MAX; use ULL for unsigned.");
    }
    internal static int Number(Token t)
    {
        var n=Integer(t);
        if(n.Bits>65535)throw t.Error("Expected a 16-bit integer.");
        return (int)n.Bits;
    }

    internal static List<int> Decode(Token t)
    {
        var bytes = new List<int>();
        string s = t.Text;
        for (int i = 1; i < s.Length-1; i++)
        {
            int n = s[i];
            if (n == '\\')
            {
                char c = s[++i];
                if (c == 'x' || c is >= '0' and <= '7')
                {
                    int radix = c == 'x' ? 16 : 8;
                    int first = c == 'x' ? i+1 : i;
                    int j = first;
                    n = 0;
                    while (j < s.Length-1 && (radix == 16 || j-first < 3))
                    {
                        int digit = "0123456789abcdef".IndexOf(char.ToLowerInvariant(s[j]));
                        if (digit < 0 || digit >= radix) break;
                        n = n * radix + digit;
                        if (n > 255) throw t.Error("Escape exceeds a byte.");
                        j++;
                    }
                    if (j == first) throw t.Error("Expected digits after an escape.");
                    i = j - 1;
                }
                else n = c switch
                {
                    'n'=>10, 't'=>9, 'r'=>13, 'a'=>7, 'b'=>8, 'v'=>11, 'f'=>12,
                    '"' or '\'' or '\\' or '?' => c, _ => throw t.Error($"Unknown escape '\\{c}'.")
                };
            }
            if (n > 255) throw t.Error("Only single-byte characters are supported.");
            bytes.Add(n);
        }
        return bytes;
    }
}
