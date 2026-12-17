using Avalonia;
using Avalonia.Controls;
using Avalonia.Layout;
using Avalonia.Media;
using System.Text;

namespace Ahn8.Studio;

internal sealed class GpioWindow : Window
{
    private readonly Machine machine;
    private readonly CheckBox[] switches=new CheckBox[8];
    private readonly Border[] lamps=new Border[8];
    private readonly TextBlock[] modes=new TextBlock[8],levels=new TextBlock[8],edges=new TextBlock[8];
    private readonly SelectableTextBlock info=new(){Name="GpioInfo",FontFamily=new("avares://Ahn8.Studio/Assets#DejaVu Sans Mono"),FontSize=13,TextWrapping=TextWrapping.Wrap};
    private readonly IBrush high=Brush.Parse("#56E2B6"),low=Brush.Parse("#243346"),dim=Brush.Parse("#99ACC4"),amber=Brush.Parse("#FFBC79");
    private bool updating;
    internal GpioWindow(Machine machine,Action toggle,Action step,Action reset)
    {
        this.machine=machine;Title="AHN-8 · GPIO expansion";Width=930;Height=485;MinWidth=650;MinHeight=400;
        WindowStartupLocation=WindowStartupLocation.CenterOwner;
        var root=new StackPanel{Spacing=12,Margin=new Thickness(16)};
        root.Children.Add(new TextBlock{Text="GPIO / DIGITAL I/O",FontSize=22,FontWeight=FontWeight.Bold});
        var tools=new WrapPanel();
        void Button(string caption,Action action,string? name=null)
        {var b=new Button{Content=caption,Name=name,Margin=new Thickness(0,0,8,4)};b.Click+=(_,_)=>action();tools.Children.Add(b);}
        Button("Run / Pause",toggle);Button("Step",step);Button("Reset",reset);
        Button("Clear external inputs",()=>{lock(machine.Gate)machine.Computer?.Gpio.SetExternalLevels(0);Refresh();},"GpioClearInputs");
        root.Children.Add(tools);
        var pins=new WrapPanel();
        for(int i=0;i<8;i++)
        {
            int n=i;
            var col=new StackPanel{Spacing=7,HorizontalAlignment=HorizontalAlignment.Center};
            col.Children.Add(new TextBlock{Text=$"P{i}",FontSize=16,FontWeight=FontWeight.Bold,HorizontalAlignment=HorizontalAlignment.Center});
            modes[i]=new TextBlock{Name=$"GpioDirection{i}",Text="IN",Foreground=dim,HorizontalAlignment=HorizontalAlignment.Center};
            col.Children.Add(modes[i]);
            levels[i]=new TextBlock{Name=$"GpioLevel{i}",Text="0",Foreground=Brushes.White,FontSize=20,FontWeight=FontWeight.Bold,HorizontalAlignment=HorizontalAlignment.Center,VerticalAlignment=VerticalAlignment.Center};
            lamps[i]=new Border{Width=36,Height=36,CornerRadius=new CornerRadius(18),Background=low,HorizontalAlignment=HorizontalAlignment.Center,Child=levels[i]};
            col.Children.Add(lamps[i]);
            switches[i]=new CheckBox{Name=$"GpioExternal{i}",Content="High",IsChecked=false,HorizontalAlignment=HorizontalAlignment.Center};
            switches[i].IsCheckedChanged+=(_,_)=>{if(updating)return;lock(machine.Gate)machine.Computer?.Gpio.SetExternalPin(n,switches[n].IsChecked==true);Refresh();};
            col.Children.Add(switches[i]);
            edges[i]=new TextBlock{Text="—",HorizontalAlignment=HorizontalAlignment.Center,Foreground=dim};col.Children.Add(edges[i]);
            pins.Children.Add(new Border{Width=101,Padding=new Thickness(8),Margin=new Thickness(0,0,8,6),Background=Brush.Parse("#151C26"),BorderBrush=Brush.Parse("#354457"),BorderThickness=new Thickness(1),CornerRadius=new CornerRadius(8),Child=col});
        }
        root.Children.Add(pins);
        root.Children.Add(new Border{Padding=new Thickness(12),Background=Brush.Parse("#151C26"),BorderThickness=new Thickness(1),BorderBrush=Brush.Parse("#354457"),CornerRadius=new CornerRadius(8),Child=info});
        root.Children.Add(new TextBlock{Text="High switches set the external input reports; lamps show synchronized pin levels (or output latch when driven). Direction and edge masks are set by guest firmware. The first sample after a direction change suppresses edges. Pause freezes sampling.",TextWrapping=TextWrapping.Wrap,Foreground=dim});
        Content=new ScrollViewer{Content=root};Refresh();
    }
    internal void Refresh()
    {
        GpioState g;ushort raw,active;
        lock(machine.Gate)
        {
            if(machine.Computer is not {} c)return;g=c.Gpio.Inspect();raw=c.Pic.Raw;active=c.Pic.Active;
        }
        updating=true;
        try
        {
            for(int i=0;i<8;i++)
            {
                int bit=1<<i;bool output=(g.Direction&bit)!=0,isHigh=(g.Input&bit)!=0;
                modes[i].Text=output?"OUT":"IN · Hi-Z";modes[i].Foreground=output?high:dim;
                levels[i].Text=isHigh?"1":"0";levels[i].Foreground=isHigh?Brushes.Black:Brushes.White;lamps[i].Background=isHigh?high:low;
                switches[i].IsEnabled=!output;switches[i].IsChecked=(g.External&bit)!=0;
                edges[i].Text=(g.Pending&bit)!=0?"PENDING":output?"driven":((g.Rising&bit)!=0?"↑":"")+((g.Falling&bit)!=0?"↓":"");
                if(edges[i].Text=="")edges[i].Text="—";
                edges[i].Foreground=(g.Pending&bit)!=0?amber:dim;
            }
        }
        finally{updating=false;}
        var sb=new StringBuilder();
        sb.AppendLine($"F800 IN={g.Input:X2}  F801 OUT={g.Output:X2}  F802 DIR={g.Direction:X2}  EXT={g.External:X2}  SAMPLED={g.Sampled:X2}");
        sb.AppendLine($"F803 RISE={g.Rising:X2}  F804 FALL={g.Falling:X2}  F805 PENDING={g.Pending:X2}  F806 MASK={g.InterruptMask:X2}");
        sb.Append($"IRQ7={(g.Irq?"ASSERTED":"idle")}  PIC RAW={raw:X4}  ACTIVE={active:X4}  FIRST-SAMPLE SUPPRESSION={g.Suppression:X2}");
        string display=sb.ToString();if(info.Text!=display)info.Text=display;
    }
}
public partial class MainWindow
{
    private GpioWindow? gpioWindow;
    private void OpenGpioWindow()
    {
        if(!machine.IsComputer)return;
        if(gpioWindow!=null){gpioWindow.Activate();return;}
        var w=new GpioWindow(machine,()=>ToggleRun(),()=>Single(),()=>ResetCpu());
        gpioWindow=w;w.Closed+=(_,_)=>gpioWindow=null;w.Show(this);
    }
}
