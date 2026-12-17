using System.Text;

namespace Ahn8.Assembly;

public static class ObjectLinker
{
    // One byte-aligned ROM segment, one uninitialized RAM segment.
    // C projects get a startup routine before the first module. ASM projects
    // have only an automatically generated reset vector.
    public static LinkedImage Link(IEnumerable<ObjectFile> input,string? entry = null,bool bootImage=false,bool appImage=false)
    {
        if(appImage)bootImage=true;
        ObjectFile[] objects=input.ToArray();
        if(objects.Length is <1 or >256) throw new LinkError("Link 1 to 256 object files.");
        foreach(var o in objects) o.Validate();
        if(objects.Select(x=>x.Name).Distinct(StringComparer.OrdinalIgnoreCase).Count()!=objects.Length)
            throw new LinkError("Object module names must be unique.");
        bool c=objects.Any(o=>o.C!=null);
        if(bootImage&&!c) throw new LinkError("The boot-image linker target requires a C main. Assemble native stage2 at 1000 for ASM-only firmware.");
        if(c && entry!=null) throw new LinkError("C projects use their unique main function as entry.");
        long totalBss=objects.Sum(o=>(long)o.BssSize);
        int bssBase=bootImage?0x8010:0x8000;
        if(totalBss>0xA000-bssBase) throw new LinkError($"Linked BSS exceeds {bssBase:X4}–9FFF.");
        int bss=(int)totalBss;
        var mains=objects.Select((obj,i)=>(obj,i)).Where(x=>x.obj.C?.Entry!=null).ToArray();
        if(c && mains.Length!=1) throw new LinkError("A C project requires exactly one definition of int main(void) or void main(void).");
        string StartCode(int main,int[] inits)
        {
            if(!c) return $".org 0\n.word {main}\n";
            var s=new StringBuilder(".org 0\n.word __boot\n.org 0x1000\n__boot:\n");
            if(bootImage) s.Append("""
                DI
                SETSP 0xE000
                LD16 RP0,[0x0F80]
                LDI16 RP1,0x3841
                CMP16 RP0,RP1
                BNE __bios_fault
                LD16 RP0,[0x0F82]
                LDI16 RP1,0x4942
                CMP16 RP0,RP1
                BNE __bios_fault
                LD R0,[0x0F84]
                LDI R1,1
                CMP R0,R1
                BNE __bios_fault
                LD R0,[0x0F86]
                LDI R1,15
                CMP R0,R1
                BLO __bios_fault
                LD R0,[0x0F87]
                LDI R1,3
                CMP R0,R1
                BNE __bios_fault
                JR __bios_ready
            __bios_fault:
                LDI16 RP0,0xE001
            __bios_halt:
                HALT
                JR __bios_halt
            __bios_ready:
            """+"\n");
            s.Append("    LDI16 RP3,0xC000\n");
            if(bss>0) s.Append($"    LDI16 RP0,0x{bssBase:X4}\n    LDI R2,0\n    LDI16 RP2,{bss}\n__clear:\n    STX [RP0],R2\n    INC16 RP0\n    DEC16 RP2\n    BNE __clear\n");
            foreach(int a in inits) s.AppendLine($"    CALL {a}");
            s.Append($"    CALL {main}\n__stop:\n");
            s.Append(appImage?"    JMP 0x0208\n":"    HALT\n    JR __stop\n");
            return s.ToString();
        }
        int initCount=objects.Count(o=>o.C!=null);
        int startSize=c ? Assembler.Assemble(StartCode(0,new int[initCount])).Image.Length-0x1000 : 0;
        int rom=0x1000+startSize, ram=bssBase;
        List<LinkedModule> modules=[];
        Dictionary<string,(int Value,ObjectSymbol Symbol,int Module)> exported=new(StringComparer.OrdinalIgnoreCase);
        var contracts=new Dictionary<string,string>(StringComparer.OrdinalIgnoreCase);
        foreach (var o in objects)
        {
            if(rom+o.Text.Length>0x8000) throw new LinkError("Linked ROM including startup exceeds 1000–7FFF.");
            Dictionary<string,int> local=new(StringComparer.OrdinalIgnoreCase);
            foreach(var s in o.Symbols)
            {
                if(s.Section==ObjectSection.Undefined) continue;
                int value=s.Section switch {ObjectSection.Text=>rom+s.Value,ObjectSection.Bss=>ram+s.Value,_=>s.Value};
                local.Add(s.Name,value);
                if(s.Global && !exported.TryAdd(s.Name,(value,s,modules.Count)))
                    throw new LinkError($"Duplicate global '{s.Name}' in {o.Name} and {objects[exported[s.Name].Module].Name}.");
            }
            if(o.C!=null)
                foreach(var k in o.C.Contracts)
                    if(contracts.TryGetValue(k.Symbol,out string? signature) && signature!=k.Signature)
                        throw new LinkError($"{o.Name}: incompatible C declaration for {k.Symbol}.");
                    else contracts[k.Symbol]=k.Signature;
            modules.Add(new(o,rom,ram,local));
            rom+=o.Text.Length;
            ram+=o.BssSize;
        }
        foreach(var m in modules)
            foreach(var sym in m.Object.Symbols.Where(s=>s.Section==ObjectSection.Undefined))
                if(!exported.ContainsKey(sym.Name)) throw new LinkError($"{m.Object.Name}: unresolved external '{sym.Name}'.");
                else ((Dictionary<string,int>)m.Symbols).Add(sym.Name,exported[sym.Name].Value);

        int start;
        if(c) start=modules[mains[0].i].Symbols[mains[0].obj.C!.Entry!];
        else if(exported.TryGetValue(entry??"start",out var reset)&&reset.Symbol.Section==ObjectSection.Text) start=reset.Value;
        else throw new LinkError($"Define a .global {entry??"start"} label in .text for the reset entry.");
        bool CodeAt(int addr)=>modules.Any(m=>m.Object.Listing.Any(r=>r.Instruction && m.TextAddress+r.Offset==addr));
        if(!CodeAt(start)) throw new LinkError("Entry must address an instruction.");
        int[] inits=modules.Where(m=>m.Object.C!=null).Select(m=>m.Symbols[m.Object.C!.Init]).ToArray();
        if(inits.Any(a=>!CodeAt(a))) throw new LinkError("Invalid C initializer entry.");

        AssemblyResult boot=Assembler.Assemble(StartCode(start,inits));
        byte[] image=new byte[Math.Max(rom,boot.Image.Length)];
        boot.Image.CopyTo(image,0);
        List<ListingRow> rows=[..boot.Listing];
        Dictionary<ushort,SourceLocation> source=[];
        Dictionary<string,int> symbols=new(boot.Symbols,StringComparer.OrdinalIgnoreCase);
        foreach(var (sym,data) in exported)
            if(!symbols.TryAdd(sym,data.Value)) throw new LinkError($"'{sym}' is reserved by startup.");
        Dictionary<ushort,string> faults=[];
        if(bootImage)faults[(ushort)(boot.Symbols["__bios_halt"]+1)]="Boot target requires AHN-8 BIOS ABI 1.x.";
        var map=new StringBuilder($"AHN-8 linked memory map ({(appImage?"A8X launcher application":bootImage?"SD boot application":"standalone")})\nROM  1000–{rom-1:X4}  ({rom-0x1000} bytes)\nBSS  {bssBase:X4}–{ram:X4} (end exclusive, {bss} bytes)\nEntry  {start:X4}\n\n");
        for(int i=0;i<modules.Count;i++)
        {
            var m=modules[i];
            var o=m.Object;
            o.Text.CopyTo(image,m.TextAddress);
            foreach(var fix in o.Relocations)
            {
                int addr=m.TextAddress+fix.Offset;
                long value=(long)fix.Addend+(fix.Symbol==null?0:m.Symbols[fix.Symbol]);
                (int lo,int hi)=fix.Kind switch {
                    RelocationKind.Byte=>(-128,255), RelocationKind.Word=>(-32768,65535),
                    RelocationKind.Address=>(0,65535),RelocationKind.Vector=>(0,255),
                    RelocationKind.SignedByte=>(-128,127),RelocationKind.Relative=>(-128,127),
                    _=>throw new LinkError("Unknown relocation kind.")
                };
                if(fix.Kind==RelocationKind.Relative)
                {
                    if(value<0||value>65535) throw new LinkError($"{o.Name}:{fix.Line}: invalid branch destination.");
                    value=unchecked((short)(value-(addr+1)));
                }
                if(value<lo||value>hi) throw new LinkError($"{o.Name}:{fix.Line}: {fix.Kind} relocation value {value} exceeds {lo}..{hi}.");
                image[addr]=unchecked((byte)value);
                if(ObjectFile.Width(fix.Kind)==2) image[addr+1]=unchecked((byte)(value>>8));
            }
            map.AppendLine($"{o.Name}    TEXT {m.TextAddress:X4} +{o.Text.Length:X}    BSS {m.BssAddress:X4} +{o.BssSize:X}    {o.Relocations.Length} relocations");
            foreach(var s in o.Symbols.Where(s=>s.Section!=ObjectSection.Undefined))
            {
                int value=m.Symbols[s.Name];
                if(!s.Global)
                {
                    // Scoped names with an injective namespace. Never shadow an exported name.
                    string alias=$"__obj{i}_{s.Name}";
                    if(!symbols.TryAdd(alias,value)) throw new LinkError($"Reserved linker symbol '{alias}'.");
                }
                map.AppendLine($"  {value:X4}  {(s.Global?"global":"local ")}  {s.Name}");
            }
            foreach(var r in o.Listing)
            {
                ushort addr=(ushort)(m.TextAddress+r.Offset);
                rows.Add(new(r.Line,addr,image.AsSpan(addr,r.Size).ToArray(),$"{o.Name}:{r.Line}  {r.Source}",r.Instruction));
                if(r.Instruction)
                {
                    int line=o.C==null?r.Line:o.C.Lines.GetValueOrDefault(r.Offset);
                    if(line>0)source.Add(addr,o.C?.Locations?.GetValueOrDefault(r.Offset)??new(o.Name,line));
                }
            }
            if(o.C!=null)
            {
                if(m.Symbols.TryGetValue("__frame_fault",out int a)) faults[(ushort)(a+1)]="C runtime exhausted local frame memory.";
                if(m.Symbols.TryGetValue("__div_zero",out a)) faults[(ushort)(a+1)]="C runtime stopped on division by zero.";
            }
        }
        // Render a flat reassemblable listing. Preserve the final exact bytes and comments.
        var flat=new StringBuilder("; Linked AHN-8 image / ISA 1.0\n");
        foreach(var row in rows.OrderBy(r=>r.Address))
        {
            flat.AppendLine($".org 0x{row.Address:X4}");
            if(row.Instruction)
            {
                var instr=Decoder.Decode(row.Bytes);
                if(instr.Error!=DecodeError.None || instr.Length!=row.Bytes.Length)
                    throw new LinkError($"Invalid linked instruction at {row.Address:X4}.");
                flat.AppendLine($"    {instr} ; {row.Source.Trim()}");
            }
            else flat.AppendLine("    .byte "+string.Join(",",row.Bytes.Select(b=>$"0x{b:X2}")));
        }
        // Object listings from the assembler cover every byte. Reject truncated/tampered listings.
        var result=new AssemblyResult(image,rows,symbols);
        string rendered=flat.ToString();
        if(!Assembler.Assemble(rendered).Image.AsSpan().SequenceEqual(image))
            throw new LinkError("Linked listing does not reproduce the image.");
        return new(result,modules.ToArray(),source,map.ToString(),rendered,bss,faults,c,bootImage);
    }
}

