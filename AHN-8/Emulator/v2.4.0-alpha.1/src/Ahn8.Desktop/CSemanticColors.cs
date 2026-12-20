using System.Text.RegularExpressions;
using Avalonia.Media;
using AvaloniaEdit.Document;
using AvaloniaEdit.Rendering;

namespace Ahn8.Studio;

public enum CIdentifierColor { EnumValue, StructType, StructField }
public sealed record CColorSpan(int Offset,int Length,CIdentifierColor Color);

// A tolerant token scan, independent of successful compilation. Shared
// project headers contribute their declarations. Comments and strings
// are consumed as whole tokens and never recolored.
public static class CSourceColors
{
    private static readonly Regex TokenPattern=new("""//[^\r\n]*|/\*[\s\S]*?(?:\*/|\z)|"(?:\\.|[^"\\])*"?|'(?:\\.|[^'\\])*'?|[A-Za-z_]\w*|->|[{}();,.=\[\]]|\S""",RegexOptions.CultureInvariant);
    private sealed record Tok(string Text,int Offset)
    {
        internal bool Id=>Text.Length>0&&(char.IsAsciiLetter(Text[0])||Text[0]=='_');
    }
    private static Tok[] Tokens(string text)=>TokenPattern.Matches(text).Cast<Match>()
        .Where(m=>!m.Value.StartsWith("//")&&!m.Value.StartsWith("/*"))
        .Select(m=>new Tok(m.Value,m.Index)).ToArray();

    public static IReadOnlyList<CColorSpan> Analyze(string current,IEnumerable<string> otherSources)
    {
        HashSet<string> enums=new(StringComparer.Ordinal),records=new(StringComparer.Ordinal);
        void Discover(Tok[] ts)
        {
            for(int i=0;i<ts.Length;i++)
            {
                string kind=ts[i].Text;
                if(kind is not ("struct" or "union" or "enum"))continue;
                int j=i+1;
                if(j<ts.Length&&ts[j].Id)
                {
                    if(kind is "struct" or "union")records.Add(ts[j].Text);
                    j++;
                }
                bool alias=i>0&&ts[i-1].Text=="typedef";
                if(j<ts.Length&&ts[j].Text=="{")
                {
                    int braces=1,parens=0,brackets=0;
                    bool wantName=true;
                    for(j++;j<ts.Length&&braces>0;j++)
                    {
                        string t=ts[j].Text;
                        if(t=="{"){braces++;continue;}
                        if(t=="}"){braces--;continue;}
                        if(braces!=1)continue;
                        if(kind=="enum")
                        {
                            if(t=="(")parens++;
                            else if(t==")")parens=Math.Max(0,parens-1);
                            else if(t=="[")brackets++;
                            else if(t=="]")brackets=Math.Max(0,brackets-1);
                            else if(t==","&&parens==0&&brackets==0)wantName=true;
                            else if(wantName&&ts[j].Id){enums.Add(t);wantName=false;}
                        }
                    }
                }
                if((kind is "struct" or "union")&&alias)
                {
                    // Simple typedef aliases (including pointer and array declarators).
                    for(;j<ts.Length&&ts[j].Text!=";";j++)
                    {
                        if(ts[j].Id&&ts[j].Text is not ("const" or "volatile"))
                        {records.Add(ts[j].Text);break;}
                    }
                }
            }
        }
        Tok[] active=Tokens(current);
        Discover(active);
        foreach(string other in otherSources)Discover(Tokens(other));
        List<CColorSpan> output=[];
        for(int i=0;i<active.Length;i++)
        {
            var t=active[i];
            if(!t.Id)continue;
            CIdentifierColor? color=i>0&&active[i-1].Text is "." or "->"?CIdentifierColor.StructField:
                enums.Contains(t.Text)?CIdentifierColor.EnumValue:records.Contains(t.Text)?CIdentifierColor.StructType:null;
            if(color!=null)output.Add(new(t.Offset,t.Text.Length,color.Value));
        }
        return output;
    }
}

internal sealed class CIdentifierTransformer : DocumentColorizingTransformer
{
    internal IReadOnlyList<CColorSpan> Spans=[];
    private static readonly IBrush EnumBrush=Brush.Parse("#80B8FF"),RecordBrush=Brush.Parse("#C3A6FF"),FieldBrush=Brush.Parse("#F0BF83");
    protected override void ColorizeLine(DocumentLine line)
    {
        // Binary search for the first span at or beyond this line.
        int lo=0,hi=Spans.Count;
        while(lo<hi){int m=(lo+hi)/2;if(Spans[m].Offset<line.Offset)lo=m+1;else hi=m;}
        for(int i=lo;i<Spans.Count&&Spans[i].Offset<line.EndOffset;i++)
        {
            var span=Spans[i];
            if(span.Offset+span.Length>line.EndOffset)continue;
            ChangeLinePart(span.Offset,span.Offset+span.Length,e=>e.TextRunProperties.SetForegroundBrush(
                span.Color switch {CIdentifierColor.EnumValue=>EnumBrush,CIdentifierColor.StructType=>RecordBrush,_=>FieldBrush}));
        }
    }
}
