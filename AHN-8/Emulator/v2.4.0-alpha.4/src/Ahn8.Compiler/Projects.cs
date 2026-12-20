using Ahn8.Assembly;
using System.Text.Json;

namespace Ahn8.Compiler;

public sealed record ProjectSource(string Name,string Text);
public sealed record SourceProject(ProjectSource[] Sources)
{
    public string Format { get; init; } = "AHN8-PROJECT-1";
    [System.Text.Json.Serialization.JsonIgnore(Condition=System.Text.Json.Serialization.JsonIgnoreCondition.WhenWritingNull)]
    public int? BuildTarget {get;init;}
    [System.Text.Json.Serialization.JsonIgnore(Condition=System.Text.Json.Serialization.JsonIgnoreCondition.WhenWritingNull)]
    public int? Optimization {get;init;}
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
    public static bool ValidName(string name)=>!string.IsNullOrWhiteSpace(name)&&name.Length<=180&&name==name.Trim()&&
        name.IndexOfAny(['\\','/',':','"','<','>','|','?','*'])<0&&!name.Any(char.IsControl)&&
        !name.EndsWith('.')&&Path.GetFileName(name)==name;
    public static bool IsHeader(string name)=>name.EndsWith(".h",StringComparison.OrdinalIgnoreCase);
    public static bool IsCFile(string name)=>name.EndsWith(".c",StringComparison.OrdinalIgnoreCase)||IsHeader(name);
    public SourceProject Rename(string oldName,string newName)
    {
        int i=Array.FindIndex(Sources,f=>f.Name==oldName);
        if(i<0)throw new LinkError("Source file not found.");
        string ext=Path.GetExtension(oldName).ToLowerInvariant(), next=Path.GetExtension(newName).ToLowerInvariant();
        if(ext!=next&&!(ext is ".asm" or ".s"&&next is ".asm" or ".s"))
            throw new LinkError("Keep the original file type when renaming.");
        var copy=Sources.Select(f=>new ProjectSource(f.Name==oldName?newName:f.Name,
            IsHeader(oldName)&&IsCFile(f.Name)?Preprocessor.RenameInclude(f.Text,oldName,newName):f.Text)).ToArray();
        var result=this with {Sources=copy};result.Validate();return result;
    }
    public void Validate()
    {
        if(BuildTarget is <0 or >2 || Optimization is <0 or >4)throw new LinkError("Invalid project build configuration.");
        if(Format!="AHN8-PROJECT-1"||Sources==null||Sources.Length is <1 or >256)
            throw new LinkError("Invalid project format or file count.");
        var seen=new HashSet<string>(StringComparer.OrdinalIgnoreCase);
        foreach(var s in Sources)
            if(s==null||!ValidName(s.Name)||
                s.Text==null||s.Text.Length>2_000_000||Path.GetExtension(s.Name).ToLowerInvariant() is not (".c" or ".h" or ".asm" or ".s")||
                !seen.Add(s.Name))
                throw new LinkError("Project files must have unique simple .c, .h, .asm or .s names.");
    }
}
public sealed class ProjectError(string file,int line,string message) : Exception($"{file}: {message}")
{
    public string File { get; }=file;
    public int Line { get; }=line;
}
public static class ProjectCompiler
{
    public static ObjectFile Compile(ProjectSource file,HeaderResolver? headers=null,bool optimize=true)
        => Compile(file,OptimizationProfiles.Legacy(optimize),headers);
    public static ObjectFile Compile(ProjectSource file,OptimizationLevel level,HeaderResolver? headers=null)
    {
        try
        {
            return Path.GetExtension(file.Name).ToLowerInvariant() switch
            {
                ".c"=>CCompiler.CompileObject(file.Text,level,file.Name,headers),
                ".asm" or ".s"=>Assembler.AssembleObject(file.Text,file.Name),
                ".a8o"=>ObjectFile.Deserialize(file.Text),
                _=>throw new LinkError("Expected C, relocatable ASM or A8O.")
            };
        }
        catch(CompileError ex) { throw new ProjectError(ex.File??file.Name,ex.Line,ex.Message); }
        catch(AssemblyError ex) { throw new ProjectError(file.Name,ex.Line,ex.Message); }
    }
    public static LinkedImage Build(SourceProject project,bool optimize=true,bool bootImage=false,bool appImage=false)
        => Build(project,OptimizationProfiles.Legacy(optimize),bootImage,appImage);
    public static LinkedImage Build(SourceProject project,OptimizationLevel level,bool bootImage=false,bool appImage=false)
    {
        project.Validate();
        var headerFiles=project.Sources.Where(f=>SourceProject.IsHeader(f.Name)).ToDictionary(f=>f.Name,StringComparer.OrdinalIgnoreCase);
        HeaderSource? Resolve(string name)=>headerFiles.TryGetValue(name,out var f)?new(f.Name,f.Text):null;
        var modules=project.Sources.Where(f=>!SourceProject.IsHeader(f.Name)).Select(f=>Compile(f,level,Resolve)).ToArray();
        if(modules.Length==0)throw new LinkError("A project needs at least one .c or assembly module to build.");
        return OverlayProjects.Link(modules,level,bootImage:bootImage,appImage:appImage);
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
        var debug=link.Modules.Where(m=>m.Object.C?.Types!=null).Select(m=>new DebugModule(
            m.Object.Name,m.TextAddress,m.TextAddress+m.Object.Text.Length,m.Object.C!.Types!,
            m.Object.C.Roots!.Select(v=>new DebugRoot(v.Name,v.Type,v.Symbol==null?v.Offset:m.Symbols[v.Symbol]+v.Offset,v.Function,
                v.Start==null?0:m.Symbols[v.Start],v.End==null?65536:m.Symbols[v.End],v.Symbol!=null)).ToArray(),m.Object.C.Constants??[])).ToArray();
        string[] levels=link.Modules.Where(m=>m.Object.C!=null).Select(m=>m.Object.C!.Optimization??"O0").Distinct().ToArray();
        return new(link.AssemblyText,link.Program,link.SourceMap.ToDictionary(x=>x.Key,x=>x.Value.Line),
            names,link.BssSize,variables,link.Faults,debug,levels.Length==1?levels[0]:"Mixed",link.Modules.Sum(m=>m.Object.C?.Optimizations??0),link);
    }
}

