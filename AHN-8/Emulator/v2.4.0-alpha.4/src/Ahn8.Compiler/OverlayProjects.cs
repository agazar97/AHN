using Ahn8.Assembly;
using System.Text;
using System.Text.RegularExpressions;

namespace Ahn8.Compiler;

// Bank images are immutable executable payloads; all C globals remain resident.
// 112..143 deliberately avoid both the BIOS staging and legacy file writer banks.
public static class OverlayProjects
{
    public const int FirstBank=ApplicationImage.OverlayFirstBank, MaxBanks=ApplicationImage.OverlayMaxBanks;
    private static int Group(ObjectFile o)
    {
        if(!Regex.IsMatch(o.Name,@"^ovl[0-9]",RegexOptions.IgnoreCase))return 0;
        var m=Regex.Match(o.Name,@"^ovl([1-9]|[12][0-9]|3[0-2])_.+\.(c|asm|s)$",RegexOptions.IgnoreCase);
        if(!m.Success)throw new LinkError("Overlay names must be ovl1_name.c through ovl32_name.c (or .asm/.s).");
        return int.Parse(m.Groups[1].Value);
    }
    public static LinkedImage Link(ObjectFile[] objects,OptimizationLevel level,string? entry=null,bool bootImage=false,bool appImage=false)
    {
        var groups=objects.GroupBy(Group).ToDictionary(g=>g.Key,g=>g.ToArray());
        if(groups.Keys.All(k=>k==0))return RuntimeLibrary.Link(objects,level,entry,bootImage,appImage);
        if(!appImage||entry!=null||!groups.ContainsKey(0))throw new LinkError("Overlay projects require A8X application target and a resident C main.");
        int count=groups.Keys.Max();
        var resident=groups[0].ToList();
        var contracts=new Dictionary<string,string>(StringComparer.OrdinalIgnoreCase);
        foreach(var c in objects.Where(o=>o.C!=null).SelectMany(o=>o.C!.Contracts))
            if(contracts.TryGetValue(c.Symbol,out var old)&&old!=c.Signature)throw new LinkError("Incompatible overlay C declaration: "+c.Symbol);
            else contracts[c.Symbol]=c.Signature;
        var names=new HashSet<string>(resident.SelectMany(o=>o.Symbols).Where(s=>s.Global&&s.Section!=ObjectSection.Undefined).Select(s=>s.Name),StringComparer.OrdinalIgnoreCase);
        var assembly=new StringBuilder(".text\n");
        var groupExports=new Dictionary<int,HashSet<string>>();
        for(int bank=1;bank<=count;bank++)
        {
            if(!groups.TryGetValue(bank,out var modules))throw new LinkError("Overlay groups must be contiguous starting with ovl1.");
            int offset=0;
            var exports=new HashSet<string>(StringComparer.OrdinalIgnoreCase);
            groupExports.Add(bank,exports);
            foreach(var o in modules)
            {
                if(o.BssSize!=0||o.C?.Entry!=null)throw new LinkError(o.Name+": overlay may not define globals, static locals or main.");
                if(offset+o.Text.Length>4096)throw new LinkError(o.Name+": overlay group exceeds 4096 bytes.");
                foreach(var s in o.Symbols.Where(s=>s.Global&&s.Section!=ObjectSection.Undefined))
                {
                    if(s.Section!=ObjectSection.Text||!o.Listing.Any(r=>r.Offset==s.Value&&r.Instruction)||
                       (o.C!=null&&(!contracts.TryGetValue(s.Name,out var signature)||!signature.StartsWith("fn:",StringComparison.Ordinal))))
                        throw new LinkError(o.Name+": overlay exports must be callable functions.");
                    if(!names.Add(s.Name))throw new LinkError("Duplicate overlay export: "+s.Name);
                    if(s.Name.StartsWith("__ovl_",StringComparison.OrdinalIgnoreCase))throw new LinkError("Reserved overlay symbol.");
                    exports.Add(s.Name);
                    assembly.AppendLine($".global {s.Name}\n{s.Name}:\n LDI16 RP0,{0xE000+offset+s.Value}\n LDI R4,{FirstBank+bank-1}\n JMP __ovl_enter");
                }
                offset+=o.Text.Length;
            }
        }
        // Expose imports needed by overlay code to resident runtime resolution.
        foreach(var name in groups.Where(g=>g.Key!=0).SelectMany(g=>g.Value).SelectMany(o=>o.Symbols)
             .Where(s=>s.Section==ObjectSection.Undefined&&!names.Contains(s.Name)).Select(s=>s.Name).Distinct(StringComparer.OrdinalIgnoreCase))
            assembly.AppendLine(".extern "+name);
        assembly.AppendLine(Thunks);
        resident.Add(Assembler.AssembleObject(assembly.ToString(),"__overlay_dispatch.asm"));
        var result=RuntimeLibrary.Link(resident,level,bootImage:true,appImage:true);
        // Verify SDK C contracts too (the resident linker could not see overlay C modules).
        foreach(var c in result.Modules.Where(m=>m.Object.C!=null).SelectMany(m=>m.Object.C!.Contracts))
            if(contracts.TryGetValue(c.Symbol,out var old)&&old!=c.Signature)throw new LinkError("Incompatible overlay SDK declaration: "+c.Symbol);
        var globals=result.Modules.SelectMany(m=>m.Object.Symbols.Where(s=>s.Global&&s.Section!=ObjectSection.Undefined)
             .Select(s=>new KeyValuePair<string,int>(s.Name,m.Symbols[s.Name]))).ToDictionary(p=>p.Key,p=>p.Value,StringComparer.OrdinalIgnoreCase);
        var banks=new List<OverlayBank>();
        var map=new StringBuilder(result.Map);
        for(int bank=1;bank<=count;bank++)
        {
            var imports=globals.Where(p=>!groupExports[bank].Contains(p.Key)).ToDictionary(p=>p.Key,p=>p.Value,StringComparer.OrdinalIgnoreCase);
            var overlay=OverlayLinker.Link(groups[bank],imports);
            banks.Add(new(FirstBank+bank-1,overlay.Payload));
            map.AppendLine($"Overlay bank {FirstBank+bank-1}: {overlay.Payload.Length}/4096 bytes at E000");
            foreach(var e in overlay.Exports)map.AppendLine($"  {e.Value:X4}  {e.Key}");
        }
        return result with {OverlayBanks=banks.ToArray(),OverlayObjects=groups.Where(g=>g.Key!=0).SelectMany(g=>g.Value).ToArray(),Map=map.ToString()};
    }
    // Preserve the ABI's argument stack layout and RP3 frame pointer. The
    // synthetic return address replaces the caller's return, not its arguments.
    private const string Thunks="""
__ovl_enter:
    POP16 RP1
    PUSH16 RP0
    PUSH16 RP2
    LD R0,[__ovl_depth]
    LDI R1,16
    CMP R0,R1
    BLO __ovl_room
    JMP __ovl_fault
__ovl_room:
    LDI R1,0
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    LDI16 RP2,__ovl_records
    ADD16 RP0,RP2
    STX16 [RP0],RP1
    INC16 RP0
    INC16 RP0
    LD R4,[0xF000]
    STX [RP0],R4
    LD R0,[__ovl_depth]
    INC R0
    ST [__ovl_depth],R0
    POP16 RP2
    ST [0xF000],R4
    POP16 RP0
    LDI16 RP1,__ovl_return
    PUSH16 RP1
    PUSH16 RP0
    RET
__ovl_return:
    PUSH16 RP0
    LD R0,[__ovl_depth]
    DEC R0
    ST [__ovl_depth],R0
    LDI R1,0
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    LDI16 RP2,__ovl_records
    ADD16 RP0,RP2
    LDX16 RP1,[RP0]
    INC16 RP0
    INC16 RP0
    LDX R4,[RP0]
    ST [0xF000],R4
    POP16 RP0
    PUSH16 RP1
    RET
__ovl_fault:
    DI
    HALT
    JR __ovl_fault
.section .bss
__ovl_depth:
    .space 1
__ovl_records:
    .space 64
""";
}
