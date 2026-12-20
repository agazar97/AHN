namespace Ahn8;

// Debugger reads are explicitly separate from accepted CPU transactions.
public interface IInspectableBus : IBus
{
    byte Peek(ushort address);
}

// Devices receive region-relative offsets. Reset(true) is cold power-on;
// Reset(false) preserves device backing memory where the manual requires it.
public interface ISystemDevice : IInspectableBus
{
    void Reset(bool cold);
}

public enum SystemMemoryRegion { Rom, FixedRam, ExpansionRam, InvalidBank, Mmio, Unassigned }
public readonly record struct SystemBusAccess(bool Write, ushort Address, byte Value, SystemMemoryRegion Region, bool Ignored);

// AHN-8 Computer Architecture Reference Manual v1.0, chapter 2.
// Each Read/Write is one accepted byte transfer; no provisional wait states.
public sealed class SystemBus : IInspectableBus
{
    public const int RomSize = 32768, FixedRamSize = 65536, BankSize = 4096;
    public const ushort BankRegister = 0xF000, ControlRegister = 0xF001;
    private readonly byte[] rom = new byte[RomSize];
    private readonly byte[] fixedRam = new byte[FixedRamSize];
    private readonly byte[] expansion;
    private readonly List<(ushort First, ushort Last, ISystemDevice Device)> devices = [];
    public int BankCount { get; }
    public byte Bank { get; private set; }
    public bool ProgramRam { get; private set; }
    public SystemBusAccess? LastAccess { get; private set; }
    public ReadOnlySpan<byte> Rom => rom;
    public ReadOnlySpan<byte> FixedRam => fixedRam;
    public ReadOnlySpan<byte> Expansion => expansion;

    public SystemBus(int bankCount = 128)
    {
        if (bankCount is not (128 or 256)) throw new ArgumentOutOfRangeException(nameof(bankCount));
        BankCount = bankCount;
        expansion = new byte[bankCount * BankSize];
    }

    // Only the defined device ranges from the manual may be occupied.
    public void Attach(ushort first, ushort last, ISystemDevice device)
    {
        ArgumentNullException.ThrowIfNull(device);
        (int First,int Last)[] ranges = [(0xF100,0xF1FF),(0xF200,0xF2FF),(0xF300,0xF37F),
            (0xF380,0xF3FF),(0xF400,0xF4FF),(0xF500,0xF5FF),(0xF600,0xF7FF),(0xF800,0xF8FF)];
        if (first > last || !ranges.Any(r => first >= r.First && last <= r.Last) ||
            devices.Any(r => first <= r.Last && last >= r.First))
            throw new ArgumentException("Mapping must fit an available predefined MMIO region.");
        devices.Add((first,last,device));
    }

    // A standalone image is ROM, never a flat 64 KiB RAM initialization.
    // Validate before modifying any state; short ROM images are zero-padded.
    public void LoadRom(ReadOnlySpan<byte> image)
    {
        if (image.Length is < 2 or > RomSize)
            throw new ArgumentException("Computer ROM image must contain 2 to 32768 bytes including reset vector.", nameof(image));
        Array.Clear(rom);
        image.CopyTo(rom);
        Reset(true);
    }

    public void Reset(bool cold = false)
    {
        Bank = 0;
        ProgramRam = false;
        LastAccess = null;
        if (cold) { Array.Clear(fixedRam); Array.Clear(expansion); }
        foreach (var device in devices.Select(r => r.Device).Distinct()) device.Reset(cold);
    }

    public SystemMemoryRegion Region(ushort address)
    {
        if (address < 0x1000 || address < 0x8000 && !ProgramRam) return SystemMemoryRegion.Rom;
        if (address < 0xE000) return SystemMemoryRegion.FixedRam;
        if (address < 0xF000) return Bank < BankCount ? SystemMemoryRegion.ExpansionRam : SystemMemoryRegion.InvalidBank;
        if (address <= 0xF003) return SystemMemoryRegion.Mmio;
        foreach(var r in devices)if(address>=r.First&&address<=r.Last)return SystemMemoryRegion.Mmio;
        return SystemMemoryRegion.Unassigned;
    }

    public void CopyDebugMap(Span<byte> destination)
    {
        if(destination.Length!=65536)throw new ArgumentException("Expected 64 KiB debug map.");
        rom.AsSpan(0,0x1000).CopyTo(destination);
        if(ProgramRam)fixedRam.AsSpan(0x1000,0x7000).CopyTo(destination[0x1000..]);else rom.AsSpan(0x1000,0x7000).CopyTo(destination[0x1000..]);
        fixedRam.AsSpan(0x8000,0x6000).CopyTo(destination[0x8000..]);
        if(Bank<BankCount)expansion.AsSpan(Bank*BankSize,BankSize).CopyTo(destination[0xE000..]);
        else destination.Slice(0xE000,BankSize).Fill(0xFF);
        destination[0xF000..].Fill(0xFF);
        destination[0xF000]=Bank;destination[0xF001]=(byte)(ProgramRam?1:0);
        destination[0xF002]=unchecked((byte)BankCount);destination[0xF003]=(byte)(BankCount>>8);
        foreach(var (first,last,device) in devices)
            for(int a=first;a<=last;a++)destination[a]=device.Peek((ushort)(a-first));
    }

