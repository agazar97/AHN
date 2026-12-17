using Ahn8.Assembly;
using System.Text;
using System.Text.RegularExpressions;

namespace Ahn8.Compiler;

public sealed record HeaderSource(string Name,string Text);
public delegate HeaderSource? HeaderResolver(string name);

internal sealed record PreparedSource(string Text,SourceLocation[] Lines,bool RequiresLink)
{
    internal SourceLocation Origin(int line)=>Lines[Math.Clamp(line-1,0,Lines.Length-1)];
    internal CompileError Remap(CompileError error)
    {
        if(error.File!=null)return error;
        var loc=Origin(error.Line);
        return new CompileError(loc.Line,error.Column,error.Detail,loc.File);
    }
}

// Bounded, target-only preprocessing. No host files are opened here.
// Each emitted physical line has its original file/line, even in headers.
internal static class Preprocessor
{
    internal static PreparedSource Prepare(string source,string name,HeaderResolver? resolver)
    {
        List<string> rows=[];
        List<SourceLocation> locations=[];
        Dictionary<string,string> macros=new(StringComparer.Ordinal);
        HashSet<string> once=new(StringComparer.OrdinalIgnoreCase);
        int size=0;
        bool link=false;
        void Emit(string row,string file,int line)
        {
            size+=row.Length+1;
            if(size>2_000_000||rows.Count>=150_000)throw new CompileError(line,1,"Expanded source limit exceeded.",file);
            rows.Add(row);locations.Add(new(file,line));
        }
        bool Condition(string text,CompileError err)
        {
            text=text.Trim();
            // The common guard expressions: defined(NAME), !defined NAME,
            // integer literals and object-like integer macro names.
            var defined=Regex.Match(text,@"^(!\s*)?defined\s*(?:\(\s*([A-Za-z_]\w*)\s*\)|([A-Za-z_]\w*))$");
            if(defined.Success)
            {
                string key=defined.Groups[2].Success?defined.Groups[2].Value:defined.Groups[3].Value;
                return macros.ContainsKey(key)!=defined.Groups[1].Success;
            }
            bool negate=text.StartsWith('!');
            if(negate)text=text[1..].Trim();
            for(int i=0;i<32&&Regex.IsMatch(text,@"^[A-Za-z_]\w*$");i++)
                text=macros.GetValueOrDefault(text,"0").Trim();
            if(text.StartsWith('(')&&text.EndsWith(')'))text=text[1..^1].Trim();
            try{return (Lexer.Integer(new Token(text,err.Line,err.Column)).Bits!=0)!=negate;}
            catch(Exception ex) when(ex is CompileError or ArgumentException or IndexOutOfRangeException)
            {throw new CompileError(err.Line,err.Column,"#if supports integer constants/macros and defined(NAME), optionally negated.",err.File);}
        }
        void Visit(string input,string file,int depth)
        {
            if(depth>32)throw new CompileError(1,1,"Include nesting exceeds 32; check include guards.",file);
            if(once.Contains(file))return;
            if(input.Length>2_000_000)throw new CompileError(1,1,"Source exceeds two million characters.",file);
            bool comment=false, active=true;
            Stack<(bool Parent,bool Test,bool Else)> conditions=[];
            string[] lines=input.ReplaceLineEndings("\n").Split('\n');
            for(int i=0;i<lines.Length;i++)
            {
                int line=i+1;
                string row=CleanLine(lines[i],ref comment);
                string trim=row.Trim();
                if(!trim.StartsWith('#'))
                {
                    Emit(active?row:"",file,line);continue;
                }
                var directive=Regex.Match(trim,@"^#\s*([A-Za-z_]\w*)\s*(.*)$");
                string cmd=directive.Groups[1].Value, arg=directive.Groups[2].Value.Trim();
                var err=new CompileError(line,1,$"Invalid #{cmd} directive.",file);
                bool Name(string s)=>Regex.IsMatch(s,@"^[A-Za-z_]\w*$");
                Emit("",file,line);
                if(cmd is "ifdef" or "ifndef" or "if")
                {
                    if(conditions.Count>=64)throw new CompileError(line,1,"Conditional nesting limit exceeded.",file);
                    if(cmd!="if"&&!Name(arg))throw err;
                    bool test=active&&(cmd=="if"?Condition(arg,err):macros.ContainsKey(arg)==(cmd=="ifdef"));
                    conditions.Push((active,test,false));active=test;continue;
                }
                if(cmd=="elif")
                {
                    if(conditions.Count==0)throw err;
                    var c=conditions.Pop();if(c.Else)throw err;
                    bool test=c.Parent&&!c.Test&&Condition(arg,err);
                    conditions.Push((c.Parent,c.Test||test,false));active=test;continue;
                }
                if(cmd=="else")
                {
                    if(arg!=""||conditions.Count==0)throw err;
                    var c=conditions.Pop();if(c.Else)throw err;
                    conditions.Push((c.Parent,c.Test,true));active=c.Parent&&!c.Test;continue;
                }
                if(cmd=="endif")
                {
                    if(arg!=""||conditions.Count==0)throw err;
                    active=conditions.Pop().Parent;continue;
                }
                if(!active)continue;
                switch(cmd)
                {
                    case "define":
                    {
                        var define=Regex.Match(arg,@"^([A-Za-z_]\w*)(.*)$");
                        if(!define.Success||define.Groups[2].Value.StartsWith('('))
                            throw new CompileError(line,1,"Only object-like macros are supported.",file);
                        macros[define.Groups[1].Value]=define.Groups[2].Value.Trim();
                        rows[^1]=row;size+=row.Length;break;
                    }
                    case "undef":
                        if(!Name(arg))throw err;
                        macros.Remove(arg);rows[^1]=row;size+=row.Length;break;
                    case "pragma":
                        if(arg!="once")throw err;
                        once.Add(file);break;
                    case "include":
                    {
                        bool quoted=arg.Length>=3&&arg[0]=='"'&&arg[^1]=='"';
                        bool system=arg.Length>=3&&arg[0]=='<'&&arg[^1]=='>';
                        if(!quoted&&!system)throw err;
                        string header=arg[1..^1].Trim();
                        if(!SourceProject.ValidName(header)||!header.EndsWith(".h",StringComparison.OrdinalIgnoreCase))
                            throw new CompileError(line,1,"Include a simple .h filename.",file);
                        HeaderSource? found=quoted?resolver?.Invoke(header):null;
                        if(found==null&&system&&RuntimeLibrary.Headers.TryGetValue(header,out string? builtIn))
                            found=new(header,builtIn);
                        if(found==null)throw new CompileError(line,1,$"Header '{header}' was not found.",file);
                        if(quoted||RuntimeLibrary.RequiresLink(header))link=true;
                        Visit(found.Text,found.Name,depth+1);
                        break;
                    }
                    case "error": throw new CompileError(line,1,arg,file);
                    default:throw new CompileError(line,1,$"Unsupported preprocessor directive #{cmd}.",file);
                }
            }
            if(comment)throw new CompileError(lines.Length,1,"Unterminated block comment.",file);
            if(conditions.Count>0)throw new CompileError(lines.Length,1,"Missing #endif.",file);
        }
        Visit(source,name,0);
        return new(string.Join('\n',rows),locations.ToArray(),link);
    }

