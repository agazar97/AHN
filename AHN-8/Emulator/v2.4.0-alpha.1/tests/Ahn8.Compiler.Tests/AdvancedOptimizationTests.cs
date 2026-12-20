using Ahn8;
using Ahn8.Assembly;
using Ahn8.Compiler;
using System.Buffers.Binary;
using System.Numerics;

internal static class AdvancedOptimizationTests
{
    static readonly OptimizationLevel[] Levels=Enum.GetValues<OptimizationLevel>();
    static void Check(bool ok,string detail){if(!ok)throw new Exception("Advanced optimization: "+detail);}
    static (CpuState State,FlatRam Ram,int Stack,int Frame) Run(Compilation c,FlatRam? memory=null,int max=20_000_000,bool fault=false)
    {
        FlatRam ram=memory??new();if(memory==null)ram.Load(c.Program.Image);
        Cpu cpu=new(ram);cpu.Reset();int stack=0,frame=0;
        while(cpu.State.Mode==CpuMode.Run&&max-->0)
        {
            var step=cpu.Step();
            stack=Math.Max(stack,0xE000-cpu.State.SP);
            // RP3 is also borrowed as a temporary by some instruction sequences.
            // Observe frame allocations/deallocations, as Studio's Stats view does.
            if(step.Kind==StepKind.Retired&&step.Instruction.Op is Opcode.SUB16 or Opcode.ADD16&&
                step.Instruction.P==3&&step.Instruction.Q==1)
                frame=Math.Max(frame,0xC000-cpu.State.Pair(3));
        }
        Check(cpu.State.Mode==CpuMode.Halt,$"did not halt PC={cpu.State.PC:X4}");
        if(!fault)Check(c.FaultAt(cpu.State.PC)==null&&cpu.State.SP==0xE000&&cpu.State.Pair(3)==0xC000,$"fault/stack {c.FaultAt(cpu.State.PC)}: SP={cpu.State.SP:X4}, RP3={cpu.State.Pair(3):X4}");
        return(cpu.State,ram,stack,frame);
    }
    static void Put(Span<byte> b,int w,ulong n){for(int i=0;i<w;i++)b[i]=(byte)(n>>(8*i)&255);}
    static ulong Get(Span<byte> b,int w){ulong n=0;for(int i=0;i<w;i++)n|=(ulong)b[i]<<(8*i);return n;}
    private sealed class ProbeBus(FlatRam backing):IBus
    {
        public readonly List<(char Op,ushort Address,byte Value)> Accesses=[];
        public byte Read(ushort a)
        {
            byte v=backing.Read(a);
            if(a is >=0x9000 and <0x9020)Accesses.Add(('R',a,v));
            return v;
        }
        public void Write(ushort a,byte v)
        {
            if(a is >=0x9000 and <0x9020)Accesses.Add(('W',a,v));
            backing.Write(a,v);
        }
    }
    private static void BusSideEffects()
    {
        const string src="""
            #include <stdint.h>
            int main(void) {
                volatile uint16_t *p=(volatile uint16_t*)0x9000;
                volatile uint64_t *q=(volatile uint64_t*)0x9010;
                if((*p & 0u)!=0 || (*q * 0ULL)!=0)return 1;
                if((*p>>8)!=0x12)return 2;
                *p=*p+1;
                if(*p!=0x1235)return 3;
                return 42;
            }
            """;
        List<(char,ushort,byte)>? baseline=null;
        foreach(var level in Levels)
        {
            var c=CCompiler.Compile(src,level,"bus.c");FlatRam ram=new();ram.Load(c.Program.Image);
            ram.Bytes[0x9000]=0x34;ram.Bytes[0x9001]=0x12;
            for(int i=0;i<8;i++)ram.Bytes[0x9010+i]=(byte)(0x80+i);
            var bus=new ProbeBus(ram);Cpu cpu=new(bus);cpu.Reset();int budget=500000;
            while(cpu.State.Mode==CpuMode.Run&&budget-->0)cpu.Step();
            Check(cpu.State.Mode==CpuMode.Halt&&cpu.State.Pair(0)==42,"MMIO result");
            Check(bus.Accesses.Count==18&&bus.Accesses.Count(x=>x.Op=='W')==2,"volatile read/write count");
            if(baseline==null)baseline=bus.Accesses;
            else Check(baseline.SequenceEqual(bus.Accesses),$"MMIO access sequence changed by {level}");
        }
        Console.WriteLine("PASS  identical ordered byte transfers for volatile/MMIO, including value-discarding arithmetic, across all profiles");
    }
    public static void RunTests()
    {
        int count=0;var rng=new Random(94831);
        foreach(int width in new[]{2,4,8})
        foreach(bool uns in new[]{false,true})
        {
            string ty=(uns?"uint":"int")+(width*8)+"_t";
            var mask=(BigInteger.One<<(width*8))-1;
            ulong mask64=(ulong)mask,sign=1UL<<(width*8-1);
            // All constant operations newly specialized. Each vector comes from guest RAM.
            var ops=new List<(string Source,Func<BigInteger,BigInteger> Host)>();
            void Add(string source,Func<BigInteger,BigInteger> fn)=>ops.Add((source,fn));
            foreach(int n in new[]{0,1,3,7,8,9,15,width*8-1,width*8,width*8+9}.Distinct())
            {int k=n&(width*8-1);Add($"a<<{n}",x=>x<<k);Add($"a>>{n}",x=>x>>k);}
            foreach(int n in new[]{0,1,2,3,5,7,8,9,15,17,128,256})
                Add($"a*{n}",x=>x*n);
            foreach(int n in new[]{1,2,4,8,16,128,256})
            {Add($"a/{n}",x=>x/n);Add($"a%{n}",x=>x%n);}
            foreach(ulong n in new[]{0UL,1UL,0x00ffUL,0xff00UL,0x1234UL,0xffffUL,0x01000000UL,0xabcdef0123456789UL}.Select(x=>x&mask64).Distinct())
            {
                string literal=$"({ty})0x{n:X}ULL"; // same target width, even when high bit is set
                BigInteger k=n;if(!uns&&(n&sign)!=0)k-=BigInteger.One<<(width*8);
                Add($"a+{literal}",x=>x+k);Add($"a-{literal}",x=>x-k);
                Add($"a&{literal}",x=>x&k);Add($"a|{literal}",x=>x|k);Add($"a^{literal}",x=>x^k);
            }
            // Compile chunks so the baseline's wide div helpers and generated code fit.
            foreach(var chunk in ops.Chunk(18))
            {
                string source=$"#include <stdint.h>\nint main(void){{{ty}*p=({ty}*)0x9000;{ty} a=p[0];"+string.Join("\n",chunk.Select((o,i)=>$"p[{i+1}]={o.Source};"))+"return 42;}";
                foreach(var level in Levels)
                {
                    var c=CCompiler.Compile(source,level,"const-ops.c");
                    Check(c.Optimization==level.ToString(),"level metadata");
                    Check(Assembler.Assemble(c.AssemblyText).Image.SequenceEqual(c.Program.Image),"reassembly");
                    FlatRam ram=new();ram.Load(c.Program.Image);
                    ulong[] vectors=[0,1,2,7,sign,sign-1,sign+1,mask64,mask64-1,0x123456789abcdef0UL&mask64,
                        ..Enumerable.Range(0,12).Select(_=>{byte[] b=new byte[8];rng.NextBytes(b);return BinaryPrimitives.ReadUInt64LittleEndian(b)&mask64;})];
                    foreach(ulong a in vectors)
                    {
                        Put(ram.Bytes[0x9000..],width,a);
                        var r=Run(c,ram);Check(r.State.Pair(0)==42,"return");
                        BigInteger x=a;if(!uns&&(a&sign)!=0)x-=BigInteger.One<<(width*8);
                        for(int i=0;i<chunk.Length;i++)
                        {
                            ulong want=(ulong)(chunk[i].Host(x)&mask),actual=Get(ram.Bytes[(0x9000+width*(i+1))..],width);
                            Check(actual==want,$"{ty} {level} {chunk[i].Source} a={a:X}: {actual:X} != {want:X}");count++;
                        }
                    }
                }
            }
        }
        string flow="""
            #include <stdint.h>
            int calls, total;
            int next(void){calls++;return calls;}
            static int unused(int a){return a*5+12;}
            uint64_t wide;
            int main(void){
                int j=0;
                for(int i=0; i<10; i++){
                    if(i==2)continue;
                    if(i==8)break;
                    total+=i;
                }
                while(j<3){ j++; if(j==2)continue;total+=j; }
                do {--j;} while(j);
                if(next()*0!=0 || calls!=1)return 1;
                if((next() & 0)!=0 || calls!=2)return 2;
                if(0 && next())return 3;
                if(1 || next()){}
                if(calls!=2)return 4;
                wide=(uint64_t)next()*0ULL; if(wide||calls!=3)return 5;
                goto in_loop;
                while(0){
                  in_loop: total++; if(total==30)break; goto out;
                }
                out:
                if(total!=31 || calls!=3 || j!=0)return 6;
                return 42;
            }
            """;
        foreach(var level in Levels)
        {
            var c=CCompiler.Compile(flow,level,"flow.c");
            var r=Run(c);Check(r.State.Pair(0)==42,$"flow/side effect {level} result {r.State.Pair(0)}");
            if(level is OptimizationLevel.O2 or OptimizationLevel.O3 or OptimizationLevel.Os)Check(!c.Names.ContainsKey("unused"),"private unreachable function retained");
            string trap="int main(void){volatile int x=5,y=0;return x/y;}";
            var fault=CCompiler.Compile(trap,level);var f=Run(fault,fault:true);
            Check(fault.FaultAt(f.State.PC)?.Contains("division by zero")==true,"trap preserved");
        }
        // External symbols, runtime import fixpoint, cross-profile linking and debug scope.
        foreach(var level in Levels.Skip(2))
        {
            var obj=CCompiler.CompileObject("#include <math.h>\nstatic double unused(double x){return tan(x);} double f(double x){return sqrt(x);}",level,"a.c");
            var main=CCompiler.CompileObject("#include <math.h>\ndouble f(double);double result;int main(){result=f(25);return result==5 && fabs(-2.0)==2.0 ? 42:1;}",OptimizationLevel.O1,"b.c");
            var link=RuntimeLibrary.Link([ObjectFile.Deserialize(obj.Serialize()),ObjectFile.Deserialize(main.Serialize())],level);
            var c=ProjectCompiler.DebugInfo(link);Check(c.Optimization=="Mixed","mixed metadata");
            Check(!link.Modules.Any(m=>m.Object.Name=="ahn8_math_trig.c")&&!obj.Symbols.Any(s=>s.Name.Contains("74616E")),"dead tan import");
            Check(Run(c).State.Pair(0)==42&&Assembler.Assemble(c.AssemblyText).Image.SequenceEqual(c.Program.Image),"mixed link");
        }
        BusSideEffects();
        Console.WriteLine($"PASS  advanced constant operators: {count:N0} target results across all profiles, signed/unsigned shifts and masks, multiplication/division, carry/borrow, side effects, goto/loop control, trap, dead private functions, A8O round-trip and mixed-profile runtime linking");
    }

