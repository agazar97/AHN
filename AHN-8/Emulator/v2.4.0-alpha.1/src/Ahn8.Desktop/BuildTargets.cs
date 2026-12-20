using Ahn8.Assembly;

namespace Ahn8.Studio;

public partial class MainWindow
{
    private bool builtBoot;
    private int builtTarget;
    private bool AppTarget=>CProgram&&BuildTarget.SelectedIndex==2;
    private bool BootTarget=>CProgram&&BuildTarget.SelectedIndex>=1;
    private string? buildDisk;
    private bool OwnBuildDiskMounted=>buildDisk!=null&&machine.Computer?.Storage.Inspect().Image==buildDisk;
    private void CleanupBuildDisk()
    {
        if(buildDisk==null)return;
        if(OwnBuildDiskMounted)machine.Computer!.Storage.Eject();
        try{File.Delete(buildDisk);}catch(IOException){}catch(UnauthorizedAccessException){}
        buildDisk=null;
    }
    private void PrepareBootSession(byte[] stage,byte[]? app=null)
    {
        // Do not touch user media; the SDK run gets its own fresh FAT32 scratch disk.
        if(machine.Computer?.Storage.Inspect().Image!=null&&!OwnBuildDiskMounted)
            throw new InvalidOperationException("Eject the currently mounted disk in SD Storage before building the BIOS target. Studio uses a private scratch disk for SDK debugging.");
        var rom=File.ReadAllBytes(Path.Combine(AppContext.BaseDirectory,"examples","boot-rom.bin"));
        if(app!=null)
        {
            string source=File.ReadAllText(Path.Combine(AppContext.BaseDirectory,"examples","auto-launch.c"));
            stage=Ahn8.Compiler.RuntimeLibrary.Link([Ahn8.Compiler.CCompiler.CompileObject(source,"auto-launch.c")],bootImage:true).Program.Image;
        }
        if(app!=null&&app.AsSpan(0,4).SequenceEqual("A8X2"u8)&&app[7]>16&&preferredBankCount<256)
            throw new InvalidOperationException("This application requires the 256-bank computer profile. Select it in System Monitor before running.");
        var disk=Fat32BootDisk.Create(stage,app==null?[]:[new Fat32BootDisk.Entry("MYAPP.A8X",app)]);
        string next=Path.Combine(Path.GetTempPath(),"ahn8-studio-"+Guid.NewGuid().ToString("N")+".img");
        using(var file=new FileStream(next,FileMode.CreateNew,FileAccess.Write))file.Write(disk);
        try
        {
            CleanupBuildDisk();
            if(!machine.IsComputer)
            {
                machine.SelectProfile(true,preferredBankCount);
                switchingProfile=true;MachineProfile.SelectedIndex=1;switchingProfile=false;
                UpdateBankSelector();SetSpeed();
            }
            machine.Computer!.Storage.Mount(next,true);
            buildDisk=next;
            machine.Load(rom,false);
        }
        catch{if(buildDisk==next)CleanupBuildDisk();else File.Delete(next);throw;}
    }
}
