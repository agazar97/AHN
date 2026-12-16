namespace Ahn8;

// Reference rational scheduler. Clock domains are registered in tie-break
// order (timer, video, audio, input, storage). Rates and phase are exact
// integers; a CPU transfer is accepted at its cycle's trailing edge,
// after strictly earlier ticks, before ticks exactly on that edge.
public sealed class VirtualClock
{
    private sealed class Domain(int rate,int priority,Action<ulong> tick)
    {
        public readonly int Rate=rate, Priority=priority;
        public readonly Action<ulong> Tick=tick;
        public long Phase, Next;
    }
    private readonly List<Domain> domains=[];
    public int CpuHz {get;}
    public ulong Cycles {get;private set;}
    public VirtualClock(int cpuHz)
    {
        if(cpuHz<=0)throw new ArgumentOutOfRangeException(nameof(cpuHz));
        CpuHz=cpuHz;
    }
    public void Register(int rate,int priority,Action<ulong> tick)
    {
        ArgumentNullException.ThrowIfNull(tick);
        if(rate<=0||domains.Any(d=>d.Priority==priority))throw new ArgumentException("Unique clock priority and positive rate required.");
        if(Cycles!=0)throw new InvalidOperationException("Register domains before advancing clock.");
        domains.Add(new(rate,priority,tick));
        domains.Sort((a,b)=>a.Priority.CompareTo(b.Priority));
    }
    public void Reset(){Cycles=0;foreach(var d in domains)d.Phase=d.Next=0;}

    public void BeginCycle()
    {
        if(domains.Count==1)
        {
            var d=domains[0];
            long count=(d.Phase+d.Rate-1)/CpuHz;
            if(count>0)d.Tick((ulong)count);
            return;
        }
        foreach(var d in domains)d.Next=CpuHz-d.Phase;
        while(true)
        {
            Domain? first=null;
            foreach(var d in domains)
                if(d.Next<d.Rate&&(first==null||d.Next*first.Rate<first.Next*d.Rate))first=d;
            if(first==null)break;
            first.Tick(1);first.Next+=CpuHz;
        }
    }
    public void EndCycle()
    {
        foreach(var d in domains)
        {
            long sum=d.Phase+d.Rate;
            d.Phase=sum%CpuHz;
            if(d.Phase==0)d.Tick(1); // exact endpoint, CPU transfer already accepted
        }
        Cycles++;
    }
    public void AdvanceIdle(ulong cycles)
    {
        if(domains.Count==1)
        {
            var d=domains[0];
            // UInt128 keeps multiplication exact even across long test runs.
            UInt128 n=(UInt128)cycles*(uint)d.Rate+(ulong)d.Phase;
            ulong ticks=(ulong)(n/(uint)CpuHz);
            d.Phase=(long)(n%(uint)CpuHz);
            if(ticks>0)d.Tick(ticks);
            Cycles+=cycles;
            return;
        }
        for(ulong i=0;i<cycles;i++){BeginCycle();EndCycle();}
    }
}

internal sealed class ClockedBus(SystemBus bus,VirtualClock clock):IBus
{
    public byte Read(ushort address){clock.BeginCycle();byte value=bus.Read(address);clock.EndCycle();return value;}
    public void Write(ushort address,byte value){clock.BeginCycle();bus.Write(address,value);clock.EndCycle();}
}
