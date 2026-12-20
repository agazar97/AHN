namespace Ahn8.Compiler;

internal sealed partial class Parser
{
    private sealed class TypeScope
    {
        internal readonly Dictionary<string,CType> Aliases=[];
        internal readonly Dictionary<string,StructDef> Structs=[];
        internal readonly HashSet<string> Enums=[];
        internal readonly Dictionary<string,int> Constants=[];
    }
    private readonly List<TypeScope> types=[new()];
    private int structId, switches;
    private void PushScope() { scopes.Add(new()); types.Add(new()); }
    private void PopScope() { scopes.RemoveAt(scopes.Count-1); types.RemoveAt(types.Count-1); }

    private bool TryAlias(string name,out CType? type)
    {
        for(int i=types.Count-1;i>=0;i--)
        {
            if(types[i].Aliases.TryGetValue(name,out type))return true;
            if(scopes[i].ContainsKey(name)||types[i].Constants.ContainsKey(name))break;
        }
        return aliases.TryGetValue(name,out type);
    }
    private void DeclareAlias(Token name,CType type)
    {
        if(unit.Functions.ContainsKey(name.Text)&&function==null||scopes[^1].ContainsKey(name.Text)||
            types[^1].Constants.ContainsKey(name.Text)||!types[^1].Aliases.TryAdd(name.Text,type))
            throw name.Error("Name already used.");
    }

    private CType ReadTag(Token keyword)
    {
        Enter();
        CType t=ReadTagCore(keyword);
        depth--;
        return t;
    }
    private CType ReadTagCore(Token keyword)
    {
        Token? tag=Here.Identifier&&!Is("{")?Advance():null;
        bool define=Take("{");
        if(tag==null&&!define)throw Here.Error("Expected a tag or definition.");
        if(keyword.Text=="enum")
        {
            if(!define)
            {
                if(!types.Any(s=>s.Enums.Contains(tag!.Value.Text)))throw keyword.Error("Unknown enum tag.");
                return CType.I;
            }
            if(tag is Token eTag && (!types[^1].Enums.Add(eTag.Text)||types[^1].Structs.ContainsKey(eTag.Text)))
                throw eTag.Error("Duplicate tag definition.");
            int next=0;
            if(Is("}"))throw Here.Error("An enum needs at least one member.");
            do
            {
                Token n=Name();
                if(Take("="))
                {
                    Expr v=Expression(2);
                    if(!v.Literal||v.Type.Pointer||v.Type.Floating||v.Type.Aggregate||v.Type.Numeric(v.Bits)<-32768||v.Type.Numeric(v.Bits)>32767)
                        throw n.Error("Enumerator must be a signed 16-bit integer constant.");
                    next=(int)v.Type.Numeric(v.Bits);
                }
                if(next>32767||next< -32768)throw n.Error("Enumerator exceeds int.");
                if(scopes[^1].ContainsKey(n.Text)||types[^1].Aliases.ContainsKey(n.Text)||
                    function==null&&unit.Functions.ContainsKey(n.Text)||!types[^1].Constants.TryAdd(n.Text,next))
                    throw n.Error("Duplicate enumerator.");
                next++;
            } while(Take(",")&&!Is("}"));
            Need("}");
            return CType.I;
        }

        StructDef? record=null;
        if(tag is Token t)
        {
            if(define)
            {
                if(types[^1].Enums.Contains(t.Text))throw t.Error("Tag already defined as enum.");
                types[^1].Structs.TryGetValue(t.Text,out record);
                if(record?.Fields!=null||record?.Defining==true)throw t.Error("Duplicate struct definition.");
            }
            else
                for(int i=types.Count-1;i>=0;i--)
                {
                    if(types[i].Enums.Contains(t.Text))throw t.Error("Tag denotes an enum.");
                    if(types[i].Structs.TryGetValue(t.Text,out record))break;
                }
        }
        if(record==null)
        {
            record=new(tag?.Text,++structId,keyword.Text=="union");
            if(tag is Token n)types[^1].Structs.Add(n.Text,record);
        }
        if(record.Union!=(keyword.Text=="union"))throw keyword.Error("Tag kind does not match previous declaration.");
        if(define)
        {
            record.Defining=true;
            List<Field> fields=[];
            int offset=0;
            while(!Take("}"))
            {
                if(Is("<end>"))throw Here.Error("Missing '}' in struct.");
                CType basis=BaseType();
                do
                {
                    CType ty=Pointer(basis);
                    Token name=Name();
                    ty=ArrayDeclarator(ty,false,out _);
                    if(ty.Size==0||ty.Size>8192-(record.Union?0:offset))throw name.Error("Incomplete or oversized struct member.");
                    if(fields.Any(f=>f.Name==name.Text))throw name.Error("Duplicate struct member.");
                    fields.Add(new(name.Text,ty,record.Union?0:offset));
                    offset=record.Union?Math.Max(offset,ty.Size):offset+ty.Size;
                }while(Take(","));
                Need(";");
            }
            if(fields.Count==0)throw keyword.Error("Empty structs are unsupported.");
            record.Fields=fields;
            record.Size=offset;
            record.Defining=false;
        }
        return new(record.Union?"union":"struct",Record:record);
    }

