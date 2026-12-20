namespace Ahn8;

// Optional UART-frame reference decoder for the future RP2040 bridge. Not a
// USB/UART electrical emulator. Caller supplies monotonic millisecond timestamps.
public sealed class InputBridgeProtocol(InputDevice device)
{
    private readonly byte[] body=new byte[34]; // length,type,payload
    private int used,target;
    private bool inFrame;
    private ulong last;
    public static byte Crc8(ReadOnlySpan<byte> bytes)
    {
        byte crc=0;
        foreach(byte b in bytes)
        {
            crc^=b;
            for(int i=0;i<8;i++)crc=unchecked((byte)((crc<<1)^((crc&0x80)!=0?7:0)));
        }
        return crc;
    }
    public static byte[] Encode(byte type,ReadOnlySpan<byte> payload)
    {
        if(payload.Length>32)throw new ArgumentOutOfRangeException(nameof(payload));
        var frame=new byte[payload.Length+4];frame[0]=0xA5;frame[1]=(byte)payload.Length;frame[2]=type;
        payload.CopyTo(frame.AsSpan(3));frame[^1]=Crc8(frame.AsSpan(1,frame.Length-2));return frame;
    }
    private void Fail(){device.ReportError();Reset();}
    public void Reset(){inFrame=false;used=target=0;}
    public void Advance(ulong milliseconds)
    {
        if(inFrame&&milliseconds>=last&&milliseconds-last>=20)Fail();
    }
    public void Feed(byte value,ulong milliseconds)
    {
        Advance(milliseconds);
        if(!inFrame){if(value==0xA5){inFrame=true;last=milliseconds;}return;}
        last=milliseconds;
        if(used==0)
        {
            if(value>32){Fail();return;}
            target=value+2;
        }
        if(used<target){body[used++]=value;return;}
        if(Crc8(body.AsSpan(0,target))!=value){Fail();return;}
        Route(body[1],body.AsSpan(2,target-2));Reset();
    }
    private void Route(byte type,ReadOnlySpan<byte> p)
    {
        switch(type)
        {
            case 1 when p.Length is >=1 and <=32:device.InjectKeyboard(p);break;
            case 2 when p.Length==4&&p[0]<2&&p[3]<=1:
                device.SetPadReport(p[0],(ushort)(p[1]|((p[2]&15)<<8)),p[3]!=0);break;
            case 3 when p.Length==1&&p[0]<=1:device.SetKeyboardConnected(p[0]!=0);break;
            case 4 when p.Length==1:device.ReportError();break;
            case 0x11 when p.Length==1:device.CompleteCommand(p[0]);break;
            default:device.ReportError();break;
        }
    }
}
