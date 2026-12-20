using Avalonia;
using Avalonia.Controls;
using Avalonia.Layout;
using Avalonia.Media;
using Avalonia.Media.Imaging;
using Avalonia.Platform;
using System.Globalization;
using System.Runtime.InteropServices;
using System.Text;

namespace Ahn8.Studio;

// Nonmodal display and inspection window. Updates only from emulator UI
// refreshes, never by advancing guest time or reading a side-effecting port.
internal sealed class VideoWindow : Window
{
    private readonly Func<Computer?> get;
    private readonly Func<bool> running;
    private readonly object gate;
    private readonly byte[] vramCopy=new byte[65536];
    private readonly uint[] colorCopy=new uint[256];
    private readonly WriteableBitmap screen=new(new PixelSize(320,240),new Vector(96,96),PixelFormat.Bgra8888,AlphaFormat.Opaque);
    private readonly WriteableBitmap atlas=new(new PixelSize(256,128),new Vector(96,96),PixelFormat.Bgra8888,AlphaFormat.Opaque);
    private readonly WriteableBitmap swatches=new(new PixelSize(16,16),new Vector(96,96),PixelFormat.Bgra8888,AlphaFormat.Opaque);
    private readonly int[] pixels=new int[320*240],tilePixels=new int[256*128],palettePixels=new int[256];
    private readonly TextBlock info=new(){Name="VideoInfo",FontFamily=new("avares://Ahn8.Studio/Assets#DejaVu Sans Mono"),FontSize=12};
    private readonly SelectableTextBlock dump=new(){Name="VideoDump",FontFamily=new("avares://Ahn8.Studio/Assets#DejaVu Sans Mono"),FontSize=12,LineHeight=19};
    private readonly TextBox address=new(){Text="9600",Width=80,Name="VramAddress"};
    private readonly ComboBox bank=new(){Width=76,Name="PatternPalette",ItemsSource=Enumerable.Range(0,16).Select(n=>n.ToString("X")).ToArray(),SelectedIndex=0};
    private readonly TabControl tabs=new(){Name="VideoTabs"};
    private readonly TextBlock status=new(){Name="VideoStatus"};
    private readonly Image display,patterns,paletteImage;
    private VideoDevice? previous;
    private ulong lastRevision=ulong.MaxValue;
    private readonly CheckBox capture=new(){Name="VideoCapture",Content="Capture guest keys"};
    internal void EnableGuestCapture()=>capture.IsChecked=true;
    public bool ContinueHalt {get;private set;}
    public VideoWindow(Func<Computer?> get,Func<bool> running,object gate,Action toggle,Action step,Action reset,HostInput host)
    {
        this.get=get;this.running=running;this.gate=gate;
        Title="AHN-8 · Video processor";Width=1110;Height=690;MinWidth=860;MinHeight=570;
        WindowStartupLocation=WindowStartupLocation.CenterOwner;
        display=ImageFor(screen,"VideoScreen");display.HorizontalAlignment=HorizontalAlignment.Stretch;display.VerticalAlignment=VerticalAlignment.Stretch;patterns=ImageFor(atlas,"PatternAtlas");paletteImage=ImageFor(swatches,"VideoPalette");
        var root=new Grid{RowDefinitions=new RowDefinitions("Auto,*,Auto"),Margin=new Thickness(14),RowSpacing=10};
        var toolbar=new StackPanel{Orientation=Orientation.Horizontal,Spacing=8};
        var run=new Button{Content="Run / Pause",Name="VideoRun"};run.Click+=(_,_)=>toggle();
        var single=new Button{Content="Step",Name="VideoStep"};single.Click+=(_,_)=>step();
        var rst=new Button{Content="Reset"};rst.Click+=(_,_)=>reset();
        var halt=new CheckBox{Content="Continue devices during HALT",Name="VideoContinueHalt"};
        halt.IsCheckedChanged+=(_,_)=>ContinueHalt=halt.IsChecked==true;
        toolbar.Children.Add(new TextBlock{Text="AHN-VDP",FontSize=20,FontWeight=FontWeight.Bold,VerticalAlignment=VerticalAlignment.Center,Margin=new Thickness(0,0,9,0)});
        toolbar.Children.Add(run);toolbar.Children.Add(single);toolbar.Children.Add(rst);toolbar.Children.Add(halt);toolbar.Children.Add(capture);host.Attach(this,capture);
        root.Children.Add(toolbar);
        var body=new Grid{ColumnDefinitions=new ColumnDefinitions("*,350"),ColumnSpacing=12};
        Grid.SetRow(body,1);root.Children.Add(body);
        var monitor=new Grid{RowDefinitions=new RowDefinitions("Auto,*,Auto"),RowSpacing=8};
        var displayBar=new StackPanel{Orientation=Orientation.Horizontal,Spacing=8};
        displayBar.Children.Add(new TextBlock{Text="DISPLAY / 320 × 240 native",Foreground=Brush.Parse("#9BABBD"),FontSize=12,VerticalAlignment=VerticalAlignment.Center});
        monitor.Children.Add(displayBar);
        // The native bitmap remains 320 x 240. Uniform stretch fits the finite
        // grid cell without cropping, fixed sizing or a scrollable viewport.
        var bezel=new Border{Name="VideoBezel",Background=Brush.Parse("#070A0E"),BorderBrush=Brush.Parse("#354457"),BorderThickness=new Thickness(1),CornerRadius=new CornerRadius(8),Padding=new Thickness(8),Child=display,ClipToBounds=true};
        Grid.SetRow(bezel,1);monitor.Children.Add(bezel);
        status.Foreground=Brush.Parse("#99ACC4");Grid.SetRow(status,2);monitor.Children.Add(status);
        body.Children.Add(monitor);
        var side=new Grid{RowDefinitions=new RowDefinitions("Auto,*"),RowSpacing=8};
        Grid.SetColumn(side,1);body.Children.Add(side);
        var statePanel=new Border{Background=Brush.Parse("#151C26"),BorderBrush=Brush.Parse("#2B3543"),BorderThickness=new Thickness(1),CornerRadius=new CornerRadius(7),Padding=new Thickness(11),Child=info};
        side.Children.Add(statePanel);
        var vram=new Grid{RowDefinitions=new RowDefinitions("Auto,*"),RowSpacing=5};
        var addrbar=new StackPanel{Orientation=Orientation.Horizontal,Spacing=6};
        addrbar.Children.Add(address);
        var go=new Button{Content="Go"};go.Click+=(_,_)=>Refresh();
        var prev=new Button{Content="−"};prev.Click+=(_,_)=>MoveAddress(-128);
        var next=new Button{Content="+"};next.Click+=(_,_)=>MoveAddress(128);
        addrbar.Children.Add(prev);addrbar.Children.Add(next);addrbar.Children.Add(go);vram.Children.Add(addrbar);
        var scroll=new ScrollViewer{Content=dump,HorizontalScrollBarVisibility=Avalonia.Controls.Primitives.ScrollBarVisibility.Auto};Grid.SetRow(scroll,1);vram.Children.Add(scroll);
        var tilePanel=new StackPanel{Spacing=8};
        var picker=new StackPanel{Orientation=Orientation.Horizontal,Spacing=8};picker.Children.Add(new TextBlock{Text="Palette bank",VerticalAlignment=VerticalAlignment.Center});picker.Children.Add(bank);
        tilePanel.Children.Add(picker);patterns.Height=150;tilePanel.Children.Add(patterns);
        tilePanel.Children.Add(new TextBlock{Text="256 palette colors",Foreground=Brush.Parse("#99ACC4")});
        paletteImage.Height=128;tilePanel.Children.Add(paletteImage);
        var spriteDump=new SelectableTextBlock{FontFamily=info.FontFamily,FontSize=12,LineHeight=19,Name="SpriteDump"};
        tabs.ItemsSource=new TabItem[]{new(){Header="VRAM",Content=vram},new(){Header="Patterns",Content=new ScrollViewer{Content=tilePanel}},new(){Header="Sprites",Content=new ScrollViewer{Content=spriteDump,HorizontalScrollBarVisibility=Avalonia.Controls.Primitives.ScrollBarVisibility.Auto}}};
        Sprites=spriteDump;
        Grid.SetRow(tabs,1);side.Children.Add(tabs);
        var note=new TextBlock{Text="Completed frame · nearest-neighbor pixels · read-only inspection",Foreground=Brush.Parse("#758AA1"),FontSize=12};Grid.SetRow(note,2);root.Children.Add(note);
        Content=root;
        bank.SelectionChanged+=(_,_)=>Refresh();
        tabs.SelectionChanged+=(_,_)=>Refresh();
        address.KeyDown+=(_,e)=>{if(e.Key==Avalonia.Input.Key.Enter)Refresh();};
        Closed+=(_,_)=>{screen.Dispose();atlas.Dispose();swatches.Dispose();};
        Refresh();
    }
    private SelectableTextBlock Sprites {get;}
    private static Image ImageFor(WriteableBitmap bitmap,string name)
    {
        var image=new Image{Source=bitmap,Stretch=Stretch.Uniform,Name=name};
        RenderOptions.SetBitmapInterpolationMode(image,BitmapInterpolationMode.None);
        return image;
    }
    private static void Copy(WriteableBitmap bitmap,int[] data,int width,int height)
    {
        using var locked=bitmap.Lock();
        for(int y=0;y<height;y++)Marshal.Copy(data,y*width,locked.Address+y*locked.RowBytes,width);
    }
    private void MoveAddress(int delta)
    {
        if(ushort.TryParse(address.Text,NumberStyles.HexNumber,CultureInfo.InvariantCulture,out ushort a))
            address.Text=unchecked((ushort)(a+delta)).ToString("X4");
        Refresh();
    }
    private int Pattern(int tile,int row,int x){int value=vramCopy[VideoDevice.PatternBase+tile*32+row*4+(x>>1)];return (x&1)==0?value>>4:value&15;}
    public void RefreshDisplay()
    {
        bool changed=false;
        lock(gate)
        {
            if(get() is not { } c)return;
            var v=c.Video;
            if(!ReferenceEquals(previous,v)||lastRevision!=v.Revision)
            {
                MemoryMarshal.Cast<uint,int>(v.Frame).CopyTo(pixels);
                previous=v;lastRevision=v.Revision;changed=true;
            }
        }
        if(changed){Copy(screen,pixels,320,240);display.InvalidateVisual();}
    }
    public void Refresh()
    {
        RefreshDisplay();
        string infoText,statusText;
        lock(gate)
        {
            if(get() is not { } c)return;
            var v=c.Video;
            byte p=v.Peek(2),mask=v.Peek(3);
            infoText=$"FRAME {v.Frames:N0}     LINE {v.Line:000} / 524\nDOT   {v.Dot:000}       LOGICAL {(v.VBlank?"--":v.Scanline.ToString("000"))}\nCTRL  {v.ShadowControl:X2} → {v.ActiveControl:X2}      {(v.ActiveControl%2==0?"OFF":(v.ActiveControl&2)!=0?"BITMAP":"TILE")}\nXY    {v.ActiveScrollX:000},{v.ActiveScrollY:000}   PAL {v.ActiveBitmapPalette:X}\nVRAM  {v.Peek(5):X2}{v.Peek(4):X2}  INC {v.Peek(7)}\nPAL   {v.Peek(0x11):X2}{v.Peek(0x10):X2}\nIRQ   {p:X2} / {mask:X2}      {(v.Irq?"ASSERTED":"idle")}\nVBL   {(v.VBlank?"YES":"no")} · SPRITES {v.SelectedSprites}";
            statusText=$"{(running()?"Running":"Paused")}  /  {v.Frames:N0} frames  /  59.94 Hz nominal  /  {c.Cycles:N0} cycles*";
            v.Vram.CopyTo(vramCopy);v.Colors.CopyTo(colorCopy);
        }
        info.Text=infoText;status.Text=statusText;
        if(tabs.SelectedIndex<=0)
        {
            var sb=new StringBuilder("ADDR  00 01 02 03 04 05 06 07\n");
            if(ushort.TryParse(address.Text,NumberStyles.HexNumber,CultureInfo.InvariantCulture,out ushort a))
            {
                for(int r=0;r<16;r++)
                {
                    ushort n=unchecked((ushort)(a+r*8));sb.Append($"{n:X4}  ");
                    for(int i=0;i<8;i++)sb.Append($"{vramCopy[unchecked((ushort)(n+i))]:X2} ");
                    sb.AppendLine();
                }
            }
            else sb.Append("Enter offset 0000..FFFF");
            dump.Text=sb.ToString();
        }
        else if(tabs.SelectedIndex==1)
        {
            int b=Math.Max(0,bank.SelectedIndex);
            for(int t=0;t<512;t++)for(int y=0;y<8;y++)for(int x=0;x<8;x++)
                tilePixels[((t/32)*8+y)*256+(t%32)*8+x]=unchecked((int)colorCopy[b*16+Pattern(t,y,x)]);
            MemoryMarshal.Cast<uint,int>(colorCopy.AsSpan()).CopyTo(palettePixels);
            Copy(atlas,tilePixels,256,128);Copy(swatches,palettePixels,16,16);
            patterns.InvalidateVisual();paletteImage.InvalidateVisual();
        }
        else
        {
            var sb=new StringBuilder("ID    X     Y   ATTR CTRL\n");
            for(int i=0;i<64;i++)
            {
                var s=vramCopy.AsSpan(VideoDevice.SpriteBase+i*8,8);
                short x=unchecked((short)(s[0]|s[1]<<8)),y=unchecked((short)(s[2]|s[3]<<8));
                sb.AppendLine($"{i:X2} {x,5} {y,5}  {s[5]:X2}{s[4]:X2}  {s[6]:X2}{((s[6]&1)!=0?" ON":"")}");
            }
            Sprites.Text=sb.ToString();
        }
    }
}

public partial class MainWindow
{
    private VideoWindow? videoWindow;
    private bool KeepHaltRunning=>machine.IsComputer&&(videoWindow?.ContinueHalt==true||audioWindow?.ContinueHalt==true||timingWindow?.ContinueHalt==true||monitorWindow?.ContinueHalt==true);
    private void OpenVideoWindow()
    {
        if(!machine.IsComputer)return;
        if(videoWindow!=null){videoWindow.Activate();return;}
        var w=new VideoWindow(()=>machine.Computer,()=>Running,machine.Gate,()=>ToggleRun(),()=>Single(),()=>ResetCpu(),Host);
        videoWindow=w;w.Closed+=(_,_)=>{videoWindow=null;if(S.Mode==CpuMode.Halt&&!KeepHaltRunning)Stop();};w.Show(this);
    }
}
