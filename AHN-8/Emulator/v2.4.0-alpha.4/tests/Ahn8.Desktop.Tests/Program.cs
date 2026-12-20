using Ahn8.Compiler;
using Ahn8;
using Avalonia;
using Avalonia.Controls;
using Avalonia.Headless;
using Avalonia.Input;
using Avalonia.Threading;
using Avalonia.VisualTree;
using AvaloniaEdit;
using Ahn8.Studio;

Environment.SetEnvironmentVariable("AHN8_DISABLE_XINPUT","1");
Environment.SetEnvironmentVariable("AHN8_TEST_PREFERENCES","1");
Environment.SetEnvironmentVariable("AHN8_DISABLE_AUDIO","1");
AppBuilder.Configure<App>().UseSkia().UseHeadless(new AvaloniaHeadlessPlatformOptions { UseHeadlessDrawing = false })
    .WithInterFont().SetupWithoutStarting();

MainWindow RegressionWindow()
{
    var w=new MainWindow();
    if(!args.Contains("--performance-only"))w.FindControl<ComboBox>("RunMode")!.SelectedIndex=1;
    return w;
}
var window = RegressionWindow();
window.Show();
void Pump()
{
    Dispatcher.UIThread.RunJobs();
    AvaloniaHeadlessPlatform.ForceRenderTimerTick();
    Dispatcher.UIThread.RunJobs();
}
void Snapshot(string name)
{
    Pump();
    string? capture=args.FirstOrDefault(x=>!x.StartsWith("--"));
    if(capture==null)return;
    using var bitmap = window.CaptureRenderedFrame() ?? throw new Exception("No rendered frame");
    bitmap.Save(Path.Combine(capture,name+".png"));
}
T Get<T>(string name) where T : Control => window.GetVisualDescendants().OfType<T>().First(x => x.Name == name);
void Check(bool ok, string detail)
{
    if (!ok) throw new Exception(detail + " / " + Get<TextBlock>("StatusLine").Text);
}
void Click(string name)
{
    Pump();
    var b = Get<Button>(name);
    Check(b.IsEnabled && b.IsEffectivelyVisible, name + " disabled");
    var pos = b.TranslatePoint(new Point(b.Bounds.Width/2, b.Bounds.Height/2), window)!.Value;
    window.MouseMove(pos);
    window.MouseDown(pos, MouseButton.Left);
    window.MouseUp(pos, MouseButton.Left);
    Pump();
}
void Gutter(int line)
{
    var editor=Get<TextEditor>("Editor");
    editor.ScrollToLine(line);
    Pump();
    var margin=Get<Control>("BreakpointMargin");
    var view=editor.TextArea.TextView;
    var visual=view.VisualLines.First(v=>v.FirstDocumentLine.LineNumber==line);
    var point=margin.TranslatePoint(new Point(margin.Bounds.Width/2,
        visual.VisualTop-view.VerticalOffset+Math.Min(visual.Height,view.DefaultLineHeight)/2),window)!.Value;
    window.MouseMove(point);
    window.MouseDown(point,MouseButton.Left);
    window.MouseUp(point,MouseButton.Left);
    Pump();
}
void Fast() { Get<ComboBox>("Speed").SelectedIndex = Get<ComboBox>("Speed").Items.Count-1; Pump(); }
bool Mode(string name) => Get<TextBlock>("ModeLabel").Text == name;
string Mem() => string.Join("\n",Get<StackPanel>("MemoryRows").Children.OfType<TextBlock>().Where(b=>b.IsVisible).Select(b=>b.Text));
if(args.Contains("--performance-only"))
{
    PlayModeTests.Run();
    window.OpenProject(new SourceProject([new("main.c","int main(void){volatile unsigned int n=0;for(;;){n=n+1; }return 0;}")]){BuildTarget=0,Optimization=3},"play-test.a8proj");Pump();
    Get<ComboBox>("MachineProfile").SelectedIndex=1;Pump();
    var runMode=Get<ComboBox>("RunMode");
    Check(runMode.IsVisible&&runMode.SelectedIndex==0,"Computer defaults to Play");
    var model=(Machine)typeof(MainWindow).GetField("machine",System.Reflection.BindingFlags.NonPublic|System.Reflection.BindingFlags.Instance)!.GetValue(window)!;
    Fast();Click("Run");
    for(int i=0;i<60&&!Get<TextBlock>("SystemSummary").Text!.Contains("debugger frozen");i++){Thread.Sleep(20);Pump();}
    Check(Mode("Running")&&!runMode.IsEnabled&&!model.Tracing&&Get<TextBlock>("SystemSummary").Text!.Contains("debugger frozen"),"Play running and frozen debugger indicated");
    Click("Run");
    Check(!Mode("Running")&&runMode.IsEnabled&&model.Tracing,"Pause restores debugger and mode selection");
    runMode.SelectedIndex=1;Pump();Click("Run");
    for(int i=0;i<60&&!model.History.Any();i++){Thread.Sleep(20);Pump();}
    Check(Mode("Running")&&model.Tracing&&model.History.Any(),"Debug mode captures live traces");
    Click("Run");window.Close();Pump();Console.WriteLine("PASS 2.3.2 Play/Debug Studio controls");return;
}
if(args.Contains("--alpha2-only"))
{
    Check(Get<Button>("SdkReference").IsEnabled,"SDK Reference button");
    var sdk=new SdkReferenceWindow();
    sdk.Show(window);Pump();
    T Find<T>(string name) where T:Control=>sdk.GetVisualDescendants().OfType<T>().First(x=>x.Name==name);
    var query=Find<TextBox>("SdkSearch");
    query.Text="ahn8_bank_write";Pump();
    Check(Find<ListBox>("SdkFunctions").Items.Count==1,"SDK bank search");
    Check(Find<TextBlock>("SdkDescription").Text!.Contains("restores previous bank"),"SDK bank description");
    query.Text="not-a-real-sdk-function";Pump();
    Check(Find<ListBox>("SdkFunctions").Items.Count==0,"SDK empty result");
    sdk.Close();window.Close();Console.WriteLine("PASS alpha.2 SDK search and description");return;
}
void WideDesktop()
{
    Get<ComboBox>("Examples").SelectedIndex=31;Pump();
    Check(Mode("Ready")&&Get<TextEditor>("Editor").Text.Contains("uint64_t total"),"wide example ready");
    Fast();Click("Run");
    // Headless dispatcher time does not necessarily advance the CPU-only
    // DispatcherTimer. Drive its actual Tick path deterministically.
    var tick=typeof(MainWindow).GetMethod("Tick",System.Reflection.BindingFlags.Instance|System.Reflection.BindingFlags.NonPublic)!;
    for(int i=0;i<100&&Mode("Running");i++){tick.Invoke(window,null);Pump();}
    Check(Mode("Halted")&&Get<TextBlock>("StatusLine").Text!.Contains("main returned 42"),"wide example ran: "+Get<TextBlock>("Counter").Text);
    Click("VariableTab");
    Check(Mem().Contains("total = 15000000000")&&Mem().Contains("debt = -2500000000")&&Mem().Contains("stats.accumulated = 15000000000"),"wide typed variables");
    Snapshot("wide-variables");
    Click("WatchTab");
    Get<TextBox>("WatchInput").Text="total + 0x100000000ULL";Click("AddWatch");
    Get<TextBox>("WatchInput").Text="stats.difference >> 32";Click("AddWatch");
    Check(Mem().Contains("19294967296")&&Mem().Contains("stats.difference >> 32 = -1"),"wide watch values");
    Snapshot("wide-watches");
    Console.WriteLine("PASS  M8C.6.1 Studio example, real execution, 32/64-bit variables, wide structure fields and expressions");
}
void FloatingDesktop()
{
    Get<ComboBox>("Examples").SelectedIndex=32;Pump();
    Check(Mode("Ready")&&Get<TextEditor>("Editor").Text.Contains("double double_ratio"),"floating example ready");
    Fast();Click("Run");
    var tick=typeof(MainWindow).GetMethod("Tick",System.Reflection.BindingFlags.Instance|System.Reflection.BindingFlags.NonPublic)!;
    for(int i=0;i<300&&Mode("Running");i++){tick.Invoke(window,null);Pump();}
    Check(Mode("Halted")&&Get<TextBlock>("StatusLine").Text!.Contains("main returned 42"),"floating example ran: "+Get<TextBlock>("Counter").Text);
    Click("VariableTab");
    Check(Mem().Contains("single_ratio = 0.33333334")&&Mem().Contains("double_ratio = 0.3333333333333333")&&Mem().Contains("motion.distance = 70")&&Mem().Contains("Infinity")&&Mem().Contains("NaN"),"floating typed variables");
    Snapshot("floating-variables");
    Click("WatchTab");
    Get<TextBox>("WatchInput").Text="motion.distance + 0.5";Click("AddWatch");
    Get<TextBox>("WatchInput").Text="double_ratio * 3.0";Click("AddWatch");
    Get<TextBox>("WatchInput").Text="not_a_number != not_a_number";Click("AddWatch");
    Check(Mem().Contains("70.5")&&Mem().Contains("double_ratio * 3.0 = 1")&&Mem().Contains("not_a_number != not_a_number = 1"),"floating watch values");
    Snapshot("floating-watches");
    Console.WriteLine("PASS  M8C.6.2 Studio sample, real guest execution, floating variables/struct fields, IEEE special values and numeric watches");
}
void MathDesktop()
{
    Get<ComboBox>("Examples").SelectedIndex=33;Pump();
    Check(Mode("Ready")&&Get<TextEditor>("Editor").Text.Contains("union Reading"),"math example ready");
    Fast();Click("Run");
    var tick=typeof(MainWindow).GetMethod("Tick",System.Reflection.BindingFlags.Instance|System.Reflection.BindingFlags.NonPublic)!;
    for(int i=0;i<1000&&Mode("Running");i++){tick.Invoke(window,null);Pump();}
    Check(Mode("Halted")&&Get<TextBlock>("StatusLine").Text!.Contains("main returned 42"),"math example ran: "+Get<TextBlock>("Counter").Text);
    Click("VariableTab");
    Check(Mem().Contains("result.distance = 5")&&Mem().Contains("result.measurements = 2")&&Mem().Contains("reading.value = 5"),"math variables / union fields: "+Mem());
    Snapshot("math-variables");
    Click("WatchTab");
    Get<TextBox>("WatchInput").Text="result.distance + 1.0";Click("AddWatch");
    Get<TextBox>("WatchInput").Text="reading.bits";Click("AddWatch");
    Check(Mem().Contains("result.distance + 1.0 = 6")&&Mem().Contains("reading.bits = 4617315517961601024"),"math watches: "+Mem());
    Snapshot("math-watches");
    Console.WriteLine("PASS  M8C.6.3 Studio math example, native guest execution, union fields and watches");
}
void OptimizerDesktop()
{
    Get<ComboBox>("Examples").SelectedIndex=34;Pump();
    Check(Mode("Ready")&&Get<TextEditor>("Editor").Text.Contains("uint64_t state"),"optimization sample ready");
    Fast();
    var tick=typeof(MainWindow).GetMethod("Tick",System.Reflection.BindingFlags.Instance|System.Reflection.BindingFlags.NonPublic)!;
    void CompleteRun(){for(int i=0;i<1600&&Mode("Running");i++){tick.Invoke(window,null);Pump();}}
    var optimizer=Get<ComboBox>("Optimizer");
    Check(optimizer.Items.Count==5,"five optimization choices");
    foreach(int index in new[]{2,3,4})
    {
        string level=index==2?"O2":index==3?"O3":"Os";
        optimizer.SelectedIndex=index;Pump();Check(Mode("Edited"),"selection marks source stale "+level);
        Click("Assemble");Check(Mode("Ready"),"rebuild "+level);
        Click("StatsTab");Check(Get<SelectableTextBlock>("Log").Text!.Contains("Optimization    "+level),"correct statistics level");
        if(index==3)
        {
            int line=Get<TextEditor>("Editor").Text.Split('\n').ToList().FindIndex(l=>l.Contains("checksum = (checksum"))+1;
            Gutter(line);Click("Run");CompleteRun();
            Check(Mode("Paused")&&Get<TextBlock>("StatusLine").Text!.Contains("Breakpoint at"),"O3 source breakpoint in rotated loop");
            Click("VariableTab");Check(Mem().Contains("i = 0"),"optimized local debug");
            Gutter(line);Click("CStep");
            Check(!Mode("Halted")&&!Mode("Fault"),"optimized C step");Click("StatsTab");
        }
        Click("Run");CompleteRun();Check(Mode("Halted")&&Get<TextBlock>("StatusLine").Text!.Contains("main returned 42"),"optimized execution "+level);
        Click("StatsTab");Snapshot("optimizer-"+level);
    }
    optimizer.SelectedIndex=1;Pump();
    Get<ComboBox>("Examples").SelectedIndex=35;Pump();
    Check(optimizer.SelectedIndex==2&&Mode("Ready")&&Get<TextEditor>("Editor").Text.Contains("double sine"),"advanced math auto uses O2");
    Click("Run");CompleteRun();Check(Mode("Halted")&&Get<TextBlock>("StatusLine").Text!.Contains("main returned 42"),"combined math ran");
    Click("StatsTab");Snapshot("advanced-math");
    Console.WriteLine("PASS  M8C.6.4 Studio O2/O3/Os selector and build statistics, stale build protection, rotated loop breakpoint and C step, native benchmark, advanced math");
}
void Release22()
{
    const string source="""
        #include <stdint.h>
        #include <ahn8_console.h>
        uint8_t result;
        int main(void) { result = 6 * 7; ahn8_console_print("Hello from console!"); return result; }
        """;
    var editor=Get<TextEditor>("Editor");editor.Text=source;Pump();Click("Assemble");
    Check(Get<TextBlock>("StatusLine").Text!.Contains("Boot / BIOS"),"bare metal reports actionable SDK target hint");
    Get<ComboBox>("BuildTarget").SelectedIndex=1;Pump();Click("Assemble");
    Check(!Mode("Edited")&&!Mode("Fault"),"BIOS target builds");
    var machine=(Machine)typeof(MainWindow).GetField("machine",System.Reflection.BindingFlags.NonPublic|System.Reflection.BindingFlags.Instance)!.GetValue(window)!;
    Check(machine.IsComputer&&machine.Computer!.Storage.Inspect().Image!=null,"real boot ROM and scratch disk mounted");
    string temp=machine.Computer!.Storage.Inspect().Image!;
    Click("Run");
    for(int n=0;n<1000&&Mode("Running");n++){Thread.Sleep(16);Pump();}
    Check(Mode("Halted"),"F5/Run completes the actual BIOS session");
    Check(machine.State.Mode==CpuMode.Halt&&machine.State.Pair(0)==42&&machine.Peek(0x8010)==42,"SDK program returned 42; global at 8010");
    string text=new(Enumerable.Range(0,40*30).Select(k=>(char)machine.Computer.Video.Vram[0xD600+(k/40)*128+(k%40)*2]).ToArray());
    Check(text.Contains("Hello from console!"),"real console text rendered into VRAM");
    Check(window.OwnedWindows.OfType<VideoWindow>().Any(),"video opens for SDK build");
    // Test actual disk manager UI opens, and backend disk round-trip.
    Click("DiskManagerButton");var manager=window.OwnedWindows.OfType<DiskManagerWindow>().Single();
    var diskPath=Path.Combine(AppContext.BaseDirectory,"examples","ahn8-shell-demo.img");
    byte[] original=File.ReadAllBytes(diskPath);var disk=new Ahn8.Assembly.DiskImageEditor(original);
    var app=window.BuildAppImage().App;disk.Add("HELLO.A8X",app);
    byte[] sample=Enumerable.Range(0,1500).Select(i=>unchecked((byte)i)).ToArray();disk.Add("NOTES.TXT",sample);disk.Rename("NOTES.TXT","TEXT.TXT");
    Check(disk.Read("TEXT.TXT").SequenceEqual(sample),"multi-cluster import/read/rename");
    disk.Add("TEXT.TXT",[42],true);Check(disk.Read("TEXT.TXT").SequenceEqual(new byte[]{42}),"replace with shorter file");disk.Delete("TEXT.TXT");
    for(int i=0;i<24;i++)disk.Add($"F{i:D2}.TXT",[42]);
    Check(disk.List().Any(f=>f.Name=="F23.TXT"),"root chain expansion");
    string saved=Path.Combine(Path.GetTempPath(),Guid.NewGuid()+".img");try
    {
        disk.SaveNew(saved);var copy=Ahn8.Assembly.DiskImageEditor.Open(saved);
        Check(copy.Read("HELLO.A8X").SequenceEqual(app)&&copy.BootStatus.StartsWith("Valid"),"save/reopen, application CRC and boot payload");
        Check(original.SequenceEqual(File.ReadAllBytes(diskPath))&&original.AsSpan(0,64*512).SequenceEqual(copy.Snapshot().AsSpan(0,64*512)),"source and boot sectors preserved");
        if(Environment.GetEnvironmentVariable("AHN8_EXPANDED_TEST_IMAGE") is string expanded){var e=Ahn8.Assembly.DiskImageEditor.Open(expanded);Check(e.List().Count>=10&&e.BootStatus.StartsWith("Valid"),"expanded AHN8PLUS image accepted");foreach(var entry in e.List().Where(f=>f.Name.EndsWith(".A8X")))Ahn8.Assembly.ApplicationImage.Validate(e.Read(entry.Name));e.Add("TEST.TXT",[42]);Check(e.Read("TEST.TXT")[0]==42,"expanded image edited safely");}
        try{copy.SaveNew(saved);throw new Exception("overwrite allowed");}catch(IOException){}
    }finally{File.Delete(saved);}
    manager.SetDisk(disk,diskPath);Pump();Check(manager.GetVisualDescendants().OfType<ListBox>().Single(x=>x.Name=="DiskFiles").Items.Count==disk.List().Count,"disk manager lists files");manager.Close();Pump();
    Get<ComboBox>("BuildTarget").SelectedIndex=0;editor.Text="int main(void){return 42;}";Pump();Click("Assemble");
    Check(!File.Exists(temp)&&!Mode("Edited"),"bare metal rebuild cleans scratch disk");
    Console.WriteLine("PASS v2.2.0 SDK target UI, real BIOS boot, result 42 at 8010, console VRAM, disk manager, FAT32 mutation, save and cleanup");
}
void Release23()
{
    Check(Get<CheckBox>("AudioMute").IsChecked==false && Get<Slider>("AudioVolume").Value==100,"audio defaults enabled at full volume");
    Get<Slider>("AudioVolume").Value=35;Pump();
    Get<CheckBox>("AudioMute").IsChecked=true;Pump();
    var audio=(AudioOutput)typeof(MainWindow).GetField("hostAudio",System.Reflection.BindingFlags.NonPublic|System.Reflection.BindingFlags.Instance)!.GetValue(window)!;
    Check(audio.Volume==35,"host volume applied");
    Get<CheckBox>("AudioMute").IsChecked=false;
    Click("AssetsButton");var assets=window.OwnedWindows.OfType<AssetWindow>().Single();
    Check(assets.GetVisualDescendants().OfType<TextBox>().Any(t=>t.Text?.Contains("asset[32]")==true),"asset editor and packed C export");
    assets.Close();Pump();
    window.OpenProject(new SourceProject([new("main.c","int main(void){(*(volatile unsigned char*)0xE100)=0x5A;return 0;}")]){BuildTarget=2,Optimization=1},"app.a8proj");Pump();
    Check(Get<ComboBox>("BuildTarget").SelectedIndex==2&&!Mode("Edited"),"project build settings and A8X target");
    var machine=(Machine)typeof(MainWindow).GetField("machine",System.Reflection.BindingFlags.NonPublic|System.Reflection.BindingFlags.Instance)!.GetValue(window)!;
    Check(machine.IsComputer&&machine.AppLaunchMode,"real A8X scratch session");
    var disk=machine.Computer!.Storage.Inspect().Image!;
    Check(Ahn8.Assembly.DiskImageEditor.Open(disk).List().Any(e=>e.Name=="MYAPP.A8X"),"packaged app installed");
    Fast();Click("Run");
    for(int n=0;n<1500&&Mode("Running");n++){Thread.Sleep(16);Pump();}
    Check(Mode("Halted")&&machine.Peek(0xE100)==0x5A,"F5 actual app loader, execution and return");
    Console.WriteLine("PASS v2.3 Studio default audio/volume, asset editor, project settings, A8X build and real one-click launch");
}
void Release231()
{
    Click("DiskManagerButton");var manager=window.OwnedWindows.OfType<DiskManagerWindow>().Single();
    string path=Path.Combine(AppContext.BaseDirectory,"examples","ahn8-shell-demo.img");
    var disk=Ahn8.Assembly.DiskImageEditor.Open(path);manager.SetDisk(disk,path);Pump();
    T Find<T>(string id) where T:Control=>manager.GetVisualDescendants().OfType<T>().Single(x=>x.Name==id);
    void Press(string id){Find<Button>(id).RaiseEvent(new Avalonia.Interactivity.RoutedEventArgs(Button.ClickEvent));Pump();}
    Find<TextBox>("DiskFilename").Text="DOCS";Press("DiskMkdir");
    var list=Find<ListBox>("DiskFiles");list.SelectedItem=list.Items.Cast<Ahn8.Assembly.DiskImageEditor.FileEntry>().Single(x=>x.Name=="DOCS");Press("DiskEnter");
    Check(disk.CurrentPath=="/DOCS"&&Find<TextBlock>("DiskDetails").Text!.Contains("/DOCS"),"folder entered by manager button");
    Find<TextBox>("DiskFilename").Text="SUB";Press("DiskMkdir");Check(disk.List().Single().Name=="SUB","nested folder created by GUI");
    Press("DiskUp");Check(disk.CurrentPath=="/","GUI parent navigation");
    Check(Find<Button>("DiskUpgrade").IsEnabled,"system upgrade control");
    Console.WriteLine("PASS 2.3.1 Studio Disk Manager: new folder, nested navigation, parent folder, upgrade control");
    // Discard the private staged image without prompting in the test.
    manager.SetDisk(Ahn8.Assembly.DiskImageEditor.Open(path),path);manager.Close();Pump();
}
if(args.Contains("--v231-only")){Release231();window.Close();Pump();return;}
if(args.Contains("--v23-only")){Release23();window.Close();Pump();return;}
if(args.Contains("--v22-only")){Release22();window.Close();Pump();return;}
if(args.Contains("--optimizer-only")){OptimizerDesktop();window.Close();Pump();return;}
if(args.Contains("--math-only")){MathDesktop();window.Close();Pump();return;}
if(args.Contains("--float-only")){FloatingDesktop();window.Close();Pump();return;}
if(args.Contains("--wide-only")){WideDesktop();window.Close();Pump();return;}
Snapshot("ready");
Check(Mode("Ready"), "initial load");
var stepIcon=Get<Button>("Step").GetVisualDescendants().OfType<PathIcon>().Single();
var cStepIcon=Get<Button>("CStep").GetVisualDescendants().OfType<PathIcon>().Single();
Check(stepIcon.Data!=null && cStepIcon.Data!=null &&
    stepIcon.Data.ToString()==cStepIcon.Data.ToString() &&
    stepIcon.IsEffectivelyVisible && cStepIcon.IsEffectivelyVisible,"matching Step and Step C icons");
