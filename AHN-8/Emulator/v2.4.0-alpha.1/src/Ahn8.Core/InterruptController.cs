using System.Numerics;

namespace Ahn8;

// Architecture Reference Manual v1.0, chapter 6 (F380-F3FF).
// No central pending latch, EOI or source-specific vector.
public sealed class InterruptController(Func<ushort> requests) : ISystemDevice
{
    private ushort rawSnapshot,activeSnapshot;
    private bool rawLatched,activeLatched;
    public ushort Raw=>(ushort)(requests()&0x00FF);
    public ushort Mask {get;private set;}
    public ushort Active=>(ushort)(Raw&Mask);
    public bool Irq=>Active!=0;
    public byte Priority
    {
        get {ushort active=Active;return active==0?(byte)0xFF:(byte)BitOperations.TrailingZeroCount((uint)active);}
    }
    private static byte Lo(ushort n)=>unchecked((byte)n);
    private static byte Hi(ushort n)=>(byte)(n>>8);
    public void Reset(bool cold){Mask=rawSnapshot=activeSnapshot=0;rawLatched=activeLatched=false;}
    public byte Peek(ushort address)=>address switch
    {
        0=>Lo(Raw),1=>Hi(Raw),2=>Lo(Mask),3=>Hi(Mask),
        4=>Lo(Active),5=>Hi(Active),6=>Priority,_=>0xFF
    };
    public byte Read(ushort address)
    {
        switch(address)
        {
            case 0:rawSnapshot=Raw;rawLatched=true;return Lo(rawSnapshot);
            case 1:byte raw=Hi(rawLatched?rawSnapshot:Raw);rawLatched=false;return raw;
            case 4:activeSnapshot=Active;activeLatched=true;return Lo(activeSnapshot);
            case 5:byte active=Hi(activeLatched?activeSnapshot:Active);activeLatched=false;return active;
            default:return Peek(address);
        }
    }
    public void Write(ushort address,byte value)
    {
        if(address==2)Mask=(ushort)((Mask&0xFF00)|value);
        else if(address==3)Mask=(ushort)((Mask&255)|(value<<8));
    }
}
