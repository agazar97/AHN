using System.Numerics;

namespace Ahn8.Compiler;

internal sealed partial class Generator
{
    // Generated instruction positions come from the assembler, never guessed.
    // Keep source line indexes stable by replacing deleted instructions with comments.
    private sealed record BranchRow(int Line,int Address,int Size);
    private static readonly Dictionary<string,string> InverseBranch=new()
    {
        ["BEQ"]="BNE",["BNE"]="BEQ",["BLO"]="BHS",["BHS"]="BLO",
        ["BLS"]="BHI",["BHI"]="BLS",["BLT"]="BGE",["BGE"]="BLT",
        ["BLE"]="BGT",["BGT"]="BLE",["BPL"]="BMI",["BMI"]="BPL",
        ["BCC"]="BCS",["BCS"]="BCC"
    };
    private bool RelaxBranches(BranchRow[] rows,IReadOnlyDictionary<string,int> symbols)
    {
        bool changed=false;
        for(int i=0;i<rows.Length;i++)
        {
            var j=rows[i];
            string text=lines[j.Line-1].Trim();
            if(j.Size!=3||!text.StartsWith("JMP ",StringComparison.Ordinal)||
                !symbols.TryGetValue(text[4..],out int target))continue;
            // A numeric skip may guard the JMP. Only collapse the whole pair,
            // and never shorten the JMP alone when the skip is still present.
            if(i>0)
            {
                var b=rows[i-1];string prior=lines[b.Line-1].Trim();
                int sep=prior.IndexOf(' ');
                if(sep>0&&prior[(sep+1)..].StartsWith("+",StringComparison.Ordinal)&&InverseBranch.TryGetValue(prior[..sep],out var inv))
                {
                    if(prior[(sep+1)..]=="+3"&&b.Size==2&&b.Address+b.Size==j.Address&&
                        Enumerable.Range(b.Line,j.Line-b.Line-1).All(k=>string.IsNullOrWhiteSpace(lines[k])||lines[k].TrimStart().StartsWith(';'))&&
                        !symbols.Values.Contains(j.Address)&&target-(b.Address+2) is >=-128 and <=127)
                    {
                        lines[b.Line-1]="    "+inv+" "+text[4..];
                        lines[j.Line-1]="; relaxed conditional jump";
                        optimizations++;changed=true;
                    }
                    continue;
                }
            }
            // Conservative range on the original longer layout. All changes
            // only shrink distances within the single generated text section.
            if(target-(j.Address+2) is >=-128 and <=127)
            {
                lines[j.Line-1]="    JR "+text[4..];
                optimizations++;changed=true;
            }
        }
        return changed;
    }

    private static bool PowerOfTwo(ulong n)=>n!=0&&(n&(n-1))==0;
    private void NarrowShiftConstant(string op,CType lhs,int count)
    {
        count&=15;
        if(count>=8)
        {
            if(op=="<<")Emit("MOV R1,R0","LDI R0,0");
            else
            {
                Emit("MOV R0,R1","LDI R1,0");
                if(!lhs.Unsigned)Emit("TEST R0,R0","BPL +3","LDI R1,255");
            }
            count-=8;
        }
        // Os and O2 use a compact counted loop for longer residual shifts.
        if(count> (fast?7:3))
        {
            string again=Label();
            Emit($"LDI R2,{count}");Mark(again);
            if(op=="<<")Emit("SHL R0","RCL R1");
            else Emit(lhs.Unsigned?"SHR R1":"SAR R1","RCR R0");
            Emit("DEC R2",$"BNE {again}");
        }
        else for(int i=0;i<count;i++)
        {
            if(op=="<<")Emit("SHL R0","RCL R1");
            else Emit(lhs.Unsigned?"SHR R1":"SAR R1","RCR R0");
        }
    }

    private bool AdvancedBinary(string op,CType lhs,int n,bool uns)
    {
        if(op is "&" or "|" or "^")
        {
            for(int i=0;i<2;i++)
            {
                int value=(n>>(8*i))&255;
                string reg=$"R{i}";
                if(op=="&"&&value==255||op is "|" or "^"&&value==0)continue;
                if(op=="&"&&value==0||op=="|"&&value==255)Emit($"LDI {reg},{value}");
                else if(op=="^"&&value==255)Emit($"NOT {reg}");
                else Emit($"{(op=="&"?"ANDI":op=="|"?"ORI":"XORI")} {reg},{value}");
            }
        }
        else if(op is "<<" or ">>")NarrowShiftConstant(op,lhs,n);
        else if(op=="*"&&PowerOfTwo((ulong)n))NarrowShiftConstant("<<",lhs,BitOperations.TrailingZeroCount((uint)n));
        else if(fast&&op=="*"&&n is 3 or 5 or 7 or 9 or 15 or 17)
        {
            // 2^k +/- 1, evaluated once.
            int k=n is 7 or 15?BitOperations.Log2((uint)(n+1)):BitOperations.Log2((uint)(n-1));
            if(n==3)k=1;
            Emit("MOV16 RP1,RP0");
            for(int i=0;i<k;i++)Emit("ADD16 RP0,RP0");
            Emit(n is 7 or 15?"SUB16 RP0,RP1":"ADD16 RP0,RP1");
        }
        else if(uns&&op is "/" or "%"&&PowerOfTwo((ulong)n))
        {
            if(op=="/")NarrowShiftConstant(">>",CType.U,BitOperations.TrailingZeroCount((uint)n));
            else AdvancedBinary("&",lhs,n-1,true);
        }
        else if(!uns&&op=="/"&&n is >0 and <=256&&PowerOfTwo((ulong)n))
        {
            // Signed division truncates toward zero: bias a negative dividend.
            string positive=Label();
            if(n>1)
            {
                Emit("TEST R1,R1",$"BPL {positive}",$"LDI16 RP1,{n-1}","ADD16 RP0,RP1");
                Mark(positive);NarrowShiftConstant(">>",CType.I,BitOperations.TrailingZeroCount((uint)n));
            }
        }
        else return false;
        return true;
    }

