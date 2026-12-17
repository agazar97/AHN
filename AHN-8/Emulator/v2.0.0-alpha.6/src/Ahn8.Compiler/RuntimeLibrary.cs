using Ahn8.Assembly;

namespace Ahn8.Compiler;

// The C library is target source, compiled to ordinary relocatable AHN-8
// objects. Only families needed to satisfy imports are appended at link time.
public static class RuntimeLibrary
{
    private static string Load(string category,string name)
    {
        using var stream=typeof(RuntimeLibrary).Assembly.GetManifestResourceStream($"Ahn8.Runtime.{category}.{name}")
            ??throw new InvalidOperationException("Missing embedded runtime resource: "+name);
        using var reader=new StreamReader(stream);
        return reader.ReadToEnd();
    }
    internal static readonly IReadOnlyDictionary<string,string> Headers=
        new[]{"stdint.h","stdbool.h","stddef.h","limits.h","string.h","ctype.h","stdlib.h"}
            .ToDictionary(name=>name,name=>Load("Include",name),StringComparer.Ordinal);
    internal static bool RequiresLink(string header)=>header is "string.h" or "ctype.h" or "stdlib.h";

    private sealed record Family(string Name,string[] Exports,string Code)
    {
        internal readonly Lazy<ObjectFile> Object=new(()=>CCompiler.CompileObject(Code,Name));
        internal readonly Lazy<ObjectFile> Unoptimized=new(()=>CCompiler.CompileObject(Code,Name,optimize:false));
    }
    private static readonly Family[] Families=[
        new("ahn8_string.c",["memcpy","memmove","memset","memcmp","memchr","strlen","strcpy","strncpy","strcat","strncat","strcmp","strncmp","strchr","strrchr","strstr"],Load("Source","ahn8_string.c")),
        new("ahn8_ctype.c",["isalnum","isalpha","isblank","iscntrl","isdigit","isgraph","islower","isprint","ispunct","isspace","isupper","isxdigit","tolower","toupper"],Load("Source","ahn8_ctype.c")),
        new("ahn8_stdlib.c",["abs","atoi","rand","srand"],Load("Source","ahn8_stdlib.c")),
        new("ahn8_heap.c",["malloc","calloc","realloc","free"],Load("Source","ahn8_heap.c"))
    ];

    public static LinkedImage Link(IEnumerable<ObjectFile> objects,string? entry=null,bool optimize=true)
    {
        var modules=objects.ToList();
        bool changed;
        do
        {
            changed=false;
            var defined=modules.SelectMany(o=>o.Symbols).Where(s=>s.Global&&s.Section!=ObjectSection.Undefined)
                .Select(s=>s.Name).ToHashSet(StringComparer.OrdinalIgnoreCase);
            var missing=modules.SelectMany(o=>o.Symbols).Where(s=>s.Section==ObjectSection.Undefined&&!defined.Contains(s.Name))
                .Select(s=>s.Name).ToHashSet(StringComparer.OrdinalIgnoreCase);
            foreach(var family in Families)
            {
                if(!family.Exports.Any(n=>missing.Contains(Parser.ExternalSymbol(n))))continue;
                if(modules.Any(m=>m.Name.Equals(family.Name,StringComparison.OrdinalIgnoreCase)))
                    throw new LinkError("Reserved runtime module name collision: "+family.Name);
                modules.Add((optimize?family.Object:family.Unoptimized).Value);
                changed=true;
            }
        }while(changed);
        return ObjectLinker.Link(modules,entry);
    }

    public static IEnumerable<(string Name,string Text)> Sources()
    {
        foreach(var p in Headers)yield return (p.Key,p.Value);
        foreach(var family in Families)yield return(family.Name,family.Code);
    }
}
