using Ahn8;
using Ahn8.Compiler;
using Ahn8.Assembly;
using System.Buffers.Binary;
using System.Numerics;

internal static class FloatingTests
{
    static void Check(bool ok,string why){if(!ok)throw new Exception("Float: "+why);}
    static CpuState Execute(Compilation c,FlatRam ram,int max=8_000_000)
    {
        var cpu=new Cpu(ram);cpu.Reset();
        while(cpu.State.Mode==CpuMode.Run&&max-->0)cpu.Step();
        Check(cpu.State.Mode==CpuMode.Halt,$"did not halt at {cpu.State.PC:X4}");
        Check(c.FaultAt(cpu.State.PC)==null&&cpu.State.SP==0xE000&&cpu.State.Pair(3)==0xC000,$"stack/frame/fault: {c.FaultAt(cpu.State.PC)} SP={cpu.State.SP:X4} RP3={cpu.State.Pair(3):X4}");
        return cpu.State;
    }
    static ulong Read(Span<byte> b,int width)=>width==4?BinaryPrimitives.ReadUInt32LittleEndian(b):BinaryPrimitives.ReadUInt64LittleEndian(b);
    static void Write(Span<byte> b,int width,ulong n)
    {
        if(width==4)BinaryPrimitives.WriteUInt32LittleEndian(b,unchecked((uint)n));
        else BinaryPrimitives.WriteUInt64LittleEndian(b,n);
    }
    static ulong Random64(Random rng)
    {
        byte[] b=new byte[8];rng.NextBytes(b);return BinaryPrimitives.ReadUInt64LittleEndian(b);
    }
    static bool NaN(ulong n,int w)=>w==4?float.IsNaN(BitConverter.UInt32BitsToSingle((uint)n)):double.IsNaN(BitConverter.UInt64BitsToDouble(n));
    static ulong Encode(int w,double d)=>w==4?BitConverter.SingleToUInt32Bits((float)d):BitConverter.DoubleToUInt64Bits(d);
    static double Decode(int w,ulong n)=>w==4?BitConverter.UInt32BitsToSingle((uint)n):BitConverter.UInt64BitsToDouble(n);
    static ulong[] Arithmetic(int w,ulong a,ulong b)
    {
        if(w==4){float x=BitConverter.UInt32BitsToSingle((uint)a),y=BitConverter.UInt32BitsToSingle((uint)b);
            return [BitConverter.SingleToUInt32Bits(x+y),BitConverter.SingleToUInt32Bits(x-y),BitConverter.SingleToUInt32Bits(x*y),BitConverter.SingleToUInt32Bits(x/y),a^0x80000000UL];}
        else {double x=BitConverter.UInt64BitsToDouble(a),y=BitConverter.UInt64BitsToDouble(b);
            return [BitConverter.DoubleToUInt64Bits(x+y),BitConverter.DoubleToUInt64Bits(x-y),BitConverter.DoubleToUInt64Bits(x*y),BitConverter.DoubleToUInt64Bits(x/y),a^0x8000000000000000UL];}
    }
    public static void Run()
    {
        int count=0;var rng=new Random(86721);
        foreach(int w in new[]{4,8})
        foreach(var opt in Enum.GetValues<OptimizationLevel>())
        {
            string ty=w==4?"float":"double";
            var c=CCompiler.Compile($$"""
                int main(void) {
                  {{ty}} *p=({{ty}}*)0x9000; int *q=(int*)0x9100;
                  {{ty}} a=p[0], b=p[1];
                  p[2]=a+b; p[3]=a-b; p[4]=a*b; p[5]=a/b; p[6]=-a;
                  q[0]=a==b; q[1]=a!=b; q[2]=a<b; q[3]=a<=b; q[4]=a>b; q[5]=a>=b;
                  q[6]=!a; q[7]=a&&b; q[8]=a||b; q[9]=(bool)a;
                  if(a)q[10]=1;else q[10]=0;
                  return 42;
                }
                """,level:opt);
            Check(c.Link!.Modules.Any(m=>m.Object.Name=="ahn8_softfloat.c"),"missing native helper");
            Check(!c.Link.Modules.Any(m=>m.Object.Name is "ahn8_wmul.c" or "ahn8_wdiv.c"),"unexpected wide runtime dependency");
            Check(Assembler.Assemble(c.AssemblyText).Image.SequenceEqual(c.Program.Image),"reassembly");
            FlatRam ram=new();ram.Load(c.Program.Image);
            ulong mask=w==4?uint.MaxValue:ulong.MaxValue,sign=1UL<<(w*8-1),inf=w==4?0x7f800000UL:0x7ff0000000000000UL;
            ulong minnormal=w==4?0x800000UL:0x10000000000000UL;
            ulong nan=inf|(minnormal>>1);
            ulong one=Encode(w,1),two=Encode(w,2),half=Encode(w,.5),max=inf-1;
            ulong eps=Encode(w,Math.ScaleB(1,w==4?-24:-53));
            (ulong,ulong)[] cases=[
                (0,0),(sign,sign),(0,sign),(sign,0),(sign,one),(one,sign),
                (one,0),(inf,0),(inf,inf),(inf,inf|sign),(one,inf),(one,inf|sign),
                (nan,one),(one,nan),(inf|1,1),(nan|sign,nan),
                (one,eps),(one+1,eps),(one,eps+1),(one,eps-1),
                (max,max),(max,two),(max,half),(max,eps),
                (minnormal,half),(1,half),(3,half),(minnormal-1,1),
                (minnormal,minnormal-1),(minnormal-1,minnormal-2),(1,1),(1,3),
                (one,one+1),(one+1,one),(one,one|sign),(one+1,(one)|sign),
                (Encode(w,1.5),Encode(w,2.25)),(Encode(w,-13.75),Encode(w,3.0)),
                (Encode(w,1.0/3),Encode(w,7.0)),
                ..Enumerable.Range(0,100).Select(_=>(Random64(rng)&mask,Random64(rng)&mask)),
                ..Enumerable.Range(0,60).Select(_=>{ulong a=Random64(rng)&mask;return(a,(a&~(minnormal-1))|(Random64(rng)&(minnormal-1)));})];
            foreach(var (a,b) in cases)
            {
                Span<byte> p=ram.Bytes[0x9000..];Write(p,w,a);Write(p[w..],w,b);
                Check(Execute(c,ram).Pair(0)==42,"arithmetic return");
                ulong[] expected=Arithmetic(w,a,b);
                for(int k=0;k<expected.Length;k++)
                {
                    ulong actual=Read(p[((k+2)*w)..],w),want=expected[k];
                    Check(actual==want||NaN(actual,w)&&NaN(want,w),$"{ty} {opt} a={a:X} b={b:X} op={k} got {actual:X} want {want:X}");
                    count++;
                }
                var x=Decode(w,a);var y=Decode(w,b);
                bool[] checks=[x==y,x!=y,x<y,x<=y,x>y,x>=y,x==0,x!=0&&y!=0,x!=0||y!=0,x!=0,x!=0];
                for(int k=0;k<checks.Length;k++)
                {
                    int actual=BinaryPrimitives.ReadUInt16LittleEndian(ram.Bytes[(0x9100+k*2)..]);
                    Check(actual==(checks[k]?1:0),$"{ty} comparison {k} a={a:X} b={b:X} got {actual}");count++;
                }
            }
            Console.WriteLine($"PASS  {ty} {opt} {cases.Length} operand pairs (including exact rounding and special cases)");
        }
        foreach(var opt in Enum.GetValues<OptimizationLevel>())
        {
            var c=CCompiler.Compile("""
                #include <stdint.h>
                #include <float.h>
                uint64_t *in=(uint64_t*)0x9000;
                float *f=(float*)0x9100; double *d=(double*)0x9200;
                uint64_t *u=(uint64_t*)0x9300; int64_t *s=(int64_t*)0x9400;
                int *small=(int*)0x9500;
                int main(void) {
                    uint64_t n=in[0]; int64_t m=(int64_t)n;
                    double a=*((double*)&in[1]); float b=*((float*)&in[2]);
                    f[0]=(float)n; f[1]=(float)m; f[2]=(float)a;
                    d[0]=(double)n; d[1]=(double)m; d[2]=(double)b;
                    u[0]=(uint64_t)a; u[1]=(uint64_t)b;
                    s[0]=(int64_t)a; s[1]=(int64_t)b;
                    small[0]=(int)a; small[1]=(int)b;
                    if(sizeof(float)!=4||sizeof(double)!=8||FLT_MANT_DIG!=24||DBL_MANT_DIG!=53)return 1;
                    return 42;
                }
                """,level:opt);
            FlatRam ram=new();ram.Load(c.Program.Image);
            ulong[] ints=[0,1,ulong.MaxValue,0x8000000000000000,0x7fffffffffffffff,0xffffffff,0x80000001,0x100000001,0x1000000000000001,
                0x1000001000000001,0x1000001000000000,0x1000000fffffffff,
                ..Enumerable.Range(0,20).Select(_=>Random64(rng))];
            double[] nums=[0,-0.0,1,-1,1.999,-1.999,32767,32768,-32768,-32769,Math.ScaleB(1,63),-Math.ScaleB(1,63),Math.ScaleB(1,64),Math.ScaleB(1,64)-2048,
                double.MaxValue,double.MinValue,double.Epsilon,float.Epsilon,float.MaxValue,float.MinValue,double.PositiveInfinity,double.NegativeInfinity,double.NaN,
                1.0+Math.ScaleB(1,-24),1.0+Math.ScaleB(1,-24)+Math.ScaleB(1,-52),Math.ScaleB(1,-150),Math.ScaleB(1,-149),
                ..Enumerable.Range(0,10).Select(_=>BitConverter.UInt64BitsToDouble(Random64(rng)))];
            for(int i=0;i<Math.Max(ints.Length,nums.Length);i++)
            {
                ulong n=ints[i%ints.Length];long m=unchecked((long)n);double a=nums[i%nums.Length];float b=(float)nums[(i+7)%nums.Length];
                Span<byte> r=ram.Bytes[0x9000..];Write(r,8,n);Write(r[8..],8,BitConverter.DoubleToUInt64Bits(a));Write(r[16..],4,BitConverter.SingleToUInt32Bits(b));
                Check(Execute(c,ram).Pair(0)==42,"conversion return");
                ulong[] expectF=[BitConverter.SingleToUInt32Bits((float)n),BitConverter.SingleToUInt32Bits((float)m),BitConverter.SingleToUInt32Bits((float)a)];
                ulong[] expectD=[BitConverter.DoubleToUInt64Bits((double)n),BitConverter.DoubleToUInt64Bits((double)m),BitConverter.DoubleToUInt64Bits(b)];
                for(int k=0;k<3;k++){
                    ulong f=Read(ram.Bytes[(0x9100+k*4)..],4),d=Read(ram.Bytes[(0x9200+k*8)..],8);
                    Check(f==expectF[k]||NaN(f,4)&&NaN(expectF[k],4),$"to float {k}: n={n:X} a={a:R}, got={f:X} expected={expectF[k]:X}");
                    Check(d==expectD[k]||NaN(d,8)&&NaN(expectD[k],8),$"to double {k}: n={n:X} b={b:R}, got={d:X} expected={expectD[k]:X}");
                    count+=2;
                }
                ulong ToInt(double val,int bits,bool uns){
                    if(!double.IsFinite(val))return 0;
                    var v=new BigInteger(val);var min=uns?BigInteger.Zero:-(BigInteger.One<<(bits-1));var max=uns?(BigInteger.One<<bits)-1:(BigInteger.One<<(bits-1))-1;
                    return v<min||v>max?0:(ulong)(v&((BigInteger.One<<bits)-1));
                }
                for(int k=0;k<2;k++){
                    double x=k==0?a:b;
                    Check(Read(ram.Bytes[(0x9300+k*8)..],8)==ToInt(x,64,true),$"to uint64 {x:R}");
                    Check(Read(ram.Bytes[(0x9400+k*8)..],8)==ToInt(x,64,false),$"to int64 {x:R}");
                    Check(BinaryPrimitives.ReadUInt16LittleEndian(ram.Bytes[(0x9500+k*2)..])==ToInt(x,16,false),$"to int16 {x:R}");count+=3;
                }
            }
        }
        var a1=CCompiler.CompileObject("double sum(float a,double b){return a+b;}","float-lib.c");
        var a2=CCompiler.CompileObject("""
            double sum(float,double); double output;
            struct Point {float x;double y;};struct Point point={1.5f,-2.25};
            float arr[3]={.5f,1.e0f,2E0f};
            int main(void){
                float old=arr[0]++; if(old!=.5f||arr[0]!=1.5f)return 1;
                point.y*=2; if(point.y!=-4.5)return 2;
                output=sum(point.x,point.y); if(output!=-3.0)return 3;
                if((1?output:1)!=-3.0)return 4;
                if((float)(int)-12!=-12.0f)return 5;
                if((double)(float)1.25!=1.25)return 6;
                if(0.0/0.0==0.0||!(1.0/0.0>1.0))return 7;
                if(0.0/0.0!=0.0){}else return 8;
                if(-0.0||(-0.0f))return 9;
                return 42;
            }
            ""","main.c");
        var link=RuntimeLibrary.Link([ObjectFile.Deserialize(a1.Serialize()),ObjectFile.Deserialize(a2.Serialize())]);
        var debug=ProjectCompiler.DebugInfo(link);FlatRam mem=new();mem.Load(link.Program.Image);var state=Execute(debug,mem);
        Check(state.Pair(0)==42,$"ABI probe {state.Pair(0)}");
        var watch=new WatchEvaluator(debug,state.PC,state.Pair(3),mem.Read);
        Check(watch.FloatingNumber(watch.Evaluate("point.y + 1.25"))==-3.25,"mixed float watch");
        Check(watch.Format(watch.Evaluate("output")).Contains("0xC008000000000000"),"watch hex");
        Check(watch.FloatingNumber(watch.Evaluate("1.0 / 0.0"))==double.PositiveInfinity,"watch infinity");
        Check(watch.Number(watch.Evaluate("!-0.0"))==1,"signed zero watch");
        try{RuntimeLibrary.Link([a1,CCompiler.CompileObject("double sum(double,double);int main(void){return sum(1,2);}","bad.c")]);throw new Exception("mismatched type accepted");}catch(LinkError){}
        foreach(string bad in new[]{"int main(void){float a=1;return a%2;}","int main(void){return ~1.0;}","int main(void){float a=1;switch(a){case 1:break;}return 0;}","int a[1.0];int main(void){return 0;}","int main(void){return (int*)1.0!=0;}","long double d;int main(void){return 0;}","int main(void){return 1.2.3;}"})
        {try{CCompiler.Compile(bad);throw new Exception("Invalid floating syntax accepted: "+bad);}catch(CompileError){}}
        Console.WriteLine($"PASS  M8C.6.2 {count:N0} native floating-point arithmetic/comparison/conversion results at O0/O1/O2/O3/Os, mixed ABI, structures, arrays, watch values, invalid syntax, linking and balanced stack");
    }
}
