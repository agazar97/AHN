using System.Numerics;

namespace Ahn8.Compiler;

internal sealed record Field(string Name,CType Type,int Offset);
internal sealed class StructDef(string? tag,int id,bool union=false)
{
    internal string? Tag { get; }=tag;
    internal int Id { get; }=id;
    internal bool Union { get; }=union;
    internal List<Field>? Fields;
    internal int Size;
    internal bool Defining;
}
internal sealed record CType(string Kind, CType? Element = null, bool ReadOnly = false, StructDef? Record = null, int Length = 0)
{
    internal static readonly CType I = new("int"), U = new("unsigned"), Byte = new("byte"),
        SByte = new("sbyte"), L = new("int32"), UL = new("uint32"), LL = new("int64"), ULL = new("uint64"), F = new("float"), D = new("double"), Bool = new("bool"), Void = new("void");
    internal int Size => Kind switch { "void"=>0, "byte" or "sbyte" or "bool"=>1, "int32" or "uint32" or "float"=>4, "int64" or "uint64" or "double"=>8, "struct" or "union"=>Record!.Size, "array"=>Element!.Size*Length, _=>2 };
    internal bool Pointer => Kind=="pointer";
    internal bool Aggregate => Kind is "struct" or "union" or "array";
    internal bool IsArray => Kind=="array";
    internal CType Arr(int length) => new("array",this,Length:length);
    internal CType ObjectType(int count) => count>0?Arr(count):this;
    internal bool Unsigned => Kind is "unsigned" or "uint32" or "uint64" || Pointer;
    internal bool Floating => Kind is "float" or "double";
    internal bool Wide => !Aggregate && Size>2;
    internal ulong Mask => Size==8?ulong.MaxValue:(1UL<<(Size*8))-1;
    internal ulong Normalize(ulong n)=>Kind=="bool"?(n==0?0UL:1UL):n&Mask;
    internal BigInteger Numeric(ulong n)
    {
        n &= Mask;
        return !Unsigned && Kind is not ("byte" or "bool") && (n & (1UL<<(Size*8-1)))!=0 ? new BigInteger(n)-(BigInteger.One<<(Size*8)) : new BigInteger(n);
    }
    internal ulong ConvertFrom(CType source,ulong bits)=>Floating||source.Floating?FloatingConstants.Convert(this,source,bits):Kind=="bool"?(bits==0?0UL:1UL):(ulong)(source.Numeric(bits)&Mask);
    internal static CType Integer(int size,bool unsigned)=>size switch {4=>unsigned?UL:L,8=>unsigned?ULL:LL,_=>unsigned?U:I};
    internal static CType Common(CType a,CType b)
    {
        a=a.Promote;b=b.Promote;
        if(a.Floating||b.Floating)return a.Kind=="double"||b.Kind=="double"?D:F;
        if(a.Size==b.Size)return Integer(a.Size,a.Unsigned||b.Unsigned);
        var larger=a.Size>b.Size?a:b;
        return Integer(larger.Size,larger.Unsigned);
    }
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

internal sealed record Variable(Token Name, CType Type, int Offset, int Count, string? Label = null, bool Static = false, bool External = false, bool LocalStatic = false)
{
    internal int Size => Type.Size * Math.Max(1, Count);
    internal bool Array => Count > 0;
}
internal sealed class Function(Token name, CType result, List<Variable> parameters, string label, bool isStatic = false)
{
    internal readonly Token Name = name;
    internal readonly CType Result = result;
    internal List<Variable> Parameters = parameters;
    internal int VariadicFixed = -1;
    internal readonly string Label = label;
    internal readonly bool Static = isStatic;
    internal Statement? Body;
    internal int Frame;
    internal bool Referenced;
    internal readonly HashSet<string> Labels=[];
    internal readonly List<Token> Jumps=[];
}
internal sealed class Unit
{
    internal readonly Dictionary<string, Function> Functions = [];
    internal readonly List<Init> Globals = [];
    internal readonly Dictionary<string,Variable> Imports = [];
    internal readonly List<(string Label, int[] Bytes)> Strings = [];
    internal int GlobalBytes;
    internal bool HasWide;
    internal readonly Dictionary<string,int> Constants=[];
}

internal abstract record Statement(Token Where);
internal sealed record Block(Token At, List<Statement> Items) : Statement(At);
internal sealed record LabelStmt(Token At,Statement Body) : Statement(At);
internal sealed record GotoStmt(Token At) : Statement(At);
internal sealed record ActionStmt(Token At, string Kind, Expr? Value = null) : Statement(At);
internal sealed record InitValue(int Offset,CType Type,Expr Value);
internal sealed record Init(Token At, Variable Var, List<Expr>? Values,List<InitValue>? Members=null) : Statement(At);
internal sealed record Branch(Token At, Expr Test, Statement Yes, Statement? No) : Statement(At);
internal sealed record Loop(Token At, Expr? Test, Statement Body, Expr? Next, bool Post) : Statement(At);
internal sealed record SwitchClause(Token At,ulong? Value,List<Statement> Items);
internal sealed record SwitchStmt(Token At,Expr Test,List<SwitchClause> Clauses) : Statement(At);

internal sealed record Expr(Token At, string Op, CType Type, Expr? A = null, Expr? B = null,
    Expr? C = null, int Value = 0, Variable? Var = null, string? Label = null,
    List<Expr>? Args = null, Function? Fn = null, CType? ObjectType = null, ulong? WideBits = null)
{
    internal Expr Left => A!;
    internal Expr Right => B!;
    internal ulong Bits => WideBits ?? unchecked((uint)Value);
    internal bool Literal => Op == "number";
    internal bool Addressable => Op is "deref" or "member" || Op == "var" && !Var!.Array;
    internal int ByteSize => ObjectType?.Size ?? (Op == "string" ? Value : Op == "var" ? Var!.Size : Type.Size);
    internal static Expr Num(Token at, int n, CType? type = null) =>
        new(at, "number", type ?? CType.I, Value: (type ?? CType.I).Convert(n));

    internal static Expr NumBits(Token at,ulong n,CType type)=>type.Wide ?
        new(at,"number",type,WideBits:type.Normalize(n)) : Num(at,unchecked((int)n),type);
    internal static Expr CastLiteral(Token at,Expr v,CType type)=>NumBits(at,type.ConvertFrom(v.Type,v.Bits),type);

    internal static BigInteger Calculate(string op,BigInteger l,BigInteger r,int width)=>op switch
    {
        "+"=>l+r, "-"=>l-r, "*"=>l*r, "/"=>l/r, "%"=>l%r,
        "<<"=>l<<(int)(r&(width-1)), ">>"=>l>>(int)(r&(width-1)),
        "&"=>l&r, "|"=>l|r, "^"=>l^r,
        "=="=>l==r?1:0, "!="=>l!=r?1:0, "<"=>l<r?1:0, "<="=>l<=r?1:0,
        ">"=>l>r?1:0, ">="=>l>=r?1:0, "&&"=>!l.IsZero&&!r.IsZero?1:0,
        "||"=>!l.IsZero||!r.IsZero?1:0, _=>throw new InvalidOperationException(op)
    };

    // Constant expressions and the CPU use the same integer promotions.
    internal static Expr Binary(Token t, string op, Expr a, Expr b)
    {
        CType x = a.Type, y = b.Type;
        bool compare = op is "==" or "!=" or "<" or "<=" or ">" or ">=" or "&&" or "||";
        if (x.Aggregate || y.Aggregate) throw t.Error("Aggregate arithmetic is unsupported.");
        if (x.Size == 0 || y.Size == 0) throw t.Error("Void expression used as a value.");
        if (x.Pointer || y.Pointer)
        {
            if(x.Floating||y.Floating)
            {
                if(op is "&&" or "||")return new(t,op,CType.I,a,b);
                throw t.Error("Floating-point pointer arithmetic is invalid.");
            }
            if (compare) return new(t, op, CType.I, a, b);
            if (op == "+" && y.Pointer && !x.Pointer) (a,b,x,y) = (b,a,y,x);
            if (x.Pointer && x.Element!.Size > 0 && (op == "+" || op == "-") && !y.Pointer)
                return new(t, op, x, a, b);
            if (op == "-" && x.Pointer && x.Element!.Size > 0 && x.Element == y.Element)
                return new(t, op, CType.I, a, b);
            throw t.Error("Invalid pointer arithmetic.");
        }
        if(x.Floating||y.Floating)
        {
            if(op is not ("+" or "-" or "*" or "/" or "==" or "!=" or "<" or "<=" or ">" or ">=" or "&&" or "||"))
                throw t.Error("Invalid floating-point operator.");
            var ty=CType.Common(x,y);var fpResult=compare?CType.I:ty;
            if(!a.Literal||!b.Literal)return new(t,op,fpResult,a,b);
            if(op is "&&" or "||")
                return Num(t,(op=="&&"?FloatingConstants.Truth(x,a.Bits)&&FloatingConstants.Truth(y,b.Bits):FloatingConstants.Truth(x,a.Bits)||FloatingConstants.Truth(y,b.Bits))?1:0);
            return NumBits(t,FloatingConstants.Binary(op,ty,ty.ConvertFrom(x,a.Bits),ty.ConvertFrom(y,b.Bits)),fpResult);
        }
        if(x.Wide||y.Wide)
        {
            var common=op is "<<" or ">>"?x.Promote:CType.Common(x,y);
            var resultType=compare?CType.I:common;
            if(!a.Literal||!b.Literal)return new(t,op,resultType,a,b);
            var wl=common.Numeric(common.ConvertFrom(x,a.Bits));
            var wr=op is "<<" or ">>"?y.Numeric(b.Bits):common.Numeric(common.ConvertFrom(y,b.Bits));
            if(op is "/" or "%" && wr.IsZero)return new(t,op,resultType,a,b);
            var wideResult=Calculate(op,wl,wr,common.Size*8);
            return NumBits(t,(ulong)(wideResult&resultType.Mask),resultType);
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
