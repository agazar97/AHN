using Ahn8.Assembly;
using Ahn8;
using Ahn8.Compiler;
using System.Buffers.Binary;
using System.Text;
string root=Path.GetFullPath(args[0]);
string appPath=root+"/commander060/AHNCMD.A8X";
byte[] app=File.ReadAllBytes(appPath);
ApplicationImage.Validate(app);
var launch=RuntimeLibrary.Link([CCompiler.CompileObject(File.ReadAllText(root+"/src232/examples/auto-launch.c"),"auto-launch.c")],bootImage:true);
var disk=Fat32BootDisk.Create(launch.Program.Image,[new("MYAPP.A8X",app)]);
int At(int cl)=>(Fat32BootDisk.DataStart+cl-2)*512;
void D(int off,uint n)=>BinaryPrimitives.WriteUInt32LittleEndian(disk.AsSpan(off),n);
void W(int off,ushort n)=>BinaryPrimitives.WriteUInt16LittleEndian(disk.AsSpan(off),n);
void Fat(int cl,uint n){D(Fat32BootDisk.FatStart*512+cl*4,n);D((Fat32BootDisk.FatStart+Fat32BootDisk.FatSectors)*512+cl*4,n);}
void Ent(int pos,string name,int cl,int size){Encoding.ASCII.GetBytes(name).CopyTo(disk,pos);disk[pos+11]=32;W(pos+20,(ushort)(cl>>16));W(pos+26,unchecked((ushort)cl));D(pos+28,(uint)size);}
byte[] payload=Enumerable.Range(0,17000).Select(x=>(byte)(x*17+2)).ToArray();
Ent(At(2)+64,"DATA    TXT",65537,payload.Length);Ent(At(2)+96,"ZERO    TXT",0,0);
int[] chain=[65537,..Enumerable.Range(5000,33).Reverse()];
for(int i=0;i<chain.Length;i++){Fat(chain[i],i+1==chain.Length?0x0FFFFFFF:(uint)chain[i+1]);payload.AsSpan(i*512,Math.Min(512,payload.Length-i*512)).CopyTo(disk.AsSpan(At(chain[i])));}
string path=root+"/commander-test/working.img";File.WriteAllBytes(path,disk);File.WriteAllBytes(root+"/commander-test/native/fixture.img",disk);
using var c=new Computer();
c.LoadRom(File.ReadAllBytes(root+"/src232/examples/boot-rom.bin"));c.Storage.Mount(path,true);c.Step(new(Reset:true));c.Input.SetKeyboardConnected(true);
string TextAt(int x,int y,int n)=>new(Enumerable.Range(0,n).Select(i=>(char)c.Video.Vram[0xD600+y*128+(x+i)*2]).ToArray());
void Dump(){for(int i=0;i<30;i++)Console.WriteLine($"{i:00} {TextAt(0,i,40)}");Console.WriteLine($"PC={c.Cpu.State.PC:X4} bank={c.Bus.Bank}");}
void Until(Func<bool> done,string name,int max=30_000_000){for(int i=0;!done();i++){if(i>=max){Dump();throw new Exception("timeout "+name);}if(c.Step().Kind==StepKind.Fault){Dump();throw new Exception("fault "+name);}}}
void Wait(string s,int y=28){Until(()=>TextAt(0,y,40).Contains(s),s);Steps(2_000_000);}
void Key(params byte[] scan){c.Input.InjectKeyboard(scan);}
void Steps(int n=100000){for(int i=0;i<n;i++)if(c.Step().Kind==StepKind.Fault){Dump();throw new Exception("fault");}}
void Press(byte scan){Key(scan,0xF0,scan);Steps();}
void Extended(byte scan){Key(0xE0,scan,0xE0,0xF0,scan);Steps();}
Until(()=>TextAt(0,0,40).Contains("AHN COMMANDER"),"boot",80_000_000);
Until(()=>TextAt(0,4,40).Contains("DATA.TXT"),"panel",80_000_000);
Dump();
Steps(2_000_000);Press(0x04);Until(()=>TextAt(0,29,40).Contains("TEXT/HEX"),"viewer");Steps(2_000_000);Press(0x06);Steps(2_000_000);Press(0x76);Until(()=>TextAt(0,0,40).Contains("AHN COMMANDER"),"viewer close");Steps(2_000_000);
Console.WriteLine("PASS launch, directory listing and viewer");
Press(0x83);Until(()=>TextAt(3,11,34).Contains("MAKE DIRECTORY"),"mkdir dialog");
Press(0x23);Press(0x24);Press(0x1B);Press(0x2C);Press(0x5A);
Wait("OPERATION COMPLETE");Until(()=>TextAt(0,4,20).Contains("DEST"),"mkdir list");
Console.WriteLine("PASS mkdir");
Press(0x0D);Press(0x5A);Until(()=>TextAt(20,2,20).Contains("DEST"),"enter dest");
Press(0x0D);Extended(0x72);Press(0x03);Until(()=>TextAt(3,11,34).Contains("COPY TO OTHER PANEL"),"copy confirm");
Press(0x35);
Wait("OPERATION COMPLETE");Until(()=>TextAt(20,4,20).Contains("DATA.TXT"),"copy refresh",80_000_000);
Steps(2_000_000);
byte[] after=File.ReadAllBytes(path);
uint Get(int off)=>BinaryPrimitives.ReadUInt32LittleEndian(after.AsSpan(off));
int First(int off)=>(int)(Get(off+26)&65535)|(int)((Get(off+20)&65535)<<16);
int dst=First(At(2)+128);
if(Encoding.ASCII.GetString(after,At(dst)+64,11)!="DATA    TXT")throw new Exception("destination entry mismatch");
int file=First(At(dst)+64);int off=0;
while(off<payload.Length){int n=Math.Min(512,payload.Length-off);if(!after.AsSpan(At(file),n).SequenceEqual(payload.AsSpan(off,n)))throw new Exception("copied bytes mismatch");off+=n;file=(int)(Get(Fat32BootDisk.FatStart*512+file*4)&0x0FFFFFFF);}
if(file!=0x0FFFFFFF)throw new Exception("copy chain EOC mismatch");
if(!after.AsSpan(96*512,513*512).SequenceEqual(after.AsSpan(609*512,513*512)))throw new Exception("FAT mirrors mismatch");
Console.WriteLine("PASS copy to other panel, 17000 bytes and mirror validation");Dump();
Press(0x0D);Press(0x0B);Until(()=>TextAt(3,11,34).Contains("RENAME ENTRY"),"rename dialog");
for(int i=0;i<12;i++)Press(0x66);
Press(0x31);Press(0x24);Press(0x1D);Press(0x49);Press(0x2C);Press(0x22);Press(0x2C);Press(0x5A);
Wait("OPERATION COMPLETE");Until(()=>TextAt(20,4,20).Contains("NEW.TXT"),"rename list");Steps(2_000_000);after=File.ReadAllBytes(path);if(Encoding.ASCII.GetString(after,At(dst)+64,11)!="NEW     TXT")throw new Exception("rename disk mismatch");Console.WriteLine("PASS rename");Dump();
Press(0x0A);Until(()=>TextAt(3,11,34).Contains("DELETE SELECTED"),"delete confirm");Press(0x35);Wait("OPERATION COMPLETE");Until(()=>!TextAt(20,4,20).Contains("NEW.TXT"),"delete list");
Steps(2_000_000);after=File.ReadAllBytes(path);if(after[At(dst)+64]!=229)throw new Exception("delete disk mismatch");if(!after.AsSpan(96*512,513*512).SequenceEqual(after.AsSpan(609*512,513*512)))throw new Exception("FAT mirrors mismatch");Console.WriteLine("PASS delete");Dump();

