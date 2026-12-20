using Ahn8;
// Frozen release DLL reference, zero attack/decay/release only.
var d=new AudioDevice();
using var f=new StreamWriter(args[0]);
void W(int a,int v){d.Write((ushort)a,(byte)v);f.WriteLine($"W {a} {v&255}");}
void R(int a){f.WriteLine($"R {a} {d.Read((ushort)a)}");}
void S(int count){for(int i=0;i<count;i++){var s=d.GenerateSample();f.WriteLine($"S {s.Left} {s.Right}");}}
void Pitch(int p){W(0x10,p);W(0x11,p>>8);W(0x12,p>>16);}
var rng=new Random(16250);
for(int i=0;i<8;i++){W(2,i);for(int a=0x10;a<=0x22;a++)R(a);}
R(0);R(1);R(2);R(3);R(0x23);R(0x37);S(4);
W(0,1);
for(int i=0;i<8;i++){
 W(2,i);Pitch(76321+i*52843);W(0x14,i%2);W(0x15,180+i*9);W(0x16,i*36);
 W(0x17,13+7*i);W(0x18,25+31*i);W(0x19,255-i*23);W(0x1c,255-i*13);
 W(0x1e,211+i*5);W(0x21,200+i*7);W(0x13,3);
}
R(3);W(0x30,7);W(0x31,201);W(0x32,100);W(0x35,211);W(0x37,2);
S(300);R(3);
for(int j=0;j<90;j++){
 int i=rng.Next(8);W(2,i);
 switch(j%9){
 case 0:Pitch(rng.Next(1<<24));W(0x13,1);Pitch(rng.Next(1<<24));break;
 case 1:W(0x13,2);break;
 case 2:W(0x13,4);break;
 case 3:W(0x13,15);break;
 case 4:W(0x14,rng.Next(256));W(0x17,rng.Next(256));W(0x18,rng.Next(256));break;
 case 5:W(0x15,rng.Next(256));W(0x16,rng.Next(256));W(0x1e,rng.Next(256));break;
 case 6:W(0x31,rng.Next(256));W(0x30,rng.Next(256));W(0x37,2);break;
 case 7:W(1,rng.Next(256));W(0,j%2);break;
 case 8:W(0,1);W(0x1c,rng.Next(256));W(0x21,rng.Next(256));break;
 }
 for(int a=0x10;a<=0x22;a++)R(a);
 R(3);S(23);R(3);
}
W(0,1);W(1,255);
for(int i=0;i<8;i++){W(2,i);Pitch(0x400000);W(0x14,0);W(0x15,255);W(0x16,0);W(0x17,16);W(0x18,0);W(0x19,255);W(0x1c,255);W(0x1e,255);W(0x21,255);W(0x13,3);}
W(0x30,255);W(0x31,255);W(0x32,0);W(0x35,255);W(0x37,2);S(32);
W(0x37,8);for(int i=0;i<8;i++){W(2,i);W(0x13,8);}S(4);R(3);
f.WriteLine("Z 0 0");d.Reset(false);S(3);R(0);R(1);R(3);
// Full envelopes: simultaneous transitions, dynamic stage parameters and
// commands whose settings are changed again before the next sample.
void Reset(){f.WriteLine("Z 0 0");d.Reset(false);}
void T(int a,int v){d.Write((ushort)a,(byte)v);f.WriteLine($"T {a} {v&255}");S(1);}
void Voice(int i,int attack,int decay,int sustain,int release) {
 W(2,i);Pitch(50000+i*8191);W(0x14,i%2);W(0x15,213+i*5);W(0x16,i*36);
 W(0x17,13+7*i);W(0x18,25+31*i);W(0x19,255-i*23);W(0x1e,211+i*5);
 W(0x1a,attack);W(0x1b,decay);W(0x1c,sustain);W(0x1d,release);
 W(0x1f,attack);W(0x20,decay);W(0x21,sustain);W(0x22,release);W(0x13,3);
}
Reset();W(0,1);
for(int i=0;i<8;i++) Voice(i,1,1,24+i*29,2);
W(0x30,7);W(0x31,230);W(0x32,100);W(0x33,1);W(0x34,1);W(0x35,211);W(0x36,2);W(0x37,2);
R(3);S(383);R(3);
W(2,0);Pitch(53000);T(0x13,1); // all 17 attacks complete while pitch commit overlaps tick
S(384);R(3);
for(int i=0;i<8;i++){W(2,i);W(0x13,4);}W(0x37,4);
S(767);R(3);S(1);R(3);S(5);
// More expensive simultaneous transition: note-off arrives on the boundary.
Reset();W(0,1);
for(int i=0;i<8;i++)Voice(i,1,2,30+i*20,3);
W(0x31,177);W(0x33,1);W(0x34,2);W(0x35,198);W(0x36,5);W(0x37,2);
S(383);W(2,3);T(0x13,7);S(1400);R(3);
// Live settings, capture of stage-entry parameters, retrigger, contradictory commands.
for(int j=0;j<230;j++){
 int i=rng.Next(8);W(2,i);
 switch(j%10){
 case 0:
  W(0x1a,rng.Next(6));W(0x1b,rng.Next(6));W(0x1c,rng.Next(256));W(0x1d,rng.Next(6));
  W(0x1f,rng.Next(6));W(0x20,rng.Next(6));W(0x21,rng.Next(256));W(0x22,rng.Next(6));W(0x13,3);break;
 case 1:W(0x13,2);W(0x1a,rng.Next(6));W(0x1f,rng.Next(6));break;
 case 2:W(0x13,4);W(0x1d,rng.Next(6));W(0x22,rng.Next(6));break;
 case 3:W(0x13,15);W(0x13,3);break;
 case 4:W(0x1b,rng.Next(6));W(0x20,rng.Next(6));W(0x1c,rng.Next(256));W(0x21,rng.Next(256));break;
 case 5:W(0x13,4);W(0x13,2);W(0x13,4);break;
 case 6:W(0x33,rng.Next(6));W(0x34,rng.Next(6));W(0x35,rng.Next(256));W(0x36,rng.Next(6));W(0x37,2);break;
 case 7:W(0x37,4);W(0x36,rng.Next(6));break;
 case 8:Pitch(rng.Next(1<<24));W(0x13,1);Pitch(rng.Next(1<<24));W(0x17,rng.Next(256));W(0x18,rng.Next(256));break;
 case 9:W(0x15,rng.Next(256));W(0x16,rng.Next(256));W(1,rng.Next(256));W(0,rng.Next(2));break;
 }
 R(3);for(int a=0x10;a<=0x22;a++)R(a);S(rng.Next(1,1000));R(3);
}
// Maximum supported A/D/R durations, asymmetric independent operators,
// zero/small amplitude and time values; exact end boundaries.
Reset();W(0,1);Voice(0,255,255,123,255);
W(0x1f,254);W(0x20,255);W(0x21,0);W(0x13,2);
W(0x30,255);W(0x31,255);W(0x32,255);W(0x33,255);W(0x34,255);W(0x35,1);W(0x36,255);W(0x37,2);
S(97919);R(3);S(1);S(97920);R(3);W(0x13,4);W(0x37,4);S(97919);R(3);S(1);R(3);S(8);
Reset();S(7);R(0);R(1);R(3);
Reset();W(0,1);
for(int i=0;i<8;i++) Voice(i,1,1,100+i*15,1);
W(0x31,175);W(0x33,1);W(0x34,1);W(0x35,170);W(0x36,1);W(0x37,2);
S(383);W(2,7);T(0x13,3);S(800);R(3);
Reset();W(0,1);
for(int i=0;i<8;i++) Voice(i,1,1,100+i*15,1);
W(0x31,175);W(0x33,1);W(0x34,1);W(0x35,170);W(0x36,1);W(0x37,2);
S(383);T(0x37,2);S(800);R(3);
