using Avalonia;
using Avalonia.Controls;
using Avalonia.Input;
using Avalonia.Interactivity;
using Avalonia.Media;

using Avalonia.Threading;
using AvaloniaEdit.Highlighting.Xshd;
using AvaloniaEdit.Highlighting;
using Ahn8.Assembly;
using Ahn8.Compiler;
using System.Globalization;
using System.Xml;

namespace Ahn8.Studio;

public partial class MainWindow : Window
{
    private readonly Machine machine = new();
    private readonly DispatcherTimer timer = new();
    private readonly ExecutionPacer pacer=new();
    private long paceTick;
    private int paceRate;
    private EmulationWorker? worker;
    private bool playRun;
    private bool PlaySelected=>machine.IsComputer&&RunMode.SelectedIndex==0;
    private bool Playing=>Running&&playRun;
    private long lastInspectTick,performanceTick;
    private ulong performanceCycles,performanceFrames;
    private bool measuredPerformance;
    private double measuredMHz,measuredFps;
    private string PerformanceSummary=>measuredPerformance
        ? $"{measuredMHz:F2} MHz actual · {measuredFps:F1} VDP fps · target {((audioWindow?.RealTime??true)&&paceRate==0?"4 MHz":paceRate==0?"turbo":$"{paceRate:N0} events/s")}"
        : "Performance: paused / measuring";
    private readonly string[] samples = ["countdown.asm", "service.asm", "interrupts.asm", "fibonacci.c", "maze.c", "sort.c", "recursion.c", "message.c", "maze.asm", "squares.a8proj", "twice.a8proj", "telemetry.c", "runtime.a8proj", "banked-memory.c", "starport-video.asm", "bitmap-colors.c", "fm-music.asm", "fm-tone.c", "neon-orbit.asm", "timer-irq.asm", "input-quest.asm", "storage-probe.asm", "storage-read.c", "ion-sentinel.asm", "gpio-panel.asm", "gpio-mirror.c", "aster-trail.c", "boot-rom.asm", "boot-rom.asm", "boot-rom.asm", "boot-rom.asm", "wide-numbers.c", "floating-point.c", "math-library.c", "optimization-benchmark.c", "advanced-math.c", "sdk-console.c","sdk-console-v23.c","banked-overlay.a8proj"];
    private readonly SourceLine currentLine = new();
    private Dictionary<ushort, int> sourceMap = [];
    private AssemblyResult? program;
    private ushort[] instructions = [];
    private string? builtSource,sourcePath,buildOutput;
    private BuildStatistics? stats;
    private OptimizationLevel builtOptimize=OptimizationLevel.O1;
    private OptimizationLevel Optimize=>Optimizer.SelectedIndex switch {0=>OptimizationLevel.O0,2=>OptimizationLevel.O2,3=>OptimizationLevel.O3,4=>OptimizationLevel.Os,_=>OptimizationLevel.O1};
    private string saved = "", filename = "", buildLog = "";
    private bool binary, loading, changingExample, closeAllowed, confirming;
    private int exampleIndex = -1;
    private int lastDiagnosticLine;
    private bool Running => timer.IsEnabled;
    private bool Stale => !binary && (InProject ? projectBuilt!=ProjectFingerprint() : builtSource!=Editor.Text) || !binary&&CProgram&&(builtOptimize!=Optimize||builtTarget!=BuildTarget.SelectedIndex||builtBoot!=BootTarget||(builtBoot&&!OwnBuildDiskMounted));
    private bool Dirty => !binary && (InProject ? projectSaved!=ProjectFingerprint() : Editor.Text!=saved);
    private CpuState S => machine.State;
    private static readonly IBrush Accent = Brush.Parse("#56E2B6"), Dim = Brush.Parse("#91A6BF"),
        Orange = Brush.Parse("#FFBC79"), Red = Brush.Parse("#FF8085"), Blue = Brush.Parse("#93C7FF");
    private static readonly FontFamily Mono = new("avares://Ahn8.Studio/Assets#DejaVu Sans Mono");

