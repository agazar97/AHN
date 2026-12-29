// Generate byte-level golden vectors from the unmodified Studio v2.3.1 core.
// Usage: dotnet run -p:Ahn8Core=/absolute/path/Ahn8.Core.dll -- vectors.txt
using Ahn8;
var d=new VideoDevice();
using var f=new StreamWriter(args[0]);
var rng=new Random(8041);
void Op(char kind,int address=0,int value=0) {
    byte answer=0;
    if(kind=='C'||kind=='W') d.Reset(kind=='C');
    else if(kind=='w') d.Write((ushort)address,(byte)value);
    else answer=d.Read((ushort)address);
    f.WriteLine($"{kind} {address} {value} {answer} {d.Peek(4)} {d.Peek(5)} {d.Peek(0x10)} {d.Peek(0x11)}");
}
Op('C');
for(int i=0;i<256;i++){Op('w',i,255);Op('r',i);}
for(int i=0;i<4;i++) {
    // All palette locations, with warm retention and high-nibble masking.
    Op('w',0x10,0);Op('w',0x11,0);
    for(int j=0;j<512;j++)Op('w',0x12,rng.Next(256));
    Op('W');
    for(int j=0;j<512;j++)Op('r',0x12);
}
int[] mapped=[0,1,2,3,4,5,6,6,6,7,8,9,10,11,12,13,14,16,17,18,18,18,15,19,255];
for(int i=0;i<20000;i++){
    if(i%997==0)Op('W');
    if(i%4937==0)Op('C');
    int a=mapped[rng.Next(mapped.Length)];
    Op(rng.Next(2)==0?'w':'r',a,rng.Next(256));
}
