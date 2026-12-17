using Ahn8;
using Ahn8.Assembly;

internal static partial class Tests
{
    static void VideoTests()
    {
        const ulong frame=800*525;
        const uint black=0xFF000000,red=0xFFFF0000,blue=0xFF0000FF,green=0xFF00FF00;
        var v=new VideoDevice();
        void Store(int a,params byte[] values)
        {
            v.Write(4,unchecked((byte)a));v.Write(5,(byte)(a>>8));v.Write(7,1);
            foreach(byte value in values)v.Write(6,value);
        }
        void Color(int i,int rgb)
        {
            v.Write(0x10,unchecked((byte)(i*2)));v.Write(0x11,(byte)(i*2>>8));
            v.Write(0x12,unchecked((byte)rgb));v.Write(0x12,(byte)(rgb>>8));
        }
        void Sprite(int i,int x,int y,int attr,int ctrl)
        {
            Store(VideoDevice.SpriteBase+8*i,unchecked((byte)x),unchecked((byte)(x>>8)),
                unchecked((byte)y),unchecked((byte)(y>>8)),unchecked((byte)attr),(byte)(attr>>8),(byte)ctrl,0xCC);
        }

        Store(0xFFFF,0xAB,0xCD);
        Check(v.Vram[0xFFFF]==0xAB&&v.Vram[0]==0xCD&&v.Peek(4)==1&&v.Peek(5)==0,"VDP-01 wrap");
        v.Write(4,0);Check(v.Peek(6)==0xCD&&v.Peek(4)==0&&v.Read(6)==0xCD&&v.Peek(4)==1,"BUS-02 actual VDP nonconsuming peek");
        foreach(byte inc in new byte[]{0,1,2,3,4,0xFF})
        {
            v.Write(4,0xFF);v.Write(5,0xFF);v.Write(7,inc);v.Read(6);
            int delta=inc switch{1=>1,2=>2,3=>128,4=>160,_=>0};
            Check((v.Peek(4)|v.Peek(5)<<8)==((65535+delta)&65535),"all VDP increments");
        }
        v.Write(0x10,0xFF);v.Write(0x11,0xFF);v.Write(0x12,0xFF);
        Check(v.Palette[511]==15&&v.Peek(0x10)==0&&v.Peek(0x11)==0,"palette wrap/reserved bits");
        v.Write(0x00,0xFF);v.Write(0x03,0xFF);v.Write(0x09,0xFF);v.Write(0x0B,0xFF);v.Write(0x0C,0xFF);
        Check(v.Peek(0)==7&&v.Peek(3)==7&&v.Peek(9)==1&&v.Peek(0xB)==1&&v.Peek(0xC)==15&&v.Peek(0xF)==0xFF,"VDP register masks/reserved");

        v.Reset(true);Store(0,0xAB);Color(42,0xF00);Color(43,0x00F);
        v.Write(0x0C,2);v.Write(0,3);
        Check(v.ActiveControl==0,"VDP shadow before frame latch");
        v.AdvanceDots(frame);
        Check(v.ActiveControl==3&&v.ActiveBitmapPalette==2&&v.WorkingFrame[0]==red&&v.WorkingFrame[1]==blue,"VDP-02 nibble order/palette");
        Check(v.PhysicalPixel(0,0)==red&&v.PhysicalPixel(1,1)==red&&v.PhysicalPixel(2,0)==blue&&v.PhysicalPixel(3,1)==blue&&v.PhysicalPixel(640,0)==black,"VDP-02 doubled physical pixels and blanking");
        Store(0,0xBA);Check(v.WorkingFrame[0]==red,"atomic line snapshot");
        v.AdvanceDots(800*480);Check(v.Frame[0]==red,"completed frame");
        v.AdvanceDots(800*45);Check(v.WorkingFrame[0]==blue,"next scan uses new data");

        v.Reset(true);Color(1,0xF00);Color(2,0x00F);Color(3,0x0F0);Color(4,0xFFF);
        Store(VideoDevice.PatternBase,0x12,0,0,0x34);
        Store(VideoDevice.TileMapBase,0,0x20);v.Write(0,1);v.AdvanceDots(frame);
        Check(v.WorkingFrame[0]==0xFFFFFFFF&&v.WorkingFrame[1]==green&&v.WorkingFrame[6]==blue&&v.WorkingFrame[7]==red,"VDP-03 horizontal flip");
        Store(VideoDevice.PatternBase+28,0x21);
        Store(VideoDevice.TileMapBase,0,0x40);v.AdvanceDots(frame);
        Check(v.WorkingFrame[0]==blue&&v.WorkingFrame[1]==red,"vertical flip");
        Store(VideoDevice.TileMapBase+126,0,0);
        v.Write(8,0xFF);v.Write(9,1);v.AdvanceDots(frame);
        Check(v.ActiveScrollX==511&&v.WorkingFrame[1]==blue,"scroll wraps at 512");

        v.Reset(true);Color(1,0xF00);Color(2,0x00F);Color(3,0x0F0);
        Store(VideoDevice.PatternBase+32,0x10);Store(VideoDevice.PatternBase+64,0x20);
        Sprite(0,0,0,1,1);Sprite(1,0,0,2,1);v.Write(0,5);v.AdvanceDots(frame);
        Check(v.WorkingFrame[0]==red,"VDP-04 smaller sprite index wins");
        Store(VideoDevice.PatternBase+32,0);v.AdvanceDots(frame);Check(v.WorkingFrame[0]==blue,"VDP-04 transparent lower index");
        Store(VideoDevice.PatternBase,0x30);Store(VideoDevice.TileMapBase,0,0x80);
        v.AdvanceDots(frame);Check(v.WorkingFrame[0]==green,"front background blocks low sprite");
        Sprite(1,0,0,0x8002,1);v.AdvanceDots(frame);Check(v.WorkingFrame[0]==blue,"high sprite overlays front background");
        // 16x16 aligns unaligned index, clips negative coordinates, flips full size.
        Store(VideoDevice.PatternBase+4*32,0x10);
        Store(VideoDevice.PatternBase+7*32+31,0x02);
        Sprite(0,-15,-15,0xE007,3);Sprite(1,100,100,2,0);
        // At (0,0), flipped signed coordinate maps back to tile 4 (0,0).
        v.AdvanceDots(frame);Check(v.WorkingFrame[0]==red,"16x16 sprite aligned/flip/negative clip");

        v.Reset(true);for(int i=0;i<17;i++)Sprite(i,-100,0,0,1);
        v.Write(0,5);v.AdvanceDots(frame);Check(v.SelectedSprites==16&&(v.Peek(2)&4)!=0&&!v.Irq,"VDP-05 offscreen sprites count overflow, masked");
        v.Write(3,4);Check(v.Irq,"VDP raw IRQ source 0");
        v.Write(2,4);Check(!v.Irq&&(v.Peek(2)&4)==0,"W1C overflow");
        v.Reset(true);v.AdvanceDots(640);
        Check(v.HBlank&&!v.HorizontalSyncLow&&v.CurrentPixel==black,"horizontal blank");
        v.AdvanceDots(16);Check(v.HorizontalSyncLow,"horizontal sync start");
        v.AdvanceDots(96);Check(!v.HorizontalSyncLow,"horizontal sync end");
        v.AdvanceDots(800*490-752);Check(v.VerticalSyncLow&&v.VBlank,"vertical sync start");
        v.AdvanceDots(1600);Check(!v.VerticalSyncLow,"vertical sync end");
        v.Reset(true);v.AdvanceDots(800*480);Check(v.VBlank&&v.Scanline==255&&v.Peek(2)==1&&v.Frames==1,"VDP-06 vblank start");
        v.AdvanceDots(800*45);Check(!v.VBlank&&v.Scanline==0&&v.Peek(2)==1,"VDP-06 next frame sticky pending");
        v.Write(0x0E,0);Check((v.Peek(2)&2)==0,"raster compare no retroactive event");
        v.Write(0x0E,1);v.AdvanceDots(1600);Check(v.Scanline==1&&(v.Peek(2)&2)!=0,"raster IRQ with disabled screen");
        v.Write(2,1);Check(v.Peek(2)==2,"selective W1C");
        Store(0xF800,0xA7);Color(255,0xABC);v.Reset(false);
        Check(v.Line==0&&v.Dot==0&&v.Peek(2)==0&&v.Peek(0x0E)==255&&v.Vram[0xF800]==0xA7&&v.Colors[255]==0xFFAABBCC&&v.Frame[0]==black,"warm reset preserves VRAM/palette");
        v.Reset(true);Check(v.Vram[0xF800]==0&&v.Colors[255]==black,"cold reset clears backing");

        var computer=new Computer();
        computer.Clock.AdvanceIdle(4_000_000);
        Check(computer.Video.TotalDots==25_175_000&&computer.Cycles==4_000_000&&
          computer.Video.Line==(25_175_000/800)%525&&computer.Video.Dot==25_175_000%800,"TIME-01 exact video dots after 4M cycles");
        var c2=new Computer();
        for(int i=0;i<4000;i++){c2.Clock.BeginCycle();c2.Clock.EndCycle();}
        Check(c2.Video.TotalDots==25_175,"per-cycle rational count");
        var scheduler=new VirtualClock(4);
        var order=new List<string>();
        scheduler.Register(8,1,n=>order.Add("V"));
        scheduler.Register(4,0,n=>order.Add("T"));
        scheduler.Register(2,2,n=>order.Add("A"));
        scheduler.BeginCycle();order.Add("CPU");scheduler.EndCycle();
        scheduler.BeginCycle();order.Add("CPU");scheduler.EndCycle();
        Check(string.Join("",order)=="VCPUTVVCPUTVA","chronological subcycle order and equal timestamps CPU/timer/video/audio");

        // A CPU instruction writes the VDP data port, not the flat RAM.
        byte[] image=Assembler.Assemble("""
          .org 0
          .word start
          .org 0x1000
          start:
            LDI R0,0x7F
            ST [0xF106],R0
            HALT
          """).Image;
        computer.LoadRom(image);computer.Step(new(Reset:true));
        while(computer.Cpu.State.Mode==CpuMode.Run)computer.Step();
        Check(computer.Video.Vram[0]==0x7F&&computer.Bus.Peek(0xF104)==1,"real instruction MMIO");
        ulong dots=computer.Video.TotalDots;computer.Step();Check(computer.Video.TotalDots>dots,"HALT device time continues");
        Console.WriteLine("PASS  M8B.2 VDP-01..06, real BUS-02, masks, increments, palette, 8/16 sprites, clipping, priority, scroll, reset, rational timing, chronological tie order and CPU MMIO");
    }
}
