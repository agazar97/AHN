using Ahn8.Assembly;

namespace Ahn8.Compiler;

// Absolute global addresses or RP3-relative slots valid over [Start, End).
public sealed record DebugVariable(string Name, string Type, int Width, int Count, bool Signed, bool Pointer,
    int Offset, string? Function, int Start, int End);

public sealed record Compilation(string AssemblyText, AssemblyResult Program,
    IReadOnlyDictionary<ushort,int> SourceMap, IReadOnlyDictionary<string,ushort> Names,
    int GlobalBytes, IReadOnlyList<DebugVariable> Variables, IReadOnlyDictionary<ushort,string>? LinkedFaults = null, DebugModule[]? DebugModules=null, string Optimization="O0", int Optimizations=0, LinkedImage? Link=null)
{
    public string? FaultAt(ushort pc)
    {
        if(LinkedFaults!=null) return LinkedFaults.GetValueOrDefault(pc);
        if (Program.Symbols.TryGetValue("__div_zero", out int div) && pc == div+1)
            return "C runtime stopped on division by zero.";
        if (Program.Symbols.TryGetValue("__frame_fault", out int frame) && pc == frame+1)
            return "C runtime exhausted local frame memory.";
        return null;
    }
}

public static class CCompiler
{
    public static ObjectFile CompileObject(string source,string name="module.c",HeaderResolver? headers=null,bool optimize=true)
        => CompileObject(source,OptimizationProfiles.Legacy(optimize),name,headers);
    public static ObjectFile CompileObject(string source,OptimizationLevel level,string name="module.c",HeaderResolver? headers=null)
        => BuildObject(Preprocessor.Prepare(source,name,headers),name,level);
    internal static ObjectFile CompileRuntimeObject(string source,string name,OptimizationLevel level,IReadOnlySet<string> required)
        => BuildObject(Preprocessor.Prepare(source,name,null),name,level,required);

    private static ObjectFile BuildObject(PreparedSource prepared,string name,OptimizationLevel level,IReadOnlySet<string>? required=null)
    {
        try
        {
            Unit unit=new Parser(prepared.Text,true).Parse();
            int removed=level.Advanced()?Reachability.Prune(unit,required):0;
            var obj=new Generator(unit,prepared.Text,prepared,level,removed).BuildObject(name);
            var c=obj.C!;
            return obj with { C=c with {
                Locations=c.Lines.ToDictionary(x=>x.Key,x=>prepared.Origin(x.Value)),
                Lines=c.Lines.ToDictionary(x=>x.Key,x=>prepared.Origin(x.Value).Line)
            }};
        }
        catch(CompileError ex){throw prepared.Remap(ex);}
    }

    public static Compilation Compile(string source,string name="module.c",HeaderResolver? headers=null,bool optimize=true)
        => Compile(source,OptimizationProfiles.Legacy(optimize),name,headers);
    public static Compilation Compile(string source,OptimizationLevel level,string name="module.c",HeaderResolver? headers=null)
    {
        var prepared=Preprocessor.Prepare(source,name,headers);
        if(prepared.RequiresLink)
        {
            var linked=RuntimeLibrary.Link([BuildObject(prepared,name,level)],level);
            var result=ProjectCompiler.DebugInfo(linked);
            return result with { SourceMap=linked.SourceMap.Where(x=>x.Value.File==name).ToDictionary(x=>x.Key,x=>x.Value.Line) };
        }
        try
        {
            Unit unit=new Parser(prepared.Text).Parse();
            if(unit.HasWide)
            {
                var linked=RuntimeLibrary.Link([BuildObject(prepared,name,level)],level);
                return ProjectCompiler.DebugInfo(linked) with { SourceMap=linked.SourceMap.Where(x=>x.Value.File==name).ToDictionary(x=>x.Key,x=>x.Value.Line) };
            }
            int removed=level.Advanced()?Reachability.Prune(unit,null):0;
            var result=new Generator(unit,prepared.Text,prepared,level,removed).Build(name);
            return result with {SourceMap=result.SourceMap.ToDictionary(x=>x.Key,x=>prepared.Origin(x.Value).Line)};
        }
        catch(CompileError ex){throw prepared.Remap(ex);}
    }
}