    public MainWindow()
    {
        InitializeComponent();
        if (Screens.Primary is { } primary && !Design.IsDesignMode)
        {
            double w = primary.WorkingArea.Width / primary.Scaling;
            double h = primary.WorkingArea.Height / primary.Scaling;
            if (w >= MinWidth && h >= MinHeight && Application.Current?.ApplicationLifetime != null)
            {
                Width = Math.Min(Width, Math.Max(MinWidth, w - 24));
                Height = Math.Min(Height, Math.Max(MinHeight, h - 48));
            }
        }
        InitEditor();
        CreateRegisters();
        Assemble.Click += (_, _) => Build();
        CStep.Click += (_, _) => NextLine();
        COver.Click += (_,_)=>NextLine(true);
        BuildTarget.SelectionChanged+=(_,_)=>{Stop();Header();HighlightSource(true);DrawMemory();DrawLog();};
        DiskManagerButton.Click+=(_,_)=>OpenDiskManager();
        AssetsButton.Click+=(_,_)=>OpenAssets();
        Optimizer.SelectionChanged+=(_,_)=>{Stop();Header();HighlightSource(true);DrawMemory();DrawLog();};
        OutputFolder.Click+=(_,_)=>OpenBuildFolder();
        AddWatch.Click+=(_,_)=>AddWatchExpression();
        RemoveWatch.Click+=(_,_)=>RemoveWatchExpression();
        WatchInput.KeyDown+=(_,e)=>{if(e.Key==Key.Enter){AddWatchExpression();e.Handled=true;}};
        Step.Click += (_, _) => Single();
        Run.Click += (_, _) => ToggleRun();
        Reset.Click += (_, _) => ResetCpu();
        timer.Tick += (_, _) => {if(worker==null)Tick();};
        Speed.SelectionChanged += (_, _) => SetSpeed();
        SetSpeed();
        Editor.TextChanged += (_, _) =>
        {
            if (loading) return;
            Stop();
            MoveBreakpoints(Editor.Text);
            RefreshCColors();
            if(!Stale)BindSourceBreakpoints();
            Header();
            HighlightSource(true);
            Message(Stale ? "Source changed. Press Ctrl+Enter to rebuild." : "Source matches loaded image.", Stale ? Orange : Accent);
        };
        Examples.SelectionChanged += async (_, _) =>
        {
            if (changingExample || Examples.SelectedIndex < 0) return;
            int selected = Examples.SelectedIndex;
            Stop();
            if (await CanReplace()) LoadSample(selected);
            else SelectExample(exampleIndex);
        };
        NewProjectButton.Click += async (_,_)=>{Stop();if(await CanReplace())NewProject();};
        ProjectFiles.SelectionChanged += (_,_)=>{if(!switching&&InProject){Stop();ShowProjectFile(ProjectFiles.SelectedIndex);}};
        AddC.Click += (_,_)=>AddProjectSource(".c");
        AddHeader.Click += (_,_)=>AddProjectSource(".h");
        AddAsm.Click += (_,_)=>AddProjectSource(".asm");
        RenameSource.Click += async (_,_)=>await RenameProjectFile();
        ImportSources.Click += async (_,_)=>await ImportProjectSources();
        RemoveSource.Click += (_,_)=>RemoveProjectSource();
        ExportObj.Click += async (_,_)=>await ExportObjects();
        BuildSdButton.Click += async (_,_)=>await ExportBootDisk();
        BuildAppButton.Click += async (_,_)=>await ExportApplication();
        NewC.Click += async (_, _) =>
        {
            Stop();
            if (await CanReplace()) OpenSource("untitled.c", CTemplate);
        };
        ExportAsm.Click += async (_, _) => await Save(false,true);
        NewFile.Click += async (_, _) =>
        {
            Stop();
            if (await CanReplace()) OpenSource("untitled.asm", ".org 0\n.word start\n\n.org 0x1000\nstart:\n    NOP\n    HALT\n");
        };
        OpenFile.Click += async (_, _) => await Open();
        SaveFile.Click += async (_, _) => await Save(false);
        SdkReference.Click += (_, _) => new SdkReferenceWindow().Show(this);
        Export.Click += async (_, _) => await Save(true);
        ClearBreaks.Click += (_, _) => { Stop(); ClearAllBreakpoints(); HighlightSource(true); DrawListing(true); DrawLog(); };
        GoPc.Click += (_, _) => { viewAddress = null; DrawListing(true); };
        Browse.Click += (_, _) => BrowseCode();
        CodeAddr.KeyDown += (_, e) => { if (e.Key == Key.Enter) BrowseCode(); };
        Prev.Click += (_, _) => ChangeAddress(-128);
        Next.Click += (_, _) => ChangeAddress(128);
        Jump.Click += (_, _) => ChangeAddress(0);
        Address.KeyDown += (_, e) => { if (e.Key == Key.Enter) ChangeAddress(0); };
        ClearLog.Click += (_, _) =>
        {
            Stop();
            if (logTab == 0) machine.ClearTrace(false);
            if (logTab == 1) machine.ClearTrace(true);
            if (logTab == 2) { ClearAllBreakpoints(); HighlightSource(true); DrawListing(true); }
            DrawLog();
        };
        BindTabs();
        Log.DoubleTapped+=(_,_)=>{if(logTab==3&&lastDiagnosticLine>0){Editor.ScrollToLine(lastDiagnosticLine);Editor.Focus();}};
        InitSystemProfile();
        VideoButton.Click+=(_,_)=>OpenVideoWindow();
        AudioButton.Click+=(_,_)=>OpenAudioWindow();
        TimingButton.Click+=(_,_)=>OpenTimingWindow();
        InputButton.Click+=(_,_)=>OpenInputWindow();
        StorageButton.Click+=(_,_)=>OpenStorageWindow();
        GpioButton.Click+=(_,_)=>OpenGpioWindow();
        MonitorButton.Click+=(_,_)=>OpenMonitorWindow();
        Closed+=(_,_)=>{hostInput?.Dispose();DetachHostAudio();hostAudio.Dispose();machine.Computer?.Dispose();CleanupBuildDisk();};
        AddHandler(KeyDownEvent, Shortcut, RoutingStrategies.Tunnel);
        Closing += async (_, e) =>
        {
            if (closeAllowed || !Dirty) {Stop();return;}
            e.Cancel = true;
            if (confirming) return;
            Stop();
            if (await CanReplace()) { closeAllowed = true; Close(); }
        };
        LoadSample(3);
        InitPreferences();
    }

