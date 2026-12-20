using Ahn8;
using Ahn8.Compiler;
using Ahn8.Assembly;
using System.Buffers.Binary;
using System.Text;

if(args.Contains("--alpha2-only")){OverlayAlpha2Tests.Run();return;}
if(args.Contains("--v231-only")){Release231Tests.Run();return;}
if(args.Contains("--v23-only")){Release23Tests.Run();return;}
if(args.Contains("--advanced-only")){AdvancedOptimizationTests.RunTests();return;}
if(args.Contains("--benchmark-only")){AdvancedOptimizationTests.Benchmark();return;}
if(args.Contains("--library-debug-only")){ExtendedLibraryTests.DebugAndLink();return;}
if(args.Contains("--library-only")){ExtendedLibraryTests.Run();ExtendedLibraryTests.DebugAndLink();return;}
if(args.Contains("--float-only")){FloatingTests.Run();return;}
if(args.Contains("--wide-only")){WideIntegerTests.Run();return;}
if(args.Contains("--system-only")){SystemReleaseTests.Run();return;}
if(args.Contains("--shell-only")){ShellTests.Run();return;}
if(args.Contains("--launcher-only")){AppLauncherTests.Run();return;}
if(args.Contains("--bios-only")){BiosSdkTests.Run();return;}
if(args.Contains("--platformer-only")){PlatformerTests.Run();return;}
OverlayAlpha2Tests.Run();
Release23Tests.Run();
Release231Tests.Run();
BiosSdkTests.Run();
AppLauncherTests.Run();
ShellTests.Run();
SystemReleaseTests.Run();
WideIntegerTests.Run();
FloatingTests.Run();
ExtendedLibraryTests.Run();
ExtendedLibraryTests.DebugAndLink();
AdvancedOptimizationTests.RunTests();
AdvancedOptimizationTests.Benchmark();
void Check(bool ok,string why)
{
    if (!ok) throw new Exception(why);
}
byte[] FileBytes(string file) => File.ReadAllBytes(Path.Combine(AppContext.BaseDirectory,"examples",file));
string Example(string name) => Encoding.UTF8.GetString(FileBytes(name+".c"));
CpuState Execute(FlatRam m,int max = 500000)
{
    Cpu cpu = new(m);
    cpu.Reset();
    while (cpu.State.Mode == CpuMode.Run && max-- > 0) cpu.Step();
    Check(cpu.State.Mode == CpuMode.Halt,$"Did not halt normally at {cpu.State.PC:X4}.");
    return cpu.State;
}
FlatRam Run(string text,int expected)
{
    var c = CCompiler.Compile(text);
    Check(Assembler.Assemble(c.AssemblyText).Image.SequenceEqual(c.Program.Image),"Reassembly changed image.");
    Check(c.SourceMap.Count > 0 && c.Names.ContainsKey("main"),"Missing debug map.");
    var m = new FlatRam();
    m.Load(c.Program.Image);
    CpuState state = Execute(m);
    Check(c.FaultAt(state.PC) == null && state.Pair(0) == unchecked((ushort)expected),
        $"RP0 is {state.Pair(0)} expected {expected}\n{text}");
    Check(state.SP == 0xE000 && state.Pair(3) == 0xC000,"Unbalanced frames or stack.");
    return m;
}

