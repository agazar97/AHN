using Ahn8;
var d=new VideoDevice();
void W(int a,int v)=>d.Write((ushort)a,(byte)v);
void VRAM(int a){W(4,a&255);W(5,a>>8);}
void Palette(int a){W(16,a&255);W(17,a>>8);}
Palette(0);
for(int i=0;i<256;i++){W(18,i);W(18,i);}
Palette(0);W(18,0xc7);Palette(511);W(18,0x0b);
VRAM(0);for(int i=0;i<38400;i++)W(6,0x12);
VRAM(0);W(6,0x3d);VRAM(0x80);W(6,0);
VRAM(0x9600);
for(int tile=0;tile<512;tile++)for(int b=0;b<32;b++)W(6,(tile&255)+(tile>>8)*0x55+b);
for(int i=0;i<4096;i++){W(6,i);W(6,i*0x23);}
foreach(byte b in File.ReadAllBytes(args[0]))W(6,b);
W(8,0xfd);W(9,1);W(10,0xfb);W(11,1);W(0,5);
void Frame(string file){
 d.AdvanceDots(2UL*800*525);
 using(var f=File.Create(file))foreach(uint pixel in d.Frame){f.WriteByte((byte)(pixel>>16));f.WriteByte((byte)(pixel>>8));f.WriteByte((byte)pixel);}
 Console.WriteLine($"{file} {d.Frame.Length} pixels; SHA256 {Convert.ToHexString(System.Security.Cryptography.SHA256.HashData(File.ReadAllBytes(file)))}");
}
Frame(args[1]);
// Debug physical writes in RTL harness, represented as equivalent writes here.
VRAM(0x9600);W(6,0xFE);VRAM(0xf600);W(6,0x14);W(6,0);
W(8,0);W(9,0);W(10,0);W(11,0);Frame(args[2]);
W(12,10);W(0,7);Frame(args[3]);
