namespace Ahn8;

public readonly record struct StereoSample(short Left, short Right);
public enum EnvelopeStage { Off, Attack, Decay, Sustain, Release }
public readonly record struct OperatorState(int Phase, int Amplitude, EnvelopeStage Stage);
public readonly record struct VoiceState(int StagedIncrement, int Increment, OperatorState Modulator,
    OperatorState Carrier, byte Ratio, byte Depth, byte Algorithm, byte Volume, byte Pan);

// Architecture reference v1.0, chapter 4. Accepted registers and sample-active
// parameters are distinct. A command snapshots its selected voice and pitch.
public sealed class AudioDevice : ISystemDevice
{
    public const int SampleRate = 48000, PhaseMask = 0xFFFFFF;
    // 1024 entries rounded to nearest, ties away from zero (manual p14).
    private static readonly short[] sine =
    [
        0, 201, 402, 603, 804, 1005, 1206, 1407, 1608, 1809, 2009, 2210, 2410, 2611, 2811, 3012,
        3212, 3412, 3612, 3811, 4011, 4210, 4410, 4609, 4808, 5007, 5205, 5404, 5602, 5800, 5998, 6195,
        6393, 6590, 6786, 6983, 7179, 7375, 7571, 7767, 7962, 8157, 8351, 8545, 8739, 8933, 9126, 9319,
        9512, 9704, 9896, 10087, 10278, 10469, 10659, 10849, 11039, 11228, 11417, 11605, 11793, 11980, 12167, 12353,
        12539, 12725, 12910, 13094, 13279, 13462, 13645, 13828, 14010, 14191, 14372, 14553, 14732, 14912, 15090, 15269,
        15446, 15623, 15800, 15976, 16151, 16325, 16499, 16673, 16846, 17018, 17189, 17360, 17530, 17700, 17869, 18037,
        18204, 18371, 18537, 18703, 18868, 19032, 19195, 19357, 19519, 19680, 19841, 20000, 20159, 20317, 20475, 20631,
        20787, 20942, 21096, 21250, 21403, 21554, 21705, 21856, 22005, 22154, 22301, 22448, 22594, 22739, 22884, 23027,
        23170, 23311, 23452, 23592, 23731, 23870, 24007, 24143, 24279, 24413, 24547, 24680, 24811, 24942, 25072, 25201,
        25329, 25456, 25582, 25708, 25832, 25955, 26077, 26198, 26319, 26438, 26556, 26674, 26790, 26905, 27019, 27133,
        27245, 27356, 27466, 27575, 27683, 27790, 27896, 28001, 28105, 28208, 28310, 28411, 28510, 28609, 28706, 28803,
        28898, 28992, 29085, 29177, 29268, 29358, 29447, 29534, 29621, 29706, 29791, 29874, 29956, 30037, 30117, 30195,
        30273, 30349, 30424, 30498, 30571, 30643, 30714, 30783, 30852, 30919, 30985, 31050, 31113, 31176, 31237, 31297,
        31356, 31414, 31470, 31526, 31580, 31633, 31685, 31736, 31785, 31833, 31880, 31926, 31971, 32014, 32057, 32098,
        32137, 32176, 32213, 32250, 32285, 32318, 32351, 32382, 32412, 32441, 32469, 32495, 32521, 32545, 32567, 32589,
        32609, 32628, 32646, 32663, 32678, 32692, 32705, 32717, 32728, 32737, 32745, 32752, 32757, 32761, 32765, 32766,
        32767, 32766, 32765, 32761, 32757, 32752, 32745, 32737, 32728, 32717, 32705, 32692, 32678, 32663, 32646, 32628,
        32609, 32589, 32567, 32545, 32521, 32495, 32469, 32441, 32412, 32382, 32351, 32318, 32285, 32250, 32213, 32176,
        32137, 32098, 32057, 32014, 31971, 31926, 31880, 31833, 31785, 31736, 31685, 31633, 31580, 31526, 31470, 31414,
        31356, 31297, 31237, 31176, 31113, 31050, 30985, 30919, 30852, 30783, 30714, 30643, 30571, 30498, 30424, 30349,
        30273, 30195, 30117, 30037, 29956, 29874, 29791, 29706, 29621, 29534, 29447, 29358, 29268, 29177, 29085, 28992,
        28898, 28803, 28706, 28609, 28510, 28411, 28310, 28208, 28105, 28001, 27896, 27790, 27683, 27575, 27466, 27356,
        27245, 27133, 27019, 26905, 26790, 26674, 26556, 26438, 26319, 26198, 26077, 25955, 25832, 25708, 25582, 25456,
        25329, 25201, 25072, 24942, 24811, 24680, 24547, 24413, 24279, 24143, 24007, 23870, 23731, 23592, 23452, 23311,
        23170, 23027, 22884, 22739, 22594, 22448, 22301, 22154, 22005, 21856, 21705, 21554, 21403, 21250, 21096, 20942,
        20787, 20631, 20475, 20317, 20159, 20000, 19841, 19680, 19519, 19357, 19195, 19032, 18868, 18703, 18537, 18371,
        18204, 18037, 17869, 17700, 17530, 17360, 17189, 17018, 16846, 16673, 16499, 16325, 16151, 15976, 15800, 15623,
        15446, 15269, 15090, 14912, 14732, 14553, 14372, 14191, 14010, 13828, 13645, 13462, 13279, 13094, 12910, 12725,
        12539, 12353, 12167, 11980, 11793, 11605, 11417, 11228, 11039, 10849, 10659, 10469, 10278, 10087, 9896, 9704,
        9512, 9319, 9126, 8933, 8739, 8545, 8351, 8157, 7962, 7767, 7571, 7375, 7179, 6983, 6786, 6590,
        6393, 6195, 5998, 5800, 5602, 5404, 5205, 5007, 4808, 4609, 4410, 4210, 4011, 3811, 3612, 3412,
        3212, 3012, 2811, 2611, 2410, 2210, 2009, 1809, 1608, 1407, 1206, 1005, 804, 603, 402, 201,
        0, -201, -402, -603, -804, -1005, -1206, -1407, -1608, -1809, -2009, -2210, -2410, -2611, -2811, -3012,
        -3212, -3412, -3612, -3811, -4011, -4210, -4410, -4609, -4808, -5007, -5205, -5404, -5602, -5800, -5998, -6195,
        -6393, -6590, -6786, -6983, -7179, -7375, -7571, -7767, -7962, -8157, -8351, -8545, -8739, -8933, -9126, -9319,
        -9512, -9704, -9896, -10087, -10278, -10469, -10659, -10849, -11039, -11228, -11417, -11605, -11793, -11980, -12167, -12353,
        -12539, -12725, -12910, -13094, -13279, -13462, -13645, -13828, -14010, -14191, -14372, -14553, -14732, -14912, -15090, -15269,
        -15446, -15623, -15800, -15976, -16151, -16325, -16499, -16673, -16846, -17018, -17189, -17360, -17530, -17700, -17869, -18037,
        -18204, -18371, -18537, -18703, -18868, -19032, -19195, -19357, -19519, -19680, -19841, -20000, -20159, -20317, -20475, -20631,
        -20787, -20942, -21096, -21250, -21403, -21554, -21705, -21856, -22005, -22154, -22301, -22448, -22594, -22739, -22884, -23027,
        -23170, -23311, -23452, -23592, -23731, -23870, -24007, -24143, -24279, -24413, -24547, -24680, -24811, -24942, -25072, -25201,
        -25329, -25456, -25582, -25708, -25832, -25955, -26077, -26198, -26319, -26438, -26556, -26674, -26790, -26905, -27019, -27133,
        -27245, -27356, -27466, -27575, -27683, -27790, -27896, -28001, -28105, -28208, -28310, -28411, -28510, -28609, -28706, -28803,
        -28898, -28992, -29085, -29177, -29268, -29358, -29447, -29534, -29621, -29706, -29791, -29874, -29956, -30037, -30117, -30195,
        -30273, -30349, -30424, -30498, -30571, -30643, -30714, -30783, -30852, -30919, -30985, -31050, -31113, -31176, -31237, -31297,
        -31356, -31414, -31470, -31526, -31580, -31633, -31685, -31736, -31785, -31833, -31880, -31926, -31971, -32014, -32057, -32098,
        -32137, -32176, -32213, -32250, -32285, -32318, -32351, -32382, -32412, -32441, -32469, -32495, -32521, -32545, -32567, -32589,
        -32609, -32628, -32646, -32663, -32678, -32692, -32705, -32717, -32728, -32737, -32745, -32752, -32757, -32761, -32765, -32766,
        -32767, -32766, -32765, -32761, -32757, -32752, -32745, -32737, -32728, -32717, -32705, -32692, -32678, -32663, -32646, -32628,
        -32609, -32589, -32567, -32545, -32521, -32495, -32469, -32441, -32412, -32382, -32351, -32318, -32285, -32250, -32213, -32176,
        -32137, -32098, -32057, -32014, -31971, -31926, -31880, -31833, -31785, -31736, -31685, -31633, -31580, -31526, -31470, -31414,
        -31356, -31297, -31237, -31176, -31113, -31050, -30985, -30919, -30852, -30783, -30714, -30643, -30571, -30498, -30424, -30349,
        -30273, -30195, -30117, -30037, -29956, -29874, -29791, -29706, -29621, -29534, -29447, -29358, -29268, -29177, -29085, -28992,
        -28898, -28803, -28706, -28609, -28510, -28411, -28310, -28208, -28105, -28001, -27896, -27790, -27683, -27575, -27466, -27356,
        -27245, -27133, -27019, -26905, -26790, -26674, -26556, -26438, -26319, -26198, -26077, -25955, -25832, -25708, -25582, -25456,
        -25329, -25201, -25072, -24942, -24811, -24680, -24547, -24413, -24279, -24143, -24007, -23870, -23731, -23592, -23452, -23311,
        -23170, -23027, -22884, -22739, -22594, -22448, -22301, -22154, -22005, -21856, -21705, -21554, -21403, -21250, -21096, -20942,
        -20787, -20631, -20475, -20317, -20159, -20000, -19841, -19680, -19519, -19357, -19195, -19032, -18868, -18703, -18537, -18371,
        -18204, -18037, -17869, -17700, -17530, -17360, -17189, -17018, -16846, -16673, -16499, -16325, -16151, -15976, -15800, -15623,
        -15446, -15269, -15090, -14912, -14732, -14553, -14372, -14191, -14010, -13828, -13645, -13462, -13279, -13094, -12910, -12725,
        -12539, -12353, -12167, -11980, -11793, -11605, -11417, -11228, -11039, -10849, -10659, -10469, -10278, -10087, -9896, -9704,
        -9512, -9319, -9126, -8933, -8739, -8545, -8351, -8157, -7962, -7767, -7571, -7375, -7179, -6983, -6786, -6590,
        -6393, -6195, -5998, -5800, -5602, -5404, -5205, -5007, -4808, -4609, -4410, -4210, -4011, -3811, -3612, -3412,
        -3212, -3012, -2811, -2611, -2410, -2210, -2009, -1809, -1608, -1407, -1206, -1005, -804, -603, -402, -201,
    ];
    private sealed class Envelope
    {
        public EnvelopeStage Stage;
        public int Value;
        private int start, target, duration, elapsed;
        public bool Active => Stage != EnvelopeStage.Off;
        public void Stop(){Stage=EnvelopeStage.Off;Value=start=target=duration=elapsed=0;}
        public void On(ReadOnlySpan<byte> p)=>Enter(EnvelopeStage.Attack,0,65535,p[0]*384,p);
        public void Off(ReadOnlySpan<byte> p){if(Active)Enter(EnvelopeStage.Release,Value,0,p[3]*384,p);}
        private void Enter(EnvelopeStage stage,int a,int b,int n,ReadOnlySpan<byte> p)
        {
            Stage=stage;start=a;target=b;duration=n;elapsed=0;Value=a;
            if(n==0){Value=b;Next(p);}
        }
        private void Next(ReadOnlySpan<byte> p)
        {
            switch(Stage)
            {
                case EnvelopeStage.Attack:Enter(EnvelopeStage.Decay,65535,p[2]*257,p[1]*384,p);break;
                case EnvelopeStage.Decay:Stage=EnvelopeStage.Sustain;Value=p[2]*257;break;
                case EnvelopeStage.Release:Stop();break;
            }
        }
        public void Prepare(ReadOnlySpan<byte> p){if(Stage==EnvelopeStage.Sustain)Value=p[2]*257;}
        public void Advance(ReadOnlySpan<byte> p)
        {
            if(Stage is EnvelopeStage.Off or EnvelopeStage.Sustain)return;
            elapsed++;
            Value=start+(int)((long)(target-start)*elapsed/duration);
            if(elapsed==duration)Next(p);
        }
    }
    private sealed class Voice
    {
        // register indices 0x10..0x22 (command slot unused)
        public readonly byte[] Shadow=new byte[19], Live=new byte[19];
        public readonly Envelope Mod=new(), Car=new();
        public int Increment, ModPhase, CarPhase;
        public bool Active=>Mod.Active||Car.Active;
        public void Reset()
        {
            Array.Clear(Shadow);Shadow[6]=128;Shadow[7]=16;Shadow[9]=255;
            Shadow[12]=255;Shadow[14]=255;Shadow[17]=255;
            Shadow.CopyTo(Live,0);Increment=ModPhase=CarPhase=0;Mod.Stop();Car.Stop();
        }
        public void Command(byte command,int staged)
        {
            if((command&1)!=0)Increment=Math.Min(staged,0x7FFFFF);
            if((command&8)!=0){Mod.Stop();Car.Stop();}
            else if((command&4)!=0){Mod.Off(Live.AsSpan(10,4));Car.Off(Live.AsSpan(15,4));}
            else if((command&2)!=0){ModPhase=CarPhase=0;Mod.On(Live.AsSpan(10,4));Car.On(Live.AsSpan(15,4));}
        }
        public int Sample()
        {
            if(!Active)return 0;
            var mp=Live.AsSpan(10,4);var cp=Live.AsSpan(15,4);
            Mod.Prepare(mp);Car.Prepare(cp);
            int m=Gain(EnvGain(Sin(ModPhase),Mod.Value),Live[9]);
            int c=Gain(EnvGain(Sin(CarPhase+((Live[4]&1)==0?4*Live[8]*m:0)),Car.Value),Live[14]);
            int v=Gain((Live[4]&1)==0?c:(c+m)/2,Live[5]);
            ModPhase=(ModPhase+(int)(((long)Increment*Live[7])>>4))&PhaseMask;
            CarPhase=(CarPhase+Increment)&PhaseMask;
            Mod.Advance(mp);Car.Advance(cp);
            return v;
        }
    }
    private readonly record struct Pending(int Voice,int Register,byte Value,int Pitch);
    private readonly Voice[] voices=Enumerable.Range(0,8).Select(_=>new Voice()).ToArray();
    private readonly Queue<Pending> pending=new();
    private readonly byte[] noiseShadow=new byte[7],noiseLive=new byte[7];
    private readonly Envelope noiseEnvelope=new();
    private int lfsr=0x7FFF,divider;
    private byte selector,control,master,liveControl,liveMaster;
    public ulong Samples {get;private set;}
    public StereoSample LastSample {get;private set;}
    public int NoiseLfsr=>lfsr;
    public OperatorState NoiseState=>new(0,noiseEnvelope.Value,noiseEnvelope.Stage);
    // Host-only monitor mask. Does not affect guest PCM or register state.
    public int MonitorMask {get;set;}=0x1FF;
    public event Action<StereoSample>? SampleProduced;
    public event Action<StereoSample>? MonitorSampleProduced;
    public event Action? ResetCompleted;
    public AudioDevice()=>Reset(true);
    public static ReadOnlySpan<short> SineTable=>sine;
    private static int Sin(int phase)=>sine[(phase&PhaseMask)>>14];
    private static int Gain(int x,int g)=>x*g/255;
    private static int EnvGain(int x,int e)=>(int)((long)x*e/65535);
    private static int Pitch(byte[] r)=>r[0]|r[1]<<8|r[2]<<16;
    public VoiceState InspectVoice(int i)
    {
        var v=voices[i];return new(Pitch(v.Shadow),v.Increment,new(v.ModPhase,v.Mod.Value,v.Mod.Stage),
            new(v.CarPhase,v.Car.Value,v.Car.Stage),v.Live[7],v.Live[8],v.Live[4],v.Live[5],v.Live[6]);
    }
    public void Reset(bool cold)
    {
        foreach(var v in voices)v.Reset();pending.Clear();Array.Clear(noiseShadow);
        noiseShadow[2]=128;noiseShadow[5]=255;noiseShadow.CopyTo(noiseLive,0);
        noiseEnvelope.Stop();lfsr=0x7FFF;divider=0;selector=control=liveControl=0;master=liveMaster=255;
        Samples=0;LastSample=default;ResetCompleted?.Invoke();
    }
    public byte Peek(ushort address)=>address switch
    {
        0=>control,1=>master,2=>selector,3=>ActiveMask(),
        >=0x10 and <=0x22 when address!=0x13=>voices[selector].Shadow[address-0x10],
        >=0x30 and <=0x36=>noiseShadow[address-0x30],_=>0xFF
    };
    public byte Read(ushort address)=>Peek(address);
    private byte ActiveMask(){int result=0;for(int i=0;i<8;i++)if(voices[i].Active)result|=1<<i;return (byte)result;}
    public void Write(ushort address,byte value)
    {
        if(address==2){selector=(byte)(value&7);return;}
        if(address==0){control=(byte)(value&1);pending.Enqueue(new(-1,0,control,0));return;}
        if(address==1){master=value;pending.Enqueue(new(-1,1,value,0));return;}
        if(address is >=0x10 and <=0x22)
        {
            var v=voices[selector];int r=address-0x10;
            if(r==3){pending.Enqueue(new(selector,address,(byte)(value&15),Pitch(v.Shadow)));return;}
            if(r==4)value=(byte)(value&1);
            v.Shadow[r]=value;
            if(r>=4)pending.Enqueue(new(selector,address,value,0)); // pitch only affects synthesis on commit
        }
        else if(address is >=0x30 and <=0x37)
        {
            if(address!=0x37)noiseShadow[address-0x30]=value;
            pending.Enqueue(new(-1,address,value,0));
        }
    }
    private void Apply(Pending p)
    {
        if(p.Voice>=0)
        {
            var v=voices[p.Voice];
            if(p.Register==0x13)v.Command(p.Value,p.Pitch);else v.Live[p.Register-0x10]=p.Value;
        }
        else if(p.Register==0)liveControl=p.Value;
        else if(p.Register==1)liveMaster=p.Value;
        else if(p.Register==0x37)
        {
            if((p.Value&8)!=0)noiseEnvelope.Stop();
            else if((p.Value&4)!=0)noiseEnvelope.Off(noiseLive.AsSpan(3,4));
            else if((p.Value&2)!=0){lfsr=0x7FFF;divider=0;noiseEnvelope.On(noiseLive.AsSpan(3,4));}
        }
        else
        {
            if(p.Register==0x30&&noiseLive[0]!=p.Value)divider=0;
            noiseLive[p.Register-0x30]=p.Value;
        }
    }
    private StereoSample Mix(int left,int right)=>liveControl==0?default:
        new((short)Math.Clamp(Gain(left/8,liveMaster),-32768,32767),(short)Math.Clamp(Gain(right/8,liveMaster),-32768,32767));
    public StereoSample GenerateSample()
    {
        while(pending.TryDequeue(out var p))Apply(p);
        int left=0,right=0,monitorL=0,monitorR=0;
        void Add(int v,int pan,int bit)
        {
            int l=v*(255-pan)/255,r=v*pan/255;left+=l;right+=r;
            if((MonitorMask&(1<<bit))!=0){monitorL+=l;monitorR+=r;}
        }
        for(int i=0;i<8;i++)Add(voices[i].Sample(),voices[i].Live[6],i);
        var np=noiseLive.AsSpan(3,4);noiseEnvelope.Prepare(np);
        Add(Gain(EnvGain((lfsr&1)!=0?32767:-32767,noiseEnvelope.Value),noiseLive[1]),noiseLive[2],8);
        if(++divider==noiseLive[0]+1){divider=0;lfsr=(lfsr>>1)|(((lfsr^(lfsr>>1))&1)<<14);}
        noiseEnvelope.Advance(np);
        LastSample=Mix(left,right);Samples++;
        SampleProduced?.Invoke(LastSample);MonitorSampleProduced?.Invoke(Mix(monitorL,monitorR));
        return LastSample;
    }
    public void AdvanceSamples(ulong count){for(ulong i=0;i<count;i++)GenerateSample();}
}
