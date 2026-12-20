using System.Text.Json;
using System.Text.Json.Serialization;

namespace Ahn8.Assembly;

public enum ObjectSection { Absolute, Text, Bss, Undefined }
public enum RelocationKind { Byte, Word, Address, Vector, SignedByte, Relative }
public sealed record ObjectSymbol(string Name, ObjectSection Section, int Value, bool Global);
public sealed record Relocation(int Offset, RelocationKind Kind, string? Symbol, int Addend, int Line);
public sealed record SourceLocation(string File, int Line);
public sealed record ObjectLine(int Offset, int Size, bool Instruction, string Source, int Line);
public sealed record ObjectVariable(string Name, string Type, int Width, int Count, bool Signed, bool Pointer,
    int Offset, string? Symbol, string? Function, string? Start, string? End);
public sealed record ObjectContract(string Symbol, string Signature);
// Optional typed metadata extends A8O-1 without invalidating existing scalar entries.
public sealed record DebugFieldInfo(string Name,int Type,int Offset);
public sealed record DebugTypeInfo(string Name,string Kind,int Size,int Element=-1,int Length=0,DebugFieldInfo[]? Fields=null);
public sealed record TypedObjectVariable(string Name,int Type,int Offset,string? Symbol,string? Function,string? Start,string? End);
public sealed record CObjectInfo(string? Entry, string Init, ObjectContract[] Contracts,
    ObjectVariable[] Variables, Dictionary<int,int> Lines, Dictionary<string,string> Names,Dictionary<int,SourceLocation>? Locations=null, DebugTypeInfo[]? Types=null, TypedObjectVariable[]? Roots=null, Dictionary<string,int>? Constants=null, string? Optimization=null, int Optimizations=0);

