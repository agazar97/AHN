using Ahn8.Assembly;
using Ahn8;
using Ahn8.Compiler;
using System.Buffers.Binary;
using System.Text;
string root=Path.GetFullPath(args[0]);
byte[] app=File.ReadAllBytes(root+"/commander090/AHNCMD.A8X"), tools=File.ReadAllBytes(root+"/commander090/AHNTOOLS.A8X");
ApplicationImage.Validate(app);ApplicationImage.Validate(tools);
var launch=RuntimeLibrary.Link([CCompiler.CompileObject(File.ReadAllText(root+"/src232/examples/auto-launch.c"),"auto-launch.c")],bootImage:true);
var disk=Fat32BootDisk.Create(launch.Program.Image,[new("MYAPP.A8X",app),new("AHNTOOLS.A8X",tools)]);
int At(int cl)=>(Fat32BootDisk.DataStart+cl-2)*512;
void D(int off,uint n)=>BinaryPrimitives.WriteUInt32LittleEndian(disk.AsSpan(off),n);
void W(int off,ushort n)=>BinaryPrimitives.WriteUInt16LittleEndian(disk.AsSpan(off),n);
void Fat(int cl,uint n){D(Fat32BootDisk.FatStart*512+cl*4,n);D((Fat32BootDisk.FatStart+Fat32BootDisk.FatSectors)*512+cl*4,n);}
void Ent(int pos,string name,int cl,int size){Encoding.ASCII.GetBytes(name).CopyTo(disk,pos);disk[pos+11]=32;W(pos+20,(ushort)(cl>>16));W(pos+26,unchecked((ushort)cl));D(pos+28,(uint)size);}
byte[] payload="hello world\r\nsecond line\r\nthird line\r\n"u8.ToArray();
Ent(At(2)+96,"NOTE    TXT",65537,payload.Length);Fat(65537,0x0FFFFFFF);payload.CopyTo(disk,At(65537));
string path=root+"/commander090-test/working.img";File.WriteAllBytes(path,disk);
using var c=new Computer();
c.LoadRom(File.ReadAllBytes(root+"/src232/examples/boot-rom.bin"));c.Storage.Mount(path,true);c.Step(new(Reset:true));c.Input.SetKeyboardConnected(true);
string TextAt(int x,int y,int n)=>new(Enumerable.Range(0,n).Select(i=>(char)c.Video.Vram[0xD600+y*128+(x+i)*2]).ToArray());
void Dump(){for(int i=0;i<30;i++)Console.WriteLine($"{i:00} {TextAt(0,i,40)}");Console.WriteLine($"PC={c.Cpu.State.PC:X4} bank={c.Bus.Bank}");}
void Until(Func<bool> done,string name,int max=100_000_000){for(int i=0;!done();i++){if(i>=max){Dump();throw new Exception("timeout "+name);}if(c.Step().Kind==StepKind.Fault){Dump();throw new Exception("fault "+name);}}}
void Wait(string s,int y=28){Until(()=>TextAt(0,y,40).Contains(s),s);Steps(1_000_000);}
void Key(params byte[] scan){c.Input.InjectKeyboard(scan);}
void Steps(int n=100000){for(int i=0;i<n;i++)if(c.Step().Kind==StepKind.Fault){Dump();throw new Exception("fault");}}
void Press(byte scan){Key(scan,0xF0,scan);Steps();}
void Extended(byte scan){Key(0xE0,scan,0xE0,0xF0,scan);Steps();}
void MainReady(){Until(()=>TextAt(0,0,40).Contains("AHN COMMANDER")&&Enumerable.Range(4,20).Any(y=>TextAt(0,y,40).Contains("NOTE.TXT")),"Commander ready");Steps(2_000_000);}
MainReady();Console.WriteLine("PASS manager load");Dump();
Extended(0x69);Steps(1_000_000);Press(0x04);Until(()=>TextAt(0,29,40).Contains("F2 TEXT/HEX"),"viewer launch");Steps(2_000_000);Dump();
if(!TextAt(0,3,40).Contains("hello world"))throw new Exception("viewer text mismatch");
Press(0x83);Until(()=>TextAt(0,27,40).Contains("SEARCH TEXT"),"find prompt");Press(0x1B);Press(0x24);Press(0x21);Press(0x5A);Wait("MATCH FOUND");
Press(0x06);Steps(1_000_000);Press(0x76);MainReady();
Console.WriteLine("PASS viewer search and return");
Press(0x0C);Until(()=>TextAt(0,29,40).Contains("TEXT EDITOR"),"editor launch");Steps(2_000_000);Dump();
Press(0x22);Press(0x06);Wait("SAVED");Steps(2_000_000);
byte[] after=File.ReadAllBytes(path);int ent=At(2)+96;
int first=(int)BinaryPrimitives.ReadUInt16LittleEndian(after.AsSpan(ent+26))|((int)BinaryPrimitives.ReadUInt16LittleEndian(after.AsSpan(ent+20))<<16);
if(after[At(first)]!='x'||!after.AsSpan(At(first)+1,payload.Length).SequenceEqual(payload))throw new Exception("saved editor bytes mismatch");
Console.WriteLine("PASS editor save, payload exact");
Press(0x76);MainReady();Console.WriteLine("PASS editor returns to selected panel");
Press(0x05);Until(()=>TextAt(0,0,40).Contains("COMMANDER HELP"),"help");Press(0x76);MainReady();
Press(0x01);Until(()=>TextAt(0,0,40).Contains("COMMANDER MENU"),"menu");Press(0x25);Wait("SETTINGS SAVED");Steps(1_000_000);
after=File.ReadAllBytes(path);if(!after.AsSpan(96*512,513*512).SequenceEqual(after.AsSpan(609*512,513*512)))throw new Exception("FAT mirror mismatch");
Console.WriteLine("PASS help, menu, settings persistence write, mirrored FAT");
// New file in current panel; use integrated tool's banked editor.
Key(0x14,0x31,0xF0,0x31,0xF0,0x14);Until(()=>TextAt(3,11,34).Contains("NEW TEXT FILE"),"new name");
Press(0x31);Press(0x24);Press(0x1D);Press(0x49);Press(0x2C);Press(0x22);Press(0x2C);Press(0x5A);
Until(()=>TextAt(0,29,40).Contains("TEXT EDITOR"),"new editor");Steps(1_000_000);Press(0x23);Press(0x06);Wait("SAVED");Press(0x76);MainReady();
after=File.ReadAllBytes(path);
int newent=Enumerable.Range(0,16).Select(i=>At(2)+i*32).Single(p=>Encoding.ASCII.GetString(after,p,11)=="NEW     TXT");
int nc=(int)BinaryPrimitives.ReadUInt16LittleEndian(after.AsSpan(newent+26))|((int)BinaryPrimitives.ReadUInt16LittleEndian(after.AsSpan(newent+20))<<16);
if(after[At(nc)]!='d'||BinaryPrimitives.ReadUInt32LittleEndian(after.AsSpan(newent+28))!=1)throw new Exception("new file mismatch");
Console.WriteLine("PASS new file creation and return");
Extended(0x69);Steps(1_000_000);Press(0x01);Until(()=>TextAt(0,0,40).Contains("COMMANDER MENU"),"menu info");Press(0x36);
Until(()=>TextAt(0,0,40).Contains("FILE INFORMATION"),"file info");Steps(1_000_000);Press(0x76);MainReady();Console.WriteLine("PASS selected file information");
Press(0x01);Until(()=>TextAt(0,0,40).Contains("COMMANDER MENU"),"menu apps");Press(0x2E);Until(()=>TextAt(0,0,40).Contains("USER APPLICATION MENU"),"user menu");Steps(1_000_000);Press(0x76);MainReady();Console.WriteLine("PASS user application menu and return");
Console.WriteLine("ALL TESTS PASSED");
