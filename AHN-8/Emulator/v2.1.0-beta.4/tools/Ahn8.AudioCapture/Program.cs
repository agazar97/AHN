using Ahn8;
using Ahn8.Assembly;
using Ahn8.Compiler;
using System.Diagnostics;

// End-to-end guest execution, not host-side register synthesis.
// Run from the source root, destination is a separate directory.
if(args.Length!=1)throw new ArgumentException("Supply an output directory.");
Directory.CreateDirectory(args[0]);
foreach(string name in new[]{"fm-tone.c","fm-music.asm"})
{
    string source=File.ReadAllText(Path.Combine("examples",name));
    Compilation? compiled=name.EndsWith(".c",StringComparison.Ordinal)?CCompiler.Compile(source,name):null;
    byte[] rom=compiled?.Program.Image??Assembler.Assemble(source).Image;
    Computer computer=new();
    computer.LoadRom(rom);
    computer.Step(new(Reset:true));
    int steps=0,peak=0; ulong nonzero=0;
    string file=Path.Combine(args[0],name=="fm-music.asm"?"night-signal-guest.wav":"fm-tone-guest.wav");
    using var recorder=new WavRecorder(File.Create(file));
    computer.Audio.SampleProduced+=sample=>
    {
        recorder.Write(sample);
        if(sample!=default)nonzero++;
        peak=Math.Max(peak,Math.Max(Math.Abs((int)sample.Left),Math.Abs((int)sample.Right)));
    };
    Stopwatch elapsed=Stopwatch.StartNew();
    while(computer.Cpu.State.Mode==CpuMode.Run&&steps<20_000_000){computer.Step();steps++;}
    elapsed.Stop();
    if(computer.Cpu.State.Mode!=CpuMode.Halt||computer.Cpu.State.Pair(0)!=0||
       compiled?.FaultAt(computer.Cpu.State.PC)!=null||computer.Audio.Peek(3)!=0||
       recorder.Frames!=computer.Audio.Samples||nonzero==0||peak==0)
        throw new Exception($"Guest audio demo failed: {name}, {computer.Cpu.State.Mode}, {steps} steps, return {computer.Cpu.State.Pair(0)}, APU status {computer.Audio.Peek(3)}.");
    Console.WriteLine($"PASS {name}: {rom.Length} ROM bytes, {steps} instructions, {computer.Cycles} virtual cycles, {recorder.Frames} stereo frames, {recorder.Frames/48000.0:F6}s virtual audio, peak {peak}, nonzero frames {nonzero}, clean HALT and return 0; host capture {elapsed.Elapsed.TotalSeconds:F2}s.");
}
