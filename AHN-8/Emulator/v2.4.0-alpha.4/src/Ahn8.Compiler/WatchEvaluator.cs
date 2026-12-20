using Ahn8.Assembly;
using System.Numerics;

namespace Ahn8.Compiler;

public sealed class WatchError(string message):Exception(message);

// A debugger-side value with a target type and optional storage address.
// Reads are purely observational; no target instruction or host call is executed.
public sealed class WatchType
{
    internal DebugModule? Module {get;}
    internal DebugTypeInfo Info {get;}
    private readonly WatchType? element;
    internal WatchType(DebugModule module,int id)
    {Module=module;Info=module.Types[id];}
    internal WatchType(DebugTypeInfo info,WatchType? element=null)
    {Info=info;this.element=element;}
    public string Name=>Info.Name;
    public string Kind=>Info.Kind;
    public int Size=>Info.Size;
    public int Length=>Info.Length;
    public bool Pointer=>Kind=="pointer";
    public bool Floating=>Kind is "float" or "double";
    public bool Aggregate=>Kind is "array" or "struct" or "union";
    public bool Unsigned=>Pointer||Kind is "unsigned" or "uint32" or "uint64" or "byte" or "bool";
    internal CType Scalar=>new(Kind);
    public WatchType Element=>element??(Module!=null&&Info.Element>=0?new(Module,Info.Element):throw new WatchError("No element type."));
    internal WatchType Ptr()=>new(new(Name+"*","pointer",2),this);
    internal static readonly WatchType Int=new(new("int16_t","int",2)), UInt=new(new("uint16_t","unsigned",2));
}
public sealed record WatchValue(WatchType Type,int? Address,ulong Constant=0);
public sealed record VisibleWatch(string Name,string Module,string Scope,WatchValue Value,int Start,int End);

