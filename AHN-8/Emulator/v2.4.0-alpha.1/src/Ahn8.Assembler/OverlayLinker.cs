namespace Ahn8.Assembly;

// Experimental single-bank linker. No startup or implicit global allocation.
public sealed record LinkedOverlay(byte[] Payload, IReadOnlyDictionary<string,int> Exports);
public static class OverlayLinker
{
    public static LinkedOverlay Link(IEnumerable<ObjectFile> input, IReadOnlyDictionary<string,int> residentSymbols)
    {
        var objects=input.ToArray();
        if(objects.Length is <1 or >256) throw new LinkError("Expected 1..256 overlay objects.");
        var globals=new Dictionary<string,int>(StringComparer.OrdinalIgnoreCase);
        foreach(var pair in residentSymbols)
        {
            if(pair.Value<0 || pair.Value>=0xE000) throw new LinkError("Resident symbol outside resident address space.");
            globals.Add(pair.Key,pair.Value);
        }
        var exports=new Dictionary<string,int>(StringComparer.OrdinalIgnoreCase);
        var locals=new List<Dictionary<string,int>>();
        var bases=new List<int>();
        var contracts=new Dictionary<string,string>(StringComparer.OrdinalIgnoreCase);
        int size=0;
        foreach(var o in objects)
        {
            o.Validate();
            if(o.BssSize!=0 || o.C?.Entry!=null) throw new LinkError("Overlay cannot own BSS or main; use resident globals.");
            if(size+o.Text.Length>4096) throw new LinkError("Overlay exceeds 4 KiB.");
            bases.Add(size);
            var local=new Dictionary<string,int>(StringComparer.OrdinalIgnoreCase);
            foreach(var s in o.Symbols)
            {
                if(s.Section==ObjectSection.Undefined) continue;
                if(s.Section==ObjectSection.Bss) throw new LinkError("Overlay BSS symbol unsupported.");
                int value=s.Section==ObjectSection.Text?0xE000+size+s.Value:s.Value;
                local.Add(s.Name,value);
                if(s.Global)
                {
                    if(!globals.TryAdd(s.Name,value)) throw new LinkError($"Duplicate symbol {s.Name}.");
                    exports.Add(s.Name,value);
                }
            }
            if(o.C!=null) foreach(var k in o.C.Contracts)
            {
                if(contracts.TryGetValue(k.Symbol,out var old) && old!=k.Signature) throw new LinkError($"Incompatible contract {k.Symbol}.");
                contracts[k.Symbol]=k.Signature;
            }
            locals.Add(local); size+=o.Text.Length;
        }
        var payload=new byte[size];
        for(int i=0;i<objects.Length;i++)
        {
            var o=objects[i]; var local=locals[i]; int start=bases[i];
            foreach(var s in o.Symbols.Where(s=>s.Section==ObjectSection.Undefined))
            {
                if(!globals.TryGetValue(s.Name,out int value)) throw new LinkError($"Unresolved overlay symbol {s.Name}.");
                local.Add(s.Name,value);
            }
            o.Text.CopyTo(payload,start);
            foreach(var r in o.Relocations)
            {
                int offset=start+r.Offset;
                long value=(long)r.Addend+(r.Symbol==null?0:local[r.Symbol]);
                (int lo,int hi)=r.Kind switch {
                    RelocationKind.Byte=>(-128,255), RelocationKind.Word=>(-32768,65535),
                    RelocationKind.Address=>(0,65535), RelocationKind.Vector=>(0,255),
                    RelocationKind.SignedByte or RelocationKind.Relative=>(-128,127),
                    _=>throw new LinkError("Unknown relocation kind.")};
                if(r.Kind==RelocationKind.Relative)
                {
                    if(value<0 || value>65535) throw new LinkError("Invalid branch destination.");
                    value=unchecked((short)(value-(0xE000+offset+1)));
                }
                if(value<lo || value>hi) throw new LinkError($"Overlay relocation overflow: {o.Name}:{r.Line}.");
                payload[offset]=unchecked((byte)value);
                if(ObjectFile.Width(r.Kind)==2) payload[offset+1]=unchecked((byte)(value>>8));
            }
        }
        return new LinkedOverlay(payload,exports);
    }
}
