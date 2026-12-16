using Ahn8.Assembly;
using System.Text.Json;

namespace Ahn8.Compiler;

public sealed record ProjectSource(string Name,string Text);
public sealed record SourceProject(ProjectSource[] Sources)
{
    public string Format { get; init; } = "AHN8-PROJECT-1";
    private static readonly JsonSerializerOptions Options=new() { PropertyNamingPolicy=JsonNamingPolicy.CamelCase,WriteIndented=true };
    public string Serialize()=>JsonSerializer.Serialize(this,Options);
    public static SourceProject Deserialize(string json)
    {
        if(json.Length>16_000_000) throw new LinkError("Project file is too large.");
        try
        {
            var p=JsonSerializer.Deserialize<SourceProject>(json,Options) ?? throw new LinkError("Empty project.");
            p.Validate();
            return p;
        }
        catch(JsonException ex) { throw new LinkError("Invalid project: "+ex.Message); }
    }
    public void Validate()
    {
        if(Format!="AHN8-PROJECT-1"||Sources==null||Sources.Length is <1 or >256)
            throw new LinkError("Invalid project format or file count.");
        var seen=new HashSet<string>(StringComparer.OrdinalIgnoreCase);
        foreach(var s in Sources)
            if(s==null||string.IsNullOrWhiteSpace(s.Name)||s.Name.IndexOfAny(['\\','/',':'])>=0||
                s.Text==null||s.Text.Length>2_000_000||Path.GetExtension(s.Name).ToLowerInvariant() is not (".c" or ".asm" or ".s")||
                !seen.Add(s.Name))
                throw new LinkError("Project files must have unique simple .c, .asm or .s names.");
    }
}
public sealed class ProjectError(string file,int line,string message) : Exception($"{file}: {message}")
{
    public string File { get; }=file;
    public int Line { get; }=line;
}
public static class ProjectCompiler
{
    public static ObjectFile Compile(ProjectSource file)
    {
        try
        {
            return Path.GetExtension(file.Name).ToLowerInvariant() switch
            {
                ".c"=>CCompiler.CompileObject(file.Text,file.Name),
                ".asm" or ".s"=>Assembler.AssembleObject(file.Text,file.Name),
                ".a8o"=>ObjectFile.Deserialize(file.Text),
                _=>throw new LinkError("Expected C, relocatable ASM or A8O.")
            };
        }
        catch(CompileError ex) { throw new ProjectError(file.Name,ex.Line,ex.Message); }
        catch(AssemblyError ex) { throw new ProjectError(file.Name,ex.Line,ex.Message); }
    }
    public static LinkedImage Build(SourceProject project)
    {
        project.Validate();
        return ObjectLinker.Link(project.Sources.Select(Compile));
    }

    public static Compilation DebugInfo(LinkedImage link)
    {
        List<DebugVariable> variables=[];
        Dictionary<string,ushort> names=[];
        var aliases=link.Modules.Where(m=>m.Object.C!=null).SelectMany(m=>m.Object.C!.Names.Select(n=>(m,n))).ToArray();
        foreach(var (m,n) in aliases)
        {
            ushort a=(ushort)m.Symbols[n.Value];
            names[m.Object.Name+"."+n.Key]=a;
            if(aliases.Count(x=>x.n.Key==n.Key)==1) names[n.Key]=a;
        }
        foreach(var m in link.Modules.Where(m=>m.Object.C!=null))
            foreach(var v in m.Object.C!.Variables)
                variables.Add(new(v.Name,v.Type,v.Width,v.Count,v.Signed,v.Pointer,
                    v.Symbol==null?v.Offset:m.Symbols[v.Symbol]+v.Offset,v.Function,
                    v.Start==null?0:m.Symbols[v.Start],v.End==null?65536:m.Symbols[v.End]));
        return new(link.AssemblyText,link.Program,link.SourceMap.ToDictionary(x=>x.Key,x=>x.Value.Line),
            names,link.BssSize,variables,link.Faults);
    }
}

