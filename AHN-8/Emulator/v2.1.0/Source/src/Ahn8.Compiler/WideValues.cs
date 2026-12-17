namespace Ahn8.Compiler;

// RP0 carries a pointer to a private, writable frame temporary for wide
// rvalues; narrow expressions retain the original value-register convention.
// Temporary offsets are allocated per generated expression, reused on loop
// iterations and naturally private to recursive invocations.
internal sealed partial class Generator
{
    private int wideTop,widePeak;
    private readonly HashSet<string> wideImports=[];
    private int Temp(int size)
    {
        int at=wideTop;wideTop+=size;widePeak=Math.Max(widePeak,wideTop);
        if(wideTop>8192)throw new CompileError(Math.Max(1,line),1,"Wide temporaries exceed the 8 KiB frame.");
        return at;
    }
    private void FrameAddress(int slot,string pair="RP0")
    {
        if(slot==0)Emit($"MOV16 {pair},RP3");
        else Emit($"LDI16 {pair},{slot}",$"ADD16 {pair},RP3");
    }
    // Copy from RP0 to RP1; preserve both pointers.
    private void WideCopy(int size)
    {
        if(small&&size is 4 or 8){sharedCopies.Add(size);Emit($"CALL __os_copy{size}");optimizations++;return;}
        for(int i=0;i<size;i+=2)
            Emit($"LDXI16 RP2,[RP0+{i}]",$"STXI16 [RP1+{i}],RP2");
    }
    private void WideSnapshot(int size)
    {
        FrameAddress(Temp(size),"RP1");WideCopy(size);Emit("MOV16 RP0,RP1");
    }
    private void WideLiteral(Expr e)
    {
        int slot=Temp(e.Type.Size);
        FrameAddress(slot);
        ulong previous=ulong.MaxValue;
        for(int i=0;i<e.Type.Size;i+=2)
        {
            ulong word=e.Bits>>(i*8)&65535;
            if(!advanced||word!=previous)Emit($"LDI16 RP1,0x{word:X4}");
            else optimizations++;
            Emit($"STXI16 [RP0+{i}],RP1");previous=word;
        }
    }
    private void ConvertValue(CType from,CType to)
    {
        if(from.Floating||to.Floating){FloatConvert(from,to);return;}
        if(!from.Wide&&!to.Wide){ConvertTo(to);return;}
        if(to.Kind=="void")return;
        if(from.Wide&&!to.Wide)
        {
            if(to.Kind=="bool")WideTruth(from.Size,true);
            else {Emit("LDX16 RP0,[RP0]");ConvertTo(to);}
            return;
        }
        if(from.Wide&&to.Wide)
        {
            if(to.Size<=from.Size)return; // private snapshot, low words suffice
            FrameAddress(Temp(to.Size),"RP1");
            WideCopy(from.Size);
            Emit("LDI16 RP2,0");
            if(!from.Unsigned)
                Emit($"LDXI16 RP0,[RP0+{from.Size-2}]","TEST R1,R1","BPL +4","LDI16 RP2,65535");
            for(int i=from.Size;i<to.Size;i+=2)Emit($"STXI16 [RP1+{i}],RP2");
            Emit("MOV16 RP0,RP1");return;
        }
        // Narrow values already have normalized upper byte (signed char sign
        // extended, unsigned char zero extended, bool normalized).
        Emit("MOV16 RP2,RP0");
        FrameAddress(Temp(to.Size));
        Emit("STX16 [RP0],RP2","LDI16 RP1,0");
        if(!from.Unsigned&&from.Kind is not ("byte" or "bool"))
            Emit("TEST R5,R5","BPL +4","LDI16 RP1,65535");
        for(int i=2;i<to.Size;i+=2)Emit($"STXI16 [RP0+{i}],RP1");
    }
    private void WideTruth(int size,bool nonzero)
    {
        Emit("LDI R4,0");
        for(int i=0;i<size;i+=2)Emit($"LDXI16 RP1,[RP0+{i}]","OR R4,R2","OR R4,R3");
        Emit("TEST R4,R4","LDI16 RP0,0",nonzero?"BEQ +2":"BNE +2","INC16 RP0");
    }
    private void TruthValue(CType type,bool nonzero)
    {
        if(type.Floating)FloatTruth(type.Size,nonzero);
        else if(type.Wide)WideTruth(type.Size,nonzero);
        else Truth(nonzero);
    }
    private void WideInvert(int size,bool negate)
    {
        for(int i=0;i<size;i+=2)Emit($"LDXI16 RP1,[RP0+{i}]","NOT R2","NOT R3",$"STXI16 [RP0+{i}],RP1");
        if(!negate)return;
        // LDI, indexed memory transfers do not change carry.
        Emit("LDI16 RP2,1");
        for(int i=0;i<size;i+=2)
        {
            if(i==2)Emit("LDI16 RP2,0");
            Emit($"LDXI16 RP1,[RP0+{i}]",i==0?"ADD16 RP1,RP2":"ADC16 RP1,RP2",$"STXI16 [RP0+{i}],RP1");
        }
    }
    private void WideShift(string op,CType type)
    {
        string again=Label(),end=Label();
        Emit($"ANDI R2,{type.Size*8-1}",$"BEQ {end}");
        Mark(again);
        for(int j=0;j<type.Size;j++)
        {
            int i=op=="<<"?j:type.Size-1-j;
            string ins=j==0?(op=="<<"?"SHL":type.Unsigned?"SHR":"SAR"):(op=="<<"?"RCL":"RCR");
            Emit($"LDXI R4,[RP0+{i}]",$"{ins} R4",$"STXI [RP0+{i}],R4");
        }
        Emit("DEC R2",$"BNE {again}");Mark(end);
    }
    private void WideCompare(string op,CType type)
    {
        string less=Label(),greater=Label(),equal=Label(),end=Label();
        Emit("PUSH16 RP3");
        for(int i=type.Size-2;i>=0;i-=2)
        {
            Emit($"LDXI16 RP2,[RP0+{i}]",$"LDXI16 RP3,[RP1+{i}]","CMP16 RP2,RP3",
                $"{(i==type.Size-2&&!type.Unsigned?"BLT":"BLO")} {less}",$"BNE {greater}");
        }
        Emit($"JR {equal}");
        Mark(less);Emit($"LDI16 RP0,{(op is "<" or "<=" or "!="?1:0)}",$"JR {end}");
        Mark(greater);Emit($"LDI16 RP0,{(op is ">" or ">=" or "!="?1:0)}",$"JR {end}");
        Mark(equal);Emit($"LDI16 RP0,{(op is "==" or "<=" or ">="?1:0)}");
        Mark(end);Emit("POP16 RP3");
    }
    private static CType BinaryType(string op,CType lhs,CType rhs)
    {
        if(op is "==" or "!=" or "<" or "<=" or ">" or ">=" or "&&" or "||")return CType.I;
        if(lhs.Pointer)return rhs.Pointer?CType.I:lhs;
        if(op is "<<" or ">>")return lhs.Promote;
        return CType.Common(lhs,rhs);
    }
    private void WideBinary(string op,CType lhs,Expr rhs)
    {
        CType type=op is "<<" or ">>"?lhs.Promote:CType.Common(lhs,rhs.Type);
        ConvertValue(lhs,type);
        if(advanced&&AdvancedWideBinary(op,type,rhs)){optimizations++;return;}
        Emit("PUSH16 RP0");
        Value(rhs);ConvertValue(rhs.Type,op is "<<" or ">>"?CType.U:type);
        Emit("MOV16 RP1,RP0","POP16 RP0");
        if(op is "<<" or ">>"){WideShift(op,type);return;}
        if(op is "==" or "!=" or "<" or "<=" or ">" or ">="){WideCompare(op,type);return;}
        if(op is "*" or "/" or "%")
        {
            string name=op=="*"?"__ahn8_wmul":"__ahn8_wdiv";
            wideImports.Add(name);
            // Helper receives destination and source pointers plus width.
            Emit("PUSH16 RP0","PUSH16 RP0","PUSH16 RP1",$"LDI16 RP0,{type.Size}","PUSH16 RP0");
            if(op!="*")
            {
                divide=true; // existing named division-by-zero trap
                Emit($"LDI16 RP0,{(type.Unsigned?0:1)+(op=="%"?2:0)}","PUSH16 RP0");
            }
            Emit($"CALL {Parser.ExternalSymbol(name)}",$"ADJSP +{(op=="*"?6:8)}");
            if(op!="*")Emit("OR R0,R1","BEQ +3","JMP __div_zero");
            Emit("POP16 RP0");return;
        }
        Emit("PUSH16 RP3");
        for(int i=0;i<type.Size;i+=2)
        {
            Emit($"LDXI16 RP2,[RP0+{i}]",$"LDXI16 RP3,[RP1+{i}]");
            if(op is "&" or "|" or "^")
            {
                string ins=op=="&"?"AND":op=="|"?"OR":"XOR";
                Emit($"{ins} R4,R6",$"{ins} R5,R7");
            }
            else Emit($"{(op=="+"?(i==0?"ADD16":"ADC16"):(i==0?"SUB16":"SBC16"))} RP2,RP3");
            Emit($"STXI16 [RP0+{i}],RP2");
        }
        Emit("POP16 RP3");
    }
    private void WideUpdate(Expr e)
    {
        Address(e.Left);Emit("PUSH16 RP0");LoadAt(e.Type);
        int old=-1;
        if(e.Op=="post")
        {
            old=Temp(e.Type.Size);FrameAddress(old,"RP1");WideCopy(e.Type.Size);
        }
        var literal=Expr.NumBits(e.At,e.Type.Floating?FloatingConstants.Encode(e.Type,1):1,e.Type);
        if(e.Type.Floating)FloatBinary(e.At.Text=="++"?"+":"-",e.Type,literal);
        else WideBinary(e.At.Text=="++"?"+":"-",e.Type,literal);
        StoreIndirect(e.Type);
        if(old>=0)FrameAddress(old);
    }
    private static int ArgumentBytes(Function f)=>f.Parameters.Sum(p=>Math.Max(2,p.Type.Size));
    private void CallValue(Expr e)
    {
        var f=e.Fn!;int resultSlot=-1,bytes=ArgumentBytes(f);
        if(f.Result.Wide)
        {
            resultSlot=Temp(f.Result.Size);FrameAddress(resultSlot);Emit("PUSH16 RP0");bytes+=2;
        }
        for(int i=0;i<e.Args!.Count;i++)
        {
            var a=e.Args[i];var target=f.Parameters[i].Type;
            Value(a);ConvertValue(a.Type,target);
            if(target.Wide)
            {
                for(int at=0;at<target.Size;at+=2)
                    Emit($"LDXI16 RP1,[RP0+{at}]","PUSH16 RP1");
            }
            else Emit("PUSH16 RP0");
        }
        Emit($"CALL {f.Label}");
        if(bytes>0)Emit($"ADJSP +{bytes}");
        if(resultSlot>=0)FrameAddress(resultSlot);
    }
}
