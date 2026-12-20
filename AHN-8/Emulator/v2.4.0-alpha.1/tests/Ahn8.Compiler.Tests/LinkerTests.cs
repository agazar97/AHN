using Ahn8;
using Ahn8.Assembly;
using Ahn8.Compiler;

internal static class LinkerTests
{
    static void Check(bool value,string label) { if(!value)throw new Exception("Linker: "+label); }
    static ObjectFile A(string file,string src)=>ObjectFile.Deserialize(Assembler.AssembleObject(src,file).Serialize());
    static ObjectFile C(string file,string src)=>ObjectFile.Deserialize(CCompiler.CompileObject(src,file).Serialize());
    static (CpuState State, FlatRam Ram) Execute(LinkedImage link)
    {
        FlatRam ram=new();
        ram.Load(link.Program.Image);
        Cpu cpu=new(ram);cpu.Reset();
        for(int i=0;i<500_000&&cpu.State.Mode==CpuMode.Run;i++)cpu.Step();
        Check(cpu.State.Mode==CpuMode.Halt,"program did not halt");
        return(cpu.State,ram);
    }
    static void Reject(Action test,string text)
    {
        try {test();throw new Exception("Accepted invalid link: "+text);}
        catch(Exception ex) when(ex is AssemblyError or LinkError or CompileError or ProjectError) { }
    }
    public static void Run()
    {
        var main=A("main.asm","""
            .global start
            .extern square, result, VALUE
            .equ TWO, 2
            .text
            start:
                LDI16 RP0,VALUE+TWO
                CALL square
                ST16 [result],RP0
                HALT
            ptr: .word square+1,result,TWO
            .byte VALUE
            """);
        var lib=A("math.asm","""
            .global square, result, VALUE
            .equ VALUE, 19
            .bss
            result:
                .space 2
            .text
            square:
                ADD16 RP0,RP0
                RET
            ptr: .word square
            """);
        foreach(var order in new[]{new[]{main,lib},new[]{lib,main}})
        {
            var link=ObjectLinker.Link(order);
            var (s,m)=Execute(link);
            int ptr=link.Modules.Single(x=>x.Object.Name=="main.asm").Symbols["ptr"];
            int f=link.Program.Symbols["square"], r=link.Program.Symbols["result"];
            Check(s.Pair(0)==42&&r==0x8000&&m.Read((ushort)r)==42,"absolute relocation and allocation");
            Check(m.Read((ushort)ptr)==unchecked((byte)(f+1))&&m.Read((ushort)(ptr+1))==(f+1)>>8,"word relocation addend");
            Check(Assembler.Assemble(link.AssemblyText).Image.SequenceEqual(link.Program.Image),"linked export reassembly");
            Check(lib.Text.SequenceEqual(ObjectFile.Deserialize(lib.Serialize()).Text),"object immutable");
        }
        var relative=A("relative.asm",".global start\n.extern next\nstart: JR next\n");
        var target=A("next.asm",".global next\nnext: HALT");
        foreach(var list in new[]{new[]{relative,target},new[]{target,relative}})
            Check(Execute(ObjectLinker.Link(list)).State.Retired==2,"positive/negative external PC relative");
        var same=A("same.asm",".global start\nstart: JR +1\n.byte 0xFF\nHALT\na: .word a-start");
        Check(Execute(ObjectLinker.Link([same])).State.Retired==2,"signed displacement and local difference");
        var code=A("bytes.asm",".global start\n.extern value\nstart: LDI R0,value\nHALT");
        var overflow=A("overflow.asm",".global value\n.equ value,256");
        Reject(()=>ObjectLinker.Link([code,overflow]),"byte overflow");
        var gap=A("gap.asm",".byte "+string.Join(",",Enumerable.Repeat("0",128)));
        Reject(()=>ObjectLinker.Link([relative,gap,target]),"branch out of range");
        Reject(()=>ObjectLinker.Link([relative]),"missing import");
        Reject(()=>ObjectLinker.Link([relative,target,A("dup.asm",".global next\nnext: HALT")]),"duplicate export");
        Reject(()=>A("bad.asm","JMP missing"),"undeclared external");
        Reject(()=>A("bad.asm",".org 0x1000\nHALT"),".org in object");
        Reject(()=>A("bad.asm",".bss\nNOP"),"code in bss");
        Reject(()=>A("bad.asm",".global missing\nHALT"),"undefined export");
        Reject(()=>A("bad.asm",".extern x\nx: HALT"),"import defined");
        Reject(()=>ObjectLinker.Link([A("b.asm",".bss\n.space 8192\n.text\n.global start\nstart: HALT"),A("c.asm",".bss\n.space 1")]),"BSS overflow");
        Reject(()=>ObjectFile.Deserialize("{}"),"bad object format");
        Reject(()=>ObjectLinker.Link([main with {Relocations=[new(-1,RelocationKind.Word,"VALUE",0,1)]},lib]),"invalid offset");
        Console.WriteLine("PASS  A8O round-trip, both placements, ABS8/16 and REL8, local labels, exports/imports, BSS, map and flat listing, malformed and overflowing objects");

        string mainC="""
            extern int total;
            int f(int);
            static int times(int x) { return x * 2; }
            int values[4];
            int main(void) {
                for (int i=0; i<4; i++) values[i]=f(times(i+1));
                return values[3]+total;
            }
            """;
        string libC="""
            int total=5;
            static int times(int x){ return x*3; }
            int f(int x) { total+=1; return times(x); }
            """;
        var mObj=C("main.c",mainC);var lObj=C("lib.c",libC);
        foreach(var order in new[]{new[]{mObj,lObj},new[]{lObj,mObj}})
        {
            var link=ObjectLinker.Link(order);
            var (state,ram)=Execute(link);
            Check(state.Pair(0)==33&&state.SP==0xE000&&state.Pair(3)==0xC000,"C external calls/globals and local static labels");
            var dbg=ProjectCompiler.DebugInfo(link);
            int data=dbg.Names["values"],total=dbg.Names["total"];
            Check(ram.Read((ushort)total)==9&&ram.Read((ushort)(data+6))==24,"C relocated BSS contents");
            Check(link.SourceMap.Values.Any(x=>x.File=="main.c")&&link.SourceMap.Values.Any(x=>x.File=="lib.c"),"file/line debug map");
            Check(dbg.Variables.Any(v=>v.Name=="x"&&v.Function=="times"),"relocated locals");
        }
        var mixed=ObjectLinker.Link([C("mixed.c","int addone(int); int main(void){return addone(41);}"),
            A("add.asm",".global c_6164646F6E65\nc_6164646F6E65:\n LDS16 RP0,[SP+2]\n INC16 RP0\n RET")]);
        Check(Execute(mixed).State.Pair(0)==42,"mixed C/assembly ABI");
        Reject(()=>ObjectLinker.Link([mObj,C("bad.c","int total; unsigned f(unsigned n){return n;}")]),"C mismatched function signature");
        Reject(()=>ObjectLinker.Link([mObj,C("bad.c","unsigned total; int f(int n){return n;}")]),"C mismatched data type");
        Reject(()=>ObjectLinker.Link([lObj]),"C no main");
        Reject(()=>ObjectLinker.Link([mObj,C("other.c","int main(){return 0;}"),lObj]),"duplicate main");
        Reject(()=>ObjectLinker.Link([mObj]),"unresolved C imports");
        var trap=ObjectLinker.Link([C("trap.c","int main(){int z=0;return 5/z;}")]);
        Check(trap.Faults.ContainsKey(Execute(trap).State.PC),"relocated runtime trap");
        var project=new SourceProject([new("main.c",mainC),new("lib.c",libC)]);
        Check(Execute(ProjectCompiler.Build(SourceProject.Deserialize(project.Serialize()))).State.Pair(0)==33,"project round-trip");
        var mazePath=Path.Combine(AppContext.BaseDirectory,"examples","maze.c");
        var maze=ObjectLinker.Link([C("maze.c",File.ReadAllText(mazePath))]);
        Check(Execute(maze).State.Pair(0)==32,"C maze in relocatable mode");
        Console.WriteLine("PASS  independently compiled C objects, module order, extern data and calls, static symbols, type-contract mismatch, project persistence, mixed C/ASM ABI, debug mapping, relocated traps and maze");
    }
}

