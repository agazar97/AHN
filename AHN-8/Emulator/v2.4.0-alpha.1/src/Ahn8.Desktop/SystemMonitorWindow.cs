using Avalonia;
using Avalonia.Controls;
using Avalonia.Layout;
using Avalonia.Media;
using System.Text;

namespace Ahn8.Studio;

// Snapshot and format the entire system under the worker gate; update UI after
// releasing the lock. All device reads use Inspect/Peek (no FIFO or port side effects).
internal sealed class SystemMonitorWindow : Window
{
    private readonly Machine machine;
    private readonly Func<string> performance;
    private readonly TextBlock perf=new(){Name="MonitorPerformance",Foreground=Brush.Parse("#99ACC4")};
    private readonly SelectableTextBlock cpu=Info("MonitorCpu"),memory=Info("MonitorMemory"),interrupts=Info("MonitorPic"),video=Info("MonitorVideo"),audio=Info("MonitorAudio"),input=Info("MonitorInput"),storage=Info("MonitorStorage"),gpio=Info("MonitorGpio");
    private readonly ComboBox banks=new(){Name="MonitorBankProfile",ItemsSource=new[]{"512 KiB · 128 banks","1 MiB · 256 banks"},Width=190};
    private readonly CheckBox confirm=new(){Name="MonitorConfirmColdBoot",Content="I understand this clears RAM/VRAM and ejects the disk"};
    private readonly Button apply=new(){Name="MonitorApply",Content="Apply and cold boot",IsEnabled=false};
    private readonly TextBlock feedback=new(){TextWrapping=TextWrapping.Wrap,Foreground=Brush.Parse("#99ACC4")};
    public bool ContinueHalt {get;private set;}
    private static SelectableTextBlock Info(string name)=>new(){Name=name,FontFamily=new("avares://Ahn8.Studio/Assets#DejaVu Sans Mono"),FontSize=12,LineHeight=18,TextWrapping=TextWrapping.Wrap};
    internal SystemMonitorWindow(Machine machine,Func<string> performance,Action toggle,Action step,Action reset,
        Action<int> configure,Action openVideo,Action openAudio,Action openTiming,Action openInput,Action openStorage,Action openGpio)
    {
        this.machine=machine;this.performance=performance;
        Title="AHN-8 · System monitor";Width=1040;Height=940;MinWidth=680;MinHeight=500;
        WindowStartupLocation=WindowStartupLocation.CenterOwner;
        var root=new StackPanel{Margin=new Thickness(16),Spacing=12};
        root.Children.Add(new TextBlock{Text="SYSTEM MONITOR",FontSize=22,FontWeight=FontWeight.Bold});
        var toolbar=new WrapPanel();
        void B(Panel panel,string title,Action action,string? name=null){var b=new Button{Content=title,Name=name,Margin=new Thickness(0,0,8,4)};b.Click+=(_,_)=>action();panel.Children.Add(b);}
        B(toolbar,"Run / Pause",toggle);B(toolbar,"Step",step);B(toolbar,"Warm reset",reset);
        var cont=new CheckBox{Name="MonitorContinueHalt",Content="Continue devices during terminal HALT"};
        cont.IsCheckedChanged+=(_,_)=>ContinueHalt=cont.IsChecked==true;toolbar.Children.Add(cont);
        root.Children.Add(toolbar);root.Children.Add(perf);
        var config=new StackPanel{Spacing=6};
        config.Children.Add(new TextBlock{Text="Expansion memory",FontWeight=FontWeight.SemiBold});
        banks.SelectedIndex=machine.BankCount==256?1:0;
        var cfg=new WrapPanel{Children={banks,apply}};apply.Margin=new Thickness(8,0,0,0);
        config.Children.Add(cfg);config.Children.Add(confirm);config.Children.Add(feedback);
        void Enable(){apply.IsEnabled=confirm.IsChecked==true&&machine.IsComputer&&banks.SelectedIndex>=0&&machine.BankCount!=(banks.SelectedIndex==1?256:128);}
        banks.SelectionChanged+=(_,_)=>Enable();confirm.IsCheckedChanged+=(_,_)=>Enable();
        apply.Click+=(_,_)=>{
            if(!apply.IsEnabled)return;
            try{configure(banks.SelectedIndex==1?256:128);confirm.IsChecked=false;feedback.Text="Cold boot complete. The loaded ROM and source/breakpoints are preserved.";}
            catch(Exception ex) when(ex is ArgumentException or InvalidOperationException){feedback.Text=ex.Message;}
            Enable();Refresh();
        };
        root.Children.Add(new Border{Padding=new Thickness(10),Background=Brush.Parse("#151C26"),CornerRadius=new CornerRadius(8),Child=config});
        var grid=new Grid{ColumnDefinitions=new ColumnDefinitions("*,*"),RowDefinitions=new RowDefinitions("Auto,Auto,Auto,Auto")};
        void Card(int row,int column,string name,SelectableTextBlock value,Action? open=null,string? id=null)
        {
            var header=new Grid{ColumnDefinitions=new ColumnDefinitions("*,Auto")};
            header.Children.Add(new TextBlock{Text=name,FontWeight=FontWeight.Bold,FontSize=14,VerticalAlignment=VerticalAlignment.Center});
            if(open!=null){var b=new Button{Name=id,Content="Inspect",FontSize=12};b.Click+=(_,_)=>open();Grid.SetColumn(b,1);header.Children.Add(b);}
            var stack=new StackPanel{Spacing=8,Children={header,value}};
            var panel=new Border{Margin=new Thickness(0,0,8,8),Padding=new Thickness(12),CornerRadius=new CornerRadius(8),BorderThickness=new Thickness(1),BorderBrush=Brush.Parse("#354457"),Background=Brush.Parse("#151C26"),Child=stack};
            Grid.SetRow(panel,row);Grid.SetColumn(panel,column);grid.Children.Add(panel);
        }
        Card(0,0,"CPU / execution",cpu);Card(0,1,"Memory map",memory);
        Card(1,0,"Interrupt controller",interrupts,openTiming,"MonitorOpenTiming");Card(1,1,"Video display",video,openVideo,"MonitorOpenVideo");
        Card(2,0,"FM audio",audio,openAudio,"MonitorOpenAudio");Card(2,1,"Input devices",input,openInput,"MonitorOpenInput");
        Card(3,0,"SD storage",storage,openStorage,"MonitorOpenStorage");Card(3,1,"GPIO",gpio,openGpio,"MonitorOpenGpio");
        root.Children.Add(grid);
        root.Children.Add(new TextBlock{Text="Live, coherent debugger snapshot. Virtual time is independent of host audio/video and stops on Pause. This is the functional architecture model, not verified hardware cycle timing.",TextWrapping=TextWrapping.Wrap,Foreground=Brush.Parse("#99ACC4")});
        Content=new ScrollViewer{Content=root};Refresh();
    }
    internal void Refresh()
    {
        string ctext,mtext,itext,vtext,atext,intext,stext,gtext;
        lock(machine.Gate)
        {
            if(machine.Computer is not {} c)return;
            var s=c.Cpu.State;var b=c.Bus;var d=c.Gpio.Inspect();var disk=c.Storage.Inspect();var p=c.Pic;
            ctext=$"{s.Mode}  PC={s.PC:X4}  SP={s.SP:X4}  FLAGS={(byte)s.Status:X2}\n"+
                $"R0–R7  {string.Join(" ",s.R.ToArray().Select(v=>v.ToString("X2")))}\n"+
                $"Instructions {s.Retired:N0}\nCycles {c.Cycles:N0} · uptime {c.Timers.Millis:N0} ms";
            mtext=$"0000–0FFF  Fixed ROM\n1000–7FFF  Program {(b.ProgramRam?"RAM":"ROM")}\n8000–DFFF  Fixed RAM\nE000–EFFF  Bank {b.Bank:X2} / {(b.BankCount-1):X2} {(b.Bank<b.BankCount?"":"INVALID")}\nF000–F8FF  MMIO · {b.BankCount*4} KiB expansion";
            if(b.LastAccess is {} t)mtext+=$"\nLast {(t.Write?"W":"R")} {t.Address:X4}={t.Value:X2} {t.Region}"+(t.Ignored?" ignored":"");
            var list=new StringBuilder($"RAW={p.Raw:X2} MASK={p.Mask:X2} ACTIVE={p.Active:X2} PRI={p.Priority:X2}\n");
            string[] names=["VDP","T0","T1","T2","T3","INPUT","SD","GPIO"];
            for(int i=0;i<8;i++){int bit=1<<i;list.Append($"{i} {names[i],-5} {((p.Raw&bit)!=0?"REQ":"---")} {((p.Mask&bit)!=0?"EN":"--")} {((p.Active&bit)!=0?"IRQ":"---")}");list.Append(i%2==0?"    ":"\n");}
            itext=list.ToString().TrimEnd();
            vtext=$"320×240 logical · 640×480 signal\n64 KiB VRAM · {c.Video.Frames:N0} frames\nRaster {c.Video.Line}:{c.Video.Dot}  CTRL={c.Video.ActiveControl:X2}\nPENDING={c.Video.Peek(2):X2} ENABLE={c.Video.Peek(3):X2}";
            atext=$"8 FM voices + noise · 48 kHz stereo\nActive voices={c.Audio.Peek(3):X2}  CTRL={c.Audio.Peek(0):X2}\nSamples {c.Audio.Samples:N0}\nPCM {c.Audio.LastSample.Left}, {c.Audio.LastSample.Right}";
            intext=$"Keyboard {(c.Input.KeyboardConnected?"connected":"disconnected")} FIFO={c.Input.Count}/32\nKBD STAT={c.Input.KeyboardStatus:X2} PAD STAT={c.Input.PadStatus:X2}\nPad 1 {c.Input.InspectPad(0).State:X4}  Pad 2 {c.Input.InspectPad(1).State:X4}";
            stext=$"{(disk.Image==null?"No image mounted":Path.GetFileName(disk.Image))} · {(disk.Writable?"writable":"read-only")}\nSTAT={disk.Status:X2} ERR={(byte)disk.Error:X2} LBA={disk.Lba:X8}\nCapacity {disk.Capacity:N0} sectors · {disk.RemainingMicroseconds:N0} µs remaining";
            gtext=$"IN={d.Input:X2} OUT={d.Output:X2} DIR={d.Direction:X2} EXT={d.External:X2}\nRISE={d.Rising:X2} FALL={d.Falling:X2}\nPENDING={d.Pending:X2} MASK={d.InterruptMask:X2} IRQ={(d.Irq?"yes":"no")}";
        }
        cpu.Text=ctext;memory.Text=mtext;interrupts.Text=itext;video.Text=vtext;audio.Text=atext;input.Text=intext;storage.Text=stext;gpio.Text=gtext;perf.Text=performance();
    }
}
public partial class MainWindow
{
    private SystemMonitorWindow? monitorWindow;
    private void OpenMonitorWindow()
    {
        if(!machine.IsComputer)return;
        if(monitorWindow!=null){monitorWindow.Activate();return;}
        var w=new SystemMonitorWindow(machine,()=>PerformanceSummary,()=>ToggleRun(),()=>Single(),()=>ResetCpu(),ConfigureBanks,
            OpenVideoWindow,OpenAudioWindow,OpenTimingWindow,OpenInputWindow,OpenStorageWindow,OpenGpioWindow);
        monitorWindow=w;w.Closed+=(_,_)=>{monitorWindow=null;if(S.Mode==CpuMode.Halt&&!KeepHaltRunning)Stop();};w.Show(this);
    }
}
