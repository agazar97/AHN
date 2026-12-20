using Ahn8;
using Ahn8.Assembly;
using Ahn8.Compiler;
using System.Buffers.Binary;
using System.Numerics;

internal static class WideIntegerTests
{
    static void Check(bool ok,string why){if(!ok)throw new Exception("Wide: "+why);}
    static CpuState Execute(Compilation c,FlatRam ram,int max=2_000_000,bool fault=false)
    {
        var cpu=new Cpu(ram);cpu.Reset();
        while(cpu.State.Mode==CpuMode.Run&&max-->0)cpu.Step();
        Check(cpu.State.Mode==CpuMode.Halt,$"did not halt at {cpu.State.PC:X4}");
        if(!fault)Check(c.FaultAt(cpu.State.PC)==null&&cpu.State.SP==0xE000&&cpu.State.Pair(3)==0xC000,$"stack/frame/fault: {c.FaultAt(cpu.State.PC)} SP={cpu.State.SP:X4} RP3={cpu.State.Pair(3):X4}");
        return cpu.State;
    }
    static ulong Read(Span<byte> b,int width)=>width==4?BinaryPrimitives.ReadUInt32LittleEndian(b):BinaryPrimitives.ReadUInt64LittleEndian(b);
    static void Write(Span<byte> b,int width,ulong n)
    {
        if(width==4)BinaryPrimitives.WriteUInt32LittleEndian(b,unchecked((uint)n));
        else BinaryPrimitives.WriteUInt64LittleEndian(b,n);
    }
    static BigInteger Number(ulong n,int width,bool uns)
    {
        BigInteger a=n,sign=BigInteger.One<<(width*8-1);
        return !uns&&(a&sign)!=0?a-(sign<<1):a;
    }
    static ulong Random64(Random rng)
    {
        byte[] b=new byte[8];rng.NextBytes(b);return BinaryPrimitives.ReadUInt64LittleEndian(b);
    }
    public static void Run()
    {
        int count=0;
        var rng=new Random(8261);
        foreach(int width in new[]{4,8})
        foreach(bool uns in new[]{false,true})
        foreach(var optimize in Enum.GetValues<OptimizationLevel>())
        {
            string ty=(uns?"uint":"int")+(width*8)+"_t";
            var c=CCompiler.Compile($$"""
                #include <stdint.h>
                int main(void)
                {
                    {{ty}} *p=({{ty}}*)0x9000; {{ty}} a=p[0], b=p[1];
                    p[2]=a+b; p[3]=a-b; p[4]=a*b; p[5]=a/b; p[6]=a%b;
                    p[7]=a<b; p[8]=a>=b; p[9]=a<=b; p[10]=a>b;
                    p[11]=a==b; p[12]=a!=b; p[13]=a&b; p[14]=a|b; p[15]=a^b;
                    p[16]=a<<b; p[17]=a>>b; p[18]=~a; p[19]=-a; p[20]=!a;
                    return 42;
                }
                """,level:optimize);
            Check(c.Link!=null,"wide source must link native helpers");
            Check(Assembler.Assemble(c.AssemblyText).Image.SequenceEqual(c.Program.Image),"reassembly");
            FlatRam ram=new();ram.Load(c.Program.Image);
            ulong mask=width==4?uint.MaxValue:ulong.MaxValue, sign=1UL<<(width*8-1);
            (ulong,ulong)[] cases=[(0,1),(1,1),(mask,1),(mask,mask),(sign,mask),(sign,1),(sign,sign),
                (sign-1,2),(mask,sign),(0,sign),(0xFFFFFFFF,17),(0x7FFFFFFF,32),(0x80000000,63),(0x12345678,8),
                (0x12345678,0x87654321),(1,63),(mask,64),(sign,65),
                ..Enumerable.Range(0,12).Select(_=>(Random64(rng)&mask,(Random64(rng)&mask)|1))];
            foreach(var (ar,br) in cases)
            {
                ulong a=ar&mask,b=br&mask;if(b==0)b=1;
                Span<byte> p=ram.Bytes[0x9000..];Write(p,width,a);Write(p[width..],width,b);
                var state=Execute(c,ram);
                Check(state.Pair(0)==42,$"{ty} returned {state.Pair(0)}");
                var x=Number(a,width,uns);var y=Number(b,width,uns);int shift=(int)(b&(ulong)(width*8-1));
                BigInteger[] wants=[x+y,x-y,x*y,x/y,x%y,x<y?1:0,x>=y?1:0,x<=y?1:0,x>y?1:0,x==y?1:0,x!=y?1:0,
                    x&y,x|y,x^y,x<<shift,x>>shift,~x,-x,x==0?1:0];
                for(int k=0;k<wants.Length;k++)
                {
                    ulong actual=Read(p[((k+2)*width)..],width),want=(ulong)(wants[k]&mask);
                    Check(actual==want,$"{ty} {optimize} a={a:X} b={b:X} op={k} got {actual:X} want {want:X}");
                    count++;
                }
            }
        }
        foreach(var opt in Enum.GetValues<OptimizationLevel>())
        {
            string src="""
                #include <stdint.h>
                #include <limits.h>
                uint64_t f(uint64_t a,uint32_t b,int c);
                uint64_t g=f(10000000000ULL,200000, -1);
                uint64_t arr[5]={1,2,0xffffffffffffffffULL,0x123456789abcdef0ULL,7};
                struct Packet {char tag;uint32_t value;int64_t delta;};
                struct Packet packet={'A',0xffffffffUL,-5000000000LL};
                uint64_t f(uint64_t a,uint32_t b,int c){return a+b+c;}
                uint64_t fact(int n){if(n<2)return 1;return fact(n-1)*n;}
                int main(void){
                    uint64_t old;uint64_t *p=arr;uint64_t index=3;
                    if(sizeof(long)!=4||sizeof(long long)!=8||sizeof(arr)!=40||sizeof(packet)!=13)return 1;
                    if(g!=10000199999ULL||packet.value!=0xffffffffUL||packet.delta!=-5000000000LL)return 2;
                    if(p[index]!=0x123456789abcdef0ULL)return 3;
                    old=arr[2]++;if(old!=UINT64_MAX||arr[2]!=0)return 4;
                    if(++arr[2]!=1||--packet.value!=0xfffffffeUL)return 5;
                    if((uint64_t)(int32_t)-2!=0xfffffffffffffffeULL)return 6;
                    if((uint32_t)packet.delta!=0xd5fa0e00UL)return 7;
                    if((int64_t)(uint32_t)0xffffffffUL!=4294967295LL)return 8;
                    if((int32_t)-1+65535U!=65534L)return 9;
                    if((uint32_t)1+(int64_t)-2!=-1LL)return 10;
                    if((int64_t)-1 < 0x8000000000000000ULL)return 11;
                    if((uint64_t)0x100000000ULL && !0x0ULL){}else return 12;
                    if(0 && ++arr[0])return 13;
                    if(1 || ++arr[0]){} if(arr[0]!=1)return 14;
                    if((g?arr[3]:1)!=0x123456789abcdef0ULL)return 15;
                    if((0?arr[3]:1)!=1)return 16;
                    if((uint16_t)fact(12)!=0xfc00U||fact(12)!=479001600ULL)return 17;
                    int small=0;small+=(uint64_t)65537ULL;if(small!=1)return 18;
                    packet.delta/=2LL;if(packet.delta!=-2500000000LL)return 19;
                    switch(arr[3]){case 0x123456789abcdef0ULL:break;default:return 20;}
                    if(p+index!=&arr[3])return 21;
                    if((int64_t)(int8_t)-1!=-1LL)return 22;
                    if((uint64_t)(uint8_t)255!=255ULL)return 23;
                    if((int64_t)(int32_t)0x80000000UL!=-2147483648LL)return 24;
                    return 42;
                }
                """;
            var c=CCompiler.Compile(src,level:opt);FlatRam ram=new();ram.Load(c.Program.Image);
            var state=Execute(c,ram);Check(state.Pair(0)==42,$"ABI/conversion/aggregate probe {opt} returned {state.Pair(0)}");
            var watches=new WatchEvaluator(c,state.PC,state.Pair(3),address=>ram.Read(address));
            Check(watches.Number(watches.Evaluate("g"))==10000199999L,"wide global watch");
            Check(watches.Number(watches.Evaluate("packet.delta"))==-2500000000L,"signed field watch");
            Check(watches.Number(watches.Evaluate("arr[3] + 1ULL"))==0x123456789abcdef1UL,"wide expression watch");
            Check(watches.Format(watches.Evaluate("0xffffffffffffffffULL")).Contains("18446744073709551615"),"max unsigned watch");
            Check(watches.Number(watches.Evaluate("packet.delta >> 32"))==-1,"signed shift watch");
            Check(watches.Number(watches.Evaluate("arr[2] * 0x100000000ULL"))==4294967296L,"wide watch product");
        }
        var a1=CCompiler.CompileObject("unsigned long long times(unsigned long long x,unsigned long y){return x*y;}","wide.c");
        var a2=CCompiler.CompileObject("unsigned long long times(unsigned long long,unsigned long);unsigned long long out; int main(void){out=times(0x100000000ULL,3);return out==0x300000000ULL?42:0;}","main.c");
        var link=RuntimeLibrary.Link([ObjectFile.Deserialize(a1.Serialize()),ObjectFile.Deserialize(a2.Serialize())]);
        var debug=ProjectCompiler.DebugInfo(link);FlatRam m=new();m.Load(link.Program.Image);Check(Execute(debug,m).Pair(0)==42,"separate object ABI");
        try{RuntimeLibrary.Link([a1,CCompiler.CompileObject("unsigned long times(unsigned long long,unsigned long);int main(void){return times(1,2);}","bad.c")]);throw new Exception("Wide mismatched contract accepted");}catch(LinkError){}
        foreach(string op in new[]{"/","%"})
        {
            var c=CCompiler.Compile($"unsigned long long a=1,b=0;int main(void){{return a{op}b;}}");
            FlatRam r=new();r.Load(c.Program.Image);Check(c.FaultAt(Execute(c,r,fault:true).PC)?.Contains("division by zero")==true,"wide divide-by-zero trap");
        }
        foreach(string bad in new[]{"int main(void){return 18446744073709551616ULL;}","int main(void){return 1uuu;}","long long long x;int main(void){return 0;}","long short x; int main(void){return 0;}"})
        {try{CCompiler.Compile(bad);throw new Exception("Invalid wide syntax accepted");}catch(CompileError){}}
        Console.WriteLine($"PASS  M8C.6.1 {count:N0} native signed/unsigned 32/64 arithmetic results at O0/O1/O2/O3/Os; wide constants, carries, multiply/divide, shifts, comparisons, overflow, recursion, globals, arrays/structs/pointers, mixed ABI, watches, objects, type mismatch and div-zero traps");
    }
}
