namespace Ahn8.Compiler;

internal sealed partial class Generator
{
    // Descriptor: 12=binary32,16=binary64; signed integer byte width,
    // or negative unsigned integer byte width.
    private static int FloatDescriptor(CType t)=>t.Kind=="float"?12:t.Kind=="double"?16:
        (t.Unsigned||t.Kind is "byte" or "bool"?-1:1)*t.Size;
    private void FloatConvert(CType from,CType to)
    {
        if(to.Kind=="void"||from.Kind==to.Kind)return;
        if(to.Kind=="bool"){FloatTruth(from.Size,true);return;}
        if(!from.Wide)
        {
            Emit("MOV16 RP2,RP0");
            FrameAddress(Temp(2));Emit("STX16 [RP0],RP2");
        }
        // dst,src,from,to -- source and destination may not alias.
        int slot=Temp(Math.Max(2,to.Size));
        Emit("MOV16 RP1,RP0");
        FrameAddress(slot);
        Emit("PUSH16 RP0","PUSH16 RP1",
            $"LDI16 RP0,{unchecked((ushort)FloatDescriptor(from))}","PUSH16 RP0",
            $"LDI16 RP0,{unchecked((ushort)FloatDescriptor(to))}","PUSH16 RP0",
            $"CALL {Parser.ExternalSymbol("__ahn8_fconvert")}","ADJSP +8");
        wideImports.Add("__ahn8_fconvert");
        FrameAddress(slot);
        if(!to.Wide)LoadAt(to);
    }
    private void FloatTruth(int size,bool nonzero)
    {
        Emit("LDI R4,0");
        for(int i=0;i<size;i+=2)
        {
            Emit($"LDXI16 RP1,[RP0+{i}]");
            if(i==size-2)Emit("ANDI R3,127");
            Emit("OR R4,R2","OR R4,R3");
        }
        Emit("TEST R4,R4","LDI16 RP0,0",nonzero?"BEQ +2":"BNE +2","INC16 RP0");
    }
    private void FloatNegate(int size)
        =>Emit($"LDXI R4,[RP0+{size-1}]","XORI R4,128",$"STXI [RP0+{size-1}],R4");
    private void FloatBinary(string op,CType lhs,Expr rhs)
    {
        var type=CType.Common(lhs,rhs.Type);
        ConvertValue(lhs,type);Emit("PUSH16 RP0");
        Value(rhs);ConvertValue(rhs.Type,type);
        Emit("MOV16 RP1,RP0","POP16 RP0");
        bool cmp=op is "==" or "!=" or "<" or "<=" or ">" or ">=";
        int code=op switch {"+"=>0,"-"=>1,"*"=>2,"/"=>3,"=="=>0,"!="=>1,"<"=>2,"<="=>3,">"=>4,">="=>5,_=>throw rhs.At.Error("Unsupported floating-point operator.")};
        string helper=cmp?"__ahn8_fcmp":"__ahn8_farith";
        wideImports.Add(helper);
        if(!cmp)Emit("PUSH16 RP0");
        Emit("PUSH16 RP0","PUSH16 RP1",$"LDI16 RP0,{type.Size}","PUSH16 RP0",
            $"LDI16 RP0,{code}","PUSH16 RP0",$"CALL {Parser.ExternalSymbol(helper)}","ADJSP +8");
        if(!cmp)Emit("POP16 RP0");
    }
}
