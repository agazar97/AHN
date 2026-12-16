using System.Runtime.InteropServices;

namespace Ahn8.Studio;

// Native Windows playback. Fixed queue; never waits for the audio device and
// never drives virtual time. Excess monitor frames are dropped, not guest PCM.
internal sealed class AudioOutput : IDisposable
{
    private const int Frames=480, Buffers=6;
    [StructLayout(LayoutKind.Sequential, Pack=2)]
    private struct WaveFormat
    {
        public ushort Format,Channels;
        public uint Rate,BytesPerSecond;
        public ushort Align,Bits,Extra;
    }
    [StructLayout(LayoutKind.Sequential)]
    private struct WaveHeader
    {
        public IntPtr Data;
        public uint Length,Recorded;
        public UIntPtr User;
        public uint Flags,Loops;
        public IntPtr Next;
        public UIntPtr Reserved;
    }
    [DllImport("winmm.dll")] private static extern uint waveOutOpen(out IntPtr h,uint device,ref WaveFormat format,IntPtr callback,IntPtr instance,uint flags);
    [DllImport("winmm.dll")] private static extern uint waveOutPrepareHeader(IntPtr h,IntPtr header,uint size);
    [DllImport("winmm.dll")] private static extern uint waveOutWrite(IntPtr h,IntPtr header,uint size);
    [DllImport("winmm.dll")] private static extern uint waveOutUnprepareHeader(IntPtr h,IntPtr header,uint size);
    [DllImport("winmm.dll")] private static extern uint waveOutReset(IntPtr h);
    [DllImport("winmm.dll")] private static extern uint waveOutClose(IntPtr h);
    private sealed class Slot
    {
        public IntPtr Data,Header;
        public bool Prepared,Submitted;
    }
    private readonly Slot[] slots=Enumerable.Range(0,Buffers).Select(_=>new Slot()).ToArray();
    private readonly short[] staging=new short[Frames*2];
    private static readonly uint HeaderSize=(uint)Marshal.SizeOf<WaveHeader>();
    private int index;
    private IntPtr handle;
    public long DroppedFrames {get;private set;}
    public bool IsOpen=>handle!=IntPtr.Zero;
    public string Open()
    {
        if(IsOpen)return "Playback enabled";
        if(!OperatingSystem.IsWindows())return "Live playback currently requires Windows; WAV recording works on all platforms.";
        var f=new WaveFormat{Format=1,Channels=2,Rate=48000,BytesPerSecond=192000,Align=4,Bits=16,Extra=0};
        uint err=waveOutOpen(out handle,uint.MaxValue,ref f,IntPtr.Zero,IntPtr.Zero,0);
        if(err!=0){handle=IntPtr.Zero;return $"Audio device unavailable (MMRESULT {err}).";}
        try
        {
            foreach(var s in slots)
            {
                s.Data=Marshal.AllocHGlobal(Frames*4);s.Header=Marshal.AllocHGlobal((int)HeaderSize);
                Marshal.StructureToPtr(new WaveHeader{Data=s.Data,Length=Frames*4,Recorded=0,User=UIntPtr.Zero,Flags=0,Loops=0,Next=IntPtr.Zero,Reserved=UIntPtr.Zero},s.Header,false);
                err=waveOutPrepareHeader(handle,s.Header,HeaderSize);
                if(err!=0)throw new InvalidOperationException($"Prepare audio buffer: {err}");
                s.Prepared=true;
            }
            DroppedFrames=0;return "Playback enabled";
        }
        catch(Exception ex){Dispose();return ex.Message;}
    }
    public void Push(StereoSample sample)
    {
        if(!IsOpen)return;
        staging[index++]=sample.Left;staging[index++]=sample.Right;
        if(index<staging.Length)return;
        index=0;
        var slot=slots.FirstOrDefault(s=>!s.Submitted||(Marshal.PtrToStructure<WaveHeader>(s.Header).Flags&1)!=0);
        if(slot==null){DroppedFrames+=Frames;return;}
        Marshal.Copy(staging,0,slot.Data,staging.Length);
        if(waveOutWrite(handle,slot.Header,HeaderSize)==0)slot.Submitted=true;
        else DroppedFrames+=Frames;
    }
    public void Flush()
    {
        index=0;
        if(IsOpen&&waveOutReset(handle)==0)foreach(var s in slots)s.Submitted=false;
    }
    public void Dispose()
    {
        Flush();
        foreach(var s in slots)
        {
            if(s.Prepared&&waveOutUnprepareHeader(handle,s.Header,HeaderSize)!=0)continue; // do not free driver-owned memory
            if(s.Header!=IntPtr.Zero)Marshal.FreeHGlobal(s.Header);
            if(s.Data!=IntPtr.Zero)Marshal.FreeHGlobal(s.Data);
            s.Header=s.Data=IntPtr.Zero;s.Prepared=s.Submitted=false;
        }
        if(IsOpen&&waveOutClose(handle)==0)handle=IntPtr.Zero;
    }
}
