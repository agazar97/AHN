namespace Ahn8.Compiler;

internal sealed record Field(string Name,CType Type,int Offset);
internal sealed class StructDef(string? tag,int id)
{
    internal string? Tag { get; }=tag;
    internal int Id { get; }=id;
    internal List<Field>? Fields;
    internal int Size;
    internal bool Defining;
}
internal sealed record CType(string Kind, CType? Element = null, bool ReadOnly = false, StructDef? Record = null, int Length = 0)
{
    internal static readonly CType I = new("int"), U = new("unsigned"), Byte = new("byte"),
        SByte = new("sbyte"), Bool = new("bool"), Void = new("void");
    internal int Size => Kind switch { "void"=>0, "byte" or "sbyte" or "bool"=>1, "struct"=>Record!.Size, "array"=>Element!.Size*Length, _=>2 };
    internal bool Pointer => Kind=="pointer";
    internal bool Aggregate => Kind is "struct" or "array";
    internal bool IsArray => Kind=="array";
    internal CType Arr(int length) => new("array",this,Length:length);
    internal CType ObjectType(int count) => count>0?Arr(count):this;
    internal bool Unsigned => Kind == "unsigned" || Pointer;
    internal CType Ptr() => new("pointer", this);
    internal CType Promote => Size == 1 ? I : this;
    internal int Convert(int n) => Kind switch
    {
        "bool" => n == 0 ? 0 : 1,
        "byte" => n & 255,
        "sbyte" => unchecked((sbyte)n) & 65535,
        _ => n & 65535
    };
}

internal sealed record Variable(Token Name, CType Type, int Offset, int Count, string? Label = null, bool Static = false, bool External = false)
{
    internal int Size => Type.Size * Math.Max(1, Count);
    internal bool Array => Count > 0;
}
internal sealed class Function(Token name, CType result, List<Variable> parameters, string label, bool isStatic = false)
{
    internal readonly Token Name = name;
    internal readonly CType Result = result;
    internal List<Variable> Parameters = parameters;
    internal readonly string Label = label;
    internal readonly bool Static = isStatic;
    internal Statement? Body;
    internal int Frame;
    internal bool Referenced;
}
internal sealed class Unit
{
    internal readonly Dictionary<string, Function> Functions = [];
    internal readonly List<Init> Globals = [];
    internal readonly Dictionary<string,Variable> Imports = [];
    internal readonly List<(string Label, int[] Bytes)> Strings = [];
    internal int GlobalBytes;
    internal readonly Dictionary<string,int> Constants=[];
}

internal abstract record Statement(Token Where);
internal sealed record Block(Token At, List<Statement> Items) : Statement(At);
internal sealed record ActionStmt(Token At, string Kind, Expr? Value = null) : Statement(At);
internal sealed record InitValue(int Offset,CType Type,Expr Value);
internal sealed record Init(Token At, Variable Var, List<Expr>? Values,List<InitValue>? Members=null) : Statement(At);
internal sealed record Branch(Token At, Expr Test, Statement Yes, Statement? No) : Statement(At);
internal sealed record Loop(Token At, Expr? Test, Statement Body, Expr? Next, bool Post) : Statement(At);
internal sealed record SwitchClause(Token At,int? Value,List<Statement> Items);
internal sealed record SwitchStmt(Token At,Expr Test,List<SwitchClause> Clauses) : Statement(At);

internal sealed record Expr(Token At, string Op, CType Type, Expr? A = null, Expr? B = null,
    Expr? C = null, int Value = 0, Variable? Var = null, string? Label = null,
    List<Expr>? Args = null, Function? Fn = null, CType? ObjectType = null)
{
    internal Expr Left => A!;
    internal Expr Right => B!;
    internal bool Literal => Op == "number";
    internal bool Addressable => Op is "deref" or "member" || Op == "var" && !Var!.Array;
    internal int ByteSize => ObjectType?.Size ?? (Op == "string" ? Value : Op == "var" ? Var!.Size : Type.Size);
    internal static Expr Num(Token at, int n, CType? type = null) =>
        new(at, "number", type ?? CType.I, Value: (type ?? CType.I).Convert(n));

    // Constant expressions and the CPU use the same integer promotions.
    internal static Expr Binary(Token t, string op, Expr a, Expr b)
    {
        CType x = a.Type, y = b.Type;
        bool compare = op is "==" or "!=" or "<" or "<=" or ">" or ">=" or "&&" or "||";
        if (x.Aggregate || y.Aggregate) throw t.Error("Aggregate arithmetic is unsupported.");
        if (x.Size == 0 || y.Size == 0) throw t.Error("Void expression used as a value.");
        if (x.Pointer || y.Pointer)
        {
            if (compare) return new(t, op, CType.I, a, b);
            if (op == "+" && y.Pointer && !x.Pointer) (a,b,x,y) = (b,a,y,x);
            if (x.Pointer && x.Element!.Size > 0 && (op == "+" || op == "-") && !y.Pointer)
                return new(t, op, x, a, b);
            if (op == "-" && x.Pointer && x.Element!.Size > 0 && x.Element == y.Element)
                return new(t, op, CType.I, a, b);
            throw t.Error("Invalid pointer arithmetic.");
        }
        bool unsigned = x.Unsigned || (op is not ("<<" or ">>") && y.Unsigned);
        CType result = compare || !unsigned ? CType.I : CType.U;
        if (!a.Literal || !b.Literal) return new(t, op, result, a, b);
        int l = unsigned ? a.Value : unchecked((short)a.Value);
        int r = unsigned ? b.Value : unchecked((short)b.Value);
        if (op is "/" or "%" && r == 0) return new(t, op, result, a, b);
        int n = unchecked(op switch
        {
            "+"=>l+r, "-"=>l-r, "*"=>l*r, "/"=>l/r, "%"=>l%r,
            "<<"=>l<<(r & 15), ">>"=>l>>(r & 15),
            "&"=>l&r, "|"=>l|r, "^"=>l^r,
            "=="=>l==r?1:0, "!="=>l!=r?1:0, "<"=>l<r?1:0, "<="=>l<=r?1:0,
            ">"=>l>r?1:0, ">="=>l>=r?1:0, "&&"=>l!=0 && r!=0?1:0, "||"=>l!=0 || r!=0?1:0,
            _=>throw t.Error("Invalid constant expression.")
        });
        return Num(t, n, result);
    }
}