Console.WriteLine("PASS  Step and Step C share matching visible toolbar icons");
var cEditor = Get<TextEditor>("Editor");
Check(cEditor.Text.Contains("uint8_t terms"),"Initial C source");
Click("CStep");
Check(Get<TextBlock>("StatusLine").Text!.Contains("C line 7"),"Step from boot into main");
Click("CStep");
Check(Get<TextBlock>("StatusLine").Text!.Contains("C line 9"),"Step to locals");
Click("Reset");
cEditor.Focus();
cEditor.CaretOffset = cEditor.Text.IndexOf("return terms",StringComparison.Ordinal);
Gutter(18);
Check(Get<TextBlock>("StatusLine").Text!.Contains("Set breakpoint on fibonacci.c:18"),"click source gutter");
Gutter(18);
Check(Get<TextBlock>("StatusLine").Text!.Contains("Removed breakpoint"),"toggle gutter off");
window.KeyPressQwerty(PhysicalKey.F9,RawInputModifiers.None);
window.KeyReleaseQwerty(PhysicalKey.F9,RawInputModifiers.None);
Pump();
Click("Run");
Check(Get<TextBlock>("StatusLine").Text!.Contains("Breakpoint at"),"C source breakpoint");
Check(Mem().Contains("00 01 01 02 03 05 08 0D  15 22 37 59"),"Fibonacci memory");
Snapshot("c-break");
Click("VariableTab");
Check(Mem().Contains("terms") && Mem().Contains("main") && Mem().Contains("144"),"C live variables");
Snapshot("c-vars");
Click("Run");
Check(Mode("Halted") && Get<TextBlock>("StatusLine").Text!.Contains("main returned 89"),"C result");
Click("BuildTab");
Check(Get<SelectableTextBlock>("Log").Text!.Contains("CALL fn_main"),"generated assembly");
Click("SymbolsTab");
Check(Mem().Contains("terms = 0x8000"),"C globals");
Click("MemoryTab");
Click("TraceTab");
Get<ComboBox>("Examples").SelectedIndex = 4;
Pump();
Click("Run");
for(int i=0; i<120 && Mode("Running"); i++) { Thread.Sleep(20); Pump(); }
Check(Mode("Halted") && Mem().Count(ch=>ch=='*')==31, "C maze");
Snapshot("c-maze");
Click("NewC");
Check(cEditor.Text.Contains("6 * 7"),"New C template");
Click("Run");
Check(Mode("Halted") && Mem().Contains("8000   2A"),"New C result");
Get<ComboBox>("Examples").SelectedIndex=9;
Pump();
Check(Mode("Ready")&&Get<Control>("ProjectBar").IsVisible,"project open");
Get<ComboBox>("ProjectFiles").SelectedIndex=1;
Pump();
Check(cEditor.Text.Contains("uint16_t square"),"select second source");
Gutter(13); // ++calls
Check(Get<TextBlock>("StatusLine").Text!.Contains("Set breakpoint on math.c:13"),"cross-module gutter breakpoint");
Get<ComboBox>("ProjectFiles").SelectedIndex=0;
Pump();
Click("Run");
Check(Mode("Paused")&&cEditor.Text.Contains("uint16_t square"),"break and follow into other file");
Click("VariableTab");
Check(Mem().Contains("calls")&&Mem().Contains("square"),"project debug metadata");
Snapshot("project-break");
Click("ClearBreaks");
Click("Run");
Check(Mode("Halted")&&Get<TextBlock>("StatusLine").Text!.Contains("main returned 30"),"project linked result");
Click("MemoryTab");
Check(Mem().Contains("8000   01 00 04 00 09 00 10 00  19 00 05 00"),"project relocated globals");
Snapshot("project-result");
Click("BuildTab");
Check(Get<SelectableTextBlock>("Log").Text!.Contains("math.c")&&Get<SelectableTextBlock>("Log").Text!.Contains("relocations"),"link map");
Click("TraceTab");
Get<ComboBox>("Examples").SelectedIndex=10;
Pump();
Click("Run");
Check(Mode("Halted")&&Mem().Contains("8000   2A 00"),"ASM multi module GUI");
Console.WriteLine("PASS  clickable gutter, F9, two-file C project, cross-file source breakpoint/follow, relocated variables, link map, two-module ASM project");
Get<ComboBox>("Examples").SelectedIndex=11;
Pump();
Check(Mode("Ready")&&cEditor.Text.Contains("struct Sample"),"extended C example loaded");
Gutter(40);
Check(Get<TextBlock>("StatusLine").Text!.Contains("Set breakpoint on telemetry.c:40"),"telemetry source breakpoint");
Click("Run");
Check(Mode("Paused"),"telemetry paused at return");
Click("VariableTab");
Check(Mem().Contains("last.reading")&&Mem().Contains("samples[1].reading")&&Mem().Contains("history[1]"),"flattened aggregate watches");
Snapshot("telemetry-break");
Gutter(40);
Click("Run");
Check(Mode("Halted")&&Get<TextBlock>("StatusLine").Text!.Contains("main returned 49"),"telemetry result");
Click("MemoryTab");
Snapshot("telemetry-result");
Console.WriteLine("PASS  telemetry example, source breakpoint on aggregate expression, struct member and multidimensional array watches");