public sealed record ObjectFile(string Name, byte[] Text, int BssSize, ObjectSymbol[] Symbols,
    Relocation[] Relocations, ObjectLine[] Listing, CObjectInfo? C = null, string? AssemblySource = null)
{
    public const string Format = "AHN8-A8O-1";
    public string Magic { get; init; } = Format;
    private static readonly JsonSerializerOptions Options = new()
    {
        WriteIndented = true,
        PropertyNamingPolicy = JsonNamingPolicy.CamelCase,
        Converters = { new JsonStringEnumConverter() }
    };

    public string Serialize() => JsonSerializer.Serialize(this,Options);
    public static ObjectFile Deserialize(string text)
    {
        if (text.Length > 16_000_000) throw new LinkError("Object file is too large.");
        try
        {
            var obj = JsonSerializer.Deserialize<ObjectFile>(text,Options) ?? throw new LinkError("Empty object file.");
            obj.Validate();
            return obj;
        }
        catch (JsonException ex) { throw new LinkError("Invalid A8O JSON: "+ex.Message); }
        catch (ArgumentException ex) { throw new LinkError("Invalid object file: "+ex.Message); }
    }

    internal static int Width(RelocationKind kind) => kind is RelocationKind.Word or RelocationKind.Address ? 2 : 1;
    internal void Validate()
    {
        if (Magic != Format || string.IsNullOrWhiteSpace(Name) || Text == null || Symbols == null ||
            Relocations == null || Listing == null || Text.Length > 0x7000 || BssSize is < 0 or > 8192)
            throw new LinkError("Invalid object header or section sizes.");
        HashSet<string> seen = new(StringComparer.OrdinalIgnoreCase);
        foreach (var s in Symbols)
        {
            if (s == null || string.IsNullOrEmpty(s.Name) || !seen.Add(s.Name) || !Enum.IsDefined(s.Section) ||
                s.Section == ObjectSection.Text && (s.Value < 0 || s.Value > Text.Length) ||
                s.Section == ObjectSection.Bss && (s.Value < 0 || s.Value > BssSize) ||
                s.Section == ObjectSection.Undefined && (!s.Global || s.Value != 0))
                throw new LinkError($"{Name}: invalid or duplicate object symbol.");
        }
        var touched = new bool[Text.Length];
        foreach (var r in Relocations)
        {
            if (r == null || !Enum.IsDefined(r.Kind) || r.Offset < 0 || r.Offset > Text.Length - Width(r.Kind) ||
                r.Symbol != null && !seen.Contains(r.Symbol) || r.Line < 1)
                throw new LinkError($"{Name}: invalid relocation.");
            for (int i=0;i<Width(r.Kind);i++)
            {
                if (touched[r.Offset+i]) throw new LinkError($"{Name}: overlapping relocations.");
                touched[r.Offset+i] = true;
            }
        }
        int end=0;
        foreach (var row in Listing.OrderBy(r=>r?.Offset))
        {
            if (row == null || row.Offset < end || row.Size < 1 || row.Offset > Text.Length-row.Size || row.Line < 1 ||
                row.Source == null || row.Instruction && (row.Size > 4 || Decoder.Decode(Text.AsSpan(row.Offset,row.Size)).Length != row.Size))
                throw new LinkError($"{Name}: invalid object listing.");
            end=row.Offset+row.Size;
        }
        if (AssemblySource?.Length>4_000_000) throw new LinkError("Object assembly source too large.");
        if (C != null)
        {
            if (C.Init == null || C.Contracts == null || C.Variables == null || C.Lines == null || C.Names == null ||
                !seen.Contains(C.Init) || C.Entry != null && !seen.Contains(C.Entry) ||
                C.Contracts.Any(x=>x == null || x.Symbol == null || x.Signature == null || !seen.Contains(x.Symbol)) ||
                C.Lines.Any(x=>x.Key<0||x.Key>=Text.Length||x.Value<1) ||
                C.Locations?.Any(x=>!C.Lines.ContainsKey(x.Key)||x.Value==null||string.IsNullOrWhiteSpace(x.Value.File)||x.Value.Line<1)==true ||
                C.Names.Any(x=>x.Value==null||!seen.Contains(x.Value)) ||
                C.Variables.Any(v=>v==null||v.Width is not (1 or 2 or 4 or 8)||v.Count<0||v.Count>8192||v.Offset<0||v.Offset>8192||
                    v.Symbol!=null&&!seen.Contains(v.Symbol)||v.Symbol==null&&(v.Start==null||v.End==null||
                    !seen.Contains(v.Start)||!seen.Contains(v.End))))
                throw new LinkError($"{Name}: invalid C debug information.");
            if(C.Types is {} types)
            {
                bool ValidType(int i)=>i>=0&&i<types.Length;
                if(types.Length>20000||C.Roots==null||C.Roots.Length>20000||
                    types.Any(t=>t==null||string.IsNullOrEmpty(t.Name)||t.Size<0||t.Size>8192||
                        t.Kind is not ("struct" or "union" or "array" or "pointer" or "int" or "unsigned" or "int32" or "uint32" or "int64" or "uint64" or "float" or "double" or "byte" or "sbyte" or "bool" or "void")||
                        (t.Kind is "pointer" or "array")&&!ValidType(t.Element)||
                        t.Kind=="array"&&(t.Length<1||t.Length>8192)||
                        t.Fields?.Any(f=>f==null||string.IsNullOrEmpty(f.Name)||!ValidType(f.Type)||f.Offset<0||f.Offset>t.Size)==true)||
                    C.Roots.Any(v=>v==null||string.IsNullOrEmpty(v.Name)||!ValidType(v.Type)||v.Offset<0||v.Offset>8192||
                        v.Symbol!=null&&!seen.Contains(v.Symbol)||v.Symbol==null&&(v.Start==null||v.End==null||!seen.Contains(v.Start)||!seen.Contains(v.End))))
                    throw new LinkError($"{Name}: invalid typed debug information.");
            }
        }
    }
}

public sealed class LinkError(string message) : Exception(message);

public sealed record LinkedModule(ObjectFile Object, int TextAddress, int BssAddress,
    IReadOnlyDictionary<string,int> Symbols);
public sealed record LinkedImage(AssemblyResult Program, LinkedModule[] Modules,
    IReadOnlyDictionary<ushort,SourceLocation> SourceMap, string Map, string AssemblyText, int BssSize,
    IReadOnlyDictionary<ushort,string> Faults, bool IsC,bool BootImage=false)
{
    public OverlayBank[] OverlayBanks {get;init;}=[];
    public ObjectFile[] OverlayObjects {get;init;}=[];
}
public sealed record OverlayBank(int Bank,byte[] Payload);