    private void InitEditor()
    {
        gutter=new(Editor.TextArea.TextView,Marker,ToggleLineBreakpoint);
        Editor.TextArea.LeftMargins.Insert(0,gutter);
        Editor.TextArea.TextView.LineTransformers.Add(currentLine);
        Editor.TextArea.TextView.LineTransformers.Add(cIdentifierColors);
        Editor.Options.ConvertTabsToSpaces = true;
        Editor.Options.IndentationSize = 4;
        string keywords = string.Concat(Enum.GetNames<Opcode>().Select(x => $"<Word>{x}</Word>"));
        string syntax = $$"""
            <SyntaxDefinition name="AHN8" xmlns="http://icsharpcode.net/sharpdevelop/syntaxdefinition/2008">
              <Color name="Comment" foreground="#839AB4" />
              <Color name="Mnemonic" foreground="#75E1C0"/>
              <Color name="Directive" foreground="#C8A6FF"/>
              <Color name="Number" foreground="#FFBE78"/>
              <Color name="Register" foreground="#88BFFF"/>
              <RuleSet ignoreCase="true">
                <Span color="Comment" begin=";"/>
                <Keywords color="Mnemonic">{{keywords}}</Keywords>
                <Rule color="Directive">\.(org|equ|byte|word|section|text|rodata|bss|space|global|extern)\b</Rule>
                <Rule color="Number">\b(0x[0-9a-f]+|0b[01]+|[0-9]+)\b</Rule>
                <Rule color="Register">\b(r[0-7]|rp[0-3]|sp)\b</Rule>
              </RuleSet>
            </SyntaxDefinition>
            """;
        using var xr = XmlReader.Create(new StringReader(syntax));
        Editor.SyntaxHighlighting = HighlightingLoader.Load(xr, HighlightingManager.Instance);
    }

    private async void Shortcut(object? sender, KeyEventArgs e)
    {
        bool ctrl = e.KeyModifiers.HasFlag(KeyModifiers.Control);
        if (e.Key == Key.F5) ToggleRun();
        else if (e.Key == Key.F9) SourceBreakpoint();
        else if (e.Key == Key.F11 && CProgram) NextLine();
        else if (e.Key == Key.F10) {if(CProgram)NextLine(true);else Single();}
        else if (e.Key == Key.F12) Single();
        else if (ctrl && e.Key == Key.Enter && !binary) Build();
        else if (ctrl && e.Key == Key.R) ResetCpu();
        else if (ctrl && e.Key == Key.O) { e.Handled = true; await Open(); return; }
        else if (ctrl && e.Key == Key.S && !binary) { e.Handled = true; await Save(false); return; }
        else return;
        e.Handled = true;
    }

