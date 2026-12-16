using Avalonia;
using Avalonia.Controls;
using Avalonia.Headless;
using Avalonia.Input;
using Avalonia.Threading;
using Avalonia.VisualTree;
using AvaloniaEdit;
using Ahn8.Studio;

AppBuilder.Configure<App>().UseSkia().UseHeadless(new AvaloniaHeadlessPlatformOptions { UseHeadlessDrawing = false })
    .WithInterFont().SetupWithoutStarting();

var window = new MainWindow();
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
    if (args.Length == 0) return;
    using var bitmap = window.CaptureRenderedFrame() ?? throw new Exception("No rendered frame");
    bitmap.Save(Path.Combine(args[0],name+".png"));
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
var w2 = new MainWindow();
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

var w3=new MainWindow();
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

var w4=new MainWindow();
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
