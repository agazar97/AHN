namespace Ahn8.Compiler;

internal sealed partial class Parser(string source,bool module = false)
{
    private readonly List<Token> tokens = Lexer.Read(source);
    private int pos, depth, loops, frame;
    private readonly Unit unit = new();
    private readonly List<Dictionary<string, Variable>> scopes = [new()];
    private readonly Dictionary<string, CType> aliases = new()
    {
        ["int8_t"]=CType.SByte, ["uint8_t"]=CType.Byte, ["int16_t"]=CType.I, ["uint16_t"]=CType.U,
        ["int32_t"]=CType.L, ["uint32_t"]=CType.UL, ["int64_t"]=CType.LL, ["uint64_t"]=CType.ULL,
        ["size_t"]=CType.U, ["ptrdiff_t"]=CType.I, ["uintptr_t"]=CType.U, ["intptr_t"]=CType.I,
        ["bool"]=CType.Bool, ["_Bool"]=CType.Bool, ["void"]=CType.Void
    };
    private Function? function;
    private Token Here => tokens[pos];
    private bool Is(string s) => Here.Text == s;
    private Token Advance()
    {
        if (Is("<end>")) throw Here.Error("Unexpected end of input.");
        return tokens[pos++];
    }
    private bool Take(string s)
    {
        if (!Is(s)) return false;
        Advance();
        return true;
    }
    private Token Need(string s) => Is(s) ? Advance() : throw Here.Error($"Expected '{s}', got '{Here.Text}'.");
    private void Enter()
    {
        if (++depth > 100) throw Here.Error("Nesting limit reached.");
    }
    private bool IsType(string s) => TryAlias(s,out _) ||
        s is "struct" or "union" or "enum" or "float" or "double" or "int" or "char" or "short" or "long" or "unsigned" or "signed" or "const" or "volatile";
    private Token Name()
    {
        if (!Here.Identifier || IsType(Here.Text) || Here.Text is "if" or "else" or "for" or "while" or "do"
            or "return" or "continue" or "break" or "sizeof" or "switch" or "case" or "default" or "goto"
            or "static" or "auto" or "extern" or "register" or "typedef" or "float" or "double" or "long"
            or "enum" or "struct" or "union" or "true" or "false" or "NULL")
            throw Here.Error("Expected an identifier.");
        return Advance();
    }

    private CType BaseType()
    {
        bool constant = false, signed = false, unsigned = false, small = false, word = false, character = false;
        int longs=0;
        CType? named = null;
        while (IsType(Here.Text))
        {
            Token t = Advance();
            switch (t.Text)
            {
                case "const": constant = true; break;
                case "volatile": break; // All object accesses are emitted.
                case "unsigned" when !unsigned: unsigned = true; break;
                case "signed" when !signed: signed = true; break;
                case "int" when !word: word = true; break;
                case "long" when longs<2: longs++; break;
                case "short" when !small: small = true; break;
                case "char" when !character: character = true; break;
                case "float" when named==null: named=CType.F;break;
                case "double" when named==null: named=CType.D;break;
                case "struct": case "union": case "enum":
                    if(named!=null)throw t.Error("Invalid type specifiers.");
                    named=ReadTag(t); break;
                default:
                    if (named != null || !TryAlias(t.Text, out named))
                        throw t.Error("Invalid type specifiers.");
                    break;
            }
        }
        bool standard = signed || unsigned || small || word || character || longs>0;
        if (signed && unsigned || (character && (word || small || longs>0) || small && longs>0) || standard == (named != null))
            throw Here.Error("Expected one supported C type.");
        CType type = named ?? (character ? (signed ? CType.SByte : CType.Byte) : CType.Integer(longs==2?8:longs==1?4:2,unsigned));
        if(type.Wide)unit.HasWide=true;
        return constant ? type with { ReadOnly = true } : type;
    }
    private CType Pointer(CType type)
    {
        while (Take("*"))
        {
            type = type.Ptr();
            while (Here.Text is "const" or "volatile")
                if (Advance().Text == "const") type = type with { ReadOnly = true };
        }
        return type;
    }

