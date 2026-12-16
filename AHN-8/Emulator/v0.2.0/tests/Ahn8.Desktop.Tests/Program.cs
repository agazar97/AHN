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
void Fast() { Get<ComboBox>("Speed").SelectedIndex = 3; Pump(); }
bool Mode(string name) => Get<TextBlock>("ModeLabel").Text == name;
string Mem() => string.Join("\n",Get<StackPanel>("MemoryRows").Children.OfType<TextBlock>().Where(b=>b.IsVisible).Select(b=>b.Text));
Snapshot("ready");
Check(Mode("Ready"), "initial load");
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
