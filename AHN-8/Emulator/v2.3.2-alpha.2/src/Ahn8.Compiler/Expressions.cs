namespace Ahn8.Compiler;

internal sealed partial class Parser
{
    private static void RequireValue(Expr e)
    {
        if (e.Type.Size == 0 || e.Type.Aggregate) throw e.At.Error("Expected a scalar value.");
    }
    private static void CheckConversion(CType target, Expr value)
    {
        if(target.Record!=null||value.Type.Record!=null)
        {
            if(target.Record==null||target.Record!=value.Type.Record||target.Size==0||
                (!value.Addressable&&value.Op!="assign"))
                throw value.At.Error("Expected a compatible struct object.");
            return;
        }
        RequireValue(value);
        if(target.Pointer&&value.Type.Floating||target.Floating&&value.Type.Pointer)throw value.At.Error("Cannot convert directly between floating-point and pointer types.");
        if (target.Pointer && value.Type.Pointer)
        {
            var a = target.Element!;
            var b = value.Type.Element!;
            if (b.ReadOnly && !a.ReadOnly || a.Kind!="void" && b.Kind!="void" &&
                (a with { ReadOnly = false }) != (b with { ReadOnly = false }))
                throw value.At.Error("Incompatible pointer types. Check target type and const qualification.");
        }
        else if (target.Pointer != value.Type.Pointer && target.Kind != "bool" &&
            !(target.Pointer && value.Literal && value.Bits == 0))
            throw value.At.Error("An explicit cast is required between pointers and integers.");
    }
    private static void Writable(Expr e)
    {
        if (!e.Addressable || HasConst(e.Type)) throw e.At.Error("Expected a writable object.");
    }
    private static int Precedence(string op) => op switch
    {
        ","=>1, "=" or "*=" or "/=" or "%=" or "+=" or "-=" or "<<=" or ">>=" or "&=" or "^=" or "|="=>2,
        "?"=>3, "||"=>4, "&&"=>5, "|"=>6, "^"=>7, "&"=>8, "==" or "!="=>9,
        "<" or "<=" or ">" or ">="=>10, "<<" or ">>"=>11, "+" or "-"=>12, "*" or "/" or "%"=>13, _=>0
    };

    private Expr Expression(int min = 1)
    {
        Enter();
        Expr e = Unary();
        int chain = 0;
        while (Precedence(Here.Text) >= min)
        {
            if (++chain > 128) throw Here.Error("Expression too long. Split it into statements.");
            Token t = Advance();
            int prec = Precedence(t.Text);
            if (prec == 3)
            {
                RequireValue(e);
                Expr yes = Expression();
                Need(":");
                Expr no = Expression(3);
                CType ty;
                if (yes.Type.Pointer || no.Type.Pointer)
                {
                    ty = yes.Type.Pointer ? yes.Type : no.Type;
                    CheckConversion(ty,yes);
                    CheckConversion(ty,no);
                }
                else if (yes.Type.Size == 0 && no.Type.Size == 0) ty = CType.Void;
                else
                {
                    RequireValue(yes);
                    RequireValue(no);
                    ty = CType.Common(yes.Type,no.Type);
                }
                e = new(t,"?",ty,e,yes,no);
                continue;
            }
            Expr b = Expression(prec == 2 ? prec : prec+1);
            if (prec == 1) e = new(t,",",b.Type,e,b);
            else if (prec == 2)
            {
                Writable(e);
                if (t.Text == "=") CheckConversion(e.Type,b);
                else
                {
                    var op = Expr.Binary(t,t.Text[..^1],e,b);
                    if (op.Type.Pointer != e.Type.Pointer) throw t.Error("Invalid pointer update.");
                }
                e = new(t,"assign",e.Type,e,b);
            }
            else e = Expr.Binary(t,t.Text,e,b);
        }
        depth--;
        return e;
    }
    private static Expr Update(Token t, Expr e, bool post)
    {
        Writable(e);
        RequireValue(e);
        if (e.Type.Element?.Size == 0) throw t.Error("Cannot advance a void pointer.");
        return new(t, post ? "post" : "pre", e.Type,e);
    }
    private static Expr Deref(Token t, Expr p)
    {
        if (p.Type.Element is not { Size: > 0 } elem) throw t.Error("Expected a pointer to a non-void object.");
        if(elem.IsArray)
        {
            CType element=elem.ReadOnly?elem.Element! with {ReadOnly=true}:elem.Element!;
            return new(t,"arrayderef",element.Ptr(),p,ObjectType:elem);
        }
        return new(t,"deref",elem,p);
    }