    // Consume consecutive dimensions and construct row-major array types.
    // The outermost omitted bound is inferred from a brace initializer or
    // decays for a parameter. Inner bounds must be explicit.
    private CType ArrayDeclarator(CType basis,bool infer,out bool omitted)
    {
        List<int> dims=[];
        omitted=false;
        while(Take("["))
        {
            if(dims.Count>=8)throw Here.Error("At most eight array dimensions are supported.");
            if(Is("]"))
            {
                if(!infer||dims.Count!=0)throw Here.Error("Only the outer array bound may be omitted.");
                dims.Add(1); omitted=true;
            }
            else dims.Add(ArraySize());
            Need("]");
        }
        for(int i=dims.Count-1;i>=0;i--)
        {
            if(basis.Size==0||basis.Size>8192/dims[i])throw Here.Error("Array is incomplete or exceeds 8 KiB.");
            basis=basis.Arr(dims[i]);
        }
        return basis;
    }
    private static CType Unqualified(CType type)=>type with {ReadOnly=false};

    private static bool HasConst(CType type)
    {
        if(type.ReadOnly)return true;
        if(type.IsArray)return HasConst(type.Element!);
        return type.Record?.Fields?.Any(f=>HasConst(f.Type))==true;
    }

    private List<InitValue> AggregateValues(CType type,ref int count,bool infer)
    {
        List<InitValue> values=[];
        if(infer)
        {
            if(!type.IsArray)throw Here.Error("An omitted bound requires an array.");
            Need("{");
            count=0;int index=0;HashSet<int> seen=[];
            while(!Is("}"))
            {
                if(Take("[")){index=InitializerIndex();Need("]");Need("=");}
                if(index>=8192/type.Element!.Size)throw Here.Error("Inferred array exceeds 8 KiB.");
                if(!seen.Add(index))throw Here.Error("Duplicate array initializer.");
                ReadInitializer(type.Element!,index*type.Element!.Size,values);
                count=Math.Max(count,++index);
                if(!Take(","))break;
            }
            Need("}");
            if(count==0)throw Here.Error("Empty initializer.");
        }
        else ReadInitializer(type,0,values);
        return values;
    }
    private void ReadInitializer(CType t,int offset,List<InitValue> outValues)
    {
        Enter();
        if(t.IsArray&&t.Element!.Size==1&&!t.Element.Aggregate&&Here.Text.StartsWith('"'))
        {
            Token raw=Advance(); var bytes=Lexer.Decode(raw);
            if(bytes.Count<t.Length)bytes.Add(0);
            if(bytes.Count>t.Length)throw raw.Error("String exceeds array bound.");
            for(int i=0;i<bytes.Count;i++)outValues.Add(new(offset+i,t.Element,Expr.Num(raw,bytes[i])));
        }
        else if(Take("{"))
        {
            int i=0;HashSet<int> seen=[];
            while(!Is("}"))
            {
                if(Take(".")){
                    Token name=Name();
                    if(t.Record?.Fields is not {} fields)throw name.Error("Field designator requires a record.");
                    i=fields.FindIndex(f=>f.Name==name.Text);
                    if(i<0)throw name.Error("Unknown member designator.");
                    Need("=");
                }else if(Take("[")){
                    if(!t.IsArray)throw Here.Error("Array designator requires an array.");
                    i=InitializerIndex();Need("]");Need("=");
                }
                if(t.Kind=="union"&&seen.Count>0)throw Here.Error("A union initializer selects one member.");
                if(!seen.Add(i))throw Here.Error("Duplicate initializer designator.");
                CType member; int at;
                if(t.IsArray&&i<t.Length) {member=t.Element!;at=offset+i*member.Size;}
                else if(t.Record?.Fields is { } fs&&i<fs.Count) {member=fs[i].Type;at=offset+fs[i].Offset;}
                else if(!t.Aggregate&&i==0){member=t;at=offset;}
                else throw Here.Error("Too many aggregate initializers.");
                ReadInitializer(member,at,outValues); i++;
                if(!Take(","))break;
            }
            Need("}");
            if(seen.Count==0)throw Here.Error("Empty initializer.");
        }
        else
        {
            if(t.IsArray)throw Here.Error("Use nested braces for arrays inside aggregates.");
            Expr value=Expression(2);
            CheckConversion(t,value);
            outValues.Add(new(offset,t,value));
        }
        depth--;
    }
    private int InitializerIndex()
    {
        Expr e=Expression(2);
        if(!e.Literal||e.Type.Pointer||e.Type.Floating||e.Type.Numeric(e.Bits)<0||e.Type.Numeric(e.Bits)>=8192)
            throw e.At.Error("Initializer index must be a nonnegative integer constant below 8192.");
        return (int)e.Bits;
    }