    internal Unit Parse()
    {
        while (!Is("<end>"))
        {
            bool alias = Take("typedef");
            bool isStatic = !alias && Take("static"), external = !alias && !isStatic && Take("extern");
            if (external && !module) throw Here.Error("Use compile -c or a project build for extern objects.");
            if (!IsType(Here.Text)) throw Here.Error($"Expected a supported type, got '{Here.Text}'.");
            CType basis = BaseType();
            if(Is(";")&&basis.Record!=null&&!alias&&!isStatic&&!external){Advance();continue;}
            if(Is(";")&&tokens[pos-1].Text=="}"&&!alias&&!isStatic&&!external){Advance();continue;}
            CType type = Pointer(basis);
            Token name = Name();
            if (alias)
            {
                DeclareAlias(name,ArrayDeclarator(type,false,out _));
                while(Take(","))
                {
                    CType ty=Pointer(basis);Token aliasName=Name();
                    DeclareAlias(aliasName,ArrayDeclarator(ty,false,out _));
                }
                Need(";");
            }
            else if (Take("(")) ParseFunction(name, type,isStatic);
            else foreach (var st in Variables(basis, type, name,isStatic,external)) unit.Globals.Add((Init)st);
        }
        unit.Functions.TryGetValue("main",out var entry);
        if (!module && (entry == null || entry.Body == null))
            throw Here.Error("Define int main(void) or void main(void).");
        if (entry?.Body != null && (entry.Parameters.Count != 0 || entry.Result.Kind is not ("int" or "void") || module && entry.Static))
            throw entry.Name.Error("Use a non-static int main(void) or void main(void).");
        foreach (var f in unit.Functions.Values)
            if (f.Referenced && f.Body == null && (!module || f.Static)) throw f.Name.Error($"No definition of '{f.Name.Text}'.");
        foreach(var c in types[0].Constants)unit.Constants.Add(c.Key,c.Value);
        return unit;
    }

    private void ParseFunction(Token name, CType result,bool isStatic)
    {
        if(result.Aggregate)throw name.Error("Aggregate return by value is unsupported; pass a pointer.");
        List<Variable> pars = [];
        int variadic=-1;
        frame = 0;
        if (Is("void") && tokens[pos+1].Text == ")") Advance();
        if (!Is(")"))
        {
            do
            {
                if(Take("..."))
                {
                    if(name.Text is not ("printf" or "snprintf" or "ahn8_console_printf") || pars.Count==0)
                        throw name.Error("Variadic declarations are currently supported only for the SDK formatters.");
                    variadic=pars.Count;
                    for(int i=0;i<9;i++){pars.Add(new(name with {Text=""},CType.U,frame,0));frame+=2;}
                    break;
                }
                CType type = Pointer(BaseType());
                Token id = Is(",") || Is(")") || Is("[") ? Here with { Text = "" } : Name();
                if(Is("[")||type.IsArray)
                {
                    CType array=ArrayDeclarator(type,true,out _);
                    CType elem=array.ReadOnly?array.Element! with {ReadOnly=true}:array.Element!;
                    type=elem.Ptr();
                }
                if(type.Aggregate)throw id.Error("Aggregate parameter by value is unsupported; pass a pointer.");
                if (type.Size == 0) throw id.Error("Invalid void parameter.");
                if (pars.Sum(p=>Math.Max(2,p.Type.Size))+Math.Max(2,type.Size)+(result.Wide?2:0)>126) throw id.Error("Parameter words exceed stack-relative ABI limit (63 words including hidden return pointer).");
                pars.Add(new(id, type, frame, 0));
                frame += type.Size;
            } while (Take(","));
        }
        Need(")");
        if (scopes[0].ContainsKey(name.Text)) throw name.Error("Name already used by an object.");
        if (!unit.Functions.TryGetValue(name.Text, out var f))
        {
            f = new(name,result,pars,module && !isStatic? ExternalSymbol(name.Text) : $"fn_{name.Text}_{unit.Functions.Count}",isStatic);
            f.VariadicFixed=variadic;
            unit.Functions.Add(name.Text, f);
        }
        if (f.VariadicFixed!=variadic || f.Static != isStatic || f.Result != result || !pars.Select(p=>p.Type).SequenceEqual(f.Parameters.Select(p=>p.Type)))
            throw name.Error("Conflicting function declaration.");
        if (Take(";")) return;
        if(variadic>=0)throw name.Error("User-defined variadic functions are not supported in this release.");
        if (f.Body != null) throw name.Error("Duplicate function definition.");
        f.Parameters = pars;
        function = f;
        PushScope();
        foreach (var p in pars)
            if (p.Name.Text == "" || !scopes[^1].TryAdd(p.Name.Text, p))
                throw p.Name.Error("Function definition needs unique parameter names.");
        f.Body = Compound(false);
        foreach(var jump in f.Jumps)if(!f.Labels.Contains(jump.Text))throw jump.Error("Unknown goto label.");
        f.Frame = Math.Max(frame, 8);
        PopScope();
        function = null;
    }