    private void SelectExample(int index)
    {
        changingExample = true;
        Examples.SelectedIndex = exampleIndex = index;
        changingExample = false;
    }

    private void LoadSample(int index)
    {
        var asm = typeof(MainWindow).Assembly;
        string name = samples[index];
        BuildTarget.SelectedIndex=index is 36 or 37?1:0;
        // The large advanced math sample needs library specialization to fit.
        if(name=="advanced-math.c"&&Optimizer.SelectedIndex<2)Optimizer.SelectedIndex=2;
        string resource = asm.GetManifestResourceNames().Single(n => n.EndsWith("." + name));
        using var reader = new StreamReader(asm.GetManifestResourceStream(resource)!);
        string text=reader.ReadToEnd();
        if(name.EndsWith(".a8proj",StringComparison.OrdinalIgnoreCase))
        {
            OpenProject(SourceProject.Deserialize(text),name);
            SelectExample(index);
        }
        else
        {
            OpenSource(name,text,index);
            if(index is >=14 and <=30 && !machine.IsComputer && !Stale)MachineProfile.SelectedIndex=1;
            if(index is 14 or 15 or 18 && machine.IsComputer)OpenVideoWindow();
            if(index is 16 or 17 or 18 && machine.IsComputer)OpenAudioWindow();
            if(index==19&&machine.IsComputer)OpenTimingWindow();
            if(index==20&&machine.IsComputer){OpenInputWindow();OpenVideoWindow();videoWindow?.EnableGuestCapture();}
            if(index is 21 or 22&&machine.IsComputer)OpenStorageWindow();
            if(index is 23 or 26&&machine.IsComputer){OpenInputWindow();OpenVideoWindow();videoWindow?.EnableGuestCapture();OpenAudioWindow();}
            if(index is 24 or 25&&machine.IsComputer){OpenGpioWindow();OpenMonitorWindow();}
            if(index==27&&machine.IsComputer)OpenBootDemo();
            if(index==28&&machine.IsComputer){OpenBootDemo("ahn8-bios-demo.img");OpenAudioWindow();OpenInputWindow();OpenGpioWindow();}
            if(index==29&&machine.IsComputer){OpenBootDemo("ahn8-apps-demo.img");OpenAudioWindow();OpenInputWindow();}
            if(index==30&&machine.IsComputer){OpenBootDemo("ahn8-shell-demo.img");OpenAudioWindow();OpenInputWindow();}
        }
    }

    private void OpenSource(string name, string text, int example = -1,string? path=null)
    {
        LeaveProject();
        sourcePath=path;buildOutput=null;stats=null;
        ClearAllBreakpoints();
        SelectExample(example);
        loading = true;
        filename = name;
        binary = Editor.IsReadOnly = false;
        Language(name.EndsWith(".c", StringComparison.OrdinalIgnoreCase));
        Editor.Text = text;
        Editor.Document.UndoStack.ClearAll();
        Editor.CaretOffset = 0;
        Editor.ScrollToHome();
        saved = lastEditText = Editor.Text;
        loading = false;
        RefreshCColors();
        builtSource = null;
        ClearAllBreakpoints();
        Build();
    }

    private void OpenImage(string name, byte[] image)
    {
        if (image.Length is < 2 or > 65536) throw new IOException("A flat image needs 2 to 65,536 bytes including the reset vector.");
        machine.ValidateImage(image);
        CleanupBuildDisk();
        machine.AppLaunchMode=false;
        LeaveProject();
        ClearAllBreakpoints();
        SelectExample(-1);
        sourcePath=buildOutput=null;stats=null;
        loading = binary = Editor.IsReadOnly = true;
        Language(false);
        filename = name;
        program = null;
        instructions = [];
        machine.Load(image, true);
        Editor.Text = $"; {(machine.IsComputer ? "ROM" : "Flat binary")}   {name}\n; {image.Length:N0} bytes at 0x0000\n; Reset PC = 0x{S.PC:X4}\n\n; Inspect the disassembly on the right.\n; Open an .asm file to edit source.";
        Editor.CaretOffset = 0;
        Editor.Document.UndoStack.ClearAll();
        loading = false;
        RefreshCColors();
        buildLog = $"Loaded {name}\n{image.Length:N0} bytes. Reset PC = {S.PC:X4}";
        Message($"Loaded {image.Length:N0} bytes from disk.", Accent);
        Refresh(true);
    }

