using System.Buffers.Binary;
namespace Ahn8.Assembly;

public static class ApplicationImage
{
    public const int HeaderSize=16, MaxPayload=0x7000;
    public static byte[] Package(ReadOnlySpan<byte> linked)
    {
        if(linked.Length is <=0x1000 or >0x8000||
            BinaryPrimitives.ReadUInt16LittleEndian(linked) is not (0 or 0x1000)||
            linked.Slice(2,0xFFE).ContainsAnyExcept((byte)0))
            throw new LinkError("Expected a flat boot/application image linked at 1000, with otherwise zero prefix.");
        byte[] image=new byte[HeaderSize+linked.Length-0x1000];
        "A8X1"u8.CopyTo(image);image[4]=1;image[5]=1;image[6]=1;
        BinaryPrimitives.WriteUInt16LittleEndian(image.AsSpan(8),(ushort)(image.Length-HeaderSize));
        BinaryPrimitives.WriteUInt16LittleEndian(image.AsSpan(10),0x1000);
        linked[0x1000..].CopyTo(image.AsSpan(HeaderSize));
        BinaryPrimitives.WriteUInt16LittleEndian(image.AsSpan(12),BootDisk.Crc(image.AsSpan(HeaderSize)));
        return image;
    }
    public static void Validate(ReadOnlySpan<byte> image)
    {
        if(image.Length is <=HeaderSize or >HeaderSize+MaxPayload||
            !image[..4].SequenceEqual("A8X1"u8)||image[4]!=1||image[5]!=1||image[6]>1||image[7]!=0||
            BinaryPrimitives.ReadUInt16LittleEndian(image[8..])!=image.Length-HeaderSize||
            BinaryPrimitives.ReadUInt16LittleEndian(image[10..])!=0x1000||
            BinaryPrimitives.ReadUInt16LittleEndian(image[12..])!=BootDisk.Crc(image[HeaderSize..])||
            BinaryPrimitives.ReadUInt16LittleEndian(image[14..])!=0)
            throw new LinkError("Invalid A8X1 application header, size, ABI or CRC.");
    }
}
