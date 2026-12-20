using Avalonia;
using Avalonia.Controls;
using Avalonia.Layout;
using Avalonia.Media;
using Avalonia.Media.Imaging;
using Avalonia.Platform;
using Avalonia.Platform.Storage;
using System.Runtime.InteropServices;
using System.Text;

namespace Ahn8.Studio;

internal sealed class AudioWindow : Window
{
    private const int PlotWidth=512,PlotHeight=160;
    private readonly Func<Computer?> get;
    private readonly Func<bool> running;
    private readonly object gate;
    private volatile bool playbackRunning;
    private readonly StereoSample[] recentView=new StereoSample[1024];
    private int viewHead,viewCount;
    private readonly AudioOutput output;
    private readonly StereoSample[] recent=new StereoSample[1024];
    private readonly int[] pixels=new int[PlotWidth*PlotHeight];
    private readonly WriteableBitmap graph=new(new PixelSize(PlotWidth,PlotHeight),new Vector(96,96),PixelFormat.Bgra8888,AlphaFormat.Opaque);
    private readonly Image plot;
    private readonly SelectableTextBlock info=new(){Name="AudioInfo",FontFamily=new("avares://Ahn8.Studio/Assets#DejaVu Sans Mono"),FontSize=12,LineHeight=19};
    private readonly TextBlock status=new(){TextWrapping=TextWrapping.Wrap},summary=new();
    private readonly CheckBox[] channels=new CheckBox[9];
    private readonly ComboBox view=new(){ItemsSource=new[]{"Waveform","Spectrum"},SelectedIndex=0,Width=130};
    private readonly Button record=new(){Content="Record WAV"};
    private AudioDevice? device;
    private WavRecorder? recorder;
    private int head,count;
    private bool closed,recordPicker;
    public bool ContinueHalt {get;private set;}
    public bool RealTime {get;private set;}
    public AudioWindow(Func<Computer?> get,Func<bool> running,object gate,Action toggle,Action step,Action reset,AudioOutput output,Action<bool> enabled)
    {
        this.get=get;this.running=running;this.gate=gate;this.output=output;Title="AHN-8 · FM audio processor";Width=1000;Height=690;MinWidth=720;MinHeight=540;
        WindowStartupLocation=WindowStartupLocation.CenterOwner;
        var root=new StackPanel{Spacing=10,Margin=new Thickness(14)};
        var toolbar=new WrapPanel{Orientation=Orientation.Horizontal};
        void AddButton(string label,Action action){var b=new Button{Content=label,Margin=new Thickness(0,0,8,4)};b.Click+=(_,_)=>action();toolbar.Children.Add(b);}
        AddButton("Run / Pause",toggle);AddButton("Step",step);AddButton("Reset",reset);
        AddButton("Enable audio",()=>enabled(true));AddButton("Disable audio",()=>enabled(false));
        var halt=new CheckBox{Content="Continue devices during HALT"};halt.IsCheckedChanged+=(_,_)=>ContinueHalt=halt.IsChecked==true;toolbar.Children.Add(halt);
        var pace=new CheckBox{Content="4 MHz pacing",IsChecked=true};RealTime=true;pace.IsCheckedChanged+=(_,_)=>RealTime=pace.IsChecked==true;toolbar.Children.Add(pace);
        root.Children.Add(new TextBlock{Text="AHN-APU  /  8 FM voices + noise",FontSize=22,FontWeight=FontWeight.Bold});root.Children.Add(toolbar);
        var monitor=new WrapPanel();monitor.Children.Add(view);
        for(int i=0;i<9;i++)
        {
            var b=new CheckBox{Content=i==8?"Noise":$"V{i}",IsChecked=true,Margin=new Thickness(8,0,0,0)};channels[i]=b;monitor.Children.Add(b);
            b.IsCheckedChanged+=(_,_)=>UpdateMask();
        }
        var solo=new ComboBox{Width=120,ItemsSource=new[]{"All voices","Solo V0","Solo V1","Solo V2","Solo V3","Solo V4","Solo V5","Solo V6","Solo V7","Solo noise"},SelectedIndex=0};
        solo.SelectionChanged+=(_,_)=>{for(int i=0;i<9;i++)channels[i].IsChecked=solo.SelectedIndex==0||solo.SelectedIndex==i+1;};monitor.Children.Add(solo);
        var latency=new ComboBox{Width=106,ItemsSource=new[]{"40 ms","80 ms","120 ms","200 ms"},SelectedIndex=Array.IndexOf(new[]{40,80,120,200},output.LatencyMs),Name="AudioLatency"};
        latency.SelectionChanged+=(_,_)=>{if(latency.SelectedIndex>=0)output.LatencyMs=new[]{40,80,120,200}[latency.SelectedIndex];};
        monitor.Children.Add(new TextBlock{Text="Buffer",VerticalAlignment=VerticalAlignment.Center,Margin=new Thickness(10,0,4,0)});monitor.Children.Add(latency);
        root.Children.Add(monitor);
        plot=new Image{Source=graph,Height=180,Stretch=Stretch.Fill};RenderOptions.SetBitmapInterpolationMode(plot,BitmapInterpolationMode.None);
        root.Children.Add(plot);root.Children.Add(summary);root.Children.Add(info);
        var recbar=new StackPanel{Orientation=Orientation.Horizontal,Spacing=8};recbar.Children.Add(record);recbar.Children.Add(new TextBlock{Text="48 kHz stereo · exact guest PCM",VerticalAlignment=VerticalAlignment.Center});root.Children.Add(recbar);root.Children.Add(status);
        Content=new ScrollViewer{Content=root};
        record.Click+=async (_,_)=>await ToggleRecording();view.SelectionChanged+=(_,_)=>Refresh();
        Closed+=(_,_)=>{closed=true;lock(gate)Detach();graph.Dispose();};
        Refresh();
    }
    private void UpdateMask(){int mask=0;for(int i=0;i<9;i++)if(channels[i].IsChecked==true)mask|=1<<i;lock(gate){if(device!=null)device.MonitorMask=mask;}}
    internal void SetRunning(bool value){if(playbackRunning==value)return;playbackRunning=value;if(!value)output.Flush();}
    private void Detach()
    {
        if(device!=null){device.SampleProduced-=RawSample;device.MonitorSampleProduced-=MonitorSample;device.ResetCompleted-=ResetCapture;device.MonitorMask=0x1FF;}
        device=null;FinishRecording();output.Flush();head=count=0;
    }
    private void ResetCapture(){FinishRecording();output.Flush();head=count=0;}
    private void RawSample(StereoSample sample)
    {
        if(recorder==null)return;
        try{recorder.Write(sample);}catch(Exception ex)
        {
            // Callback may run on emulator thread; never touch UI controls.
            var failed=recorder;recorder=null;try{failed.Dispose();}catch(Exception){}
            Avalonia.Threading.Dispatcher.UIThread.Post(()=>{if(!closed){record.Content="Record WAV";status.Text=$"Recording failed: {ex.Message}";}});
        }
    }
    private void MonitorSample(StereoSample sample)
    {
        recent[head]=sample;head=(head+1)%recent.Length;count=Math.Min(count+1,recent.Length);

    }
    private async Task ToggleRecording()
    {
        lock(gate){if(recorder!=null){FinishRecording();return;}if(recordPicker||device==null)return;}
        recordPicker=true;
        try
        {
            var target=await StorageProvider.SaveFilePickerAsync(new FilePickerSaveOptions{Title="Record guest audio",SuggestedFileName="ahn8-audio.wav",DefaultExtension="wav",FileTypeChoices=[new FilePickerFileType("PCM WAV"){Patterns=["*.wav"]}],ShowOverwritePrompt=true});
            if(target==null||closed||device==null)return;
            var stream=await target.OpenWriteAsync();
            lock(gate){if(closed||device==null){stream.Dispose();return;}
                try{recorder=new WavRecorder(stream);}catch{stream.Dispose();throw;}}
            record.Content="Stop recording";status.Text="Recording exact guest samples (including mute; independent of monitor controls).";
        }
        catch(Exception ex){status.Text=$"Recording unavailable: {ex.Message}";}
        finally{recordPicker=false;}
    }
    private void FinishRecording()
    {
        if(recorder==null)return;var r=recorder;recorder=null;
        try{r.Dispose();status.Text=$"Saved {r.Frames:N0} stereo frames.";}catch(Exception ex){status.Text=$"WAV finalization failed: {ex.Message}";}
        record.Content="Record WAV";
    }
    private StereoSample At(int i)=>i<recentView.Length-viewCount?default:recentView[(viewHead+i)%recentView.Length];
    private void DrawPlot()
    {
        Array.Fill(pixels,unchecked((int)0xFF111923));
        void Dot(int x,int y,int c){if(x>=0&&x<PlotWidth&&y>=0&&y<PlotHeight)pixels[y*PlotWidth+x]=c;}
        void Line(int x0,int y0,int x1,int y1,int c)
        {int dx=Math.Abs(x1-x0),sx=x0<x1?1:-1,dy=-Math.Abs(y1-y0),sy=y0<y1?1:-1,e=dx+dy;while(true){Dot(x0,y0,c);if(x0==x1&&y0==y1)break;int e2=2*e;if(e2>=dy){e+=dy;x0+=sx;}if(e2<=dx){e+=dx;y0+=sy;}}}
        int green=unchecked((int)0xFF56E2B6),blue=unchecked((int)0xFF93C7FF),grid=unchecked((int)0xFF344354);
        if(view.SelectedIndex==0)
        {
            for(int x=0;x<PlotWidth;x++){Dot(x,40,grid);Dot(x,120,grid);}
            int l=40,r=120;for(int x=0;x<PlotWidth;x++){var s=At(512+x);int a=40-s.Left*38/32768,b=120-s.Right*38/32768;if(x>0){Line(x-1,l,x,a,green);Line(x-1,r,x,b,blue);}l=a;r=b;}
        }
        else
        {
            // Radix-2 FFT, Hann window, summed mono monitor. dBFS scale -80..0.
            var a=new System.Numerics.Complex[1024];int j=0;
            for(int i=0;i<1024;i++){var s=At(i);a[j]=new((s.Left+s.Right)/65536.0*(0.5-0.5*Math.Cos(2*Math.PI*i/1023)),0);int b=512;while(b>0&&(j&b)!=0){j^=b;b>>=1;}j^=b;}
            for(int n=2;n<=1024;n*=2)for(int start=0;start<1024;start+=n)for(int k=0;k<n/2;k++)
            {var t=a[start+k+n/2]*System.Numerics.Complex.FromPolarCoordinates(1,-2*Math.PI*k/n);var u=a[start+k];a[start+k]=u+t;a[start+k+n/2]=u-t;}
            for(int x=0;x<512;x++){double db=20*Math.Log10(Math.Max(1e-8,a[x].Magnitude/256));int h=(int)Math.Clamp((db+80)/80*159,0,159);Line(x,159,x,159-h,green);}
        }
        using(var locked=graph.Lock())for(int y=0;y<PlotHeight;y++)Marshal.Copy(pixels,y*PlotWidth,locked.Address+y*locked.RowBytes,PlotWidth);
        plot.InvalidateVisual();
    }
    public void Refresh()
    {
        if(closed)return;
        SetRunning(running());
        string detail,heading;
        lock(gate)
        {
            var current=get()?.Audio;
            if(!ReferenceEquals(current,device))
            {
                Detach();device=current;if(device!=null){device.SampleProduced+=RawSample;device.MonitorSampleProduced+=MonitorSample;device.ResetCompleted+=ResetCapture;UpdateMask();}
            }
            if(device==null)return;
            heading=$"{(playbackRunning?"Running":"Paused")} · {device.Samples:N0} samples · CTRL {device.Peek(0):X2} · VOL {device.Peek(1):X2} · ACTIVE {device.Peek(3):X2}";
            var sb=new StringBuilder("VOICE   PITCH Hz   ALGO  VOL PAN   MOD PHASE / ENV / STAGE        CAR PHASE / ENV / STAGE\n");
            for(int i=0;i<8;i++){var v=device.InspectVoice(i);sb.AppendLine($"V{i}     {v.Increment*48000.0/16777216,9:F2}   {(v.Algorithm==0?" FM":"ADD")}  {v.Volume:X2}  {v.Pan:X2}   {v.Modulator.Phase:X6} {v.Modulator.Amplitude:X4} {v.Modulator.Stage,-8}   {v.Carrier.Phase:X6} {v.Carrier.Amplitude:X4} {v.Carrier.Stage,-8}");}
            sb.AppendLine($"NOISE   LFSR {device.NoiseLfsr:X4}   ENV {device.NoiseState.Amplitude:X4} {device.NoiseState.Stage}   SELECT {device.Peek(2)}");
            sb.Append("Selected voice MMIO: ");for(ushort r=0x10;r<=0x22;r++)if(r!=0x13)sb.Append($"{r:X2}={device.Peek(r):X2} ");
            detail=sb.ToString();recent.CopyTo(recentView,0);viewHead=head;viewCount=count;
        }
        summary.Text=heading+$"\n{output.Status} · buffered {output.BufferedFrames/48.0:F0} ms · underruns {output.Underruns:N0} · dropped monitor {output.DroppedFrames:N0} · {(RealTime?"4 MHz target":"turbo at Full speed")}";
        info.Text=detail;DrawPlot();
    }

}

public partial class MainWindow
{
    private AudioWindow? audioWindow;
    private void OpenAudioWindow()
    {
        if(!machine.IsComputer)return;
        if(audioWindow!=null){audioWindow.Activate();return;}
        var w=new AudioWindow(()=>machine.Computer,()=>Running,machine.Gate,()=>ToggleRun(),()=>Single(),()=>ResetCpu(),hostAudio,SetAudioEnabled);
        audioWindow=w;w.Closed+=(_,_)=>{audioWindow=null;if(S.Mode==CpuMode.Halt&&!KeepHaltRunning)Stop();};w.Show(this);
    }
}
