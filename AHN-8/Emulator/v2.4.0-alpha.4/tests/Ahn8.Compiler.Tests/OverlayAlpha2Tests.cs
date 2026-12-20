using Ahn8;
using Ahn8.Assembly;
using Ahn8.Compiler;

internal static class OverlayAlpha2Tests
{
    static void Check(bool ok,string detail){if(!ok)throw new Exception("Alpha.2: "+detail);}
    static void Reject(Action a){try{a();}catch(LinkError){return;}throw new Exception("Expected overlay rejection.");}
    internal static void Run()
    {
        var p=new SourceProject([
            new("main.c","""
                #include <ahn8_bank.h>
                uint16_t outer(uint16_t a,uint16_t b);
                uint16_t resident_add(uint16_t n){return n+3;}
                uint8_t value[4]={1,2,3,4};
                int main(void){
                    volatile uint16_t *result=(volatile uint16_t*)0x9FE0;
                    uint8_t readback[4];
                    if(ahn8_bank_select(24))return 1;
                    if(ahn8_bank_write(25,4092,value,4)||ahn8_bank_read(25,4092,readback,4))return 2;
                    if(readback[0]!=1||readback[3]!=4||ahn8_bank_current()!=24)return 3;
                    if(!ahn8_bank_fill(112,0,0,1)||!ahn8_bank_read(25,4095,readback,2))return 4;
                    *result=outer(7,11);
                    result[1]=ahn8_bank_current();
                    for(;;){}
                }
                """),
            new("ovl1_outer.c","""
                #include <ahn8.h>
                uint16_t inner(uint16_t n);
                uint16_t helper(uint16_t n);
                uint16_t outer(uint16_t a,uint16_t b){
                    if(ahn8_bank_current()!=112)return 0;
                    return inner(a)+helper(b);
                }
                """),
            new("ovl1_helper.c","uint16_t helper(uint16_t n){return n*2;}"),
            new("ovl2_inner.c","""
                #include <ahn8.h>
                uint16_t resident_add(uint16_t n);
                uint16_t inner(uint16_t n){
                    if(ahn8_bank_current()!=113)return 0;
                    return resident_add(n);
                }
                """)
        ]){BuildTarget=2,Optimization=3};
        Reject(()=>ProjectCompiler.Build(p,OptimizationLevel.O3,bootImage:true));
        var bss=p with {Sources=p.Sources.Append(new ProjectSource("ovl2_bad.c","int state=1; int get(void){return state;}")).ToArray()};
        Reject(()=>ProjectCompiler.Build(bss,OptimizationLevel.O3,appImage:true));
        var gap=p with {Sources=p.Sources.Select(f=>f.Name=="ovl2_inner.c"?f with{Name="ovl3_inner.c"}:f).ToArray()};
        Reject(()=>ProjectCompiler.Build(gap,OptimizationLevel.O3,appImage:true));
        foreach(var level in new[]{OptimizationLevel.O1,OptimizationLevel.O3,OptimizationLevel.Os})
        {
            var linked=ProjectCompiler.Build(p,level,appImage:true);
            Check(linked.OverlayBanks.Select(x=>x.Bank).SequenceEqual(new[]{112,113}),"bank layout");
            var app=ApplicationImage.Package(linked);ApplicationImage.Validate(app);
            Check(app.AsSpan(0,4).SequenceEqual("A8X2"u8),"container magic");
            var bad=app.ToArray();bad[^1]^=1;Reject(()=>ApplicationImage.Validate(bad));
            var examples=Path.Combine(AppContext.BaseDirectory,"examples");
            var launch=RuntimeLibrary.Link([CCompiler.CompileObject(File.ReadAllText(Path.Combine(examples,"auto-launch.c")),"auto-launch.c")],bootImage:true);
            var disk=Fat32BootDisk.Create(launch.Program.Image,[new("MYAPP.A8X",app)]);
            string tmp=Path.Combine(Path.GetTempPath(),"ahn8-ovl-"+Guid.NewGuid().ToString("N")+".img");
            try
            {
                File.WriteAllBytes(tmp,disk);
                using var c=new Computer();
                c.LoadRom(File.ReadAllBytes(Path.Combine(examples,"boot-rom.bin")));c.Storage.Mount(tmp,true);c.Step(new(Reset:true));
                for(int i=0;i<30_000_000&&c.Bus.Peek(0x9FE2)!=24;i++)
                    if(c.Step().Kind==StepKind.Fault)throw new Exception($"Overlay fault at {c.Cpu.State.PC:X4}");
                Check(c.Bus.Peek(0x9FE0)==32&&c.Bus.Peek(0x9FE1)==0&&c.Bus.Peek(0x9FE2)==24&&c.Bus.Bank==24,"nested overlay result or bank restoration "+level);
            }
            finally{File.Delete(tmp);}
        }
        var expanded=p with {Sources=p.Sources.Concat(Enumerable.Range(3,30).Select(n=>new ProjectSource($"ovl{n}_extra.c",$"uint16_t extra{n}(void){{return {n};}}"))).Select(f=>f.Name=="ovl2_inner.c"?f with {Text=f.Text.Replace("return resident_add(n);","return resident_add(n)+extra32()-32;").Replace("uint16_t resident_add(uint16_t n);","uint16_t resident_add(uint16_t n); uint16_t extra32(void);")}:f).ToArray()};
        var large=ProjectCompiler.Build(expanded,OptimizationLevel.Os,appImage:true);
        Check(large.OverlayBanks.Length==32&&large.OverlayBanks[^1].Bank==143,"expanded bank layout");
        var largeApp=ApplicationImage.Package(large);ApplicationImage.Validate(largeApp);
        Check(largeApp.Length>65535,"large application size");
        Reject(()=>ProjectCompiler.Build(expanded with {Sources=expanded.Sources.Append(new ProjectSource("ovl33_bad.c","int bad(void){return 0;}")).ToArray()},OptimizationLevel.Os,appImage:true));
        var exampleDir=Path.Combine(AppContext.BaseDirectory,"examples");
        var launcher=RuntimeLibrary.Link([CCompiler.CompileObject(File.ReadAllText(Path.Combine(exampleDir,"auto-launch.c")),"auto-launch.c")],bootImage:true);
        var largeDisk=Fat32BootDisk.Create(launcher.Program.Image,[new("MYAPP.A8X",largeApp)]);
        string largeTmp=Path.Combine(Path.GetTempPath(),"ahn8-large-"+Guid.NewGuid().ToString("N")+".img");
        try {
            File.WriteAllBytes(largeTmp,largeDisk);
            using var c=new Computer(256);
            c.LoadRom(File.ReadAllBytes(Path.Combine(exampleDir,"boot-rom.bin")));c.Storage.Mount(largeTmp,true);c.Step(new(Reset:true));
            for(int i=0;i<200_000_000&&c.Bus.Peek(0x9FE2)!=24;i++)
                if(c.Step().Kind==StepKind.Fault)throw new Exception($"Expanded overlay fault at {c.Cpu.State.PC:X4}");
            Check(c.Bus.Peek(0x9FE0)==32&&c.Bus.Peek(0x9FE2)==24&&c.Bus.Bank==24,"expanded overlay execution");
        } finally {File.Delete(largeTmp);}
        Console.WriteLine("PASS alpha.2: A8X2, nested C calls, resident SDK imports, data banks, CRC and layout rejection");
    }
}
