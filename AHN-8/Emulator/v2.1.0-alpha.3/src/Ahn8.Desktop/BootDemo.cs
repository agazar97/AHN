using Ahn8.Assembly;
using Ahn8.Compiler;
using Avalonia.Platform.Storage;

namespace Ahn8.Studio;

public partial class MainWindow
{
    // Separate export target: it must never remap the active machine or
    // silently replace the user's mounted file. C source can be edited in Studio.
    internal (LinkedImage Linked,byte[] Disk) BuildSdImage()
    {
        if(!CProgram||binary)throw new LinkError("Open a C source or project first.");
        var target=InProject?ProjectCompiler.Build(SourceProject.Deserialize(ProjectFingerprint()),Optimize,bootImage:true):
            RuntimeLibrary.Link([CCompiler.CompileObject(Editor.Text,filename,optimize:Optimize)],optimize:Optimize,bootImage:true);
        return (target,BootDisk.Package(target.Program.Image));
    }
    private async Task ExportBootDisk()
    {
        Stop();
        try
        {
            var result=BuildSdImage();
            using var file=await StorageProvider.SaveFilePickerAsync(new()
            {
                Title="Save new AHN-8 BIOS boot disk",
                SuggestedFileName=Path.GetFileNameWithoutExtension(InProject?projectName:filename)+"-boot.img",
                DefaultExtension="img",FileTypeChoices=[new FilePickerFileType("AHN-8 SD image"){Patterns=["*.img"]}],
                ShowOverwritePrompt=false
            });
            if(file==null)return;
            string path=file.TryGetLocalPath()??throw new IOException("Choose a local file.");
            if(!path.EndsWith(".img",StringComparison.OrdinalIgnoreCase))throw new IOException("Choose a .img filename.");
            using(var output=new FileStream(path,FileMode.CreateNew,FileAccess.Write))output.Write(result.Disk);
            Message($"Boot image saved: {file.Name} ({result.Disk[517]} sectors). Open the Boot computer example and mount this disk read-only.",Accent);
        }
        catch(Exception ex) when(ex is IOException or UnauthorizedAccessException or InvalidOperationException or ArgumentException or CompileError or ProjectError or LinkError or AssemblyError)
        {Message($"Build SD failed: {ex.Message}",Red);}
    }
    internal (LinkedImage Linked,byte[] App) BuildAppImage()
    {
        if(!CProgram||binary)throw new LinkError("Open a C source or project first.");
        var target=InProject?ProjectCompiler.Build(SourceProject.Deserialize(ProjectFingerprint()),Optimize,appImage:true):
            RuntimeLibrary.Link([CCompiler.CompileObject(Editor.Text,filename,optimize:Optimize)],optimize:Optimize,appImage:true);
        return (target,ApplicationImage.Package(target.Program.Image));
    }
    private async Task ExportApplication()
    {
        Stop();
        try
        {
            var result=BuildAppImage();
            using var file=await StorageProvider.SaveFilePickerAsync(new()
            {
                Title="Save new AHN-8 launcher application",
                SuggestedFileName="MYAPP.A8X",DefaultExtension="A8X",
                FileTypeChoices=[new FilePickerFileType("AHN-8 application"){Patterns=["*.A8X","*.a8x"]}],ShowOverwritePrompt=false
            });
            if(file==null)return;
            string path=file.TryGetLocalPath()??throw new IOException("Choose a local file.");
            Fat32BootDisk.ShortName(Path.GetFileName(path));
            using(var output=new FileStream(path,FileMode.CreateNew,FileAccess.Write))output.Write(result.App);
            Message($"Application saved: {file.Name}. Use Ahn8.Cli make-disk to include it in a new launcher SD image.",Accent);
        }
        catch(Exception ex) when(ex is IOException or UnauthorizedAccessException or InvalidOperationException or ArgumentException or CompileError or ProjectError or LinkError or AssemblyError)
        {Message($"Build A8X failed: {ex.Message}",Red);}
    }
    // Loading an example may cold-reset the machine, but it must not eject
    // or overwrite a user's mounted SD image. Mount bundled media read-only
    // only when the storage controller is empty.
    private void OpenBootDemo(string diskName="ahn8-boot-demo.img")
    {
        if(machine.Computer is not {} computer)return;
        try
        {
            string path=Path.Combine(AppContext.BaseDirectory,"examples",diskName);
            bool alreadyMounted=computer.Storage.Inspect().Image!=null;
            if(!alreadyMounted)
            {
                if(!File.Exists(path))throw new IOException($"Bundled boot demo image is missing. Mount examples/{diskName} manually.");
                lock(machine.Gate)computer.Storage.Mount(path,false);
                Message("Boot ROM loaded; bundled SD image mounted read-only. Run to boot.",Accent);
            }
            else Message($"Boot ROM loaded. Existing SD image retained; mount {diskName} if needed.",Accent);
        }
        catch(Exception ex) when(ex is IOException or UnauthorizedAccessException or InvalidOperationException or ArgumentException)
        {Message(ex.Message,Orange);}
        OpenStorageWindow();storageWindow?.Refresh();
        OpenVideoWindow();videoWindow?.EnableGuestCapture();
        OpenMonitorWindow();
    }
}
