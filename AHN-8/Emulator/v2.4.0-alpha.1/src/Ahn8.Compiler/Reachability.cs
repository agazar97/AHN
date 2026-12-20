namespace Ahn8.Compiler;

/// <summary>Conservative source-level function reachability; no function pointers exist in this C dialect.</summary>
internal static class Reachability
{
    internal static int Prune(Unit unit,IReadOnlySet<string>? required)
    {
        var live=new HashSet<Function>();
        var imports=new HashSet<string>(StringComparer.Ordinal);
        void ExprRefs(Expr? e)
        {
            if(e==null)return;
            if(e.Fn!=null)Visit(e.Fn);
            if(e.Var?.Label is {} label)imports.Add(label);
            ExprRefs(e.A);ExprRefs(e.B);ExprRefs(e.C);
            if(e.Args!=null)foreach(var a in e.Args)ExprRefs(a);
        }
        void StatementRefs(Statement? s)
        {
            switch(s)
            {
                case Block b:foreach(var child in b.Items)StatementRefs(child);break;
                case Init i:
                    if(i.Values!=null)foreach(var e in i.Values)ExprRefs(e);
                    if(i.Members!=null)foreach(var m in i.Members)ExprRefs(m.Value);
                    break;
                case ActionStmt a:ExprRefs(a.Value);break;
                case LabelStmt l:StatementRefs(l.Body);break;
                case Branch b:ExprRefs(b.Test);StatementRefs(b.Yes);StatementRefs(b.No);break;
                case Loop l:ExprRefs(l.Test);StatementRefs(l.Body);ExprRefs(l.Next);break;
                case SwitchStmt sw:ExprRefs(sw.Test);foreach(var c in sw.Clauses)foreach(var st in c.Items)StatementRefs(st);break;
            }
        }
        void Visit(Function f){if(live.Add(f))StatementRefs(f.Body);}
        // User A8O public functions must remain available to other modules/ASM.
        // Trusted bundled library modules may specialize to the imports that selected them.
        foreach(var f in unit.Functions.Values)
            if(f.Body!=null&&!f.Static&&(required==null||required.Contains(f.Name.Text)))Visit(f);
        foreach(var g in unit.Globals)StatementRefs(g);
        int removed=0;
        foreach(var f in unit.Functions.Values.ToArray())
        {
            if(live.Contains(f))continue;
            if(f.Body!=null)removed++;
            unit.Functions.Remove(f.Name.Text);
        }
        foreach(var entry in unit.Imports.ToArray())
            if(entry.Value.Label==null||!imports.Contains(entry.Value.Label))unit.Imports.Remove(entry.Key);
        return removed;
    }
}
