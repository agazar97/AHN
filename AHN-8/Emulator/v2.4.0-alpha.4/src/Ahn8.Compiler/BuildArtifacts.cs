using Ahn8.Assembly;
using System.Text;
using System.Text.Json;

namespace Ahn8.Compiler;

public sealed record ModuleStatistics(string Name,int RomAddress,int RomBytes,int CodeBytes,int DataBytes,int BssAddress,int BssBytes,int Relocations,string? Optimization);
public sealed record BuildStatistics(int ImageBytes,int VectorBytes,int CodeBytes,int DataBytes,int ProgramBytes,int RomSpanBytes,int BssBytes,
    int Instructions,int Optimizations,string Optimization,ModuleStatistics[] Modules,bool BootImage=false)
{
    public const int RomCapacity=0x7000, BssCapacity=0x2000, FrameCapacity=0x2000, StackCapacity=0x2000;
    public static BuildStatistics Measure(AssemblyResult program,Compilation? c=null,LinkedImage? linked=null)
    {
        linked??=c?.Link;
        var rows=program.Listing;
        int code=rows.Where(r=>r.Instruction).Sum(r=>r.Bytes.Length);
        int vector=rows.Where(r=>!r.Instruction&&r.Address<0x1000).Sum(r=>Math.Min(r.Bytes.Length,0x1000-r.Address));
        int data=rows.Where(r=>!r.Instruction&&r.Address>=0x1000).Sum(r=>r.Bytes.Length);
        int romSpan=linked!=null||c!=null?Math.Max(0,program.Image.Length-0x1000):
            rows.Where(r=>r.Address>=0x1000&&r.Address<0x8000).Select(r=>Math.Min(0x8000,r.Address+r.Bytes.Length)-0x1000).DefaultIfEmpty(0).Max();
        var modules=linked?.Modules.Select(m=>new ModuleStatistics(m.Object.Name,m.TextAddress,m.Object.Text.Length,
            m.Object.Listing.Where(r=>r.Instruction).Sum(r=>r.Size),m.Object.Listing.Where(r=>!r.Instruction).Sum(r=>r.Size),
            m.BssAddress,m.Object.BssSize,m.Object.Relocations.Length,m.Object.C?.Optimization)).ToArray()??[];
        return new(program.Image.Length,vector,code,data,code+data,romSpan,linked?.BssSize??c?.GlobalBytes??0,
            rows.Count(r=>r.Instruction),c?.Optimizations??0,c?.Optimization??"ASM",modules,linked?.BootImage??false);
    }

    public string Summary()
    {
        var sb=new StringBuilder();
        int bssLimit=BootImage?BssCapacity-16:BssCapacity;
        if(BootImage)sb.AppendLine("Target          SD boot (C/BIOS); 8000–800F reserved");
        sb.AppendLine($"Optimization    {Optimization}   ({Optimizations:N0} code selections)");
        sb.AppendLine($"Binary image    {ImageBytes,8:N0} B  (includes address padding)");
        sb.AppendLine($"Instructions    {Instructions,8:N0}");
        sb.AppendLine();
        sb.AppendLine("SECTION                 USED       CAPACITY");
        sb.AppendLine($".vectors          {VectorBytes,9:N0} B");
        sb.AppendLine($".text (code)      {CodeBytes,9:N0} B");
        sb.AppendLine($".rodata / data    {DataBytes,9:N0} B");
        sb.AppendLine($"ROM span          {RomSpanBytes,9:N0} B / {RomCapacity:N0} B   {100.0*RomSpanBytes/RomCapacity:F1}%");
        sb.AppendLine($".bss (static RAM) {BssBytes,9:N0} B / {bssLimit:N0} B   {100.0*BssBytes/bssLimit:F1}%");
        sb.AppendLine();
        if(Modules.Length>0)
        {
            sb.AppendLine("MODULE                 ROM     CODE    DATA     BSS   RELOCS");
            foreach(var m in Modules)sb.AppendLine($"{m.Name,-21} {m.RomBytes,7:N0} {m.CodeBytes,7:N0} {m.DataBytes,7:N0} {m.BssBytes,7:N0} {m.Relocations,6:N0}");
        }
        return sb.ToString();
    }
}