    private Expr Unary()
    {
        Enter();
        Expr value = ParseUnary();
        depth--;
        return value;
    }
    private Expr ParseUnary()
    {
        Token t = Here;
        if(Take("offsetof"))
        {
            Need("(");CType type=Pointer(BaseType());Need(",");
            int offset=0;
            while(true)
            {
                Token field=Name();
                if(type.Record?.Fields is not {} fields)throw field.Error("offsetof requires a complete record.");
                var found=fields.Find(f=>f.Name==field.Text)??throw field.Error("Unknown member.");
                offset+=found.Offset;type=found.Type;
                while(Take("["))
                {
                    int index=InitializerIndex();Need("]");
                    if(!type.IsArray||index>=type.Length)throw field.Error("offsetof array index out of bounds.");
                    type=type.Element!;offset+=index*type.Size;
                }
                if(!Take("."))break;
            }
            Need(")");return Expr.Num(t,offset,CType.U);
        }
        if (Take("sizeof"))
        {
            int size;
            if (Is("(") && IsType(tokens[pos+1].Text))
            {
                Advance();
                size = ArrayDeclarator(Pointer(BaseType()),false,out _).Size;
                Need(")");
            }
            else size = Unary().ByteSize;
            if (size == 0) throw t.Error("sizeof(void) is undefined.");
            return Expr.Num(t,size,CType.U);
        }
        if (Is("(") && IsType(tokens[pos+1].Text))
        {
            Advance();
            CType type = Pointer(BaseType());
            Need(")");
            Expr v = Unary();
            if (type.Aggregate)throw t.Error("Cannot cast to an aggregate type.");
            if (type.Size > 0) RequireValue(v);
            if(type.Pointer&&v.Type.Floating||type.Floating&&v.Type.Pointer)throw t.Error("Cannot cast directly between floating-point and pointer types.");
            return v.Literal && type.Size > 0 ? Expr.CastLiteral(t,v,type) : new(t,"cast",type,v);
        }
        if (t.Text is "++" or "--" or "&" or "*" or "!" or "~" or "+" or "-")
        {
            Advance();
            Expr v = Unary();
            if (t.Text == "&")
            {
                if(v.ObjectType!=null)return new(t,"address",v.ObjectType.Ptr(),v);
                if (!v.Addressable) throw t.Error("Address-of needs an object.");
                return new(t,"address",v.Type.Ptr(),v);
            }
            RequireValue(v);
            if (t.Text is "++" or "--") return Update(t,v,false);
            if (t.Text == "*") return Deref(t,v);
            if (v.Type.Pointer && t.Text != "!") throw t.Error("Invalid unary pointer operation.");
            CType type = t.Text == "!" ? CType.I : v.Type.Promote;
            if(v.Type.Floating)
            {
                if(t.Text=="~")throw t.Error("Invalid floating-point operator.");
                if(v.Literal)return Expr.NumBits(t,FloatingConstants.Unary(t.Text,v.Type,v.Bits),type);
            }
            if(v.Literal)
            {
                var n=v.Type.Numeric(v.Bits);
                var result=t.Text switch {"!"=>n.IsZero?1:0,"~"=>~n,"-"=>-n,_=>n};
                return Expr.NumBits(t,(ulong)(result&type.Mask),type);
            }
            return new(t,"unary",type,v);
        }
        Expr e = Primary();
        int count = 0;
        while (Is("[") || Is("++") || Is("--") || Is(".") || Is("->"))
        {
            if (++count > 64) throw Here.Error("Too many postfix operations.");
            Token op = Advance();
            if (op.Text == "[")
            {
                Expr index = Expression();
                Need("]");
                e = Deref(op, Expr.Binary(op, "+", e, index));
            }
            else if(op.Text is "." or "->")e=FieldAccess(op,e);
            else e = Update(op,e,true);
        }
        return e;
    }