// Two tagged files, including an empty file, copied and then batch-deleted.
Press(0x0D);Extended(0x72);Extended(0x70);Extended(0x72);Extended(0x70);Steps(2_000_000);
Until(()=>TextAt(0,26,40).Contains("2")&&TextAt(0,26,40).Contains("TAGGED"),"two tagged files");
Press(0x03);Until(()=>TextAt(3,11,34).Contains("COPY TO OTHER PANEL"),"batch copy confirm");Press(0x35);
Wait("OPERATION COMPLETE");Until(()=>TextAt(20,4,20).Contains("DATA.TXT")&&TextAt(20,5,20).Contains("ZERO.TXT"),"batch copied list",80_000_000);Steps(2_000_000);
after=File.ReadAllBytes(path);
if(Encoding.ASCII.GetString(after,At(dst)+64,11)!="DATA    TXT"||Encoding.ASCII.GetString(after,At(dst)+96,11)!="ZERO    TXT")throw new Exception("batch copy entries mismatch");
Console.WriteLine("PASS two tagged files copied, including empty file");
Press(0x0D);Key(0x14,0x1C,0xF0,0x1C,0xF0,0x14);Steps(2_000_000);
Until(()=>TextAt(0,26,40).Contains("2")&&TextAt(0,26,40).Contains("TAGGED"),"ctrl+a");
Press(0x0A);Until(()=>TextAt(3,11,34).Contains("DELETE SELECTED"),"batch delete confirm");Press(0x35);Wait("OPERATION COMPLETE");Steps(2_000_000);
after=File.ReadAllBytes(path);
if(after[At(dst)+64]!=229||after[At(dst)+96]!=229)throw new Exception("batch delete entries mismatch");
Console.WriteLine("PASS Ctrl+A and batch deletion");
Console.WriteLine("ALL UI TESTS PASSED");
