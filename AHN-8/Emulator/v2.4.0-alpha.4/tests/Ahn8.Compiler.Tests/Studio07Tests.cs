using Ahn8;
using Ahn8.Assembly;
using Ahn8.Compiler;
using System.Text.Json;

internal static class Studio07Tests
{
    static void Check(bool ok,string detail){if(!ok)throw new Exception("v0.7.0: "+detail);}
    static (CpuState State,FlatRam Ram,int StackPeak) Run(AssemblyResult program,ushort? stop=null)
    {
        FlatRam mem=new();mem.Load(program.Image);Cpu cpu=new(mem);cpu.Reset();int peak=0;
        for(int i=0;i<1_000_000&&cpu.State.Mode==CpuMode.Run&&cpu.State.PC!=stop;i++)
        {cpu.Step();peak=Math.Max(peak,0xE000-cpu.State.SP);}
        Check(stop!=null?cpu.State.PC==stop:cpu.State.Mode==CpuMode.Halt&&cpu.State.SP==0xE000,"terminate / breakpoint");
        return(cpu.State,mem,peak);
    }
    public static void Run()
    {
        string examples=Path.Combine(AppContext.BaseDirectory,"examples");
        foreach(string name in new[]{"fibonacci.c","maze.c","sort.c","recursion.c","message.c","telemetry.c"})
        {
            string code=File.ReadAllText(Path.Combine(examples,name));
            var a=CCompiler.Compile(code,name,optimize:false);var b=CCompiler.Compile(code,name);
            var x=Run(a.Program);var y=Run(b.Program);
            Check(x.State.Pair(0)==y.State.Pair(0)&&x.Ram.Bytes.Slice(0x8000,a.GlobalBytes).SequenceEqual(y.Ram.Bytes.Slice(0x8000,b.GlobalBytes)),name+" O0/O1 equivalence");
            Check(b.Program.Image.SequenceEqual(Assembler.Assemble(b.AssemblyText).Image),name+" optimized reassembly");
            Check(b.Program.Image.Length<=a.Program.Image.Length&&y.State.Retired<=x.State.Retired,name+" no regression in size or instructions");
            Console.WriteLine($"BENCH {name}: ROM span {a.Program.Image.Length-4096} -> {b.Program.Image.Length-4096} B; retired {x.State.Retired} -> {y.State.Retired}; stack peak {x.StackPeak} -> {y.StackPeak} B");
        }
        // Direct right-hand loads preserve signed extension and exact access count;
        // optimized pointer scaling, arithmetic and short shifts preserve values.
        string edge="""
            signed char small=-3; unsigned char large=250; int effect;
            struct P { char a; int b; }; struct P data[3]={{1,2},{3,4},{5,6}};
            int next(){effect++;return effect;}
            int main(){
                int a=5; unsigned int b=37; struct P *p=data;
                p+=2; p-=1;
                if(a+small!=2||a+large!=255||b%8!=5||b/4!=9)return 1;
                if((small>>2)!=-1||(a<<3)!=40||p->b!=4)return 2;
                if(a*8!=40||a*0!=0||a*1!=5||a+(-2)!=3)return 3;
                return (next()*0)+effect+41;
            }
            """;
        foreach(bool optimize in new[]{false,true})
        {
            var c=CCompiler.Compile(edge,optimize:optimize);var s=Run(c.Program);
            Check(s.State.Pair(0)==42,"optimized arithmetic, pointer and side-effect result");
        }

        string source="""
            enum Mode { OFF=0, ON=3 };
            struct Node { int value; struct Node *next; };
            struct Packet { struct Node node; int readings[3]; };
            struct Node tail={7,0};
            struct Packet packet={{-5,&tail},{2,4,8}};
            struct Packet *p=&packet;
            int main(void) {
                int local=11;
                int *q=&local;
                return local;
            }
            """;
        var compiled=CCompiler.Compile(source,"watch.c");
        ushort pc=compiled.SourceMap.First(x=>x.Value==10).Key;
        var state=Run(compiled.Program,pc);
        var inspector=new WatchEvaluator(compiled,state.State.PC,state.State.Pair(3),state.Ram.Read);
        void Eval(string expr,int want)
        {
            var v=inspector.Evaluate(expr);
            Check(inspector.Number(v)==want,$"watch {expr}: {inspector.Format(v)} != {want}");
        }
        Eval("packet.node.value",-5);
        Eval("p->node.next->value",7);
        Eval("p->readings[2] + local * 2",30);
        Eval("*q + ON",14);
        Eval("(&packet)->readings[1]",4);
        Eval("packet.readings+2-packet.readings",2);
        Eval("0 && *tail.next",0);
        Eval("1 || (1/0)",1);
        Eval("local > 0 ? 42 : 1/0",42);
        Eval("0xFFFFu >> 4",4095);
        Check(inspector.Children(inspector.Evaluate("packet")).Count()==2,"typed struct expansion");
        foreach(string bad in new[]{"packet.readings[3]","++local","local = 1","main()","*tail.next","1/0","missing","p->missing","local[0]"})
        {
            try {inspector.Evaluate(bad);throw new Exception("Accepted watch: "+bad);}
            catch(WatchError) {}
        }
        Eval("local",11);

        var project=new SourceProject([new("main.c",source)]);
        var linked=ProjectCompiler.Build(project);
        var restored=RuntimeLibrary.Link(linked.Modules.Select(m=>ObjectFile.Deserialize(m.Object.Serialize())));
        Check(restored.Program.Image.SequenceEqual(linked.Program.Image),"typed object roundtrip");
        var debug=ProjectCompiler.DebugInfo(restored);
        var halt=Run(debug.Program);
        var global=new WatchEvaluator(debug,halt.State.PC,halt.State.Pair(3),halt.Ram.Read);
        Check(global.Number(global.Evaluate("p->node.next->value"))==7,"typed relocated pointer watch");
        var path=Path.Combine(Path.GetTempPath(),"ahn8-07-"+Guid.NewGuid().ToString("N"));
        Directory.CreateDirectory(path);
        try
        {
            string projectPath=Path.Combine(path,"watch.a8proj");File.WriteAllText(projectPath,project.Serialize());
            string first=BuildArtifacts.Write(projectPath,restored.Program,debug,restored);
            Check(File.ReadAllBytes(Path.Combine(first,"image.bin")).SequenceEqual(restored.Program.Image),"artifact binary exact");
            Check(Assembler.Assemble(File.ReadAllText(Path.Combine(first,"linked.asm"))).Image.SequenceEqual(restored.Program.Image),"artifact assembly exact");
            var objects=Directory.GetFiles(Path.Combine(first,"modules"),"*.a8o").Select(f=>ObjectFile.Deserialize(File.ReadAllText(f))).ToArray();
            Check(RuntimeLibrary.Link(objects).Program.Image.SequenceEqual(restored.Program.Image),"artifact independently re-links");
            string moduleAsm=Directory.GetFiles(Path.Combine(first,"modules"),"*.asm").Single();
            Check(Assembler.AssembleObject(File.ReadAllText(moduleAsm),"main.c").Text.SequenceEqual(objects[0].Text),"module generated assembly matches");
            var measured=BuildStatistics.Measure(restored.Program,debug,restored);
            using var json=JsonDocument.Parse(File.ReadAllText(Path.Combine(first,"statistics.json")));
            Check(json.RootElement.GetProperty("bssBytes").GetInt32()==restored.BssSize&&measured.CodeBytes+measured.DataBytes==measured.RomSpanBytes,"section accounting");
            string second=BuildArtifacts.Write(projectPath,restored.Program,debug,restored);
            Check(first!=second&&Directory.Exists(first)&&File.ReadAllText(Path.Combine(path,"watch.build","latest.txt")).Trim()==Path.GetFileName(second),"build generations and latest pointer");
        }
        finally{Directory.Delete(path,true);}
        Console.WriteLine("PASS  O0/O1 machine-code equivalence and benchmark, recursive typed metadata, read-only watches, bounds and errors, artifact reconstruction, statistics and latest generation");
    }
}
