using Ahn8;
using Ahn8.Assembly;
using Ahn8.Studio;
using System.Diagnostics;
using System.Security.Cryptography;

internal static class WorkerTests
{
    static void Check(bool yes,string message){if(!yes)throw new Exception(message);}
    internal static void Run()
    {
        var ring=new MonitorRing(3);
        for(short i=1;i<=5;i++)ring.Push(new StereoSample(i,(short)-i));
        short[] pcm=new short[6];
        Check(ring.Dropped==2&&ring.TryRead(pcm)&&pcm.SequenceEqual(new short[]{3,-3,4,-4,5,-5})&&ring.Count==0,"Monitor overflow FIFO");
        ring.Push(new StereoSample(6,7));Check(!ring.TryRead(pcm)&&ring.Count==1,"Monitor partial read preserves sample");
        ring.Clear(true);Check(ring.Count==0&&ring.Dropped==0,"Monitor reset");
        var concurrent=new MonitorRing(512);
        var producer=Task.Run(()=>{for(int i=0;i<40000;i++)concurrent.Push(new StereoSample(123,-123));});
        var scratch=new short[64];long consumed=0;
        while(!producer.IsCompleted||concurrent.Count>=32)
        {
            if(concurrent.TryRead(scratch)){for(int i=0;i<64;i+=2)Check(scratch[i]==123&&scratch[i+1]==-123,"Concurrent PCM coherence");consumed+=32;}
            else Thread.Yield();
        }
        producer.GetAwaiter().GetResult();
        Check(consumed+concurrent.Count+concurrent.Dropped==40000,"Concurrent PCM accounting");
        Console.WriteLine("PASS  bounded audio monitor FIFO, overflow, clear, concurrent sample integrity and accounting");
        var m=new Machine();m.SelectProfile(true);
        var spin=Assembler.Assemble(".org 0\n.word start,0,0\n.org 0x1000\nstart:\n NOP\n JR start\n");
        m.Load(spin.Image,true);m.Breaks.Add(0x1001);
        using(var worker=new EmulationWorker(m,0,true,false))
        {
            Check(SpinWait.SpinUntil(()=>worker.Result!=WorkerResult.Running,3000)&&worker.Result==WorkerResult.Breakpoint,"Worker stops at breakpoint");
            m.CaptureView();Check(m.State.PC==0x1001,"Exact breakpoint PC");
        }
        m.Breaks.Clear();
        using(var worker=new EmulationWorker(m,0,true,false)){Thread.Sleep(100);m.CaptureView();Check(m.Cycles>1000,"Worker progress independent of dispatcher");}
        ulong paused=m.Cycles;Thread.Sleep(30);Check(m.Cycles==paused,"Pause joins worker and freezes devices");
        Console.WriteLine("PASS  worker breakpoint, independent execution, coherent snapshot and joined pause");
        var asm=typeof(MainWindow).Assembly.GetManifestResourceNames().Single(x=>x.EndsWith("neon-orbit.asm",StringComparison.OrdinalIgnoreCase));
        using var source=new StreamReader(typeof(MainWindow).Assembly.GetManifestResourceStream(asm)!);
        m.Load(Assembler.Assemble(source.ReadToEnd()).Image,true);
        using var mem=new MemoryStream();
        uint frames;var timer=Stopwatch.StartNew();
        using(var recorder=new WavRecorder(mem))
        {
            m.Computer!.Audio.SampleProduced+=recorder.Write;
            using(var worker=new EmulationWorker(m,0,true,false))
            {
                while(worker.Result==WorkerResult.Running&&timer.Elapsed.TotalSeconds<45){Thread.Sleep(100);m.CaptureView();}
                Check(worker.Result==WorkerResult.Halt,$"Real-time Neon Orbit reached HALT: {worker.Result} {worker.Error}");
            }
            m.Computer.Audio.SampleProduced-=recorder.Write;
            frames=recorder.Frames;
        }
        timer.Stop();
        string sha=Convert.ToHexString(SHA256.HashData(mem.ToArray())).ToLowerInvariant();
        Console.WriteLine($"NEON: cycles={m.Cycles} stereo_frames={frames} elapsed={timer.Elapsed.TotalSeconds:F3}s, effective={m.Cycles/timer.Elapsed.TotalSeconds/1e6:F3} MHz, WAV_SHA256={sha}");
        Check(m.Cycles==66193315&&frames==794319&&sha=="731ca82da892a5fe25519efb20ae8ed8d3c9a70dbf200418e53f1db7aabeaa8a","Neon Orbit must match alpha.3 cycle count and WAV bit-for-bit");
        Console.WriteLine("PASS  mixed graphics/audio real-time execution preserves alpha.3 guest PCM exactly");
    }
}
