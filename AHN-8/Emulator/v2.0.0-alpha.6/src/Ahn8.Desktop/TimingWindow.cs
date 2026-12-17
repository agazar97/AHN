using Avalonia;
using Avalonia.Controls;
using Avalonia.Layout;
using Avalonia.Media;
using System.Text;

namespace Ahn8.Studio;

internal sealed class TimingWindow : Window
{
    private readonly Machine machine;
    private readonly Func<string> performance;
    private readonly SelectableTextBlock info=new(){Name="TimingInfo",FontFamily=new("avares://Ahn8.Studio/Assets#DejaVu Sans Mono"),FontSize=13,LineHeight=21};
    private readonly TextBlock pace=new(){Name="TimingPerformance",TextWrapping=TextWrapping.Wrap};
    public bool ContinueHalt {get;private set;}
    internal TimingWindow(Machine machine,Func<string> performance,Action toggle,Action step,Action reset)
    {
        this.machine=machine;this.performance=performance;
        Title="AHN-8 · Timers and interrupt controller";Width=910;Height=520;MinWidth=740;MinHeight=420;
        WindowStartupLocation=WindowStartupLocation.CenterOwner;
        var root=new StackPanel{Spacing=13,Margin=new Thickness(16)};
        var bar=new WrapPanel();
        void Button(string caption,Action action){var b=new Button{Content=caption,Margin=new Thickness(0,0,8,4)};b.Click+=(_,_)=>action();bar.Children.Add(b);}
        Button("Run / Pause",toggle);Button("Step",step);Button("Reset",reset);
        var halt=new CheckBox{Content="Continue devices during HALT",Name="TimingContinueHalt"};halt.IsCheckedChanged+=(_,_)=>ContinueHalt=halt.IsChecked==true;bar.Children.Add(halt);
        root.Children.Add(new TextBlock{Text="TIMERS / PIC",FontSize=22,FontWeight=FontWeight.Bold});
        root.Children.Add(bar);
        root.Children.Add(pace);
        root.Children.Add(new Border{Padding=new Thickness(12),Background=Brush.Parse("#151C26"),BorderThickness=new Thickness(1),BorderBrush=Brush.Parse("#354457"),CornerRadius=new CornerRadius(8),Child=info});
        root.Children.Add(new TextBlock{Text="Read-only live state. Interrupts are acknowledged at their source. All clocks stop on debugger Pause.",TextWrapping=TextWrapping.Wrap,Foreground=Brush.Parse("#99ACC4")});
        Content=new ScrollViewer{Content=root};Refresh();
    }
    internal void Refresh()
    {
        uint millis;ushort raw,mask,active;byte priority;bool asserting;
        TimerState[] timers=new TimerState[4];
        lock(machine.Gate)
        {
            if(machine.Computer is not { } c)return;
            millis=c.Timers.Millis;raw=c.Pic.Raw;mask=c.Pic.Mask;active=c.Pic.Active;priority=c.Pic.Priority;asserting=c.Pic.Irq;
            for(int i=0;i<4;i++)timers[i]=c.Timers.Inspect(i);
        }
        var sb=new StringBuilder($"UPTIME     {millis:N0} ms  ·  1 MHz timer reference\n\n");
        sb.AppendLine("TIMER   RUN MODE  IRQ  EXPIRED COUNT  STAGED COMMIT PRESC PHASE");
        for(int i=0;i<4;i++){var t=timers[i];sb.AppendLine($"T{i}      {(t.Running?"YES":" no")} {((t.Control&2)!=0?"PER ":"ONCE")}  {((t.Control&4)!=0?" ON":"OFF")}  {(t.Expired?" YES":"  no")}    {t.Count:X4}   {t.StagedReload:X4}   {t.CommittedReload:X4}   {t.ActivePrescaler,5} {t.Phase,5}");}
        sb.AppendLine($"\nPIC RAW={raw:X4}  MASK={mask:X4}  ACTIVE={active:X4}  PRIORITY={priority:X2}  CPU IRQ={(asserting?"ASSERTED":"idle")}");
        sb.AppendLine("SOURCE     0 VDP     1 T0      2 T1      3 T2      4 T3      5 INPUT    6 STORAGE 7 future");
        sb.Append("ACTIVE     ");for(int i=0;i<7;i++)sb.Append((active&(1<<i))!=0?"YES       ":" --       ");
        info.Text=sb.ToString();pace.Text=performance();
    }
}

public partial class MainWindow
{
    private TimingWindow? timingWindow;
    private void OpenTimingWindow()
    {
        if(!machine.IsComputer)return;
        if(timingWindow!=null){timingWindow.Activate();return;}
        var w=new TimingWindow(machine,()=>PerformanceSummary,()=>ToggleRun(),()=>Single(),()=>ResetCpu());
        timingWindow=w;w.Closed+=(_,_)=>{timingWindow=null;if(S.Mode==CpuMode.Halt&&!KeepHaltRunning)Stop();};w.Show(this);
    }
}
