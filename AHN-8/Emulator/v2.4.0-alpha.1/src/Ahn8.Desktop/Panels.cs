using Avalonia;
using Ahn8.Assembly;
using Avalonia.Controls;
using Avalonia.Layout;
using Avalonia.Media;
using Avalonia.Threading;
using System.Globalization;
using System.Text;

namespace Ahn8.Studio;

public partial class MainWindow
{
    private static readonly IBrush PanelLine = Brush.Parse("#293546"), Paper = Brush.Parse("#E0EAF6"),
        PcFill = Brush.Parse("#17403E"), Muted = Brush.Parse("#7388A2");
    private readonly Dictionary<string, TextBlock> values = [];
    private readonly List<Border> flags = [];
    private readonly List<(ushort Address, Button Button, TextBlock Marker, TextBlock Hex, TextBlock Ins)> rows = [];
    private readonly List<TextBlock> memoryLines = [];
    private readonly Dictionary<TextBlock,Action> memoryActions=[];
    private int memoryTab, logTab;
    private ushort memoryBase = 0x8000;
    private ushort? viewAddress;
    private Button irq = null!;
    private TextBlock interruptInfo = null!;
    private ushort? selectedRow;
    private ushort? displayedPc;

    private static TextBlock Label(string text, double width = double.NaN, IBrush? color = null, double size = 13) =>
        new() { Text = text, Width = width, Foreground = color ?? Paper, FontFamily = Mono, FontSize = size,
            VerticalAlignment = VerticalAlignment.Center };

    private static StackPanel Row(params Control[] elements)
    {
        var row = new StackPanel { Orientation = Orientation.Horizontal, VerticalAlignment = VerticalAlignment.Center };
        foreach (var e in elements) row.Children.Add(e);
        return row;
    }

    private void CreateRegisters()
    {
        TextBlock Value(string key, int width, int size = 15)
        {
            var value = Label("", width, Paper, size);
            values[key] = value;
            return value;
        }
        void Add(Control row) => Registers.Children.Add(row);
        void Rule() => Add(new Border { Background = PanelLine, Height = 1, Margin = new Thickness(0, 3) });
        Add(Row(Label("PC", 33, Dim), Value("PC", 108, 19), Label("SP", 34, Dim), Value("SP", 85, 19)));
        Rule();
        for (int i = 0; i < 4; i++)
        {
            string lo = $"R{i*2}", hi = $"R{i*2 + 1}", pair = $"RP{i}";
            Add(Row(Label(lo, 33, Dim), Value(lo, 47), Label(hi, 32, Dim), Value(hi, 54),
                Label(pair, 45, Dim), Value(pair, 57)));
        }
        Rule();
        Add(Row(Label("FLAGS", 70, Dim, 12), Value("FL", 50, 13)));
        var fr = Row();
        fr.Spacing = 6;
        foreach (string name in new[] { "Zero", "Carry / borrow", "Negative", "Overflow", "Interrupt enable" })
        {
            var b = new Border { CornerRadius = new CornerRadius(4), Width = 48, Height = 26,
                Child = Label("", 32, Dim, 12.5) };
            ToolTip.SetTip(b, name);
            flags.Add(b);
            fr.Children.Add(b);
        }
        Add(fr);
        Rule();
        irq = new Button { Name = "IrqButton", Width = 130, Content = "IRQ off" };
        var pulse = new Button { Name = "NmiButton", Width = 130, Content = "Pulse NMI" };
        irq.Click += (_, _) => { machine.Irq = !machine.Irq; DrawRegisters(); };
        pulse.Click += (_, _) => { machine.Edge = true; DrawRegisters(); };
        ToolTip.SetTip(irq, "Hold or release the interrupt request level. Use Run or Step to sample it.");
        ToolTip.SetTip(pulse, "Queue an edge for the next boundary. Use Run or Step to sample it.");
        var interrupts = Row(irq, pulse);
        interrupts.Spacing = 8;
        Add(interrupts);
        interruptInfo = Label("", 268, Dim, 11.5);
        Add(interruptInfo);
    }