// RP0 is the value register, RP1/RP2 are scratch, RP3 is the frame pointer.
// The hardware stack holds return addresses, arguments and expression temporaries.
internal sealed partial class Generator(Unit unit, string source,PreparedSource? mapping=null,OptimizationLevel level=OptimizationLevel.O1,int eliminated=0)
{
    private readonly string[] input = source.ReplaceLineEndings("\n").Split('\n');
    private readonly List<string> lines = [];
    private readonly List<int> origins = [0];
    private readonly Stack<(string Exit,string Next)> loops = new();
    private readonly Stack<string> breaks = new();
    private int line, id, lastLine;
    private Function current = null!;
    private string exit = "";
    private string UserLabel(string name)=>current.Label+"_label_"+Convert.ToHexString(System.Text.Encoding.ASCII.GetBytes(name));
    private bool multiply, divide;
    private readonly List<(Variable Var, string Function, string Start, string End)> locals = [];
    private int pushed, peak, optimizations=eliminated;
    private bool optimize=>level!=OptimizationLevel.O0;
    private bool advanced=>level.Advanced();
    private bool fast=>level==OptimizationLevel.O3;
    private bool small=>level==OptimizationLevel.Os;
    private static string TypeName(CType t) => t.Kind switch
    {
        "sbyte"=>"int8_t", "byte"=>"uint8_t", "unsigned"=>"uint16_t", "int"=>"int16_t",
        "int32"=>"int32_t","uint32"=>"uint32_t","int64"=>"int64_t","uint64"=>"uint64_t",
        "struct" or "union"=>t.Kind+" "+(t.Record!.Tag??"(anonymous)"),
        "array"=>TypeName(t.Element!)+$"[{t.Length}]",
        "pointer"=>TypeName(t.Element!)+"*", _=>t.Kind
    };
    private static DebugVariable Watch(Variable v,string? fn=null,int start=0,int end=65536) =>
        new(v.Name.Text,TypeName(v.Type),v.Type.Size,v.Count,v.Type.Kind is "int" or "sbyte" or "int32" or "int64",
            v.Type.Pointer,v.Offset,fn,start,end);
    // Keep v0.4's scalar/array watch wire format. Expand record fields
    // and a bounded preview of aggregate arrays into scalar watch entries.
    private static IEnumerable<Variable> Flatten(Variable v)
    {
        IEnumerable<Variable> Walk(string name,CType ty,int count,int offset)
        {
            if(count>0)
            {
                if(!ty.Aggregate)
                {
                    yield return v with {Name=v.Name with {Text=name},Type=ty,Count=count,Offset=offset};
                    yield break;
                }
                for(int i=0;i<Math.Min(count,12);i++)
                    foreach(var leaf in Walk($"{name}[{i}]",ty,0,offset+i*ty.Size))yield return leaf;
            }
            else if(ty.IsArray)
                foreach(var leaf in Walk(name,ty.Element!,ty.Length,offset))yield return leaf;
            else if(ty.Record?.Fields is {} fs)
                foreach(var field in fs)
                    foreach(var leaf in Walk(name+"."+field.Name,field.Type,0,offset+field.Offset))yield return leaf;
            else yield return v with {Name=v.Name with {Text=name},Type=ty,Count=0,Offset=offset};
        }
        return Walk(v.Name.Text,v.Type,v.Count,v.Offset).Take(256);
    }