    // Replace comments with spaces, retaining columns and quoted literals.
    internal static string CleanLine(string row,ref bool comment)
    {
        char[] chars=row.ToCharArray();
        for(int i=0;i<row.Length;)
        {
            if(comment)
            {
                if(i+1<row.Length&&row[i]=='*'&&row[i+1]=='/')
                {chars[i]=chars[i+1]=' ';i+=2;comment=false;}
                else chars[i++]=' ';
            }
            else if(row[i] is '"' or '\'')
            {
                char q=row[i++];
                while(i<row.Length)
                {
                    char c=row[i++];
                    if(c=='\\'&&i<row.Length)i++;
                    else if(c==q)break;
                }
            }
            else if(i+1<row.Length&&row[i]=='/'&&row[i+1]=='/')
            { Array.Fill(chars,' ',i,row.Length-i);break; }
            else if(i+1<row.Length&&row[i]=='/'&&row[i+1]=='*')
            {chars[i]=chars[i+1]=' ';i+=2;comment=true;}
            else i++;
        }
        return new(chars);
    }

    internal static string RenameInclude(string text,string oldName,string newName)
    {
        // Preserve newline style, whitespace and comments, and replace only
        // quoted include operands identified outside comments.
        bool comment=false;
        var rows=Regex.Split(text,@"(\r\n|\n|\r)");
        for(int i=0;i<rows.Length;i+=2)
        {
            string row=CleanLine(rows[i],ref comment);
            var match=Regex.Match(row,"^\\s*#\\s*include\\s*\"([^\"]+)\"\\s*$");
            if(match.Success&&match.Groups[1].Value.Equals(oldName,StringComparison.OrdinalIgnoreCase))
            {
                var g=match.Groups[1];rows[i]=rows[i][..g.Index]+newName+rows[i][(g.Index+g.Length)..];
            }
        }
        return string.Concat(rows);
    }
}