public sealed class WatchEvaluator(Compilation compilation,ushort pc,ushort framePointer,Func<ushort,byte> read)
{
    private DebugModule[] Modules=>compilation.DebugModules??[];
    private DebugModule? Active=>Modules.FirstOrDefault(m=>pc>=m.Start&&pc<m.End);
    public IEnumerable<VisibleWatch> Visible()
    {
        foreach(var m in Modules.OrderByDescending(m=>m==Active))
            foreach(var r in m.Roots.OrderByDescending(r=>r.Function!=null).ThenByDescending(r=>r.Start).ThenBy(r=>r.End))
            {
                if(r.Function!=null&&(pc<r.Start||pc>=r.End||framePointer is <0xA000 or >0xC000))continue;
                int address=r.Offset+(r.Function==null||r.Absolute?0:framePointer);
                var t=new WatchType(m,r.Type);
                if(address<0||address+t.Size>65536)continue;
                yield return new(r.Name,m.Name,r.Function??"global",new(t,address),r.Start,r.End);
            }
    }
    private WatchValue Resolve(string name)
    {
        var items=Visible().Where(v=>v.Name==name).ToArray();
        var local=items.FirstOrDefault(v=>v.Scope!="global");
        if(local!=null)return local.Value;
        var own=items.FirstOrDefault(v=>v.Module==Active?.Name);
        if(own!=null)return own.Value;
        if(items.Length>0)
        {
            if(items.Select(v=>v.Value.Address).Distinct().Count()==1)return items[0].Value;
            throw new WatchError("Ambiguous global: "+name);
        }
        if(Active?.Constants.TryGetValue(name,out int n)==true)return Int(n);
        var constants=Modules.Where(m=>m.Constants.ContainsKey(name)).Select(m=>m.Constants[name]).Distinct().ToArray();
        if(constants.Length==1)return Int(constants[0]);
        if(constants.Length>1)throw new WatchError("Ambiguous constant: "+name);
        if(name is "true" or "false" or "NULL")return Int(name=="true"?1:0);
        throw new WatchError("Not in scope: "+name);
    }
    private static WatchValue Int(int n,bool unsigned=false)=>new(unsigned?WatchType.UInt:WatchType.Int,null,unchecked((ushort)n));
    private WatchValue Decay(WatchValue v)=>v.Type.Kind=="array"?new(v.Type.Element.Ptr(),null,(ulong)(v.Address??throw new WatchError("Array has no storage."))):v;
    private static int Address(WatchValue v)=>v.Address??throw new WatchError("An lvalue is required.");
    private WatchValue Located(WatchType t,int a)
    {
        if(t.Size<1||a<0||a+t.Size>65536)throw new WatchError("Address outside target memory or incomplete type.");
        return new(t,a);
    }
    public ulong Bits(WatchValue v)
    {
        if(v.Type.Aggregate||v.Type.Size==0)throw new WatchError("Use a scalar, field or array element.");
        if(v.Address is not int a)return v.Constant&v.Type.Scalar.Mask;
        if(a<0||a+v.Type.Size>65536)throw new WatchError("Address outside target memory.");
        ulong n=0;
        for(int i=0;i<v.Type.Size;i++)n|=(ulong)read((ushort)(a+i))<<(8*i);
        return n;
    }
    public BigInteger Number(WatchValue v)=>v.Type.Floating?throw new WatchError("Expected integer value."):v.Type.Scalar.Numeric(Bits(v));
    public double FloatingNumber(WatchValue v)=>v.Type.Floating?FloatingConstants.Decode(v.Type.Scalar,Bits(v)):(double)Number(v);
    public string Format(WatchValue v)
    {
        if(v.Type.Kind is "struct" or "union")return $"{{{v.Type.Info.Fields?.Length??0} fields · {v.Type.Size} B}}";
        if(v.Type.Kind=="array")
        {
            if(v.Type.Element.Aggregate)return $"[{v.Type.Length} elements · {v.Type.Size} B]";
            return "["+string.Join(", ",Enumerable.Range(0,Math.Min(12,v.Type.Length)).Select(i=>Format(Index(v,Int(i)))))+(v.Type.Length>12?", …":"")+"]";
        }
        if(v.Type.Floating)return $"{FloatingConstants.Format(v.Type.Scalar,Bits(v))}  (0x{Bits(v).ToString("X"+(v.Type.Size*2))})";
        var n=Number(v);
        return v.Type.Pointer?$"0x{Bits(v):X4}":$"{n}  (0x{Bits(v).ToString("X"+(v.Type.Size*2))})";
    }
    private static WatchValue Scalar(CType type,ulong bits)
    {
        string name=type.Floating?type.Kind:type.Size==1?type.Kind:type.Pointer?"pointer":(type.Unsigned?"uint":"int")+(type.Size*8)+"_t";
        return new(new(new(name,type.Kind,type.Size)),null,type.Normalize(bits));
    }
    public IEnumerable<(string Name,WatchValue Value)> Children(WatchValue v)
    {
        if((v.Type.Kind is "struct" or "union")&&v.Type.Info.Fields is {} fields)
            foreach(var f in fields)yield return ("."+f.Name,Located(new(v.Type.Module!,f.Type),Address(v)+f.Offset));
        else if(v.Type.Kind=="array")
            for(int i=0;i<Math.Min(12,v.Type.Length);i++)yield return ($"[{i}]",Index(v,Int(i)));
    }

