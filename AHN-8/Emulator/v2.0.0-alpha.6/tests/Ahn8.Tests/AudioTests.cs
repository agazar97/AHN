using Ahn8;
using Ahn8.Assembly;
using System.Buffers.Binary;

internal static partial class Tests
{
    static void AudioTests()
    {
        var a=new AudioDevice();
        void W(int r,int v)=>a.Write((ushort)r,unchecked((byte)v));
        void Pitch(int p){W(0x10,p);W(0x11,p>>8);W(0x12,p>>16);}
        void Tone(int p=0x400000,int pan=0){W(0,1);W(0x15,255);W(0x16,pan);Pitch(p);W(0x13,3);}
        Check(a.Peek(0)==0&&a.Peek(1)==255&&a.Peek(0x16)==128&&a.Peek(0x17)==16&&a.Peek(0x19)==255&&a.Peek(0x1C)==255&&a.Peek(0x1E)==255&&a.Peek(0x21)==255&&a.Peek(0x35)==255,"APU reset defaults");
        Check(a.Peek(0x13)==255&&a.Peek(0x37)==255&&a.Peek(0xFF)==255,"write-only and reserved");
        Check(AudioDevice.SineTable.Length==1024&&AudioDevice.SineTable[0]==0&&AudioDevice.SineTable[256]==32767&&AudioDevice.SineTable[512]==0&&AudioDevice.SineTable[768]==-32767,"LUT quadrants");
        Tone();Check(a.Peek(3)==0,"commands not active until boundary");
        StereoSample[] expected=[new(0,0),new(4095,0),new(0,0),new(-4095,0)];
        Check(Enumerable.Range(0,4).Select(_=>a.GenerateSample()).SequenceEqual(expected),"APU-01 exact pure sine");
        Check(a.Peek(3)==1,"voice active");
        Pitch(153791);Check(a.InspectVoice(0).Increment==0x400000&&a.Peek(0x10)==0xBF,"APU-02 staged pitch");
        a.GenerateSample();Check(a.InspectVoice(0).Increment==0x400000,"no implicit commit");
        W(0x13,1);Pitch(0xFFFFFF);W(2,1);Pitch(123456);W(0x13,1);
        a.GenerateSample();Check(a.InspectVoice(0).Increment==153791&&a.InspectVoice(1).Increment==123456,"commit captures selected voice and staged pitch");
        W(2,0);W(0x13,1);a.GenerateSample();Check(a.InspectVoice(0).Increment==0x7FFFFF,"clamp committed frequency");
        int phase=a.InspectVoice(0).Carrier.Phase;W(0,0);Check(a.GenerateSample()==default&&a.InspectVoice(0).Carrier.Phase==((phase+0x7FFFFF)&0xFFFFFF),"APU-03 mute continues phase");
        W(0,1);W(0x13,0x0F);a.GenerateSample();Check(a.Peek(3)==0&&a.LastSample==default,"stop beats off/on, commit first");
        a.Reset(false);Tone();W(0x1F,1);W(0x20,1);W(0x21,128);W(0x22,1);
        // Above parameter writes occur after key-on; re-key captures new A.
        W(0x13,2);a.AdvanceSamples(1);
        Check(a.LastSample==default&&a.InspectVoice(0).Carrier.Amplitude==170,"attack evaluates e=0 before advancing");
        a.AdvanceSamples(383);Check(a.InspectVoice(0).Carrier.Stage==EnvelopeStage.Decay&&a.InspectVoice(0).Carrier.Amplitude==65535,"attack exactly 384 samples");
        a.AdvanceSamples(384);Check(a.InspectVoice(0).Carrier.Stage==EnvelopeStage.Sustain&&a.InspectVoice(0).Carrier.Amplitude==32896,"decay target");
        W(0x21,0);a.GenerateSample();Check(a.InspectVoice(0).Carrier.Amplitude==0&&a.Peek(3)==1,"zero sustain stays active");
        W(0x21,255);a.GenerateSample();W(0x13,4);a.AdvanceSamples(192);Check(a.InspectVoice(0).Carrier.Amplitude==32768,"release signed truncation");
        W(0x22,0);a.AdvanceSamples(191);Check(a.InspectVoice(0).Carrier.Stage==EnvelopeStage.Release,"release duration captured at entry");
        a.GenerateSample();Check(a.Peek(3)==0,"release completes");
        a.Reset(true);Tone(pan:255);W(0x14,1);W(0x17,32);a.GenerateSample();Check(a.GenerateSample()==new StereoSample(0,2047),"additive, 2:1 ratio, right pan");
        a.Reset(true);Tone();W(0x18,128);a.GenerateSample();Check(a.GenerateSample()==new StereoSample(4095,0),"FM one-turn depth wraps phase");
        a.Reset(true);W(0,1);W(0x30,1);W(0x31,255);W(0x32,0);W(0x37,2);
        Check(a.GenerateSample()==new StereoSample(4095,0)&&a.NoiseLfsr==0x7FFF,"noise initial output and divider");
        a.GenerateSample();Check(a.NoiseLfsr==0x3FFF,"noise first shift");
        a.AdvanceSamples(28);Check(a.NoiseLfsr==0x4000,"noise taps after 15 shifts");
        Check(a.GenerateSample()==new StereoSample(-4095,0),"noise negative bit");
        a.Reset(true);Tone();var raw=new List<StereoSample>();var mon=new List<StereoSample>();a.SampleProduced+=raw.Add;a.MonitorSampleProduced+=mon.Add;a.MonitorMask=0;
        a.AdvanceSamples(4);Check(raw.SequenceEqual(expected)&&mon.All(s=>s==default),"monitor mute independent of guest PCM");
        a.SampleProduced-=raw.Add;a.MonitorSampleProduced-=mon.Add;
        using var buffer=new MemoryStream();using(var wav=new WavRecorder(buffer)){foreach(var s in raw)wav.Write(s);Check(wav.Frames==4,"WAV frame count");}
        byte[] bytes=buffer.ToArray();Check(bytes.Length==60&&BinaryPrimitives.ReadUInt32LittleEndian(bytes.AsSpan(4))==52&&BinaryPrimitives.ReadUInt32LittleEndian(bytes.AsSpan(40))==16&&BinaryPrimitives.ReadInt16LittleEndian(bytes.AsSpan(48))==4095,"RIFF header and signed PCM bytes");
        var normal=new VirtualClock(4_000_000);var batched=new VirtualClock(4_000_000);
        var order1=new List<char>();var order2=new List<char>();
        normal.Register(25_175_000,1,n=>{for(ulong j=0;j<n;j++)order1.Add('V');});normal.Register(48_000,2,n=>order1.Add('A'));
        batched.Register(25_175_000,1,n=>{for(ulong j=0;j<n;j++)order2.Add('V');},batchTicks:true);batched.Register(48_000,2,n=>order2.Add('A'));
        normal.AdvanceIdle(4000);batched.AdvanceIdle(4000);Check(order1.SequenceEqual(order2),"batched video preserves exact inter-domain tick order");
        var c=new Computer();c.Clock.AdvanceIdle(4000);Check(c.Audio.Samples==48&&c.Video.TotalDots==25175,"sample clock exact 48 per 4000 CPU cycles");
        c.Bus.Write(0xF200,1);c.Clock.AdvanceIdle(84);Check(c.Audio.Peek(0)==1,"real system MMIO mapping");
        c.Step(new(Reset:true));Check(c.Audio.Samples==0&&c.Audio.Peek(0)==0,"reset clears sample remainder and device state");
        byte[] rom=Assembler.Assemble("""
            .org 0
            .word start
            .org 0x1000
            start:
              LDI R0,1
              ST [0xF200],R0
              LDI R0,255
              ST [0xF215],R0
              LDI R0,0
              ST [0xF216],R0
              LDI R0,0x40
              ST [0xF212],R0
              LDI R0,3
              ST [0xF213],R0
              HALT
            """).Image;
        c.LoadRom(rom);c.Step(new(Reset:true));while(c.Cpu.State.Mode==CpuMode.Run)c.Step();
        c.Clock.AdvanceIdle(400);Check(c.Audio.InspectVoice(0).Increment==0x400000&&c.Audio.Peek(3)==1,"real CPU writes APU and samples while halted");
        Console.WriteLine("PASS M8B.3 APU-01..03, register masks, sample commands, envelopes, noise, FM/additive, monitor isolation, WAV and system timing");
    }
}