    private void Build()
    {
        Stop();
        if (binary) return;
        try
        {
            lastDiagnosticLine=0;
            bool changed=Stale;
            OptimizationLevel optimize=Optimize;
            bool boot=BootTarget;bool app=AppTarget;
            machine.AppLaunchMode=app;
            var project=InProject?ProjectCompiler.Build(SourceProject.Deserialize(ProjectFingerprint()),optimize,bootImage:boot,appImage:app):null;
            var bootLink=boot&&!InProject?RuntimeLibrary.Link([CCompiler.CompileObject(Editor.Text,optimize,filename)],optimize,bootImage:true,appImage:app):null;
            var result=project!=null?(project.IsC?ProjectCompiler.DebugInfo(project):null):bootLink!=null?ProjectCompiler.DebugInfo(bootLink):isC?CCompiler.Compile(Editor.Text,optimize,filename):null;
            var next=project?.Program??result?.Program??Assembler.Assemble(Editor.Text);
            if(boot)PrepareBootSession(next.Image,app?(project!=null?ApplicationImage.Package(project):ApplicationImage.Package(next.Image)):null);else {CleanupBuildDisk();machine.ValidateImage(next.Image);machine.Load(next.Image,false);}
            if(changed&&(isC||InProject)) machine.Breaks.Clear();
            linked=project;
            if(InProject)projectBuilt=ProjectFingerprint();
            compiled = result;
            program = next;
            builtSource = Editor.Text;
            builtOptimize=optimize;builtBoot=boot;builtTarget=BuildTarget.SelectedIndex;
            var machineLines = next.Listing.Where(row => row.Instruction).ToDictionary(row => row.Address, row => row.Line);
            instructions = machineLines.Keys.Order().ToArray();
            sourceMap = linked!=null?linked.SourceMap.Where(x=>x.Value.File==filename).ToDictionary(x=>x.Key,x=>x.Value.Line):
                compiled==null?machineLines:bootLink!=null?bootLink.SourceMap.Where(x=>x.Value.File==filename).ToDictionary(x=>x.Key,x=>x.Value.Line):new(compiled.SourceMap);
            BindSourceBreakpoints();
            string verb = InProject?"Linked":isC?"Compiled":"Assembled";
            string detail = compiled == null ? "" : $"   /   {compiled.GlobalBytes} B globals";
            buildLog = $"Target: {(app?"A8X application":boot?"Boot / BIOS":"Bare metal")}\n{verb} {filename}{detail}\n{instructions.Length} instructions, {next.Image.Length:N0} bytes, reset PC {S.PC:X4}\n\n" + next.ListingText();
            if(linked!=null) buildLog=linked.Map+"\n"+linked.AssemblyText+"\n"+buildLog;
            else if (compiled != null) buildLog = compiled.AssemblyText + "\n" + buildLog;
            Message($"{verb} {instructions.Length} instructions   /   {next.Image.Length:N0} bytes loaded{detail}   /   Reset PC {S.PC:X4}", Accent);
            stats=BuildStatistics.Measure(next,compiled,linked);
            buildOutput=null;
            SaveBuildOutputs();
            if (logTab == 3) SelectLog(0);
            Refresh(true);
            if(boot){OpenVideoWindow();videoWindow?.EnableGuestCapture();}
        }
        catch (Exception ex) when (ex is AssemblyError or CompileError or ProjectError or LinkError or ArgumentException or IOException or UnauthorizedAccessException or InvalidOperationException)
        {
            if(ex is ProjectError pe&&files!=null)
            {
                int index=files.FindIndex(f=>f.Name==pe.File);
                if(index>=0)ShowProjectFile(index);
            }
            int number=Math.Clamp(ex switch {CompileError ce=>ce.Line,AssemblyError ae=>ae.Line,ProjectError err=>err.Line,_=>1},1,Editor.Document.LineCount);
            lastDiagnosticLine=number;
            stats=null;buildOutput=null;
            buildLog = ex.Message.Contains("BIOS/HAL imports require") ? "Select Boot / BIOS in the Target selector, then Build or F5.\n"+ex.Message : ex.Message;
            if (builtSource == null && projectBuilt==null)
            {
                program = null;
                instructions = [];
                machine.Load([], true);
            }
            Refresh(true);
            SelectLog(3);
            Message(buildLog, Red);
            Editor.ScrollToLine(number);
            var line = Editor.Document.GetLineByNumber(number);
            Editor.Select(line.Offset, line.Length);
        }
    }