    private WatchValue Deref(WatchValue value)
    {
        var v=Decay(value);
        if(!v.Type.Pointer)throw new WatchError("Dereference requires a pointer.");
        int address=checked((int)Bits(v));
        if(address==0)throw new WatchError("Null pointer.");
        return Located(v.Type.Element,address);
    }
    private WatchValue Member(WatchValue v,string field,bool pointer)
    {
        if(pointer)v=Deref(v);
        if(v.Type.Kind is not ("struct" or "union")||v.Type.Info.Fields is not {} fields)throw new WatchError("Member access requires a struct.");
        var f=fields.FirstOrDefault(f=>f.Name==field)??throw new WatchError("Unknown member: "+field);
        return Located(new(v.Type.Module!,f.Type),Address(v)+f.Offset);
    }
    private WatchValue Index(WatchValue v,WatchValue index)
    {
        var n=Number(index);
        if(v.Type.Kind=="array")
        {
            if(n<0||n>=v.Type.Length)throw new WatchError("Array index out of bounds.");
            return Located(v.Type.Element,Address(v)+(int)n*v.Type.Element.Size);
        }
        if(!v.Type.Pointer)throw new WatchError("Indexing requires an array or pointer.");
        if(Bits(v)==0)throw new WatchError("Null pointer.");
        var address=new BigInteger(Bits(v))+n*v.Type.Element.Size;
        if(address<0||address>65535)throw new WatchError("Pointer index outside target memory.");
        return Located(v.Type.Element,(int)address);
    }
    private bool Truth(WatchValue v){v=Decay(v);return FloatingConstants.Truth(v.Type.Scalar,Bits(v));}
    private WatchValue Unary(string op,WatchValue v)
    {
        if(op=="*")return Deref(v);
        if(op=="&")return new(v.Type.Ptr(),null,(ulong)Address(v));
        v=Decay(v);
        if(op=="!")return Int(Truth(v)?0:1);
        if(v.Type.Pointer)throw new WatchError("Invalid pointer unary operation.");
        var ty=v.Type.Scalar.Promote;
        if(ty.Floating){if(op=="~")throw new WatchError("Invalid floating-point operator.");return Scalar(ty,FloatingConstants.Unary(op,ty,Bits(v)));}
        var n=Number(v);
        var result=op switch {"+"=>n,"-"=>-n,"~"=>~n,_=>throw new WatchError("Invalid unary operator.")};
        return Scalar(ty,(ulong)(result&ty.Mask));
    }
    private WatchValue Binary(string op,WatchValue left,WatchValue right)
    {
        var a=Decay(left);var b=Decay(right);
        bool cmp=op is "==" or "!=" or "<" or "<=" or ">" or ">=";
        if(a.Type.Floating||b.Type.Floating)
        {
            if(a.Type.Pointer||b.Type.Pointer||op is not ("+" or "-" or "*" or "/" or "==" or "!=" or "<" or "<=" or ">" or ">="))throw new WatchError("Invalid floating-point operator.");
            var ty=CType.Common(a.Type.Scalar,b.Type.Scalar);
            return Scalar(cmp?CType.I:ty,FloatingConstants.Binary(op,ty,ty.ConvertFrom(a.Type.Scalar,Bits(a)),ty.ConvertFrom(b.Type.Scalar,Bits(b))));
        }
        if(!cmp&&(a.Type.Pointer||b.Type.Pointer))
        {
            if(op=="+"&&b.Type.Pointer&&!a.Type.Pointer)(a,b)=(b,a);
            if(a.Type.Pointer&&!b.Type.Pointer&&(op is "+" or "-"))
            {
                if(a.Type.Element.Size==0)throw new WatchError("Incomplete pointed-to type.");
                var result=new BigInteger(Bits(a))+(op=="+"?1:-1)*Number(b)*a.Type.Element.Size;
                return new(a.Type,null,(ulong)(result&65535));
            }
            if(a.Type.Pointer&&b.Type.Pointer&&op=="-"&&a.Type.Element.Size>0&&a.Type.Element.Name==b.Type.Element.Name)
                return Int(unchecked((short)(Bits(a)-Bits(b)))/a.Type.Element.Size);
            throw new WatchError("Invalid pointer arithmetic.");
        }
        var x=a.Type.Scalar;var y=b.Type.Scalar;
        var common=op is "<<" or ">>"?x.Promote:CType.Common(x,y);
        var l=common.Numeric(common.ConvertFrom(x,Bits(a)));
        var r=op is "<<" or ">>"?y.Numeric(Bits(b)):common.Numeric(common.ConvertFrom(y,Bits(b)));
        if(op is "/" or "%" && r.IsZero)throw new WatchError("Division by zero.");
        var resultType=cmp?CType.I:common;
        var n=Expr.Calculate(op,l,r,common.Size*8);
        return Scalar(resultType,(ulong)(n&resultType.Mask));
    }