    private string Label() => $"L_{++id}";
    private void Raw(string s)
    {
        if (lines.Count >= 45000) throw new CompileError(Math.Max(1,line),1,"Program exceeds the code generation limit.");
        lines.Add(s);
        origins.Add(line);
    }
    private void Mark(string s) => Raw(s+":");
    private void Emit(params string[] code)
    {
        if (line > 0 && lastLine != line)
        {
            string excerpt = input[line-1].Trim();
            var loc=mapping?.Origin(line);
            Raw($"; C {(loc==null?line.ToString():loc.File+":"+loc.Line)}  {excerpt[..Math.Min(excerpt.Length,120)]}");
        }
        lastLine = line;
        foreach (string op in code)
        {
            // Reserve enough frame space to bound the separate hardware stack too.
            if (op.StartsWith("PUSH16 ")) pushed += 2;
            if (op.StartsWith("POP16 ")) pushed -= 2;
            if (op.StartsWith("ADJSP +")) pushed -= int.Parse(op[7..]);
            peak = Math.Max(peak,pushed);
            Raw("    "+op);
        }
    }
    private void Datum(string label,int[] data)
    {
        Mark(label);
        foreach (var row in data.Chunk(16)) Raw("    .byte "+string.Join(",",row));
    }
    internal Compilation Build(string name)
    {
        Raw("; AHN-8 Studio 1.0.0  |  generated for ISA 1.0");
        Raw(".org 0");
        Raw(".word __boot");
        foreach (var obj in unit.Globals) Raw($".equ {obj.Var.Label}, 0x{obj.Var.Offset:X4}");
        Raw(".org 0x1000");
        Mark("__boot");
        Emit("LDI16 RP3,0xC000");
        if (unit.GlobalBytes > 0) Clear("0x8000",unit.GlobalBytes);
        foreach (var obj in unit.Globals) Initialize(obj);
        line = 0;
        Emit($"CALL {unit.Functions["main"].Label}");
        Mark("__stop");
        Emit("HALT","JR __stop");
        foreach (var f in unit.Functions.Values)
            if (f.Body != null) FunctionCode(f);
        line = 0;
        Mark("__frame_fault");
        Emit("HALT","JR __frame_fault");
        if (multiply) Runtime(Multiply);
        if (divide) Runtime(Divide);
        EmitSizeHelpers();
        foreach (var (label,bytes) in unit.Strings) Datum(label,bytes);
        foreach (var (label,bytes) in initialData) Datum(label,bytes);

        string asm = string.Join('\n',lines) + "\n";
        AssemblyResult result;
        try {
            result=Assembler.Assemble(asm);
            if(advanced)
            {
                if(RelaxBranches(result.Listing.Where(r=>r.Instruction).Select(r=>new BranchRow(r.Line,r.Address,r.Bytes.Length)).ToArray(),result.Symbols))
                {asm=string.Join('\n',lines)+"\n";result=Assembler.Assemble(asm);}
            }
        }
        catch (AssemblyError ex)
        {
            int at = ex.Line < origins.Count ? origins[ex.Line] : 0;
            throw new CompileError(Math.Max(1,at),1,"Generated assembly: "+ex.Message);
        }
        if (result.Image.Length > 0x8000)
            throw new CompileError(1,1,"Code and literals exceed 28 KiB (1000–7FFF).");
        var map = result.Listing.Where(r=>r.Instruction && origins[r.Line]>0)
            .ToDictionary(r=>r.Address,r=>origins[r.Line]);
        Dictionary<string,ushort> names = [];
        foreach (var f in unit.Functions.Values)
            if (f.Body != null) names.Add(f.Name.Text,(ushort)result.Symbols[f.Label]);
        foreach (var obj in unit.Globals.Where(g=>!g.Var.LocalStatic)) names.Add(obj.Var.Name.Text,(ushort)obj.Var.Offset);
        List<DebugVariable> variables = unit.Globals.Where(g=>!g.Var.LocalStatic).SelectMany(g=>Flatten(g.Var).Select(v=>Watch(v))).ToList();
        foreach (var slot in locals)
            foreach(var v in Flatten(slot.Var))
                variables.Add(Watch(v,slot.Function,result.Symbols[slot.Start],result.Symbols[slot.End]));
        var typed=TypedMetadata();
        var roots=typed.Roots.Select(v=>new DebugRoot(v.Name,v.Type,v.Symbol==null?v.Offset:result.Symbols[v.Symbol]+v.Offset,
            v.Function,v.Start==null?0:result.Symbols[v.Start],v.End==null?65536:result.Symbols[v.End],v.Symbol!=null)).ToArray();
        return new(asm,result,map,names,unit.GlobalBytes,variables,DebugModules:[new(name,0x1000,result.Image.Length,typed.Types,roots,unit.Constants)],
            Optimization:level.ToString(),Optimizations:optimizations);
    }

