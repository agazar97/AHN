using Avalonia;
using Avalonia.Controls;
using Avalonia.Layout;
using Avalonia.Media;
using System.Globalization;
using System.Text;

namespace Ahn8.Studio;

internal sealed class InputWindow:Window
{
    private static readonly string[] Names=["B","Y","Select","Start","Up","Down","Left","Right","A","X","L","R"];
    private readonly Machine machine;
    private readonly HostInput host;
    private readonly SelectableTextBlock info=new(){Name="InputInfo",FontFamily=new("avares://Ahn8.Studio/Assets#DejaVu Sans Mono"),FontSize=13,LineHeight=20,TextWrapping=TextWrapping.Wrap};
    private readonly TextBlock feedback=new(){TextWrapping=TextWrapping.Wrap};
    private readonly CheckBox[] virtualConnected=new CheckBox[2];
    private readonly CheckBox[,] virtualButtons=new CheckBox[2,12];
    internal InputWindow(Machine machine,HostInput host,Action toggle,Action step,Action reset)
    {
        this.machine=machine;this.host=host;
        Title="AHN-8 · Keyboard and gamepads";Width=900;Height=740;MinWidth=650;MinHeight=450;
        WindowStartupLocation=WindowStartupLocation.CenterOwner;
        var root=new StackPanel{Spacing=12,Margin=new Thickness(16)};
        root.Children.Add(new TextBlock{Text="KEYBOARD / GAMEPADS",FontSize=22,FontWeight=FontWeight.Bold});
        var toolbar=new WrapPanel();
        void Button(string caption,Action action,string? name=null)
        {var b=new Button{Content=caption,Name=name,Margin=new Thickness(0,0,8,4)};b.Click+=(_,_)=>action();toolbar.Children.Add(b);}
        Button("Run / Pause",toggle);Button("Step",step);Button("Reset",reset);
        var capture=new CheckBox{Name="InputCapture",Content="Capture keys in this window"};toolbar.Children.Add(capture);
        host.Attach(this,capture,Refresh);
        root.Children.Add(toolbar);
        var modes=new ComboBox{Name="InputMode",ItemsSource=new[]{"Keyboard + Pad 1","Keyboard + Pad 2","Keyboard only","Pad 1 only","Pad 2 only"},SelectedIndex=host.Mode,Width=220};
        modes.SelectionChanged+=(_,_)=>{host.SetMode(modes.SelectedIndex);Refresh();};
        var keyboard=new CheckBox{Name="KeyboardConnected",Content="Keyboard connected",IsChecked=host.KeyboardConnected};
        keyboard.IsCheckedChanged+=(_,_)=>{host.ConnectKeyboard(keyboard.IsChecked==true);Refresh();};
        keyboard.Margin=new Thickness(10,0,0,0);var choices=new WrapPanel{Children={modes,keyboard}};root.Children.Add(choices);
        root.Children.Add(new TextBlock{Text="Pad keys: arrows move · Z=A · X/Space=B · A=X · S=Y · Q/W=L/R · Enter=Start · Tab=Select",TextWrapping=TextWrapping.Wrap,Foreground=Brush.Parse("#99ACC4")});
        root.Children.Add(new Border{Padding=new Thickness(12),Background=Brush.Parse("#151C26"),BorderThickness=new Thickness(1),BorderBrush=Brush.Parse("#354457"),CornerRadius=new CornerRadius(8),Child=info});
        var inject=new WrapPanel();
        var bytes=new TextBox{Name="RawKeyboardBytes",Watermark="1C F0 1C",Width=280};
        var send=new Button{Name="InjectKeyboard",Content="Inject hex bytes"};
        send.Click+=(_,_)=>{
            try
            {
                byte[] raw=(bytes.Text??"").Split((char[]?)null,StringSplitOptions.RemoveEmptyEntries).Select(v=>byte.Parse(v,NumberStyles.HexNumber,CultureInfo.InvariantCulture)).ToArray();
                if(raw.Length==0||raw.Length>256)throw new FormatException("Enter 1 to 256 hexadecimal bytes.");
                host.Inject(raw);feedback.Text=$"Injected {raw.Length} byte(s). RX enable and FIFO limits apply.";
            }catch(FormatException){feedback.Text="Enter space-separated hex bytes, e.g. 1C F0 1C.";}catch(OverflowException){feedback.Text="Each byte must be 00–FF.";}
            Refresh();
        };
        var err=new Button{Name="InjectInputError",Content="Inject bridge error"};err.Click+=(_,_)=>{host.Error();Refresh();};
        inject.Children.Add(bytes);inject.Children.Add(send);inject.Children.Add(err);root.Children.Add(inject);root.Children.Add(feedback);
        root.Children.Add(new TextBlock{Text="Virtual gamepads (toggle to hold a button)",FontWeight=FontWeight.SemiBold});
        for(int p=0;p<2;p++)
        {
            int n=p;var current=host.GetVirtual(n);
            var col=new StackPanel{Spacing=5};
            virtualConnected[n]=new CheckBox{Name=$"VirtualPad{n+1}",Content=$"Pad {n+1} connected",IsChecked=current.Connected};
            col.Children.Add(virtualConnected[n]);
            var row=new WrapPanel();
            for(int j=0;j<12;j++)
            {
                var b=new CheckBox{Name=$"Pad{n+1}{Names[j]}",Content=Names[j],IsChecked=(current.State&(1<<j))!=0,Margin=new Thickness(0,0,7,5)};
                virtualButtons[n,j]=b;row.Children.Add(b);b.IsCheckedChanged+=(_,_)=>UpdatePad(n);
            }
            col.Children.Add(row);virtualConnected[n].IsCheckedChanged+=(_,_)=>UpdatePad(n);
            root.Children.Add(new Border{Padding=new Thickness(10),BorderBrush=Brush.Parse("#354457"),BorderThickness=new Thickness(1),CornerRadius=new CornerRadius(8),Child=col});
        }
        root.Children.Add(new TextBlock{Text="FIFO inspection never consumes bytes. Gamepads are sampled by guest time at 250 Hz, including during interrupt-enabled HALT; Pause freezes sampling.",TextWrapping=TextWrapping.Wrap,Foreground=Brush.Parse("#99ACC4")});
        Content=new ScrollViewer{Content=root};Refresh();
    }
    private void UpdatePad(int p)
    {
        ushort state=0;for(int i=0;i<12;i++)if(virtualButtons[p,i].IsChecked==true)state|=(ushort)(1<<i);
        host.Virtual(p,state,virtualConnected[p].IsChecked==true);Refresh();
    }
    internal void Refresh()
    {
        host.Poll();
        string value;
        lock(machine.Gate)
        {
            if(machine.Computer is not {} c)return;var d=c.Input;
            var sb=new StringBuilder();
            sb.AppendLine($"KBD: STATUS={d.KeyboardStatus:X2}  CTRL={d.KeyboardControl:X2}  FIFO={d.Count:00}/32  LED={d.Leds:X2}");
            sb.AppendLine($"     {(d.KeyboardConnected?"connected":"disconnected")} · {(d.Scanning?"scanning":"scan disabled")} · {((d.KeyboardStatus&16)!=0?"TX ready":"TX busy")} · {((d.KeyboardStatus&4)!=0?"OVERFLOW":"overflow clear")} · {((d.KeyboardStatus&8)!=0?"ERROR":"error clear")}");
            sb.AppendLine("FIFO "+(d.Count==0?"—":string.Join(" ",d.InspectFifo().Select(b=>b.ToString("X2")))));
            sb.AppendLine($"PAD: STATUS={d.PadStatus:X2} CTRL={d.PadControl:X2}   IRQ5={(d.Irq?"asserted":"idle")}   PIC ACTIVE={c.Pic.Active:X4}");
            for(int i=0;i<2;i++){var p=d.InspectPad(i);sb.AppendLine($"P{i+1}: {p.State:X4} {(p.Connected?"ON ":"OFF")} {(p.Changed?"changed":"clear  ")} latest={p.Latest:X4}  "+string.Join(" ",Names.Where((_,j)=>(p.State&(1<<j))!=0)));}
            sb.Append(host.NativeStatus);value=sb.ToString();
        }
        info.Text=value;
    }
}

public partial class MainWindow
{
    private HostInput? hostInput;
    private HostInput Host=>hostInput??=new(machine);
    private InputWindow? inputWindow;
    private void OpenInputWindow()
    {
        if(!machine.IsComputer)return;
        if(inputWindow!=null){inputWindow.Activate();return;}
        var w=new InputWindow(machine,Host,()=>ToggleRun(),()=>Single(),()=>ResetCpu());
        inputWindow=w;w.Closed+=(_,_)=>inputWindow=null;w.Show(this);
    }
}