    private void ResetCpu()
    {
        Stop();
        if (Stale) return;
        if(AppTarget&&!binary){Build();return;}
        machine.Reset();
        if(machine.IsComputer)Host.Poll();
        Message(machine.IsComputer ? "Warm system reset. RAM and all expansion banks preserved; ROM mapped." : "CPU reset. RAM preserved.");
        Refresh(true);
    }

    private void SetSpeed()
    {
        paceRate=ExecutionPacer.Rates[Math.Clamp(Speed.SelectedIndex,0,ExecutionPacer.Rates.Length-1)];
        timer.Interval=TimeSpan.FromMilliseconds(machine.IsComputer||paceRate==0?16:Math.Max(20,1000.0/paceRate));
        pacer.Reset();paceTick=System.Diagnostics.Stopwatch.GetTimestamp();
        worker?.Configure(paceRate,audioWindow?.RealTime??true,KeepHaltRunning);
    }

    private void Single()
    {
        Stop();if(Stale)return;
        machine.Advance();Report();Refresh();
    }

    private void ToggleRun()
    {
        if(Running){Stop();Message($"Paused at {S.PC:X4}");Refresh();return;}
        if((isC||InProject)&&Stale)Build();
        if(Stale||S.Mode==CpuMode.Illegal)return;
        if(CProgram&&S.Mode==CpuMode.Halt&&!KeepHaltRunning&&!machine.WakePossible)machine.Reset();
        pacer.Reset(true);paceTick=System.Diagnostics.Stopwatch.GetTimestamp();
        performanceTick=lastInspectTick=paceTick;performanceCycles=machine.Cycles;performanceFrames=machine.Frames;measuredPerformance=false;
        timer.Interval=TimeSpan.FromMilliseconds(machine.IsComputer||paceRate==0?16:Math.Max(20,1000.0/paceRate));
        if(machine.IsComputer)Host.Poll();
        if(machine.IsComputer)StartHostAudio();
        performanceTick=lastInspectTick=System.Diagnostics.Stopwatch.GetTimestamp();
        playRun=PlaySelected;
        timer.Start();audioWindow?.SetRunning(true);
        Message(playRun?"Playing · debugger snapshot frozen; pause or breakpoint to inspect.":"Running");
        if(machine.IsComputer)
        {
            worker=new EmulationWorker(machine,paceRate,audioWindow?.RealTime??true,KeepHaltRunning,
                notified=>Dispatcher.UIThread.Post(()=>{notified.AcknowledgeNotification();if(ReferenceEquals(worker,notified))Tick();}),
                trace:!playRun);
            Header();
            if(playRun)
            {
                // Initial frozen snapshot and explicitly empty traces. Do not follow
                // the PC across project files while the worker is in Play mode.
                DrawLog();
            }
        }
        else Tick(); // Original deterministic CPU-only debug pacing.
    }

    private void Stop()
    {
        timer.Stop();audioWindow?.SetRunning(false);
        if(worker!=null){worker.Dispose();worker=null;}
        playRun=false;
        DetachHostAudio();
        measuredPerformance=false;
        Header();videoWindow?.Refresh();audioWindow?.Refresh();timingWindow?.Refresh();inputWindow?.Refresh();storageWindow?.Refresh();gpioWindow?.Refresh();monitorWindow?.Refresh();
    }

