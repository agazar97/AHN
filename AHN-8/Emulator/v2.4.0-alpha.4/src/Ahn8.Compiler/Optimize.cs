namespace Ahn8.Compiler;

internal sealed partial class Generator
{
    // O1 never removes an object access, never reorders side effects, and
    // preserves the ABI and the value width. Only change local code selection.
    private bool LoadRightDirect(Expr rhs)
    {
        if(rhs.Op!="var"||rhs.Var is not {} v||v.Array||v.Type.Aggregate||
           v.Type.Wide||v.Type.Kind=="bool"||v.Label==null&&v.Offset>127)return false;
        int previous=line;line=rhs.At.Line;
        string address=v.Label==null?$"[RP3+{v.Offset}]":$"[{v.Label}]";
        string op=v.Label==null?"LDXI":"LD";
        if(v.Type.Size==2)Emit($"{op}16 RP1,{address}");
        else
        {
            Emit($"{op} R2,{address}","LDI R3,0");
            if(v.Type.Kind=="sbyte")Emit("TEST R2,R2","BPL +3","LDI R3,255");
        }
        line=previous;optimizations++;return true;
    }

    private bool CompareJump(Expr condition,bool when,string label)
    {
        if(condition.A?.Type.Wide==true||condition.B?.Type.Wide==true)return false;
        if(condition.Op is not ("==" or "!=" or "<" or "<=" or ">" or ">="))return false;
        int previous=line;
        line=condition.At.Line;
        var lhs=condition.Left;var rhs=condition.Right;
        Value(lhs);
        if(advanced&&rhs.Literal&&rhs.Value==0&&condition.Op is "==" or "!=")
        {
            bool zero=when==(condition.Op=="==");
            Emit("OR R0,R1",zero?"BNE +3":"BEQ +3",$"JMP {label}");
            line=previous;optimizations++;return true;
        }
        if(rhs.Literal)Emit($"LDI16 RP1,0x{rhs.Value:X4}");
        else if(!LoadRightDirect(rhs))
        {
            Emit("PUSH16 RP0");Value(rhs);Emit("MOV16 RP1,RP0","POP16 RP0");
        }
        bool uns=lhs.Type.Unsigned||rhs.Type.Unsigned;
        // Branch on the opposite predicate to skip the fixed three-byte JMP.
        string op=when?condition.Op switch {"=="=>"!=", "!="=>"==", "<"=>">=", "<="=>">", ">"=>"<=", _=>"<"}:condition.Op;
        string branch=op switch {
            "=="=>"BEQ","!="=>"BNE","<"=>uns?"BLO":"BLT","<="=>uns?"BLS":"BLE",
            ">"=>uns?"BHI":"BGT",_=>uns?"BHS":"BGE"};
        Emit("CMP16 RP0,RP1",$"{branch} +3",$"JMP {label}");
        line=previous;optimizations++;return true;
    }

    private bool OptimizeBinary(string op,CType lhs,Expr rhs)
    {
        if(!rhs.Literal||rhs.Type.Pointer)return false;
        int n=rhs.Value;
        if(lhs.Pointer)
        {
            if(op is not ("+" or "-"))return false;
            n=unchecked((ushort)(n*lhs.Element!.Size));
        }
        bool uns=lhs.Unsigned||rhs.Type.Unsigned;
        if((op is "+" or "-") && (n<=2||n>=65534))
        {
            int delta=unchecked((short)n)*(op=="+"?1:-1);
            for(int i=0;i<Math.Abs(delta);i++)Emit(delta>0?"INC16 RP0":"DEC16 RP0");
        }
        else if(lhs.Pointer&&(op is "+" or "-"))
        {
            Emit($"LDI16 RP1,0x{n:X4}",op=="+"?"ADD16 RP0,RP1":"SUB16 RP0,RP1");
        }
        else if(advanced&&!lhs.Pointer&&AdvancedBinary(op,lhs,n,uns)) { }
        else if(op=="*"&&(n is 0 or 1 or 2 or 4 or 8))
        {
            if(n==0)Emit("LDI16 RP0,0");
            else for(int i=n;i>1;i>>=1)Emit("ADD16 RP0,RP0");
        }
        else if((op is "<<" or ">>") && (n&15)<=3)
        {
            for(int i=0;i<(n&15);i++)
                if(op=="<<")Emit("SHL R0","RCL R1");
                else Emit(lhs.Unsigned?"SHR R1":"SAR R1","RCR R0");
        }
        else if(uns&&(op is "/" or "%") && (n is 1 or 2 or 4 or 8))
        {
            if(op=="%")Emit($"ANDI R0,{n-1}","LDI R1,0");
            else for(int i=n;i>1;i>>=1)Emit("SHR R1","RCR R0");
        }
        else return false;
        optimizations++;return true;
    }
}