    private int ArraySize()
    {
        Expr e = Expression(2);
        if (!e.Literal || e.Type.Pointer || e.Type.Floating || e.Type.Numeric(e.Bits) < 1 || e.Type.Numeric(e.Bits) > 8192) throw e.At.Error("Array bound must be constant, from 1 to 8192.");
        return (int)e.Bits;
    }

    internal static string ExternalSymbol(string name) => "c_"+Convert.ToHexString(System.Text.Encoding.ASCII.GetBytes(name));

    private List<Statement> Variables(CType basis, CType type, Token name,bool isStatic=false,bool external=false)
    {
        List<Statement> list = [];
        while (true)
        {
            bool global = function == null;
            bool localStatic=!global&&isStatic;
            bool stored=global||localStatic;
            if(localStatic)unit.HasWide=true; // use relocatable symbols and scoped static debug metadata
            if (type.Size == 0) throw name.Error("Cannot declare a void object.");
            bool previousImport=global && unit.Imports.ContainsKey(name.Text);
            if (types[^1].Constants.ContainsKey(name.Text)||types[^1].Aliases.ContainsKey(name.Text)||scopes[^1].ContainsKey(name.Text) && !previousImport || global && unit.Functions.ContainsKey(name.Text))
                throw name.Error($"Duplicate name '{name.Text}'.");
            int count = 0;
            CType full=ArrayDeclarator(type,true,out bool inferred);
            if(full.IsArray){count=inferred?-1:full.Length;type=full.ReadOnly?full.Element! with {ReadOnly=true}:full.Element!;}
            List<Expr>? values = null;
            List<InitValue>? members=null;
            if (Take("="))
            {
                if(external) throw name.Error("Extern variables cannot have an initializer in this subset.");
                if(type.Aggregate || full.IsArray && Here.Text=="{" && HasArrayDesignator())
                {
                    members=AggregateValues(full,ref count,inferred);
                }
                else
                {
                values = [];
                if (count != 0 && Here.Text.StartsWith('"') && type.Size == 1)
                {
                    Token literal = Advance();
                    var bytes = Lexer.Decode(literal);
                    if (count != bytes.Count) bytes.Add(0);
                    foreach (int b in bytes) values.Add(Expr.Num(literal,b));
                }
                else if (Take("{"))
                {
                    if (!Is("}")) do { values.Add(Expression(2)); } while (Take(",") && !Is("}"));
                    Need("}");
                }
                else if (count == 0) values.Add(Expression(2));
                else throw Here.Error("Use an initializer list for this array.");
                if (values.Count == 0) throw name.Error("Empty initializer.");
                foreach (var e in values) CheckConversion(type,e);
                }
            }
            if (count < 0) count = values?.Count ?? throw name.Error("Specify the array size or an initializer.");
            if(count>0 && type.Size>8192/count)throw name.Error("Array exceeds 8 KiB.");
            if (values?.Count > Math.Max(1, count)) throw name.Error("Too many initializers.");
            if(localStatic && (values?.Any(e=>!StaticInitializer(e))==true||members?.Any(e=>!StaticInitializer(e.Value))==true))
                throw name.Error("Local static initializer must be a constant or address of a static object.");
            var v = new Variable(name,type,stored ? 0x8000+unit.GlobalBytes : frame,count,
                stored ? global&&module&&!isStatic ? ExternalSymbol(name.Text) : $"g_{name.Text}_{unit.GlobalBytes}" : null,
                isStatic,external,localStatic);
            if(previousImport)
            {
                var old=unit.Imports[name.Text];
                if(isStatic||old.Type!=type||old.Count!=count) throw name.Error("Conflicting extern object declaration.");
                if(!external) unit.Imports.Remove(name.Text);
            }
            if(external) unit.Imports[name.Text]=v;
            else if(stored) unit.GlobalBytes+=v.Size;
            else frame+=v.Size;
            if (unit.GlobalBytes > 8192 || frame > 8192) throw name.Error("Globals or one function frame exceed 8 KiB.");
            scopes[^1][name.Text]=v;
            if(!external)
            {
                if(localStatic){unit.Globals.Add(new Init(name,v,values,members));list.Add(new Init(name,v,null));}
                else list.Add(new Init(name,v,values,members));
            }
            if (!Take(",")) break;
            type = Pointer(basis);
            name = Name();
        }
        Need(";");
        return list;
    }