    // Shift a private wide snapshot. Move whole bytes first (overlap-safe);
    // then perform only the remaining 0..7 carry-propagating bit shifts.
    private void WideShiftConstant(string op,CType type,int count)
    {
        count&=type.Size*8-1;
        int whole=count/8,rest=count%8;
        if(whole>0)
        {
            Emit("LDI R5,0");
            if(op==">>"&&!type.Unsigned)
                Emit($"LDXI R4,[RP0+{type.Size-1}]","TEST R4,R4","BPL +3","LDI R5,255");
            for(int j=0;j<type.Size;j++)
            {
                int i=op=="<<"?type.Size-1-j:j;
                int from=op=="<<"?i-whole:i+whole;
                if(from>=0&&from<type.Size)
                    Emit($"LDXI R4,[RP0+{from}]",$"STXI [RP0+{i}],R4");
                else Emit($"STXI [RP0+{i}],R5");
            }
        }
        if(rest==0)return;
        if(rest==1||fast&&rest<=3)
        {
            for(int n=0;n<rest;n++)
                for(int j=0;j<type.Size;j++)
                {
                    int i=op=="<<"?j:type.Size-1-j;
                    string ins=j==0?(op=="<<"?"SHL":type.Unsigned?"SHR":"SAR"):(op=="<<"?"RCL":"RCR");
                    Emit($"LDXI R4,[RP0+{i}]",$"{ins} R4",$"STXI [RP0+{i}],R4");
                }
        }
        else {Emit($"LDI R2,{rest}");WideShift(op,type);}
    }

    private void WideMask(string op,CType type,ulong bits)
    {
        for(int i=0;i<type.Size;i++)
        {
            int value=(int)((bits>>(i*8))&255);
            if(op=="&"&&value==255||op is "|" or "^"&&value==0)continue;
            if(op=="&"&&value==0||op=="|"&&value==255)
                Emit($"LDI R4,{value}",$"STXI [RP0+{i}],R4");
            else
            {
                Emit($"LDXI R4,[RP0+{i}]");
                Emit(op=="^"&&value==255?"NOT R4":$"{(op=="&"?"ANDI":op=="|"?"ORI":"XORI")} R4,{value}");
                Emit($"STXI [RP0+{i}],R4");
            }
        }
    }
    private bool AdvancedWideBinary(string op,CType type,Expr rhs)
    {
        if(!rhs.Literal||rhs.Type.Floating)return false;
        ulong n=type.ConvertFrom(rhs.Type,rhs.Bits);
        if(op is "<<" or ">>")WideShiftConstant(op,type,(int)(rhs.Bits&(ulong)(type.Size*8-1)));
        else if(op is "&" or "|" or "^")WideMask(op,type,n);
        else if(op=="*"&&PowerOfTwo(n))WideShiftConstant("<<",type,BitOperations.TrailingZeroCount(n));
        else if(op=="*"&&n==0)WideMask("&",type,0);
        else if(type.Unsigned&&op is "/" or "%"&&PowerOfTwo(n))
        {
            if(op=="/")WideShiftConstant(">>",type,BitOperations.TrailingZeroCount(n));
            else WideMask("&",type,n-1);
        }
        else if(op is "+" or "-")
        {
            if(n!=0)
            {
                // Both LDI and memory transfers preserve carry. No RHS frame allocation.
                int previous=-1;
                for(int i=0;i<type.Size;i+=2)
                {
                    int word=(int)((n>>(i*8))&65535);
                    if(word!=previous){Emit($"LDI16 RP2,{word}");previous=word;}
                    Emit($"LDXI16 RP1,[RP0+{i}]",op=="+"?(i==0?"ADD16 RP1,RP2":"ADC16 RP1,RP2"):(i==0?"SUB16 RP1,RP2":"SBC16 RP1,RP2"),$"STXI16 [RP0+{i}],RP1");
                }
            }
        }
        else return false;
        return true;
    }

    // Os shares the common fixed-width snapshot/store routine. CALL preserves
    // both address pairs; it clobbers RP2 just like the unrolled implementation.
    private readonly HashSet<int> sharedCopies=[];
    private void EmitSizeHelpers()
    {
        line=0;
        foreach(int size in sharedCopies.Order())
        {
            Mark($"__os_copy{size}");
            for(int i=0;i<size;i+=2)Emit($"LDXI16 RP2,[RP0+{i}]",$"STXI16 [RP1+{i}],RP2");
            Emit("RET");
        }
    }
}
