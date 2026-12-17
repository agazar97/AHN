using Ahn8;
using Ahn8.Compiler;
using Ahn8.Assembly;
using System.Buffers.Binary;

internal static class ExtendedLibraryTests
{
    static void Check(bool ok,string why){if(!ok)throw new Exception("Library: "+why);}
    static CpuState Execute(Compilation c,FlatRam ram)
    {
        var cpu=new Cpu(ram);cpu.Reset();int budget=20_000_000;
        while(cpu.State.Mode==CpuMode.Run&&budget-->0)cpu.Step();
        Check(cpu.State.Mode==CpuMode.Halt&&cpu.State.Pair(0)==42&&c.FaultAt(cpu.State.PC)==null&&cpu.State.SP==0xE000&&cpu.State.Pair(3)==0xC000,$"return/stack/fault at {cpu.State.PC:X4}, RP0={cpu.State.Pair(0)}");
        return cpu.State;
    }
    static void Put(Span<byte> b,double x)=>BinaryPrimitives.WriteUInt64LittleEndian(b,BitConverter.DoubleToUInt64Bits(x));
    static double Get(Span<byte> b)=>BitConverter.UInt64BitsToDouble(BinaryPrimitives.ReadUInt64LittleEndian(b));
    static bool Near(double x,double y,double tol)
    {
        if(double.IsNaN(y))return double.IsNaN(x);
        if(x==y)return y!=0||BitConverter.DoubleToUInt64Bits(x)==BitConverter.DoubleToUInt64Bits(y);
        if(tol==0||!double.IsFinite(x)||!double.IsFinite(y))return false;
        return Math.Abs(x-y)<=Math.Max(4*double.Epsilon,Math.Abs(y)*tol);
    }
    public static void DebugAndLink()
    {
        foreach(bool opt in new[]{false,true})
        {
            var obj=CCompiler.CompileObject("""
                union U {int n; unsigned char bytes[2];};
                union U u={.n=0x1234};
                int next(void){
                    static int count=4;
                    ++count;
                    return count;
                }
                ""","one.c",optimize:opt);
            var main=CCompiler.CompileObject("""
                #include <math.h>
                union U {int n; unsigned char bytes[2];};
                extern union U u;
                int next(void);
                int main(void){return u.bytes[0]==0x34&&next()==5&&next()==6?42:1;}
                ""","main.c",optimize:opt);
            var link=RuntimeLibrary.Link([ObjectFile.Deserialize(obj.Serialize()),ObjectFile.Deserialize(main.Serialize())],optimize:opt);
            Check(!link.Modules.Any(m=>m.Object.Name.StartsWith("ahn8_math_")||m.Object.Name=="ahn8_softfloat.c"),"unused header linked math modules");
            var c=ProjectCompiler.DebugInfo(link);FlatRam ram=new();ram.Load(link.Program.Image);
            Cpu cpu=new(ram);cpu.Reset();var seen=new HashSet<ulong>();var addresses=new HashSet<int>();int budget=20000;
            while(cpu.State.Mode==CpuMode.Run&&budget-->0)
            {
                var watch=new WatchEvaluator(c,cpu.State.PC,cpu.State.Pair(3),ram.Read);
                var count=watch.Visible().FirstOrDefault(v=>v.Name=="count");
                if(count!=null){Check(count.Scope=="next"&&count.Value.Address is >=0x8000 and <0xA000,"local static scope/address");seen.Add(watch.Bits(count.Value));addresses.Add(count.Value.Address!.Value);}
                cpu.Step();
            }
            Check(cpu.State.Mode==CpuMode.Halt&&cpu.State.Pair(0)==42&&seen.Contains(5)&&seen.Contains(6)&&addresses.Count==1,"static debug values");
            var halted=new WatchEvaluator(c,cpu.State.PC,cpu.State.Pair(3),ram.Read);
            Check(!halted.Visible().Any(v=>v.Name=="count")&&halted.Bits(halted.Evaluate("u.bytes[1]"))==0x12,"static hidden at halt, union debugger");
            Execute(c,ram); // reset must reinitialize static storage
            var bad=CCompiler.CompileObject("struct U {int n; unsigned char bytes[2];};extern struct U u;int main(){return u.n;}","bad.c",optimize:opt);
            bool rejected=false;try{RuntimeLibrary.Link([obj,bad]);}catch(LinkError){rejected=true;}
            Check(rejected,"linker accepted union/struct type mismatch");
        }
        Console.WriteLine("PASS  O0/O1 serialized A8O unions, cross-module ABI mismatch diagnostics, local static debugger visibility and persistent address, reset, and unused header does not link math");
    }
    public static void Run()
    {
        int count=0;
        foreach(bool opt in new[]{true,false})
        {
            void MathCase(string expression,Func<double,double,double> fn,double tol,params (double,double)[] vectors)
            {
                var c=CCompiler.Compile("#include <math.h>\nint main(void){double *p=(double*)0x9000;p[2]="+expression+";return 42;}",optimize:opt);
                Check(c.Link!.Modules.Any(m=>m.Object.Name.StartsWith("ahn8_math_")),"missing guest math module");
                FlatRam ram=new();ram.Load(c.Program.Image);
                foreach(var (a,b) in vectors)
                {
                    Put(ram.Bytes[0x9000..],a);Put(ram.Bytes[0x9008..],b);
                    Execute(c,ram);
                    double actual=Get(ram.Bytes[0x9010..]),expected=fn(a,b);
                    Check(Near(actual,expected,tol),$"{expression}({a:R},{b:R}) O{(opt?1:0)} got {actual:R} want {expected:R}");
                    count++;
                }
                Console.WriteLine($"PASS  {expression} O{(opt?1:0)} ({vectors.Length} vectors, {c.Program.Image.Length} image bytes)");
            }
            double inf=double.PositiveInfinity,nan=double.NaN;
            MathCase("sqrt(p[0])",(x,y)=>Math.Sqrt(x),3e-15, (0,0),(-0.0,0),(-1,0),(2,0),(9,0),(double.Epsilon,0),(1e-300,0),(double.MaxValue,0),(inf,0),(nan,0));
            MathCase("hypot(p[0],p[1])",(x,y)=>double.Hypot(x,y),3e-15,(3,4),(-5,12),(1e200,1e200),(1e-300,1e-300),(inf,nan),(0,0));
            MathCase("sin(p[0])",(x,y)=>Math.Abs(x)>1e6?nan:Math.Sin(x),3e-12,(-0.0,0),(.1,0),(Math.PI/6,0),(-Math.PI/2,0),(123.456,0),(999999,0),(1000001,0),(inf,0));
            MathCase("cos(p[0])",(x,y)=>Math.Abs(x)>1e6?nan:Math.Cos(x),3e-12,(-0.0,0),(.1,0),(-1,0),(123.456,0),(999999,0),(1000001,0),(nan,0));
            MathCase("tan(p[0])",(x,y)=>Math.Tan(x),3e-12,(-0.0,0),(.5,0),(-1,0),(Math.PI/4,0),(100,0));
            MathCase("atan(p[0])",(x,y)=>Math.Atan(x),3e-13,(-inf,0),(-10,0),(-1,0),(-0.0,0),(.3,0),(1,0),(1e100,0),(nan,0));
            MathCase("atan2(p[0],p[1])",Math.Atan2,3e-13,(0,-1),(-0.0,-1),(0,1),(-0.0,1),(1,0),(-1,-1),(inf,inf),(-inf,-inf),(nan,1));
            MathCase("asin(p[0])",(x,y)=>Math.Asin(x),3e-13,(-1,0),(-.5,0),(-0.0,0),(.25,0),(1,0),(2,0));
            MathCase("acos(p[0])",(x,y)=>Math.Acos(x),3e-13,(-1,0),(-.5,0),(.25,0),(1,0),(2,0));
            MathCase("exp(p[0])",(x,y)=>Math.Exp(x),3e-13,(0,0),(1,0),(-1,0),(10,0),(-700,0),(709,0),(710,0),(-745,0),(-746,0));
            MathCase("log(p[0])",(x,y)=>Math.Log(x),3e-13,(0,0),(-1,0),(1,0),(.25,0),(2,0),(Math.E,0),(double.Epsilon,0),(1e-300,0),(double.MaxValue,0),(inf,0));
            MathCase("log2(p[0])",(x,y)=>Math.Log2(x),3e-13,(.25,0),(2,0),(3,0),(double.Epsilon,0));
            MathCase("log10(p[0])",(x,y)=>Math.Log10(x),3e-13,(.01,0),(10,0),(3,0),(inf,0));
            MathCase("pow(p[0],p[1])",Math.Pow,3e-13,(2,.5),(-2,5),(-2,.5),(0,-1),(-0.0,-3),(1,nan),(2,-3),(1.01,100),(9,.5));
            MathCase("fabs(p[0])",(x,y)=>Math.Abs(x),0,(-0.0,0),(-2,0),(-inf,0),(nan,0));
            MathCase("copysign(p[0],p[1])",Math.CopySign,0,(3,-0.0),(-3,0),(0,-1),(inf,-1));
            MathCase("floor(p[0])",(x,y)=>Math.Floor(x),0,(-0.0,0),(.3,0),(-.3,0),(2.5,0),(-2.5,0),(1e100,0));
            MathCase("ceil(p[0])",(x,y)=>Math.Ceiling(x),0,(-0.0,0),(.3,0),(-.3,0),(2.5,0),(-2.5,0),(inf,0));
            MathCase("trunc(p[0])",(x,y)=>Math.Truncate(x),0,(-.3,0),(.3,0),(-2.5,0),(1e100,0),(nan,0));
            MathCase("round(p[0])",(x,y)=>Math.Round(x,MidpointRounding.AwayFromZero),0,(-.3,0),(.3,0),(2.5,0),(-2.5,0),(1e100,0));
            MathCase("fmod(p[0],p[1])",(x,y)=>x%y,0,(5.5,2),(-5.5,2),(4,2),(-4,2),(1e100,3),(3,inf),(1,0));
            MathCase("ldexp(p[0],(int)p[1])",(x,y)=>Math.ScaleB(x,(int)y),0,(.75,4),(-0.0,1024),(1,-1074),(1,-1075),(1,1024),(1.5,-1074),(double.Epsilon,1023));
            MathCase("frexp(p[0],(int*)0x9100)",(x,y)=>x==0||!double.IsFinite(x)?x:Math.ScaleB(x,-Math.ILogB(x)-1),0,(0,0),(-0.0,0),(3,0),(-.25,0),(double.Epsilon,0),(double.MaxValue,0));
            MathCase("(double)sinf((float)p[0])",(x,y)=>(double)MathF.Sin((float)x),1.2e-7,(.1,0),(-.5,0),(0,0));
            // Exercise language and library declarations separately from the heavy math modules.
            void Program(string s){var c=CCompiler.Compile(s,optimize:opt);FlatRam ram=new();ram.Load(c.Program.Image);Execute(c,ram);Check(Assembler.Assemble(c.AssemblyText).Image.SequenceEqual(c.Program.Image),"reassembly");count++;}
            Program("""
                #include <stddef.h>
                #define SUM(a,b) ((a)+(b))
                union U {int n; unsigned char bytes[2];};
                struct S {char a; union U u; int b;};
                static struct S s={.u={.n=0x1234},.b=7};
                int next(void){static int x=4;return x++;}
                int main(void){
                    int a[]={[4]=12,[1]=8};int i=0;
                    if(sizeof(union U)!=2||offsetof(struct S,u.bytes[1])!=2||s.u.bytes[0]!=0x34||s.a||s.b!=7)return 1;
                    if(sizeof(a)!=10||a[0]||a[4]!=12||a[1]!=8||next()!=4||next()!=5)return 2;
                    again: i++;if(i<4)goto again;goto done;return 3;
                    done: return SUM(
                      i, 38);
                }
                """);
            Program("""
                #include <stdlib.h>
                #include <errno.h>
                #include <string.h>
                int main(void){
                    char *e;char s[]="alpha,beta;;gamma";
                    if(strtoull("18446744073709551615!",&e,10)!=18446744073709551615ULL||*e!='!')return 1;
                    if(strtoll("-9223372036854775808",&e,10)!=(-9223372036854775807LL-1)||*e)return 2;
                    errno=0;if(strtol("2147483648",&e,10)!=2147483647L||errno!=ERANGE)return 3;
                    if(strtol(" -0x2a?",&e,0)!=-42||*e!='?')return 4;
                    if(strspn("abc12","abc")!=3||strcspn("abc12","12")!=3||*strpbrk("abc12","12")!='1')return 5;
                    if(strcmp(strtok(s,",;"),"alpha")||strcmp(strtok(0,",;"),"beta")||strcmp(strtok(0,",;"),"gamma")||strtok(0,",;"))return 6;
                    return 42;
                }
                """);
            Program("""
                #include <stdlib.h>
                #include <math.h>
                #include <float.h>
                #include <errno.h>
                int main(void){
                    char *e;double x=strtod(" -1.25e2!",&e);
                    if(x!=-125.0||*e!='!')return 1;
                    if(strtod("12e+",&e)!=12.0||*e!='e')return 2;
                    if(!isinf(strtod("-INF",&e))||*e||!signbit(strtod("-INF",0)))return 3;
                    errno=0;if(!isinf(strtod("1e99999",0))||errno!=ERANGE)return 4;
                    if(fpclassify(FLT_TRUE_MIN)!=FP_SUBNORMAL||isnormal(FLT_TRUE_MIN)||fpclassify(1.0)!=FP_NORMAL)return 5;
                    if(strtof("1.25",0)!=1.25f)return 6;
                    return 42;
                }
                """);
            Console.WriteLine($"PASS  language + string/numeric parsing/classification O{(opt?1:0)}");
        }
        foreach(string s in new[]{"int main(){goto nowhere;return 0;}","int main(){x:;x:;return 0;}","union U{int a;};struct U x;int main(){return 0;}","int main(){int a[2]={[2]=1};return 0;}","int main(){int a[2]={[0]=1,[0]=2};return 0;}","int f(){return 1;}int main(){static int x=f();return x;}"})
        {bool failed=false;try{CCompiler.Compile(s);}catch{failed=true;}Check(failed,"accepted invalid code: "+s);count++;}
        Console.WriteLine($"PASS  extended language/library: {count} executed cases and rejection checks");
    }
}