    private static readonly Dictionary<string,int> Precedence=new()
    {["||"]=1,["&&"]=2,["|"]=3,["^"]=4,["&"]=5,["=="]=6,["!="]=6,["<"]=7,["<="]=7,[">"]=7,[">="]=7,
        ["<<"]=8,[">>"]=8,["+" ]=9,["-"]=9,["*"]=10,["/"]=10,["%"]=10};

    // Parse before evaluating (including skipped branches); expressions cannot
    // assign, call functions, increment, decrement, or use the comma operator.
    public WatchValue Evaluate(string expression)
    {
        if(string.IsNullOrWhiteSpace(expression)||expression.Length>512||expression.Contains('#')||expression.Contains('\n')||expression.Contains('\r'))
            throw new WatchError("Enter a single expression (maximum 512 characters).");
        try
        {
            var tokens=Lexer.Read(expression);
            if(tokens.Count>256)throw new WatchError("Expression is too complex.");
            int p=0,depth=0;
            string Here()=>tokens[p].Text;
            bool Take(string s){if(Here()!=s)return false;p++;return true;}
            void Need(string s){if(!Take(s))throw new WatchError("Expected "+s);}
            Func<WatchValue> Parse(int min=0)
            {
                if(++depth>64)throw new WatchError("Expression nesting too deep.");
                var lhs=Prefix();
                while(Precedence.TryGetValue(Here(),out int precedence)&&precedence>=min)
                {
                    string op=tokens[p++].Text;var l=lhs;var r=Parse(precedence+1);
                    lhs=op switch {
                        "&&"=>()=>Int(Truth(l())&&Truth(r())?1:0),
                        "||"=>()=>Int(Truth(l())||Truth(r())?1:0),
                        _=>()=>Binary(op,l(),r())
                    };
                }
                if(min==0&&Take("?"))
                {
                    var test=lhs;var yes=Parse();Need(":");var no=Parse();
                    lhs=()=>Truth(test())?yes():no();
                }
                depth--;return lhs;
            }
            Func<WatchValue> Prefix()
            {
                string op=Here();
                if(op is "+" or "-" or "!" or "~" or "&" or "*")
                {
                    p++;var operand=Parse(11);return ()=>Unary(op,operand());
                }
                Func<WatchValue> result;
                if(Take("(")){result=Parse();Need(")");}
                else
                {
                    Token t=tokens[p];
                    if(t.Text=="<end>")throw new WatchError("Expected an operand.");
                    p++;
                    if(char.IsAsciiDigit(t.Text[0])||t.Text.Length>1&&t.Text[0]=='.')
                    {
                        var n=Lexer.Numeric(t);
                        result=()=>Scalar(n.Type,n.Bits);
                    }
                    else if(t.Text.StartsWith('\''))
                    {
                        var bytes=Lexer.Decode(t);
                        if(bytes.Count!=1)throw new WatchError("Expected one character.");
                        result=()=>Int(bytes[0]);
                    }
                    else if(t.Identifier)result=()=>Resolve(t.Text);
                    else throw new WatchError("Unsupported operand: "+t.Text);
                }
                while(true)
                {
                    if(Take("["))
                    {
                        var prior=result;var index=Parse();Need("]");result=()=>Index(prior(),index());
                    }
                    else if(Here() is "." or "->")
                    {
                        bool pointer=Take("->");if(!pointer)Need(".");
                        Token field=tokens[p];if(!field.Identifier)throw new WatchError("Expected a member name.");
                        p++;var prior=result;result=()=>Member(prior(),field.Text,pointer);
                    }
                    else break;
                }
                return result;
            }
            var eval=Parse();
            if(Here()!="<end>")throw new WatchError("Unsupported syntax (watches are read-only): "+Here());
            return eval();
        }
        catch(CompileError ex){throw new WatchError(ex.Detail);}
        catch(OverflowException){throw new WatchError("Invalid address or arithmetic overflow.");}
    }
}
