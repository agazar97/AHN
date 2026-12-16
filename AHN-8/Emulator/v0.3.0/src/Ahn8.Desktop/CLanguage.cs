using Ahn8.Compiler;
using AvaloniaEdit.Highlighting;
using AvaloniaEdit.Highlighting.Xshd;
using System.Xml;

namespace Ahn8.Studio;

public partial class MainWindow
{
    private bool isC;
    private Compilation? compiled;
    private IHighlightingDefinition? asmSyntax, cSyntax;

    private const string CTemplate = """
        #include <stdint.h>

        // Watch the first byte at 8000.
        uint8_t result;

        int main(void)
        {
            result = 6 * 7;
            return result;
        }

        """;

    private void Language(bool c)
    {
        isC = c;
        compiled = null;
        sourceMap.Clear();
        BuildAction.Text = c ? "Compile" : "Assemble";
        SourceTitle.Text = c ? "C source" : "Source";
        CStep.IsVisible = ExportAsm.IsVisible = VariableTab.IsVisible = c;
        if (!c && memoryTab == 3)
        {
            memoryTab = 0;
            VariableTab.Classes.Remove("selected");
            MemoryTab.Classes.Add("selected");
            AddressBar.IsVisible = true;
        }
        asmSyntax ??= Editor.SyntaxHighlighting;
        if (cSyntax == null)
        {
            const string syntax = """
                <SyntaxDefinition name="AHN8-C" xmlns="http://icsharpcode.net/sharpdevelop/syntaxdefinition/2008">
                  <Color name="Comment" foreground="#879DB9" />
                  <Color name="Keyword" foreground="#CAAAFF"/>
                  <Color name="Type" foreground="#70E6C3"/>
                  <Color name="Number" foreground="#FFBE78"/>
                  <Color name="Quoted" foreground="#EAD28D"/>
                  <Color name="Function" foreground="#8EC7FF"/>
                  <RuleSet>
                    <Span color="Comment" begin="//"/>
                    <Span color="Comment" begin="/\*" end="\*/" multiline="true"/>
                    <Span color="Quoted" begin="&quot;" end="&quot;"/>
                    <Span color="Quoted" begin="'" end="'"/>
                    <Span color="Keyword" begin="\#"/>
                    <Rule color="Type">\b(volatile|static|const|typedef|int|void|short|signed|unsigned|char|bool|_Bool|u?int(8|16)_t|size_t|u?intptr_t|ptrdiff_t)\b</Rule>
                    <Rule color="Keyword">\b(for|if|else|while|do|return|break|continue|sizeof|true|false|NULL)\b</Rule>
                    <Rule color="Number">\b(0[xX][0-9a-fA-F]+|0[bB][01]+|[0-9]+)[uU]?\b</Rule>
                    <Rule color="Function">\b[A-Za-z_]\w*(?=\s*\()</Rule>
                  </RuleSet>
                </SyntaxDefinition>
                """;
            using var xr = XmlReader.Create(new StringReader(syntax));
            cSyntax = HighlightingLoader.Load(xr, HighlightingManager.Instance);
        }
        Editor.SyntaxHighlighting = c ? cSyntax : asmSyntax;
    }

    private void SourceBreakpoint()
    {
        if (Stale || binary || program == null) { Message("Build source before setting a line breakpoint.", Orange); return; }
        int number = Editor.TextArea.Caret.Line;
        foreach (var address in instructions)
        {
            if (sourceMap.GetValueOrDefault(address) != number) continue;
            bool added = machine.Breaks.Add(address);
            if (!added) machine.Breaks.Remove(address);
            Stop();
            viewAddress = address;
            DrawListing(true);
            DrawLog();
            HighlightSource(true);
            Message($"{(added ? "Set" : "Removed")} breakpoint at {address:X4} on line {number}.");
            return;
        }
        Message($"No instruction on line {number}. Choose an executable statement.",Orange);
    }

    // Stop at a new mapped source line, even inside a called function.
    // Bound a single command so a one-line infinite loop cannot lock the UI.
    private void NextLine()
    {
        if (!isC || Stale || Running || compiled == null || S.Mode == CpuMode.Illegal) return;
        int previous = sourceMap.GetValueOrDefault(S.PC);
        for (int count = 0; count < 50000; count++)
        {
            machine.Advance();
            int number = sourceMap.GetValueOrDefault(S.PC);
            if (S.Mode != CpuMode.Run) { Report(); Refresh(); return; }
            if (machine.BreakHere()) { Message($"Breakpoint at {S.PC:X4}."); Refresh(); return; }
            if (number != 0 && number != previous)
            {
                Message($"C line {number}   /   PC {S.PC:X4}");
                Refresh();
                return;
            }
        }
        Message("Paused after 50,000 instructions on the same C line.", Orange);
        Refresh();
    }

    private void DrawVariables(Action<string,Avalonia.Media.IBrush> show)
    {
        if (compiled == null || Stale) { show("Compile to refresh C variables.",Dim); return; }
        show("ADDR   SCOPE         TYPE          NAME             VALUE",Dim);
        int count = 0;
        foreach (var v in compiled.Variables.OrderBy(v=>v.Function == null))
        {
            if (S.PC < v.Start || S.PC >= v.End) continue;
            int addr = v.Offset;
            if (v.Function != null)
            {
                if (S.Pair(3) is < 0xA000 or >= 0xC000) continue;
                addr += S.Pair(3);
            }
            if (++count > 128) { show("Showing the first 128 visible variables.", Dim); break; }
            int ValueAt(int index)
            {
                ushort a = unchecked((ushort)(addr + index*v.Width));
                int x = machine.Ram.Read(a);
                if (v.Width == 2) x |= machine.Ram.Read(unchecked((ushort)(a+1))) << 8;
                if (!v.Signed) return x;
                return v.Width == 2 ? unchecked((short)x) : unchecked((sbyte)x);
            }
            string ty = v.Count == 0 ? v.Type : $"{v.Type}[{v.Count}]";
            string Format(int i)
            {
                int n = ValueAt(i);
                return v.Pointer ? $"0x{n:X4}" : n.ToString();
            }
            string value = v.Count == 0 ? Format(0) :
                "[" + string.Join(", ", Enumerable.Range(0,Math.Min(12,v.Count)).Select(Format)) + (v.Count>12 ? ", …]" : "]");
            show($"{addr:X4}   {v.Function ?? "global",-13} {ty,-13} {v.Name,-16} {value}",v.Function==null?Blue:Paper);
        }
        if (count == 0) show("No variables in scope at this instruction.",Dim);
    }

    private string? RuntimeFault => S.Mode == CpuMode.Halt ? compiled?.FaultAt(S.PC) : null;
}
