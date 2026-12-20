using Ahn8.Compiler;
using System.Text;
using System.Diagnostics;

namespace Ahn8.Studio;

public partial class MainWindow
{
    private void SaveBuildOutputs()
    {
        if(sourcePath==null||program==null||Stale)return;
        try
        {
            buildOutput=BuildArtifacts.Write(sourcePath,program,compiled,linked,compiled==null&&linked==null?Editor.Text:null,
                InProject&&projectBuilt!=null?SourceProject.Deserialize(projectBuilt):null,InProject?null:builtSource);
            if(builtTarget==2)File.WriteAllBytes(Path.Combine(buildOutput,"MYAPP.A8X"),(linked!=null?Ahn8.Assembly.ApplicationImage.Package(linked):Ahn8.Assembly.ApplicationImage.Package(program.Image)));
            else if(builtBoot)File.WriteAllBytes(Path.Combine(buildOutput,"boot.img"),Ahn8.Assembly.BootDisk.Package(program.Image));
            buildLog+="\n\nBuild output: "+buildOutput;
            OutputFolder.IsEnabled=true;
        }
        catch(Exception ex) when(ex is IOException or UnauthorizedAccessException or ArgumentException or NotSupportedException)
        {
            buildOutput=null;
            buildLog+="\n\nOutput write failed: "+ex.Message;
            Message("Build loaded, but writing files failed: "+ex.Message,Orange);
        }
    }

    private void OpenBuildFolder()
    {
        if(buildOutput==null||Stale)return;
        try { Process.Start(new ProcessStartInfo(buildOutput){UseShellExecute=true}); }
        catch(Exception ex){Message("Cannot open folder: "+ex.Message,Red);}
    }

    private string StatisticsText()
    {
        if(Stale)return "Build the edited source to refresh statistics.";
        if(stats==null)return "No build statistics for this image. Build a source or project.";
        var sb=new StringBuilder();
        sb.AppendLine($"ROM span         {stats.RomSpanBytes,6:N0} B / 28,672 B    ({100.0*stats.RomSpanBytes/BuildStatistics.RomCapacity:F1}%)");
        sb.AppendLine($".text {stats.CodeBytes:N0} B     .rodata/data {stats.DataBytes:N0} B    .vectors {stats.VectorBytes:N0} B");
        sb.AppendLine($".bss (static RAM) {stats.BssBytes,6:N0} B /  8,192 B");
        sb.AppendLine($"Machine stack   {machine.StackUsed,6:N0} B used   {machine.StackPeak,6:N0} B peak / 8,192 B");
        if(machine.StackOutside)sb.AppendLine("Warning: SP moved outside C000–E000.");
        if(compiled!=null)
        {
            sb.AppendLine($"C frames        {machine.FrameUsed,6:N0} B used   {machine.FramePeak,6:N0} B peak / 8,192 B");
            sb.AppendLine($"Call depth      {machine.CallDepth,6:N0}   |   Retired {S.Retired:N0}");
        }
        sb.AppendLine($"Optimization    {stats.Optimization}   |   Binary {stats.ImageBytes:N0} B   |   {stats.Instructions:N0} instructions");
        if(linked!=null)foreach(var bank in linked.OverlayBanks)sb.AppendLine($"Overlay bank {bank.Bank}: {bank.Payload.Length:N0} B / 4,096 B");
        sb.AppendLine("Peaks are observed since reset/load.");
        sb.AppendLine();
        if(stats.Modules.Length>0)
        {
            sb.AppendLine("MODULE                 ROM     CODE    DATA     BSS   RELOCS");
            foreach(var m in stats.Modules)sb.AppendLine($"{m.Name,-21} {m.RomBytes,7:N0} {m.CodeBytes,7:N0} {m.DataBytes,7:N0} {m.BssBytes,7:N0} {m.Relocations,6:N0}");
            sb.AppendLine();
        }
        sb.AppendLine($"Applied optimization selections: {stats.Optimizations:N0}");
        sb.AppendLine(buildOutput==null?"Outputs: save source / project to enable build files.":"Outputs: "+buildOutput);
        return sb.ToString();
    }
}