Get<ComboBox>("Examples").SelectedIndex = 0;
Pump();
Get<TextBox>("CodeAddr").Text = "loop";
Click("Browse");
Check(Get<TextBlock>("StatusLine").Text!.Contains("Inspecting 1006"), "symbol navigation");
Get<TextBox>("CodeAddr").Text = "2200";
Click("Browse");
Check(Get<Button>("Code2200").IsVisible, "arbitrary address");
Click("GoPc");
Get<TextBox>("CodeAddr").Text = "";
Fast();
Click("Code100C");
Click("Run");
Check(Get<TextBlock>("StatusLine").Text!.Contains("Breakpoint at 100C"), "break at store");
Snapshot("breakpoint");
Click("Step");
Check(Mem().Contains("8000   06"), "expected RAM write");
Click("BusTab");
Check(Get<SelectableTextBlock>("Log").Text!.Contains("8000       06"), "expected bus write");
Snapshot("store");
Click("Run");
Check(Mode("Halted"), "countdown halt");
Click("SymbolsTab");
Check(Mem().Contains("RESULT = 0x8000"), "symbols");
Click("MemoryTab");
Click("Reset");
Check(Mode("Ready") && Mem().Contains("8000   06"), "reset must retain RAM");
Get<ComboBox>("Examples").SelectedIndex = 1;
Pump();
Click("Run");
Check(Mode("Halted") && Get<TextBlock>("Counter").Text!.StartsWith("10 "), "service example");
Click("StackTab");
Check(Mem().Contains("E000"), "restored SP");
Get<ComboBox>("Examples").SelectedIndex = 2;
Pump();
Click("Run");
Check(Mode("Halted"), "irq demo halt");
Click("NmiButton");
Click("Run");
Click("MemoryTab");
Check(Mode("Halted") && Mem().Contains("8000   01"), "NMI handler");
Click("IrqButton");
Click("Step");
Click("IrqButton");
Click("Run");
Check(Mode("Halted") && Mem().Contains("8000   01 01"), "IRQ handler");
var editor=Get<TextEditor>("Editor");
editor.Text = "LDI R9,0";
Pump();
Check(!Get<Button>("Run").IsEnabled, "stale source ran");
Click("Assemble");
Check(Get<TextBlock>("StatusLine").Text!.Contains("Line 1"), "missing diagnostic");
editor.Text = ".word entry\n.org 0x2000\nentry: LDI R1,0x77\nST [0x8000],R1\nHALT";
Click("Assemble");
Click("Run");
Check(Mode("Halted") && Mem().Contains("8000   77"), "new assembly");
editor.Text = ".word bad\n.org 0x1234\nbad: .byte 0xFF";
Click("Assemble");
Click("Step");
Check(Mode("Fault") && !Get<Button>("Run").IsEnabled, "illegal stop");
Click("Reset");
Check(Mode("Ready"), "fault recovery");
editor.Text = "spin: JR spin";
Click("Assemble");
Click("Run");
Check(Mode("Running"), "loop running");
Click("Run");
Check(Mode("Paused"), "pause loop");

