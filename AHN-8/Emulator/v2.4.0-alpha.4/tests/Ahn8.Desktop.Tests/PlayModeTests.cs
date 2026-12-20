using Ahn8;
using Ahn8.Assembly;
using Ahn8.Studio;

internal static class PlayModeTests
{
    static void Check(bool ok,string detail){if(!ok)throw new Exception("Play/Debug: "+detail);}
    internal static void Run()
    {
        // Use the real Computer worker. Guest writes fixed and banked RAM, then
        // reaches an exact breakpoint after a deterministic loop.
        var asm=Assembler.Assemble("""
            .org 0
            .word start,0,0
            .org 0x1000
            start:
                LDI R0,25
                ST [0xF000],R0
                LDI R0,0x5A
                ST [0x8010],R0
                ST [0xE123],R0
                LDI16 RP1,5000
            loop:
                NOP
                DEC16 RP1
                BNE loop
            stop_point:
                HALT
            """);
        ushort stop=(ushort)asm.Symbols["stop_point"];
        (ulong Cycles,ulong Frames,ulong Retired,byte[] Registers,List<StereoSample> Pcm) Execute(bool trace)
        {
            var m=new Machine();m.SelectProfile(true);
            try
            {
                m.Load(asm.Image,true);
                byte initial=m.Peek(0x8010);
                byte initialBank=m.PeekPhysical(3,0x123,25);
                ulong retired=m.State.Retired;
                var pcm=new List<StereoSample>();
                m.Computer!.Audio.SampleProduced+=pcm.Add;
                m.Breaks.Add(stop);
                Machine.PerformanceSample sample;
                using(var w=new EmulationWorker(m,0,false,false,trace:trace))
                {
                    Check(SpinWait.SpinUntil(()=>w.Result!=WorkerResult.Running,5000)&&w.Result==WorkerResult.Breakpoint,"exact breakpoint in either mode");
                    sample=m.CapturePerformance();
                    Check(sample.Bank==25&&sample.Retired>retired&&sample.Cycles>0,"live counters independent of full snapshots");
                    if(trace)
                    {
                        m.CaptureView();
                        Check(m.History.Any()&&m.Bus.Any()&&m.State.PC==stop,"Debug updates complete view and traces");
                        Check(m.Peek(0x8010)==0x5A&&m.PeekPhysical(3,0x123,25)==0x5A,"Debug bank snapshot");
                    }
                    else
                    {
                        Check(!m.Tracing&&!m.History.Any()&&!m.Bus.Any(),"Play suspends both traces");
                        Check(m.State.Retired==retired&&m.Peek(0x8010)==initial&&m.PeekPhysical(3,0x123,25)==initialBank,"Play debugger view stays coherent and frozen");
                    }
                }
                Check(m.Tracing&&m.State.PC==stop&&m.Peek(0x8010)==0x5A&&m.PeekPhysical(3,0x123,25)==0x5A,"Pause restores actual CPU and memory inspection");
                Check(m.LastStep.Kind==StepKind.Retired,"last boundary retained with trace off");
                m.Advance();
                Check(m.State.Mode==CpuMode.Halt&&m.History.Any()&&m.Bus.Any(),"manual step after either mode restores tracing");
                return(m.Cycles,m.Frames,m.State.Retired,m.State.R.ToArray(),pcm);
            }
            finally{m.Computer!.Dispose();}
        }
        var play=Execute(false);var debug=Execute(true);
        Check(play.Cycles==debug.Cycles&&play.Frames==debug.Frames&&play.Retired==debug.Retired&&play.Registers.SequenceEqual(debug.Registers)&&play.Pcm.SequenceEqual(debug.Pcm),"same guest cycles, CPU, frame count and PCM");
        Console.WriteLine("PASS 2.3.2 Play/Debug: trace suppression, independent live counters, frozen memory view, breakpoints, pause/step, identical guest execution and PCM");
    }
}