    private int Offset(ushort address) => Bank * BankSize + (address & 0xFFF);
    private byte Get(ushort address, bool peek, SystemMemoryRegion region)
    {
        switch (region)
        {
            case SystemMemoryRegion.Rom: return rom[address];
            case SystemMemoryRegion.FixedRam: return fixedRam[address];
            case SystemMemoryRegion.ExpansionRam: return expansion[Offset(address)];
            case SystemMemoryRegion.Mmio:
                switch(address)
                {
                    case BankRegister: return Bank;
                    case ControlRegister: return (byte)(ProgramRam ? 1 : 0);
                    case 0xF002: return unchecked((byte)BankCount);
                    case 0xF003: return (byte)(BankCount >> 8);
                }
                foreach (var (first,last,device) in devices)
                    if (address >= first && address <= last)
                        return peek ? device.Peek((ushort)(address-first)) : device.Read((ushort)(address-first));
                break;
        }
        return 0xFF;
    }

    public byte Peek(ushort address) => Get(address, true, Region(address));
    public byte Read(ushort address)
    {
        var region = Region(address);
        byte value = Get(address, false, region);
        LastAccess = new(false,address,value,region,false);
        return value;
    }

    public void Write(ushort address, byte value)
    {
        var region = Region(address);
        bool ignored = false;
        switch (region)
        {
            case SystemMemoryRegion.FixedRam: fixedRam[address] = value; break;
            case SystemMemoryRegion.ExpansionRam: expansion[Offset(address)] = value; break;
            case SystemMemoryRegion.Mmio:
                if (address == BankRegister) Bank = value;
                else if (address == ControlRegister) ProgramRam = (value & 1) != 0;
                else
                {
                    ignored = true;
                    foreach (var (first,last,device) in devices)
                        if (address >= first && address <= last)
                        {
                            device.Write((ushort)(address-first),value);
                            ignored = false; // routed; the device may ignore reserved register writes
                            break;
                        }
                }
                break;
            default: ignored = true; break;
        }
        LastAccess = new(true,address,value,region,ignored);
    }
}

// Reference functional timing: one cycle per accepted byte plus one internal
// cycle per non-stopped boundary. ClockedBus orders transfers and device ticks
// inside instruction events without changing CPU ISA semantics.
public sealed class Computer : IDisposable
{
    public const int ClockHz=4_000_000;
    public SystemBus Bus {get;}
    public VideoDevice Video {get;}
    public AudioDevice Audio {get;}
    public TimerDevice Timers {get;}
    public InputDevice Input {get;}
    public StorageDevice Storage {get;}
    public GpioDevice Gpio {get;}
    public InterruptController Pic {get;}
    public VirtualClock Clock {get;}
    public Cpu Cpu {get;}
    public ulong Cycles=>Clock.Cycles;
    // HALT with I set and a connected masked source may wake in the future.
    // The host can still explicitly pause virtual time for debugging.
    public bool CanWakeFromHalt => (Cpu.State.Status&Flags.I)!=0 && (Pic.Mask&0xFF)!=0;
    public Computer(int bankCount=128)
    {
        Bus=new(bankCount);
        Video=new();
        Audio=new();
        Timers=new();
        Input=new();
        Storage=new();
        Gpio=new();
        Pic=new(()=> (ushort)((Video.Irq?1:0)|Timers.Requests|(Input.Irq?0x20:0)|(Storage.Irq?0x40:0)|(Gpio.Irq?0x80:0)));
        Bus.Attach(0xF100,0xF1FF,Video);
        Bus.Attach(0xF200,0xF2FF,Audio);
        Bus.Attach(0xF300,0xF37F,Timers);
        Bus.Attach(0xF380,0xF3FF,Pic);
        Bus.Attach(0xF400,0xF4FF,Input);
        Bus.Attach(0xF500,0xF5FF,Storage);
        Bus.Attach(0xF600,0xF7FF,Storage.BufferPort);
        Bus.Attach(0xF800,0xF8FF,Gpio);
        Clock=new(ClockHz);
        Clock.Register(1_000_000,0,Timers.AdvanceTicks,batchTicks:true);
        Clock.Register(VideoDevice.DotClock,1,Video.AdvanceDots,batchTicks:true);
        Clock.Register(AudioDevice.SampleRate,2,Audio.AdvanceSamples);
        Clock.Register(1000,3,Input.AdvanceMilliseconds);
        // Shared 1 MHz domain, storage then GPIO at each coincident tick.
        // Its rate is below CPU rate, so each callback contains one tick.
        Clock.Register(1_000_000,4,ticks=>{Storage.AdvanceMicroseconds(ticks);Gpio.AdvanceSamples(ticks);},batchTicks:true);
        Cpu=new(new ClockedBus(Bus,Clock));
    }
    public void Dispose()=>Storage.Dispose();
    public void LoadRom(ReadOnlySpan<byte> image){Bus.LoadRom(image);Clock.Reset();}
    public StepResult Step(Inputs inputs=default)
    {
        if(inputs.Reset){Bus.Reset();Clock.Reset();}
        // Sample the PIC level only at the CPU boundary. External debugger IRQ
        // remains a separate input ORed into the physical maskable line.
        var result=Cpu.Step(inputs with {Irq=inputs.Irq||Pic.Irq});
        if(result.Kind!=StepKind.Stopped)Clock.AdvanceIdle(1);
        return result;
    }
}