    private static string Signature(CType t)
    {
        HashSet<StructDef> active=[];
        string Walk(CType type)
        {
            string q=type.ReadOnly?":const":"";
            if(type.Record is {} r)
            {
                string tag=r.Tag??"";
                if(!active.Add(r))return "recursive:"+tag+q;
                string result=type.Kind+":"+tag+q+"{"+(r.Fields==null?"?":string.Join(";",r.Fields.Select(f=>$"{f.Name}@{f.Offset}:{Walk(f.Type)}")))+"}";
                active.Remove(r);
                return result;
            }
            return type.Kind+q+(type.Pointer?"("+Walk(type.Element!)+")":
                type.IsArray?$"[{type.Length}]("+Walk(type.Element!)+")":"");
        }
        return Walk(t);
    }
    private static string Signature(Function f) => "fn:" + Signature(f.Result) + "(" +
        string.Join(",",f.Parameters.Select(p=>Signature(p.Type))) + ")";
    private static string Signature(Variable v) => $"obj:{Signature(v.Type)}:{v.Count}";

    internal ObjectFile BuildObject(string name)
    {
        Raw("; AHN-8 C relocatable module");
        foreach(var f in unit.Functions.Values)
        {
            if(f.Body!=null && !f.Static) Raw(".global "+f.Label);
            else if(f.Body==null && f.Referenced) Raw(".extern "+f.Label);
        }
        foreach(var g in unit.Globals)
            if(!g.Var.Static) Raw(".global "+g.Var.Label);
        foreach(var g in unit.Imports.Values) Raw(".extern "+g.Label);
        Raw(".section .bss");
        foreach(var g in unit.Globals)
        {
            Mark(g.Var.Label!);
            Raw(".space "+g.Var.Size);
        }
        Raw(".section .text");
        Mark("__module_init");
        wideTop=widePeak=0;pushed=peak=0;
        int initReserve=-1;
        if(unit.HasWide)
        {
            initReserve=lines.Count;
            Emit("LDI16 RP1,0","SUB16 RP3,RP1","LDI16 RP1,0xA000","CMP16 RP3,RP1","BHS +3","JMP __frame_fault");
        }
        foreach(var g in unit.Globals){Initialize(g);wideTop=0;}
        line=0;
        if(initReserve>=0)
        {
            int initFrame=Math.Max(widePeak,peak+6);
            lines[initReserve]=$"    LDI16 RP1,{initFrame}";
            Emit($"LDI16 RP1,{initFrame}","ADD16 RP3,RP1");
        }
        Emit("RET");
        foreach(var f in unit.Functions.Values)
            if(f.Body!=null) FunctionCode(f);
        line=0;
        Mark("__frame_fault");
        Emit("HALT","JR __frame_fault");
        if(multiply) Runtime(Multiply);
        if(divide) Runtime(Divide);
        EmitSizeHelpers();
        foreach(var helper in wideImports.Order())Raw(".extern "+Parser.ExternalSymbol(helper));
        foreach(var (label,bytes) in unit.Strings) Datum(label,bytes);
        foreach(var (label,bytes) in initialData) Datum(label,bytes);

        ObjectFile obj;
        try {
            obj=Assembler.AssembleObject(string.Join('\n',lines)+"\n",name);
            if(advanced&&RelaxBranches(obj.Listing.Where(r=>r.Instruction).Select(r=>new BranchRow(r.Line,r.Offset,r.Size)).ToArray(),
                obj.Symbols.Where(s=>s.Section==ObjectSection.Text).ToDictionary(s=>s.Name,s=>s.Value,StringComparer.OrdinalIgnoreCase)))
                obj=Assembler.AssembleObject(string.Join('\n',lines)+"\n",name);
        }
        catch(AssemblyError ex)
        {
            int at=ex.Line<origins.Count?origins[ex.Line]:0;
            throw new CompileError(Math.Max(1,at),1,"Generated assembly: "+ex.Message);
        }
        var map=obj.Listing.Where(r=>r.Instruction&&origins[r.Line]>0)
            .ToDictionary(r=>r.Offset,r=>origins[r.Line]);
        Dictionary<string,string> names=[];
        List<ObjectContract> contracts=[];
        foreach(var f in unit.Functions.Values)
        {
            if(f.Body!=null) names[f.Name.Text]=f.Label;
            if(!f.Static && (f.Body!=null || f.Referenced)) contracts.Add(new(f.Label,Signature(f)));
        }
        List<ObjectVariable> watches=[];
        foreach(var g in unit.Globals.Where(g=>!g.Var.LocalStatic))
        {
            var v=g.Var;
            names[v.Name.Text]=v.Label!;
            if(!v.Static) contracts.Add(new(v.Label!,Signature(v)));
            foreach(var leaf in Flatten(v))
                watches.Add(new(leaf.Name.Text,TypeName(leaf.Type),leaf.Type.Size,leaf.Count,leaf.Type.Kind is "int" or "sbyte" or "int32" or "int64",
                    leaf.Type.Pointer,leaf.Offset-v.Offset,v.Label,null,null,null));
        }
        foreach(var v in unit.Imports.Values) contracts.Add(new(v.Label!,Signature(v)));
        foreach(var (slot,fn,start,end) in locals)
            foreach(var v in Flatten(slot))
                watches.Add(new(v.Name.Text,TypeName(v.Type),v.Type.Size,v.Count,v.Type.Kind is "int" or "sbyte" or "int32" or "int64",
                    v.Type.Pointer,slot.LocalStatic?v.Offset-slot.Offset:v.Offset,slot.LocalStatic?slot.Label:null,fn,start,end));
        string? entry=unit.Functions.TryGetValue("main",out var main)&&main.Body!=null?main.Label:null;
        var typed=TypedMetadata();
        return obj with { C = new(entry,"__module_init",contracts.ToArray(),watches.ToArray(),map,names,
            Types:typed.Types,Roots:typed.Roots,Constants:unit.Constants,Optimization:level.ToString(),Optimizations:optimizations) };
    }

