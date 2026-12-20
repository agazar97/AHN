// Frozen Studio v2.3.1 core is the independent scanline composition oracle.
// Usage: dotnet run --project sim/tile_golden_generator/Golden.csproj
//        -p:Ahn8Core=/absolute/path/Ahn8.Core.dll -- tile_golden.rgb
using Ahn8;
var d=new VideoDevice();
void Write(int a,int v)=>d.Write((ushort)a,(byte)v);
void VRAM(int a){Write(4,a&255);Write(5,a>>8);}
void Palette(int a){Write(16,a&255);Write(17,a>>8);}
Palette(0);
for(int i=0;i<256;i++){Write(18,i);Write(18,i);}
Palette(0);Write(18,0xc7);
Palette(511);Write(18,0x0b);
VRAM(0x9600);
for(int tile=0;tile<512;tile++)
 for(int b=0;b<32;b++)Write(6,(tile&255)+(tile>>8)*0x55+b);
for(int i=0;i<4096;i++){Write(6,i);Write(6,i*0x23);}
Write(8,0xfd);Write(9,1);Write(10,0xfb);Write(11,1);Write(0,1);
d.AdvanceDots(2UL*800*525);
void Frame(string file){using(var f=File.Create(file)){
foreach(uint pixel in d.Frame){f.WriteByte((byte)(pixel>>16));f.WriteByte((byte)(pixel>>8));f.WriteByte((byte)pixel);}}
Console.WriteLine($"Frozen emulator RGB frame: {d.Frame.Length} pixels; SHA256 {Convert.ToHexString(System.Security.Cryptography.SHA256.HashData(File.ReadAllBytes(file)))}");
}
Frame(args[0]);
Write(8,0);Write(9,0);Write(10,0);Write(11,0);
d.AdvanceDots(2UL*800*525);
Frame(args[1]);
