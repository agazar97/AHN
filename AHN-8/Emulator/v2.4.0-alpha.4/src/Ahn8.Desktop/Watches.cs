using Ahn8.Compiler;
using Avalonia.Media;

namespace Ahn8.Studio;

public partial class MainWindow
{
    private readonly List<string> watchExpressions=[];
    private string? selectedWatch;
    private readonly HashSet<string> toggledAggregates=[];
    private WatchEvaluator? Inspector()=>compiled==null||Stale?null:new(compiled,S.PC,S.Pair(3),machine.Peek);

    private void AddWatchExpression()
    {
        string expression=WatchInput.Text?.Trim()??"";
        if(expression.Length is <1 or >512){Message("Enter an expression of 1–512 characters.",Orange);return;}
        if(!watchExpressions.Contains(expression))
        {
            if(watchExpressions.Count>=64){Message("Up to 64 watches per session.",Orange);return;}
            watchExpressions.Add(expression);
        }
        selectedWatch=expression;WatchInput.Text="";DrawMemory();
    }
    private void RemoveWatchExpression()
    {
        if(selectedWatch!=null)watchExpressions.Remove(selectedWatch);
        selectedWatch=null;DrawMemory();
    }

    private void DrawTypedVariables(Action<string,IBrush,Action?> show)
    {
        var inspector=Inspector();
        if(inspector==null||compiled?.DebugModules==null||compiled.DebugModules.Length==0)
        {
            DrawLegacyVariables((s,b)=>show(s,b,null));return;
        }
        show("ADDR   SCOPE        TYPE             NAME / VALUE",Dim,null);
        int count=0;
        var roots=inspector.Visible().DistinctBy(v=>(v.Name,v.Value.Address,v.Scope)).Take(128).ToArray();
        void Walk(string name,WatchValue value,string scope,string key,int depth,IBrush color)
        {
            if(count>=256)return;
            count++;
            bool aggregate=value.Type.Aggregate;
            bool defaultOpen=depth<3&&((value.Type.Kind is "struct" or "union")||value.Type.Kind=="array"&&value.Type.Element.Aggregate);
            bool expand=aggregate&&(defaultOpen!=toggledAggregates.Contains(key));
            string sign=aggregate?(expand?"▾ ":"▸ "):"  ";
            string text;
            try{text=inspector.Format(value);}
            catch(WatchError ex){text=ex.Message;color=Orange;}
            string prefix=new string(' ',depth*2)+sign;
            show($"{value.Address:X4}   {scope,-12} {value.Type.Name,-16} {prefix}{name} = {text}",color,
                aggregate?()=>{if(!toggledAggregates.Add(key))toggledAggregates.Remove(key);DrawMemory();}:null);
            if(expand&&depth<12)
            {
                foreach(var (suffix,child) in inspector.Children(value))
                    Walk(name+suffix,child,"",key+suffix,depth+1,Paper);
                if(value.Type.Kind=="array"&&value.Type.Length>12)show("       … first 12 elements; use a watch for other indices",Dim,null);
            }
        }
        foreach(var root in roots)
            Walk(root.Name,root.Value,root.Scope,root.Module+":"+root.Start+":"+root.Name,0,root.Scope=="global"?Blue:Paper);
        if(count==0)show("No variables in scope at this instruction.",Dim,null);
        if(count>=256)show("Showing the first 256 visible entries. Collapse aggregates or use Watches.",Dim,null);
    }

    private void DrawWatches(Action<string,IBrush,Action?> show)
    {
        show("EXPRESSION / VALUE                         TYPE / ADDRESS",Dim,null);
        var inspector=Inspector();
        foreach(string exp in watchExpressions)
        {
            string marker=exp==selectedWatch?"● ":"  ";
            string value,type;
            IBrush brush=exp==selectedWatch?Accent:Paper;
            try
            {
                if(inspector==null)throw new WatchError("Build the C program to evaluate.");
                var result=inspector.Evaluate(exp);
                value=inspector.Format(result);
                type=result.Type.Name+(result.Address is int a?$" @ {a:X4}":"");
            }
            catch(WatchError ex){value=ex.Message;type="";brush=Orange;}
            show($"{marker}{exp} = {value}    {type}",brush,()=>{selectedWatch=exp;DrawMemory();});
        }
        if(watchExpressions.Count==0)show("Add a read-only expression. Examples: x + 1, packet.count, p->text[0]",Dim,null);
        RemoveWatch.IsEnabled=selectedWatch!=null&&watchExpressions.Contains(selectedWatch);
    }
}