    private void FunctionCode(Function f)
    {
        pushed = peak = 0;
        wideTop=widePeak=f.Frame;
        current = f;
        exit = Label();
        line = f.Name.Line;
        Raw("");
        Mark(f.Label);
        int reserveLine = lines.Count + (lastLine == line ? 0 : 1);
        Emit($"LDI16 RP1,{f.Frame}", "SUB16 RP3,RP1", "LDI16 RP1,0xA000",
            "CMP16 RP3,RP1","BHS +3","JMP __frame_fault");
        for (int i=0; i<f.Parameters.Count; i++)
        {
            var p = f.Parameters[i];
            int after=f.Parameters.Skip(i+1).Sum(x=>Math.Max(2,x.Type.Size));
            if(p.Type.Wide)
            {
                for(int at=0;at<p.Type.Size;at+=2)
                {
                    Emit($"LDS16 RP0,[SP+{2+after+p.Type.Size-2-at}]");
                    Store(p with {Type=CType.U},at);
                }
            }
            else {Emit($"LDS16 RP0,[SP+{2+after}]");Store(p);}
        }
        string body = Label();
        Mark(body);
        foreach (var p in f.Parameters) locals.Add((p,f.Name.Text,body,exit));
        StatementCode(f.Body!);
        if (pushed != 0) throw f.Name.Error("Internal stack balance mismatch.");
        // Two bytes for our return, up to four more for an arithmetic helper.
        f.Frame = Math.Max(widePeak, peak + 6);
        if(f.Frame>8192)throw f.Name.Error("Function frame exceeds 8 KiB.");
        lines[reserveLine] = $"    LDI16 RP1,{f.Frame}";
        line = 0;
        if(f.Result.Wide)
        {
            // Falling off a non-void function is undefined; return zero
            // consistently with the legacy compiler's narrow behavior.
            Emit($"LDS16 RP1,[SP+{2+ArgumentBytes(f)}]","LDI16 RP0,0");
            for(int at=0;at<f.Result.Size;at+=2)Emit($"STXI16 [RP1+{at}],RP0");
        }
        else Emit("LDI16 RP0,0");
        Mark(exit);
        Emit($"LDI16 RP1,{f.Frame}","ADD16 RP3,RP1","RET");
    }

