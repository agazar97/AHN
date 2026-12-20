using Ahn8.Assembly;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Layout;
using Avalonia.Media;
using Avalonia.Platform.Storage;

namespace Ahn8.Studio;

internal sealed class DiskManagerWindow : Window
{
    private static readonly FilePickerFileType DiskType=new("AHN-8 disk image"){Patterns=["*.img","*.sd","*.bin"]};
    private DiskImageEditor? disk;
    private string? path;
    private bool dirty;
    private readonly ListBox list=new(){Name="DiskFiles",FontFamily=new("avares://Ahn8.Studio/Assets#DejaVu Sans Mono")};
    private readonly TextBlock details=new(){Name="DiskDetails",TextWrapping=TextWrapping.Wrap};
    private readonly TextBlock feedback=new(){Name="DiskFeedback",TextWrapping=TextWrapping.Wrap};
    private readonly TextBox name=new(){Name="DiskFilename",Watermark="8.3 filename, e.g. HELLO.A8X",MinWidth=215};
    private readonly CheckBox writable=new(){Content="Mount writable (guest may change saved image)",IsChecked=false};
    private readonly MainWindow studio;
    internal DiskManagerWindow(MainWindow studio)
    {
        this.studio=studio;Title="AHN-8 · Disk Image Manager";Width=850;Height=620;MinWidth=620;MinHeight=485;WindowStartupLocation=WindowStartupLocation.CenterOwner;
        var root=new Grid{Margin=new Thickness(18),RowDefinitions=new RowDefinitions("Auto,Auto,Auto,*,Auto,Auto,Auto"),RowSpacing=10};
        void Put(Control control,int row){Grid.SetRow(control,row);root.Children.Add(control);}
        var heading=new StackPanel{Spacing=4,Children={new TextBlock{Text="Disk Image Manager",FontSize=23,FontWeight=FontWeight.Bold},new TextBlock{Text="Manage files and directories on an AHN-8 FAT32 shell disk. Changes are staged; Save copy never overwrites your original.",TextWrapping=TextWrapping.Wrap}}};Put(heading,0);
        void Button(Panel parent,string caption,Func<Task> action,string id){var b=new Button{Content=caption,Name=id,Margin=new Thickness(0,0,6,4)};b.Click+=async(_,_)=>{b.IsEnabled=false;try{await action();}catch(Exception ex){feedback.Text=ex.Message;}finally{b.IsEnabled=true;Refresh();}};parent.Children.Add(b);}
        var top=new WrapPanel();Button(top,"Open image…",Open,"DiskOpen");Button(top,"New empty shell",()=>New(false),"DiskNew");Button(top,"Copy demo shell",()=>New(true),"DiskTemplate");Button(top,"Save copy…",Save,"DiskSave");Put(top,1);Put(details,2);Put(list,3);
        Button(top,"Open folder",Enter,"DiskEnter");Button(top,"Up",Up,"DiskUp");Button(top,"New folder",Mkdir,"DiskMkdir");Button(top,"Upgrade system",Upgrade,"DiskUpgrade");
        list.DoubleTapped+=(_,_)=>{if(list.SelectedItem is DiskImageEditor.FileEntry {Directory:true}){try{Require().Enter(Selected().Name);name.Text="";Refresh();}catch(Exception ex){feedback.Text=ex.Message;}}};
        var fileActions=new WrapPanel{Children={name}};Button(fileActions,"Import…",()=>Import(false),"DiskImport");Button(fileActions,"Replace…",()=>Import(true),"DiskReplace");Button(fileActions,"Build & add A8X",AddBuild,"DiskBuildAdd");Button(fileActions,"Rename",Rename,"DiskRename");Button(fileActions,"Delete",Delete,"DiskDelete");Button(fileActions,"Export…",Export,"DiskExport");Put(fileActions,4);
        var mount=new WrapPanel{Children={writable}};Button(mount,"Boot saved image",Boot,"DiskBoot");Put(mount,5);Put(feedback,6);
        list.SelectionChanged+=(_,_)=>{if(list.SelectedItem is DiskImageEditor.FileEntry e)name.Text=e.Name;};
        Content=root;Refresh();
        Closing+=async(_,e)=>{if(!dirty||allowClose)return;e.Cancel=true;if(await Confirm("Discard unsaved disk changes?")){allowClose=true;Close();}};
    }
    private bool allowClose;
    private DiskImageEditor Require()=>disk??throw new InvalidOperationException("Open or create an AHN-8 shell image first.");
    private DiskImageEditor.FileEntry Selected()=>list.SelectedItem as DiskImageEditor.FileEntry??throw new InvalidOperationException("Select a file first.");
    internal void SetDisk(DiskImageEditor editor,string? source=null){editor.Root();disk=editor;path=source;dirty=source==null;Refresh();}
    private void Refresh()
    {
        string? selected=(list.SelectedItem as DiskImageEditor.FileEntry)?.Name;
        var entries=disk?.List().ToArray()??[];list.ItemsSource=entries;list.SelectedItem=entries.FirstOrDefault(x=>x.Name==selected);
        details.Text=disk==null?"No image open. Open an existing AHN-8 shell disk or create a new one.":$"{path??"Unsaved image"}{(dirty?"  •  modified":"")}\n{disk.CurrentPath}  •  {entries.Length} entries   |   {disk.FreeBytes:N0} bytes free   |   {disk.BootStatus}";
    }
    private async Task<bool> Confirm(string question)
    {
        var dialog=new Window{Title="Confirm",Width=420,Height=165,CanResize=false,WindowStartupLocation=WindowStartupLocation.CenterOwner};
        var yes=new Button{Content="Continue"};var no=new Button{Content="Cancel",IsCancel=true};yes.Click+=(_,_)=>dialog.Close(true);no.Click+=(_,_)=>dialog.Close(false);
        dialog.Content=new StackPanel{Margin=new Thickness(18),Spacing=16,Children={new TextBlock{Text=question,TextWrapping=TextWrapping.Wrap},new StackPanel{Orientation=Orientation.Horizontal,HorizontalAlignment=HorizontalAlignment.Right,Spacing=8,Children={no,yes}}}};return await dialog.ShowDialog<bool>(this);
    }
    private async Task Open()
    {
        if(dirty&&!await Confirm("Discard unsaved disk changes?"))return;
        var files=await StorageProvider.OpenFilePickerAsync(new(){Title="Open AHN-8 FAT32 disk image",AllowMultiple=false,FileTypeFilter=[DiskType]});if(files.Count==0)return;
        using var f=files[0];string source=f.TryGetLocalPath()??throw new IOException("Choose a local file.");
        if(studio.DiskIsWritableMounted(source))throw new IOException("Eject the writable image in SD Storage first to avoid an inconsistent snapshot.");
        SetDisk(DiskImageEditor.Open(source),source);feedback.Text="Opened a private snapshot; original bytes unchanged.";
    }
    private async Task New(bool demo)
    {
        if(dirty&&!await Confirm("Discard unsaved disk changes?"))return;
        string examples=Path.Combine(AppContext.BaseDirectory,"examples");
        SetDisk(demo?DiskImageEditor.Open(Path.Combine(examples,"ahn8-shell-demo.img")):new DiskImageEditor(Fat32BootDisk.Create(File.ReadAllBytes(Path.Combine(examples,"system-shell.bin")),[new("EDITOR.A8X",File.ReadAllBytes(Path.Combine(examples,"apps","EDITOR.A8X")))])));
        feedback.Text="New bootable shell image. Import files or build an A8X application.";
    }
    private Task Enter(){var e=Selected();Require().Enter(e.Name);name.Text="";return Task.CompletedTask;}
    private Task Up(){Require().Up();name.Text="";return Task.CompletedTask;}
    private Task Mkdir(){Require().MakeDirectory(name.Text?.Trim()??"");dirty=true;feedback.Text="Created directory. Save copy to persist.";return Task.CompletedTask;}
    private async Task Upgrade()
    {
        var editor=Require();
        if(!await Confirm("Upgrade this staged disk to the 2.3.2-alpha.2 shell and font? The root EDITOR.A8X will be replaced; other files are retained. Save copy to create a new image."))return;
        string examples=Path.Combine(AppContext.BaseDirectory,"examples");
        editor.UpgradeSystem(File.ReadAllBytes(Path.Combine(examples,"system-shell.bin")),File.ReadAllBytes(Path.Combine(examples,"apps","EDITOR.A8X")));
        dirty=true;feedback.Text="System upgraded in the staged image. Save copy to retain your original.";
    }
    private async Task Import(bool replace)
    {
        var editor=Require();string? target=replace?Selected().Name:null;
        var files=await StorageProvider.OpenFilePickerAsync(new(){Title=replace?"Select replacement file":"Import a file into disk",AllowMultiple=false});if(files.Count==0)return;
        using var f=files[0];string input=f.TryGetLocalPath()??throw new IOException("Choose a local file.");
        if(new FileInfo(input).Length>Fat32BootDisk.DataClusters*512L)throw new IOException("File exceeds disk capacity.");
        string dest=target??(string.IsNullOrWhiteSpace(name.Text)?f.Name:name.Text.Trim());
        if(replace&&!await Confirm("Replace "+dest+" in the staged disk image?"))return;
        editor.Add(dest,File.ReadAllBytes(input),replace);dirty=true;feedback.Text="Imported "+dest+". Save copy to persist.";
    }
    private async Task AddBuild()
    {
        var editor=Require();string dest=string.IsNullOrWhiteSpace(name.Text)?"MYAPP.A8X":name.Text.Trim();_ = Fat32BootDisk.ShortName(dest);
        bool replace=editor.List().Any(f=>f.Name.Equals(dest,StringComparison.OrdinalIgnoreCase));
        if(replace&&!await Confirm("Replace "+dest+" in the staged disk image?"))return;
        var build=studio.BuildAppImage();editor.Add(dest,build.App,replace);dirty=true;feedback.Text="Compiled and added "+dest+". Save copy, then boot the shell and run it.";
    }
    private Task Rename(){var editor=Require();var e=Selected();editor.Rename(e.Name,name.Text?.Trim()??"");dirty=true;feedback.Text="Renamed file in staged image.";return Task.CompletedTask;}
    private async Task Delete(){var editor=Require();var e=Selected();if(!await Confirm("Delete "+e.Name+" from the staged image?"))return;editor.Delete(e.Name);dirty=true;feedback.Text="File removed from staged image.";}
    private async Task Export()
    {
        var editor=Require();var e=Selected();var bytes=editor.Read(e.Name);using var f=await StorageProvider.SaveFilePickerAsync(new(){Title="Export selected file (never overwrite)",SuggestedFileName=e.Name,ShowOverwritePrompt=false});if(f==null)return;
        using var output=new FileStream(f.TryGetLocalPath()??throw new IOException("Choose a local file."),FileMode.CreateNew,FileAccess.Write);output.Write(bytes);feedback.Text="Exported "+e.Name;
    }
    private async Task Save()
    {
        var editor=Require();using var f=await StorageProvider.SaveFilePickerAsync(new(){Title="Save a new disk image (never overwrite)",SuggestedFileName="AHN8-DISK.img",DefaultExtension="img",FileTypeChoices=[DiskType],ShowOverwritePrompt=false});if(f==null)return;
        string dest=f.TryGetLocalPath()??throw new IOException("Choose a local file.");editor.SaveNew(dest);path=dest;dirty=false;feedback.Text="Saved new image. Original remains unchanged.";
    }
    private async Task Boot(){_=Require();if(dirty||path==null)throw new InvalidOperationException("Save a new copy before booting the edited image.");if(await studio.BootManagedDisk(path,writable.IsChecked==true))feedback.Text="Mounted; press Run in Studio to boot.";}
}

