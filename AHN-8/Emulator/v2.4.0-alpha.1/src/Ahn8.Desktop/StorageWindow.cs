using Avalonia;
using Avalonia.Controls;
using Avalonia.Layout;
using Avalonia.Media;
using Avalonia.Platform.Storage;
using System.Text;
using System.Globalization;

namespace Ahn8.Studio;

internal sealed class StorageWindow : Window
{
    private readonly Machine machine;
    private readonly SelectableTextBlock info=new(){Name="StorageInfo",FontFamily=new("avares://Ahn8.Studio/Assets#DejaVu Sans Mono"),FontSize=13,TextWrapping=TextWrapping.Wrap};
    private readonly SelectableTextBlock hex=new(){Name="StorageBuffer",FontFamily=new("avares://Ahn8.Studio/Assets#DejaVu Sans Mono"),FontSize=12,LineHeight=18};
    private readonly TextBlock feedback=new(){TextWrapping=TextWrapping.Wrap};
    private readonly CheckBox writable=new(){Name="StorageWritable",Content="Mount writable (guest may change image)",IsChecked=false};
    private readonly TextBox size=new(){Name="StorageSize",Text="16",Width=75};
    private readonly TextBox init=new(){Name="StorageInitLatency",Text="10000",Width=78};
    private readonly TextBox read=new(){Name="StorageReadLatency",Text="1000",Width=78};
    private readonly TextBox write=new(){Name="StorageWriteLatency",Text="5000",Width=78};
    private static readonly FilePickerFileType DiskType=new("Raw disk image"){Patterns=["*.img","*.bin","*.sd"]};
    internal StorageWindow(Machine machine,Action toggle,Action step,Action reset)
    {
        this.machine=machine;
        Title="AHN-8 · SD storage";Width=900;Height=830;MinWidth=640;MinHeight=450;
        WindowStartupLocation=WindowStartupLocation.CenterOwner;
        var root=new StackPanel{Spacing=10,Margin=new Thickness(16)};
        root.Children.Add(new TextBlock{Text="SD STORAGE",FontSize=22,FontWeight=FontWeight.Bold});
        var run=new WrapPanel();
        void Button(Panel parent,string caption,Action action,string? name=null)
        {var b=new Button{Content=caption,Name=name,Margin=new Thickness(0,0,8,4)};b.Click+=(_,_)=>action();parent.Children.Add(b);}
        void AsyncButton(Panel parent,string caption,Func<Task> action,string name)
        {var b=new Button{Content=caption,Name=name,Margin=new Thickness(0,0,8,4)};b.Click+=async(_,_)=>{b.IsEnabled=false;try{await action();}finally{b.IsEnabled=true;}};parent.Children.Add(b);}
        Button(run,"Run / Pause",toggle);Button(run,"Step",step);Button(run,"Reset",reset);
        root.Children.Add(run);
        var media=new WrapPanel();
        AsyncButton(media,"Mount image…",Mount,"StorageMount");
        Button(media,"Eject",()=>Change(d=>d.Eject(),"Image ejected."),"StorageEject");
        media.Children.Add(writable);root.Children.Add(media);
        var create=new WrapPanel{Children={new TextBlock{Text="New image (MiB)",VerticalAlignment=VerticalAlignment.Center,Margin=new Thickness(0,0,7,0)},size}};
        AsyncButton(create,"Create and mount…",Create,"StorageCreate");
        AsyncButton(create,"Copy shell disk…",CopyShell,"StorageCopyShell");root.Children.Add(create);
        root.Children.Add(new TextBlock{Text="Images are mounted read-only unless you explicitly select writable. Creating an image never overwrites an existing file. Guest writes are confined to the mounted image.",TextWrapping=TextWrapping.Wrap,Foreground=Brush.Parse("#99ACC4")});
        root.Children.Add(feedback);
        root.Children.Add(new Border{Padding=new Thickness(12),Background=Brush.Parse("#151C26"),BorderThickness=new Thickness(1),BorderBrush=Brush.Parse("#354457"),CornerRadius=new CornerRadius(8),Child=info});
        var latency=new WrapPanel();
        void Field(string label,TextBox field){latency.Children.Add(new TextBlock{Text=label,VerticalAlignment=VerticalAlignment.Center,Margin=new Thickness(6,0,4,0)});latency.Children.Add(field);}
        Field("INIT µs",init);Field("READ µs",read);Field("WRITE µs",write);
        Button(latency,"Apply",()=>Change(d=>d.ConfigureLatency(Positive(init),Positive(read),Positive(write)),"Virtual latency updated."),"StorageLatency");
        Button(latency,"Next timeout",()=>Change(d=>d.InjectNextError(StorageError.Timeout),"Next valid command will time out."),"StorageTimeout");
        Button(latency,"Next I/O error",()=>Change(d=>d.InjectNextError(StorageError.Io),"Next valid command will fail."),"StorageIoError");
        Button(latency,"Clear injection",()=>Change(d=>d.InjectNextError(StorageError.None),"Injection cleared."));
        root.Children.Add(latency);
        root.Children.Add(new TextBlock{Text="SECTOR BUFFER  ·  F600–F7FF  ·  read-only inspector",FontWeight=FontWeight.SemiBold});
        root.Children.Add(new Border{Padding=new Thickness(10),BorderBrush=Brush.Parse("#354457"),BorderThickness=new Thickness(1),CornerRadius=new CornerRadius(8),Child=new ScrollViewer{HorizontalScrollBarVisibility=Avalonia.Controls.Primitives.ScrollBarVisibility.Auto,Content=hex}});
        root.Children.Add(new TextBlock{Text="During BUSY the guest reads FF and writes are ignored. Inspector shows the actual buffer without guest side effects. Pause freezes virtual completion.",TextWrapping=TextWrapping.Wrap,Foreground=Brush.Parse("#99ACC4")});
        Content=new ScrollViewer{Content=root};Refresh();
    }
    private static uint Positive(TextBox box)=>uint.TryParse(box.Text,NumberStyles.None,CultureInfo.InvariantCulture,out uint value)&&value>0?value:throw new ArgumentException("Enter a positive decimal integer.");
    private void Change(Action<StorageDevice> action,string success)
    {
        try
        {
            lock(machine.Gate){var d=machine.Computer?.Storage??throw new InvalidOperationException("Computer profile is not active.");action(d);}
            feedback.Text=success;
        }
        catch(Exception ex) when(ex is IOException or UnauthorizedAccessException or ArgumentException or InvalidOperationException){feedback.Text=ex.Message;}
        Refresh();
    }
    private async Task Mount()
    {
        try
        {
            var files=await StorageProvider.OpenFilePickerAsync(new(){Title="Mount raw sector image",AllowMultiple=false,FileTypeFilter=[DiskType,FilePickerFileTypes.All]});
            if(files.Count==0)return;
            using var f=files[0];string path=f.TryGetLocalPath()??throw new IOException("Choose a local image file.");
            Change(d=>d.Mount(path,writable.IsChecked==true),"Mounted. Guest must send INIT before READ/WRITE.");
        }
        catch(Exception ex){feedback.Text=ex.Message;}
    }
    private async Task Create()
    {
        try
        {
            uint mib=Positive(size);if(mib>32768)throw new ArgumentException("Maximum 32768 MiB.");
            using var f=await StorageProvider.SaveFilePickerAsync(new(){Title="Create a new blank disk image (never overwrite)",SuggestedFileName="ahn8-disk.img",DefaultExtension="img",FileTypeChoices=[DiskType],ShowOverwritePrompt=false});
            if(f==null)return;
            string path=f.TryGetLocalPath()??throw new IOException("Choose a local image path.");
            Change(d=>{if(d.Busy)throw new InvalidOperationException("Wait for the current command to finish.");StorageDevice.CreateImage(path,mib*2048);d.Mount(path,writable.IsChecked==true);},"Blank image created and mounted. Guest must send INIT.");
        }
        catch(Exception ex){feedback.Text=ex.Message;}
    }
    internal static void CreateShellDiskCopy(string path)
    {
        string template=Path.Combine(AppContext.BaseDirectory,"examples","ahn8-shell-demo.img");
        using var source=new FileStream(template,FileMode.Open,FileAccess.Read,FileShare.Read);
        using var target=new FileStream(path,FileMode.CreateNew,FileAccess.Write);
        source.CopyTo(target);target.Flush(true);
    }
    private async Task CopyShell()
    {
        try
        {
            using var f=await StorageProvider.SaveFilePickerAsync(new(){Title="Save a new shell disk copy (never overwrite)",SuggestedFileName="my-shell.img",DefaultExtension="img",FileTypeChoices=[DiskType],ShowOverwritePrompt=false});
            if(f==null)return;
            string path=f.TryGetLocalPath()??throw new IOException("Choose a local image path.");
            Change(d=>{if(d.Busy)throw new InvalidOperationException("Wait for the current command to finish.");CreateShellDiskCopy(path);d.Mount(path,writable.IsChecked==true);},"Shell disk copied and mounted. Reset the boot ROM to start the shell.");
        }
        catch(Exception ex){feedback.Text=ex.Message;}
    }
    internal void Refresh()
    {
        StorageState s;byte[] data;bool irq;
        lock(machine.Gate)
        {
            if(machine.Computer is not {} c)return;
            s=c.Storage.Inspect();data=c.Storage.InspectBuffer();irq=c.Storage.Irq;
        }
        var sb=new StringBuilder();
        sb.AppendLine(s.Image==null?"MEDIA  no image mounted":$"MEDIA  {s.Image}");
        sb.AppendLine($"MODE   {(s.Writable?"WRITABLE":"READ-ONLY")}    Physical sectors: {s.MediaSectors:N0}    Capacity: {s.Capacity:N0}");
        sb.AppendLine($"STATUS {s.Status:X2}  {((s.Status&1)!=0?"BUSY":"idle")}  {((s.Status&2)!=0?"READY":"not initialized")}  {((s.Status&4)!=0?"DONE":"")}  {((s.Status&8)!=0?"ERROR":"")}");
        sb.AppendLine($"CTRL   {s.Control:X2}  IRQ6={(irq?"asserted":"idle")}  guest write permission={((s.Control&2)!=0?"on":"off")}");
        sb.AppendLine($"LBA    {s.Lba:X8} ({s.Lba:N0})  active={s.ActiveLba:X8}  CMD={s.Command:X2}");
        sb.Append($"ERROR  {(byte)s.Error:X2} {s.Error}   remaining: {s.RemainingMicroseconds:N0} µs");
        info.Text=sb.ToString();
        sb.Clear();
        for(int i=0;i<data.Length;i+=16)
        {
            sb.Append($"{0xF600+i:X4}  ");
            for(int j=0;j<16;j++)sb.Append($"{data[i+j]:X2} ");
            sb.Append(" ");for(int j=0;j<16;j++){byte b=data[i+j];sb.Append(b>=32&&b<127?(char)b:'.');}sb.AppendLine();
        }
        string display=sb.ToString();if(hex.Text!=display)hex.Text=display;
    }
}

public partial class MainWindow
{
    private StorageWindow? storageWindow;
    private void OpenStorageWindow()
    {
        if(!machine.IsComputer)return;
        if(storageWindow!=null){storageWindow.Activate();return;}
        var w=new StorageWindow(machine,()=>ToggleRun(),()=>Single(),()=>ResetCpu());
        storageWindow=w;w.Closed+=(_,_)=>storageWindow=null;w.Show(this);
    }
}
