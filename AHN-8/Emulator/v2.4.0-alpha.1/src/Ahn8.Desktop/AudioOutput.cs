using System.Runtime.InteropServices;

namespace Ahn8.Studio;

// Bounded producer/consumer PCM queue. A full monitor queue discards its
// oldest sample (never changes guest samples or the recorder).
internal sealed class MonitorRing
{
    private readonly object gate=new();
    private readonly StereoSample[] samples;
    private int head,tail,count;
    private long dropped;
    internal MonitorRing(int capacity)
    {if(capacity<=0)throw new ArgumentOutOfRangeException(nameof(capacity));samples=new StereoSample[capacity];}
    internal int Count{get{lock(gate)return count;}}
    internal long Dropped{get{lock(gate)return dropped;}}
    internal void Push(StereoSample sample)
    {
        lock(gate)
        {
            if(count==samples.Length)
            {
                if(++head==samples.Length)head=0;
                count--;dropped++;
            }
            samples[tail]=sample;
            if(++tail==samples.Length)tail=0;
            count++;
        }
    }
    internal bool TryRead(short[] stereo)
    {
        if(stereo.Length%2!=0)throw new ArgumentException("Expected stereo buffer.");
        lock(gate)
        {
            int n=stereo.Length/2;if(count<n)return false;
            for(int i=0;i<n;i++)
            {
                var s=samples[head];
                if(++head==samples.Length)head=0;
                stereo[2*i]=s.Left;stereo[2*i+1]=s.Right;
            }
            count-=n;return true;
        }
    }
    internal void Clear(bool resetCounters=false){lock(gate){head=tail=count=0;if(resetCounters)dropped=0;}}
}