var fib = Run(Example("fibonacci"),89);
Check(fib.Bytes.Slice(0x8000,12).SequenceEqual(new byte[]{0,1,1,2,3,5,8,13,21,34,55,89}),"Fibonacci");
var sorted = Run(Example("sort"),255);
Check(sorted.Bytes.Slice(0x8000,12).SequenceEqual(new byte[]{0,1,3,8,8,17,22,42,97,99,128,255}),"Sort");
Run(Example("recursion"),720);
var message = Run(Example("message"),72);
Check(Encoding.ASCII.GetString(message.Bytes.Slice(0x8010,15)) == "Compiled from C","Pointer copy");
var maze = Run(Example("maze"),32);
var reference = new FlatRam();
reference.Load(FileBytes("maze.bin"));
Execute(reference);
Check(maze.Bytes.Slice(0x8000,130).SequenceEqual(reference.Bytes.Slice(0x8000,130)),"Maze differs from assembly.");
Run(Example("maze").Replace("0x9051","0x9011"),20);
Run(Example("maze").Replace("0x9051","0x9053"),255);
maze.Bytes.Slice(0x8000,402).Fill(0xAD);
Execute(maze);
Check(maze.Bytes.Slice(0x8000,130).SequenceEqual(reference.Bytes.Slice(0x8000,130)),"Reset initialization.");
Console.WriteLine("PASS  Five C examples, reassembly, reset, full 130-byte maze match, shortcut and unreachable goal");

Run("int f(int); int main(){ return f(8); } int f(int n){return n<2?n:f(n-1)+f(n-2);}",21);
Run("int sum(int a,int b,int c){return a+10*b+c*100;} int main(){return sum(3,4,5);}",543);
Run("int main(){ int a=5; {int a=8; ++a;} return a; }",5);
Run("int main(){ int n=0,s=0; do {n++; if(n==3) continue; if(n>6) break; s+=n;}while(1);return s;}",18);
Run("int main(){ int a=0,b=3; if(a && ++b) return 1; if(b || ++a) b+=2; return a+b; }",5);
Run("int main(){ int a[4]={1,2}; int *p=a; *(p+3)=17; ++p; *p *= 4; return a[1]+a[2]+a[3]+(p-a);}",26);
Run("int main(){ char x[166]={5}; int high=12; x[160]=high++; return high+x[160]+x[0]+x[159];}",30);
Run("int main(){ int a=42; int *p=&a; int **q=&p; **q+=2; return a; }",44);
Run("int main(){int8_t x=-1; char y=252; return x+y;}",251);
Run("int main(){ uint8_t x=255; int y=x++; return x+y;}",255);
Run("int main(){ int n=0; bool b=50; if(!b) return 7; b=0; return b ? ++n : 42;}",42);
Run("int main(){ int i=0; char a[]=\"abc\"; return sizeof(a)+sizeof(i++)+a[1]+i;}",104);
Run("int main(){int a=10,b=7; return (a<0)?a:(a>b?a:b);}",10);
Run("int a=1,A=3; int main(){ int X=a, x=A; return x-X; }",2);
Run("int main(){signed char x=-2; int i=4; x*=i; return x;}",-8);
Run("int main(){int i=1,j=3; for(;i<8;i++,j+=i){} return j;}",38);
Run("int main(){uint16_t *p=(uint16_t *)0x8200; p[1]=0x1234; return *((uint8_t*)p+3);}",18);
Run("#include <stdbool.h>\n#define N (1+3)\ntypedef unsigned char U; U a[N]={1,2,3}; int main(){return a[2]+sizeof(a);}",7);
Run("int main(){int a[3]={10,20,30}; int i=0; a[i++] += 2; return i+a[0];}",13);
Run("int main(){char a[]=\"\\x41\\n\"; return a[0]+a[1]+a[2];}",75);
Run("void main(void) { volatile unsigned char *p = (volatile unsigned char*)0x8000; *p=42; }",0);
Console.WriteLine("PASS  Recursion, prototypes, scopes, loops, short circuit, conversions, pointers, local arrays and strings");