Console.WriteLine("PASS  desktop load, breakpoint, step, bus, memory, reset, examples, NMI, IRQ, invalid source, reassembly and run/pause");

Console.WriteLine("PASS  C startup, F9 line breakpoint, Step C, Fibonacci, live variables, assembly, symbols, maze and New C");
var w2 = RegressionWindow();
w2.Show();
window=w2;
Pump();
editor=Get<TextEditor>("Editor");
editor.Text="int main(void) {\n    return nope;\n}";
Pump();
Click("Run");
Check(Mode("Edited") && Get<TextBlock>("StatusLine").Text!.Contains("Line 2") && !Get<Button>("Export").IsEnabled, "C diagnostics");
editor.Text="int main(void){return 84 / 2;}";
Pump();
Click("Run");
Check(Mode("Halted") && Get<TextBlock>("StatusLine").Text!.Contains("main returned 42"),"C compile and run after edit");
editor.Text="int main(void){int x=0;return 7 / x;}";
Pump();
Click("Run");
Check(Mode("Fault") && Get<TextBlock>("StatusLine").Text!.Contains("division by zero"),"C division trap");
Console.WriteLine("PASS  C edit, diagnostic line, recovery, run after edit and arithmetic trap");

var w3=RegressionWindow();
w3.Show();
window=w3;
Pump();
editor=Get<TextEditor>("Editor");
Gutter(12);
Gutter(13);
editor.Text="\n"+editor.Text;
Pump();
Click("Assemble");
Gutter(13);
Check(Get<TextBlock>("StatusLine").Text!.Contains("Removed breakpoint"),"relocated first breakpoint");
Gutter(14);
Check(Get<TextBlock>("StatusLine").Text!.Contains("Removed breakpoint"),"relocated second breakpoint");
Click("Run");
Check(Mode("Halted")&&Get<TextBlock>("StatusLine").Text!.Contains("main returned 89"),"run after moving breakpoints");
Console.WriteLine("PASS  adjacent source breakpoints rebase after line insertion and bind again at build");

var w4=RegressionWindow();
w4.Show();window=w4;Pump();
var speed=Get<ComboBox>("Speed");
Check(speed.Items.Count==ExecutionPacer.Rates.Length&&ExecutionPacer.Rates.Contains(500)&&ExecutionPacer.Rates.Contains(10000),"intermediate execution speeds");
var pacing=new ExecutionPacer();
Check(pacing.Budget(500,0.02)==10&&pacing.Budget(2500,0.02)==50,"intermediate instruction credit");
pacing.Reset();
Check(pacing.Budget(5,0.1)==0&&pacing.Budget(5,0.1)==1&&pacing.Budget(0,0.001)==12000,"fractional and full speed budgets");
var colors=CSourceColors.Analyze("Packet p; p.mode=MODE_TEXT; p->count=1; // MODE_TEXT",[
    "typedef enum { MODE_TEXT=1, MODE_COUNT } Mode; typedef struct Packet {Mode mode; int count;} Packet;"]);
string colorText="Packet p; p.mode=MODE_TEXT; p->count=1; // MODE_TEXT";
Check(colors.Any(c=>c.Color==CIdentifierColor.StructType&&colorText.Substring(c.Offset,c.Length)=="Packet")&&
    colors.Count(c=>c.Color==CIdentifierColor.StructField)==2&&colors.Count(c=>c.Color==CIdentifierColor.EnumValue)==1,"project-aware semantic highlights");
Get<ComboBox>("Examples").SelectedIndex=12;
Pump();
Check(Mode("Ready")&&Get<Control>("ProjectBar").IsVisible,"runtime project loaded");
var picker=Get<ComboBox>("ProjectFiles");
picker.SelectedIndex=1;Pump();
Check(Get<TextBlock>("SourceTitle").Text=="C header"&&Get<TextEditor>("Editor").Text.Contains("packet_score"),"header editor");
Gutter(18);
Check(Get<TextBlock>("StatusLine").Text!.Contains("Set breakpoint on packet.h:18"),"header breakpoint across module copies");
picker.SelectedIndex=0;Pump();
Click("Run");
for(int i=0;i<100&&Mode("Running");i++){Thread.Sleep(10);Pump();}
Check(Mode("Paused")&&Get<TextEditor>("Editor").Text.Contains("packet_score"),"execution follows header breakpoint");
Snapshot("runtime-header");
Gutter(18);
Click("Run");
for(int i=0;i<100&&Mode("Running");i++){Thread.Sleep(10);Pump();}
Check(Mode("Halted")&&Get<TextBlock>("StatusLine").Text!.Contains("main returned 42"),"runtime result");
picker.SelectedIndex=2;Pump();
Snapshot("runtime-colors");
picker.SelectedIndex=1;Pump();
Click("RenameSource");
var dialog=window.OwnedWindows.Single(w=>w.Name=="RenameDialog");
var renameInput=dialog.GetVisualDescendants().OfType<TextBox>().Single(t=>t.Name=="RenameInput");
renameInput.Text="shared.h";
var renameConfirm=dialog.GetVisualDescendants().OfType<Button>().Single(t=>t.Name=="RenameConfirm");
renameConfirm.RaiseEvent(new Avalonia.Interactivity.RoutedEventArgs(Button.ClickEvent));
Pump();
Check(picker.Items.Cast<string>().Contains("shared.h")&&Mode("Edited"),"rename header UI");
picker.SelectedIndex=0;Pump();
Check(Get<TextEditor>("Editor").Text.Contains("#include \"shared.h\""),"renamed include UI");
Click("AddHeader");
Check(picker.Items.Cast<string>().Any(n=>n.StartsWith("module")&&n.EndsWith(".h"))&&Get<TextBlock>("SourceTitle").Text=="C header","add header UI");
Click("Assemble");
Check(Mode("Ready"),"rebuild after rename and new header");
Click("Run");
for(int i=0;i<100&&Mode("Running");i++){Thread.Sleep(10);Pump();}
Check(Mode("Halted")&&Get<TextBlock>("StatusLine").Text!.Contains("main returned 42"),"renamed project executed");
Console.WriteLine("PASS  intermediate timing credits, enum/record/member colors, header source breakpoint/follow, rename and automatic include rewrite, add header and rebuild");

