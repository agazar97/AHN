using Ahn8.Assembly;

namespace Ahn8.Compiler;

// Type IDs are local to a module. Recursive structs use references, never
// recursive JSON graphs. Globals are absolute; locals are RP3-relative.
public sealed record DebugRoot(string Name,int Type,int Offset,string? Function,int Start,int End,bool Absolute=false);
public sealed record DebugModule(string Name,int Start,int End,DebugTypeInfo[] Types,DebugRoot[] Roots,Dictionary<string,int> Constants);

internal sealed partial class Generator
{
    private (DebugTypeInfo[] Types,TypedObjectVariable[] Roots) TypedMetadata()
    {
        Dictionary<CType,int> ids=[];
        List<DebugTypeInfo> types=[];
        int TypeId(CType t)
        {
            if(ids.TryGetValue(t,out int index))return index;
            index=types.Count;ids.Add(t,index);
            types.Add(null!); // reserve before traversing a recursive pointer
            int element=t.Element==null?-1:TypeId(t.Element);
            var fields=t.Record?.Fields?.Select(f=>new DebugFieldInfo(f.Name,TypeId(f.Type),f.Offset)).ToArray();
            types[index]=new(TypeName(t),t.Kind,t.Size,element,t.Length,fields);
            return index;
        }
        List<TypedObjectVariable> roots=[];
        void Add(Variable v,string? fn,string? start,string? end)
        {
            roots.Add(new(v.Name.Text,TypeId(v.Type.ObjectType(v.Count)),v.Label==null?v.Offset:0,v.Label,fn,start,end));
        }
        foreach(var g in unit.Globals.Where(g=>!g.Var.LocalStatic))Add(g.Var,null,null,null);
        // Includes extern aliases: use the resolved symbol in this module's context.
        foreach(var v in unit.Imports.Values)Add(v,null,null,null);
        foreach(var s in locals)Add(s.Var,s.Function,s.Start,s.End);
        return (types.ToArray(),roots.ToArray());
    }
}