    private void Clear(string? addr,int count)
    {
        if (addr != null) Emit($"LDI16 RP0,{addr}");
        string start = Label();
        Emit("LDI R2,0",$"LDI16 RP2,{count}");
        Mark(start);
        Emit("STX [RP0],R2","INC16 RP0","DEC16 RP2",$"BNE {start}");
    }
    private readonly List<(string,int[])> initialData = [];
    private void Initialize(Init obj)
    {
        line = obj.At.Line;
        Variable v = obj.Var;
        if(obj.Members is {} members)
        {
            if(v.Label==null){Address(v);Clear(null,v.Size);}
            foreach(var member in members)
            {
                if(member.Type.Record!=null)
                {
                    Address(v);
                    if(member.Offset!=0)Emit($"LDI16 RP1,{member.Offset}","ADD16 RP0,RP1");
                    Emit("PUSH16 RP0");
                    Value(member.Value);
                    CopyAggregate(member.Type.Size);
                }
                else
                {
                    Value(member.Value);ConvertValue(member.Value.Type,member.Type);
                    Store(v with {Type=member.Type,Count=0},member.Offset);
                }
            }
            return;
        }
        if (obj.Values is not { } values) return;
        if (v.Array && v.Label == null && values.Count < v.Count)
        {
            Address(v);
            Clear(null,v.Size);
        }
        if (v.Array && values.Count > 3 && values.All(e=>e.Literal))
        {
            // Keep initialized arrays compact and replay their initialization on reset.
            var bytes = new List<int>();
            foreach (var e in values)
            {
                ulong n=v.Type.ConvertFrom(e.Type,e.Bits);
                for(int at=0;at<v.Type.Size;at++)bytes.Add((int)((n>>(at*8))&255));
            }
            string data = $"init_{initialData.Count}", again = Label();
            initialData.Add((data,bytes.ToArray()));
            Address(v);
            Emit($"LDI16 RP1,{data}",$"LDI16 RP2,{bytes.Count}","PUSH16 RP3");
            Mark(again);
            Emit("LDX R6,[RP1]","STX [RP0],R6","INC16 RP0","INC16 RP1","DEC16 RP2",$"BNE {again}","POP16 RP3");
            return;
        }
        for (int i=0; i<values.Count; i++)
        {
            Value(values[i]);
            ConvertValue(values[i].Type,v.Type);
            Store(v,i*v.Type.Size);
        }
    }