// Exercise the actual editor controls and keyboard shortcuts, not just model code.
var w5=RegressionWindow();w5.Show();window=w5;Pump();
Get<ComboBox>("Examples").SelectedIndex=11;Pump();
Gutter(40);Click("Run");Check(Mode("Paused"),"v0.7 telemetry paused");
Click("VariableTab");
var structRow=Get<StackPanel>("MemoryRows").Children.OfType<TextBlock>().First(t=>t.IsVisible&&t.Text!.Contains("last = {"));
void ClickText(TextBlock t)
{
    Pump();var p=t.TranslatePoint(new Point(Math.Min(t.Bounds.Width/2,120),t.Bounds.Height/2),window)!.Value;
    window.MouseMove(p);window.MouseDown(p,MouseButton.Left);window.MouseUp(p,MouseButton.Left);Pump();
}
Check(Mem().Contains("last.reading = 20"),"structured member values");
ClickText(structRow);Check(!Mem().Contains("last.reading"),"collapse struct");
structRow=Get<StackPanel>("MemoryRows").Children.OfType<TextBlock>().First(t=>t.IsVisible&&t.Text!.Contains("last = {"));
ClickText(structRow);Check(Mem().Contains("last.reading = 20"),"expand struct");
Snapshot("typed-variables");
Click("WatchTab");
void Watch(string exp)
{
    Get<TextBox>("WatchInput").Text=exp;
    Click("AddWatch");
}
Watch("last.reading");Watch("samples[1].reading");Watch("history[1][2] + totals[0]");Watch("STORE + 1");Watch("samples[9].reading");
Check(Mem().Contains("last.reading = 20")&&Mem().Contains("samples[1].reading = -3")&&Mem().Contains("history[1][2] + totals[0] = 38")&&
    Mem().Contains("STORE + 1 = 2")&&Mem().Contains("Array index out of bounds"),"watch UI values and diagnostic");
Click("RemoveWatch");Check(!Mem().Contains("samples[9]"),"remove selected watch");
Click("StatsTab");
Check(Get<SelectableTextBlock>("Log").Text!.Contains("Machine stack")&&Get<SelectableTextBlock>("Log").Text!.Contains(".bss (static RAM)")&&
    Get<SelectableTextBlock>("Log").Text!.Contains("Optimization    O1"),"live build stats");
Snapshot("watch-stats");
Click("Reset");
Check(Get<SelectableTextBlock>("Log").Text!.Contains("0 B peak"),"peak reset");
Get<ComboBox>("Optimizer").SelectedIndex=0;Pump();Check(Mode("Edited"),"optimization invalidates build");
Click("Assemble");
Check(Get<SelectableTextBlock>("Log").Text!.Contains("Optimization    O0"),"build O0 selection");
Console.WriteLine("PASS  expandable structs, typed watches, read-only errors, watch removal, build statistics, peak reset and optimization selector");

var w6=RegressionWindow();w6.Show();window=w6;Pump();
string outputRoot=Path.Combine(Path.GetTempPath(),"ahn8-desktop-"+Guid.NewGuid().ToString("N"));
Directory.CreateDirectory(outputRoot);
try
{
    var model=new Ahn8.Compiler.SourceProject([
        new("main.c","int twice(int x);\nint answer;\nint main(void)\n{\n    int n=20;\n    answer=twice(n);\n    return answer+2;\n}\n"),
        new("math.c","int twice(int x)\n{\n    int y=x+x;\n    return y;\n}\n")]);
    string path=Path.Combine(outputRoot,"demo.a8proj");File.WriteAllText(path,model.Serialize());
    window.OpenProject(model,"demo.a8proj",path);Pump();
    Click("StatsTab");
    string buildDir=Path.Combine(outputRoot,"demo.build");
    string latest=Path.Combine(buildDir,File.ReadAllText(Path.Combine(buildDir,"latest.txt")).Trim());
    Check(File.Exists(Path.Combine(latest,"image.bin"))&&File.ReadAllText(Path.Combine(latest,"project.a8proj"))==(model with { BuildTarget=Get<ComboBox>("BuildTarget").SelectedIndex, Optimization=Get<ComboBox>("Optimizer").SelectedIndex }).Serialize()&&Directory.GetFiles(Path.Combine(latest,"modules"),"*.a8o").Length==2&&
        Get<Button>("OutputFolder").IsEnabled,"on-disk project build output");
    void KeyStroke(PhysicalKey key)
    {window.KeyPressQwerty(key,RawInputModifiers.None);window.KeyReleaseQwerty(key,RawInputModifiers.None);Pump();}
    Get<ComboBox>("ProjectFiles").SelectedIndex=0;Pump();Gutter(6);Click("Run");Check(Mode("Paused"),"call line breakpoint");
    Gutter(6);Get<TextEditor>("Editor").Focus();
    KeyStroke(PhysicalKey.F10);
    Check(Get<TextBlock>("StatusLine").Text!.Contains("C line 7")&&Get<TextEditor>("Editor").Text.Contains("answer=twice"),"F10 step over cross-file call");
    Click("WatchTab");Watch("answer");Check(Mem().Contains("answer = 40"),"step over evaluated caller result");
    string before=Get<TextBlock>("Counter").Text!;
    KeyStroke(PhysicalKey.F12);
    Check(int.Parse(Get<TextBlock>("Counter").Text!.Split(' ')[0].Replace(",",""))==int.Parse(before.Split(' ')[0].Replace(",",""))+1,"F12 single boundary");
    Click("Reset");Get<ComboBox>("ProjectFiles").SelectedIndex=0;Pump();Gutter(6);Click("Run");Gutter(6);Get<TextEditor>("Editor").Focus();
    KeyStroke(PhysicalKey.F11);
    Check(Get<TextEditor>("Editor").Text.Contains("int y=x+x")&&Get<TextBlock>("StatusLine").Text!.Contains("C line"),"F11 step into callee");
    Snapshot("step-into");
    Click("Reset");Get<ComboBox>("ProjectFiles").SelectedIndex=1;Pump();Gutter(3);Get<ComboBox>("ProjectFiles").SelectedIndex=0;Pump();Gutter(6);Click("Run");Gutter(6);Get<TextEditor>("Editor").Focus();
    KeyStroke(PhysicalKey.F10);
    Check(Get<TextBlock>("StatusLine").Text!.Contains("Breakpoint at")&&Get<TextEditor>("Editor").Text.Contains("int y=x+x"),"step over honors callee breakpoint");
    Click("ClearBreaks");
    Click("Run");Check(Mode("Halted")&&Get<TextBlock>("StatusLine").Text!.Contains("main returned 42"),"step sequence program result");
    Click("StatsTab");
    Snapshot("project-stats");
}
finally {Directory.Delete(outputRoot,true);}
Console.WriteLine("PASS  project writes build files beside saved project, F10 cross-module step over, F11 step into, F12 one instruction, step over honors inner breakpoint");

var w7=RegressionWindow();w7.Show();window=w7;Pump();
Get<ComboBox>("MachineProfile").SelectedIndex=1;Pump();
Check(Get<TextBlock>("SystemSummary").Text!.Contains("Bank 00"),"Computer profile selected");
Get<ComboBox>("Examples").SelectedIndex=13;Pump();
Check(Mode("Ready"),"banked C example builds");
Fast();Click("Run");
for(int i=0;i<200&&!Mode("Halted");i++){Thread.Sleep(16);Pump();}
Check(Mode("Halted")&&Get<TextBlock>("StatusLine").Text!.Contains("main returned 256"),"banked C example result");
Check(Mem().Contains("80 00 5A A6 FF 5A"),"banked C result bytes");
Get<ComboBox>("MemorySource").SelectedIndex=3;Pump();
Get<ComboBox>("PhysicalBank").SelectedIndex=6;Pump();
Get<TextBox>("Address").Text="0120";Click("Jump");
Check(Mem().Contains("00 00 00 A6"),"physical bank 6 inspection");
Get<ComboBox>("PhysicalBank").SelectedIndex=5;Pump();
Check(Mem().Contains("00 00 00 5A"),"physical bank 5 inspection");
Snapshot("computer-banks");
Click("Reset");
Check(Mem().Contains("00 00 00 5A")&&Get<TextBlock>("SystemSummary").Text!.Contains("Bank 00"),"warm reset retains physical bank, resets selector");
Get<ComboBox>("MachineProfile").SelectedIndex=0;Pump();
Check(!Get<StackPanel>("SystemMemoryBar").IsVisible&&Get<TextBlock>("SystemSummary").Text!.Contains("Flat 64 KiB"),"legacy profile restored");
Console.WriteLine("PASS  M8B.1 Studio profile toggle, compiled C bank test, physical bank inspection, warm reset, CPU-only fallback");