    private Expr Primary()
    {
        Token t = Advance();
        if (t.Text == "(")
        {
            Expr e = Expression();
            Need(")");
            return e;
        }
        if (t.Text.StartsWith('\''))
        {
            var bytes = Lexer.Decode(t);
            if (bytes.Count != 1) throw t.Error("Character literals hold exactly one byte.");
            return Expr.Num(t,bytes[0]);
        }
        if (t.Text.StartsWith('"'))
        {
            List<int> bytes = Lexer.Decode(t);
            while (Here.Text.StartsWith('"')) bytes.AddRange(Lexer.Decode(Advance()));
            bytes.Add(0);
            if (bytes.Count > 28672) throw t.Error("String too large for program memory.");
            string label = $"str_{unit.Strings.Count}";
            unit.Strings.Add((label,bytes.ToArray()));
            return new(t,"string",CType.Byte.Ptr(), Value:bytes.Count, Label:label);
        }
        if (char.IsAsciiDigit(t.Text[0]) || t.Text.Length>1 && t.Text[0]=='.')
        {
            var n=Lexer.Numeric(t);
            if(n.Type.Wide)unit.HasWide=true;
            return Expr.NumBits(t,n.Bits,n.Type);
        }
        if (t.Text is "true" or "false" or "NULL") return Expr.Num(t,t.Text == "true" ? 1 : 0);
        if (!t.Identifier) throw t.Error($"Expected an expression, got '{t.Text}'.");
        for (int i = scopes.Count-1; i >= 0; i--)
        {
            if (scopes[i].TryGetValue(t.Text,out var obj))
                return new(t,"var",obj.Array ? obj.Type.Ptr() : obj.Type, Var:obj,ObjectType:obj.Array?obj.Type.Arr(obj.Count):null);
            if(types[i].Constants.TryGetValue(t.Text,out int constant))return Expr.Num(t,constant);
        }
        if (Take("("))
        {
            if (!unit.Functions.TryGetValue(t.Text,out var fn))
                throw t.Error($"Unknown function '{t.Text}'. Define it or add a prototype before use.");
            List<Expr> args = [];
            if (!Is(")")) do { args.Add(Expression(2)); } while (Take(","));
            Need(")");
            if(args.Count==1&&args[0].Type.Kind=="float"&&t.Text is "fpclassify" or "isnormal"&&unit.Functions.TryGetValue(t.Text+"f",out var single))fn=single;
            if(fn.VariadicFixed>=0)
            {
                int fixedCount=fn.VariadicFixed,count=args.Count-fixedCount;
                if(count<0||count>8)throw t.Error("Formatter requires its fixed arguments and supports up to eight 16-bit values.");
                var extra=args.Skip(fixedCount).ToArray();
                args.RemoveRange(fixedCount,count);
                args.Add(Expr.NumBits(t,(ulong)count,CType.U));
                foreach(var a in extra)
                {
                    if(a.Type.Size>2||a.Type.Size==0||a.Type.Aggregate)
                        throw a.At.Error("Formatter accepts 16-bit integers and pointers; wide and floating values are unsupported.");
                    args.Add(new(a.At,"cast",CType.U,a));
                }
                while(args.Count<fn.Parameters.Count)args.Add(Expr.NumBits(t,0,CType.U));
            }
            if (args.Count != fn.Parameters.Count) throw t.Error($"'{t.Text}' expects {fn.Parameters.Count} argument(s).");
            for (int i = 0; i < args.Count; i++) CheckConversion(fn.Parameters[i].Type,args[i]);
            fn.Referenced = true;
            return new(t,"call",fn.Result, Args:args, Fn:fn);
        }
        throw t.Error($"Undeclared identifier '{t.Text}'.");
    }
}
