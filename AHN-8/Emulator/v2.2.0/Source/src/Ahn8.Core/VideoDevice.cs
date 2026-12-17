namespace Ahn8;

// AHN-VDP: guest-visible register and scanline model (architecture manual ch.3).
// Packed output pixels are opaque 0xFFRRGGBB (little-endian BGRA).
public sealed class VideoDevice : ISystemDevice
{
    public const int Width=320, Height=240, HorizontalTotal=800, VerticalTotal=525, DotClock=25_175_000;
    public const int PatternBase=0x9600, TileMapBase=0xD600, SpriteBase=0xF600;
    private const uint Black=0xFF000000;
    private readonly byte[] vram=new byte[65536], palette=new byte[512];
    private readonly uint[] colors=new uint[256];
    private uint[] working=new uint[Width*Height], completed=new uint[Width*Height];
    private byte control, activeControl, inc, pending, enable, bitmapPalette, activePalette, compare;
    private ushort pointer, palettePointer, scrollX, scrollY, activeX, activeY;
    public ReadOnlySpan<byte> Vram => vram;
    public ReadOnlySpan<byte> Palette => palette;
    public ReadOnlySpan<uint> Colors => colors;
    public ReadOnlySpan<uint> Frame => completed; // immutable until next completed frame
    public ReadOnlySpan<uint> WorkingFrame => working;
    public byte ShadowControl => control;
    public byte ActiveControl => activeControl;
    public ushort ActiveScrollX => activeX;
    public ushort ActiveScrollY => activeY;
    public byte ActiveBitmapPalette => activePalette;
    public int Dot { get; private set; }
    public int Line { get; private set; }
    public ulong TotalDots { get; private set; }
    public ulong Frames { get; private set; } // increments at VBlank start
    public bool VBlank => Line>=480;
    public bool HBlank => Dot>=640;
    public bool HorizontalSyncLow => Dot>=656&&Dot<=751;
    public bool VerticalSyncLow => Line>=490&&Line<=491;
    public uint CurrentPixel => PhysicalPixel(Dot,Line);
    public byte Scanline => VBlank ? (byte)0xFF : (byte)(Line>>1);
    public bool Irq => (pending&enable)!=0;
    public int SelectedSprites { get; private set; }
    public ulong Revision { get; private set; } // reset/present invalidates host display

    public VideoDevice() => Reset(true);

    public void Reset(bool cold)
    {
        if(cold) {Array.Clear(vram);Array.Clear(palette);Array.Fill(colors,Black);}
        control=activeControl=pending=enable=bitmapPalette=activePalette=0;
        compare=0xFF;inc=1;
        pointer=palettePointer=scrollX=scrollY=activeX=activeY=0;
        Dot=Line=SelectedSprites=0;TotalDots=Frames=0;
        Array.Fill(working,Black);Array.Fill(completed,Black);
        Revision++;
        // Reset begins at line 0; reset controls are already latched, no event.
    }

    private static byte Lo(ushort n)=>unchecked((byte)n);
    private static byte Hi(ushort n)=>(byte)(n>>8);
    private static ushort Low(ushort n,byte value)=>(ushort)((n&0xFF00)|value);
    private static ushort High(ushort n,byte value)=>(ushort)((n&0xFF)|(value<<8));
    private static int Increment(byte code)=>code switch {1=>1,2=>2,3=>128,4=>160,_=>0};

    public byte Peek(ushort address)=>address switch
    {
        0x00=>control,0x01=>(byte)(VBlank?1:0),0x02=>pending,0x03=>enable,
        0x04=>Lo(pointer),0x05=>Hi(pointer),0x06=>vram[pointer],0x07=>inc,
        0x08=>Lo(scrollX),0x09=>Hi(scrollX),0x0A=>Lo(scrollY),0x0B=>Hi(scrollY),
        0x0C=>bitmapPalette,0x0D=>Scanline,0x0E=>compare,
        0x10=>Lo(palettePointer),0x11=>Hi(palettePointer),0x12=>palette[palettePointer],
        _=>0xFF
    };

    public byte Read(ushort address)
    {
        byte value=Peek(address);
        if(address==0x06)pointer=unchecked((ushort)(pointer+Increment(inc)));
        if(address==0x12)palettePointer=(ushort)((palettePointer+1)&511);
        return value;
    }

    public void Write(ushort address,byte value)
    {
        switch(address)
        {
            case 0x00:control=(byte)(value&7);break;
            case 0x02:pending=(byte)(pending&~(value&7));break;
            case 0x03:enable=(byte)(value&7);break;
            case 0x04:pointer=Low(pointer,value);break;
            case 0x05:pointer=High(pointer,value);break;
            case 0x06:vram[pointer]=value;pointer=unchecked((ushort)(pointer+Increment(inc)));break;
            case 0x07:inc=value<=4?value:(byte)0;break;
            case 0x08:scrollX=Low(scrollX,value);break;
            case 0x09:scrollX=High(scrollX,(byte)(value&1));break;
            case 0x0A:scrollY=Low(scrollY,value);break;
            case 0x0B:scrollY=High(scrollY,(byte)(value&1));break;
            case 0x0C:bitmapPalette=(byte)(value&15);break;
            case 0x0E:compare=value;break;
            case 0x10:palettePointer=Low(palettePointer,value);break;
            case 0x11:palettePointer=High(palettePointer,(byte)(value&1));break;
            case 0x12:
                palette[palettePointer]=(byte)(value&((palettePointer&1)==0?255:15));
                int i=palettePointer>>1;
                int word=palette[2*i]|palette[2*i+1]<<8;
                colors[i]=Black|(uint)(((word>>8)&15)*17<<16|((word>>4)&15)*17<<8|(word&15)*17);
                palettePointer=(ushort)((palettePointer+1)&511);
                break;
        }
    }

