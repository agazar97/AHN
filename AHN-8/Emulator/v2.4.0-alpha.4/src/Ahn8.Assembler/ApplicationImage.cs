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
    public const int OverlayBankSize=4096, OverlayFirstBank=112, OverlayMaxBanks=32;
    public static byte[] Package(LinkedImage linked)
    {
        var resident=Package(linked.Program.Image);
        if(linked.OverlayBanks.Length==0)return resident;
        int n=linked.OverlayBanks.Length;
        if(n>OverlayMaxBanks)throw new LinkError("Too many overlay banks.");
        byte[] image=new byte[resident.Length+n*(OverlayBankSize+2)];
        resident.CopyTo(image,0);
        "A8X2"u8.CopyTo(image);image[4]=2;image[6]=3;image[7]=(byte)n;
        int offset=resident.Length;
        for(int i=0;i<n;i++)
        {
            var bank=linked.OverlayBanks[i];
            if(bank.Bank!=OverlayFirstBank+i||bank.Payload.Length is <1 or >OverlayBankSize)throw new LinkError("Invalid overlay bank.");
            bank.Payload.CopyTo(image,offset+2);
            BinaryPrimitives.WriteUInt16LittleEndian(image.AsSpan(offset),BootDisk.Crc(image.AsSpan(offset+2,OverlayBankSize)));
            offset+=OverlayBankSize+2;
        }
        return image;
    }
    private static void ValidateOverlay(ReadOnlySpan<byte> image)
    {
        int count=image[7],payload=BinaryPrimitives.ReadUInt16LittleEndian(image[8..]);
        if(image[4]!=2||image[5]!=1||image[6]!=3||count is <1 or >OverlayMaxBanks||payload is <1 or >MaxPayload||
           image.Length!=HeaderSize+payload+count*(OverlayBankSize+2)||
           BinaryPrimitives.ReadUInt16LittleEndian(image[10..])!=0x1000||BinaryPrimitives.ReadUInt16LittleEndian(image[14..])!=0||
           BinaryPrimitives.ReadUInt16LittleEndian(image[12..])!=BootDisk.Crc(image.Slice(HeaderSize,payload)))
            throw new LinkError("Invalid A8X2 header, size, ABI or resident CRC.");
        int offset=HeaderSize+payload;
        for(int i=0;i<count;i++,offset+=OverlayBankSize+2)
            if(BinaryPrimitives.ReadUInt16LittleEndian(image[offset..])!=BootDisk.Crc(image.Slice(offset+2,OverlayBankSize)))
                throw new LinkError("Invalid A8X2 overlay CRC.");
    }
    public static void Validate(ReadOnlySpan<byte> image)
    {
        if(image.Length>HeaderSize&&image[..4].SequenceEqual("A8X2"u8)){ValidateOverlay(image);return;}
        if(image.Length is <=HeaderSize or >HeaderSize+MaxPayload||
            !image[..4].SequenceEqual("A8X1"u8)||image[4]!=1||image[5]!=1||image[6]>1||image[7]!=0||
            BinaryPrimitives.ReadUInt16LittleEndian(image[8..])!=image.Length-HeaderSize||
            BinaryPrimitives.ReadUInt16LittleEndian(image[10..])!=0x1000||
            BinaryPrimitives.ReadUInt16LittleEndian(image[12..])!=BootDisk.Crc(image[HeaderSize..])||
            BinaryPrimitives.ReadUInt16LittleEndian(image[14..])!=0)
            throw new LinkError("Invalid A8X1 application header, size, ABI or CRC.");
    }
}
