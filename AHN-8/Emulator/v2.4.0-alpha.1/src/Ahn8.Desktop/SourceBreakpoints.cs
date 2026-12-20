using Ahn8.Assembly;

namespace Ahn8.Studio;

public partial class MainWindow
{
    private readonly HashSet<(string File,int Line)> sourceBreaks=[];
    private readonly Dictionary<(string File,int Line),ushort[]> boundBreaks=[];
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
    private ushort[] AddressesFor(string file,int line)
    {
        if(linked==null)return file==filename?sourceMap.Where(p=>p.Value==line).Select(p=>p.Key).Order().Take(1).ToArray():[];
        // A static function defined in a header may be instantiated in
        // several translation units. Bind the first mapped instruction in
        // every module containing that source line.
        return linked.Modules.Select(m=>linked.SourceMap.Where(p=>p.Value.File==file&&p.Value.Line==line&&
                p.Key>=m.TextAddress&&p.Key<m.TextAddress+m.Object.Text.Length)
            .Select(p=>(ushort?)p.Key).Order().FirstOrDefault())
            .Where(a=>a.HasValue).Select(a=>a!.Value).Order().ToArray();
    }
    private void BindSourceBreakpoints()
    {
        foreach(var addr in boundBreaks.Values.SelectMany(a=>a))machine.Breaks.Remove(addr);
        boundBreaks.Clear();
        if(Stale||binary)return;
        foreach(var key in sourceBreaks)
        {
            var addresses=AddressesFor(key.File,key.Line);
            if(addresses.Length==0)continue;
            boundBreaks[key]=addresses;
            foreach(var pc in addresses)machine.Breaks.Add(pc);
        }
    }
    private void ToggleLineBreakpoint(int line)
    {
        if(binary||line<1||line>Editor.Document.LineCount)return;
        Stop();
        var key=(filename,line);
        if(sourceBreaks.Remove(key))
        {
            if(boundBreaks.Remove(key,out var a))foreach(var pc in a)machine.Breaks.Remove(pc);
            Message($"Removed breakpoint on {filename}:{line}.");
        }
        else
        {
            ushort[] addresses=Stale?[]:AddressesFor(filename,line);
            if(!Stale&&addresses.Length==0)
            {
                Message($"No executable instruction on line {line}.",Orange);return;
            }
            if(addresses.Length>0&&addresses.All(machine.Breaks.Contains))
            {
                foreach(var pc in addresses)machine.Breaks.Remove(pc);
                Message($"Removed breakpoint on {filename}:{line}.");
            }
            else
            {
                sourceBreaks.Add(key);
                if(addresses.Length>0)
                {
                    foreach(var pc in addresses)machine.Breaks.Add(pc);
                    boundBreaks[key]=addresses;
                    viewAddress=addresses[0];Message($"Set breakpoint on {filename}:{line} at {addresses[0]:X4}"+(addresses.Length>1?$" (+{addresses.Length-1} copies).":"."));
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
            foreach(var key in boundBreaks.Where(p=>p.Value.Contains(address)).Select(p=>p.Key).ToArray())
            {
                sourceBreaks.Remove(key);if(boundBreaks.Remove(key,out var pcs))foreach(var pc in pcs)machine.Breaks.Remove(pc);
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
        foreach(var addr in boundBreaks.Values.SelectMany(a=>a))machine.Breaks.Remove(addr);
        boundBreaks.Clear();
        lastEditText=next;
    }
}