    private Expr FieldAccess(Token op,Expr expr)
    {
        if(op.Text=="->")expr=Deref(op,expr);
        if(expr.Type.Record?.Fields is not { } members||!expr.Addressable)
            throw op.Error("Member access requires a complete struct object.");
        Token member=Name();
        var field=members.Find(f=>f.Name==member.Text)??throw member.Error("Unknown struct member.");
        CType type=expr.Type.ReadOnly?field.Type with {ReadOnly=true}:field.Type;
        if(type.IsArray)
        {
            CType element=type.ReadOnly?type.Element! with {ReadOnly=true}:type.Element!;
            return new(member,"arraymember",element.Ptr(),expr,Value:field.Offset,ObjectType:type);
        }
        return new(member,"member",type,expr,Value:field.Offset);
    }

    private Statement ReadSwitch(Token t)
    {
        Expr test=Condition();
        if(test.Type.Pointer||test.Type.Floating)throw t.Error("Switch requires an integer expression.");
        Need("{");
        switches++;
        PushScope();
        List<SwitchClause> clauses=[];
        HashSet<ulong> seen=[];
        bool hasDefault=false;
        while(!Take("}"))
        {
            Token label=Advance();
            ulong? value=null;
            if(label.Text=="case")
            {
                Expr constant=Expression(2);
                if(!constant.Literal||constant.Type.Pointer||constant.Type.Floating||constant.Type.Aggregate)
                    throw label.Error("Case requires an integer constant.");
                value=test.Type.Promote.ConvertFrom(constant.Type,constant.Bits);
                if(!seen.Add(value.Value))throw label.Error("Duplicate case.");
            }
            else if(label.Text=="default")
            {
                if(hasDefault)throw label.Error("Duplicate default.");
                hasDefault=true;
            }
            else throw label.Error("Expected case or default label.");
            Need(":");
            List<Statement> items=[];
            while(!Is("}")&&!Is("case")&&!Is("default"))
            {
                if(IsType(Here.Text)||Is("typedef"))throw Here.Error("Place declarations inside a braced case block.");
                items.Add(ParseStatement());
            }
            clauses.Add(new(label,value,items));
        }
        PopScope();
        switches--;
        return new SwitchStmt(t,test,clauses);
    }
}
