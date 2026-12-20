using System.Buffers.Binary;

namespace Ahn8.Assembly;

// A8B1 protocol; the prefix is the assembler's address padding, not disk data.
public static class BootDisk
{
    public const int SectorSize=512, MaxSectors=56, ImageSectors=64;
    public static ushort Crc(ReadOnlySpan<byte> payload)
    {
        int crc=0xFFFF;
        foreach(byte b in payload)
        {
            crc^=b<<8;
            for(int bit=0;bit<8;bit++)crc=((crc<<1)^((crc&0x8000)!=0?0x1021:0))&0xFFFF;
        }
        return (ushort)crc;
    }
    public static byte[] Package(ReadOnlySpan<byte> linked)
    {
        if(linked.Length is <=0x1000 or >0x8000||
            (BinaryPrimitives.ReadUInt16LittleEndian(linked) is not (0 or 0x1000))||
            linked.Slice(2,0xFFE).ContainsAnyExcept((byte)0))
            throw new LinkError("Expected a flat image linked at 1000 with zero prefix or reset vector 1000 and otherwise zero prefix.");
        int n=(linked.Length-0x1000+511)/512;
        byte[] image=new byte[ImageSectors*SectorSize];
        linked[0x1000..].CopyTo(image.AsSpan(1024));
        Span<byte> h=image.AsSpan(512,512);
        "A8B1"u8.CopyTo(h);h[4]=1;h[5]=(byte)n;
        BinaryPrimitives.WriteUInt16LittleEndian(h[6..],0x1000);
        BinaryPrimitives.WriteUInt16LittleEndian(h[8..],0x1000);
        BinaryPrimitives.WriteUInt16LittleEndian(h[10..],(ushort)(n*512));
        BinaryPrimitives.WriteUInt16LittleEndian(h[12..],Crc(image.AsSpan(1024,n*512)));
        return image;
    }
}