    private void DrawRegisters()
    {
        void Value(string key, string text)
        {
            var label = values[key];
            bool change = label.Text != "" && label.Text != text;
            label.Foreground = key == "PC" ? Accent : change ? Orange : Paper;
            label.Text = text;
        }
        Value("PC", S.PC.ToString("X4"));
        Value("SP", S.SP.ToString("X4"));
        Value("FL", ((byte)S.Status).ToString("X2"));
        for (int i = 0; i < 8; i++) Value($"R{i}", S.R[i].ToString("X2"));
        for (int i = 0; i < 4; i++) Value($"RP{i}", S.Pair(i).ToString("X4"));
        for (int i = 0; i < 5; i++)
        {
            bool set = ((int)S.Status & 1 << i) != 0;
            flags[i].Background = set ? PcFill : PanelLine;
            var label = (TextBlock)flags[i].Child!;
            label.Text = $"{"ZCNVI"[i]} {(set ? 1 : 0)}";
            label.Foreground = set ? Accent : Dim;
        }
        irq.Content = machine.Irq ? "IRQ on" : "IRQ off";
        irq.Foreground = machine.Irq ? Orange : Paper;
        interruptInfo.Text = $"PIC {machine.PicActive:X4} · NMI {(S.NmiActive ? "active" : "idle")}  /  {(S.NmiPending || machine.Edge ? "pending" : "no pending edge")}";
    }

    private void DrawListing(bool force = false)
    {
        ushort pc = viewAddress ?? S.PC;
        int idx = Array.BinarySearch(instructions, pc);
        bool showSource = idx >= 0 || (viewAddress == null && S.Mode != CpuMode.Run && instructions.Length > 0);
        ushort? activePc = S.Mode == CpuMode.Run ? S.PC : null;
        if (!force && rows.Count > 0 && selectedRow == pc && displayedPc == activePc &&
            rows.All(row => row.Hex.Text == machine.Inspect(row.Address).Hex)) return;
        if (force || rows.Count == 0 || !rows.Any(x => x.Address == pc) && S.Mode == CpuMode.Run ||
            rows.Count > 0 && rows[^1].Address == pc && instructions.Length > rows.Count ||
            !showSource && rows.Count > 0 && rows[^1].Address == pc)
        {
            ListingScroll.Offset = default;
            ListingRows.Children.Clear();
            rows.Clear();
            if (showSource)
            {
                int start = Math.Clamp((idx >= 0 ? idx : ~idx) - 12, 0, Math.Max(0, instructions.Length - 80));
                foreach (ushort addr in instructions.Skip(start).Take(80)) AddInstruction(addr);
            }
            else
            {
                ushort addr = pc;
                for (int i = 0; i < 48; i++)
                {
                    AddInstruction(addr);
                    addr = unchecked((ushort)(addr + machine.Inspect(addr).Length));
                }
            }
        }
        selectedRow = pc;
        displayedPc = activePc;
        for (int i = 0; i < rows.Count; i++)
        {
            var row = rows[i];
            var op = machine.Inspect(row.Address);
            bool active = row.Address == S.PC && S.Mode == CpuMode.Run;
            bool stop = machine.Breaks.Contains(row.Address);
            row.Button.Background = active ? PcFill : Brushes.Transparent;
            row.Marker.Text = stop ? "●" : active ? "▶" : "·";
            row.Marker.Foreground = stop ? Red : active ? Accent : Muted;
            row.Hex.Text = op.Hex;
            row.Ins.Text = op.ToString();
            row.Ins.Foreground = op.Error != DecodeError.None ? Red : active ? Accent : Paper;
            if (row.Address == pc && (active || viewAddress.HasValue))
            {
                double offset = ListingScroll.Offset.Y;
                if (i * 28 < offset || (i + 1) * 28 > offset + ListingScroll.Viewport.Height)
                {
                    int target = Math.Max(0, i - 3);
                    ListingScroll.Offset = new Vector(0, target * 28);
                    if (target > 0) Dispatcher.UIThread.Post(() =>
                    {
                        if (selectedRow == pc) ListingScroll.Offset = new Vector(0, target * 28);
                    }, DispatcherPriority.Loaded);
                }
            }
        }
    }