// Read variable operands from memory so these test generated instructions, not constant folding.
int combinations=0;
foreach (bool unsigned in new[]{false,true})
{
    string ty = unsigned?"unsigned":"int";
    var test = CCompiler.Compile($$"""
        int main(void) {
            {{ty}} *p = ({{ty}} *)0x9000;
            {{ty}} x=p[0], y=p[1];
            p[2]=x+y; p[3]=x-y; p[4]=x*y; p[5]=x/y; p[6]=x%y;
            p[7]=x<y; p[8]=x>=y; p[9]=x<=y; p[10]=x>y;
            p[11]=x==y; p[12]=x!=y; p[13]=x&y; p[14]=x|y; p[15]=x^y;
            p[16]=x<<(y&15); p[17]=x>>(y&15); p[18]=~x; p[19]=!x;
            return 0;
        }
        """);
    FlatRam mem = new();
    mem.Load(test.Program.Image);
    var random = new Random(822);
    int[] numbers = [0,1,2,3,7,15,16,63,127,128,255,256,257,511,32767,32768,32769,65534,65535,
        ..Enumerable.Range(0,14).Select(_=>random.Next(65536))];
    foreach (int a in numbers)
    foreach (int b in numbers.Where(n=>n!=0))
    {
        int x=unsigned?a:unchecked((short)a), y=unsigned?b:unchecked((short)b);
        Span<byte> p=mem.Bytes[0x9000..];
        BinaryPrimitives.WriteUInt16LittleEndian(p,(ushort)a);
        BinaryPrimitives.WriteUInt16LittleEndian(p[2..],(ushort)b);
        var state=Execute(mem);
        Check(test.FaultAt(state.PC)==null,"Unexpected fault");
        int[] expected = [x+y,x-y,unchecked(x*y),x/y,x%y,x<y?1:0,x>=y?1:0,x<=y?1:0,x>y?1:0,
            x==y?1:0,x!=y?1:0,x&y,x|y,x^y,x<<(y&15),x>>(y&15),~x,x==0?1:0];
        for (int k=0;k<expected.Length;k++)
        {
            int value=BinaryPrimitives.ReadUInt16LittleEndian(p[(4+2*k)..]);
            Check(value==(expected[k]&65535),$"{ty} x={x} y={y} op {k}: got {value}, expected {expected[k]&65535}");
            combinations++;
        }
    }
}
Console.WriteLine($"PASS  {combinations} generated signed and unsigned 16-bit arithmetic, comparison and bit-operation results");

string[] invalid = [
    "", "float main(){return 0;}", "int main(){return x;}", "int main(){break;}",
    "int main(){return;}", "int main(){int x=1; int x;}", "int main(){int x[0];}",
    "int main(){int x[1]={1,2};}", "int main(){const int x=1; x++;}", "int main(){return 0}",
    "int main(){return missing(1);}", "int main(){while(1){","int main(){ return 0x10000000000000000ULL; }",
    "#include <unknown.h>\nint main(){}", "#define X X\nint main(){ return X; }",
    "int main(int argc){return argc;}","int main(){return *3;}", "int a[5000];int main(){}",
    "int main(){ char *p=1; }","int main(){ int a=1; a=; }","int x(int); int main(){return x();}",
    "int main(){ int a=1; ++(a+2); }","int main(){return 'AB';}","int main(){ return 09; }",
    "int main(){int a[3]; a=0;}","int main(){return 1; /*", "int main(){return 0;}int main(){}"
];
foreach(string s in invalid)
{
    try { CCompiler.Compile(s); throw new Exception("Accepted invalid C: "+s); }
    catch(CompileError e) { Check(e.Line>=1 && e.Column>=1,"Missing diagnostic location"); }
}
foreach(string code in new[]{"int main(){int zero=0; return 42/zero;}","int main(){return main();}"})
{
    var bad=CCompiler.Compile(code);
    FlatRam m=new();
    m.Load(bad.Program.Image);
    Check(bad.FaultAt(Execute(m).PC)!=null,"Expected runtime halt");
}
Console.WriteLine($"PASS  {invalid.Length} invalid programs rejected, divide-by-zero and recursive frame exhaustion traps");
LinkerTests.Run();
ExtendedTests.Run();
RuntimeTests.Run();
Studio07Tests.Run();

PlatformerTests.Run();