public static class BuildArtifacts
{
    private static readonly JsonSerializerOptions Json=new(){WriteIndented=true,PropertyNamingPolicy=JsonNamingPolicy.CamelCase};
    // Preserve successful historical outputs. Each build owns a fresh folder;
    // no user files are removed, and the latest pointer moves only after success.
    public static string Write(string sourcePath,AssemblyResult program,Compilation? compiled=null,LinkedImage? linked=null,string? sourceAssembly=null,SourceProject? projectSnapshot=null,string? sourceSnapshot=null)
    {
        linked??=compiled?.Link;
        string path=Path.GetFullPath(sourcePath);
        string parent=Path.Combine(Path.GetDirectoryName(path)!,Path.GetFileNameWithoutExtension(path)+".build");
        Directory.CreateDirectory(parent);
        string name="build-"+DateTime.UtcNow.ToString("yyyyMMdd-HHmmss")+"-"+Guid.NewGuid().ToString("N")[..8];
        string pending=Path.Combine(parent,"."+name), destination=Path.Combine(parent,name);
        Directory.CreateDirectory(pending);
        try
        {
            void WriteText(string file,string contents)=>File.WriteAllText(Path.Combine(pending,file),contents);
            if(projectSnapshot!=null)WriteText("project.a8proj",projectSnapshot.Serialize());
            if(sourceSnapshot!=null)
            {
                string ext=Path.GetExtension(path).ToLowerInvariant();
                WriteText(ext is ".c" or ".asm" or ".s"?"source"+ext:"source.txt",sourceSnapshot);
            }
            WriteText("linked.asm",linked?.AssemblyText??compiled?.AssemblyText??sourceAssembly??"; No source assembly available");
            File.WriteAllBytes(Path.Combine(pending,"image.bin"),program.Image);
            if(linked is {OverlayBanks.Length:>0})
            {
                File.WriteAllBytes(Path.Combine(pending,"MYAPP.A8X"),ApplicationImage.Package(linked));
                foreach(var bank in linked.OverlayBanks)File.WriteAllBytes(Path.Combine(pending,$"bank-{bank.Bank:D3}.bin"),bank.Payload);
            }
            WriteText("listing.txt",program.ListingText());
            WriteText("symbols.txt",program.SymbolTable);
            var stat=BuildStatistics.Measure(program,compiled,linked);
            WriteText("statistics.json",JsonSerializer.Serialize(stat,Json));
            WriteText("statistics.txt",stat.Summary());
            if(linked!=null)
            {
                WriteText("link.map",linked.Map);
                Directory.CreateDirectory(Path.Combine(pending,"modules"));
                var all=linked.Modules.Select(m=>m.Object).Concat(linked.OverlayObjects).ToArray();
                for(int i=0;i<all.Length;i++)
                {
                    var o=all[i];
                    // Do not turn input module names into file paths. Encode a short
                    // printable basename; index makes all output identities unique.
                    string safe=new string(o.Name.Take(80).Select(c=>char.IsAsciiLetterOrDigit(c)||c is '_' or '-' or '.'?c:'_').ToArray());
                    string stem=$"modules/{i:D3}_{safe}";
                    WriteText(stem+".a8o",o.Serialize());
                    if(o.AssemblySource!=null)WriteText(stem+".asm",o.AssemblySource);
                    else WriteText(stem+".listing.txt",string.Join("\n",o.Listing.Select(r=>$"{r.Offset:X4}  {r.Source}")));
                }
            }
            if(compiled!=null)
                WriteText("debug.json",JsonSerializer.Serialize(new{format="AHN8-DEBUG-1",modules=compiled.DebugModules,
                    locations=linked?.SourceMap,lines=compiled.SourceMap,names=compiled.Names,variables=compiled.Variables,faults=compiled.LinkedFaults},Json));
            Directory.Move(pending,destination);
            // File content is just a relative directory name. Use atomic replace.
            string latestTemp=Path.Combine(parent,"latest-"+Guid.NewGuid().ToString("N")+".tmp");
            File.WriteAllText(latestTemp,name+Environment.NewLine);
            File.Move(latestTemp,Path.Combine(parent,"latest.txt"),true);
            return destination;
        }
        catch
        {
            if(Directory.Exists(pending))Directory.Delete(pending,true);
            throw;
        }
    }
}