    private void AddInstruction(ushort addr)
    {
        var marker = Label("", 29);
        var hex = Label("", 112, Dim, 12);
        var instruction = Label("");
        var line = Row(marker, Label(addr.ToString("X4"), 65, Blue), hex, instruction);
        var button = new Button
        {
            Height = 28, MinHeight = 28, Padding = new Thickness(10,0), CornerRadius = new CornerRadius(0),
            HorizontalAlignment = HorizontalAlignment.Stretch, HorizontalContentAlignment = HorizontalAlignment.Left,
            Content = line, Name = $"Code{addr:X4}"
        };
        button.Click += (_, _) =>
        {
            Stop();
            ToggleAddress(addr);
            HighlightSource(true);
            selectedRow = null;
            DrawListing();
            DrawLog();
            Message($"{(machine.Breaks.Contains(addr) ? "Set" : "Removed")} breakpoint at {addr:X4}.");
        };
        rows.Add((addr,button,marker,hex,instruction));
        ListingRows.Children.Add(button);
    }

    private void BindTabs()
    {
        Button[] left = [MemoryTab, StackTab, SymbolsTab, VariableTab,WatchTab];
        foreach (var button in left) button.Click += (_, _) =>
        {
            memoryTab = Array.IndexOf(left, button);
            foreach (var b in left) b.Classes.Set("selected", button == b);
            AddressBar.IsVisible = memoryTab == 0;
            WatchBar.IsVisible=memoryTab==4;
            MemoryScroll.Offset = default;
            DrawMemory();
        };
        Button[] right = [TraceTab, BusTab, BreakTab, BuildTab,StatsTab];
        foreach (var b in right) b.Click += (_, _) => SelectLog(Array.IndexOf(right, b));
    }

    private void SelectLog(int tab)
    {
        logTab = tab;
        Button[] right = [TraceTab, BusTab, BreakTab, BuildTab,StatsTab];
        for (int i = 0; i < right.Length; i++) right[i].Classes.Set("selected", i == tab);
        ClearLog.IsVisible = tab <3;
        OutputFolder.IsVisible=tab==4;
        LogScroll.Offset = default;
        DrawLog();
    }

    private void ChangeAddress(int delta)
    {
        string address = Address.Text?.Trim() ?? "";
        if (compiled != null && compiled.Names.TryGetValue(address,out var symbol)) address = symbol.ToString("X4");
        if (address.StartsWith("0x", StringComparison.OrdinalIgnoreCase)) address = address[2..];
        if (!ushort.TryParse(address, NumberStyles.AllowHexSpecifier, CultureInfo.InvariantCulture, out ushort a))
        {
            Message("Enter a hexadecimal memory address from 0000 to FFFF.", Orange);
            return;
        }
        if (a >= MemoryViewSize)
        {
            Message($"Enter an offset 0000 to {MemoryViewSize-1:X4} for this physical view.", Orange);
            return;
        }
        memoryBase = (ushort)(((a + delta) % MemoryViewSize + MemoryViewSize) % MemoryViewSize);
        Address.Text = memoryBase.ToString("X4");
        MemoryScroll.Offset = default;
        DrawMemory();
    }