    // Conditional jumps skip an absolute JMP so long C blocks never overflow rel8.
    private void JumpIf(Expr condition, bool when, string label)
    {
        if(optimize&&CompareJump(condition,when,label))return;
        Value(condition);
        if(condition.Type.Wide)TruthValue(condition.Type,true);
        Emit("OR R0,R1",when ? "BEQ +3" : "BNE +3",$"JMP {label}");
    }
    private void StatementCode(Statement st)
    {
        int scratch=wideTop;
        line = st.Where.Line;
        switch (st)
        {
            case Block b:
                string scopeEnd = Label();
                foreach (var item in b.Items)
                {
                    StatementCode(item);
                    if (item is Init init)
                    {
                        string begin = Label();
                        Mark(begin);
                        locals.Add((init.Var,current.Name.Text,begin,scopeEnd));
                    }
                }
                Mark(scopeEnd);
                break;
            case Init init:
                if(!init.Var.LocalStatic)Initialize(init);
                break;
            case LabelStmt label:
                Mark(UserLabel(label.At.Text));StatementCode(label.Body);break;
            case GotoStmt jump:
                Emit($"JMP {UserLabel(jump.At.Text)}");break;
            case ActionStmt action:
                if (action.Value != null) Value(action.Value);
                if (action.Kind == "return")
                {
                    if (current.Result.Size == 0) Emit("LDI16 RP0,0");
                    else
                    {
                        ConvertValue(action.Value!.Type,current.Result);
                        if(current.Result.Wide)
                        {
                            Emit($"LDS16 RP1,[SP+{2+ArgumentBytes(current)}]");WideCopy(current.Result.Size);
                        }
                    }
                    Emit($"JMP {exit}");
                }
                else if (action.Kind == "break") Emit($"JMP {breaks.Peek()}");
                else if (action.Kind == "continue") Emit($"JMP {loops.Peek().Next}");
                break;
            case Branch branch:
            {
                string other = Label(), end = Label();
                JumpIf(branch.Test,false,other);
                StatementCode(branch.Yes);
                if (branch.No != null) Emit($"JMP {end}");
                Mark(other);
                if (branch.No != null) { StatementCode(branch.No); Mark(end); }
                break;
            }
            case SwitchStmt sw:
            {
                string end=Label();
                string[] targets=sw.Clauses.Select(_=>Label()).ToArray();
                breaks.Push(end);
                Value(sw.Test);
                string fallback=end;
                for(int i=0;i<sw.Clauses.Count;i++)
                {
                    var c=sw.Clauses[i];
                    if(c.Value is ulong n)
                    {
                        if(sw.Test.Type.Wide)
                        {
                            Emit("PUSH16 RP0");WideLiteral(Expr.NumBits(sw.Test.At,n,sw.Test.Type));
                            Emit("MOV16 RP1,RP0","POP16 RP0","PUSH16 RP0");
                            WideCompare("==",sw.Test.Type);Emit("OR R0,R1","POP16 RP0","BEQ +3",$"JMP {targets[i]}");
                        }
                        else Emit($"LDI16 RP1,0x{n:X4}","CMP16 RP0,RP1","BNE +3",$"JMP {targets[i]}");
                    }
                    else fallback=targets[i];
                }
                Emit($"JMP {fallback}");
                for(int i=0;i<sw.Clauses.Count;i++)
                {
                    Mark(targets[i]);
                    foreach(var st2 in sw.Clauses[i].Items)StatementCode(st2);
                }
                Mark(end);
                breaks.Pop();
                break;
            }
            case Loop loop:
            {
                string top = Label(), next = Label(), end = Label();
                loops.Push((end,next));breaks.Push(end);
                bool rotate=fast&&!loop.Post&&loop.Test!=null;
                string test=rotate?Label():top;
                if(rotate){Emit($"JMP {test}");optimizations++;}
                Mark(top);
                if (!rotate&&!loop.Post && loop.Test != null) JumpIf(loop.Test,false,end);
                StatementCode(loop.Body);
                Mark(next);
                line = loop.At.Line;
                if (loop.Next != null) Value(loop.Next);
                if(rotate){Mark(test);JumpIf(loop.Test!,true,top);}
                else if (loop.Post) JumpIf(loop.Test!,true,top);
                else Emit($"JMP {top}");
                Mark(end);
                loops.Pop();breaks.Pop();
                break;
            }
        }
        wideTop=scratch;
    }
}
