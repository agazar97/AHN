namespace Ahn8.Compiler;

internal sealed partial class Generator
{
    private void ConvertTo(CType type)
    {
        switch (type.Kind)
        {
            case "bool": Truth(true); break;
            case "byte": Emit("LDI R1,0"); break;
            case "sbyte": Emit("LDI R1,0","TEST R0,R0","BPL +3","LDI R1,255"); break;
        }
    }
    private void Truth(bool nonzero)
    {
        Emit("OR R0,R1","LDI16 RP0,0",nonzero ? "BEQ +2" : "BNE +2","INC16 RP0");
    }
    private void Address(Variable v)
    {
        if (v.Label != null) Emit($"LDI16 RP0,{v.Label}");
        else if (v.Offset == 0) Emit("MOV16 RP0,RP3");
        else Emit($"LDI16 RP0,{v.Offset}","ADD16 RP0,RP3");
    }
    private void Address(Expr e)
    {
        if (e.Op == "var") Address(e.Var!);
        else if(e.Op is "member" or "arraymember")
        {
            Address(e.Left);
            if(e.Value!=0)Emit($"LDI16 RP1,{e.Value}","ADD16 RP0,RP1");
        }
        else Value(e.Left);
    }
    private void LoadAt(CType t)
    {
        if(t.Wide){WideSnapshot(t.Size);return;}
        Emit(t.Size == 1 ? "LDX R0,[RP0]" : "LDX16 RP0,[RP0]");
        // A byte load leaves R1 holding the original high address.
        if (t.Kind == "bool") Emit("LDI R1,0");
        ConvertTo(t);
    }
    private void Load(Variable v)
    {
        if (v.Array || v.Type.Aggregate) { Address(v); return; }
        if(v.Type.Wide)
        {
            if(advanced&&!small&&wideTop+v.Type.Size<=128&&(v.Label!=null||v.Offset+v.Type.Size<=128))
            {
                int slot=Temp(v.Type.Size);
                for(int at=0;at<v.Type.Size;at+=2)
                {
                    if(v.Label!=null)Emit($"LD16 RP2,[{v.Label}+{at}]");
                    else Emit($"LDXI16 RP2,[RP3+{v.Offset+at}]");
                    Emit($"STXI16 [RP3+{slot+at}],RP2");
                }
                FrameAddress(slot);optimizations++;return;
            }
            Address(v);LoadAt(v.Type);return;
        }
        string width = v.Type.Size == 1 ? " R0" : "16 RP0";
        if (v.Label != null) Emit($"LD{width},[{v.Label}]");
        else if (v.Offset <= 127) Emit($"LDXI{width},[RP3+{v.Offset}]");
        else { Address(v); LoadAt(v.Type); return; }
        if (v.Type.Kind == "bool") Emit("LDI R1,0");
        ConvertTo(v.Type);
    }
    private void Store(Variable v,int offset=0)
    {
        if(v.Type.Wide)
        {
            if(v.Label!=null)Emit($"LDI16 RP1,{v.Label}+{offset}");
            else FrameAddress(v.Offset+offset,"RP1");
            WideCopy(v.Type.Size);return;
        }
        string suffix = v.Type.Size == 1 ? "" : "16", reg = v.Type.Size == 1 ? "R0" : "RP0";
        int pos = v.Offset+offset;
        if (v.Label != null) Emit($"ST{suffix} [{v.Label}+{offset}],{reg}");
        else if (pos <= 127) Emit($"STXI{suffix} [RP3+{pos}],{reg}");
        else Emit($"LDI16 RP1,{pos}","ADD16 RP1,RP3",$"STX{suffix} [RP1],{reg}");
    }
    private void StoreIndirect(CType type)
    {
        if(type.Wide){Emit("POP16 RP1");WideCopy(type.Size);}
        else Emit("POP16 RP1",type.Size == 1 ? "STX [RP1],R0" : "STX16 [RP1],RP0");
    }
    // Source address is RP0, destination is the saved stack word.
    // Copy an exact number of bytes, leave destination address in RP0.
    private void CopyAggregate(int size)
    {
        Emit("MOV16 RP1,RP0","POP16 RP0","PUSH16 RP0","PUSH16 RP3",$"LDI16 RP2,{size}");
        string again=Label();
        Mark(again);
        Emit("LDX R6,[RP1]","STX [RP0],R6","INC16 RP0","INC16 RP1","DEC16 RP2",$"BNE {again}","POP16 RP3","POP16 RP0");
    }
    private void Assign(Expr e)
    {
        var lhs = e.Left;
        if(lhs.Type.Record!=null)
        {
            Address(lhs);Emit("PUSH16 RP0");
            Value(e.Right); // aggregate values carry the source address
            CopyAggregate(lhs.Type.Size);
            return;
        }
        bool direct = lhs.Op == "var";
        if (!direct)
        {
            Address(lhs);
            Emit("PUSH16 RP0");
        }
        CType actual=e.Right.Type;
        if (e.At.Text == "=") Value(e.Right);
        else
        {
            if (direct) Load(lhs.Var!);
            else LoadAt(lhs.Type);
            Binary(e.At.Text[..^1],lhs.Type,e.Right);
            actual=BinaryType(e.At.Text[..^1],lhs.Type,e.Right.Type);
        }
        ConvertValue(actual,lhs.Type);
        if (direct) Store(lhs.Var!);
        else StoreIndirect(lhs.Type);
    }