    private void DrawMemory()
    {
        int count = 0;
        UpdateMemoryView();
        memoryActions.Clear();
        void Line(string text, IBrush color,Action? action=null)
        {
            if (memoryLines.Count <= count)
            {
                var cell = Label("", double.NaN, color, 12.7);
                cell.Height = 21;
                cell.PointerPressed+=(_,e)=>{if(memoryActions.TryGetValue(cell,out var invoke)){invoke();e.Handled=true;}};
                memoryLines.Add(cell);
                MemoryRows.Children.Add(cell);
            }
            var item = memoryLines[count++];
            item.Text = text;
            item.Foreground = color;
            item.IsVisible = true;
            if(action!=null)memoryActions[item]=action;
            item.Cursor=action!=null?new Avalonia.Input.Cursor(Avalonia.Input.StandardCursorType.Hand):Avalonia.Input.Cursor.Default;
        }
        if (memoryTab == 3) DrawTypedVariables(Line);
        else if(memoryTab==4)DrawWatches(Line);
        else if (memoryTab == 2)
        {
            if (compiled != null)
            {
                foreach (var name in compiled.Names) Line($"{name.Key} = 0x{name.Value:X4}",Blue);
            }
            else if (program == null || program.Symbols.Count == 0) Line("No symbols in this image.", Dim);
            else foreach (string sym in program.SymbolTable.Split(Environment.NewLine)) Line(sym, Blue);
        }
        else
        {
            bool stack = memoryTab == 1;
            ushort start = stack ? S.SP : memoryBase;
            if (!stack && machine.IsComputer)
            {
                Line($"32 KiB ROM | 64 KiB SRAM | {machine.BankCount*4} KiB expansion | {(machine.Bank<machine.BankCount?"valid":"invalid")} bank {machine.Bank:X2}", Blue);
                if (machine.LastAccess is { } t)
                    Line($"Last: {(t.Write?"W":"R")}{t.Address:X4}={t.Value:X2} · {t.Region}{(t.Ignored?" (ignored)":"")} · 0 waits", Dim);
            }
            Line(stack ? "SP +   ADDR    LOW  HIGH   WORD" :
                "ADDR   00 01 02 03 04 05 06 07  08 09 0A 0B 0C 0D 0E 0F    ASCII", Dim);
            for (int row = 0; row < (stack ? 16 : 8); row++)
            {
                int n = stack ? 2 : 16;
                ushort a = (ushort)((start + n * row) % MemoryViewSize);
                bool highlight = false;
                var hex = new StringBuilder();
                var ascii = new StringBuilder();
                for (int i = 0; i < n; i++)
                {
                    ushort cell = (ushort)((a + i) % MemoryViewSize);
                    byte b = InspectMemory(cell);
                    if (i == 8) hex.Append(' ');
                    hex.Append($"{b:X2} ");
                    ascii.Append(b is >= 32 and < 127 ? (char)b : '.');
                    if (MemoryView == 0 && machine.LastWrite == cell) highlight = true;
                }
                Line(stack ? $"+{2*row:X2}    {a:X4}     {hex.ToString()[..2]}   {hex.ToString()[3..5]}     {machine.Peek(unchecked((ushort)(a+1))):X2}{machine.Peek(a):X2}"
                    : $"{a:X4}   {hex}   {ascii}", highlight ? Orange : row == 0 ? Blue : Paper);
            }
        }
        for (int i = count; i < memoryLines.Count; i++) memoryLines[i].IsVisible = false;
    }

    private void DrawLog()
    {
        var sb = new StringBuilder();
        if(Playing&&logTab is 0 or 1)
        {
            Log.Text="Tracing disabled in Play mode. Pause, select Debug, then Run to collect live traces.";
            return;
        }
        switch (logTab)
        {
            case 0:
                sb.AppendLine("FROM   OPERATION                NEXT   SP     FL   R0");
                foreach (var t in machine.History.Reverse())
                {
                    string op = t.Event.Instruction.Length > 0 ? t.Event.Instruction.ToString() : $"<{t.Event.Kind}>";
                    sb.AppendLine($"{t.Event.Start:X4}   {op,-24} {t.PC:X4}   {t.SP:X4}   {t.Flags:X2}   {t.R0:X2}");
                }
                break;
            case 1:
                sb.AppendLine("TRANSFER    ADDRESS    BYTE     NEWEST FIRST");
                foreach (var t in machine.Bus.Reverse())
                    sb.AppendLine($"{t.Kind,-12}{t.Address:X4}       {t.Value:X2}");
                break;
            case 2:
                if (machine.Breaks.Count == 0 && sourceBreaks.Count == 0) sb.Append("No breakpoints. Click the source gutter or a disassembly row to set one.");
                else foreach (var a in machine.Breaks)
                {
                    string src=linked?.SourceMap.GetValueOrDefault(a) is SourceLocation loc?$"   /   {loc.File}:{loc.Line}":
                        sourceMap.TryGetValue(a,out int number)?$"   /   Line {number}":"";

                    sb.AppendLine($"{a:X4}    {machine.Inspect(a)}{src}");
                }
                foreach(var b in sourceBreaks.Where(b=>!boundBreaks.ContainsKey(b)).OrderBy(b=>b.File).ThenBy(b=>b.Line))
                    sb.AppendLine($"Pending   /   {b.File}:{b.Line}");
                break;
            case 3: sb.Append(buildLog); break;
            case 4: sb.Append(StatisticsText());break;
        }
        Log.Text = sb.ToString();
    }
}
