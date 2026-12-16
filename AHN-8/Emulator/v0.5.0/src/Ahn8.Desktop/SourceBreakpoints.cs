using Ahn8.Assembly;

namespace Ahn8.Studio;

public partial class MainWindow
{
    private readonly HashSet<(string File,int Line)> sourceBreaks=[];
    private readonly Dictionary<(string File,int Line),ushort> boundBreaks=[];
    private BreakpointMargin gutter=null!;
    private string lastEditText="";
    private void ClearAllBreakpoints()
    {
        sourceBreaks.Clear();
        boundBreaks.Clear();
        machine.Breaks.Clear();
        currentLine.Breaks.Clear();
        gutter?.InvalidateVisual();
    }
    private int Marker(int line)
    {
        if(binary)return 0;
        var key=(filename,line);
        if(sourceBreaks.Contains(key))return !Stale&&boundBreaks.ContainsKey(key)?2:3;
        if(!Stale&&sourceMap.Any(p=>p.Value==line&&machine.Breaks.Contains(p.Key)))return 2;
        return !Stale&&sourceMap.ContainsValue(line)?1:0;
    }
    private ushort? AddressFor(string file,int line)
    {
        IEnumerable<ushort> addresses = linked==null
            ? (file==filename?sourceMap.Where(p=>p.Value==line).Select(p=>p.Key):Enumerable.Empty<ushort>())
            : linked.SourceMap.Where(p=>p.Value.File==file&&p.Value.Line==line).Select(p=>p.Key);
        return addresses.Order().Select(p=>(ushort?)p).FirstOrDefault();
    }
    private void BindSourceBreakpoints()
    {
        foreach(var addr in boundBreaks.Values)machine.Breaks.Remove(addr);
        boundBreaks.Clear();
        if(Stale||binary)return;
        foreach(var key in sourceBreaks)
            if(AddressFor(key.File,key.Line) is ushort pc)
            {
                boundBreaks[key]=pc;
                machine.Breaks.Add(pc);
            }
    }
    private void ToggleLineBreakpoint(int line)
    {
        if(binary||line<1||line>Editor.Document.LineCount)return;
        Stop();
        var key=(filename,line);
        if(sourceBreaks.Remove(key))
        {
            if(boundBreaks.Remove(key,out ushort a))machine.Breaks.Remove(a);
            Message($"Removed breakpoint on {filename}:{line}.");
        }
        else
        {
            ushort? address=Stale?null:AddressFor(filename,line);
            if(!Stale&&address==null)
            {
                Message($"No executable instruction on line {line}.",Orange);return;
            }
            if(address is ushort existing&&machine.Breaks.Remove(existing))
                Message($"Removed breakpoint at {existing:X4}.");
            else
            {
                sourceBreaks.Add(key);
                if(address is ushort pc)
                {
                    machine.Breaks.Add(pc); boundBreaks[key]=pc;
                    viewAddress=pc;Message($"Set breakpoint on {filename}:{line} at {pc:X4}.");
                }
                else Message($"Pending breakpoint on {filename}:{line}. Build to bind.",Orange);
            }
        }
        HighlightSource(true);DrawListing(true);DrawLog();
    }
    private void ToggleAddress(ushort address)
    {
        if(machine.Breaks.Remove(address))
        {
            foreach(var key in boundBreaks.Where(p=>p.Value==address).Select(p=>p.Key).ToArray())
            {
                sourceBreaks.Remove(key);boundBreaks.Remove(key);
            }
        }
        else machine.Breaks.Add(address);
    }
    // Preserve breakpoints above edits and shift those below inserted/deleted
    // lines. Breakpoints in a replaced span stay at its first surviving line.
    private void MoveBreakpoints(string next)
    {
        string old=lastEditText;
        int prefix=0, suffix=0;
        while(prefix<old.Length&&prefix<next.Length&&old[prefix]==next[prefix])prefix++;
        while(suffix<old.Length-prefix&&suffix<next.Length-prefix&&old[old.Length-1-suffix]==next[next.Length-1-suffix])suffix++;
        int first=1+old.AsSpan(0,prefix).Count('\n');
        int oldRows=old.AsSpan(prefix,old.Length-prefix-suffix).Count('\n');
        int newRows=next.AsSpan(prefix,next.Length-prefix-suffix).Count('\n');
        int max=1+next.AsSpan().Count('\n');
        var moved=sourceBreaks.Where(k=>k.File==filename).ToArray();
        foreach(var key in moved)sourceBreaks.Remove(key);
        bool insertBefore=oldRows==0&&newRows>0&&(prefix==0||old[prefix-1]=='\n')&&old.Length==prefix+suffix;
        foreach(var key in moved)
        {
            int n=insertBefore&&key.Line>=first?key.Line+newRows:key.Line>first+oldRows?key.Line-oldRows+newRows:
                key.Line>=first?first+Math.Min(key.Line-first,newRows):key.Line;
            sourceBreaks.Add((filename,Math.Clamp(n,1,max)));
        }
        foreach(var addr in boundBreaks.Values)machine.Breaks.Remove(addr);
        boundBreaks.Clear();
        lastEditText=next;
    }
}