var w8=RegressionWindow();w8.Show();window=w8;Pump();
Get<ComboBox>("Examples").SelectedIndex=14;Pump();
Check(Mode("Ready")&&Get<ComboBox>("MachineProfile").SelectedIndex==1,"Starport demo auto-selects computer");
var video=window.OwnedWindows.OfType<VideoWindow>().Single();
T Vid<T>(string name) where T:Control => video.GetVisualDescendants().OfType<T>().First(x=>x.Name==name);
void VideoClick(string name)
{
    Vid<Button>(name).RaiseEvent(new Avalonia.Interactivity.RoutedEventArgs(Button.ClickEvent));
    Pump();
}
var videoScreen=Vid<Image>("VideoScreen");
var videoBezel=Vid<Border>("VideoBezel");
Check(videoScreen.Stretch==Avalonia.Media.Stretch.Uniform&&double.IsNaN(videoScreen.Width)&&double.IsNaN(videoScreen.Height),"responsive uniform video presentation");
Check(!video.GetVisualDescendants().Any(x=>x is Control c&&(c.Name=="VideoDisplaySize"||c.Name=="VideoDisplayScroll")),"no fixed-size selector or video scroll viewport");
void CheckVideoFit()
{
    var available=videoBezel.Bounds.Size;
    var actual=videoScreen.Bounds.Size;
    Check(actual.Width>0&&actual.Height>0&&actual.Width<=available.Width&&actual.Height<=available.Height,"video fits bezel");
    // Image may occupy the entire layout slot; Uniform preserves the drawn aspect ratio.
    Check(Math.Abs(actual.Width-(available.Width-18))<2||Math.Abs(actual.Height-(available.Height-18))<2,"video fills available layout dimension");
}
CheckVideoFit();
video.Width=900;video.Height=600;Pump();CheckVideoFit();
video.Width=1110;video.Height=690;Pump();CheckVideoFit();
Fast();VideoClick("VideoRun");
for(int i=0;i<200&&!Mode("Halted");i++){Thread.Sleep(16);Pump();}
Check(Mode("Halted"),"Starport reaches HALT");
Check(Vid<TextBlock>("VideoInfo").Text!.Contains("TILE")&&Vid<TextBlock>("VideoInfo").Text!.Contains("FRAME 6"),"video register view and exact demo frames");
if(args.Length!=0)
{
    using var bitmap=video.CaptureRenderedFrame()??throw new Exception("No VDP frame");
    bitmap.Save(Path.Combine(args[0],"starport-display.png"));
}
Vid<TabControl>("VideoTabs").SelectedIndex=1;Pump();
Check(Vid<Image>("PatternAtlas").IsEffectivelyVisible,"pattern atlas");
if(args.Length!=0)
{
    using var bitmap=video.CaptureRenderedFrame()??throw new Exception("No VDP patterns frame");
    bitmap.Save(Path.Combine(args[0],"starport-patterns.png"));
}
Vid<TabControl>("VideoTabs").SelectedIndex=2;Pump();
Check(Vid<SelectableTextBlock>("SpriteDump").Text!.Contains("152"),"sprite table inspector");
Vid<TabControl>("VideoTabs").SelectedIndex=0;Pump();
string paused=Vid<TextBlock>("VideoInfo").Text!;
Thread.Sleep(30);Pump();Check(Vid<TextBlock>("VideoInfo").Text==paused,"pause freezes raster");
Vid<CheckBox>("VideoContinueHalt").IsChecked=true;Pump();
VideoClick("VideoRun");Thread.Sleep(30);Pump();VideoClick("VideoRun");
Check(Vid<TextBlock>("VideoInfo").Text!=paused&&Mode("Halted"),"HALT device run and Pause");
video.Close();Pump();Check(!window.OwnedWindows.OfType<VideoWindow>().Any(),"video closes safely");
Console.WriteLine("PASS  M8B.2 Starport demo, automatic Computer mode, live display, VRAM/palette/pattern/sprite views, HALT continuation and pause");

Get<ComboBox>("Examples").SelectedIndex=16;Pump();
Check(Mode("Ready")&&Get<ComboBox>("MachineProfile").SelectedIndex==1,"FM music demo auto-selects computer and assembles");
var audio=window.OwnedWindows.OfType<AudioWindow>().Single();
var audioInfo=audio.GetVisualDescendants().OfType<SelectableTextBlock>().Single(x=>x.Name=="AudioInfo");
Check(audioInfo.Text!.Contains("V0")&&audioInfo.Text!.Contains("V7")&&audioInfo.Text!.Contains("NOISE"),"eight audio voice inspectors and noise");
string audioPaused=audioInfo.Text!;Thread.Sleep(30);Pump();Check(audioInfo.Text==audioPaused,"paused audio inspector stable");
audio.Close();Pump();Check(!window.OwnedWindows.OfType<AudioWindow>().Any(),"audio window closes safely");
Get<ComboBox>("Examples").SelectedIndex=17;Pump();
Check(Mode("Ready")&&window.OwnedWindows.OfType<AudioWindow>().Any(),"C tone demo builds and opens audio inspector");
window.OwnedWindows.OfType<AudioWindow>().Single().Close();Pump();
Console.WriteLine("PASS M8B.3 audio examples, Computer profile, voice inspectors, pause and window lifetime (native playback excluded)");

Get<ComboBox>("Examples").SelectedIndex=19;Pump();
Check(Mode("Ready")&&Get<Button>("TimingButton").IsVisible,"Timer demo available");
var timing=window.OwnedWindows.OfType<TimingWindow>().Single();
var timerInfo=timing.GetVisualDescendants().OfType<SelectableTextBlock>().Single(x=>x.Name=="TimingInfo");
Check(timerInfo.Text!.Contains("T0")&&timerInfo.Text.Contains("T3")&&timerInfo.Text.Contains("PIC RAW"),"timer inspector all devices");
Fast();Click("Run");
var performance=timing.GetVisualDescendants().OfType<TextBlock>().Single(x=>x.Name=="TimingPerformance");
for(int i=0;i<25&&!performance.Text!.Contains("MHz actual");i++){Thread.Sleep(20);Pump();}
Check(performance.Text!.Contains("MHz actual")&&Mode("Running"),"live performance updates while CPU waits for IRQ");
Click("Run");Check(!Mode("Running"),"manual pause joins Computer worker");
string stopped=timerInfo.Text!;Thread.Sleep(40);Pump();Check(timerInfo.Text==stopped,"timer ticks freeze on explicit pause");
Click("Run");
for(int i=0;i<500&&!Get<TextBlock>("StatusLine").Text!.StartsWith("HALT");i++){Thread.Sleep(16);Pump();}
Check(Mode("Halted")&&Get<TextBlock>("StatusLine").Text!.StartsWith("HALT"),"periodic IRQs resume HALT and demo finishes");
Check(timerInfo.Text!.Contains("MASK=0000")&&timerInfo.Text.Contains("1,200"),"timer example clears PIC and stops at 1.2 seconds");
string finalTim=timerInfo.Text!;Thread.Sleep(30);Pump();Check(timerInfo.Text==finalTim,"paused timer/PIC inspector freezes");
if(args.Length!=0){using var image=timing.CaptureRenderedFrame()??throw new Exception("No timing frame");image.Save(Path.Combine(args[0],"timers-pic.png"));}
timing.Close();Pump();
Get<ComboBox>("Examples").SelectedIndex=18;Pump();
Check(Mode("Ready")&&window.OwnedWindows.OfType<AudioWindow>().Any()&&window.OwnedWindows.OfType<VideoWindow>().Any(),"Neon Orbit included and opens both inspectors");
foreach(var child in window.OwnedWindows.ToArray())child.Close();
window.Close();Pump();
Console.WriteLine("PASS  M8B.4 timer/PIC inspector, IRQ demo completion, pause freeze and combined audio/graphics sample");
WorkerTests.Run();
PlayModeTests.Run();

InputHostTests.Run();
var wi=RegressionWindow();wi.Show();window=wi;Pump();
Get<ComboBox>("Examples").SelectedIndex=20;Pump();
Check(Mode("Ready")&&Get<Button>("InputButton").IsVisible,"Input Quest auto-selects Computer and builds");
var iw=window.OwnedWindows.OfType<InputWindow>().Single();
var vw=window.OwnedWindows.OfType<VideoWindow>().Single();
T InputControl<T>(string name) where T:Control=>iw.GetVisualDescendants().OfType<T>().Single(x=>x.Name==name);
var ii=InputControl<SelectableTextBlock>("InputInfo");
Check(ii.Text!.Contains("FIFO=00/32")&&ii.Text.Contains("P2:"),"new input inspector and non-consuming FIFO");
InputControl<TextBox>("RawKeyboardBytes").Text="1C F0 1C";
InputControl<Button>("InjectKeyboard").RaiseEvent(new Avalonia.Interactivity.RoutedEventArgs(Button.ClickEvent));Pump();
Check(ii.Text!.Contains("FIFO=03/32")&&ii.Text.Contains("1C F0 1C"),"raw keyboard injection UI");
var capture=vw.GetVisualDescendants().OfType<CheckBox>().Single(x=>x.Name=="VideoCapture");
Check(capture.IsChecked==true,"demo automatically enables video keyboard capture");
capture.Focus();Pump();
vw.KeyPressQwerty(PhysicalKey.ArrowRight,RawInputModifiers.None);Pump();
vw.KeyReleaseQwerty(PhysicalKey.ArrowRight,RawInputModifiers.None);Pump();
iw.Refresh();Pump();
Check(ii.Text!.Contains("E0 74 E0 F0 74")&&ii.Text.Contains("FIFO=08/32"),"actual preview physical key down/up routes extended scancodes");
InputControl<CheckBox>("VirtualPad2").IsChecked=true;InputControl<CheckBox>("Pad2Up").IsChecked=true;Pump();
Check(ii.Text!.Contains("latest=0010"),"virtual pad reports latest state before guest poll");
Fast();Click("Run");
for(int j=0;j<80&&!ii.Text!.Contains("P2: 0010");j++){Thread.Sleep(16);Pump();}
Check(Mode("Running")&&ii.Text!.Contains("P2: 0010"),"live sampling of second gamepad in running demo");
InputControl<CheckBox>("Pad2Up").IsChecked=false;
InputControl<CheckBox>("Pad2Start").IsChecked=true;InputControl<CheckBox>("Pad2Select").IsChecked=true;Pump();
for(int j=0;j<120&&!Mode("Halted");j++){Thread.Sleep(16);Pump();}
Check(Mode("Halted")&&Get<TextBlock>("StatusLine").Text!.StartsWith("HALT"),"gamepad exits interactive demo cleanly");
if(args.Length!=0)
{
    using var inputImage=iw.CaptureRenderedFrame()??throw new Exception("No input inspector frame");inputImage.Save(Path.Combine(args[0],"input-inspector.png"));
    using var questImage=vw.CaptureRenderedFrame()??throw new Exception("No input game frame");questImage.Save(Path.Combine(args[0],"input-quest.png"));
}
Get<ComboBox>("MachineProfile").SelectedIndex=0;Pump();
Check(!Get<Button>("InputButton").IsVisible&&!window.OwnedWindows.OfType<InputWindow>().Any(),"CPU-only closes input inspector");
window.Close();Pump();
Console.WriteLine("PASS  M8B.5 headless Input Quest UI, raw keyboard injection, physical preview events, virtual pad controls, live polling, terminal HALT and CPU-only cleanup");