public partial class MainWindow
{
    private DiskManagerWindow? diskManager;
    private void OpenDiskManager()
    {
        Stop();if(diskManager!=null){diskManager.Activate();return;}
        var w=new DiskManagerWindow(this);diskManager=w;w.Closed+=(_,_)=>diskManager=null;w.Show(this);
    }
    internal bool DiskIsWritableMounted(string path)
    {
        lock(machine.Gate){var s=machine.Computer?.Storage.Inspect();return s is {Writable:true}&&string.Equals(s.Value.Image,Path.GetFullPath(path),OperatingSystem.IsWindows()?StringComparison.OrdinalIgnoreCase:StringComparison.Ordinal);}
    }
    internal async Task<bool> BootManagedDisk(string path,bool writable)
    {
        Stop();if(!await CanReplace())return false;
        BuildTarget.SelectedIndex=0;
        OpenSource("boot-rom.asm",File.ReadAllText(Path.Combine(AppContext.BaseDirectory,"examples","boot-rom.asm")));
        if(!machine.IsComputer)MachineProfile.SelectedIndex=1;
        var storage=machine.Computer?.Storage??throw new InvalidOperationException("Computer profile unavailable.");
        lock(machine.Gate){if(storage.Busy)throw new InvalidOperationException("Storage busy; eject or wait before mounting.");if(storage.Inspect().Image==Path.GetFullPath(path))storage.Eject();storage.Mount(path,writable);}
        ResetCpu();OpenBootDemo();return true;
    }
}
