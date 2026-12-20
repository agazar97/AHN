using Ahn8;
using Ahn8.Assembly;
using Ahn8.Compiler;

internal static class ExtendedTests
{
    static void Check(bool ok,string why){if(!ok)throw new Exception("Extended C: "+why);}
    static (CpuState State,FlatRam Ram) Execute(byte[] image)
    {
        FlatRam mem=new(); mem.Load(image);
        Cpu cpu=new(mem);cpu.Reset();
        for(int i=0;i<500_000 && cpu.State.Mode==CpuMode.Run;i++)cpu.Step();
        Check(cpu.State.Mode==CpuMode.Halt&&cpu.State.SP==0xE000&&cpu.State.Pair(3)==0xC000,"halt and balanced stack");
        return(cpu.State,mem);
    }
    static void Run(string code,int expected)
    {
        var c=CCompiler.Compile(code);
        Check(c.Program.Image.SequenceEqual(Assembler.Assemble(c.AssemblyText).Image),"flat reassembly");
        var (state,_)=Execute(c.Program.Image);
        Check(c.FaultAt(state.PC)==null&&state.Pair(0)==unchecked((ushort)expected),$"expected {expected}, got {state.Pair(0)}: {code}");
        var obj=ObjectFile.Deserialize(CCompiler.CompileObject(code,"extended.c").Serialize());
        var link=ObjectLinker.Link([obj]);var (relocated,_)=Execute(link.Program.Image);
        Check(relocated.Pair(0)==unchecked((ushort)expected)&&!link.Faults.ContainsKey(relocated.PC),"relocated result");
    }
    static void Reject(string code)
    {
        try{CCompiler.Compile(code);throw new Exception("Accepted invalid C: "+code);}
        catch(CompileError e){Check(e.Line>0&&e.Column>0,"diagnostic source location");}
    }
    public static void Run()
    {
        string telemetry=File.ReadAllText(Path.Combine(AppContext.BaseDirectory,"examples","telemetry.c"));
        Run(telemetry,49);
        var c=CCompiler.Compile(telemetry);var (state,mem)=Execute(c.Program.Image);
        Check(c.GlobalBytes==25,"packed 3-byte samples and row-major matrix size");
        Check(mem.Bytes.Slice(0x8000,25).SequenceEqual(new byte[]{
            0,12,0,1,253,255,0,20,0,
            20,0,2,0,3,0,253,255,5,0,6,0,32,0,253,255}),"exact aggregate RAM layout");
        Check(c.Variables.Any(v=>v.Name=="samples[1].reading"&&v.Offset==0x8004&&v.Width==2)&&
            c.Variables.Any(v=>v.Name=="history[1]"&&v.Offset==0x800F&&v.Count==3),"aggregate debugger metadata");

        Run("struct P {char a;int b;}; struct P p={1,40}; int main(){struct P q=p; q.b++;p=q;return p.a+p.b;}",42);
        Run("typedef struct P {int x;char y;} P;int main(){P a[3]={{1,2},{3,4},{20,6}};P*p=a; p++;p+=1;return p->x+p->y+(p-a)+sizeof(P);}",31);
        Run("struct Node {int v;struct Node *next;};int sum(struct Node*p){return p? p->v+sum(p->next):0;}int main(){struct Node a={17,0},b={25,&a};return sum(&b);}",42);
        Run("struct Inner{int n;};struct Outer{char c;struct Inner a[2];int vals[2];};int main(){struct Outer x={3,{{5},{7}},{11}};x.a[1].n+=2;return x.c+x.a[0].n+x.a[1].n+x.vals[0]+x.vals[1]+sizeof(x);}",37);
        Run("struct P{int x;int y;};int main(){struct P a[2]={{2,3},{17,22}};int i=0; a[i++]=a[1];return a[0].x+a[0].y+i+2;}",42);
        Run("struct P{char x;int y;};int main(){struct P a[]={{1,2},{3,4},{5,6}};struct P*p=a+2;int d=a-p;return (p--)->y+sizeof(a)+d+p->y;}",17);
        Run("int f(int a[][3]){return a[1][2]+sizeof(a[0]);} int main(){int a[2][3]={{1,2,3},{4,5,6}};a[0][1]=15;return f(a)+a[0][1]+sizeof(a)+sizeof(int[1][1]);}",41);
        Run("typedef int Row[3]; int f(Row a){return a[1];} int main(){Row rows[2]={{2,3,4},{5,40,7}};return f(rows[1])+sizeof(Row)-4;}",42);
        Run("int main(){int a[2][3]={{1,2,3},{4,5,6}};return (*(&a))[1][2]+sizeof(*(&a));}",18);
        Run("int main(){char a[][4]={\"ab\",\"c\"}; return sizeof(a)+a[0][1]+a[1][1];}",106);
        Run("int main(){int a[2][3]={{1},{4,5,6}};int *p=a[1];return (a+1-a)+p[1]+sizeof(a[0])+a[0][2];}",12);
        Run("enum State{OFF=-1,ON=2,OTHER};int main(){enum State s=OTHER;switch(s){case OFF:return 1;case ON:return 2;case OTHER:return 42;default:return 0;}}",42);
        Run("int main(){int n=0,s=0;while(n<5){switch(n++){case 0:s+=1;break;case 1:continue;case 2:s+=2;case 3:s+=3;break;default:s+=5;}s+=10;}return s;}",54);
        Run("int main(){int x=4,s=0;switch(x){default:s=7;case 8:s+=2;case 9:s+=1;}return s;}",10);
        Run("int main(){int s=0;switch(1){case 1:switch(2){case 2:s=42;break;default:s=99;}break;case 2:s=0;}return s;}",42);
        Run("int main(){int x=0;switch(9){case 1:x=7;break;} {typedef unsigned T;enum{N=40};T a=N;x=a+2;}return x;}",42);
        Run("struct P{int x;};int main(){struct P a={42};const struct P*p=&a;return p->x;}",42);
        // ABI contracts compare packed layouts including recursive tags, and the
        // linked debugger uses symbol plus field offset instead of symbol alone.
        string shared="typedef struct Packet {char tag;int value;} Packet; ";
        var a=CCompiler.CompileObject(shared+"extern Packet pkt; int update(Packet *p);int main(){return update(&pkt);}","first.c");
        var b=CCompiler.CompileObject(shared+"Packet pkt={2,37};int update(Packet*p){p->value+=5;return p->value;}","second.c");
        foreach(var order in new[]{new[]{a,b},new[]{b,a}})
        {
            var linked=ObjectLinker.Link(order.Select(o=>ObjectFile.Deserialize(o.Serialize())));
            var (result,ram)=Execute(linked.Program.Image);
            Check(result.Pair(0)==42,"separate struct module linkage");
            var dbg=ProjectCompiler.DebugInfo(linked);
            var addr=dbg.Names["pkt"];
            Check(dbg.Variables.Any(v=>v.Name=="pkt.value"&&v.Offset==addr+1)&&ram.Read((ushort)(addr+1))==42,"relocated member watch");
        }
        try
        {
            ObjectLinker.Link([a,CCompiler.CompileObject("typedef struct Packet{int tag;char value;} Packet; Packet pkt;int update(Packet*p){return 0;}","bad.c")]);
            throw new Exception("Accepted incompatible packed struct layouts.");
        }
        catch(LinkError){}
        string[] invalid=[
            "struct A{struct A a;};int main(){}",
            "struct A{int x;int x;};int main(){}",
            "struct A;struct A a;int main(){}",
            "struct A{int x;};int main(){struct A a;return a.y;}",
            "struct A{int x;};int f(struct A a){return a.x;}int main(){}",
            "struct A{int x;};struct A f(void){}int main(){}",
            "struct A{int x;};int main(){struct A a;return a+1;}",
            "struct A{int x;};int main(){const struct A a={4};a.x=5;}",
            "struct A{int x;};struct B{int x;};int main(){struct A a;struct B b;a=b;}",
            "int main(){int a[2][2]={{1,2,3}};}",
            "int main(){int a[2][];}",
            "int main(){int a[8192][8192];}",
            "int main(){switch(1){case 1:break;case 1:break;}}",
            "int main(){switch(1){default:break;default:break;}}",
            "int main(){switch(1){case 1:continue;}}",
            "enum X{A=32767,B};int main(){}",
            "enum X{A,A};int main(){}"
        ];
        foreach(var bad in invalid)Reject(bad);
        Console.WriteLine($"PASS  extended C: packed structs, nested records, pointers, aggregate copy and initialization, multidimensional arrays, enums, switch/fallthrough, scoped typedefs, linked type contracts/debug fields and {invalid.Length} invalid cases");
    }
}