var ws=RegressionWindow();ws.Show();window=ws;Pump();
Get<ComboBox>("Examples").SelectedIndex=21;Pump();
Check(Mode("Ready")&&Get<Button>("StorageButton").IsVisible,"Storage example builds in Computer mode");
var sw=window.OwnedWindows.OfType<StorageWindow>().Single();
T StorageControl<T>(string name) where T:Control=>sw.GetVisualDescendants().OfType<T>().Single(x=>x.Name==name);
Check(StorageControl<SelectableTextBlock>("StorageInfo").Text!.Contains("no image mounted"),"storage no-media inspector");
Check(StorageControl<CheckBox>("StorageWritable").IsChecked==false,"read-only mount is default");
Check(StorageControl<SelectableTextBlock>("StorageBuffer").Text!.Contains("F600")&&StorageControl<SelectableTextBlock>("StorageBuffer").Text!.Contains("F7F0"),"full 512-byte buffer inspector");
StorageControl<TextBox>("StorageInitLatency").Text="25";
StorageControl<Button>("StorageLatency").RaiseEvent(new Avalonia.Interactivity.RoutedEventArgs(Button.ClickEvent));Pump();
StorageControl<Button>("StorageTimeout").RaiseEvent(new Avalonia.Interactivity.RoutedEventArgs(Button.ClickEvent));Pump();
// Separate real media test: constructor and controls hold coherent snapshots.
string disk=Path.Combine(Path.GetTempPath(),"ahn8-ui-"+Guid.NewGuid().ToString("N")+".img");
StorageDevice.CreateImage(disk,32);
try
{
    var model=new Machine();model.SelectProfile(true);model.Computer!.Storage.Mount(disk);
    var inspector=new StorageWindow(model,()=>{},()=>{},()=>{});inspector.Show();Pump();
    var st=inspector.GetVisualDescendants().OfType<SelectableTextBlock>().Single(x=>x.Name=="StorageInfo");
    Check(st.Text!.Contains("Physical sectors: 32")&&st.Text.Contains("READ-ONLY"),"mounted image shown with safe permissions");
    model.Computer!.Bus.Write(0xF500,1);model.Computer.Clock.AdvanceIdle(40000);
    inspector.Refresh();Pump();
    Check(st.Text!.Contains("Capacity: 32")&&st.Text.Contains("READY"),"virtual INIT displayed");
    if(args.Length!=0){using var image=inspector.CaptureRenderedFrame()??throw new Exception("No storage inspector frame");image.Save(Path.Combine(args[0],"storage-inspector.png"));}
    inspector.GetVisualDescendants().OfType<Button>().Single(x=>x.Name=="StorageEject").RaiseEvent(new Avalonia.Interactivity.RoutedEventArgs(Button.ClickEvent));Pump();
    Check(st.Text!.Contains("no image mounted"),"eject button");
    inspector.Close();model.Computer.Dispose();
}
finally{File.Delete(disk);}
Get<ComboBox>("Examples").SelectedIndex=22;Pump();
Check(Mode("Ready"),"C storage example compiles in Studio");
Get<ComboBox>("Examples").SelectedIndex=23;Pump();
Check(Mode("Ready")&&window.OwnedWindows.OfType<VideoWindow>().Any(),"Ion Sentinel source assembles and opens video");
Get<ComboBox>("MachineProfile").SelectedIndex=0;Pump();
Check(!Get<Button>("StorageButton").IsVisible&&!window.OwnedWindows.OfType<StorageWindow>().Any(),"CPU-only closes storage inspector");
window.Close();Pump();
Console.WriteLine("PASS  M8B.6 headless storage UI, media display, INIT, safe mount default, latency/injection, eject, C/ASM demos, Ion Sentinel and profile cleanup");

var wb=RegressionWindow();wb.Show();window=wb;Pump();
Get<ComboBox>("Examples").SelectedIndex=24;Pump();
Check(Mode("Ready")&&Get<Button>("GpioButton").IsVisible&&Get<Button>("MonitorButton").IsVisible,"GPIO example and monitor available");
var gw=window.OwnedWindows.OfType<GpioWindow>().Single();
var mw=window.OwnedWindows.OfType<SystemMonitorWindow>().Single();
T GC<T>(string name) where T:Control=>gw.GetVisualDescendants().OfType<T>().Single(x=>x.Name==name);
T MC<T>(string name) where T:Control=>mw.GetVisualDescendants().OfType<T>().Single(x=>x.Name==name);
Check(MC<SelectableTextBlock>("MonitorMemory").Text!.Contains("512 KiB"),"default expansion profile");
Fast();Click("Run");
var gi=GC<SelectableTextBlock>("GpioInfo");
for(int j=0;j<100&&!gi.Text!.Contains("DIR=F0");j++){Thread.Sleep(16);Pump();}
Check(gi.Text!.Contains("DIR=F0")&&Mode("Running"),"GPIO guest running, input/output directions");
GC<CheckBox>("GpioExternal0").IsChecked=true;GC<CheckBox>("GpioExternal2").IsChecked=true;Pump();
for(int j=0;j<100&&!gi.Text!.Contains("OUT=50");j++){Thread.Sleep(16);Pump();}
Check(gi.Text!.Contains("OUT=50")&&gi.Text.Contains("IN=55")&&GC<TextBlock>("GpioLevel4").Text=="1"&&GC<TextBlock>("GpioLevel6").Text=="1","IRQ-driven switches and LED display");
Click("Run");Check(!Mode("Running"),"pause GPIO guest");
if(args.Length!=0)
{
    using var gpioImage=gw.CaptureRenderedFrame()??throw new Exception("No GPIO frame");gpioImage.Save(Path.Combine(args[0],"gpio-panel.png"));
    using var monitorImage=mw.CaptureRenderedFrame()??throw new Exception("No monitor frame");monitorImage.Save(Path.Combine(args[0],"system-monitor.png"));
}
MC<ComboBox>("MonitorBankProfile").SelectedIndex=1;Pump();
Check(!MC<Button>("MonitorApply").IsEnabled,"cold boot needs confirmation");
MC<CheckBox>("MonitorConfirmColdBoot").IsChecked=true;Pump();
Check(MC<Button>("MonitorApply").IsEnabled,"confirmed cold boot enabled");
MC<Button>("MonitorApply").RaiseEvent(new Avalonia.Interactivity.RoutedEventArgs(Button.ClickEvent));Pump();
Check(MC<SelectableTextBlock>("MonitorMemory").Text!.Contains("1024 KiB")&&Get<ComboBox>("PhysicalBank").Items.Count==256,"expanded memory GUI and cold boot");
Get<ComboBox>("MemorySource").SelectedIndex=3;Get<ComboBox>("PhysicalBank").SelectedIndex=255;Pump();
Fast();Click("Run");Thread.Sleep(50);Pump();Check(Mode("Running"),"bank FF snapshot while worker running");Click("Run");
Get<ComboBox>("Examples").SelectedIndex=25;Pump();Check(Mode("Ready"),"C GPIO mirror builds");
Get<ComboBox>("MachineProfile").SelectedIndex=0;Pump();
Check(!Get<Button>("GpioButton").IsVisible&&!window.OwnedWindows.OfType<SystemMonitorWindow>().Any(),"CPU-only closes GPIO and monitor");
window.Close();Pump();
Console.WriteLine("PASS  M8B.7 GPIO IRQ panel, external switches, LED lamps, monitor, confirmed 1 MiB cold boot, bank FF while running, C demo and profile cleanup");

var wg=RegressionWindow();wg.Show();window=wg;Pump();
Get<ComboBox>("Examples").SelectedIndex=26;Pump();
Check(Mode("Ready")&&Get<Button>("VideoButton").IsVisible&&Get<Button>("AudioButton").IsVisible,"Aster Trail C build and Computer profile");
var trailVideo=window.OwnedWindows.OfType<VideoWindow>().Single();
Check(window.OwnedWindows.OfType<AudioWindow>().Any()&&window.OwnedWindows.OfType<InputWindow>().Any(),"Aster Trail video/audio/input inspectors");
Check(trailVideo.GetVisualDescendants().OfType<CheckBox>().Any(x=>x.IsChecked==true),"Aster Trail keyboard capture");
Fast();Click("Run");
Thread.Sleep(60);Pump();Check(Mode("Running"),"Aster Trail guest runs");
Click("Run");Check(!Mode("Running"),"Aster Trail pause");
wg.Close();Pump();
Console.WriteLine("PASS  Aster Trail Studio example C compilation, auto Computer profile, video/audio/input opening, capture and execution");

