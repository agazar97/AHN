using Ahn8.Assembly;

namespace Ahn8.Compiler;

// Absolute global addresses or RP3-relative slots valid over [Start, End).
public sealed record DebugVariable(string Name, string Type, int Width, int Count, bool Signed, bool Pointer,
    int Offset, string? Function, int Start, int End);

public sealed record Compilation(string AssemblyText, AssemblyResult Program,
    IReadOnlyDictionary<ushort,int> SourceMap, IReadOnlyDictionary<string,ushort> Names,
    int GlobalBytes, IReadOnlyList<DebugVariable> Variables, IReadOnlyDictionary<ushort,string>? LinkedFaults = null)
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
    public static ObjectFile CompileObject(string source,string name="module.c")
    {
        Unit unit = new Parser(source,true).Parse();
        return new Generator(unit,source).BuildObject(name);
    }

    public static Compilation Compile(string source)
    {
        Unit unit = new Parser(source).Parse();
        return new Generator(unit,source).Build();
    }
}

// RP0 is the value register, RP1/RP2 are scratch, RP3 is the frame pointer.
// The hardware stack holds return addresses, arguments and expression temporaries.
internal sealed partial class Generator(Unit unit, string source)
{
    private readonly string[] input = source.ReplaceLineEndings("\n").Split('\n');
    private readonly List<string> lines = [];
    private readonly List<int> origins = [0];
    private readonly Stack<(string Exit,string Next)> loops = new();
    private int line, id, lastLine;
    private Function current = null!;
    private string exit = "";
    private bool multiply, divide;
    private readonly List<(Variable Var, string Function, string Start, string End)> locals = [];
    private int pushed, peak;
    private static string TypeName(CType t) => t.Element == null ? t.Kind switch
    {
        "sbyte"=>"int8_t", "byte"=>"uint8_t", "unsigned"=>"uint16_t", "int"=>"int16_t", _=>t.Kind
    } : TypeName(t.Element)+"*";
    private static DebugVariable Watch(Variable v,string? fn=null,int start=0,int end=65536) =>
        new(v.Name.Text,TypeName(v.Type),v.Type.Size,v.Count,v.Type.Kind is "int" or "sbyte",
            v.Type.Pointer,v.Offset,fn,start,end);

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
            Raw($"; C {line}  {excerpt[..Math.Min(excerpt.Length,120)]}");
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
    internal Compilation Build()
    {
        Raw("; AHN-8 Studio 0.4.0  |  generated for ISA 1.0");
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
        foreach (var (label,bytes) in unit.Strings) Datum(label,bytes);
        foreach (var (label,bytes) in initialData) Datum(label,bytes);

        string asm = string.Join('\n',lines) + "\n";
        AssemblyResult result;
        try { result = Assembler.Assemble(asm); }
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
        foreach (var obj in unit.Globals) names.Add(obj.Var.Name.Text,(ushort)obj.Var.Offset);
        List<DebugVariable> variables = unit.Globals.Select(g=>Watch(g.Var)).ToList();
        foreach (var slot in locals)
            variables.Add(Watch(slot.Var,slot.Function,result.Symbols[slot.Start],result.Symbols[slot.End]));
        return new(asm,result,map,names,unit.GlobalBytes,variables);
    }

    private static string Signature(CType t) => t.Kind + (t.ReadOnly ? ":const" : "") +
        (t.Pointer ? "(" + Signature(t.Element!) + ")" : "");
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
        foreach(var g in unit.Globals) Initialize(g);
        line=0;
        Emit("RET");
        foreach(var f in unit.Functions.Values)
            if(f.Body!=null) FunctionCode(f);
        line=0;
        Mark("__frame_fault");
        Emit("HALT","JR __frame_fault");
        if(multiply) Runtime(Multiply);
        if(divide) Runtime(Divide);
        foreach(var (label,bytes) in unit.Strings) Datum(label,bytes);
        foreach(var (label,bytes) in initialData) Datum(label,bytes);

        ObjectFile obj;
        try { obj=Assembler.AssembleObject(string.Join('\n',lines)+"\n",name); }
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
        foreach(var g in unit.Globals)
        {
            var v=g.Var;
            names[v.Name.Text]=v.Label!;
            if(!v.Static) contracts.Add(new(v.Label!,Signature(v)));
            watches.Add(new(v.Name.Text,TypeName(v.Type),v.Type.Size,v.Count,v.Type.Kind is "int" or "sbyte",
                v.Type.Pointer,0,v.Label,null,null,null));
        }
        foreach(var v in unit.Imports.Values) contracts.Add(new(v.Label!,Signature(v)));
        foreach(var (v,fn,start,end) in locals)
            watches.Add(new(v.Name.Text,TypeName(v.Type),v.Type.Size,v.Count,v.Type.Kind is "int" or "sbyte",
                v.Type.Pointer,v.Offset,null,fn,start,end));
        string? entry=unit.Functions.TryGetValue("main",out var main)&&main.Body!=null?main.Label:null;
        return obj with { C = new(entry,"__module_init",contracts.ToArray(),watches.ToArray(),map,names) };
    }

    private void FunctionCode(Function f)
    {
        pushed = peak = 0;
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
            Emit($"LDS16 RP0,[SP+{2*(f.Parameters.Count-i)}]");
            Store(p);
        }
        string body = Label();
        Mark(body);
        foreach (var p in f.Parameters) locals.Add((p,f.Name.Text,body,exit));
        StatementCode(f.Body!);
        if (pushed != 0) throw f.Name.Error("Internal stack balance mismatch.");
        // Two bytes for our return, up to four more for an arithmetic helper.
        f.Frame = Math.Max(f.Frame, peak + 6);
        lines[reserveLine] = $"    LDI16 RP1,{f.Frame}";
        line = 0;
        Emit("LDI16 RP0,0");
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
        if (obj.Values is not { } values) return;
        Variable v = obj.Var;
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
                int n = v.Type.Convert(e.Value);
                bytes.Add(n & 255);
                if (v.Type.Size == 2) bytes.Add(n >> 8);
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
            ConvertTo(v.Type);
            Store(v,i*v.Type.Size);
        }
    }

    // Conditional jumps skip an absolute JMP so long C blocks never overflow rel8.
    private void JumpIf(Expr condition, bool when, string label)
    {
        Value(condition);
        Emit("OR R0,R1",when ? "BEQ +3" : "BNE +3",$"JMP {label}");
    }
    private void StatementCode(Statement st)
    {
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
                Initialize(init);
                break;
            case ActionStmt action:
                if (action.Value != null) Value(action.Value);
                if (action.Kind == "return")
                {
                    if (current.Result.Size == 0) Emit("LDI16 RP0,0");
                    else ConvertTo(current.Result);
                    Emit($"JMP {exit}");
                }
                else if (action.Kind == "break") Emit($"JMP {loops.Peek().Exit}");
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
            case Loop loop:
            {
                string top = Label(), next = Label(), end = Label();
                loops.Push((end,next));
                Mark(top);
                if (!loop.Post && loop.Test != null) JumpIf(loop.Test,false,end);
                StatementCode(loop.Body);
                Mark(next);
                line = loop.At.Line;
                if (loop.Next != null) Value(loop.Next);
                if (loop.Post) JumpIf(loop.Test!,true,top);
                else Emit($"JMP {top}");
                Mark(end);
                loops.Pop();
                break;
            }
        }
    }
}
