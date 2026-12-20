namespace Ahn8;

// Architecture Reference Manual v1.0, chapter 5 (F300-F37F).
public readonly record struct TimerState(byte Control, byte Prescale, ushort StagedReload,
    ushort CommittedReload, ushort Count, int ActivePrescaler, int Phase, bool Expired)
{
    public bool Running => (Control & 1) != 0;
    public bool Request => Expired && (Control & 4) != 0;
}
public sealed class TimerDevice : ISystemDevice
{
    private sealed class Counter
    {
        public byte Ctrl, Prescale;
        public ushort Staged, Reload, Count, Snapshot;
        public bool Latched, Expired;
        public int Active = 1, Phase;
        public bool Running => (Ctrl & 1) != 0;
        public bool Request => Expired && (Ctrl & 4) != 0;
        public void Start() { Count=Reload;Active=Divisors[Prescale];Phase=0;Ctrl|=1; }
        public void Stop() => Ctrl=(byte)(Ctrl&6);
        public void Advance(ulong ticks)
        {
            if(!Running||ticks==0)return;
            // Countdown to expiration (inclusive of the COUNT=0 tick).
            ulong until=(ulong)(Count+1)*(uint)Active-(uint)Phase;
            if(ticks<until)
            {
                ulong n=ticks+(uint)Phase;
                Count=(ushort)(Count-n/(uint)Active);
                Phase=(int)(n%(uint)Active);
                return;
            }
            ticks-=until;Count=0;Phase=0;Expired=true;
            if((Ctrl&2)==0){Stop();return;}
            // Periodic reload takes the latest committed parameters. Multiple
            // expirations coalesce, permitting exact bulk advancement.
            Count=Reload;Active=Divisors[Prescale];
            ulong period=(ulong)(Count+1)*(uint)Active;
            ticks%=period;
            Count=(ushort)(Count-ticks/(uint)Active);
            Phase=(int)(ticks%(uint)Active);
        }
    }
    private static readonly int[] Divisors=[1,10,100,1000,10000];
    private readonly Counter[] timers=[new(),new(),new(),new()];
    private uint millis,snapshot;
    private int millisPhase;
    private bool millisLatched;
    public uint Millis=>millis;
    public ushort Requests
    {
        get
        {
            int bits=0;for(int i=0;i<4;i++)if(timers[i].Request)bits|=2<<i;
            return (ushort)bits;
        }
    }
    public TimerState Inspect(int index)
    {
        var t=timers[index];
        return new(t.Ctrl,t.Prescale,t.Staged,t.Reload,t.Count,t.Active,t.Phase,t.Expired);
    }
    public void Reset(bool cold)
    {
        for(int i=0;i<4;i++)timers[i]=new();
        millis=snapshot=0;millisPhase=0;millisLatched=false;
    }
    public void AdvanceTicks(ulong ticks)
    {
        ulong whole=ticks/1000;int rest=(int)(ticks%1000)+millisPhase;
        millis=unchecked(millis+(uint)whole+(uint)(rest/1000));
        millisPhase=rest%1000;
        foreach(var t in timers)if(t.Running)t.Advance(ticks);
    }
    private static byte Byte(uint value,int index)=>unchecked((byte)(value>>(8*index)));
    public byte Peek(ushort address)
    {
        if(address>=0x40&&address<=0x43)return Byte(millis,address-0x40);
        if(address>=0x40)return 0xFF;
        var t=timers[address>>4];
        return (address&15) switch
        {
            0=>t.Ctrl,1=>t.Prescale,2=>Byte(t.Staged,0),3=>Byte(t.Staged,1),
            4=>Byte(t.Count,0),5=>Byte(t.Count,1),
            6=>(byte)((t.Expired?1:0)|(t.Running?2:0)),_=>0xFF
        };
    }
    public byte Read(ushort address)
    {
        if(address>=0x40&&address<=0x43)
        {
            if(address==0x40){snapshot=millis;millisLatched=true;}
            byte result=Byte(millisLatched?snapshot:millis,address-0x40);
            if(address==0x43)millisLatched=false;
            return result;
        }
        if(address<0x40)
        {
            var t=timers[address>>4];
            if((address&15)==4){t.Snapshot=t.Count;t.Latched=true;return Byte(t.Snapshot,0);}
            if((address&15)==5){byte b=Byte(t.Latched?t.Snapshot:t.Count,1);t.Latched=false;return b;}
        }
        return Peek(address);
    }
    public void Write(ushort address,byte value)
    {
        if(address>=0x40)return;
        var t=timers[address>>4];
        switch(address&15)
        {
            case 0:
                bool running=t.Running;
                t.Ctrl=(byte)(value&7);
                if(!running&&t.Running)t.Start();
                break;
            case 1:t.Prescale=value<=4?value:(byte)0;break;
            case 2:t.Staged=(ushort)((t.Staged&0xFF00)|value);break;
            case 3:t.Staged=(ushort)((t.Staged&255)|(value<<8));t.Reload=t.Staged;break;
            case 6:if((value&1)!=0)t.Expired=false;break;
            case 7:if((value&2)!=0)t.Stop();else if((value&1)!=0)t.Start();break;
        }
    }
}