    private static bool StaticInitializer(Expr e)=>e.Literal||e.Op=="string"||
        e.Op=="var"&&e.Var!.Array&&e.Var.Label!=null||
        e.Op=="address"&&e.Left.Op=="var"&&e.Left.Var!.Label!=null;
    private bool HasArrayDesignator()
    {
        int braces=0,parens=0;
        for(int i=pos;i<tokens.Count;i++)
        {
            string t=tokens[i].Text;
            if(t=="{")braces++;else if(t=="}"){if(--braces==0)break;}
            else if(t=="(")parens++;else if(t==")")parens--;
            else if(t=="["&&braces==1&&parens==0&&i>pos&&tokens[i-1].Text is "{" or ",")return true;
        }
        return false;
    }

    private Block Compound(bool scope = true)
    {
        Token t = Need("{");
        if (scope) PushScope();
        List<Statement> items = [];
        while (!Take("}"))
        {
            if (Is("<end>")) throw Here.Error("Missing '}' at the end of a block.");
            if (IsType(Here.Text)||Is("typedef")||Is("static"))
            {
                bool alias=Take("typedef");
                bool localStatic=!alias&&Take("static");
                CType type = BaseType();
                if(!alias&&Is(";")&&(type.Record!=null||tokens[pos-1].Text=="}"))Advance();
                else if(alias)
                {
                    do
                    {
                        CType ty=Pointer(type);Token name=Name();
                        DeclareAlias(name,ArrayDeclarator(ty,false,out _));
                    }while(Take(","));
                    Need(";");
                }
                else items.AddRange(Variables(type, Pointer(type), Name(),localStatic));
            }
            else items.Add(ParseStatement());
        }
        if (scope) PopScope();
        return new(t,items);
    }
    private Expr Condition()
    {
        Need("(");
        Expr test = Expression();
        RequireValue(test);
        Need(")");
        return test;
    }
    private Statement ParseStatement()
    {
        Enter();
        Statement result = ReadStatement();
        depth--;
        return result;
    }
    private Statement ReadStatement()
    {
        Token t = Here;
        if (Is("{")) return Compound();
        if(t.Identifier&&tokens[pos+1].Text==":")
        {
            Token label=Advance();Need(":");
            if(!function!.Labels.Add(label.Text))throw label.Error("Duplicate label.");
            return new LabelStmt(label,ParseStatement());
        }
        if(Take("goto"))
        {
            Token label=Name();Need(";");function!.Jumps.Add(label);return new GotoStmt(label);
        }
        if (Take("if"))
        {
            Expr cond = Condition();
            var yes = ParseStatement();
            return new Branch(t,cond,yes, Take("else") ? ParseStatement() : null);
        }
        if(Take("switch"))return ReadSwitch(t);
        if (Take("while") || Take("do") || Take("for"))
        {
            bool post = t.Text == "do";
            Expr? test = null, next = null;
            List<Statement> items = [];
            PushScope();
            if (t.Text == "for")
            {
                Need("(");
                if (IsType(Here.Text)||Is("static"))
                {
                    bool localStatic=Take("static");
                    CType type = BaseType();
                    items.AddRange(Variables(type,Pointer(type),Name(),localStatic));
                }
                else if (!Take(";"))
                {
                    items.Add(new ActionStmt(t,"expr",Expression()));
                    Need(";");
                }
                if (!Is(";")) { test = Expression(); RequireValue(test); }
                Need(";");
                if (!Is(")")) next = Expression();
                Need(")");
            }
            else if (!post) test = Condition();
            loops++;
            var body = ParseStatement();
            loops--;
            if (post) { Need("while"); test = Condition(); Need(";"); }
            items.Add(new Loop(t,test,body,next,post));
            PopScope();
            return new Block(t,items);
        }
        if (Take("break") || Take("continue"))
        {
            if (loops==0&&(t.Text=="continue"||switches==0)) throw t.Error($"'{t.Text}' requires a loop or switch.");
            Need(";");
            return new ActionStmt(t,t.Text);
        }
        if (Take("return"))
        {
            Expr? value = Is(";") ? null : Expression();
            if ((value == null) != (function!.Result.Size == 0)) throw t.Error("Return value does not match the function type.");
            if (value != null) CheckConversion(function.Result,value);
            Need(";");
            return new ActionStmt(t,"return",value);
        }
        if (t.Text is "switch" or "goto" or "static" or "struct" or "enum" or "union" or "float" or "long" or "double")
            throw t.Error($"Unsupported in this C subset: {t.Text}.");
        Expr? effect = Is(";") ? null : Expression();
        Need(";");
        return new ActionStmt(t,"expr",effect);
    }
}
