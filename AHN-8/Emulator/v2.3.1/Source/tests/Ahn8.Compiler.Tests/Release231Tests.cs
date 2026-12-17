using Ahn8;
using Ahn8.Assembly;
using Ahn8.Compiler;

internal static class Release231Tests
{
    static void Check(bool ok,string msg){if(!ok)throw new Exception("2.3.1: "+msg);}
    static string Row(Computer c,int y)=>new(Enumerable.Range(0,40).Select(i=>(char)c.Video.Vram[0xD600+y*128+i*2]).ToArray());
    static string Screen(Computer c)=>string.Join("\n",Enumerable.Range(0,30).Select(y=>Row(c,y)));
    static void Until(Computer c,Func<bool> done,int max=30_000_000)
    {
        for(int i=0;i<max;i++)
        {
            if(i%128==0&&done())return;
            if(c.Step().Kind==StepKind.Fault)throw new Exception($"2.3.1 CPU fault at {c.Cpu.State.PC:X4}");
        }
        throw new Exception($"2.3.1 timeout {c.Cpu.State.PC:X4} phase {c.Bus.Peek(0x8000):X2}\n{Screen(c)}");
    }
    static void Frames(Computer c,int n){ulong stop=c.Video.Frames+(uint)n;Until(c,()=>c.Video.Frames>=stop);}
    static void Tap(Computer c,ushort usage){Check(c.Input.HostKey(usage,true)&&c.Input.HostKey(usage,false),"key input");Until(c,()=>c.Input.Count==0);}
    static void Ctrl(Computer c,char ch){Check(c.Input.HostKey(0xE0,true),"ctrl down");Tap(c,(ushort)(4+ch-'a'));Check(c.Input.HostKey(0xE0,false),"ctrl up");Until(c,()=>c.Input.Count==0);}
    static void Text(Computer c,string input)
    {
        foreach(char ch in input)
        {
            ushort u=ch switch{' '=>0x2C,'.'=>0x37,'/'=>0x38,'-'=>0x2D,'\n'=>0x28,'\b'=>0x2A,_ when ch>='a'&&ch<='z'=>(ushort)(4+ch-'a'),_ when ch>='1'&&ch<='9'=>(ushort)(0x1E+ch-'1'),'0'=>0x27,_=>throw new Exception("test char "+ch)};
            Tap(c,u);
        }
    }
    static void Command(Computer c,string command,string prompt,string text="")
    {
        Text(c,command+"\n");
        Until(c,()=>Enumerable.Range(0,30).Any(y=>Row(c,y).TrimEnd()==prompt)&&(text.Length==0||Screen(c).Contains(text)));
        Frames(c,2);
    }
    static void Capture(Computer c,string name)
    {
        if(Environment.GetEnvironmentVariable("AHN8_231_CAPTURE") is not string dir)return;
        Directory.CreateDirectory(dir);using var f=File.Create(Path.Combine(dir,name+".ppm"));f.Write("P6\n320 240\n255\n"u8);
        foreach(uint p in c.Video.Frame){f.WriteByte(unchecked((byte)(p>>16)));f.WriteByte(unchecked((byte)(p>>8)));f.WriteByte(unchecked((byte)p));}
    }
    public static void Run()
    {
        string e=Path.Combine(AppContext.BaseDirectory,"examples"),tmp=Directory.CreateTempSubdirectory("ahn8231-").FullName;
        byte[] rom=File.ReadAllBytes(Path.Combine(e,"boot-rom.bin")),disk=File.ReadAllBytes(Path.Combine(e,"ahn8-shell-demo.img"));
        string Save(string name,byte[] image){string p=Path.Combine(tmp,name);File.WriteAllBytes(p,image);return p;}
        void Start(Computer c,string p,bool writable){c.LoadRom(rom);c.Storage.Mount(p,writable);c.Step(new(Reset:true));c.Input.SetKeyboardConnected(true);}
        try
        {
            // Real guest BIOS font load and native text output. Compare the packed source rows
            // against all 8192 expanded VRAM bytes, not just character tile IDs.
            var pr=RuntimeLibrary.Link([CCompiler.CompileObject("""
                #include <ahn8.h>
                int main(void){ahn8_text_reset();ahn8_text_write(0,0,1,"aéŐ┌");return ahn8_bios_version();}
                ""","font231.c")],bootImage:true);
            byte[] boot=Fat32BootDisk.Create(pr.Program.Image,[]);
            using(var c=new Computer()){
                Start(c,Save("font.img",boot),false);Until(c,()=>c.Cpu.State.Mode!=CpuMode.Run);
                Check(c.Cpu.State.Pair(0)==0x102&&c.Bus.Peek(0x800D)==1,"ABI and font ready");
                Check(Row(c,0)[0]=='a'&&Row(c,0)[1]==233&&Row(c,0)[2]==CharacterEncoding.Encode('Ő')&&Row(c,0)[3]==CharacterEncoding.Encode('┌'),"native BIOS text bytes");
                for(int i=0;i<2048;i++)for(int j=0;j<4;j++)
                {
                    int bits=(boot[59*512+i]>>(6-j*2))&3,expected=((bits&2)!=0?16:0)|((bits&1)!=0?1:0);
                    Check(c.Video.Vram[0x9600+i*4+j]==expected,"font VRAM "+i+"/"+j);
                }
            }
            boot[59*512+1]^=1;
            using(var c=new Computer()){Start(c,Save("badfont.img",boot),false);Until(c,()=>c.Cpu.State.Mode!=CpuMode.Run);Check(c.Bus.Peek(0x800D)==0&&Row(c,0).StartsWith("A???"),"corrupt font falls back to recovery");}
            Console.WriteLine("PASS 2.3.1 ROM: ABI 1.2, all 8192 expanded VRAM bytes, mixed-case/accent/box glyphs and checksum fallback.");

            // Host folder creation and safe deletion, persisted disk opened by the guest.
            var host=new DiskImageEditor(disk);
            host.MakeDirectory("HOST");host.Enter("HOST");host.MakeDirectory("SUB");host.Enter("SUB");
            host.Add("BIG.TXT",Enumerable.Repeat((byte)'a',16383).ToArray());host.Up();
            try{host.RemoveDirectory("SUB");throw new Exception("nonempty directory was deleted");}catch(LinkError){}
            host.Root();
            // Simulate older media without the new font, then upgrade in a private snapshot.
            byte[] old=host.Snapshot();Array.Clear(old,58*512,5*512);old[63*512]=0xA5;
            host=new DiskImageEditor(old);host.UpgradeSystem(File.ReadAllBytes(Path.Combine(e,"system-shell.bin")),File.ReadAllBytes(Path.Combine(e,"apps","EDITOR.A8X")));
            byte[] upgraded=host.Snapshot();Check(upgraded[63*512]==0xA5&&upgraded.AsSpan(58*512,4).SequenceEqual("A8F1"u8),"upgrade preserves sector 63 and reinstalls font");
            host.Enter("HOST");host.Enter("SUB");Check(host.Read("BIG.TXT").Length==16383,"upgrade preserves nested files");host.Root();
            upgraded[63*512]=0;string path=Save("guest.img",upgraded);
            using(var c=new Computer())
            {
                Start(c,path,true);Until(c,()=>c.Bus.Peek(0x8000)==0x0C);
                Command(c,"help","A8:","Command Reference");Capture(c,"help");
                Command(c,"help mkdir","A8:","MKDIR NAME");
                Command(c,"mkdir docs","A8:","OK");
                Command(c,"cd docs","/DOCS>");
                Command(c,"mkdir notes","/DOCS>","OK");
                Command(c,"cd notes","/DOCS/NOTES>");
                Command(c,"write one.txt hello","/DOCS/NOTES>","OK");
                Command(c,"copy one.txt /docs/two.txt","/DOCS/NOTES>","OK");
                Command(c,"cd ..","/DOCS>");
                Command(c,"rmdir notes","/DOCS>","DIRECTORY NOT EMPTY");
                Command(c,"dir notes","/DOCS>","ONE.TXT");
                Command(c,"type two.txt","/DOCS>","hello");
                Command(c,"cd /docs/notes","/DOCS/NOTES>");
                Command(c,"del one.txt","/DOCS/NOTES>","OK");
                Command(c,"cd ..","/DOCS>");
                Command(c,"rmdir notes","/DOCS>","OK");
                Command(c,"key es","/DOCS>");
                Text(c,"edit memo.txt\n");Until(c,()=>c.Bus.Peek(0x8000)==0x0D);Frames(c,2);
                Text(c,"hello\n");Tap(c,0x33); // Spanish physical semicolon -> ñ.
                Text(c,"world");
                Ctrl(c,'a');Ctrl(c,'c');Ctrl(c,'x');Ctrl(c,'z');Ctrl(c,'y');Ctrl(c,'v');
                Ctrl(c,'f');Text(c,"world\n");Ctrl(c,'h');Tap(c,0x28);Text(c,"planet\n");Ctrl(c,'z');Ctrl(c,'y');
                Tap(c,0x3B);Until(c,()=>Screen(c).Contains("Saved"));Frames(c,3);Capture(c,"editor");
                Tap(c,0x29);Until(c,()=>c.Bus.Peek(0x8000)==0x0C);c.Input.SetKeyboardConnected(true);
                Command(c,"cd /docs","/DOCS>");Command(c,"type memo.txt","/DOCS>","planet");
                Command(c,"cd /host/sub","/HOST/SUB>");
                Text(c,"edit big.txt\n");Until(c,()=>c.Bus.Peek(0x8000)==0x0D);Frames(c,2);
                Text(c,"b");Tap(c,0x3B);Until(c,()=>Screen(c).Contains("Saved"),70_000_000);
                Tap(c,0x29);Until(c,()=>c.Bus.Peek(0x8000)==0x0C);
            }
            var saved=DiskImageEditor.Open(path);saved.Enter("DOCS");
            Check(saved.Read("TWO.TXT").SequenceEqual("hello"u8.ToArray()),"cross-folder copy");
            Check(saved.Read("MEMO.TXT").SequenceEqual(new byte[]{104,101,108,108,111,10,241,112,108,97,110,101,116}),"editor extended text and undo/redo/cut/paste/find/replace exact bytes");
            Check(saved.List().All(x=>x.Name!="NOTES"),"guest empty rmdir");
            saved.Root();saved.Enter("HOST");saved.Enter("SUB");var large=saved.Read("BIG.TXT");
            Check(large.Length==16384&&large[0]=='b'&&large.Skip(1).All(x=>x=='a'),"banked editor across 4096-byte boundary");
            byte[] all=File.ReadAllBytes(path);
            Check(all.AsSpan(96*512,513*512).SequenceEqual(all.AsSpan(609*512,513*512)),"FAT mirrors exact");
            Check(all.AsSpan(0,64*512).SequenceEqual(disk.AsSpan(0,64*512)),"reserved boot and font sectors unchanged");
            string ro=Save("ro.img",disk);
            using(var c=new Computer()){Start(c,ro,false);Until(c,()=>c.Bus.Peek(0x8000)==0x0C);Command(c,"mkdir denied","A8:","READ-ONLY DISK");}
            Check(File.ReadAllBytes(ro).SequenceEqual(disk),"read-only directory writes refused");
            Console.WriteLine("PASS 2.3.1 native/host filesystem and editor: nested paths, mkdir/rmdir, nonempty refusal, copy, host interoperability, Spanish ñ, selection clipboard undo/redo, banked 16384-byte save, FAT mirrors, and write protection.");
        }
        finally{Directory.Delete(tmp,true);}
    }
}
