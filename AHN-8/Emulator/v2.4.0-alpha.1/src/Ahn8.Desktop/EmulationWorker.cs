using System.Diagnostics;
using System.Runtime.InteropServices;

namespace Ahn8.Studio;

internal enum WorkerResult { Running, Paused, Breakpoint, Halt, Fault, Error }

// Normal Computer execution is independent of the UI dispatcher and of
// the audio driver's clock. Only accepted virtual cycles advance devices.
internal sealed class EmulationWorker : IDisposable
{
    private readonly Machine machine;
    private readonly Thread thread;
    private readonly Action<EmulationWorker>? notify;
    private volatile bool stop,realTime,keepHalt;
    private volatile int rate;
    private volatile WorkerResult result=WorkerResult.Running;
    private string? error;
    private int notificationPending;
    internal WorkerResult Result=>result;
    internal string? Error=>error;
    [DllImport("winmm.dll")] private static extern uint timeBeginPeriod(uint period);
    [DllImport("winmm.dll")] private static extern uint timeEndPeriod(uint period);
    internal EmulationWorker(Machine machine,int rate,bool realTime,bool keepHalt,Action<EmulationWorker>? notify=null,bool trace=true)
    {
        this.machine=machine;this.notify=notify;Configure(rate,realTime,keepHalt);
        machine.BeginWorker(trace);
        thread=new Thread(Run){IsBackground=true,Name="AHN-8 emulator"};
        thread.Start();
    }
    internal void Configure(int eventsPerSecond,bool pace,bool continueHalt)
    {rate=eventsPerSecond;realTime=pace;keepHalt=continueHalt;}
    // At most one outstanding UI message: a busy renderer never accumulates
    // a backlog of refresh requests. Terminal state is published the same way.
    private void Notify()
    {if(notify!=null&&Interlocked.Exchange(ref notificationPending,1)==0)notify(this);}
    internal void AcknowledgeNotification()=>Interlocked.Exchange(ref notificationPending,0);
    private void Run()
    {
        bool highRes=false;
        try
        {
            if(OperatingSystem.IsWindows())highRes=timeBeginPeriod(1)==0;
            var system=machine.Computer!;
            long last=Stopwatch.GetTimestamp(),notificationTick=last;
            double credit=1;
            int previousRate=-1;bool previousPace=false;
            while(!stop)
            {
                int r=rate;bool pace=r==0&&realTime;
                long now=Stopwatch.GetTimestamp();
                if(now-notificationTick>=Stopwatch.Frequency/60){notificationTick=now;Notify();}
                if(r!=previousRate||pace!=previousPace){credit=1;last=now;previousRate=r;previousPace=pace;}
                int perSecond=pace?Computer.ClockHz:r;
                if(perSecond>0)
                    credit=Math.Min(credit+Math.Max(0,(now-last)/(double)Stopwatch.Frequency)*perSecond,Math.Max(1,perSecond*0.1));
                last=now;
                if(perSecond>0&&credit<1){Thread.Sleep(1);continue;}
                // Short bursts bound pause/inspection latency. Never hold the
                // machine gate during waiting or dispatcher work.
                lock(machine.Gate)
                {
                    for(int i=0;i<256&&!stop&&(perSecond==0||credit>=1);i++)
                    {
                        if(machine.BreakHere()){result=WorkerResult.Breakpoint;return;}
                        ulong before=system.Cycles;
                        machine.Advance();
                        if(perSecond>0)credit-=pace?Math.Max(1,system.Cycles-before):1;
                        if(machine.Cpu.State.Mode==CpuMode.Illegal){result=WorkerResult.Fault;return;}
                        if(machine.Cpu.State.Mode==CpuMode.Halt&&!keepHalt&&!machine.WakePossible)
                        {result=WorkerResult.Halt;return;}
                    }
                }
                // Yield CPU in turbo mode, without sleeping or dropping cycles.
                Thread.Yield();
            }
            result=WorkerResult.Paused;
        }
        catch(Exception ex){error=ex.ToString();result=WorkerResult.Error;}
        finally {if(highRes)timeEndPeriod(1);if(!stop&&result!=WorkerResult.Running)Notify();}
    }
    public void Dispose()
    {
        stop=true;thread.Join();machine.EndWorker();
    }
}