var bootWindow=RegressionWindow();bootWindow.Show();window=bootWindow;Pump();
Get<ComboBox>("Examples").SelectedIndex=27;Pump();
Check(Mode("Ready")&&Get<Button>("VideoButton").IsVisible&&Get<Button>("StorageButton").IsVisible,"boot example assembles in Computer mode");
var bootVideo=window.OwnedWindows.OfType<VideoWindow>().Single();
var bootStorage=window.OwnedWindows.OfType<StorageWindow>().Single();
var bootMonitor=window.OwnedWindows.OfType<SystemMonitorWindow>().Single();
var bootInfo=bootStorage.GetVisualDescendants().OfType<SelectableTextBlock>().Single(x=>x.Name=="StorageInfo");
var bootCpu=bootMonitor.GetVisualDescendants().OfType<SelectableTextBlock>().Single(x=>x.Name=="MonitorCpu");
Check(bootInfo.Text!.Contains("ahn8-boot-demo.img")&&bootInfo.Text.Contains("READ-ONLY"),"boot disk automatically mounted read-only");
Check(bootVideo.GetVisualDescendants().OfType<CheckBox>().Any(x=>x.IsChecked==true),"boot keyboard capture");
Fast();Click("Run");
for(int j=0;j<160&&!bootCpu.Text!.Contains("PC=10");j++){Thread.Sleep(16);Pump();}
Check(Mode("Running")&&bootCpu.Text!.Contains("PC=10")&&bootInfo.Text!.Contains("Capacity: 64"),"Studio real stage2 SD boot and RAM execution");
Click("Run");Check(!Mode("Running"),"boot firmware pause");
bootWindow.Close();Pump();
Console.WriteLine("PASS  M8C.1 Studio example, bundled read-only media, Video/Storage/System windows, guest RAM handoff and Pause");

var biosWindow=RegressionWindow();biosWindow.Show();window=biosWindow;Pump();
Get<ComboBox>("Examples").SelectedIndex=28;Pump();
Check(Mode("Ready")&&Get<Button>("VideoButton").IsVisible&&Get<Button>("StorageButton").IsVisible,"BIOS example ready");
var biosStorage=window.OwnedWindows.OfType<StorageWindow>().Single();
var biosMonitor=window.OwnedWindows.OfType<SystemMonitorWindow>().Single();
var biosInfo=biosStorage.GetVisualDescendants().OfType<SelectableTextBlock>().Single(x=>x.Name=="StorageInfo");
var biosCpu=biosMonitor.GetVisualDescendants().OfType<SelectableTextBlock>().Single(x=>x.Name=="MonitorCpu");
Check(biosInfo.Text!.Contains("ahn8-bios-demo.img")&&biosInfo.Text.Contains("READ-ONLY"),"C SDK disk mounted read-only");
Check(window.OwnedWindows.OfType<AudioWindow>().Any()&&window.OwnedWindows.OfType<InputWindow>().Any()&&window.OwnedWindows.OfType<GpioWindow>().Any(),"BIOS peripheral inspectors");
Fast();Click("Run");
for(int j=0;j<240&&!(biosInfo.Text!.Contains("LBA    00000001")||biosCpu.Text!.Contains("PC=2"));j++){Thread.Sleep(16);Pump();}
Check(Mode("Running")&&biosInfo.Text!.Contains("Capacity: 64")&&(biosCpu.Text!.Contains("PC=2")||biosInfo.Text.Contains("LBA    00000001")),"real BIOS and C RAM execution");
Click("Run");Check(!Mode("Running"),"BIOS demo pause");
Get<ComboBox>("Examples").SelectedIndex=27;Pump();
Check(biosInfo.Text!.Contains("ahn8-bios-demo.img"),"existing media retained when changing boot example");
// Build the actual C example through the Studio export backend without a dialog.
var sdkSource=File.ReadAllText(Path.Combine(AppContext.BaseDirectory,"examples","bios-dashboard.c"));
biosWindow.OpenProject(new SourceProject([new ProjectSource("bios-dashboard.c",sdkSource)]),"bios-dashboard.a8proj");Pump();
Check(Get<Button>("BuildSdButton").IsVisible&&Get<Button>("BuildSdButton").IsEnabled,"Studio explicit C boot build action");
var sdk=biosWindow.BuildSdImage();
Check(sdk.Linked.BootImage&&sdk.Disk.SequenceEqual(File.ReadAllBytes(Path.Combine(AppContext.BaseDirectory,"examples","ahn8-bios-demo.img"))),"Studio boot build reproduces bundled C disk");
biosWindow.Close();Pump();
Console.WriteLine("PASS  M8C.2 Studio C SDK dashboard example, boot disk read-only, real execution, inspectors, pause, preservation of existing media");

var appsWindow=RegressionWindow();appsWindow.Show();window=appsWindow;Pump();
Get<ComboBox>("Examples").SelectedIndex=29;Pump();
Check(Mode("Ready")&&Get<Button>("StorageButton").IsVisible,"application launcher example ready");
var appsStorage=window.OwnedWindows.OfType<StorageWindow>().Single();
var appsInfo=appsStorage.GetVisualDescendants().OfType<SelectableTextBlock>().Single(x=>x.Name=="StorageInfo");
Check(appsInfo.Text!.Contains("ahn8-apps-demo.img")&&appsInfo.Text.Contains("READ-ONLY"),"application disk mounted read-only");
Check(window.OwnedWindows.OfType<AudioWindow>().Any()&&window.OwnedWindows.OfType<InputWindow>().Any()&&window.OwnedWindows.OfType<VideoWindow>().Any(),"application peripherals");
Fast();Click("Run");
for(int j=0;j<400&&!appsInfo.Text!.Contains("LBA    00000462");j++){Thread.Sleep(16);Pump();}
Check(Mode("Running")&&appsInfo.Text!.Contains("Capacity: 66,658")&&appsInfo.Text.Contains("LBA    00000462"),"native launcher reads FAT32 root");
Click("Run");Check(!Mode("Running"),"application launcher pause");
var colorSource=File.ReadAllText(Path.Combine(AppContext.BaseDirectory,"examples","color-lab.c"));
appsWindow.OpenProject(new SourceProject([new ProjectSource("color-lab.c",colorSource)]),"color-lab.a8proj");Pump();
Check(Get<Button>("BuildAppButton").IsVisible&&Get<Button>("BuildAppButton").IsEnabled,"Studio explicit A8X action");
var color=appsWindow.BuildAppImage();
Check(color.App.SequenceEqual(File.ReadAllBytes(Path.Combine(AppContext.BaseDirectory,"examples","apps","COLORS.A8X"))),"Studio A8X export reproduces Color Lab");
appsWindow.Close();Pump();
Console.WriteLine("PASS  M8C.3 Studio launcher, read-only FAT32 media, native directory read, pause and reproducible A8X export");

var shellWindow=RegressionWindow();shellWindow.Show();window=shellWindow;Pump();
Get<ComboBox>("Examples").SelectedIndex=30;Pump();
Check(Mode("Ready")&&Get<Button>("StorageButton").IsVisible,"native shell example ready");
var shellStorage=window.OwnedWindows.OfType<StorageWindow>().Single();
var shellInfo=shellStorage.GetVisualDescendants().OfType<SelectableTextBlock>().Single(x=>x.Name=="StorageInfo");
Check(shellInfo.Text!.Contains("ahn8-shell-demo.img")&&shellInfo.Text.Contains("READ-ONLY"),"shell template mounted safely");
Check(shellStorage.GetVisualDescendants().OfType<Button>().Any(x=>x.Name=="StorageCopyShell"),"copy shell disk action");
string shellCopy=Path.Combine(Path.GetTempPath(),"ahn8-shell-ui-"+Guid.NewGuid().ToString("N")+".img");
try
{
    StorageWindow.CreateShellDiskCopy(shellCopy);
    Check(File.ReadAllBytes(shellCopy).SequenceEqual(File.ReadAllBytes(Path.Combine(AppContext.BaseDirectory,"examples","ahn8-shell-demo.img"))),"copy exact");
    bool refused=false;try{StorageWindow.CreateShellDiskCopy(shellCopy);}catch(IOException){refused=true;}
    Check(refused,"copy cannot overwrite");
}
finally{File.Delete(shellCopy);}
Fast();Click("Run");
for(int j=0;j<400&&!shellInfo.Text!.Contains("LBA    00000040");j++){Thread.Sleep(16);Pump();}
Check(Mode("Running")&&shellInfo.Text!.Contains("Capacity: 66,658")&&shellInfo.Text.Contains("LBA    00000040"),"native shell boot and mount FAT32");
Click("Run");
Check(!Mode("Running"),"shell pauses");
shellWindow.Close();Pump();
Console.WriteLine("PASS  M8C.4 Studio native shell example, boot, safe read-only media, copy action and exact no-overwrite disk copy");

var wideWindow=RegressionWindow();wideWindow.Show();window=wideWindow;Pump();WideDesktop();wideWindow.Close();Pump();

var floatWindow=RegressionWindow();floatWindow.Show();window=floatWindow;Pump();FloatingDesktop();floatWindow.Close();Pump();
var mathWindow=RegressionWindow();mathWindow.Show();window=mathWindow;Pump();MathDesktop();mathWindow.Close();Pump();

var optWindow=RegressionWindow();optWindow.Show();window=optWindow;Pump();OptimizerDesktop();optWindow.Close();Pump();
