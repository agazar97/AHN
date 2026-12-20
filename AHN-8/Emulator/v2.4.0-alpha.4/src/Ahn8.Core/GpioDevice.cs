namespace Ahn8;

// Architecture Reference Manual v1.0, chapter 9. GPIO is a synchronized
// digital model, not an electrical model. The reference profile samples
// external levels at 1 MHz after the storage tick; host reports themselves
// never create guest edges or advance virtual time.
public readonly record struct GpioState(byte Input,byte Output,byte Direction,byte Rising,
    byte Falling,byte Pending,byte InterruptMask,byte External,byte Sampled,byte Suppression)
{
    public bool Irq=>(Pending&InterruptMask)!=0;
}
public sealed class GpioDevice : ISystemDevice
{
    private byte output,direction,rising,falling,pending,mask,external,sampled,suppress;
    private static byte Bits(int n)=>unchecked((byte)n);
    public byte PinLevels=>Bits((output&direction)|(sampled&~direction));
    public bool Irq=>(pending&mask)!=0;
    public GpioState Inspect()=>new(PinLevels,output,direction,rising,falling,pending,mask,external,sampled,suppress);
    public void SetExternalLevels(byte levels)=>external=levels;
    public void SetExternalPin(int index,bool high)
    {
        if((uint)index>=8)throw new ArgumentOutOfRangeException(nameof(index));
        int bit=1<<index;external=Bits(high?external|bit:external&~bit);
    }
    public void Reset(bool cold)
    {
        output=direction=rising=falling=pending=mask=external=sampled=suppress=0;
    }
    // With no new host report or direction change, arbitrarily many ticks
    // are equivalent to one. Each changed direction suppresses only its
    // own first sample. All flags latch independently of local/PIC masks.
    public void AdvanceSamples(ulong ticks)
    {
        if(ticks==0||(sampled==external&&suppress==0))return;
        int valid=~(direction|suppress)&255;
        int rise=~sampled&external&rising;
        int fall=sampled&~external&falling;
        pending=Bits(pending|((rise|fall)&valid));
        sampled=external;suppress=0;
    }
    public byte Peek(ushort address)=>address switch
    {
        0=>PinLevels,1=>output,2=>direction,3=>rising,4=>falling,5=>pending,6=>mask,_=>0xFF
    };
    public byte Read(ushort address)=>Peek(address);
    public void Write(ushort address,byte value)
    {
        switch(address)
        {
            case 1:output=value;break;
            case 2:suppress=Bits(suppress|(direction^value));direction=value;break;
            case 3:rising=value;break;
            case 4:falling=value;break;
            case 5:pending=Bits(pending&~value);break;
            case 6:mask=value;break;
        }
    }
}