    private void UpdatePerformance(long now,ulong cycles,ulong frames)
    {
        double seconds=(now-performanceTick)/(double)System.Diagnostics.Stopwatch.Frequency;
        if(seconds<0.25)return;
        if(cycles>=performanceCycles&&frames>=performanceFrames)
        {
            measuredMHz=(cycles-performanceCycles)/seconds/1e6;
            measuredFps=(frames-performanceFrames)/seconds;measuredPerformance=true;
        }
        performanceTick=now;performanceCycles=cycles;performanceFrames=frames;
    }
    private void Tick()
    {
        if(!Running)return;
        long now=System.Diagnostics.Stopwatch.GetTimestamp();
        if(worker!=null)
        {
            Host.Poll();
            worker.Configure(paceRate,audioWindow?.RealTime??true,KeepHaltRunning);
            if(worker.Result!=WorkerResult.Running)
            {
                var result=worker.Result;string? error=worker.Error;
                Stop();
                if(result==WorkerResult.Breakpoint)Message($"Breakpoint at {S.PC:X4}. Run again to continue.",Orange);
                else if(result==WorkerResult.Error)Message(error??"Emulator worker failed.",Red);
                else Report();
                Refresh(true);return;
            }
            // Video presentation does not wait for expensive debugger formatting.
            videoWindow?.RefreshDisplay();
            // The input and video paths above retain their 60 Hz update cadence.
            // Debug mode keeps the original 10 Hz full inspector; Play samples only
            // lightweight performance counters and open peripherals at 4 Hz.
            if((now-lastInspectTick)/(double)System.Diagnostics.Stopwatch.Frequency>= (playRun?0.25:0.1))
            {
                lastInspectTick=now;
                if(playRun)
                {
                    var sample=machine.CapturePerformance();
                    UpdatePerformance(System.Diagnostics.Stopwatch.GetTimestamp(),sample.Cycles,sample.Frames);
                    Counter.Text=$"{sample.Retired:N0} retired";
                    DrawSystemSummary(sample);
                    RefreshPeripherals();
                }
                else
                {
                    machine.CaptureView();
                    UpdatePerformance(System.Diagnostics.Stopwatch.GetTimestamp(),machine.Cycles,machine.Frames);
                    Refresh();
                }
            }
            return;
        }
        double elapsed=(now-paceTick)/(double)System.Diagnostics.Stopwatch.Frequency;
        int budget=pacer.Budget(paceRate,elapsed);paceTick=now;
        if(budget==0)return;
        for(int i=0;i<budget;i++)
        {
            if(machine.BreakHere()){timer.Stop();Message($"Breakpoint at {S.PC:X4}. Run again to continue.",Orange);break;}
            machine.Advance();
            if(S.Mode==CpuMode.Illegal||S.Mode==CpuMode.Halt&&!KeepHaltRunning){timer.Stop();Report();break;}
        }
        Refresh();
    }

    private void Report()
    {
        // The last CPU boundary is retained even when Play has no instruction log.
        var ev = machine.LastStep;
        if (RuntimeFault is string issue) Message(issue,Red);
        else if (compiled != null && S.Mode == CpuMode.Halt) Message($"main returned {unchecked((short)S.Pair(0))}   /   RP0 = 0x{S.Pair(0):X4}   /   HALT",Accent);
        else if (S.Mode == CpuMode.Illegal) Message($"Illegal instruction at {ev.Start:X4}   {ev.Instruction.Hex}  {ev.Instruction.Error}. Reset required.", Red);
        else if (S.Mode == CpuMode.Halt) Message("HALT   /   Waiting for an eligible interrupt or reset.");
        else Message($"{ev.Start:X4}   {ev.Kind}   {ev.Instruction}");
    }

