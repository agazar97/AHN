using Ahn8;
using Ahn8.Assembly;
using Ahn8.Compiler;

internal static class RuntimeTests
{
    static void Check(bool ok,string context){if(!ok)throw new Exception("Runtime: "+context);}
    static (CpuState State,FlatRam Ram) Execute(byte[] image,FlatRam? memory=null)
    {
        var m=memory??new FlatRam();m.Load(image);
        var cpu=new Cpu(m);cpu.Reset();
        for(int i=0;i<1_000_000&&cpu.State.Mode==CpuMode.Run;i++)cpu.Step();
        Check(cpu.State.Mode==CpuMode.Halt&&cpu.State.SP==0xE000&&cpu.State.Pair(3)==0xC000,"normal halt and stack balance");
        return(cpu.State,m);
    }
    static void Run(string code,int answer)
    {
        var compiled=CCompiler.Compile(code);
        var (s,_)=Execute(compiled.Program.Image);
        Check(compiled.FaultAt(s.PC)==null&&s.Pair(0)==unchecked((ushort)answer),$"expected {answer}, got {s.Pair(0)} for {code}");
        Check(Assembler.Assemble(compiled.AssemblyText).Image.SequenceEqual(compiled.Program.Image),"linked reassembly");
    }
    public static void Run()
    {
        // Both copy directions, overlap, fill, compare, search and zero length.
        Run("""
            #include <string.h>
            int main(){char a[12]="abcdef";memmove(a+2,a,4);memmove(a,a+2,4);
            memset(a+4,'x',2);memcpy(a+6,"z",2);
            if(strcmp(a,"abcdxxz")||memcmp(a,"abcd",4)||memchr(a,'z',7)!=a+6)return 1;
            if(memchr(a,'Q',7)||strncmp(a,"abcd",4)||memcmp(a,"Q",0))return 2;
            return strlen(a)+35;}
            """,42);
        Run("""
            #include <string.h>
            int main(){char b[16];strncpy(b,"ab",4);if(b[2]||b[3])return 1;
            strncat(b,"cdef",2);strcat(b,"ab");
            if(strcmp(b,"abcdab")||strchr(b,'b')!=b+1||strrchr(b,'b')!=b+5)return 2;
            if(strstr(b,"cd")!=b+2||strchr(b,0)!=b+6||strstr(b,"")!=b)return 3;
            if(strchr(b,'z')||strstr(b,"xyz")||strrchr(b,'z'))return 4;
            if(strncmp(b,"az",2)>=0)return 5;return strlen(b)+36;}
            """,42);
        Run("""
            #include <ctype.h>
            #include <stdlib.h>
            int main(){
            if(!isalpha('A')||!isalnum('8')||!isdigit('8')||!isblank(9)||!iscntrl(127)||!isgraph('!')||!islower('a')||!isprint(' ')||!ispunct('?')||!isspace(13)||!isupper('Q')||!isxdigit('f'))return 1;
            if(isalpha('1')||isdigit('a')||isprint(127)||isgraph(' ')||ispunct('a')||isxdigit('g'))return 2;
            srand(7);int a=rand();srand(7);if(a!=rand())return 3;
            return abs(atoi("  -40abc"))+tolower('B')-toupper('a')-31;}
            """,42);
        Run("""
            #include <stdlib.h>
            #include <string.h>
            int main(){
            if(malloc(0)||malloc(2045)||calloc(600,600))return 1;
            uint8_t *a=calloc(8,2);uint8_t *b=malloc(100);if(!a||!b)return 2;
            for(int i=0;i<16;++i)if(a[i]!=0)return 3;
            a[0]=42; a[15]=99;uint8_t *q=realloc(a,200);
            if(!q||q[0]!=42||q[15]!=99)return 4;
            if(realloc(q,3000)||q[0]!=42)return 5;
            free(b);free(q);free(NULL);void*p=malloc(2044);if(!p||malloc(2))return 6;
            free(p);p=malloc(2044);if(!p)return 7;free(p);
            return 42;}
            """,42);
        Console.WriteLine("PASS  target libc string/memory operations, overlap, ASCII classification, deterministic rand/atoi/abs, heap exhaustion, calloc overflow/zeroing, realloc preservation, free coalescing");

        string json=File.ReadAllText(Path.Combine(AppContext.BaseDirectory,"examples","runtime.a8proj"));
        var project=SourceProject.Deserialize(json);
        var original=ProjectCompiler.Build(project);
        Check(original.Modules.Length==6&&original.Modules.Any(m=>m.Object.Name=="ahn8_heap.c"),"automatic target object family selection");
        var (state,ram)=Execute(original.Program.Image);
        Check(state.Pair(0)==42&&!original.Faults.ContainsKey(state.PC),"runtime demo");
        int addr=ProjectCompiler.DebugInfo(original).Names["last"];
        Check(ram.Bytes.Slice(addr,5).SequenceEqual(new byte[]{65,72,78,56,0}),"runtime result text");
        Check(Execute(original.Program.Image,ram).State.Pair(0)==42,"startup reset reinitializes heap and globals");
        Check(original.SourceMap.Values.Any(loc=>loc.File=="packet.h"&&loc.Line==18),"header executable location");
        Check(original.SourceMap.Values.Any(loc=>loc.File=="packet.c"&&loc.Line==7),"module source location");
        var renamed=project.Rename("packet.h","types.h").Rename("packet.c","codec.c");
        Check(renamed.Sources.Where(f=>f.Name.EndsWith(".c")).All(f=>f.Text.Contains("\"types.h\"")),"include rewrite after rename");
        var relink=ProjectCompiler.Build(SourceProject.Deserialize(renamed.Serialize()));
        Check(Execute(relink.Program.Image).State.Pair(0)==42&&relink.SourceMap.Values.Any(l=>l.File=="types.h"),"renamed project round-trip");
        var headers=new Dictionary<string,string>{
            ["a.h"]="#ifndef A_H\n#define A_H\n#include \"b.h\"\n#define N (6*7)\n#endif",
            ["b.h"]="#pragma once\n#include \"a.h\"\n#if defined(A_H)\n#define OK 1\n#elif 1\n#define OK 0\n#endif"};
        HeaderSource? Resolve(string n)=>headers.TryGetValue(n,out string? s)?new(n,s):null;
        var compiled=CCompiler.Compile("#include \"a.h\"\n#include \"a.h\"\nint main(){return N*OK;}", "test.c",Resolve);
        Check(Execute(compiled.Program.Image).State.Pair(0)==42,"nested include guards and defined");
        var noLibrary=ProjectCompiler.Build(new([new("main.c","#include <stdlib.h>\nint main(){return 42;}")]));
        Check(noLibrary.Modules.Length==1,"unused library not linked");
        var obj=ObjectFile.Deserialize(CCompiler.CompileObject("#include <string.h>\nint main(){return strlen(\"abc\")+39;}","test.c").Serialize());
        var linked=RuntimeLibrary.Link([obj]);Check(linked.Modules.Length==2&&Execute(linked.Program.Image).State.Pair(0)==42,"separate object links libc");
        void Reject(Action action)
        {
            try{action();throw new Exception("Accepted invalid source/project.");}
            catch(Exception e) when(e is CompileError or ProjectError or LinkError){}
        }
        Reject(()=>CCompiler.Compile("#include \"missing.h\"\nint main(){}"));
        Reject(()=>CCompiler.Compile("#include \"../escape.h\"\nint main(){}"));
        Reject(()=>CCompiler.Compile("#ifndef A\nint main(){}"));
        Reject(()=>project.Rename("packet.h","main.c"));
        Reject(()=>project.Rename("packet.h","../packet.h"));
        Reject(()=>project.Rename("packet.h","PACKET.h").Rename("packet.c","main.c"));
        try
        {
            ProjectCompiler.Build(new([new("main.c","#include \"bad.h\"\nint main(){}"),new("bad.h","#pragma once\nstruct Foo { nope x; };")]));
            throw new Exception("Accepted malformed header.");
        }
        catch(ProjectError e){Check(e.File=="bad.h"&&e.Line==2,"header diagnostic file/line");}
        Console.WriteLine("PASS  headers/guards/nested includes, conditional preprocessing, file rename/include rewrite, project persistence, header source maps and diagnostics, automatic library linking only on demand");
    }
}
