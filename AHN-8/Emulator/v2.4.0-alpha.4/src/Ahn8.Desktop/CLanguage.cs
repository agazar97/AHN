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
    private readonly CIdentifierTransformer cIdentifierColors=new();
    private void RefreshCColors()
    {
        cIdentifierColors.Spans=isC&&!binary?CSourceColors.Analyze(Editor.Text,files?.Where(f=>f.Name!=filename&&SourceProject.IsCFile(f.Name)).Select(f=>f.Text)??[]):[];
        Editor.TextArea.TextView.Redraw();
    }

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

    private void Language(bool c,bool preserve=false)
    {
        isC = c;
        if(!preserve)compiled = null;
        sourceMap.Clear();
        BuildAction.Text = c ? "Compile" : "Assemble";
        SourceTitle.Text = c ? (SourceProject.IsHeader(filename)?"C header":"C source") : "Source";
        CStep.IsVisible = COver.IsVisible = Optimizer.IsVisible = VariableTab.IsVisible = WatchTab.IsVisible = CProgram;
        ExportAsm.IsVisible = c||InProject;
        if (!CProgram && memoryTab is 3 or 4)
        {
            memoryTab = 0;
            VariableTab.Classes.Remove("selected");
            WatchTab.Classes.Remove("selected");WatchBar.IsVisible=false;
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
                    <Rule color="Type">\b(volatile|static|extern|const|typedef|struct|union|enum|int|void|short|long|float|double|signed|unsigned|char|bool|_Bool|u?int(8|16|32|64)_t|size_t|u?intptr_t|ptrdiff_t)\b</Rule>
                    <Rule color="Keyword">\b(for|if|else|while|do|switch|case|default|return|break|continue|goto|sizeof|offsetof|true|false|NULL)\b</Rule>
                    <Rule color="Number">(?&lt;!\w)(0[xX][0-9a-fA-F]+([uU]([lL]{1,2})?|[lL]{1,2}[uU]?)?|0[bB][01]+([uU]([lL]{1,2})?|[lL]{1,2}[uU]?)?|([0-9]+\.[0-9]*|\.[0-9]+)([eE][+-]?[0-9]+)?[fF]?|[0-9]+[eE][+-]?[0-9]+[fF]?|[0-9]+([uU]([lL]{1,2})?|[lL]{1,2}[uU]?)?)(?!\w)</Rule>
                    <Rule color="Function">\b[A-Za-z_]\w*(?=\s*\()</Rule>
                  </RuleSet>
                </SyntaxDefinition>
                """;
            using var xr = XmlReader.Create(new StringReader(syntax));
            cSyntax = HighlightingLoader.Load(xr, HighlightingManager.Instance);
        }
        Editor.SyntaxHighlighting = c ? cSyntax : asmSyntax;
    }

    private void SourceBreakpoint() => ToggleLineBreakpoint(Editor.TextArea.Caret.Line);

    // Stop at a new mapped source line, even inside a called function.
    // Bound a single command so a one-line infinite loop cannot lock the UI.
    private void NextLine(bool over=false)
    {
        if (!CProgram || Stale || Running || compiled == null || S.Mode == CpuMode.Illegal) return;
        var prevLocation=linked?.SourceMap.GetValueOrDefault(S.PC);
        int startDepth=machine.CallDepth;
        int previous = sourceMap.GetValueOrDefault(S.PC);
        for (int count = 0; count < 50000; count++)
        {
            machine.Advance();
            var loc=linked?.SourceMap.GetValueOrDefault(S.PC);
            int number=linked==null?sourceMap.GetValueOrDefault(S.PC):loc?.Line??0;
            if (S.Mode != CpuMode.Run) { Report(); Refresh(); return; }
            if (machine.BreakHere()) { Message($"Breakpoint at {S.PC:X4}."); Refresh(); return; }
            bool visible=number!=0&&(linked==null||files?.Any(f=>f.Name==loc!.File)==true);
            bool changed=linked!=null?loc!=prevLocation:number!=previous;
            if(visible && (changed||machine.CallDepth<startDepth) &&
               (!over||previous==0&&prevLocation==null||machine.CallDepth<=startDepth))
            {
                Message($"C line {number}   /   PC {S.PC:X4}");
                Refresh();
                return;
            }
        }
        Message("Paused after 50,000 instructions on the same C line.", Orange);
        Refresh();
    }

    private void DrawLegacyVariables(Action<string,Avalonia.Media.IBrush> show)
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
            string ValueAt(int index)
            {
                ushort a=unchecked((ushort)(addr+index*v.Width));
                ulong x=0;
                for(int j=0;j<v.Width;j++)x|=(ulong)machine.Peek(unchecked((ushort)(a+j)))<<(8*j);
                if(v.Pointer)return $"0x{x:X4}";
                if(v.Type=="float")return BitConverter.UInt32BitsToSingle(unchecked((uint)x)).ToString("R",System.Globalization.CultureInfo.InvariantCulture);
                if(v.Type=="double")return BitConverter.UInt64BitsToDouble(x).ToString("R",System.Globalization.CultureInfo.InvariantCulture);
                if(!v.Signed)return x.ToString();
                return (v.Width switch {1=>unchecked((sbyte)x),2=>unchecked((short)x),4=>unchecked((int)x),_=>unchecked((long)x)}).ToString();
            }
            string ty = v.Count == 0 ? v.Type : $"{v.Type}[{v.Count}]";
            string Format(int i)
            {
                return ValueAt(i);
            }
            string value = v.Count == 0 ? Format(0) :
                "[" + string.Join(", ", Enumerable.Range(0,Math.Min(12,v.Count)).Select(Format)) + (v.Count>12 ? ", …]" : "]");
            show($"{addr:X4}   {v.Function ?? "global",-13} {ty,-13} {v.Name,-16} {value}",v.Function==null?Blue:Paper);
        }
        if (count == 0) show("No variables in scope at this instruction.",Dim);
    }

    private string? RuntimeFault => S.Mode == CpuMode.Halt ? compiled?.FaultAt(S.PC) : null;
}
