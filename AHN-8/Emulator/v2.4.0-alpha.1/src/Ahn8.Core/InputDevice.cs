namespace Ahn8;

// Architecture Reference Manual v1.0, chapter 7. Host report injection is
// independent of MMIO. The caller serializes injection with CPU execution.
public readonly record struct PadState(ushort State,bool Connected,bool Changed,ushort Latest,bool LatestConnected);
public sealed class InputDevice : ISystemDevice
{
    public const int Capacity=32;
    private readonly byte[] fifo=new byte[Capacity];
    private int head,count;
    private byte control=4,errors,command,parameter,leds,padControl,padChanges;
    private bool connected,txReady=true,scanning=true;
    private int txAge,pollPhase;
    private readonly ushort[] latest=new ushort[2],sampled=new ushort[2],snapshot=new ushort[2];
    private readonly bool[] latestConnected=new bool[2],sampledConnected=new bool[2],latched=new bool[2];
    private readonly HashSet<ushort> keys=[];
    // Default functional local bridge answers at the next virtual millisecond.
    // External-bridge tests/implementations may take the command and complete it.
    public bool AutoCommandResponse {get;set;}=true;
    public event Action<byte>? CommandAccepted;
    public ulong ResetGeneration {get;private set;}
    public byte KeyboardStatus=>(byte)((count>0?1:0)|(count==Capacity?2:0)|errors|(txReady?16:0)|(connected?32:0));
    public int Count=>count;
    public byte KeyboardControl=>control;
    public bool KeyboardConnected=>connected;
    public bool Scanning=>scanning;
    public byte Leds=>leds;
    public byte PadControl=>padControl;
    public byte PadStatus=>(byte)(padChanges|(sampledConnected[0]?16:0)|(sampledConnected[1]?32:0));
    public bool Irq=>((count>0&&(control&1)!=0)||((errors&12)!=0&&(control&2)!=0)||(padChanges&padControl)!=0);
    public byte[] InspectFifo()
    {
        var result=new byte[count];for(int i=0;i<count;i++)result[i]=fifo[(head+i)%Capacity];return result;
    }
    public PadState InspectPad(int n)=>new(sampled[n],sampledConnected[n],(padChanges&(1<<n))!=0,latest[n],latestConnected[n]);
    public void Reset(bool cold)
    {
        head=count=0;control=4;errors=command=parameter=leds=padControl=padChanges=0;
        connected=false;txReady=scanning=true;txAge=pollPhase=0;
        Array.Clear(latest);Array.Clear(sampled);Array.Clear(snapshot);
        Array.Clear(latestConnected);Array.Clear(sampledConnected);Array.Clear(latched);keys.Clear();
        ResetGeneration=unchecked(ResetGeneration+1);
    }
    // Raw bridge reports, including command replies, obey RX enable. Keep oldest.
    public void InjectKeyboard(ReadOnlySpan<byte> bytes)
    {
        if((control&4)==0)return;
        foreach(byte b in bytes)
        {
            if(count==Capacity){errors|=4;continue;}
            fifo[(head+count)%Capacity]=b;count++;
        }
    }
    public void ReportError()=>errors|=8;
    public void SetKeyboardConnected(bool value)
    {
        if(connected&&!value){keys.Clear();parameter=0;ReportError();}
        connected=value;
    }
    // HID translation used by the local host bridge. No typematic repetition is synthesized.
    public bool HostKey(ushort usage,bool down)
    {
        if(!connected||!scanning||!KeyboardScanSet2.TryEncode(usage,down,out var data))return false;
        if(down?!keys.Add(usage):!keys.Remove(usage))return true;
        InjectKeyboard(data);return true;
    }
    public void ReleaseKeys()
    {
        foreach(ushort usage in keys.Order().ToArray())HostKey(usage,false);
        keys.Clear();
    }
    public void SetPadReport(int pad,ushort value,bool isConnected)
    {
        if((uint)pad>=2)throw new ArgumentOutOfRangeException(nameof(pad));
        latest[pad]=isConnected?(ushort)(value&0x0FFF):(ushort)0;
        latestConnected[pad]=isConnected;
    }
    private void PollPads()
    {
        for(int p=0;p<2;p++)
        {
            if(sampled[p]!=latest[p]||sampledConnected[p]!=latestConnected[p])padChanges|=(byte)(1<<p);
            sampled[p]=latest[p];sampledConnected[p]=latestConnected[p];
        }
    }
    public void CompleteCommand(byte status)
    {
        if(txReady){ReportError();return;}
        txReady=true;txAge=0;if(status!=0)ReportError();
    }
    private void Respond()
    {
        if(!connected){InjectKeyboard([0xFE]);CompleteCommand(1);return;}
        byte cmd=command;
        if(parameter!=0)
        {
            byte pending=parameter;parameter=0;
            if(pending==0xED&&cmd<=7){leds=cmd;InjectKeyboard([0xFA]);CompleteCommand(0);return;}
            if(pending==0xF0&&cmd==0){InjectKeyboard([0xFA,2]);CompleteCommand(0);return;}
            if(pending==0xF0&&cmd==2){InjectKeyboard([0xFA]);CompleteCommand(0);return;}
            InjectKeyboard([0xFE]);CompleteCommand(1);return;
        }
        switch(cmd)
        {
            case 0xED:case 0xF0:parameter=cmd;InjectKeyboard([0xFA]);break;
            case 0xF4:scanning=true;InjectKeyboard([0xFA]);break;
            case 0xF5:scanning=false;keys.Clear();InjectKeyboard([0xFA]);break;
            case 0xFF:scanning=true;keys.Clear();leds=0;InjectKeyboard([0xFA,0xAA]);break;
            case 0xEE:InjectKeyboard([0xEE]);break;
            default:InjectKeyboard([0xFE]);CompleteCommand(1);return;
        }
        CompleteCommand(0);
    }
    public void AdvanceMilliseconds(ulong ticks)
    {
        for(ulong i=0;i<ticks;i++)
        {
            if(!txReady)
            {
                if(AutoCommandResponse)Respond();
                else if(++txAge>=100){parameter=0;CompleteCommand(1);}
            }
            if(++pollPhase==4){pollPhase=0;PollPads();}
        }
    }
    private static byte Lo(ushort v)=>unchecked((byte)v);
    private static byte Hi(ushort v)=>(byte)(v>>8);
    public byte Peek(ushort address)=>address switch
    {
        0=>count==0?(byte)0:fifo[head],1=>KeyboardStatus,2=>(byte)count,3=>control,
        0x10=>Lo(sampled[0]),0x11=>Hi(sampled[0]),0x12=>Lo(sampled[1]),0x13=>Hi(sampled[1]),
        0x14=>PadStatus,0x15=>padControl,_=>0xFF
    };
    public byte Read(ushort address)
    {
        if(address==0)
        {
            byte b=Peek(0);if(count!=0){head=(head+1)%Capacity;count--;}return b;
        }
        if(address>=0x10&&address<=0x13)
        {
            int p=(address-0x10)/2;
            if((address&1)==0){snapshot[p]=sampled[p];latched[p]=true;return Lo(snapshot[p]);}
            byte b=Hi(latched[p]?snapshot[p]:sampled[p]);latched[p]=false;return b;
        }
        return Peek(address);
    }
    public void Write(ushort address,byte value)
    {
        switch(address)
        {
            case 1:errors=(byte)(errors&~(value&12));break;
            case 3:control=(byte)(value&7);break;
            case 4:
                if(!txReady){ReportError();break;}
                command=value;txReady=false;txAge=0;CommandAccepted?.Invoke(value);break;
            case 0x14:padChanges=(byte)(padChanges&~(value&3));break;
            case 0x15:padControl=(byte)(value&3);break;
        }
    }
}
