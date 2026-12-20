using Ahn8.Assembly;

namespace Ahn8.Studio;

// The Computer-profile worker owns live CPU/device state while running.
// The UI reads a coherent snapshot taken between bounded worker bursts.
// CPU-only legacy stepping remains on the dispatcher.
internal sealed class Machine
{
    internal object Gate {get;}=new();
    internal FlatRam Ram {get;}=new();
    internal Cpu Cpu {get;private set;}
    internal Computer? Computer {get;private set;}
    internal bool IsComputer=>Computer!=null;
    private byte[] loaded=[];
    private DebugView? view;
    private bool traceRunning=true,transferTracking;
    // The full debugger view is deliberately frozen during Play. This separate
    // lightweight sample never copies RAM or mutates the frozen view.
    internal readonly record struct PerformanceSample(ulong Cycles,ulong Frames,ulong Retired,byte Bank,bool ProgramRam);
    internal bool Tracing=>traceRunning;
    internal StepResult LastStep {get;private set;}
    internal PerformanceSample CapturePerformance()
    {
        lock(Gate)
        {
            var c=Computer!;
            return new(c.Cycles,c.Video.Frames,Cpu.State.Retired,c.Bus.Bank,c.Bus.ProgramRam);
        }
    }
    private sealed class DebugView(int bankCount)
    {
        public CpuState State=new();
        public readonly byte[] Map=new byte[65536],Rom=new byte[32768],Fixed=new byte[65536],Expansion=new byte[bankCount*SystemBus.BankSize];
        public Line[] History=[];
        public Transfer[] Bus=[];
        public ushort? LastWrite;
        public int CallDepth,StackPeak,FrameUsed,FramePeak;
        public bool StackOutside,ProgramRam;
        public byte Bank;
        public ulong Cycles,Frames;
        public SystemBusAccess? LastAccess;
        public ushort PicRaw,PicMask,PicActive;
    }
    private readonly Queue<Line> history=new();
    private readonly Queue<Transfer> bus=new();
    internal record struct Line(StepResult Event,ushort PC,ushort SP,byte Flags,byte R0);
    internal SortedSet<ushort> Breaks {get;}=[];
    internal IEnumerable<Line> History=>view!=null?view.History:history;
    internal IEnumerable<Transfer> Bus=>view!=null?view.Bus:bus;
    internal CpuState State=>view?.State??Cpu.State;
    internal bool IsWorkerOwned=>view!=null;
    internal byte Peek(ushort address)=>view!=null?view.Map[address]:Computer?.Bus.Peek(address)??Ram.Peek(address);
    internal byte PeekPhysical(int source,int address,int bank)=>view!=null?source switch
    {
        1=>view.Rom[address],2=>view.Fixed[address],3=>view.Expansion[bank*SystemBus.BankSize+address],_=>view.Map[address]
    }:Computer is { } system?source switch
    {
        1=>system.Bus.Rom[address],2=>system.Bus.FixedRam[address],3=>system.Bus.Expansion[bank*SystemBus.BankSize+address],_=>system.Bus.Peek((ushort)address)
    }:Ram.Peek((ushort)address);
    internal int BankCount=>Computer?.Bus.BankCount??0;
    internal byte Bank=>view?.Bank??Computer?.Bus.Bank??0;
    internal bool ProgramRam=>view?.ProgramRam??Computer?.Bus.ProgramRam??false;
    internal ulong Cycles=>view?.Cycles??Computer?.Cycles??0;
    internal ulong Frames=>view?.Frames??Computer?.Video.Frames??0;
    internal SystemBusAccess? LastAccess=>view!=null?view.LastAccess:Computer?.Bus.LastAccess;
    internal ushort PicRaw=>view?.PicRaw??Computer?.Pic.Raw??0;
    internal ushort PicMask=>view?.PicMask??Computer?.Pic.Mask??0;
    internal ushort PicActive=>view?.PicActive??Computer?.Pic.Active??0;
    private volatile bool irq;
    private int edge;
    internal bool Irq {get=>irq;set=>irq=value;}
    internal bool Edge {get=>Volatile.Read(ref edge)!=0;set=>Interlocked.Exchange(ref edge,value?1:0);}
    private ushort? lastWrite,pausedAt;
    private int callDepth,stackPeak,frameUsed,framePeak;
    private bool stackOutside;
    internal ushort? LastWrite=>view!=null?view.LastWrite:lastWrite;
    internal int CallDepth=>view?.CallDepth??callDepth;
    internal int StackUsed=>Math.Max(0,0xE000-(int)State.SP);
    internal int StackPeak=>view?.StackPeak??stackPeak;
    internal bool StackOutside=>view?.StackOutside??stackOutside;
    internal int FrameUsed=>view?.FrameUsed??frameUsed;
    internal int FramePeak=>view?.FramePeak??framePeak;
    internal Machine(){Cpu=new(Ram);SetTransferTracking(true);}
    internal void BeginWorker(bool trace=true)
    {
        if(Computer==null||view!=null)throw new InvalidOperationException("Computer worker already active or unavailable.");
        traceRunning=trace;
        SetTransferTracking(trace);
        if(!trace){history.Clear();bus.Clear();lastWrite=null;}
        view=new(Computer.Bus.BankCount);CaptureView();
    }
    // Called only on UI thread. The lock protects copies, not UI formatting.
    internal void CaptureView()
    {
        if(view==null)return;
        lock(Gate)
        {
            var c=Computer!;var b=c.Bus;
            view.State=Cpu.State.Snapshot();
            b.CopyDebugMap(view.Map);b.Rom.CopyTo(view.Rom);b.FixedRam.CopyTo(view.Fixed);b.Expansion.CopyTo(view.Expansion);
            view.History=history.ToArray();view.Bus=bus.ToArray();
            view.LastWrite=lastWrite;view.CallDepth=callDepth;view.StackPeak=stackPeak;
            view.FrameUsed=frameUsed;view.FramePeak=framePeak;view.StackOutside=stackOutside;
            view.Bank=b.Bank;view.ProgramRam=b.ProgramRam;view.Cycles=c.Cycles;view.Frames=c.Video.Frames;
            view.LastAccess=b.LastAccess;view.PicRaw=c.Pic.Raw;view.PicMask=c.Pic.Mask;view.PicActive=c.Pic.Active;
        }
    }
    internal void EndWorker()
    {
        // Only after Join. Re-enable tracing for manual steps and the next Debug run.
        view=null;
        traceRunning=true;
        SetTransferTracking(true);
    }
    internal void ClearTrace(bool transfers){if(transfers)bus.Clear();else history.Clear();}
    private void TrackTransfer(Transfer t)
    {
        if(t.Kind==TransferKind.Write)lastWrite=t.Address;
        if(bus.Count==512)bus.Dequeue();
        bus.Enqueue(t);
    }
    private void SetTransferTracking(bool enable)
    {
        if(enable==transferTracking)return;
        if(enable)Cpu.Transferred+=TrackTransfer;
        else Cpu.Transferred-=TrackTransfer;
        transferTracking=enable;
    }
    internal void ValidateImage(byte[] image)
    {
        if(IsComputer&&(image.Length==1||image.Length>SystemBus.RomSize))
            throw new ArgumentException("Computer mode requires a ROM image of 2 to 32768 bytes. Choose CPU only for flat images.");
    }
    internal void SelectProfile(bool computer,int bankCount=128)
    {
        if(computer&&bankCount is not (128 or 256))throw new ArgumentOutOfRangeException(nameof(bankCount));
        if(computer==IsComputer&&(!computer||BankCount==bankCount))return;
        if(view!=null)throw new InvalidOperationException("Stop execution before changing the profile.");
        if(computer&&(loaded.Length==1||loaded.Length>SystemBus.RomSize))
            throw new ArgumentException("This image does not fit the Computer ROM format (2 to 32768 bytes). Choose a smaller standalone ROM image first.");
        SetTransferTracking(false);
        Computer?.Dispose();
        Computer=computer?new Computer(bankCount):null;
        Cpu=Computer?.Cpu??new(Ram);
        SetTransferTracking(true);Load(loaded,false);
    }
    internal void Load(byte[] image,bool clearBreakpoints)
    {
        ValidateImage(image);loaded=image.ToArray();
        if(Computer is { } system)system.LoadRom(image.Length==0?new byte[2]:image);
        else{Ram.Bytes.Clear();Ram.Load(image);}
        if(clearBreakpoints)Breaks.Clear();
        Irq=false;Reset();
    }
    internal void Reset()
    {
        Edge=false;callDepth=stackPeak=frameUsed=framePeak=0;stackOutside=false;
        history.Clear();bus.Clear();lastWrite=null;Advance(true);
    }
    internal void Advance(bool reset=false)
    {
        pausedAt=null;
        var inputs=new Inputs(reset,Interlocked.Exchange(ref edge,0)!=0,Irq);
        var step=Computer?.Step(inputs)??Cpu.Step(inputs);
        var state=Cpu.State;
        LastStep=step;
        if(step.Kind is StepKind.IrqEntry or StepKind.NmiEntry)callDepth++;
        if(step.Kind==StepKind.Retired)
        {
            if(step.Instruction.Op is Opcode.CALL or Opcode.CALLR or Opcode.INT)callDepth++;
            else if(step.Instruction.Op is Opcode.RET or Opcode.RETI)callDepth=Math.Max(0,callDepth-1);
            if(step.Instruction.Op is Opcode.SUB16 or Opcode.ADD16&&step.Instruction.P==3&&step.Instruction.Q==1)
            {frameUsed=Math.Max(0,0xC000-state.Pair(3));framePeak=Math.Max(frameUsed,framePeak);}
            if(step.Instruction.Op==Opcode.LDI16&&step.Instruction.P==3&&state.Pair(3)==0xC000)frameUsed=0;
        }
        if(state.SP is <0xC000 or >0xE000)stackOutside=true;
        stackPeak=Math.Max(stackPeak,Math.Max(0,0xE000-(int)state.SP));
        if(traceRunning)
        {
            if(history.Count==256)history.Dequeue();
            history.Enqueue(new(step,state.PC,state.SP,(byte)state.Status,state.R[0]));
        }
    }
    internal bool AppLaunchMode {get;set;}
    internal bool BreakHere()
    {
        if(Breaks.Count==0)return false;
        var state=Cpu.State;
        if(AppLaunchMode&&Computer?.Bus.Peek(0x8000)!=8)return false;
        if(state.Mode!=CpuMode.Run||!Breaks.Contains(state.PC)||pausedAt==state.PC)return false;
        pausedAt=state.PC;return true;
    }
    internal bool WakePossible=>Computer?.CanWakeFromHalt==true||Edge||(Irq&&(Cpu.State.Status&Flags.I)!=0);
    internal Instruction Inspect(ushort pc)
    {
        Span<byte> code=stackalloc byte[4];
        for(int i=0;i<4;i++)code[i]=Peek(unchecked((ushort)(pc+i)));
        return Decoder.Decode(code);
    }
}