    private void Header()
    {
        FileLabel.Text = (InProject?projectName+" · "+filename:filename) + (Dirty ? " *" : "");
        BuildAction.Text=InProject?"Build project":isC?"Compile":"Assemble";
        ExportObj.IsVisible=InProject;
        BuildSdButton.IsVisible=BuildSdButton.IsEnabled=BuildAppButton.IsVisible=BuildAppButton.IsEnabled=CProgram&&!binary;
        ExportObj.IsEnabled=InProject&&!Stale&&linked!=null;
        ExportAsm.IsVisible=isC||InProject;
        CStep.IsVisible=COver.IsVisible=Optimizer.IsVisible=CProgram;
        RunMode.IsVisible=machine.IsComputer;
        RunMode.IsEnabled=!Running;
        BuildTarget.IsEnabled=CProgram&&!binary;
        WatchTab.IsVisible=CProgram;
        RemoveSource.IsEnabled=files?.Count>1;
        BuildLabel.Text = binary ? "Binary" : Stale ? "Rebuild" : "Loaded";
        BuildLabel.Foreground = Stale ? Orange : Accent;
        PlayIcon.Data = Geometry.Parse(Running ? "M1 1 H8 V23 H1 Z M14 1 H21 V23 H14 Z" : "M3 0 L21 12 3 24 Z");
        Counter.Text = $"{S.Retired:N0} retired";
        DrawSystemSummary();
        ModeLabel.Text = Stale ? "Edited" : Running ? "Running" : RuntimeFault != null ? "Fault" : S.Mode switch
        {
            CpuMode.Illegal => "Fault", CpuMode.Halt => "Halted",
            _ => S.Retired == 0 && !S.NmiActive ? "Ready" : "Paused"
        };
        Led.Fill = S.Mode == CpuMode.Illegal || RuntimeFault != null ? Red : Stale || S.Mode == CpuMode.Halt ? Orange : Accent;
        Step.IsEnabled = !Running && !Stale && S.Mode != CpuMode.Illegal;
        CStep.IsEnabled = COver.IsEnabled = CProgram && Step.IsEnabled && S.Mode == CpuMode.Run;
        OutputFolder.IsEnabled=!Stale&&buildOutput!=null;
        Run.IsEnabled = (isC||InProject) && Stale || !Stale && S.Mode != CpuMode.Illegal;
        ExportAsm.IsEnabled = !Stale && (compiled != null||linked!=null);
        RunLabel.Text = Running ? "Pause" : (isC||InProject) && Stale ? "Build + run" : "Run";
        Reset.IsEnabled = !Stale;
        Export.IsEnabled = !binary && !Stale;
        Assemble.IsEnabled = SaveFile.IsEnabled = !binary;
    }

    private void Refresh(bool force = false)
    {
        viewAddress = null;
        FollowProjectSource();
        Header();
        DrawRegisters();
        HighlightSource(force);
        DrawListing(force);
        DrawMemory();
        DrawLog();
        RefreshPeripherals();
    }

    private void RefreshPeripherals()
    {
        videoWindow?.Refresh();
        audioWindow?.Refresh();
        timingWindow?.Refresh();
        inputWindow?.Refresh();storageWindow?.Refresh();gpioWindow?.Refresh();monitorWindow?.Refresh();
    }

    private void HighlightSource(bool force = false)
    {
        int line = (AppTarget&&machine.Peek(0x8000)!=8)||Stale || binary || S.Mode != CpuMode.Run ? 0 : sourceMap.GetValueOrDefault(S.PC);
        if (force || Stale)
        {
            currentLine.Breaks.Clear();
            foreach(var b in sourceBreaks.Where(b=>b.File==filename))currentLine.Breaks.Add(b.Line);
            gutter.InvalidateVisual();
            if (!Stale && !binary)
                foreach (ushort pc in machine.Breaks) currentLine.Breaks.Add(sourceMap.GetValueOrDefault(pc));
        }
        if (!force && !Stale && currentLine.Number == line) return;
        currentLine.Number = line;
        Editor.TextArea.TextView.Redraw();
        if (line > 0 && !Editor.IsKeyboardFocusWithin)
        {
            var visible = Editor.TextArea.TextView;
            if (visible.VisualLinesValid && visible.VisualLines.Count > 0 &&
                (line < visible.VisualLines[0].FirstDocumentLine.LineNumber ||
                 line > visible.VisualLines[^1].LastDocumentLine.LineNumber))
                Editor.ScrollToLine(line);
        }
    }

    private void BrowseCode()
    {
        string input = CodeAddr.Text?.Trim() ?? "";
        if (compiled != null && compiled.Names.TryGetValue(input,out var addr)) viewAddress = addr;
        else if (program != null && program.Symbols.TryGetValue(input, out int symbol) && symbol is >= 0 and <= 65535)
            viewAddress = (ushort)symbol;
        else
        {
            if (input.StartsWith("0x", StringComparison.OrdinalIgnoreCase)) input = input[2..];
            if (!ushort.TryParse(input, NumberStyles.AllowHexSpecifier, CultureInfo.InvariantCulture, out ushort address))
            {
                Message("Enter a hexadecimal code address or a symbol.", Orange);
                return;
            }
            viewAddress = address;
        }
        Stop();
        DrawListing(true);
        Message($"Inspecting {viewAddress:X4}. CPU remains at {S.PC:X4}.");
    }

    private void Message(string value, IBrush? color = null)
    {
        StatusLine.Text = value;
        StatusLine.Foreground = color ?? Dim;
        ToolTip.SetTip(StatusLine, value);
    }
}