// A dedicated Windows playback thread owns every waveOut operation. The
// emulator producer only queues samples and never waits on the driver.
internal sealed class AudioOutput : IDisposable
{
    private const int Frames=480,Buffers=8;
    private readonly MonitorRing ring=new(24000);
    private Thread? thread;
    private volatile bool terminate,opened;
    private volatile int latencyMs=80;
    private volatile int volume=100;
    internal int Volume {get=>volume;set=>volume=Math.Clamp(value,0,100);}
    private int epoch,nativeQueued;
    private long underruns,driverDrops;
    private string status="Playback disabled";
    internal bool IsOpen=>opened;
    internal long DroppedFrames=>ring.Dropped+Interlocked.Read(ref driverDrops);
    internal long Underruns=>Interlocked.Read(ref underruns);
    internal int BufferedFrames=>ring.Count+Volatile.Read(ref nativeQueued)*Frames;
    internal string Status=>Volatile.Read(ref status);
    internal int LatencyMs
    {
        get=>latencyMs;
        set{if(value is not (40 or 80 or 120 or 200))throw new ArgumentOutOfRangeException(nameof(value));latencyMs=value;Flush();}
    }
    [StructLayout(LayoutKind.Sequential, Pack=2)]
    private struct WaveFormat{public ushort Format,Channels;public uint Rate,BytesPerSecond;public ushort Align,Bits,Extra;}
    [StructLayout(LayoutKind.Sequential)]
    private struct WaveHeader
    {
        public IntPtr Data;public uint Length,Recorded;public UIntPtr User;
        public uint Flags,Loops;public IntPtr Next;public UIntPtr Reserved;
    }
    [DllImport("winmm.dll")] private static extern uint waveOutOpen(out IntPtr h,uint device,ref WaveFormat format,IntPtr callback,IntPtr instance,uint flags);
    [DllImport("winmm.dll")] private static extern uint waveOutPrepareHeader(IntPtr h,IntPtr header,uint size);
    [DllImport("winmm.dll")] private static extern uint waveOutWrite(IntPtr h,IntPtr header,uint size);
    [DllImport("winmm.dll")] private static extern uint waveOutUnprepareHeader(IntPtr h,IntPtr header,uint size);
    [DllImport("winmm.dll")] private static extern uint waveOutReset(IntPtr h);
    [DllImport("winmm.dll")] private static extern uint waveOutClose(IntPtr h);
    private sealed class Slot{public IntPtr Data,Header;public bool Prepared,Submitted;}
    private static readonly uint HeaderSize=(uint)Marshal.SizeOf<WaveHeader>();
    internal string Open()
    {
        if(IsOpen)return Status;
        if(!OperatingSystem.IsWindows()||Environment.GetEnvironmentVariable("AHN8_DISABLE_AUDIO")=="1")return status="Live playback unavailable on this host; WAV recording is unaffected.";
        Dispose();ring.Clear(true);Interlocked.Exchange(ref underruns,0);Interlocked.Exchange(ref driverDrops,0);
        terminate=false;
        using var ready=new ManualResetEventSlim(false);
        thread=new Thread(()=>Playback(ready)){IsBackground=true,Name="AHN-8 audio output"};
        thread.Start();ready.Wait();return Status;
    }
    internal void Push(StereoSample sample){if(opened){int v=volume;ring.Push(new StereoSample((short)(sample.Left*v/100),(short)(sample.Right*v/100)));}}
    internal void Flush(){ring.Clear();Interlocked.Increment(ref epoch);}
    private void Playback(ManualResetEventSlim ready)
    {
        IntPtr handle=IntPtr.Zero;
        var slots=Enumerable.Range(0,Buffers).Select(_=>new Slot()).ToArray();
        var staging=new short[Frames*2];
        int generation=Volatile.Read(ref epoch);
        bool primed=false,signaled=false;
        try
        {
            var f=new WaveFormat{Format=1,Channels=2,Rate=48000,BytesPerSecond=192000,Align=4,Bits=16,Extra=0};
            uint err=waveOutOpen(out handle,uint.MaxValue,ref f,IntPtr.Zero,IntPtr.Zero,0);
            if(err!=0){handle=IntPtr.Zero;throw new InvalidOperationException($"Audio device unavailable (MMRESULT {err}).");}
            foreach(var s in slots)
            {
                s.Data=Marshal.AllocHGlobal(Frames*4);s.Header=Marshal.AllocHGlobal((int)HeaderSize);
                Marshal.StructureToPtr(new WaveHeader{Data=s.Data,Length=Frames*4},s.Header,false);
                err=waveOutPrepareHeader(handle,s.Header,HeaderSize);
                if(err!=0)throw new InvalidOperationException($"Prepare audio buffer: {err}");
                s.Prepared=true;
            }
            status="Playback enabled";opened=true;signaled=true;ready.Set();
            while(!terminate)
            {
                int next=Volatile.Read(ref epoch);
                if(next!=generation)
                {
                    if(waveOutReset(handle)!=0)throw new InvalidOperationException("Audio device reset failed.");
                    foreach(var s in slots)s.Submitted=false;
                    generation=next;primed=false;Volatile.Write(ref nativeQueued,0);
                }
                int queued=0;
                foreach(var s in slots)
                {
                    if(s.Submitted&&(Marshal.PtrToStructure<WaveHeader>(s.Header).Flags&1)!=0)s.Submitted=false;
                    if(s.Submitted)queued++;
                }
                int target=latencyMs*48;
                if(primed&&queued==0)
                {Interlocked.Increment(ref underruns);primed=false;}
                if(!primed&&ring.Count>=target)primed=true;
                if(primed)
                {
                    int queueTarget=Math.Min(Buffers,Math.Max(2,latencyMs/10));
                    foreach(var s in slots)
                    {
                        if(queued>=queueTarget)break;
                        if(s.Submitted)continue;
                        if(!ring.TryRead(staging))break;
                        Marshal.Copy(staging,0,s.Data,staging.Length);
                        if(waveOutWrite(handle,s.Header,HeaderSize)==0){s.Submitted=true;queued++;}
                        else Interlocked.Add(ref driverDrops,Frames);
                    }
                }
                Volatile.Write(ref nativeQueued,queued);
                Thread.Sleep(2);
            }
        }
        catch(Exception ex){status=ex.Message;}
        finally
        {
            opened=false;Volatile.Write(ref nativeQueued,0);
            // Synchronize all exit paths, including failure before open.
            // ready may already have been disposed by Open after success.
            if(!signaled)ready.Set();
            if(handle!=IntPtr.Zero)waveOutReset(handle);
            foreach(var s in slots)
            {
                if(s.Prepared&&waveOutUnprepareHeader(handle,s.Header,HeaderSize)!=0)continue;
                if(s.Header!=IntPtr.Zero)Marshal.FreeHGlobal(s.Header);
                if(s.Data!=IntPtr.Zero)Marshal.FreeHGlobal(s.Data);
            }
            if(handle!=IntPtr.Zero)waveOutClose(handle);
        }
    }
    public void Dispose()
    {
        terminate=true;opened=false;
        if(thread!=null){thread.Join();thread=null;}
        ring.Clear();status="Playback disabled";
    }
}
