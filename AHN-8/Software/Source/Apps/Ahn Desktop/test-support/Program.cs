using Ahn8;
using Ahn8.Compiler;
using Ahn8.Assembly;
using System.Buffers.Binary;
using System.Text;
string root=Path.GetFullPath(args[0]);
string build=root+"/desktop030/desktop.build/"+File.ReadAllText(root+"/desktop030/desktop.build/latest.txt").Trim();
var symbols=File.ReadAllLines(build+"/symbols.txt").Where(l=>l.Contains(" = 0x")).Select(l=>l.Split(" = 0x")).ToDictionary(a=>a[0],a=>Convert.ToUInt16(a[1],16));
ushort Addr(string name)=>symbols["c_"+Convert.ToHexString(Encoding.ASCII.GetBytes(name))];
byte[] app=File.ReadAllBytes(root+"/desktop030/AHNDESK.A8X");ApplicationImage.Validate(app);
var launch=RuntimeLibrary.Link([CCompiler.CompileObject(File.ReadAllText(root+"/src232/examples/auto-launch.c"),"auto-launch.c")],bootImage:true);
var disk=Fat32BootDisk.Create(launch.Program.Image,[new("MYAPP.A8X",app)]);
bool shell=args.Length>1&&args[1]=="shell";
string path=root+"/desktop030-test/working"+(shell?"-shell":"")+".img";File.WriteAllBytes(path,shell?File.ReadAllBytes(root+"/desktop030-release/AHN-Desktop-Demo-v0.3.0.img"):disk);
using var c=new Computer();
c.LoadRom(File.ReadAllBytes(root+"/src232/examples/boot-rom.bin"));c.Storage.Mount(path,true);c.Step(new(Reset:true));c.Input.SetKeyboardConnected(true);
long total=0;
byte B(string name)=>c.Bus.Peek(Addr(name));
ushort U(int address)=>(ushort)(c.Bus.Peek((ushort)address)|(c.Bus.Peek((ushort)(address+1))<<8));
ushort W(string name)=>U(Addr(name));
string Name()=>Encoding.ASCII.GetString(c.Bus.FixedRam.Slice(Addr("name"),16)).Split('\0')[0];
void Check(bool ok,string name){if(!ok)throw new Exception("FAIL "+name);Console.WriteLine("PASS "+name);}
void Steps(int n){for(int i=0;i<n;i++){var r=c.Step();if(r.Kind==StepKind.Fault)throw new Exception($"fault {c.Cpu.State.PC:X4} bank={c.Bus.Bank} {r}");}total+=n;}
void Wait(Func<bool> done,string name,int max=30_000_000){for(int i=0;i<max;i+=512){if(done())return;Steps(512);}throw new Exception($"timeout {name} pc={c.Cpu.State.PC:X4} bank={c.Bus.Bank}");}
void Capture(string name){Steps(80000);using var f=File.Create(root+"/desktop030-test/"+name+".ppm");f.Write("P6\n320 240\n255\n"u8);foreach(uint p in c.Video.Frame)f.Write(new byte[]{(byte)(p>>16),(byte)(p>>8),(byte)p});}
void Key(byte scan,bool ext=false){ushort old=W("event_serial");ulong start=c.Cycles;c.Input.InjectKeyboard(ext?[0xE0,scan,0xE0,0xF0,scan]:[scan,0xF0,scan]);Wait(()=>W("event_serial")!=old,"key "+scan.ToString("X2"));Console.WriteLine($"key {scan:X2}: {(c.Cycles-start)/4000} virtual ms");}
byte Pix(int x,int y){byte b=c.Video.Vram[y*160+x/2];return (byte)((x&1)==0?b>>4:b&15);}
int Win(int id,int offset)=>U(Addr("win")+id*19+offset);
if(shell){
 string Screen()=>string.Concat(Enumerable.Range(0,30).SelectMany(y=>Enumerable.Range(0,40).Select(x=>(char)c.Video.Vram[0xD600+y*128+x*2])));
 Wait(()=>Screen().Contains("AHN-8")&&Screen().Contains("A8:"),"shell prompt",60_000_000);
 Console.WriteLine("PASS demo disk boots shell");
 // run ahndesk.a8x, PS/2 set-2 scan codes
 foreach(byte sc in new byte[]{0x2D,0x3C,0x31,0x29,0x1C,0x33,0x31,0x23,0x24,0x1B,0x42,0x49,0x1C,0x3E,0x22,0x5A}){
  c.Input.InjectKeyboard([sc,0xF0,sc]);Steps(180000);
 }
 Wait(()=>B("ready")==1&&c.Video.ActiveControl==7&&B("count")==2,"demo app from shell",60_000_000);
 Check(Pix(100,52)==6,"launch AHNDESK.A8X from production demo disk");Capture("10-demo-disk");
 Key(0x76);Wait(()=>c.Video.ActiveControl==1&&Screen().Contains("AHN-8"),"return to shell",60_000_000);
 Console.WriteLine("PASS return to shell");return;
}
Wait(()=>B("ready")==1&&c.Video.ActiveControl==7,"native desktop",60_000_000);
Check(B("count")==2&&B("active")==1&&Pix(0,200)==5&&Pix(100,52)==6,"boot: two windows, native framebuffer, sprite mode");
Console.WriteLine($"Boot: {c.Cycles/4000} virtual ms incl. FAT/BIOS loader");Capture("01-desktop");
Key(0x05);Check(B("menu")==1,"AHN menu");Capture("02-menu");
Key(0x26);Check(B("count")==3&&B("active")==2,"open About from menu");Capture("03-about");
Key(0x05);Key(0x16);Check(B("active")==1&&B("count")==3,"raise existing GUI window");
Key(0x29);Check(B("editing")==1,"activate text field");Key(0x66);Key(0x22);Key(0x5A);Check(Name()=="AHN-x"&&B("editing")==0,"text entry, backspace, commit");Capture("04-edit");
Key(0x0D);Key(0x29);Check(B("sound")==0,"checkbox toggled");
Key(0x0D);Key(0x0D);Key(0x29);Check(B("dark")==1,"dark radio choice");Capture("05-dark");
Key(0x0D);Key(0x54);Check(B("volume")==11,"volume decrement");
Key(0x0D);Key(0x5B);Check(B("scroll")==1,"scroll position increment");
Key(0x0D);Key(0x29);Check(B("modal")==1,"message modal");Capture("06-modal");
Key(0x0D);Check(B("modal")==1&&B("focus")==6,"modal blocks Tab background");Key(0x5A);Check(B("modal")==0,"modal dismiss");
Key(0x06);Key(0x16);Check(B("drag")==1,"move outline mode");
int before=Win(1,0);Key(0x6B,true);Check(W("dx")==before-4&&Win(1,0)==before,"outline moves without committing");Capture("07-outline");
Key(0x5A);Check(B("drag")==0&&Win(1,0)==before-4,"move commit");
Key(0x06);Key(0x1E);Check(B("drag")==2,"resize mode");int oldWidth=Win(1,4);Key(0x74,true);Key(0x5A);Check(Win(1,4)==oldWidth+4,"resize commit");
Key(0x06);Key(0x25);Check(Win(1,4)==316,"maximize");Capture("08-maximized");Key(0x06);Key(0x25);Check(Win(1,4)==oldWidth+4,"restore size");
Key(0x06);Key(0x26);Check(B("active")!=1,"minimize");Key(0x05);Key(0x16);Check(B("active")==1,"restore minimized window");
Key(0x06);Key(0x2E);Check(B("count")==2,"close window");
Key(0x05);Key(0x1E);Check(B("count")==3,"open disk placeholder");Capture("09-disk");
ushort prev=W("px");Key(0x6B,true);Check(W("px")==prev-4,"keyboard sprite pointer movement");Check(BinaryPrimitives.ReadUInt16LittleEndian(c.Video.Vram.Slice(0xF600,2))==W("px"),"sprite position follows pointer");
c.Input.SetPadReport(0,0x80,true);Steps(150000);c.Input.SetPadReport(0,0,true);Steps(20000);Check(W("px")>prev-4,"gamepad pointer movement");
Console.WriteLine($"ALL TESTS PASSED. {total} instructions, {c.Cycles} cycles.");