    public static void Benchmark()
    {
        var examples=Path.Combine(AppContext.BaseDirectory,"examples");
        Console.WriteLine("BENCHMARK,example,profile,rom_bytes,retired,stack_peak,frame_peak,return,optimization_selections");
        foreach(string name in new[]{"fibonacci.c","maze.c","sort.c","recursion.c","telemetry.c","wide-numbers.c","floating-point.c","math-library.c","optimization-benchmark.c","advanced-math.c"})
        {
            string source=File.ReadAllText(Path.Combine(examples,name));
            int? expected=null;
            // Compare user-visible global values by name, not addresses (library layout can change).
            Dictionary<string,byte[]>? globals=null;
            foreach(var level in Levels)
            {
                try
                {
                    var c=CCompiler.Compile(source,level,name);var r=Run(c);
                    if(expected==null)expected=r.State.Pair(0);
                    Check(r.State.Pair(0)==expected.Value,$"{name} {level} return mismatch");
                    var module=c.DebugModules!.First(m=>m.Name==name);
                    var current=module.Roots.Where(v=>v.Function==null).ToDictionary(v=>v.Name,v=>r.Ram.Bytes.Slice(v.Offset,module.Types[v.Type].Size).ToArray());
                    if(globals==null)globals=current;
                    else Check(globals.All(kv=>current.TryGetValue(kv.Key,out var b)&&kv.Value.SequenceEqual(b)),$"{name} {level} global result mismatch");
                    Check(Assembler.Assemble(c.AssemblyText).Image.SequenceEqual(c.Program.Image),$"{name} {level} reassembly");
                    Console.WriteLine($"BENCHMARK,{name},{level},{c.Program.Image.Length-4096},{r.State.Retired},{r.Stack},{r.Frame},{r.State.Pair(0)},{c.Optimizations}");
                }
                catch(Exception ex) when((ex is CompileError or LinkError)&&name=="advanced-math.c"&&level is OptimizationLevel.O0 or OptimizationLevel.O1)
                {Check(ex.Message.Contains("28 KiB")||ex.Message.Contains("exceeds"),"unexpected compile failure: "+ex.Message);Console.WriteLine($"BENCHMARK,{name},{level},ROM_LIMIT,,,,,");}
            }
        }
        Console.WriteLine("PASS  benchmark: all fitting profiles produced matching returns and user global bytes, exact linked assembly reassembly");
    }
}
