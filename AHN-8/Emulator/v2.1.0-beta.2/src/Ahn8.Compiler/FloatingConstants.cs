using System.Numerics;
using System.Globalization;

namespace Ahn8.Compiler;

// Host-side constant expressions and observational debugger only. Guest computation
// is generated as calls to the native integer-only runtime.
internal static class FloatingConstants
{
    internal static double Decode(CType type,ulong bits)=>type.Kind=="float"
        ? BitConverter.UInt32BitsToSingle(unchecked((uint)bits)):BitConverter.UInt64BitsToDouble(bits);
    internal static ulong Encode(CType type,double value)=>double.IsNaN(value)?(type.Kind=="float"?0x7FC00000UL:0x7FF8000000000000UL):type.Kind=="float"
        ? BitConverter.SingleToUInt32Bits((float)value):BitConverter.DoubleToUInt64Bits(value);
    internal static ulong FromInteger(CType type,CType source,ulong bits)
    {
        var n=source.Numeric(bits);
        if(type.Kind=="float")
            return BitConverter.SingleToUInt32Bits(source.Unsigned?(float)(ulong)n:(float)(long)n);
        return BitConverter.DoubleToUInt64Bits(source.Unsigned?(double)(ulong)n:(double)(long)n);
    }
    internal static ulong Convert(CType to,CType from,ulong bits)
    {
        if(from.Floating&&to.Floating)return from.Kind==to.Kind?bits:Encode(to,Decode(from,bits));
        if(to.Floating)return FromInteger(to,from,bits);
        double n=Decode(from,bits);
        if(to.Kind=="bool")return n!=0?1UL:0UL;
        if(!double.IsFinite(n))return 0;
        var i=new BigInteger(n);
        bool uns=to.Unsigned||to.Kind=="byte";
        int width=to.Size*8;
        var min=uns?BigInteger.Zero:-(BigInteger.One<<(width-1));
        var max=uns?(BigInteger.One<<width)-1:(BigInteger.One<<(width-1))-1;
        return i<min||i>max?0:(ulong)(i&to.Mask);
    }
    internal static bool Truth(CType type,ulong bits)=>type.Floating?Decode(type,bits)!=0:bits!=0;
    internal static ulong Unary(string op,CType t,ulong bits)=>op switch
    {
        "+"=>bits, "-"=>bits^(1UL<<(t.Size*8-1)), "!"=>Truth(t,bits)?0UL:1UL,
        _=>throw new InvalidOperationException("Unsupported floating-point operator.")
    };
    internal static ulong Binary(string op,CType type,ulong a,ulong b)
    {
        double x=Decode(type,a),y=Decode(type,b);
        if(op is "==" or "!=" or "<" or "<=" or ">" or ">=" or "&&" or "||")
            return (op switch {"=="=>x==y,"!="=>x!=y,"<"=>x<y,"<="=>x<=y,">"=>x>y,">="=>x>=y,"&&"=>x!=0&&y!=0,_=>x!=0||y!=0})?1UL:0UL;
        if(type.Kind=="float")
        {
            float l=(float)x,r=(float)y;
            float v=op switch {"+"=>l+r,"-"=>l-r,"*"=>l*r,"/"=>l/r,_=>throw new InvalidOperationException(op)};
            return float.IsNaN(v)?0x7FC00000UL:BitConverter.SingleToUInt32Bits(v);
        }
        return Encode(type,op switch {"+"=>x+y,"-"=>x-y,"*"=>x*y,"/"=>x/y,_=>throw new InvalidOperationException(op)});
    }
    internal static string Format(CType type,ulong bits)=>type.Kind=="float"
        ? ((float)Decode(type,bits)).ToString("R",CultureInfo.InvariantCulture)
        : Decode(type,bits).ToString("R",CultureInfo.InvariantCulture);
}