    private void Update(Expr e)
    {
        if(e.Type.Wide){WideUpdate(e);return;}
        bool direct = e.Left.Op == "var";
        if (direct) Load(e.Left.Var!);
        else
        {
            Address(e.Left);
            Emit("PUSH16 RP0");
            LoadAt(e.Type);
        }
        if (e.Op == "post") Emit("MOV16 RP2,RP0");
        string op = e.At.Text == "++" ? "INC16 RP0" : "DEC16 RP0";
        Emit(op);
        if (e.Type.Element?.Size == 2) Emit(op);
        else if(e.Type.Element is {Size:>2} elem)
            Emit($"LDI16 RP1,{elem.Size-1}",e.At.Text=="++"?"ADD16 RP0,RP1":"SUB16 RP0,RP1");
        ConvertTo(e.Type);
        if (direct) Store(e.Left.Var!);
        else StoreIndirect(e.Type);
        if (e.Op == "post") Emit("MOV16 RP0,RP2");
    }

    private void Value(Expr e)
    {
        int previous = line;
        line = e.At.Line;
        switch (e.Op)
        {
            case "number": if(e.Type.Wide)WideLiteral(e);else Emit($"LDI16 RP0,0x{e.Value:X4}"); break;
            case "string": Emit($"LDI16 RP0,{e.Label}"); break;
            case "var": Load(e.Var!); break;
            case "address": Address(e.Left); break;
            case "deref": Value(e.Left); if(!e.Type.Aggregate)LoadAt(e.Type); break;
            case "member": Address(e); if(!e.Type.Aggregate)LoadAt(e.Type); break;
            case "arraymember": case "arrayderef": Address(e); break;
            case "cast": Value(e.Left); ConvertValue(e.Left.Type,e.Type); break;
            case "assign": Assign(e); break;
            case "pre": case "post": Update(e); break;
            case ",":
                Value(e.Left);
                Value(e.Right);
                break;
            case "call": CallValue(e);break;
            case "unary":
                Value(e.Left);
                if (e.At.Text == "!") TruthValue(e.Left.Type,false);
                else if(e.Type.Floating){if(e.At.Text=="-")FloatNegate(e.Type.Size);}
                else if(e.Type.Wide){if(e.At.Text is "-" or "~")WideInvert(e.Type.Size,e.At.Text=="-");}
                else if (e.At.Text == "-") Emit("NOT R0","NOT R1","INC16 RP0");
                else if (e.At.Text == "~") Emit("NOT R0","NOT R1");
                break;
            case "?":
            {
                string other = Label(), end = Label();
                JumpIf(e.Left,false,other);
                Value(e.Right);
                if(e.Right.Type.Wide||e.Type.Wide)ConvertValue(e.Right.Type,e.Type);
                Emit($"JMP {end}");
                Mark(other);
                Value(e.C!);
                if(e.C!.Type.Wide||e.Type.Wide)ConvertValue(e.C.Type,e.Type);
                Mark(end);
                break;
            }
            case "||": case "&&":
            {
                bool or = e.Op == "||";
                string skip = Label(), finish = Label();
                JumpIf(e.Left,or,skip);
                Value(e.Right);
                TruthValue(e.Right.Type,true);
                Emit($"JMP {finish}");
                Mark(skip);
                Emit($"LDI16 RP0,{(or?1:0)}");
                Mark(finish);
                break;
            }
            default:
                Value(e.Left);
                Binary(e.Op,e.Left.Type,e.Right);
                break;
        }
        line = previous;
    }
    private void Binary(string op,CType lhs,Expr rhs)
    {
        if(lhs.Floating||rhs.Type.Floating){FloatBinary(op,lhs,rhs);return;}
        if(lhs.Wide||rhs.Type.Wide)
        {
            if(lhs.Pointer||rhs.Type.Pointer)
            {
                if(lhs.Wide){ConvertValue(lhs,CType.U);lhs=CType.U;}
                if(rhs.Type.Wide)rhs=new(rhs.At,"cast",CType.U,rhs);
            }
            else if(!lhs.Wide&&op is "<<" or ">>")rhs=new(rhs.At,"cast",CType.U,rhs);
            else {WideBinary(op,lhs,rhs);return;}
        }
        bool uns = lhs.Unsigned || rhs.Type.Unsigned;
        if(optimize&&OptimizeBinary(op,lhs,rhs))return;
        if (rhs.Literal) Emit($"LDI16 RP1,0x{rhs.Value:X4}");
        else if(optimize&&LoadRightDirect(rhs)) { }
        else
        {
            Emit("PUSH16 RP0");
            Value(rhs);
            Emit("MOV16 RP1,RP0","POP16 RP0");
        }
        if(lhs.Pointer&&!rhs.Type.Pointer&&op is "+" or "-")
        {
            int scale=lhs.Element!.Size;
            if(scale==2)Emit("ADD16 RP1,RP1");
            else if(advanced&&scale>2&&PowerOfTwo((ulong)scale))
            {
                for(int i=scale;i>1;i>>=1)Emit("ADD16 RP1,RP1");
                optimizations++;
            }
            else if(scale>2)
            {
                multiply=true;
                Emit("PUSH16 RP0","MOV16 RP0,RP1",$"LDI16 RP1,{scale}","CALL __mul","MOV16 RP1,RP0","POP16 RP0");
            }
        }
        switch (op)
        {
            case "+": Emit("ADD16 RP0,RP1"); break;
            case "-":
                Emit("SUB16 RP0,RP1");
                if (lhs.Element?.Size == 2 && rhs.Type.Pointer) Emit("SAR R1","RCR R0");
                else if(lhs.Element is {Size:>2} elem&&rhs.Type.Pointer)
                {
                    divide=true;
                    Emit($"LDI16 RP1,{elem.Size}","CALL __sdiv");
                }
                break;
            case "*":
                multiply = true;
                Emit("CALL __mul");
                break;
            case "/": case "%":
                divide = true;
                Emit(uns ? "CALL __udiv" : "CALL __sdiv");
                if (op == "%") Emit("MOV16 RP0,RP2");
                break;
            case "&": case "|": case "^":
                string bit = op == "&" ? "AND" : op == "|" ? "OR" : "XOR";
                Emit($"{bit} R0,R2",$"{bit} R1,R3");
                break;
            case "<<": case ">>":
                string again = Label(), end = Label();
                Emit("ANDI R2,15",$"BEQ {end}");
                Mark(again);
                if (op == "<<") Emit("SHL R0","RCL R1");
                else Emit(lhs.Unsigned ? "SHR R1" : "SAR R1","RCR R0");
                Emit("DEC R2",$"BNE {again}");
                Mark(end);
                break;
            default:
                string branch = op switch
                {
                    "=="=>"BEQ", "!="=>"BNE", "<"=>uns?"BLO":"BLT", "<="=>uns?"BLS":"BLE",
                    ">"=>uns?"BHI":"BGT", ">="=>uns?"BHS":"BGE",
                    _=>throw rhs.At.Error("Unsupported binary operation.")
                };
                Emit("CMP16 RP0,RP1","LDI16 RP0,1",$"{branch} +4","LDI16 RP0,0");
                break;
        }
    }
}
