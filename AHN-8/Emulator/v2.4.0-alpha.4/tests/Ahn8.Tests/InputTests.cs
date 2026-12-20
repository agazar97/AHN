using Ahn8;
using Ahn8.Assembly;

internal static partial class Tests
{
    private static void InputTests()
    {
        var c=new Computer();var b=c.Bus;var d=c.Input;
        void W(int a,byte v)=>b.Write((ushort)(0xF400+a),v);
        byte R(int a)=>b.Read((ushort)(0xF400+a));
        byte P(int a)=>b.Peek((ushort)(0xF400+a));
        Check(P(0)==0&&P(1)==0x10&&P(2)==0&&P(3)==4&&P(4)==255&&P(0x14)==0&&P(0x15)==0,"input reset and register mask");
        d.InjectKeyboard([0x1C,0xF0,0x1C]);W(3,5);b.Write(0xF382,0x20);
        Check(c.Pic.Raw==0x20&&c.Pic.Priority==5&&P(0)==0x1C&&P(2)==3,"INPUT-01 IRQ and non-destructive peek");
        Check(R(0)==0x1C&&R(2)==2&&R(0)==0xF0&&R(2)==1&&R(0)==0x1C&&R(2)==0&&R(0)==0&&!c.Pic.Irq,"INPUT-01 FIFO order/drain");
        d.InjectKeyboard(Enumerable.Range(0,33).Select(i=>(byte)i).ToArray());
        Check(P(1)==0x17&&P(2)==32,"INPUT-02 full and overflow");
        for(int i=0;i<32;i++)Check(R(0)==i,"drop newest and FIFO wrap");
        W(3,6);Check(c.Pic.Irq&&P(1)==0x14,"overflow sticky and independent local IRQ");
        W(1,0xFF);Check(P(1)==0x10&&!c.Pic.Irq,"W1C only errors");
        d.InjectKeyboard([1]);W(3,0);d.InjectKeyboard([2]);Check(R(2)==1&&R(0)==1&&R(2)==0,"RX disabled rejects incoming retains queued");
        W(3,7);Check(P(3)==7,"control");
        d.SetPadReport(0,0xF180,true);d.SetPadReport(1,0x0801,true);W(0x15,3);
        c.Clock.AdvanceIdle(15999);Check(P(0x10)==0&&P(0x14)==0,"pad poll not early");
        c.Clock.AdvanceIdle(1);Check(P(0x10)==0x80&&P(0x11)==1&&P(0x12)==1&&P(0x13)==8&&P(0x14)==0x33&&c.Pic.Irq,"INPUT-02 250Hz pad report, mask and IRQ");
        Check(R(0x10)==0x80&&R(0x12)==1,"independent pad snapshots");
        d.SetPadReport(0,0x0F02,true);d.SetPadReport(1,0,false);
        c.Clock.AdvanceIdle(16000);
        Check(P(0x11)==15&&P(0x13)==0&&R(0x11)==1&&R(0x13)==8&&R(0x11)==15&&R(0x13)==0,"snapshot high and disconnect");
        W(0x14,0xFF);Check(P(0x14)==0x10&&!c.Pic.Irq,"pad W1C connection read-only");
        // Writes accepted at the same cycle edge as poll: newly sampled change wins.
        d.SetPadReport(0,1,true);c.Clock.AdvanceIdle(15999);c.Clock.BeginCycle();W(0x14,1);c.Clock.EndCycle();
        Check((P(0x14)&1)!=0&&c.Pic.Irq,"pad poll tie sets event after W1C");
        W(0x14,1);c.Clock.AdvanceIdle(16000);Check(!c.Pic.Irq,"identical report no event");
        d.SetKeyboardConnected(true);Check((P(1)&32)!=0,"keyboard connected");
        Check(d.HostKey(4,true)&&d.HostKey(4,true)&&d.HostKey(4,false),"HID A with repeat suppression");
        Check(R(0)==0x1C&&R(0)==0xF0&&R(0)==0x1C&&P(2)==0,"HID set2 A");
        d.HostKey(0x4F,true);d.ReleaseKeys();Check(d.InspectFifo().SequenceEqual(new byte[]{0xE0,0x74,0xE0,0xF0,0x74}),"extended make and focus-loss release");
        while(P(2)>0)R(0);
        Check(KeyboardScanSet2.TryEncode(0x46,false,out byte[] ps)&&ps.SequenceEqual(new byte[]{0xE0,0xF0,0x7C,0xE0,0xF0,0x12})&&!KeyboardScanSet2.TryEncode(0xFFFF,true,out _),"special and unsupported HID usage");
        void Cmd(byte cmd,params byte[] replies)
        {
            W(4,cmd);Check((P(1)&16)==0,"TX busy");
            d.AdvanceMilliseconds(1);Check((P(1)&16)!=0&&d.InspectFifo().SequenceEqual(replies),"command replies "+cmd.ToString("X2"));
            while(P(2)>0)R(0);
        }
        Cmd(0xED,0xFA);Cmd(7,0xFA);Check(d.Leds==7,"LED state");
        Cmd(0xF0,0xFA);Cmd(0,0xFA,2);Cmd(0xF0,0xFA);Cmd(2,0xFA);
        Cmd(0xF5,0xFA);Check(!d.Scanning&&!d.HostKey(4,true),"scan disabled");
        Cmd(0xF4,0xFA);Check(d.Scanning,"scan enabled");
        Cmd(0xEE,0xEE);Cmd(0xFF,0xFA,0xAA);Check(d.Leds==0,"keyboard reset");
        Cmd(0x42,0xFE);Check((P(1)&8)!=0,"rejected command reports error");W(1,8);
        d.AutoCommandResponse=false;byte accepted=0;d.CommandAccepted+=v=>accepted=v;
        W(4,0xEE);W(4,0xFF);Check(accepted==0xEE&&(P(1)&8)!=0&&(P(1)&16)==0,"busy write dropped");
        W(1,8);d.AdvanceMilliseconds(99);Check((P(1)&16)==0,"TX timeout not early");
        d.AdvanceMilliseconds(1);Check((P(1)&0x18)==0x18,"TX timeout restores ready and error");W(1,8);
        var link=new InputBridgeProtocol(d);
        void Packet(byte type,byte[] payload){foreach(byte v in InputBridgeProtocol.Encode(type,payload))link.Feed(v,100);}
        Check(InputBridgeProtocol.Crc8("123456789"u8)==0xF4,"CRC-8 check");
        Packet(1,[0xA5,0x1C]);Check(R(0)==0xA5&&R(0)==0x1C,"sync in payload");
        Packet(2,[1,0x80,0xF1,1]);d.AdvanceMilliseconds(4);Check(d.InspectPad(1).State==0x180,"link pad normalization");
        W(4,0xEE);Packet(1,[0xEE]);Packet(0x11,[0]);Check(R(0)==0xEE&&(P(1)&16)!=0,"external completion");
        var bad=InputBridgeProtocol.Encode(1,[0x34]);bad[^1]^=1;foreach(byte v in bad)link.Feed(v,101);
        Check(P(2)==0&&(P(1)&8)!=0,"link CRC rejects frame");W(1,8);
        link.Feed(0xA5,102);link.Feed(33,102);Check((P(1)&8)!=0,"invalid length");W(1,8);
        link.Feed(0xA5,103);link.Advance(122);Check((P(1)&8)==0,"transport timeout not early");link.Advance(123);Check((P(1)&8)!=0,"transport timeout");W(1,8);
        foreach(byte v in InputBridgeProtocol.Encode(3,[0]))link.Feed(v,124);
        Check(!d.KeyboardConnected&&(P(1)&8)!=0,"disconnect reports error");
        d.AutoCommandResponse=true;
        var image=Assembler.Assemble("""
            .org 0
            .word start,0,handler
            .org 0x1000
            start:
                LDI R0,5
                ST [0xF403],R0
                LDI R0,0x20
                ST [0xF382],R0
                EI
                HALT
                DI
                HALT
            handler:
                PUSH R0
                LD R0,[0xF400]
                ST [0x8000],R0
                POP R0
                RETI
            """).Image;
        c.LoadRom(image);c.Step(new(Reset:true));
        while(c.Cpu.State.Mode==CpuMode.Run)c.Step();
        Check(c.CanWakeFromHalt&&c.Step().Kind==StepKind.Wait,"input-enabled HALT waits");
        c.Input.InjectKeyboard([0x1C]);Check(c.Step().Kind==StepKind.IrqEntry&&c.Cpu.State.SP==0xDFFD,"actual input IRQ wakes CPU");
        while(c.Cpu.State.Mode==CpuMode.Run)c.Step();
        Check(b.Peek(0x8000)==0x1C&&c.Cpu.State.SP==0xE000&&!c.Pic.Irq&&!c.CanWakeFromHalt,"RETI exact resume and source acknowledgment");
        c.Step(new(Reset:true));Check(P(1)==0x10&&P(2)==0&&P(3)==4&&P(0x14)==0&&c.Pic.Mask==0&&b.Peek(0x8000)==0x1C,"warm reset input plus RAM retention");
        Console.WriteLine("PASS M8B.5 INPUT-01/02, FIFO masks/overflow/peek, 250 Hz sampling/snapshots/ties, commands/timeout, HID mapping, framed link CRC/resync, PIC and HALT wake");
    }
}