    // Only line boundaries can alter the modeled output or events. Skip
    // intervening dots exactly; physical scanout duplicates each logical pixel.
    public void AdvanceDots(ulong dots)
    {
        TotalDots+=dots;
        while(dots>0)
        {
            int remaining=HorizontalTotal-Dot;
            if(dots<(ulong)remaining){Dot+=(int)dots;return;}
            dots-=(ulong)remaining;Dot=0;
            Line=(Line+1)%VerticalTotal;
            if(Line==0){activeControl=control;activeX=scrollX;activeY=scrollY;activePalette=bitmapPalette;}
            if(Line==480)
            {
                pending|=1;Frames++;Revision++;
                (working,completed)=(completed,working);
            }
            if(Line<480&&(Line&1)==0)
            {
                int y=Line>>1;
                if(y==compare)pending|=2;
                Compose(y);
            }
        }
    }

    // Pixel at physical coordinate within current scanout line/frame.
    // The completed frame is the just-presented snapshot; live lines are
    // immutable until the next scan of that logical row.
    public uint PhysicalPixel(int x,int y)
    {
        if(x<0||y<0||x>=640||y>=480)return Black;
        return (VBlank?completed:working)[(y>>1)*Width+(x>>1)];
    }

    private int Word(int address)=>vram[address]|vram[address+1]<<8;
    private int Pattern(int tile,int row,int col)
    {
        byte b=vram[PatternBase+tile*32+row*4+(col>>1)];
        return (col&1)==0?b>>4:b&15;
    }

    // Same tile decoder as scanout, exposed to the read-only pattern viewer.
    public int PatternPixel(int tile,int row,int col)
    {
        if(tile<0||tile>=512||row<0||row>=8||col<0||col>=8)throw new ArgumentOutOfRangeException();
        return Pattern(tile,row,col);
    }

    private void Compose(int y)
    {
        var line=working.AsSpan(y*Width,Width);
        SelectedSprites=0;
        if((activeControl&1)==0){line.Fill(Black);return;}
        Span<uint> front=stackalloc uint[Width];
        front.Clear(); // zero = no front background (all colors are opaque)
        if((activeControl&2)!=0)
        {
            for(int x=0;x<Width;x++)
            {
                int b=vram[y*160+(x>>1)];
                line[x]=colors[activePalette*16+((x&1)==0?b>>4:b&15)];
            }
        }
        else
        {
            int sy=(y+activeY)&511;
            for(int x=0;x<Width;x++)
            {
                int sx=(x+activeX)&511;
                int entry=Word(TileMapBase+2*(64*(sy>>3)+(sx>>3)));
                int row=sy&7,col=sx&7;
                if((entry&0x2000)!=0)col=7-col;
                if((entry&0x4000)!=0)row=7-row;
                int index=Pattern(entry&511,row,col);
                uint c=colors[((entry>>9)&15)*16+index];
                line[x]=c;
                if((entry&0x8000)!=0&&index!=0)front[x]=c;
            }
        }
        if((activeControl&4)==0)return;
        Span<int> sprites=stackalloc int[16];
        for(int i=0;i<64;i++)
        {
            int a=SpriteBase+i*8,ctrl=vram[a+6];
            if((ctrl&1)==0)continue;
            int top=unchecked((short)Word(a+2)),size=(ctrl&2)==0?8:16;
            if(y<top||y>=top+size)continue;
            if(SelectedSprites==16){pending|=4;break;}
            sprites[SelectedSprites++]=a;
        }
        // Reverse index paint ensures lowest non-transparent index wins.
        PaintSprites(line,y,sprites[..SelectedSprites],false);
        for(int x=0;x<Width;x++)if(front[x]!=0)line[x]=front[x];
        PaintSprites(line,y,sprites[..SelectedSprites],true);
    }

    private void PaintSprites(Span<uint> line,int y,ReadOnlySpan<int> sprites,bool high)
    {
        for(int i=sprites.Length-1;i>=0;i--)
        {
            int a=sprites[i],entry=Word(a+4);
            if(((entry&0x8000)!=0)!=high)continue;
            int left=unchecked((short)Word(a)),top=unchecked((short)Word(a+2));
            int size=(vram[a+6]&2)==0?8:16,row=y-top;
            if((entry&0x4000)!=0)row=size-1-row;
            for(int x=Math.Max(0,left);x<Math.Min(Width,left+size);x++)
            {
                int col=x-left;
                if((entry&0x2000)!=0)col=size-1-col;
                int tile=size==16?(entry&0x1FC)+2*(row>>3)+(col>>3):entry&511;
                int index=Pattern(tile,row&7,col&7);
                if(index!=0)line[x]=colors[((entry>>9)&15)*16+index];
            }
        }
    }
}
